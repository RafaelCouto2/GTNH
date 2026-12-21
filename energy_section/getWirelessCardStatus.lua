local component = require("component")
local modem = component.modem

print(string.format("Wireless modem address: %s \n", modem.address))
print(string.format("Wireless modem strength: %s \n", modem.getStrength()))
print(string.format("Wireless modem status: %s \n", modem.isWireless()))