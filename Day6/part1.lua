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

local function incrementCornerToCenter(data, corner)
    local current1, current2 = table.unpack(data[corner])
    assert(current1 and current2, "Ye u fucked it")
    local commonLights = getCommonLights(data, current1, current2)
    assert(#commonLights == 2, "idk")
    local nextLight = commonLights[1] ~= corner and commonLights[1] or commonLights[2]

    return nextLight, current1, current2
end

local function incrementLightToCenter(data, light, from1, from2)
    local connected = data[light]
    assert(#connected == 4, "This is an edge or corner light." .. tostring(#connected))

    for idx, l in ipairs(connected) do
        if l == from1 or l == from2 then
            table.remove(connected, idx)
        end
    end

    local current1, current2 = table.unpack(connected)
    local commonLights = getCommonLights(data, current1, current2)
    assert(#commonLights == 2, "There were " .. #commonLights .. " not the expected 2 " .. current1 .. " " .. current2 .. " " .. light)
    local newLight = commonLights[1] ~= light and commonLights[1] or commonLights[2] 

    return newLight, current1, current2
end

local function getSolution(data)
    
    local c1, c2, c3, c4 = table.unpack(getCorners(data))
    print(c1, c2, c3, c4)
    
    -- Increment so we are no longer at the corners.
    c1, i1, i2 = incrementCornerToCenter(data, c1)
    c2, j1, j2 = incrementCornerToCenter(data, c2)
    c3, k1, k2 = incrementCornerToCenter(data, c3)
    c4, z1, z2 = incrementCornerToCenter(data, c4)

    print(c1, c2, c3, c4)

    -- If the lights are 3x3 like exmaple then they will all be the same here:
    if c1 == c2  and c2 == c3 and c3 == c4 then return c1 end

    while not (c1 == c2  and c2 == c3 and c3 == c4) do
        c1, i1, i2 = incrementLightToCenter(data, c1, i1, i2)
        c2, j1, j2 = incrementLightToCenter(data, c2, j1, j2)
        c3, k1, k2 = incrementLightToCenter(data, c3, k1, k2)
        c4, z1, z2 = incrementLightToCenter(data, c4, z1, z2)
        print(c1, c2, c3, c4)
    end

    return c1

end

local data = setAllConnected(data)
for k,v in ipairs(data[422]) do print(v) end

print(getSolution(data))


--[[
example = setAllConnected(example)
local common = getCommonLights(example, 1, 9)
for _, light in ipairs(common) do
    print(light)
end
--]]

