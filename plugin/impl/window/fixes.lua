local definitions = require("definitions/window_fixes")
local NativeLayout = require("impl/interfaces/native/native_layout")
local WindowDrag = require("impl/window/drag")
local WindowPlacement = require("impl/window/placement")
local components = require("impl/ui/components")
local settings = require("impl/settings")
local cleanup = require("impl/cleanup")
local log = require("impl/log")

local fixes = {}
local entries, claims = {}, {}
local initialized = false

local function component(componentID)
    return componentID ~= nil and ui.Interfaces:GetComponent(componentID) or nil
end

-- Looking up an unknown component name doesn't reliably return nil, so check
-- which of the possible components really exists inside the window.
local function findWithin(window, componentIDs)
    for _, componentID in pairs(componentIDs) do
        local control = component(componentID)
        if control ~= nil and components.IsWithin(control, window) then return control end
    end
end

local function initialize()
    if initialized then return end
    initialized = true
    local function register(name, definition, optional)
        -- Accept earlier registrations too, but both modes now use the same
        -- drag implementation: native scripts cannot safely share fitted hosts.
        assert(type(definition) == "table" or definition == true
            or definition == "size" or definition == "drag", "Invalid window fix registration")
        local options = type(definition) == "table" and definition or {}
        local prefix = name:match("^(.-__)")
        local function siblings(part)
            return { id.Component[name .. "_" .. part], id.Component[prefix .. part] }
        end
        local close = siblings("CLOSE_BUTTON")
        close[#close + 1] = id.Component[prefix .. "CLOSE"]
        entries[#entries + 1] = {
            id = id.Component[name], options = options, optional = optional,
            content = options.content and { options.content } or siblings("CONTENT"),
            close = options.close and { options.close } or close,
            frames = options.frame or { siblings("BACKGROUND"), siblings("BORDER") },
        }
    end
    for name, definition in pairs(definitions.always) do
        register(name, definition, false)
    end
    for name, definition in pairs(definitions.optional) do
        if definitions.always[name] == nil then
            register(name, definition, true)
        end
    end
    table.sort(entries, function(a, b) return a.id < b.id end)
end

local function enabled(entry)
    return not entry.optional or settings.Get("fixOversizedInterfaceHitboxes")
end

-- Only recognized floating hosts are inferred: never resize an arbitrary
-- fullscreen ancestor. Nonstandard hosts must be supplied in the registry.
local function hostFor(window, options)
    if options.host ~= nil then
        local host = component(options.host)
        return host ~= nil and components.IsWithin(window, host) and host or nil
    end
    for _, pair in ipairs({
        { id.Component.TOPLEVEL_V2__MODAL_WINDOW, id.Component.TOPLEVEL_V2__MODAL_WINDOW_CONTENT },
        { id.Component.TOPLEVEL_V2__FULLMODAL_WINDOW, id.Component.TOPLEVEL_V2__FULLMODAL_WINDOW_CONTENT },
        { id.Component.TOPLEVEL_V2__MES_WINDOW, id.Component.TOPLEVEL_V2__MES_WINDOW_CONTENT },
    }) do
        local host, content = component(pair[1]), component(pair[2])
        if host ~= nil and content ~= nil and content.parent == host
            and components.IsWithin(window, content) then
            return host
        end
    end
end

local function release(entry)
    local session = entry.session
    entry.session = nil
    if session == nil then return end
    cleanup.Release(session, "windowDrag")
    WindowPlacement.Release(session)
end

local function claimed(window, host)
    for token in pairs(claims) do
        if token.window == window or host ~= nil and token.host == host then return true end
    end
    return false
end

-- Enhanced presentations own their layout. Release a native repair BEFORE they
-- measure shared hosts, then reserve that host until their restoration finishes.
function fixes.Claim(window)
    initialize()
    local token = { window = window, host = hostFor(window, {}) }
    for _, entry in ipairs(entries) do
        if enabled(entry) and component(entry.id) == window then
            token.host = hostFor(window, entry.options)
            token.customDrag = true
            token.fitBounds = true
            token.sharePosition = entry.options.sharePosition
            break
        end
    end
    for _, entry in ipairs(entries) do
        local session = entry.session
        if session ~= nil and (session.window == window or session.hostContainers[1] == token.host) then
            release(entry)
        end
    end
    claims[token] = true
    function token:Destroy() claims[self] = nil end
    return token
end

local function read(entry)
    if not enabled(entry) then return nil end
    local window = component(entry.id)
    if window == nil or not window.visibleGlobal then return nil end
    local host = hostFor(window, entry.options)
    local bounds = entry.options.bounds and component(entry.options.bounds) or window
    if host == nil or not host.visibleGlobal or bounds == nil or not bounds.visibleGlobal
        or not components.IsWithin(bounds, window) or claimed(window, host) then
        return nil
    end
    return window, host, bounds
end

-- Release every outgoing repair before any incoming interface captures a shared host.
function fixes.Prepare()
    initialize()
    for _, entry in ipairs(entries) do
        if entry.session ~= nil then
            local ok, window, host, bounds = pcall(read, entry)
            local session = entry.session
            if not ok or window ~= session.window or host ~= session.hostContainers[1]
                or bounds ~= session.bounds or window.parent ~= session.parent then
                release(entry)
            end
        end
        if entry.failedWindow ~= nil then
            local ok, window = pcall(read, entry)
            if not ok or window ~= entry.failedWindow then entry.failedWindow = nil end
        end
    end
end

local function begin(entry, window, host, bounds)
    local chain, control = {}, window
    while control ~= host do
        if control == nil then return nil end
        table.insert(chain, 1, control)
        control = control.parent
    end
    local controls = { host }
    for _, ancestor in ipairs(chain) do controls[#controls + 1] = ancestor end
    local session = {
        window = window, parent = window.parent, bounds = bounds, dragWindow = bounds,
        hostContainers = { host }, chain = chain,
        frame = {}, top = 32,
        windowPlacement = WindowPlacement.New(bounds, host, nil, entry.options.sharePosition),
        nativeLayout = NativeLayout.FromControls(controls),
        dragHeaderLeft = entry.options.headerLeft,
        dragHeaderRight = entry.options.headerRight or 0,
    }
    -- Store ownership before constructors that can fail part-way through.
    entry.session = session
    assert(host ~= window or bounds == window, "A separate host is required when bounds differs from window")
    for _, frameIDs in ipairs(entry.frames) do
        local frame = findWithin(window, type(frameIDs) == "table" and frameIDs or { frameIDs })
        if frame ~= nil then
            session.frame[#session.frame + 1] = { control = frame }
        end
    end
    local overlay = component(id.Component.TOPLEVEL_V2__PLUGIN_BUILD_LAYER_TOP) or host.parent
    WindowDrag.New(session, overlay)
    return session
end

local positionFields = { "x", "y", "xParentPc", "yParentPc", "xSelfPc", "ySelfPc" }
local sizeFields = { "width", "height", "widthParentPc", "heightParentPc" }

-- A native resize/rebuild may put relative anchors back onto a fitted host.
-- Restore our overrides before measuring that new layout, avoiding cumulative
-- shrinking when the client repeatedly writes e.g. width = 100% - 16.
local function geometryChanged(session)
    for control, expected in pairs(session.appliedGeometry or {}) do
        local size, position = control.size, control.position
        for _, field in ipairs(sizeFields) do
            if size[field] ~= expected[field] then return true end
        end
        if control ~= session.hostContainers[1] then
            for _, field in ipairs(positionFields) do
                if position[field] ~= expected[field] then return true end
            end
        end
    end
    return false
end

local function rememberGeometry(session)
    local applied = session.appliedGeometry or {}
    session.appliedGeometry = applied
    for _, entry in ipairs(session.nativeLayout.controls) do
        local control = entry.control
        local state = applied[control] or {}
        applied[control] = state
        local size, position = control.size, control.position
        for _, field in ipairs(sizeFields) do state[field] = size[field] end
        for _, field in ipairs(positionFields) do state[field] = position[field] end
    end
end

local function update(entry, session)
    local window, bounds, host = session.window, session.bounds, session.hostContainers[1]
    local viewport = component(id.Component.TOPLEVEL_V2__VIEWPORT)
    if geometryChanged(session) then session.nativeLayout:Restore() end
    if viewport == nil or bounds.width <= 0 or bounds.height <= 0 then return end
    local origin, windowOrigin = bounds.xyGlobal, window.xyGlobal
    local width, height = bounds.width, bounds.height
    local windowWidth, windowHeight = window.width, window.height
    local offsetX, offsetY = windowOrigin.x - origin.x, windowOrigin.y - origin.y
    local desiredX, desiredY = session.windowPlacement:GetPosition(width, height)
    if session.windowPosition ~= nil and session.windowPosition ~= session.appliedWindowPosition then
        desiredX, desiredY = session.windowPosition.x, session.windowPosition.y
    end
    local limits = viewport.xyGlobal
    local x = math.max(limits.x, math.min(desiredX, limits.x + math.max(0, viewport.width - width)))
    local y = math.max(limits.y, math.min(desiredY, limits.y + math.max(0, viewport.height - height)))

    session.nativeLayout:Track(function()
        -- Pin the native window before resizing its relative/clipping ancestors.
        -- Its contents retain their original size, including scroll extents.
        if host ~= window then
            NativeLayout.SetSize(window, windowWidth, windowHeight)
            for _, ancestor in ipairs(session.chain) do
                if ancestor ~= window then
                    NativeLayout.SetPos(ancestor, 0, 0)
                    NativeLayout.SetSize(ancestor, width, height)
                end
            end
            NativeLayout.SetPos(window, offsetX, offsetY)
        end
        NativeLayout.SetSize(host, width, height)
        local parent = host.parent.xyGlobal
        NativeLayout.SetPos(host, math.floor(x - parent.x), math.floor(y - parent.y))
    end)
    rememberGeometry(session)

    local applied = host.xyGlobal
    session.windowPosition = { x = applied.x, y = applied.y }
    session.appliedWindowPosition = session.windowPosition
    session.windowPlacement:Applied(bounds)
    local content = findWithin(window, entry.content)
    session.top = entry.options.headerHeight or (content ~= nil
        and math.max(0, content.xyGlobal.y - bounds.xyGlobal.y) or 32)
    session.top = math.max(0, math.min(bounds.height, session.top))
    local close = findWithin(window, entry.close)
    session.close = close ~= nil and {
        control = close, width = close.width,
        right = bounds.xyGlobal.x + bounds.width - close.xyGlobal.x - close.width,
    } or nil
    session.windowDrag:Update()
end

function fixes.Update()
    fixes.Prepare()
    for _, entry in ipairs(entries) do
        local attemptedWindow
        local ok, message = pcall(function()
            attemptedWindow = component(entry.id)
            local window, host, bounds = read(entry)
            if window == nil or entry.failedWindow == window then return end
            local session = entry.session or begin(entry, window, host, bounds)
            if session ~= nil then update(entry, session) end
        end)
        if not ok then
            entry.failedWindow = attemptedWindow
            release(entry)
            log.Once("Unable to repair window " .. tostring(entry.id) .. ": " .. tostring(message))
        end
    end
end

function fixes.Stop()
    for _, entry in ipairs(entries) do
        release(entry)
        entry.failedWindow = nil
    end
end

return fixes
