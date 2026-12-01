local settings = require("impl/settings")

local optionDump = {}

-- Keep each mapping on one physical line, even when an option contains a newline.
local function quote(value)
    return string.format("%q", value):gsub("\\\n", "\\n")
end

-- Called during discovery, before matching or presentation can modify the dialog.
function optionDump.Update(interface, rows, prompt)
    if not settings.Get("debugDumpInterfaceOptions") or rows == nil then
        interface.optionDumpSignature = nil
        return
    end

    local option = game and game.options and game.options.Language
    local language = option and option:GetLabel(option.setting) or "Unknown"
    local lines = {}
    for _, row in ipairs(rows) do
        local labels = {}
        for label in pairs(row.labels) do
            labels[#labels + 1] = label
        end
        -- Wait for every visible option to finish populating.
        if #labels == 0 then return end
        table.sort(labels)
        for _, label in ipairs(labels) do
            local quoted = quote(label)
            lines[#lines + 1] = string.format("    [%s] = %s,", quoted, quoted)
        end
    end
    if #lines == 0 then return end

    local mappings = table.concat(lines, "\n")
    -- Custom presentations can rename the heading. Only option/language changes
    -- should trigger another dump until the dialog closes or dumping is disabled.
    local signature = quote(language) .. "\n" .. mappings
    if rawget(interface, "optionDumpSignature") == signature then return end
    interface.optionDumpSignature = signature

    print("-- " .. interface.interfaceName .. " | Language: " .. quote(language)
        .. " | Prompt: " .. quote(prompt or "") .. "\n"
        .. "-- Paste into mappings; replace left-hand keys with the corresponding English keys.\n"
        .. mappings)
end

return optionDump
