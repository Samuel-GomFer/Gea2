-- Split string into array
function split (str, sep)
	if sep == nil then
			sep = "%s"
	end
	local t={}
	for str in string.gmatch(str, "([^"..sep.."]+)") do
		local str_strip = string.gsub(str, "^%s*(.-)%s*$", "%1")
		table.insert(t, str_strip)	-- Sin espacios en blanco
	end
	return t
end

-- Compute distance between two points
function dist(x1, y1, x2, y2)
	return math.sqrt(math.pow(x1-x2,2)+math.pow(y1-y2,2))
end

-- Print array in screen
function print_r(arr, deep)
	deep = deep or 1
	print()
	for k, v in pairs(arr) do
		if type(v) == "table" then
			print_r(v, deep+1)
		else
			local spaces = ""
			for i = 2, deep do
				spaces = spaces .. "  "
			end
			print(spaces .. k .. " : " .. tostring(v))
		end
	end
end

-- Checkpoint
function test(txt)
	print("TEST: "..txt)
	love.event.quit()
	os.exit()
end

-- f(x)=e^{bx}
function exp_negativa(size)
	local b = 0.08	
	local y = size * math.exp(-b * math.random(size))
	return math.min(math.random(1, math.ceil(y)), size)
end

