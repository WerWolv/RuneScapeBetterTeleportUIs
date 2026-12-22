local StringSetting = require("impl/settings/string")
local ChoiceSetting = StringSetting:Extend()
local text = require("impl/text")

local comboWidth, comboGap = 220, 16
local rowHeight, lineHeight = 30, 18

-- PrettyUI measures wrapping against the full host, so allow for the reserved combo column.
local function wrappedHeight(value, width)
    local ok, lines = pcall(function()
        return config.Font.MUSEO_SANS_11PT_REGULAR:GetStringLineCount(value, width, false, false, false)
    end)

    return (ok and math.max(1, lines) or 1) * lineHeight + 6
end

function ChoiceSetting:Validate(value)
    for _, choice in ipairs(self.definition.choices) do
        if choice.value == value then
            return true
        end
    end
    return false
end

function ChoiceSetting:CreateControl(host)
    local entries, selected = {}, nil
    for index, choice in ipairs(self.definition.choices) do
        entries[index] = { id = index, label = choice.label }
        if choice.value == self.value then
            selected = index
        end
    end

    local indent = (self.dependencyDepth or 0) * 18
    local reserved = indent + comboWidth + comboGap
    local description = self.definition.description
    local described = not text.IsBlank(description)

    local label = host:AddText({
        text = self.definition.label or "",
        x = indent > 0 and indent or nil,
        width = -reserved,
        widthAnchor = 1,
        height = described and 24 or rowHeight,
        marginBottom = described and 0 or nil,
    })

    if described then
        self.descriptionLabel = host:AddText({
            text = description,
            x = indent > 0 and indent or nil,
            width = -reserved,
            widthAnchor = 1,
            height = wrappedHeight(description, math.max(1, (host.contentWidth or 0) - reserved)),
            font = id.Font.MUSEO_SANS_11PT_REGULAR,
            -- RefreshEnabled recolours this for disabled dependencies.
            colour = 0xAFA79AFF,
            shadowed = false,
            marginBottom = 6,
        })
    end

    return host:AddComboBox({
        entries = entries,
        selectedID = selected,
        x = -comboWidth,
        xAnchor = 1,
        y = label.y,
        width = comboWidth,
        onChange = function(_, index)
            self:Set(self.definition.choices[index].value)
        end,
    })
end

function ChoiceSetting:UpdateControl()
    for index, choice in ipairs(self.definition.choices) do
        if choice.value == self.value then
            self.control:Select(index, false)
            return
        end
    end
end

return ChoiceSetting
