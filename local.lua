-- Your overrides live here. Changes reload automatically.
-- See `hyprctl monitors` for display names, and Super+F1 for the guide.
hl.config({
    cursor = {
        no_hardware_cursors = 1,
    },
})
-- Pantallas
hl.monitor({
    output   = "DP-1",            -- monitor Xiaomi (izquierda)
    mode     = "2560x1440@180",
    position = "0x0",
    scale    = 1,
})

hl.monitor({
    output   = "eDP-1",           -- portátil (derecha)
    mode     = "2560x1600@240",
    position = "2560x208",
    scale    = 1.6,
})
-- Xiaomi como monitor principal
-- Workspaces 1-5 en el Xiaomi, 6-10 en el portátil
for i = 1, 5 do
    hl.workspace_rule({ workspace = tostring(i), monitor = "DP-1", default = (i == 1) })
end
for i = 6, 10 do
    hl.workspace_rule({ workspace = tostring(i), monitor = "eDP-1", default = (i == 6) })
end

-- Al iniciar, el foco empieza en el Xiaomi
hl.on("hyprland.start", function()
    hl.exec_cmd("hyprctl dispatch focusmonitor DP-1")
end)
