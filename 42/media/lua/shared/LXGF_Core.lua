--[[
    LX_SPLITSCREEN_GAMEPAD_GirlfriendMod - nucleo (global LXGF).

    Los archivos de este mod que viven en la MISMA ruta que uno de Girlfriend Mod leen el ORIGINAL instalado, le aplican
    reemplazos literales verificados y lo cargan en memoria (LXGF_Patch). Nada del autor se redistribuye ni se pisa en disco.

    El original esta escrito para una sola persona: "el jugador", "la pareja", un solo reloj, una sola ventana. En vez de
    reescribirlo, cada archivo se carga como una fabrica, y LXGF_Engine arma un juego completo de archivos por jugador:
    cada uno con su pareja, su getPlayer() y su GirlfriendMod. El del jugador 1 es el global de siempre.
]]

LXGF = LXGF or {}

require("LXGF_Patch").install(LXGF, require("LXGF_Target"), "LoadPatched")

LXGF.MAX = 4
LXGF.parts = LXGF.parts or {} -- nombre del archivo del original -> su fabrica
LXGF.npcs = LXGF.npcs or {} -- cuerpo de una pareja -> de quien es (LXGF_Engine)

-- Opciones, con lo de fabrica (LXGF_Options).
LXGF.cfg = LXGF.cfg or {
    p0 = true, p1 = true, p2 = true, p3 = true, -- que jugadores tienen pareja
    keep = true, -- tu proximo personaje sigue con la misma pareja
    bandits = true, -- los de Bandits no la tocan, ni ella a los que son amigos
}

-- Lo que el original cree global y aca es de cada jugador.
local OWN = "GirlfriendMod, getPlayer, Events, require, PZAPI, ISDPadWheels, SandboxVars, ME"

local patched = LXGF.LoadPatched
function LXGF.LoadPatched(rel, patches)
    local compile = loadstring
    -- En la misma linea, para que los errores digan el renglon del original.
    loadstring = function(text, name)
        return compile("return function(" .. OWN .. ") return (function() " .. text .. "\nend)() end", name)
    end
    local ok, part = pcall(patched, rel, patches)
    loadstring = compile
    if not ok then
        LXGF.log("ERROR cargando " .. rel .. ": " .. tostring(part))
        return nil
    end
    LXGF.parts[string.match(rel, "([^/]+)%.lua$")] = part
    return part
end

-- Una partida de una sola persona, o de varias en la misma pantalla. En linea queda como el original.
function LXGF.isLocalGame() return not (isClient and isClient()) and not (isServer and isServer()) end

function LXGF.text(key, ...) return getText("UI_LXGF_" .. key, ...) end

-- =====================================================================
-- Bandits
-- =====================================================================

-- Bandits trata como zombi comun a todo el que no es de los suyos: en cada cuadro le saca lo que tenga en la mano, lo
-- vuelve a "despertar" y lo manda contra el bandido mas cercano. A una pareja tambien. Su funcion se apaga con
-- Bandit.Engine: se apaga solo mientras el juego avisa de ella, y LXGF_Engine la vuelve a prender en el mismo aviso.
-- Esto va en shared/ para quedar antes que Bandits en la lista de avisos.
if LXGF.isTargetActive("Bandits2") and not (isServer and isServer()) then
    Events.OnZombieUpdate.Add(function(zombie)
        if LXGF.npcs[zombie] and LXGF.cfg.bandits and Bandit then
            LXGF.engineOff, LXGF.engineWas, Bandit.Engine = true, Bandit.Engine, false
        end
    end)
end

return LXGF
