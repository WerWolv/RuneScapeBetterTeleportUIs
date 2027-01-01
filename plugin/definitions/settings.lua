-- Groups are listed in UI order within their tab. Setting keys are persistent; keep them stable.
-- Built-in types: boolean, number (min/max/step), string, choice, label. Custom types use a module path.
-- A group's widget can replace the standard group renderer with a custom module.
-- Interface rows can declare details = { groups... } to open a cog-wheel subpage.
-- dependsOn = "<boolean key>" indents a setting and disables it while its parent is off.
-- Aliases get their own full-height detail section.
local function aliasGroup(aliases)
    return {
        section = "Aliases",
        fillHeight = true,
        label = "Custom search aliases",
        description = "Register custom aliases for each teleport destination",
        settings = {
            {
                key = aliases.setting,
                type = "impl/settings/aliases",
                default = "",
                aliases = aliases,
            },
        },
    }
end

local interfaceSettings = {
    ["slots/slayer_cape"] = {
        {
            label = "Interface",
            settings = {
                {
                    key = "slayerCapeInterfaceStyle",
                    type = "choice",
                    label = "Interface Style",
                    description = "The way the teleport options are presented",
                    choices = {
                        { value = "slots", label = "Slayer Master Grid" },
                        { value = "map", label = "World map" },
                    },
                    default = "slots",
                },
            },
        },
    },
    ["maps/tirannwn_quiver"] = {
        {
            label = "Interface",
            settings = {
                {
                    key = "tirannwnQuiverChargesDisplay",
                    type = "choice",
                    label = "Death altar teleport count display",
                    description = "How the number of remaining teleports should be displayed in the interface",
                    choices = {
                        { value = "default", label = "Bottom left (default)" },
                        { value = "gem", label = "On gem" },
                        { value = "textbox", label = "Textbox above gem" },
                    },
                    default = "textbox",
                },
            },
        },
    },
    ["maps/fairy_rings/fairy_rings"] = {
        {
            section = "Options",
            label = "Interface",
            settings = {
                {
                    key = "fairyRingMapByDefault",
                    type = "boolean",
                    label = "Use map by default",
                    description = "When disabled, opens the enhanced regular UI instead",
                    default = true,
                },
                {
                    key = "showFairyRingMapCodes",
                    type = "boolean",
                    label = "Show fairy ring codes",
                    description = "Displays codes on map icons and Other destinations buttons",
                    default = false,
                },
            },
        },
        {
            section = "Options",
            label = "Search",
            settings = {
                {
                    key = "autoFocusFairyRingSearch",
                    type = "boolean",
                    label = "Automatically focus search",
                    description = "Allows typing to search without clicking the search box first",
                    default = true,
                },
                {
                    key = "fuzzyFairyRingSearch",
                    type = "boolean",
                    label = "Fuzzy destination search",
                    description = "When enabled, typo-ing the search text will still try to find the right destination",
                    default = true,
                },
            },
        },
        aliasGroup(require("menus/maps/fairy_rings/aliases")),
    },
    ["maps/jewellery_box/jewellery_box"] = {
        {
            section = "Categories",
            label = "Custom teleport categories",
            description = "Create categories and choose the teleports included in each one",
            fillHeight = true,
            settings = {
                {
                    key = "jewelleryBoxCustomCategories",
                    type = "impl/settings/teleport_categories",
                    default = "",
                    categories = require("menus/maps/jewellery_box/categories"),
                },
            },
        },
        aliasGroup(require("menus/maps/jewellery_box/aliases")),
    },
    ["maps/teleport_nexus/teleport_nexus"] = {
        {
            section = "Categories",
            label = "Custom teleport categories",
            description = "Create categories and choose the teleports included in each one",
            fillHeight = true,
            settings = {
                {
                    key = "nexusCustomCategories",
                    type = "impl/settings/teleport_categories",
                    default = "",
                    categories = require("menus/maps/teleport_nexus/categories"),
                },
            },
        },
        aliasGroup(require("menus/maps/teleport_nexus/aliases")),
    },
}

-- One toggle per registered menu module, sorted by name.
local function menuToggles(definitions)
    local toggles = {}

    for _, definition in ipairs(definitions) do
        toggles[#toggles + 1] = {
            key = definition.module,
            type = "boolean",
            label = definition.name,
            item = definition.item,
            default = true,
            details = interfaceSettings[definition.module],
        }
    end

    table.sort(toggles, function(a, b)
        return a.label < b.label
    end)

    return toggles
end

return {
    {
        tab = "General",
        label = "Display",
        description = "Control how teleport destinations are displayed",
        settings = {
            {
                key = "showTeleportNames",
                type = "boolean",
                label = "Show teleport name labels",
                description = "Places the names of teleports next to their buttons (if they fit)",
                default = false,
            },
            {
                key = "showTeleportHotkeys",
                type = "boolean",
                label = "Show teleport hotkeys",
                description = "Displays the keyboard shortcut of each teleport next to its icon",
                default = false,
            },
            {
                key = "cropBackgroundMaps",
                type = "boolean",
                label = "Zoom Maps to content",
                description = "When enabled, tries to crop off empty space of maps to focus the view on the buttons",
                default = true,
            },
            {
                key = "showOriginalUIToggle",
                type = "boolean",
                label = "Show original UI toggle",
                description = "Displays a button to switch between the original and enhanced menus",
                default = true,
            },
            {
                key = "rememberOriginalUIToggle",
                dependsOn = "showOriginalUIToggle",
                type = "boolean",
                label = "Remember last interface toggle state",
                description = "When enabled, remembers the toggle's state next time you open the interface",
                default = false,
            },
        },
    },
    {
        tab = "General",
        label = "Fixes",
        settings = {
            {
                key = "fixOversizedInterfaceHitboxes",
                type = "boolean",
                label = "Fix oversized interface hitboxes",
                description = "Fixes some interfaces that have way too large hitboxes",
                default = true,
            },
        },
    },
    {
        tab = "Interfaces",
        label = "Available UI enhancements",
        description = "Options to enable or disable each UI change individually",
        widget = "impl/settings/interface_toggles",
        settings = menuToggles(require("definitions/teleport_interfaces")),
    },
    {
        tab = "Right-click Menus",
        label = "Maps in right-click menus",
        description = "Options to enable or disable each right-click menu change individually",
        widget = "impl/settings/interface_toggles",
        settings = menuToggles(require("definitions/context_menus")),
    },
    {
        tab = "Debug",
        debugOnly = true,
        label = "Diagnostics",
        settings = {
            {
                key = "debugMatching",
                type = "boolean",
                label = "Debug interface matching",
                description = "Logs why an open interface was not matched",
                default = false,
            },
            {
                key = "debugDumpInterfaceOptions",
                type = "boolean",
                label = "Dump interface options",
                description = "Logs interface options as Lua translation mappings",
                default = false,
            },
        },
    },
}
