-- LX_SPLITSCREEN_GAMEPAD_GirlfriendMod: lee el ORIGINAL de Girlfriend Mod instalado
-- (media/lua/client/WP_CompanionTalk.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_girlfriend_split.py: no editar a mano.
require "LXGF_Core"

return LXGF.LoadPatched("media/lua/client/WP_CompanionTalk.lua", {
    {
        id = "zombis_a_la_vista",
        count = 1,
        find = [=[
local function visibleZombies(player)
]=],
        repl = [=[
local function visibleZombies(player)
    do return ME.visible(player) end
]=],
    },
    {
        id = "como_se_abre_el_menu",
        count = 1,
        find = [=[
local key = GF.menuKey and Keyboard.getKeyName(GF.menuKey()) or "K"
]=],
        repl = [=[
local key = ME.menuHint() or GF.menuKey and Keyboard.getKeyName(GF.menuKey()) or "K"
]=],
    },
})
