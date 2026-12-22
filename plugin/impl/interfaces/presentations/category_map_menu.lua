local MapMenu = require("impl/interfaces/presentations/map_menu")
local geometry = require("impl/map_geometry")
local ButtonIcon = require("impl/ui/button_icon")
local utils = require("impl/utils")
local TeleportCategories = require("impl/teleport_categories")
local TitledFrame = require("impl/ui/titled_frame")
local settings = require("impl/settings")
local text = require("impl/text")
local ScrollInput = require("impl/ui/scroll_input")
local cleanup = require("impl/cleanup")
local Aliases = require("impl/aliases")
local ContentLayer = require("impl/ui/content_layer")

local CategoryMap = {}
local Filters = {}
Filters.__index = Filters

local sidebarWidth = 208
local searchHeight = 28
local searchIconSize, searchIconInset = 24, 4

local function sprite(parent, spriteID)
    local control = prettyui.NewComponent(ui.Sprite, parent)
    control.spriteID = spriteID
    control.clickthrough = true

    return control
end

-- Establish ownership before constructing widgets, so partial failures can be released.
function Filters.New(parent, categories, aliases, rows)
    local mount = ContentLayer.New(parent)
    local root = mount.root
    root.clickthrough = false
    local destinations = {}
    for _, row in ipairs(rows) do
        if not row.destination.hidden then
            destinations[#destinations + 1] = row.destination
        end
    end

    return setmetatable({
        root = root,
        mount = mount,
        entries = {},
        definition = categories,
        aliases = Aliases.New(aliases),
        aliasSetting = aliases.setting,
        categories = TeleportCategories.New(categories, destinations),
    }, Filters)
end

function Filters:Build(rows)
    local edge = sprite(self.root, id.Sprite.RS3_MODAL_WINDOW_1_SIDE_TILE)
    edge:SetSize(5, 0, 0, 1.0)
    edge.isTiling = true

    -- Let the native window's texture show through the sidebar.
    self.view = prettyui.SimpleView.new(self.root, {
        width = sidebarWidth,
        height = 240,
        scrollable = false,
        layout = {
            padding = 12,
            startY = 12,
            rowGap = 10,
        },
    })

    self.search = self.view:AddTextField({
        placeholder = "Search...",
        maxLength = 80,
        height = searchHeight,
        contentMargin = ui.Margin.new(searchIconInset * 2 + searchIconSize, 3, 8, 0),
    })

    local searchIcon = sprite(self.view.content, id.Sprite.AIF_SEARCH_ICON_0)
    searchIcon:SetSize(searchIconSize, searchIconSize)
    searchIcon:SetPos(
        self.search.root.x + searchIconInset,
        self.search.root.y + (searchHeight - searchIconSize) / 2
    )

    local separatorOptions = {
        x = 12, width = -24, widthAnchor = 1, marginTop = -40, marginBottom = -15,
    }
    self.separator = self.view:AddDivider(separatorOptions)

    self.categories:Update(settings.Get(self.definition.setting))

    self.categoryPanel = TitledFrame.New(self.view.content, "Categories")
    -- This panel sits outside PrettyUI's flow, so apply the divider's bottom margin explicitly.
    self.categoryPanel:SetPos(12,
        self.separator.root.y + self.separator.root.height + separatorOptions.marginBottom + 4)
    -- Content containers need a managed content parent, not the decorative frame's auto-category layer.
    self.categoryView = prettyui.SimpleView.new(self.view.content, {
        width = -48, widthAnchor = 1, height = 1,
        layout = { padding = 0, startY = 0 },
    })
    self.onScrollWheel = ScrollInput.For(self.categoryView, 22)
    ScrollInput.Bind(self.categoryView.root, self.onScrollWheel)
    self:BuildCategoryButtons()

    for _, row in ipairs(rows) do
        self.entries[#self.entries + 1] = {
            destination = row.destination,
            hidden = row.destination.hidden,
            key = row.destination.categoryKey,
            names = {
                row.name,
                row.destination.nameOverride or row.name,
                text.Clean(row.destination.description),
            },
        }
    end
end

function Filters:BuildCategoryButtons()
    if self.categoryButtons ~= nil then
        self.categoryButtons:Destroy()
    end

    self.categoryButtons = prettyui.RadioButton.new(self.categoryView.content, self.categories.choices, {
        x = 0,
        y = 0,
        width = 0,
        widthAnchor = 1,
        selectedValue = self.categories.selected,
        onChange = function(_, key)
            self.categories:Select(key)
        end,
    })
    ScrollInput.Bind(self.categoryButtons.root, self.onScrollWheel)

    for _, item in ipairs(self.categoryButtons.items) do
        item.label.font = id.Font.MUSEO_SANS_13PT_REGULAR
    end

    self:LayoutCategories()
end

function Filters:LayoutCategories()
    local panelHeight = math.max(53, self.view.root.height - self.categoryPanel.y - 12)
    self.categoryPanel:SetSize(-24, panelHeight, 1.0, 0)
    self.categoryView.root:SetPos(self.categoryPanel.x + 12, self.categoryPanel.y + 40)
    self.categoryView:SetSize(math.max(1, self.categoryPanel.width - 24), panelHeight - 52)
    self.categoryView:SetContentHeight(self.categoryButtons.root.height)
    -- Managed content containers and auto-category artwork need explicit sibling ordering.
    self.categoryPanel:MoveToBack()
    self.categoryView.root:MoveToFront()
end

-- Filtering changes presentation only; native rows and their shortcut bindings stay intact.
function Filters:Update()
    local query = text.Trim(self.search:GetText()):lower()
    local categoriesChanged, choicesChanged = self.categories:Update(settings.Get(self.definition.setting))
    local selected = self.categories.selected
    local aliasesChanged = self.aliases:Update(settings.Get(self.aliasSetting))
    local changed = categoriesChanged or aliasesChanged or query ~= self.query or selected ~= self.selected

    if choicesChanged then
        self:BuildCategoryButtons()
    end

    if not changed then
        return
    end

    self.categoryButtons:SetSelectedValue(selected, false)

    for _, entry in ipairs(self.entries) do
        local destination = entry.destination
        destination.hidden = entry.hidden or not self.categories:Includes(destination)

        if aliasesChanged then
            entry.terms = { table.unpack(entry.names) }

            for _, alias in ipairs(self.aliases:Get(entry.key)) do
                entry.terms[#entry.terms + 1] = alias
            end
        end

        destination.searchMatch = text.FuzzyScore(entry.terms, query, false) ~= nil
    end

    self.query = query
    self.selected = selected
end

function Filters:Layout(x, width, height)
    self.root:SetPos(x, 0)
    self.root:SetSize(width, height)

    if self.width ~= width or self.height ~= height then
        self.view:SetSize(width, height)
        self:LayoutCategories()
        self.width, self.height = width, height
    end

    self.root:MoveToFront()
end

function Filters:Destroy()
    cleanup.Release(self, "categoryButtons")
    cleanup.Release(self, "categoryView")
    cleanup.Release(self, "view")
    cleanup.Release(self, "mount")
    self.root = nil
end

-- Reserve sidebar space in the movable host, bounded by the viewport on small screens.
function CategoryMap:UpdateLayoutHost(session, sizeMultiplier)
    self.interface.UpdateLayoutHost(self, session, sizeMultiplier)

    local viewport = ui.Interfaces:GetComponent(id.Component.TOPLEVEL_V2__VIEWPORT)

    session.layoutWidth = math.min(session.layoutWidth + sidebarWidth, viewport.width - session.hostPadding.width)
end

function CategoryMap:CalculateLayout()
    self.filters:Update()

    local session = self.session
    local availableWidth = math.max(1, (session.layoutWidth or session.layoutParent.width)
        - session.left - session.right - 16)
    local panelWidth = math.min(sidebarWidth, math.floor(availableWidth * 0.4))
    local layout = MapMenu.CalculateLayout(self, panelWidth)
    layout.panelWidth = panelWidth

    return layout
end

function CategoryMap:BeginVisuals()
    for _, entry in ipairs(self.session.rows) do
        local destination = entry.destination

        destination.icons = utils.DeepCopy(destination.icons)
        if entry.native.spriteID ~= nil then
            destination.icons.sprite = entry.native.spriteID
        end
        destination.hotkey = entry.native.shortcut
        destination.hotkeyOffset = {
            x = 10,
            y = -10,
        }
    end

    MapMenu.BeginVisuals(self)

    self.filters = Filters.New(
        self.session.content, self.categoryDefinition, self.aliasDefinition, self.session.rows
    )
    self.filters:Build(self.session.rows)
end

function CategoryMap:ApplyLayout(layout)
    local session = self.session
    local width, height = layout.width, layout.height
    local contentWidth = width + layout.panelWidth

    self:LayoutWindow(contentWidth, height)

    self.backgroundView:Show(session.menu.background, width, height, self.definition.vignette)
    local origin = self.backgroundView.layer.xyGlobal
    local rectangles = session.rowRectangles or {}
    session.rowRectangles = rectangles

    for index, entry in ipairs(session.rows) do
        local x, y, w, h = 0, 0, 0, 0

        if not entry.destination.hidden and not entry.disabled then
            x, y = geometry.Project(session.menu.background, entry.destination.point, width, height)
            w, h = ButtonIcon.Dimensions(entry.destination.icons)
        end

        if x == nil then
            x, y, w, h = 0, 0, 0, 0
        end

        local rectangle = rectangles[index] or { entry = entry }
        rectangle.x, rectangle.y = origin.x + math.floor(x - w / 2), origin.y + math.floor(y - h / 2)
        rectangle.width, rectangle.height = w, h
        rectangles[index] = rectangle
    end

    self:LayoutRows(rectangles, width, height)
    self:LayoutTooltipProbes(layout)
    self.filters:Layout(width, layout.panelWidth, height)
end

-- Search emphasizes matches without removing destinations or changing native input.
function CategoryMap:UpdateVisuals(layout, hovered)
    MapMenu.UpdateVisuals(self, layout, hovered)

    for _, entry in ipairs(self.session.rows) do
        local marker = self.iconView.markers[entry.name]

        if marker ~= nil then
            local alpha = (entry.destination.searchMatch == false and 0.2 or 1.0) * (marker.focusAlpha or 1)

            -- Set opacity on drawable controls; native layers do not fade their children.
            local iconAlpha = (marker.dimmed and 0.4 or 1.0) * alpha
            if marker.itemSprite ~= nil then
                marker.itemSprite.alpha = iconAlpha
            else
                marker.sprite:SetAlpha(iconAlpha)
            end

            if marker.shadow ~= nil then
                marker.shadow:SetAlpha((marker.shadowTint & 0xFF) / 255 * alpha)
            end

            if marker.hotkey ~= nil then
                marker.hotkey:SetAlpha((entry.disabled and 0.6 or 1.0) * alpha)
            end
        end
    end
end

function CategoryMap:ReleaseVisuals()
    cleanup.Release(self, "filters")

    MapMenu.ReleaseVisuals(self)
end

-- Compose presentation onto a native interface without changing its discovery/matching.
return {
    Create = function(interface, key, categories, aliases)
        local class = MapMenu.Create(interface, key)
        for name, method in pairs(CategoryMap) do
            class[name] = method
        end
        class.categoryDefinition = categories
        class.aliasDefinition = aliases
        return class
    end,
}
