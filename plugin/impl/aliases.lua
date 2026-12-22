local text = require("impl/text")

-- Search aliases for any interface. A definition names its setting and supplies
-- built-in aliases, keyed by a stable destination key (ring code, DB row, ...).
local Aliases = {}
Aliases.__index = Aliases

-- Read the original comma-separated format as well as escaped, individually registered aliases.
function Aliases.Parse(value)
    local result = {}
    local escaped = value:sub(1, 3) == "v2\n"

    for line in value:gmatch("[^\r\n]+") do
        local key, names = line:match("^([^=]+)=(.*)$")

        if key ~= nil then
            result[key] = result[key] or {}

            for rawName in names:gmatch("[^,]+") do
                local name = rawName
                if escaped then
                    name = name:gsub("%%(%x%x)", function(hex)
                        return string.char(tonumber(hex, 16))
                    end)
                end

                name = text.Clean(name)

                if name ~= "" then
                    result[key][#result[key] + 1] = name
                end
            end
        end
    end

    return result
end

function Aliases.Serialize(entries)
    local lines = {}

    for key, names in pairs(entries) do
        local encoded = {}

        for _, name in ipairs(names) do
            encoded[#encoded + 1] = name:gsub("[%%,\r\n]", function(character)
                return string.format("%%%02X", character:byte())
            end)
        end

        if #encoded > 0 then
            lines[#lines + 1] = key .. "=" .. table.concat(encoded, ",")
        end
    end

    table.sort(lines)
    return "v2\n" .. table.concat(lines, "\n")
end

-- Editor choices for a map menu. Resolved lazily, after the settings registry has loaded.
function Aliases.MenuTargets(path)
    local result = {}

    for _, entry in pairs(require(path):New().definition.entries) do
        result[#result + 1] = { key = entry.categoryKey, name = entry.nativeLabel }
    end

    table.sort(result, function(a, b)
        return a.name == b.name and a.key < b.key or a.name < b.name
    end)

    return result
end

function Aliases.New(definition)
    local builtins = {}

    for key, names in pairs(definition.builtins) do
        builtins[tostring(key)] = names
    end

    return setmetatable({ builtins = builtins, custom = {} }, Aliases)
end

-- Returns whether the saved custom aliases changed since the previous call.
function Aliases:Update(value)
    if value == self.value then
        return false
    end

    self.value = value
    self.custom = Aliases.Parse(value)

    return true
end

-- Built-in and custom aliases of one destination.
function Aliases:Get(key)
    local result = {}

    for _, source in ipairs({ self.builtins, self.custom }) do
        for _, name in ipairs(source[key] or {}) do
            result[#result + 1] = name
        end
    end

    return result
end

return Aliases
