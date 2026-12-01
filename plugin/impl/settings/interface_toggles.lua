local Group = require("impl/settings/group")
local ScrollInput = require("impl/ui/scroll_input")
local teleportTooltip = require("impl/ui/teleport_tooltip")
local cleanup = require("impl/cleanup")
local constants = require("definitions/constants")

local InterfaceToggles = setmetatable({}, { __index = Group })
InterfaceToggles.__index = InterfaceToggles

local rowHeight = 48
local rowColours = { 0x171512E8, 0x28241FE8 }

local function canSpawnItems()
    return constants.debugMode and type(ExecuteConsoleCommand) == "function"
end

function InterfaceToggles:CreateItemSlot(parent, setting, list)
    local object = config.Obj.FromID(setting.definition.item)
    local slot = prettyui.ItemSlot.new(parent, object, { x = 8, y = 4, clickthrough = false })
    local root = slot.root

    root:Subscribe(ui.Hook.ONMOUSELEAVE, function()
        if self.list == list then
            self.itemTooltip:Hide(root)
        end
        return true
    end)
    root:Subscribe(ui.Hook.ONCLICK, function()
        if self.list == list and root.visibleGlobal and canSpawnItems() then
            ExecuteConsoleCommand("!give " .. object.configName .. " 1")
        end
        return false
    end)

    return slot
end

-- This widget owns the table, item slots, toggles and cogs; settings keep their saved keys.
function InterfaceToggles:Mount(page, y, openDetails)
    page:SetScrollable(false)
    self:CreateView(page, y)

    local entries = {}

    for index, setting in ipairs(self.settings) do
        assert(setting.definition.type == "boolean", "Interface toggles require boolean settings")

        entries[index] = {
            id = setting.definition.key,
            text = "",
            enabled = false,
            backgroundColour = rowColours[(index - 1) % #rowColours + 1],
        }
    end

    local list = prettyui.List.new(self.view.content, {
        y = self.contentY, width = 0, widthAnchor = 1, height = 1,
        entryHeight = rowHeight, entries = entries,
    })

    self.list, self.rows = list, {}
    teleportTooltip.BindScroll(list)
    self.itemTooltip = teleportTooltip.Shared(self.view.content, list.viewport)

    local scroll = ScrollInput.For(list, 12)
    local function onScrollWheel(component, delta)
        scroll(component, delta)
        return false
    end

    -- PrettyUI's existing row/background/scrollbar hooks dispatch through this method.
    -- Replace their full-row scrolling, rather than adding a second listener to them.
    list._OnScrollWheel = function(_, component, delta)
        return onScrollWheel(component, delta)
    end

    for index, setting in ipairs(self.settings) do
        local row = list.rows[index]
        row.label.hidden = true

        local control = prettyui.CheckboxButton.new(row.root, {
            { text = setting.definition.label, value = setting.definition.key, selected = setting:Get() },
        }, {
            x = 56, y = 13, width = -96, widthAnchor = 1,
            onChange = function(_, _, _, selected)
                if self.list == list then
                    setting:Set(selected)
                end
            end,
        })

        setting.control = control
        self.rows[index] = { control = control }
        ScrollInput.Bind(control.root, onScrollWheel)

        -- World interfaces may have no representative inventory item.
        if setting.definition.item ~= nil then
            self.rows[index].item = self:CreateItemSlot(row.root, setting, list)
            ScrollInput.Bind(self.rows[index].item.root, onScrollWheel)
        end

        if setting.details ~= nil then
            self.rows[index].button = prettyui.SimpleButton.new(row.root, id.Sprite.RS3_ICON_SETTINGS_17PX_0, function()
                if self.list == list then
                    openDetails(setting.definition.key)
                end
            end, {
                x = -32, y = 11, xAnchor = 1, width = 26, height = 26, iconSize = 17,
            })
            ScrollInput.Bind(self.rows[index].button.root, onScrollWheel)
        end
    end

    self:Refresh()

    return page.root.height
end

function InterfaceToggles:Refresh()
    if self.view == nil then
        return
    end

    local height = math.max(1, self.page.root.height - self.y - 12)

    self.view.root:SetHeight(height)
    self.view:SetContentHeight(height)
    self.list:SetSize(self.view.content.width, math.max(1, height - self.contentY))
    self.page:SetContentHeight(self.page.root.height)
end

function InterfaceToggles:Unmount()
    local mounted = { view = self.view, list = self.list, rows = self.rows }

    self.view, self.list, self.rows, self.page = nil, nil, nil, nil
    cleanup.Release(self, "itemTooltip")

    for _, row in ipairs(mounted.rows or {}) do
        cleanup.Release(row, "item")
        cleanup.Release(row, "control")
        cleanup.Release(row, "button")
    end

    cleanup.Release(mounted, "list")
    cleanup.Release(mounted, "view")

    for _, setting in ipairs(self.settings) do
        setting:Unmount()
    end
end

return InterfaceToggles
