if _G.__PacketLagger and _G.__PacketLagger.Destroy then
    pcall(_G.__PacketLagger.Destroy)
end

local Players            = game:GetService("Players")
local CoreGui            = game:GetService("CoreGui")
local ReplicatedStorage  = game:GetService("ReplicatedStorage")
local UserInputService   = game:GetService("UserInputService")
local HttpService        = game:GetService("HttpService")
local RunService         = game:GetService("RunService")
local LocalPlayer        = Players.LocalPlayer

local MIN_V, MAX_V    = 1, 100000
local NET_INDEX       = 6
local DEFAULT_VALUE   = 10000
local STEP            = 1000
local CFG_PATH        = "MVPPacket_cfg.json"

local Event
do
    local ok, net = pcall(function()
        local pkgs = ReplicatedStorage:WaitForChild("Packages", 5)
        return pkgs and pkgs:WaitForChild("Net", 5)
    end)
    if ok and net then
        Event = net:GetChildren()[NET_INDEX]
    end
end

local cfgCache  = nil
local saveToken = 0

local function loadCfg()
    if cfgCache then return cfgCache end
    local ok, raw = pcall(function()
        if isfile and isfile(CFG_PATH) then return readfile(CFG_PATH) end
        return nil
    end)
    if ok and type(raw) == "string" and raw ~= "" then
        local ok2, data = pcall(function() return HttpService:JSONDecode(raw) end)
        if ok2 and type(data) == "table" then
            cfgCache = data
            return cfgCache
        end
    end
    cfgCache = {}
    return cfgCache
end

local function saveCfg(key, val)
    local data = loadCfg()
    data[key] = val
    saveToken += 1
    local token = saveToken
    task.delay(0.4, function()
        if token ~= saveToken then return end
        local ok, encoded = pcall(function() return HttpService:JSONEncode(data) end)
        if ok and writefile then pcall(writefile, CFG_PATH, encoded) end
    end)
end

local cfg = loadCfg()
cfg.intensity = math.clamp(tonumber(cfg.intensity) or DEFAULT_VALUE, MIN_V, MAX_V)
cfg.uiVersion = cfg.uiVersion or "V1"
cfg.guiPercent = math.clamp(tonumber(cfg.guiPercent) or 100, 70, 150)

local isOpen
if cfg.open ~= nil then
    isOpen = cfg.open == true
elseif cfg.uiVersion == "V2" then
    isOpen = cfg.v2Expanded == true
else
    isOpen = true
end
local uiLocked = cfg.locked == true

local initValue = cfg.intensity
local initPos = UDim2.new(0.5, -110, 0.4, 0)
if type(cfg.pos) == "table" and #cfg.pos == 4 then
    initPos = UDim2.new(cfg.pos[1], cfg.pos[2], cfg.pos[3], cfg.pos[4])
end

local C = {
    bg      = Color3.fromRGB(0, 0, 0),
    bg2     = Color3.fromRGB(0, 0, 0),
    input   = Color3.fromRGB(0, 0, 0),
    stroke  = Color3.fromRGB(0, 0, 0),
    accent  = Color3.fromRGB(255, 255, 255),
    accent2 = Color3.fromRGB(255, 255, 255),
    text    = Color3.fromRGB(245, 248, 255),
    dim     = Color3.fromRGB(255, 255, 255),
    on      = Color3.fromRGB(255, 255, 255),
    off     = Color3.fromRGB(0, 0, 0),
    onText  = Color3.fromRGB(0, 0, 0),
}

local function New(class, props)
    local o = Instance.new(class)
    for k, v in pairs(props or {}) do o[k] = v end
    return o
end

local function corner(o, r)
    return New("UICorner", { CornerRadius = UDim.new(0, r), Parent = o })
end

local function guiParent()
    local ok, h = pcall(function() return gethui and gethui() end)
    if ok and h then return h end
    local ok2 = pcall(function() return CoreGui.Name end)
    if ok2 then return CoreGui end
    return LocalPlayer:WaitForChild("PlayerGui")
end

local WIDTH      = 220
local HEADER_H   = 44
local BODY_H     = 136
local FULL_H     = HEADER_H + BODY_H
local V2_BODY_H  = 178
local EXTRA_H    = 172
local BTN_H      = 30
local BTN_OFFSET = 4

local gui = New("ScreenGui", {
    Name = "MVP",
    ResetOnSpawn = false,
    DisplayOrder = 2147483000,
    IgnoreGuiInset = true,
})

local win = New("Frame", {
    Position = initPos,
    Size = UDim2.fromOffset(WIDTH, FULL_H + EXTRA_H + BTN_H + BTN_OFFSET),
    BackgroundColor3 = C.bg,
    BackgroundTransparency = 0.35,
    BorderSizePixel = 0,
    Active = true,
    Parent = gui,
    ClipsDescendants = true,
})
corner(win, 10)
local guiScale = New("UIScale", { Scale = cfg.guiPercent / 100, Parent = win })

local innerBorder = New("Frame", {
    Size = UDim2.new(1, -4, 1, -4),
    Position = UDim2.fromOffset(2, 2),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Parent = win,
})
New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = innerBorder })
corner(innerBorder, 9)

local head = New("Frame", {
    Size = UDim2.new(1, 0, 0, HEADER_H),
    BackgroundColor3 = C.bg2,
    BackgroundTransparency = 0.62,
    BorderSizePixel = 0,
    Parent = win,
})
corner(head, 10)
New("Frame", {
    Size = UDim2.new(1, 0, 0, 10),
    Position = UDim2.new(0, 0, 1, -10),
    BackgroundColor3 = C.bg2,
    BackgroundTransparency = 0.62,
    BorderSizePixel = 0,
    Parent = head,
})

local titleImage = New("ImageLabel", {
    BackgroundTransparency = 1,
    Image = "rbxassetid://101226722142583",
    ImageColor3 = Color3.fromRGB(255, 255, 255),
    ScaleType = Enum.ScaleType.Fit,
    Position = UDim2.fromOffset(6, 4),
    Size = UDim2.new(0, 92, 1, -8),
    ZIndex = 2,
    Parent = head,
})

local v2TextBtn = New("TextButton", {
    BackgroundColor3 = C.off,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "OFF",
    TextSize = 12,
    TextColor3 = C.text,
    Font = Enum.Font.GothamBlack,
    Position = UDim2.fromOffset(10, 7),
    Size = UDim2.new(1, -128, 0, 30),
    Visible = false,
    ZIndex = 4,
    Parent = head,
})
corner(v2TextBtn, 6)
local v2TextStroke = New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = v2TextBtn })

local v2ArrowBtn = New("TextButton", {
    BackgroundColor3 = C.input,
    BackgroundTransparency = 0.62,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "▼",
    TextSize = 12,
    TextColor3 = C.on,
    Font = Enum.Font.GothamBlack,
    Position = UDim2.new(1, -30, 0.5, -10),
    Size = UDim2.fromOffset(20, 20),
    Visible = false,
    ZIndex = 3,
    Parent = head,
})
corner(v2ArrowBtn, 6)
New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = v2ArrowBtn })

local lockBtn = New("TextButton", {
    BackgroundColor3 = C.input,
    BackgroundTransparency = 0.62,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "LOCK",
    TextSize = 9,
    TextColor3 = C.accent2,
    Font = Enum.Font.GothamBold,
    Position = UDim2.new(1, -114, 0.5, -10),
    Size = UDim2.fromOffset(42, 20),
    ZIndex = 3,
    Parent = head,
})
corner(lockBtn, 6)
New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = lockBtn })

local versionBtn = New("TextButton", {
    BackgroundColor3 = C.input,
    BackgroundTransparency = 0.62,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = cfg.uiVersion,
    TextSize = 9,
    TextColor3 = C.accent2,
    Font = Enum.Font.GothamBold,
    Position = UDim2.new(1, -70, 0.5, -10),
    Size = UDim2.fromOffset(32, 20),
    ZIndex = 3,
    Parent = head,
})
corner(versionBtn, 6)
New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = versionBtn })

local minBtn = New("TextButton", {
    BackgroundColor3 = C.input,
    BackgroundTransparency = 0.62,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "–",
    TextSize = 14,
    TextColor3 = C.dim,
    Font = Enum.Font.GothamBold,
    Position = UDim2.new(1, -30, 0.5, -10),
    Size = UDim2.fromOffset(20, 20),
    ZIndex = 3,
    Parent = head,
})
corner(minBtn, 6)

local separator = New("Frame", {
    Position = UDim2.new(0, 10, 0, HEADER_H),
    Size = UDim2.new(1, -20, 0, 1),
    BackgroundColor3 = C.stroke,
    BorderSizePixel = 0,
    Parent = win,
})

local body = New("Frame", {
    Position = UDim2.fromOffset(0, HEADER_H),
    Size = UDim2.new(1, 0, 0, BODY_H + EXTRA_H),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Parent = win,
})

local boxRow = New("Frame", {
    Position = UDim2.fromOffset(10, 6),
    Size = UDim2.new(1, -20, 0, 30),
    BackgroundColor3 = C.input,
    BackgroundTransparency = 0.62,
    BorderSizePixel = 0,
    Parent = body,
})
corner(boxRow, 7)
New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = boxRow })

local minusBtn = New("TextButton", {
    BackgroundColor3 = C.bg2,
    BackgroundTransparency = 0.62,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "–",
    TextSize = 15,
    TextColor3 = C.accent,
    Font = Enum.Font.GothamBold,
    Position = UDim2.new(0, 4, 0.5, -11),
    Size = UDim2.fromOffset(22, 22),
    Parent = boxRow,
})
corner(minusBtn, 5)
New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = minusBtn })

local boxWrap = New("Frame", {
    Position = UDim2.new(0.5, -50, 0.5, -10),
    Size = UDim2.fromOffset(100, 20),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0,
    Parent = boxRow,
})
corner(boxWrap, 5)
New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = boxWrap })

local packetPowerBox = New("TextBox", {
    Size = UDim2.new(1, -8, 1, 0),
    Position = UDim2.fromOffset(4, 0),
    BackgroundTransparency = 1,
    Text = tostring(initValue),
    PlaceholderText = MIN_V .. " - " .. MAX_V,
    PlaceholderColor3 = C.dim,
    TextColor3 = C.accent,
    Font = Enum.Font.Code,
    TextSize = 11,
    ClearTextOnFocus = false,
    TextXAlignment = Enum.TextXAlignment.Center,
    Parent = boxWrap,
})

local plusBtn = New("TextButton", {
    BackgroundColor3 = C.bg2,
    BackgroundTransparency = 0.62,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "+",
    TextSize = 15,
    TextColor3 = C.accent,
    Font = Enum.Font.GothamBold,
    Position = UDim2.new(1, -26, 0.5, -11),
    Size = UDim2.fromOffset(22, 22),
    Parent = boxRow,
})
corner(plusBtn, 5)
New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = plusBtn })

local keyRow = New("Frame", {
    Position = UDim2.fromOffset(10, 44),
    Size = UDim2.new(1, -20, 0, 22),
    BackgroundColor3 = C.input,
    BackgroundTransparency = 0.62,
    BorderSizePixel = 0,
    Parent = body,
})
corner(keyRow, 6)
New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = keyRow })

New("TextLabel", {
    BackgroundTransparency = 1,
    Text = "Keybind",
    TextSize = 10,
    TextColor3 = C.text,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    Position = UDim2.fromOffset(8, 0),
    Size = UDim2.new(0, 60, 1, 0),
    Parent = keyRow,
})

local toggleKey = Enum.KeyCode.M
if type(cfg.key) == "string" then
    toggleKey = Enum.KeyCode[cfg.key] or Enum.KeyCode.M
end

local keyBtn = New("TextButton", {
    BackgroundColor3 = C.bg2,
    BackgroundTransparency = 0.62,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "[" .. toggleKey.Name .. "]",
    TextSize = 10,
    TextColor3 = C.accent2,
    Font = Enum.Font.GothamBlack,
    Position = UDim2.new(1, -60, 0.5, -9),
    Size = UDim2.fromOffset(54, 18),
    Parent = keyRow,
})
corner(keyBtn, 4)

local guiRow = New("Frame", {
    Position = UDim2.fromOffset(10, 72),
    Size = UDim2.new(1, -20, 0, 24),
    BackgroundColor3 = C.input,
    BackgroundTransparency = 0.62,
    BorderSizePixel = 0,
    ZIndex = 5,
    Parent = body,
})
corner(guiRow, 6)
New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = guiRow, ZIndex = 6 })
New("TextLabel", {
    BackgroundTransparency = 1,
    Text = "GUI",
    ZIndex = 6,
    TextSize = 10,
    TextColor3 = C.text,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    Position = UDim2.fromOffset(8, 0),
    Size = UDim2.new(0, 50, 1, 0),
    Parent = guiRow,
})
local guiMinus = New("TextButton", {
    BackgroundColor3 = C.bg2,
    ZIndex = 6,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "−",
    TextSize = 15,
    TextColor3 = C.text,
    Font = Enum.Font.GothamBold,
    Position = UDim2.new(1, -78, 0.5, -10),
    Size = UDim2.fromOffset(24, 20),
    Parent = guiRow,
})
corner(guiMinus, 5)
local guiSizeLabel = New("TextLabel", {
    BackgroundTransparency = 1,
    Text = tostring(cfg.guiPercent) .. "%",
    ZIndex = 6,
    TextSize = 9,
    TextColor3 = C.text,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Center,
    Position = UDim2.new(1, -52, 0.5, -10),
    Size = UDim2.fromOffset(28, 20),
    Parent = guiRow,
})
local guiPlus = New("TextButton", {
    BackgroundColor3 = C.bg2,
    ZIndex = 6,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "+",
    TextSize = 15,
    TextColor3 = C.text,
    Font = Enum.Font.GothamBold,
    Position = UDim2.new(1, -26, 0.5, -10),
    Size = UDim2.fromOffset(22, 20),
    Parent = guiRow,
})
corner(guiPlus, 5)

local function updateGuiScale(value, silent)
    cfg.guiPercent = math.clamp(value, 70, 150)
    guiScale.Scale = cfg.guiPercent / 100
    guiSizeLabel.Text = tostring(cfg.guiPercent) .. "%"
    if not silent then saveCfg("guiPercent", cfg.guiPercent) end
end
guiMinus.MouseButton1Click:Connect(function() updateGuiScale(cfg.guiPercent - 10) end)
guiPlus.MouseButton1Click:Connect(function() updateGuiScale(cfg.guiPercent + 10) end)

New("TextLabel", {
    BackgroundTransparency = 1,
    Text = "studs",
    TextSize = 10,
    TextColor3 = C.text,
    Font = Enum.Font.Gotham,
    TextXAlignment = Enum.TextXAlignment.Left,
    Position = UDim2.fromOffset(12, 104),
    Size = UDim2.new(0, 40, 0, 18),
    ZIndex = 6,
    Parent = body,
})
local studsBox = New("TextBox", {
    BackgroundColor3 = C.bg2,
    BackgroundTransparency = 0.62,
    BorderSizePixel = 0,
    Text = tostring(cfg.walkStuds or 8),
    TextSize = 10,
    TextColor3 = C.accent,
    Font = Enum.Font.Code,
    ClearTextOnFocus = false,
    TextXAlignment = Enum.TextXAlignment.Center,
    Position = UDim2.fromOffset(54, 104),
    Size = UDim2.fromOffset(44, 18),
    ZIndex = 6,
    Parent = body,
})
corner(studsBox, 4)
New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = studsBox })

New("TextLabel", {
    BackgroundTransparency = 1,
    Text = "delay",
    TextSize = 10,
    TextColor3 = C.text,
    Font = Enum.Font.Gotham,
    TextXAlignment = Enum.TextXAlignment.Left,
    Position = UDim2.fromOffset(104, 104),
    Size = UDim2.new(0, 40, 0, 18),
    ZIndex = 6,
    Parent = body,
})
local delayBox = New("TextBox", {
    BackgroundColor3 = C.bg2,
    BackgroundTransparency = 0.62,
    BorderSizePixel = 0,
    Text = string.format("%.2f", cfg.walkDelay or 0.05),
    TextSize = 10,
    TextColor3 = C.accent,
    Font = Enum.Font.Code,
    ClearTextOnFocus = false,
    TextXAlignment = Enum.TextXAlignment.Center,
    Position = UDim2.fromOffset(146, 104),
    Size = UDim2.fromOffset(40, 18),
    ZIndex = 6,
    Parent = body,
})
corner(delayBox, 4)
New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = delayBox })

local walkBtn = New("TextButton", {
    BackgroundColor3 = C.off,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "WALK OFF",
    TextSize = 10,
    TextColor3 = C.text,
    Font = Enum.Font.GothamBlack,
    Position = UDim2.fromOffset(12, 126),
    Size = UDim2.new(1, -24, 0, 20),
    ZIndex = 6,
    Parent = body,
})
corner(walkBtn, 5)
local walkBtnStroke = New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = walkBtn })

local autoBtn = New("TextButton", {
    BackgroundColor3 = C.off,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "AUTO CFRAME OFF",
    TextSize = 10,
    TextColor3 = C.text,
    Font = Enum.Font.GothamBlack,
    Position = UDim2.fromOffset(12, 150),
    Size = UDim2.new(1, -24, 0, 20),
    ZIndex = 6,
    Parent = body,
})
corner(autoBtn, 5)
local autoBtnStroke = New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = autoBtn })

local btn = New("TextButton", {
    Position = UDim2.fromOffset(10, 0),
    Size = UDim2.new(1, -20, 0, BTN_H),
    AutoButtonColor = false,
    Text = "INACTIVE",
    TextSize = 12,
    TextColor3 = C.text,
    Font = Enum.Font.GothamBlack,
    BackgroundColor3 = C.off,
    BorderSizePixel = 0,
    Active = true,
    Selectable = true,
    ZIndex = 10,
    Parent = win,
})
corner(btn, 6)
local btnStroke = New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = btn })

local Packet = {}
_G.__PacketLagger = Packet

local intensity = initValue
local lagging = false
local lagThread = nil
local lagbackThread = nil

local walkEnabled = cfg.walkEnabled == true
local autoCFrame = cfg.autoCFrame == true
local walkConnection = nil
local autoThread = nil
local autoStartedWalk = false
local walkStuds = math.clamp(tonumber(cfg.walkStuds) or 8, 0.5, 100)
local walkDelay = math.clamp(tonumber(cfg.walkDelay) or 0.05, 0.01, 2)

local globalConns = {}

local function clampStuds(v)
    v = tonumber(v)
    if not v then return walkStuds end
    return math.clamp(v, 0.5, 100)
end

local function clampDelay(v)
    v = tonumber(v)
    if not v then return walkDelay end
    return math.clamp(v, 0.01, 2)
end

local function clampIntensity(v)
    v = tonumber(v)
    if not v then return intensity end
    return math.clamp(math.floor(v), MIN_V, MAX_V)
end

local function updateIntensity()
    intensity = clampIntensity(packetPowerBox.Text)
    packetPowerBox.Text = tostring(intensity)
end

local function setIntensity(v, silent)
    intensity = clampIntensity(v)
    packetPowerBox.Text = tostring(intensity)
    if not silent then saveCfg("intensity", intensity) end
end

local function stopLagback()
    if lagbackThread then
        pcall(task.cancel, lagbackThread)
        lagbackThread = nil
    end
end

local function startLagback()
    stopLagback()
    if not Event then return end
    local lightPayload = table.create(math.max(50, math.floor(intensity * 0.08)), function() end)
    lagbackThread = task.spawn(function()
        while not lagging and Event do
            for _ = 1, 2 do
                pcall(function() Event:FireServer(lightPayload) end)
            end
            task.wait(0.04)
        end
    end)
end

local function paintRunning()
    btn.BackgroundColor3 = C.on
    btn.Text = "ACTIVE"
    btn.TextColor3 = C.onText
    btnStroke.Color = C.on
    v2TextBtn.BackgroundColor3 = C.on
    v2TextBtn.Text = "ON"
    v2TextBtn.TextColor3 = C.onText
    v2TextStroke.Color = C.on
end

local function paintIdle()
    btn.BackgroundColor3 = C.off
    btn.Text = "INACTIVE"
    btn.TextColor3 = C.text
    btnStroke.Color = C.stroke
    v2TextBtn.BackgroundColor3 = C.off
    v2TextBtn.Text = "OFF"
    v2TextBtn.TextColor3 = C.text
    v2TextStroke.Color = C.stroke
end

local function startLagging()
    if lagging then return end
    if not Event or not Event:IsA("RemoteEvent") then
        return
    end
    stopLagback()
    updateIntensity()
    lagging = true
    paintRunning()

    local payload = table.create(intensity, function() end)

    lagThread = task.spawn(function()
        while lagging do
            for _ = 1, 4 do
                pcall(function() Event:FireServer(payload) end)
            end
            task.wait(0.008)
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
    if Event then
        local burst = table.create(math.min(intensity, 25000), function() end)
        for _ = 1, 6 do
            pcall(function() Event:FireServer(burst) end)
        end
    end
    paintIdle()
    startLagback()
end

local function paintWalkOn()
    walkBtn.BackgroundColor3 = C.on
    walkBtn.Text = "WALK ON"
    walkBtn.TextColor3 = C.onText
    walkBtnStroke.Color = C.on
end

local function paintWalkOff()
    walkBtn.BackgroundColor3 = C.off
    walkBtn.Text = "WALK OFF"
    walkBtn.TextColor3 = C.text
    walkBtnStroke.Color = C.stroke
end

local function stopWalkThread()
    if walkConnection then
        walkConnection:Disconnect()
        walkConnection = nil
    end
end

local function startWalkThread()
    stopWalkThread()
    if not walkEnabled then return end

    local accumulator = 0

    walkConnection = RunService.Heartbeat:Connect(function(dt)
        if not walkEnabled then
            stopWalkThread()
            return
        end

        accumulator += dt
        if accumulator < walkDelay then return end
        accumulator = 0

        if not lagging then return end

        local char = LocalPlayer.Character
        if not char then return end

        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum or hum.Health <= 0 then return end

        local dir = hum.MoveDirection
        if dir.Magnitude < 0.05 then return end

        local moveDir = Vector3.new(dir.X, 0, dir.Z)
        if moveDir.Magnitude < 0.05 then return end
        moveDir = moveDir.Unit

        local look = hrp.CFrame.LookVector
        local flatLook = Vector3.new(look.X, 0, look.Z)
        if flatLook.Magnitude > 0.1 then
            flatLook = flatLook.Unit
            moveDir = (moveDir * 0.85 + flatLook * 0.15).Unit
        end

        pcall(function()
            hrp.CFrame = hrp.CFrame + moveDir * walkStuds
        end)
    end)
end

local function setWalkEnabled(on, skipSave)
    walkEnabled = on
    if on then
        paintWalkOn()
        startWalkThread()
    else
        paintWalkOff()
        stopWalkThread()
    end
    if not skipSave then saveCfg("walkEnabled", walkEnabled) end
end

local function isHoldingBrainrot()
    local char = LocalPlayer.Character
    if not char then return false end
    for _, obj in ipairs({LocalPlayer, char}) do
        local a = obj:GetAttribute("Stealing") or obj:GetAttribute("IsStealing")
            or obj:GetAttribute("Carrying") or obj:GetAttribute("HoldingBrainrot")
        if a == true or (type(a) == "string" and a ~= "") then return true end
    end
    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Tool") then
            local n = string.lower(child.Name)
            if n:find("brainrot") or child:GetAttribute("Brainrot") ~= nil
                or child:FindFirstChild("Brainrot") then
                return true
            end
        end
    end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if hrp then
        for _, c in ipairs(hrp:GetChildren()) do
            if (c:IsA("Weld") or c:IsA("WeldConstraint") or c:IsA("RigidConstraint"))
                and c.Part1 and not c.Part1:IsDescendantOf(char) then
                return true
            end
        end
    end
    return false
end

local function paintAuto()
    if autoCFrame then
        autoBtn.BackgroundColor3 = C.on
        autoBtn.Text = "AUTO CFRAME ON"
        autoBtn.TextColor3 = C.onText
        autoBtnStroke.Color = C.on
    else
        autoBtn.BackgroundColor3 = C.off
        autoBtn.Text = "AUTO CFRAME OFF"
        autoBtn.TextColor3 = C.text
        autoBtnStroke.Color = C.stroke
    end
end

local function autoRelease()
    if not autoStartedWalk then return end
    autoStartedWalk = false
    if walkEnabled then
        setWalkEnabled(false, true)
    end
end

local function stopAutoThread()
    if autoThread then
        pcall(task.cancel, autoThread)
        autoThread = nil
    end
    autoRelease()
end

local function startAutoThread()
    stopAutoThread()
    autoThread = task.spawn(function()
        local wasHolding = false
        while autoCFrame do
            local holding = isHoldingBrainrot()
            if holding and not wasHolding then
                if not walkEnabled then
                    setWalkEnabled(true, true)
                    autoStartedWalk = true
                end
            elseif not holding then
                autoRelease()
            end
            wasHolding = holding
            task.wait(0.1)
        end
    end)
end

local function setAutoCFrame(on, skipSave)
    autoCFrame = on
    paintAuto()
    if on then startAutoThread() else stopAutoThread() end
    if not skipSave then saveCfg("autoCFrame", autoCFrame) end
end

local function calcBtnY()
    return HEADER_H + 150 + 20 + 6
end

local function updateUI()
    local mini = (cfg.uiVersion == "V2")
    versionBtn.Text = mini and "V2" or "V1"

    lockBtn.Visible = true
    versionBtn.Visible = true
    body.Visible = isOpen
    separator.Visible = isOpen

    if mini then
        titleImage.Visible = false
        minBtn.Visible = false
        btn.Visible = isOpen
        v2TextBtn.Visible = true
        v2ArrowBtn.Visible = true
        v2ArrowBtn.Text = isOpen and "▲" or "▼"
        local h = isOpen and (HEADER_H + V2_BODY_H + BTN_H + 8) or HEADER_H
        win.Size = UDim2.fromOffset(WIDTH, h)
        btn.Position = UDim2.fromOffset(10, isOpen and (HEADER_H + V2_BODY_H + 4) or 0)
    else
        titleImage.Visible = true
        minBtn.Visible = true
        minBtn.Text = isOpen and "–" or "+"
        v2TextBtn.Visible = false
        v2ArrowBtn.Visible = false
        btn.Visible = true
        if isOpen then
            btn.Position = UDim2.fromOffset(10, calcBtnY())
            win.Size = UDim2.fromOffset(WIDTH, calcBtnY() + BTN_H + BTN_OFFSET)
        else
            btn.Position = UDim2.fromOffset(10, HEADER_H + 4)
            win.Size = UDim2.fromOffset(WIDTH, HEADER_H + 38)
        end
    end
end

local function setOn(v)
    if v == lagging then return end
    if v then
        updateIntensity()
        startLagging()
    else
        stopLagging()
    end
end

local function setOpen(v)
    isOpen = v == true
    saveCfg("open", isOpen)
    updateUI()
end

globalConns[#globalConns + 1] = btn.Activated:Connect(function() setOn(not lagging) end)
globalConns[#globalConns + 1] = v2TextBtn.MouseButton1Click:Connect(function() setOn(not lagging) end)
globalConns[#globalConns + 1] = v2ArrowBtn.MouseButton1Click:Connect(function() setOpen(not isOpen) end)
globalConns[#globalConns + 1] = minBtn.MouseButton1Click:Connect(function() setOpen(not isOpen) end)

globalConns[#globalConns + 1] = versionBtn.MouseButton1Click:Connect(function()
    cfg.uiVersion = (cfg.uiVersion == "V1") and "V2" or "V1"
    saveCfg("uiVersion", cfg.uiVersion)
    updateUI()
end)

updateUI()
paintIdle()

globalConns[#globalConns + 1] = minusBtn.MouseButton1Click:Connect(function()
    updateIntensity()
    setIntensity(intensity - STEP)
    if lagging then
        stopLagging()
        startLagging()
    end
end)

globalConns[#globalConns + 1] = plusBtn.MouseButton1Click:Connect(function()
    updateIntensity()
    setIntensity(intensity + STEP)
    if lagging then
        stopLagging()
        startLagging()
    end
end)

globalConns[#globalConns + 1] = packetPowerBox.FocusLost:Connect(function()
    updateIntensity()
    saveCfg("intensity", intensity)
    if lagging then
        stopLagging()
        startLagging()
    end
end)

globalConns[#globalConns + 1] = studsBox.FocusLost:Connect(function()
    walkStuds = clampStuds(studsBox.Text)
    studsBox.Text = tostring(walkStuds)
    saveCfg("walkStuds", walkStuds)
    if walkEnabled then
        stopWalkThread()
        startWalkThread()
    end
end)

globalConns[#globalConns + 1] = delayBox.FocusLost:Connect(function()
    walkDelay = clampDelay(delayBox.Text)
    delayBox.Text = string.format("%.2f", walkDelay)
    saveCfg("walkDelay", walkDelay)
    if walkEnabled then
        stopWalkThread()
        startWalkThread()
    end
end)

globalConns[#globalConns + 1] = walkBtn.MouseButton1Click:Connect(function()
    autoStartedWalk = false
    setWalkEnabled(not walkEnabled)
end)

globalConns[#globalConns + 1] = autoBtn.MouseButton1Click:Connect(function()
    setAutoCFrame(not autoCFrame)
end)

local listeningForInput = false

globalConns[#globalConns + 1] = keyBtn.MouseButton1Click:Connect(function()
    if listeningForInput then return end
    listeningForInput = true
    keyBtn.Text = "[?]"
    keyBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    keyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
end)

local function isGamepadInput(input)
    return tostring(input.UserInputType):find("Gamepad") ~= nil
end

globalConns[#globalConns + 1] = UserInputService.InputBegan:Connect(function(input, gp)
    if not listeningForInput then return end
    if input.KeyCode and input.KeyCode ~= Enum.KeyCode.Unknown
        and (not gp or isGamepadInput(input)) then
        toggleKey = input.KeyCode
        listeningForInput = false
        keyBtn.BackgroundColor3 = C.bg2
        keyBtn.TextColor3 = C.accent2
        keyBtn.Text = "[" .. toggleKey.Name .. "]"
        saveCfg("key", toggleKey.Name)
    end
end)

globalConns[#globalConns + 1] = UserInputService.InputBegan:Connect(function(input, gp)
    if listeningForInput then return end
    if UserInputService:GetFocusedTextBox() then return end
    if input.KeyCode == toggleKey and (not gp or isGamepadInput(input)) then
        setOn(not lagging)
    end
end)

local function refreshLockButton()
    lockBtn.Text = uiLocked and "LOCK" or "UNLOCK"
    lockBtn.TextColor3 = uiLocked and C.accent2 or C.text
end
globalConns[#globalConns + 1] = lockBtn.MouseButton1Click:Connect(function()
    uiLocked = not uiLocked
    saveCfg("locked", uiLocked)
    refreshLockButton()
end)
refreshLockButton()

do
    local dragging, startPos, startMouse
    globalConns[#globalConns + 1] = head.InputBegan:Connect(function(i)
        if not uiLocked and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
            dragging, startPos, startMouse = true, win.Position, i.Position
        end
    end)
    globalConns[#globalConns + 1] = UserInputService.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            local d = i.Position - startMouse
            win.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end)
    globalConns[#globalConns + 1] = UserInputService.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            if dragging then
                saveCfg("pos", { win.Position.X.Scale, win.Position.X.Offset, win.Position.Y.Scale, win.Position.Y.Offset })
            end
            dragging = false
        end
    end)
end

function Packet.Destroy()
    if lagging then
        stopLagging()
    end
    stopLagback()
    if walkEnabled then
        setWalkEnabled(false, true)
    end
    if autoCFrame then
        setAutoCFrame(false, true)
    end
    stopWalkThread()
    stopAutoThread()
    for _, c in ipairs(globalConns) do
        pcall(function() c:Disconnect() end)
    end
    table.clear(globalConns)
    pcall(function() gui:Destroy() end)
    if _G.__PacketLagger == Packet then _G.__PacketLagger = nil end
end

gui.Parent = guiParent()
paintWalkOff()
paintAuto()
if walkEnabled then setWalkEnabled(true, true) end
if autoCFrame then setAutoCFrame(true, true) end
task.defer(startLagback)