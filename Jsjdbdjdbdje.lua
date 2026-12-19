if _G.__PacketLagger and _G.__PacketLagger.Destroy then
    pcall(_G.__PacketLagger.Destroy)
end

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local MIN_V, MAX_V = 1, 1000000
local NET_INDEX = 6
local DEFAULT_VALUE = 15000
local DEFAULT_KB = Enum.KeyCode.Y

local function getRemote()
    local ok, net = pcall(function()
        local pk = ReplicatedStorage:FindFirstChild("Packages") or ReplicatedStorage:WaitForChild("Packages", 5)
        return pk and (pk:FindFirstChild("Net") or pk:WaitForChild("Net", 5))
    end)
    if ok and net then
        return net:GetChildren()[NET_INDEX]
    end
    return nil
end

local CFG_PATH = "ExoticPacketLagger_cfg.json"

local function readCfg()
    local ok, raw = pcall(function()
        if isfile and isfile(CFG_PATH) then
            return readfile(CFG_PATH)
        end
        return nil
    end)
    if ok and type(raw) == "string" and raw ~= "" then
        local ok2, data = pcall(function() return HttpService:JSONDecode(raw) end)
        if ok2 and type(data) == "table" then return data end
    end
    return {}
end

local function saveCfg(key, val)
    local data = readCfg()
    data[key] = val
    local ok, encoded = pcall(function() return HttpService:JSONEncode(data) end)
    if ok and writefile then
        pcall(writefile, CFG_PATH, encoded)
    end
end

local cfg = readCfg()
local initValue = math.clamp(tonumber(cfg.value) or DEFAULT_VALUE, MIN_V, MAX_V)
local initPos = UDim2.new(0.5, -135, 0.35, 0)
if type(cfg.pos) == "table" and #cfg.pos == 4 then
    initPos = UDim2.new(cfg.pos[1], cfg.pos[2], cfg.pos[3], cfg.pos[4])
end

local function loadKeyCode(name, default)
    local saved = cfg[name]
    if saved and Enum.KeyCode[saved] then
        return Enum.KeyCode[saved]
    end
    return default
end

local KB_MAIN = loadKeyCode("kb_main", DEFAULT_KB)
local guiAlphaPercent = math.clamp(tonumber(cfg.gui_alpha) or 100, 10, 100)
local cfStuds = tonumber(cfg.cf_studs) or 8
local cfTime = tonumber(cfg.cf_time) or 0.1
local isLocked = cfg.locked == true
local packetMode = (cfg.mode == "V1") and "V1" or "V2"

local function New(class, props)
    local o = Instance.new(class)
    for k, v in pairs(props or {}) do o[k] = v end
    return o
end

local function corner(o, r)
    return New("UICorner", { CornerRadius = UDim.new(0, r), Parent = o })
end

local function stroke(o, col, th, tr)
    return New("UIStroke", {
        Color = col or Color3.fromRGB(38, 38, 42),
        Thickness = th or 1,
        Transparency = tr or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = o,
    })
end

local function guiParent()
    local ok, h = pcall(function() return gethui and gethui() end)
    if ok and h then return h end
    local ok2 = pcall(function() return CoreGui.Name end)
    if ok2 then return CoreGui end
    return LocalPlayer:WaitForChild("PlayerGui")
end

-- GUI principal (EXOTIC PACKET LAGGER)
local gui = New("ScreenGui", {
    Name = "ExoticPacketLagger",
    ResetOnSpawn = false,
    DisplayOrder = 2147483000,
    IgnoreGuiInset = true,
})

local BASE_HEIGHT = 278
local EXPANDED_HEIGHT = 318
local MINIMIZED_HEIGHT = 108

local win = New("Frame", {
    Position = initPos,
    Size = UDim2.fromOffset(270, BASE_HEIGHT),
    BackgroundColor3 = Color3.fromRGB(10, 10, 12),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Active = true,
    Parent = gui,
    ClipsDescendants = true,
})
corner(win, 12)
local winStroke = stroke(win, Color3.fromRGB(45, 45, 50), 1.2, 0.2)

-- Background image - solid, no overlay, not see-through
local bgImg = New("ImageLabel", {
    Name = "Background",
    Size = UDim2.new(1, 0, 1, 0),
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundTransparency = 1,
    Image = "rbxassetid://92651231908066",
    ImageTransparency = 0, -- fully solid, no overlay
    ScaleType = Enum.ScaleType.Crop,
    ZIndex = 0,
    Parent = win,
})

-- Header area
local head = New("Frame", {
    Size = UDim2.new(1, 0, 0, 52),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Parent = win,
})

New("TextLabel", {
    BackgroundTransparency = 1,
    Text = "EXOTIC",
    TextSize = 17,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.GothamBlack,
    TextXAlignment = Enum.TextXAlignment.Left,
    Position = UDim2.fromOffset(14, 9),
    Size = UDim2.fromOffset(90, 20),
    Parent = head,
})

New("TextLabel", {
    BackgroundTransparency = 1,
    Text = "PACKET LAGGER",
    TextSize = 9,
    TextColor3 = Color3.fromRGB(220, 220, 225),
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    Position = UDim2.fromOffset(14, 30),
    Size = UDim2.fromOffset(110, 14),
    Parent = head,
})

-- Top Right Buttons: IMG, UNLOCK, - / +
local btnImg = New("TextButton", {
    Position = UDim2.new(1, -138, 0, 12),
    Size = UDim2.fromOffset(40, 24),
    AutoButtonColor = false,
    Text = "IMG",
    TextSize = 10,
    TextColor3 = Color3.fromRGB(245, 245, 245),
    Font = Enum.Font.GothamBold,
    BackgroundColor3 = Color3.fromRGB(16, 16, 18),
    BackgroundTransparency = 0,
    BorderSizePixel = 0,
    Parent = head,
})
corner(btnImg, 6)
stroke(btnImg, Color3.fromRGB(45, 45, 50), 1, 0.35)

local btnUnlock = New("TextButton", {
    Position = UDim2.new(1, -93, 0, 12),
    Size = UDim2.fromOffset(56, 24),
    AutoButtonColor = false,
    Text = isLocked and "LOCKED" or "UNLOCK",
    TextSize = 10,
    TextColor3 = Color3.fromRGB(245, 245, 245),
    Font = Enum.Font.GothamBold,
    BackgroundColor3 = Color3.fromRGB(16, 16, 18),
    BackgroundTransparency = 0,
    BorderSizePixel = 0,
    Parent = head,
})
corner(btnUnlock, 6)
stroke(btnUnlock, Color3.fromRGB(45, 45, 50), 1, 0.35)

local btnMin = New("TextButton", {
    Position = UDim2.new(1, -32, 0, 12),
    Size = UDim2.fromOffset(22, 24),
    AutoButtonColor = false,
    Text = "—",
    TextSize = 10,
    TextColor3 = Color3.fromRGB(245, 245, 245),
    Font = Enum.Font.GothamBold,
    BackgroundColor3 = Color3.fromRGB(16, 16, 18),
    BackgroundTransparency = 0,
    BorderSizePixel = 0,
    Parent = head,
})
corner(btnMin, 6)
stroke(btnMin, Color3.fromRGB(45, 45, 50), 1, 0.35)

-- Thin horizontal divider line below header
local topDivider = New("Frame", {
    Position = UDim2.new(0, 10, 0, 50),
    Size = UDim2.new(1, -20, 0, 1),
    BackgroundColor3 = Color3.fromRGB(55, 55, 60),
    BackgroundTransparency = 0.35,
    BorderSizePixel = 0,
    Parent = win,
})

-- Container for middle rows
local body = New("Frame", {
    Position = UDim2.fromOffset(0, 56),
    Size = UDim2.new(1, 0, 0, 160),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Parent = win,
})

-- Row 1: [ - ]  [   11000   ]  [ + ]
local rowVal = New("Frame", {
    Position = UDim2.fromOffset(10, 0),
    Size = UDim2.new(1, -20, 0, 38),
    BackgroundColor3 = Color3.fromRGB(14, 14, 17),
    BackgroundTransparency = 0.15,
    BorderSizePixel = 0,
    Parent = body,
})
corner(rowVal, 9)
stroke(rowVal, Color3.fromRGB(45, 45, 50), 1, 0.3)

local btnValMinus = New("TextButton", {
    Position = UDim2.fromOffset(5, 5),
    Size = UDim2.fromOffset(28, 28),
    AutoButtonColor = false,
    Text = "−",
    TextSize = 14,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.GothamBold,
    BackgroundColor3 = Color3.fromRGB(10, 10, 12),
    BackgroundTransparency = 0,
    BorderSizePixel = 0,
    Parent = rowVal,
})
corner(btnValMinus, 6)

local valBoxWrap = New("Frame", {
    Position = UDim2.fromOffset(38, 5),
    Size = UDim2.new(1, -76, 0, 28),
    BackgroundColor3 = Color3.fromRGB(5, 5, 7),
    BackgroundTransparency = 0,
    BorderSizePixel = 0,
    Parent = rowVal,
})
corner(valBoxWrap, 6)

local box = New("TextBox", {
    Size = UDim2.new(1, -8, 1, 0),
    Position = UDim2.fromOffset(4, 0),
    BackgroundTransparency = 1,
    Text = tostring(initValue),
    PlaceholderText = "15000",
    PlaceholderColor3 = Color3.fromRGB(120, 120, 125),
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.Code,
    TextSize = 12,
    ClearTextOnFocus = false,
    TextXAlignment = Enum.TextXAlignment.Center,
    Parent = valBoxWrap,
})

local btnValPlus = New("TextButton", {
    Position = UDim2.new(1, -33, 0, 5),
    Size = UDim2.fromOffset(28, 28),
    AutoButtonColor = false,
    Text = "+",
    TextSize = 14,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.GothamBold,
    BackgroundColor3 = Color3.fromRGB(10, 10, 12),
    BackgroundTransparency = 0,
    BorderSizePixel = 0,
    Parent = rowVal,
})
corner(btnValPlus, 6)

-- Row 2: GUI   [ - ]  100%  [ + ]
local rowGui = New("Frame", {
    Position = UDim2.fromOffset(10, 44),
    Size = UDim2.new(1, -20, 0, 34),
    BackgroundColor3 = Color3.fromRGB(14, 14, 17),
    BackgroundTransparency = 0.15,
    BorderSizePixel = 0,
    Parent = body,
})
corner(rowGui, 9)
stroke(rowGui, Color3.fromRGB(45, 45, 50), 1, 0.3)

New("TextLabel", {
    BackgroundTransparency = 1,
    Text = "GUI",
    TextSize = 11,
    TextColor3 = Color3.fromRGB(240, 240, 245),
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    Position = UDim2.fromOffset(12, 0),
    Size = UDim2.new(0, 50, 1, 0),
    Parent = rowGui,
})

local btnGuiMinus = New("TextButton", {
    Position = UDim2.fromOffset(74, 5),
    Size = UDim2.fromOffset(28, 24),
    AutoButtonColor = false,
    Text = "−",
    TextSize = 14,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.GothamBold,
    BackgroundColor3 = Color3.fromRGB(6, 6, 8),
    BackgroundTransparency = 0,
    BorderSizePixel = 0,
    Parent = rowGui,
})
corner(btnGuiMinus, 6)

local lblGuiPct = New("TextLabel", {
    BackgroundTransparency = 1,
    Text = tostring(guiAlphaPercent) .. "%",
    TextSize = 11,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Center,
    Position = UDim2.fromOffset(104, 0),
    Size = UDim2.fromOffset(48, 34),
    Parent = rowGui,
})

local btnGuiPlus = New("TextButton", {
    Position = UDim2.fromOffset(154, 5),
    Size = UDim2.fromOffset(28, 24),
    AutoButtonColor = false,
    Text = "+",
    TextSize = 14,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.GothamBold,
    BackgroundColor3 = Color3.fromRGB(6, 6, 8),
    BackgroundTransparency = 0,
    BorderSizePixel = 0,
    Parent = rowGui,
})
corner(btnGuiPlus, 6)

-- Row 3: Keybind    [ Y ]
local rowKb = New("Frame", {
    Position = UDim2.fromOffset(10, 84),
    Size = UDim2.new(1, -20, 0, 34),
    BackgroundColor3 = Color3.fromRGB(14, 14, 17),
    BackgroundTransparency = 0.15,
    BorderSizePixel = 0,
    Parent = body,
})
corner(rowKb, 9)
stroke(rowKb, Color3.fromRGB(45, 45, 50), 1, 0.3)

New("TextLabel", {
    BackgroundTransparency = 1,
    Text = "Keybind",
    TextSize = 11,
    TextColor3 = Color3.fromRGB(240, 240, 245),
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    Position = UDim2.fromOffset(12, 0),
    Size = UDim2.new(0, 75, 1, 0),
    Parent = rowKb,
})

local btnKb = New("TextButton", {
    Position = UDim2.fromOffset(90, 5),
    Size = UDim2.new(1, -162, 0, 24),
    AutoButtonColor = false,
    Text = "[" .. KB_MAIN.Name .. "]",
    TextSize = 11,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.GothamBlack,
    BackgroundColor3 = Color3.fromRGB(8, 8, 10),
    BackgroundTransparency = 0,
    BorderSizePixel = 0,
    Parent = rowKb,
})
corner(btnKb, 6)

local btnMode = New("TextButton", {
    Position = UDim2.new(1, -64, 0, 5),
    Size = UDim2.fromOffset(56, 24),
    AutoButtonColor = false,
    Text = packetMode,
    TextSize = 11,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.GothamBlack,
    BackgroundColor3 = Color3.fromRGB(28, 28, 32),
    BackgroundTransparency = 0,
    BorderSizePixel = 0,
    Parent = rowKb,
})
corner(btnMode, 6)

-- Row 4: CFRAME
local cframeOn = false
local cframeSettingsOpen = false

local rowCf = New("Frame", {
    Position = UDim2.fromOffset(10, 124),
    Size = UDim2.new(1, -20, 0, 34),
    BackgroundColor3 = Color3.fromRGB(14, 14, 17),
    BackgroundTransparency = 0.15,
    BorderSizePixel = 0,
    Parent = body,
})
corner(rowCf, 9)
stroke(rowCf, Color3.fromRGB(45, 45, 50), 1, 0.3)

New("TextLabel", {
    BackgroundTransparency = 1,
    Text = "CFRAME",
    TextSize = 11,
    TextColor3 = Color3.fromRGB(240, 240, 245),
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    Position = UDim2.fromOffset(12, 0),
    Size = UDim2.new(0, 68, 1, 0),
    Parent = rowCf,
})

local btnCfToggle = New("TextButton", {
    Position = UDim2.fromOffset(90, 5),
    Size = UDim2.fromOffset(72, 24),
    AutoButtonColor = false,
    Text = "OFF",
    TextSize = 11,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.GothamBlack,
    BackgroundColor3 = Color3.fromRGB(28, 28, 32),
    BackgroundTransparency = 0,
    BorderSizePixel = 0,
    Parent = rowCf,
})
corner(btnCfToggle, 6)

local btnCfGear = New("TextButton", {
    Position = UDim2.new(1, -32, 0, 5),
    Size = UDim2.fromOffset(24, 24),
    AutoButtonColor = false,
    Text = "⚙",
    TextSize = 14,
    TextColor3 = Color3.fromRGB(200, 200, 205),
    Font = Enum.Font.GothamBold,
    BackgroundColor3 = Color3.fromRGB(12, 12, 14),
    BackgroundTransparency = 0,
    BorderSizePixel = 0,
    Parent = rowCf,
})
corner(btnCfGear, 6)

-- Expandable CFRAME Settings Box
local cfDrawer = New("Frame", {
    Position = UDim2.fromOffset(10, 162),
    Size = UDim2.new(1, -20, 0, 34),
    BackgroundColor3 = Color3.fromRGB(14, 14, 17),
    BackgroundTransparency = 0.1,
    BorderSizePixel = 0,
    Visible = false,
    Parent = body,
})
corner(cfDrawer, 8)
stroke(cfDrawer, Color3.fromRGB(50, 50, 56), 1, 0.25)

New("TextLabel", {
    BackgroundTransparency = 1,
    Text = "STUD",
    TextSize = 10,
    TextColor3 = Color3.fromRGB(210, 210, 215),
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    Position = UDim2.fromOffset(10, 0),
    Size = UDim2.fromOffset(36, 34),
    Parent = cfDrawer,
})

local studBoxWrap = New("Frame", {
    Position = UDim2.fromOffset(48, 6),
    Size = UDim2.fromOffset(62, 22),
    BackgroundColor3 = Color3.fromRGB(6, 6, 8),
    BackgroundTransparency = 0,
    BorderSizePixel = 0,
    Parent = cfDrawer,
})
corner(studBoxWrap, 5)
stroke(studBoxWrap, Color3.fromRGB(55, 55, 62), 1, 0.2)

local boxStud = New("TextBox", {
    Size = UDim2.new(1, -6, 1, 0),
    Position = UDim2.fromOffset(3, 0),
    BackgroundTransparency = 1,
    Text = tostring(cfStuds),
    PlaceholderText = "8",
    PlaceholderColor3 = Color3.fromRGB(110, 110, 115),
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.Code,
    TextSize = 11,
    ClearTextOnFocus = false,
    TextXAlignment = Enum.TextXAlignment.Center,
    Parent = studBoxWrap,
})

New("TextLabel", {
    BackgroundTransparency = 1,
    Text = "TIME",
    TextSize = 10,
    TextColor3 = Color3.fromRGB(210, 210, 215),
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    Position = UDim2.fromOffset(124, 0),
    Size = UDim2.fromOffset(36, 34),
    Parent = cfDrawer,
})

local timeBoxWrap = New("Frame", {
    Position = UDim2.fromOffset(162, 6),
    Size = UDim2.new(1, -170, 0, 22),
    BackgroundColor3 = Color3.fromRGB(6, 6, 8),
    BackgroundTransparency = 0,
    BorderSizePixel = 0,
    Parent = cfDrawer,
})
corner(timeBoxWrap, 5)
stroke(timeBoxWrap, Color3.fromRGB(55, 55, 62), 1, 0.2)

local boxTime = New("TextBox", {
    Size = UDim2.new(1, -6, 1, 0),
    Position = UDim2.fromOffset(3, 0),
    BackgroundTransparency = 1,
    Text = tostring(cfTime),
    PlaceholderText = "0.1",
    PlaceholderColor3 = Color3.fromRGB(110, 110, 115),
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.Code,
    TextSize = 11,
    ClearTextOnFocus = false,
    TextXAlignment = Enum.TextXAlignment.Center,
    Parent = timeBoxWrap,
})

-- Big Bottom Action Button
local on = false
local btn = New("TextButton", {
    Position = UDim2.fromOffset(10, 222),
    Size = UDim2.new(1, -20, 0, 44),
    AutoButtonColor = false,
    Text = "INACTIVE",
    TextSize = 13,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.GothamBlack,
    BackgroundColor3 = Color3.fromRGB(8, 8, 10),
    BackgroundTransparency = 0,
    BorderSizePixel = 0,
    Parent = win,
})
corner(btn, 10)
local btnStroke = stroke(btn, Color3.fromRGB(45, 45, 50), 1, 0.25)

-- ── Layout & Visual State Updaters ───────────────────────────────────────────
local minimized = false

local function updateWindowLayout()
    if minimized then
        body.Visible = false
        cfDrawer.Visible = false
        btn.Position = UDim2.fromOffset(10, 56)
        win.Size = UDim2.fromOffset(270, MINIMIZED_HEIGHT)
        return
    end
    body.Visible = true
    if cframeSettingsOpen then
        body.Size = UDim2.new(1, 0, 0, 200)
        cfDrawer.Visible = true
        btn.Position = UDim2.fromOffset(10, 260)
        win.Size = UDim2.fromOffset(270, EXPANDED_HEIGHT)
    else
        body.Size = UDim2.new(1, 0, 0, 160)
        cfDrawer.Visible = false
        btn.Position = UDim2.fromOffset(10, 222)
        win.Size = UDim2.fromOffset(270, BASE_HEIGHT)
    end
end

local function applyTransparency()
    lblGuiPct.Text = tostring(guiAlphaPercent) .. "%"

    -- Background image stays fully solid with no overlay
    bgImg.ImageTransparency = 0

    -- UI elements stay mostly solid (not see-through)
    local alpha = guiAlphaPercent / 100
    rowVal.BackgroundTransparency = math.clamp(1 - (alpha * 0.9), 0.05, 0.4)
    rowGui.BackgroundTransparency = math.clamp(1 - (alpha * 0.9), 0.05, 0.4)
    rowKb.BackgroundTransparency = math.clamp(1 - (alpha * 0.9), 0.05, 0.4)
    rowCf.BackgroundTransparency = math.clamp(1 - (alpha * 0.9), 0.05, 0.4)
    cfDrawer.BackgroundTransparency = math.clamp(1 - (alpha * 0.9), 0.05, 0.3)
    btn.BackgroundTransparency = 0
end

applyTransparency()

-- IMG button does nothing now
btnImg.Activated:Connect(function() end)

btnUnlock.Activated:Connect(function()
    isLocked = not isLocked
    btnUnlock.Text = isLocked and "LOCKED" or "UNLOCK"
    saveCfg("locked", isLocked)
end)

btnMin.Activated:Connect(function()
    minimized = not minimized
    btnMin.Text = minimized and "+" or "—"
    updateWindowLayout()
end)

btnGuiMinus.Activated:Connect(function()
    guiAlphaPercent = math.clamp(guiAlphaPercent - 10, 10, 100)
    saveCfg("gui_alpha", guiAlphaPercent)
    applyTransparency()
end)

btnGuiPlus.Activated:Connect(function()
    guiAlphaPercent = math.clamp(guiAlphaPercent + 10, 10, 100)
    saveCfg("gui_alpha", guiAlphaPercent)
    applyTransparency()
end)

btnCfGear.Activated:Connect(function()
    cframeSettingsOpen = not cframeSettingsOpen
    updateWindowLayout()
end)

local function updateCframeVisual()
    if cframeOn then
        btnCfToggle.Text = "ON"
        btnCfToggle.BackgroundColor3 = Color3.fromRGB(58, 58, 62)
    else
        btnCfToggle.Text = "OFF"
        btnCfToggle.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
    end
end

btnCfToggle.Activated:Connect(function()
    cframeOn = not cframeOn
    updateCframeVisual()
end)

local function parseCfSettings()
    local s = tonumber(boxStud.Text)
    if not s or s < 0 then s = 8 end
    cfStuds = s
    boxStud.Text = tostring(cfStuds)
    saveCfg("cf_studs", cfStuds)

    local t = tonumber(boxTime.Text)
    if not t or t <= 0 then t = 0.1 end
    cfTime = t
    boxTime.Text = tostring(cfTime)
    saveCfg("cf_time", cfTime)
end

boxStud.FocusLost:Connect(parseCfSettings)
boxTime.FocusLost:Connect(parseCfSettings)

-- ── Lógica principal (Packet Lagger intacto) ──────────────────────────────────
local Packet = { value = initValue, remote = nil, mode = packetMode }
_G.__PacketLagger = Packet
local alive = true
local fireserving = false
local fireThread = nil

local function stopFireServer()
    if not fireserving then return end
    fireserving = false
    if fireThread then pcall(task.cancel, fireThread); fireThread = nil end
end

local function startFireServer()
    if fireserving then return end
    local remote = Packet.remote
    if not remote then return end
    fireserving = true
    fireThread = task.spawn(function()
        local lastInt = Packet.value
        local lastMode = Packet.mode
        local payload = table.create(lastInt, function() end)
        while fireserving and alive do
            if Packet.value ~= lastInt or Packet.mode ~= lastMode then
                lastInt = Packet.value
                lastMode = Packet.mode
                payload = table.create(lastInt, function() end)
            end
            if Packet.mode == "V2" then
                for _ = 1, 3 do
                    pcall(function() remote:FireServer(payload) end)
                end
                task.wait(0.01)
            else
                pcall(function() remote:FireServer(payload) end)
                task.wait(0.01)
            end
        end
    end)
end

local function readValue()
    local n = tonumber((box.Text:gsub("[^%d]", "")))
    n = math.clamp(math.floor(n or Packet.value or DEFAULT_VALUE), MIN_V, MAX_V)
    box.Text = tostring(n); Packet.value = n
    return n
end

box.FocusLost:Connect(function()
    readValue(); saveCfg("value", Packet.value)
end)

btnValMinus.Activated:Connect(function()
    local cur = readValue()
    local nextVal = math.clamp(cur - 1000, MIN_V, MAX_V)
    box.Text = tostring(nextVal)
    Packet.value = nextVal
    saveCfg("value", Packet.value)
end)

btnValPlus.Activated:Connect(function()
    local cur = readValue()
    local nextVal = math.clamp(cur + 1000, MIN_V, MAX_V)
    box.Text = tostring(nextVal)
    Packet.value = nextVal
    saveCfg("value", Packet.value)
end)

local function paint()
    if on then
        btn.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
        btn.Text = "ACTIVE"
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        if btnStroke then btnStroke.Color = Color3.fromRGB(90, 90, 98) end
    else
        btn.BackgroundColor3 = Color3.fromRGB(8, 8, 10)
        btn.Text = "INACTIVE"
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        if btnStroke then btnStroke.Color = Color3.fromRGB(45, 45, 50) end
    end
    applyTransparency()
end

local function setOn(v)
    on = v and true or false
    if on then
        readValue()
        if not Packet.remote then Packet.remote = getRemote() end
        if not alive then return end
        if Packet.remote then
            startFireServer()
        else
            on = false
            paint()
            btn.Text = "NO REMOTE"
            task.delay(1.2, function() if not on then paint() end end)
            return
        end
    else
        stopFireServer()
    end
    paint()
end

btn.Activated:Connect(function() setOn(not on) end)

btnMode.Activated:Connect(function()
    Packet.mode = (Packet.mode == "V2") and "V1" or "V2"
    btnMode.Text = Packet.mode
    saveCfg("mode", Packet.mode)
end)

-- ── CFrame walk logic ──
task.spawn(function()
    while alive do
        if on and cframeOn then
            local ch = LocalPlayer.Character
            local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
            local hum = ch and ch:FindFirstChildOfClass("Humanoid")
            if hrp and hum then
                local d = hum.MoveDirection
                if d.Magnitude > 0.1 then
                    hrp.CFrame = hrp.CFrame + d * cfStuds
                end
            end
        end
        task.wait(cfTime)
    end
end)

-- ── Selector de keybind ──
local listeningFor = false
local listenConn   = nil

local function stopListening()
    listeningFor = false
    if listenConn then listenConn:Disconnect(); listenConn = nil end
    btnKb.Text = "[" .. KB_MAIN.Name .. "]"
    btnKb.BackgroundColor3 = Color3.fromRGB(8, 8, 10)
    btnKb.TextColor3 = Color3.fromRGB(255, 255, 255)
end

local function startListening()
    if listeningFor then stopListening(); return end
    stopListening()
    listeningFor = true

    btnKb.Text = "[...]"
    btnKb.BackgroundColor3 = Color3.fromRGB(45, 45, 52)
    btnKb.TextColor3 = Color3.fromRGB(255, 255, 255)

    listenConn = UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if input.KeyCode == Enum.KeyCode.Escape then
            stopListening(); return
        end
        if input.KeyCode == Enum.KeyCode.Unknown then return end
        KB_MAIN = input.KeyCode
        saveCfg("kb_main", tostring(KB_MAIN.Name))
        stopListening()
    end)
end

btnKb.Activated:Connect(startListening)

-- ── Keybind toggle ──
local kbCooldown = false
local function onToggleKeybind()
    if kbCooldown then return end
    kbCooldown = true
    setOn(not on)
    task.delay(0.3, function() kbCooldown = false end)
end

local globalConns = {}

globalConns[#globalConns + 1] = UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if listeningFor then return end
    if gameProcessed then return end
    if input.KeyCode == KB_MAIN then
        onToggleKeybind()
    end
end)

-- ── Arrastrar ventana ──
do
    local dragging, startPos, startMouse
    head.InputBegan:Connect(function(i)
        if isLocked then return end
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging, startPos, startMouse = true, win.Position, i.Position
        end
    end)
    globalConns[#globalConns + 1] = UserInputService.InputChanged:Connect(function(i)
        if dragging and not isLocked and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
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

task.spawn(function()
    local r = getRemote()
    if alive and r then Packet.remote = r end
end)

function Packet.Destroy()
    alive = false
    stopFireServer()
    stopListening()
    for _, c in ipairs(globalConns) do pcall(function() c:Disconnect() end) end
    table.clear(globalConns)
    pcall(function() gui:Destroy() end)
    if _G.__PacketLagger == Packet then _G.__PacketLagger = nil end
end

gui.Parent = guiParent()