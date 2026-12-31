local NativeMiniMenu = require("impl/interfaces/native/mini_menu")
local MapMenu = require("impl/interfaces/presentations/map_menu")
local backgrounds = require("definitions/backgrounds")
local teleportIcons = require("definitions/teleport_icons")
local wornItems = require("impl/worn_items")

local DigsitePendant = MapMenu.Create(NativeMiniMenu, "wornDigsitePendant")

local destinations = {
    [1] = { id = "digsite", point = { x = 220, y = 260 } },
    [2] = { id = "senntisten", point = { x = 322, y = 44 } },
    [3] = { id = "exam", point = { x = 255, y = 508 } },
}

function DigsitePendant:Define()
    return {
        background = backgrounds.digsite,
        icons = teleportIcons.jewellery.goldRuby,
        noBackgroundCrop = true,
        openingSize = { rows = 20, columns = 80 },
        entries = wornItems.Entries({
            [id.Obj.NECKLACE_OF_DIGSITE_1] = destinations,
            [id.Obj.NECKLACE_OF_DIGSITE_2] = destinations,
            [id.Obj.NECKLACE_OF_DIGSITE_3] = destinations,
            [id.Obj.NECKLACE_OF_DIGSITE_4] = destinations,
            [id.Obj.NECKLACE_OF_DIGSITE_5] = destinations,
            [id.Obj.NECKLACE_OF_DIGSITE_CHARGED] = destinations,
        }),
    }
end

return DigsitePendant
