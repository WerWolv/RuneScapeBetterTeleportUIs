local NativeMiniMenu = require("impl/interfaces/native/mini_menu")
local MapMenu = require("impl/interfaces/presentations/map_menu")
local backgrounds = require("definitions/backgrounds")
local teleportIcons = require("definitions/teleport_icons")
local wornItems = require("impl/worn_items")

local DelversAnklet = MapMenu.Create(NativeMiniMenu, "wornDelversAnklet")

local destinations = {
    [2] = { id = "brimhavendungeon", point = { x = 209, y = 172 } },
    [3] = { id = "fremennikslayerdungeon", point = { x = 200, y = 30 } },
    [4] = { id = "polyporedungeon", point = { x = 398, y = 144 } },
}

function DelversAnklet:Define()
    return {
        background = backgrounds.runescapeSurface,
        icons = teleportIcons.jewellery.platinumDragonstone,
        openingSize = { rows = 14, columns = 110 },
        entries = wornItems.Entries({
            [id.Obj.PLATINUM_DELVERS_ANKLET] = destinations,
            [id.Obj.PLATINUM_DELVERS_ANKLET_USED] = destinations,
            [id.Obj.PLATINUM_DELVERS_ANKLET_CHARGED] = destinations,
        }),
    }
end

return DelversAnklet
