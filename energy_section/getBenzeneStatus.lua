local component = require("component")
local getcomponent = require("get_component")
local sides = require("sides")

local function getBenzeneStatus()
    local tank = getcomponent.findComponent("tank_controller")
    if not tank then
        error("Tank controller não encontrado.")
    end
    return tank.getFluidInTank(sides.south)
end

return 
{
    getBenzeneStatus = getBenzeneStatus
}