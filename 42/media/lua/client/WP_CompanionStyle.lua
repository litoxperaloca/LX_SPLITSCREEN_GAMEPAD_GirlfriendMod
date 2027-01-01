-- LX_SPLITSCREEN_GAMEPAD_GirlfriendMod: lee el ORIGINAL de Girlfriend Mod instalado
-- (media/lua/client/WP_CompanionStyle.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_girlfriend_split.py: no editar a mano.
require "LXGF_Core"

return LXGF.LoadPatched("media/lua/client/WP_CompanionStyle.lua", {
    {
        id = "modelo_mas_angosto",
        group = "ventana",
        count = 1,
        find = [=[
local MODEL_W = 230
]=],
        repl = [=[
local MODEL_W = 200
]=],
    },
    {
        id = "nombres_de_los_controles",
        group = "ventana",
        count = 1,
        find = [=[
local LABEL_W = 110
]=],
        repl = [=[
local LABEL_W = ME.labels({ "IGUI_WP_GF_Style_Name", "Sandbox_GF_Gender", "Sandbox_GF_Hair", "Sandbox_GF_MaleHair", "Sandbox_GF_Beard", "Sandbox_GF_HairColor", "Sandbox_GF_Skin", "Sandbox_GF_Outfit", "Sandbox_GF_MaleOutfit" }, 110)
]=],
    },
    {
        id = "filas_mas_juntas",
        group = "ventana",
        count = 1,
        find = [=[
    local y = th + PAD + ROW + 8
]=],
        repl = [=[
    local gap = self.height < 420 and 2 or 8
    local y = th + PAD + ROW + gap
]=],
    },
    {
        id = "filas_mas_juntas_2",
        group = "ventana",
        count = 1,
        find = [=[
            table.insert(self.rows, { label = getText("Sandbox_GF_" .. f.key), y = y })
            y = y + ROW + 8
]=],
        repl = [=[
            table.insert(self.rows, { label = getText("Sandbox_GF_" .. f.key), y = y, field = f.key })
            y = y + ROW + gap
]=],
    },
    {
        id = "nombres_recortados",
        group = "ventana",
        count = 1,
        find = [=[
        self:drawText(r.label, self.fieldX]=],
        repl = [=[
        self:drawText(ME.clip(r.label, LABEL_W - 4), self.fieldX]=],
    },
    {
        id = "ayuda",
        group = "ventana",
        count = 1,
        find = [=[
    if self.hintY then
]=],
        repl = [=[
    local room = self.width - self.fieldX + LABEL_W - PAD
    if self.hintY and self.hintY + FH * 2 <= self.applyBtn:getY() then
]=],
    },
    {
        id = "ayuda_2",
        group = "ventana",
        count = 1,
        find = [=[
        self:drawText(getText("IGUI_WP_GF_Style_Hint1"), ]=],
        repl = [=[
        self:drawText(ME.hint(self, getText("IGUI_WP_GF_Style_Hint1"), 1, room), ]=],
    },
    {
        id = "ayuda_3",
        group = "ventana",
        count = 1,
        find = [=[
        self:drawText(getText("IGUI_WP_GF_Style_Hint2"), ]=],
        repl = [=[
        self:drawText(ME.clip(getText("IGUI_WP_GF_Style_Hint2"), room), ]=],
    },
    {
        id = "tamano",
        group = "ventana",
        count = 1,
        find = [=[
    local w, h = 640, 480
    local x = getCore():getScreenWidth() / 2 - w / 2
    local y = getCore():getScreenHeight() / 2 - h / 2
]=],
        repl = [=[
    local w, h = ME.fit(640, 480)
    local x, y = ME.place(w, h)
]=],
    },
    {
        id = "abrir",
        group = "ventana",
        count = 1,
        find = [=[
    win:addToUIManager()
    Style.window = win
]=],
        repl = [=[
    win:addToUIManager()
    Style.window = win
    ME.openWindow(win, "style")
]=],
    },
})
