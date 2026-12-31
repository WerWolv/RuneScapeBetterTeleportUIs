local NativeMiniMenu = require("impl/interfaces/native/mini_menu")
local MapMenu = require("impl/interfaces/presentations/map_menu")
local backgrounds = require("definitions/backgrounds")
local teleportIcons = require("definitions/teleport_icons")
local wornItems = require("impl/worn_items")

local AmuletOfGlory = MapMenu.Create(NativeMiniMenu, "wornAmuletOfGlory")

local destinations = {
    [1] = { id = "edgeville", point = { x = 302, y = 86 } },
    [2] = { id = "karamja", point = { x = 254, y = 181 } },
    [3] = { id = "draynor", point = { x = 308, y = 156 } },
    [4] = { id = "alkharid", point = { x = 371, y = 196 } },
}

function AmuletOfGlory:Define()
    return {
        background = backgrounds.runescapeSurface,
        icons = teleportIcons.jewellery.goldDragonstone,
        openingSize = { rows = 17, columns = 110 },
        entries = wornItems.Entries({
            [id.Obj.AMULET_OF_GLORY_1] = destinations,
            [id.Obj.AMULET_OF_GLORY_2] = destinations,
            [id.Obj.AMULET_OF_GLORY_3] = destinations,
            [id.Obj.AMULET_OF_GLORY_4] = destinations,
            [id.Obj.AMULET_OF_GLORY_CHARGED] = destinations,
            [id.Obj.TRAIL_AMULET_OF_GLORY_1] = destinations,
            [id.Obj.TRAIL_AMULET_OF_GLORY_2] = destinations,
            [id.Obj.TRAIL_AMULET_OF_GLORY_3] = destinations,
            [id.Obj.TRAIL_AMULET_OF_GLORY_4] = destinations,
        }),
    }
end

return AmuletOfGlory
