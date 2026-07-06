require "client"

arr_cell = {}
arr_tokens = {}
arr_tokens[1] = {}


function love.load()
	math.randomseed(os.time())
	love.window.setMode(1024, 768)
    love.window.setFullscreen(true)
	arr_cell = load_cells("02")
	--send_map()

	arr_tokens[1] = new_token("001")
	love.graphics.setCanvas() -- Restablece el foco al lienzo general
end


function love.keypressed(key)
	if key == 'f' then
		local fullscreen = not love.window.getFullscreen()
		love.window.setFullscreen(fullscreen)
	elseif key == 'q' then
		love.event.quit()
	end
end


function love.update(dt)
end

function love.draw()
	-- Cells
	for k,cell in ipairs(arr_cell) do
		love.graphics.draw(
			cell.canvas, 
			(cell.x-1) * cell.size_x, 	-- x
			(cell.y-1) * cell.size_y) 	-- y
	end
	-- Tokens
	local x = arr_cell[1].x * 60
	local y = arr_cell[1].y * 60
	for k, token in ipairs(arr_tokens) do
	
		love.graphics.setCanvas(token.canvas)
			love.graphics.draw(
				token.img,
				x, y, 0, 
				60/token.img:getWidth(), 60/token.img:getHeight())

	end
	-- Circle arround tokens
	love.graphics.setColor(0,1,0)
	love.graphics.setLineWidth(5)
	love.graphics.circle("line", x+30, y+30, 30)
	love.graphics.setColor(1,1,1)

end
