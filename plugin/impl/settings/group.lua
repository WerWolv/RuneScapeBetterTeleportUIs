local text = require("impl/text")
local ScrollInput = require("impl/ui/scroll_input")
local cleanup = require("impl/cleanup")

local Group = {}
Group.__index = Group

local descriptionHeight, descriptionGap = 24, 4

function Group:New(definition, settings)
    return setmetatable({ definition = definition, settings = settings }, self)
end

-- Shared heading and host for ordinary settings and the interface-toggle table.
function Group:CreateView(page, y)
    self.page, self.y = page, y

    self.view = prettyui.SimpleView.new(page.content, {
        x = 14, y = y, width = -28, widthAnchor = 1, height = 1,
        scrollable = false,
        layout = { padding = 0, startY = 0 },
    })

    -- The sidebar already names an editor filling it; its description goes below the widgets.
    -- Other sectioned groups keep their section headings.
    if self.sectioned and self.definition.fillHeight then
        self.contentY, self.footerHeight = 0, 0

        if not text.IsBlank(self.definition.description) then
            self.footer = prettyui.Text.new(self.view.content, {
                text = self.definition.description,
                height = descriptionHeight,
                font = id.Font.MUSEO_SANS_11PT_REGULAR,
                colour = 0xAFA79AFF,
                shadowed = false,
            })
            self.footerHeight = descriptionHeight + descriptionGap
        end

        return
    end

    local heading = self.view:AddTitle({ text = self.definition.label, height = 24, marginTop = 0, marginBottom = 0 })

    if not text.IsBlank(self.definition.description) then
        heading = self.view:AddText({
            text = self.definition.description,
            font = id.Font.MUSEO_SANS_11PT_REGULAR,
            colour = 0xAFA79AFF,
            shadowed = false,
            marginBottom = 0,
        })
    end

    self.contentY = heading.y + heading.height + 4
end

-- Separate content hosts keep anchored controls inside the group's indented width.
function Group:Mount(page, y)
    if self.definition.fillHeight then
        page:SetScrollable(false)
    end

    self:CreateView(page, y)
    local contentY = self.contentY
    local onScrollWheel = ScrollInput.For(page)
    ScrollInput.For(self.view, 32, onScrollWheel)

    local indent = self.definition.fillHeight and 0 or 20

    self.content = prettyui.SimpleView.new(self.view.content, {
        x = indent, y = contentY, width = -indent, widthAnchor = 1, height = 1,
        scrollable = false,
        layout = { padding = 0, startY = 0, rowGap = 4 },
    })
    ScrollInput.For(self.content, 32, onScrollWheel)

    for _, setting in ipairs(self.settings) do
        setting:Mount(self.content)
    end

    ScrollInput.Bind(self.view.root, ScrollInput.For(self.view))

    if self.definition.fillHeight then
        self:Refresh()

        return page.root.height
    end

    local height = self.content.contentHeight

    self.content.root:SetHeight(height)
    self.content:Refresh()
    self.view:SetContentHeight(contentY + height)
    self.view.root:SetHeight(contentY + height)
    self.view:Refresh()

    return y + contentY + height + 12
end

function Group:PlaceFooter(y)
    if self.footer ~= nil then
        self.footer:SetPos(0, y + descriptionGap)
    end
end

function Group:Refresh()
    if self.definition.fillHeight and self.view ~= nil then
        local height = math.max(1, self.page.root.height - self.y - 12)
        local contentHeight = math.max(1, height - self.contentY - (self.footerHeight or 0))

        self.view.root:SetHeight(height)
        self.view:SetContentHeight(height)
        self.content.root:SetHeight(contentHeight)
        self.content:SetContentHeight(contentHeight)
        self:PlaceFooter(self.contentY + contentHeight)

        for _, setting in ipairs(self.settings) do
            setting:Layout(self.content.content.width, contentHeight)
        end

        self.page:SetContentHeight(self.page.root.height)

        return
    end

    if self.view ~= nil then
        self.view:Refresh()
    end

    if self.content ~= nil then
        self.content:Refresh()
    end
end

function Group:Unmount()
    local mounted = { content = self.content, view = self.view }
    self.content, self.view, self.page, self.footer = nil, nil, nil, nil

    -- Destroy widgets while their setting instances still retain their control state.
    cleanup.Release(mounted, "content")
    cleanup.Release(mounted, "view")

    for _, setting in ipairs(self.settings) do
        setting:Unmount()
    end
end

return Group
