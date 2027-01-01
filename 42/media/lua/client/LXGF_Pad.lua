--[[
    LX_SPLITSCREEN_GAMEPAD_GirlfriendMod - las ventanas de ella en la parte de pantalla de cada uno, y con mando.

    Con mando el original no mostraba Apariencia y cambiaba Bolso y Equipo por menus redondos que no dejan ver ni elegir
    la ropa. Las ventanas son las mismas del original: aca se achican a la parte de pantalla de ese jugador y se les
    agregan los botones del mando.
]]

require "LXGF_Engine"
require "ISUI/ISCollapsableWindow"
require "ISUI/ISButton"

local floor, max, min = math.floor, math.max, math.min
local EDGE = 8

local function padOf(num) return JoypadState and JoypadState.players[num + 1] or nil end

local function area(num)
    return getPlayerScreenLeft(num), getPlayerScreenTop(num), getPlayerScreenWidth(num), getPlayerScreenHeight(num)
end

local function note(num, text)
    local player = getSpecificPlayer(num)
    if player then player:setHaloNote(text, 220, 220, 220, 250) end
end

-- El juego mide el texto cada vez; se dibuja en todos los cuadros.
local wrapped, count = {}, 0
local function wrap(text, width, lines)
    width = max(20, floor(width))
    local key = lines .. "|" .. width .. "|" .. text
    if not wrapped[key] then
        if count > 400 then wrapped, count = {}, 0 end
        count = count + 1
        wrapped[key] = getTextManager():WrapText(UIFont.Small, text, width, lines, "...")
    end
    return wrapped[key]
end

local function press(self, name, ...)
    if self[name] then self[name](self, ...) end
    getSoundManager():playUISound("UIActivateButton")
end

-- =====================================================================
-- Escribir con mando
-- =====================================================================

-- El teclado del juego mide mas que media pantalla de 1280: se le angostan las teclas mientras se usa.
local function squeeze(osk, width)
    local k, was = width / osk.width, {}
    if k >= 1 then return was end
    local function narrow(element)
        local x, w = element:getX(), element:getWidth()
        was[#was + 1] = { element, x, w }
        element:setX(floor(x * k))
        element:setWidth(floor(w * k))
    end
    for _, key in pairs(osk.keyPanel:getChildren()) do narrow(key) end
    narrow(osk.keyPanel)
    narrow(osk.entry)
    narrow(osk)
    return was
end

local function write(num, entry, back)
    local joypad = getJoypadData(num)
    if not joypad then return end
    if OnScreenKeyboard.IsVisible() then return note(num, LXGF.text("keyboard_busy")) end
    local osk = OnScreenKeyboard.Show(num, entry, joypad)
    local left, top, w, h = area(num)
    local keys = squeeze(osk, w - EDGE)
    osk.hide = function(o)
        ISOnScreenKeyboard.hide(o)
        o.hide, o.setX, o.setY = nil, nil, nil
        for _, was in ipairs(keys) do
            was[1]:setX(was[2])
            was[1]:setWidth(was[3])
        end
        entry:unfocus()
        setJoypadFocus(num, back)
    end
    local full = getCore():getScreenHeight()
    osk.setX = function(o) ISUIElement.setX(o, max(0, min(getCore():getScreenWidth() - o.width, left + (w - o.width) / 2))) end
    osk.setY = function(o, y) ISUIElement.setY(o, y - full + top + h) end
    osk.prevFocus = back
    joypad.focus = osk
end

-- =====================================================================
-- Botones con el dibujo del mando
-- =====================================================================

local function label(button, texture)
    if button.lxTitle == nil then button.lxTitle = button.title end
    button.iconTexture, button.joypadTextureWH = texture, texture and min(22, button.height - 4) or 32
    if button.lxTitle ~= "" then
        button:setTitle(wrap(button.lxTitle, button.width - 8 - (texture and button.joypadTextureWH + 5 or 0), 1))
    end
end

local function pict(win, name) return win.lxPad and Joypad.Texture[name] or nil end

local decorate = {}

function decorate.gear(win)
    local hers = win.lxHers == true
    win.mine.lxOff, win.her.lxOff = win.lxPad ~= nil and hers, win.lxPad ~= nil and not hers
    label(win.tabs.gear, pict(win, "LBumper"))
    label(win.tabs.bag, pict(win, "RBumper"))
    label(win.giveBtn, not hers and pict(win, "AButton") or nil)
    label(win.giveMatBtn, not hers and pict(win, "XButton") or nil)
    label(win.takeBtn, hers and pict(win, "AButton") or nil)
    label(win.takeAllBtn, hers and pict(win, "XButton") or nil)
end

function decorate.style(win)
    label(win.applyBtn, pict(win, "YButton"))
    label(win.defaultBtn, pict(win, "XButton"))
    label(win.closeBtn, pict(win, "BButton"))
end

-- =====================================================================
-- Equipo y bolso
-- =====================================================================

local gear, style = {}, {}

local function listOf(win) return win.lxHers and win.her or win.mine end

local function side(win, hers)
    if win.lxHers == hers then return end
    win.lxHers = hers
    getSoundManager():playUISound("UISelectListItem")
    decorate.gear(win)
end

function gear:onJoypadDirUp() if listOf(self).count > 0 then listOf(self):onJoypadDirUp() end end
function gear:onJoypadDirDown() if listOf(self).count > 0 then listOf(self):onJoypadDirDown() end end
function gear:onJoypadDirLeft() side(self, false) end
function gear:onJoypadDirRight() side(self, true) end
function gear:onJoypadDown(button)
    if button == Joypad.BButton then return self:close() end
    if button == Joypad.LBumper then return press(self, "setTab", "gear") end
    if button == Joypad.RBumper then return press(self, "setTab", "bag") end
    if button == Joypad.AButton then
        press(self, self.lxHers and "onTake" or "onGive")
        listOf(self):ensureVisible(listOf(self).selected)
    elseif button == Joypad.XButton and self.tab == "bag" then
        press(self, self.lxHers and "onTakeAll" or "onGiveMaterials")
    end
end
function gear:lxFrame()
    local list = listOf(self)
    self:drawRectBorder(list:getX() - 2, list:getY() - 2, list:getWidth() + 4, list:getHeight() + 4, 0.9, 0.75, 0.85, 0.3)
end

-- =====================================================================
-- Apariencia
-- =====================================================================

local function move(win, by)
    win.lxRow = ((win.lxRow or 1) - 1 + by + #win.rows) % #win.rows + 1
    getSoundManager():playUISound("UISelectListItem")
end

local function change(win, by)
    local row = win.rows[win.lxRow or 1]
    local combo = row and row.field and win.combos[row.field]
    if not combo then return end
    local total = #combo.options
    combo.selected = (combo.selected - 1 + by + total) % total + 1
    win:onCombo(combo)
    getSoundManager():playUISound("UISelectListItem")
end

function style:onJoypadDirUp() move(self, -1) end
function style:onJoypadDirDown() move(self, 1) end
function style:onJoypadDirLeft() change(self, -1) end
function style:onJoypadDirRight() change(self, 1) end
function style:onJoypadDown(button)
    if button == Joypad.BButton then return self:close() end
    if button == Joypad.LBumper then return press(self, "onTurnLeft") end
    if button == Joypad.RBumper then return press(self, "onTurnRight") end
    if button == Joypad.XButton then return press(self, "onDefault") end
    if button == Joypad.YButton then return press(self, "onApply") end
    if button ~= Joypad.AButton then return end
    if (self.lxRow or 1) == 1 then write(self.lxPad, self.nameBox, self) else change(self, 1) end
end
function style:lxFrame()
    local row = self.rows[min(self.lxRow or 1, #self.rows)]
    local x = self.modelX * 2 + self.model:getWidth() - 4
    self:drawRectBorder(x, row.y - 2, self.width - x - 6, self.nameBox:getHeight() + 4, 0.9, 0.75, 0.85, 0.3)
    local y = self.turnLeft:getY() - 24
    self:drawTextureScaled(Joypad.Texture.LBumper, self.turnLeft:getX() + 3, y, 22, 22, 1, 1, 1, 1)
    self:drawTextureScaled(Joypad.Texture.RBumper, self.turnRight:getX() + 3, y, 22, 22, 1, 1, 1, 1)
end

local KINDS = { gear = gear, style = style }

-- =====================================================================
-- Lo que piden los parches
-- =====================================================================

LXGF.extend(function(ME)
    local num = ME.slot
    local open = {}

    -- El tamaño del original, o lo que entre en la parte de pantalla de ese jugador.
    function ME.fit(w, h)
        local _, _, sw, sh = area(num)
        return min(w, sw - EDGE * 2), min(h, sh - EDGE * 2)
    end
    function ME.place(w, h)
        local left, top, sw, sh = area(num)
        return floor(left + (sw - w) / 2), floor(top + (sh - h) / 2)
    end

    function ME.clip(text, width) return wrap(tostring(text), width, 1) end

    -- El ancho de los nombres de los controles de Apariencia, segun el idioma.
    function ME.labels(keys, least)
        local width = least
        for _, key in ipairs(keys) do width = max(width, getTextManager():MeasureStringX(UIFont.Small, getText(key)) + 8) end
        return min(width, 150)
    end

    -- La ayuda de abajo: entera en los renglones que tiene, y la del mando si se abrio con mando.
    function ME.hint(win, text, lines, width)
        if win.lxPad then text = LXGF.text("hint_" .. win.lxKind .. (win.tab == "bag" and "_bag" or "")) end
        return wrap(text, width, lines)
    end

    function ME.dress(win) if win.lxKind then decorate[win.lxKind](win) end end

    function ME.openWindow(win, kind)
        win.lxKind = kind
        open[kind] = win
        if ME.padMode and padOf(num) then
            win.lxPad = num
            for name, fn in pairs(KINDS[kind]) do win[name] = fn end
            win.render = function(self)
                ISCollapsableWindow.render(self)
                self:lxFrame()
            end
            setJoypadFocus(num, win)
        end
        win.close = function(self)
            self.close, open[kind] = nil, nil
            self:close()
            if getJoypadFocus(num) == self then setJoypadFocus(num, nil) end
        end
        decorate[kind](win)
    end

    function ME.closeWindows()
        for _, kind in ipairs({ "gear", "style" }) do if open[kind] then open[kind]:close() end end
    end
    LXGF.listen(ME, "OnPlayerDeath", function(player) if player == getSpecificPlayer(num) then ME.closeWindows() end end)
end)
