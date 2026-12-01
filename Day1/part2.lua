local data = {}

for line in io.lines("Day1/data.txt") do
    table.insert(data, line)
end

local function getSolution()

    local t = {}

    for _, ID in ipairs(data) do
        t[ID] = t[ID] and t[ID] + 1 or 1
    end


    local code1, count1 = nil, 100
    local code2, count2 = nil, 100
    local code3, count3 = nil, 100

    for ID, count in pairs(t) do 
        if count < count1 then
            code3, count3 = code2, count2
            code2, count2 = code1, count1
            code1, count1 = ID, count
        elseif count < count2 then
            code3, count3 = code2, count2
            code2, count2 = ID, count
        elseif count < count3 then
            code3, count3 = ID, count
        end
    end

    return code1 * code2 * code3
end

print(getSolution())