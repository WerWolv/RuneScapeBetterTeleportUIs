local NativeMiniMenu = require("impl/interfaces/native/mini_menu")
local MapMenu = require("impl/interfaces/presentations/map_menu")
local backgrounds = require("definitions/backgrounds")
local teleportIcons = require("definitions/teleport_icons")
local wornItems = require("impl/worn_items")

local TravellersNecklace = MapMenu.Create(NativeMiniMenu, "wornTravellersNecklace")

local destinations = {
    [1] = { id = "wizardstower", point = { x = 310, y = 170 } },
    [2] = { id = "outpost", point = { x = 130, y = 130 } },
    [3] = { id = "deserteagle", nameOverride = "Desert Eagle's Eyrie", point = { x = 400, y = 190 } },
}

function TravellersNecklace:Define()
    return {
        background = backgrounds.runescapeSurface,
        icons = teleportIcons.jewellery.silverJade,
        openingSize = { rows = 14, columns = 110 },
        entries = wornItems.Entries({
            [id.Obj.ENCHANTED_JADE_NECKLACE_NEW] = destinations,
            [id.Obj.ENCHANTED_JADE_NECKLACE_USED] = destinations,
            [id.Obj.ENCHANTED_JADE_NECKLACE_CHARGED] = destinations,
        }),
    }
end

return TravellersNecklace
