local currentVersion = require("version").version
local constants = require("definitions/constants")

local migrations = {}
local routines = {}
local versionKey = "pluginVersion"

local function parseVersion(version)
    local major, minor, patch = version:match("^(%d+)%.(%d+)%.(%d+)$")
    assert(major ~= nil, "Invalid plugin version: " .. tostring(version))
    return { tonumber(major), tonumber(minor), tonumber(patch) }
end

local function older(left, right)
    for index = 1, 3 do
        if left[index] ~= right[index] then
            return left[index] < right[index]
        end
    end
    return false
end

-- Register changes under the first release that needs the new settings format.
-- Combine changes from the same release in one routine; routines may run on an empty DB.
function migrations.Register(version, routine)
    assert(routines[version] == nil, "Duplicate settings migration: " .. version)
    assert(type(routine) == "function", "Settings migration requires a function")
    routines[version] = { version = version, parts = parseVersion(version), run = routine }
end

function migrations.Run()
    local checkpoint = parseVersion(PersistentDB:GetString(versionKey) or "0.0.0")
    local previous = constants.debugForceMigrations and parseVersion("0.0.0") or checkpoint
    local current = parseVersion(currentVersion)

    -- Never move the migration checkpoint backwards when loading an older plugin.
    if not older(previous, current) then
        return
    end

    local pending = {}
    for _, routine in pairs(routines) do
        if older(previous, routine.parts) and not older(current, routine.parts) then
            pending[#pending + 1] = routine
        end
    end
    table.sort(pending, function(left, right)
        return older(left.parts, right.parts)
    end)

    for _, routine in ipairs(pending) do
        -- A failed routine keeps its old checkpoint so it can retry on the next load.
        routine.run()
        -- Debug reruns must not lower an existing checkpoint either.
        if older(checkpoint, routine.parts) then
            assert(PersistentDB:SetString(versionKey, routine.version), "Unable to save settings migration version")
            checkpoint = routine.parts
        end
    end

    -- Also record releases that introduced no settings changes.
    if older(checkpoint, current) then
        assert(PersistentDB:SetString(versionKey, currentVersion), "Unable to save plugin version")
    end
end

migrations.Register("1.1.0", function()
    require("impl/settings/migrations/1_1_0").Run()
end)

return migrations
