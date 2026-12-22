local component = require("component")
local event = require("event")
local modem = component.modem
local PORT = 100
local handlers = require("handler")

modem.open(PORT)

while true do
    local _, _, sender, port, _, command = event.pull("modem_message")

    local handler = handlers[command]

    if handler then
        local success, result = pcall(handler)
        if success then
            modem.send(sender, port, true, result)
        else
            modem.send(sender, port, false, tostring(result))
        end
    end
end
