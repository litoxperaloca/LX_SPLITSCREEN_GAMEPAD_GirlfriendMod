-- LX_SPLITSCREEN_GAMEPAD_GirlfriendMod: lee el ORIGINAL de Girlfriend Mod instalado
-- (media/lua/client/WP_CompanionBag.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_girlfriend_split.py: no editar a mano.
require "LXGF_Core"

return LXGF.LoadPatched("media/lua/client/WP_CompanionBag.lua", {
    {
        id = "ficha_completa",
        group = "ficha",
        count = 1,
        find = [=[
    try(function() e.data = copyData(item:getModData(), 0) end)
]=],
        repl = [=[
    e.LXGF = ME.extras(item)
    try(function() e.data = copyData(item:getModData(), 0) end)
]=],
    },
    {
        id = "ficha_completa_2",
        group = "ficha",
        count = 1,
        find = [=[
    if e.data then
        try(function()
]=],
        repl = [=[
    ME.applyExtras(item, e.LXGF)
    if e.data then
        try(function()
]=],
    },
    {
        id = "soltar_del_cinturon",
        count = 1,
        find = [=[
    local e = Bag.serialize(item)
    local cont = item:getContainer()
]=],
        repl = [=[
    ME.unhook(player, item)
    local e = Bag.serialize(item)
    local cont = item:getContainer()
]=],
    },
})
