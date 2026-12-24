--[[
    ELITE PACKET LAGGER  v2
    Black / Red / White / Gray
    Compact + Always visible START
    Animated glows + white dots
    3D style buttons
]]

local Players           = game:GetService("Players")
local RunService        = game:GetService("RunService")
local UserInputService  = game:GetService("UserInputService")
local TweenService      = game:GetService("TweenService")
local CoreGui           = game:GetService("CoreGui")
local HttpService       = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer       = Players.LocalPlayer

-- ===================== CONFIG =====================
local CONFIG_FILE = "elite_packet_lagger.json"
local config = {
    Intensity     = 15000,
    Keybind       = "V",
    CFrameStuds   = 8,
    CFrameDelay   = 0.1,
    CFrameEnabled = false,
    MainLocked    = false,
    MainX         = nil,
    MainY         = nil,
    StreamerMode  = false,
    GuiScale      = 1.0,
}

local function saveConfig()
    if writefile then
        pcall(function()
            writefile(CONFIG_FILE, HttpService:JSONEncode(config))
        end)
    end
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
if type(config.GuiScale) ~= "number" or config.GuiScale < 0.5 or config.GuiScale > 2 then
    config.GuiScale = 1.0
end

-- ===================== STATE =====================
local lagging      = false
local lagThread    = nil
local cframeConn   = nil
local lastWalkTime = 0
local panelOpen    = false
local listening    = false
local listenConn   = nil

-- ===================== COLORS =====================
local C = {
    bg       = Color3.fromRGB(10, 10, 12),
    panel    = Color3.fromRGB(16, 16, 20),
    edge     = Color3.fromRGB(32, 32, 38),
    input    = Color3.fromRGB(24, 24, 30),
    accent   = Color3.fromRGB(220, 35, 45),
    accentD  = Color3.fromRGB(150, 15, 22),
    accentG  = Color3.fromRGB(255, 75, 85),
    white    = Color3.fromRGB(245, 245, 250),
    gray     = Color3.fromRGB(155, 155, 165),
    dim      = Color3.fromRGB(85, 85, 95),
    green    = Color3.fromRGB(45, 210, 90),
}

local function tween(obj, t, props, style, dir)
    style = style or Enum.EasingStyle.Quint
    dir   = dir   or Enum.EasingDirection.Out
    local tw = TweenService:Create(obj, TweenInfo.new(t, style, dir), props)
    tw:Play()
    return tw
end

-- ===================== PACKET EVENT =====================
local Event
do
    local ok, net = pcall(function()
        local pkgs = ReplicatedStorage:WaitForChild("Packages", 5)
        return pkgs and pkgs:WaitForChild("Net", 5)
    end)
    if ok and net then
        local kids = net:GetChildren()
        Event = kids[806]
    end
end

-- ===================== CLEANUP =====================
do
    for _, name in ipairs({"unpatched packet", "desirecc packet", "ELITE PACKET LAGGER", "ElitePacketLagger"}) do
        local old = CoreGui:FindFirstChild(name)
        if old then old:Destroy() end
        local pg = LocalPlayer:FindFirstChild("PlayerGui")
        if pg then
            local old2 = pg:FindFirstChild(name)
            if old2 then old2:Destroy() end
        end
    end
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ELITE PACKET LAGGER"
screenGui.ResetOnSpawn = false
screenGui.DisplayOrder = 15
screenGui.IgnoreGuiInset = true
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
if not pcall(function() screenGui.Parent = CoreGui end) then
    screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

-- ===================== DIMENSIONS (más estrecha) =====================
local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
local MAIN_W   = isMobile and 250 or 265
local MAIN_H   = 68
local PANEL_H  = 195

-- ===================== MAIN FRAME =====================
local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(MAIN_W, MAIN_H)
if config.MainX and config.MainY then
    main.Position = UDim2.fromOffset(config.MainX, config.MainY)
else
    main.Position = UDim2.new(0.5, -MAIN_W/2, 0.32, 0)
end
main.BackgroundColor3 = C.bg
main.BackgroundTransparency = 0.12
main.BorderSizePixel = 0
main.Active = true
main.ClipsDescendants = true
main.Parent = screenGui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 13)

local mainStroke = Instance.new("UIStroke", main)
mainStroke.Color = C.accent
mainStroke.Thickness = 1.5
mainStroke.Transparency = 0.5

local outerGlow = Instance.new("ImageLabel")
outerGlow.Name = "OuterGlow"
outerGlow.BackgroundTransparency = 1
outerGlow.Image = "rbxassetid://5028857084"
outerGlow.ImageColor3 = C.accent
outerGlow.ImageTransparency = 0.78
outerGlow.ScaleType = Enum.ScaleType.Slice
outerGlow.SliceCenter = Rect.new(24, 24, 24, 24)
outerGlow.Size = UDim2.new(1, 28, 1, 28)
outerGlow.Position = UDim2.fromOffset(-14, -14)
outerGlow.ZIndex = 0
outerGlow.Parent = main

local uiScale = Instance.new("UIScale")
uiScale.Scale = config.GuiScale
uiScale.Parent = main

-- ===================== ANIMATED WHITE DOTS =====================
local dotsFolder = Instance.new("Folder")
dotsFolder.Name = "Dots"
dotsFolder.Parent = main

local function createDot()
    local dot = Instance.new("Frame")
    dot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    dot.BackgroundTransparency = 0.55
    dot.BorderSizePixel = 0
    local sz = math.random(2, 4)
    dot.Size = UDim2.fromOffset(sz, sz)
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
    dot.ZIndex = 1
    dot.Parent = dotsFolder

    local function moveDot()
        if not dot.Parent then return end
        local maxH = MAIN_H + (panelOpen and PANEL_H or 0)
        local targetX = math.random(5, MAIN_W - 10)
        local targetY = math.random(5, math.max(10, maxH - 10))
        local dur = math.random(18, 35) / 10
        local tw = tween(dot, dur, {
            Position = UDim2.fromOffset(targetX, targetY),
            BackgroundTransparency = math.random(40, 75) / 100
        }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
        tw.Completed:Connect(function()
            if dot.Parent then moveDot() end
        end)
    end

    dot.Position = UDim2.fromOffset(math.random(5, MAIN_W - 10), math.random(5, MAIN_H - 10))
    moveDot()
    return dot
end

for i = 1, 7 do
    task.delay(i * 0.12, createDot)
end

-- soft moving red light bar
local lightBar = Instance.new("Frame")
lightBar.Name = "LightBar"
lightBar.BackgroundColor3 = C.accentG
lightBar.BackgroundTransparency = 0.82
lightBar.BorderSizePixel = 0
lightBar.Size = UDim2.new(0.35, 0, 0, 1)
lightBar.Position = UDim2.new(0, 0, 0, 0)
lightBar.ZIndex = 2
lightBar.Parent = main
Instance.new("UICorner", lightBar).CornerRadius = UDim.new(0, 1)

task.spawn(function()
    while main.Parent do
        lightBar.Position = UDim2.new(-0.4, 0, 0, 0)
        local tw = tween(lightBar, 2.8, {Position = UDim2.new(1.1, 0, 0, 0)}, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
        tw.Completed:Wait()
        task.wait(1.4)
    end
end)

-- ===================== HEADER =====================
local header = Instance.new("Frame")
header.BackgroundTransparency = 1
header.Size = UDim2.new(1, 0, 0, MAIN_H)
header.Position = UDim2.fromOffset(0, 0)
header.Active = true
header.ZIndex = 5
header.Parent = main

local titleFrame = Instance.new("Frame")
titleFrame.BackgroundTransparency = 1
titleFrame.Size = UDim2.new(0, 95, 1, 0)
titleFrame.Position = UDim2.fromOffset(11, 0)
titleFrame.ZIndex = 6
titleFrame.Parent = header

local title1 = Instance.new("TextLabel")
title1.BackgroundTransparency = 1
title1.Size = UDim2.new(1, 0, 0, 20)
title1.Position = UDim2.fromOffset(0, 11)
title1.Font = Enum.Font.GothamBlack
title1.Text = "ELITE"
title1.TextColor3 = C.white
title1.TextSize = 17
title1.TextXAlignment = Enum.TextXAlignment.Left
title1.ZIndex = 7
title1.Parent = titleFrame

local under = Instance.new("Frame")
under.Size = UDim2.new(0, 42, 0, 2)
under.Position = UDim2.fromOffset(0, 31)
under.BackgroundColor3 = C.accent
under.BorderSizePixel = 0
under.ZIndex = 7
under.Parent = titleFrame
Instance.new("UICorner", under).CornerRadius = UDim.new(0, 1)

local title2 = Instance.new("TextLabel")
title2.BackgroundTransparency = 1
title2.Size = UDim2.new(1, 0, 0, 14)
title2.Position = UDim2.fromOffset(0, 36)
title2.Font = Enum.Font.GothamBold
title2.Text = "PACKET LAGGER"
title2.TextColor3 = C.gray
title2.TextSize = 10
title2.TextXAlignment = Enum.TextXAlignment.Left
title2.ZIndex = 7
title2.Parent = titleFrame

-- ===== COMPACT START (always visible) =====
local compactStart = Instance.new("TextButton")
compactStart.AnchorPoint = Vector2.new(1, 0.5)
compactStart.Position = UDim2.new(1, -78, 0.5, 0)
compactStart.Size = UDim2.fromOffset(58, 28)
compactStart.BackgroundColor3 = C.accent
compactStart.BackgroundTransparency = 0.12
compactStart.BorderSizePixel = 0
compactStart.Text = "START"
compactStart.TextColor3 = C.white
compactStart.TextSize = 12
compactStart.Font = Enum.Font.GothamBlack
compactStart.AutoButtonColor = false
compactStart.ZIndex = 8
compactStart.Parent = header
Instance.new("UICorner", compactStart).CornerRadius = UDim.new(0, 8)

local compactStroke = Instance.new("UIStroke", compactStart)
compactStroke.Color = C.accentG
compactStroke.Thickness = 1.1
compactStroke.Transparency = 0.35

-- Lock
local lockBtn = Instance.new("TextButton")
lockBtn.AnchorPoint = Vector2.new(1, 0.5)
lockBtn.Position = UDim2.new(1, -42, 0.5, 0)
lockBtn.Size = UDim2.fromOffset(26, 26)
lockBtn.BackgroundColor3 = C.edge
lockBtn.BackgroundTransparency = 0.3
lockBtn.Text = "🔓"
lockBtn.TextSize = 13
lockBtn.Font = Enum.Font.GothamBold
lockBtn.TextColor3 = C.gray
lockBtn.AutoButtonColor = false
lockBtn.ZIndex = 8
lockBtn.Parent = header
Instance.new("UICorner", lockBtn).CornerRadius = UDim.new(0, 7)
local lockStroke = Instance.new("UIStroke", lockBtn)
lockStroke.Color = C.dim
lockStroke.Thickness = 1
lockStroke.Transparency = 0.35

local function paintLock()
    if config.MainLocked then
        lockBtn.Text = "🔒"
        tween(lockBtn, 0.16, {BackgroundColor3 = C.accent, BackgroundTransparency = 0.08})
        tween(lockStroke, 0.16, {Color = C.accent, Transparency = 0.12})
    else
        lockBtn.Text = "🔓"
        tween(lockBtn, 0.16, {BackgroundColor3 = C.edge, BackgroundTransparency = 0.3})
        tween(lockStroke, 0.16, {Color = C.dim, Transparency = 0.35})
    end
end
paintLock()
lockBtn.MouseButton1Click:Connect(function()
    config.MainLocked = not config.MainLocked
    paintLock()
    saveConfig()
end)

-- + / −
local plusBtn = Instance.new("TextButton")
plusBtn.AnchorPoint = Vector2.new(1, 0.5)
plusBtn.Position = UDim2.new(1, -10, 0.5, 0)
plusBtn.Size = UDim2.fromOffset(26, 26)
plusBtn.BackgroundColor3 = C.edge
plusBtn.BackgroundTransparency = 0.3
plusBtn.Text = "+"
plusBtn.TextSize = 18
plusBtn.Font = Enum.Font.GothamBlack
plusBtn.TextColor3 = C.white
plusBtn.AutoButtonColor = false
plusBtn.ZIndex = 8
plusBtn.Parent = header
Instance.new("UICorner", plusBtn).CornerRadius = UDim.new(0, 7)
local plusStroke = Instance.new("UIStroke", plusBtn)
plusStroke.Color = C.dim
plusStroke.Thickness = 1
plusStroke.Transparency = 0.35

-- ===================== CONTENT =====================
local content = Instance.new("Frame")
content.BackgroundTransparency = 1
content.Position = UDim2.fromOffset(0, MAIN_H)
content.Size = UDim2.new(1, 0, 0, 0)
content.ClipsDescendants = true
content.ZIndex = 3
content.Parent = main

local panel = Instance.new("Frame")
panel.BackgroundColor3 = C.panel
panel.BackgroundTransparency = 0.2
panel.Size = UDim2.new(1, -14, 1, -6)
panel.Position = UDim2.fromOffset(7, 3)
panel.BorderSizePixel = 0
panel.ZIndex = 4
panel.Parent = content
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 10)

local panelStroke = Instance.new("UIStroke", panel)
panelStroke.Color = C.accent
panelStroke.Thickness = 1
panelStroke.Transparency = 0.65

local topLine = Instance.new("Frame")
topLine.Size = UDim2.new(1, -20, 0, 1)
topLine.Position = UDim2.fromOffset(10, 0)
topLine.BackgroundColor3 = C.accent
topLine.BackgroundTransparency = 0.7
topLine.BorderSizePixel = 0
topLine.ZIndex = 5
topLine.Parent = panel

-- POWER
local powerLabel = Instance.new("TextLabel")
powerLabel.BackgroundTransparency = 1
powerLabel.Position = UDim2.fromOffset(11, 9)
powerLabel.Size = UDim2.new(0, 70, 0, 13)
powerLabel.Font = Enum.Font.GothamBold
powerLabel.Text = "POWER"
powerLabel.TextColor3 = C.gray
powerLabel.TextSize = 10
powerLabel.TextXAlignment = Enum.TextXAlignment.Left
powerLabel.ZIndex = 6
powerLabel.Parent = panel

local powerBox = Instance.new("TextBox")
powerBox.Position = UDim2.fromOffset(11, 25)
powerBox.Size = UDim2.new(1, -80, 0, 26)
powerBox.BackgroundColor3 = C.input
powerBox.BackgroundTransparency = 0.2
powerBox.BorderSizePixel = 0
powerBox.Text = tostring(config.Intensity)
powerBox.Font = Enum.Font.GothamBlack
powerBox.TextSize = 14
powerBox.TextColor3 = C.accent
powerBox.ClearTextOnFocus = false
powerBox.ZIndex = 6
powerBox.Parent = panel
Instance.new("UICorner", powerBox).CornerRadius = UDim.new(0, 7)
local powerStroke = Instance.new("UIStroke", powerBox)
powerStroke.Color = C.accent
powerStroke.Thickness = 1
powerStroke.Transparency = 0.5

local function makeStep(parent, text, xOff)
    local b = Instance.new("TextButton")
    b.AnchorPoint = Vector2.new(1, 0)
    b.Position = UDim2.new(1, xOff, 0, 25)
    b.Size = UDim2.fromOffset(26, 26)
    b.BackgroundColor3 = C.input
    b.BackgroundTransparency = 0.2
    b.BorderSizePixel = 0
    b.Text = text
    b.TextColor3 = C.white
    b.TextSize = 15
    b.Font = Enum.Font.GothamBlack
    b.AutoButtonColor = false
    b.ZIndex = 7
    b.Parent = parent
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    local s = Instance.new("UIStroke", b)
    s.Color = C.accent
    s.Thickness = 1
    s.Transparency = 0.45
    return b
end
local minusBtn = makeStep(panel, "−", -38)
local plusStep = makeStep(panel, "+", -8)

-- KEYBIND + SIZE
local keyLabel = Instance.new("TextLabel")
keyLabel.BackgroundTransparency = 1
keyLabel.Position = UDim2.fromOffset(11, 58)
keyLabel.Size = UDim2.new(0, 60, 0, 13)
keyLabel.Font = Enum.Font.GothamBold
keyLabel.Text = "KEYBIND"
keyLabel.TextColor3 = C.gray
keyLabel.TextSize = 10
keyLabel.TextXAlignment = Enum.TextXAlignment.Left
keyLabel.ZIndex = 6
keyLabel.Parent = panel

local keyBtn = Instance.new("TextButton")
keyBtn.Position = UDim2.fromOffset(11, 74)
keyBtn.Size = UDim2.fromOffset(62, 23)
keyBtn.BackgroundColor3 = C.input
keyBtn.BackgroundTransparency = 0.2
keyBtn.BorderSizePixel = 0
keyBtn.Text = config.Keybind
keyBtn.TextColor3 = C.white
keyBtn.TextSize = 12
keyBtn.Font = Enum.Font.GothamBlack
keyBtn.AutoButtonColor = false
keyBtn.ZIndex = 6
keyBtn.Parent = panel
Instance.new("UICorner", keyBtn).CornerRadius = UDim.new(0, 6)
local keyStroke = Instance.new("UIStroke", keyBtn)
keyStroke.Color = C.accent
keyStroke.Thickness = 1
keyStroke.Transparency = 0.45

local scaleLabel = Instance.new("TextLabel")
scaleLabel.BackgroundTransparency = 1
scaleLabel.Position = UDim2.fromOffset(90, 58)
scaleLabel.Size = UDim2.new(0, 70, 0, 13)
scaleLabel.Font = Enum.Font.GothamBold
scaleLabel.Text = "GUI SIZE"
scaleLabel.TextColor3 = C.gray
scaleLabel.TextSize = 10
scaleLabel.TextXAlignment = Enum.TextXAlignment.Left
scaleLabel.ZIndex = 6
scaleLabel.Parent = panel

local scaleDisplay = Instance.new("TextLabel")
scaleDisplay.Position = UDim2.fromOffset(90, 74)
scaleDisplay.Size = UDim2.fromOffset(40, 23)
scaleDisplay.BackgroundColor3 = C.input
scaleDisplay.BackgroundTransparency = 0.2
scaleDisplay.BorderSizePixel = 0
scaleDisplay.Text = tostring(config.GuiScale)
scaleDisplay.TextColor3 = C.white
scaleDisplay.TextSize = 12
scaleDisplay.Font = Enum.Font.GothamBlack
scaleDisplay.ZIndex = 6
scaleDisplay.Parent = panel
Instance.new("UICorner", scaleDisplay).CornerRadius = UDim.new(0, 6)

local function makeScaleBtn(text, x)
    local b = Instance.new("TextButton")
    b.Position = UDim2.fromOffset(x, 74)
    b.Size = UDim2.fromOffset(24, 23)
    b.BackgroundColor3 = C.input
    b.BackgroundTransparency = 0.2
    b.BorderSizePixel = 0
    b.Text = text
    b.TextColor3 = C.white
    b.TextSize = 14
    b.Font = Enum.Font.GothamBlack
    b.AutoButtonColor = false
    b.ZIndex = 7
    b.Parent = panel
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    local s = Instance.new("UIStroke", b)
    s.Color = C.accent
    s.Thickness = 1
    s.Transparency = 0.45
    return b
end
local scaleMinus = makeScaleBtn("−", 136)
local scalePlus  = makeScaleBtn("+", 164)

-- CFRAME
local walkLabel = Instance.new("TextLabel")
walkLabel.BackgroundTransparency = 1
walkLabel.Position = UDim2.fromOffset(11, 106)
walkLabel.Size = UDim2.new(0, 90, 0, 13)
walkLabel.Font = Enum.Font.GothamBold
walkLabel.Text = "CFRAME WALK"
walkLabel.TextColor3 = C.gray
walkLabel.TextSize = 10
walkLabel.TextXAlignment = Enum.TextXAlignment.Left
walkLabel.ZIndex = 6
walkLabel.Parent = panel

local walkToggle = Instance.new("TextButton")
walkToggle.AnchorPoint = Vector2.new(1, 0)
walkToggle.Position = UDim2.new(1, -11, 0, 104)
walkToggle.Size = UDim2.fromOffset(58, 22)
walkToggle.BackgroundColor3 = C.input
walkToggle.BackgroundTransparency = 0.2
walkToggle.BorderSizePixel = 0
walkToggle.Text = "OFF"
walkToggle.TextColor3 = C.gray
walkToggle.TextSize = 11
walkToggle.Font = Enum.Font.GothamBlack
walkToggle.AutoButtonColor = false
walkToggle.ZIndex = 6
walkToggle.Parent = panel
Instance.new("UICorner", walkToggle).CornerRadius = UDim.new(0, 6)
local walkStroke = Instance.new("UIStroke", walkToggle)
walkStroke.Color = C.accent
walkStroke.Thickness = 1
walkStroke.Transparency = 0.45

local studsBox = Instance.new("TextBox")
studsBox.Position = UDim2.fromOffset(11, 130)
studsBox.Size = UDim2.fromOffset(50, 22)
studsBox.BackgroundColor3 = C.input
studsBox.BackgroundTransparency = 0.2
studsBox.BorderSizePixel = 0
studsBox.Text = tostring(config.CFrameStuds)
studsBox.Font = Enum.Font.GothamBold
studsBox.TextSize = 12
studsBox.TextColor3 = C.white
studsBox.ClearTextOnFocus = false
studsBox.ZIndex = 6
studsBox.Parent = panel
Instance.new("UICorner", studsBox).CornerRadius = UDim.new(0, 5)

local delayBox = Instance.new("TextBox")
delayBox.Position = UDim2.fromOffset(68, 130)
delayBox.Size = UDim2.fromOffset(50, 22)
delayBox.BackgroundColor3 = C.input
delayBox.BackgroundTransparency = 0.2
delayBox.BorderSizePixel = 0
delayBox.Text = tostring(config.CFrameDelay)
delayBox.Font = Enum.Font.GothamBold
delayBox.TextSize = 12
delayBox.TextColor3 = C.white
delayBox.ClearTextOnFocus = false
delayBox.ZIndex = 6
delayBox.Parent = panel
Instance.new("UICorner", delayBox).CornerRadius = UDim.new(0, 5)

local studsHint = Instance.new("TextLabel")
studsHint.BackgroundTransparency = 1
studsHint.Position = UDim2.fromOffset(11, 152)
studsHint.Size = UDim2.new(0, 110, 0, 11)
studsHint.Font = Enum.Font.Gotham
studsHint.Text = "studs      delay"
studsHint.TextColor3 = C.dim
studsHint.TextSize = 9
studsHint.TextXAlignment = Enum.TextXAlignment.Left
studsHint.ZIndex = 6
studsHint.Parent = panel

-- BIG START inside panel
local panelStart = Instance.new("TextButton")
panelStart.Position = UDim2.fromOffset(11, 166)
panelStart.Size = UDim2.new(1, -22, 0, 28)
panelStart.BackgroundColor3 = C.accent
panelStart.BackgroundTransparency = 0.1
panelStart.BorderSizePixel = 0
panelStart.Text = "START"
panelStart.TextColor3 = C.white
panelStart.TextSize = 13
panelStart.Font = Enum.Font.GothamBlack
panelStart.AutoButtonColor = false
panelStart.ZIndex = 6
panelStart.Parent = panel
Instance.new("UICorner", panelStart).CornerRadius = UDim.new(0, 8)

local panelStartStroke = Instance.new("UIStroke", panelStart)
panelStartStroke.Color = C.accentG
panelStartStroke.Thickness = 1.2
panelStartStroke.Transparency = 0.3

-- ===================== STREAMER =====================
local streamerMasks = {}
local function registerStreamerBox(tb, getReal)
    local function applyMask()
        if config.StreamerMode and not tb:IsFocused() then
            tb.Text = "---"
        else
            local v = getReal()
            tb.Text = (type(v) == "number" and v == math.floor(v)) and tostring(math.floor(v)) or tostring(v)
        end
    end
    streamerMasks[#streamerMasks + 1] = applyMask
    tb.Focused:Connect(function()
        if config.StreamerMode then
            local v = getReal()
            tb.Text = (type(v) == "number" and v == math.floor(v)) and tostring(math.floor(v)) or tostring(v)
        end
    end)
end
local function refreshStreamerMasks()
    for _, fn in ipairs(streamerMasks) do pcall(fn) end
end

-- ===================== ANIMATIONS =====================
local function openPanel()
    if panelOpen then return end
    panelOpen = true
    plusBtn.Text = "−"
    tween(plusBtn, 0.16, {BackgroundColor3 = C.accent, BackgroundTransparency = 0.08})
    tween(plusStroke, 0.16, {Color = C.accent, Transparency = 0.12})
    tween(main, 0.22, {Size = UDim2.fromOffset(MAIN_W, MAIN_H + PANEL_H)})
    tween(content, 0.22, {Size = UDim2.new(1, 0, 0, PANEL_H)})
end

local function closePanel()
    if not panelOpen then return end
    panelOpen = false
    plusBtn.Text = "+"
    tween(plusBtn, 0.16, {BackgroundColor3 = C.edge, BackgroundTransparency = 0.3})
    tween(plusStroke, 0.16, {Color = C.dim, Transparency = 0.35})
    tween(main, 0.2, {Size = UDim2.fromOffset(MAIN_W, MAIN_H)})
    tween(content, 0.2, {Size = UDim2.new(1, 0, 0, 0)})
end

plusBtn.MouseButton1Click:Connect(function()
    if panelOpen then closePanel() else openPanel() end
end)

-- ===================== LOGIC =====================
local function clampIntensity(v)
    v = tonumber(v)
    if not v then return config.Intensity end
    return math.clamp(math.floor(v), 1, 1000000)
end

local function setIntensity(v)
    config.Intensity = clampIntensity(v)
    if config.StreamerMode and not powerBox:IsFocused() then
        powerBox.Text = "---"
    else
        powerBox.Text = tostring(config.Intensity)
    end
end

minusBtn.MouseButton1Click:Connect(function()
    local cur = config.Intensity
    if powerBox:IsFocused() then cur = tonumber(powerBox.Text) or config.Intensity end
    setIntensity(cur - 1000)
    saveConfig()
end)
plusStep.MouseButton1Click:Connect(function()
    local cur = config.Intensity
    if powerBox:IsFocused() then cur = tonumber(powerBox.Text) or config.Intensity end
    setIntensity(cur + 1000)
    saveConfig()
end)
powerBox.FocusLost:Connect(function()
    setIntensity(powerBox.Text)
    saveConfig()
end)
registerStreamerBox(powerBox, function() return config.Intensity end)

keyBtn.MouseButton1Click:Connect(function()
    if listening then
        if listenConn then listenConn:Disconnect(); listenConn = nil end
        listening = false
        keyBtn.Text = config.Keybind
        keyBtn.TextColor3 = C.white
        return
    end
    listening = true
    keyBtn.Text = "..."
    keyBtn.TextColor3 = C.accent
    listenConn = UserInputService.InputBegan:Connect(function(input)
        if not listening then return end
        local isPad = input.UserInputType.Name:match("^Gamepad%d") ~= nil
        local kc = input.KeyCode
        if isPad and (kc == Enum.KeyCode.Thumbstick1 or kc == Enum.KeyCode.Thumbstick2 or kc == Enum.KeyCode.Unknown) then return end
        if input.UserInputType == Enum.UserInputType.Keyboard or isPad then
            if kc ~= Enum.KeyCode.Escape and kc ~= Enum.KeyCode.Unknown then
                config.Keybind = kc.Name
                saveConfig()
            end
            listening = false
            keyBtn.Text = config.Keybind
            keyBtn.TextColor3 = C.white
            if listenConn then listenConn:Disconnect(); listenConn = nil end
        end
    end)
end)

local function applyScale(v)
    v = math.clamp(v, 0.5, 2.0)
    config.GuiScale = math.floor(v * 10 + 0.5) / 10
    tween(uiScale, 0.14, {Scale = config.GuiScale})
    scaleDisplay.Text = tostring(config.GuiScale)
    saveConfig()
end
scaleMinus.MouseButton1Click:Connect(function() applyScale(config.GuiScale - 0.1) end)
scalePlus.MouseButton1Click:Connect(function() applyScale(config.GuiScale + 0.1) end)

studsBox.FocusLost:Connect(function()
    local v = tonumber(studsBox.Text) or config.CFrameStuds
    config.CFrameStuds = math.max(1, v)
    if config.StreamerMode then studsBox.Text = "---" else studsBox.Text = tostring(config.CFrameStuds) end
    saveConfig()
end)
delayBox.FocusLost:Connect(function()
    local v = tonumber(delayBox.Text) or config.CFrameDelay
    config.CFrameDelay = math.max(0, v)
    if config.StreamerMode then delayBox.Text = "---" else delayBox.Text = tostring(config.CFrameDelay) end
    saveConfig()
end)
registerStreamerBox(studsBox, function() return config.CFrameStuds end)
registerStreamerBox(delayBox, function() return config.CFrameDelay end)

local function startCFrameWalk()
    if cframeConn then return end
    cframeConn = RunService.RenderStepped:Connect(function()
        local char = LocalPlayer.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hum or not hrp then return end
        local mv = hum.MoveDirection
        if mv.Magnitude > 0 then
            local now = tick()
            if now - lastWalkTime >= config.CFrameDelay then
                lastWalkTime = now
                hrp.CFrame = hrp.CFrame + (mv * config.CFrameStuds)
            end
        end
    end)
end
local function stopCFrameWalk()
    if cframeConn then cframeConn:Disconnect(); cframeConn = nil end
end

local function paintWalk()
    if config.CFrameEnabled then
        walkToggle.Text = "ON"
        tween(walkToggle, 0.14, {BackgroundColor3 = C.accent, BackgroundTransparency = 0.08, TextColor3 = C.white})
        tween(walkStroke, 0.14, {Transparency = 0.12})
    else
        walkToggle.Text = "OFF"
        tween(walkToggle, 0.14, {BackgroundColor3 = C.input, BackgroundTransparency = 0.2, TextColor3 = C.gray})
        tween(walkStroke, 0.14, {Transparency = 0.45})
    end
end
local function applyWalkState()
    paintWalk()
    if config.CFrameEnabled and lagging then startCFrameWalk() else stopCFrameWalk() end
end
walkToggle.MouseButton1Click:Connect(function()
    config.CFrameEnabled = not config.CFrameEnabled
    applyWalkState()
    saveConfig()
end)

local function paintRunning()
    compactStart.Text = "STOP"
    panelStart.Text = "STOP"
    tween(compactStart, 0.16, {BackgroundColor3 = C.green, BackgroundTransparency = 0.05})
    tween(compactStroke, 0.16, {Color = Color3.fromRGB(80, 255, 120), Transparency = 0.2})
    tween(panelStart, 0.16, {BackgroundColor3 = C.green, BackgroundTransparency = 0.05})
    tween(panelStartStroke, 0.16, {Color = Color3.fromRGB(80, 255, 120), Transparency = 0.2})
end
local function paintIdle()
    compactStart.Text = "START"
    panelStart.Text = "START"
    tween(compactStart, 0.16, {BackgroundColor3 = C.accent, BackgroundTransparency = 0.12})
    tween(compactStroke, 0.16, {Color = C.accentG, Transparency = 0.35})
    tween(panelStart, 0.16, {BackgroundColor3 = C.accent, BackgroundTransparency = 0.1})
    tween(panelStartStroke, 0.16, {Color = C.accentG, Transparency = 0.3})
end

local function startLagging()
    if lagging then return end
    if not Event then return end
    setIntensity(powerBox.Text)
    lagging = true
    paintRunning()
    lagThread = task.spawn(function()
        local lastInt = config.Intensity
        local payload = table.create(lastInt, function() end)
        while lagging do
            if config.Intensity ~= lastInt then
                lastInt = config.Intensity
                payload = table.create(lastInt, function() end)
            end
            pcall(function() Event:FireServer(payload) end)
            task.wait(0.025)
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

local function toggleLag()
    if lagging then stopLagging() else startLagging() end
end

compactStart.MouseButton1Click:Connect(toggleLag)
panelStart.MouseButton1Click:Connect(toggleLag)

UserInputService.InputBegan:Connect(function(input, gp)
    if listening then return end
    local isPad = input.UserInputType.Name:match("^Gamepad%d") ~= nil
    if isPad then
        if input.KeyCode.Name == config.Keybind then
            toggleLag()
        end
    elseif not gp and input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode.Name == config.Keybind then
        toggleLag()
    end
end)

-- ===================== DRAG =====================
local dragging, dragStart, startPos, dragInput = false, nil, nil, nil
local dragMoved = false
local DRAG_THRESHOLD = 6

local function clampPos(pos)
    local cam = workspace.CurrentCamera
    local vs = cam and cam.ViewportSize or Vector2.new(1920, 1080)
    local size = main.AbsoluteSize
    local x = math.clamp(pos.X.Offset + pos.X.Scale * vs.X, 0, math.max(0, vs.X - size.X))
    local y = math.clamp(pos.Y.Offset + pos.Y.Scale * vs.Y, 0, math.max(0, vs.Y - size.Y))
    return UDim2.fromOffset(x, y)
end

local function endDrag(input)
    if not dragging or input ~= dragInput then return end
    dragging = false
    dragInput = nil
    if dragMoved then
        config.MainX = main.Position.X.Offset
        config.MainY = main.Position.Y.Offset
        saveConfig()
    end
end

local function beginDrag(input)
    if config.MainLocked then
        dragMoved = false
        return
    end
    if input.UserInputType ~= Enum.UserInputType.MouseButton1
        and input.UserInputType ~= Enum.UserInputType.Touch then return end
    if dragging and dragInput == input then return end
    dragging = true
    dragMoved = false
    dragInput = input
    dragStart = input.Position
    startPos = clampPos(main.Position)
    input.Changed:Connect(function()
        if input.UserInputState == Enum.UserInputState.End
            or input.UserInputState == Enum.UserInputState.Cancel then
            endDrag(input)
        end
    end)
end

header.InputBegan:Connect(beginDrag)
main.InputBegan:Connect(beginDrag)

UserInputService.InputChanged:Connect(function(input)
    if not dragging then return end
    local t = input.UserInputType
    if t == Enum.UserInputType.Touch then
        if input ~= dragInput then return end
    elseif t ~= Enum.UserInputType.MouseMovement then
        return
    end
    local delta = input.Position - dragStart
    if not dragMoved then
        if Vector2.new(delta.X, delta.Y).Magnitude < DRAG_THRESHOLD then return end
        dragMoved = true
    end
    main.Position = clampPos(UDim2.new(
        startPos.X.Scale, startPos.X.Offset + delta.X,
        startPos.Y.Scale, startPos.Y.Offset + delta.Y
    ))
end)

UserInputService.InputEnded:Connect(function(input)
    if not dragging then return end
    if input == dragInput or (input.UserInputType == Enum.UserInputType.MouseButton1
        and dragInput and dragInput.UserInputType == Enum.UserInputType.MouseButton1) then
        endDrag(dragInput)
    end
end)

task.defer(function()
    main.Position = clampPos(main.Position)
end)

-- ===================== INIT =====================
paintWalk()
paintIdle()
refreshStreamerMasks()
if config.CFrameEnabled and lagging then startCFrameWalk() end

-- entrance
main.BackgroundTransparency = 1
mainStroke.Transparency = 1
outerGlow.ImageTransparency = 1
tween(main, 0.32, {BackgroundTransparency = 0.12})
tween(mainStroke, 0.38, {Transparency = 0.5})
tween(outerGlow, 0.45, {ImageTransparency = 0.78})