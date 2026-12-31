local NativeMiniMenu = require("impl/interfaces/native/mini_menu")
local MapMenu = require("impl/interfaces/presentations/map_menu")
local backgrounds = require("definitions/backgrounds")
local teleportIcons = require("definitions/teleport_icons")
local wornItems = require("impl/worn_items")

local SkillsNecklace = MapMenu.Create(NativeMiniMenu, "wornSkillsNecklace")

local destinations = {
    [1] = { id = "fishing", icons = teleportIcons.skillCursor.fishing, point = { x = 175, y = 123 } },
    [2] = { id = "mining", icons = teleportIcons.skillCursor.mining, point = { x = 295, y = 135 } },
    [3] = { id = "crafting", icons = teleportIcons.skillCursor.crafting, point = { x = 268, y = 147 } },
    [4] = { id = "cooking", icons = teleportIcons.skillCursor.cooking, point = { x = 327, y = 110 } },
    [5] = { id = "invention", icons = teleportIcons.skillCursor.inventionDiscover, point = { x = 278, y = 103 } },
    [6] = { id = "farming", icons = teleportIcons.skillCursor.farming, point = { x = 190, y = 130 } },
    [7] = { id = "runecrafting", icons = teleportIcons.skillCursor.runecrafting, point = { x = 315, y = 187 } },
}

function SkillsNecklace:Define()
    return {
        background = backgrounds.runescapeSurface,
        openingSize = { rows = 14, columns = 110 },
        entries = wornItems.Entries({
            [id.Obj.JEWL_NECKLACE_OF_SKILLS_1] = destinations,
            [id.Obj.JEWL_NECKLACE_OF_SKILLS_2] = destinations,
            [id.Obj.JEWL_NECKLACE_OF_SKILLS_3] = destinations,
            [id.Obj.JEWL_NECKLACE_OF_SKILLS_4] = destinations,
            [id.Obj.JEWL_NECKLACE_OF_SKILLS_CHARGED] = destinations,
        }),
    }
end

return SkillsNecklace
