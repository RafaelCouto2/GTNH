local component = require("component")
local term = require("term")
local gpu = component.gpu

local colors = {
    background = 0x090E15,
    white      = 0xFFFFFF,
    gray       = 0x718096,
    cyan       = 0x54D9EF,
    green      = 0x36C978,
    yellow     = 0xFFCC00,
    red        = 0xFF4444,
    empty      = 0x202C38,
    border     = 0x304050
}

local function write(x, y, text, color)
    gpu.setForeground(color or colors.white)
    gpu.set(x, y, tostring(text))
end

local function drawBar(x, y, width, height, percentage, color)

    percentage = math.max(0, math.min(100, percentage))

    local filled = math.floor(width * percentage / 100)

    gpu.setBackground(colors.empty)
    gpu.fill(x, y, width, height, " ")

    if filled > 0 then
        gpu.setBackground(color)
        gpu.fill(x, y, filled, height, " ")
    end

    gpu.setBackground(colors.background)
end

local function draw(tank)

    local width, height = gpu.getResolution()

    local amount = tank.amount or 0
    local capacity = tank.capacity or 0
    local label = tank.label or "Unknown"

    local percentage = 0

    if capacity > 0 then
        percentage = amount / capacity * 100
    end

    local color = colors.green
    local status = "NORMAL"

    if percentage <= 15 then
        color = colors.red
        status = "CRITICAL"

    elseif percentage <= 35 then
        color = colors.yellow
        status = "LOW"
    end

    -- Limpa completamente a tela
    gpu.setBackground(colors.background)
    gpu.setForeground(colors.white)
    gpu.fill(1, 1, width, height, " ")

    -- Cabecalho
    write(3, 2, "GT INDUSTRIAL SYSTEMS", colors.cyan)
    write(width - 9, 2, "ONLINE", colors.green)

    write(3, 3, string.rep("-", width - 4), colors.border)

    -- Identificacao
    write(3, 5, "FLUID MONITOR", colors.gray)
    write(3, 7, label, colors.white)

    -- Informacoes
    write(3, 9, "STORED FLUID", colors.gray)
    write(3, 10, amount .. " L", colors.cyan)

    local column = math.floor(width / 2)

    write(column, 9, "MAX CAPACITY", colors.gray)
    write(column, 10, capacity .. " L", colors.white)

    -- Barra de preenchimento
    write(3, 13, "TANK OCCUPANCY", colors.gray)

    write(
        width - 10,
        13,
        string.format("%.1f%%", percentage),
        color
    )

    drawBar(3, 15, width - 4, 3, percentage, color)

    -- Escala
    write(3, 19, "0%", colors.gray)
    write(column, 19, "50%", colors.gray)
    write(width - 6, 19, "100%", colors.gray)

    -- Rodape
    write(3, 21, string.rep("-", width - 4), colors.border)
    write(3, 23, "STATUS: " .. status, color)
    write(3, 24, "REFRESH: 1s", colors.gray)

    write(3, height - 1, "CTRL+C TO EXIT", colors.gray)

end

local function clear()
    gpu.setBackground(0x000000)
    gpu.setForeground(0xFFFFFF)
    term.clear()
end

return {
    draw = draw,
    clear = clear
}