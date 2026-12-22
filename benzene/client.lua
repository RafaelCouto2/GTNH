local args = {...}
local component = require("component")
local event = require("event")
local serialization = require("serialization")
local interface = require("interface")
local modem = component.modem
local PORT = 100
local SERVER
local data = {}
local running = true

if not args[1] then
    return
end

local function stop()
    running = false
end


local function findServer()
    modem.broadcast(PORT, "PING")
    local signal, _, sender, port, distance, success, result = 
        event.pull(2, "modem_message")
        if signal and success and result == "PONG" then
            SERVER = sender
            return true
        end
        return false
end

local function sendRequest(request)
    modem.send(SERVER, PORT, request)
    local signal, _, sender, port, distance, success, result = 
        event.pull(5, "modem_message", modem.address, SERVER, PORT)
    
    if not signal then
        print("Timeout: Não respondeu.")
        return
    end
    return success, result
end

modem.open(PORT)

event.listen("interrupted", stop)

while running do
    if not findServer() then
        break
    end
    local success, result = sendRequest(args[1])
    if success then
        ---@cast result string
        data.benzene = serialization.unserialize(result)
        interface.draw(data.benzene[1])
    else 
        break;
    end
    os.sleep(1)
end

event.ignore("interrupted", stop)
modem.close(PORT)
interface.clear()

print("Encerrado.")