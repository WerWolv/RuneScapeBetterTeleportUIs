local NativeMiniMenu = require("impl/interfaces/native/mini_menu")
local MapMenu = require("impl/interfaces/presentations/map_menu")
local backgrounds = require("definitions/backgrounds")
local teleportIcons = require("definitions/teleport_icons")
local wornItems = require("impl/worn_items")

local EnlightenedAmulet = MapMenu.Create(NativeMiniMenu, "wornEnlightenedAmulet")

local destinations = {
    [1] = { id = "nexus", point = { x = 338, y = 181 } },
    [2] = { id = "graveyard", nameOverride = "Graveyard of Shadows", point = { x = 348, y = 45 } },
    [3] = { id = "banditcamp", nameOverride = "Bandit camp", point = { x = 336, y = 224 } },
}

function EnlightenedAmulet:Define()
    return {
        background = backgrounds.runescapeSurface,
        icons = teleportIcons.jewellery.silverTopaz,
        openingSize = { rows = 14, columns = 110 },
        entries = wornItems.Entries({
            [id.Obj.ENCHANTED_TOPAZ_AMULET_NEW] = destinations,
            [id.Obj.ENCHANTED_TOPAZ_AMULET_USED] = destinations,
            [id.Obj.ENCHANTED_TOPAZ_AMULET_CHARGED] = destinations,
        }),
    }
end

return EnlightenedAmulet
