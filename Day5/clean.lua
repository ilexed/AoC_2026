local function add(a, value)
    if value == 0 then return a end
    value, a = tostring(value), tostring(a)
    value = tonumber(value .. a)
    return value
end

local function multiply(a, value)
    return value * a
end

local function divide(a, value)
    return value // a
end

local function convert(a, b, value)
    value, a, b = tostring(value), tostring(a), tostring(b)
    value = value:gsub(a, b)
    return tonumber(value)
end

local function bksp(value)
    value = tostring(value)
    if #value == 1 then return 0 end
    value = tonumber(value:sub(1, -2))
    return value
end

local function oct(value)
    if value == 0 then return 0 end

    local octal = ""
    while value > 0 do
        remainder = value % 8
        octal = tostring(remainder) .. octal
        value = value // 8
    end

    octal = tonumber(octal)
    return octal
end

local function setButtons(data)
    local buttons = {}
    for _, key in ipairs(data) do

        if key:find("%[%d%]") then
            local a = tonumber(key:sub(key:find("%d")))
            buttons[key] = function(value) return add(a, value) end

        elseif key:find("%[%*%d%]") then
            local a = tonumber(key:sub(key:find("%d")))
            buttons[key] = function(value) return multiply(a, value) end

        elseif key:find("%[%/%d%]") then
            local a = tonumber(key:sub(key:find("%d")))
            buttons[key] = function(value) return divide(a, value) end


        elseif key:find("%[%d%-%>%d%]") then
            local a_idx = key:find("%d")
            local b_idx = a_idx + 3
            local a, b = tonumber(key:sub(a_idx, a_idx)), tonumber(key:sub(b_idx, b_idx))
            buttons[key] = function(value) return convert(a, b, value) end

        elseif key:find("%[bksp%]") then
            buttons[key] = bksp

        elseif key:find("%[oct%]") then
            buttons[key] = oct

        else
            error("Tried to parse an invalid key: " .. tostring(key))
        end
    end

    return buttons
end