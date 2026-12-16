local ModalChoiceMenu = require("impl/interfaces/native/modal_choice_menu")
local MapMenu = require("impl/interfaces/presentations/map_menu")
local backgrounds = require("definitions/backgrounds")
local teleportIcons = require("definitions/teleport_icons")
local resize = require("impl/utils").Resize

local CrystalTeleportSeed = MapMenu.Create(ModalChoiceMenu, "crystalTeleportSeed")
local CrystalTeleportSeedPrifddinas = MapMenu.Create(ModalChoiceMenu, "crystalTeleportSeedPrifddinas")

function CrystalTeleportSeed:Define()
    return {
        title = "Tirannwn",
        background = backgrounds.tirannwn,
        noBackgroundCrop = true,
        entries = {
            ["1. Lletya"] = {
                id = "lletya",
                point = {x = 348, y = 207},
                icons = teleportIcons.elfcityTeleport[0],
            },
            ["2. Temple of Light"] = {
                id = "templeoflight",
                point = {x = 430, y = 125},
                icons = teleportIcons.elfcityTeleport[4],
                possiblyMissing = true
            },
            -- Clan icons occupy the eight compass sectors around (272, 81), radius 46.
            ["^%d+%. Amlodd %(Prifddinas%)$"] = {
                id = "amlodd",
                nameOverride = "Amlodd",
                point = {x = 230, y = 63},
                icons = teleportIcons.elfClans.amlodd,
                hotkeyOffset = {x = 18, y = -10},
                possiblyMissing = true
            },
            ["^%d+%. Cadarn %(Prifddinas%)$"] = {
                id = "cadarn",
                nameOverride = "Cadarn",
                point = {x = 314, y = 99},
                icons = teleportIcons.elfClans.cadarn,
                hotkeyOffset = {x = 20, y = -10},
                possiblyMissing = true
            },
            ["^%d+%. Crwys %(Prifddinas%)$"] = {
                id = "crwys",
                nameOverride = "Crwys",
                point = {x = 314, y = 63},
                icons = teleportIcons.elfClans.crwys,
                hotkeyOffset = {x = 20, y = -20},
                possiblyMissing = true
            },
            ["^%d+%. Hefin %(Prifddinas%)$"] = {
                id = "hefin",
                nameOverride = "Hefin",
                point = {x = 254, y = 29},
                icons = teleportIcons.elfClans.hefin,
                hotkeyOffset = {x = 12, y = -20},
                possiblyMissing = true
            },
            ["^%d+%. Iorwerth %(Prifddinas%)$"] = {
                id = "iorwerth",
                nameOverride = "Iorwerth",
                point = {x = 254, y = 133},
                icons = teleportIcons.elfClans.iorwerth,
                hotkeyOffset = {x = 12, y = -20},
                possiblyMissing = true
            },
            ["^%d+%. Ithell %(Prifddinas%)$"] = {
                id = "ithell",
                nameOverride = "Ithell",
                point = {x = 230, y = 99},
                icons = teleportIcons.elfClans.ithell,
                hotkeyOffset = {x = 20, y = -10},
                possiblyMissing = true
            },
            ["^%d+%. Meilyr %(Prifddinas%)$"] = {
                id = "meilyr",
                nameOverride = "Meilyr",
                point = {x = 290, y = 29},
                icons = teleportIcons.elfClans.meilyr,
                hotkeyOffset = {x = 16, y = -20},
                possiblyMissing = true
            },
            ["^%d+%. Trahaearn %(Prifddinas%)$"] = {
                id = "trahaearn",
                nameOverride = "Trahaearn",
                point = {x = 290, y = 133},
                icons = teleportIcons.elfClans.trahaearn,
                hotkeyOffset = {x = 8, y = -20},
                possiblyMissing = true
            },
        },
    }
end

function CrystalTeleportSeedPrifddinas:Define()
    return {
        title = "Prifddinas",
        background = backgrounds.prifddinas,
        noBackgroundCrop = true,
        entries = {
            ["1. Amlodd (Prifddinas)"] = {
                id = "amlodd",
                nameOverride = "Amlodd",
                point = {x = 230, y = 63},
                icons = resize(teleportIcons.elfClans.amlodd, 64),
                hotkeyOffset = {x = 20, y = -24},
            },
            ["2. Cadarn (Prifddinas)"] = {
                id = "cadarn",
                nameOverride = "Cadarn",
                point = {x = 314, y = 99},
                icons = resize(teleportIcons.elfClans.cadarn, 64),
                hotkeyOffset = {x = 24, y = -24},
            },
            ["3. Crwys (Prifddinas)"] = {
                id = "crwys",
                nameOverride = "Crwys",
                point = {x = 314, y = 63},
                icons = resize(teleportIcons.elfClans.crwys, 64),
                hotkeyOffset = {x = 24, y = -24},
            },
            ["4. Hefin (Prifddinas)"] = {
                id = "hefin",
                nameOverride = "Hefin",
                point = {x = 254, y = 39},
                icons = resize(teleportIcons.elfClans.hefin, 64),
                hotkeyOffset = {x = 24, y = -24},
            },
            ["5. Iorwerth (Prifddinas)"] = {
                id = "iorwerth",
                nameOverride = "Iorwerth",
                point = {x = 254, y = 123},
                icons = resize(teleportIcons.elfClans.iorwerth, 64),
                hotkeyOffset = {x = 24, y = -24},
            },
            ["6. Ithell (Prifddinas)"] = {
                id = "ithell",
                nameOverride = "Ithell",
                point = {x = 230, y = 99},
                icons = resize(teleportIcons.elfClans.ithell, 64),
                hotkeyOffset = {x = 24, y = -24},
            },
            ["7. Meilyr (Prifddinas)"] = {
                id = "meilyr",
                nameOverride = "Meilyr",
                point = {x = 290, y = 39},
                icons = resize(teleportIcons.elfClans.meilyr, 64),
                hotkeyOffset = {x = 24, y = -24},
            },
            ["8. Trahaearn (Prifddinas)"] = {
                id = "trahaearn",
                nameOverride = "Trahaearn",
                point = {x = 290, y = 123},
                icons = resize(teleportIcons.elfClans.trahaearn, 64),
                hotkeyOffset = {x = 16, y = -24},
            },
        },
    }
end


return { CrystalTeleportSeed, CrystalTeleportSeedPrifddinas }
