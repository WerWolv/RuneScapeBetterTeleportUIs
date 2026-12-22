local ContentLayer = require("impl/ui/content_layer")
local cleanup = require("impl/cleanup")

local Page = {}
Page.__index = Page

local sidebarY, sidebarWidth, buttonHeight, buttonGap = 8, 88, 20, 2
local separatorX, separatorWidth = sidebarWidth + 6, 5

-- Each page keeps its controls alive while navigation only changes visibility.
function Page.New(parent, groups, navigationParent, previous)
    local self = setmetatable({
        mountParent = parent,
        groups = groups,
        mountedGroups = {},
        previous = previous,
        details = {},
        sectionPages = {},
        sections = {},
        sectionButtons = {},
        navigationParent = navigationParent,
    }, Page)

    local ok, message = pcall(function()
        self.mount = ContentLayer.New(parent)
        local root = self.mount.root
        self.root = root
        root.hidden = previous ~= nil

        self.view = prettyui.SimpleView.new(root, {
            width = 0, height = 0, widthAnchor = 1, heightAnchor = 1,
            layout = { padding = 0, startY = 0 },
        })

        if previous ~= nil then
            self.back = prettyui.SpriteButton.new(navigationParent, "BACK", function()
                self:Back()
            end, {
                x = -34, y = 8, xAnchor = 1, width = 26, height = 26,
            })
            self.back.root.hidden = true
        end
    end)

    if not ok then
        self:Destroy()
        error(message, 0)
    end

    return self
end

-- Detail groups naming a section each get a page of their own, so full-height editors
-- can fill it. Buttons on the left keep this level distinct from the main tab bar.
function Page:MountSections()
    local choices, groups = {}, {}

    for _, group in ipairs(self.groups) do
        local name = group.definition.section

        if groups[name] == nil then
            choices[#choices + 1] = name
            groups[name] = {}
        end

        group.sectioned = true
        table.insert(groups[name], group)
    end

    self.view:SetScrollable(false)

    local function select(name)
        for section, page in pairs(self.sections) do
            self.sectionButtons[section]:SetActive(section == name)

            if section ~= name then
                page:Hide()
            end
        end

        self.sections[name]:Show()
    end

    self.separator = prettyui.NewComponent(ui.Sprite, self.root, { categoryID = "auto" })
    self.separator.spriteID = id.Sprite.RS3_MODAL_WINDOW_1_SIDE_TILE
    self.separator.isTiling = true
    self.separator.clickthrough = true
    self.separator:SetPos(separatorX, 0)
    self.separator:SetSize(separatorWidth, 0, 0, 1)

    for index, name in ipairs(choices) do
        self.sectionButtons[name] = prettyui.SimpleButton.new(self.root, name, function()
            if not self.closed then
                select(name)
            end
        end, {
            categoryID = "auto",
            x = 0,
            y = sidebarY + (index - 1) * (buttonHeight + buttonGap),
            width = sidebarWidth,
            height = buttonHeight,
            active = index == 1,
        })
        -- SimpleButton has no font option; shrink its label to suit the slim buttons.
        self.sectionButtons[name].content.font = id.Font.MUSEO_SANS_11PT_REGULAR

        -- Register before Mount so partially constructed pages are also released.
        local page = Page.New(self.root, groups[name], self.navigationParent)
        self.sectionPages[index] = page
        self.sections[name] = page
        page.root:SetPos(separatorX + separatorWidth, 0)
        page.root:SetSize(-(separatorX + separatorWidth), 0, 1, 1)
        page.root.hidden = index > 1
        page:Mount()
    end

    self:Refresh()
end

function Page:Mount()
    if self.previous ~= nil and self.groups[1].definition.section ~= nil then
        return self:MountSections()
    end

    local y = 8

    for _, group in ipairs(self.groups) do
        -- Register before Mount so partially constructed groups are also released.
        self.mountedGroups[#self.mountedGroups + 1] = group
        y = group:Mount(self.view, y, function(key)
            if not self.closed then
                self.details[key]:Show()
            end
        end)

        for _, setting in ipairs(group.settings) do
            if setting.details ~= nil then
                -- Reuse the managed handle so PrettyUI retains its allocation context.
                local page = Page.New(self.mountParent, setting.details, self.navigationParent, self)
                self.details[setting.definition.key] = page
                page:Mount()
            end
        end
    end

    self.view:SetContentHeight(y)
    self:Refresh()
end

function Page:Show()
    if self.closed then
        return
    end

    if self.previous ~= nil then
        self.previous:Hide()
    end

    self.root.hidden = false
    self:Refresh()
end

function Page:Back()
    if self.closed or self.previous == nil then
        return
    end

    self:Hide()
    self.previous:Show()
end

function Page:Hide()
    self.root.hidden = true

    if self.back ~= nil then
        self.back.root.hidden = true
    end
end

function Page:Refresh()
    if self.closed then
        return
    end

    -- Navigation lives over the tab bar, so mirror the active page's visibility.
    if self.back ~= nil then
        self.back.root.hidden = not self.root.visibleGlobal

        if not self.back.root.hidden then
            self.back.root:MoveToFront()
        end
    end

    self.view:Refresh()

    if #self.sectionPages > 0 then
        for _, page in ipairs(self.sectionPages) do
            page:Refresh()
        end
    else
        for _, group in ipairs(self.groups) do
            group:Refresh()
        end
    end

    for _, page in pairs(self.details) do
        page:Refresh()
    end
end

function Page:Destroy()
    if self.closed then
        return
    end

    self.closed = true

    for key in pairs(self.details) do
        cleanup.Release(self.details, key)
    end

    for index = 1, #self.sectionPages do
        cleanup.Release(self.sectionPages, index)
    end

    for _, group in ipairs(self.mountedGroups) do
        cleanup.Try("unmount settings group", function()
            group:Unmount()
        end)
    end

    cleanup.Release(self, "back")
    for name in pairs(self.sectionButtons) do
        cleanup.Release(self.sectionButtons, name)
    end

    cleanup.Release(self, "separator")
    cleanup.Release(self, "view")
    cleanup.Release(self, "mount")

    self.root = nil
    self.mountParent = nil
    self.details = {}
    self.sectionPages = {}
    self.sections = {}
    self.sectionButtons = {}
    self.mountedGroups = {}
end

return Page
