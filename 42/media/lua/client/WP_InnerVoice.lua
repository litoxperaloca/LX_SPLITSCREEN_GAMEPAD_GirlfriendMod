-- LX_SPLITSCREEN_GAMEPAD_GirlfriendMod: lee el ORIGINAL de Girlfriend Mod instalado
-- (media/lua/client/WP_InnerVoice.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_girlfriend_split.py: no editar a mano.
require "LXGF_Core"

return LXGF.LoadPatched("media/lua/client/WP_InnerVoice.lua", {
    {
        id = "zombis_cerca",
        count = 1,
        find = [=[
local function zombieWithin(player, radius)
]=],
        repl = [=[
local function zombieWithin(player, radius)
    do return ME.anyWithin(player, radius) end
]=],
    },
})
