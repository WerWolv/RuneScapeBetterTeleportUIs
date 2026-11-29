local ModalChoiceMenu = require("impl/interfaces/native/modal_choice_menu")
local ModelSlotMenu = require("impl/interfaces/presentations/model_slot_menu")
local teleportIcons = require("definitions/teleport_icons")
local descriptions = require("definitions/descriptions")
local text = require("impl/text")
local SlayerCapePage1 = ModelSlotMenu.Create(ModalChoiceMenu, "slayerCapePage1")
local SlayerCapePage2 = ModelSlotMenu.Create(ModalChoiceMenu, "slayerCapePage2")

local distance = 400
local offset = {
    x = 0,
    y = 280,
}

local function description(slayerLevel, combatLevel, location)
    local result = ""

    if slayerLevel > 0 then
        result = result .. descriptions.LevelRequirement(slayerLevel, descriptions.SKILL.SLAYER)
    end

    if combatLevel > 0 then
        result = result .. descriptions.CombatLevel(combatLevel)
    end

    return result .. descriptions.Location(location)
end

local function cacheNames(definition)
    for npcID, entry in pairs(definition.entries) do
        if type(npcID) == "number" then
            entry.npcID = npcID
            entry.nativeLabel = entry.hotkey .. ". " .. text.Clean(config.NPC.FromID(npcID).name)
        end
    end
    return definition
end

function SlayerCapePage1:Define()
    return cacheNames({
        title = "Slayer Masters",
        showTitle = false,
        entries = {
            [id.NPC.BOUNTY_MANDRITH] = {
                id = "mandrith",
                hotkey = "1",
                animID = id.Seq.HUMAN_READY,
                viewDistance = 500,
                modelOffset = {
                    x = 0,
                    y = 250
                },
                description = description(95, 120, "Level 55 " .. descriptions.Sprite(id.Sprite.HEADICONS_PK_INTERFACE_7) .. " Wilderness")
            },
            [id.NPC.SLAYER_MASTER_8_DINO_ISLAND] = {
                id = "laniakea",
                hotkey = "2",
                animID = id.Seq.DINO_SLAYER_MASTER_IDLE,
                viewDistance = distance,
                modelOffset = offset,
                description = description(90, 120, "Xolo City, Anachronia")
            },
            [id.NPC.SLAYER_MASTER_7_IORWERTH] = {
                id = "morvran",
                hotkey = "3",
                animID = id.Seq.ELF_2014_SLAYER_MASTER_IDLE,
                viewDistance = distance,
                modelOffset = {
                    x = 0,
                    y = 240
                },
                description = description(85, 120, "Iorwerth Clan, Prifddinas")
            },
            [id.NPC.SLAYER_MASTER_6_KURADAL] = {
                id = "kuradal",
                hotkey = "4",
                animID = id.Seq.HUMAN_READY,
                viewDistance = distance,
                modelOffset = offset,
                description = description(75, 110, "Ancient Cavern")
            },
            [id.NPC.SLAYER_MASTER_5_LAPALOK] = {
                id = "lapalok",
                hotkey = "5",
                animID = id.Seq.HUMAN_READY,
                viewDistance = distance,
                modelOffset = offset,
                description = description(85, 100, "Shilo Village, Karamja")
            },
            [id.NPC.SLAYER_MASTER_5_DURADEL] = {
                id = "duradel",
                hotkey = "5",
                animID = id.Seq.HUMAN_READY,
                viewDistance = distance,
                modelOffset = offset,
                description = description(85, 100, "Shilo Village, Karamja")
            },
            [id.NPC.SMKI_SUMONA_MULTI] = {
                id = "sumona",
                hotkey = "6",
                animID = id.Seq.HUMAN_READY,
                viewDistance = distance,
                modelOffset = offset,
                description = description(35, 90, "Pollnivneach, Kharidian Desert")
            },
            [id.NPC.SLAYER_MASTER_4] = {
                id = "chealdar",
                hotkey = "7",
                animID = id.Seq.FAIRYKIT_FAIRY_QUEEN_READY,
                viewDistance = distance,
                modelOffset = {
                    x = 0,
                    y = 300,
                },
                description = description(0, 75, "Zanaris")
            },
            [id.NPC.SLAYER_MASTER_2_MAZCHNA] = {
                id = "mazchna",
                hotkey = "8",
                animID = id.Seq.HUMAN_READY,
                viewDistance = distance,
                modelOffset = offset,
                description = description(0, 50, "Canifis, Morytania")
            },
            [id.NPC.SLAYER_MASTER_2A_FORT_SLAYER] = {
                id = "raptor",
                hotkey = "9",
                animID = id.Seq.SIGHERO_RAPTOR_CASUAL_READY,
                viewDistance = distance,
                modelOffset = offset,
                description = description(10, 35, "Fort Forinthry")
            },
            ["0. Next page"] = {
                id = "next",
                anchor = "bottomRight",
                nameOverride = "Next",
                icons = teleportIcons.nextArrow,
            },
        },
    })
end

function SlayerCapePage2:Define()
    return cacheNames({
        title = "Slayer Masters",
        showTitle = false,
        entries = {
            [id.NPC.SLAYER_MASTER_3] = {
                id = "vannaka",
                hotkey = "1",
                animID = id.Seq.HUMAN_READY,
                viewDistance = distance,
                modelOffset = offset,
                description = description(0, 30, "Edgeville")
            },
            [id.NPC.SLAYER_MASTER_1A_JACQUELYN] = {
                id = "jacquelyn",
                hotkey = "2",
                animID = id.Seq.HUMAN_READY,
                viewDistance = distance,
                modelOffset = offset,
                description = description(0, 0, "Lumbridge")
            },
            [id.NPC.SLAYER_MASTER_1_SPRIA] = {
                id = "spria",
                hotkey = "3",
                animID = id.Seq.HUMAN_READY,
                viewDistance = distance,
                modelOffset = offset,
                description = description(0, 0, "Burthorpe")
            },
            [id.NPC.SLAYER_MASTER_1_TUREAL] = {
                id = "turael",
                hotkey = "3",
                animID = id.Seq.HUMAN_READY,
                viewDistance = distance,
                modelOffset = offset,
                description = description(0, 0, "Burthorpe")
            },
            ["4. Previous page"] = {
                id = "back",
                anchor = "bottomRight",
                nameOverride = "Next",
                icons = teleportIcons.nextArrow,
                point = { x = 100, y = 100 }
            }
        },
    })
end

return { SlayerCapePage1, SlayerCapePage2 }
