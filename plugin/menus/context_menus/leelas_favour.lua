local NativeMiniMenu = require("impl/interfaces/native/mini_menu")
local MapMenu = require("impl/interfaces/presentations/map_menu")
local backgrounds = require("definitions/backgrounds")
local teleportIcons = require("definitions/teleport_icons")
local wornItems = require("impl/worn_items")

local LeelasFavour = MapMenu.Create(NativeMiniMenu, "wornLeelasFavour")

local destinations = {
    [2] = { id = "imperial", icons = teleportIcons.menaphosFactions.imperial, point = { x = 402, y = 409 } },
    [3] = { id = "merchant", icons = teleportIcons.menaphosFactions.merchant, point = { x = 573, y = 213 } },
    [4] = { id = "port", icons = teleportIcons.menaphosFactions.port, point = { x = 544, y = 778 } },
    [5] = { id = "worker", icons = teleportIcons.menaphosFactions.worker, point = { x = 336, y = 168 } },
    -- The Soul Obelisk has no icon, so its option stays above the map.
    [7] = { id = "shiftingtombs", icons = teleportIcons.shiftingTombs, point = { x = 597, y = 409 } },
    [8] = { id = "sophanemslayerdungeon", icons = teleportIcons.sophanemSlayerDungeon, point = { x = 825, y = 494 } },
}

function LeelasFavour:Define()
    return {
        background = backgrounds.menaphos,
        noBackgroundCrop = true,
        openingSize = { rows = 18, columns = 80 },
        entries = wornItems.Entries({
            [id.Obj.QUEST_DESERT_LEELA_REWARD_BRACELET] = destinations,
        }),
    }
end

return LeelasFavour
