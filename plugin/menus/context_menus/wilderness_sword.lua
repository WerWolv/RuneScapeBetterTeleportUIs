local NativeMiniMenu = require("impl/interfaces/native/mini_menu")
local MapMenu = require("impl/interfaces/presentations/map_menu")
local backgrounds = require("definitions/backgrounds")
local teleportIcons = require("definitions/teleport_icons")
local wornItems = require("impl/worn_items")

local WildernessSword = MapMenu.Create(NativeMiniMenu, "wornWildernessSword")

local edgeville = { id = "edgeville", point = { x = 263, y = 805 } }
local herbPatch = { id = "herbpatch", point = { x = 359, y = 355 } }
local forinthry = { id = "forinthry", nameOverride = "Forinthry Dungeon", point = { x = 237, y = 657 } }
local agility = { id = "agility", point = { x = 106, y = 192 } }

-- Augmented swords use the first slot to check their charge.
local augmented = { [2] = edgeville, [3] = herbPatch, [4] = forinthry, [6] = agility }

function WildernessSword:Define()
    return {
        background = backgrounds.wilderness,
        icons = teleportIcons.lodestone.wilderness,
        openingSize = { rows = 18, columns = 80 },
        entries = wornItems.Entries({
            [id.Obj.ATWILD_REWARD_EASY] = { [1] = edgeville, [2] = herbPatch },
            [id.Obj.ATWILD_REWARD_MED] = { [1] = edgeville, [2] = herbPatch, [3] = forinthry },
            [id.Obj.ATWILD_REWARD_HARD] = { [1] = edgeville, [2] = herbPatch, [3] = forinthry },
            [id.Obj.ATWILD_REWARD_ELITE] = { [1] = edgeville, [2] = herbPatch, [3] = forinthry, [5] = agility },
            [id.Obj.ATWILD_REWARD_ELITE_AUGMENTED] = augmented,
            [id.Obj.ATWILD_REWARD_ELITE_AUGMENTED_UNCHARGED] = augmented,
        }),
    }
end

return WildernessSword
