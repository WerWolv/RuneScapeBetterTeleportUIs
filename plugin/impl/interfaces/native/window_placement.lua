local cleanup = require("impl/cleanup")

local WindowPlacement = {}
WindowPlacement.__index = WindowPlacement

local function center(window)
    local origin = window.xyGlobal
    return { x = origin.x + window.width / 2, y = origin.y + window.height / 2 }
end

function WindowPlacement.New(window, host, initialCenter, sharePosition)
    return setmetatable({
        window = window, host = host,
        windowParent = window.parent, hostParent = host.parent,
        center = initialCenter or center(window),
        sharePosition = sharePosition ~= false,
    }, WindowPlacement)
end

function WindowPlacement:GetCenter()
    local previous = self.displayCenter
    if previous ~= nil then
        local current = center(self.display)
        return {
            x = self.center.x + current.x - previous.x,
            y = self.center.y + current.y - previous.y,
        }
    end
    return self.center
end

-- Measure before resizing any ancestors. Native dragging moves the current
-- display; resizing alone keeps its centre, including across odd/even sizes.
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
    self.center = {
        x = requested.center.x + origin.x - requested.x,
        y = requested.center.y + origin.y - requested.y,
    }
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
