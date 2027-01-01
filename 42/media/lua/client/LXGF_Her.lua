--[[
    LX_SPLITSCREEN_GAMEPAD_GirlfriendMod - quien es ella, quien es enemigo y que cambia cuando hay mas de un jugador.
    Lo piden los parches de WP_Companion, Calm, Crash, Talk, Together e InnerVoice.
]]

require "LXGF_Engine"

local MAX = LXGF.MAX
local floor, abs = math.floor, math.abs

local function dist2(a, b) return (a:getX() - b:getX()) ^ 2 + (a:getY() - b:getY()) ^ 2 end

-- =====================================================================
-- La lista de zombis, leida una vez por cuadro
-- =====================================================================

local buffer = { n = 0, z = {}, x = {}, y = {} }
local function zombies()
    if LXGF.snap then return buffer end
    local list = getCell():getZombieList()
    local n = list:size()
    local Z, X, Y = buffer.z, buffer.x, buffer.y
    for i = 1, n do
        local z = list:get(i - 1)
        Z[i], X[i], Y[i] = z, z:getX(), z:getY()
    end
    for i = n + 1, buffer.n do Z[i] = nil end
    buffer.n, LXGF.snap = n, true
    return buffer
end
LXGF.zombies = zombies

-- =====================================================================
-- De quien es un cuerpo
-- =====================================================================

local function mark(z)
    local data = z:hasModData() and z:getModData() or nil
    if data and data.WPCompanion == true then return tonumber(data.LXGFOwner) or 0 end
    return nil
end

-- Uno de Bandits que no es hostil: la cuadrilla de un compañero, un comerciante.
local function friendlyBandit(z)
    if not LXGF.cfg.bandits or not z:getVariableBoolean("Bandit") then return false end
    local brain = z:getModData().brain
    return not (brain and (brain.hostile == true or brain.hostileP == true))
end

local function near(z, spot, r)
    return floor(z:getZ()) == floor(spot[3] or 0) and (z:getX() - spot[1]) ^ 2 + (z:getY() - spot[2]) ^ 2 <= r * r
end

-- Donde estuvo ultimamente.
local function spotsOf(GF, state)
    local spots = {}
    if state.px then spots[1] = { state.px, state.py, state.pz } end
    if state.hx then spots[#spots + 1] = { state.hx, state.hy, state.hz } end
    if state.wx then spots[#spots + 1] = { state.wx, state.wy, state.wz } end
    for _, p in ipairs(state.trail or {}) do spots[#spots + 1] = p end
    for _, p in ipairs(GF.ghostSpot and GF.ghostSpot.spots or {}) do spots[#spots + 1] = p end
    return spots
end

LXGF.extend(function(ME)
    local GF, slot = ME.GF, ME.slot

    function ME.stagger() return LXGF.time + slot * 75 end
    function ME.clock() return LXGF.time end

    -- La pareja de otro jugador, o un bandido amigo.
    function ME.notMine(z)
        local of = LXGF.npcs[z]
        if of then return of ~= ME end
        if z:getVariableBoolean("WPCompanion") then
            local owner = mark(z)
            return owner ~= nil and owner ~= slot
        end
        return friendlyBandit(z)
    end

    function ME.zombies(center, radius)
        local found, list = {}, zombies()
        local X, Y, Z = list.x, list.y, list.z
        local cx, cy, r2, level = center:getX(), center:getY(), radius * radius, floor(center:getZ())
        local npc, frozen = GF.npc, GF.testFrozen
        for i = 1, list.n do
            local dx, dy = X[i] - cx, Y[i] - cy
            if dx * dx + dy * dy <= r2 then
                local z = Z[i]
                if z ~= npc and not z:isDead() and not (frozen and frozen[z]) and floor(z:getZ()) == level
                        and not GF.isOtherCompanion(z) then
                    found[#found + 1] = z
                end
            end
        end
        return found
    end

    -- El numero de ropa de un zombi se repite (el juego usa unos 500 por conjunto): solo, no alcanza para decir que es ella.
    -- Vale la marca que le pone el original, o el numero si ademas aparecio donde ella estaba.
    function ME.isHer(z, state)
        local owner = mark(z)
        if owner then return owner == slot end
        if z:getPersistentOutfitID() ~= state.id or LXGF.time > (ME.since or 0) + 60000 then return false end
        for _, spot in ipairs(spotsOf(GF, state)) do if near(z, spot, 10) then return true end end
        return false
    end

    function ME.findExisting(state)
        local list, spots, best, bestD = zombies(), nil, nil, nil
        for i = 1, list.n do
            local z = list.z[i]
            local of = LXGF.npcs[z]
            if not z:isDead() and (not of or of == ME) then
                local owner = mark(z)
                if owner == slot then
                    if z:getPersistentOutfitID() ~= state.id then
                        GF.trace("emily: found by her mark, outfit id changed on load (%s -> %s)", tostring(state.id),
                            tostring(z:getPersistentOutfitID()))
                        state.id = z:getPersistentOutfitID()
                    end
                    return z
                elseif not owner and state.id and z:getPersistentOutfitID() == state.id and not z:getVariableBoolean("Bandit") then
                    spots = spots or spotsOf(GF, state)
                    for _, spot in ipairs(spots) do
                        if near(z, spot, 30) then
                            local d = (z:getX() - spot[1]) ^ 2 + (z:getY() - spot[2]) ^ 2
                            if not bestD or d < bestD then best, bestD = z, d end
                        end
                    end
                end
            end
        end
        return best
    end

    -- Un cuerpo viejo de ella puede volver a cargarse mucho despues: se anota donde quedo.
    function ME.remember(state)
        local trail = state.trail or {}
        local spot = trail[#trail] or (state.px and { state.px, state.py, state.pz })
        if not spot then return end
        state.LXGFold = state.LXGFold or {}
        table.insert(state.LXGFold, { state.id, spot[1], spot[2], floor(spot[3] or 0) })
        while #state.LXGFold > 20 do table.remove(state.LXGFold, 1) end
    end

    function ME.oldSpot(state, id, z)
        for _, old in ipairs(state.LXGFold or {}) do
            if old[1] == id and near(z, { old[2], old[3], old[4] }, 30) then return true end
        end
        return false
    end

    function ME.gone() LXGF.snap = nil end

    -- El minuto despues de aparecer se buscan copias viejas: si no entro ningun zombi nuevo, cuatro veces por segundo alcanza.
    local sweptCount, sweptAt = -1, 0
    function ME.sweepTurn()
        local count = getCell():getZombieList():size()
        if count == sweptCount and LXGF.time - sweptAt < 250 then return false end
        sweptCount, sweptAt = count, LXGF.time
        return true
    end

    -- =================================================================
    -- Tu proximo personaje
    -- =================================================================

    function ME.inherit()
        local kept = LXGF.registry().kept
        local state = kept["p" .. slot]
        kept["p" .. slot] = nil
        if not state or state.dead or not LXGF.cfg.keep then return nil end
        state.restUntil, state.car, state.awayAt = nil, nil, nil
        return state
    end

    LXGF.listen(ME, "OnPlayerDeath", function(player)
        if player ~= getSpecificPlayer(slot) then return end
        local state = GF.state(player)
        if state and not state.dead then LXGF.registry().kept["p" .. slot] = state end
    end)

    -- =================================================================
    -- Autos
    -- =================================================================

    local function claimed(car, seat)
        for n = 0, MAX - 1 do
            local other = LXGF.slots[n]
            local s = other and other ~= ME and other.on and other.seat
            if s and s[1] == car and s[2] == seat and LXGF.time - s[3] < 1000 then return true end
        end
        return false
    end

    local function onFoot(car, radius)
        local count = 0
        for _, player in ipairs(LXGF.people()) do
            if not player:getVehicle() and dist2(player, car) <= radius * radius then count = count + 1 end
        end
        return count
    end

    -- Adelante si juega uno solo, como siempre. Con mas gente va atras y deja lugar a los que siguen a pie.
    function ME.freeSeat(car)
        local free = {}
        for seat = 1, car:getMaxPassengers() - 1 do
            if not car:isSeatOccupied(seat) and not claimed(car, seat) then free[#free + 1] = seat end
        end
        local waiting = onFoot(car, 10)
        if waiting > 0 and not car:getCharacter(0) then waiting = waiting - 1 end
        ME.seat = nil
        if #free <= waiting then return nil end
        local seat = #LXGF.people() > 1 and free[#free] or free[1]
        ME.seat = { car, seat, LXGF.time }
        return seat
    end

    -- El auto parado y lleno, y otro jugador al lado queriendo subir.
    function ME.yieldSeat(car)
        if #LXGF.people() < 2 or abs(car:getCurrentSpeedKmHour()) > 1 or LXGF.time - (LXGF.yieldedAt or -9999) < 3000 then return false end
        if not car:getCharacter(0) then return false end
        for seat = 1, car:getMaxPassengers() - 1 do if not car:isSeatOccupied(seat) then return false end end
        if onFoot(car, 3.5) == 0 then return false end
        LXGF.yieldedAt = LXGF.time
        return true
    end

    local function riding(other)
        local npc = other and other.on and other.GF.npc
        return npc and not npc:isDead() and npc:getVehicle() or nil
    end

    function ME.anyInCar()
        for n = 0, MAX - 1 do if riding(LXGF.slots[n]) then return true end end
        return false
    end

    -- Mientras una pareja va en un auto el original apaga el daño por choque de la partida y lo hace el, para SU auto. Con
    -- mas jugadores hay que hacerlo en todos los autos donde va alguien, y una sola vez por auto.
    function ME.watchCars(Crash, _, now)
        for n = 0, slot - 1 do if riding(LXGF.slots[n]) then return end end
        local cars, before, after = {}, LXGF.carSpeed or {}, {}
        local function add(car)
            if not car or after[car] then return end
            after[car] = before[car] or {}
            cars[#cars + 1] = car
        end
        for n = 0, MAX - 1 do add(riding(LXGF.slots[n])) end
        for _, player in ipairs(LXGF.people()) do add(player:getVehicle()) end
        LXGF.carSpeed = after
        for _, car in ipairs(cars) do
            local s = after[car]
            Crash.last, Crash.lastCar, Crash.cooldownUntil = s.speed, s.speed and car or nil, s.wait or 0
            Crash.watch(car, now)
            s.speed, s.wait = Crash.last, Crash.cooldownUntil
        end
    end

    -- =================================================================
    -- Los demas jugadores tambien cuentan
    -- =================================================================

    -- El zombi va por alguno de los jugadores (y, con radius, ya lo tiene encima).
    function ME.aims(z, radius)
        local target = z:getTarget()
        if not target then return false end
        for _, player in ipairs(LXGF.people()) do
            if player == target then return not radius or dist2(z, player) <= radius * radius end
        end
        return false
    end

    function ME.someoneWithin(x, y, radius)
        for _, player in ipairs(LXGF.people()) do
            if (player:getX() - x) ^ 2 + (player:getY() - y) ^ 2 < radius * radius then return true end
        end
        return false
    end

    -- El juego no la "ve" (WP_CompanionCalm), asi que hay que hacerla visible a mano en cada parte de la pantalla.
    function ME.show(z)
        local sq = z:getCurrentSquare()
        if not sq then return end
        for n = 0, MAX - 1 do
            if getSpecificPlayer(n) and sq:isCanSee(n) then z:setTargetAlpha(n, 1) end
        end
    end
    function ME.hid() LXGF.hidden = true end

    -- =================================================================
    -- Zombis a la vista (charlas, voz interior, juntos)
    -- =================================================================

    function ME.visible(player)
        local list, num, far = zombies(), player:getPlayerNum(), 0
        local px, py, level = player:getX(), player:getY(), floor(player:getZ())
        for i = 1, list.n do
            local dx, dy = list.x[i] - px, list.y[i] - py
            local d = dx * dx + dy * dy
            if d < 400 then
                local z = list.z[i]
                if z ~= GF.npc and not z:isDead() and floor(z:getZ()) == level and not GF.isOtherCompanion(z) then
                    if d < 49 then return far, true end
                    if z:getTargetAlpha(num) > 0.5 then far = far + 1 end
                end
            end
        end
        return far, false
    end

    function ME.anyWithin(player, radius)
        local list, r2 = zombies(), radius * radius
        local px, py, level = player:getX(), player:getY(), floor(player:getZ())
        for i = 1, list.n do
            local dx, dy = list.x[i] - px, list.y[i] - py
            if dx * dx + dy * dy <= r2 then
                local z = list.z[i]
                if not LXGF.npcs[z] and not z:isDead() and floor(z:getZ()) == level and not mark(z)
                        and not GF.isOtherCompanion(z) then
                    return true
                end
            end
        end
        return false
    end

    local threatAt, threatIs = -1000, false
    function ME.threat(c, radius)
        if LXGF.time - threatAt >= 200 or LXGF.time < threatAt then
            threatAt = LXGF.time
            threatIs = #ME.zombies(c.player, radius) > 0 or #ME.zombies(c.npc, radius) > 0
        end
        return threatIs
    end

    -- =================================================================
    -- Puertas en el camino
    -- =================================================================

    -- Buscaba puertas en 289 casillas cada 0,3 s mientras iba de un edificio a otro. Las de alrededor se guardan 3 s.
    local doors, MARGIN = nil, 4
    function ME.doorsAround(sq, radius, doorOn)
        local x0, y0, z = sq:getX(), sq:getY(), sq:getZ()
        if not doors or doors.z ~= z or abs(doors.x - x0) > MARGIN or abs(doors.y - y0) > MARGIN or LXGF.time - doors.at > 3000 then
            doors = { x = x0, y = y0, z = z, at = LXGF.time, list = {} }
            local cell, r = getCell(), radius + MARGIN
            for x = x0 - r, x0 + r do
                for y = y0 - r, y0 + r do
                    local s = cell:getGridSquare(x, y, z)
                    local door = s and doorOn(s)
                    if door then doors.list[#doors.list + 1] = { door, x, y } end
                end
            end
        end
        local list = {}
        for _, d in ipairs(doors.list) do
            if abs(d[2] - x0) <= radius and abs(d[3] - y0) <= radius and d[1]:getSquare() then list[#list + 1] = d[1] end
        end
        return list
    end

    -- Con mando no hay tecla K.
    function ME.menuHint()
        return JoypadState and JoypadState.players[slot + 1] and LXGF.text("pad_up") or nil
    end
end)

-- =====================================================================
-- La pareja de alguien que hoy no juega
-- =====================================================================

-- El juego guarda su cuerpo como un zombi comun, y al cargar la partida volveria a aparecer asi. El original lo resuelve
-- para la suya cuando la hace aparecer de nuevo; si ese jugador no esta, lo hace esta vigilancia, el primer minuto.
local watch
local function lookForOrphans()
    if not LXGF.started or not LXGF.isLocalGame() then return end
    if not watch then watch = { untilT = LXGF.time + 60000, seen = {}, count = -1, at = 0 } end
    if LXGF.frame % 90 == 0 then
        local last = LXGF.registry().last
        for n = 0, MAX - 1 do
            local ME = LXGF.slots[n]
            local npc = ME and ME.on and ME.GF.npc
            if npc then last["p" .. n] = { npc:getX(), npc:getY(), floor(npc:getZ()) } end
        end
    end
    if LXGF.time > watch.untilT then return end
    local count = getCell():getZombieList():size()
    if count == watch.count and LXGF.time - watch.at < 250 then return end
    watch.count, watch.at = count, LXGF.time
    local last, list = LXGF.registry().last, nil
    for n = 0, MAX - 1 do
        local ME, spot = LXGF.slots[n], last["p" .. n]
        if spot and not (ME and ME.on) then
            list = list or zombies()
            for i = 1, list.n do
                local z = list.z[i]
                if not watch.seen[z] and not z:isDead() and not LXGF.npcs[z] and not z:getVariableBoolean("Bandit") then
                    if mark(z) == n or near(z, spot, 5) then
                        z:removeFromWorld()
                        z:removeFromSquare()
                        LXGF.snap = nil
                    end
                end
            end
        end
    end
    list = zombies()
    for i = 1, list.n do watch.seen[list.z[i]] = true end
end
LXGF.chores[#LXGF.chores + 1] = lookForOrphans
function LXGF.forgetOrphans() watch = nil end
