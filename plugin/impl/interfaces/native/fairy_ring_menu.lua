local TeleportMenu = require("impl/teleport_menu")
local text = require("impl/text")
local settings = require("impl/settings")
local aliases = require("menus/maps/fairy_rings/fairy_ring_aliases")

local FairyRingMenu = TeleportMenu:Extend()
FairyRingMenu.interface = FairyRingMenu
FairyRingMenu.cacheNativeSnapshot = true
FairyRingMenu.interfaceName = "FAIRYRINGS (" .. id.Interface.FAIRYRINGS .. ")"
FairyRingMenu.logColumns = {
    "FAVOURITE_BUILD", "FAVOURITE_CLICK", "BG_BUILD",
    "CODE_TEXT_BUILD", "LOCATION_TEXT_BUILD", "TEXT_CLICK",
}

local wheelControls = {
    "LEFT_CW", "LEFT_ACW",
    "MID_CW", "MID_ACW",
    "RIGHT_CW", "RIGHT_ACW",
}

function FairyRingMenu.Component(name, category, index)
    local componentID = id.Component["FAIRYRINGS__" .. name]

    if index ~= nil then
        return ui.Interfaces:GetComponent(componentID, category, index)
    end

    return ui.Interfaces:GetComponent(componentID)
end

function FairyRingMenu.PlainText(value)
    return text.StripFormatting(value):lower():gsub("%s+", " ")
end

local component = FairyRingMenu.Component
local plainText = FairyRingMenu.PlainText
local destinations, destinationCount
local aliasValue, cachedAliases

-- Codes identify destinations in every language, including ordered multi-code routes.
function FairyRingMenu.Destinations()
    if destinations ~= nil then
        return destinations, destinationCount
    end

    destinations, destinationCount = {}, 0
    local seen = {}
    for key, value in pairs(id.DBRow) do
        local name, rowID = key, value
        if type(name) == "number" and type(rowID) == "string" then
            name, rowID = rowID, name
        end
        if type(name) == "string" and type(rowID) == "number"
            and name:match("^FAIRYRINGS_") and not seen[rowID] then
            seen[rowID] = true
            local row = config.DBRow.FromID(rowID)
            if row ~= nil and row.ownerDBTable.id == id.DBTable.FAIRYRINGS then
                local code, label = row:GetColumnValues(3)[1], row:GetColumnValues(4)[1]
                if type(label) == "string" and not text.IsBlank(label) and type(code) == "string" then
                    destinations[plainText(code):gsub("[%s%-]", "")] = text.Clean(label)
                    destinationCount = destinationCount + 1
                end
            end
        end
    end
    return destinations, destinationCount
end

-- Discover only native log entries. Coordinates never imply that a ring is unlocked.
function FairyRingMenu.ReadLogRows()
    local rows = {}
    local locations = component("LOCATION_TEXT_BUILD")

    if locations == nil then
        return rows
    end

    local value = settings.Get("fairyRingAliases")
    if cachedAliases == nil or aliasValue ~= value then
        cachedAliases, aliasValue = aliases.Parse(value), value
    end
    local customAliases = cachedAliases
    local cachedDestinations = FairyRingMenu.Destinations()

    locations:IterateDynamicComponents(function(location)
        local locationText = plainText(location.content)
        local background = component("BG_BUILD", location.categoryID, location.dynamicID)

        if location.categoryID < 0 or location.hidden or not location.visible
            or not locationText:find("%S") or background == nil
            or background.hidden or not background.visible or background.height <= 0 then
            return false
        end

        local row = {
            index = location.dynamicID,
            top = background.y,
            height = background.height,
            background = background,
            location = locationText,
            name = text.StripFormatting(location.content),
            text = { locationText },
            codes = {},
            controls = {},
        }

        for _, name in ipairs(FairyRingMenu.logColumns) do
            local control = component(name, location.categoryID, location.dynamicID)

            if control ~= nil then
                row.controls[#row.controls + 1] = control

                if name == "FAVOURITE_BUILD" then
                    row.star = control
                elseif name == "FAVOURITE_CLICK" then
                    row.favouriteClick = control
                elseif name == "TEXT_CLICK" then
                    row.click = control
                elseif name == "CODE_TEXT_BUILD" then
                    local codes = plainText(control.content):gsub("[%s%-]", "")

                    for code in codes:gmatch("%a%a%a") do
                        row.codes[#row.codes + 1] = code

                        for _, alias in ipairs(aliases.searchAliases[code:upper()] or {}) do
                            row.text[#row.text + 1] = plainText(alias)
                        end

                        for _, alias in ipairs(customAliases[code:upper()] or {}) do
                            row.text[#row.text + 1] = text.Trim(plainText(alias))
                        end
                    end
                end
            end
        end

        local name = cachedDestinations[table.concat(row.codes)]
        if name ~= nil then
            row.name = name
            row.text[#row.text + 1] = plainText(name)
        end
        rows[#rows + 1] = row
        return false
    end)

    -- Retain the client's chosen sort order rather than sorting by dynamic ID.
    table.sort(rows, function(a, b)
        if a.top == b.top then
            return a.index < b.index
        end

        return a.top < b.top
    end)

    return rows
end

function FairyRingMenu:Define()
    local entries = {}

    for _, name in ipairs(wheelControls) do
        entries[name] = {
            id = name:lower(),
            cursor = name:sub(-3) == "ACW" and id.Cursor.CURSOR_ROTATE_ANTICLOCKWISE
                or id.Cursor.CURSOR_ROTATE_CLOCKWISE,
        }
    end

    return {
        title = "Fairy Ring Teleport Network",
        entries = entries,
    }
end

-- Wheel identities remain stable while the native log is rebuilt or sorted.
function FairyRingMenu:ReadInterface()
    local window = component("MAINMODAL_WINDOW")
    local content = component("MAINMODAL_WINDOW_CONTENT")

    if window == nil or not window.visibleGlobal or content == nil then
        return nil
    end

    local rows = {}

    for index, name in ipairs(wheelControls) do
        local control = component(name)

        if control == nil then
            return nil
        end

        rows[#rows + 1] = {
            index = index,
            labels = { [name] = true },
            row = control,
            click = control,
            disabled = not control.visibleGlobal,
        }
    end

    return {
        window = window,
        content = content,
        nativeRows = rows,
        searchParent = component("LOG_CONTAINER_TOP"),
        keyboardListener = component("KEYBOARD_LISTENER"),
        logHolder = component("LOG_CONTENT_HOLDER"),
        logContent = component("LOG_CONTENT"),
        scrollbar = component("SCROLLBAR"),
        darkSeparator = component("LINE_DARK_TOP"),
        lightSeparator = component("LINE_LIGHT_TOP"),
    }
end

function FairyRingMenu:Matches(snapshot)
    local previous = self.session and self.session.menu.snapshot

    return TeleportMenu.Matches(self, snapshot)
        and previous.searchParent == snapshot.searchParent
        and previous.keyboardListener == snapshot.keyboardListener
        and previous.logHolder == snapshot.logHolder
        and previous.logContent == snapshot.logContent
        and previous.scrollbar == snapshot.scrollbar
        and previous.darkSeparator == snapshot.darkSeparator
        and previous.lightSeparator == snapshot.lightSeparator
end

return FairyRingMenu
