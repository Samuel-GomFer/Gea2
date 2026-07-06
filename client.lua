require "lib"

function send_map()
	local socket = require("socket")
	local puerto = tonumber(arg[1]) or 8080

	-- Crea el cliente
	--local client = assert(socket.connect("localhost", puerto))

	-- Envía un mensaje al servidor
	local msj = nil
	local f_map = io.open("./map/01.map.yaml")
	-- Leer los registros desde un fichero .map.yaml
	while true do
		local field = f_map:read("*l")

		-- Exit condition
		if field == nil then 
			break
		end

		--print(field)
		--client:send(field .. "\n")
	end
	-- Cierra la conexión
	--client:close()
end



-- Load cells from file
function load_cells(map_number)
	local f_map = io.open("./map/".. map_number .. ".map.yaml")
	local arr_cells = {}
	-- Leer los registros desde un fichero .map.yaml
	-- En el futuro los recibirá del servidor
	local i = 0			-- índice para guardar en un array de celdas
	while true do
		local field = f_map:read("*l")

		-- Exit condition
		if field == nil then 
			break
		end

		if string.sub(field, 1, 1) == "-" then
			i = i + 1
			arr_cells[i] = {}
			arr_cells[i].canvas = new_cell_canvas(60)
		end

		local line = split(field, ":")
		-- Elimina espacios en blanco al principio y al final.
		-- También elimina el guión que puede aparecer al principio
		line[1] = string.gsub(line[1], "^[%s-]*(.-)%s*$", "%1")
		if line[1] == "x" then
			arr_cells[i].x = line[2]
			arr_cells[i].size_x = 60
		elseif line[1] == "y" then
			arr_cells[i].y = line[2]
			arr_cells[i].size_y = 60
		elseif line[1] == "description" then
			arr_cells[i].description = line[2]
		end
	end
	return arr_cells
end

-- Create cell canvas
function new_cell_canvas(size)
	local canvas = love.graphics.newCanvas(size, size)
	love.graphics.setCanvas(canvas) 
	love.graphics.rectangle("line", 0, 0, size, size)

	local c =  255
  	love.graphics.setColor(love.math.colorFromBytes(c,c,c))
	for i = 1, 200 do
		local x = {	exp_negativa(size),        -- Izquierda
					size-exp_negativa(size),   -- Derecha
					math.random(size),         -- Arriba
					math.random(size)}         -- Abajo
		local y = { math.random(size),		   -- Izquierda
					math.random(size),		   -- Derecha
					exp_negativa(size),		   -- Arriba
					size - exp_negativa(size)} -- Abajo

		for i = 1, 4 do
			love.graphics.points(x[i], y[i])
		end
	end
	return canvas
end

function new_token(id)
	local t = {}
	t.raw = love.image.newImageData("img/tokens/"..id..".png")
	local w, h = t.raw:getDimensions()
	local w2 = w/2
	local h2 = h/2
	for y = 1, h-1 do
		for x = 1, w-1 do
			if (dist(x, y, w2, h2) > w2) then
				t.raw:setPixel(x, y, 0, 0, 0, 0)
			end
		end
	end
	t.img = love.graphics.newImage(t.raw)
	return t
end
