require "AoC_helpers"

local data = {}

-- Read in data as a 2d table of characters.
for line in io.lines("Day3/data.txt") do
    local t = line:toTable()
    table.insert(data, t)
end

--[[
local example1 = {
    {"#","#","#",".","."},
    {"#","#","#",".","."},
    {".",".",".","#","#"},
    {".",".",".","#","#"},
    {".",".",".",".","."},
}

local example2 = {
    {"#",".","#","#","#"},
    {".","#","#",".","#"},
    {"#","#",".","#","#"},
    {".","#",".","#","."},
    {".","#","#",".","#"},
}

local example3 = {
    {"#","#","#","#","#"},
    {"#","#","#","#","#"},
    {"#","#","#","#","#"},
    {"#","#","#","#","#"},
    {"#","#","#","#","#"},
}

local example4 = {
    {"#",".",".","#",".",".","#"},
    {".",".",".",".",".",".","."},
    {".",".",".",".",".",".","."},
    {"#",".",".",".",".",".","#"},
    {".",".",".",".",".",".","."},
    {".",".",".",".",".",".","."},
    {"#",".",".","#",".",".","#"},
}
--]]

local function countSquaresOfSize(map, n, count)
    local count = count
    local tree = "#"
    local row, col = 1, 1

    while row + n <= #map do
        while col + n <= #map do
            if map[row][col] == tree and map[row][col+n] == tree and map[row+n][col] == tree and map[row+n][col+n] == tree then
                print(string.join(" ", "Found tree of size", n+1, "at row:", row, "col:", col))
                count = count + 1
            end
            col = col + 1
        end
        col = 1
        row = row + 1
    end

    return count
end

local function countAllSquares(map)
    local count = 0

    local rows = #map
    local cols = #map[1]

    assert(rows == cols, "Data is not square.")

    for n = 1, (rows-1) do
        count = countSquaresOfSize(map, n, count)     
    end

    return count
end

print(countAllSquares(data)) --> 285