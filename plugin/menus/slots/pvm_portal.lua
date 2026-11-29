local PvmPortalMenu = require("impl/interfaces/native/pvm_portal_menu")
local PortalSlotMenu = require("impl/interfaces/presentations/portal_slot_menu")
local matcher = require("impl/destination_matcher")
local modelSlotStyles = require("definitions/model_slot_styles")

local PvmPortal = PortalSlotMenu.Create(PvmPortalMenu, "pvmPortal")

function PvmPortal:RefreshAvailability(snapshot)
    PvmPortalMenu.RefreshAvailability(self, snapshot)
    for _, row in ipairs(self.session.menu.rows) do
        local obscured = row.disabled and row.assignedPortal == nil
        if row.obscured ~= obscured then
            row.obscured = obscured
            self:InvalidateVisualLayout()
        end
    end
end

function PvmPortal:GetDisplayName(row)
    if row.obscured then
        return "???"
    end
    return PvmPortalMenu.GetDisplayName(self, row)
end

function PvmPortal:GetDescription(row)
    if row.obscured then
        return row.destination.lockedDescription
    end
    return PvmPortalMenu.GetDescription(self, row)
end

function PvmPortal:Match(snapshot)
    local entries = self.definition.entries
    local knownLabels = {}
    for _, entry in pairs(entries) do
        knownLabels[entry.nativeLabel] = true
    end
    for _, row in ipairs(snapshot.nativeRows) do
        for name in pairs(row.labels) do
            if not knownLabels[name] then
                entries[name] = {
                    id = "unknown-" .. name:lower(),
                    placeholderText = "?",
                    placeholderFont = id.Font.NOTOSANS_BOLD_50,
                    nativeLabel = name,
                }
                knownLabels[name] = true
            end
        end
    end
    local match, reason = PvmPortalMenu.Match(self, snapshot)
    if match == nil then
        local lines = { "Destination matching failed: " .. tostring(reason), "Native destinations:" }
        for _, row in ipairs(snapshot.nativeRows) do
            lines[#lines + 1] = "  " .. matcher.LabelSummary(row.labels)
        end
        self:ReportMatch(lines)
    end
    return match, reason
end

local function npc(buttonID, npcID, animID, distance, offset)
    return {
        id = buttonID,
        npcID = npcID,
        animID = animID,
        viewDistance = distance or 1800,
        modelOffset = { x = 0, y = offset or 100 },
    }
end

function PvmPortal:Define()
    local entries = {
        [id.DBRow.PVM_HUB_PORTAL_HOTM] = npc("airut", id.NPC.HOTM_SLAYER_CREATURE_MELEE, id.Seq.HOTM_TUSKA_HARBINGER_KNUCKLES_IDLE, 800, 70),
        [id.DBRow.PVM_PORTAL_AMASCUT_BOSS] = npc("amascut", id.NPC.AMASCUT_BOSS, id.Seq.AMASCUT_BOSS_IDLE, 1000, 250),
        [id.DBRow.PVM_HUB_PORTAL_EGWD_WEN_BOSS] = npc("archglacor", id.NPC.EGWD_WEN_BOSS, id.Seq.EGWD_WEN_BOSS_GLACOR_IDLE, 7000, 100),
        [id.DBRow.PVM_HUB_PORTAL_ARAXXI] = npc("araxxi", id.NPC.SB_BOSS2, id.Seq.SB_SPIDER_BOSS_02_READY, 2400, 70),
        [id.DBRow.PVM_HUB_PORTAL_BARROWS] = npc("barrows", id.NPC.BARROWS_DHAROK, id.Seq.BARROW_DHAROK_READY, 650, 120),
        [id.DBRow.PVM_HUB_PORTAL_BORK] = npc("bork", id.NPC.DSD_BORK, id.Seq.QUEST_DSD_ORK_BOSS_READY, 1300, 120),
        [id.DBRow.PVM_HUB_PORTAL_ZILYANA] = npc("zilyana", id.NPC.GODWARS_SARADOMIN_AVATAR, id.Seq.GODWARS_SARADOMIN_READY, 700, 150),
        [id.DBRow.PVM_HUB_PORTAL_CORP_BEAST] = npc("corporealbeast", id.NPC.SUM2_SPIRIT_BEAST_CORPOREAL, id.Seq.SUM1_SPIRIT_BEAST_READY, 2500, 80),
        [id.DBRow.PVM_HUB_PORTAL_EGWD_BIK_BOSS] = npc("croesus", id.NPC.EGWD_BIK_BOSS, id.Seq.EGWD_BIK_BOSS_CROESUS_IDLE, 6000, 80),
        [id.DBRow.PVM_HUB_PORTAL_DAG_KINGS] = npc("dagannothkings", id.NPC.DAGCAVE_MELEE_BOSS, id.Seq.DAGANNOTH_KINGS_2016_UPDATE_MELEE_IDLE, 1800, 90),
        [id.DBRow.PVM_HUB_PORTAL_DUNGEON_DRAGONFORT] = npc("ed2", id.NPC.DUNGEON_DRAGONFORT_BOSS3, id.Seq.DUNGEON_WILDERNESS_ASTELLARN_IDLE, 2500, 40),
        [id.DBRow.PVM_PORTAL_STALKER_BOSS] = npc("mhekarnahz", id.NPC.STALKER_BOSS, id.Seq.STALKER_2022_IDLE, 3000, 80),
        [id.DBRow.PVM_HUB_PORTAL_FORT_BOSS_ZEMO_VORKATH] = npc("vorkath", id.NPC.FORT_BOSS_VORKATH, id.Seq.DRAGON_BOSS_VORKATH_IDLE, 2000, 60),
        [id.DBRow.PVM_HUB_PORTAL_GRAARDOR] = npc("graardor", id.NPC.GODWARS_BANDOS_AVATAR, id.Seq.GODWARS_GENERAL_GRAARDOR_2012_READY, 1500),
        [id.DBRow.PVM_PORTAL_BLOOD_KNIGHT_BOSS] = npc("ghrazi", id.NPC.BLOOD_KNIGHT_BOSS_LORD_GHRAZI, id.Seq.GHRAZI_LORD_IDLE, 1100, 170),
        [id.DBRow.PVM_HUB_PORTAL_MOLE] = npc("giantmole", id.NPC.MOLE2_GIANT, id.Seq.MOLE2_GIANT_MOLE_IDLE, 1200, 50),
        [id.DBRow.PVM_HUB_PORTAL_GLACOR] = npc("glacorcavern", id.NPC.MAH5_GLACOR, id.Seq.MAH5_GLACOR_READY, 1200, 80),
        [id.DBRow.PVM_HUB_PORTAL_SLISKE] = npc("gregorovic", id.NPC.GWD2_SLISKE_BOSS, id.Seq.GWD2_SLISKE_GENERAL_IDLE, 600, 170),
        [id.DBRow.PVM_HUB_PORTAL_HARAKEN] = npc("haraken", id.NPC.BPETS_HARAKEN, id.Seq.BOSSPETS_HARAKEN_IDLE, 400, 70),
        [id.DBRow.PVM_HUB_PORTAL_HELWYR] = npc("helwyr", id.NPC.GWD2_SEREN_BOSS, id.Seq.GWD2_SEREN_GENERAL_IDLE, 1600, 80),
        [id.DBRow.PVM_PORTAL_WENDLE_GIANT_BOSS] = npc("ivar", id.NPC.WENDLE_GIANT_BOSS, id.Seq.GIANT_STANDARD_IDLE, 800, 170),
        [id.DBRow.PVM_HUB_PORTAL_KK] = npc("kalphiteking", id.NPC.KK_KING_MELEE, id.Seq.KK_KALPHITE_KING_READY, 2000, 60),
        [id.DBRow.PVM_HUB_PORTAL_KQ] = npc("kalphitequeen", id.NPC.KALPHITE_QUEEN, id.Seq.KALPHITE_QUEEN_2014_READY, 1200, 60),
        [id.DBRow.PVM_HUB_PORTAL_EGWD_JAS_BOSS] = npc("kerapac", id.NPC.EGWD_JAS_BOSS, id.Seq.EGWD_JAS_BOSS_KERAPAC_IDLE_STAFF, 1200, 110),
        [id.DBRow.PVM_HUB_PORTAL_KBD] = npc("kbd", id.NPC.KING_DRAGON, id.Seq.DRAGON_UPDATE_2012_KBD_READY, 2400, 90),
        [id.DBRow.PVM_HUB_PORTAL_KREEARRA] = npc("kreearra", id.NPC.GODWARS_ARMADYL_AVATAR, id.Seq.GODWARS_KREE_ARRA_2012_READY, 1600, 100),
        [id.DBRow.PVM_HUB_PORTAL_KRIL] = npc("kril", id.NPC.GODWARS_ZAMORAK_AVATAR, id.Seq.RAND_BOSS_DEMON_GHAN_KO_READY, 1800, 140),
        [id.DBRow.PVM_HUB_PORTAL_LEGIONES] = npc("legiones", id.NPC.ASC_LEGIO_1, id.Seq.ASC_LEGIO_IDLE, 600, 200),
        [id.DBRow.PVM_HUB_PORTAL_RAID_MAZCAB] = npc("mazcab", id.NPC.RAID1_BEASTMASTER, id.Seq.TUSKA_RAIDS_BEASTMASTER_IDLE, 2000, 80),
        [id.DBRow.PVM_HUB_PORTAL_NEX] = npc("nex", id.NPC.GODWARS2_ZAROS_AVATAR, id.Seq.GODWARS_NEX_2012_READY, 800, 150),
        [id.DBRow.PVM_HUB_PORTAL_QBD] = npc("qbd", id.NPC.QBD2_BOSS, id.Seq.QBD2_QBD_READY, 6000, 40),
        [id.DBRow.PVM_HUB_PORTAL_DINO_BOSS] = npc("raksha", id.NPC.DINO_BOSS, id.Seq.DINO_BOSS_IDLE, 3200, 130),
        [id.DBRow.PVM_HUB_PORTAL_RASIAL_FORT] = npc("rasial", id.NPC.RASIAL_FORT_CHAMBER_RASIAL, id.Seq.COMBAT_2012_CASUAL_UNARMED_IDLE, 600, 190),
        [id.DBRow.PVM_HUB_PORTAL_REXKINGS] = npc("rexmatriarchs", id.NPC.REXKINGS_MELEE_BOSS, id.Seq.BIG_GAME_TYRANNOSAUR_IDLE, 2600, 170),
        [id.DBRow.PVM_HUB_PORTAL_REBIRTH_SANCTUM] = npc("sanctumofrebirth", id.NPC.RAID_REBIRTH1_SLAYER_MASTER_BOSS, id.Seq.RAID_REBIRTH1_SLAYER_MASTER_BOSS_IDLE, 1200, 140),
        [id.DBRow.PVM_HUB_PORTAL_DUNGEON_ULTHVEN] = npc("ed3", id.NPC.DUNGEON_ULTHVEN_BOSS3, id.Seq.DUNGEON_ULTHVEN_AMBASSADOR_IDLE, 1300, 190),
        [id.DBRow.PVM_PORTAL_WENDLE_HEDGEHOG_BOSS] = npc("silverquill", id.NPC.WENDLE_HEDGEHOG_BOSS, id.Seq.WENDLE_HEDGEHOG_BOSS_IDLE, 800, 40),
        [id.DBRow.PVM_HUB_PORTAL_SOLAK] = npc("solak", id.NPC.NATURE_BOSS_MAIN, id.Seq.NATURE_BOSS_SOLAK_IDLE, 2000, 160),
        [id.DBRow.PVM_HUB_PORTAL_TELOS] = npc("telos", id.NPC.GWD2_SOLO_BOSS, id.Seq.GWD2_SOLO_BOSS_IDLE, 2000, 180),
        [id.DBRow.PVM_HUB_PORTAL_DUNGEON_AMINISHI] = npc("ed1", id.NPC.DUNGEON_AMINISHI_BOSS3_NORMAL, id.Seq.DUNGEON_AMINISHI_EVIL_SEIRYU_HEAD_IDLE, 6000, 60),
        [id.DBRow.PVM_HUB_PORTAL_ELIDINIS_BOSS] = npc("gateofelidinis", id.NPC.ELIDINIS_BOSS, id.Seq.ELIDINIS_BOSS_IDLE, 3200, 150),
        [id.DBRow.PVM_HUB_PORTAL_MENAPHOS_SLAYER_BOSS] = npc("magister", id.NPC.MENAPHOS_SLAYER_BOSS, id.Seq.MENAPHOS_OREB_IDLE, 500, 180),
        [id.DBRow.PVM_HUB_PORTAL_EGWD_ZAMORAK_BOSS] = npc("ed4", id.NPC.EGWD_ZAMORAK_BOSS, id.Seq.ZAMORAK_IDLE, 2000, 210),
        [id.DBRow.PVM_HUB_PORTAL_TWINDEMONS] = npc("twinfuries", id.NPC.GWD2_ZAM_BOSS_MELEE, id.Seq.GWD2_ZAMORAK_GENERAL_BLACK_IDLE, 1000, 140),
        [id.DBRow.PVM_HUB_PORTAL_EGWD_FUL_BOSS] = npc("zuk", id.NPC.EGWD_FUL_BOSS_SHOWDOWN, id.Seq.EGWD_FUL_BOSS_IDLE, 2000, 200),
        [id.DBRow.PVM_HUB_PORTAL_JAD] = npc("jad", id.NPC.TZHAAR_FIGHTCAVE_SWARM_BOSS, id.Seq.TZHAAR_UPDATE_TZTOK_JAD_BAK_READY, 2400),
        [id.DBRow.PVM_HUB_PORTAL_TDS] = npc("tormenteddemons", id.NPC.LUC2_UNDEAD_DEMON_01_MELEE_PRAY_MELEE, id.Seq.LUC2_UNDEAD_DEMON_READY, 1500, 100),
        [id.DBRow.PVM_HUB_PORTAL_VINDICTA] = npc("vindicta", id.NPC.GWD2_ZAROS_BOSS_MOUNTED, id.Seq.GWD2_ZAROS_GENERAL_DRAGON_IDLE, 1200, 160),
        [id.DBRow.PVM_HUB_PORTAL_VORAGO] = npc("vorago", id.NPC.LRC2_BOSS, id.Seq.BOSS2_BOSS_IDLE, 3000, 150),
    }

    self:ConfigureDestinations(entries)

    return {
        title = "Boss Portal Destination",
        portalLabels = { "L", "R", "M" },
        columns = 5,
        rows = 3,
        scrollable = true,
        showLabels = true,
        overlayLabels = true,
        rightInset = 6,
        labelStyle = {
            font = id.Font.NOTOSANS_SEMIBOLD_11,
            backgroundRGBA = 0x140F0AA0,
            inset = 6, paddingX = 4, paddingY = 2,
        },
        slotStyles = {
            normal = modelSlotStyles.normal,
            hovered = modelSlotStyles.hovered,
            disabled = {
                modelAlpha = 0.4, modelBrightness = -10000.00,
                backgroundAlpha = 0.4, backgroundRGB = 0xC0C0C0,
                labelAlpha = 0.6, labelRGBA = 0x9D978AFF,
            },
            assigned = {
                modelAlpha = 1, modelBrightness = 1,
                backgroundAlpha = 1, backgroundRGB = 0xFFE9A3,
                labelAlpha = 1, labelRGBA = modelSlotStyles.normal.labelRGBA,
            },
        },
        sizeMultiplier = 1.75,
        entries = entries,
    }
end

return PvmPortal
