local NativeMiniMenu = require("impl/interfaces/native/mini_menu")
local MapMenu = require("impl/interfaces/presentations/map_menu")
local backgrounds = require("definitions/backgrounds")
local teleportIcons = require("definitions/teleport_icons")
local wornItems = require("impl/worn_items")

local TokKulZo = MapMenu.Create(NativeMiniMenu, "wornTokKulZo")

function TokKulZo:Define()
    return {
        background = backgrounds.tzhaarCity,
        icons = teleportIcons.tokKulZo,
        noBackgroundCrop = true,
        openingSize = { rows = 14, columns = 110 },
        entries = wornItems.Entries({
            [id.Obj.TZHAAR2_REWARD_RING] = {
                [1] = { id = "plaza", point = { x = 512, y = 116 } },
                [2] = { id = "pit", point = { x = 211, y = 481 } },
                [3] = { id = "cave", point = { x = 276, y = 224 } },
                [4] = { id = "kiln", point = { x = 800, y = 90 } },
                [5] = { id = "cauldron", point = { x = 972, y = 250 } },
            },
        }),
    }
end

return TokKulZo
