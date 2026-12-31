local NativeMiniMenu = require("impl/interfaces/native/mini_menu")
local MapMenu = require("impl/interfaces/presentations/map_menu")
local backgrounds = require("definitions/backgrounds")
local teleportIcons = require("definitions/teleport_icons")
local wornItems = require("impl/worn_items")

local PassingBracelet = MapMenu.Create(NativeMiniMenu, "wornPassingBracelet")

local destinations = {
    [2] = { id = "gardens", nameOverride = "Hanging Gardens", point = { x = 737, y = 464 } },
    [3] = { id = "haunt", nameOverride = "Haunt on the Hill", point = { x = 709, y = 223 } },
    [4] = { id = "reflection", nameOverride = "Reflection Pool", point = { x = 555, y = 800 } },
}

function PassingBracelet:Define()
    return {
        background = backgrounds.cityOfUm,
        icons = teleportIcons.jewellery.ensouledMoonstone,
        noBackgroundCrop = true,
        openingSize = { rows = 18, columns = 80 },
        entries = wornItems.Entries({
            [id.Obj.MOONSTONE_PASSING_BRACELET] = destinations,
        }),
    }
end

return PassingBracelet
