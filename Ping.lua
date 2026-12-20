-- Nine Ping Lagger + Auto Brainrot
-- PC + Controller keybind | Customizable | Auto-save | Auto Brainrot Detection

local UserInputService = game:GetService("UserInputService")
local TweenService     = game:GetService("TweenService")
local HttpService      = game:GetService("HttpService")
local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService") -- new

local plr              = Players.LocalPlayer
local plrGui           = plr:WaitForChild("PlayerGui")

-- ══════════════════════════════════════════════════════════════════════
-- CONFIG & SAVE
-- ══════════════════════════════════════════════════════════════════════
local CONFIG_FILE = "NinePingLagger_Config.json"

local DEFAULT_CFG = {
    power         = 100000,
    interval      = 0.125,
    keybindKb     = "F",
    keybindGp     = "ButtonR2",
    autoBrainrot  = true,
    bgIndex       = 1,   -- 1,2,3 for the three backgrounds
}

local cfg = {
    power         = DEFAULT_CFG.power,
    interval      = DEFAULT_CFG.interval,
    keybindKb     = DEFAULT_CFG.keybindKb,
    keybindGp     = DEFAULT_CFG.keybindGp,
    autoBrainrot  = DEFAULT_CFG.autoBrainrot,
    bgIndex       = DEFAULT_CFG.bgIndex,
}

local function resolveKb(name)
    if not name or name == "" or name == "None" then return nil end
    local ok, val = pcall(function() return Enum.KeyCode[name] end)
    return (ok and val) or nil
end

local function saveConfig()
    local ok, encoded = pcall(function() return HttpService:JSONEncode(cfg) end)
    if ok and encoded and writefile then
        pcall(writefile, CONFIG_FILE, encoded)
    end
end

local function loadConfig()
    if not (isfile and readfile and isfile(CONFIG_FILE)) then return end
    local ok, data = pcall(function() return HttpService:JSONDecode(readfile(CONFIG_FILE)) end)
    if not ok or type(data) ~= "table" then return end

    cfg.power         = tonumber(data.power) or DEFAULT_CFG.power
    cfg.interval      = tonumber(data.interval) or DEFAULT_CFG.interval
    cfg.keybindKb     = type(data.keybindKb) == "string" and data.keybindKb or DEFAULT_CFG.keybindKb
    cfg.keybindGp     = type(data.keybindGp) == "string" and data.keybindGp or DEFAULT_CFG.keybindGp
    cfg.autoBrainrot  = type(data.autoBrainrot) == "boolean" and data.autoBrainrot or DEFAULT_CFG.autoBrainrot
    cfg.bgIndex       = tonumber(data.bgIndex) or DEFAULT_CFG.bgIndex
    if cfg.bgIndex < 1 or cfg.bgIndex > 4 then cfg.bgIndex = 1 end
end

loadConfig()

local active           = false
local listeningFor     = nil
local remote           = nil
local brainrotMode     = false
local lastBrainrotState = false
local manualOverride   = false -- true when user manually turned it off while holding brainrot

-- ══════════════════════════════════════════════════════════════════════
-- COLOURS
-- ══════════════════════════════════════════════════════════════════════
local C = {
    bg      = Color3.fromRGB(5,   8,  18),
    panel   = Color3.fromRGB(8,  12,  28),
    card    = Color3.fromRGB(12, 18,  40),
    purple1 = Color3.fromRGB(30, 90, 200),   -- blue1
    purple2 = Color3.fromRGB(50,140, 255),   -- blue2
    purple3 = Color3.fromRGB(90,180, 255),   -- blue3
    glow    = Color3.fromRGB(15, 50, 130),
    white   = Color3.fromRGB(230,240, 255),
    dim     = Color3.fromRGB(90,130, 180),
    green   = Color3.fromRGB(100,255, 160),
    yellow  = Color3.fromRGB(255, 220, 60),
    red     = Color3.fromRGB(255,100, 120),
    waiting = Color3.fromRGB(255, 190,  50),
    inputBg = Color3.fromRGB(6,  10,  25),
    black   = Color3.fromRGB(0, 0, 0),
}

local T = {
    bg      = 0.55,   -- more transparent
    panel   = 0.50,
    card    = 0.45,
    header  = 0.25,
    inputBg = 0.35,
}


-- Background image asset IDs (Roblox)
local BG_IDS = {
    "82663575615996",
    "118113342284776",
    "104386442898476",
    "139373696666528",  -- Christmas
}

local mainBgImg = nil
local setBgImg  = nil

local function applyBackground(index)
    index = math.max(1, math.min(index or 1, #BG_IDS))
    cfg.bgIndex = index
    local asset = "rbxassetid://" .. BG_IDS[index]
    if mainBgImg then
        mainBgImg.Image = asset
    end
    if setBgImg then
        setBgImg.Image = asset
    end
    saveConfig()
end

-- ══════════════════════════════════════════════════════════════════════
-- DESTROY OLD GUI
-- ══════════════════════════════════════════════════════════════════════
for _, kid in pairs(plrGui:GetChildren()) do
    if kid.Name == "NinePingLaggerGui" then kid:Destroy() end
end

local screen = Instance.new("ScreenGui")
screen.Name         = "NinePingLaggerGui"
screen.ResetOnSpawn = false
screen.DisplayOrder = 15
screen.Parent       = plrGui

-- ══════════════════════════════════════════════════════════════════════
-- HELPERS
-- ══════════════════════════════════════════════════════════════════════
local function applyGradient(parent, c1, c2, rotation)
    local g = Instance.new("UIGradient", parent)
    g.Color    = ColorSequence.new({ ColorSequenceKeypoint.new(0,c1), ColorSequenceKeypoint.new(1,c2) })
    g.Rotation = rotation or 135
    return g
end

local function tw(obj, props, t)
    TweenService:Create(obj,
        TweenInfo.new(t or 0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        props):Play()
end

local function makeDraggable(frame)
    local dragging, dragStart, startPos
    frame.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1
        or i.UserInputType == Enum.UserInputType.Touch then
            dragging  = true
            dragStart = i.Position
            startPos  = frame.Position
            i.Changed:Connect(function()
                if i.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    frame.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement
                      or i.UserInputType == Enum.UserInputType.Touch) then
            local d = i.Position - dragStart
            frame.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + d.X,
                startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end)
end

local function isGamepad(kc)
    local n = kc.Name
    return n:sub(1,6)=="Button" or n:sub(1,10)=="Thumbstick"
        or n:sub(1,4)=="DPad" or n=="ButtonSelect" or n=="ButtonStart"
end

local BLACKLISTED = {
    [Enum.KeyCode.Escape]      = true,
    [Enum.KeyCode.LeftControl] = true,
    [Enum.KeyCode.Unknown]     = true,
}

-- ══════════════════════════════════════════════════════════════════════
-- MAIN WINDOW
-- ══════════════════════════════════════════════════════════════════════
local MAIN_W, MAIN_H = 195, 82

local mainFrame = Instance.new("Frame")
mainFrame.Name             = "MainFrame"
mainFrame.Size             = UDim2.new(0, MAIN_W, 0, MAIN_H)
mainFrame.Position         = UDim2.new(0.5, -MAIN_W/2, 0.5, -MAIN_H/2)
mainFrame.BorderSizePixel  = 0
mainFrame.Active           = true
mainFrame.ClipsDescendants = false
mainFrame.Parent           = screen
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 12)
-- Transparent dark base, image will sit on top
mainFrame.BackgroundColor3 = C.black
mainFrame.BackgroundTransparency = 0.88

-- Background image
mainBgImg = Instance.new("ImageLabel", mainFrame)
mainBgImg.Name                 = "BgImage"
mainBgImg.Size                 = UDim2.new(1,0,1,0)
mainBgImg.Position             = UDim2.new(0,0,0,0)
mainBgImg.BackgroundTransparency = 1
mainBgImg.ImageTransparency    = 0.05
mainBgImg.ScaleType            = Enum.ScaleType.Crop
mainBgImg.ZIndex               = 0
mainBgImg.Image                = "rbxassetid://" .. BG_IDS[cfg.bgIndex or 1]
Instance.new("UICorner", mainBgImg).CornerRadius = UDim.new(0, 12)

-- Soft blue overlay gradient for readability
local overlay = Instance.new("Frame", mainFrame)
overlay.Size = UDim2.new(1,0,1,0)
overlay.BackgroundColor3 = C.bg
overlay.BackgroundTransparency = 0.82
overlay.BorderSizePixel = 0
overlay.ZIndex = 1
Instance.new("UICorner", overlay).CornerRadius = UDim.new(0, 12)
applyGradient(overlay, C.bg, Color3.fromRGB(5,15,40), 160)

local mainStroke = Instance.new("UIStroke", mainFrame)
mainStroke.Color        = C.purple3  -- bright blue
mainStroke.Thickness    = 1.8
mainStroke.Transparency = 0.15
-- Outer black-ish stroke effect via second stroke
local mainStrokeOuter = Instance.new("UIStroke", mainFrame)
mainStrokeOuter.Color        = C.black
mainStrokeOuter.Thickness    = 2.8
mainStrokeOuter.Transparency = 0.55

makeDraggable(mainFrame)

-- Title + Settings button (sin barra azul, sin status OFF/ON)
local titleLbl = Instance.new("TextLabel", mainFrame)
titleLbl.Size               = UDim2.new(1,-40,0,28)
titleLbl.Position           = UDim2.new(0,10,0,4)
titleLbl.BackgroundTransparency = 1
titleLbl.Text               = "NINE PING LAGGER"
titleLbl.TextColor3         = C.white
titleLbl.Font               = Enum.Font.GothamBlack
titleLbl.TextSize           = 10
titleLbl.TextXAlignment     = Enum.TextXAlignment.Left
titleLbl.TextStrokeTransparency = 0.35
titleLbl.TextStrokeColor3   = Color3.fromRGB(0,0,0)
titleLbl.ZIndex             = 5

local settingsEmojiBtn = Instance.new("TextButton", mainFrame)
settingsEmojiBtn.Size             = UDim2.new(0,24,0,24)
settingsEmojiBtn.Position         = UDim2.new(1,-30,0,6)
settingsEmojiBtn.BackgroundColor3 = Color3.fromRGB(0,0,0)
settingsEmojiBtn.BackgroundTransparency = 0.45
settingsEmojiBtn.BorderSizePixel  = 0
settingsEmojiBtn.AutoButtonColor  = false
settingsEmojiBtn.Text             = "⚙️"
settingsEmojiBtn.TextColor3       = C.white
settingsEmojiBtn.Font             = Enum.Font.GothamBlack
settingsEmojiBtn.TextSize         = 14
settingsEmojiBtn.ZIndex           = 6
Instance.new("UICorner", settingsEmojiBtn).CornerRadius = UDim.new(0,6)
local setBtnStroke = Instance.new("UIStroke", settingsEmojiBtn)
setBtnStroke.Color = C.purple3
setBtnStroke.Thickness = 1
setBtnStroke.Transparency = 0.4
settingsEmojiBtn.MouseEnter:Connect(function() 
    tw(settingsEmojiBtn,{BackgroundTransparency=0.2},0.1) 
end)
settingsEmojiBtn.MouseLeave:Connect(function() 
    tw(settingsEmojiBtn,{BackgroundTransparency=0.45},0.1) 
end)

-- Dummy statusLbl (para que no rompa el resto del código)
local statusLbl = Instance.new("TextLabel")
statusLbl.Text = "OFF"
statusLbl.Visible = false

-- Activate button
local activateBtn = Instance.new("TextButton", mainFrame)
activateBtn.Size             = UDim2.new(1,-14,0,28)
activateBtn.Position         = UDim2.new(0,7,0,38)
activateBtn.BackgroundColor3 = C.card
activateBtn.BackgroundTransparency = T.card
activateBtn.BorderSizePixel  = 0
activateBtn.AutoButtonColor  = false
activateBtn.Text             = ""
activateBtn.ZIndex           = 3
Instance.new("UICorner", activateBtn).CornerRadius = UDim.new(0,8)
local activateGrad = applyGradient(activateBtn, C.purple1, C.purple2, 135)

local activateStroke = Instance.new("UIStroke", activateBtn)
activateStroke.Color        = C.purple3
activateStroke.Thickness    = 1.2
activateStroke.Transparency = 0.4

local activateLbl = Instance.new("TextLabel", activateBtn)
activateLbl.Size            = UDim2.new(1,0,1,0)
activateLbl.BackgroundTransparency = 1
activateLbl.Text            = "ACTIVATE"
activateLbl.TextColor3      = C.white
activateLbl.Font            = Enum.Font.GothamBlack
activateLbl.TextSize        = 11
activateLbl.ZIndex          = 5

-- ══════════════════════════════════════════════════════════════════════
-- SETTINGS PANEL (with Auto Brainrot toggle)
-- ══════════════════════════════════════════════════════════════════════
local SET_W, SET_H = 175, 330

local settingsFrame = Instance.new("Frame")
settingsFrame.Name             = "SettingsPanel"
settingsFrame.Size             = UDim2.new(0,SET_W,0,SET_H)
settingsFrame.Position         = UDim2.new(0.5,-SET_W/2,0.5,-SET_H/2)
settingsFrame.BorderSizePixel  = 0
settingsFrame.Active           = true
settingsFrame.ClipsDescendants = true
settingsFrame.Visible          = false
settingsFrame.ZIndex           = 20
settingsFrame.Parent           = screen
Instance.new("UICorner", settingsFrame).CornerRadius = UDim.new(0,12)
settingsFrame.BackgroundColor3 = C.black
settingsFrame.BackgroundTransparency = 0.82

-- Background image for settings
setBgImg = Instance.new("ImageLabel", settingsFrame)
setBgImg.Name                 = "BgImage"
setBgImg.Size                 = UDim2.new(1,0,1,0)
setBgImg.BackgroundTransparency = 1
setBgImg.ImageTransparency    = 0.08
setBgImg.ScaleType            = Enum.ScaleType.Crop
setBgImg.ZIndex               = 0
setBgImg.Image                = "rbxassetid://" .. BG_IDS[cfg.bgIndex or 1]
Instance.new("UICorner", setBgImg).CornerRadius = UDim.new(0, 12)

local setOverlay = Instance.new("Frame", settingsFrame)
setOverlay.Size = UDim2.new(1,0,1,0)
setOverlay.BackgroundColor3 = C.panel
setOverlay.BackgroundTransparency = 0.75
setOverlay.BorderSizePixel = 0
setOverlay.ZIndex = 1
Instance.new("UICorner", setOverlay).CornerRadius = UDim.new(0, 12)
applyGradient(setOverlay, C.panel, Color3.fromRGB(5,10,30), 160)

local setStroke = Instance.new("UIStroke", settingsFrame)
setStroke.Color        = C.purple3
setStroke.Thickness    = 1.6
setStroke.Transparency = 0.2
local setStrokeOuter = Instance.new("UIStroke", settingsFrame)
setStrokeOuter.Color        = C.black
setStrokeOuter.Thickness    = 2.6
setStrokeOuter.Transparency = 0.5

makeDraggable(settingsFrame)

-- Settings header
local setHeader = Instance.new("Frame", settingsFrame)
setHeader.Size             = UDim2.new(1,0,0,28)
setHeader.BackgroundColor3 = C.glow
setHeader.BackgroundTransparency = T.header
setHeader.BorderSizePixel  = 0
setHeader.ZIndex           = 21
Instance.new("UICorner", setHeader).CornerRadius = UDim.new(0,12)
applyGradient(setHeader, C.glow, C.purple1, 135)

local setHeaderFill = Instance.new("Frame", settingsFrame)
setHeaderFill.Size             = UDim2.new(1,0,0,8)
setHeaderFill.Position         = UDim2.new(0,0,0,20)
setHeaderFill.BackgroundColor3 = C.glow
setHeaderFill.BackgroundTransparency = T.header
setHeaderFill.BorderSizePixel  = 0
setHeaderFill.ZIndex           = 21
applyGradient(setHeaderFill, C.glow, C.purple1, 135)

local setTitle = Instance.new("TextLabel", setHeader)
setTitle.Size               = UDim2.new(1,-80,1,0)
setTitle.Position           = UDim2.new(0,10,0,0)
setTitle.BackgroundTransparency = 1
setTitle.Text               = "Config"
setTitle.TextColor3         = C.white
setTitle.Font               = Enum.Font.GothamBlack
setTitle.TextSize           = 11
setTitle.TextXAlignment     = Enum.TextXAlignment.Left
setTitle.ZIndex             = 22

local setCloseBtn = Instance.new("TextButton", setHeader)
setCloseBtn.Size             = UDim2.new(0,24,0,24)
setCloseBtn.Position         = UDim2.new(1,-28,0.5,-12)
setCloseBtn.BackgroundColor3 = Color3.fromRGB(40,10,60)
setCloseBtn.BackgroundTransparency = 0.15
setCloseBtn.BorderSizePixel  = 0
setCloseBtn.AutoButtonColor  = false
setCloseBtn.Text             = "-"
setCloseBtn.TextColor3       = C.white
setCloseBtn.Font             = Enum.Font.GothamBlack
setCloseBtn.TextSize         = 16
setCloseBtn.ZIndex           = 23
Instance.new("UICorner", setCloseBtn).CornerRadius = UDim.new(0,6)
setCloseBtn.MouseEnter:Connect(function() tw(setCloseBtn,{BackgroundColor3=C.purple1},0.1) end)
setCloseBtn.MouseLeave:Connect(function() tw(setCloseBtn,{BackgroundColor3=Color3.fromRGB(40,10,60)},0.1) end)

-- ── Value input row builder ─────────────────────────────────
local function mkInputRow(yPos, labelText, getValue, onConfirm)
    local row = Instance.new("Frame", settingsFrame)
    row.Size             = UDim2.new(1,-16,0,30)
    row.Position         = UDim2.new(0,8,0,yPos)
    row.BackgroundColor3 = C.card
    row.BackgroundTransparency = T.card
    row.BorderSizePixel  = 0
    row.ZIndex           = 21
    Instance.new("UICorner", row).CornerRadius = UDim.new(0,8)
    local rs = Instance.new("UIStroke",row); rs.Color=C.glow; rs.Thickness=1; rs.Transparency=0.6

    local lbl = Instance.new("TextLabel", row)
    lbl.Size               = UDim2.new(0.45,0,1,0)
    lbl.Position           = UDim2.new(0,10,0,0)
    lbl.BackgroundTransparency = 1
    lbl.Text               = labelText
    lbl.TextColor3         = C.white
    lbl.Font               = Enum.Font.GothamBold
    lbl.TextSize           = 10
    lbl.TextXAlignment     = Enum.TextXAlignment.Left
    lbl.ZIndex             = 22

    local box = Instance.new("TextBox", row)
    box.Size               = UDim2.new(0,64,0,24)
    box.Position           = UDim2.new(1,-72,0.5,-12)
    box.BackgroundColor3   = C.inputBg
    box.BackgroundTransparency = T.inputBg
    box.BorderSizePixel    = 0
    box.Text               = tostring(getValue())
    box.TextColor3         = C.purple3
    box.Font               = Enum.Font.GothamBold
    box.TextSize           = 11
    box.ClearTextOnFocus   = false
    box.ZIndex             = 23
    Instance.new("UICorner", box).CornerRadius = UDim.new(0,6)

    local bs = Instance.new("UIStroke",box); bs.Color=C.glow; bs.Thickness=1; bs.Transparency=0.5

    box.Focused:Connect(function()   tw(bs,{Color=C.purple2,Transparency=0},0.12) end)
    box.FocusLost:Connect(function()
        tw(bs,{Color=C.glow,Transparency=0.5},0.12)
        local n = tonumber(box.Text)
        if n then
            onConfirm(n)
            box.Text = tostring(getValue())
            saveConfig()
        else
            box.Text = tostring(getValue())
        end
    end)

    return box
end

-- ── Keybind row builder ──────────────────────────────────────
local kbBindBtn, gpBindBtn

local function updateKbLabels()
    if kbBindBtn then
        if listeningFor == "kb" then
            kbBindBtn.Text      = "Press a key..."
            kbBindBtn.TextColor3 = C.waiting
        else
            kbBindBtn.Text      = cfg.keybindKb ~= "" and cfg.keybindKb or "None"
            kbBindBtn.TextColor3 = C.purple3
        end
    end
    if gpBindBtn then
        if listeningFor == "gp" then
            gpBindBtn.Text      = "Press a button..."
            gpBindBtn.TextColor3 = C.waiting
        else
            gpBindBtn.Text      = cfg.keybindGp ~= "" and cfg.keybindGp or "None"
            gpBindBtn.TextColor3 = C.purple3
        end
    end
end

local function mkKeybindRow(yPos, labelText, which)
    local row = Instance.new("Frame", settingsFrame)
    row.Size             = UDim2.new(1,-16,0,30)
    row.Position         = UDim2.new(0,8,0,yPos)
    row.BackgroundColor3 = C.card
    row.BackgroundTransparency = T.card
    row.BorderSizePixel  = 0
    row.ZIndex           = 21
    Instance.new("UICorner", row).CornerRadius = UDim.new(0,8)
    local rs = Instance.new("UIStroke",row); rs.Color=C.glow; rs.Thickness=1; rs.Transparency=0.6

    local lbl = Instance.new("TextLabel", row)
    lbl.Size               = UDim2.new(0.4,0,1,0)
    lbl.Position           = UDim2.new(0,10,0,0)
    lbl.BackgroundTransparency = 1
    lbl.Text               = labelText
    lbl.TextColor3         = C.white
    lbl.Font               = Enum.Font.GothamBold
    lbl.TextSize           = 10
    lbl.TextXAlignment     = Enum.TextXAlignment.Left
    lbl.ZIndex             = 22

    local bindBtn = Instance.new("TextButton", row)
    bindBtn.Size             = UDim2.new(0,72,0,22)
    bindBtn.Position         = UDim2.new(1,-82,0.5,-11)
    bindBtn.BackgroundColor3 = C.inputBg
    bindBtn.BackgroundTransparency = T.inputBg
    bindBtn.BorderSizePixel  = 0
    bindBtn.AutoButtonColor  = false
    bindBtn.Font             = Enum.Font.GothamBold
    bindBtn.TextSize         = 9
    bindBtn.TextColor3       = C.purple3
    bindBtn.ZIndex           = 23
    bindBtn.Text             = which == "kb" and cfg.keybindKb or cfg.keybindGp
    Instance.new("UICorner", bindBtn).CornerRadius = UDim.new(0,6)

    local bStr = Instance.new("UIStroke",bindBtn); bStr.Color=C.glow; bStr.Thickness=1; bStr.Transparency=0.5
    bindBtn.MouseEnter:Connect(function() tw(bStr,{Color=C.purple2,Transparency=0},0.1) end)
    bindBtn.MouseLeave:Connect(function() tw(bStr,{Color=C.glow,Transparency=0.5},0.1) end)

    bindBtn.MouseButton1Click:Connect(function()
        listeningFor = (listeningFor == which) and nil or which
        updateKbLabels()
    end)

    if which == "kb" then kbBindBtn = bindBtn end
    if which == "gp" then gpBindBtn = bindBtn end

    return bindBtn
end

-- ── Auto Brainrot toggle row ────────────────────────────────
local autoBrainrotBtn -- will be referenced later

local function createBrainrotRow(yPos)
    local row = Instance.new("Frame", settingsFrame)
    row.Size             = UDim2.new(1,-16,0,30)
    row.Position         = UDim2.new(0,8,0,yPos)
    row.BackgroundColor3 = C.card
    row.BackgroundTransparency = T.card
    row.BorderSizePixel  = 0
    row.ZIndex           = 21
    Instance.new("UICorner", row).CornerRadius = UDim.new(0,8)
    local rs = Instance.new("UIStroke",row); rs.Color=C.glow; rs.Thickness=1; rs.Transparency=0.6

    local lbl = Instance.new("TextLabel", row)
    lbl.Size               = UDim2.new(0.65,0,1,0)
    lbl.Position           = UDim2.new(0,10,0,0)
    lbl.BackgroundTransparency = 1
    lbl.Text               = "Auto Brainrot"
    lbl.TextColor3         = C.white
    lbl.Font               = Enum.Font.GothamBold
    lbl.TextSize           = 10
    lbl.TextXAlignment     = Enum.TextXAlignment.Left
    lbl.ZIndex             = 22

    -- Toggle switch (no text)
    local track = Instance.new("Frame", row)
    track.Size             = UDim2.new(0, 44, 0, 22)
    track.Position         = UDim2.new(1, -54, 0.5, -11)
    track.BackgroundColor3 = cfg.autoBrainrot and Color3.fromRGB(40, 180, 100) or Color3.fromRGB(50, 25, 40)
    track.BorderSizePixel  = 0
    track.ZIndex           = 22
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)
    local trackStroke = Instance.new("UIStroke", track)
    trackStroke.Color = cfg.autoBrainrot and Color3.fromRGB(100, 255, 160) or Color3.fromRGB(130, 60, 80)
    trackStroke.Thickness = 1.2
    trackStroke.Transparency = 0.25

    local knob = Instance.new("Frame", track)
    knob.Size             = UDim2.new(0, 18, 0, 18)
    knob.Position         = cfg.autoBrainrot and UDim2.new(1, -20, 0.5, -9) or UDim2.new(0, 2, 0.5, -9)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    knob.BorderSizePixel  = 0
    knob.ZIndex           = 24
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local hitBtn = Instance.new("TextButton", track)
    hitBtn.Size = UDim2.new(1, 0, 1, 0)
    hitBtn.BackgroundTransparency = 1
    hitBtn.Text = ""
    hitBtn.ZIndex = 25

    local function refreshToggle()
        tw(track, {
            BackgroundColor3 = cfg.autoBrainrot and Color3.fromRGB(40, 180, 100) or Color3.fromRGB(50, 25, 40)
        }, 0.15)
        trackStroke.Color = cfg.autoBrainrot and Color3.fromRGB(100, 255, 160) or Color3.fromRGB(130, 60, 80)
        tw(knob, {
            Position = cfg.autoBrainrot and UDim2.new(1, -20, 0.5, -9) or UDim2.new(0, 2, 0.5, -9)
        }, 0.15)
    end

    hitBtn.MouseButton1Click:Connect(function()
        cfg.autoBrainrot = not cfg.autoBrainrot
        refreshToggle()
        saveConfig()
    end)

    -- Compatible object for reset/openSettings
    autoBrainrotBtn = {
        Text = "",
        BackgroundColor3 = Color3.new(0,0,0),
        _refresh = refreshToggle,
    }
    setmetatable(autoBrainrotBtn, {
        __newindex = function(_, k, v)
            if k == "BackgroundColor3" or k == "Text" then
                refreshToggle()
            end
        end
    })

    return hitBtn
end

-- Build rows
local Y = 36
local GAP = 4

-- ── Small circle with Power + Delay INSIDE ──
local circleFrame = Instance.new("Frame", settingsFrame)
circleFrame.Size             = UDim2.new(0, 110, 0, 110)
circleFrame.Position         = UDim2.new(0.5, -55, 0, Y)
circleFrame.BackgroundColor3 = Color3.fromRGB(8, 12, 28)
circleFrame.BackgroundTransparency = 0.1
circleFrame.BorderSizePixel  = 0
circleFrame.ZIndex           = 21
Instance.new("UICorner", circleFrame).CornerRadius = UDim.new(1, 0)
local circStroke = Instance.new("UIStroke", circleFrame)
circStroke.Color = C.purple3
circStroke.Thickness = 2
circStroke.Transparency = 0.15
applyGradient(circleFrame, Color3.fromRGB(12,18,40), Color3.fromRGB(5,8,20), 135)

-- Power label
local powerLbl = Instance.new("TextLabel", circleFrame)
powerLbl.Size               = UDim2.new(1, 0, 0, 11)
powerLbl.Position           = UDim2.new(0, 0, 0, 14)
powerLbl.BackgroundTransparency = 1
powerLbl.Text               = "Power"
powerLbl.TextColor3         = C.dim
powerLbl.Font               = Enum.Font.GothamBold
powerLbl.TextSize           = 8
powerLbl.ZIndex             = 22

-- Power input
local powerBox = Instance.new("TextBox", circleFrame)
powerBox.Size             = UDim2.new(0, 78, 0, 20)
powerBox.Position         = UDim2.new(0.5, -39, 0, 26)
powerBox.BackgroundColor3 = Color3.fromRGB(0,0,0)
powerBox.BackgroundTransparency = 0.35
powerBox.BorderSizePixel  = 0
powerBox.Text             = tostring(cfg.power)
powerBox.TextColor3       = C.white
powerBox.Font             = Enum.Font.GothamBlack
powerBox.TextSize         = 11
powerBox.ClearTextOnFocus = false
powerBox.ZIndex           = 23
Instance.new("UICorner", powerBox).CornerRadius = UDim.new(0, 5)
local ps = Instance.new("UIStroke", powerBox)
ps.Color = C.purple3
ps.Thickness = 1
ps.Transparency = 0.45
powerBox.FocusLost:Connect(function()
    local n = tonumber(powerBox.Text)
    if n then
        cfg.power = math.max(1, n)
        powerBox.Text = tostring(cfg.power)
        saveConfig()
    else
        powerBox.Text = tostring(cfg.power)
    end
end)

-- Delay label
local delayLbl = Instance.new("TextLabel", circleFrame)
delayLbl.Size               = UDim2.new(1, 0, 0, 11)
delayLbl.Position           = UDim2.new(0, 0, 0, 54)
delayLbl.BackgroundTransparency = 1
delayLbl.Text               = "Delay"
delayLbl.TextColor3         = C.dim
delayLbl.Font               = Enum.Font.GothamBold
delayLbl.TextSize           = 8
delayLbl.ZIndex             = 22

-- Delay input
local intervalBox = Instance.new("TextBox", circleFrame)
intervalBox.Size             = UDim2.new(0, 78, 0, 20)
intervalBox.Position         = UDim2.new(0.5, -39, 0, 66)
intervalBox.BackgroundColor3 = Color3.fromRGB(0,0,0)
intervalBox.BackgroundTransparency = 0.35
intervalBox.BorderSizePixel  = 0
intervalBox.Text             = tostring(cfg.interval)
intervalBox.TextColor3       = C.white
intervalBox.Font             = Enum.Font.GothamBlack
intervalBox.TextSize         = 11
intervalBox.ClearTextOnFocus = false
intervalBox.ZIndex           = 23
Instance.new("UICorner", intervalBox).CornerRadius = UDim.new(0, 5)
local ds = Instance.new("UIStroke", intervalBox)
ds.Color = C.purple3
ds.Thickness = 1
ds.Transparency = 0.45
intervalBox.FocusLost:Connect(function()
    local n = tonumber(intervalBox.Text)
    if n then
        cfg.interval = math.max(0.01, n)
        intervalBox.Text = tostring(cfg.interval)
        saveConfig()
    else
        intervalBox.Text = tostring(cfg.interval)
    end
end)

Y = Y + 118

createBrainrotRow(Y)
Y = Y + 30 + GAP

mkKeybindRow(Y, "Keybind", "kb")
Y = Y + 30 + GAP

-- Background selector with visible thumbnails
local bgDiv = Instance.new("Frame", settingsFrame)
bgDiv.Size             = UDim2.new(1,-16,0,1)
bgDiv.Position         = UDim2.new(0,8,0,Y)
bgDiv.BackgroundColor3 = C.glow
bgDiv.BorderSizePixel  = 0
bgDiv.BackgroundTransparency = 0.5
bgDiv.ZIndex           = 21
Y = Y + 6

local bgSectLbl = Instance.new("TextLabel", settingsFrame)
bgSectLbl.Size               = UDim2.new(1,-16,0,14)
bgSectLbl.Position           = UDim2.new(0,8,0,Y)
bgSectLbl.BackgroundTransparency = 1
bgSectLbl.Text               = "BACKGROUND"
bgSectLbl.TextColor3         = C.dim
bgSectLbl.Font               = Enum.Font.GothamBold
bgSectLbl.TextSize           = 8
bgSectLbl.TextXAlignment     = Enum.TextXAlignment.Left
bgSectLbl.ZIndex             = 21
Y = Y + 16

local bgRow = Instance.new("Frame", settingsFrame)
bgRow.Size             = UDim2.new(1,-16,0,40)
bgRow.Position         = UDim2.new(0,8,0,Y)
bgRow.BackgroundColor3 = C.card
bgRow.BackgroundTransparency = T.card
bgRow.BorderSizePixel  = 0
bgRow.ZIndex           = 21
Instance.new("UICorner", bgRow).CornerRadius = UDim.new(0,8)

local bgButtons = {}

local function makeBgThumb(i, x)
    local btn = Instance.new("ImageButton", bgRow)
    btn.Size             = UDim2.new(0, 34, 0, 32)
    btn.Position         = UDim2.new(0, x, 0.5, -16)
    btn.BackgroundColor3 = Color3.fromRGB(0,0,0)
    btn.BackgroundTransparency = 0.3
    btn.BorderSizePixel  = 0
    btn.AutoButtonColor  = false
    btn.Image            = "rbxassetid://" .. BG_IDS[i]
    btn.ScaleType        = Enum.ScaleType.Crop
    btn.ZIndex           = 22
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0,6)
    
    local bs = Instance.new("UIStroke", btn)
    bs.Color = (cfg.bgIndex == i) and C.purple3 or C.dim
    bs.Thickness = (cfg.bgIndex == i) and 2 or 1
    bs.Transparency = (cfg.bgIndex == i) and 0 or 0.5
    
    btn.MouseButton1Click:Connect(function()
        applyBackground(i)
        for idx, b in pairs(bgButtons) do
            local stroke = b:FindFirstChildOfClass("UIStroke")
            if stroke then
                stroke.Color = (cfg.bgIndex == idx) and C.purple3 or C.dim
                stroke.Thickness = (cfg.bgIndex == idx) and 2 or 1
                stroke.Transparency = (cfg.bgIndex == idx) and 0 or 0.5
            end
        end
    end)
    
    bgButtons[i] = btn
    return btn
end

makeBgThumb(1, 6)
makeBgThumb(2, 44)
makeBgThumb(3, 82)
makeBgThumb(4, 120)
Y = Y + 42 + GAP

-- Reset to defaults button
local resetBtn = Instance.new("TextButton", settingsFrame)
resetBtn.Size             = UDim2.new(1,-16,0,24)
resetBtn.Position         = UDim2.new(0,8,0,Y)
resetBtn.BackgroundColor3 = C.glow
resetBtn.BorderSizePixel  = 0
resetBtn.AutoButtonColor  = false
resetBtn.Text             = "Reset Defaults"
resetBtn.TextColor3       = C.white
resetBtn.Font             = Enum.Font.GothamBold
resetBtn.TextSize         = 10
resetBtn.ZIndex           = 21
Instance.new("UICorner", resetBtn).CornerRadius = UDim.new(0,7)
applyGradient(resetBtn, C.glow, C.purple1, 135)
resetBtn.MouseEnter:Connect(function() tw(resetBtn,{BackgroundColor3=C.purple1},0.1) end)
resetBtn.MouseLeave:Connect(function() tw(resetBtn,{BackgroundColor3=C.glow},0.1) end)

-- ══════════════════════════════════════════════════════════════════════
-- RESET CONFIRM DIALOG
-- ══════════════════════════════════════════════════════════════════════
local confirmBackdrop = Instance.new("Frame")
confirmBackdrop.Name                   = "ConfirmBackdrop"
confirmBackdrop.Size                   = UDim2.new(1,0,1,0)
confirmBackdrop.BackgroundColor3       = Color3.fromRGB(0,0,0)
confirmBackdrop.BackgroundTransparency = 0.45
confirmBackdrop.BorderSizePixel        = 0
confirmBackdrop.Visible                = false
confirmBackdrop.ZIndex                 = 50
confirmBackdrop.Parent                 = screen

local confirmBox = Instance.new("Frame", confirmBackdrop)
confirmBox.Size             = UDim2.new(0,210,0,120)
confirmBox.Position         = UDim2.new(0.5,-105,0.5,-60)
confirmBox.BackgroundColor3 = C.panel
confirmBox.BackgroundTransparency = T.panel
confirmBox.BorderSizePixel  = 0
confirmBox.ZIndex           = 51
Instance.new("UICorner", confirmBox).CornerRadius = UDim.new(0,10)
applyGradient(confirmBox, C.panel, Color3.fromRGB(10,4,28), 160)

local cStroke = Instance.new("UIStroke", confirmBox)
cStroke.Color = C.purple1; cStroke.Thickness = 1.3; cStroke.Transparency = 0.3

local confirmLbl = Instance.new("TextLabel", confirmBox)
confirmLbl.Size               = UDim2.new(1,-16,0,58)
confirmLbl.Position           = UDim2.new(0,8,0,8)
confirmLbl.BackgroundTransparency = 1
confirmLbl.Text               = "Reset all settings to defaults?"
confirmLbl.TextWrapped        = true
confirmLbl.TextColor3         = C.white
confirmLbl.Font               = Enum.Font.GothamBold
confirmLbl.TextSize           = 11
confirmLbl.ZIndex             = 52

local confirmYes = Instance.new("TextButton", confirmBox)
confirmYes.Size             = UDim2.new(0,92,0,30)
confirmYes.Position         = UDim2.new(0,8,1,-38)
confirmYes.BackgroundColor3 = C.glow
confirmYes.BorderSizePixel  = 0
confirmYes.AutoButtonColor  = false
confirmYes.Text             = "Confirm"
confirmYes.TextColor3       = C.white
confirmYes.Font             = Enum.Font.GothamBlack
confirmYes.TextSize         = 11
confirmYes.ZIndex           = 52
Instance.new("UICorner", confirmYes).CornerRadius = UDim.new(0,7)
applyGradient(confirmYes, C.glow, C.purple1, 135)

local confirmNo = Instance.new("TextButton", confirmBox)
confirmNo.Size             = UDim2.new(0,92,0,30)
confirmNo.Position         = UDim2.new(1,-100,1,-38)
confirmNo.BackgroundColor3 = C.card
confirmNo.BorderSizePixel  = 0
confirmNo.AutoButtonColor  = false
confirmNo.Text             = "Cancel"
confirmNo.TextColor3       = C.dim
confirmNo.Font             = Enum.Font.GothamBold
confirmNo.TextSize         = 11
confirmNo.ZIndex           = 52
Instance.new("UICorner", confirmNo).CornerRadius = UDim.new(0,7)

confirmYes.MouseEnter:Connect(function() tw(confirmYes,{BackgroundColor3=C.purple1},0.1) end)
confirmYes.MouseLeave:Connect(function() tw(confirmYes,{BackgroundColor3=C.glow},0.1) end)
confirmNo.MouseEnter:Connect(function()  tw(confirmNo,{TextColor3=C.white},0.1) end)
confirmNo.MouseLeave:Connect(function()  tw(confirmNo,{TextColor3=C.dim},0.1) end)

local function hideConfirm() confirmBackdrop.Visible = false end

confirmNo.MouseButton1Click:Connect(hideConfirm)

confirmYes.MouseButton1Click:Connect(function()
    cfg.power     = DEFAULT_CFG.power
    cfg.interval  = DEFAULT_CFG.interval
    cfg.keybindKb = DEFAULT_CFG.keybindKb
    cfg.keybindGp = DEFAULT_CFG.keybindGp
    cfg.autoBrainrot = DEFAULT_CFG.autoBrainrot
    cfg.bgIndex   = DEFAULT_CFG.bgIndex
    powerBox.Text    = tostring(cfg.power)
    intervalBox.Text = tostring(cfg.interval)
    
    
    updateKbLabels()
    if autoBrainrotBtn and autoBrainrotBtn._refresh then
        autoBrainrotBtn._refresh()
    end
    applyBackground(cfg.bgIndex)
    saveConfig()
    hideConfirm()
end)

resetBtn.MouseButton1Click:Connect(function()
    confirmLbl.Text = "Reset all settings to defaults?"
    confirmBackdrop.Visible = true
end)

-- ══════════════════════════════════════════════════════════════════════
-- SETTINGS OPEN / CLOSE / COLLAPSE
-- ══════════════════════════════════════════════════════════════════════
local settingsOpen = false
local settingsCollapsed = false
local COLLAPSED_H = 36

-- Mini collapsed bar (only "Config" + + button)
local collapsedBar = Instance.new("Frame")
collapsedBar.Name             = "CollapsedConfig"
collapsedBar.Size             = UDim2.new(0, 130, 0, COLLAPSED_H)
collapsedBar.Position         = UDim2.new(0.5, -65, 0.5, -18)
collapsedBar.BackgroundColor3 = C.black
collapsedBar.BackgroundTransparency = 0.35
collapsedBar.BorderSizePixel  = 0
collapsedBar.Visible          = false
collapsedBar.ZIndex           = 20
collapsedBar.Parent           = screen
Instance.new("UICorner", collapsedBar).CornerRadius = UDim.new(0, 10)
local colStroke = Instance.new("UIStroke", collapsedBar)
colStroke.Color = C.purple3
colStroke.Thickness = 1.5
colStroke.Transparency = 0.25

local colTitle = Instance.new("TextLabel", collapsedBar)
colTitle.Size               = UDim2.new(1, -40, 1, 0)
colTitle.Position           = UDim2.new(0, 10, 0, 0)
colTitle.BackgroundTransparency = 1
colTitle.Text               = "Config"
colTitle.TextColor3         = C.white
colTitle.Font               = Enum.Font.GothamBlack
colTitle.TextSize           = 12
colTitle.TextXAlignment     = Enum.TextXAlignment.Left
colTitle.ZIndex             = 21

local expandBtn = Instance.new("TextButton", collapsedBar)
expandBtn.Size             = UDim2.new(0, 24, 0, 24)
expandBtn.Position         = UDim2.new(1, -30, 0.5, -12)
expandBtn.BackgroundColor3 = Color3.fromRGB(0,0,0)
expandBtn.BackgroundTransparency = 0.4
expandBtn.BorderSizePixel  = 0
expandBtn.AutoButtonColor  = false
expandBtn.Text             = "+"
expandBtn.TextColor3       = C.white
expandBtn.Font             = Enum.Font.GothamBlack
expandBtn.TextSize         = 16
expandBtn.ZIndex           = 22
Instance.new("UICorner", expandBtn).CornerRadius = UDim.new(0,6)
local expStroke = Instance.new("UIStroke", expandBtn)
expStroke.Color = C.purple3
expStroke.Thickness = 1
expStroke.Transparency = 0.3

makeDraggable(collapsedBar)

local function openSettings()
    settingsOpen          = true
    settingsCollapsed     = false
    settingsFrame.Visible = true
    collapsedBar.Visible  = false
    -- Always open in the center of the screen
    settingsFrame.Position = UDim2.new(0.5, -SET_W/2, 0.5, -SET_H/2)
    settingsFrame.Size    = UDim2.new(0,SET_W,0,0)
    tw(settingsFrame, {Size=UDim2.new(0,SET_W,0,SET_H)}, 0.2)
    powerBox.Text    = tostring(cfg.power)
    intervalBox.Text = tostring(cfg.interval)
    
    updateKbLabels()
    if autoBrainrotBtn and autoBrainrotBtn._refresh then
        autoBrainrotBtn._refresh()
    end
end

local function collapseSettings()
    settingsCollapsed     = true
    listeningFor          = nil
    updateKbLabels()
    tw(settingsFrame, {Size=UDim2.new(0,SET_W,0,0)}, 0.15)
    task.delay(0.16, function()
        settingsFrame.Visible = false
        collapsedBar.Position = settingsFrame.Position
        collapsedBar.Visible  = true
    end)
    hideConfirm()
end

local function closeSettings()
    settingsOpen          = false
    settingsCollapsed     = false
    listeningFor          = nil
    updateKbLabels()
    tw(settingsFrame, {Size=UDim2.new(0,SET_W,0,0)}, 0.16)
    task.delay(0.18, function()
        settingsFrame.Visible = false
        collapsedBar.Visible  = false
    end)
    hideConfirm()
end

settingsEmojiBtn.MouseButton1Click:Connect(function()
    if settingsOpen and not settingsCollapsed then
        closeSettings()
    elseif settingsCollapsed then
        openSettings()
    else
        openSettings()
    end
end)

setCloseBtn.MouseButton1Click:Connect(function()
    -- "-" minimizes to collapsed bar
    collapseSettings()
end)

expandBtn.MouseButton1Click:Connect(function()
    openSettings()
end)

-- ══════════════════════════════════════════════════════════════════════
-- PING LAGGER LOGIC
-- ══════════════════════════════════════════════════════════════════════

local function findRemote()
    local rrs = game:FindFirstChild("RobloxReplicatedStorage")
    if not rrs then return nil end
    local remote
    for _, name in ipairs({"SetPlayerBlockList","UpdatePlayerBlockList","SetBlockList","UpdateBlockList"}) do
        local r = rrs:FindFirstChild(name)
        if r and r:IsA("RemoteEvent") then remote = r break end
    end
    if not remote then
        for _, c in ipairs(rrs:GetChildren()) do
            if c:IsA("RemoteEvent") and c.Name:find("Block") then remote = c break end
        end
    end
    return remote
end

remote = findRemote()

local function buildPayload(power)
    local main = {}
    local nested = {{}}
    local current = nested[1]
    for _ = 1, 186 do
        local n = {}
        table.insert(current, n)
        current = n
    end
    local maxRep = math.min(math.floor(power / 188), 10000)
    for _ = 1, maxRep do
        table.insert(main, nested)
    end
    return main
end

local function runPingLoop()
    local delay = cfg.interval
    while active and remote do
        local payload = buildPayload(cfg.power)
        local ok = pcall(function() remote:FireServer(payload) end)
        if not ok then
            delay = math.min(delay * 1.5, 0.5)
        else
            delay = math.max(delay * 0.995, 0.05)
        end
        task.wait(delay)
    end
end

local function flipLag(state, isManual)
    active = state

    if isManual then
        if brainrotMode then
            manualOverride = not state
        else
            manualOverride = false
        end
    end

    if active then
        if not remote then
            remote = findRemote()
            if not remote then
                active = false
                flipLag(false)
                return
            end
        end
        activateGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0,C.purple2),
            ColorSequenceKeypoint.new(1,C.purple3),
        })
        activateLbl.Text            = "DEACTIVATE"
        activateStroke.Color        = C.white
        activateStroke.Transparency = 0
        mainStroke.Color            = C.green
        mainStroke.Transparency     = 0.1
        task.spawn(runPingLoop)
    else
        activateGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0,C.purple1),
            ColorSequenceKeypoint.new(1,C.purple2),
        })
        activateLbl.Text            = "ACTIVATE"
        activateStroke.Color        = C.purple3
        activateStroke.Transparency = 0.4
        mainStroke.Color            = C.purple3
        mainStroke.Transparency     = 0.15
    end
end

-- Button click: always works, tracked as manual
activateBtn.MouseButton1Click:Connect(function()
    flipLag(not active, true)
end)
activateBtn.MouseEnter:Connect(function()
    if not active then tw(activateBtn,{BackgroundColor3=Color3.fromRGB(90,30,150)},0.1) end
end)
activateBtn.MouseLeave:Connect(function()
    if not active then tw(activateBtn,{BackgroundColor3=C.card},0.1) end
end)

-- ══════════════════════════════════════════════════════════════════════
-- AUTO BRAINROT DETECTION
-- ══════════════════════════════════════════════════════════════════════
RunService.Heartbeat:Connect(function()
    if not cfg.autoBrainrot then
        -- If auto is off, but brainrotMode is still true from before, we need to reset
        if brainrotMode then
            brainrotMode = false
            lastBrainrotState = false
        end
        return
    end

    local char = plr.Character
    if not char then return end
    local hum = char:FindFirstChild("Humanoid")
    if not hum then return end

    local hasBrainrot = hum.WalkSpeed < 25

    if hasBrainrot and not lastBrainrotState then
        -- Brainrot acquired
        brainrotMode = true
        lastBrainrotState = true
        manualOverride = false -- fresh pickup clears any prior override
        flipLag(true)  -- activate lagger
    elseif not hasBrainrot and lastBrainrotState then
        -- Brainrot lost
        brainrotMode = false
        lastBrainrotState = false
        manualOverride = false
        flipLag(false) -- deactivate lagger
    end
end)

-- ══════════════════════════════════════════════════════════════════════
-- INPUT HANDLER
-- ══════════════════════════════════════════════════════════════════════
UserInputService.InputBegan:Connect(function(input, processed)
    local kc  = input.KeyCode
    if kc == Enum.KeyCode.Unknown then return end

    local isGp = isGamepad(kc)
    local isKb = input.UserInputType == Enum.UserInputType.Keyboard

    if listeningFor then
        if kc == Enum.KeyCode.Escape then
            listeningFor = nil
            updateKbLabels()
            return
        end
        if listeningFor == "kb" and isKb and not BLACKLISTED[kc] then
            cfg.keybindKb = kc.Name
            listeningFor  = nil
            updateKbLabels()
            saveConfig()
            return
        end
        if listeningFor == "gp" and isGp then
            cfg.keybindGp = kc.Name
            listeningFor  = nil
            updateKbLabels()
            saveConfig()
            return
        end
        return
    end

    if processed then return end

    if kc == Enum.KeyCode.LeftControl then
        mainFrame.Visible = not mainFrame.Visible
        if not mainFrame.Visible then closeSettings() end
        return
    end

    -- Manual keybind always works, even during brainrot mode
    local kbEnum = resolveKb(cfg.keybindKb)
    local gpEnum = resolveKb(cfg.keybindGp)

    if (kbEnum and kc == kbEnum and isKb)
    or (gpEnum and kc == gpEnum and isGp) then
        flipLag(not active, true)
    end
end)

updateKbLabels()