--[[
    LX_SPLITSCREEN_GAMEPAD_GirlfriendMod - lo que le das vuelve igual.

    El original guarda cada cosa como una ficha (tipo, estado, uso, comida, liquido) y la fabrica de nuevo al devolverla. Un
    arma que le prestabas volvia sin mira, sin cargador y sin balas, un cargador volvia vacio, la ropa volvia sin parches y
    lo reparado dejaba de contar. Aca se suma a la ficha lo que faltaba (campo LXGF; el original lo ignora).
]]

require "LXGF_Engine"

local function try(fn) pcall(fn) end

-- Arma: lo que se lee y se escribe tal cual.
local GUN = {
    { "clip", "isContainsClip", "setContainsClip" }, { "chambered", "isRoundChambered", "setRoundChambered" },
    { "spent", "isSpentRoundChambered", "setSpentRoundChambered" }, { "jammed", "isJammed", "setJammed" },
}

-- El parche dice su tela y cuanto protege, no con cuanta costura se hizo: se busca la que da la misma proteccion.
local function tailoring(item, part, patch)
    local probe = instanceItem(item:getFullType())
    local index, fabric = part:index(), patch:getFabricType()
    for level = 10, 1, -1 do
        probe:addPatchForSync(index, fabric, level, false)
        local p = probe:getPatchType(part)
        if p:getScratchDefense() == patch:getScratchDefense() and p:getBiteDefense() == patch:getBiteDefense() then
            return level
        end
    end
    return 0
end

local function clothesOf(item, x)
    if item:getDirtiness() > 0 then x.dirty = item:getDirtiness() end
    if item:getWetness() > 0 then x.wet = item:getWetness() end
    local visual, covered = item:getVisual(), item:getCoveredParts()
    if not visual or not covered then return end
    for i = 0, covered:size() - 1 do
        local part = covered:get(i)
        local index = part:index()
        if visual:getHole(part) > 0 then
            x.holes = x.holes or {}
            table.insert(x.holes, index)
        end
        local blood, dirt = visual:getBlood(part), visual:getDirt(part)
        if blood > 0 or dirt > 0 then
            x.stains = x.stains or {}
            table.insert(x.stains, { index, blood, dirt })
        end
        local patch = item:getPatchType(part)
        if patch then
            x.patches = x.patches or {}
            table.insert(x.patches, { index, patch:getFabricType(), tailoring(item, part, patch) })
        end
    end
end

local PATCHES = { "setBasicPatch", "setDenimPatch", "setLeatherPatch" }
local function dress(item, x)
    local visual = item:getVisual()
    for _, index in ipairs(x.holes or {}) do visual:setHole(BloodBodyPartType.FromIndex(index)) end
    for _, s in ipairs(x.stains or {}) do
        local part = BloodBodyPartType.FromIndex(s[1])
        visual:setBlood(part, s[2])
        visual:setDirt(part, s[3])
    end
    for _, p in ipairs(x.patches or {}) do
        item:addPatchForSync(p[1], p[2], p[3], false)
        local set = PATCHES[p[2]]
        if set then visual[set](visual, BloodBodyPartType.FromIndex(p[1])) end
    end
    if x.dirty then item:setDirtiness(x.dirty) end
    if x.wet then item:setWetness(x.wet) end
end

-- Lo que le falta a la ficha de una cosa. data: tambien su modData (las fichas de armas y ropa no lo llevan).
local function extras(item, data)
    local x = {}
    try(function() if item:getCurrentAmmoCount() > 0 then x.ammo = item:getCurrentAmmoCount() end end)
    try(function() if item:getHaveBeenRepaired() > 0 then x.repaired = item:getHaveBeenRepaired() end end)
    try(function() if item:getTimesRepaired() > 0 then x.times = item:getTimesRepaired() end end)
    try(function() if item:hasSharpness() then x.sharp = item:getSharpness() end end)
    try(function()
        if not item:hasHeadCondition() then return end
        x.head = item:getHeadCondition()
        if item:getTimesHeadRepaired() > 0 then x.headTimes = item:getTimesHeadRepaired() end
    end)
    try(function() if item:getBloodLevel() > 0 then x.blood = item:getBloodLevel() end end)
    if instanceof(item, "HandWeapon") then
        try(function() for _, g in ipairs(GUN) do if item[g[2]](item) then x[g[1]] = true end end end)
        try(function() if item:getFireMode() and item:getFireMode() ~= "" then x.mode = item:getFireMode() end end)
        try(function()
            local parts = item:getAllWeaponParts()
            for i = 0, parts:size() - 1 do
                x.parts = x.parts or {}
                table.insert(x.parts, { parts:get(i):getFullType(), parts:get(i):getCondition() })
            end
        end)
    elseif instanceof(item, "Clothing") then
        try(function() clothesOf(item, x) end)
    end
    if data then
        try(function() if item:isCustomName() then x.name = item:getName() end end)
        try(function()
            if not item:hasModData() then return end
            for k, v in pairs(item:getModData()) do
                if (type(k) == "string" or type(k) == "number") and type(v) ~= "table" and type(v) ~= "userdata" then
                    x.data = x.data or {}
                    x.data[k] = v
                end
            end
        end)
    end
    for _ in pairs(x) do return x end
    return nil
end

local function apply(item, x)
    if not x then return item end
    if instanceof(item, "HandWeapon") then
        try(function()
            for _, p in ipairs(x.parts or {}) do
                local part = instanceItem(p[1])
                if part then
                    part:setCondition(p[2])
                    item:attachWeaponPart(part)
                end
            end
        end)
        try(function() for _, g in ipairs(GUN) do item[g[3]](item, x[g[1]] == true) end end)
        try(function() if x.mode then item:setFireMode(x.mode) end end)
    elseif instanceof(item, "Clothing") then
        try(function() dress(item, x) end)
    end
    try(function() if x.ammo then item:setCurrentAmmoCount(x.ammo) end end)
    try(function() if x.repaired then item:setHaveBeenRepaired(x.repaired) end end)
    try(function() if x.times then item:setTimesRepaired(x.times) end end)
    try(function() if x.sharp then item:setSharpness(x.sharp) end end)
    try(function() if x.head then item:setHeadCondition(x.head) end end)
    try(function() if x.headTimes then item:setTimesHeadRepaired(x.headTimes) end end)
    try(function() if x.blood then item:setBloodLevel(x.blood) end end)
    try(function() if x.name then item:setName(x.name) item:setCustomName(true) end end)
    try(function() if x.data then for k, v in pairs(x.data) do item:getModData()[k] = v end end end)
    return item
end

LXGF.extend(function(ME)
    ME.extras, ME.applyExtras = extras, apply

    -- El arma en uso: la ficha del original (tipo y estado, que baja con los golpes) y lo demas.
    function ME.saveItem(item)
        return { type = item:getFullType(), cond = item:getCondition(), LXGF = extras(item, true) }
    end
    function ME.restoreItem(saved)
        local item = instanceItem(saved.type)
        return item and apply(item, saved.LXGF)
    end

    -- Del cinturon o la espalda: si no se suelta ahi, el juego lo sigue mostrando colgado.
    function ME.unhook(player, item)
        try(function()
            if item:getAttachedSlot() <= -1 then return end
            local bar = getPlayerHotbar(player:getPlayerNum())
            if bar then bar:removeItem(item, false) else player:removeAttachedItem(item) end
        end)
    end
end)
