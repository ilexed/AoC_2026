require "AoC_helpers"

local instructions = {}

function instructions.at(x, y)
    return {x = x, y = y}
end

function instructions.from(a, x, y)
    local res = {}
    res.x = a.x + x
    res.y = a.y + y

    return res
end

function instructions.between(a, b)
    local res = {}
    res.x = (a.x + b.x) // 2
    res.y = {a.y + b.y} // 2

    return res
end




local function parseInstruction(line)
    --[[
        Instruction will have form:
        instruction = {
            type = "at" / "from" / "between"
            a = num         -- Used for from and between
            b = num         -- Only used for between
            x = num         -- Not needed for between
            y = num         -- Not needed for between
        }
    ]]

    local instruction = {}

    local _, idx = line:find("is")
    local parts = line:sub(idx+2, -1):split(" ")
    
    local instructionType = parts[1]
    print(instructionType)
    
    if instructionType == "at" or instructionType == "from" or instructionType == "between" then
        instruction.type = instructionType
        
    end

    --for k, v in pairs(parts) do print(v) end
end


local function formatData(data)
    -- Turns data into a table with a key followed by an instruction table for its whereabouts.
end

local example = {
    "A is at 10606,13707",
    "B is +17,-161 from A",
    "C is -91,+60 from D",
    "E is at 10379,13888",
    "G is +0,-0 from H",
    "SHOVEL is between F and C",
    "F is at 9960,13817",
    "D is between E and B",
}

for _, line in ipairs(example) do
    parseInstruction(line)
end