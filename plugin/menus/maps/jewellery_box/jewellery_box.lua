local TeleportListMenu = require("impl/interfaces/native/teleport_list_menu")
local backgrounds = require("definitions/backgrounds")
local teleportIcons = require("definitions/teleport_icons")
local categoryMap = require("impl/interfaces/presentations/category_map_menu")
local categories = require("menus/maps/jewellery_box/categories")
local aliases = require("menus/maps/jewellery_box/aliases")
local text = require("impl/text")

local JewelleryBox = categoryMap.Create(TeleportListMenu, "jewelleryBox", categories, aliases)

local jewellery = {
    [id.DBRow.TELEPORT_LIST_CATEGORY_JEWELLERY_DUELLING] = teleportIcons.jewellery.goldEmerald,
    [id.DBRow.TELEPORT_LIST_CATEGORY_JEWELLERY_GAMES] = teleportIcons.jewellery.goldSapphire,
    [id.DBRow.TELEPORT_LIST_CATEGORY_JEWELLERY_RESPAWN] = teleportIcons.jewellery.silverJade,
    [id.DBRow.TELEPORT_LIST_CATEGORY_JEWELLERY_COMBAT] = teleportIcons.jewellery.goldDragonstone,
    [id.DBRow.TELEPORT_LIST_CATEGORY_JEWELLERY_ENLIGHTENED] = teleportIcons.jewellery.silverTopaz,
    [id.DBRow.TELEPORT_LIST_CATEGORY_JEWELLERY_SKILLS] = teleportIcons.jewellery.goldDragonstone,
    [id.DBRow.TELEPORT_LIST_CATEGORY_JEWELLERY_GLORY] = teleportIcons.jewellery.goldDragonstone,
    [id.DBRow.TELEPORT_LIST_CATEGORY_JEWELLERY_WEALTH] = teleportIcons.jewellery.goldDragonstone,
    [id.DBRow.TELEPORT_LIST_CATEGORY_JEWELLERY_SLAYING] = teleportIcons.jewellery.goldEnchantedGem,
}

local function destination(buttonID, x, y)
    return {
        id = buttonID,
        point = { x = x, y = y },
        categories = {},
    }
end

function JewelleryBox:Define()
    local entries = {
        [id.DBRow.TELEPORT_JEWELLERY_DUELLING_HET_OASIS] = destination("hetsoasis", 369, 161),
        [id.DBRow.TELEPORT_JEWELLERY_DUELLING_CASTLE_WARS] = destination("castlewars", 110, 199),
        [id.DBRow.TELEPORT_JEWELLERY_DUELLING_WARFORGE_DIGSITE] = destination("warforge", 112, 276),
        [id.DBRow.TELEPORT_JEWELLERY_DUELLING_FIST_GUTHIX] = destination("fistofguthix", 280, 111),
        [id.DBRow.TELEPORT_JEWELLERY_GAMES_TROLL_INVASION] = destination("trollinvasion", 247, 41),
        [id.DBRow.TELEPORT_JEWELLERY_GAMES_BARBARIAN_OUTPOST] = destination("barbarianoutpost", 147, 69),
        [id.DBRow.TELEPORT_JEWELLERY_GAMES_GAMER_GROTTO] = destination("gamersgrotto", 296, 111),
        [id.DBRow.TELEPORT_JEWELLERY_GAMES_AGOROTH] = destination("agoroth", 145, 300),
        [id.DBRow.TELEPORT_JEWELLERY_GAMES_CORP_BEAST] = destination("corporealbeast", 326, 30),
        [id.DBRow.TELEPORT_JEWELLERY_GAMES_BURGH_DE_ROTT] = destination("burghderott", 432, 165),
        [id.DBRow.TELEPORT_JEWELLERY_GAMES_TEARS_GUTHIX] = destination("tearsofguthix", 331, 173),
        [id.DBRow.TELEPORT_JEWELLERY_RESPAWN_LUMBRIDGE] = destination("lumbridge", 350, 177),
        [id.DBRow.TELEPORT_JEWELLERY_RESPAWN_FALADOR] = destination("falador", 275, 128),
        [id.DBRow.TELEPORT_JEWELLERY_RESPAWN_CAMELOT] = destination("camelot", 216, 93),
        [id.DBRow.TELEPORT_JEWELLERY_RESPAWN_SOUL_WARS] = destination("soulwars", 53, 275),
        [id.DBRow.TELEPORT_JEWELLERY_RESPAWN_BURTHORPE] = destination("burthorpe", 257, 73),
        [id.DBRow.TELEPORT_JEWELLERY_COMBAT_WARRIOR_GUILD] = destination("warriors", 239, 70),
        [id.DBRow.TELEPORT_JEWELLERY_COMBAT_CHAMPIONS_GUILD] = destination("champions", 336, 121),
        [id.DBRow.TELEPORT_JEWELLERY_COMBAT_EDGEVILLE_MONESTARY] = destination("monastery", 285, 80),
        [id.DBRow.TELEPORT_JEWELLERY_COMBAT_RANGING_GUILD] = destination("ranging", 188, 107),
        [id.DBRow.TELEPORT_JEWELLERY_ENLIGHTENED_NEXUS] = destination("nexus", 338, 191),
        [id.DBRow.TELEPORT_JEWELLERY_ENLIGHTENED_GRAVEYARD_SHADOWS] = destination("graveyard", 348, 45),
        [id.DBRow.TELEPORT_JEWELLERY_ENLIGHTENED_BANDIT_CAMP] = destination("banditcamp", 336, 224),
        [id.DBRow.TELEPORT_JEWELLERY_SKILLS_FISHING] = destination("fishing", 175, 123),
        [id.DBRow.TELEPORT_JEWELLERY_SKILLS_MINING] = destination("mining", 295, 135),
        [id.DBRow.TELEPORT_JEWELLERY_SKILLS_CRAFTING] = destination("crafting", 268, 147),
        [id.DBRow.TELEPORT_JEWELLERY_SKILLS_COOKING] = destination("cooking", 327, 105),
        [id.DBRow.TELEPORT_JEWELLERY_SKILLS_INVENTION] = destination("invention", 270, 97),
        [id.DBRow.TELEPORT_JEWELLERY_SKILLS_FARMING] = destination("farming", 193, 130),
        [id.DBRow.TELEPORT_JEWELLERY_SKILLS_RUNECRAFT] = destination("runecrafting", 310, 183),
        [id.DBRow.TELEPORT_JEWELLERY_GLORY_EDGEVILLE_BANK] = destination("edgeville", 302, 86),
        [id.DBRow.TELEPORT_JEWELLERY_GLORY_KARAMJA] = destination("karamja", 254, 181),
        [id.DBRow.TELEPORT_JEWELLERY_GLORY_DRAYNOR] = destination("draynor", 308, 156),
        [id.DBRow.TELEPORT_JEWELLERY_GLORY_ALKHARID] = destination("alkharid", 371, 196),
        [id.DBRow.TELEPORT_JEWELLERY_WEALTH_MISCELLANIA] = destination("miscellania", 113, 17),
        [id.DBRow.TELEPORT_JEWELLERY_WEALTH_GRAND_EXCHANGE] = destination("grandexchange", 329, 87),
        [id.DBRow.TELEPORT_JEWELLERY_SLAYING_SUMONA] = destination("sumona", 374, 234),
        [id.DBRow.TELEPORT_JEWELLERY_SLAYING_SLAYER_TOWER] = destination("slayertower", 404, 76),
        [id.DBRow.TELEPORT_JEWELLERY_SLAYING_FREMENNIK_DUNGEON] = destination("slayerdungeon", 220, 50),
        [id.DBRow.TELEPORT_JEWELLERY_SLAYING_TARN_LAIR] = destination("tarnslair", 413, 157),
    }

    for rowID, entry in pairs(entries) do
        entry.nativeLabel = text.Clean(config.DBRow.FromID(rowID):GetColumnValues(1)[1])
        entry.categoryKey = tostring(rowID)
    end
    -- Category rows supply their members as well as their localized names.
    for _, categoryID in ipairs(categories.builtins) do
        for _, value in ipairs(config.DBRow.FromID(categoryID):GetColumnValues(3)) do
            local rowID = type(value) == "number" and value or value.id
            local entry = entries[rowID]
            if entry ~= nil then
                entry.categories[#entry.categories + 1] = tostring(categoryID)
                entry.icons = jewellery[categoryID]
            end
        end
    end

    return {
        title = "Jewellery Box",
        showTeleportNames = false,
        background = backgrounds.runescapeSurface,
        noBackgroundCrop = true,
        sizeMultiplier = 1.85,
        entries = entries,
    }
end

return JewelleryBox
