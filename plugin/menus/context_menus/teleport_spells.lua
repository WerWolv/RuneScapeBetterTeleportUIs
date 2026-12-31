local NativeMiniMenu = require("impl/interfaces/native/mini_menu")
local MapMenu = require("impl/interfaces/presentations/map_menu")
local backgrounds = require("definitions/backgrounds")
local text = require("impl/text")

-- Spells with several destinations, which have to be unlocked and are then listed in the
-- spell's right-click menu. Entries are named after these options, without the spell's name.
local function spellMenu(key, spell, sprite, entries)
    local SpellMenu = MapMenu.Create(NativeMiniMenu, key)

    function SpellMenu:Define()
        return {
            background = backgrounds.runescapeSurfaceFull,
            -- Keep the normal menu until there is something to choose from.
            minimumMatches = 2,
            openingSize = { rows = 14, columns = 80 },
            icons = {
                sprite = sprite,
                size = 32,
                hoveredSize = 36,
                shadowColor = 0x00000099,
                shadowColorHovered = 0x000000CC,
            },
            entries = entries,
        }
    end

    -- Options read "<destination> <spell>".
    function SpellMenu:GetOptionName(option)
        local name = config.Struct.FromID(spell):GetParamValue(config.Param.COMBATV2_ABILITY_NAME)

        return text.RemoveSuffix(option, " " .. text.Clean(name))
    end

    return SpellMenu
end

return {
    spellMenu("varrockTeleport", id.Struct.MAGIC_TELEPORT_VARROCK, id.Sprite.SPELL_ICON_STANDARD_TELEPORT_VARROCK, {
        ["Cast"] = { hidden = true },
        ["Varrock"] = { id = "varrock", nameOverride = "Varrock Fountain", point = { x = 351, y = 105 } },
        ["Grand Exchange"] = { id = "varrock-ge", point = { x = 333, y = 92 } },
        ["North Altar"] = { id = "varrock-church", point = { x = 362, y = 80 } },
    }),
    spellMenu("camelotTeleport", id.Struct.MAGIC_TELEPORT_CAMELOT, id.Sprite.SPELL_ICON_STANDARD_TELEPORT_CAMELOT, {
        ["Cast"] = { hidden = true },
        ["Camelot"] = { id = "camelot", point = { x = 211, y = 82 } },
        ["Seers' Village"] = { id = "camelot-seers", point = { x = 185, y = 81 } },
    }),
    spellMenu("watchtowerTeleport", id.Struct.MAGIC_TELEPORT_WATCHTOWER, id.Sprite.SPELL_ICON_STANDARD_TELEPORT_WATCHTOWER, {
        ["Cast"] = { hidden = true },
        ["Watchtower"] = { id = "watchtower", point = { x = 158, y = 177 } },
        ["Yanille"] = { id = "watchtower-yanille", point = { x = 180, y = 181 } },
    }),
    spellMenu("wendlewickTeleport", id.Struct.MAGIC_TELEPORT_WENDLEWICK, id.Sprite.SPELL_ICON_STANDARD_TELEPORT_WENDLEWICK, {
        ["Cast"] = { hidden = true },
        ["Wendlewick"] = { id = "wendlewick", point = { x = 550, y = 125 } },
        ["Marigold Farm"] = { id = "wendlewick-marigold", point = { x = 568, y = 148 } },
    }),
}
