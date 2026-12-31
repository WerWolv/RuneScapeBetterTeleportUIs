local NativeMiniMenu = require("impl/interfaces/native/mini_menu")
local MapMenu = require("impl/interfaces/presentations/map_menu")
local backgrounds = require("definitions/backgrounds")
local descriptions = require("definitions/descriptions")
local teleportIcons = require("definitions/teleport_icons")
local wornItems = require("impl/worn_items")

local SixthAgeCircuit = MapMenu.Create(NativeMiniMenu, "wornSixthAgeCircuit")

local destinations = {
    [1] = {
        id = "guthixshrine",
        description = descriptions.Location("Legends Guild, Ardougne") .. descriptions.Text("Automatons"),
        point = { x = 190, y = 130 },
    },
    [2] = {
        id = "worldgate",
        description = descriptions.Location("West of the Arandar Pass Gate"),
        point = { x = 100, y = 125 },
    },
    [3] = {
        id = "guthixmemorial",
        nameOverride = "Memorial to Guthix",
        description = descriptions.Location("Piscatoris") .. descriptions.Text("Hall of Memories"),
        point = { x = 75, y = 70 },
    },
    [4] = {
        id = "guthixtemple",
        description = descriptions.Location("Chasm of Tears, Lumbridge") .. descriptions.Text("Tormented Demons"),
        point = { x = 340, y = 180 },
    },
}

function SixthAgeCircuit:Define()
    return {
        background = backgrounds.runescapeSurface,
        icons = teleportIcons.jewellery.sixthAgeCircuit,
        openingSize = { rows = 14, columns = 110 },
        entries = wornItems.Entries({
            [id.Obj.TSD_RING] = destinations,
        }),
    }
end

return SixthAgeCircuit
