-- PACKET LAGGER  |  panel negro brillante con título graffiti azul oscuro
-- Interfaz + lógica de packet lagging integrada.
-- PacketLaggerUI.onToggle(active) y PacketLaggerUI.onPower(value) siguen disponibles para hooks externos.

local Players      = game:GetService("Players")
local UIS          = game:GetService("UserInputService")
local TS           = game:GetService("TweenService")
local RS           = game:GetService("ReplicatedStorage")

local LP = Players.LocalPlayer

local state = {active = false, power = 10000, key = Enum.KeyCode.M, expanded = false, binding = false, locked = false}
local PacketLaggerUI = {state = state, onToggle = function(active) end, onPower = function(value) end}

-- ===== colores =====
local BLUE = Color3.fromRGB(14, 38, 150)
local BLUE_GLOW = Color3.fromRGB(40, 90, 230)
local WHITE = Color3.fromRGB(255, 255, 255)
local DIM = Color3.fromRGB(170, 175, 185)

-- ===== ScreenGui =====
local gui = Instance.new("ScreenGui")
gui.Name = "PacketLaggerUI"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
local okParent = pcall(function()
    gui.Parent = (gethui and gethui()) or game:GetService("CoreGui")
end)
if not okParent or not gui.Parent then
    gui.Parent = LP:WaitForChild("PlayerGui")
end

-- ===== helpers =====
local function blackGloss(obj)
    obj.BackgroundColor3 = WHITE
    local g = Instance.new("UIGradient")
    g.Rotation = 90
    g.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(52, 52, 60)),
        ColorSequenceKeypoint.new(0.45, Color3.fromRGB(8, 8, 10)),
        ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 0, 0)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(24, 24, 30)),
    })
    g.Parent = obj
end

local function blackSolid(obj)
    obj.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
    obj.BackgroundTransparency = 0
end

local function corner(obj, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r)
    c.Parent = obj
    return c
end

local function stroke(obj, color, thick, transp)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thick
    s.Transparency = transp or 0
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    s.Parent = obj
    return s
end

local function label(parent, text, size, pos, sz, font, color, align)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextSize = size
    l.Position = pos
    l.Size = sz
    l.Font = font or Enum.Font.GothamBlack
    l.TextColor3 = color or WHITE
    l.TextXAlignment = align or Enum.TextXAlignment.Left
    l.Parent = parent
    return l
end

local function button(parent, text, size, pos, sz)
    local b = Instance.new("TextButton")
    b.AutoButtonColor = false
    b.BorderSizePixel = 0
    b.Text = text
    b.TextSize = size
    b.Font = Enum.Font.GothamBlack
    b.TextColor3 = WHITE
    b.Position = pos
    b.Size = sz
    b.TextTransparency = 0
    blackSolid(b)
    corner(b, 12)
    stroke(b, Color3.fromRGB(110, 116, 130), 1.5, 0.2)
    b.Parent = parent
    return b
end

-- ============ LÓGICA PACKET LAGGER (portada del script 1) ============
local lagging = false
local lagThread = nil
local intensity = state.power

-- Buscar el RemoteEvent: RS.Packages.Net -> kids[6]
local Event
do
    local ok, net = pcall(function()
        local pkgs = RS:WaitForChild("Packages", 5)
        return pkgs and pkgs:WaitForChild("Net", 5)
    end)
    if ok and net then
        local kids = net:GetChildren()
        Event = kids[6]
    end
    if not Event then
        warn("[PacketLaggerUI] RemoteEvent no encontrado (Packages.Net kids[6] es nil)")
    end
end

local function clampIntensity(v)
    v = tonumber(v)
    if not v then return intensity end
    return math.clamp(math.floor(v), 1, 100000)
end

local function startLagging()
    if lagging then return end
    if not Event then
        warn("[PacketLaggerUI] No se puede iniciar: Event nil")
        return
    end
    lagging = true
    local payload = table.create(intensity, function() end)

    lagThread = task.spawn(function()
        while lagging do
            for _ = 1, 3 do
                pcall(function() Event:FireServer(payload) end)
            end
            task.wait(0.01)
        end
    end)
end

local function stopLagging()
    if not lagging then return end
    lagging = false
    if lagThread then
        pcall(task.cancel, lagThread)
        lagThread = nil
    end
end

-- ===== panel principal =====
local SCALE = 0.7
local W, H_COLLAPSED, H_EXPANDED = 300, 114, 246
local root = Instance.new("Frame")
root.Name = "Panel"
root.Size = UDim2.fromOffset(W, H_COLLAPSED)
root.Position = UDim2.new(0.5, -W * SCALE / 2, 0.5, -H_COLLAPSED * SCALE / 2)
root.BorderSizePixel = 0
root.Active = true
root.ClipsDescendants = true
blackGloss(root)
corner(root, 20)
stroke(root, Color3.fromRGB(205, 212, 226), 2.5, 0.05)
local uiScale = Instance.new("UIScale")
uiScale.Scale = SCALE
uiScale.Parent = root
root.Parent = gui

local gloss = Instance.new("Frame")
gloss.Position = UDim2.fromOffset(8, 4)
gloss.Size = UDim2.new(1, -16, 0, 26)
gloss.BorderSizePixel = 0
gloss.BackgroundColor3 = WHITE
corner(gloss, 16)
local gg = Instance.new("UIGradient")
gg.Rotation = 90
gg.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.82), NumberSequenceKeypoint.new(1, 1)})
gg.Parent = gloss
gloss.Parent = root

local title = label(root, "ALASKA PACKET LAGGER", 24, UDim2.fromOffset(16, 6), UDim2.fromOffset(260, 44),
    Enum.Font.PermanentMarker, BLUE)
title.Rotation = -3
local ts = Instance.new("UIStroke")
ts.Color = Color3.fromRGB(230, 236, 255)
ts.Thickness = 2
ts.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
ts.Parent = title

local toggleSize = button(root, "+", 26, UDim2.new(1, -14, 0, 12), UDim2.fromOffset(36, 36))
toggleSize.AnchorPoint = Vector2.new(1, 0)

local lockButton = button(root, "🔓", 20, UDim2.new(1, -58, 0, 12), UDim2.fromOffset(36, 36))
lockButton.AnchorPoint = Vector2.new(1, 0)

local divider = Instance.new("Frame")
divider.Position = UDim2.fromOffset(14, 56)
divider.Size = UDim2.new(1, -28, 0, 2)
divider.BorderSizePixel = 0
divider.BackgroundColor3 = Color3.fromRGB(110, 116, 130)
divider.BackgroundTransparency = 0.4
divider.Visible = false
divider.Parent = root

local pwrRow = Instance.new("Frame")
pwrRow.Position = UDim2.fromOffset(12, 66)
pwrRow.Size = UDim2.new(1, -24, 0, 52)
pwrRow.BorderSizePixel = 0
blackGloss(pwrRow)
corner(pwrRow, 14)
stroke(pwrRow, Color3.fromRGB(110, 116, 130), 1.5, 0.3)
pwrRow.Visible = false
pwrRow.Parent = root

label(pwrRow, "PWR", 18, UDim2.fromOffset(12, 0), UDim2.fromOffset(50, 52))
local minus = button(pwrRow, "−", 22, UDim2.fromOffset(66, 8), UDim2.fromOffset(36, 36))
local plus = button(pwrRow, "+", 22, UDim2.new(1, -46, 0, 8), UDim2.fromOffset(36, 36))

local valueBox = Instance.new("TextBox")
valueBox.Position = UDim2.fromOffset(108, 8)
valueBox.Size = UDim2.new(1, -162, 0, 36)
valueBox.BorderSizePixel = 0
valueBox.ClearTextOnFocus = false
valueBox.Font = Enum.Font.Code
valueBox.TextSize = 18
valueBox.TextColor3 = WHITE
valueBox.Text = tostring(state.power)
valueBox.TextTransparency = 0
blackSolid(valueBox)
corner(valueBox, 10)
stroke(valueBox, Color3.fromRGB(110, 116, 130), 1.5, 0.3)
valueBox.Parent = pwrRow

local keyRow = Instance.new("Frame")
keyRow.Position = UDim2.fromOffset(12, 124)
keyRow.Size = UDim2.new(1, -24, 0, 42)
keyRow.BorderSizePixel = 0
blackGloss(keyRow)
corner(keyRow, 14)
stroke(keyRow, Color3.fromRGB(110, 116, 130), 1.5, 0.3)
keyRow.Visible = false
keyRow.Parent = root

label(keyRow, "Keybind", 16, UDim2.fromOffset(12, 0), UDim2.fromOffset(100, 42))
local keyBtn = button(keyRow, "[" .. state.key.Name .. "]", 16, UDim2.new(1, -92, 0, 5), UDim2.fromOffset(80, 32))

local main = Instance.new("TextButton")
main.AutoButtonColor = false
main.BorderSizePixel = 0
main.Font = Enum.Font.GothamBlack
main.TextSize = 20
main.TextColor3 = WHITE
main.Text = "INACTIVE"
main.Position = UDim2.fromOffset(12, 58)
main.Size = UDim2.new(1, -24, 0, 44)
main.TextTransparency = 0
blackSolid(main)
corner(main, 14)
local mainStroke = stroke(main, Color3.fromRGB(110, 116, 130), 2, 0.2)
main.Parent = root

-- ===== lógica de la interfaz =====
local function refreshMain()
    main.Text = state.active and "ACTIVE" or "INACTIVE"
    mainStroke.Color = state.active and BLUE_GLOW or Color3.fromRGB(110, 116, 130)
    mainStroke.Thickness = state.active and 3 or 2
    main.TextColor3 = state.active and Color3.fromRGB(190, 210, 255) or WHITE
end

-- NUEVO: setActive ahora también arranca/para el lagger
local function setActive(v)
    state.active = v
    refreshMain()
    if v then
        startLagging()
    else
        stopLagging()
    end
    pcall(PacketLaggerUI.onToggle, v)
end

-- NUEVO: setPower actualiza la intensidad usada por el payload
local function setPower(v)
    v = math.clamp(math.floor(tonumber(v) or state.power), 0, 100000)
    state.power = v
    intensity = v
    valueBox.Text = tostring(v)
    pcall(PacketLaggerUI.onPower, v)
end

local function setExpanded(v)
    state.expanded = v
    toggleSize.Text = v and "−" or "+"
    divider.Visible = v
    pwrRow.Visible = v
    keyRow.Visible = v
    local h = v and H_EXPANDED or H_COLLAPSED
    TS:Create(root, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {Size = UDim2.fromOffset(W, h)}):Play()
    TS:Create(main, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
        Position = UDim2.fromOffset(12, v and 176 or 58),
        Size = UDim2.new(1, -24, 0, v and 58 or 44),
    }):Play()
end

main.Activated:Connect(function() setActive(not state.active) end)
toggleSize.Activated:Connect(function() setExpanded(not state.expanded) end)
lockButton.Activated:Connect(function()
    state.locked = not state.locked
    lockButton.Text = state.locked and "🔒" or "🔓"
    lockButton.TextColor3 = state.locked and Color3.fromRGB(190, 210, 255) or WHITE
end)
minus.Activated:Connect(function() setPower(state.power - 1000) end)
plus.Activated:Connect(function() setPower(state.power + 1000) end)
valueBox.FocusLost:Connect(function() setPower(valueBox.Text) end)

keyBtn.Activated:Connect(function()
    state.binding = true
    keyBtn.Text = "..."
end)

UIS.InputBegan:Connect(function(input, processed)
    if state.binding and input.UserInputType == Enum.UserInputType.Keyboard then
        if input.KeyCode ~= Enum.KeyCode.Escape then state.key = input.KeyCode end
        state.binding = false
        keyBtn.Text = "[" .. state.key.Name .. "]"
        return
    end
    if not processed and input.KeyCode == state.key then
        setActive(not state.active)
    end
end)

-- arrastrar el panel (mouse y táctil)
do
    local dragging, dragStart, startPos
    root.InputBegan:Connect(function(i)
        if not state.locked and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
            dragging, dragStart, startPos = true, i.Position, root.Position
            i.Changed:Connect(function()
                if i.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            local d = i.Position - dragStart
            root.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end)
end

refreshMain()
return PacketLaggerUI