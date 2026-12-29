-- Leaked By Weekly
-- discord.gg/czsources 

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer

-- ─────────────────────────────────────────────
-- ENGINE
-- ─────────────────────────────────────────────
local Engine = {}
Engine.running = false
Engine.thread = nil
Engine.remote = nil
Engine.resolving = false
Engine.fires = 0
Engine.lastError = nil
Engine.power = 4200000
Engine.delay = 0.185
Engine.cache = nil
Engine.cacheKey = nil
Engine.startTime = 0

-- Direct remote resolution (replaces old getRemote / resolveRemote)
local Event
local function resolveRemote()
    local pkgs = ReplicatedStorage:WaitForChild("Packages", 5)
    if not pkgs then return nil end
    local net = pkgs:WaitForChild("Net", 5)
    if not net then return nil end
    local kids = net:GetChildren()
    Event = kids[808]
    if Event and typeof(Event) == "Instance" then
        return Event
    end
    return nil
end

local function tryResolveAsync()
    if Engine.resolving or Engine.remote then return end
    Engine.resolving = true
    task.spawn(function()
        local ok, r = pcall(resolveRemote)
        if ok and r then
            Engine.remote = r
        end
        Engine.resolving = false
    end)
end

local function buildBuffer(n)
    local ok, b = pcall(function() return buffer.create(n) end)
    if ok and b then return b end
    return string.rep("\0", n)
end
function Engine.buildCurrent()
    local n = Engine.power
    local key = tostring(n)
    if Engine.cache ~= nil and Engine.cacheKey == key then
        return Engine.cache
    end
    Engine.cache = buildBuffer(n)
    Engine.cacheKey = key
    return Engine.cache
end

function Engine.fireOnce()
    if not Engine.remote then
        Engine.lastError = "no remote"
        return false
    end
    local payload = Engine.buildCurrent()
    if payload == nil then
        Engine.lastError = "no payload"
        return false
    end
    local ok, err = pcall(function()
        Engine.remote:FireServer(payload)
    end)
    if ok then
        Engine.fires += 1
        Engine.lastError = nil
        return true
    else
        Engine.lastError = tostring(err)
        return false
    end
end

function Engine.start()
    if Engine.running then return end
    Engine.running = true
    Engine.startTime = os.clock()
    tryResolveAsync()
    Engine.thread = task.spawn(function()
        while Engine.running do
            if Engine.remote then
                pcall(Engine.fireOnce)
                if Engine.delay > 0 then
                    task.wait(Engine.delay)
                else
                    RunService.Heartbeat:Wait()
                end
            else
                tryResolveAsync()
                task.wait(0.2)
            end
        end
    end)
end

function Engine.stop()
    Engine.running = false
    if Engine.thread then
        pcall(task.cancel, Engine.thread)
        Engine.thread = nil
    end
end

-- ─────────────────────────────────────────────
-- UI
-- ─────────────────────────────────────────────
local function protect(gui)
    if syn and syn.protect_gui then
        syn.protect_gui(gui)
        gui.Parent = CoreGui
    elseif gethui then
        gui.Parent = gethui()
    else
        gui.Parent = CoreGui
    end
end

local C = {
    bg     = Color3.fromRGB(12, 10, 10),
    surface= Color3.fromRGB(20, 14, 14),
    raised = Color3.fromRGB(32, 20, 20),
    border = Color3.fromRGB(60, 30, 30),
    accent = Color3.fromRGB(210, 45, 55),
    accent2= Color3.fromRGB(160, 30, 40),
    text   = Color3.fromRGB(245, 240, 240),
    muted  = Color3.fromRGB(150, 130, 130),
    faint  = Color3.fromRGB(110, 90, 90),
    green  = Color3.fromRGB(72, 210, 140),
    red    = Color3.fromRGB(190, 35, 45),
}

local BG_IMAGE = "rbxassetid://120792937680328"

local keybind = Enum.KeyCode.G
local capturing = false
local streamerMode = false
local lockWindow = false

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CZDNSLAGGER"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.DisplayOrder = 999
protect(ScreenGui)

-- ───────────── MAIN WINDOW ─────────────
local W, H = 200, 115

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, W, 0, H)
Main.Position = UDim2.new(0.5, -W / 2, 0.5, -H / 2)
Main.BackgroundColor3 = C.bg
Main.BackgroundTransparency = 1
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Parent = ScreenGui

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 20)

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = C.accent
MainStroke.Thickness = 2
MainStroke.Transparency = 0
MainStroke.Parent = Main

local Plate = Instance.new("Frame")
Plate.Size = UDim2.fromScale(1, 1)
Plate.BackgroundColor3 = C.bg
Plate.BackgroundTransparency = 0.08
Plate.BorderSizePixel = 0
Plate.ZIndex = 0
Plate.Parent = Main
Instance.new("UICorner", Plate).CornerRadius = UDim.new(0, 20)

local Bg = Instance.new("ImageLabel")
Bg.Size = UDim2.fromScale(1, 1)
Bg.BackgroundTransparency = 1
Bg.Image = BG_IMAGE
Bg.ImageTransparency = 0.42
Bg.ScaleType = Enum.ScaleType.Crop
Bg.ZIndex = 0
Bg.Parent = Main
Instance.new("UICorner", Bg).CornerRadius = UDim.new(0, 20)

local Dim = Instance.new("Frame")
Dim.Size = UDim2.fromScale(1, 1)
Dim.BackgroundColor3 = Color3.fromRGB(10, 6, 6)
Dim.BackgroundTransparency = 0.55
Dim.BorderSizePixel = 0
Dim.ZIndex = 1
Dim.Parent = Main
Instance.new("UICorner", Dim).CornerRadius = UDim.new(0, 20)

local function hover(btn, base, over)
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.12), { BackgroundColor3 = over }):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.14), { BackgroundColor3 = base }):Play()
    end)
end

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 40)
Header.BackgroundColor3 = C.surface
Header.BackgroundTransparency = 0.25
Header.BorderSizePixel = 0
Header.ZIndex = 2
Header.Parent = Main
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 20)

local HeaderBot = Instance.new("Frame")
HeaderBot.Size = UDim2.new(1, 0, 0, 12)
HeaderBot.Position = UDim2.new(0, 0, 1, -12)
HeaderBot.BackgroundColor3 = C.surface
HeaderBot.BackgroundTransparency = 0.25
HeaderBot.BorderSizePixel = 0
HeaderBot.ZIndex = 2
HeaderBot.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -40, 0, 18)
Title.Position = UDim2.new(0, 12, 0, 4)
Title.BackgroundTransparency = 1
Title.Text = "CZ DNS LAGGER"
Title.Font = Enum.Font.GothamBold
Title.TextSize = 12
Title.TextColor3 = C.text
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.ZIndex = 3
Title.Parent = Header

-- Green status dot next to subtitle
local StatusDot = Instance.new("Frame")
StatusDot.Size = UDim2.new(0, 6, 0, 6)
StatusDot.Position = UDim2.new(0, 4, 0, 25)
StatusDot.BackgroundColor3 = C.green
StatusDot.BorderSizePixel = 0
StatusDot.ZIndex = 3
StatusDot.Parent = Header
Instance.new("UICorner", StatusDot).CornerRadius = UDim.new(1, 0)

local SubTitle = Instance.new("TextLabel")
SubTitle.Size = UDim2.new(1, -46, 0, 12)
SubTitle.Position = UDim2.new(0, 12, 0, 22)
SubTitle.BackgroundTransparency = 1
SubTitle.Text = "leaked by weekly · 0 fps · 0 ms"
SubTitle.Font = Enum.Font.Gotham
SubTitle.TextSize = 8
SubTitle.TextColor3 = C.muted
SubTitle.TextXAlignment = Enum.TextXAlignment.Left
SubTitle.ZIndex = 3
SubTitle.Parent = Header

-- Gear button (opens settings)
local GearBtn = Instance.new("TextButton")
GearBtn.Size = UDim2.new(0, 24, 0, 24)
GearBtn.Position = UDim2.new(1, -32, 0.5, -12)
GearBtn.BackgroundColor3 = C.raised
GearBtn.Text = "⚙"
GearBtn.Font = Enum.Font.GothamBold
GearBtn.TextSize = 14
GearBtn.TextColor3 = C.text
GearBtn.ZIndex = 3
GearBtn.Parent = Header
Instance.new("UICorner", GearBtn).CornerRadius = UDim.new(0, 6)
hover(GearBtn, C.raised, Color3.fromRGB(48, 28, 28))

-- Content
local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -16, 1, -52)
Content.Position = UDim2.new(0, 8, 0, 44)
Content.BackgroundTransparency = 1
Content.ZIndex = 2
Content.Parent = Main

local StartBtn = Instance.new("TextButton")
StartBtn.Size = UDim2.new(1, 0, 0, 36)
StartBtn.Position = UDim2.new(0, 0, 0.5, -18)
StartBtn.BackgroundColor3 = C.accent
StartBtn.Text = "START"
StartBtn.Font = Enum.Font.GothamBold
StartBtn.TextSize = 13
StartBtn.TextColor3 = Color3.new(1, 1, 1)
StartBtn.ZIndex = 3
StartBtn.Parent = Content
Instance.new("UICorner", StartBtn).CornerRadius = UDim.new(0, 10)
hover(StartBtn, C.accent, Color3.fromRGB(235, 70, 80))

-- ───────────── SETTINGS WINDOW ─────────────
local SW, SH = 200, 210

local Settings = Instance.new("Frame")
Settings.Name = "Settings"
Settings.Size = UDim2.new(0, SW, 0, SH)
Settings.Position = UDim2.new(0.5, W / 2 + 20, 0.5, -SH / 2)
Settings.BackgroundColor3 = C.bg
Settings.BackgroundTransparency = 1
Settings.BorderSizePixel = 0
Settings.ClipsDescendants = true
Settings.Visible = false
Settings.ZIndex = 10
Settings.Parent = ScreenGui

Instance.new("UICorner", Settings).CornerRadius = UDim.new(0, 20)

local SettingsStroke = Instance.new("UIStroke")
SettingsStroke.Color = C.accent
SettingsStroke.Thickness = 2
SettingsStroke.Transparency = 0
SettingsStroke.Parent = Settings

local SettingsPlate = Instance.new("Frame")
SettingsPlate.Size = UDim2.fromScale(1, 1)
SettingsPlate.BackgroundColor3 = C.bg
SettingsPlate.BackgroundTransparency = 0.06
SettingsPlate.BorderSizePixel = 0
SettingsPlate.ZIndex = 0
SettingsPlate.Parent = Settings
Instance.new("UICorner", SettingsPlate).CornerRadius = UDim.new(0, 20)

local SettingsBg = Instance.new("ImageLabel")
SettingsBg.Size = UDim2.fromScale(1, 1)
SettingsBg.BackgroundTransparency = 1
SettingsBg.Image = BG_IMAGE
SettingsBg.ImageTransparency = 0.42
SettingsBg.ScaleType = Enum.ScaleType.Crop
SettingsBg.ZIndex = 0
SettingsBg.Parent = Settings
Instance.new("UICorner", SettingsBg).CornerRadius = UDim.new(0, 20)

local SettingsDim = Instance.new("Frame")
SettingsDim.Size = UDim2.fromScale(1, 1)
SettingsDim.BackgroundColor3 = Color3.fromRGB(10, 6, 6)
SettingsDim.BackgroundTransparency = 0.5
SettingsDim.BorderSizePixel = 0
SettingsDim.ZIndex = 1
SettingsDim.Parent = Settings
Instance.new("UICorner", SettingsDim).CornerRadius = UDim.new(0, 20)

local SHeader = Instance.new("Frame")
SHeader.Size = UDim2.new(1, 0, 0, 32)
SHeader.BackgroundColor3 = C.surface
SHeader.BackgroundTransparency = 0.25
SHeader.BorderSizePixel = 0
SHeader.ZIndex = 2
SHeader.Parent = Settings
Instance.new("UICorner", SHeader).CornerRadius = UDim.new(0, 20)

local SHeaderBot = Instance.new("Frame")
SHeaderBot.Size = UDim2.new(1, 0, 0, 12)
SHeaderBot.Position = UDim2.new(0, 0, 1, -12)
SHeaderBot.BackgroundColor3 = C.surface
SHeaderBot.BackgroundTransparency = 0.25
SHeaderBot.BorderSizePixel = 0
SHeaderBot.ZIndex = 2
SHeaderBot.Parent = SHeader

local STitle = Instance.new("TextLabel")
STitle.Size = UDim2.new(1, -48, 1, 0)
STitle.Position = UDim2.new(0, 10, 0, 0)
STitle.BackgroundTransparency = 1
STitle.Text = "SETTINGS"
STitle.Font = Enum.Font.GothamBold
STitle.TextSize = 11
STitle.TextColor3 = C.text
STitle.TextXAlignment = Enum.TextXAlignment.Left
STitle.ZIndex = 3
STitle.Parent = SHeader

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 22, 0, 22)
CloseBtn.Position = UDim2.new(1, -28, 0.5, -11)
CloseBtn.BackgroundColor3 = C.raised
CloseBtn.Text = "×"
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 15
CloseBtn.TextColor3 = C.text
CloseBtn.ZIndex = 3
CloseBtn.Parent = SHeader
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 6)
hover(CloseBtn, C.raised, Color3.fromRGB(48, 28, 28))

local SBody = Instance.new("Frame")
SBody.Size = UDim2.new(1, -16, 1, -44)
SBody.Position = UDim2.new(0, 8, 0, 40)
SBody.BackgroundTransparency = 1
SBody.ZIndex = 2
SBody.Parent = Settings

local function field(parent, label, value, unit, y)
    local wrap = Instance.new("Frame")
    wrap.Size = UDim2.new(1, 0, 0, 32)
    wrap.Position = UDim2.new(0, 0, 0, y)
    wrap.BackgroundColor3 = C.surface
    wrap.BackgroundTransparency = 0.2
    wrap.BorderSizePixel = 0
    wrap.ZIndex = 3
    wrap.Parent = parent
    Instance.new("UICorner", wrap).CornerRadius = UDim.new(0, 8)

    local stroke = Instance.new("UIStroke")
    stroke.Color = C.border
    stroke.Thickness = 1
    stroke.Transparency = 0.45
    stroke.Parent = wrap

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -12, 0, 10)
    lbl.Position = UDim2.new(0, 10, 0, 2)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 9
    lbl.TextColor3 = C.faint
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 4
    lbl.Parent = wrap

    local box = Instance.new("TextBox")
    box.Size = UDim2.new(1, -40, 0, 16)
    box.Position = UDim2.new(0, 10, 0, 13)
    box.BackgroundColor3 = C.bg
    box.BackgroundTransparency = 0.15
    box.BorderSizePixel = 0
    box.Text = value
    box.Font = Enum.Font.GothamBold
    box.TextSize = 11
    box.TextColor3 = C.text
    box.ClearTextOnFocus = false
    box.ZIndex = 4
    box.Parent = wrap
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 4)

    local u = Instance.new("TextLabel")
    u.Size = UDim2.new(0, 26, 0, 16)
    u.Position = UDim2.new(1, -30, 0, 13)
    u.BackgroundTransparency = 1
    u.Text = unit
    u.Font = Enum.Font.Gotham
    u.TextSize = 9
    u.TextColor3 = C.muted
    u.ZIndex = 4
    u.Parent = wrap

    return box
end

local PowerBox = field(SBody, "POWER", "4.2", "MB", 0)
local DelayBox = field(SBody, "DELAY", "0.185", "sec", 36)

local function toggle(parent, text, y, on, hasKeybind)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 26)
    row.Position = UDim2.new(0, 0, 0, y)
    row.BackgroundColor3 = C.surface
    row.BackgroundTransparency = 0.2
    row.BorderSizePixel = 0
    row.ZIndex = 3
    row.Parent = parent
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)

    local s = Instance.new("UIStroke")
    s.Color = C.border
    s.Thickness = 1
    s.Transparency = 0.45
    s.Parent = row

    local lblWidth = hasKeybind and -104 or -52
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, lblWidth, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 10
    lbl.TextColor3 = C.text
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 4
    lbl.Parent = row

    local sw = Instance.new("TextButton")
    sw.Size = UDim2.new(0, 34, 0, 18)
    sw.Position = UDim2.new(1, -40, 0.5, -9)
    sw.BackgroundColor3 = on and C.accent or Color3.fromRGB(45, 28, 28)
    sw.Text = ""
    sw.ZIndex = 4
    sw.Parent = row
    Instance.new("UICorner", sw).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 12, 0, 12)
    knob.Position = on and UDim2.new(1, -15, 0.5, -6) or UDim2.new(0, 3, 0.5, -6)
    knob.BackgroundColor3 = Color3.new(1, 1, 1)
    knob.ZIndex = 5
    knob.Parent = sw
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    return sw, knob, function(state)
        TweenService:Create(sw, TweenInfo.new(0.14), {
            BackgroundColor3 = state and C.accent or Color3.fromRGB(45, 28, 28)
        }):Play()
        TweenService:Create(knob, TweenInfo.new(0.14), {
            Position = state and UDim2.new(1, -15, 0.5, -6) or UDim2.new(0, 3, 0.5, -6)
        }):Play()
    end, row
end

local StreamerBtn, StreamerKnob, setStreamerVisual, StreamerRow = toggle(SBody, "Streamer Mode", 72, false, true)
local LockBtn, LockKnob, setLockVisual, LockRow = toggle(SBody, "Lock GUI", 102, false, true)

-- Keybind button next to Streamer toggle
local KeyBtn = Instance.new("TextButton")
KeyBtn.Size = UDim2.new(0, 30, 0, 18)
KeyBtn.Position = UDim2.new(1, -76, 0.5, -9)
KeyBtn.BackgroundColor3 = C.raised
KeyBtn.Text = "G"
KeyBtn.Font = Enum.Font.GothamBold
KeyBtn.TextSize = 10
KeyBtn.TextColor3 = C.text
KeyBtn.ZIndex = 4
KeyBtn.Parent = StreamerRow
Instance.new("UICorner", KeyBtn).CornerRadius = UDim.new(0, 5)
hover(KeyBtn, C.raised, Color3.fromRGB(48, 28, 28))

-- Keybind button next to Lock GUI toggle
local KeyBtn2 = Instance.new("TextButton")
KeyBtn2.Size = UDim2.new(0, 30, 0, 18)
KeyBtn2.Position = UDim2.new(1, -76, 0.5, -9)
KeyBtn2.BackgroundColor3 = C.raised
KeyBtn2.Text = "G"
KeyBtn2.Font = Enum.Font.GothamBold
KeyBtn2.TextSize = 10
KeyBtn2.TextColor3 = C.text
KeyBtn2.ZIndex = 4
KeyBtn2.Parent = LockRow
Instance.new("UICorner", KeyBtn2).CornerRadius = UDim.new(0, 5)
hover(KeyBtn2, C.raised, Color3.fromRGB(48, 28, 28))

local keybindButtons = { KeyBtn, KeyBtn2 }

local SaveBtn = Instance.new("TextButton")
SaveBtn.Size = UDim2.new(1, 0, 0, 24)
SaveBtn.Position = UDim2.new(0, 0, 0, 134)
SaveBtn.BackgroundColor3 = C.raised
SaveBtn.Text = "SAVE CONFIG"
SaveBtn.Font = Enum.Font.GothamBold
SaveBtn.TextSize = 10
SaveBtn.TextColor3 = C.text
SaveBtn.ZIndex = 3
SaveBtn.Parent = SBody
Instance.new("UICorner", SaveBtn).CornerRadius = UDim.new(0, 8)
hover(SaveBtn, C.raised, Color3.fromRGB(48, 28, 28))

-- ─────────────────────────────────────────────
-- Logic
-- ─────────────────────────────────────────────
local function applyStreamerMask()
    if streamerMode then
        PowerBox.Text = "..."
        DelayBox.Text = "..."
    else
        PowerBox.Text = string.format("%.1f", Engine.power / 1000000)
        DelayBox.Text = string.format("%.3f", Engine.delay)
    end
end

local function updateStartVisual()
    if Engine.running then
        StartBtn.Text = "STOP"
        StartBtn.BackgroundColor3 = C.red
    else
        StartBtn.Text = "START"
        StartBtn.BackgroundColor3 = C.accent
    end
end

GearBtn.MouseButton1Click:Connect(function()
    Settings.Visible = not Settings.Visible
end)

CloseBtn.MouseButton1Click:Connect(function()
    Settings.Visible = false
end)

PowerBox.FocusLost:Connect(function()
    if streamerMode then PowerBox.Text = "..." return end
    local n = tonumber(PowerBox.Text)
    if n and n > 0 and n <= 50 then
        Engine.power = math.floor(n * 1000000)
        Engine.cache = nil
        Engine.cacheKey = nil
        PowerBox.Text = string.format("%.1f", n)
    else
        PowerBox.Text = string.format("%.1f", Engine.power / 1000000)
    end
end)

DelayBox.FocusLost:Connect(function()
    if streamerMode then DelayBox.Text = "..." return end
    local n = tonumber(DelayBox.Text)
    if n and n >= 0.01 and n <= 10 then
        Engine.delay = n
        DelayBox.Text = string.format("%.3f", n)
    else
        DelayBox.Text = string.format("%.3f", Engine.delay)
    end
end)

local function toggleEngine()
    if Engine.running then Engine.stop() else Engine.start() end
    updateStartVisual()
end

StartBtn.MouseButton1Click:Connect(toggleEngine)

local function beginCapture()
    capturing = true
    for _, btn in ipairs(keybindButtons) do
        btn.Text = "..."
    end
end

local function endCapture()
    capturing = false
    for _, btn in ipairs(keybindButtons) do
        btn.Text = keybind.Name
    end
end

KeyBtn.MouseButton1Click:Connect(beginCapture)
KeyBtn2.MouseButton1Click:Connect(beginCapture)

StreamerBtn.MouseButton1Click:Connect(function()
    streamerMode = not streamerMode
    setStreamerVisual(streamerMode)
    applyStreamerMask()
end)

LockBtn.MouseButton1Click:Connect(function()
    lockWindow = not lockWindow
    setLockVisual(lockWindow)
end)

SaveBtn.MouseButton1Click:Connect(function()
    pcall(function()
        writefile("cz_config.json", HttpService:JSONEncode({
            power = Engine.power,
            delay = Engine.delay,
            key = keybind.Name,
            streamer = streamerMode,
            lock = lockWindow
        }))
    end)
end)

UserInputService.InputBegan:Connect(function(input, gpe)
    if capturing then
        if input.KeyCode ~= Enum.KeyCode.Unknown and input.KeyCode ~= Enum.KeyCode.Escape then
            keybind = input.KeyCode
            endCapture()
        elseif input.KeyCode == Enum.KeyCode.Escape then
            endCapture()
        end
        return
    end
    if gpe or lockWindow then return end
    if input.KeyCode == keybind then
        toggleEngine()
    end
end)

-- Dragging main
local dragging, dragStart, startPos
Header.InputBegan:Connect(function(input)
    if lockWindow then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- Dragging settings
local sDragging, sDragStart, sStartPos
SHeader.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        sDragging = true
        sDragStart = input.Position
        sStartPos = Settings.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then sDragging = false end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if sDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - sDragStart
        Settings.Position = UDim2.new(sStartPos.X.Scale, sStartPos.X.Offset + delta.X, sStartPos.Y.Scale, sStartPos.Y.Offset + delta.Y)
    end
end)

local function getClientPing()
    local ping = 0
    pcall(function()
        ping = math.floor(LocalPlayer:GetNetworkPing() * 1000 + 0.5)
    end)
    return ping
end

task.spawn(function()
    local frames, elapsed = 0, 0
    RunService.Heartbeat:Connect(function(dt)
        frames += 1
        elapsed += dt
        if elapsed >= 0.5 then
            local fps = math.floor(frames / elapsed + 0.5)
            local clientPing = getClientPing()

            SubTitle.Text = "leaked by weekly · " .. fps .. " fps · " .. clientPing .. " ms"

            if clientPing < 80 then
                StatusDot.BackgroundColor3 = C.green
            elseif clientPing < 150 then
                StatusDot.BackgroundColor3 = Color3.fromRGB(220, 180, 70)
            else
                StatusDot.BackgroundColor3 = C.red
            end

            frames, elapsed = 0, 0
        end
    end)
end)

task.spawn(function()
    while ScreenGui.Parent do
        updateStartVisual()
        task.wait(0.12)
    end
end)

updateStartVisual()
applyStreamerMask()
tryResolveAsync()