--[[
    LX_SPLITSCREEN_GAMEPAD_GirlfriendMod - el relevamiento de la casa.

    Cada 5 segundos en casa, el original recorria todas las casillas de la casa y el patio hasta nueve veces en el mismo
    cuadro (cadaveres, sangre, fuego, cajas, comida, basura, cosas sueltas...), y mientras acomodaba algo, las recorria
    en todos los cuadros. Aca se recorren una sola vez, un rato antes de que le toque elegir y repartidas en varios
    cuadros, y se anota donde hay cada cosa. El original sigue eligiendo el trabajo con sus mismas reglas, en el mismo
    momento y en el mismo orden, pero mirando solo las anotadas. Dos parejas en la misma casa usan el mismo relevamiento.
]]

require "LXGF_Engine"

local MAX = LXGF.MAX
local floor = math.floor
local STEP = 200 -- casillas por cuadro
local FRESH = 3000 -- para elegir un trabajo nuevo
local AHEAD = 600 -- cuanto antes de que le toque elegir se empieza
local KEEP = 120000 -- las cajas no se mudan: sirven mientras dura el trabajo elegido

local surveys = {} -- zona -> relevamiento
LXGF.surveys = surveys

local function keyOf(a) return a.x1 .. "," .. a.x2 .. "," .. a.y1 .. "," .. a.y2 .. "," .. a.z end

local function fires()
    if not isClient() and SCampfireSystem and SCampfireSystem.instance then return SCampfireSystem.instance end
    return CCampfireSystem and CCampfireSystem.instance
end

local function note(list, x, y) list[#list + 1] = x list[#list + 1] = y end

local function look(into, sq, x, y, campfires)
    local bodies = sq:getDeadBodys()
    if bodies and bodies:size() > 0 then note(into.body, x, y) end
    if sq:haveBloodFloor() then note(into.blood, x, y) end
    if campfires and campfires:getLuaObjectOnSquare(sq) then note(into.fire, x, y) end
    if sq:getBuilding() == nil and sq:isOutside() then note(into.out, x, y) end
    if sq:getWorldObjects():size() > 0 then note(into.loose, x, y) end
    local objects = sq:getObjects()
    for i = 0, objects:size() - 1 do
        if objects:get(i):getContainerCount() > 0 then
            note(into.box, x, y)
            break
        end
    end
end

local function advance(s, budget)
    local work = s.work
    local a, cell, campfires = work.a, getCell(), fires()
    while budget > 0 do
        local sq = cell:getGridSquare(work.x, work.y, a.z)
        if sq then look(work.into, sq, work.x, work.y, campfires) end
        budget = budget - 1
        work.y = work.y + 1
        if work.y > a.y2 then
            work.x, work.y = work.x + 1, a.y1
            if work.x > a.x2 then
                s.lists, s.at, s.work = work.into, LXGF.time, nil
                break
            end
        end
    end
    return budget
end

local function start(a)
    local key = keyOf(a)
    local s = surveys[key] or {}
    surveys[key] = s
    if not s.work and not (s.at and LXGF.time - s.at < FRESH) then
        s.work = { a = a, x = a.x1, y = a.y1, into = { body = {}, blood = {}, fire = {}, out = {}, box = {}, loose = {} } }
    end
    return s
end

local function prepare()
    for n = 0, MAX - 1 do
        local ME = LXGF.slots[n]
        local C = ME and ME.on and ME.GF.npc and ME.GF.chores
        local state = C and not C.busy() and ME.GF.state(nil)
        if state and state.mode == "home" and state.hx and C.restAt and C.restAt() ~= ME.prepared and LXGF.time >= C.restAt() - AHEAD then
            ME.prepared = C.restAt()
            start(C.homeArea(state))
        end
    end
end

LXGF.chores[#LXGF.chores + 1] = function()
    prepare()
    local budget, old = STEP, nil
    for key, s in pairs(surveys) do
        if s.work and budget > 0 then budget = advance(s, budget)
        elseif not s.work and LXGF.time - s.at > KEEP then old = key end
    end
    if old then surveys[old] = nil end
end

-- Basura: lo mismo que mira el original, con la parte que depende solo del tipo anotada por cuadro (una casa con cientos
-- de cosas lo preguntaba por cada una).
local types, typesAt = {}, -1
local function junk(item, player)
    if not item or not player then return false end
    if typesAt ~= LXGF.frame then types, typesAt = {}, LXGF.frame end
    local key = item:getFullType()
    local mark = player:getPlayerNum() .. key
    local unwanted = types[mark]
    if unwanted == nil then
        if string.find(key, "_Broken", 1, true) or key == "Base.Splinters" then unwanted = true
        elseif item:isRecordedMedia() then return item:isUnwanted(player)
        else unwanted = item:isUnwanted(player) == true end
        types[mark] = unwanted
    end
    return unwanted or (item:isBroken() and item:getConditionMax() > 0)
end

LXGF.extend(function(ME)
    -- Antes de elegir: lo que falte mirar se mira ahora (una vuelta; el original daba hasta nueve).
    function ME.survey(a)
        local s = start(a)
        while s.work do advance(s, 100000) end
    end

    -- Las casillas anotadas de una clase (x, y, x, y...), o nil si hay que mirar todas.
    function ME.spots(a, kind)
        local s = kind and surveys[keyOf(a)]
        if not s or not s.lists or LXGF.time - s.at > (kind == "box" and KEEP or 2 * FRESH) then return nil end
        return s.lists[kind]
    end

    local function others(fn)
        for n = 0, MAX - 1 do
            local other = LXGF.slots[n]
            if other and other ~= ME and other.on and other.GF.chores and fn(other) then return true end
        end
        return false
    end

    -- Con dos parejas en la misma casa: que no vayan las dos al mismo cadaver ni a la misma cosa.
    local SHARED = { body = true, blood = true, loose = true }
    function ME.taken(sq, kind)
        if not SHARED[kind] or not LXGF.slots[1] and not LXGF.slots[2] and not LXGF.slots[3] then return false end
        return others(function(other)
            local x, y = other.GF.chores.jobAt()
            return x ~= nil and floor(x) == sq:getX() and floor(y) == sq:getY()
        end)
    end
    -- Ni a cargar el mismo fuego o cocinar lo mismo.
    function ME.busyWith(state, a, b)
        return others(function(other)
            local job = other.GF.chores.jobName()
            if job ~= a and job ~= b then return false end
            local hers = other.GF.state(nil)
            return hers and hers.hx and (hers.hx - state.hx) ^ 2 + (hers.hy - state.hy) ^ 2 < 900
        end)
    end

    function ME.junk(item, player)
        local ok, yes = pcall(junk, item, player)
        return ok and yes == true
    end
end)
