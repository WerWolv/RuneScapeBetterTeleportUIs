local ModalChoiceMenu = require("impl/interfaces/native/modal_choice_menu")
local MapMenu = require("impl/interfaces/presentations/map_menu")
local backgrounds = require("definitions/backgrounds")
local teleportIcons = require("definitions/teleport_icons")
local GlobetrotterArmGuards = MapMenu.Create(ModalChoiceMenu, "globeTrotterArmGuards")
local descriptions = require("definitions/descriptions")

local function chargesRemaining(count)
    local noun = tonumber(count) == 1 and "scroll" or "scrolls"
    return descriptions.Text(string.format("%s %s %s remaining", count, descriptions.Sprite(id.Sprite.BP3_MISSION_ICON_CLUE_SCROLL), noun))
end

function GlobetrotterArmGuards:Define()
    return {
        title = "Teleport Scrolls",
        background = backgrounds.runescapeSurface,
        entries = {
            ["^1%. Grand Exchange%. %(([%d,]+)%)$"] = {
                id = "grandexchange",
                nameOverride = "Grand Exchange",
                description = chargesRemaining,
                point = {x = 328, y = 95},
                icons = teleportIcons.teleportScrolls.grandExchange,
            },
            ["^2%. Bandit Camp%. %(([%d,]+)%)$"] = {
                id = "banditcamp",
                nameOverride = "Bandit Camp",
                description = chargesRemaining,
                point = {x = 330, y = 232},
                icons = teleportIcons.teleportScrolls.banditCamp,
            },
            ["^3%. Clocktower%. %(([%d,]+)%)$"] = {
                id = "clocktower",
                nameOverride = "Clocktower",
                description = chargesRemaining,
                point = {x = 162, y = 159},
                icons = teleportIcons.teleportScrolls.clockTower,
            },
            ["^4%. Gu'Tanoth%. %(([%d,]+)%)$"] = {
                id = "gutanoth",
                nameOverride = "Gu'Tanoth",
                description = chargesRemaining,
                point = {x = 146, y = 212},
                icons = teleportIcons.teleportScrolls.guTanoth,
            },
            ["^5%. Lighthouse%. %(([%d,]+)%)$"] = {
                id = "lighthouse",
                nameOverride = "Lighthouse",
                description = chargesRemaining,
                point = {x = 141, y = 45},
                icons = teleportIcons.teleportScrolls.lighthouse,
            },
            ["^6%. Fort Forinthry%. %(([%d,]+)%)$"] = {
                id = "fortforinthry",
                nameOverride = "Fort Forinthry",
                description = chargesRemaining,
                point = {x = 380, y = 73},
                icons = teleportIcons.teleportScrolls.fortForinthry,
            },
            ["^7%. Miscellania%. %(([%d,]+)%)$"] = {
                id = "miscellania",
                nameOverride = "Miscellania",
                description = chargesRemaining,
                point = {x = 30, y = 35},
                icons = teleportIcons.teleportScrolls.miscellania,
            },
            ["^8%. Phoenix Lair%. %(([%d,]+)%)$"] = {
                id = "phoenixlair",
                nameOverride = "Phoenix Lair",
                description = chargesRemaining,
                point = {x = 81, y = 55},
                icons = teleportIcons.teleportScrolls.phoenixLair,
            },
            ["^9%. Pollnivneach%. %(([%d,]+)%)$"] = {
                id = "pollnivneach",
                nameOverride = "Pollnivneach",
                description = chargesRemaining,
                point = {x = 380, y = 235},
                icons = teleportIcons.teleportScrolls.pollnivneach,
            },
            ["^0%. Tai Bwo Wannai%. %(([%d,]+)%)$"] = {
                id = "taibwowannai",
                nameOverride = "Tai Bwo Wannai",
                description = chargesRemaining,
                point = {x = 223, y = 201},
                icons = teleportIcons.teleportScrolls.taiBwoWannai,
            },
        },
    }
end

return GlobetrotterArmGuards
