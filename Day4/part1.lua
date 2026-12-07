require "AoC_helpers"

local data = {}
for line in io.lines("Day4/data.txt") do
    table.insert(data, line)
end

local colors = {"r", "o", "y", "g", "b", "v"}

local examples = {
    "rgbrgbrgbr",
    "?rv",
    "o??v???y",
    "??bg?v??",
    "??b?????",
    "???",
    "?vr???",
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

local function getLastSignificantIndex(barcode)
    if not barcode:find("?") then return #barcode end

    local idx = 1
    for i = 1, #barcode do
        if barcode:sub(i, i) ~= "?" then idx = i end
    end

    return idx
end

local function barcodeComp(b1, b2)
    local len1, len2 = #b1, #b2
    local minLength = len1 >= len2 and len2 or len1
    local maxLen = len1 >= len2 and len1 or len2

    local j, k = 1, 1

    for i = 1, minLength do
        local char1, char2 = b1:sub(j,j), b2:sub(k, k)
        if char1 ~= char2 and not (char1 == "?" or char2 == "?") then
            return false
        end

        j = j % len1 + 1
        k = k % len2 + 1
    end

    return true, maxLen
end

local function getMinInstructions(barcode)
    local uniqueChars = getUniqueCharacters(barcode)
    -- All 1 color or all ? so can use 1 instructions.
    if #uniqueChars == 1 then return 1 end
    -- All ? with one color, so we can use 1 instruction - the color.
    if #uniqueChars == 2 and (uniqueChars[1] == "?" or uniqueChars[2] == "?") then return 1 end

    -- If there is no ? then just find the length of the shortest repeat unit.
    if not barcode:find("?") then return #getShortestRepeatingUnit(barcode) end

    local bestMin = #barcode
    for i = 1, #barcode-1 do
        local part1 = barcode:sub(1, i)
        local part2 = barcode:sub(i+1, -1)
        local equality, minInstructions = barcodeComp(part1, part2)
        if minInstructions and minInstructions < bestMin then bestMin = minInstructions end
    end
    return bestMin
end

local function getSolution(data)
    local count = 0
    for idx, barcode in ipairs(data) do
        local minInstructions = getMinInstructions(barcode)
        print("Line: " .. idx .. "; Min: " ..  minInstructions)
        count = count + minInstructions
    end

    return count
end

print(getSolution(data))