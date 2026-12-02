function string.join(delimiter, ...)
    assert(type(delimiter) == "string", "Delimiter must be a string, was " .. type(delimiter))

    local args = {...}
    local result = ""

    for i = 1, #args do
        result = result .. tostring(args[i])
        if i ~= #args then result = result .. delimiter end
    end

    return result
end

function string.split(str, delimiter)
    local result = {}
    local atIdx = 1

    assert(type(delimiter) == "string", "Delimiter must be a string, was " .. type(delimiter))

    for i = 1, #str do
        if str:sub(i, i) == delimiter then
            table.insert(result, str:sub(atIdx, i-1))
            atIdx = i+1
        end

        if i == #str then
            table.insert(result, str:sub(atIdx))
        end
    end
    

    return result
end

function string.strip(str)
    local l = 1
    while str:sub(l,l) == ' ' do
        l = l+1
    end

    local r = #str
    while str:sub(r,r) == ' ' do
        r = r-1
    end

    return str:sub(l,r)
end

function string.set(str, idx, char)
    local strlen = #str
    local result = ""

    if idx == 1 then
        result = char .. str:sub(2, strlen)
    elseif idx == strlen then
        result = str:sub(1, strlen-1) .. char
    else
        result = str:sub(1, idx-1) .. char .. str:sub(idx+1, strlen)
    end
    
    return result
end

function string.toTable(str)
    local strlen = #str
    local t = {}

    for i = 1, strlen do
        table.insert(t, str:sub(i, i))
    end

    return t 
end