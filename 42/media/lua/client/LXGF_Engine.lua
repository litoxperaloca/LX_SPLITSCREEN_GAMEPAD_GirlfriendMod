--[[
    LX_SPLITSCREEN_GAMEPAD_GirlfriendMod - una copia del original por jugador, y quien le avisa a cada una.

    El original se anota en los avisos del juego y adentro pregunta getPlayer(), que en pantalla dividida es el ultimo que se
    actualizo. Aca hay un solo anotado por aviso, que reparte: cada copia recibe lo suyo con su getPlayer() fijo. Ademas
    el reloj, la lista de zombis y la vigilancia de "donde esta ella" se hacen una vez por cuadro y no una por copia.

    ME es lo propio de cada copia (slot, GF, avisos) y las funciones que los parches le piden; cada archivo LXGF_* agrega las
    suyas con LXGF.extend.
]]

require "LXGF_Core"
require "ISUI/ISDPadWheels"

local MAX = LXGF.MAX
local floor, max, min = math.floor, math.max, math.min

LXGF.slots = {} -- jugador -> ME
LXGF.frame = 0
LXGF.time = getTimestampMs()
LXGF.resync = true -- mirar en este cuadro quien juega

-- El orden en que el original se carga.
local ORDER = {
    "GF_SpeechText", "WP_CompanionLook", "WP_Companion", "WP_CompanionTalkData", "WP_CompanionTalk", "WP_CompanionBag",
    "WP_CompanionGear", "WP_CompanionChores", "WP_CompanionStyle", "WP_CompanionHeart", "WP_CompanionTogetherTalk",
    "WP_CompanionTogether", "WP_CompanionMenu", "WP_CompanionCalm", "WP_CompanionCrash", "WP_CompanionCompat",
    "WP_InnerVoiceData", "WP_InnerVoice", "WP_Tests", "WP_AutoTest",
}
-- Solo una vez: atienden a todas las parejas, o son las pruebas del autor.
local ONCE = { WP_CompanionCompat = true, WP_Tests = true, WP_AutoTest = true }

local builders = {}
function LXGF.extend(fn) builders[#builders + 1] = fn end

-- =====================================================================
-- Errores: uno del original no puede frenar a la otra pareja ni llenar la consola
-- =====================================================================

local seen = {}
local function complain(ME, name, err)
    local text = tostring(err)
    seen[text] = (seen[text] or 0) + 1
    if seen[text] <= 3 then
        LXGF.log("ERROR (jugador " .. (ME.slot + 1) .. ", " .. name .. "): " .. text
            .. (seen[text] == 3 and " (no se repite mas en la consola)" or ""))
    end
end

local function tell(ME, name, a, b, c, d, e)
    local list = ME.handlers[name]
    if not list then return end
    for i = 1, #list do
        local ok, err = pcall(list[i], a, b, c, d, e)
        if not ok then complain(ME, name, err) end
    end
end
LXGF.tell = tell

-- =====================================================================
-- Avisos del juego
-- =====================================================================

local function all(name)
    return function(a, b, c, d, e)
        for n = 0, MAX - 1 do
            local ME = LXGF.slots[n]
            if ME and ME.on then tell(ME, name, a, b, c, d, e) end
        end
    end
end

local SPECIAL = {
    OnTick = true, OnZombieUpdate = true, OnGameStart = true, -- mas abajo
    -- Tambien lo manda un personaje que no maneja nadie (Amy, de NextGen NPC).
    OnPlayerUpdate = function(player)
        if getSpecificPlayer(player:getPlayerNum()) ~= player then return end
        for n = 0, MAX - 1 do
            local ME = LXGF.slots[n]
            if ME and ME.on then tell(ME, "OnPlayerUpdate", player) end
        end
    end,
    -- El teclado es del jugador 1.
    OnKeyPressed = function(key)
        local ME = LXGF.slots[0]
        if ME and ME.on then tell(ME, "OnKeyPressed", key) end
    end,
}

local hooked = {}
local function listen(ME, name, fn)
    local list = ME.handlers[name]
    if not list then
        list = {}
        ME.handlers[name] = list
    end
    list[#list + 1] = fn
    if hooked[name] then return end
    hooked[name] = true
    local special = SPECIAL[name]
    if special ~= true then Events[name].Add(special or all(name)) end
end

LXGF.listen = listen

local function eventsFor(ME)
    return setmetatable({}, { __index = function(proxy, name)
        if not Events[name] then return nil end
        local event = {
            Add = function(fn) listen(ME, name, fn) end,
            Remove = function(fn)
                local list = ME.handlers[name] or {}
                for i = #list, 1, -1 do if list[i] == fn then table.remove(list, i) end end
            end,
        }
        rawset(proxy, name, event)
        return event
    end })
end

-- =====================================================================
-- Lo que cada copia ve en lugar de los globales del juego
-- =====================================================================

-- La pagina de opciones del original es una sola: la primera copia la arma y las demas leen los mismos controles.
local function optionsFor()
    if not PZAPI or not PZAPI.ModOptions then return PZAPI end
    local real = PZAPI.ModOptions
    local function wrap(page)
        if not page then return nil end
        local proxy = {}
        for _, kind in ipairs({ "addTickBox", "addKeyBind", "addSlider", "addComboBox", "addTextEntry", "addMultipleTickBox" }) do
            proxy[kind] = function(_, id, ...) return page:getOption(id) or page[kind](page, id, ...) end
        end
        return setmetatable(proxy, { __index = page })
    end
    local options = {
        getOptions = function(_, id) return wrap(real:getOptions(id)) end,
        create = function(_, id, name) return wrap(real:getOptions(id) or real:create(id, name)) end,
    }
    return setmetatable({ ModOptions = setmetatable(options, { __index = real }) }, { __index = PZAPI })
end

-- Cruceta arriba: el original envuelve la funcion del juego; cada copia envuelve la suya y la de verdad reparte.
local vanillaUp = ISDPadWheels and ISDPadWheels.onDisplayUp
local function wheelsFor() return setmetatable({ onDisplayUp = vanillaUp }, { __index = ISDPadWheels }) end
if vanillaUp then
    ISDPadWheels.onDisplayUp = function(joypadData)
        local ME = LXGF.slots[joypadData.player]
        if ME and ME.on and ME.wheels.onDisplayUp then return ME.wheels.onDisplayUp(joypadData) end
        return vanillaUp(joypadData)
    end
end

-- Las parejas de los jugadores 2 a 4 salen con otro nombre y otra pinta (se cambia en Apariencia).
local NAMES = { { "Laura", "Lucas" }, { "Nora", "Martin" }, { "Clara", "Hugo" } }
local function turn(value, by, list) return list and (floor(tonumber(value) or 1) - 1 + by) % #list + 1 or value end
local function lookFor(ME)
    local was, Look = SandboxVars and SandboxVars.GirlfriendMod or {}, ME.GF and ME.GF.Look
    local slot, out = ME.slot, {}
    for k, v in pairs(was) do out[k] = v end
    if not Look then return out end
    out.Name = NAMES[slot][tonumber(was.Gender) == 2 and 2 or 1]
    out.Hair, out.MaleHair = turn(was.Hair, slot * 6, Look.HAIR), turn(was.MaleHair, slot * 7, Look.MALE_HAIR)
    out.HairColor, out.Skin = turn(was.HairColor, slot * 4, Look.COLORS), turn(was.Skin, slot, Look.SKINS)
    local outfit = ({ 9, 4, 17 })[slot]
    out.Outfit, out.MaleOutfit = turn(was.Outfit, outfit, Look.OUTFITS), turn(was.MaleOutfit, outfit, Look.MALE_OUTFITS)
    return out
end

local function sandboxFor(ME)
    if ME.slot == 0 then return SandboxVars end
    return setmetatable({}, {
        __index = function(_, key)
            if key ~= "GirlfriendMod" then return SandboxVars[key] end
            if not ME.look or not ME.GF.Look then ME.look = lookFor(ME) end
            return ME.look
        end,
        __newindex = function(_, key, value) SandboxVars[key] = value end,
    })
end

local function ownRequire(name)
    if LXGF.parts[string.match(name, "([^/]+)$") or name] then return nil end
    return require(name)
end

-- =====================================================================
-- Armar y desarmar la copia de un jugador
-- =====================================================================

local function create(slot)
    local WP = slot == 0 and (GirlfriendMod or {}) or {}
    if slot == 0 then GirlfriendMod = WP end
    WP.GF = WP.GF or {}
    local ME = { slot = slot, WP = WP, GF = WP.GF, handlers = {}, on = false, started = false, wheels = wheelsFor() }
    for _, build in ipairs(builders) do build(ME) end
    local function me() return getSpecificPlayer(slot) end
    local events, options, sandbox = eventsFor(ME), optionsFor(), sandboxFor(ME)
    for _, name in ipairs(ORDER) do
        local part = LXGF.parts[name]
        if part and (slot == 0 or not ONCE[name]) then
            local own = (name == "WP_Tests" or name == "WP_AutoTest") and Events or events
            local ok, err = pcall(part, WP, me, own, ownRequire, options, ME.wheels, sandbox, ME)
            if not ok then
                complain(ME, name, err)
                ME.broken = true
            end
        end
    end
    -- Sin esto se matarian entre ellas: va aca y no en un parche, para que no dependa de un renglon del autor.
    local other = ME.GF.isOtherCompanion
    ME.GF.isOtherCompanion = function(z) return ME.notMine(z) or (other ~= nil and other(z)) end
    LXGF.slots[slot] = ME
    return ME
end
LXGF.create = create

-- Su ultimo lugar queda anotado en la partida: el juego guarda su cuerpo como un zombi comun, y si al volver ese jugador
-- no esta, nadie mas sabria que ese zombi era ella (LXGF_Her).
function LXGF.registry()
    local data = ModData.getOrCreate("LXGF")
    data.last, data.kept = data.last or {}, data.kept or {}
    return data
end

local function sleep(ME)
    ME.on, ME.again = false, true -- si vuelve antes de los 30 s que el original deja entre una aparicion y otra
    local npc = ME.GF.npc
    if not npc then return end
    local GF = ME.GF
    pcall(function() if GF.together and GF.together.active() then GF.together.stop("gone") end end)
    pcall(function() if GF.chores then GF.chores.drop() end end)
    pcall(function() local car = npc:getVehicle() if car then car:exit(npc) end end)
    GF.npc = nil
    pcall(function()
        npc:removeFromWorld()
        npc:removeFromSquare()
    end)
    if GF.crash then GF.crash.release() end
    LXGF.registry().last["p" .. ME.slot] = nil
    LXGF.snap = nil
end

local function wake(ME)
    ME.on = true
    if LXGF.started and not ME.started then
        ME.started = true
        tell(ME, "OnGameStart")
    end
end

local function sync()
    LXGF.resync = false
    local online = not LXGF.isLocalGame()
    for n = 0, MAX - 1 do
        local ME = LXGF.slots[n]
        local want = LXGF.cfg["p" .. n] == true and (n == 0 or (not online and getSpecificPlayer(n) ~= nil))
        if want and not ME and LXGF.slots[0] then ME = create(n) end
        if ME and want ~= ME.on then
            if want then wake(ME) else sleep(ME) end
        end
        if ME and n > 0 then ME.look = nil end
    end
end
LXGF.sync = sync

-- =====================================================================
-- Cada cuadro
-- =====================================================================

local function refreshNpcs()
    local same = true
    for n = 0, MAX - 1 do
        local ME = LXGF.slots[n]
        local npc = ME and ME.GF.npc or nil
        if ME and ME.seen ~= npc then same, ME.seen, ME.since = false, npc, LXGF.time end
    end
    if same then return end
    local map = {}
    for n = 0, MAX - 1 do
        local ME = LXGF.slots[n]
        if ME and ME.seen then map[ME.seen] = ME end
    end
    LXGF.npcs = map
end
LXGF.refreshNpcs = refreshNpcs

-- Los jugadores de esta pantalla que estan vivos.
local people, peopleAt = {}, -1
function LXGF.people()
    if peopleAt ~= LXGF.frame then
        people, peopleAt = {}, LXGF.frame
        for n = 0, MAX - 1 do
            local player = getSpecificPlayer(n)
            if player and not player:isDead() then people[#people + 1] = player end
        end
    end
    return people
end

local function enginesOn()
    if LXGF.engineOff then Bandit.Engine, LXGF.engineOff = LXGF.engineWas, false end
end

-- Lo que hay que hacer una vez por cuadro fuera del original (LXGF_Her, LXGF_Home).
LXGF.chores = {}

-- El reloj del original avanzaba en cada pregunta; aca una vez por cuadro, con la misma cuenta, y lo leen todos.
local real
local function onTick()
    local now = getTimestampMs()
    if real then
        if not isGamePaused() then LXGF.time = LXGF.time + min(now - real, 250) * max(1, getGameTime():getTrueMultiplier()) end
    end
    real = now
    LXGF.frame = LXGF.frame + 1
    LXGF.snap = nil
    enginesOn()
    if LXGF.resync or LXGF.frame % 30 == 0 then sync() end
    refreshNpcs()
    for n = 0, MAX - 1 do
        local ME = LXGF.slots[n]
        if ME and ME.on then tell(ME, "OnTick") end
    end
    refreshNpcs()
    for i = 1, #LXGF.chores do
        local ok, err = pcall(LXGF.chores[i])
        if not ok then complain({ slot = 0 }, "cuadro", err) end
    end
end

-- El juego lo avisa por cada zombi y en cada cuadro: con una horda, lo que se haga aca se paga cientos de veces.
local function onZombieUpdate(zombie)
    if LXGF.hidden then
        LXGF.hidden = false
        for n = 0, MAX - 1 do
            local ME = LXGF.slots[n]
            if ME and ME.putBack then ME.putBack() end
        end
    end
    local ME = LXGF.npcs[zombie]
    if not ME then return end
    enginesOn()
    if ME.on then
        tell(ME, "OnZombieUpdate", zombie)
        if LXGF.cfg.bandits and BanditZombie and BanditZombie.Remove then
            BanditZombie.Remove(BanditUtils.GetZombieID(zombie))
        end
    end
end

function LXGF.begin()
    create(0)
    Events.OnTick.Add(onTick)
    Events.OnZombieUpdate.Add(onZombieUpdate)
    Events.OnGameStart.Add(function()
        LXGF.started = true
        LXGF.forgetOrphans()
        -- Si se vuelve del menu a otra partida, los cuerpos de la anterior ya no existen.
        for n = 0, MAX - 1 do
            local ME = LXGF.slots[n]
            if ME then ME.started, ME.GF.npc, ME.again = false, nil, true end
        end
        sync()
        for n = 0, MAX - 1 do
            local ME = LXGF.slots[n]
            if ME and ME.on and not ME.started then wake(ME) end
        end
    end)
end
