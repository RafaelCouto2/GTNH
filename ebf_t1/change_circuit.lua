local args = {...}
local comp = require("get_component")
local component = require("component")

component.gt_machine.setCircuitConfiguration(tonumber(args[1]))

