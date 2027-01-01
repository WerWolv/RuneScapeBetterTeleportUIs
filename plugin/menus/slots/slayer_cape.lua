local ModalChoiceMenu = require("impl/interfaces/native/modal_choice_menu")
local MapMenu = require("impl/interfaces/presentations/map_menu")
local ModelSlotMenu = require("impl/interfaces/presentations/model_slot_menu")
local backgrounds = require("definitions/backgrounds")
local teleportIcons = require("definitions/teleport_icons")
local descriptions = require("definitions/descriptions")
local settings = require("impl/settings")
local text = require("impl/text")

-- Create a page that is shown as a slot menu or a map, depending on the setting
local function createPage(key)
    local slots, map = ModelSlotMenu.Create(ModalChoiceMenu, key), MapMenu.Create(ModalChoiceMenu, key)

    local function selected()
        local value = settings.Get("slayerCapeInterfaceStyle")
        if value == "map" then return map end
        if value == "slots" then return slots end
        return nil
    end

    for _, class in ipairs({ slots, map }) do
        function class:Matches(snapshot)
            return getmetatable(self) == selected() and ModalChoiceMenu.Matches(self, snapshot)
        end

        function class:Match(snapshot)
            local presentation = selected()

            if getmetatable(self) ~= presentation then
                -- The setting changed. Only the previous presentation can clean up after itself.
                if self.session ~= nil then
                    self:Release()
                end

                setmetatable(self, presentation)
                self.definition = self.definitions[presentation]
            end

            return ModalChoiceMenu.Match(self, snapshot)
        end
    end

    function slots:New()
        local menu = ModalChoiceMenu.New(self)
        menu.enabledSetting, menu.pageGroup = self.enabledSetting, self.pageGroup
        menu.definitions = {
            [slots] = menu.definition,
            [map] = {
                title = menu.definition.title,
                background = backgrounds.runescapeSurfaceFull,
                noBackgroundCrop = true,
                sizeMultiplier = 1.25,
                icons = teleportIcons.slayerMaster,
                entries = menu.definition.entries,
            },
        }

        return menu
    end

    return slots
end

local SlayerCapePage1 = createPage("slayerCapePage1")
local SlayerCapePage2 = createPage("slayerCapePage2")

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
                point = { x = 290, y = 20 },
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
                point = { x = 550, y = 27 },
                hotkey = "2",
                animID = id.Seq.DINO_SLAYER_MASTER_IDLE,
                viewDistance = distance,
                modelOffset = offset,
                description = description(90, 120, "Xolo City, Anachronia")
            },
            [id.NPC.SLAYER_MASTER_7_IORWERTH] = {
                id = "morvran",
                point = { x = 50, y = 128 },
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
                point = { x = 142, y = 90 },
                hotkey = "4",
                animID = id.Seq.HUMAN_READY,
                viewDistance = distance,
                modelOffset = offset,
                description = description(75, 110, "Ancient Cavern")
            },
            [id.NPC.SLAYER_MASTER_5_LAPALOK] = {
                id = "lapalok",
                point = { x = 240, y = 222 },
                hotkey = "5",
                animID = id.Seq.HUMAN_READY,
                viewDistance = distance,
                modelOffset = offset,
                description = description(85, 100, "Shilo Village, Karamja")
            },
            [id.NPC.SLAYER_MASTER_5_DURADEL] = {
                id = "duradel",
                point = { x = 240, y = 222 },
                hotkey = "5",
                animID = id.Seq.HUMAN_READY,
                viewDistance = distance,
                modelOffset = offset,
                description = description(85, 100, "Shilo Village, Karamja")
            },
            [id.NPC.SMKI_SUMONA_MULTI] = {
                id = "sumona",
                point = { x = 374, y = 234 },
                hotkey = "6",
                animID = id.Seq.HUMAN_READY,
                viewDistance = distance,
                modelOffset = offset,
                description = description(35, 90, "Pollnivneach, Kharidian Desert")
            },
            [id.NPC.SLAYER_MASTER_4] = {
                id = "chealdar",
                point = { x = 340, y = 180 },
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
                point = { x = 423, y = 87 },
                hotkey = "8",
                animID = id.Seq.HUMAN_READY,
                viewDistance = distance,
                modelOffset = offset,
                description = description(0, 50, "Canifis, Morytania")
            },
            [id.NPC.SLAYER_MASTER_2A_FORT_SLAYER] = {
                id = "raptor",
                point = { x = 380, y = 73 },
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
                point = { x = 302, y = 86 },
                hotkey = "1",
                animID = id.Seq.HUMAN_READY,
                viewDistance = distance,
                modelOffset = offset,
                description = description(0, 30, "Edgeville")
            },
            [id.NPC.SLAYER_MASTER_1A_JACQUELYN] = {
                id = "jacquelyn",
                point = { x = 343, y = 177 },
                hotkey = "2",
                animID = id.Seq.HUMAN_READY,
                viewDistance = distance,
                modelOffset = offset,
                description = description(0, 0, "Lumbridge")
            },
            [id.NPC.SLAYER_MASTER_1_SPRIA] = {
                id = "spria",
                point = { x = 257, y = 73 },
                hotkey = "3",
                animID = id.Seq.HUMAN_READY,
                viewDistance = distance,
                modelOffset = offset,
                description = description(0, 0, "Burthorpe")
            },
            [id.NPC.SLAYER_MASTER_1_TUREAL] = {
                id = "turael",
                point = { x = 257, y = 73 },
                hotkey = "3",
                animID = id.Seq.HUMAN_READY,
                viewDistance = distance,
                modelOffset = offset,
                description = description(0, 0, "Burthorpe")
            },
            ["4. Previous page"] = {
                id = "back",
                anchor = "bottomRight",
                nameOverride = "Back",
                icons = teleportIcons.prevArrow,
            }
        },
    })
end

return { SlayerCapePage1, SlayerCapePage2 }
