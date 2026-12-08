require "AoC_helpers"

local data = {}
for line in io.lines("Day6/data.txt") do
    line = line:split("-")
    key = tonumber(line[1])
    connectedLights = line[2]:split(",")
    for idx, connected in ipairs(connectedLights) do
        connectedLights[idx] = tonumber(connected)
    end

    data[key] = connectedLights
end

local function printData(data)
    for light, connected in ipairs(data) do
        local str = "[" .. light .. "] " .. "{"
        str = str .. table.concat(connected, ", ") .. "}" .. " Num Connections: " .. tostring(#connected)
        print(str)
    end
end

local example = {
    [7] = {8},
    [6] = {9,8},
    [1] = {4,6},
    [5] = {7,6,2},
    [9] = {2,4},
    [3] = {1},
    [8] = {3},
}

local function getConnections(data, light)
    local res = {}
    for key, connected in pairs(data) do
        if key == light then
            for _, connectedLight in ipairs(connected) do
                table.insert(res, connectedLight)
            end

        else
            for _, connectedLight in ipairs(connected) do
                if connectedLight == light then
                    table.insert(res, key)
                end
            end
        end
    end

    table.sort(res)
    return res
end

local function setAllConnected(data)
    local connections = {}
    
    local seenLights = {}

    for k, v in pairs(data) do
        seenLights[k] = true
        for _, l in ipairs(v) do
            seenLights[l] = true
        end
    end

    for light, v in pairs(seenLights) do
        local connected = getConnections(data, light)
        connections[light] = connected
    end

    return connections
end

local function getCorners(data)
    local corners = {}
    for light, connected in ipairs(data) do
        if #connected == 2 then
            table.insert(corners, light)
        end
    end

    return corners
end

local function getCommonLights(data, light1, light2)
    local common = {}
    for _, l1 in ipairs(data[light1]) do
        for _, l2 in ipairs(data[light2]) do
            if l1 == l2 then
                table.insert(common, l1)
            end
        end
    end

    return common
end


local function getSolution(data)
    local data = setAllConnected(data)
    local corners = getCorners(data)

    for _, corner in ipairs(corners) do
        local light1, light2 = table.unpack(data[corner])
    end
end

--[[
example = setAllConnected(example)
local common = getCommonLights(example, 1, 9)
for _, light in ipairs(common) do
    print(light)
end
--]]

