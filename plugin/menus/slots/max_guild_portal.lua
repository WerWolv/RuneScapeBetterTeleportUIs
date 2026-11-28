local MaxGuildPortalMenu = require("impl/interfaces/native/max_guild_portal_menu")
local PortalSlotMenu = require("impl/interfaces/presentations/portal_slot_menu")
local modelSlotStyles = require("definitions/model_slot_styles")

local MaxGuildPortal = PortalSlotMenu.Create(MaxGuildPortalMenu, "maxGuildPortal")

function MaxGuildPortal:GetDescription(row)
    if row.disabled and row.assignedPortal == nil then
        return row.destination.lockedDescription
    end
    return MaxGuildPortalMenu.GetDescription(self, row)
end

local function model(modelID, distance, offset)
    return {
        modelID = modelID,
        viewDistance = distance,
        modelOffset = { x = 0, y = offset },
    }
end

local function npc(npcID, animID, distance, offset)
    return {
        npcID = npcID,
        animID = animID,
        viewDistance = distance,
        modelOffset = { x = 0, y = offset },
    }
end

function MaxGuildPortal:Define()
    local entries = {
        -- Keys of ELF_MAX_SKILL_PORTAL_NAMES, not indices in the sorted picker.
        [1] = model(id.Model.CRYSTAL_TREE, 2500, 60),
        [2] = npc(id.NPC.JARO_MUTATED_JADINKO_MALE, id.Seq.JARO_JARDINKO_ADULT_READY, 800, 90),
        [3] = npc(id.NPC.LFM_GOLD_NYMPH, id.Seq.LFM_NYMPH_READY, 600, 150),
        [4] = npc(id.NPC.LRC_ROCK_CREATURE_MELEE, id.Seq.LRC_ROCK_CREATURE_MELEE_READY, 1500, 50),
        [5] = npc(id.NPC.DIV_WISP9, id.Seq.DIV_WISP_READY_WALK, 500, 120),
        [6] = npc(id.NPC.DIV_WISP10, id.Seq.DIV_WISP_READY_WALK, 500, 120),
        [7] = npc(id.NPC.DIV_WISP11, id.Seq.DIV_WISP_READY_WALK, 500, 120),
        [8] = npc(id.NPC.DIV_WISP12, id.Seq.DIV_WISP_READY_WALK, 500, 120),
        [9] = npc(id.NPC.TRH203_RUNESPAN_CREATURE_NEBULA, nil, 600, 80),
        [10] = npc(id.NPC.JMOD_SPIRIT_TREE_TRANSMOG, nil, 2300, 50),
        [11] = model(id.Model.NATURAL_MUSHROOMS_FAIRY_RING, 350, 40),
        [12] = npc(id.NPC.II_IMPLING_TYPE_10, id.Seq.II_IMPLING_READY, 300, 350),
        [13] = npc(id.NPC.ECWF_LEAPING_FISH, id.Seq.ECWF_URCHIN_BIG_IDLE, 1000, 0),
        [14] = model(id.Model.INVENT_WORKBENCH, 1300, 60),
        [15] = model(id.Model.MENAPHOS_ACACIA_TREE_VIP_01, 3400, 30),
        [16] = npc(id.NPC.DSF_JELLYFISH_HIGH_BAD, id.Seq.DSF_JELLYFISH_SWIM_IDLE_RAISED, 800, -30),
        [17] = model(id.Model.JUNGLE_VINES_MONKEY_IDOL, 1000, 50),
        [18] = npc(id.NPC.POF_ANIMAL_PAVOSAURUS_REX_BASIC, id.Seq.BIG_GAME_TYRANNOSAUR_IDLE, 2600, 150),
    }

    for key, entry in pairs(entries) do
        entry.nativeLabel = config.Enum.ELF_MAX_SKILL_PORTAL_NAMES:GetOutputValue(key)
    end

    return {
        title = "Max Guild Portal Destination",
        portalLabels = { "L", "R", "B" },
        columns = 6,
        rows = 3,
        showLabels = true,
        overlayLabels = true,
        labelStyle = {
            font = id.Font.NOTOSANS_SEMIBOLD_11,
            backgroundRGBA = 0x140F0AA0,
            inset = 6, paddingX = 4, paddingY = 2,
        },
        slotStyles = {
            normal = modelSlotStyles.normal,
            hovered = modelSlotStyles.hovered,
            disabled = modelSlotStyles.disabled,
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

return MaxGuildPortal
