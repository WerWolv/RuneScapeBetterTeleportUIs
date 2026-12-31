local TeleportMenu = require("impl/teleport_menu")
local NativeLayout = require("impl/interfaces/native/native_layout")
local nativeHelpers = require("impl/interfaces/native/native_helpers")
local matcher = require("impl/destination_matcher")
local components = require("impl/ui/components")
local cleanup = require("impl/cleanup")
local text = require("impl/text")
local labelSettings = require("impl/map_label_settings")
local settings = require("impl/settings")
local teleportTooltip = require("impl/ui/teleport_tooltip")

local NativeMiniMenu = TeleportMenu:Extend()
NativeMiniMenu.interface = NativeMiniMenu
NativeMiniMenu.interfaceName = "MINIMENU (" .. id.Interface.MINIMENU .. ")"
NativeMiniMenu.isOverlay = true

local eventID = "teleportMapsMiniMenu"
local mapPadding = 3
local minimumWidth = 120
local optionPadding = 4
local labelReserve = 0.8
local filler = "."
local edgeSize = 12
-- The client builds the rows of a menu within the first frames after opening it.
local settleFrames = 3

-- The open menu's snapshot, and how often it was read since the menu opened.
local current, reads = nil, 0

local function component(name)
    return ui.Interfaces:GetComponent(id.Component["MINIMENU__" .. name])
end

local function dynamicChildren(parent)
    local children = {}

    components.Walk(parent, function(control)
        if control ~= parent then
            children[#children + 1] = control
        end
    end)

    return children
end

local function readFrame(window)
    local frame = window.parent

    return { control = frame, x = frame.x, y = frame.y, width = frame.width, height = frame.height }
end

local function isUnchanged(frame)
    local control = frame.control

    return control.x == frame.x and control.y == frame.y
        and control.width == frame.width and control.height == frame.height
end

-- Options don't change while a menu is open, so only read them again after the client laid
-- out its menu. The frame is updated when this menu's own layout changes it.
function NativeMiniMenu:GetSnapshot()
    if not MiniMenu.IsOpen() then
        self:InvalidateSnapshot()

        return nil
    end

    if current == nil or reads < settleFrames or not isUnchanged(current.frame) then
        current = self:ReadInterface()
        reads = reads + 1
    end

    return current
end

function NativeMiniMenu:InvalidateSnapshot()
    current, reads = nil, 0
end

function NativeMiniMenu:ReadInterface()
    local window, list = component("MENU_LAYER"), component("MENU_BUILD_LAYER")

    if window == nil or not window.visibleGlobal or list == nil then
        return nil
    end

    local rows = {}

    for _, control in ipairs(dynamicChildren(list)) do
        if control.type == ui.ComponentType.LABEL then
            local option = text.Clean(control.content)
            rows[#rows + 1] = { row = control, name = option, labels = { [option] = true } }
        end
    end

    -- Unlike the position, the creation order isn't affected by moving rows over the map.
    table.sort(rows, function(a, b) return a.row.dynamicID < b.row.dynamicID end)

    for index, row in ipairs(rows) do
        row.index = index
    end

    return { window = window, content = list, frame = readFrame(window), nativeRows = rows }
end

-- Menus can override this to strip or reject parts of an option's text.
function NativeMiniMenu:GetOptionName(option)
    return option
end

function NativeMiniMenu:New()
    local menu = TeleportMenu.New(self)
    local entries = menu.definition.entries

    -- Moving the cursor away closes the menu as well.
    entries["Cancel"] = { hidden = true }

    -- The matcher rejects menus with only hidden entries, so look keys up without that flag.
    menu.entryKeys = { entries = {}, cacheIndex = true }

    for key, entry in pairs(entries) do
        menu.entryKeys.entries[key] = { nativeLabel = entry.nativeLabel }
    end

    return menu
end

-- Returns the definition's entry for an option and the text that matched it. Entries can use
-- the option's name or its full text, as well as patterns and translations of either.
function NativeMiniMenu:FindEntry(option)
    local function find(label)
        local match = matcher.Match({ nativeRows = { { index = 1, labels = { [label] = true } } } },
            self.entryKeys, function() return true end)

        return match and self.definition.entries[match.rows[1].entryKey]
    end

    local name = self:GetOptionName(option)
    local entry = name and find(name)

    if entry ~= nil then
        return entry, name
    end

    return find(option), option
end

-- Options without an entry must not prevent the menu from matching.
function NativeMiniMenu:Match(snapshot)
    if self.filtered == nil or self.filtered.source ~= snapshot then
        local rows = {}

        for _, native in ipairs(snapshot.nativeRows) do
            local entry, name = self:FindEntry(native.name)

            if entry ~= nil and not entry.hidden then
                rows[#rows + 1] = {
                    row = native.row,
                    hoverTarget = native.row,
                    index = native.index,
                    name = name,
                    labels = { [name] = true },
                }
            end
        end

        self.filtered = {
            window = snapshot.window,
            content = snapshot.content,
            nativeRows = rows,
            source = snapshot,
        }
    end

    if #self.filtered.nativeRows == 0 then
        return nil, "no option has a configured entry"
    end

    return TeleportMenu.Match(self, self.filtered)
end

-- The number of filler options that make the client open the menu with the reserved size.
function NativeMiniMenu:CountFillers(options)
    local size, matches, hidden = self.definition.openingSize, 0, 0

    if size == nil then
        return 0
    end

    for _, option in ipairs(options) do
        local entry = self:FindEntry(text.Clean(option))

        if entry ~= nil and entry.hidden then
            hidden = hidden + 1
        elseif entry ~= nil then
            matches = matches + 1
        end
    end

    return matches >= (self.definition.minimumMatches or 1) and math.max(0, size.rows - matches - hidden) or 0
end

function NativeMiniMenu:Start(menus)
    local previous, reserved

    -- The client collects the options below the cursor on every tick. They rarely differ
    -- from the previous tick, so only match them when they do.
    local function reserveSpace(miniMenu)
        local options = {}

        for index, entry in ipairs(miniMenu.entries) do
            options[index] = entry.fullText
        end

        local key = table.concat(options, "\n")

        if key ~= previous then
            reserved = {}

            for _, menu in ipairs(menus) do
                local count = menu:CountFillers(options)

                if count > 0 then
                    reserved[#reserved + 1] = {
                        menu = menu, count = count, label = string.rep(filler, menu.definition.openingSize.columns),
                    }
                end
            end

            previous = key
        end

        for _, reservation in ipairs(reserved) do
            if settings.Get(reservation.menu.enabledSetting) then
                -- Added options go below all others, so the default action stays the same.
                for _ = 1, reservation.count do
                    miniMenu:Add(reservation.label, function() end)
                end
            end
        end
    end

    Event.MiniMenuReady.Subscribe(eventID, function(event)
        if not MiniMenu.IsOpen() then
            cleanup.Try("reserve space in a right-click menu", function()
                reserveSpace(event.miniMenu)
            end)
        end
    end)

    -- Another menu can open without the previous one closing first.
    Event.MiniMenuOpened.Subscribe(eventID, function()
        self:InvalidateSnapshot()
    end)
end

function NativeMiniMenu:Stop()
    Event.MiniMenuReady.Unsubscribe(eventID)
    Event.MiniMenuOpened.Unsubscribe(eventID)
end

-- The client lays out the same controls again when another menu opens.
function NativeMiniMenu:Matches(snapshot)
    local session = self.session

    return session ~= nil and (session.applied == nil or isUnchanged(session.applied))
        and matcher.SameSnapshot(session.menu.snapshot.source, snapshot)
end

-- The client only lists available options.
function NativeMiniMenu:RefreshAvailability()
    TeleportMenu.RefreshAvailability(self)
end

local function readGeometry(control)
    local position, size = control.position, control.size

    return {
        control = control,
        left = control.x, top = control.y, width = control.width, height = control.height,
        position = {
            position.x, position.y, position.xParentPc, position.yParentPc, position.xSelfPc, position.ySelfPc,
        },
        size = { size.width, size.height, size.widthParentPc, size.heightParentPc },
    }
end

-- Apply an offset to the client's layout. Relative dimensions already follow their parent.
local function offset(geometry, x, y, width, height)
    local position, size = geometry.position, geometry.size

    NativeLayout.SetPos(geometry.control, position[1] + x, position[2] + y,
        position[3], position[4], position[5], position[6])
    NativeLayout.SetSize(geometry.control,
        size[1] + (size[3] == 0 and width or 0), size[2] + (size[4] == 0 and height or 0), size[3], size[4])
end

local function isFiller(option)
    return option.name == filler:rep(#option.name)
end

local function labelWidth(label)
    local content = text.Clean(label.content)
    local measured, width = pcall(function()
        return config.Font.FromID(label.font):GetStringWidth(content, false)
    end)

    return measured and width or #content * 8
end

function NativeMiniMenu:BeginInterface()
    local session = self.session
    local snapshot = session.menu.snapshot
    local window, list, border = snapshot.window, snapshot.content, component("MENU_BACKGROUND_LAYER")
    -- The parent has the menu's position and size and clips everything inside of it.
    local frame = window.parent
    local options = snapshot.source.nativeRows

    -- Rows that don't fit are scrolled by the client, which would also move the map.
    if window.height < list.y + list.height then
        return false
    end

    session.rows, session.tooltips = session.menu.rows, {}
    session.frame, session.window, session.list = readGeometry(frame), readGeometry(window), readGeometry(list)
    session.border, session.borderArtwork = readGeometry(border), {}

    local controls = { frame, window, list, border }

    for _, control in ipairs(dynamicChildren(border)) do
        controls[#controls + 1] = control
        session.borderArtwork[#session.borderArtwork + 1] = readGeometry(control)
    end

    local first, last = options[1].row, options[#options].row
    session.rowX, session.rowY, session.rowWidth = first.x, first.y, first.width
    session.listHeight = last.y + last.height - first.y
    session.minimumWidth = minimumWidth

    -- Stack the options that aren't part of the presentation at the top.
    local placed, lines = {}, {}
    session.hidden, session.options, session.optionsHeight = {}, {}, 0

    for _, row in ipairs(session.rows) do
        row.controls = {}
        placed[row.native.index] = row.controls
    end

    for index, option in ipairs(options) do
        local label, entry = option.row, self:FindEntry(option.name)
        local line = { top = label.y, bottom = label.y + label.height }
        lines[index] = line

        if placed[index] ~= nil then
            line.controls = placed[index]
        elseif isFiller(option) or entry ~= nil and entry.hidden then
            line.controls = session.hidden
        else
            line.option = { shift = first.y + session.optionsHeight - label.y, controls = {} }
            session.options[#session.options + 1] = line.option
            session.optionsHeight = session.optionsHeight + label.height
            session.minimumWidth = math.max(session.minimumWidth, labelWidth(label) + optionPadding)
        end
    end

    -- A row consists of its label and any artwork on the same line.
    for _, control in ipairs(dynamicChildren(list)) do
        local centre = control.y + control.height / 2
        controls[#controls + 1] = control

        for _, line in ipairs(lines) do
            if centre >= line.top and centre < line.bottom then
                if line.option ~= nil then
                    table.insert(line.option.controls, readGeometry(control))
                else
                    table.insert(line.controls, control)
                end

                break
            end
        end
    end

    session.minimumWidth = math.min(session.minimumWidth, session.rowWidth)

    -- Stay inside the area the menu opened with. Presentations keep a margin of 16.
    -- Cropped maps start smaller, as they can grow to fit their labels.
    local canGrow = labelSettings.Enabled(self.definition) and not self.definition.noBackgroundCrop
    local scale = canGrow and labelReserve or 1
    session.left, session.top, session.right, session.bottom = 0, 0, 0, 0
    session.maxWidth, session.maxHeight = session.rowWidth, session.listHeight - session.optionsHeight - mapPadding * 2
    -- Always allow the map to be as wide as the options above it.
    session.layoutWidth = math.max(math.floor(session.maxWidth * scale), session.minimumWidth) + 16
    session.layoutHeight = math.floor(session.maxHeight * scale) + 16

    -- The menu opened around the cursor and has to stay below it when it gets smaller.
    local origin = frame.xyGlobal
    local cursor = nativeHelpers.MousePosition() or origin
    session.cursorX, session.cursorY = cursor.x - origin.x, cursor.y - origin.y

    session.nativeLayout = NativeLayout.FromControls(controls)
    session.content = prettyui.NewComponent(ui.Layer, window, { categoryID = "auto" })
    session.content.clickthrough = true

    -- Tooltips need a target that takes input, which must not be one of the client's rows.
    for _, row in ipairs(session.rows) do
        row.tooltipAnchor = prettyui.NewComponent(ui.Layer, session.content)
        row.tooltipAnchor.hidden = true
    end
end

function NativeMiniMenu:Update(snapshot)
    self.session.nativeLayout:Track(function()
        TeleportMenu.Update(self, snapshot)
    end)
end

function NativeMiniMenu:GetSizeMultiplier()
    return 1
end

function NativeMiniMenu:HeaderLayout()
    return { width = self.session.minimumWidth }
end

-- Distance to move a shrunken menu by, without leaving the area it opened with.
local function follow(cursor, size, change)
    return math.max(0, math.min(-change, math.floor(cursor - (size + change) / 2)))
end

-- Shrink the menu to its options and the map below them.
function NativeMiniMenu:LayoutWindow(width, height)
    local session = self.session
    local frame, window, list = session.frame, session.window, session.list
    -- Centre content that is narrower than the options above it.
    local contentWidth = width
    width = math.max(width, session.minimumWidth)

    -- Matches starts a new session if the client has changed the layout since.
    if session.applied ~= nil and session.width == width and session.height == height then
        return
    end

    local extraWidth = width - session.rowWidth
    local extraHeight = session.optionsHeight + height + mapPadding * 2 - session.listHeight

    offset(frame, follow(session.cursorX, frame.width, extraWidth),
        follow(session.cursorY, frame.height, extraHeight), extraWidth, extraHeight)

    for _, geometry in ipairs({ window, list, session.border }) do
        offset(geometry, 0, 0, extraWidth, extraHeight)
    end

    for _, artwork in ipairs(session.borderArtwork) do
        offset(artwork,
            artwork.left >= window.width - edgeSize and extraWidth or 0,
            artwork.top >= window.height - edgeSize and extraHeight or 0,
            artwork.width >= window.width - edgeSize * 2 and extraWidth or 0,
            artwork.height >= list.height - edgeSize and extraHeight or 0)
    end

    for _, option in ipairs(session.options) do
        for _, geometry in ipairs(option.controls) do
            offset(geometry, 0, option.shift, geometry.width >= session.rowWidth and extraWidth or 0, 0)
        end
    end

    -- Without a size these rows can't be selected either.
    for _, control in ipairs(session.hidden) do
        NativeLayout.SetSize(control, 0, 0)
        NativeLayout.Set(control, "alpha", 0)
    end

    session.width, session.height = width, height
    session.applied = readFrame(window.control)

    if current ~= nil then
        current.frame = session.applied
    end

    session.content:SetPos(list.left + session.rowX + math.floor((width - contentWidth) / 2),
        list.top + session.rowY + session.optionsHeight + mapPadding)
    session.content:SetSize(contentWidth, height)
    session.content:MoveToFront()
end

-- Rows are invisible hitboxes over the map's markers.
function NativeMiniMenu:LayoutRows(rectangles)
    local origin = self.session.list.control.xyGlobal

    for _, rectangle in ipairs(rectangles) do
        for _, control in ipairs(rectangle.entry.controls) do
            NativeLayout.SetPos(control, math.floor(rectangle.x - origin.x), math.floor(rectangle.y - origin.y))
            NativeLayout.SetSize(control, rectangle.width, rectangle.height)
            NativeLayout.Set(control, "alpha", 0)
        end
    end
end

-- The client's heading is kept.
function NativeMiniMenu:UpdateTitle()
end

function NativeMiniMenu:GetTooltipTarget(row)
    return row.tooltipAnchor
end

-- Only the menu's own content is drawn above it, so tooltips have to stay inside the map.
function NativeMiniMenu:AttachTooltip(row, target)
    self.session.tooltips[row.name] = teleportTooltip.Attach(target, self.session.content,
        self:GetDisplayName(row), self:GetDescription(row))
end

function NativeMiniMenu:ReleaseTooltips()
    local session = self.session

    if session == nil then
        return
    end

    for _, tooltip in pairs(session.tooltips or {}) do
        cleanup.Try("destroy right-click menu tooltip", function()
            tooltip:Destroy()
        end)
    end

    session.tooltips = {}
end

function NativeMiniMenu:ReleaseInterface()
    local session = self.session

    if session ~= nil then
        cleanup.Release(session, "content")
        cleanup.Release(session, "nativeLayout", "Restore")
    end
end

return NativeMiniMenu
