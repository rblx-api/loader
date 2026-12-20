-- NINE PACKET LAGGER
-- Mejorado: Logo grande, POWER arriba de START, botón START pro, más animaciones y curvas

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local GuiService = game:GetService("GuiService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

-- ============ CONFIG ============
local CONFIG_FILE = "nine_packet_config.json"
local config = {
    Intensity = 8000,
    Keybind = "V",
    CFrameStuds = 6,
    CFrameDelay = 0.08,
    CFrameEnabled = true,
    MainLocked = false,
    MainX = nil,
    MainY = nil,
    Minimized = false,
    GuiScale = 0.95,
}

local savePending = false
local function saveConfig()
    if savePending then return end
    savePending = true
    task.defer(function()
        savePending = false
        if writefile then
            pcall(function()
                writefile(CONFIG_FILE, HttpService:JSONEncode(config))
            end)
        end
    end)
end

local function loadConfig()
    if isfile and isfile(CONFIG_FILE) then
        local ok, data = pcall(function()
            return HttpService:JSONDecode(readfile(CONFIG_FILE))
        end)
        if ok and type(data) == "table" then
            for k, v in pairs(data) do
                if config[k] ~= nil and type(v) == type(config[k]) then
                    config[k] = v
                end
            end
        end
    end
end
loadConfig()

-- ============ STATE ============
local lagging = false
local lagThread = nil
local cframeConn = nil
local lastWalkTime = 0

-- ============ PACKET EVENT ============
local Event
do
    local ok, net = pcall(function()
        local pkgs = ReplicatedStorage:WaitForChild("Packages", 5)
        return pkgs and pkgs:WaitForChild("Net", 5)
    end)
    if ok and net then
        local kids = net:GetChildren()
        Event = kids[806]
        if not Event then
            for _, k in ipairs(kids) do
                if k:IsA("RemoteEvent") then
                    Event = k
                    break
                end
            end
        end
    end
end

-- ============ COLORS ============
local C = {
    bg      = Color3.fromRGB(10, 10, 16),
    panel   = Color3.fromRGB(20, 20, 30),
    edge    = Color3.fromRGB(38, 38, 55),
    input   = Color3.fromRGB(28, 28, 42),
    accent  = Color3.fromRGB(70, 145, 255),
    accent2 = Color3.fromRGB(130, 185, 255),
    white   = Color3.fromRGB(245, 245, 252),
    gray    = Color3.fromRGB(155, 160, 175),
    dim     = Color3.fromRGB(85, 90, 110),
    green   = Color3.fromRGB(70, 235, 140),
    greenD  = Color3.fromRGB(40, 180, 100),
    black   = Color3.fromRGB(6, 6, 10),
}

local function tween(obj, t, props, style, dir)
    style = style or Enum.EasingStyle.Quad
    dir = dir or Enum.EasingDirection.Out
    TweenService:Create(obj, TweenInfo.new(t, style, dir), props):Play()
end

local function bounce(obj, scale)
    local s = obj:FindFirstChildOfClass("UIScale") or Instance.new("UIScale", obj)
    s.Scale = 1
    tween(s, 0.1, {Scale = scale or 0.9}, Enum.EasingStyle.Back)
    task.delay(0.1, function()
        tween(s, 0.22, {Scale = 1}, Enum.EasingStyle.Elastic)
    end)
end

-- ============ GUI SIZE ============
local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
local GUI_W  = isMobile and 220 or 255
local GUI_H  = isMobile and 420 or 445
local MINI_H = 82

-- Cleanup
do
    local old = CoreGui:FindFirstChild("NINE PACKET LAGGER")
    if old then old:Destroy() end
    local pg = LocalPlayer:FindFirstChild("PlayerGui")
    local old2 = pg and pg:FindFirstChild("NINE PACKET LAGGER")
    if old2 then old2:Destroy() end
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "NINE PACKET LAGGER"
if not pcall(function() screenGui.Parent = CoreGui end) then
    screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end
screenGui.ResetOnSpawn = false
screenGui.DisplayOrder = 15
screenGui.IgnoreGuiInset = true
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- ============ MAIN FRAME ============
local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(GUI_W, config.Minimized and MINI_H or GUI_H)
if config.MainX and config.MainY then
    main.Position = UDim2.fromOffset(config.MainX, config.MainY)
else
    main.Position = UDim2.new(0.5, -GUI_W/2, 0.5, -(config.Minimized and MINI_H or GUI_H)/2)
end
main.BackgroundColor3 = C.bg
main.BackgroundTransparency = 0.04
main.BorderSizePixel = 0
main.Active = true
main.ClipsDescendants = true
main.Parent = screenGui

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 18)

local mainStroke = Instance.new("UIStroke", main)
mainStroke.Color = C.accent
mainStroke.Thickness = 1.8
mainStroke.Transparency = 0.5

local uiScale = Instance.new("UIScale", main)
uiScale.Scale = config.GuiScale

-- Sombra
local shadow = Instance.new("ImageLabel")
shadow.Name = "Shadow"
shadow.BackgroundTransparency = 1
shadow.Image = "rbxassetid://1316045217"
shadow.ImageColor3 = Color3.new(0,0,0)
shadow.ImageTransparency = 0.6
shadow.ScaleType = Enum.ScaleType.Slice
shadow.SliceCenter = Rect.new(10,10,118,118)
shadow.Size = UDim2.new(1, 32, 1, 32)
shadow.Position = UDim2.fromOffset(-16, -12)
shadow.ZIndex = 0
shadow.Parent = main

-- ============ HEADER (Logo + Título GRANDE) ============
local header = Instance.new("Frame")
header.BackgroundTransparency = 1
header.Size = UDim2.new(1, 0, 0, 92)
header.Position = UDim2.fromOffset(0, 2)
header.ZIndex = 5
header.Parent = main

-- Logo más grande
local logo = Instance.new("ImageLabel")
logo.Name = "Logo"
logo.BackgroundTransparency = 1
logo.Size = UDim2.fromOffset(52, 52)
logo.Position = UDim2.new(0.5, -26, 0, 4)
logo.Image = "rbxassetid://102707612331004"
logo.ScaleType = Enum.ScaleType.Fit
logo.ZIndex = 6
logo.Parent = header

local logoScale = Instance.new("UIScale", logo)
logoScale.Scale = 0.7
tween(logoScale, 0.6, {Scale = 1}, Enum.EasingStyle.Back)

-- Título más grande
local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.new(0, 0, 0, 56)
title.Size = UDim2.new(1, 0, 0, 24)
title.Font = Enum.Font.GothamBlack
title.Text = "PACKET LAGGER"
title.TextColor3 = C.white
title.TextSize = isMobile and 15 or 16
title.TextXAlignment = Enum.TextXAlignment.Center
title.ZIndex = 6
title.Parent = header

-- Sombra del título
local titleShadow = title:Clone()
titleShadow.TextColor3 = Color3.fromRGB(0, 0, 0)
titleShadow.TextTransparency = 0.65
titleShadow.Position = title.Position + UDim2.fromOffset(1.5, 1.5)
titleShadow.ZIndex = 5
titleShadow.Parent = header

-- Subtítulo
local sub = Instance.new("TextLabel")
sub.BackgroundTransparency = 1
sub.Position = UDim2.new(0, 0, 0, 76)
sub.Size = UDim2.new(1, 0, 0, 13)
sub.Font = Enum.Font.Gotham
sub.Text = "by nine"
sub.TextColor3 = C.accent2
sub.TextSize = 11
sub.TextTransparency = 0.2
sub.TextXAlignment = Enum.TextXAlignment.Center
sub.ZIndex = 6
sub.Parent = header

-- ============ HEADER BUTTONS ============
local function makeHeaderBtn(text, xOffset)
    local b = Instance.new("TextButton")
    b.AnchorPoint = Vector2.new(1, 0)
    b.Position = UDim2.new(1, xOffset, 0, 8)
    b.Size = UDim2.fromOffset(28, 24)
    b.BackgroundColor3 = C.edge
    b.BackgroundTransparency = 0.2
    b.Text = text
    b.TextColor3 = C.gray
    b.TextSize = 13
    b.Font = Enum.Font.GothamBold
    b.AutoButtonColor = false
    b.ZIndex = 8
    b.Parent = header
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    local st = Instance.new("UIStroke", b)
    st.Color = C.dim
    st.Thickness = 1
    st.Transparency = 0.45
    return b, st
end

local minBtn = makeHeaderBtn("-", -8)
local lockBtn, lockSt = makeHeaderBtn("🔓", -42)

local function paintLock()
    if config.MainLocked then
        lockBtn.Text = "🔒"
        lockBtn.TextColor3 = C.white
        lockBtn.BackgroundColor3 = C.accent
        lockBtn.BackgroundTransparency = 0
        lockSt.Color = C.accent
        lockSt.Transparency = 0.1
    else
        lockBtn.Text = "🔓"
        lockBtn.TextColor3 = C.gray
        lockBtn.BackgroundColor3 = C.edge
        lockBtn.BackgroundTransparency = 0.2
        lockSt.Color = C.dim
        lockSt.Transparency = 0.45
    end
end
paintLock()

lockBtn.MouseButton1Click:Connect(function()
    bounce(lockBtn, 0.85)
    config.MainLocked = not config.MainLocked
    paintLock()
    saveConfig()
end)

-- ============ CONTENT ============
local content = Instance.new("Frame")
content.BackgroundTransparency = 1
content.Position = UDim2.new(0, 0, 0, 96)
content.Size = UDim2.new(1, 0, 1, -96)
content.ClipsDescendants = true
content.ZIndex = 2
content.Parent = main

-- Mini bar
local miniBar = Instance.new("Frame")
miniBar.BackgroundTransparency = 1
miniBar.Position = UDim2.new(0, 12, 0, 6)
miniBar.Size = UDim2.new(1, -24, 0, 36)
miniBar.Visible = config.Minimized
miniBar.ZIndex = 4
miniBar.Parent = content

local miniStartBtn = Instance.new("TextButton")
miniStartBtn.Size = UDim2.new(1, 0, 1, 0)
miniStartBtn.BackgroundColor3 = C.accent
miniStartBtn.Text = "START"
miniStartBtn.TextColor3 = C.white
miniStartBtn.TextSize = 14
miniStartBtn.Font = Enum.Font.GothamBlack
miniStartBtn.AutoButtonColor = false
miniStartBtn.ZIndex = 5
miniStartBtn.Parent = miniBar
Instance.new("UICorner", miniStartBtn).CornerRadius = UDim.new(0, 10)

local miniStroke = Instance.new("UIStroke", miniStartBtn)
miniStroke.Color = Color3.fromRGB(100, 170, 255)
miniStroke.Thickness = 1.4
miniStroke.Transparency = 0.35

-- Expanded
local expanded = Instance.new("ScrollingFrame")
expanded.BackgroundTransparency = 1
expanded.Size = UDim2.new(1, 0, 1, 0)
expanded.Visible = not config.Minimized
expanded.ZIndex = 2
expanded.Parent = content
expanded.ScrollBarThickness = 3
expanded.ScrollBarImageColor3 = C.accent
expanded.CanvasSize = UDim2.new(0, 0, 0, 340)
expanded.ScrollingDirection = Enum.ScrollingDirection.Y
expanded.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable

local function makeCard(y, h)
    local f = Instance.new("Frame")
    f.Position = UDim2.new(0, 12, 0, y)
    f.Size = UDim2.new(1, -24, 0, h)
    f.BackgroundColor3 = C.panel
    f.BackgroundTransparency = 0.2
    f.BorderSizePixel = 0
    f.ZIndex = 3
    f.Parent = expanded
    Instance.new("UICorner", f).CornerRadius = UDim.new(0, 14)
    local st = Instance.new("UIStroke", f)
    st.Color = C.edge
    st.Thickness = 1.1
    st.Transparency = 0.4
    return f
end

local function makeLabel(parent, text, x, y, w, h, size)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Position = UDim2.new(0, x, 0, y)
    l.Size = UDim2.new(0, w, 0, h)
    l.Font = Enum.Font.GothamBold
    l.Text = text
    l.TextColor3 = C.gray
    l.TextSize = size or 10
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.ZIndex = 5
    l.Parent = parent
    return l
end

local function makeInput(parent, text, x, y, w, h)
    local b = Instance.new("TextBox")
    b.Position = UDim2.new(0, x, 0, y)
    b.Size = UDim2.new(0, w, 0, h)
    b.BackgroundColor3 = C.input
    b.BackgroundTransparency = 0.1
    b.BorderSizePixel = 0
    b.Text = text
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.TextColor3 = C.white
    b.ClearTextOnFocus = false
    b.ZIndex = 6
    b.Parent = parent
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 9)
    local s = Instance.new("UIStroke", b)
    s.Color = C.accent
    s.Thickness = 1.1
    s.Transparency = 0.5
    return b, s
end

-- ========================
-- POWER (arriba de START)
-- ========================
local powerCard = makeCard(6, 58)
makeLabel(powerCard, "POWER", 14, 7, 80, 12, 11)

local powerBox = makeInput(powerCard, tostring(config.Intensity), 14, 24, GUI_W - 100, 26)
powerBox.TextColor3 = C.accent2
powerBox.TextSize = 14

local function makeStep(parent, txt, xOff)
    local b = Instance.new("TextButton")
    b.AnchorPoint = Vector2.new(1, 0)
    b.Position = UDim2.new(1, xOff, 0, 24)
    b.Size = UDim2.fromOffset(28, 26)
    b.BackgroundColor3 = C.input
    b.Text = txt
    b.TextColor3 = C.white
    b.TextSize = 16
    b.Font = Enum.Font.GothamBlack
    b.AutoButtonColor = false
    b.ZIndex = 6
    b.Parent = parent
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    local s = Instance.new("UIStroke", b)
    s.Color = C.accent
    s.Thickness = 1.1
    s.Transparency = 0.45
    return b
end

local minusBtn = makeStep(powerCard, "−", -62)
local plusBtn  = makeStep(powerCard, "+", -30)

-- ========================
-- START BUTTON (fuera, grande y pro)
-- ========================
local startBtn = Instance.new("TextButton")
startBtn.Position = UDim2.new(0, 12, 0, 72)
startBtn.Size = UDim2.new(1, -24, 0, 42)
startBtn.BackgroundColor3 = C.accent
startBtn.Text = "START"
startBtn.TextColor3 = C.white
startBtn.TextSize = 16
startBtn.Font = Enum.Font.GothamBlack
startBtn.AutoButtonColor = false
startBtn.ZIndex = 5
startBtn.Parent = expanded
Instance.new("UICorner", startBtn).CornerRadius = UDim.new(0, 12)

local startStroke = Instance.new("UIStroke", startBtn)
startStroke.Color = Color3.fromRGB(110, 180, 255)
startStroke.Thickness = 1.6
startStroke.Transparency = 0.3

-- Glow sutil debajo del START
local startGlow = Instance.new("Frame")
startGlow.Size = UDim2.new(1, 0, 0, 6)
startGlow.Position = UDim2.new(0, 0, 1, -3)
startGlow.BackgroundColor3 = C.accent
startGlow.BackgroundTransparency = 0.7
startGlow.BorderSizePixel = 0
startGlow.ZIndex = 4
startGlow.Parent = startBtn
Instance.new("UICorner", startGlow).CornerRadius = UDim.new(0, 4)

-- ========================
-- KEYBIND
-- ========================
local keyRow = makeCard(126, 34)
makeLabel(keyRow, "KEYBIND", 14, 10, 80, 12, 11)

local keyBtn = Instance.new("TextButton")
keyBtn.AnchorPoint = Vector2.new(1, 0.5)
keyBtn.Position = UDim2.new(1, -12, 0.5, 0)
keyBtn.Size = UDim2.fromOffset(62, 22)
keyBtn.BackgroundColor3 = C.input
keyBtn.Text = config.Keybind
keyBtn.TextColor3 = C.white
keyBtn.TextSize = 13
keyBtn.Font = Enum.Font.GothamBold
keyBtn.AutoButtonColor = false
keyBtn.ZIndex = 5
keyBtn.Parent = keyRow
Instance.new("UICorner", keyBtn).CornerRadius = UDim.new(0, 8)
local keyStroke = Instance.new("UIStroke", keyBtn)
keyStroke.Color = C.accent
keyStroke.Thickness = 1.1
keyStroke.Transparency = 0.45

local listening = false
local listenConn = nil
keyBtn.MouseButton1Click:Connect(function()
    if listening then
        if listenConn then listenConn:Disconnect() end
        listening = false
        keyBtn.Text = config.Keybind
        keyBtn.TextColor3 = C.white
        return
    end
    listening = true
    keyBtn.Text = "..."
    keyBtn.TextColor3 = C.accent2
    listenConn = UserInputService.InputBegan:Connect(function(input)
        if not listening then return end
        if input.UserInputType == Enum.UserInputType.Keyboard then
            if input.KeyCode ~= Enum.KeyCode.Escape then
                config.Keybind = input.KeyCode.Name
                saveConfig()
            end
            listening = false
            keyBtn.Text = config.Keybind
            keyBtn.TextColor3 = C.white
            if listenConn then listenConn:Disconnect() end
        end
    end)
end)

-- ========================
-- CFRAME WALK
-- ========================
local walkCard = makeCard(170, 72)
makeLabel(walkCard, "CFRAME WALK", 14, 7, 120, 12, 11)

makeLabel(walkCard, "studs", 14, 26, 40, 16)
local studsBox = makeInput(walkCard, tostring(config.CFrameStuds), 54, 24, 52, 22)
studsBox.TextSize = 12

local walkToggle = Instance.new("TextButton")
walkToggle.AnchorPoint = Vector2.new(1, 0)
walkToggle.Position = UDim2.new(1, -12, 0, 22)
walkToggle.Size = UDim2.fromOffset(68, 24)
walkToggle.BackgroundColor3 = C.input
walkToggle.Text = "WALK"
walkToggle.TextColor3 = C.gray
walkToggle.TextSize = 11
walkToggle.Font = Enum.Font.GothamBold
walkToggle.AutoButtonColor = false
walkToggle.ZIndex = 5
walkToggle.Parent = walkCard
Instance.new("UICorner", walkToggle).CornerRadius = UDim.new(0, 8)
local walkStroke = Instance.new("UIStroke", walkToggle)
walkStroke.Color = C.accent
walkStroke.Thickness = 1.1
walkStroke.Transparency = 0.45

makeLabel(walkCard, "delay", 14, 50, 40, 16)
local delayBox = makeInput(walkCard, tostring(config.CFrameDelay), 54, 48, 52, 22)
delayBox.TextSize = 12

-- ============ LOGIC ============
local function clampIntensity(v)
    v = tonumber(v)
    if not v then return config.Intensity end
    return math.clamp(math.floor(v), 1, 1000000)
end

local function setIntensity(v)
    config.Intensity = clampIntensity(v)
    powerBox.Text = tostring(config.Intensity)
end

minusBtn.MouseButton1Click:Connect(function()
    bounce(minusBtn)
    setIntensity(config.Intensity - 1000)
    saveConfig()
end)
plusBtn.MouseButton1Click:Connect(function()
    bounce(plusBtn)
    setIntensity(config.Intensity + 1000)
    saveConfig()
end)
powerBox.FocusLost:Connect(function()
    setIntensity(powerBox.Text)
    saveConfig()
end)

studsBox.FocusLost:Connect(function()
    local v = tonumber(studsBox.Text) or config.CFrameStuds
    config.CFrameStuds = math.max(1, v)
    studsBox.Text = tostring(config.CFrameStuds)
    saveConfig()
end)
delayBox.FocusLost:Connect(function()
    local v = tonumber(delayBox.Text) or config.CFrameDelay
    config.CFrameDelay = math.max(0, v)
    delayBox.Text = tostring(config.CFrameDelay)
    saveConfig()
end)

-- CFrame Walk
local function startCFrameWalk()
    if cframeConn then return end
    cframeConn = RunService.RenderStepped:Connect(function()
        local char = LocalPlayer.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hum or not hrp then return end
        local mv = hum.MoveDirection
        if mv.Magnitude > 0.05 then
            local now = os.clock()
            if now - lastWalkTime >= config.CFrameDelay then
                lastWalkTime = now
                local dir = mv.Unit
                local flat = Vector3.new(dir.X, 0, dir.Z)
                if flat.Magnitude > 0.01 then flat = flat.Unit else flat = dir end
                local newPos = hrp.Position + flat * config.CFrameStuds
                local newCF = CFrame.new(newPos, newPos + hrp.CFrame.LookVector)
                pcall(function() hrp.CFrame = newCF end)
            end
        end
    end)
end

local function stopCFrameWalk()
    if cframeConn then cframeConn:Disconnect(); cframeConn = nil end
    lastWalkTime = 0
end

local function paintWalk()
    if config.CFrameEnabled then
        walkToggle.Text = "ON"
        walkToggle.BackgroundColor3 = C.accent
        walkToggle.TextColor3 = C.white
        walkStroke.Transparency = 0.12
    else
        walkToggle.Text = "WALK"
        walkToggle.BackgroundColor3 = C.input
        walkToggle.TextColor3 = C.gray
        walkStroke.Transparency = 0.45
    end
end

local function applyWalkState()
    paintWalk()
    if config.CFrameEnabled and lagging then
        startCFrameWalk()
    else
        stopCFrameWalk()
    end
end

walkToggle.MouseButton1Click:Connect(function()
    bounce(walkToggle)
    config.CFrameEnabled = not config.CFrameEnabled
    applyWalkState()
    saveConfig()
end)

-- Packet Lag
local payloadCache = {}
local function getPayload(n)
    local p = payloadCache[n]
    if not p then
        p = table.create(n, function() end)
        payloadCache[n] = p
    end
    return p
end

-- START / STOP visual (como el original)
local function paintRunning()
    tween(startBtn, 0.22, {BackgroundColor3 = C.green})
    tween(startStroke, 0.22, {Color = Color3.fromRGB(100, 255, 170), Transparency = 0.2})
    tween(startGlow, 0.22, {BackgroundColor3 = C.green, BackgroundTransparency = 0.55})
    startBtn.Text = "STOP"
    miniStartBtn.Text = "STOP"
    tween(miniStartBtn, 0.22, {BackgroundColor3 = C.green})
    tween(miniStroke, 0.22, {Color = Color3.fromRGB(100, 255, 170)})
end

local function paintIdle()
    tween(startBtn, 0.22, {BackgroundColor3 = C.accent})
    tween(startStroke, 0.22, {Color = Color3.fromRGB(110, 180, 255), Transparency = 0.3})
    tween(startGlow, 0.22, {BackgroundColor3 = C.accent, BackgroundTransparency = 0.7})
    startBtn.Text = "START"
    miniStartBtn.Text = "START"
    tween(miniStartBtn, 0.22, {BackgroundColor3 = C.accent})
    tween(miniStroke, 0.22, {Color = Color3.fromRGB(110, 180, 255)})
end

local function startLagging()
    if lagging or not Event then return end
    setIntensity(powerBox.Text)
    lagging = true
    paintRunning()
    lagThread = task.spawn(function()
        local lastInt = -1
        local payload = nil
        local interval = 0.02
        local nextTick = os.clock()
        while lagging do
            if config.Intensity ~= lastInt then
                lastInt = config.Intensity
                payload = getPayload(lastInt)
            end
            if payload then
                pcall(function() Event:FireServer(payload) end)
            end
            nextTick = nextTick + interval
            local sleep = nextTick - os.clock()
            if sleep > 0 then task.wait(sleep) else nextTick = os.clock() end
        end
    end)
    applyWalkState()
end

local function stopLagging()
    if not lagging then return end
    lagging = false
    if lagThread then pcall(task.cancel, lagThread); lagThread = nil end
    paintIdle()
    applyWalkState()
end

startBtn.MouseButton1Click:Connect(function()
    bounce(startBtn, 0.92)
    if lagging then stopLagging() else startLagging() end
end)
miniStartBtn.MouseButton1Click:Connect(function()
    bounce(miniStartBtn, 0.92)
    if lagging then stopLagging() else startLagging() end
end)

UserInputService.InputBegan:Connect(function(input, gp)
    if listening or gp then return end
    if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode.Name == config.Keybind then
        if lagging then stopLagging() else startLagging() end
    end
end)

-- Minimize
local function applyMinimized()
    if config.Minimized then
        tween(main, 0.28, {Size = UDim2.fromOffset(GUI_W, MINI_H)}, Enum.EasingStyle.Back)
        expanded.Visible = false
        miniBar.Visible = true
        minBtn.Text = "+"
    else
        tween(main, 0.28, {Size = UDim2.fromOffset(GUI_W, GUI_H)}, Enum.EasingStyle.Back)
        expanded.Visible = true
        miniBar.Visible = false
        minBtn.Text = "-"
    end
end

minBtn.MouseButton1Click:Connect(function()
    bounce(minBtn)
    config.Minimized = not config.Minimized
    applyMinimized()
    saveConfig()
end)

-- Drag
local dragging, dragStart, startPos, touchIndex = false
local function clampPos(pos)
    local cam = workspace.CurrentCamera
    local vs = cam and cam.ViewportSize or Vector2.new(1920, 1080)
    local inset = GuiService:GetGuiInset()
    local x = math.clamp(pos.X.Offset + pos.X.Scale * vs.X, 0, math.max(0, vs.X - main.AbsoluteSize.X))
    local y = math.clamp(pos.Y.Offset + pos.Y.Scale * (vs.Y - inset.Y), 0, math.max(0, vs.Y - inset.Y - main.AbsoluteSize.Y))
    return UDim2.fromOffset(x, y)
end

main.InputBegan:Connect(function(input)
    if config.MainLocked then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
        touchIndex = input.UserInputType == Enum.UserInputType.Touch and input.UserInputIndex or nil
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if not dragging then return end
    local isTouch = input.UserInputType == Enum.UserInputType.Touch
    if isTouch or input.UserInputType == Enum.UserInputType.MouseMovement then
        if isTouch and touchIndex and input.UserInputIndex ~= touchIndex then return end
        local delta = input.Position - dragStart
        main.Position = clampPos(UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        ))
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if not dragging then return end
    local isTouch = input.UserInputType == Enum.UserInputType.Touch
    if isTouch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        if isTouch and touchIndex and input.UserInputIndex ~= touchIndex then return end
        dragging = false
        touchIndex = nil
        config.MainX = main.Position.X.Offset
        config.MainY = main.Position.Y.Offset
        saveConfig()
    end
end)

-- Hover effects
local function addHover(btn, normalColor, hoverColor)
    btn.MouseEnter:Connect(function()
        if not lagging or (btn ~= startBtn and btn ~= miniStartBtn) then
            tween(btn, 0.16, {BackgroundColor3 = hoverColor})
        end
    end)
    btn.MouseLeave:Connect(function()
        if not lagging or (btn ~= startBtn and btn ~= miniStartBtn) then
            tween(btn, 0.16, {BackgroundColor3 = normalColor})
        elseif lagging and (btn == startBtn or btn == miniStartBtn) then
            tween(btn, 0.16, {BackgroundColor3 = C.green})
        end
    end)
end

addHover(startBtn, C.accent, Color3.fromRGB(105, 175, 255))
addHover(miniStartBtn, C.accent, Color3.fromRGB(105, 175, 255))

-- Init
applyMinimized()
paintWalk()
paintIdle()
paintLock()

-- Animación de entrada
main.BackgroundTransparency = 1
mainStroke.Transparency = 1
tween(main, 0.45, {BackgroundTransparency = 0.04})
tween(mainStroke, 0.55, {Transparency = 0.5})