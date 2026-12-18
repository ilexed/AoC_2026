require "AoC_helpers"

local data = {}
for line in io.lines("Day4/data.txt") do
    table.insert(data, line)
end

local colors = {"r", "o", "y", "g", "b", "v"}

local examples = {
    "rgbrgbrgbr",
    "?rv",
    "o??v???y",
    "??bg?v??",
    "??b?????",
    "???",
    "?vr???",
}

local unitSize = 1

local unit = "rgb"

local function isRepeatUnit(unit, barcode)
    local unitSize = #unit

    while
