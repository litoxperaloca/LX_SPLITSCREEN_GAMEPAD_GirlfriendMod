-- LX_SPLITSCREEN_GAMEPAD_GirlfriendMod: lee el ORIGINAL de Girlfriend Mod instalado
-- (media/lua/client/WP_CompanionCalm.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_girlfriend_split.py: no editar a mano.
require "LXGF_Core"

return LXGF.LoadPatched("media/lua/client/WP_CompanionCalm.lua", {
    {
        id = "visible_en_cada_pantalla",
        count = 1,
        find = [=[
            if num and z:getCurrentSquare():isCanSee(num) then z:setTargetAlpha(num, 1) end
]=],
        repl = [=[
            ME.show(z)
]=],
    },
    {
        id = "avisar_que_esta_escondida",
        group = "escondida",
        count = 1,
        find = [=[
        hide(npc)
]=],
        repl = [=[
        hide(npc)
        ME.hid()
]=],
    },
    {
        id = "devolverla_una_vez",
        group = "escondida",
        count = 1,
        find = [=[
Events.OnZombieUpdate.Add(function(zombie)
    putBack()
end)
]=],
        repl = [=[
ME.putBack = putBack
]=],
    },
})
