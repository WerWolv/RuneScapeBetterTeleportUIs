local NativeMiniMenu = require("impl/interfaces/native/mini_menu")
local MapMenu = require("impl/interfaces/presentations/map_menu")
local backgrounds = require("definitions/backgrounds")
local teleportIcons = require("definitions/teleport_icons")
local wornItems = require("impl/worn_items")

local GamesNecklace = MapMenu.Create(NativeMiniMenu, "wornGamesNecklace")

local destinations = {
    [1] = { id = "trollinvasion", point = { x = 247, y = 41 } },
    [2] = { id = "barbarianoutpost", point = { x = 147, y = 69 } },
    [3] = { id = "gamersgrotto", point = { x = 283, y = 111 } },
    [4] = { id = "agoroth", point = { x = 110, y = 304 } },
    [5] = { id = "corporealbeast", point = { x = 326, y = 30 } },
    [6] = { id = "burghderott", point = { x = 432, y = 165 } },
    [7] = { id = "tearsofguthix", point = { x = 341, y = 178 } },
}

function GamesNecklace:Define()
    return {
        background = backgrounds.runescapeSurface,
        icons = teleportIcons.jewellery.goldSapphire,
        openingSize = { rows = 14, columns = 110 },
        entries = wornItems.Entries({
            [id.Obj.NECKLACE_OF_MINIGAMES_1] = destinations,
            [id.Obj.NECKLACE_OF_MINIGAMES_2] = destinations,
            [id.Obj.NECKLACE_OF_MINIGAMES_3] = destinations,
            [id.Obj.NECKLACE_OF_MINIGAMES_4] = destinations,
            [id.Obj.NECKLACE_OF_MINIGAMES_5] = destinations,
            [id.Obj.NECKLACE_OF_MINIGAMES_6] = destinations,
            [id.Obj.NECKLACE_OF_MINIGAMES_7] = destinations,
            [id.Obj.NECKLACE_OF_MINIGAMES_8] = destinations,
            [id.Obj.NECKLACE_OF_MINIGAMES_CHARGED] = destinations,
        }),
    }
end

return GamesNecklace
