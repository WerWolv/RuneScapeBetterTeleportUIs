local NativeMiniMenu = require("impl/interfaces/native/mini_menu")
local MapMenu = require("impl/interfaces/presentations/map_menu")
local backgrounds = require("definitions/backgrounds")
local teleportIcons = require("definitions/teleport_icons")
local wornItems = require("impl/worn_items")

local CombatBracelet = MapMenu.Create(NativeMiniMenu, "wornCombatBracelet")

local destinations = {
    [1] = { id = "warriors", point = { x = 239, y = 70 } },
    [2] = { id = "champions", point = { x = 336, y = 121 } },
    [3] = { id = "monastery", nameOverride = "Edgeville Monastery", point = { x = 297, y = 94 } },
    [4] = { id = "ranging", point = { x = 188, y = 107 } },
}

function CombatBracelet:Define()
    return {
        background = backgrounds.runescapeSurface,
        icons = teleportIcons.jewellery.goldDragonstone,
        openingSize = { rows = 14, columns = 110 },
        entries = wornItems.Entries({
            [id.Obj.JEWL_BRACELET_OF_COMBAT_1] = destinations,
            [id.Obj.JEWL_BRACELET_OF_COMBAT_2] = destinations,
            [id.Obj.JEWL_BRACELET_OF_COMBAT_3] = destinations,
            [id.Obj.JEWL_BRACELET_OF_COMBAT_4] = destinations,
            [id.Obj.JEWL_BRACELET_OF_COMBAT_CHARGED] = destinations,
        }),
    }
end

return CombatBracelet
