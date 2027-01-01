-- LX_SPLITSCREEN_GAMEPAD_GirlfriendMod: lee el ORIGINAL de Girlfriend Mod instalado
-- (media/lua/client/WP_CompanionChores.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_girlfriend_split.py: no editar a mano.
require "LXGF_Core"

return LXGF.LoadPatched("media/lua/client/WP_CompanionChores.lua", {
    {
        id = "casillas_imposibles",
        group = "imposibles",
        count = 1,
        find = [=[
local function isBad(sq)
]=],
        repl = [=[
local function isBad(sq)
    if clockNow() >= (ME.badUntil or 0) then return false end
]=],
    },
    {
        id = "casillas_imposibles_2",
        group = "imposibles",
        count = 1,
        find = [=[
then bad[sqKey(sq)] = now + BAD_MS end
]=],
        repl = [=[
then bad[sqKey(sq)], ME.badUntil = now + BAD_MS, now + BAD_MS end
]=],
    },
    {
        id = "la_casa_no_se_muda",
        count = 1,
        find = [=[
expires = now + 60000,]=],
        repl = [=[
expires = now + (building and 300000 or 60000),]=],
    },
    {
        id = "a_donde_va",
        group = "casa",
        count = 1,
        find = [=[
function C.carrying() return job and job.carrying end
]=],
        repl = [=[
function C.carrying() return job and job.carrying end
function C.jobAt() if job then return job.tx, job.ty end end
function C.restAt() return restUntil end
]=],
    },
    {
        id = "a_donde_va_2",
        group = "casa",
        count = 1,
        find = [=[
    job = { name = name, steps = steps, i = 1, startedAt = nil, doneBark = doneBark, doneArg = doneArg }
]=],
        repl = [=[
    job = { name = name, steps = steps, i = 1, startedAt = nil, doneBark = doneBark, doneArg = doneArg }
    if steps[1].go then job.tx, job.ty = steps[1].go() end
]=],
    },
    {
        id = "casillas_anotadas",
        group = "casa",
        count = 1,
        find = [=[
local function homeSquares(state, fn)
]=],
        repl = [=[
local function homeSquares(state, fn, kind)
]=],
    },
    {
        id = "casillas_anotadas_2",
        group = "casa",
        count = 1,
        find = [=[
    for x = a.x1, a.x2 do
        for y = a.y1, a.y2 do
            local sq = cell:getGridSquare(x, y, a.z)
            if sq and not isBad(sq) then
]=],
        repl = [=[
    local spots = ME.spots(a, kind)
    if spots then
        for i = 1, #spots, 2 do
            local sq = cell:getGridSquare(spots[i], spots[i + 1], a.z)
            if sq and not isBad(sq) then
                local b = sq:getBuilding()
                if (not b or b == a.building) and (bothSides or insideHome(a, sq) == npcIn)
                        and not threatened(sq) and not ME.taken(sq, kind) and fn(sq) then
                    return sq
                end
            end
        end
        return nil
    end
    for x = a.x1, a.x2 do
        for y = a.y1, a.y2 do
            local sq = cell:getGridSquare(x, y, a.z)
            if sq and not isBad(sq) then
]=],
    },
    {
        id = "casillas_cercanas",
        group = "casa",
        count = 1,
        find = [=[
local function nearestHomeSquare(state, npc, fn)
]=],
        repl = [=[
local function nearestHomeSquare(state, npc, fn, kind)
]=],
    },
    {
        id = "casillas_cercanas_2",
        group = "casa",
        count = 1,
        find = [=[
        return false
    end)
    return best
end
]=],
        repl = [=[
        return false
    end, kind)
    return best
end
]=],
    },
    {
        id = "cajas",
        group = "casa",
        count = 1,
        find = [=[
        return false
    end)
    return list
end
]=],
        repl = [=[
        return false
    end, "box")
    return list
end
]=],
    },
    {
        id = "fuego",
        group = "casa",
        count = 1,
        find = [=[
    end)
    return lit or any
]=],
        repl = [=[
    end, "fire")
    return lit or any
]=],
    },
    {
        id = "afuera",
        group = "casa",
        count = 1,
        find = [=[
    end)
    if #spots == 0 then return nil end
]=],
        repl = [=[
    end, "out")
    if #spots == 0 then return nil end
]=],
    },
    {
        id = "sueltas",
        group = "casa",
        count = 1,
        find = [=[
    end)
    return foundObj, sq
]=],
        repl = [=[
    end, "loose")
    return foundObj, sq
]=],
    },
    {
        id = "basura",
        group = "casa",
        count = 1,
        find = [=[
    end)
    if found then return found end
]=],
        repl = [=[
    end, "loose")
    if found then return found end
]=],
    },
    {
        id = "cadaveres",
        group = "casa",
        count = 1,
        find = [=[
        return bodies and bodies:size() > 0
    end)
]=],
        repl = [=[
        return bodies and bodies:size() > 0
    end, "body")
]=],
    },
    {
        id = "sangre",
        group = "casa",
        count = 1,
        find = [=[
function(sq) return sq:haveBloodFloor() end)
]=],
        repl = [=[
function(sq) return sq:haveBloodFloor() end, "blood")
]=],
    },
    {
        id = "mirar_la_casa_una_vez",
        group = "casa",
        count = 1,
        find = [=[
    if now < restUntil then return false end
    restUntil = now + 5000
]=],
        repl = [=[
    if now < restUntil then return false end
    ME.survey(homeArea(state))
    restUntil = now + 5000
]=],
    },
    {
        id = "mirar_la_casa_una_vez_2",
        group = "casa",
        count = 1,
        find = [=[
    restUntil = now + 5000
    return pickJob(state)
]=],
        repl = [=[
    ME.survey(homeArea(state))
    restUntil = now + 5000
    return pickJob(state)
]=],
    },
    {
        id = "basura_por_tipo",
        count = 1,
        find = [=[
local function isJunk(item)
]=],
        repl = [=[
local function isJunk(item)
    do return ME.junk(item, getPlayer()) end
]=],
    },
    {
        id = "un_fuego_para_dos",
        needs = "casa",
        count = 1,
        find = [=[
    C.fireWhy = nil
]=],
        repl = [=[
    C.fireWhy = nil
    if ME.busyWith(state, "fire", "firewood") then return false end
]=],
    },
    {
        id = "una_cocina_para_dos",
        needs = "casa",
        count = 1,
        find = [=[
local function jobCook(state)
]=],
        repl = [=[
local function jobCook(state)
    if ME.busyWith(state, "cook") then return false end
]=],
    },
})
