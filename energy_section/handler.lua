local benzenetank = require("getBenzeneStatus")
local serialization = require("serialization")

local function serialize()
    return serialization.serialize(benzenetank.getBenzeneStatus())
end

local handlers = {
    GET_FLUID = function()
        return serialize()
    end,

    GET_STATUS = function()
        return serialization.serialize({online = true})
    end,

    TANK_SECTION_PING = function()
        return "PONG"
    end
}

return handlers