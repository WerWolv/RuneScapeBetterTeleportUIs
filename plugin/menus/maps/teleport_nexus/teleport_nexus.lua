local PortalNexusMenu = require("impl/interfaces/native/portal_nexus_menu")
local backgrounds = require("definitions/backgrounds")
local descriptions = require("definitions/descriptions")
local categoryMap = require("impl/interfaces/presentations/category_map_menu")
local categories = require("menus/maps/teleport_nexus/categories")
local text = require("impl/text")

local TeleportNexus = categoryMap.Create(PortalNexusMenu, "teleportNexus", categories)

local function destination(x, y, category)
    return {
        point = { x = x, y = y },
        categories = { category or "standard" },
    }
end

function TeleportNexus:Define()
    local entries = {
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_SOUTH_FELDIP_HILLS] = destination(115, 275),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_VARROCK] = destination(351, 105),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_VARROCK_GRAND_EXCHANGE] = destination(333, 92),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_VARROCK_NORTH_ALTAR] = destination(362, 80),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_LUMBRIDGE] = destination(340, 170),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_FALADOR] = destination(272, 117),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_CAMELOT] = destination(211, 82),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_CAMELOT_SEERS_VILLAGE] = destination(185, 81),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_ARDOUGNE] = destination(167, 139),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_WATCHTOWER] = destination(158, 177),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_WATCHTOWER_YANILLE] = destination(180, 181),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_TROLLHEIM] = destination(265, 33),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_GOD_WARS_DUNGEON] = destination(270, 12),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_THE_HEART] = destination(380, 272),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_APE_ATOLL] = destination(207, 295),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_PADDEWWA] = destination(310, 80, "ancient"),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_SENNTISTEN] = destination(379, 110, "ancient"),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_KHARYRLL] = destination(423, 87, "ancient"),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_LASSAR] = destination(282, 91, "ancient"),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_DAREEYAK] = destination(296, 47, "ancient"),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_CARRALLANGAR] = destination(348, 44, "ancient"),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_ANNAKARL] = destination(386, 16, "ancient"),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_GHORROCK] = destination(294, 16, "ancient"),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_MOONCLAN] = destination(20, 18, "lunar"),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_OURANIA] = destination(128, 157, "lunar"),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_SOUTH_FALADOR] = destination(285, 148, "lunar"),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_WATERBIRTH] = destination(155, 15, "lunar"),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_BARBARIAN] = destination(147, 69, "lunar"),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_NORTH_ARDOUGNE] = destination(164, 118, "lunar"),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_KHAZARD] = destination(185, 158, "lunar"),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_FISHING_GUILD] = destination(170, 95, "lunar"),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_CATHERBY] = destination(229, 104, "lunar"),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_ICE_PLATEAU] = destination(316, 16, "lunar"),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_TROLLHEIM_FARM] = destination(250, 49, "lunar"),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_TAVERLEY] = destination(257, 97),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_WESTERN_KHARAZI_JUNGLE] = destination(234, 248, "lunar"),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_MOUNTAIN_CAMP] = destination(229, 29, "lunar"),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_NORTH_WESTERN_ANACHRONIA] = destination(472, 12),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_EASTERN_ANACHRONIA] = destination(540, 10),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_NORTHERN_LOST_GROVE] = destination(15, 180),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_WENDLEWICK] = destination(550, 125),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_WENDLEWICK_FARM] = destination(568, 148),
        [id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_MAZCAB] = destination(310, 265),
    }

    for rowID, entry in pairs(entries) do
        entry.nativeLabel = text.Clean(config.DBRow.FromID(rowID):GetColumnValues(2)[1])
        entry.categoryKey = tostring(rowID)
        local spell, location = entry.nativeLabel:match("^(.-)%s+%((.-)%)$")
        entry.description = location and descriptions.Location(location) or nil
        entry.nameOverride = spell
    end

    return {
        title = "Portal Nexus",
        showTeleportNames = false,
        background = backgrounds.runescapeSurfaceFull,
        noBackgroundCrop = true,
        sizeMultiplier = 2,
        icons = {
            size = 32,
            hoveredSize = 36,
            shadowColor = 0x00000099,
            shadowColorHovered = 0x000000CC,
        },
        entries = entries,
    }
end

-- Column 3 references the spell Struct, including variants sharing the same spell.
function TeleportNexus:GetCategoryIcon(entry)
    local row = config.DBRow.FromID(tonumber(entry.categoryKey))
    local spellValue = row:GetColumnValues(3)[1]
    local spell = type(spellValue) == "number" and config.Struct.FromID(spellValue) or spellValue
    local sprite = spell:GetParamValue(config.Param.COMBATV2_ABILITY_ICON)
    return { sprite = type(sprite) == "number" and sprite or sprite.id }
end

return TeleportNexus
