local cleanup = require("impl/cleanup")

local WindowPlacement = {}
WindowPlacement.__index = WindowPlacement

local function center(window)
    local origin = window.xyGlobal
    return { x = origin.x + window.width / 2, y = origin.y + window.height / 2 }
end

-- Nil while the viewport is unavailable or empty, such as when the game is minimised.
local function readViewport()
    local viewport = ui.Interfaces:GetComponent(id.Component.TOPLEVEL_V2__VIEWPORT)
    if viewport == nil or viewport.width <= 0 or viewport.height <= 0 then return nil end
    local origin = viewport.xyGlobal
    return { x = origin.x, y = origin.y, width = viewport.width, height = viewport.height }
end

local function viewportChanged(previous, current)
    return previous ~= nil and current ~= nil
        and (previous.x ~= current.x or previous.y ~= current.y
            or previous.width ~= current.width or previous.height ~= current.height)
end

-- Keep the same relative position when the game window has a different size.
local function project(position, viewport)
    local previous = position.viewport
    if not viewportChanged(previous, viewport) then return position end
    return {
        x = viewport.x + (position.x - previous.x) * viewport.width / previous.width,
        y = viewport.y + (position.y - previous.y) * viewport.height / previous.height,
        viewport = viewport,
    }
end

-- followDisplay is only for windows that are dragged by something other than WindowDrag.
function WindowPlacement.New(window, host, initialCenter, sharePosition, followDisplay)
    local viewport = readViewport()
    local anchor = initialCenter or center(window)
    anchor = { x = anchor.x, y = anchor.y, viewport = anchor.viewport or viewport }
    return setmetatable({
        window = window, host = host,
        windowParent = window.parent, hostParent = host.parent,
        -- The anchor is the last position that wasn't caused by a game resize, so
        -- shrinking the game and enlarging it again returns the window to it.
        anchor = anchor, center = project(anchor, viewport),
        sharePosition = sharePosition ~= false,
        followDisplay = followDisplay == true,
    }, WindowPlacement)
end

function WindowPlacement:GetCenter()
    local viewport = readViewport()
    if viewportChanged(self.center.viewport, viewport) then
        return project(self.anchor, viewport)
    end

    -- The client also moves its windows when the game resizes. Don't mistake that for dragging.
    local previous = self.displayCenter
    if self.followDisplay and previous ~= nil then
        local current = center(self.display)
        return {
            x = self.center.x + current.x - previous.x,
            y = self.center.y + current.y - previous.y,
            viewport = self.center.viewport,
        }
    end
    return self.center
end

-- Measure before resizing any ancestors. Resizing the window alone keeps its
-- centre, including across odd/even sizes.
function WindowPlacement:GetPosition(width, height)
    local current = self:GetCenter()
    local x, y = math.floor(current.x - width / 2), math.floor(current.y - height / 2)
    self.requested = { x = x, y = y, center = current }
    return x, y
end

function WindowPlacement:Applied(window)
    local origin, requested = window.xyGlobal, self.requested
    -- Keep rounding out of the shared centre, but include dragging and clamping.
    -- Otherwise repeated native/custom toggles can drift by a pixel each time.
    local previous, applied = self.center, {
        x = requested.center.x + origin.x - requested.x,
        y = requested.center.y + origin.y - requested.y,
        viewport = requested.center.viewport,
    }
    if not viewportChanged(previous.viewport, applied.viewport)
        and (previous.x ~= applied.x or previous.y ~= applied.y) then
        self.anchor = applied
    end
    self.center = applied
    self.display, self.displayCenter = window, center(window)
    local hostOrigin = self.host.xyGlobal
    self.appliedHost = {
        x = hostOrigin.x, y = hostOrigin.y,
        width = self.host.width, height = self.host.height,
    }
end

-- Restore native dimensions first, then move that original window to the same
-- centre. Do not transfer placement to a closed/replaced/reparented interface or
-- overwrite a newer client layout on a shared host.
function WindowPlacement.Release(session)
    local placement = session.windowPlacement
    session.windowPlacement = nil
    local restore = false
    if placement ~= nil and placement.sharePosition and placement.appliedHost ~= nil then
        cleanup.Try("capture shared window position", function()
            local window, host, applied = placement.window, placement.host, placement.appliedHost
            local origin = host.xyGlobal
            restore = window.visibleGlobal and window.parent == placement.windowParent
                and host.parent == placement.hostParent
                and origin.x == applied.x and origin.y == applied.y
                and host.width == applied.width and host.height == applied.height
        end)
    end
    cleanup.Release(session, "nativeLayout", "Restore")
    if restore then
        cleanup.Try("restore shared window position", function()
            local window, host = placement.window, placement.host
            local current = center(window)
            local dx = math.floor(placement.center.x - current.x + 0.5)
            local dy = math.floor(placement.center.y - current.y + 0.5)
            if dx ~= 0 or dy ~= 0 then
                local position = host.position
                host:SetPos(position.x + dx, position.y + dy,
                    position.xParentPc, position.yParentPc, position.xSelfPc, position.ySelfPc)
            end
        end)
    end
end

return WindowPlacement
