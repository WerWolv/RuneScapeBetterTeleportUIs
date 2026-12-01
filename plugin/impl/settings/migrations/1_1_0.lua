local Categories = require("impl/teleport_categories")
local migration = {}

-- These are the canonical English names persisted before cache IDs were used.
-- Keep this mapping independent of localized labels and future menu changes.
local jewellery = {
    ["Het's Oasis"] = id.DBRow.TELEPORT_JEWELLERY_DUELLING_HET_OASIS,
    ["Castle Wars"] = id.DBRow.TELEPORT_JEWELLERY_DUELLING_CASTLE_WARS,
    ["Warforge Dig Site"] = id.DBRow.TELEPORT_JEWELLERY_DUELLING_WARFORGE_DIGSITE,
    ["Fist of Guthix"] = id.DBRow.TELEPORT_JEWELLERY_DUELLING_FIST_GUTHIX,
    ["Troll Invasion"] = id.DBRow.TELEPORT_JEWELLERY_GAMES_TROLL_INVASION,
    ["Barbarian Outpost"] = id.DBRow.TELEPORT_JEWELLERY_GAMES_BARBARIAN_OUTPOST,
    ["Gamers' Grotto"] = id.DBRow.TELEPORT_JEWELLERY_GAMES_GAMER_GROTTO,
    ["Agoroth"] = id.DBRow.TELEPORT_JEWELLERY_GAMES_AGOROTH,
    ["Corporeal Beast"] = id.DBRow.TELEPORT_JEWELLERY_GAMES_CORP_BEAST,
    ["Burgh de Rott"] = id.DBRow.TELEPORT_JEWELLERY_GAMES_BURGH_DE_ROTT,
    ["Tears of Guthix"] = id.DBRow.TELEPORT_JEWELLERY_GAMES_TEARS_GUTHIX,
    ["Lumbridge Castle"] = id.DBRow.TELEPORT_JEWELLERY_RESPAWN_LUMBRIDGE,
    ["Falador Castle"] = id.DBRow.TELEPORT_JEWELLERY_RESPAWN_FALADOR,
    ["Camelot"] = id.DBRow.TELEPORT_JEWELLERY_RESPAWN_CAMELOT,
    ["Soul Wars"] = id.DBRow.TELEPORT_JEWELLERY_RESPAWN_SOUL_WARS,
    ["Burthorpe bank"] = id.DBRow.TELEPORT_JEWELLERY_RESPAWN_BURTHORPE,
    ["Warriors' Guild"] = id.DBRow.TELEPORT_JEWELLERY_COMBAT_WARRIOR_GUILD,
    ["Champions' Guild"] = id.DBRow.TELEPORT_JEWELLERY_COMBAT_CHAMPIONS_GUILD,
    ["Edgeville Monastery"] = id.DBRow.TELEPORT_JEWELLERY_COMBAT_EDGEVILLE_MONESTARY,
    ["Ranging Guild"] = id.DBRow.TELEPORT_JEWELLERY_COMBAT_RANGING_GUILD,
    ["The Nexus"] = id.DBRow.TELEPORT_JEWELLERY_ENLIGHTENED_NEXUS,
    ["Graveyard of Shadows"] = id.DBRow.TELEPORT_JEWELLERY_ENLIGHTENED_GRAVEYARD_SHADOWS,
    ["Bandit Camp"] = id.DBRow.TELEPORT_JEWELLERY_ENLIGHTENED_BANDIT_CAMP,
    ["Fishing Guild"] = id.DBRow.TELEPORT_JEWELLERY_SKILLS_FISHING,
    ["Mining Guild"] = id.DBRow.TELEPORT_JEWELLERY_SKILLS_MINING,
    ["Crafting Guild"] = id.DBRow.TELEPORT_JEWELLERY_SKILLS_CRAFTING,
    ["Cooking Guild"] = id.DBRow.TELEPORT_JEWELLERY_SKILLS_COOKING,
    ["Invention Guild"] = id.DBRow.TELEPORT_JEWELLERY_SKILLS_INVENTION,
    ["Farming Guild"] = id.DBRow.TELEPORT_JEWELLERY_SKILLS_FARMING,
    ["Runecrafting Guild"] = id.DBRow.TELEPORT_JEWELLERY_SKILLS_RUNECRAFT,
    ["Edgeville bank"] = id.DBRow.TELEPORT_JEWELLERY_GLORY_EDGEVILLE_BANK,
    ["Karamja"] = id.DBRow.TELEPORT_JEWELLERY_GLORY_KARAMJA,
    ["Draynor Village"] = id.DBRow.TELEPORT_JEWELLERY_GLORY_DRAYNOR,
    ["Al Kharid"] = id.DBRow.TELEPORT_JEWELLERY_GLORY_ALKHARID,
    ["Miscellania"] = id.DBRow.TELEPORT_JEWELLERY_WEALTH_MISCELLANIA,
    ["Grand Exchange"] = id.DBRow.TELEPORT_JEWELLERY_WEALTH_GRAND_EXCHANGE,
    ["Sumona in Pollnivneach"] = id.DBRow.TELEPORT_JEWELLERY_SLAYING_SUMONA,
    ["Morytania Slayer Tower"] = id.DBRow.TELEPORT_JEWELLERY_SLAYING_SLAYER_TOWER,
    ["Fremennik Dungeon"] = id.DBRow.TELEPORT_JEWELLERY_SLAYING_FREMENNIK_DUNGEON,
    ["Tarn's Lair"] = id.DBRow.TELEPORT_JEWELLERY_SLAYING_TARN_LAIR,
}

local nexus = {
    ["South Feldip Hills"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_SOUTH_FELDIP_HILLS,
    ["Varrock"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_VARROCK,
    ["Grand Exchange"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_VARROCK_GRAND_EXCHANGE,
    ["North-East Varrock"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_VARROCK_NORTH_ALTAR,
    ["Lumbridge"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_LUMBRIDGE,
    ["Falador"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_FALADOR,
    ["Camelot"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_CAMELOT,
    ["Seers' Village"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_CAMELOT_SEERS_VILLAGE,
    ["Ardougne"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_ARDOUGNE,
    ["Watchtower"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_WATCHTOWER,
    ["Yanille"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_WATCHTOWER_YANILLE,
    ["Trollheim"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_TROLLHEIM,
    ["God Wars Dungeon"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_GOD_WARS_DUNGEON,
    ["The Heart of Gielinor"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_THE_HEART,
    ["Ape Atoll"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_APE_ATOLL,
    ["Paddewwa"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_PADDEWWA,
    ["Senntisten"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_SENNTISTEN,
    ["Kharyrll"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_KHARYRLL,
    ["Lassar"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_LASSAR,
    ["Dareeyak"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_DAREEYAK,
    ["Carrallangar"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_CARRALLANGAR,
    ["Annakarl"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_ANNAKARL,
    ["Ghorrock"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_GHORROCK,
    ["Moonclan"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_MOONCLAN,
    ["Ourania"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_OURANIA,
    ["South Falador"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_SOUTH_FALADOR,
    ["Waterbirth"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_WATERBIRTH,
    ["Barbarian"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_BARBARIAN,
    ["North Ardougne"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_NORTH_ARDOUGNE,
    ["Khazard"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_KHAZARD,
    ["Fishing Guild"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_FISHING_GUILD,
    ["Catherby"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_CATHERBY,
    ["Ice Plateau"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_ICE_PLATEAU,
    ["Trollheim Farm"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_TROLLHEIM_FARM,
    ["Taverley"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_TAVERLEY,
    ["Western Kharazi Jungle"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_WESTERN_KHARAZI_JUNGLE,
    ["Mountain Camp"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_MOUNTAIN_CAMP,
    ["North-western Anachronia"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_NORTH_WESTERN_ANACHRONIA,
    ["Eastern Anachronia"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_EASTERN_ANACHRONIA,
    ["Northern Lost Grove"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_NORTHERN_LOST_GROVE,
    ["Wendlewick"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_WENDLEWICK,
    ["Marigold Farm"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_WENDLEWICK_FARM,
    ["Mazcab"] = id.DBRow.CONSTRUCTION_HOUSE_PORTAL_NEXUS_MAZCAB,
}

local jewelleryCategories = {
    duelling = id.DBRow.TELEPORT_LIST_CATEGORY_JEWELLERY_DUELLING,
    games = id.DBRow.TELEPORT_LIST_CATEGORY_JEWELLERY_GAMES,
    respawn = id.DBRow.TELEPORT_LIST_CATEGORY_JEWELLERY_RESPAWN,
    combat = id.DBRow.TELEPORT_LIST_CATEGORY_JEWELLERY_COMBAT,
    enlightened = id.DBRow.TELEPORT_LIST_CATEGORY_JEWELLERY_ENLIGHTENED,
    skills = id.DBRow.TELEPORT_LIST_CATEGORY_JEWELLERY_SKILLS,
    glory = id.DBRow.TELEPORT_LIST_CATEGORY_JEWELLERY_GLORY,
    wealth = id.DBRow.TELEPORT_LIST_CATEGORY_JEWELLERY_WEALTH,
    slaying = id.DBRow.TELEPORT_LIST_CATEGORY_JEWELLERY_SLAYING,
}

local function migrateCategories(key, mapping)
    local value = PersistentDB:GetString(key)
    if value == nil then
        return
    end

    local data = Categories.Parse(value)
    local changed = false
    for _, category in ipairs(data.entries) do
        local destinations = {}
        for name, selected in pairs(category.destinations) do
            local rowID = mapping[name]
            destinations[rowID and tostring(rowID) or name] = selected
            changed = changed or rowID ~= nil
        end
        category.destinations = destinations
    end

    -- Preserve unknown destinations and avoid rewriting already-migrated data.
    if changed then
        assert(PersistentDB:SetString(key, Categories.Serialize(data)), "Unable to migrate " .. key)
    end
end

function migration.Run()
    local oldKey, newKey = "showTirannwnQuiverChargesOnGem", "tirannwnQuiverChargesDisplay"
    local previous = PersistentDB:GetBool(oldKey)
    if type(previous) == "boolean" then
        -- Preserve any selection already made using the new three-way setting.
        if not PersistentDB:CheckExists(newKey) then
            assert(PersistentDB:SetString(newKey, previous and "gem" or "default"), "Unable to migrate quiver display setting")
        end
        assert(PersistentDB:Delete(oldKey), "Unable to remove migrated quiver setting")
    end

    migrateCategories("jewelleryBoxCustomCategories", jewellery)
    migrateCategories("nexusCustomCategories", nexus)

    local selected = PersistentDB:GetString("jewelleryBoxCategory")
    local rowID = jewelleryCategories[selected]
    if rowID ~= nil then
        assert(PersistentDB:SetString("jewelleryBoxCategory", tostring(rowID)), "Unable to migrate jewellery box category")
    end
end

return migration
