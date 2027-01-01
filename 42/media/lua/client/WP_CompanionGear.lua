-- LX_SPLITSCREEN_GAMEPAD_GirlfriendMod: lee el ORIGINAL de Girlfriend Mod instalado
-- (media/lua/client/WP_CompanionGear.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_girlfriend_split.py: no editar a mano.
require "LXGF_Core"

return LXGF.LoadPatched("media/lua/client/WP_CompanionGear.lua", {
    {
        id = "ropa_completa",
        group = "ropa",
        count = 1,
        find = [=[
    local e = { type = item:getFullType(), cond = item:getCondition() }
]=],
        repl = [=[
    local e = { type = item:getFullType(), cond = item:getCondition(), LXGF = ME.extras(item, true) }
]=],
    },
    {
        id = "ropa_completa_2",
        group = "ropa",
        count = 1,
        find = [=[
        if e.cond then item:setCondition(e.cond) end
        item:synchWithVisual()
]=],
        repl = [=[
        if e.cond then item:setCondition(e.cond) end
        ME.applyExtras(item, e.LXGF)
        item:synchWithVisual()
]=],
    },
    {
        id = "fila_recortada",
        group = "ventana",
        count = 1,
        find = [=[
    local ty = y + (h - FH) / 2
]=],
        repl = [=[
    local ty = y + (h - FH) / 2
    local room = w - h - 26 - (d.right and getTextManager():MeasureStringX(FONT, d.right) + 10 or 0)
]=],
    },
    {
        id = "fila_recortada_2",
        group = "ventana",
        count = 1,
        find = [=[
    list:drawText(row.text, h + 8, ty,]=],
        repl = [=[
    list:drawText(ME.clip(row.text, room), h + 8, ty,]=],
    },
    {
        id = "fila_del_otro_lado",
        group = "ventana",
        count = 1,
        find = [=[
    if list.selected == row.itemindex then
]=],
        repl = [=[
    if list.selected == row.itemindex and not list.lxOff then
]=],
    },
    {
        id = "tamano",
        group = "ventana",
        count = 1,
        find = [=[
    local w, h = 700, 500
]=],
        repl = [=[
    local w, h = ME.fit(700, 500)
]=],
    },
    {
        id = "ayuda",
        group = "ventana",
        count = 1,
        find = [=[
    self:drawText(hint, PAD, self.hintY,]=],
        repl = [=[
    self:drawText(ME.hint(self, hint, 2, self.width - PAD * 2), PAD, self.hintY,]=],
    },
    {
        id = "botones",
        group = "ventana",
        count = 1,
        find = [=[
    self.her.selected, self.mine.selected = 1, 1
    self:refresh()
]=],
        repl = [=[
    self.her.selected, self.mine.selected = 1, 1
    self:refresh()
    ME.dress(self)
]=],
    },
    {
        id = "abrir",
        group = "ventana",
        count = 1,
        find = [=[
    win:addToUIManager()
    Gear.window = win
]=],
        repl = [=[
    win:addToUIManager()
    Gear.window = win
    ME.openWindow(win, "gear")
]=],
    },
})
