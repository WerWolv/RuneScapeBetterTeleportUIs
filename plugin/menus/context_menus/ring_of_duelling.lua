local NativeMiniMenu = require("impl/interfaces/native/mini_menu")
local MapMenu = require("impl/interfaces/presentations/map_menu")
local backgrounds = require("definitions/backgrounds")
local teleportIcons = require("definitions/teleport_icons")
local wornItems = require("impl/worn_items")

local RingOfDuelling = MapMenu.Create(NativeMiniMenu, "wornRingOfDuelling")

local destinations = {
    [1] = { id = "hetsoasis", point = { x = 369, y = 161 } },
    [2] = { id = "castlewars", point = { x = 110, y = 199 } },
    [3] = { id = "warforge", point = { x = 112, y = 276 } },
    [4] = { id = "fistofguthix", point = { x = 283, y = 111 } },
}

function RingOfDuelling:Define()
    return {
        background = backgrounds.runescapeSurface,
        icons = teleportIcons.jewellery.goldEmerald,
        openingSize = { rows = 14, columns = 110 },
        entries = wornItems.Entries({
            [id.Obj.RING_OF_DUELING_1] = destinations,
            [id.Obj.RING_OF_DUELING_2] = destinations,
            [id.Obj.RING_OF_DUELING_3] = destinations,
            [id.Obj.RING_OF_DUELING_4] = destinations,
            [id.Obj.RING_OF_DUELING_5] = destinations,
            [id.Obj.RING_OF_DUELING_6] = destinations,
            [id.Obj.RING_OF_DUELING_7] = destinations,
            [id.Obj.RING_OF_DUELING_8] = destinations,
            [id.Obj.RING_OF_DUELING_CHARGED] = destinations,
        }),
    }
end

return RingOfDuelling
