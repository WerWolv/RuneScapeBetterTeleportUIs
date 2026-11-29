local SpiritTreeMenu = require("impl/interfaces/native/spirit_tree_menu")
local MapMenu = require("impl/interfaces/presentations/map_menu")
local backgrounds = require("definitions/backgrounds")
local descriptions = require("definitions/descriptions")

local SpiritTrees = MapMenu.Create(SpiritTreeMenu, "spiritTrees")

local function treeIcon(variant, size)
    return {
        image = Plugin.resources.icons.spirit_tree[variant or "normal"],
        size = size or 58,
    }
end

function SpiritTrees:Define()
    return {
        title = "Spirit Trees",
        background = backgrounds.runescapeSurfaceFull,
        sizeMultiplier = 1.7,
        icons = treeIcon(),
        entries = {
            [id.Component.SPIRITTREE2__VILLAGE] = {
                id = "village",
                icons = treeIcon("village", 65),
                point = { x = 136, y = 175 },
            },
            [id.Component.SPIRITTREE2__STRONGHOLD] = {
                id = "stronghold",
                icons = treeIcon("stronghold", 65),
                disabledDescription = descriptions.QuestRequirement("The Grand Tree"),
                point = { x = 105, y = 80 },
            },
            [id.Component.SPIRITTREE2__OURANIA] = {
                id = "battlefield",
                icons = treeIcon("battlefield"),
                point = { x = 145, y = 134 },
            },
            [id.Component.SPIRITTREE2__GRANDEXCHANGE] = {
                id = "grandexchange",
                icons = treeIcon("grand_exchange"),
                point = { x = 335, y = 79 },
            },
            [id.Component.SPIRITTREE2__MOBILISINGARMIES] = {
                id = "feldiphills",
                icons = treeIcon("feldip"),
                point = { x = 119, y = 260 },
            },
            [id.Component.SPIRITTREE2__PORTSARIM] = {
                id = "sarim",
                icons = treeIcon("port_sarim"),
                disabledDescription = descriptions.LevelRequirement(83, descriptions.SKILL.FARMING),
                point = { x = 286, y = 147 },
            },
            [id.Component.SPIRITTREE2__ETCETERIA] = {
                id = "etceteria",
                icons = treeIcon("etceteria"),
                disabledDescription = descriptions.LevelRequirement(83, descriptions.SKILL.FARMING),
                point = { x = 126, y = 25 },
            },
            [id.Component.SPIRITTREE2__BRIMHAVEN] = {
                id = "brimhaven",
                icons = treeIcon("brimhaven"),
                disabledDescription = descriptions.LevelRequirement(83, descriptions.SKILL.FARMING),
                point = { x = 212, y = 154 },
            },
            [id.Component.SPIRITTREE2__POISONWASTE] = {
                id = "poisonwaste",
                icons = treeIcon("poison_waste"),
                disabledDescription = descriptions.QuestRequirement("The Path of Glouphrie"),
                point = { x = 80, y = 181 },
            },
            [id.Component.SPIRITTREE2__ELFCITY] = {
                id = "prifddinas",
                icons = treeIcon("prifddinas"),
                disabledDescription = descriptions.QuestRequirement("Plague's End"),
                point = { x = 72, y = 125 },
            },
            [id.Component.SPIRITTREE2__MANOR_FARM] = {
                id = "manorfarm",
                icons = treeIcon("manor_farm"),
                disabledDescription = descriptions.LevelRequirement(83, descriptions.SKILL.FARMING),
                point = { x = 180, y = 113 },
            },
            [id.Component.SPIRITTREE2__POH] = {
                id = "house",
                nameOverride = "Your house",
                icons = treeIcon("poh", 80),
                disabledDescription = descriptions.Text("Needs to be built first")
                    .. descriptions.LevelRequirement(83, descriptions.SKILL.FARMING)
                    .. descriptions.LevelRequirement(75, descriptions.SKILL.CONSTRUCTION),
                point = { x = 40, y = 280 },
            },
        },
    }
end

function SpiritTrees:GetDescription(row)
    if row.currentLocation then
        return row.destination.description
    end

    return SpiritTreeMenu.GetDescription(self, row)
end

function SpiritTrees:BeginVisuals()
    for _, row in ipairs(self.session.menu.rows) do
        row.destination.hotkey = row.native.shortcut
    end

    MapMenu.BeginVisuals(self)
end

return SpiritTrees
