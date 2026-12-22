local component = require("component")

local function getComponents()
    local component_list = {}
    for index, value in component.list() do
        component_list[index] = value
    end
    return component_list
end

local function findComponent(targetType)
    for address, componentType in component.list() do
        if componentType == targetType then
            return component.proxy(address)
        end
    end
    return nil
end

return 
{
    getComponents = getComponents,
    findComponent = findComponent
}