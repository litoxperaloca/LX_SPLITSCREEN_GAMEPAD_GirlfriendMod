-- LX_SPLITSCREEN_GAMEPAD_GirlfriendMod: lee el ORIGINAL de Girlfriend Mod instalado
-- (media/lua/client/WP_CompanionCrash.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_girlfriend_split.py: no editar a mano.
require "LXGF_Core"

return LXGF.LoadPatched("media/lua/client/WP_CompanionCrash.lua", {
    {
        id = "choques_de_todos",
        group = "choques",
        count = 1,
        find = [=[
function Crash.release()
]=],
        repl = [=[
function Crash.release()
    if ME.anyInCar() then return end
]=],
    },
    {
        id = "choques_de_todos_2",
        group = "choques",
        count = 1,
        find = [=[
    if store().crashDamageWas then Crash.watch(car, now) end
]=],
        repl = [=[
    if store().crashDamageWas then ME.watchCars(Crash, car, now) end
]=],
    },
})
