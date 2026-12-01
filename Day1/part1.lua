local data = {}

for line in io.lines("Day1/data.txt") do
    table.insert(data, line)
end

local function getSolution()

    local ids = {}
    local counts = {}

    -- Add all unique ids to ids, and count #id appearances in counts where index = id.
    for _, id in ipairs(data) do
        if not counts[id] then table.insert(ids, id) end
        counts[id] = counts[id] and counts[id] + 1 or 1
    end

    -- Sort the table of ids according to their count
    table.sort(ids, function(a, b) return counts[a] > counts[b] end) 


    -- Return the product of the three ids with the highest count
    return (ids[1] * ids[2] * ids[3])
end

print(getSolution()) --> 11420235