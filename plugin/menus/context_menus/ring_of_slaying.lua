local NativeMiniMenu = require("impl/interfaces/native/mini_menu")
local MapMenu = require("impl/interfaces/presentations/map_menu")
local backgrounds = require("definitions/backgrounds")
local teleportIcons = require("definitions/teleport_icons")
local wornItems = require("impl/worn_items")

local RingOfSlaying = MapMenu.Create(NativeMiniMenu, "wornRingOfSlaying")

local destinations = {
    [2] = { id = "sumona", nameOverride = "Pollnivneach", point = { x = 374, y = 234 } },
    [3] = { id = "slayertower", point = { x = 404, y = 76 } },
    [4] = { id = "slayerdungeon", point = { x = 220, y = 50 } },
    [5] = { id = "tarnslair", point = { x = 416, y = 157 } },
}

function RingOfSlaying:Define()
    return {
        background = backgrounds.runescapeSurface,
        icons = teleportIcons.jewellery.goldEnchantedGem,
        openingSize = { rows = 14, columns = 110 },
        entries = wornItems.Entries({
            [id.Obj.SMKI_RING_OF_SLAYING_1] = destinations,
            [id.Obj.SMKI_RING_OF_SLAYING_2] = destinations,
            [id.Obj.SMKI_RING_OF_SLAYING_3] = destinations,
            [id.Obj.SMKI_RING_OF_SLAYING_4] = destinations,
            [id.Obj.SMKI_RING_OF_SLAYING_5] = destinations,
            [id.Obj.SMKI_RING_OF_SLAYING_6] = destinations,
            [id.Obj.SMKI_RING_OF_SLAYING_7] = destinations,
            [id.Obj.SMKI_RING_OF_SLAYING_8] = destinations,
            [id.Obj.SMKI_RING_OF_SLAYING_CHARGED] = destinations,
        }),
    }
end

return RingOfSlaying
