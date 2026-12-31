local NativeMiniMenu = require("impl/interfaces/native/mini_menu")
local MapMenu = require("impl/interfaces/presentations/map_menu")
local backgrounds = require("definitions/backgrounds")
local teleportIcons = require("definitions/teleport_icons")
local wornItems = require("impl/worn_items")

local LuckRings = MapMenu.Create(NativeMiniMenu, "wornLuckRings")

local miscellania = {
    id = "miscellania",
    icons = teleportIcons.jewellery.darkGoldOnyx,
    point = { x = 113, y = 17 },
}
local grandExchange = {
    id = "grandexchange",
    icons = teleportIcons.jewellery.darkGoldOnyx,
    point = { x = 329, y = 93 },
}
local keldagrim = {
    id = "keldagrim",
    icons = teleportIcons.jewellery.goldOnyx,
    point = { x = 204, y = 29 },
}
local hazelmere = {
    id = "hazelmere",
    icons = teleportIcons.jewellery.goldDiamond,
    point = { x = 120, y = 115 },
}
local dwarvenOutpost = {
    id = "outpost",
    icons = teleportIcons.jewellery.goldOnyx,
    point = { x = 154, y = 96 },
}

local fortune = { [1] = miscellania, [2] = grandExchange }
local dwarves = { [1] = miscellania, [2] = grandExchange, [3] = keldagrim, [5] = dwarvenOutpost }
local signet = { [1] = miscellania, [2] = grandExchange, [3] = keldagrim, [4] = hazelmere, [5] = dwarvenOutpost }

function LuckRings:Define()
    return {
        background = backgrounds.runescapeSurface,
        minimumMatches = 2,
        openingSize = { rows = 14, columns = 110 },
        entries = wornItems.Entries({
            [id.Obj.RING_OF_WEALTH_1] = fortune,
            [id.Obj.RING_OF_WEALTH_2] = fortune,
            [id.Obj.RING_OF_WEALTH_3] = fortune,
            [id.Obj.RING_OF_WEALTH_4] = fortune,
            [id.Obj.RING_OF_WEALTH_CHARGED] = fortune,
            [id.Obj.LUCKY_ONYX_RING] = fortune,
            [id.Obj.MOB_LUCKY_ONYX_RING] = fortune,
            [id.Obj.LUCKY_RING_DWARVES] = dwarves,
            [id.Obj.MOB_LUCKY_RING_DWARVES] = dwarves,
            [id.Obj.LUCKY_HAZELMERES_RING] = signet,
            [id.Obj.MOB_LUCKY_HAZELMERES_RING] = signet,
        }),
    }
end

return LuckRings
