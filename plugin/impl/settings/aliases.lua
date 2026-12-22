local StringSetting = require("impl/settings/string")
local Aliases = require("impl/aliases")
local text = require("impl/text")
local ScrollInput = require("impl/ui/scroll_input")
local cleanup = require("impl/cleanup")

local AliasSetting = StringSetting:Extend()

local function clearButtons(editor)
    for index = 1, #editor.buttons do
        cleanup.Release(editor.buttons, index)
    end
    editor.buttons = {}
end

function AliasSetting:GetSelectedTarget()
    local editor = self.control

    return editor.targets[editor.destination:GetSelectedID()]
end

function AliasSetting:CreateControl(host)
    self:AddLabel(host)
    self:AddDescription(host)

    local definition = self.definition.aliases
    local targets = definition.targets()
    local targetWidth = definition.targetWidth
    local labels, names = {}, {}

    for index, target in ipairs(targets) do
        labels[index], names[target.key] = target.name, target.name
    end

    local editor = { parent = host.content, targets = targets, names = names, buttons = {} }
    editor.field = host:AddTextField({
        placeholder = "Alias name",
        width = -(targetWidth + 106),
        widthAnchor = 1,
        onChange = function()
            if self.control == editor and not editor.closed then
                self:UpdateRegisterButton()
            end
        end,
    })

    host:AddSprite(id.Sprite.V2_BOOK_ARROWS_4, {
        inline = true, x = -(targetWidth + 84), xAnchor = 1, width = 24, height = 24, offsetY = 3,
    })

    editor.destination = host:AddComboBox({
        entries = labels,
        selectedID = 1,
        inline = true,
        x = -(targetWidth + 52),
        xAnchor = 1,
        width = targetWidth,
        onChange = function()
            if self.control == editor and not editor.closed then
                self:UpdateRegisterButton()
            end
        end,
    })

    editor.register = host:AddSimpleButton(id.Sprite.RS3_ICON_ADDITIONAL_50PX_2, function()
        if self.control == editor and not editor.closed then
            self:RegisterAlias()
        end
    end, {
        inline = true, x = -44, xAnchor = 1, width = 30, height = 30,
        iconSize = 22, disabled = true
    })

    -- SimpleButton's constructor does not apply position anchors.
    editor.register.root:SetPos(-44, editor.register.root.y, 1)

    -- Disabled buttons receive no hover events. Use an enabled sibling as the error target.
    editor.errorTarget = prettyui.NewComponent(ui.Layer, host.content)
    editor.errorTarget:SetPos(-44, editor.register.root.y, 1)
    editor.errorTarget:SetSize(30, 30)
    editor.errorTarget.enabled = true
    editor.errorTarget.clickthrough = false
    editor.errorTarget.hidden = true
    editor.errorTarget:Subscribe(ui.Hook.ONCLICK, function()
        return false
    end)

    local destroyButton = editor.register.Destroy

    editor.register.Destroy = function(button)
        if editor.registerDestroyed then
            return
        end

        editor.registerDestroyed, editor.closed = true, true
        cleanup.Release(editor, "errorTooltip")
        cleanup.Release(editor, "errorTarget")
        destroyButton(button)
    end

    host:AddText({ text = "Alias", height = 24 })
    host:AddText({ text = definition.targetLabel, inline = true, x = -(targetWidth + 46), xAnchor = 1, width = targetWidth - 10, height = 24 })

    local list = host:AddList({ height = 150, entryHeight = 30 })
    editor.list = list
    editor.onScrollWheel = ScrollInput.For(list, 30, ScrollInput.For(host))

    list.root:Subscribe(ui.Hook.ONRESIZE, function()
        if not editor.closed then
            list:SetScrollPosition(list.scrollY)
        end
    end)

    -- Release PrettyUI button state before the list destroys its native row layers.
    local destroy = list.Destroy

    list.Destroy = function(control)
        if editor.listDestroyed then
            return
        end

        editor.listDestroyed, editor.closed = true, true
        clearButtons(editor)
        destroy(control)
    end

    return editor
end

-- On a full-height page the list takes whatever the registration row leaves.
function AliasSetting:Layout(width, height)
    local list = self.control.list

    list:SetSize(width, math.max(1, height - list.root.y))
end

function AliasSetting:GetAliasError(name, target)
    if name == "" then
        return "Enter an alias name."
    end

    if target == nil then
        return "Choose a " .. self.definition.aliases.targetLabel:lower() .. "."
    end

    for _, existing in ipairs(self.control.entries[target.key] or {}) do
        if existing:lower() == name:lower() then
            return "This alias is already registered for " .. target.name .. "."
        end
    end
end

function AliasSetting:UpdateRegisterButton()
    local editor = self.control
    if editor == nil or editor.closed then
        return
    end

    local name = text.Clean(editor.field:GetText())
    local message = self:GetAliasError(name, self:GetSelectedTarget())

    editor.register:SetDisabled(message ~= nil)

    if message then
        if editor.errorTooltip then
            editor.errorTooltip:SetText(message)
        else
            editor.errorTooltip = prettyui.Tooltip.attach(editor.errorTarget, editor.parent, {
                text = message,
            }, { followCursor = true })
        end

        editor.errorTarget.hidden = false
        editor.errorTarget:MoveToFront()
    else
        cleanup.Release(editor, "errorTooltip")
        editor.errorTarget.hidden = true
    end
end

function AliasSetting:RegisterAlias()
    local editor = self.control
    local name = text.Clean(editor.field:GetText())
    local target = self:GetSelectedTarget()

    if self:GetAliasError(name, target) ~= nil then
        self:UpdateRegisterButton()

        return
    end

    local entries = editor.entries
    entries[target.key] = entries[target.key] or {}
    entries[target.key][#entries[target.key] + 1] = name
    self:Set(Aliases.Serialize(entries))
    editor.field:SetText("", false)
    self:UpdateRegisterButton()
end

function AliasSetting:RemoveAlias(key, index)
    table.remove(self.control.entries[key], index)
    self:Set(Aliases.Serialize(self.control.entries))
end

function AliasSetting:UpdateControl()
    local editor = self.control
    editor.entries = Aliases.Parse(self.value)

    local targetWidth = self.definition.aliases.targetWidth
    local rows = {}

    for key, names in pairs(editor.entries) do
        for index, name in ipairs(names) do
            rows[#rows + 1] = { label = name, key = key, target = editor.names[key] or key, index = index }
        end
    end

    table.sort(rows, function(a, b)
        if a.label:lower() == b.label:lower() then
            return a.target < b.target
        end

        return a.label:lower() < b.label:lower()
    end)

    clearButtons(editor)
    editor.list:SetEntries(rows)

    for index, row in ipairs(editor.list.rows) do
        local entry = rows[index]
        row.label:SetSize(-(targetWidth + 44), 30, 1)
        row.label.clickthrough = true

        prettyui.Text.new(row.root, {
            text = entry.target, x = -(targetWidth + 28), xAnchor = 1, width = targetWidth - 20, height = 30,
        }).clickthrough = true

        local button = prettyui.SpriteButton.new(row.root, "TRASH", function()
            if self.control == editor and not editor.closed then
                self:RemoveAlias(entry.key, entry.index)
            end
        end, {
            x = -30, y = 3, xAnchor = 1, width = 24, height = 24,
        })

        editor.buttons[#editor.buttons + 1] = button
    end

    ScrollInput.Bind(editor.list.root, editor.onScrollWheel)
    self:UpdateRegisterButton()
end

return AliasSetting
