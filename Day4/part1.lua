require "AoC_helpers"

local colors = {"r", "o", "y", "g", "b", "v"}

local examples = {
    "rgbrgbrgbr",
    "?rv",
    "o??v???y",
    "??bg?v??",
    "??b?????",
    "???",
}

local function getUniqueCharacters(barcode)
    local count = 0
    local seen = {}
    local uniqueCharacters = {}
    for i = 1, #barcode do

        local letter = barcode:sub(i, i)
        if not seen[letter] then
            count = count + 1
            seen[letter] = true
            table.insert(uniqueCharacters, letter)
        end

    end

    return uniqueCharacters
end

local function getShortestRepeatingUnit(barcode)
    local units = {}
    for i = 1, #barcode do
        local unit = barcode:sub(1, i)
        local j, k = 1, 1
        while barcode:sub(j,j) == unit:sub(k,k) do
            k = k % #unit + 1
            j = j + 1

            if j > #barcode then table.insert(units, unit) break end
        end
    end

    if units[1] then return units[1] else print("No repeating unit??") end
end


local barcode = "??a??a?"

local uniqueCharacters = getUniqueCharacters(barcode)
if #uniqueCharacters == 1 and uniqueCharacters[1] == "?" then print("all ?, so 1") end
if #uniqueCharacters == 2 then
    if uniqueCharacters[1] == "?" or uniqueCharacters[2] == "?" then
        print("Can all be 1 so 1")
    end
end

--[[
for _, barcode in ipairs(examples) do
    print(getUniqueCharacters(barcode))
end
--]]