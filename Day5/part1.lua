-- Define the buttons manually.

local buttons = {}

buttons["[*7]"] = function(value)
    value = value * 7
    return value | 0
end

buttons["[*5]"] = function(value)
    value = value * 5
    return value | 0
end

buttons["[bksp]"] = function(value)
    value = tostring(value)
    if #value == 1 then return 0 end
    value = value:sub(1, -2)
    value = tonumber(value)
    return value | 0
end

buttons["[1->9]"] = function(value)
    value = tostring(value)
    value = value:gsub("1", "9")
    value = tonumber(value)
    return value | 0
end

buttons["[0->2]"] = function(value)
    value = tostring(value)
    value = value:gsub("0", "2")
    value = tonumber(value)
    return value | 0
end

buttons["[9]"] = function(value)
    if value == 0 then return 9 end
    value = tostring(value)
    value = value .. 9
    value = tonumber(value)
    return value | 0
end

buttons["[6]"] = function(value)
    if value == 0 then return 7 end
    value = tostring(value)
    value = value .. 7
    value = tonumber(value)
    return value | 0
end


buttons["[oct]"] = function(value)
    if value == 0 then return 0 end

    local octal = ""
    while value > 0 do
        remainder = value % 8
        octal = tostring(remainder) .. octal
        value = value // 8
    end

    octal = tonumber(octal) | 0
    return octal
end

buttons["[/2]"] = function(value)
    return (value // 2) | 0
end


local seen = {}

for _, func1 in pairs(buttons) do
    assert(type(func1) == "function")
    local value = 0
    value = func1(value)
    if not seen[value] then seen[value] = true end
    for _, func2 in pairs(buttons) do
        value = 0
        value = func2(func1(value))
        if not seen[value] then seen[value] = true end
        for _, func3 in pairs(buttons) do
            value = 0
            value = func3(func2(func1(value)))
            if not seen[value] then seen[value] = true end
        end
    end
end


local values = {}
local sum = 0

for k, v in pairs(seen) do
    table.insert(values, k)
    sum = sum + k
end
table.sort(values)
for _, v in ipairs(values) do 
    print(v)
end
print("SUM " .. sum)