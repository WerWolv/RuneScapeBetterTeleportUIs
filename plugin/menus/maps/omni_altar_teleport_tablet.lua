local ModalChoiceMenu = require("impl/interfaces/native/modal_choice_menu")
local MapMenu = require("impl/interfaces/presentations/map_menu")
local backgrounds = require("definitions/backgrounds")
local teleportIcons = require("definitions/teleport_icons")
local OmniAltarTeleportTabletPage1 = MapMenu.Create(ModalChoiceMenu, "omniAltarTeleportTabletPage1")
local OmniAltarTeleportTabletPage2 = MapMenu.Create(ModalChoiceMenu, "omniAltarTeleportTabletPage2")

function OmniAltarTeleportTabletPage1:Define()
    return {
        title = "Runecrafting Altars",
        background = backgrounds.runescapeSurface,
        noBackgroundCrop = true,
        entries = {
            ["1. Blood altar"] = {
                id = "blood",
                icons = teleportIcons.runes.blood,
                point = {x = 468, y = 148},
            },
            ["2. Death altar"] = {
                id = "death",
                icons = teleportIcons.runes.death,
                point = {x = 134, y = 138},
            },
            ["3. Law altar"] = {
                id = "law",
                icons = teleportIcons.runes.law,
                point = {x = 238, y = 120},
            },
            ["4. Nature altar"] = {
                id = "nature",
                icons = teleportIcons.runes.nature,
                point = {x = 244, y = 222},
            },
            ["5. Astral altar"] = {
                id = "astral",
                icons = teleportIcons.runes.astral,
                point = {x = 29, y = 31},
            },
            ["6. Chaos altar"] = {
                id = "chaos",
                icons = teleportIcons.runes.chaos,
                point = {x = 297, y = 61},
            },
            ["7. Cosmic altar"] = {
                id = "cosmic",
                icons = teleportIcons.runes.cosmic,
                point = {x = 346, y = 182},
            },
            ["8. Body altar"] = {
                id = "body",
                icons = teleportIcons.runes.body,
                point = {x = 293, y = 104},
            },
            ["9. Fire altar"] = {
                id = "fire",
                icons = teleportIcons.runes.fire,
                point = {x = 371, y = 153},
            },
            ["0. More..."] = {
                id = "next",
                nameOverride = "Next",
                icons = teleportIcons.nextArrow,
                point = {x = 560 - 24, y = 290},
                hotkeyOffset = { x = -25, y = 0 },
            }
        },
    }
end

function OmniAltarTeleportTabletPage2:Define()
    return {
        title = "Runecrafting Altars",
        background = backgrounds.runescapeSurface,
        noBackgroundCrop = true,
        entries = {
            ["1. Earth altar"] = {
                id = "earth",
                icons = teleportIcons.runes.earth,
                point = {x = 370, y = 86},
            },
            ["2. Water altar"] = {
                id = "water",
                icons = teleportIcons.runes.water,
                point = {x = 333, y = 181},
            },
            ["3. Mind altar"] = {
                id = "mind",
                icons = teleportIcons.runes.mind,
                point = {x = 273, y = 85},
            },
            ["4. Air altar"] = {
                id = "air",
                icons = teleportIcons.runes.air,
                point = {x = 320, y = 111},
            },
            ["5. Back"] = {
                id = "back",
                nameOverride = "Next",
                icons = teleportIcons.nextArrow,
                point = {x = 560 - 24, y = 290},
                hotkeyOffset = { x = -25, y = 0 },
            }
        },
    }
end

return { OmniAltarTeleportTabletPage1, OmniAltarTeleportTabletPage2 }
