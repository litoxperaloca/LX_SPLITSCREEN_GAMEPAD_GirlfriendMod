--[[
    LX_SPLITSCREEN_GAMEPAD_GirlfriendMod - opciones (Menu principal -> Opciones -> MODS) y aviso de version.
    Valen tambien para partidas ya empezadas.
]]

require "LXGF_Core"

local text = LXGF.text

require("LXGF_Notice").register(function()
    if not LXGF.isTargetActive() then return { text("no_target") } end
    if not LXGF.slots or not LXGF.slots[0] or LXGF.slots[0].broken then return { text("not_loaded") } end
    return {}
end)

if not PZAPI or not PZAPI.ModOptions then return end

local cfg = LXGF.cfg
local opts = PZAPI.ModOptions:create("LXGirlfriendMod", text("name"))
opts:addDescription(text("desc"))

local controls = {}
for n = 0, LXGF.MAX - 1 do
    controls["p" .. n] = opts:addTickBox("p" .. n, text("opt_player", tostring(n + 1)), cfg["p" .. n], text("opt_player_tip"))
end
controls.keep = opts:addTickBox("keep", text("opt_keep"), cfg.keep, text("opt_keep_tip"))
controls.bandits = opts:addTickBox("bandits", text("opt_bandits"), cfg.bandits, text("opt_bandits_tip"))

opts.apply = function()
    for name, control in pairs(controls) do
        local value = control:getValue()
        if value ~= nil then cfg[name] = value end
    end
    LXGF.resync = true
end

-- PZAPI no llama apply() al cargar: se fuerza al entrar al menu y al iniciar la partida.
Events.OnMainMenuEnter.Add(function() opts:apply() end)
Events.OnGameStart.Add(function() opts:apply() end)
