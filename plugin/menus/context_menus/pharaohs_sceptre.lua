local NativeMiniMenu = require("impl/interfaces/native/mini_menu")
local MapMenu = require("impl/interfaces/presentations/map_menu")
local backgrounds = require("definitions/backgrounds")
local descriptions = require("definitions/descriptions")
local teleportIcons = require("definitions/teleport_icons")
local wornItems = require("impl/worn_items")

local PharaohsSceptre = MapMenu.Create(NativeMiniMenu, "wornPharaohsSceptre")

local destinations = {
    [1] = {
        id = "pyramidpain",
        nameOverride = "Jalsavrah",
        icons = teleportIcons.magicCarpet.port,
        description = descriptions.Location("Pyramid Plunder"),
        point = { x = 176, y = 258 },
    },
    [2] = {
        id = "agility",
        nameOverride = "Jaleustrophos",
        icons = teleportIcons.magicCarpet.worker,
        description = descriptions.Location("Agility Pyramid"),
        point = { x = 227, y = 239 },
    },
    [3] = {
        id = "ancient",
        nameOverride = "Jaldraocht",
        icons = teleportIcons.magicCarpet.merchant,
        description = descriptions.Location("Azzanadra's Pyramid"),
        point = { x = 100, y = 190 },
    },
    -- Only available in the Sceptre of the Gods
    [4] = {
        id = "palace",
        nameOverride = "Jalkabir",
        icons = teleportIcons.magicCarpet.imperial,
        description = descriptions.Location("Menaphos Golden Palace"),
        point = { x = 71, y = 270 },
    },
}

function PharaohsSceptre:Define()
    return {
        background = backgrounds.desert,
        openingSize = { rows = 18, columns = 80 },
        entries = wornItems.Entries({
            [id.Obj.NTK_JEWELLED_SCEPTRE_1] = destinations,
            [id.Obj.NTK_JEWELLED_SCEPTRE_2] = destinations,
            [id.Obj.NTK_JEWELLED_SCEPTRE_3] = destinations,
            [id.Obj.NTK_JEWELLED_SCEPTRE_4] = destinations,
            [id.Obj.NTK_JEWELLED_SCEPTRE_5] = destinations,
            [id.Obj.NTK_JEWELLED_SCEPTRE_6] = destinations,
            [id.Obj.HLR4M_SCEPTRE] = destinations,
        }),
    }
end

return PharaohsSceptre
