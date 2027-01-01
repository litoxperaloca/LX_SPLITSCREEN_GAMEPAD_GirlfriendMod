-- LX_SPLITSCREEN_GAMEPAD_GirlfriendMod: lee el ORIGINAL de Girlfriend Mod instalado
-- (media/lua/client/WP_Companion.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_girlfriend_split.py: no editar a mano.
require "LXGF_Core"

return LXGF.LoadPatched("media/lua/client/WP_Companion.lua", {
    {
        id = "turnos_repartidos",
        count = 1,
        find = [=[
local nextTick, nextFind = 0, 0
]=],
        repl = [=[
local nextTick, nextFind = ME.stagger(), 0
]=],
    },
    {
        id = "un_solo_reloj",
        count = 1,
        find = [=[
function GF.clock()
]=],
        repl = [=[
function GF.clock()
    do return ME.clock() end
]=],
    },
    {
        id = "zombis_leidos_una_vez",
        count = 1,
        find = [=[
local function hostileZombies(center, radius)
]=],
        repl = [=[
local function hostileZombies(center, radius)
    do return ME.zombies(center, radius) end
]=],
    },
    {
        id = "marca_de_quien_es",
        count = 1,
        find = [=[
    z:getModData().WPCompanion = true
]=],
        repl = [=[
    z:getModData().WPCompanion = true
    z:getModData().LXGFOwner = ME.slot
]=],
    },
    {
        id = "solo_es_ella_si_es_ella",
        count = 1,
        find = [=[
    return z:getPersistentOutfitID() == state.id or z:getModData().WPCompanion == true
]=],
        repl = [=[
    return ME.isHer(z, state)
]=],
    },
    {
        id = "fantasma_sin_tocar_bandidos",
        count = 1,
        find = [=[
    if z:getModData().WPTest or]=],
        repl = [=[
    if (z:hasModData() and z:getModData().WPTest) or z:getVariableBoolean("Bandit") or]=],
    },
    {
        id = "copia_vieja_cerca_de_donde_quedo",
        count = 1,
        find = [=[
                if old == id then stray = true break end
]=],
        repl = [=[
                if old == id and ME.oldSpot(state, id, z) then stray = true break end
]=],
    },
    {
        id = "lista_al_dia_al_sacarla",
        count = 1,
        find = [=[
                z:removeFromWorld()
                z:removeFromSquare()
]=],
        repl = [=[
                z:removeFromWorld()
                z:removeFromSquare()
                ME.gone(z)
]=],
    },
    {
        id = "donde_quedo_la_vieja",
        count = 1,
        find = [=[
        table.insert(state.oldIds, state.id)
]=],
        repl = [=[
        table.insert(state.oldIds, state.id)
        ME.remember(state)
]=],
    },
    {
        id = "volver_enseguida",
        count = 1,
        find = [=[
    if now - lastSpawnAt < SPAWN_COOLDOWN_MS then return nil end
]=],
        repl = [=[
    if now - lastSpawnAt < SPAWN_COOLDOWN_MS and not ME.again then return nil end
    ME.again = nil
]=],
    },
    {
        id = "encontrar_a_la_propia",
        count = 1,
        find = [=[
local function findExisting(state)
]=],
        repl = [=[
local function findExisting(state)
    do return ME.findExisting(state) end
]=],
    },
    {
        id = "vigilar_sin_repetir",
        count = 1,
        find = [=[
    if GF.ghostWatch() and getPlayer() then]=],
        repl = [=[
    if GF.ghostWatch() and getPlayer() and ME.sweepTurn() then]=],
    },
    {
        id = "tu_proximo_personaje",
        count = 1,
        find = [=[
    md.WP_GF = {
]=],
        repl = [=[
    md.WP_GF = ME.inherit(player) or {
]=],
    },
    {
        id = "lugar_para_los_jugadores",
        group = "autos",
        count = 1,
        find = [=[
function Car.freeSeat(v)
]=],
        repl = [=[
function Car.freeSeat(v)
    do return ME.freeSeat(v) end
]=],
    },
    {
        id = "ceder_el_asiento",
        group = "autos",
        count = 1,
        find = [=[
        if stay and car then
]=],
        repl = [=[
        if stay and car then
            if ME.yieldSeat(car) then
                Car.getOut(player, state, npc, car, now)
                return true
            end
]=],
    },
    {
        id = "defender_a_todos",
        count = 1,
        find = [=[
z:getTarget() == player and dist2(z, player) <= 2.5 * 2.5]=],
        repl = [=[
ME.aims(z, 2.5)]=],
    },
    {
        id = "defender_a_todos_2",
        count = 1,
        find = [=[
ok = z:getTarget() == player or backTurnedTo(z, npc)]=],
        repl = [=[
ok = ME.aims(z) or backTurnedTo(z, npc)]=],
    },
    {
        id = "defender_a_todos_3",
        count = 1,
        find = [=[
ok = z:getTarget() == player and backTurnedTo(z, npc)]=],
        repl = [=[
ok = ME.aims(z) and backTurnedTo(z, npc)]=],
    },
    {
        id = "defender_a_todos_con_arco",
        count = 1,
        find = [=[
local threat = z:getTarget() == player or]=],
        repl = [=[
local threat = ME.aims(z) or]=],
    },
    {
        id = "puerta_que_ya_no_esta",
        count = 1,
        find = [=[
        local dx, dy = center2(o.door:getSquare())
]=],
        repl = [=[
        local at = o.door:getSquare()
        if not at then
            openedDoor = nil
            return
        end
        local dx, dy = center2(at)
]=],
    },
    {
        id = "puerta_con_alguien_en_el_medio",
        count = 1,
        find = [=[
local youThere = (player:getX() - dx) ^ 2 + (player:getY() - dy) ^ 2 < 1.6 * 1.6]=],
        repl = [=[
local youThere = ME.someoneWithin(dx, dy, 1.6)]=],
    },
    {
        id = "puertas_guardadas",
        count = 1,
        find = [=[
    for x = sq:getX() - DOOR_SEARCH, sq:getX() + DOOR_SEARCH do
        for y = sq:getY() - DOOR_SEARCH, sq:getY() + DOOR_SEARCH do
            local s = getCell():getGridSquare(x, y, sq:getZ())
            local door = s and C.doorOn(s)
            if door and usableDoor(door, home) then
]=],
        repl = [=[
    for _, door in ipairs(ME.doorsAround(sq, DOOR_SEARCH, C.doorOn)) do
        do
            if usableDoor(door, home) then
]=],
    },
    {
        id = "arma_devuelta_igual",
        group = "arma",
        count = 1,
        find = [=[
    local item = instanceItem(state[slot].type)
]=],
        repl = [=[
    local item = ME.restoreItem(state[slot])
]=],
    },
    {
        id = "arma_guardada_entera",
        group = "arma",
        count = 1,
        find = [=[
    item:getContainer():Remove(item)
    state[slot] = { type = item:getFullType(), cond = item:getCondition() }
]=],
        repl = [=[
    ME.unhook(player, item)
    state[slot] = ME.saveItem(item)
    item:getContainer():Remove(item)
]=],
    },
})
