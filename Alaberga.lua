----[zynx packet deobf my @getgenv()]
---- join https://discord.gg/7C7ybTPMd-- 
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local GuiService = game:GetService("GuiService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Stats = game:GetService("Stats")
local LocalPlayer = Players.LocalPlayer

-- ============ THEME PALETTE ============
local THEME_COLORS = {
    Purple = Color3.fromRGB(175, 95, 255),
    Red    = Color3.fromRGB(255, 72, 88),
    Blue   = Color3.fromRGB(55, 145, 255),
    Pink   = Color3.fromRGB(255, 110, 185),
}
local THEME_ORDER = { "Purple", "Red", "Blue", "Pink" }

-- ============ CONFIG ============
local CONFIG_FILE = "zynx_packet_bypass_config.json"
local config = {
    PowerMode = "MED",
    Keybind = "V",
    Mode = "V2",
    CFrameStuds = 8,
    CFrameDelay = 0.1,
    CFrameEnabled = false,
    ThemeName = "Purple",
    MainLocked = false,
    MainX = nil,
    MainY = nil,
    Minimized = false,
    StreamerMode = false,
    UIScale = 0.9,
}

local function saveConfig()
    if writefile then
        pcall(function() writefile(CONFIG_FILE, HttpService:JSONEncode(config)) end)
    end
end

local function loadConfig()
    if isfile and isfile(CONFIG_FILE) then
        local ok, data = pcall(function() return HttpService:JSONDecode(readfile(CONFIG_FILE)) end)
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
if not THEME_COLORS[config.ThemeName] then config.ThemeName = "Purple" end

-- ============ THEME HELPERS ============
local BG_TRANSPARENCY = 0.4

local function themeBgColor(accent)
    local h, s = accent:ToHSV()
    return Color3.fromHSV(h, math.clamp(s * 0.55, 0.20, 0.60), 0.12)
end
local function themeDarkColor(accent)
    local h, s = accent:ToHSV()
    return Color3.fromHSV(h, math.clamp(s * 0.45, 0.15, 0.50), 0.16)
end
local function themeInputColor(accent)
    local h, s = accent:ToHSV()
    return Color3.fromHSV(h, math.clamp(s * 0.35, 0.15, 0.40), 0.22)
end
local function themeStrokeColor(accent)
    local h, s = accent:ToHSV()
    return Color3.fromHSV(h, math.clamp(s * 0.60, 0.25, 0.70), 0.40)
end

-- ============ STATE ============
local lagging = false
local lagThread = nil
local cframeConn = nil
local lastWalkTime = 0
local activeTab = "DASHBOARD"

-- ============ STREAMER MODE ============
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
    return applyMask
end
local function refreshStreamerMasks()
    for _, fn in ipairs(streamerMasks) do pcall(fn) end
end

-- ============ PACKET EVENT ============
local Event
task.spawn(function()
    local ok1, net1 = pcall(function()
        local pkgs = ReplicatedStorage:WaitForChild("Packages", 5)
        return pkgs and pkgs:WaitForChild("Net", 5)
    end)
    if ok1 and net1 then
        Event = net1:GetChildren()[6]
        if Event then return end
    end
    local tries = 0
    local pkgs
    while tries < 10 do
        local ok, found = pcall(function() return ReplicatedStorage:FindFirstChild("Packages") end)
        if ok and found then pkgs = found; break end
        tries = tries + 1
        task.wait(0.5)
    end
    if not pkgs then return end
    local netObj = pkgs:FindFirstChild("Net")
    if not netObj then task.wait(5); netObj = pkgs:FindFirstChild("Net") end
    if not netObj then return end
    local ok2, found2 = pcall(function() return netObj:GetChildren()[230] end)
    if ok2 then Event = found2 end
end)

-- ============ COLOR TABLE ============
local C = {
    accent = THEME_COLORS[config.ThemeName],
    bg = nil, dark = nil, input = nil, stroke = nil,
    white = Color3.fromRGB(255, 255, 255),
    gray = Color3.fromRGB(150, 150, 160),
    green = Color3.fromRGB(80, 255, 100),
    yellow = Color3.fromRGB(255, 200, 50),
    red = Color3.fromRGB(255, 80, 80),
}
C.bg = themeBgColor(C.accent)
C.dark = themeDarkColor(C.accent)
C.input = themeInputColor(C.accent)
C.stroke = themeStrokeColor(C.accent)

local function tween(obj, t, props)
    TweenService:Create(obj, TweenInfo.new(t, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
end

-- ============ GUI BASE ============
local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
local GUI_W = isMobile and 320 or 420
local MINI_H = 68

do
    local old = CoreGui:FindFirstChild("ZYNX Packet Bypass")
    if old then old:Destroy() end
    local pg = LocalPlayer:FindFirstChild("PlayerGui")
    local old2 = pg and pg:FindFirstChild("ZYNX Packet Bypass")
    if old2 then old2:Destroy() end
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ZYNX Packet Bypass"
if not pcall(function() screenGui.Parent = CoreGui end) then
    screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end
screenGui.ResetOnSpawn = false
screenGui.DisplayOrder = 10
screenGui.IgnoreGuiInset = true
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- ============ MAIN FRAME ============
local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(GUI_W, 0)
main.AutomaticSize = Enum.AutomaticSize.Y
if config.MainX and config.MainY then
    main.Position = UDim2.fromOffset(config.MainX, config.MainY)
else
    main.Position = UDim2.new(0.5, -GUI_W / 2, 0.5, 0)
end
main.BackgroundColor3 = C.bg
main.BackgroundTransparency = BG_TRANSPARENCY
main.BorderSizePixel = 0
main.Active = true
main.ClipsDescendants = true
main.Parent = screenGui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 20)

local uiScaleObj = Instance.new("UIScale")
uiScaleObj.Scale = config.UIScale
uiScaleObj.Parent = main

local mainStroke = Instance.new("UIStroke", main)
mainStroke.Color = C.stroke
mainStroke.Thickness = 1.5
mainStroke.Transparency = 0.2

local mainLayout = Instance.new("UIListLayout", main)
mainLayout.SortOrder = Enum.SortOrder.LayoutOrder
mainLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

local topGlow = Instance.new("Frame")
topGlow.Size = UDim2.new(1, -60, 0, 3)
topGlow.Position = UDim2.new(0, 30, 0, 0)
topGlow.BackgroundColor3 = C.accent
topGlow.BackgroundTransparency = 0
topGlow.BorderSizePixel = 0
topGlow.ZIndex = 6
topGlow.Parent = main
Instance.new("UICorner", topGlow).CornerRadius = UDim.new(1, 0)

-- ============ HEADER ============
local header = Instance.new("Frame")
header.BackgroundTransparency = 1
header.Size = UDim2.new(1, 0, 0, 64)
header.Active = true
header.ZIndex = 5
header.LayoutOrder = 1
header.Parent = main

local logoDot = Instance.new("Frame")
logoDot.Position = UDim2.new(0, 24, 0, 18)
logoDot.Size = UDim2.fromOffset(14, 14)
logoDot.BackgroundColor3 = C.accent
logoDot.ZIndex = 6
logoDot.Parent = header
Instance.new("UICorner", logoDot).CornerRadius = UDim.new(1, 0)

local logoInner = Instance.new("Frame")
logoInner.AnchorPoint = Vector2.new(0.5, 0.5)
logoInner.Position = UDim2.new(0.5, 0, 0.5, 0)
logoInner.Size = UDim2.fromOffset(6, 6)
logoInner.BackgroundColor3 = C.bg
logoInner.ZIndex = 7
logoInner.Parent = logoDot
Instance.new("UICorner", logoInner).CornerRadius = UDim.new(1, 0)

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.new(0, 48, 0, 14)
title.Size = UDim2.new(0.5, 0, 0, 24)
title.Font = Enum.Font.GothamBlack
title.Text = "ZYNX"
title.TextColor3 = C.white
title.TextSize = isMobile and 20 or 24
title.TextXAlignment = Enum.TextXAlignment.Left
title.ZIndex = 5
title.Parent = header

local subtitle = Instance.new("TextLabel")
subtitle.BackgroundTransparency = 1
subtitle.Position = UDim2.new(0, 49, 0, 38)
subtitle.Size = UDim2.new(0.5, 0, 0, 14)
subtitle.Font = Enum.Font.GothamBold
subtitle.Text = "PACKET BYPASS"
subtitle.TextColor3 = C.accent
subtitle.TextSize = 9
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.ZIndex = 5
subtitle.Parent = header

-- KHU VỰC THÔNG TIN (Khi thu nhỏ)
local headerInfoContainer = Instance.new("Frame")
headerInfoContainer.AnchorPoint = Vector2.new(0.5, 0.5)
headerInfoContainer.Position = UDim2.new(0.5, 0, 0.5, 0)
headerInfoContainer.Size = UDim2.fromOffset(120, 24)
headerInfoContainer.BackgroundTransparency = 1
headerInfoContainer.ZIndex = 6
headerInfoContainer.Visible = false
headerInfoContainer.Parent = header

local headerInfoLayout = Instance.new("UIListLayout", headerInfoContainer)
headerInfoLayout.FillDirection = Enum.FillDirection.Horizontal
headerInfoLayout.VerticalAlignment = Enum.VerticalAlignment.Center
headerInfoLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
headerInfoLayout.Padding = UDim.new(0, 8)

local miniPowerMode = Instance.new("TextLabel")
miniPowerMode.BackgroundTransparency = 1
miniPowerMode.Size = UDim2.fromOffset(36, 24)
miniPowerMode.Font = Enum.Font.GothamBlack
miniPowerMode.Text = config.PowerMode
miniPowerMode.TextColor3 = C.accent
miniPowerMode.TextSize = 12
miniPowerMode.TextXAlignment = Enum.TextXAlignment.Center
miniPowerMode.ZIndex = 7
miniPowerMode.Parent = headerInfoContainer

local miniVMode = Instance.new("TextLabel")
miniVMode.BackgroundTransparency = 1
miniVMode.Size = UDim2.fromOffset(24, 24)
miniVMode.Font = Enum.Font.GothamBlack
miniVMode.Text = config.Mode
miniVMode.TextColor3 = C.white
miniVMode.TextSize = 12
miniVMode.TextXAlignment = Enum.TextXAlignment.Center
miniVMode.ZIndex = 7
miniVMode.Parent = headerInfoContainer

local pingLbl = Instance.new("TextLabel")
pingLbl.BackgroundTransparency = 1
pingLbl.Size = UDim2.fromOffset(40, 24)
pingLbl.Font = Enum.Font.GothamBlack
pingLbl.Text = "-- ms"
pingLbl.TextColor3 = C.green
pingLbl.TextSize = 11
pingLbl.TextXAlignment = Enum.TextXAlignment.Center
pingLbl.ZIndex = 7
pingLbl.Parent = headerInfoContainer

local btnContainer = Instance.new("Frame")
btnContainer.AnchorPoint = Vector2.new(1, 0.5)
btnContainer.Position = UDim2.new(1, -20, 0.5, 0)
btnContainer.Size = UDim2.fromOffset(90, 24)
btnContainer.BackgroundTransparency = 1
btnContainer.ZIndex = 5
btnContainer.Parent = header
local btnLayout = Instance.new("UIListLayout", btnContainer)
btnLayout.FillDirection = Enum.FillDirection.Horizontal
btnLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
btnLayout.VerticalAlignment = Enum.VerticalAlignment.Center
btnLayout.Padding = UDim.new(0, 6)

local function createHeaderBtn(text)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(24, 24)
    b.BackgroundColor3 = C.dark
    b.BackgroundTransparency = BG_TRANSPARENCY
    b.Text = text
    b.TextColor3 = C.gray
    b.Font = Enum.Font.GothamBlack
    b.TextSize = 12
    b.AutoButtonColor = false
    b.ZIndex = 6
    b.Parent = btnContainer
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    return b
end

local streamerBtn = createHeaderBtn("S")
local lockBtn = createHeaderBtn("L")
local minBtn = createHeaderBtn("-")

local function paintLock()
    if config.MainLocked then
        lockBtn.TextColor3 = C.bg
        lockBtn.BackgroundColor3 = C.accent
        lockBtn.BackgroundTransparency = 0
    else
        lockBtn.TextColor3 = C.gray
        lockBtn.BackgroundColor3 = C.dark
        lockBtn.BackgroundTransparency = BG_TRANSPARENCY
    end
end
paintLock()
lockBtn.MouseButton1Click:Connect(function()
    config.MainLocked = not config.MainLocked
    paintLock(); saveConfig()
end)

local function paintStreamer()
    if config.StreamerMode then
        streamerBtn.TextColor3 = C.bg
        streamerBtn.BackgroundColor3 = C.accent
        streamerBtn.BackgroundTransparency = 0
    else
        streamerBtn.TextColor3 = C.gray
        streamerBtn.BackgroundColor3 = C.dark
        streamerBtn.BackgroundTransparency = BG_TRANSPARENCY
    end
end
paintStreamer()
streamerBtn.MouseButton1Click:Connect(function()
    config.StreamerMode = not config.StreamerMode
    paintStreamer(); refreshStreamerMasks(); saveConfig()
end)

-- ============ BODY ============
local body = Instance.new("Frame")
body.BackgroundTransparency = 1
body.Size = UDim2.new(1, 0, 0, 0)
body.AutomaticSize = Enum.AutomaticSize.Y
body.LayoutOrder = 2
body.Parent = main

local bodyLayout = Instance.new("UIListLayout", body)
bodyLayout.FillDirection = Enum.FillDirection.Horizontal
bodyLayout.Padding = UDim.new(0, 12)
bodyLayout.SortOrder = Enum.SortOrder.LayoutOrder

local bodyPad = Instance.new("UIPadding", body)
bodyPad.PaddingLeft = UDim.new(0, 16)
bodyPad.PaddingRight = UDim.new(0, 16)
bodyPad.PaddingTop = UDim.new(0, 8)
bodyPad.PaddingBottom = UDim.new(0, 16)

-- ============ SIDEBAR ============
local sidebar = Instance.new("Frame")
sidebar.LayoutOrder = 1
sidebar.Size = UDim2.new(0, 80, 0, 0)
sidebar.AutomaticSize = Enum.AutomaticSize.Y
sidebar.BackgroundColor3 = C.dark
sidebar.BackgroundTransparency = BG_TRANSPARENCY
sidebar.ZIndex = 3
sidebar.Parent = body
Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 14)

local sidebarLayout = Instance.new("UIListLayout", sidebar)
sidebarLayout.FillDirection = Enum.FillDirection.Vertical
sidebarLayout.Padding = UDim.new(0, 8)
sidebarLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
sidebarLayout.VerticalAlignment = Enum.VerticalAlignment.Top

local sidebarPadding = Instance.new("UIPadding", sidebar)
sidebarPadding.PaddingTop = UDim.new(0, 12)
sidebarPadding.PaddingBottom = UDim.new(0, 12)

local tabButtons = {}
local tabFrames = {}
local TABS = { 
    { Name = "DASHBOARD", Label = "Main" },
    { Name = "WALK", Label = "Walk" },
    { Name = "THEME", Label = "UI" }
}

local function switchTab(name)
    activeTab = name
    for tabName, btn in pairs(tabButtons) do
        local on = (tabName == name)
        btn.BackgroundColor3 = on and C.accent or C.dark
        btn.BackgroundTransparency = on and 0 or 1
        btn.TextColor3 = on and C.white or C.gray
    end
    for tabName, frame in pairs(tabFrames) do
        frame.Visible = (tabName == name)
    end
end

for i, tabInfo in ipairs(TABS) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -16, 0, 48)
    b.BackgroundColor3 = C.dark
    b.BackgroundTransparency = 1
    b.Text = tabInfo.Label
    b.TextColor3 = C.gray
    b.TextSize = 11
    b.Font = Enum.Font.GothamBold
    b.AutoButtonColor = false
    b.LayoutOrder = i
    b.ZIndex = 4
    b.Parent = sidebar
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 10)
    b.MouseButton1Click:Connect(function() switchTab(tabInfo.Name) end)
    tabButtons[tabInfo.Name] = b
end

-- ============ CONTENT ============
local content = Instance.new("Frame")
content.LayoutOrder = 2
content.BackgroundTransparency = 1
content.Size = UDim2.new(1, -80 - 12, 0, 0) 
content.AutomaticSize = Enum.AutomaticSize.Y 
content.ZIndex = 2
content.Parent = body

local contentLayout = Instance.new("UIListLayout", content)
contentLayout.Padding = UDim.new(0, 12)
contentLayout.SortOrder = Enum.SortOrder.LayoutOrder
contentLayout.VerticalAlignment = Enum.VerticalAlignment.Top

-- ============ CARD BUILDER ============
local function createCard(parent, height)
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, 0, 0, height)
    card.BackgroundColor3 = C.dark
    card.BackgroundTransparency = BG_TRANSPARENCY
    card.ZIndex = 3
    card.Parent = parent
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 12)
    local stroke = Instance.new("UIStroke", card)
    stroke.Color = C.stroke
    stroke.Thickness = 1
    stroke.Transparency = 0.4
    return card, stroke
end

local function cardTitle(card, text, y)
    local lbl = Instance.new("TextLabel")
    lbl.BackgroundTransparency = 1
    lbl.Position = UDim2.new(0, 14, 0, y or 8)
    lbl.Size = UDim2.new(1, -28, 0, 14)
    lbl.Font = Enum.Font.GothamBold
    lbl.Text = text
    lbl.TextColor3 = C.gray
    lbl.TextSize = 10
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 5
    lbl.Parent = card
    return lbl
end

-- ============ TAB: DASHBOARD ============
local tabMain = Instance.new("Frame")
tabMain.BackgroundTransparency = 1
tabMain.Size = UDim2.new(1, 0, 0, 0)
tabMain.AutomaticSize = Enum.AutomaticSize.Y
tabMain.Visible = true
tabMain.ZIndex = 2
tabMain.Parent = content
tabFrames.DASHBOARD = tabMain

local mainTabLayout = Instance.new("UIListLayout", tabMain)
mainTabLayout.Padding = UDim.new(0, 12)
mainTabLayout.SortOrder = Enum.SortOrder.LayoutOrder
mainTabLayout.VerticalAlignment = Enum.VerticalAlignment.Top

-- Power card
local powerCard, powerStroke = createCard(tabMain, 100)
powerCard.LayoutOrder = 1
cardTitle(powerCard, "PACKET POWER")

local modes = {"LOW", "MED", "HIGH"}
local modeBtns = {}
local modeContainer = Instance.new("Frame")
modeContainer.Position = UDim2.new(0, 12, 0, 32)
modeContainer.Size = UDim2.new(1, -24, 0, 56)
modeContainer.BackgroundTransparency = 1
modeContainer.ZIndex = 5
modeContainer.Parent = powerCard

local modeBtnLayout = Instance.new("UIListLayout", modeContainer)
modeBtnLayout.FillDirection = Enum.FillDirection.Horizontal
modeBtnLayout.Padding = UDim.new(0, 6)
modeBtnLayout.VerticalAlignment = Enum.VerticalAlignment.Center

for i, m in ipairs(modes) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1/3, -4, 1, 0)
    b.BackgroundColor3 = C.input
    b.BackgroundTransparency = BG_TRANSPARENCY
    b.BorderSizePixel = 0
    b.Text = m
    b.TextColor3 = C.gray
    b.TextSize = 10
    b.Font = Enum.Font.GothamBlack
    b.AutoButtonColor = false
    b.LayoutOrder = i
    b.ZIndex = 6
    b.Parent = modeContainer
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)

    b.MouseButton1Click:Connect(function()
        config.PowerMode = m
        for name, btn in pairs(modeBtns) do
            local on = (name == m)
            btn.BackgroundColor3 = on and C.accent or C.input
            btn.BackgroundTransparency = on and 0 or BG_TRANSPARENCY
            btn.TextColor3 = on and C.white or C.gray
        end
        miniPowerMode.Text = m
        saveConfig()
    end)
    modeBtns[m] = b
end

-- Keybind card
local keyCard, keyStroke = createCard(tabMain, 54)
keyCard.LayoutOrder = 2
local keyLbl = Instance.new("TextLabel")
keyLbl.Position = UDim2.new(0, 14, 0, 0)
keyLbl.Size = UDim2.new(0, 100, 1, 0)
keyLbl.BackgroundTransparency = 1
keyLbl.Text = "Keybind"
keyLbl.TextColor3 = C.white
keyLbl.TextSize = 12
keyLbl.Font = Enum.Font.GothamBold
keyLbl.TextXAlignment = Enum.TextXAlignment.Left
keyLbl.ZIndex = 5
keyLbl.Parent = keyCard

local keyBtn = Instance.new("TextButton")
keyBtn.AnchorPoint = Vector2.new(1, 0.5)
keyBtn.Position = UDim2.new(1, -12, 0.5, 0)
keyBtn.Size = UDim2.fromOffset(72, 28)
keyBtn.BackgroundColor3 = C.input
keyBtn.BackgroundTransparency = BG_TRANSPARENCY
keyBtn.Text = config.Keybind
keyBtn.TextColor3 = C.white
keyBtn.TextSize = 11
keyBtn.Font = Enum.Font.GothamBlack
keyBtn.AutoButtonColor = false
keyBtn.ZIndex = 5
keyBtn.Parent = keyCard
Instance.new("UICorner", keyBtn).CornerRadius = UDim.new(0, 8)

local listening = false
local listenConn = nil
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

-- Mode card
local modeCard, modeStroke = createCard(tabMain, 54)
modeCard.LayoutOrder = 3
local modeTitle2 = Instance.new("TextLabel")
modeTitle2.Position = UDim2.new(0, 14, 0, 0)
modeTitle2.Size = UDim2.new(0, 100, 1, 0)
modeTitle2.BackgroundTransparency = 1
modeTitle2.Text = "MODE"
modeTitle2.TextColor3 = C.white
modeTitle2.TextSize = 12
modeTitle2.Font = Enum.Font.GothamBold
modeTitle2.TextXAlignment = Enum.TextXAlignment.Left
modeTitle2.ZIndex = 5
modeTitle2.Parent = modeCard

local modeHold = Instance.new("Frame")
modeHold.AnchorPoint = Vector2.new(1, 0.5)
modeHold.Position = UDim2.new(1, -14, 0.5, 0)
modeHold.Size = UDim2.new(0, 104, 0, 28)
modeHold.BackgroundTransparency = 1
modeHold.ZIndex = 5
modeHold.Parent = modeCard
local modeLay = Instance.new("UIListLayout", modeHold)
modeLay.FillDirection = Enum.FillDirection.Horizontal
modeLay.HorizontalAlignment = Enum.HorizontalAlignment.Right
modeLay.VerticalAlignment = Enum.VerticalAlignment.Center
modeLay.Padding = UDim.new(0, 6)

local modeChips = {}
local function refreshModeChips()
    for name, b in pairs(modeChips) do
        local on = (name == config.Mode)
        b.BackgroundColor3 = on and C.accent or C.input
        b.BackgroundTransparency = on and 0 or BG_TRANSPARENCY
        b.TextColor3 = on and C.white or C.gray
    end
    miniVMode.Text = config.Mode
end

for i, name in ipairs({ "V1", "V2" }) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(50, 24)
    b.BackgroundColor3 = C.input
    b.BackgroundTransparency = BG_TRANSPARENCY
    b.Text = name
    b.Font = Enum.Font.GothamBold
    b.TextSize = 10
    b.TextColor3 = C.gray
    b.AutoButtonColor = false
    b.LayoutOrder = i
    b.ZIndex = 6
    b.Parent = modeHold
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    b.MouseButton1Click:Connect(function()
        config.Mode = name
        refreshModeChips(); saveConfig()
    end)
    modeChips[name] = b
end

-- ============ TAB: WALK ============
local tabWalk = Instance.new("Frame")
tabWalk.BackgroundTransparency = 1
tabWalk.Size = UDim2.new(1, 0, 0, 0)
tabWalk.AutomaticSize = Enum.AutomaticSize.Y
tabWalk.Visible = false
tabWalk.ZIndex = 2
tabWalk.Parent = content
tabFrames.WALK = tabWalk

local walkLayout = Instance.new("UIListLayout", tabWalk)
walkLayout.Padding = UDim.new(0, 12)
walkLayout.SortOrder = Enum.SortOrder.LayoutOrder

local walkSetCard, walkSetStroke = createCard(tabWalk, 110)
walkSetCard.LayoutOrder = 1
cardTitle(walkSetCard, "WALK SETTINGS")

local function makeInput(parent, x, y, w, text, placeholder)
    local b = Instance.new("TextBox")
    b.Position = UDim2.new(0, x, 0, y)
    b.Size = UDim2.new(0, w, 0, 34)
    b.BackgroundColor3 = C.input
    b.BackgroundTransparency = BG_TRANSPARENCY
    b.Text = text
    b.PlaceholderText = placeholder
    b.Font = Enum.Font.GothamBold
    b.TextSize = 12
    b.TextColor3 = C.white
    b.PlaceholderColor3 = C.gray
    b.ClearTextOnFocus = false
    b.ZIndex = 5
    b.Parent = parent
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    return b
end

local studsLbl = Instance.new("TextLabel")
studsLbl.Position = UDim2.new(0, 14, 0, 32)
studsLbl.Size = UDim2.new(0, 60, 0, 14)
studsLbl.BackgroundTransparency = 1
studsLbl.Text = "STUDS"
studsLbl.TextColor3 = C.gray
studsLbl.TextSize = 9
studsLbl.Font = Enum.Font.GothamBold
studsLbl.TextXAlignment = Enum.TextXAlignment.Left
studsLbl.ZIndex = 5
studsLbl.Parent = walkSetCard

local delayLbl = Instance.new("TextLabel")
delayLbl.Position = UDim2.new(0.5, 8, 0, 32)
delayLbl.Size = UDim2.new(0, 60, 0, 14)
delayLbl.BackgroundTransparency = 1
delayLbl.Text = "DELAY"
delayLbl.TextColor3 = C.gray
delayLbl.TextSize = 9
delayLbl.Font = Enum.Font.GothamBold
delayLbl.TextXAlignment = Enum.TextXAlignment.Left
delayLbl.ZIndex = 5
delayLbl.Parent = walkSetCard

local studsBox = makeInput(walkSetCard, 14, 52, (GUI_W - 140) / 2 - 18, tostring(config.CFrameStuds), "studs")
local walkDelayBox = makeInput(walkSetCard, (GUI_W - 140) / 2 + 2, 52, (GUI_W - 140) / 2 - 18, tostring(config.CFrameDelay), "delay")

studsBox.FocusLost:Connect(function()
    local v = tonumber(studsBox.Text) or config.CFrameStuds
    config.CFrameStuds = math.clamp(math.floor(v), 1, 100)
    studsBox.Text = tostring(config.CFrameStuds)
    saveConfig()
end)
walkDelayBox.FocusLost:Connect(function()
    local v = tonumber(walkDelayBox.Text) or config.CFrameDelay
    config.CFrameDelay = math.clamp(v, 0.01, 60)
    walkDelayBox.Text = tostring(config.CFrameDelay)
    saveConfig()
end)
registerStreamerBox(studsBox, function() return config.CFrameStuds end)
registerStreamerBox(walkDelayBox, function() return config.CFrameDelay end)

local walkTogCard, walkTogStroke = createCard(tabWalk, 80)
walkTogCard.LayoutOrder = 2
cardTitle(walkTogCard, "CFRAME WALK")

local walkToggle = Instance.new("TextButton")
walkToggle.Position = UDim2.new(0, 12, 0, 28)
walkToggle.Size = UDim2.new(1, -24, 0, 40)
walkToggle.BackgroundColor3 = C.input
walkToggle.BackgroundTransparency = BG_TRANSPARENCY
walkToggle.Text = "WALK: OFF"
walkToggle.TextColor3 = C.gray
walkToggle.TextSize = 13
walkToggle.Font = Enum.Font.GothamBlack
walkToggle.AutoButtonColor = false
walkToggle.ZIndex = 5
walkToggle.Parent = walkTogCard
Instance.new("UICorner", walkToggle).CornerRadius = UDim.new(0, 10)

-- ============ TAB: THEME ============
local tabTheme = Instance.new("Frame")
tabTheme.BackgroundTransparency = 1
tabTheme.Size = UDim2.new(1, 0, 0, 0)
tabTheme.AutomaticSize = Enum.AutomaticSize.Y
tabTheme.Visible = false
tabTheme.ZIndex = 2
tabTheme.Parent = content
tabFrames.THEME = tabTheme

local themeLayout = Instance.new("UIListLayout", tabTheme)
themeLayout.Padding = UDim.new(0, 12)
themeLayout.SortOrder = Enum.SortOrder.LayoutOrder

local themeCard, themeStroke = createCard(tabTheme, 130)
themeCard.LayoutOrder = 1
cardTitle(themeCard, "COLOR THEME")

local chipHold = Instance.new("Frame")
chipHold.Position = UDim2.new(0, 12, 0, 28)
chipHold.Size = UDim2.new(1, -24, 1, -40)
chipHold.BackgroundTransparency = 1
chipHold.ZIndex = 5
chipHold.Parent = themeCard

local chipGrid = Instance.new("UIGridLayout", chipHold)
chipGrid.CellSize = UDim2.new(0.5, -4, 0.5, -4)
chipGrid.CellPadding = UDim2.new(0, 8, 0, 8)
chipGrid.SortOrder = Enum.SortOrder.LayoutOrder

local themeChips = {}
local themeLabels = {} -- FIX: lưu label trực tiếp, tránh InstanceHandle
local function refreshThemeChips()
    for name, btn in pairs(themeChips) do
        local on = (name == config.ThemeName)
        local color = THEME_COLORS[name]
        
        local stroke = btn:FindFirstChildOfClass("UIStroke")
        if stroke then
            stroke.Transparency = on and 0 or 1
            stroke.Color = Color3.new(1,1,1)
        end
        
        btn.BackgroundColor3 = on and C.dark or C.input
        btn.BackgroundTransparency = on and 0 or BG_TRANSPARENCY
        btn.TextColor3 = on and Color3.new(1,1,1) or C.gray
        
        local dot = btn:FindFirstChild("Dot")
        if dot then
            dot.BackgroundColor3 = color
            dot.BackgroundTransparency = on and 0 or 0.3
        end

        -- FIX: cập nhật label qua bảng trực tiếp
        local lbl = themeLabels[name]
        if lbl then
            lbl.TextColor3 = on and C.white or C.gray
        end
    end
end

for i, name in ipairs(THEME_ORDER) do
    local b = Instance.new("TextButton")
    b.BackgroundColor3 = C.input
    b.BackgroundTransparency = BG_TRANSPARENCY
    b.Text = ""
    b.AutoButtonColor = false
    b.LayoutOrder = i
    b.ZIndex = 6
    b.Parent = chipHold
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    
    local stroke = Instance.new("UIStroke", b)
    stroke.Color = Color3.new(1,1,1)
    stroke.Thickness = 1.5
    stroke.Transparency = 1

    local dot = Instance.new("Frame")
    dot.Name = "Dot"
    dot.AnchorPoint = Vector2.new(0, 0.5)
    dot.Position = UDim2.new(0, 8, 0.5, 0)
    dot.Size = UDim2.fromOffset(12, 12)
    dot.BackgroundColor3 = THEME_COLORS[name]
    dot.ZIndex = 7
    dot.Parent = b
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Position = UDim2.new(0, 24, 0, 0)
    label.Size = UDim2.new(1, -24, 1, 0)
    label.Text = name
    label.TextColor3 = C.gray
    label.Font = Enum.Font.GothamBold
    label.TextSize = 10
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 7
    label.Parent = b

    -- FIX: lưu trực tiếp label, không dùng Attribute
    themeLabels[name] = label
    themeChips[name] = b
end

local scaleCard, scaleStroke = createCard(tabTheme, 80)
scaleCard.LayoutOrder = 2
cardTitle(scaleCard, "UI SCALE")

local sliderBg = Instance.new("Frame")
sliderBg.Position = UDim2.new(0, 14, 0, 36)
sliderBg.Size = UDim2.new(1, -80, 0, 6)
sliderBg.BackgroundColor3 = C.input
sliderBg.BackgroundTransparency = BG_TRANSPARENCY
sliderBg.ZIndex = 5
sliderBg.Parent = scaleCard
Instance.new("UICorner", sliderBg).CornerRadius = UDim.new(1, 0)

local sliderFill = Instance.new("Frame")
sliderFill.Size = UDim2.new((config.UIScale - 0.7) / 0.6, 0, 1, 0)
sliderFill.BackgroundColor3 = C.accent
sliderFill.BorderSizePixel = 0
sliderFill.ZIndex = 6
sliderFill.Parent = sliderBg
Instance.new("UICorner", sliderFill).CornerRadius = UDim.new(1, 0)

local sliderBtn = Instance.new("Frame")
sliderBtn.AnchorPoint = Vector2.new(0.5, 0.5)
sliderBtn.Position = UDim2.new(1, 0, 0.5, 0)
sliderBtn.Size = UDim2.fromOffset(12, 12)
sliderBtn.BackgroundColor3 = C.white
sliderBtn.ZIndex = 7
sliderBtn.Parent = sliderFill
Instance.new("UICorner", sliderBtn).CornerRadius = UDim.new(1, 0)

local scaleBox = Instance.new("TextBox")
scaleBox.AnchorPoint = Vector2.new(1, 0.5)
scaleBox.Position = UDim2.new(1, -14, 0.5, -2)
scaleBox.Size = UDim2.fromOffset(48, 24)
scaleBox.BackgroundColor3 = C.input
scaleBox.BackgroundTransparency = BG_TRANSPARENCY
scaleBox.Text = tostring(math.floor(config.UIScale * 100))
scaleBox.PlaceholderText = "%"
scaleBox.Font = Enum.Font.GothamBold
scaleBox.TextSize = 11
scaleBox.TextColor3 = C.white
scaleBox.ZIndex = 5
scaleBox.Parent = scaleCard
Instance.new("UICorner", scaleBox).CornerRadius = UDim.new(0, 6)

local sliderDragging = false
local function updateScaleFromSlider()
    local pct = math.clamp(sliderFill.Size.X.Scale, 0, 1)
    local newScale = 0.7 + (pct * 0.6)
    uiScaleObj.Scale = newScale
    config.UIScale = newScale
    scaleBox.Text = tostring(math.floor(newScale * 100))
    saveConfig()
end

sliderBg.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        sliderDragging = true
        local mouseX = UserInputService:GetMouseLocation().X
        local relX = math.clamp((mouseX - sliderBg.AbsolutePosition.X) / sliderBg.AbsoluteSize.X, 0, 1)
        sliderFill.Size = UDim2.new(relX, 0, 1, 0)
        updateScaleFromSlider()
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if not sliderDragging then return end
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        local mouseX = UserInputService:GetMouseLocation().X
        local relX = math.clamp((mouseX - sliderBg.AbsolutePosition.X) / sliderBg.AbsoluteSize.X, 0, 1)
        sliderFill.Size = UDim2.new(relX, 0, 1, 0)
        updateScaleFromSlider()
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        sliderDragging = false
    end
end)

scaleBox.FocusLost:Connect(function()
    local num = tonumber(scaleBox.Text)
    if num then
        num = math.clamp(num, 70, 130)
        local newScale = num / 100
        uiScaleObj.Scale = newScale
        config.UIScale = newScale
        sliderFill.Size = UDim2.new((newScale - 0.7) / 0.6, 0, 1, 0)
    else
        num = math.floor(config.UIScale * 100)
    end
    scaleBox.Text = tostring(num)
    saveConfig()
end)

-- ============ BOTTOM CONTAINER ============
local bottomContainer = Instance.new("Frame")
bottomContainer.LayoutOrder = 3
bottomContainer.Size = UDim2.new(1, -32, 0, 68)
bottomContainer.BackgroundTransparency = 1
bottomContainer.ZIndex = 4
bottomContainer.Parent = main

local startBtn = Instance.new("TextButton")
startBtn.AnchorPoint = Vector2.new(0, 0.5)
startBtn.Position = UDim2.new(0, 0, 0.5, 0)
startBtn.Size = UDim2.new(1, 0, 1, -12)
startBtn.BackgroundColor3 = C.accent
startBtn.Text = "START"
startBtn.TextColor3 = C.white
startBtn.TextSize = 15
startBtn.Font = Enum.Font.GothamBlack
startBtn.AutoButtonColor = false
startBtn.ZIndex = 4
startBtn.Parent = bottomContainer
Instance.new("UICorner", startBtn).CornerRadius = UDim.new(1, 0)
local startStroke = Instance.new("UIStroke", startBtn)
startStroke.Color = C.white
startStroke.Thickness = 1.5
startStroke.Transparency = 0.6

local function updatePingColor(label, pingStr)
    local val = tonumber(pingStr)
    if not val then label.TextColor3 = C.gray
    elseif val < 80 then label.TextColor3 = C.green
    elseif val <= 150 then label.TextColor3 = C.yellow
    else label.TextColor3 = C.red end
end

-- FIX LỖI PING
local lastPingTick = tick()
local function updatePing()
    local ping = "--"
    pcall(function()
        local item = Stats.Network.ServerStatsItem["Data Ping"]
        if item then ping = tostring(math.floor(item:GetValue())) end
    end)
    
    if ping == "--" then
        local now = tick()
        local diff = (now - lastPingTick) * 1000
        lastPingTick = now
        if diff > 0 and diff < 500 then
            ping = tostring(math.floor(diff))
        end
    end

    pingLbl.Text = ping .. " ms"
    updatePingColor(pingLbl, ping)
end

task.spawn(function()
    while screenGui.Parent do
        updatePing()
        task.wait(1)
    end
end)

-- ============ APPLY THEME ============
local function applyTheme()
    main.BackgroundColor3 = C.bg
    mainStroke.Color = C.stroke
    topGlow.BackgroundColor3 = C.accent

    logoDot.BackgroundColor3 = C.accent
    logoInner.BackgroundColor3 = C.bg
    subtitle.TextColor3 = C.accent

    sidebar.BackgroundColor3 = C.dark
    for name, btn in pairs(tabButtons) do
        local on = (name == activeTab)
        btn.BackgroundColor3 = on and C.accent or C.dark
        btn.BackgroundTransparency = on and 0 or 1
        btn.TextColor3 = on and C.white or C.gray
    end

    for _, card in ipairs({powerCard, keyCard, modeCard, walkSetCard, walkTogCard, themeCard, scaleCard}) do
        card.BackgroundColor3 = C.dark
        local s = card:FindFirstChildOfClass("UIStroke")
        if s then s.Color = C.stroke end
    end

    modeContainer.BackgroundColor3 = C.input
    keyBtn.BackgroundColor3 = listening and C.dark or C.input
    studsBox.BackgroundColor3 = C.input
    walkDelayBox.BackgroundColor3 = C.input
    sliderBg.BackgroundColor3 = C.input
    scaleBox.BackgroundColor3 = C.input
    
    startBtn.BackgroundColor3 = lagging and C.red or C.accent
    startStroke.Color = lagging and C.red or C.white
    miniPowerMode.TextColor3 = C.accent

    for name, btn in pairs(modeBtns) do
        local on = (name == config.PowerMode)
        btn.BackgroundColor3 = on and C.accent or C.input
        btn.BackgroundTransparency = on and 0 or BG_TRANSPARENCY
        btn.TextColor3 = on and C.white or C.gray
    end

    refreshModeChips() -- Tự động cập nhật màu cho MODE (V1, V2)

    -- FIX: dùng bảng themeLabels, không dùng GetAttribute nữa
    for name, btn in pairs(themeChips) do
        local on = (name == config.ThemeName)
        local lbl = themeLabels[name]
        if lbl then
            lbl.TextColor3 = on and C.white or C.gray
        end
        btn.BackgroundColor3 = on and C.dark or C.input
    end
    refreshThemeChips()

    walkToggle.BackgroundColor3 = config.CFrameEnabled and C.accent or C.input
    walkToggle.BackgroundTransparency = config.CFrameEnabled and 0 or BG_TRANSPARENCY
    walkToggle.TextColor3 = config.CFrameEnabled and C.white or C.gray

    sliderFill.BackgroundColor3 = C.accent
    paintLock()
    paintStreamer()
end

for name, btn in pairs(themeChips) do
    btn.MouseButton1Click:Connect(function()
        config.ThemeName = name
        local col = THEME_COLORS[name]
        C.accent = col
        C.bg = themeBgColor(col)
        C.dark = themeDarkColor(col)
        C.input = themeInputColor(col)
        C.stroke = themeStrokeColor(col)
        applyTheme()
        saveConfig()
    end)
end

-- ============ LOGIC ============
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
        walkToggle.Text = "WALK: ON"
        walkToggle.BackgroundColor3 = C.accent
        walkToggle.BackgroundTransparency = 0
        walkToggle.TextColor3 = C.white
    else
        walkToggle.Text = "WALK: OFF"
        walkToggle.BackgroundColor3 = C.input
        walkToggle.BackgroundTransparency = BG_TRANSPARENCY
        walkToggle.TextColor3 = C.gray
    end
end
local function applyWalkState()
    paintWalk()
    if config.CFrameEnabled and lagging then startCFrameWalk() else stopCFrameWalk() end
end
walkToggle.MouseButton1Click:Connect(function()
    config.CFrameEnabled = not config.CFrameEnabled
    applyWalkState(); saveConfig()
end)

local function paintRunning()
    tween(startBtn, 0.15, { BackgroundColor3 = C.red })
    tween(startStroke, 0.15, { Color = C.red, Transparency = 0.2 })
    startBtn.Text = "STOP"
end
local function paintIdle()
    tween(startBtn, 0.15, { BackgroundColor3 = C.accent })
    tween(startStroke, 0.15, { Color = C.white, Transparency = 0.6 })
    startBtn.Text = "START"
end

local function startLagging()
    if lagging then return end
    if not Event then warn("ZYNX: Event not found.") return end
    local intensity = 100000
    if config.PowerMode == "LOW" then intensity = 70000
    elseif config.PowerMode == "MED" then intensity = 100000
    elseif config.PowerMode == "HIGH" then intensity = 120000 end
    lagging = true
    paintRunning()
    local payload = table.create(intensity, function() end)
    lagThread = task.spawn(function()
        while lagging do
            if Event then pcall(function() Event:FireServer(payload) end) end
            task.wait(0.05)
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
startBtn.MouseButton1Click:Connect(function() if lagging then stopLagging() else startLagging() end end)

UserInputService.InputBegan:Connect(function(input, gp)
    if listening then return end
    local isPad = input.UserInputType.Name:match("^Gamepad%d") ~= nil
    if isPad then
        if input.KeyCode.Name == config.Keybind then
            if lagging then stopLagging() else startLagging() end
        end
    elseif not gp and input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode.Name == config.Keybind then
        if lagging then stopLagging() else startLagging() end
    end
end)

-- ============ MINIMIZE ============
local function applyMinimized()
    if config.Minimized then
        main.Size = UDim2.fromOffset(GUI_W, 0)
        body.Visible = false
        headerInfoContainer.Visible = true
        minBtn.Text = "+"
    else
        body.Visible = true
        headerInfoContainer.Visible = false
        minBtn.Text = "-"
    end
end
minBtn.MouseButton1Click:Connect(function()
    config.Minimized = not config.Minimized
    applyMinimized(); saveConfig()
end)

-- ============ DRAG ============
local dragging, dragStart, startPos, touchIndex = false, nil, nil, nil
local function clampPos(pos)
    local cam = workspace.CurrentCamera
    local vs = cam and cam.ViewportSize or Vector2.new(1920, 1080)
    local inset = GuiService:GetGuiInset()
    local absW = main.AbsoluteSize.X > 0 and main.AbsoluteSize.X or GUI_W
    local absH = main.AbsoluteSize.Y > 0 and main.AbsoluteSize.Y or 480
    local x = math.clamp(pos.X.Offset + pos.X.Scale * vs.X, 0, math.max(0, vs.X - absW))
    local y = math.clamp(pos.Y.Offset + pos.Y.Scale * (vs.Y - inset.Y), 0, math.max(0, vs.Y - inset.Y - absH))
    return UDim2.fromOffset(x, y)
end

header.InputBegan:Connect(function(input)
    if config.MainLocked then return end
    local mousePos = UserInputService:GetMouseLocation()
    for _, btn in ipairs({streamerBtn, lockBtn, minBtn}) do
        local p, s = btn.AbsolutePosition, btn.AbsoluteSize
        if mousePos.X >= p.X and mousePos.X <= p.X + s.X and
           mousePos.Y >= p.Y and mousePos.Y <= p.Y + s.Y then
            return
        end
    end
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
        local p = clampPos(main.Position)
        main.Position = p
        config.MainX = p.X.Offset
        config.MainY = p.Y.Offset
        saveConfig()
    end
end)

-- ============ INIT ============
applyMinimized()
switchTab("DASHBOARD")
paintWalk()
paintIdle()
refreshModeChips()
paintStreamer()
refreshStreamerMasks()

if config.ThemeName == "Purple" then
    local col = THEME_COLORS.Purple
    C.accent = col
    C.bg = themeBgColor(col)
    C.dark = themeDarkColor(col)
    C.input = themeInputColor(col)
    C.stroke = themeStrokeColor(col)
end
applyTheme()

task.defer(function()
    task.wait(0.15)
    local p = clampPos(main.Position)
    main.Position = p
    config.MainX = p.X.Offset
    config.MainY = p.Y.Offset
    saveConfig()
end)