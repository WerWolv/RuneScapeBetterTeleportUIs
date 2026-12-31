local NativeMiniMenu = require("impl/interfaces/native/mini_menu")
local MapMenu = require("impl/interfaces/presentations/map_menu")
local backgrounds = require("definitions/backgrounds")
local teleportIcons = require("definitions/teleport_icons")
local wornItems = require("impl/worn_items")

local UnderworldGrimoire = MapMenu.Create(NativeMiniMenu, "wornUnderworldGrimoire")

local destinations = {
    [1] = { id = "smithy", icons = teleportIcons.umSmithyTeleport, point = { x = 616, y = 377 } },
    [2] = { id = "ritualsite", icons = teleportIcons.underworldTeleport, point = { x = 96, y = 590 } },
    [3] = { id = "ungael", icons = teleportIcons.ungaelTeleport, point = { x = 170, y = 165 } },
    [4] = { id = "lupe", icons = teleportIcons.lupeTeleport, point = { x = 371, y = 417 } },
}

function UnderworldGrimoire:Define()
    return {
        background = backgrounds.cityOfUm,
        noBackgroundCrop = true,
        -- The first tier only teleports to the smithy.
        minimumMatches = 2,
        openingSize = { rows = 21, columns = 80 },
        entries = wornItems.Entries({
            [id.Obj.ATUM_REWARD_EASY] = destinations,
            [id.Obj.ATUM_REWARD_MED] = destinations,
            [id.Obj.ATUM_REWARD_HARD] = destinations,
            [id.Obj.ATUM_REWARD_ELITE] = destinations,
        }),
    }
end

return UnderworldGrimoire
