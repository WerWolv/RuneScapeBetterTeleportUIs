local ModalChoiceMenu = require("impl/interfaces/native/modal_choice_menu")
local NativeLayout = require("impl/interfaces/native/native_layout")
local text = require("impl/text")

local SpiritTreeMenu = ModalChoiceMenu:Extend()
SpiritTreeMenu.interface = SpiritTreeMenu
SpiritTreeMenu.cacheNativeSnapshot = true
SpiritTreeMenu.interfaceName = "SPIRITTREE2 (" .. id.Interface.SPIRITTREE2 .. ")"
SpiritTreeMenu.nativeInterface = {
    trackedLayout = true,
    id = id.Interface.SPIRITTREE2,
    prefix = "SPIRITTREE2__",
    window = "SPIRITTREE_WINDOW",
    content = "SPIRITTREE_WINDOW_CONTENT",
    titleParent = "SPIRITTREE_WINDOW_BORDER",
    close = "SPIRITTREE_WINDOW_CLOSE_BUTTON",
    frame = { "SPIRITTREE_WINDOW_BACKGROUND", "SPIRITTREE_WINDOW_BORDER" },
    lastStaticID = 37,
    tooltipOwner = "click",
}

-- These static controls identify destinations; their sibling text supplies the
-- current shortcut. The native HUBS_LAYER retains all keyboard/action scripts.
-- Keep this fixed list in SPIRITTREE_TEXT/SPIRITTREE_COORD key order.
local destinations = {
    { id.Component.SPIRITTREE2__VILLAGE, id.Component.SPIRITTREE2__COM_12 },
    { id.Component.SPIRITTREE2__STRONGHOLD, id.Component.SPIRITTREE2__COM_14 },
    { id.Component.SPIRITTREE2__OURANIA, id.Component.SPIRITTREE2__COM_16 },
    { id.Component.SPIRITTREE2__GRANDEXCHANGE, id.Component.SPIRITTREE2__COM_18 },
    { id.Component.SPIRITTREE2__MOBILISINGARMIES, id.Component.SPIRITTREE2__COM_20 },
    { id.Component.SPIRITTREE2__PORTSARIM, id.Component.SPIRITTREE2__COM_22 },
    { id.Component.SPIRITTREE2__ETCETERIA, id.Component.SPIRITTREE2__COM_24 },
    { id.Component.SPIRITTREE2__BRIMHAVEN, id.Component.SPIRITTREE2__COM_26 },
    { id.Component.SPIRITTREE2__POISONWASTE, id.Component.SPIRITTREE2__COM_28 },
    { id.Component.SPIRITTREE2__ELFCITY, id.Component.SPIRITTREE2__ELFCITY_TEXT },
    { id.Component.SPIRITTREE2__MANOR_FARM, id.Component.SPIRITTREE2__MANOR_FARM_TEXT },
    { id.Component.SPIRITTREE2__POH, id.Component.SPIRITTREE2__POH_TEXT },
}

local function component(name)
    return ui.Interfaces:GetComponent(id.Component["SPIRITTREE2__" .. name])
end

function SpiritTreeMenu:ReadInterface()
    local window = component("SPIRITTREE_WINDOW")

    if window == nil or window.parent == nil or not window.visibleGlobal then
        return nil
    end

    local content = component("SPIRITTREE_WINDOW_CONTENT")
    local hubs, map = component("HUBS_LAYER"), component("WORLD_MAP")

    if content == nil or content.parent ~= window or hubs == nil or hubs.parent ~= content
        or map == nil or map.parent ~= content then
        self:ReportMatch({ "Not matched: missing Spirit Tree content, map or destination layer." })

        return nil
    end

    local rows = {}

    for index, destination in ipairs(destinations) do
        local click = ui.Interfaces:GetComponent(destination[1])
        local label = ui.Interfaces:GetComponent(destination[2])

        if click == nil or click.parent ~= hubs or click.type ~= ui.ComponentType.SPRITE
            or label == nil or label.parent ~= hubs or label.type ~= ui.ComponentType.LABEL then
            self:ReportMatch({ "Not matched: missing Spirit Tree control pair for " .. destination[1] .. "." })

            return nil
        end

        -- Include hidden destinations too, allowing availability to change live.
        local destinationID = index - 1
        local name = text.Clean(config.Enum.SPIRITTREE_TEXT:GetOutputValue(destinationID))
        rows[index] = {
            row = click,
            click = click,
            label = label,
            entryKey = destination[1],
            destinationID = destinationID,
            name = name,
            labels = { [name] = true },
            shortcut = text.Clean(label.content),
            index = index,
        }
    end

    return {
        window = window,
        content = content,
        hubs = hubs,
        map = map,
        nativeRows = rows,
        closeButton = component("SPIRITTREE_WINDOW_CLOSE_BUTTON"),
    }
end

-- Static children can be replaced while their modal host survives.
function SpiritTreeMenu:GetSnapshot()
    local snapshot = ModalChoiceMenu.GetSnapshot(self)

    if snapshot == nil then
        return nil
    end

    local current = snapshot.content.parent == snapshot.window
        and component("HUBS_LAYER") == snapshot.hubs and snapshot.hubs.parent == snapshot.content
        and component("WORLD_MAP") == snapshot.map and snapshot.map.parent == snapshot.content

    for index, destination in ipairs(destinations) do
        local row = snapshot.nativeRows[index]

        current = current and ui.Interfaces:GetComponent(destination[1]) == row.click and row.click.parent == snapshot.hubs
            and ui.Interfaces:GetComponent(destination[2]) == row.label and row.label.parent == snapshot.hubs
            and text.Clean(row.label.content) == row.shortcut
    end

    if not current then
        self:InvalidateSnapshot()

        return ModalChoiceMenu.GetSnapshot(self)
    end

    return snapshot
end

function SpiritTreeMenu:Matches(snapshot)
    -- A refreshed snapshot also carries new shortcut labels or artwork owners.
    return self.session ~= nil and self.session.menu.snapshot == snapshot
end

function SpiritTreeMenu:IsDisabled(row)
    return row.click.spriteID == id.Sprite.AIF_SPIRITTREE_MAP_2
        or ModalChoiceMenu.IsDisabled(self, row)
end

function SpiritTreeMenu:RefreshAvailability(snapshot)
    ModalChoiceMenu.RefreshAvailability(self, snapshot)

    -- Native script 9765 compares packed coordinates. The Lua var API can
    -- expose the source as a CoordGrid, so normalize both sides before comparing.
    local source = var.VarPlayer.SPIRITTREE_COORD.value

    if type(source) ~= "number" then
        source = source:ToPacked()
    end

    for _, row in ipairs(self.session.menu.rows) do
        local coordinate = config.Enum.SPIRITTREE_COORD:GetOutputValue(row.native.destinationID)

        if coordinate ~= nil and type(coordinate) ~= "number" then
            coordinate = coordinate:ToPacked()
        end

        row.currentLocation = source > 0 and source == coordinate
        row.disabled = row.disabled or row.currentLocation
    end
end

function SpiritTreeMenu:LayoutRowContainers(x, y, width, height)
    ModalChoiceMenu.LayoutRowContainers(self, x, y, width, height)

    local snapshot = self.session.menu.snapshot
    NativeLayout.Set(snapshot.map, "hidden", true)

    for _, row in ipairs(snapshot.nativeRows) do
        NativeLayout.Set(row.label, "alpha", 0)
        NativeLayout.Set(row.label, "clickthrough", true)
    end
end

return SpiritTreeMenu
