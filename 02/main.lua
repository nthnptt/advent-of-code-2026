local filename = arg[1] or "data.txt"

PATH_COST = {
	{ 6, 1, 2, 3, 4, 5 },
	{ 5, 6, 1, 2, 3, 4 },
	{ 4, 5, 6, 1, 2, 3 },
	{ 3, 4, 5, 6, 1, 2 },
	{ 2, 3, 4, 5, 6, 1 },
	{ 1, 2, 3, 4, 5, 6 },
}

COLOR_TO_INDEX = {
	["r"] = 1,
	["o"] = 2,
	["y"] = 3,
	["g"] = 4,
	["b"] = 5,
	["v"] = 6,
}

local function color_index(color)
	return COLOR_TO_INDEX[color]
end

local function distance_between(from, to)
	return PATH_COST[from][to]
end

local function read_file(path)
	local file = io.open(path, "rb")
	if not file then
		error("File not found")
	end
	local content = file:read("*a")
	file:close()
	return content
end

local function split_string_to_chars(s)
	local result = {}
	local trimmed = s:match("^%s*(.-)%s*$")
	for char in trimmed:gmatch(".") do
		result[#result + 1] = char
	end
	return result
end

local function split_program(file)
	local input = read_file(file)
	return split_string_to_chars(input)
end

local distance = 0
local lastColorIndex = color_index("r")

for _, color in ipairs(split_program(filename)) do
	local index = color_index(color)
	distance = distance + distance_between(lastColorIndex, index)
	lastColorIndex = index
end

print(distance)
