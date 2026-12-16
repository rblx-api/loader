local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local Stats = game:GetService("Stats")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 15)
if not PlayerGui then return end

if _G.__ExeHubCleanup then
    pcall(_G.__ExeHubCleanup)
    _G.__ExeHubCleanup = nil
end

for _, v in ipairs(PlayerGui:GetChildren()) do
    if v.Name == "ExeHub" then v:Destroy() end
end

local CONFIG = "exehub_packetlaggg.json"
local guiSize = 0.7
local toggleState = false
local keybind = nil
local keybindInputType = nil
local listeningForKey = false
local laggerActive = false
local laggerThread = nil
local startTime = 0
local currentTab = "PC"          -- packet intensity preset
local currentPage = "Packet"     -- Packet / Grab / Settings
local dragging = false
local dragStartPos = nil
local dragStartKnob = nil
local uiDragging = false
local uiDragStart = nil
local uiStartPos = nil
local connections = {}
local pingRunning = true
local speedEnabled = false
local speedStuds = 8
local speedInterval = 0.1
local customIntensity = 10000
local PC_INTENSITY = 45000
local MOBILE_INTENSITY = 18000
local autoGrabEnabled = false
local grabPausePercent = 80 -- 73 / 80 / 85 / 90
local lockedEverything = false
local autoEnableEnabled = false

-- ===================== PALETTE (black / white / gray) =====================
local C_BLACK      = Color3.fromRGB(0, 0, 0)
local C_PANEL      = Color3.fromRGB(14, 14, 14)
local C_PANEL_ALT  = Color3.fromRGB(10, 10, 10)
local C_CARD_BG    = Color3.fromRGB(0, 0, 0)
local C_BORDER     = Color3.fromRGB(70, 70, 70)
local C_BORDER_DIM = Color3.fromRGB(45, 45, 45)
local C_ACCENT     = Color3.fromRGB(235, 235, 235) -- "on" accent, acts like the old green
local C_ACCENT_DIM = Color3.fromRGB(130, 130, 130)
local C_WHITE      = Color3.fromRGB(245, 245, 245)
local C_GRAY_TXT   = Color3.fromRGB(165, 165, 165)
local C_GRAY_DIM   = Color3.fromRGB(110, 110, 110)
local C_OFF_BG     = Color3.fromRGB(12, 12, 12)
local C_OFF_KNOB   = Color3.fromRGB(150, 150, 150)

local function track(conn)
    table.insert(connections, conn)
    return conn
end

local function corner(radius, parent)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = parent
    return c
end

local function stroke(color, thickness, transparency, parent)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thickness
    s.Transparency = transparency
    s.Parent = parent
    return s
end

local function snapGui(value)
    local steps = math.floor((value - 0.5) / 0.1 + 0.5)
    return math.clamp(0.5 + steps * 0.1, 0.5, 1.5)
end

local refreshKeybindLabel -- assigned once the Settings > Keybinds UI is built

local function serializeKeybind()
    if not keybind then return nil end
    return { Name = keybind.Name, Type = keybindInputType }
end

local function saveData()
    pcall(function()
        writefile(CONFIG, HttpService:JSONEncode({
            Tab = currentTab,
            Page = currentPage,
            GuiSize = guiSize,
            Toggle = toggleState,
            Keybind = serializeKeybind(),
            SpeedEnabled = speedEnabled,
            SpeedStuds = speedStuds,
            SpeedInterval = speedInterval,
            CustomIntensity = customIntensity,
            AutoGrab = autoGrabEnabled,
            GrabPause = grabPausePercent,
            LockEverything = lockedEverything,
            AutoEnable = autoEnableEnabled,
        }))
    end)
end

local function loadData()
    if not isfile(CONFIG) then return end
    local ok, raw = pcall(readfile, CONFIG)
    if not ok or not raw or raw == "" then return end
    local decoded, data = pcall(function() return HttpService:JSONDecode(raw) end)
    if not decoded or type(data) ~= "table" then return end
    if data.Tab == "PC" or data.Tab == "Mobile" or data.Tab == "Custom" then
        currentTab = data.Tab
    end
    if data.Page == "Packet" or data.Page == "Grab" or data.Page == "Settings" then
        currentPage = data.Page
    end
    if data.GuiSize then guiSize = snapGui(tonumber(data.GuiSize) or 0.7) end
    if data.Toggle ~= nil then toggleState = data.Toggle end
    if data.Keybind then
        local kb = data.Keybind
        local name, itype
        if type(kb) == "table" then
            name = kb.Name
            itype = kb.Type
        elseif type(kb) == "string" then
            name = kb
            itype = "Keyboard"
        end
        if name then
            local key = Enum.KeyCode[name]
            if key then
                keybind = key
                keybindInputType = itype or "Keyboard"
            end
        end
    end
    if data.SpeedEnabled ~= nil then speedEnabled = data.SpeedEnabled end
    if data.SpeedStuds then speedStuds = tonumber(data.SpeedStuds) or 8 end
    if data.SpeedInterval then speedInterval = tonumber(data.SpeedInterval) or 0.1 end
    if data.CustomIntensity then customIntensity = math.clamp(tonumber(data.CustomIntensity) or 10000, 1, 100000) end
    if data.AutoGrab ~= nil then autoGrabEnabled = data.AutoGrab end
    if data.GrabPause == 73 or data.GrabPause == 80 or data.GrabPause == 85 or data.GrabPause == 90 then
        grabPausePercent = data.GrabPause
    end
    if data.LockEverything ~= nil then lockedEverything = data.LockEverything end
    if data.AutoEnable ~= nil then autoEnableEnabled = data.AutoEnable end
end

loadData()

local Event
do
    local ok, net = pcall(function()
        local pkgs = ReplicatedStorage:WaitForChild("Packages", 5)
        return pkgs and pkgs:WaitForChild("Net", 5)
    end)
    if ok and net then
        Event = net:GetChildren()[6]
    end
end

local function getIntensity()
    if currentTab == "PC" then return PC_INTENSITY
    elseif currentTab == "Mobile" then return MOBILE_INTENSITY
    end
    return customIntensity
end

local function startLagging()
    if laggerActive then return end
    laggerActive = true
    startTime = os.clock()
    if not Event then
        local ok, net = pcall(function()
            local pkgs = ReplicatedStorage:WaitForChild("Packages", 5)
            return pkgs and pkgs:WaitForChild("Net", 5)
        end)
        if ok and net then Event = net:GetChildren()[6] end
        if not Event then return end
    end
    local intensity = math.clamp(math.floor(tonumber(getIntensity()) or 10000), 1, 100000)
    local payload = table.create(intensity, function() end)
    laggerThread = task.spawn(function()
        while laggerActive do
            for _ = 1, 3 do
                pcall(function() Event:FireServer(payload) end)
            end
            task.wait(0.01)
        end
    end)
end

local function stopLagging()
    if not laggerActive then return end
    laggerActive = false
    if laggerThread then
        pcall(task.cancel, laggerThread)
        laggerThread = nil
    end
end

for _, v in pairs(workspace:GetDescendants()) do
    if v:IsA("Texture") or v:IsA("Decal") then
        v:Destroy()
    elseif v:IsA("Part") and v.Material ~= Enum.Material.Neon and v.Material ~= Enum.Material.ForceField then
        v.Material = Enum.Material.SmoothPlastic
    end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ExeHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 999
ScreenGui.Parent = PlayerGui

local MainFrame = Instance.new("Frame")
MainFrame.Name = "Main"
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
MainFrame.Size = UDim2.new(0, 380, 0, 410)
MainFrame.BackgroundColor3 = C_BLACK
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Parent = ScreenGui
corner(12, MainFrame)
stroke(C_BORDER, 1.5, 0.2, MainFrame)

local GuiScale = Instance.new("UIScale")
GuiScale.Scale = guiSize
GuiScale.Parent = MainFrame

-- ===================== HEADER =====================
local HeaderFrame = Instance.new("Frame")
HeaderFrame.Size = UDim2.new(1, -24, 0, 48)
HeaderFrame.Position = UDim2.new(0, 12, 0, 12)
HeaderFrame.BackgroundColor3 = C_CARD_BG
HeaderFrame.BackgroundTransparency = 0.4
HeaderFrame.BorderSizePixel = 0
HeaderFrame.Active = true
HeaderFrame.ZIndex = 2
HeaderFrame.Parent = MainFrame
corner(10, HeaderFrame)
stroke(C_BORDER, 1, 0.6, HeaderFrame)

local AccentBar = Instance.new("Frame")
AccentBar.Size = UDim2.new(0, 3, 0, 26)
AccentBar.Position = UDim2.new(0, 10, 0, 11)
AccentBar.BackgroundColor3 = C_WHITE
AccentBar.BorderSizePixel = 0
AccentBar.ZIndex = 3
AccentBar.Parent = HeaderFrame
corner(2, AccentBar)

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(0, 220, 0, 20)
TitleLabel.Position = UDim2.new(0, 20, 0, 6)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "Exe Hub"
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 14
TitleLabel.TextColor3 = C_WHITE
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.ZIndex = 3
TitleLabel.Parent = HeaderFrame

local SubLabel = Instance.new("TextLabel")
SubLabel.Size = UDim2.new(0, 200, 0, 12)
SubLabel.Position = UDim2.new(0, 20, 0, 28)
SubLabel.BackgroundTransparency = 1
SubLabel.Text = "Exe Hub"
SubLabel.Font = Enum.Font.Gotham
SubLabel.TextSize = 10
SubLabel.TextColor3 = C_GRAY_DIM
SubLabel.TextXAlignment = Enum.TextXAlignment.Left
SubLabel.ZIndex = 3
SubLabel.Parent = HeaderFrame

local PingLabel = Instance.new("TextLabel")
PingLabel.Size = UDim2.new(0, 60, 0, 12)
PingLabel.Position = UDim2.new(1, -70, 0, 8)
PingLabel.BackgroundTransparency = 1
PingLabel.Text = "Ping: 0ms"
PingLabel.Font = Enum.Font.GothamBold
PingLabel.TextSize = 10
PingLabel.TextColor3 = C_GRAY_TXT
PingLabel.TextXAlignment = Enum.TextXAlignment.Right
PingLabel.ZIndex = 3
PingLabel.Parent = HeaderFrame

local FpsLabel = Instance.new("TextLabel")
FpsLabel.Size = UDim2.new(0, 60, 0, 12)
FpsLabel.Position = UDim2.new(1, -70, 0, 24)
FpsLabel.BackgroundTransparency = 1
FpsLabel.Text = "FPS: 0"
FpsLabel.Font = Enum.Font.GothamBold
FpsLabel.TextSize = 10
FpsLabel.TextColor3 = C_GRAY_TXT
FpsLabel.TextXAlignment = Enum.TextXAlignment.Right
FpsLabel.ZIndex = 3
FpsLabel.Parent = HeaderFrame

-- ===================== PAGE TABS: Packet / Grab / Settings =====================
local PageTabRow = Instance.new("Frame")
PageTabRow.Size = UDim2.new(1, -24, 0, 30)
PageTabRow.Position = UDim2.new(0, 12, 0, 68)
PageTabRow.BackgroundColor3 = C_CARD_BG
PageTabRow.BackgroundTransparency = 0.4
PageTabRow.BorderSizePixel = 0
PageTabRow.Active = true
PageTabRow.ZIndex = 2
PageTabRow.Parent = MainFrame
corner(8, PageTabRow)
stroke(C_BORDER, 1, 0.6, PageTabRow)

local function makePageTab(text, x)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.333, -2, 1, -6)
    b.Position = UDim2.new(x, x == 0 and 3 or 0, 0, 3)
    b.BackgroundColor3 = C_OFF_BG
    b.BorderSizePixel = 0
    b.AutoButtonColor = false
    b.Active = true
    b.Text = text
    b.Font = Enum.Font.GothamBold
    b.TextSize = 11
    b.TextColor3 = C_GRAY_TXT
    b.ZIndex = 3
    b.Parent = PageTabRow
    corner(6, b)
    local s = stroke(C_BORDER_DIM, 1, 0.6, b)
    return b, s
end

local PacketPageTab, PacketPageStroke = makePageTab("PACKET", 0)
PacketPageTab.Position = UDim2.new(0, 3, 0, 3)
local GrabPageTab, GrabPageStroke = makePageTab("GRAB", 0.333)
local SettingsPageTab, SettingsPageStroke = makePageTab("SETTINGS", 0.667)
SettingsPageTab.Size = UDim2.new(0.334, -2, 1, -6)

-- ===================== CONTENT AREA =====================
local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -24, 1, -112)
Content.Position = UDim2.new(0, 12, 0, 106)
Content.BackgroundTransparency = 1
Content.ZIndex = 2
Content.Parent = MainFrame

-- ================================================================
-- PACKET PAGE
-- ================================================================
local PacketPanel = Instance.new("Frame")
PacketPanel.Size = UDim2.new(1, 0, 1, 0)
PacketPanel.BackgroundTransparency = 1
PacketPanel.Visible = true
PacketPanel.ZIndex = 2
PacketPanel.Parent = Content

local TabRow = Instance.new("Frame")
TabRow.Size = UDim2.new(1, 0, 0, 28)
TabRow.Position = UDim2.new(0, 0, 0, 0)
TabRow.BackgroundColor3 = C_CARD_BG
TabRow.BackgroundTransparency = 0.4
TabRow.BorderSizePixel = 0
TabRow.Active = true
TabRow.Interactable = true
TabRow.ZIndex = 2
TabRow.Parent = PacketPanel
corner(8, TabRow)
stroke(C_BORDER, 1, 0.6, TabRow)

local PCTab = Instance.new("TextButton")
PCTab.Size = UDim2.new(0.333, -2, 1, -6)
PCTab.Position = UDim2.new(0, 3, 0, 3)
PCTab.BackgroundColor3 = C_WHITE
PCTab.BorderSizePixel = 0
PCTab.AutoButtonColor = false
PCTab.Active = true
PCTab.Text = "PC"
PCTab.Font = Enum.Font.GothamBold
PCTab.TextSize = 11
PCTab.TextColor3 = C_BLACK
PCTab.ZIndex = 3
PCTab.Parent = TabRow
corner(6, PCTab)
local PCStroke = stroke(C_WHITE, 1.5, 0.1, PCTab)

local MobileTab = Instance.new("TextButton")
MobileTab.Size = UDim2.new(0.333, -2, 1, -6)
MobileTab.Position = UDim2.new(0.333, 0, 0, 3)
MobileTab.BackgroundColor3 = C_OFF_BG
MobileTab.BorderSizePixel = 0
MobileTab.AutoButtonColor = false
MobileTab.Active = true
MobileTab.Text = "MOBILE"
MobileTab.Font = Enum.Font.GothamBold
MobileTab.TextSize = 10
MobileTab.TextColor3 = C_GRAY_TXT
MobileTab.ZIndex = 3
MobileTab.Parent = TabRow
corner(6, MobileTab)
local MobileStroke = stroke(C_BORDER_DIM, 1, 0.6, MobileTab)

local CustomTab = Instance.new("TextButton")
CustomTab.Size = UDim2.new(0.334, -2, 1, -6)
CustomTab.Position = UDim2.new(0.667, 0, 0, 3)
CustomTab.BackgroundColor3 = C_OFF_BG
CustomTab.BorderSizePixel = 0
CustomTab.AutoButtonColor = false
CustomTab.Active = true
CustomTab.Text = "CUSTOM"
CustomTab.Font = Enum.Font.GothamBold
CustomTab.TextSize = 10
CustomTab.TextColor3 = C_GRAY_TXT
CustomTab.ZIndex = 3
CustomTab.Parent = TabRow
corner(6, CustomTab)
local CustomStroke = stroke(C_BORDER_DIM, 1, 0.6, CustomTab)

local CustomIntensityPanel = Instance.new("Frame")
CustomIntensityPanel.Size = UDim2.new(1, 0, 0, 36)
CustomIntensityPanel.Position = UDim2.new(0, 0, 0, 244)
CustomIntensityPanel.BackgroundColor3 = C_CARD_BG
CustomIntensityPanel.BackgroundTransparency = 0.4
CustomIntensityPanel.BorderSizePixel = 0
CustomIntensityPanel.Visible = false
CustomIntensityPanel.ZIndex = 2
CustomIntensityPanel.Parent = PacketPanel
corner(8, CustomIntensityPanel)
stroke(C_BORDER, 1, 0.6, CustomIntensityPanel)

local CustomIntensityLabel = Instance.new("TextLabel")
CustomIntensityLabel.Size = UDim2.new(0, 90, 1, 0)
CustomIntensityLabel.Position = UDim2.new(0, 12, 0, 0)
CustomIntensityLabel.BackgroundTransparency = 1
CustomIntensityLabel.Text = "Intensity"
CustomIntensityLabel.Font = Enum.Font.GothamBold
CustomIntensityLabel.TextSize = 12
CustomIntensityLabel.TextColor3 = C_GRAY_TXT
CustomIntensityLabel.TextXAlignment = Enum.TextXAlignment.Left
CustomIntensityLabel.ZIndex = 3
CustomIntensityLabel.Parent = CustomIntensityPanel

local CustomIntensityBox = Instance.new("TextBox")
CustomIntensityBox.Size = UDim2.new(0, 120, 0, 24)
CustomIntensityBox.Position = UDim2.new(1, -132, 0.5, -12)
CustomIntensityBox.BackgroundColor3 = C_OFF_BG
CustomIntensityBox.BorderSizePixel = 0
CustomIntensityBox.Text = tostring(customIntensity)
CustomIntensityBox.Font = Enum.Font.GothamBold
CustomIntensityBox.TextSize = 11
CustomIntensityBox.TextColor3 = C_WHITE
CustomIntensityBox.ClearTextOnFocus = false
CustomIntensityBox.ZIndex = 3
CustomIntensityBox.Parent = CustomIntensityPanel
corner(5, CustomIntensityBox)
stroke(C_BORDER, 1, 0.4, CustomIntensityBox)

track(CustomIntensityBox.FocusLost:Connect(function()
    local n = tonumber(CustomIntensityBox.Text)
    if n then customIntensity = math.clamp(math.floor(n), 1, 100000) end
    CustomIntensityBox.Text = tostring(customIntensity)
    saveData()
end))

local function refreshTabs()
    local function setActive(btn, strokeObj, isActive)
        if isActive then
            btn.BackgroundColor3 = C_WHITE
            btn.TextColor3 = C_BLACK
            strokeObj.Color = C_WHITE
            strokeObj.Transparency = 0.1
        else
            btn.BackgroundColor3 = C_OFF_BG
            btn.TextColor3 = C_GRAY_TXT
            strokeObj.Color = C_BORDER_DIM
            strokeObj.Transparency = 0.6
        end
    end
    setActive(PCTab, PCStroke, currentTab == "PC")
    setActive(MobileTab, MobileStroke, currentTab == "Mobile")
    setActive(CustomTab, CustomStroke, currentTab == "Custom")
    CustomIntensityPanel.Visible = (currentTab == "Custom")
end

local function setTab(t)
    if t ~= "PC" and t ~= "Mobile" and t ~= "Custom" then return end
    currentTab = t
    refreshTabs()
    saveData()
end

track(PCTab.MouseButton1Click:Connect(function() setTab("PC") end))
track(MobileTab.MouseButton1Click:Connect(function() setTab("Mobile") end))
track(CustomTab.MouseButton1Click:Connect(function() setTab("Custom") end))

local StatusRow = Instance.new("Frame")
StatusRow.Size = UDim2.new(1, 0, 0, 38)
StatusRow.Position = UDim2.new(0, 0, 0, 36)
StatusRow.BackgroundColor3 = C_CARD_BG
StatusRow.BackgroundTransparency = 0.4
StatusRow.BorderSizePixel = 0
StatusRow.ZIndex = 2
StatusRow.Parent = PacketPanel
corner(8, StatusRow)
stroke(C_BORDER, 1, 0.6, StatusRow)

local StatusDot = Instance.new("Frame")
StatusDot.Size = UDim2.new(0, 10, 0, 10)
StatusDot.Position = UDim2.new(0, 12, 0.5, -5)
StatusDot.BackgroundColor3 = C_ACCENT_DIM
StatusDot.BorderSizePixel = 0
StatusDot.ZIndex = 3
StatusDot.Parent = StatusRow
corner(5, StatusDot)

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(0, 100, 1, 0)
StatusLabel.Position = UDim2.new(0, 28, 0, 0)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "IDLE"
StatusLabel.Font = Enum.Font.GothamBold
StatusLabel.TextSize = 12
StatusLabel.TextColor3 = C_GRAY_TXT
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
StatusLabel.ZIndex = 3
StatusLabel.Parent = StatusRow

local TimerLabel = Instance.new("TextLabel")
TimerLabel.Size = UDim2.new(0, 60, 1, 0)
TimerLabel.Position = UDim2.new(1, -70, 0, 0)
TimerLabel.BackgroundTransparency = 1
TimerLabel.Text = "00:00"
TimerLabel.Font = Enum.Font.GothamMedium
TimerLabel.TextSize = 12
TimerLabel.TextColor3 = C_GRAY_TXT
TimerLabel.TextXAlignment = Enum.TextXAlignment.Right
TimerLabel.ZIndex = 3
TimerLabel.Parent = StatusRow

local ToggleCard = Instance.new("Frame")
ToggleCard.Size = UDim2.new(1, 0, 0, 44)
ToggleCard.Position = UDim2.new(0, 0, 0, 82)
ToggleCard.BackgroundColor3 = C_CARD_BG
ToggleCard.BackgroundTransparency = 0.4
ToggleCard.BorderSizePixel = 0
ToggleCard.Active = true
ToggleCard.ZIndex = 2
ToggleCard.Parent = PacketPanel
corner(8, ToggleCard)
stroke(C_BORDER, 1, 0.6, ToggleCard)

local PacketLaggerLabel = Instance.new("TextLabel")
PacketLaggerLabel.Size = UDim2.new(0, 180, 1, 0)
PacketLaggerLabel.Position = UDim2.new(0, 12, 0, 0)
PacketLaggerLabel.BackgroundTransparency = 1
PacketLaggerLabel.Text = "Packet Lagger"
PacketLaggerLabel.Font = Enum.Font.GothamBold
PacketLaggerLabel.TextSize = 13
PacketLaggerLabel.TextColor3 = C_WHITE
PacketLaggerLabel.TextXAlignment = Enum.TextXAlignment.Left
PacketLaggerLabel.ZIndex = 3
PacketLaggerLabel.Parent = ToggleCard

local TrackWidth = 56
local TrackHeight = 26
local KnobSize = 20
local KnobPad = 3
local KnobTravel = TrackWidth - KnobSize - (KnobPad * 2)

local TrackFrame = Instance.new("Frame")
TrackFrame.Size = UDim2.new(0, TrackWidth, 0, TrackHeight)
TrackFrame.Position = UDim2.new(1, -TrackWidth - 14, 0.5, -TrackHeight / 2)
TrackFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
TrackFrame.BorderSizePixel = 0
TrackFrame.ZIndex = 3
TrackFrame.Parent = ToggleCard
corner(TrackHeight / 2, TrackFrame)
stroke(C_BORDER, 1, 0.5, TrackFrame)

local TrackFill = Instance.new("Frame")
TrackFill.Size = UDim2.new(0, 0, 1, 0)
TrackFill.BackgroundColor3 = C_ACCENT_DIM
TrackFill.BorderSizePixel = 0
TrackFill.ZIndex = 4
TrackFill.Parent = TrackFrame
corner(TrackHeight / 2, TrackFill)

local Knob = Instance.new("Frame")
Knob.Size = UDim2.new(0, KnobSize, 0, KnobSize)
Knob.Position = UDim2.new(0, KnobPad, 0.5, -KnobSize / 2)
Knob.BackgroundColor3 = C_OFF_KNOB
Knob.BorderSizePixel = 0
Knob.ZIndex = 5
Knob.Parent = TrackFrame
corner(KnobSize / 2, Knob)
local KnobStroke = stroke(C_BORDER, 1, 0.5, Knob)

local TrackHit = Instance.new("TextButton")
TrackHit.Size = UDim2.new(1, 0, 1, 0)
TrackHit.BackgroundTransparency = 1
TrackHit.Text = ""
TrackHit.AutoButtonColor = false
TrackHit.Active = true
TrackHit.ZIndex = 6
TrackHit.Parent = TrackFrame

local function visualOn()
    TrackFrame.BackgroundColor3 = C_ACCENT_DIM
    TrackFill.BackgroundColor3 = C_WHITE
    TrackFill:TweenSize(UDim2.new(1, 0, 1, 0), "Out", "Quad", 0.15, true)
    Knob:TweenPosition(UDim2.new(0, KnobPad + KnobTravel, 0.5, -KnobSize / 2), "Out", "Quad", 0.15, true)
    Knob.BackgroundColor3 = C_WHITE
    KnobStroke.Color = C_WHITE
end

local function visualOff()
    TrackFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    TrackFill.BackgroundColor3 = C_ACCENT_DIM
    TrackFill:TweenSize(UDim2.new(0, 0, 1, 0), "Out", "Quad", 0.15, true)
    Knob:TweenPosition(UDim2.new(0, KnobPad, 0.5, -KnobSize / 2), "Out", "Quad", 0.15, true)
    Knob.BackgroundColor3 = C_OFF_KNOB
    KnobStroke.Color = C_BORDER
end

local function applyStatusVisual()
    if laggerActive then
        StatusDot.BackgroundColor3 = C_WHITE
        StatusLabel.Text = "ACTIVE"
        StatusLabel.TextColor3 = C_WHITE
    else
        StatusDot.BackgroundColor3 = C_ACCENT_DIM
        StatusLabel.Text = "IDLE"
        StatusLabel.TextColor3 = C_GRAY_TXT
    end
end

local function setToggle(state)
    toggleState = state
    if state then
        visualOn()
        startLagging()
    else
        visualOff()
        stopLagging()
    end
    applyStatusVisual()
    saveData()
end

track(TrackHit.MouseButton1Click:Connect(function() setToggle(not toggleState) end))

track(TrackFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStartPos = input.Position
        dragStartKnob = Knob.Position
    end
end))

track(UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = (input.Position - dragStartPos).X
        local newX = math.clamp(dragStartKnob.X.Offset + delta, KnobPad, KnobPad + KnobTravel)
        Knob.Position = UDim2.new(0, newX, 0.5, -KnobSize / 2)
    end
end))

track(UserInputService.InputEnded:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
        dragging = false
        local currentX = Knob.Position.X.Offset
        local mid = KnobPad + KnobTravel / 2
        local target = currentX >= mid
        setToggle(target)
    end
end))

-- Keybind capture is wired up in the Settings > Keybinds section below;
-- this just handles the actual toggle-on-keypress once a key is bound.
track(UserInputService.InputBegan:Connect(function(input, processed)
    if listeningForKey then
        if input.UserInputType == Enum.UserInputType.Keyboard then
            if input.KeyCode ~= Enum.KeyCode.Unknown then
                keybind = input.KeyCode
                keybindInputType = "Keyboard"
                listeningForKey = false
                if refreshKeybindLabel then refreshKeybindLabel() end
                saveData()
            end
        elseif input.UserInputType == Enum.UserInputType.Gamepad1 then
            if input.KeyCode ~= Enum.KeyCode.Unknown then
                keybind = input.KeyCode
                keybindInputType = "Gamepad"
                listeningForKey = false
                if refreshKeybindLabel then refreshKeybindLabel() end
                saveData()
            end
        end
        return
    end
    if processed then return end
    if not keybind then return end
    if input.KeyCode ~= keybind then return end
    if keybindInputType == "Keyboard" and input.UserInputType ~= Enum.UserInputType.Keyboard then return end
    if keybindInputType == "Gamepad" and input.UserInputType ~= Enum.UserInputType.Gamepad1 then return end
    setToggle(not toggleState)
end))

local SectionLabel = Instance.new("TextLabel")
SectionLabel.Size = UDim2.new(1, 0, 0, 16)
SectionLabel.Position = UDim2.new(0, 0, 0, 134)
SectionLabel.BackgroundTransparency = 1
SectionLabel.Text = "SPEED"
SectionLabel.Font = Enum.Font.GothamBold
SectionLabel.TextSize = 11
SectionLabel.TextColor3 = C_WHITE
SectionLabel.TextXAlignment = Enum.TextXAlignment.Left
SectionLabel.ZIndex = 3
SectionLabel.Parent = PacketPanel

local SpeedCard = Instance.new("Frame")
SpeedCard.Size = UDim2.new(1, 0, 0, 44)
SpeedCard.Position = UDim2.new(0, 0, 0, 152)
SpeedCard.BackgroundColor3 = C_CARD_BG
SpeedCard.BackgroundTransparency = 0.4
SpeedCard.BorderSizePixel = 0
SpeedCard.Active = true
SpeedCard.ZIndex = 2
SpeedCard.Parent = PacketPanel
corner(8, SpeedCard)
stroke(C_BORDER, 1, 0.6, SpeedCard)

local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.Size = UDim2.new(0, 80, 1, 0)
SpeedLabel.Position = UDim2.new(0, 12, 0, 0)
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.Text = "Speed"
SpeedLabel.Font = Enum.Font.GothamBold
SpeedLabel.TextSize = 12
SpeedLabel.TextColor3 = C_WHITE
SpeedLabel.TextXAlignment = Enum.TextXAlignment.Left
SpeedLabel.ZIndex = 3
SpeedLabel.Parent = SpeedCard

local SpeedTrack = Instance.new("Frame")
SpeedTrack.Size = UDim2.new(0, TrackWidth, 0, TrackHeight)
SpeedTrack.Position = UDim2.new(1, -TrackWidth - 14, 0.5, -TrackHeight / 2)
SpeedTrack.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
SpeedTrack.BorderSizePixel = 0
SpeedTrack.ZIndex = 3
SpeedTrack.Parent = SpeedCard
corner(TrackHeight / 2, SpeedTrack)
stroke(C_BORDER, 1, 0.5, SpeedTrack)

local SpeedFill = Instance.new("Frame")
SpeedFill.Size = UDim2.new(0, 0, 1, 0)
SpeedFill.BackgroundColor3 = C_ACCENT_DIM
SpeedFill.BorderSizePixel = 0
SpeedFill.ZIndex = 4
SpeedFill.Parent = SpeedTrack
corner(TrackHeight / 2, SpeedFill)

local SpeedKnob = Instance.new("Frame")
SpeedKnob.Size = UDim2.new(0, KnobSize, 0, KnobSize)
SpeedKnob.Position = UDim2.new(0, KnobPad, 0.5, -KnobSize / 2)
SpeedKnob.BackgroundColor3 = C_OFF_KNOB
SpeedKnob.BorderSizePixel = 0
SpeedKnob.ZIndex = 5
SpeedKnob.Parent = SpeedTrack
corner(KnobSize / 2, SpeedKnob)
local SpeedKnobStroke = stroke(C_BORDER, 1, 0.5, SpeedKnob)

local SpeedHit = Instance.new("TextButton")
SpeedHit.Size = UDim2.new(1, 0, 1, 0)
SpeedHit.BackgroundTransparency = 1
SpeedHit.Text = ""
SpeedHit.AutoButtonColor = false
SpeedHit.Active = true
SpeedHit.ZIndex = 6
SpeedHit.Parent = SpeedTrack

local function speedVisualOn()
    SpeedTrack.BackgroundColor3 = C_ACCENT_DIM
    SpeedFill.BackgroundColor3 = C_WHITE
    SpeedFill:TweenSize(UDim2.new(1, 0, 1, 0), "Out", "Quad", 0.15, true)
    SpeedKnob:TweenPosition(UDim2.new(0, KnobPad + KnobTravel, 0.5, -KnobSize / 2), "Out", "Quad", 0.15, true)
    SpeedKnob.BackgroundColor3 = C_WHITE
    SpeedKnobStroke.Color = C_WHITE
end

local function speedVisualOff()
    SpeedTrack.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    SpeedFill.BackgroundColor3 = C_ACCENT_DIM
    SpeedFill:TweenSize(UDim2.new(0, 0, 1, 0), "Out", "Quad", 0.15, true)
    SpeedKnob:TweenPosition(UDim2.new(0, KnobPad, 0.5, -KnobSize / 2), "Out", "Quad", 0.15, true)
    SpeedKnob.BackgroundColor3 = C_OFF_KNOB
    SpeedKnobStroke.Color = C_BORDER
end

local function setSpeed(state)
    speedEnabled = state
    if state then speedVisualOn() else speedVisualOff() end
    saveData()
end

track(SpeedHit.MouseButton1Click:Connect(function() setSpeed(not speedEnabled) end))

local SpeedSettingsRow = Instance.new("Frame")
SpeedSettingsRow.Size = UDim2.new(1, 0, 0, 32)
SpeedSettingsRow.Position = UDim2.new(0, 0, 0, 204)
SpeedSettingsRow.BackgroundColor3 = C_CARD_BG
SpeedSettingsRow.BackgroundTransparency = 0.4
SpeedSettingsRow.BorderSizePixel = 0
SpeedSettingsRow.ZIndex = 2
SpeedSettingsRow.Parent = PacketPanel
corner(8, SpeedSettingsRow)
stroke(C_BORDER, 1, 0.6, SpeedSettingsRow)

local StudsLabel = Instance.new("TextLabel")
StudsLabel.Size = UDim2.new(0, 40, 1, 0)
StudsLabel.Position = UDim2.new(0, 10, 0, 0)
StudsLabel.BackgroundTransparency = 1
StudsLabel.Text = "Studs"
StudsLabel.Font = Enum.Font.GothamBold
StudsLabel.TextSize = 11
StudsLabel.TextColor3 = C_GRAY_TXT
StudsLabel.TextXAlignment = Enum.TextXAlignment.Left
StudsLabel.ZIndex = 3
StudsLabel.Parent = SpeedSettingsRow

local StudsBox = Instance.new("TextBox")
StudsBox.Size = UDim2.new(0, 50, 0, 22)
StudsBox.Position = UDim2.new(0, 52, 0.5, -11)
StudsBox.BackgroundColor3 = C_OFF_BG
StudsBox.BorderSizePixel = 0
StudsBox.Text = tostring(speedStuds)
StudsBox.Font = Enum.Font.GothamBold
StudsBox.TextSize = 11
StudsBox.TextColor3 = C_WHITE
StudsBox.ClearTextOnFocus = false
StudsBox.ZIndex = 3
StudsBox.Parent = SpeedSettingsRow
corner(5, StudsBox)
stroke(C_BORDER, 1, 0.4, StudsBox)

local IntervalLabel = Instance.new("TextLabel")
IntervalLabel.Size = UDim2.new(0, 50, 1, 0)
IntervalLabel.Position = UDim2.new(0.5, 0, 0, 0)
IntervalLabel.BackgroundTransparency = 1
IntervalLabel.Text = "Interval"
IntervalLabel.Font = Enum.Font.GothamBold
IntervalLabel.TextSize = 11
IntervalLabel.TextColor3 = C_GRAY_TXT
IntervalLabel.TextXAlignment = Enum.TextXAlignment.Left
IntervalLabel.ZIndex = 3
IntervalLabel.Parent = SpeedSettingsRow

local IntervalBox = Instance.new("TextBox")
IntervalBox.Size = UDim2.new(0, 50, 0, 22)
IntervalBox.Position = UDim2.new(0.5, 52, 0.5, -11)
IntervalBox.BackgroundColor3 = C_OFF_BG
IntervalBox.BorderSizePixel = 0
IntervalBox.Text = tostring(speedInterval)
IntervalBox.Font = Enum.Font.GothamBold
IntervalBox.TextSize = 11
IntervalBox.TextColor3 = C_WHITE
IntervalBox.ClearTextOnFocus = false
IntervalBox.ZIndex = 3
IntervalBox.Parent = SpeedSettingsRow
corner(5, IntervalBox)
stroke(C_BORDER, 1, 0.4, IntervalBox)

track(StudsBox.FocusLost:Connect(function()
    local n = tonumber(StudsBox.Text)
    if n then speedStuds = math.clamp(n, 1, 500) end
    StudsBox.Text = tostring(speedStuds)
    saveData()
end))

track(IntervalBox.FocusLost:Connect(function()
    local n = tonumber(IntervalBox.Text)
    if n then speedInterval = math.clamp(n, 0.01, 5) end
    IntervalBox.Text = tostring(speedInterval)
    saveData()
end))

local speedElapsed = 0

track(RunService.Heartbeat:Connect(function(dt)
    if not laggerActive then return end
    if not speedEnabled then return end
    speedElapsed += dt
    if speedElapsed < speedInterval then return end
    speedElapsed = 0
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local Root = Character and Character:FindFirstChild("HumanoidRootPart")
    if not Humanoid or not Root then return end
    local Direction = Humanoid.MoveDirection
    if Direction.Magnitude > 0 then
        Root.CFrame += Direction * speedStuds
    end
end))

-- ================================================================
-- GRAB PAGE (Auto Grab / Auto Steal)
-- ================================================================
local GrabPanel = Instance.new("Frame")
GrabPanel.Size = UDim2.new(1, 0, 1, 0)
GrabPanel.BackgroundTransparency = 1
GrabPanel.Visible = false
GrabPanel.ZIndex = 2
GrabPanel.Parent = Content

local GrabToggleCard = Instance.new("Frame")
GrabToggleCard.Size = UDim2.new(1, 0, 0, 44)
GrabToggleCard.Position = UDim2.new(0, 0, 0, 0)
GrabToggleCard.BackgroundColor3 = C_CARD_BG
GrabToggleCard.BackgroundTransparency = 0.4
GrabToggleCard.BorderSizePixel = 0
GrabToggleCard.Active = true
GrabToggleCard.ZIndex = 2
GrabToggleCard.Parent = GrabPanel
corner(8, GrabToggleCard)
stroke(C_BORDER, 1, 0.6, GrabToggleCard)

local GrabLabel = Instance.new("TextLabel")
GrabLabel.Size = UDim2.new(0, 160, 1, 0)
GrabLabel.Position = UDim2.new(0, 12, 0, 0)
GrabLabel.BackgroundTransparency = 1
GrabLabel.Text = "Auto Grab"
GrabLabel.Font = Enum.Font.GothamBold
GrabLabel.TextSize = 13
GrabLabel.TextColor3 = C_WHITE
GrabLabel.TextXAlignment = Enum.TextXAlignment.Left
GrabLabel.ZIndex = 3
GrabLabel.Parent = GrabToggleCard

local GrabTrack = Instance.new("Frame")
GrabTrack.Size = UDim2.new(0, TrackWidth, 0, TrackHeight)
GrabTrack.Position = UDim2.new(1, -TrackWidth - 14, 0.5, -TrackHeight / 2)
GrabTrack.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
GrabTrack.BorderSizePixel = 0
GrabTrack.ZIndex = 3
GrabTrack.Parent = GrabToggleCard
corner(TrackHeight / 2, GrabTrack)
stroke(C_BORDER, 1, 0.5, GrabTrack)

local GrabFill = Instance.new("Frame")
GrabFill.Size = UDim2.new(0, 0, 1, 0)
GrabFill.BackgroundColor3 = C_ACCENT_DIM
GrabFill.BorderSizePixel = 0
GrabFill.ZIndex = 4
GrabFill.Parent = GrabTrack
corner(TrackHeight / 2, GrabFill)

local GrabKnob = Instance.new("Frame")
GrabKnob.Size = UDim2.new(0, KnobSize, 0, KnobSize)
GrabKnob.Position = UDim2.new(0, KnobPad, 0.5, -KnobSize / 2)
GrabKnob.BackgroundColor3 = C_OFF_KNOB
GrabKnob.BorderSizePixel = 0
GrabKnob.ZIndex = 5
GrabKnob.Parent = GrabTrack
corner(KnobSize / 2, GrabKnob)
local GrabKnobStroke = stroke(C_BORDER, 1, 0.5, GrabKnob)

local GrabHit = Instance.new("TextButton")
GrabHit.Size = UDim2.new(1, 0, 1, 0)
GrabHit.BackgroundTransparency = 1
GrabHit.Text = ""
GrabHit.AutoButtonColor = false
GrabHit.Active = true
GrabHit.ZIndex = 6
GrabHit.Parent = GrabTrack

-- Auto Steal panel (shown while Auto Grab is on)
local StealPanel = Instance.new("Frame")
StealPanel.Size = UDim2.new(1, 0, 0, 72)
StealPanel.Position = UDim2.new(0, 0, 0, 52)
StealPanel.BackgroundColor3 = C_CARD_BG
StealPanel.BackgroundTransparency = 0.4
StealPanel.BorderSizePixel = 0
StealPanel.Active = true
StealPanel.Visible = false
StealPanel.ZIndex = 2
StealPanel.Parent = GrabPanel
corner(8, StealPanel)
stroke(C_BORDER, 1, 0.6, StealPanel)

local StealTitle = Instance.new("TextLabel")
StealTitle.Size = UDim2.new(0, 170, 0, 18)
StealTitle.Position = UDim2.new(0, 12, 0, 8)
StealTitle.BackgroundTransparency = 1
StealTitle.Text = "AUTO STEAL"
StealTitle.Font = Enum.Font.GothamBlack
StealTitle.TextSize = 12
StealTitle.TextColor3 = C_WHITE
StealTitle.TextXAlignment = Enum.TextXAlignment.Left
StealTitle.ZIndex = 3
StealTitle.Parent = StealPanel

local StealStatus = Instance.new("TextLabel")
StealStatus.Size = UDim2.new(0, 90, 0, 16)
StealStatus.Position = UDim2.new(1, -102, 0, 9)
StealStatus.BackgroundTransparency = 1
StealStatus.Text = "IDLE"
StealStatus.Font = Enum.Font.GothamBlack
StealStatus.TextSize = 11
StealStatus.TextColor3 = C_GRAY_TXT
StealStatus.TextXAlignment = Enum.TextXAlignment.Right
StealStatus.ZIndex = 3
StealStatus.Parent = StealPanel

local StealBarBg = Instance.new("Frame")
StealBarBg.Size = UDim2.new(1, -72, 0, 16)
StealBarBg.Position = UDim2.new(0, 12, 0, 32)
StealBarBg.BackgroundColor3 = C_OFF_BG
StealBarBg.BorderSizePixel = 0
StealBarBg.ClipsDescendants = true
StealBarBg.ZIndex = 3
StealBarBg.Parent = StealPanel
corner(8, StealBarBg)
stroke(C_BORDER, 1, 0.3, StealBarBg)

local fill = Instance.new("Frame")
fill.Size = UDim2.new(0, 0, 1, 0)
fill.BackgroundColor3 = C_WHITE
fill.BorderSizePixel = 0
fill.ZIndex = 4
fill.Parent = StealBarBg
corner(8, fill)

local fillGrad = Instance.new("UIGradient")
fillGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, C_ACCENT_DIM),
    ColorSequenceKeypoint.new(0.5, C_WHITE),
    ColorSequenceKeypoint.new(1, C_ACCENT_DIM),
})
fillGrad.Parent = fill

local pct = Instance.new("TextLabel")
pct.Size = UDim2.new(0, 46, 0, 18)
pct.Position = UDim2.new(1, -52, 0, 31)
pct.BackgroundTransparency = 1
pct.Text = "0%"
pct.Font = Enum.Font.GothamBlack
pct.TextSize = 13
pct.TextColor3 = C_WHITE
pct.TextXAlignment = Enum.TextXAlignment.Right
pct.ZIndex = 4
pct.Parent = StealPanel

-- Auto Grab Pause row
local PauseRow = Instance.new("Frame")
PauseRow.Size = UDim2.new(1, 0, 0, 20)
PauseRow.Position = UDim2.new(0, 0, 0, 134)
PauseRow.BackgroundTransparency = 1
PauseRow.ZIndex = 2
PauseRow.Parent = GrabPanel

local PauseLabel = Instance.new("TextLabel")
PauseLabel.Size = UDim2.new(1, 0, 1, 0)
PauseLabel.BackgroundTransparency = 1
PauseLabel.Text = "Auto Grab Pause"
PauseLabel.Font = Enum.Font.GothamBold
PauseLabel.TextSize = 11
PauseLabel.TextColor3 = C_WHITE
PauseLabel.TextXAlignment = Enum.TextXAlignment.Left
PauseLabel.ZIndex = 3
PauseLabel.Parent = PauseRow

local PauseButtonRow = Instance.new("Frame")
PauseButtonRow.Size = UDim2.new(1, 0, 0, 30)
PauseButtonRow.Position = UDim2.new(0, 0, 0, 158)
PauseButtonRow.BackgroundTransparency = 1
PauseButtonRow.ZIndex = 2
PauseButtonRow.Parent = GrabPanel

local PAUSE_VALUES = { 73, 80, 85, 90 }
local pauseButtons = {}

local function refreshPauseButtons()
    for _, entry in ipairs(pauseButtons) do
        local btn, val = entry.btn, entry.value
        local on = val == grabPausePercent
        btn.BackgroundColor3 = on and C_WHITE or C_OFF_BG
        btn.TextColor3 = on and C_BLACK or C_GRAY_TXT
        entry.stroke.Color = on and C_WHITE or C_BORDER_DIM
        entry.stroke.Transparency = on and 0.1 or 0.6
    end
end

local function setGrabPause(value)
    grabPausePercent = value
    refreshPauseButtons()
    saveData()
end

for i, value in ipairs(PAUSE_VALUES) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.25, -4, 1, 0)
    b.Position = UDim2.new((i - 1) * 0.25, (i - 1 == 0) and 0 or 2, 0, 0)
    b.BackgroundColor3 = C_OFF_BG
    b.BorderSizePixel = 0
    b.AutoButtonColor = false
    b.Active = true
    b.Text = tostring(value)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 12
    b.TextColor3 = C_GRAY_TXT
    b.ZIndex = 3
    b.Parent = PauseButtonRow
    corner(6, b)
    local s = stroke(C_BORDER_DIM, 1, 0.6, b)
    table.insert(pauseButtons, { btn = b, value = value, stroke = s })
    track(b.MouseButton1Click:Connect(function() setGrabPause(value) end))
end
refreshPauseButtons()

-- ===== Auto Steal logic (carried over from the leaked Auto Steal script) =====
local Steal = {
    Enabled = false,
    Radius = 61,
    TriggerRadius = 14,
    Duration = 1.3,
    Data = {},
}

local isStealing = false
local stopRadius = 9
local stealConn = nil

local function isMyPlot(name)
    local plot = workspace:FindFirstChild("Plots") and workspace.Plots:FindFirstChild(name)
    if not plot then return false end
    local sign = plot:FindFirstChild("PlotSign")
    local yb = sign and sign:FindFirstChild("YourBase")
    return yb and yb:IsA("BillboardGui") and yb.Enabled
end

local function findNearest()
    local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local plots = workspace:FindFirstChild("Plots")
    if not plots then return end

    local best, bestDist, bestName = nil, math.huge, nil
    for _, plot in ipairs(plots:GetChildren()) do
        if isMyPlot(plot.Name) then continue end
        local pods = plot:FindFirstChild("AnimalPodiums")
        if not pods then continue end
        for _, pod in ipairs(pods:GetChildren()) do
            pcall(function()
                local spawn = pod.Base and pod.Base:FindFirstChild("Spawn")
                if spawn then
                    local dist = (spawn.Position - root.Position).Magnitude
                    if dist < bestDist and dist <= Steal.TriggerRadius then
                        local att = spawn:FindFirstChild("PromptAttachment")
                        if att then
                            for _, c in ipairs(att:GetChildren()) do
                                if c:IsA("ProximityPrompt") and c.ActionText and c.ActionText:find("Steal") then
                                    best, bestDist, bestName = c, dist, pod.Name
                                    break
                                end
                            end
                        end
                    end
                end
            end)
        end
    end
    return best, bestName
end

local function doSteal(prompt, name)
    if isStealing then return end
    if not Steal.Data[prompt] then
        Steal.Data[prompt] = { hold = {}, trigger = {}, ready = true }
        pcall(function()
            if getconnections then
                for _, c in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
                    if c.Function then table.insert(Steal.Data[prompt].hold, c.Function) end
                end
                for _, c in ipairs(getconnections(prompt.Triggered)) do
                    if c.Function then table.insert(Steal.Data[prompt].trigger, c.Function) end
                end
            end
        end)
    end

    local data = Steal.Data[prompt]
    if not data.ready then return end
    data.ready = false
    isStealing = true

    task.spawn(function()
        for _, f in ipairs(data.hold) do task.spawn(f) end
        local start = tick()
        -- stopAt is driven by the "Auto Grab Pause" selector (73/80/85/90%)
        local stopAt = math.clamp(grabPausePercent / 100, 0.1, 0.99)
        local stopTime = stopAt * Steal.Duration
        local fired = false

        -- Phase 1: fill up to the pause point
        while isStealing and Steal.Enabled do
            local t = tick() - start
            if t >= stopTime then break end
            local p = math.clamp(t / Steal.Duration, 0, 1)
            if fill then fill.Size = UDim2.new(p, 0, 1, 0) end
            if pct then pct.Text = math.floor(p * 100) .. "%" end
            if StealStatus then StealStatus.Text = "STEALING" StealStatus.TextColor3 = C_WHITE end
            if not prompt.Parent then break end
            local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if hrp and (hrp.Position - prompt.Parent.Parent.Position).Magnitude > Steal.Radius then break end
            task.wait()
        end

        if fill then fill.Size = UDim2.new(stopAt, 0, 1, 0) end
        if pct then pct.Text = math.floor(stopAt * 100) .. "%" end

        -- Wait to get close enough (or time out and retry on the next nearest)
        local t2 = tick()
        while isStealing and Steal.Enabled do
            if tick() - t2 > 2.2 then
                data.ready = true
                isStealing = false
                if fill then fill.Size = UDim2.new(0, 0, 1, 0) end
                if pct then pct.Text = "0%" end
                if StealStatus then StealStatus.Text = "IDLE" StealStatus.TextColor3 = C_GRAY_TXT end
                local np, nn = findNearest()
                if np then doSteal(np, nn) end
                return
            end
            if not prompt.Parent then break end
            local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                local d = (hrp.Position - prompt.Parent.Parent.Position).Magnitude
                if d <= stopRadius then break end
                if d > Steal.Radius then
                    data.ready = true
                    isStealing = false
                    if fill then fill.Size = UDim2.new(0, 0, 1, 0) end
                    if pct then pct.Text = "0%" end
                    if StealStatus then StealStatus.Text = "IDLE" StealStatus.TextColor3 = C_GRAY_TXT end
                    return
                end
            end
            task.wait()
        end

        -- Final phase: finish the hold and fire
        if isStealing and Steal.Enabled then
            local fs = tick()
            local fd = math.max(Steal.Duration - stopTime, 0.05)
            while true do
                local fp = math.clamp((tick() - fs) / fd, 0, 1)
                if fill then fill.Size = UDim2.new(stopAt + fp * (1 - stopAt), 0, 1, 0) end
                if pct then pct.Text = math.floor((stopAt + fp * (1 - stopAt)) * 100) .. "%" end
                if fp >= 1 and not fired then
                    fired = true
                    pcall(function()
                        for _, f in ipairs(data.trigger) do task.spawn(f) end
                        local r = ReplicatedStorage:FindFirstChild("StealAnimal")
                        if r and name then r:FireServer(name) end
                        if prompt then prompt:Fire() end
                    end)
                    break
                end
                task.wait()
            end
        end

        if fill then fill.Size = UDim2.new(0, 0, 1, 0) end
        if pct then pct.Text = "0%" end
        if StealStatus then StealStatus.Text = "IDLE" StealStatus.TextColor3 = C_GRAY_TXT end
        data.ready = true
        isStealing = false
    end)
end

local function stealStart()
    if stealConn then return end
    stealConn = RunService.Heartbeat:Connect(function()
        if not Steal.Enabled or isStealing then return end
        local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not root then return end
        local p, n = findNearest()
        if p then doSteal(p, n) end
    end)
end

local function stealStop()
    if stealConn then stealConn:Disconnect() stealConn = nil end
    isStealing = false
    if fill then TweenService:Create(fill, TweenInfo.new(0.2), { Size = UDim2.new(0, 0, 1, 0) }):Play() end
    if pct then pct.Text = "0%" end
    if StealStatus then StealStatus.Text = "IDLE" StealStatus.TextColor3 = C_GRAY_TXT end
end

local function grabVisualOn()
    GrabTrack.BackgroundColor3 = C_ACCENT_DIM
    GrabFill.BackgroundColor3 = C_WHITE
    GrabFill:TweenSize(UDim2.new(1, 0, 1, 0), "Out", "Quad", 0.15, true)
    GrabKnob:TweenPosition(UDim2.new(0, KnobPad + KnobTravel, 0.5, -KnobSize / 2), "Out", "Quad", 0.15, true)
    GrabKnob.BackgroundColor3 = C_WHITE
    GrabKnobStroke.Color = C_WHITE
    StealPanel.Visible = true
end

local function grabVisualOff()
    GrabTrack.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    GrabFill.BackgroundColor3 = C_ACCENT_DIM
    GrabFill:TweenSize(UDim2.new(0, 0, 1, 0), "Out", "Quad", 0.15, true)
    GrabKnob:TweenPosition(UDim2.new(0, KnobPad, 0.5, -KnobSize / 2), "Out", "Quad", 0.15, true)
    GrabKnob.BackgroundColor3 = C_OFF_KNOB
    GrabKnobStroke.Color = C_BORDER
    StealPanel.Visible = false
end

local function setAutoGrab(state)
    autoGrabEnabled = state
    Steal.Enabled = state
    if state then
        grabVisualOn()
        stealStart()
    else
        grabVisualOff()
        stealStop()
    end
    saveData()
end

track(GrabHit.MouseButton1Click:Connect(function() setAutoGrab(not autoGrabEnabled) end))

-- ================================================================
-- SETTINGS PAGE (GUI size customizer)
-- ================================================================
local SettingsPanel = Instance.new("Frame")
SettingsPanel.Size = UDim2.new(1, 0, 1, 0)
SettingsPanel.BackgroundTransparency = 1
SettingsPanel.Visible = false
SettingsPanel.ZIndex = 2
SettingsPanel.Parent = Content

local ScaleCard = Instance.new("Frame")
ScaleCard.Size = UDim2.new(1, 0, 0, 44)
ScaleCard.Position = UDim2.new(0, 0, 0, 0)
ScaleCard.BackgroundColor3 = C_CARD_BG
ScaleCard.BackgroundTransparency = 0.4
ScaleCard.BorderSizePixel = 0
ScaleCard.ZIndex = 2
ScaleCard.Parent = SettingsPanel
corner(8, ScaleCard)
stroke(C_BORDER, 1, 0.6, ScaleCard)

local ScaleLabel = Instance.new("TextLabel")
ScaleLabel.Size = UDim2.new(0, 120, 1, 0)
ScaleLabel.Position = UDim2.new(0, 12, 0, 0)
ScaleLabel.BackgroundTransparency = 1
ScaleLabel.Text = "GUI Size"
ScaleLabel.Font = Enum.Font.GothamBold
ScaleLabel.TextSize = 13
ScaleLabel.TextColor3 = C_WHITE
ScaleLabel.TextXAlignment = Enum.TextXAlignment.Left
ScaleLabel.ZIndex = 3
ScaleLabel.Parent = ScaleCard

local ScaleBar = Instance.new("Frame")
ScaleBar.Size = UDim2.new(0, 96, 0, 28)
ScaleBar.Position = UDim2.new(1, -108, 0.5, -14)
ScaleBar.BackgroundColor3 = C_OFF_BG
ScaleBar.BorderSizePixel = 0
ScaleBar.ZIndex = 3
ScaleBar.Parent = ScaleCard
corner(8, ScaleBar)
stroke(C_BORDER, 1, 0.6, ScaleBar)

local SizeMinus = Instance.new("TextButton")
SizeMinus.Size = UDim2.new(0, 26, 1, 0)
SizeMinus.BackgroundTransparency = 1
SizeMinus.Text = "-"
SizeMinus.Font = Enum.Font.GothamBold
SizeMinus.TextSize = 16
SizeMinus.TextColor3 = C_WHITE
SizeMinus.AutoButtonColor = false
SizeMinus.Active = true
SizeMinus.ZIndex = 4
SizeMinus.Parent = ScaleBar

local SizeLabel = Instance.new("TextLabel")
SizeLabel.Size = UDim2.new(0, 44, 1, 0)
SizeLabel.Position = UDim2.new(0, 26, 0, 0)
SizeLabel.BackgroundTransparency = 1
SizeLabel.Text = "70%"
SizeLabel.Font = Enum.Font.GothamBold
SizeLabel.TextSize = 11
SizeLabel.TextColor3 = C_WHITE
SizeLabel.TextXAlignment = Enum.TextXAlignment.Center
SizeLabel.ZIndex = 4
SizeLabel.Parent = ScaleBar

local SizePlus = Instance.new("TextButton")
SizePlus.Size = UDim2.new(0, 26, 1, 0)
SizePlus.Position = UDim2.new(1, -26, 0, 0)
SizePlus.BackgroundTransparency = 1
SizePlus.Text = "+"
SizePlus.Font = Enum.Font.GothamBold
SizePlus.TextSize = 16
SizePlus.TextColor3 = C_WHITE
SizePlus.AutoButtonColor = false
SizePlus.Active = true
SizePlus.ZIndex = 4
SizePlus.Parent = ScaleBar

local function updateSizeLabel()
    SizeLabel.Text = tostring(math.floor(guiSize * 100 + 0.5)) .. "%"
end

local function setGuiSize(value)
    guiSize = snapGui(value)
    GuiScale.Scale = guiSize
    updateSizeLabel()
    saveData()
end

track(SizeMinus.MouseButton1Click:Connect(function() setGuiSize(guiSize - 0.1) end))
track(SizePlus.MouseButton1Click:Connect(function() setGuiSize(guiSize + 0.1) end))

-- ===== Lock Everything =====
local LockCard = Instance.new("Frame")
LockCard.Size = UDim2.new(1, 0, 0, 44)
LockCard.Position = UDim2.new(0, 0, 0, 52)
LockCard.BackgroundColor3 = C_CARD_BG
LockCard.BackgroundTransparency = 0.4
LockCard.BorderSizePixel = 0
LockCard.Active = true
LockCard.ZIndex = 2
LockCard.Parent = SettingsPanel
corner(8, LockCard)
stroke(C_BORDER, 1, 0.6, LockCard)

local LockLabel = Instance.new("TextLabel")
LockLabel.Size = UDim2.new(0, 180, 1, 0)
LockLabel.Position = UDim2.new(0, 12, 0, 0)
LockLabel.BackgroundTransparency = 1
LockLabel.Text = "Lock Everything"
LockLabel.Font = Enum.Font.GothamBold
LockLabel.TextSize = 13
LockLabel.TextColor3 = C_WHITE
LockLabel.TextXAlignment = Enum.TextXAlignment.Left
LockLabel.ZIndex = 3
LockLabel.Parent = LockCard

local LockTrack = Instance.new("Frame")
LockTrack.Size = UDim2.new(0, TrackWidth, 0, TrackHeight)
LockTrack.Position = UDim2.new(1, -TrackWidth - 14, 0.5, -TrackHeight / 2)
LockTrack.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
LockTrack.BorderSizePixel = 0
LockTrack.ZIndex = 3
LockTrack.Parent = LockCard
corner(TrackHeight / 2, LockTrack)
stroke(C_BORDER, 1, 0.5, LockTrack)

local LockFill = Instance.new("Frame")
LockFill.Size = UDim2.new(0, 0, 1, 0)
LockFill.BackgroundColor3 = C_ACCENT_DIM
LockFill.BorderSizePixel = 0
LockFill.ZIndex = 4
LockFill.Parent = LockTrack
corner(TrackHeight / 2, LockFill)

local LockKnob = Instance.new("Frame")
LockKnob.Size = UDim2.new(0, KnobSize, 0, KnobSize)
LockKnob.Position = UDim2.new(0, KnobPad, 0.5, -KnobSize / 2)
LockKnob.BackgroundColor3 = C_OFF_KNOB
LockKnob.BorderSizePixel = 0
LockKnob.ZIndex = 5
LockKnob.Parent = LockTrack
corner(KnobSize / 2, LockKnob)
local LockKnobStroke = stroke(C_BORDER, 1, 0.5, LockKnob)

local LockHit = Instance.new("TextButton")
LockHit.Size = UDim2.new(1, 0, 1, 0)
LockHit.BackgroundTransparency = 1
LockHit.Text = ""
LockHit.AutoButtonColor = false
LockHit.Active = true
LockHit.ZIndex = 6
LockHit.Parent = LockTrack

local function lockVisualOn()
    LockTrack.BackgroundColor3 = C_ACCENT_DIM
    LockFill.BackgroundColor3 = C_WHITE
    LockFill:TweenSize(UDim2.new(1, 0, 1, 0), "Out", "Quad", 0.15, true)
    LockKnob:TweenPosition(UDim2.new(0, KnobPad + KnobTravel, 0.5, -KnobSize / 2), "Out", "Quad", 0.15, true)
    LockKnob.BackgroundColor3 = C_WHITE
    LockKnobStroke.Color = C_WHITE
end

local function lockVisualOff()
    LockTrack.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    LockFill.BackgroundColor3 = C_ACCENT_DIM
    LockFill:TweenSize(UDim2.new(0, 0, 1, 0), "Out", "Quad", 0.15, true)
    LockKnob:TweenPosition(UDim2.new(0, KnobPad, 0.5, -KnobSize / 2), "Out", "Quad", 0.15, true)
    LockKnob.BackgroundColor3 = C_OFF_KNOB
    LockKnobStroke.Color = C_BORDER
end

local function setLockEverything(state)
    lockedEverything = state
    if state then lockVisualOn() else lockVisualOff() end
    saveData()
end

track(LockHit.MouseButton1Click:Connect(function() setLockEverything(not lockedEverything) end))

-- ===== Keybinds section =====
local KeybindsSectionLabel = Instance.new("TextLabel")
KeybindsSectionLabel.Size = UDim2.new(1, 0, 0, 16)
KeybindsSectionLabel.Position = UDim2.new(0, 0, 0, 104)
KeybindsSectionLabel.BackgroundTransparency = 1
KeybindsSectionLabel.Text = "KEYBINDS"
KeybindsSectionLabel.Font = Enum.Font.GothamBold
KeybindsSectionLabel.TextSize = 11
KeybindsSectionLabel.TextColor3 = C_WHITE
KeybindsSectionLabel.TextXAlignment = Enum.TextXAlignment.Left
KeybindsSectionLabel.ZIndex = 3
KeybindsSectionLabel.Parent = SettingsPanel

local KeybindRow = Instance.new("Frame")
KeybindRow.Size = UDim2.new(1, 0, 0, 44)
KeybindRow.Position = UDim2.new(0, 0, 0, 122)
KeybindRow.BackgroundColor3 = C_CARD_BG
KeybindRow.BackgroundTransparency = 0.4
KeybindRow.BorderSizePixel = 0
KeybindRow.ZIndex = 2
KeybindRow.Parent = SettingsPanel
corner(8, KeybindRow)
stroke(C_BORDER, 1, 0.6, KeybindRow)

local KeybindNameLabel = Instance.new("TextLabel")
KeybindNameLabel.Size = UDim2.new(1, -92, 1, 0)
KeybindNameLabel.Position = UDim2.new(0, 12, 0, 0)
KeybindNameLabel.BackgroundTransparency = 1
KeybindNameLabel.Text = "Packet Lagger  [none]"
KeybindNameLabel.Font = Enum.Font.GothamBold
KeybindNameLabel.TextSize = 13
KeybindNameLabel.TextColor3 = C_WHITE
KeybindNameLabel.TextXAlignment = Enum.TextXAlignment.Left
KeybindNameLabel.TextTruncate = Enum.TextTruncate.AtEnd
KeybindNameLabel.ZIndex = 3
KeybindNameLabel.Parent = KeybindRow

local KeybindSetBtn = Instance.new("TextButton")
KeybindSetBtn.Size = UDim2.new(0, 70, 0, 26)
KeybindSetBtn.Position = UDim2.new(1, -82, 0.5, -13)
KeybindSetBtn.BackgroundColor3 = C_OFF_BG
KeybindSetBtn.BorderSizePixel = 0
KeybindSetBtn.AutoButtonColor = false
KeybindSetBtn.Active = true
KeybindSetBtn.Text = "SET"
KeybindSetBtn.Font = Enum.Font.GothamBold
KeybindSetBtn.TextSize = 11
KeybindSetBtn.TextColor3 = C_WHITE
KeybindSetBtn.ZIndex = 3
KeybindSetBtn.Parent = KeybindRow
corner(6, KeybindSetBtn)
local KeybindSetStroke = stroke(C_BORDER, 1, 0.4, KeybindSetBtn)

refreshKeybindLabel = function()
    local name = keybind and keybind.Name or "none"
    KeybindNameLabel.Text = "Packet Lagger  [" .. name .. "]"
end

track(KeybindSetBtn.MouseButton1Click:Connect(function()
    listeningForKey = true
    KeybindSetBtn.Text = "..."
    KeybindSetStroke.Color = C_WHITE
    KeybindNameLabel.Text = "Packet Lagger  [...]"
end))

do
    local baseRefresh = refreshKeybindLabel
    refreshKeybindLabel = function()
        baseRefresh()
        KeybindSetBtn.Text = "SET"
        KeybindSetStroke.Color = C_BORDER
    end
end

-- ===== Auto Turn On section =====
local AutoSectionLabel = Instance.new("TextLabel")
AutoSectionLabel.Size = UDim2.new(1, 0, 0, 16)
AutoSectionLabel.Position = UDim2.new(0, 0, 0, 174)
AutoSectionLabel.BackgroundTransparency = 1
AutoSectionLabel.Text = "AUTO TURN ON"
AutoSectionLabel.Font = Enum.Font.GothamBold
AutoSectionLabel.TextSize = 11
AutoSectionLabel.TextColor3 = C_WHITE
AutoSectionLabel.TextXAlignment = Enum.TextXAlignment.Left
AutoSectionLabel.ZIndex = 3
AutoSectionLabel.Parent = SettingsPanel

local AutoEnableCard = Instance.new("Frame")
AutoEnableCard.Size = UDim2.new(1, 0, 0, 44)
AutoEnableCard.Position = UDim2.new(0, 0, 0, 192)
AutoEnableCard.BackgroundColor3 = C_CARD_BG
AutoEnableCard.BackgroundTransparency = 0.4
AutoEnableCard.BorderSizePixel = 0
AutoEnableCard.Active = true
AutoEnableCard.ZIndex = 2
AutoEnableCard.Parent = SettingsPanel
corner(8, AutoEnableCard)
stroke(C_BORDER, 1, 0.6, AutoEnableCard)

local AutoEnableLabel = Instance.new("TextLabel")
AutoEnableLabel.Size = UDim2.new(0, 180, 1, 0)
AutoEnableLabel.Position = UDim2.new(0, 12, 0, 0)
AutoEnableLabel.BackgroundTransparency = 1
AutoEnableLabel.Text = "Auto Enable"
AutoEnableLabel.Font = Enum.Font.GothamBold
AutoEnableLabel.TextSize = 13
AutoEnableLabel.TextColor3 = C_WHITE
AutoEnableLabel.TextXAlignment = Enum.TextXAlignment.Left
AutoEnableLabel.ZIndex = 3
AutoEnableLabel.Parent = AutoEnableCard

local AutoEnableTrack = Instance.new("Frame")
AutoEnableTrack.Size = UDim2.new(0, TrackWidth, 0, TrackHeight)
AutoEnableTrack.Position = UDim2.new(1, -TrackWidth - 14, 0.5, -TrackHeight / 2)
AutoEnableTrack.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
AutoEnableTrack.BorderSizePixel = 0
AutoEnableTrack.ZIndex = 3
AutoEnableTrack.Parent = AutoEnableCard
corner(TrackHeight / 2, AutoEnableTrack)
stroke(C_BORDER, 1, 0.5, AutoEnableTrack)

local AutoEnableFill = Instance.new("Frame")
AutoEnableFill.Size = UDim2.new(0, 0, 1, 0)
AutoEnableFill.BackgroundColor3 = C_ACCENT_DIM
AutoEnableFill.BorderSizePixel = 0
AutoEnableFill.ZIndex = 4
AutoEnableFill.Parent = AutoEnableTrack
corner(TrackHeight / 2, AutoEnableFill)

local AutoEnableKnob = Instance.new("Frame")
AutoEnableKnob.Size = UDim2.new(0, KnobSize, 0, KnobSize)
AutoEnableKnob.Position = UDim2.new(0, KnobPad, 0.5, -KnobSize / 2)
AutoEnableKnob.BackgroundColor3 = C_OFF_KNOB
AutoEnableKnob.BorderSizePixel = 0
AutoEnableKnob.ZIndex = 5
AutoEnableKnob.Parent = AutoEnableTrack
corner(KnobSize / 2, AutoEnableKnob)
local AutoEnableKnobStroke = stroke(C_BORDER, 1, 0.5, AutoEnableKnob)

local AutoEnableHit = Instance.new("TextButton")
AutoEnableHit.Size = UDim2.new(1, 0, 1, 0)
AutoEnableHit.BackgroundTransparency = 1
AutoEnableHit.Text = ""
AutoEnableHit.AutoButtonColor = false
AutoEnableHit.Active = true
AutoEnableHit.ZIndex = 6
AutoEnableHit.Parent = AutoEnableTrack

local function autoEnableVisualOn()
    AutoEnableTrack.BackgroundColor3 = C_ACCENT_DIM
    AutoEnableFill.BackgroundColor3 = C_WHITE
    AutoEnableFill:TweenSize(UDim2.new(1, 0, 1, 0), "Out", "Quad", 0.15, true)
    AutoEnableKnob:TweenPosition(UDim2.new(0, KnobPad + KnobTravel, 0.5, -KnobSize / 2), "Out", "Quad", 0.15, true)
    AutoEnableKnob.BackgroundColor3 = C_WHITE
    AutoEnableKnobStroke.Color = C_WHITE
end

local function autoEnableVisualOff()
    AutoEnableTrack.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    AutoEnableFill.BackgroundColor3 = C_ACCENT_DIM
    AutoEnableFill:TweenSize(UDim2.new(0, 0, 1, 0), "Out", "Quad", 0.15, true)
    AutoEnableKnob:TweenPosition(UDim2.new(0, KnobPad, 0.5, -KnobSize / 2), "Out", "Quad", 0.15, true)
    AutoEnableKnob.BackgroundColor3 = C_OFF_KNOB
    AutoEnableKnobStroke.Color = C_BORDER
end

-- ===== Auto Enable logic: auto-activates the packet lagger while holding a
-- stolen animal/brainrot tool, mirrors the provided auto_activate.lua =====
local lagAutoStartedFromGrab = false
local wasHoldingBrainrot = false

local function isHoldingBrainrot()
    if LocalPlayer:GetAttribute("Stealing") == true then return true end
    local char = LocalPlayer.Character
    if not char then return false end
    if char:GetAttribute("Stealing") == true then return true end
    for _, t in ipairs(char:GetChildren()) do
        if t:IsA("Tool") then
            local n = string.lower(t.Name)
            if n:find("brain") or n:find("animal") or n:find("steal") or n:find("pet")
                or n:find("trippi") or n:find("troppi") or n:find("garama")
                or n:find("madundung") or n:find("spinito") or n:find("flamingelli")
                or n:find("strawberrelli") or n:find("pizzanini") or n:find("chimpanini")
                or n:find("bananini") or n:find("noobini") then
                return true
            end
        end
    end
    return false
end

local function setAutoEnable(state)
    autoEnableEnabled = state
    if state then autoEnableVisualOn() else autoEnableVisualOff() end
    if not state and lagAutoStartedFromGrab then
        lagAutoStartedFromGrab = false
        stopLagging()
        if not toggleState then visualOff() end
        applyStatusVisual()
    end
    saveData()
end

track(AutoEnableHit.MouseButton1Click:Connect(function() setAutoEnable(not autoEnableEnabled) end))

track(RunService.Heartbeat:Connect(function()
    if not autoEnableEnabled then
        wasHoldingBrainrot = false
        return
    end
    local holding = isHoldingBrainrot()
    if holding and not wasHoldingBrainrot then
        if not laggerActive then
            lagAutoStartedFromGrab = true
            startLagging()
            visualOn()
            applyStatusVisual()
        end
    elseif not holding and wasHoldingBrainrot then
        if lagAutoStartedFromGrab then
            lagAutoStartedFromGrab = false
            stopLagging()
            if not toggleState then visualOff() end
            applyStatusVisual()
        end
    end
    wasHoldingBrainrot = holding
end))

-- ===================== PAGE SWITCHING =====================
local function refreshPages()
    local function setActive(btn, strokeObj, isActive)
        if isActive then
            btn.BackgroundColor3 = C_WHITE
            btn.TextColor3 = C_BLACK
            strokeObj.Color = C_WHITE
            strokeObj.Transparency = 0.1
        else
            btn.BackgroundColor3 = C_OFF_BG
            btn.TextColor3 = C_GRAY_TXT
            strokeObj.Color = C_BORDER_DIM
            strokeObj.Transparency = 0.6
        end
    end
    setActive(PacketPageTab, PacketPageStroke, currentPage == "Packet")
    setActive(GrabPageTab, GrabPageStroke, currentPage == "Grab")
    setActive(SettingsPageTab, SettingsPageStroke, currentPage == "Settings")
    PacketPanel.Visible = currentPage == "Packet"
    GrabPanel.Visible = currentPage == "Grab"
    SettingsPanel.Visible = currentPage == "Settings"
end

local function setPage(p)
    if p ~= "Packet" and p ~= "Grab" and p ~= "Settings" then return end
    currentPage = p
    refreshPages()
    saveData()
end

track(PacketPageTab.MouseButton1Click:Connect(function() setPage("Packet") end))
track(GrabPageTab.MouseButton1Click:Connect(function() setPage("Grab") end))
track(SettingsPageTab.MouseButton1Click:Connect(function() setPage("Settings") end))

-- ===================== PING / FPS =====================
task.spawn(function()
    while pingRunning do
        task.wait(1)
        if not pingRunning then break end
        local ok, ping = pcall(function()
            return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
        end)
        if ok and ping then
            PingLabel.Text = "Ping: " .. tostring(math.floor(ping)) .. "ms"
        end
    end
end)

local fpsCounter = 0
local fpsTime = 0

track(RunService.Heartbeat:Connect(function(dt)
    if laggerActive then
        local elapsed = math.floor(os.clock() - startTime)
        TimerLabel.Text = string.format("%02d:%02d", math.floor(elapsed / 60), elapsed % 60)
    else
        TimerLabel.Text = "00:00"
    end
    fpsCounter += 1
    fpsTime += dt
    if fpsTime >= 0.5 then
        FpsLabel.Text = "FPS: " .. tostring(math.floor(fpsCounter / fpsTime + 0.5))
        fpsCounter = 0
        fpsTime = 0
    end
end))

-- ===================== DRAG (whole window) =====================
track(HeaderFrame.InputBegan:Connect(function(input)
    if lockedEverything then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        uiDragging = true
        uiDragStart = input.Position
        uiStartPos = MainFrame.Position
    end
end))

track(UserInputService.InputChanged:Connect(function(input)
    if uiDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - uiDragStart
        MainFrame.Position = UDim2.new(
            uiStartPos.X.Scale, uiStartPos.X.Offset + delta.X,
            uiStartPos.Y.Scale, uiStartPos.Y.Offset + delta.Y
        )
    end
end))

track(UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        uiDragging = false
    end
end))

-- ===================== INIT =====================
GuiScale.Scale = guiSize
updateSizeLabel()
refreshTabs()
refreshPages()
refreshPauseButtons()

-- Packet Lagger
if toggleState then visualOn() startLagging() else visualOff() end
applyStatusVisual()

-- Speed toggle
if speedEnabled then speedVisualOn() else speedVisualOff() end

-- Custom intensity box
CustomIntensityBox.Text = tostring(customIntensity)

-- Speed input boxes
StudsBox.Text = tostring(speedStuds)
IntervalBox.Text = tostring(speedInterval)

-- Auto Grab (+ Steal panel visibility + start loop if enabled)
if autoGrabEnabled then
    grabVisualOn()
    Steal.Enabled = true
    stealStart()
else
    grabVisualOff()
    Steal.Enabled = false
end

-- Lock Everything (Settings tab)
if lockedEverything then lockVisualOn() else lockVisualOff() end

-- Auto Enable (Settings tab)
if autoEnableEnabled then autoEnableVisualOn() else autoEnableVisualOff() end

-- Keybind label + SET button styling
if refreshKeybindLabel then refreshKeybindLabel() end

_G.__ExeHubCleanup = function()
    pingRunning = false
    stopLagging()
    Steal.Enabled = false
    pcall(stealStop)
    for _, conn in ipairs(connections) do
        pcall(function() conn:Disconnect() end)
    end
    connections = {}
    if ScreenGui then pcall(function() ScreenGui:Destroy() end) end
end