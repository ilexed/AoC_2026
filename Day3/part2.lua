require "AoC_helpers"

local data = {}

-- Read in data as a 2d table of characters.
for line in io.lines("Day3/data.txt") do
    local t = line:toTable()
    table.insert(data, t)
end

--[
local example1 = {
    {"#",".",".","#",".",".","#"},
    {".",".",".",".",".",".","."},
    {".",".",".",".",".",".","."},
    {"#",".",".","#",".",".","#"},
    {".",".",".",".",".",".","."},
    {".",".",".",".",".",".","."},
    {"#",".",".","#",".",".","#"},
}

local example2 = {
    {".",".","#",".",".",".","."},
    {".",".",".",".","#",".","."},
    {".","#",".",".",".",".","#"},
    {".",".",".","#",".",".","."},
    {"#",".",".",".",".","#","."},
    {".",".","#",".",".",".","."},
    {".",".",".",".","#",".","."},
}

local example3 = {
    {"#","#","#","#","#","#","#"},
    {"#","#","#","#","#","#","#"},
    {"#","#","#","#","#","#","#"},
    {"#","#","#","#","#","#","#"},
    {"#","#","#","#","#","#","#"},
    {"#","#","#","#","#","#","#"},
    {"#","#","#","#","#","#","#"},
}

local example4 = {
    {"#","#","#","#","#"},
    {"#","#","#","#","#"},
    {"#","#","#","#","#"},
    {"#","#","#","#","#"},
    {"#","#","#","#","#"},
}
--]]

local function isTree(map, row, col)
    return map[row][col] == "#"
end

local function getAllSquareCoordinates(row, col, n)
    -- Returns a table of tables containing the row and column values for each square of size n relative to a row and col

    -- No garauntee that coords are in bouunds of the map - check when called.

    local res = {}

    -- Firstly with no rotation
    local topLeft, topRight, bottomLeft, bottomRight = {row, col}, {row, col+(n-1)}, {row+(n-1), col}, {row+(n-1), col+(n-1)}
    table.insert(res, {topLeft, topRight, bottomLeft, bottomRight})

    for i = 1, n-2 do
        topLeft = {topLeft[1], topLeft[2] + 1}
        topRight = {topRight[1] + 1, topRight[2]}
        bottomLeft = {bottomLeft[1] - 1, bottomLeft[2]}
        bottomRight = {bottomRight[1], bottomRight[2] - 1}
        table.insert(res, {topLeft, topRight, bottomLeft, bottomRight})
    end

    return res
end 

local function printCoords(coords)
    for rot, coords in ipairs(coords) do
        print("Rotation " .. rot)
        for _, corner in ipairs(coords) do
            
            print(string.join(" ", "ROW:", corner[1], "COL:", corner[2]))
        end
        print()
    end
end

local function coordsInBounds(map, coords)
    local mapSize = #map
    for _, corner in ipairs(coords) do
        if corner[1] < 1 or corner[1] > mapSize then
            return false
        end

        if corner[2] < 1 or corner[2] > mapSize then
            return false
        end

    end

    return true
end

local function isTreeSquare(map, coords)
    for _, corner in ipairs(coords) do
        if not isTree(map, corner[1], corner[2]) then return false end
    end
    return true
end

local function getSolution(map)
    local count = 0
    local rows = #map
    local cols = #map[1]

    assert(rows == cols)


    -- Actually insanely slow and unoptimized but it works.

    for n = 2, rows do
        for row = 1, rows-(n-1) do
            for col = 1, cols-(n-1) do
                local coordSet = getAllSquareCoordinates(row, col, n)
                for _, coords in ipairs(coordSet) do
                    if coordsInBounds(map ,coords) and isTreeSquare(map, coords) then
                        count = count + 1
                    end
                end
            end
        end
    end

    return count
end

print(getSolution(data)) -- 912