local utils = {}

function utils.IsFinite(value)
    return type(value) == "number" and value == value and math.abs(value) < math.huge
end

function utils.DeepCopy(value)
    if type(value) ~= "table" then
        return value
    end

    local copy = {}
    for key, entry in next, value do
        copy[utils.DeepCopy(key)] = utils.DeepCopy(entry)
    end

    return setmetatable(copy, utils.DeepCopy(getmetatable(value)))
end

function utils.Resize(icon, size)
    local result = utils.DeepCopy(icon)
    result.size = size
    return result
end

return utils
