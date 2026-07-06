require "lib"

map = {
	["size_x"] = 30,
	["size_y"] = 17,
	["tile_size_x"] = 60,
	["tile_size_y"] = 60,
	arr_chamber = {},
	map_id = {}
}
-- Init: map_id
for x = 1, map["size_x"] do
	map.map_id[x] = {}
end
for y = 1, map["size_y"] do
	for x = 1, map["size_x"] do
		map.map_id[x][y] = 0
	end
end


function chambers(n)
	-- Generar las cámaras
	local exit = false
	while true do
	--for id = 1, 10 do	-- number of chambers
		local size_x = math.random(2, 4)
		local size_y = math.random(2, 4)
		local x = math.random(1, map["size_x"]-size_x)
		local y = math.random(1, map["size_y"]-size_y)
		local ch = {
			["id"]     = id,
			["size_x"] = size_x,
			["size_y"] = size_y,
			["x"]      = x,
			["y"]      = y
		}
		
		if map_test_value(x, y, x+size_x-1, y+size_y-1, 0) then
			map_fill(x, y, x+size_x-1, y+size_y-1, ch["id"])
			table.insert(map.arr_chamber, ch)
			n = n - 1
		end
		if n == 0 then break end
	end

end



function corridors(ch1, ch2)
	local x1 = math.random(1, ch1["size_x"])  + ch1["x"] - 1
	local y1 = math.random(1, ch1["size_y"])  + ch1["y"] - 1
	local x2 = math.random(1, ch2["size_x"]) + ch2["x"] - 1
	local y2 = math.random(1, ch2["size_y"]) + ch2["y"] - 1
	local x = x1
	local y = -1
	for y = math.min(y1,y2), math.max(y1, y2) do
		if (map.map_id[x][y] == 0) then 
			local s = "- type : cell\n"
			s = s .. "  x : "..x.."\n"
			s = s .. "  y : "..y.."\n"
			s = s .. "  description : pasillo\n"
			s = s .. "  mov : 1"
			print(s)
			map.map_id[x][y] = -1
		end
	end
	y = y2
	for x = math.min(x1,x2), math.max(x1,x2) do
		if (map.map_id[x][y] == 0) then 
			local s = "- type : cell\n"
			s = s .. "  x : "..x.."\n"
			s = s .. "  y : "..y.."\n"
			s = s .. "  description : pasillo\n"
			s = s .. "  mov : 1"
			print(s)
			map.map_id[x][y] = -1
		end
	end
end


-- Test if a set of cells are of map_id == value
function map_test_value(x1, y1, x2, y2, value)
	for y = y1, y2 do
		for x = x1, x2 do
			if map.map_id[x][y] ~= value then
				return false
			end
		end
	end
	return true
end

-- Fill the map_id from (x1,y1) to (x2,y2)
function map_fill(x1, y1, x2, y2, val)
	for y = math.min(y1,y2), math.max(y1,y2) do
		for x = math.min(x1,x2), math.max(x1,x2) do
			if map.map_id[x][y] == 0 then
				local s = "- type : cell\n"
				s = s .. "  x : "..x.."\n"
				s = s .. "  y : "..y.."\n"
				s = s .. "  description : dungeon\n"
				s = s .. "  mov : 1"
				print(s)
				map.map_id[x][y] = val
			end
		end
	end
end

-- START
math.randomseed(9)
local n_chambers = 12
chambers(n_chambers)
for i = 2, n_chambers do
	corridors(map.arr_chamber[1], map.arr_chamber[i])
end
for i = 4, n_chambers-1 do
	--corridors(map.arr_chamber[4], map.arr_chamber[i+1])
end
