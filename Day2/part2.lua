require "AoC_helpers"

local f = assert(io.open("Day2/data.txt", "r"))
local instructions = f:read()
f:close()

local waypointStrengths = {
    o = 1,
    y = 2,
    g = 3,
    b = 4,
    v = 5,
    r = 6
}

local function goToNextWaypoint(count, current, target)
    local currentIdx = nil
    local waypoints = "roygbv"
    local strlen = #waypoints

    if target == current then return count + strlen end

    local i = waypoints:find(current)

    while waypoints:sub(i, i) ~= target do
        i = i % strlen + 1
        count = count + 1
    end

    return count
end

local function getSolution()
    -- Convert string to a table of chars.
    instructions = string.toTable(instructions)

    -- Sort table to maximise robot distance.
    table.sort(instructions, function(a, b) return waypointStrengths[a] > waypointStrengths[b] end)

    -- Convert the table back to a string.
    instructions = table.concat(instructions, "")

    local count = 0

    local currentWaypoint = "r"
    for i = 1, #instructions do
        local targetWaypoint = instructions:sub(i, i)
        count = goToNextWaypoint(count, currentWaypoint, targetWaypoint)
        currentWaypoint = targetWaypoint
    end

    return count
end

print(getSolution())