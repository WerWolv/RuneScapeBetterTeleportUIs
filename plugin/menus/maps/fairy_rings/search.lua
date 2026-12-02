local text = require("impl/text")

local Search = {}
Search.__index = Search

local function same(left, right)
    if left == nil or right == nil or #left ~= #right then return false end
    for index, value in ipairs(left) do
        if value ~= right[index] then return false end
    end
    return true
end

local function copy(values)
    local result = {}
    for index, value in ipairs(values or {}) do result[index] = value end
    return result
end

function Search.New()
    return setmetatable({ entries = {}, scores = {}, codes = {}, count = 0 }, Search)
end

-- Native lists may return fresh row tables every frame. Cache by their actual
-- search data, so aliases, sorting and in-place client changes invalidate scores.
function Search:Update(rows, query, allowTypos)
    local codeQuery = query:gsub("[%s%-]", "")
    local exact = false
    for index, row in ipairs(rows) do
        local entry = self.entries[index]
        local code = entry and same(entry.codes, row.codes) and entry.code or table.concat(row.codes)
        self.codes[index] = code
        if code == codeQuery then exact = true end
    end
    local changed = self.query ~= query or self.allowTypos ~= allowTypos or self.exact ~= exact

    for index, row in ipairs(rows) do
        local entry = self.entries[index]
        if changed or entry == nil or not same(entry.codes, row.codes) or not same(entry.text, row.text) then
            local score
            if query == "" then
                score = 0
            elseif exact then
                score = self.codes[index] == codeQuery and math.huge or nil
            else
                for _, code in ipairs(row.codes) do
                    if codeQuery ~= "" and code:sub(1, #codeQuery) == codeQuery then
                        score = math.huge
                        break
                    end
                end
                if score == nil then score = text.FuzzyScore(row.text, query, allowTypos) end
            end
            self.entries[index] = { codes = copy(row.codes), code = self.codes[index], text = copy(row.text) }
            self.scores[index] = score
        end
    end
    for index = #rows + 1, self.count do
        self.entries[index], self.scores[index], self.codes[index] = nil, nil, nil
    end
    self.query, self.allowTypos, self.exact, self.count = query, allowTypos, exact, #rows
    return self.scores
end

return Search
