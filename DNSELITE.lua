--- ELITE DNS
-- hand coded
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RS = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")


local LP = Players.LocalPlayer
local CONFIG_FILE = "ELITE_DNS_Config.json"
local ENV = (getgenv and getgenv()) or _G
if ENV.ELITEDNSStop then pcall(ENV.ELITEDNSStop) end


-- Paleta monocromática: Negro, Blanco y Gris
local ACCENT      = Color3.fromRGB(205, 205, 205)
local ACCENT_2    = Color3.fromRGB(235, 235, 235)
local HIGHLIGHT   = Color3.fromRGB(255, 255, 255)
local SKY_TEXT    = Color3.fromRGB(240, 240, 240)
local NAVY        = Color3.fromRGB(18, 18, 18)
local CTRL_BG     = Color3.fromRGB(36, 36, 36)
local AVATAR_RING = Color3.fromRGB(185, 185, 185)
local WHITE       = Color3.fromRGB(255, 255, 255)
local DIM         = Color3.fromRGB(165, 165, 165)


local W = 290
local H = 396
local collapsedH = 124
local GUI_MIN, GUI_MAX, GUI_DEF = 0.6, 1.4, 0.9
local SCALE_STEP = 0.05


local POWER_MIN, POWER_MAX = 0.1, 8.0
local POWER_DEFAULT = 4.3
local POWER_SCALE   = 1000000
local POWER_STEP    = 0.1
local DELAY_MIN, DELAY_MAX = 0.01, 2.0
local DELAY_DEFAULT = 0.185
local DELAY_STEP    = 0.01


local Engine = {
        running = false,
        thread = nil,
        power = POWER_DEFAULT,
        delay = DELAY_DEFAULT,
        cache = nil,
        cacheKey = nil,
        streamMode = false,
}


local Event = nil


local function resolveEvent()
        if Event and Event.Parent then return Event end
        Event = nil
        pcall(function()
                local pkgs = RS:WaitForChild("Packages", 5)
                local net = pkgs:WaitForChild("Net", 5)
                local kids = net:GetChildren()
                local c = kids[808]
                if c and (c:IsA("RemoteEvent") or c:IsA("UnreliableRemoteEvent")) then
                        Event = c
                end
        end)
        return Event
end


local guiScale     = GUI_DEF
local isCollapsed  = false
local uiLocked     = false
local rebinding    = nil
local ALIVE        = true
local keybinds = {
        keybind = Enum.KeyCode.L,
}


local function corner(o, r)
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, r)
        c.Parent = o
        return c
end


local function stroke(o, col, th, tr)
        local s = Instance.new("UIStroke")
        s.Color = col
        s.Thickness = th or 1.4
        s.Transparency = tr or 0.12
        s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        s.Parent = o
        return s
end


local function label(parent, text, x, y, w, h, size, color, font)
        local l = Instance.new("TextLabel")
        l.BackgroundTransparency = 1
        l.Position = UDim2.fromOffset(x, y)
        l.Size = w and UDim2.fromOffset(w, h or 20) or UDim2.new(1, -x, 1, 0)
        l.Text = text
        l.Font = font or Enum.Font.GothamBold
        l.TextSize = size
        l.TextColor3 = color
        l.TextXAlignment = Enum.TextXAlignment.Left
        l.TextYAlignment = Enum.TextYAlignment.Center
        l.ZIndex = 3
        l.Parent = parent
        return l
end


local function smallBtn(parent, text, pos, size, radius)
        local b = Instance.new("TextButton")
        b.Size = size or UDim2.fromOffset(28, 28)
        b.Position = pos
        b.BackgroundColor3 = CTRL_BG
        b.BackgroundTransparency = 0.15
        b.Text = text
        b.Font = Enum.Font.GothamBlack
        b.TextSize = 15
        b.TextColor3 = WHITE
        b.AutoButtonColor = false
        b.Selectable = true
        b.Active = true
        b.ZIndex = 6
        b.Parent = parent
        corner(b, radius or 10)
        return b
end


local function addHeaderHover(btn)
        btn.MouseEnter:Connect(function()
                TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundTransparency = 0.35}):Play()
        end)
        btn.MouseLeave:Connect(function()
                TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundTransparency = 0.85}):Play()
        end)
end


local PAD_NAMES = {
        ButtonA = "A", ButtonB = "B", ButtonX = "X", ButtonY = "Y",
        ButtonL1 = "LB", ButtonR1 = "RB", ButtonL2 = "LT", ButtonR2 = "RT",
        ButtonL3 = "L3", ButtonR3 = "R3", ButtonStart = "START", ButtonSelect = "SEL",
        DPadUp = "D-UP", DPadDown = "D-DN", DPadLeft = "D-LT", DPadRight = "D-RT",
}


local function keyName(k)
        if not k then return "?" end
        if PAD_NAMES[k.Name] then return PAD_NAMES[k.Name] end
        local n = k.Name:gsub("Left", "L"):gsub("Right", "R"):gsub("Control", "Ctrl")
        if #n > 6 then n = n:sub(1, 6) end
        return n:upper()
end


local function clampScale(v, mn, mx)
        return math.clamp(math.floor(v * 100 + 0.5) / 100, mn, mx)
end


local function pct(s)
        return tostring(math.floor(s * 100 + 0.5)) .. "%"
end


local function roundTo(v, precision)
        local mul = 10 ^ precision
        return math.floor(v * mul + 0.5) / mul
end


-- Limpieza de instancias previas
pcall(function()
        local pg = LP:FindFirstChild("PlayerGui")
        if pg then
                for _, n in ipairs({"ELITE DNS", "ELITE HUB"}) do
                        local old = pg:FindFirstChild(n)
                        if old then old:Destroy() end
                end
        end
        if gethui then
                for _, g in ipairs(gethui():GetChildren()) do
                        if g.Name == "ELITE DNS" or g.Name == "ELITE HUB" then
                                g:Destroy()
                        end
                end
        end
end)


local gui = Instance.new("ScreenGui")
gui.Name = "ELITE DNS"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 999
pcall(function() if gethui then gui.Parent = gethui() end end)
if not gui.Parent then gui.Parent = LP:WaitForChild("PlayerGui") end


local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(W, H)
Main.Position = UDim2.new(0.5, -math.floor(W * GUI_DEF / 2), 0.5, -math.floor(H * GUI_DEF / 2))
Main.BackgroundColor3 = NAVY
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Active = true
Main.Parent = gui
local mainCorner = corner(Main, 26)
local mainStroke = stroke(Main, AVATAR_RING, 2, 0.1)


-- Sombra exterior desvanecida
local shadow = Instance.new("ImageLabel")
shadow.Name = "Shadow"
shadow.AnchorPoint = Vector2.new(0.5, 0.5)
shadow.Position = UDim2.new(0.5, 0, 0.5, 0)
shadow.Size = UDim2.new(1, 70, 1, 70)
shadow.BackgroundTransparency = 1
shadow.Image = "rbxassetid://5028857084"
shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
shadow.ImageTransparency = 0.45
shadow.ScaleType = Enum.ScaleType.Slice
shadow.SliceCenter = Rect.new(24, 24, 276, 276)
shadow.ZIndex = 0
shadow.Parent = Main


local uiScale = Instance.new("UIScale")
uiScale.Scale = guiScale
uiScale.Parent = Main


local overlay = Instance.new("Frame")
overlay.Size = UDim2.new(1, 0, 1, 0)
overlay.BackgroundColor3 = WHITE
overlay.BackgroundTransparency = 0
overlay.BorderSizePixel = 0
overlay.ZIndex = 1
overlay.Parent = Main
corner(overlay, 26)


local bgGradient = Instance.new("UIGradient")
bgGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0,    Color3.fromRGB(16, 16, 16)),
        ColorSequenceKeypoint.new(0.25, Color3.fromRGB(40, 40, 40)),
        ColorSequenceKeypoint.new(0.50, Color3.fromRGB(135, 135, 135)),
        ColorSequenceKeypoint.new(0.75, Color3.fromRGB(40, 40, 40)),
        ColorSequenceKeypoint.new(1,    Color3.fromRGB(16, 16, 16)),
})
bgGradient.Rotation = 30
bgGradient.Parent = overlay


task.spawn(function()
        while gui.Parent do
                TweenService:Create(bgGradient, TweenInfo.new(6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Offset = Vector2.new(0.45, 0.2)}):Play()
                task.wait(6)
                TweenService:Create(bgGradient, TweenInfo.new(6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Offset = Vector2.new(-0.45, -0.2)}):Play()
                task.wait(6)
        end
end)


local function createOrb(size, alpha, col)
        local orb = Instance.new("Frame")
        orb.Size = UDim2.fromOffset(size, size)
        orb.Position = UDim2.fromOffset(math.random(-10, W - 30), math.random(-10, H - 30))
        orb.BackgroundColor3 = col
        orb.BackgroundTransparency = alpha
        orb.BorderSizePixel = 0
        orb.ZIndex = 1
        orb.Parent = overlay
        corner(orb, size / 2)
        task.spawn(function()
                while orb.Parent do
                        local nx = math.random(-40, W - 20)
                        local ny = math.random(-40, H - 20)
                        TweenService:Create(orb, TweenInfo.new(math.random(7, 12), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                                Position = UDim2.fromOffset(nx, ny)
                        }):Play()
                        task.wait(math.random(7, 12))
                end
        end)
        return orb
end


createOrb(150, 0.90, Color3.fromRGB(75, 75, 75))
createOrb(110, 0.91, Color3.fromRGB(115, 115, 115))
createOrb(70,  0.88, Color3.fromRGB(160, 160, 160))
createOrb(50,  0.90, Color3.fromRGB(205, 205, 205))


-- HEADER
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 62)
header.BackgroundTransparency = 1
header.ZIndex = 2
header.Parent = Main


-- Imagen de título en la parte superior izquierda
local titleImage = Instance.new("ImageLabel")
titleImage.Name = "TitleImage"
titleImage.BackgroundTransparency = 1
titleImage.Position = UDim2.fromOffset(14, 8)
titleImage.Size = UDim2.fromOffset(150, 46)
titleImage.Image = "rbxassetid://117676787252566"
titleImage.ImageColor3 = Color3.fromRGB(255, 255, 255)
titleImage.ScaleType = Enum.ScaleType.Fit
titleImage.ZIndex = 3
titleImage.Parent = header


-- Botón minimizar/cerrar a la derecha
local minBtn = smallBtn(header, "−", UDim2.new(1, -42, 0, 16), UDim2.fromOffset(30, 28), 10)
minBtn.BackgroundTransparency = 0.85
minBtn.TextSize = 20
addHeaderHover(minBtn)


-- Botón LOCK / UNLOCK a la izquierda del minimizar
local lockBtn = smallBtn(header, "UNLOCK", UDim2.new(1, -116, 0, 18), UDim2.fromOffset(68, 24), 9)
lockBtn.BackgroundTransparency = 0.85
lockBtn.TextSize = 10
addHeaderHover(lockBtn)


local function updateLockBtn()
        lockBtn.Text = uiLocked and "LOCK" or "UNLOCK"
        lockBtn.TextColor3 = uiLocked and ACCENT_2 or DIM
end


-- ACTIVATE
local startGradIdle = ColorSequence.new({
        ColorSequenceKeypoint.new(0,   Color3.fromRGB(42, 42, 42)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(145, 145, 145)),
        ColorSequenceKeypoint.new(1,   Color3.fromRGB(42, 42, 42)),
})
local startGradActive = ColorSequence.new({
        ColorSequenceKeypoint.new(0,   Color3.fromRGB(85, 85, 85)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(215, 215, 215)),
        ColorSequenceKeypoint.new(1,   Color3.fromRGB(85, 85, 85)),
})


local StartBg = Instance.new("Frame")
StartBg.Position = UDim2.fromOffset(16, 68)
StartBg.Size = UDim2.new(1, -32, 0, 44)
StartBg.BackgroundColor3 = WHITE
StartBg.BorderSizePixel = 0
StartBg.ZIndex = 3
StartBg.Parent = Main
corner(StartBg, 16)
local startStroke = stroke(StartBg, ACCENT, 1.6, 0.1)


local startGradient = Instance.new("UIGradient")
startGradient.Color = startGradIdle
startGradient.Parent = StartBg


task.spawn(function()
        while StartBg.Parent do
                TweenService:Create(startGradient, TweenInfo.new(3.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Offset = Vector2.new(0.5, 0)}):Play()
                task.wait(3.5)
                TweenService:Create(startGradient, TweenInfo.new(3.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Offset = Vector2.new(-0.5, 0)}):Play()
                task.wait(3.5)
        end
end)


local StartBtn = Instance.new("TextButton")
StartBtn.Position = UDim2.fromOffset(16, 68)
StartBtn.Size = UDim2.new(1, -32, 0, 44)
StartBtn.BackgroundTransparency = 1
StartBtn.Text = "ACTIVATE"
StartBtn.Font = Enum.Font.GothamBlack
StartBtn.TextSize = 16
StartBtn.TextColor3 = WHITE
StartBtn.AutoButtonColor = false
StartBtn.Selectable = true
StartBtn.ZIndex = 5
StartBtn.Parent = Main
corner(StartBtn, 16)


StartBtn.MouseEnter:Connect(function()
        TweenService:Create(StartBg, TweenInfo.new(0.15), {BackgroundTransparency = 0}):Play()
        TweenService:Create(startStroke, TweenInfo.new(0.15), {Transparency = 0}):Play()
end)
StartBtn.MouseLeave:Connect(function()
        TweenService:Create(StartBg, TweenInfo.new(0.15), {BackgroundTransparency = 0.04}):Play()
        TweenService:Create(startStroke, TweenInfo.new(0.15), {Transparency = 0.08}):Play()
end)


-- HELPER: fila de opción estilo tarjeta ancha
local function makeOptionRow(y, title, height)
        local row = Instance.new("Frame")
        row.Size = UDim2.new(1, -32, 0, height or 46)
        row.Position = UDim2.fromOffset(16, y)
        row.BackgroundColor3 = CTRL_BG
        row.BackgroundTransparency = 0.12
        row.ZIndex = 3
        row.Parent = Main
        corner(row, 14)
        local st = stroke(row, ACCENT, 1.2, 0.3)


        local lbl = label(row, title, 14, 0, 84, height or 46, 11, DIM, Enum.Font.GothamBlack)
        return row, lbl, st
end


-- HELPER: fila numérica con − [valor] + alineada y centrada
local function makeNumericRow(y, title)
        local row = Instance.new("Frame")
        row.Size = UDim2.new(1, -32, 0, 42)
        row.Position = UDim2.fromOffset(16, y)
        row.BackgroundColor3 = CTRL_BG
        row.BackgroundTransparency = 0.12
        row.ZIndex = 3
        row.Parent = Main
        corner(row, 14)
        local st = stroke(row, ACCENT, 1.2, 0.3)


        local lbl = label(row, title, 14, 0, 84, 42, 11, DIM, Enum.Font.GothamBlack)


        local minus = smallBtn(row, "−", UDim2.fromOffset(92, 7), UDim2.fromOffset(30, 28), 9)
        minus.TextSize = 18
        local plus = smallBtn(row, "+", UDim2.new(1, -40, 0, 7), UDim2.fromOffset(30, 28), 9)
        plus.TextSize = 18


        -- Valor entre los dos botones, con márgenes simétricos
        local value = Instance.new("TextBox")
        value.Size = UDim2.new(1, -164, 0, 28)
        value.Position = UDim2.fromOffset(124, 7)
        value.BackgroundColor3 = NAVY
        value.BackgroundTransparency = 0.2
        value.Font = Enum.Font.GothamBlack
        value.TextSize = 13
        value.TextColor3 = HIGHLIGHT
        value.TextXAlignment = Enum.TextXAlignment.Center
        value.ClearTextOnFocus = false
        value.ZIndex = 5
        value.Parent = row
        corner(value, 9)
        stroke(value, ACCENT, 1, 0.35)


        return row, lbl, st, minus, plus, value
end


-- HELPER: blur/fade para valores en modo STREAM
local function applyStreamVisual(valueLabel, isBlurred)
        if isBlurred then
                valueLabel.TextTransparency = 1
                valueLabel.TextStrokeTransparency = 1
                if valueLabel:FindFirstChild("BlurOverlay") then
                        valueLabel.BlurOverlay.Visible = true
                else
                        local blur = Instance.new("Frame")
                        blur.Name = "BlurOverlay"
                        blur.Size = UDim2.new(1, 0, 1, 0)
                        blur.Position = UDim2.new(0, 0, 0, 0)
                        blur.BackgroundColor3 = Color3.fromRGB(165, 165, 165)
                        blur.BackgroundTransparency = 0.15
                        blur.BorderSizePixel = 0
                        blur.ZIndex = 7
                        blur.Parent = valueLabel
                        corner(blur, 8)


                        local fade = Instance.new("UIGradient")
                        fade.Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, Color3.fromRGB(90, 90, 90)),
                                ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
                                ColorSequenceKeypoint.new(1, Color3.fromRGB(90, 90, 90)),
                        })
                        fade.Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 0.15),
                                NumberSequenceKeypoint.new(0.5, 0.5),
                                NumberSequenceKeypoint.new(1, 0.15),
                        })
                        fade.Parent = blur


                        local textBlur = Instance.new("TextLabel")
                        textBlur.Name = "BlurText"
                        textBlur.Size = UDim2.new(1, 0, 1, 0)
                        textBlur.BackgroundTransparency = 1
                        textBlur.Text = "•••"
                        textBlur.Font = Enum.Font.GothamBlack
                        textBlur.TextSize = 13
                        textBlur.TextColor3 = Color3.fromRGB(240, 240, 240)
                        textBlur.TextTransparency = 0.25
                        textBlur.ZIndex = 8
                        textBlur.Parent = blur
                end
        else
                valueLabel.TextTransparency = 0
                local ov = valueLabel:FindFirstChild("BlurOverlay")
                if ov then ov.Visible = false end
        end
end


-- POWER ROW
local powerRow, powerLbl, _, powerMinus, powerPlus, powerInput = makeNumericRow(122, "POWER")
powerInput.Text = string.format("%.1f", Engine.power)


-- DELAY ROW
local delayRow, delayLbl, _, delayMinus, delayPlus, delayInput = makeNumericRow(172, "DELAY")
delayInput.Text = string.format("%.3f", Engine.delay)


-- GUI SIZE ROW
local guiSizeRow, guiSizeLbl, _, guiSizeMinus, guiSizePlus, guiSizeVal = makeNumericRow(222, "GUI SIZE")
guiSizeVal.Text = pct(guiScale)
guiSizeVal.TextEditable = false
guiSizeVal.ClearTextOnFocus = false


-- STREAM ROW (solo título, sin descripción)
local streamRow, streamLbl = makeOptionRow(272, "STREAM", 42)
local streamBtn = smallBtn(streamRow, "OFF", UDim2.new(1, -76, 0, 8), UDim2.fromOffset(64, 26), 9)
streamBtn.TextSize = 11
stroke(streamBtn, ACCENT, 1.2, 0.25)


-- KEYBIND ROW (solo título, sin descripción)
local kbRow, kbLbl = makeOptionRow(322, "KEYBIND", 42)
local kbLagBtn = smallBtn(kbRow, keyName(keybinds.keybind), UDim2.new(1, -82, 0, 8), UDim2.fromOffset(70, 26), 9)
kbLagBtn.TextSize = 12
stroke(kbLagBtn, ACCENT, 1.2, 0.25)


local optionRows = {
        powerRow, delayRow, guiSizeRow, streamRow, kbRow
}


local function updateKeybindButtons()
        kbLagBtn.Text = keyName(keybinds.keybind)
        kbLagBtn.BackgroundColor3 = CTRL_BG
end


local function startRebind(name, btn)
        rebinding = name
        btn.Text = "..."
        btn.BackgroundColor3 = ACCENT
end


local function cancelRebind()
        rebinding = nil
        updateKeybindButtons()
end


local function applyRebind(name, key)
        if name == "keybind" then keybinds.keybind = key end
        rebinding = nil
        updateKeybindButtons()
        saveConfig()
end


kbLagBtn.MouseButton1Click:Connect(function()
        if rebinding == "keybind" then cancelRebind() else startRebind("keybind", kbLagBtn) end
end)


-- STREAM LOGIC
local function refreshStreamVisuals()
        local blurred = Engine.streamMode
        applyStreamVisual(powerInput, blurred)
        applyStreamVisual(delayInput, blurred)
        applyStreamVisual(guiSizeVal, blurred)


        streamBtn.Text = blurred and "ON" or "OFF"
        streamBtn.BackgroundColor3 = blurred and ACCENT or CTRL_BG
        streamBtn.TextColor3 = blurred and NAVY or WHITE
end


streamBtn.MouseButton1Click:Connect(function()
        Engine.streamMode = not Engine.streamMode
        refreshStreamVisuals()
        saveConfig()
end)


-- GUI SIZE logic con animación
local function updateGuiSizeUI()
        guiSizeVal.Text = pct(guiScale)
        if Engine.streamMode then
                applyStreamVisual(guiSizeVal, true)
        end
end


local function applyGuiScaleAnim(newScale)
        guiScale = clampScale(newScale, GUI_MIN, GUI_MAX)
        updateGuiSizeUI()
        TweenService:Create(uiScale, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = guiScale}):Play()
        saveConfig()
end


guiSizeMinus.MouseButton1Click:Connect(function()
        applyGuiScaleAnim(guiScale - SCALE_STEP)
end)
guiSizePlus.MouseButton1Click:Connect(function()
        applyGuiScaleAnim(guiScale + SCALE_STEP)
end)


local function syncContent()
        local show = not isCollapsed
        for _, r in ipairs(optionRows) do
                r.Visible = show
        end
end


local function applyLayout(animate)
        local expanded = not isCollapsed
        local targetSize = expanded and UDim2.fromOffset(W, H) or UDim2.fromOffset(W, collapsedH)
        local targetRadius = expanded and 26 or 30
        local info = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        if animate then
                TweenService:Create(Main, info, {Size = targetSize}):Play()
                TweenService:Create(mainCorner, info, {CornerRadius = UDim.new(0, targetRadius)}):Play()
        else
                Main.Size = targetSize
                mainCorner.CornerRadius = UDim.new(0, targetRadius)
        end
        minBtn.Text = isCollapsed and "+" or "−"
end


local function paintActivate()
        if Engine.running then
                StartBtn.Text = "DEACTIVATE"
                startGradient.Color = startGradActive
                startStroke.Color = HIGHLIGHT
                mainStroke.Color = ACCENT_2
        else
                StartBtn.Text = "ACTIVATE"
                startGradient.Color = startGradIdle
                startStroke.Color = ACCENT
                mainStroke.Color = AVATAR_RING
        end
        StartBtn.TextColor3 = WHITE
end


local function powerToBytes(p)
        p = math.clamp(tonumber(p) or POWER_DEFAULT, POWER_MIN, POWER_MAX)
        return math.floor(p * POWER_SCALE)
end


local function buildBuffer(power)
        local n = powerToBytes(power)
        local ok, b = pcall(function() return buffer.create(n) end)
        if ok and b then return b end
        return string.rep("\0", n)
end


function Engine.buildCurrent()
        local key = tostring(Engine.power)
        if Engine.cache ~= nil and Engine.cacheKey == key then
                return Engine.cache
        end
        Engine.cache = buildBuffer(Engine.power)
        Engine.cacheKey = key
        return Engine.cache
end


function Engine.fireOnce()
        local ev = resolveEvent()
        if not ev then
                warn("[ELITE DNS] Event not found.")
                return false
        end
        local ok, err = pcall(function()
                ev:FireServer(Engine.buildCurrent())
        end)
        if not ok then
                warn("[ELITE DNS] Fire error: " .. tostring(err))
        end
        return ok
end


function Engine.start()
        if Engine.running then return end
        Engine.running = true
        paintActivate()
        Engine.thread = task.spawn(function()
                while Engine.running and ALIVE do
                        Engine.fireOnce()
                        task.wait(Engine.delay)
                end
        end)
end


function Engine.stop()
        if not Engine.running then return end
        Engine.running = false
        if Engine.thread then
                pcall(task.cancel, Engine.thread)
                Engine.thread = nil
        end
        paintActivate()
end


task.spawn(function()
        for _ = 1, 20 do
                if not ALIVE then return end
                if resolveEvent() then return end
                task.wait(0.5)
        end
end)


local function readPowerBox(box)
        local cleaned = box.Text:gsub("[^%d%.]", "")
        local n = tonumber(cleaned)
        n = math.clamp(n or Engine.power or POWER_DEFAULT, POWER_MIN, POWER_MAX)
        n = roundTo(n, 1)
        box.Text = string.format("%.1f", n)
        Engine.power = n
        saveConfig()
        return n
end


local function readDelayBox(box)
        local cleaned = box.Text:gsub("[^%d%.]", "")
        local n = tonumber(cleaned)
        n = math.clamp(n or Engine.delay or DELAY_DEFAULT, DELAY_MIN, DELAY_MAX)
        n = roundTo(n, 3)
        box.Text = string.format("%.3f", n)
        Engine.delay = n
        saveConfig()
        return n
end


powerInput.FocusLost:Connect(function() readPowerBox(powerInput) end)
delayInput.FocusLost:Connect(function() readDelayBox(delayInput) end)


powerMinus.MouseButton1Click:Connect(function()
        local n = roundTo(math.clamp(Engine.power - POWER_STEP, POWER_MIN, POWER_MAX), 1)
        Engine.power = n
        powerInput.Text = string.format("%.1f", n)
        saveConfig()
end)
powerPlus.MouseButton1Click:Connect(function()
        local n = roundTo(math.clamp(Engine.power + POWER_STEP, POWER_MIN, POWER_MAX), 1)
        Engine.power = n
        powerInput.Text = string.format("%.1f", n)
        saveConfig()
end)
delayMinus.MouseButton1Click:Connect(function()
        local n = roundTo(math.clamp(Engine.delay - DELAY_STEP, DELAY_MIN, DELAY_MAX), 3)
        Engine.delay = n
        delayInput.Text = string.format("%.3f", n)
        saveConfig()
end)
delayPlus.MouseButton1Click:Connect(function()
        local n = roundTo(math.clamp(Engine.delay + DELAY_STEP, DELAY_MIN, DELAY_MAX), 3)
        Engine.delay = n
        delayInput.Text = string.format("%.3f", n)
        saveConfig()
end)


function saveConfig()
        pcall(function()
                if writefile then
                        writefile(CONFIG_FILE, HttpService:JSONEncode({
                                Power = Engine.power,
                                Delay = Engine.delay,
                                MainPosition = {
                                        XScale = Main.Position.X.Scale,
                                        XOffset = Main.Position.X.Offset,
                                        YScale = Main.Position.Y.Scale,
                                        YOffset = Main.Position.Y.Offset
                                },
                                Collapsed = isCollapsed,
                                Locked = uiLocked,
                                GuiSize = guiScale,
                                KeybindKey = keybinds.keybind.Name,
                                StreamMode = Engine.streamMode,
                        }))
                end
        end)
end


local function loadConfig()
        if not (readfile and isfile and isfile(CONFIG_FILE)) then return end
        local ok, saved = pcall(function() return HttpService:JSONDecode(readfile(CONFIG_FILE)) end)
        if not (ok and type(saved) == "table") then return end
        if type(saved.MainPosition) == "table" then
                local p = saved.MainPosition
                Main.Position = UDim2.new(p.XScale or 0.5, p.XOffset or -W / 2, p.YScale or 0.5, p.YOffset or -H / 2)
        end
        if type(saved.Power) == "number" then
                Engine.power = roundTo(math.clamp(saved.Power, POWER_MIN, POWER_MAX), 1)
        end
        if type(saved.Delay) == "number" then
                Engine.delay = roundTo(math.clamp(saved.Delay, DELAY_MIN, DELAY_MAX), 3)
        end
        if type(saved.Locked) == "boolean" then
                uiLocked = saved.Locked
        end
        if type(saved.GuiSize) == "number" then
                guiScale = clampScale(saved.GuiSize, GUI_MIN, GUI_MAX)
        end
        if type(saved.KeybindKey) == "string" then
                local k = Enum.KeyCode[saved.KeybindKey]
                if k then keybinds.keybind = k end
        end
        if type(saved.Collapsed) == "boolean" then
                isCollapsed = saved.Collapsed
        end
        if type(saved.StreamMode) == "boolean" then
                Engine.streamMode = saved.StreamMode
        end
end


StartBtn.MouseButton1Click:Connect(function()
        if Engine.running then Engine.stop() else Engine.start() end
end)


lockBtn.MouseButton1Click:Connect(function()
        uiLocked = not uiLocked
        updateLockBtn()
        saveConfig()
end)


minBtn.MouseButton1Click:Connect(function()
        isCollapsed = not isCollapsed
        syncContent()
        applyLayout(true)
        saveConfig()
end)


UIS.InputBegan:Connect(function(input, gpe)
        if not ALIVE then return end
        if rebinding then
                local isKey = input.UserInputType == Enum.UserInputType.Keyboard
                local isPad = input.UserInputType.Name:sub(1, 7) == "Gamepad"
                if isKey then
                        if UIS:GetFocusedTextBox() then return end
                        if input.KeyCode == Enum.KeyCode.Escape then
                                cancelRebind()
                        elseif input.KeyCode ~= Enum.KeyCode.Unknown then
                                applyRebind(rebinding, input.KeyCode)
                        end
                elseif isPad and rebinding == "keybind" and input.KeyCode ~= Enum.KeyCode.Unknown and not input.KeyCode.Name:find("Thumbstick") then
                        if input.KeyCode == Enum.KeyCode.ButtonB then
                                cancelRebind()
                        else
                                applyRebind(rebinding, input.KeyCode)
                        end
                end
                return
        end


        if UIS:GetFocusedTextBox() then return end


        if input.KeyCode == keybinds.keybind then
                if Engine.running then Engine.stop() else Engine.start() end
        end
end)


local function makeDrag(handle, target)
        local dragging, dragStart, startPos
        handle.InputBegan:Connect(function(input)
                if uiLocked then return end
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        dragging = true
                        dragStart = input.Position
                        startPos = target.Position
                end
        end)
        UIS.InputChanged:Connect(function(input)
                if not dragging then return end
                if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                        local d = input.Position - dragStart
                        target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
                end
        end)
        UIS.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        if dragging then
                                dragging = false
                                saveConfig()
                        end
                end
        end)
end
makeDrag(header, Main)


gui.Destroying:Connect(function()
        saveConfig()
        ALIVE = false
        Engine.stop()
end)


ENV.ELITEDNSStop = function()
        ALIVE = false
        Engine.stop()
        pcall(function() gui:Destroy() end)
end


loadConfig()
powerInput.Text = string.format("%.1f", Engine.power)
delayInput.Text = string.format("%.3f", Engine.delay)
updateLockBtn()
updateKeybindButtons()
updateGuiSizeUI()
refreshStreamVisuals()
paintActivate()
syncContent()
applyLayout(false)


_G.__EliteDNS = Engine


print("ELITE DNS — DNS Engine | Monochrome UI")