local text = require("impl/text")

local wornItems = {}

-- Create right-click menu entries for worn items from { [objID] = { [slot] = entry } }.
-- Slots are the numbers of the WEAR_OP params, which hold the names of an item's options.
-- What a slot does differs between items. In the menu, options read "<option> <item>".
function wornItems.Entries(items)
    local entries = {}

    for itemID, options in pairs(items) do
        local item = config.Obj.FromID(itemID)

        for slot, definition in pairs(options) do
            local param = config.Param["WEAR_OP" .. slot]

            if item:HasParam(param) then
                local option = text.Clean(item:GetParamValue(param))
                local entry = { nameOverride = option }

                for key, value in pairs(definition) do
                    entry[key] = value
                end

                entries[option .. " " .. text.Clean(item.name)] = entry
            end
        end
    end

    return entries
end

return wornItems
