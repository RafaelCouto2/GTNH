local component = require("component")
local supertankproxy = component.proxy("ad503e54-246b-4149-bfe3-8a015897f274")
local supertank = component.gt_machine.getEUStored()

print(string.format("Super Tank EU Stored: %s \n", supertank))