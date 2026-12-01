local StringSetting = require("impl/settings/string")
local ChoiceSetting = StringSetting:Extend()

function ChoiceSetting:Validate(value)
    for _, choice in ipairs(self.definition.choices) do
        if choice.value == value then
            return true
        end
    end
    return false
end

function ChoiceSetting:CreateControl(host)
    self:AddLabel(host)
    local entries, selected = {}, nil
    for index, choice in ipairs(self.definition.choices) do
        entries[index] = { id = index, label = choice.label }
        if choice.value == self.value then
            selected = index
        end
    end
    local control = host:AddComboBox(self:ControlOptions({
        entries = entries,
        selectedID = selected,
        marginBottom = self:ControlMargin(),
        onChange = function(_, index)
            self:Set(self.definition.choices[index].value)
        end,
    }))
    self:AddDescription(host)
    return control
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
