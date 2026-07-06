local socket = require("socket")
local puerto = tonumber(arg[1]) or 8080

-- Crea el servidor
local server = assert(socket.bind("*", puerto))

-- Espera una conexión
print("Esperando conexión en el puerto " .. puerto .. "...")
local client = server:accept()
print("Conexión establecida.")

-- Lee los datos del cliente
local line = nil
while (line ~= " ") do
	line, err = client:receive()
	if not err then
	  print("Mensaje recibido: " .. line)
	end
end

-- Cierra la conexión
client:close()
