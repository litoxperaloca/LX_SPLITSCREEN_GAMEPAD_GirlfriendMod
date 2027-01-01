-- LX_SPLITSCREEN_GAMEPAD_GirlfriendMod: lee el ORIGINAL de Girlfriend Mod instalado
-- (media/lua/client/WP_CompanionMenu.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_girlfriend_split.py: no editar a mano.
require "LXGF_Core"

return LXGF.LoadPatched("media/lua/client/WP_CompanionMenu.lua", {
    {
        id = "bolso_con_mando",
        count = 1,
        find = [=[
padMode and showLoad or GF.gear.openBag]=],
        repl = [=[
GF.gear.openBag]=],
    },
    {
        id = "equipo_con_mando",
        count = 1,
        find = [=[
padMode and showWeapons or GF.gear.open]=],
        repl = [=[
GF.gear.open]=],
    },
    {
        id = "apariencia_con_mando",
        count = 1,
        find = [=[
    if not padMode then
]=],
        repl = [=[
    do
]=],
    },
    {
        id = "con_que_se_abrio",
        group = "mando",
        count = 1,
        find = [=[
    padMode = false
    showMain(player)
]=],
        repl = [=[
    padMode, ME.padMode = false, false
    showMain(player)
]=],
    },
    {
        id = "con_que_se_abrio_2",
        group = "mando",
        count = 1,
        find = [=[
        padMode = true
]=],
        repl = [=[
        padMode, ME.padMode = true, true
]=],
    },
    {
        id = "junto_a_un_auto",
        count = 1,
        find = [=[
        elseif menu:isReallyVisible() then
]=],
        repl = [=[
        else
]=],
    },
})
