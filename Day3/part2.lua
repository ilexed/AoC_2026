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

local function findAll3Squares(map)
    local rows = #map
    local cols = #map[1]
    assert(rows == cols, "data aint square g")
    local count = 0

    local tree = "#"

    local n = 3

    -- Check no rotation (rot = 0)
    local rot = 0
    for row = 1, rows-(n-1) do
        for col = 1, cols-(n-1) do
            if isTree(map, row, col) and isTree(map, row+(n-1), col) and isTree(map, row, col+(n-1)) and isTree(map, row+(n-1), col+(n-1)) then
                count = count + 1
            end
        end
    end

    -- Check first rotation (rot = 1)
    rot = 1
    for row = 1, rows-(n-1) do -- for row = 1, rows-2
        for col = 1+(rot), cols-(rot) do -- for cols = 1, cols-1
            if isTree(map, row, col) and isTree(map, row+(n-1), col) and isTree(map, row+(rot), col-(rot)) and isTree(map, row+(rot), col-(rot)) then
                count = count + 1
            end
        end
    end

    return count
end

local function findAll4Squares(map)
    local rows = #map
    local cols = #map[1]
    assert(rows == cols, "data aint square g")
    local count = 0

    local tree = "#"

    local n = 4

    -- Check no rotation (rot = 0)
    local rot = 0
    for row = 1, rows-(n-1) do
        for col = 1, cols-(n-1) do
            if isTree(map, row, col) and isTree(map, row+(n-1), col) and isTree(map, row, col+(n-1)) and isTree(map, row+(n-1), col+(n-1)) then
                count = count + 1
            end
        end
    end

    -- Check first rotation (rot = 1)
    rot = 1
    for row = 1, rows-(n-1) do -- for row = 1, rows-3
        for col = 1 + rot, cols-(n-1-rot) do -- for row = 2, cols-2
            if isTree(map, row, col) and isTree(map, row+(n-1), col+(rot)) and isTree(map, row+(n-2), col+(-rot)) and isTree(map, row+(n-3), col+(n-1-rot)) then
                count = count + 1
            end
        end
    end

    -- Check second rotation (rot = 2)
    rot = 2
    for row = 1, rows-(n-1) do -- for row = 1, rows-3
        for col = 1 + rot, cols-(n-1-rot) do -- for col = 3, cols-1
            if isTree(map, row, col) and isTree(map, row+(n-1), col+(  )) and isTree(map, row+(n-2), col+(-rot)) and isTree(map, row+(n-3), col+(n-1-rot)) then
                count = count + 1
            end
        end
    end

    return count
end

print(findAll4Squares(example4))