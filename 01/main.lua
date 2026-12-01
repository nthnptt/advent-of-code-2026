local function print_table(array)
  for index, data in ipairs(array) do
    print(index)
    for key, value in pairs(data) do
      print('\\t', key, value)
    end
  end
end

local items_map = {}
local filename = (arg[1] or "data.txt")

for item in io.lines(filename) do
  items_map[item] = (items_map[item] or 0) + 1
end

local items = {}
for item, count in pairs(items_map) do
  items[#items + 1] = { item = tonumber(item), count = count }
end


table.sort(items, function(a, b) return a.count > b.count end)

print_table(items);

local result = items[1].item * items[2].item * items[3].item
print("Response 1: ", result)

local result2 = items[#items].item * items[#items - 1].item * items[#items - 2].item
print(items[#items].item, items[#items - 1].item, items[#items - 2].item)
print("Response 2: ", result2)
