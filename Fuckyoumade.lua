--// VYNX-STYLE DEFENSE Lagger + Packet Power (Delta compatible)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

-- ============ CONFIG ============
local CONFIG_FILE = "defense_lagger_config.json"
local config = {
    HighSpeed = 37,
    LowSpeed = 18.5,
    SwitchDelay = 0.05,
    Intensity = 15000, -- NEW: packet intensity / power
    Keybind = "V",
    BackgroundId = "117448096316677",
    MainX = nil,
    MainY = nil,
}

local function saveConfig()
    if writefile then pcall(function() writefile(CONFIG_FILE, HttpService:JSONEncode(config)) end) end
end
if isfile and isfile(CONFIG_FILE) then
    local ok, data = pcall(function() return HttpService:JSONDecode(readfile(CONFIG_FILE)) end)
    if ok and type(data) == "table" then
        for k, v in pairs(data) do
            if config[k] ~= nil and type(v) == type(config[k]) then config[k] = v end
        end
    end
end

-- ============ COLORS & BACKGROUNDS ============
local C = {
    box = Color3.fromRGB(26, 20, 40),
    dark = Color3.fromRGB(16, 12, 26),
    accent = Color3.fromRGB(175, 95, 255),
    startBtn = Color3.fromRGB(150, 70, 230),
    white = Color3.fromRGB(255, 255, 255),
    gray = Color3.fromRGB(170, 160, 185),
    green = Color3.fromRGB(80, 255, 100),
}

local BG_OPTIONS = {
    { key = "bg1", label = "1", id = "117448096316677" },
    { key = "bg2", label = "2", id = "105743728371175" },
}

local FULL_H, MIN_H = 370, 48 -- grew from 316 -> 370 to fit the new INTENSITY row

-- ============ GUI SETUP (Delta-safe) ============
do
    local old = game:GetService("CoreGui"):FindFirstChild("vyxn lag")
    if old then old:Destroy() end
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "vyxn lag"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
pcall(function() screenGui.Parent = game:GetService("CoreGui") end)
if not screenGui.Parent then screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(240, FULL_H)
main.Position = config.MainX and config.MainY
    and UDim2.fromOffset(config.MainX, config.MainY)
    or UDim2.new(0.5, -120, 0.5, -185)
main.BackgroundColor3 = Color3.fromRGB(15, 10, 25)
main.BorderSizePixel = 0
main.Active = true
main.ClipsDescendants = true
main.Parent = screenGui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)

-- ============ BACKGROUND IMAGE LAYER ============
local bg = Instance.new("ImageLabel")
bg.Name = "VioletteBackground"
bg.Size = UDim2.new(1, 0, 1, 0)
bg.ScaleType = Enum.ScaleType.Crop
bg.BackgroundTransparency = 1
bg.ImageTransparency = 0.15
bg.ImageColor3 = Color3.new(1, 1, 1)
bg.Active = false
bg.ZIndex = 2
bg.Parent = main
Instance.new("UICorner", bg).CornerRadius = UDim.new(0, 14)

local shade = Instance.new("Frame")
shade.Size = UDim2.new(1, 0, 1, 0)
shade.BackgroundColor3 = Color3.fromRGB(10, 5, 20)
shade.BackgroundTransparency = 0.55
shade.BorderSizePixel = 0
shade.Active = false
shade.ZIndex = 3
shade.Parent = main
Instance.new("UICorner", shade).CornerRadius = UDim.new(0, 14)

local PURPLE_REF = Color3.fromRGB(175, 95, 255)
local function bgTintFor(accent)
    local r = accent.R / PURPLE_REF.R
    local g = accent.G / PURPLE_REF.G
    local b = accent.B / PURPLE_REF.B
    local m = math.max(r, g, b, 1e-4)
    return Color3.new(r / m, g / m, b / m)
end

local function applyBackground(id)
    local chosen = tostring(id or "")
    local valid = false
    for _, opt in ipairs(BG_OPTIONS) do
        if opt.id == chosen then
            valid = true
            break
        end
    end
    if not valid then
        chosen = BG_OPTIONS[1].id
    end
    config.BackgroundId = chosen
    bg.Visible = true
    bg.Image = ""
    bg.Image = "rbxassetid://" .. config.BackgroundId
    bg.ImageColor3 = bgTintFor(C.accent)
end
applyBackground(config.BackgroundId)

-- ============ HEADER ============
local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.new(0, 14, 0, 8)
title.Size = UDim2.new(0, 75, 0, 20)
title.Font = Enum.Font.GothamBlack
title.Text = "VYNX"
title.TextColor3 = C.white
title.TextSize = 15
title.TextXAlignment = Enum.TextXAlignment.Left
title.ZIndex = 6
title.Parent = main

local sub = Instance.new("TextLabel")
sub.BackgroundTransparency = 1
sub.Position = UDim2.new(0, 14, 0, 28)
sub.Size = UDim2.new(0, 95, 0, 12)
sub.Font = Enum.Font.GothamBold
sub.Text = "DEFENSE LAGGER"
sub.TextColor3 = C.accent
sub.TextSize = 9
sub.TextXAlignment = Enum.TextXAlignment.Left
sub.ZIndex = 6
sub.Parent = main

local statusPill = Instance.new("TextButton")
statusPill.AnchorPoint = Vector2.new(0.5, 0)
statusPill.Position = UDim2.new(0.54, 0, 0, 10)
statusPill.Size = UDim2.fromOffset(56, 20)
statusPill.BackgroundColor3 = Color3.fromRGB(20, 16, 30)
statusPill.BorderSizePixel = 0
statusPill.Text = "● IDLE"
statusPill.TextColor3 = C.gray
statusPill.TextSize = 10
statusPill.Font = Enum.Font.GothamBlack
statusPill.AutoButtonColor = false
statusPill.ZIndex = 7
statusPill.Parent = main
Instance.new("UICorner", statusPill).CornerRadius = UDim.new(1, 0)

local bgToggleBtn = Instance.new("TextButton")
bgToggleBtn.AnchorPoint = Vector2.new(0, 0)
bgToggleBtn.Position = UDim2.new(0.54, 32, 0, 10)
bgToggleBtn.Size = UDim2.fromOffset(28, 20)
bgToggleBtn.BackgroundColor3 = C.accent
bgToggleBtn.BorderSizePixel = 0
bgToggleBtn.Text = "BG"
bgToggleBtn.TextColor3 = C.white
bgToggleBtn.TextSize = 9
bgToggleBtn.Font = Enum.Font.GothamBlack
bgToggleBtn.AutoButtonColor = false
bgToggleBtn.ZIndex = 7
bgToggleBtn.Parent = main
Instance.new("UICorner", bgToggleBtn).CornerRadius = UDim.new(0, 6)

local minimizeBtn = Instance.new("TextButton")
minimizeBtn.AnchorPoint = Vector2.new(1, 0)
minimizeBtn.Position = UDim2.new(1, -10, 0, 10)
minimizeBtn.Size = UDim2.fromOffset(24, 20)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(20, 16, 30)
minimizeBtn.BorderSizePixel = 0
minimizeBtn.Text = "─"
minimizeBtn.TextColor3 = C.gray
minimizeBtn.TextSize = 14
minimizeBtn.Font = Enum.Font.GothamBlack
minimizeBtn.AutoButtonColor = false
minimizeBtn.ZIndex = 7
minimizeBtn.Parent = main
Instance.new("UICorner", minimizeBtn).CornerRadius = UDim.new(0, 6)

-- ============ BOX HELPERS ============
local contentParts = {}
local function makeBox(yPos, height, labelText)
    local box = Instance.new("Frame")
    box.Position = UDim2.new(0, 12, 0, yPos)
    box.Size = UDim2.new(1, -24, 0, height)
    box.BackgroundColor3 = C.box
    box.BackgroundTransparency = 0.35
    box.BorderSizePixel = 0
    box.ZIndex = 4
    box.Parent = main
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 10)
    table.insert(contentParts, box)

    local lbl = Instance.new("TextLabel")
    lbl.BackgroundTransparency = 1
    lbl.Position = UDim2.new(0, 12, 0, 6)
    lbl.Size = UDim2.new(1, -24, 0, 10)
    lbl.Font = Enum.Font.GothamBold
    lbl.Text = labelText
    lbl.TextColor3 = C.gray
    lbl.TextSize = 8
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 6
    lbl.Parent = box
    return box
end

local function bigVal(box, text)
    local v = Instance.new("TextLabel")
    v.BackgroundTransparency = 1
    v.Position = UDim2.new(0, 12, 0, 18)
    v.Size = UDim2.new(1, -24, 0, 18)
    v.Font = Enum.Font.GothamBlack
    v.Text = text
    v.TextColor3 = C.white
    v.TextSize = 14
    v.TextXAlignment = Enum.TextXAlignment.Left
    v.ZIndex = 6
    v.Parent = box
    return v
end

local function stepBtn(parent, txt, xOff)
    local b = Instance.new("TextButton")
    b.AnchorPoint = Vector2.new(1, 0.5)
    b.Position = UDim2.new(1, xOff, 0.5, 6)
    b.Size = UDim2.fromOffset(24, 24)
    b.BackgroundColor3 = C.accent
    b.BorderSizePixel = 0
    b.Text = txt
    b.TextColor3 = C.white
    b.TextSize = 14
    b.Font = Enum.Font.GothamBlack
    b.AutoButtonColor = false
    b.ZIndex = 7
    b.Parent = parent
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    return b
end

-- ============ ROWS ============
local hsBox = makeBox(48, 48, "HIGH SPEED")
local hsVal = bigVal(hsBox, tostring(config.HighSpeed))
local hsMinus = stepBtn(hsBox, "-", -42)
local hsPlus = stepBtn(hsBox, "+", -12)

local lsBox = makeBox(102, 48, "LOW SPEED")
local lsVal = bigVal(lsBox, tostring(config.LowSpeed))
local lsMinus = stepBtn(lsBox, "-", -42)
local lsPlus = stepBtn(lsBox, "+", -12)

-- NEW: INTENSITY row (power) directly under LOW SPEED
local itBox = makeBox(156, 48, "INTENSITY (POWER)")
local itVal = bigVal(itBox, tostring(config.Intensity))
local itMinus = stepBtn(itBox, "-", -42)
local itPlus = stepBtn(itBox, "+", -12)

local dlBox = makeBox(210, 48, "SWITCH DELAY (S)")
local dlVal = bigVal(dlBox, tostring(config.SwitchDelay))
local dlMinus = stepBtn(dlBox, "-", -42)
local dlPlus = stepBtn(dlBox, "+", -12)

-- keybind row
local kbBox = makeBox(264, 36, "KEYBIND")
local keyBtn = Instance.new("TextButton")
keyBtn.AnchorPoint = Vector2.new(1, 0.5)
keyBtn.Position = UDim2.new(1, -12, 0.5, 0)
keyBtn.Size = UDim2.fromOffset(40, 22)
keyBtn.BackgroundColor3 = C.accent
keyBtn.BorderSizePixel = 0
keyBtn.Text = config.Keybind
keyBtn.TextColor3 = C.white
keyBtn.TextSize = 10
keyBtn.Font = Enum.Font.GothamBlack
keyBtn.AutoButtonColor = false
keyBtn.ZIndex = 7
keyBtn.Parent = kbBox
Instance.new("UICorner", keyBtn).CornerRadius = UDim.new(0, 7)

local listening, listenConn = false, nil
keyBtn.MouseButton1Click:Connect(function()
    if listening then
        if listenConn then listenConn:Disconnect(); listenConn = nil end
        listening = false
        keyBtn.Text = config.Keybind
        return
    end
    listening = true
    keyBtn.Text = "..."
    listenConn = UserInputService.InputBegan:Connect(function(input)
        if not listening then return end
        if input.UserInputType == Enum.UserInputType.Keyboard then
            if input.KeyCode ~= Enum.KeyCode.Escape and input.KeyCode ~= Enum.KeyCode.Unknown then
                config.Keybind = input.KeyCode.Name
                saveConfig()
            end
            listening = false
            keyBtn.Text = config.Keybind
            if listenConn then listenConn:Disconnect(); listenConn = nil end
        end
    end)
end)

-- ============ BACKGROUND PICKER POPOVER ============
local bgPicker = Instance.new("Frame")
bgPicker.Position = UDim2.new(0.54, 10, 0, 34)
bgPicker.Size = UDim2.fromOffset(82, 46)
bgPicker.BackgroundColor3 = C.dark
bgPicker.BackgroundTransparency = 0.1
bgPicker.BorderSizePixel = 0
bgPicker.Visible = false
bgPicker.ZIndex = 10
bgPicker.Parent = main
Instance.new("UICorner", bgPicker).CornerRadius = UDim.new(0, 10)

local pickerStroke = Instance.new("UIStroke", bgPicker)
pickerStroke.Color = C.accent
pickerStroke.Thickness = 1.2

local bgButtons = Instance.new("Frame")
bgButtons.Position = UDim2.new(0, 6, 0, 6)
bgButtons.Size = UDim2.new(1, -12, 1, -12)
bgButtons.BackgroundTransparency = 1
bgButtons.BorderSizePixel = 0
bgButtons.Active = false
bgButtons.ZIndex = 11
bgButtons.Parent = bgPicker

local layout = Instance.new("UIListLayout", bgButtons)
layout.FillDirection = Enum.FillDirection.Horizontal
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.VerticalAlignment = Enum.VerticalAlignment.Center
layout.Padding = UDim.new(0, 6)

local bgBtnRefs = {}
local function refreshBgButtons()
    for _, e in ipairs(bgBtnRefs) do
        local sel = (e.id == (config.BackgroundId or ""))
        e.stroke.Color = sel and C.accent or Color3.fromRGB(55, 55, 65)
        e.stroke.Thickness = sel and 1.8 or 1
        e.lbl.TextColor3 = sel and C.white or C.gray
    end
end

for _, opt in ipairs(BG_OPTIONS) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.fromOffset(30, 32)
    btn.BackgroundColor3 = Color3.fromRGB(12, 12, 14)
    btn.BorderSizePixel = 0
    btn.Text = ""
    btn.AutoButtonColor = false
    btn.Active = true
    btn.ZIndex = 12
    btn.Parent = bgButtons
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

    local stroke = Instance.new("UIStroke", btn)
    stroke.Color = Color3.fromRGB(55, 55, 65)
    stroke.Thickness = 1
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    local thumb = Instance.new("ImageLabel", btn)
    thumb.Size = UDim2.new(1, 0, 1, 0)
    thumb.BackgroundTransparency = 1
    thumb.Image = "rbxassetid://" .. opt.id
    thumb.ScaleType = Enum.ScaleType.Crop
    thumb.Active = false
    thumb.ZIndex = 12
    Instance.new("UICorner", thumb).CornerRadius = UDim.new(0, 8)

    local lbl = Instance.new("TextLabel", btn)
    lbl.Size = UDim2.new(1, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = opt.label
    lbl.TextColor3 = C.white
    lbl.TextSize = 11
    lbl.Font = Enum.Font.GothamBlack
    lbl.Active = false
    lbl.ZIndex = 13

    btn.MouseButton1Click:Connect(function()
        applyBackground(opt.id)
        refreshBgButtons()
        saveConfig()
        bgPicker.Visible = false
    end)

    bgBtnRefs[#bgBtnRefs + 1] = { id = opt.id, stroke = stroke, lbl = lbl }
end
refreshBgButtons()

bgToggleBtn.MouseButton1Click:Connect(function()
    bgPicker.Visible = not bgPicker.Visible
end)

-- ============ START BUTTON ============
local startBtn = Instance.new("TextButton")
startBtn.Position = UDim2.new(0, 12, 0, 310) -- moved down to make room
startBtn.Size = UDim2.new(1, -24, 0, 44)
startBtn.BackgroundColor3 = C.startBtn
startBtn.BorderSizePixel = 0
startBtn.Text = "START"
startBtn.TextColor3 = C.white
startBtn.TextSize = 16
startBtn.Font = Enum.Font.GothamBlack
startBtn.AutoButtonColor = false
startBtn.ZIndex = 6
startBtn.Parent = main
Instance.new("UICorner", startBtn).CornerRadius = UDim.new(0, 12)
table.insert(contentParts, startBtn)

-- ============ THEME HOOKS ============
local function applyAccent(col)
    C.accent = col
    sub.TextColor3 = col
    hsMinus.BackgroundColor3 = col
    hsPlus.BackgroundColor3 = col
    lsMinus.BackgroundColor3 = col
    lsPlus.BackgroundColor3 = col
    itMinus.BackgroundColor3 = col
    itPlus.BackgroundColor3 = col
    dlMinus.BackgroundColor3 = col
    dlPlus.BackgroundColor3 = col
    keyBtn.BackgroundColor3 = col
    bgToggleBtn.BackgroundColor3 = col
    pickerStroke.Color = col
    bgPicker.BackgroundColor3 = C.dark
    if bg and bg.Parent and bg.Visible and bg.Image ~= "" then
        TweenService:Create(bg, TweenInfo.new(0.25, Enum.EasingStyle.Quad), { ImageColor3 = bgTintFor(col) }):Play()
    end
    refreshBgButtons()
end

-- ============ STEP LOGIC ============
hsMinus.MouseButton1Click:Connect(function() config.HighSpeed = math.clamp(config.HighSpeed - 1, 1, 500) hsVal.Text = tostring(config.HighSpeed) saveConfig() end)
hsPlus.MouseButton1Click:Connect(function() config.HighSpeed = math.clamp(config.HighSpeed + 1, 1, 500) hsVal.Text = tostring(config.HighSpeed) saveConfig() end)
lsMinus.MouseButton1Click:Connect(function() config.LowSpeed = math.clamp(config.LowSpeed - 1, 1, 500) lsVal.Text = tostring(config.LowSpeed) saveConfig() end)
lsPlus.MouseButton1Click:Connect(function() config.LowSpeed = math.clamp(config.LowSpeed + 1, 1, 500) lsVal.Text = tostring(config.LowSpeed) saveConfig() end)

-- INTENSITY steps by 1000 like the violette packet power card [2]
itMinus.MouseButton1Click:Connect(function() config.Intensity = math.clamp(config.Intensity - 1000, 1, 1000000) itVal.Text = tostring(config.Intensity) saveConfig() end)
itPlus.MouseButton1Click:Connect(function() config.Intensity = math.clamp(config.Intensity + 1000, 1, 1000000) itVal.Text = tostring(config.Intensity) saveConfig() end)

dlMinus.MouseButton1Click:Connect(function() config.SwitchDelay = math.clamp(math.floor((config.SwitchDelay - 0.01)*100)/100, 0.01, 0.5) dlVal.Text = tostring(config.SwitchDelay) saveConfig() end)
dlPlus.MouseButton1Click:Connect(function() config.SwitchDelay = math.clamp(math.floor((config.SwitchDelay + 0.01)*100)/100, 0.01, 0.5) dlVal.Text = tostring(config.SwitchDelay) saveConfig() end)

-- ============ PACKET EVENT FETCHING ============
local Event
do
    local ok, net = pcall(function()
        local pkgs = ReplicatedStorage:WaitForChild("Packages", 5)
        return pkgs and pkgs:WaitForChild("Net", 5)
    end)
    if ok and net then
        local kids = net:GetChildren()
        Event = kids[6]
    end
end

-- ============ DEFENSE + PACKET LOGIC ============
local active, heartbeatConn, lastRootPos = false, nil, nil
local lagThread = nil

local function defend()
    local char = LocalPlayer.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not root or not hum then return end
    pcall(function() root:SetNetworkOwner(LocalPlayer) end)
    if hum.WalkSpeed >= config.HighSpeed - 1 then
        hum.WalkSpeed = config.LowSpeed
    else
        hum.WalkSpeed = config.HighSpeed
    end
    if lastRootPos and (root.Position - lastRootPos).Magnitude > 15 then
        root.CFrame = lastRootPos
    end
    lastRootPos = root.Position
end

local function paintRunning()
    TweenService:Create(startBtn, TweenInfo.new(0.15), {BackgroundColor3 = C.green}):Play()
    startBtn.Text = "STOP"
    statusPill.Text = "● ACTIVE"
    statusPill.TextColor3 = C.green
end
local function paintIdle()
    TweenService:Create(startBtn, TweenInfo.new(0.15), {BackgroundColor3 = C.startBtn}):Play()
    startBtn.Text = "START"
    statusPill.Text = "● IDLE"
    statusPill.TextColor3 = C.gray
end

local function startDefense()
    if active then return end
    active = true
    paintRunning()
    heartbeatConn = RunService.Heartbeat:Connect(defend)

    -- packet flood using current intensity [2]
    if Event then
        lagThread = task.spawn(function()
            local lastInt = config.Intensity
            local payload = table.create(lastInt, function() end)
            while active do
                if config.Intensity ~= lastInt then
                    lastInt = config.Intensity
                    payload = table.create(lastInt, function() end)
                end
                pcall(function() Event:FireServer(payload) end)
                task.wait(0.01)
            end
        end)
    end
end

local function stopDefense()
    if not active then return end
    active = false
    paintIdle()
    if heartbeatConn then heartbeatConn:Disconnect(); heartbeatConn = nil end
    if lagThread then pcall(task.cancel, lagThread); lagThread = nil end
    lastRootPos = nil
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = 16 end
end

startBtn.MouseButton1Click:Connect(function()
    if active then stopDefense() else startDefense() end
end)

UserInputService.InputBegan:Connect(function(input, gp)
    if listening then return end
    if not gp and input.UserInputType == Enum.UserInputType.Keyboard
        and input.KeyCode.Name == config.Keybind then
        if active then stopDefense() else startDefense() end
    end
end)

LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.5)
    if active then defend() end
end)

-- ============ MINIMIZE TOGGLE ============
local minimized = false
minimizeBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        bgPicker.Visible = false
    end
    for _, part in ipairs(contentParts) do
        part.Visible = not minimized
    end
    TweenService:Create(main, TweenInfo.new(0.25), {Size = UDim2.fromOffset(240, minimized and MIN_H or FULL_H)}):Play()
    minimizeBtn.Text = minimized and "+" or "─"
end)

-- ============ DRAG ============
local dragging, dragStart, startPos = false
main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if not dragging then return end
    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch) then
        dragging = false
        config.MainX = main.Position.X.Offset
        config.MainY = main.Position.Y.Offset
        saveConfig()
    end
end)

print("[VYNX Defense + Packet] Loaded — press START or your keybind.")