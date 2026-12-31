local NativeMiniMenu = require("impl/interfaces/native/mini_menu")
local MapMenu = require("impl/interfaces/presentations/map_menu")
local backgrounds = require("definitions/backgrounds")
local teleportIcons = require("definitions/teleport_icons")
local wornItems = require("impl/worn_items")

local RingOfRespawn = MapMenu.Create(NativeMiniMenu, "wornRingOfRespawn")

local destinations = {
    [1] = { id = "lumbridge", point = { x = 343, y = 177 } },
    [2] = { id = "falador", point = { x = 271, y = 118 } },
    [3] = { id = "camelot", point = { x = 216, y = 93 } },
    [4] = { id = "soulwars", point = { x = 58, y = 267 } },
    [5] = { id = "burthorpe", point = { x = 257, y = 73 } },
}

function RingOfRespawn:Define()
    return {
        background = backgrounds.runescapeSurface,
        icons = teleportIcons.jewellery.silverJade,
        openingSize = { rows = 14, columns = 110 },
        entries = wornItems.Entries({
            [id.Obj.ENCHANTED_JADE_RING_NEW] = destinations,
            [id.Obj.ENCHANTED_JADE_RING_USED] = destinations,
            [id.Obj.ENCHANTED_JADE_RING_CHARGED] = destinations,
        }),
    }
end

return RingOfRespawn
