--[[
    K9rs Packet
    Dragon packet logic + CFrame (Packet Studs)
    Minimized / Expanded UI + Streamer Mode
]]

local Players      = game:GetService("Players")
local UIS          = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RS           = game:GetService("ReplicatedStorage")
local HttpService  = game:GetService("HttpService")
local SoundService = game:GetService("SoundService")
local RunService   = game:GetService("RunService")

local LP = Players.LocalPlayer
local CONFIG_FILE = "K9rsPacket_Config.json"

-- ============ THEME (Black / Gray) ============
local BG_MAIN      = Color3.fromRGB(10, 10, 12)
local BG_PANEL     = Color3.fromRGB(16, 16, 18)
local BG_BUTTON    = Color3.fromRGB(28, 28, 30)
local BG_HOVER     = Color3.fromRGB(42, 42, 46)
local BG_INPUT     = Color3.fromRGB(22, 22, 24)
local TEXT_WHITE   = Color3.fromRGB(240, 240, 245)
local TEXT_DIM     = Color3.fromRGB(140, 140, 145)
local ACCENT       = Color3.fromRGB(55, 55, 58)       -- visible black accent
local START_CLR    = Color3.fromRGB(70, 70, 75)       -- gray activate
local RUNNING_CLR  = Color3.fromRGB(25, 25, 28)       -- dark black when on
local ON_GREEN     = Color3.fromRGB(50, 190, 100)
local OFF_RED      = Color3.fromRGB(200, 55, 70)
local STREAMER_ON  = Color3.fromRGB(220, 60, 80)

-- ============ SFX ============
local sfxFolder = Instance.new("Folder")
sfxFolder.Name = "K9rsPacketSFX"
sfxFolder.Parent = SoundService

local function makeSfx(name, id, vol, pitch)
	local s = Instance.new("Sound")
	s.Name = name
	s.SoundId = "rbxassetid://" .. tostring(id)
	s.Volume = vol or 0.5
	s.PlaybackSpeed = pitch or 1
	s.Parent = sfxFolder
	return s
end

local SFX = {
	Click   = makeSfx("Click",   9114282417, 0.35, 1.0),
	Hover   = makeSfx("Hover",   9114294822, 0.15, 1.4),
	Start   = makeSfx("Start",   9114300981, 0.55, 0.9),
	Stop    = makeSfx("Stop",    9114303932, 0.45, 0.75),
	Toggle  = makeSfx("Toggle",  9114307441, 0.40, 1.2),
	Keybind = makeSfx("Keybind", 9114310303, 0.40, 1.6),
	Saved   = makeSfx("Saved",   9114313755, 0.40, 1.3),
	Error   = makeSfx("Error",   9114316718, 0.40, 0.6),
}

local function playSfx(name)
	local s = SFX[name]
	if not s then return end
	s:Stop()
	s:Play()
end

-- ============ STATE ============
local lagging = false
local lagThread = nil
local intensity = 22500
local toggleKey = Enum.KeyCode.F6
local toggleKeyName = "F6"
local listeningForKey = false
local expanded = true
local streamerMode = false
local uiLocked = false

-- Packet Studs (CFrame)
local packetStudsEnabled = false
local packetStuds = 8
local packetDelay = 0.1
local cframeElapsed = 0
local alive = true

local MIN_V, MAX_V = 1000, 200000
local NET_INDEX = 6
local STEP = 1000

-- ============ GUI ============
local gui = Instance.new("ScreenGui")
gui.Name = "K9rsPacket"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 999
gui.Parent = LP:WaitForChild("PlayerGui")

local Main = Instance.new("Frame", gui)
Main.Size = UDim2.new(0, 420, 0, 280)
Main.Position = UDim2.new(0.5, -210, 0.5, -140)
Main.BackgroundColor3 = BG_MAIN
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 16)

local MainStroke = Instance.new("UIStroke", Main)
MainStroke.Color = Color3.fromRGB(40, 40, 42)  -- visible black outline
MainStroke.Thickness = 1.5
MainStroke.Transparency = 0.15

local Glow = Instance.new("Frame", Main)
Glow.Size = UDim2.new(1, -4, 1, -4)
Glow.Position = UDim2.new(0, 2, 0, 2)
Glow.BackgroundColor3 = Color3.fromRGB(18, 18, 20)
Glow.BackgroundTransparency = 0.7
Glow.BorderSizePixel = 0
Glow.ZIndex = 1
Instance.new("UICorner", Glow).CornerRadius = UDim.new(0, 14)

-- ============ HEADER ============
local Header = Instance.new("Frame", Main)
Header.Size = UDim2.new(1, 0, 0, 48)
Header.BackgroundColor3 = BG_PANEL
Header.BorderSizePixel = 0
Header.ZIndex = 10
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 16)

local HeaderMask = Instance.new("Frame", Header)
HeaderMask.Size = UDim2.new(1, 0, 0, 16)
HeaderMask.Position = UDim2.new(0, 0, 1, -16)
HeaderMask.BackgroundColor3 = BG_PANEL
HeaderMask.BorderSizePixel = 0
HeaderMask.ZIndex = 10

local AccentBar = Instance.new("Frame", Header)
AccentBar.Size = UDim2.new(0, 3, 0, 18)
AccentBar.Position = UDim2.new(0, 14, 0.5, -9)
AccentBar.BackgroundColor3 = ACCENT
AccentBar.BorderSizePixel = 0
AccentBar.ZIndex = 11
Instance.new("UICorner", AccentBar).CornerRadius = UDim.new(1, 0)

local Title = Instance.new("TextLabel", Header)
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 26, 0, 0)
Title.Size = UDim2.new(0, 160, 1, 0)
Title.Text = "K9RS PACKET"
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 15
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.TextColor3 = TEXT_WHITE
Title.ZIndex = 11

local StreamerBtn = Instance.new("TextButton", Header)
StreamerBtn.Size = UDim2.new(0, 90, 0, 26)
StreamerBtn.Position = UDim2.new(1, -190, 0.5, -13)
StreamerBtn.BackgroundColor3 = BG_BUTTON
StreamerBtn.BorderSizePixel = 0
StreamerBtn.Text = "STREAMER"
StreamerBtn.Font = Enum.Font.GothamBold
StreamerBtn.TextSize = 11
StreamerBtn.TextColor3 = TEXT_DIM
StreamerBtn.AutoButtonColor = false
StreamerBtn.ZIndex = 11
Instance.new("UICorner", StreamerBtn).CornerRadius = UDim.new(0, 8)

local StreamerDot = Instance.new("Frame", StreamerBtn)
StreamerDot.Size = UDim2.new(0, 7, 0, 7)
StreamerDot.Position = UDim2.new(1, -14, 0.5, -3.5)
StreamerDot.BackgroundColor3 = Color3.fromRGB(90, 90, 110)
StreamerDot.BorderSizePixel = 0
StreamerDot.ZIndex = 12
Instance.new("UICorner", StreamerDot).CornerRadius = UDim.new(1, 0)

local LockBtn = Instance.new("TextButton", Header)
LockBtn.Size = UDim2.new(0, 32, 0, 26)
LockBtn.Position = UDim2.new(1, -86, 0.5, -13)
LockBtn.BackgroundColor3 = BG_BUTTON
LockBtn.BorderSizePixel = 0
LockBtn.Text = "🔓"
LockBtn.Font = Enum.Font.GothamBold
LockBtn.TextSize = 14
LockBtn.TextColor3 = TEXT_WHITE
LockBtn.AutoButtonColor = false
LockBtn.ZIndex = 11
Instance.new("UICorner", LockBtn).CornerRadius = UDim.new(0, 8)

local ToggleSizeBtn = Instance.new("TextButton", Header)
ToggleSizeBtn.Size = UDim2.new(0, 32, 0, 26)
ToggleSizeBtn.Position = UDim2.new(1, -48, 0.5, -13)
ToggleSizeBtn.BackgroundColor3 = BG_BUTTON
ToggleSizeBtn.BorderSizePixel = 0
ToggleSizeBtn.Text = "−"
ToggleSizeBtn.Font = Enum.Font.GothamBlack
ToggleSizeBtn.TextSize = 18
ToggleSizeBtn.TextColor3 = TEXT_WHITE
ToggleSizeBtn.AutoButtonColor = false
ToggleSizeBtn.ZIndex = 11
Instance.new("UICorner", ToggleSizeBtn).CornerRadius = UDim.new(0, 8)

local StatusPill = Instance.new("TextButton", Header)
StatusPill.Size = UDim2.new(0, 52, 0, 22)
StatusPill.Position = UDim2.new(1, -100, 0.5, -11)
StatusPill.BackgroundColor3 = Color3.fromRGB(35, 35, 38)
StatusPill.BorderSizePixel = 0
StatusPill.Text = "OFF"
StatusPill.Font = Enum.Font.GothamBold
StatusPill.TextSize = 11
StatusPill.TextColor3 = TEXT_DIM
StatusPill.AutoButtonColor = false
StatusPill.Visible = false
StatusPill.ZIndex = 11
Instance.new("UICorner", StatusPill).CornerRadius = UDim.new(0, 7)

local StatusText = Instance.new("TextLabel", Header)
StatusText.BackgroundTransparency = 1
StatusText.Position = UDim2.new(0, 190, 0, 0)
StatusText.Size = UDim2.new(0, 80, 1, 0)
StatusText.Text = ""
StatusText.Font = Enum.Font.Gotham
StatusText.TextSize = 11
StatusText.TextXAlignment = Enum.TextXAlignment.Left
StatusText.TextColor3 = TEXT_DIM
StatusText.ZIndex = 11

-- ============ MINIMIZED CONTENT ============
local MinContent = Instance.new("Frame", Main)
MinContent.Size = UDim2.new(1, 0, 1, -48)
MinContent.Position = UDim2.new(0, 0, 0, 48)
MinContent.BackgroundTransparency = 1
MinContent.Visible = false
MinContent.ZIndex = 5

local ActivateBtn = Instance.new("TextButton", MinContent)
ActivateBtn.Size = UDim2.new(1, -28, 0, 44)
ActivateBtn.Position = UDim2.new(0, 14, 0.5, -22)
ActivateBtn.BackgroundColor3 = START_CLR
ActivateBtn.BorderSizePixel = 0
ActivateBtn.Text = "ACTIVATE"
ActivateBtn.Font = Enum.Font.GothamBlack
ActivateBtn.TextSize = 16
ActivateBtn.TextColor3 = TEXT_WHITE
ActivateBtn.AutoButtonColor = false
ActivateBtn.ZIndex = 6
Instance.new("UICorner", ActivateBtn).CornerRadius = UDim.new(0, 12)

-- ============ EXPANDED BODY ============
local Body = Instance.new("Frame", Main)
Body.Size = UDim2.new(1, 0, 1, -48)
Body.Position = UDim2.new(0, 0, 0, 48)
Body.BackgroundTransparency = 1
Body.ZIndex = 5

local Pad = Instance.new("UIPadding", Body)
Pad.PaddingTop = UDim.new(0, 12)
Pad.PaddingBottom = UDim.new(0, 12)
Pad.PaddingLeft = UDim.new(0, 16)
Pad.PaddingRight = UDim.new(0, 16)

local LeftCol = Instance.new("Frame", Body)
LeftCol.Size = UDim2.new(0.48, -6, 1, 0)
LeftCol.BackgroundTransparency = 1
LeftCol.ZIndex = 6

local IntLabel = Instance.new("TextLabel", LeftCol)
IntLabel.BackgroundTransparency = 1
IntLabel.Size = UDim2.new(1, 0, 0, 14)
IntLabel.Text = "INTENSITY"
IntLabel.Font = Enum.Font.GothamBold
IntLabel.TextSize = 10
IntLabel.TextXAlignment = Enum.TextXAlignment.Left
IntLabel.TextColor3 = TEXT_DIM
IntLabel.ZIndex = 7

local IntRow = Instance.new("Frame", LeftCol)
IntRow.Position = UDim2.new(0, 0, 0, 18)
IntRow.Size = UDim2.new(1, 0, 0, 34)
IntRow.BackgroundTransparency = 1
IntRow.ZIndex = 7

local Minus = Instance.new("TextButton", IntRow)
Minus.Size = UDim2.new(0, 34, 1, 0)
Minus.BackgroundColor3 = BG_BUTTON
Minus.BorderSizePixel = 0
Minus.Text = "−"
Minus.Font = Enum.Font.GothamBlack
Minus.TextSize = 18
Minus.TextColor3 = TEXT_WHITE
Minus.AutoButtonColor = false
Minus.ZIndex = 8
Instance.new("UICorner", Minus).CornerRadius = UDim.new(0, 9)

local IntBox = Instance.new("TextBox", IntRow)
IntBox.Position = UDim2.new(0, 40, 0, 0)
IntBox.Size = UDim2.new(1, -80, 1, 0)
IntBox.BackgroundColor3 = BG_INPUT
IntBox.BorderSizePixel = 0
IntBox.Text = "22500"
IntBox.PlaceholderText = "1000-200000"
IntBox.Font = Enum.Font.GothamBold
IntBox.TextSize = 15
IntBox.TextColor3 = TEXT_WHITE
IntBox.PlaceholderColor3 = TEXT_DIM
IntBox.ClearTextOnFocus = false
IntBox.ZIndex = 8
Instance.new("UICorner", IntBox).CornerRadius = UDim.new(0, 9)

local Plus = Instance.new("TextButton", IntRow)
Plus.Size = UDim2.new(0, 34, 1, 0)
Plus.Position = UDim2.new(1, -34, 0, 0)
Plus.BackgroundColor3 = BG_BUTTON
Plus.BorderSizePixel = 0
Plus.Text = "+"
Plus.Font = Enum.Font.GothamBlack
Plus.TextSize = 18
Plus.TextColor3 = TEXT_WHITE
Plus.AutoButtonColor = false
Plus.ZIndex = 8
Instance.new("UICorner", Plus).CornerRadius = UDim.new(0, 9)

local PresetRow = Instance.new("Frame", LeftCol)
PresetRow.Position = UDim2.new(0, 0, 0, 60)
PresetRow.Size = UDim2.new(1, 0, 0, 28)
PresetRow.BackgroundTransparency = 1
PresetRow.ZIndex = 7

local function makePreset(text, pos)
	local b = Instance.new("TextButton", PresetRow)
	b.Size = UDim2.new(0.31, 0, 1, 0)
	b.Position = UDim2.new(pos, 0, 0, 0)
	b.BackgroundColor3 = BG_BUTTON
	b.BorderSizePixel = 0
	b.Text = text
	b.Font = Enum.Font.GothamBold
	b.TextSize = 11
	b.TextColor3 = TEXT_DIM
	b.AutoButtonColor = false
	b.ZIndex = 8
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
	return b
end

local P10k = makePreset("10K", 0)
local P25k = makePreset("25K", 0.345)
local P40k = makePreset("40K", 0.69)

local KeyLabel = Instance.new("TextLabel", LeftCol)
KeyLabel.BackgroundTransparency = 1
KeyLabel.Position = UDim2.new(0, 0, 0, 100)
KeyLabel.Size = UDim2.new(1, 0, 0, 14)
KeyLabel.Text = "KEYBIND"
KeyLabel.Font = Enum.Font.GothamBold
KeyLabel.TextSize = 10
KeyLabel.TextXAlignment = Enum.TextXAlignment.Left
KeyLabel.TextColor3 = TEXT_DIM
KeyLabel.ZIndex = 7

local KeyBtn = Instance.new("TextButton", LeftCol)
KeyBtn.Position = UDim2.new(0, 0, 0, 118)
KeyBtn.Size = UDim2.new(1, 0, 0, 30)
KeyBtn.BackgroundColor3 = BG_BUTTON
KeyBtn.BorderSizePixel = 0
KeyBtn.Text = "F6"
KeyBtn.Font = Enum.Font.GothamBold
KeyBtn.TextSize = 13
KeyBtn.TextColor3 = TEXT_WHITE
KeyBtn.AutoButtonColor = false
KeyBtn.ZIndex = 8
Instance.new("UICorner", KeyBtn).CornerRadius = UDim.new(0, 8)

local RightCol = Instance.new("Frame", Body)
RightCol.Size = UDim2.new(0.48, -6, 1, 0)
RightCol.Position = UDim2.new(0.52, 6, 0, 0)
RightCol.BackgroundTransparency = 1
RightCol.ZIndex = 6

local PSLabel = Instance.new("TextLabel", RightCol)
PSLabel.BackgroundTransparency = 1
PSLabel.Size = UDim2.new(1, 0, 0, 14)
PSLabel.Text = "PACKET STUDS"
PSLabel.Font = Enum.Font.GothamBold
PSLabel.TextSize = 10
PSLabel.TextXAlignment = Enum.TextXAlignment.Left
PSLabel.TextColor3 = TEXT_DIM
PSLabel.ZIndex = 7

local PSCard = Instance.new("Frame", RightCol)
PSCard.Position = UDim2.new(0, 0, 0, 18)
PSCard.Size = UDim2.new(1, 0, 0, 58)
PSCard.BackgroundColor3 = BG_BUTTON
PSCard.BorderSizePixel = 0
PSCard.ZIndex = 7
Instance.new("UICorner", PSCard).CornerRadius = UDim.new(0, 10)

local PSTitle = Instance.new("TextLabel", PSCard)
PSTitle.BackgroundTransparency = 1
PSTitle.Position = UDim2.new(0, 12, 0, 6)
PSTitle.Size = UDim2.new(1, -50, 0, 18)
PSTitle.Text = "Packet Studs"
PSTitle.Font = Enum.Font.GothamBold
PSTitle.TextSize = 13
PSTitle.TextXAlignment = Enum.TextXAlignment.Left
PSTitle.TextColor3 = TEXT_WHITE
PSTitle.ZIndex = 8

local PSDesc = Instance.new("TextLabel", PSCard)
PSDesc.BackgroundTransparency = 1
PSDesc.Position = UDim2.new(0, 12, 0, 26)
PSDesc.Size = UDim2.new(1, -50, 0, 26)
PSDesc.Text = "On: low speed\nOff: high speed"
PSDesc.Font = Enum.Font.Gotham
PSDesc.TextSize = 10
PSDesc.TextXAlignment = Enum.TextXAlignment.Left
PSDesc.TextYAlignment = Enum.TextYAlignment.Top
PSDesc.TextColor3 = TEXT_DIM
PSDesc.ZIndex = 8

local PSToggle = Instance.new("TextButton", PSCard)
PSToggle.Size = UDim2.new(0, 36, 0, 20)
PSToggle.Position = UDim2.new(1, -46, 0.5, -10)
PSToggle.BackgroundColor3 = Color3.fromRGB(45, 45, 48)
PSToggle.BorderSizePixel = 0
PSToggle.Text = ""
PSToggle.AutoButtonColor = false
PSToggle.ZIndex = 8
Instance.new("UICorner", PSToggle).CornerRadius = UDim.new(1, 0)

local PSKnob = Instance.new("Frame", PSToggle)
PSKnob.Size = UDim2.new(0, 16, 0, 16)
PSKnob.Position = UDim2.new(0, 2, 0.5, -8)
PSKnob.BackgroundColor3 = Color3.fromRGB(180, 180, 200)
PSKnob.BorderSizePixel = 0
PSKnob.ZIndex = 9
Instance.new("UICorner", PSKnob).CornerRadius = UDim.new(1, 0)

local SettingsRow = Instance.new("Frame", RightCol)
SettingsRow.Position = UDim2.new(0, 0, 0, 86)
SettingsRow.Size = UDim2.new(1, 0, 0, 32)
SettingsRow.BackgroundTransparency = 1
SettingsRow.ZIndex = 7

local StudsBox = Instance.new("TextBox", SettingsRow)
StudsBox.Size = UDim2.new(0.48, -4, 1, 0)
StudsBox.BackgroundColor3 = BG_INPUT
StudsBox.BorderSizePixel = 0
StudsBox.Text = "8"
StudsBox.PlaceholderText = "Studs"
StudsBox.Font = Enum.Font.Code
StudsBox.TextSize = 13
StudsBox.TextColor3 = TEXT_WHITE
StudsBox.ClearTextOnFocus = false
StudsBox.TextXAlignment = Enum.TextXAlignment.Center
StudsBox.ZIndex = 8
Instance.new("UICorner", StudsBox).CornerRadius = UDim.new(0, 8)

local DelayBox = Instance.new("TextBox", SettingsRow)
DelayBox.Size = UDim2.new(0.48, -4, 1, 0)
DelayBox.Position = UDim2.new(0.52, 4, 0, 0)
DelayBox.BackgroundColor3 = BG_INPUT
DelayBox.BorderSizePixel = 0
DelayBox.Text = "0.1"
DelayBox.PlaceholderText = "Delay"
DelayBox.Font = Enum.Font.Code
DelayBox.TextSize = 13
DelayBox.TextColor3 = TEXT_WHITE
DelayBox.ClearTextOnFocus = false
DelayBox.TextXAlignment = Enum.TextXAlignment.Center
DelayBox.ZIndex = 8
Instance.new("UICorner", DelayBox).CornerRadius = UDim.new(0, 8)

local BottomRow = Instance.new("Frame", Body)
BottomRow.Position = UDim2.new(0, 0, 1, -48)
BottomRow.Size = UDim2.new(1, 0, 0, 40)
BottomRow.BackgroundTransparency = 1
BottomRow.ZIndex = 7

local StartBtn = Instance.new("TextButton", BottomRow)
StartBtn.Size = UDim2.new(0.55, 0, 1, 0)
StartBtn.BackgroundColor3 = START_CLR
StartBtn.BorderSizePixel = 0
StartBtn.Text = "ACTIVATE"
StartBtn.Font = Enum.Font.GothamBlack
StartBtn.TextSize = 15
StartBtn.TextColor3 = TEXT_WHITE
StartBtn.AutoButtonColor = false
StartBtn.ZIndex = 8
Instance.new("UICorner", StartBtn).CornerRadius = UDim.new(0, 10)

local SaveBtn = Instance.new("TextButton", BottomRow)
SaveBtn.Size = UDim2.new(0.2, -4, 1, 0)
SaveBtn.Position = UDim2.new(0.57, 4, 0, 0)
SaveBtn.BackgroundColor3 = BG_BUTTON
SaveBtn.BorderSizePixel = 0
SaveBtn.Text = "SAVE"
SaveBtn.Font = Enum.Font.GothamBold
SaveBtn.TextSize = 12
SaveBtn.TextColor3 = TEXT_WHITE
SaveBtn.AutoButtonColor = false
SaveBtn.ZIndex = 8
Instance.new("UICorner", SaveBtn).CornerRadius = UDim.new(0, 8)

local LoadBtn = Instance.new("TextButton", BottomRow)
LoadBtn.Size = UDim2.new(0.2, -4, 1, 0)
LoadBtn.Position = UDim2.new(0.78, 4, 0, 0)
LoadBtn.BackgroundColor3 = BG_BUTTON
LoadBtn.BorderSizePixel = 0
LoadBtn.Text = "LOAD"
LoadBtn.Font = Enum.Font.GothamBold
LoadBtn.TextSize = 12
LoadBtn.TextColor3 = TEXT_WHITE
LoadBtn.AutoButtonColor = false
LoadBtn.ZIndex = 8
Instance.new("UICorner", LoadBtn).CornerRadius = UDim.new(0, 8)

-- ============ HELPERS ============
local function tween(obj, props, t)
	TweenService:Create(obj, TweenInfo.new(t or 0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
end

local function clampIntensity(v)
	v = tonumber(v)
	if not v then return intensity end
	return math.clamp(math.floor(v), MIN_V, MAX_V)
end

local function updateIntensity()
	intensity = clampIntensity(IntBox.Text)
	IntBox.Text = tostring(intensity)
end

local function setIntensity(v, silent)
	intensity = clampIntensity(v)
	IntBox.Text = tostring(intensity)
	if not silent then playSfx("Click") end
end

local function keyToName(keyCode)
	if not keyCode then return "F6" end
	return keyCode.Name
end

local function nameToKey(name)
	if not name then return Enum.KeyCode.F6 end
	local ok, key = pcall(function() return Enum.KeyCode[name] end)
	if ok and key then return key end
	return Enum.KeyCode.F6
end

local function applyKeybind(name)
	toggleKeyName = name or "F6"
	toggleKey = nameToKey(toggleKeyName)
	KeyBtn.Text = toggleKeyName
end

local function setPSToggleVisual(on)
	if on then
		tween(PSToggle, {BackgroundColor3 = ON_GREEN}, 0.15)
		tween(PSKnob, {Position = UDim2.new(1, -18, 0.5, -8), BackgroundColor3 = Color3.fromRGB(255, 255, 255)}, 0.15)
	else
		tween(PSToggle, {BackgroundColor3 = Color3.fromRGB(45, 45, 48)}, 0.15)
		tween(PSKnob, {Position = UDim2.new(0, 2, 0.5, -8), BackgroundColor3 = Color3.fromRGB(180, 180, 200)}, 0.15)
	end
end

local function setStreamerVisual(on)
	if on then
		StreamerBtn.TextColor3 = Color3.fromRGB(255, 200, 200)
		StreamerBtn.BackgroundColor3 = Color3.fromRGB(60, 30, 40)
		StreamerDot.BackgroundColor3 = STREAMER_ON
		-- Hide settings: force minimized and lock expand
		setExpanded(false)
		ToggleSizeBtn.Visible = false
		MainStroke.Transparency = 0.35
		Title.Text = "K9RS"
	else
		StreamerBtn.TextColor3 = TEXT_DIM
		StreamerBtn.BackgroundColor3 = BG_BUTTON
		StreamerDot.BackgroundColor3 = Color3.fromRGB(90, 90, 110)
		ToggleSizeBtn.Visible = true
		MainStroke.Transparency = 0.15
		if expanded then
			Title.Text = "K9RS PACKET"
		else
			Title.Text = "K9RS"
		end
	end
end

local function setLockVisual(on)
	if on then
		LockBtn.Text = "🔒"
		LockBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 48)
		LockBtn.TextColor3 = Color3.fromRGB(220, 220, 220)
	else
		LockBtn.Text = "🔓"
		LockBtn.BackgroundColor3 = BG_BUTTON
		LockBtn.TextColor3 = TEXT_WHITE
	end
end

local function setStatus(running)
	if running then
		StartBtn.Text = "RUNNING"
		tween(StartBtn, {BackgroundColor3 = RUNNING_CLR}, 0.15)
		ActivateBtn.Text = "RUNNING"
		tween(ActivateBtn, {BackgroundColor3 = RUNNING_CLR}, 0.15)
		StatusPill.Text = "ON"
		StatusPill.TextColor3 = Color3.fromRGB(200, 200, 205)
		StatusPill.BackgroundColor3 = Color3.fromRGB(35, 35, 38)
		StatusText.Text = "running"
		StatusText.TextColor3 = TEXT_WHITE
	else
		StartBtn.Text = "ACTIVATE"
		tween(StartBtn, {BackgroundColor3 = START_CLR}, 0.15)
		ActivateBtn.Text = "ACTIVATE"
		tween(ActivateBtn, {BackgroundColor3 = START_CLR}, 0.15)
		StatusPill.Text = "OFF"
		StatusPill.TextColor3 = TEXT_DIM
		StatusPill.BackgroundColor3 = Color3.fromRGB(35, 35, 38)
		StatusText.Text = ""
		StatusText.TextColor3 = TEXT_DIM
	end
end

local function setExpanded(state)
	expanded = state
	if expanded then
		Body.Visible = true
		MinContent.Visible = false
		StatusPill.Visible = false
		ToggleSizeBtn.Text = "−"
		tween(Main, {Size = UDim2.new(0, 420, 0, 280)}, 0.22)
		Title.Text = "K9RS PACKET"
	else
		Body.Visible = false
		MinContent.Visible = true
		StatusPill.Visible = true
		ToggleSizeBtn.Text = "+"
		tween(Main, {Size = UDim2.new(0, 320, 0, 110)}, 0.22)
		Title.Text = "K9RS"
	end
end

-- ============ SAVE / LOAD ============
local function saveConfig()
	updateIntensity()
	local cfg = {
		Intensity = intensity,
		Keybind = toggleKeyName,
		PacketStudsEnabled = packetStudsEnabled,
		PacketStuds = packetStuds,
		PacketDelay = packetDelay,
		StreamerMode = streamerMode,
		Expanded = expanded,
		UILocked = uiLocked,
		PX_S = Main.Position.X.Scale, PX_O = Main.Position.X.Offset,
		PY_S = Main.Position.Y.Scale, PY_O = Main.Position.Y.Offset,
	}
	if writefile then
		local ok = pcall(function()
			writefile(CONFIG_FILE, HttpService:JSONEncode(cfg))
		end)
		if ok then playSfx("Saved") else playSfx("Error") end
	else
		playSfx("Error")
	end
end

local function loadConfig()
	if not readfile or not isfile then return end
	if not isfile(CONFIG_FILE) then return end
	local ok, cfg = pcall(function()
		return HttpService:JSONDecode(readfile(CONFIG_FILE))
	end)
	if ok and type(cfg) == "table" then
		if tonumber(cfg.Intensity) then
			intensity = clampIntensity(cfg.Intensity)
			IntBox.Text = tostring(intensity)
		end
		if type(cfg.Keybind) == "string" and cfg.Keybind ~= "" then
			applyKeybind(cfg.Keybind)
		end
		if cfg.PacketStudsEnabled ~= nil then
			packetStudsEnabled = cfg.PacketStudsEnabled == true
			setPSToggleVisual(packetStudsEnabled)
		end
		if tonumber(cfg.PacketStuds) then
			packetStuds = math.clamp(math.floor(cfg.PacketStuds), 1, 500)
			StudsBox.Text = tostring(packetStuds)
		end
		if tonumber(cfg.PacketDelay) then
			packetDelay = math.clamp(cfg.PacketDelay, 0.01, 5)
			DelayBox.Text = tostring(packetDelay)
		end
		if cfg.StreamerMode ~= nil then
			streamerMode = cfg.StreamerMode == true
			setStreamerVisual(streamerMode)
		end
		if tonumber(cfg.PX_S) and tonumber(cfg.PX_O) and tonumber(cfg.PY_S) and tonumber(cfg.PY_O) then
			Main.Position = UDim2.new(cfg.PX_S, cfg.PX_O, cfg.PY_S, cfg.PY_O)
		end
		if cfg.Expanded ~= nil then
			setExpanded(cfg.Expanded == true)
		end
		if cfg.UILocked ~= nil then
			uiLocked = cfg.UILocked == true
			setLockVisual(uiLocked)
		end
		playSfx("Saved")
	end
end

-- ============ REMOTE ============
local function getRemote()
	local pk = RS:FindFirstChild("Packages") or RS:WaitForChild("Packages", 10)
	if not pk then return nil end
	local net = pk:FindFirstChild("Net") or pk:WaitForChild("Net", 10)
	if not net then return nil end
	local child = net:GetChildren()[NET_INDEX]
	if child and child:IsA("BaseRemoteEvent") then
		return child
	end
	return nil
end

local Event = nil
task.spawn(function()
	Event = getRemote()
end)

local function startLagging()
	if lagging then return end
	if not Event then
		Event = getRemote()
	end
	if not Event then
		playSfx("Error")
		return
	end
	updateIntensity()
	lagging = true
	setStatus(true)
	playSfx("Start")

	local payload = table.create(intensity, function() end)

	lagThread = task.spawn(function()
		while lagging and alive do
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
	setStatus(false)
	playSfx("Stop")
end

-- ============ PACKET STUDS (CFrame) ============
RunService.Heartbeat:Connect(function(dt)
	if not lagging or not packetStudsEnabled or not alive then return end
	cframeElapsed = cframeElapsed + dt
	if cframeElapsed < packetDelay then return end
	cframeElapsed = 0
	local Character = LP.Character
	local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
	local Root = Character and Character:FindFirstChild("HumanoidRootPart")
	if not Humanoid or not Root then return end
	local Direction = Humanoid.MoveDirection
	if Direction.Magnitude > 0 then
		Root.CFrame = Root.CFrame + Direction * packetStuds
	end
end)

-- ============ HOVER ============
local function attachHover(b, baseColor)
	baseColor = baseColor or BG_BUTTON
	b.MouseEnter:Connect(function()
		tween(b, {BackgroundColor3 = BG_HOVER}, 0.12)
		playSfx("Hover")
	end)
	b.MouseLeave:Connect(function()
		tween(b, {BackgroundColor3 = baseColor}, 0.12)
	end)
end

for _, b in ipairs({Minus, Plus, P10k, P25k, P40k, SaveBtn, LoadBtn, KeyBtn, ToggleSizeBtn, StreamerBtn, LockBtn}) do
	attachHover(b)
end

StartBtn.MouseEnter:Connect(function()
	if not lagging then
		tween(StartBtn, {BackgroundColor3 = Color3.fromRGB(90, 90, 95)}, 0.12)
	end
	playSfx("Hover")
end)
StartBtn.MouseLeave:Connect(function()
	if not lagging then
		tween(StartBtn, {BackgroundColor3 = START_CLR}, 0.12)
	end
end)

ActivateBtn.MouseEnter:Connect(function()
	if not lagging then
		tween(ActivateBtn, {BackgroundColor3 = Color3.fromRGB(90, 90, 95)}, 0.12)
	end
	playSfx("Hover")
end)
ActivateBtn.MouseLeave:Connect(function()
	if not lagging then
		tween(ActivateBtn, {BackgroundColor3 = START_CLR}, 0.12)
	end
end)

-- ============ CONNECTIONS ============
IntBox.FocusLost:Connect(function()
	updateIntensity()
	playSfx("Click")
end)

Minus.MouseButton1Click:Connect(function()
	updateIntensity()
	setIntensity(intensity - STEP)
end)
Plus.MouseButton1Click:Connect(function()
	updateIntensity()
	setIntensity(intensity + STEP)
end)

P10k.MouseButton1Click:Connect(function() setIntensity(10000) end)
P25k.MouseButton1Click:Connect(function() setIntensity(25000) end)
P40k.MouseButton1Click:Connect(function() setIntensity(40000) end)

SaveBtn.MouseButton1Click:Connect(function()
	playSfx("Click")
	saveConfig()
end)
LoadBtn.MouseButton1Click:Connect(function()
	playSfx("Click")
	loadConfig()
end)

StartBtn.MouseButton1Click:Connect(function()
	playSfx("Click")
	if lagging then stopLagging() else startLagging() end
end)

ActivateBtn.MouseButton1Click:Connect(function()
	playSfx("Click")
	if lagging then stopLagging() else startLagging() end
end)

PSToggle.MouseButton1Click:Connect(function()
	packetStudsEnabled = not packetStudsEnabled
	setPSToggleVisual(packetStudsEnabled)
	playSfx("Toggle")
	saveConfig()
end)

StudsBox.FocusLost:Connect(function()
	local n = tonumber(StudsBox.Text)
	if n then packetStuds = math.clamp(math.floor(n), 1, 500) end
	StudsBox.Text = tostring(packetStuds)
	playSfx("Click")
	saveConfig()
end)

DelayBox.FocusLost:Connect(function()
	local n = tonumber(DelayBox.Text)
	if n then packetDelay = math.clamp(n, 0.01, 5) end
	DelayBox.Text = tostring(packetDelay)
	playSfx("Click")
	saveConfig()
end)

ToggleSizeBtn.MouseButton1Click:Connect(function()
	if streamerMode then return end -- only blocked by streamer mode
	playSfx("Click")
	setExpanded(not expanded)
	saveConfig()
end)

LockBtn.MouseButton1Click:Connect(function()
	uiLocked = not uiLocked
	setLockVisual(uiLocked)
	playSfx("Toggle")
	saveConfig()
end)

StreamerBtn.MouseButton1Click:Connect(function()
	streamerMode = not streamerMode
	setStreamerVisual(streamerMode)
	playSfx("Toggle")
	saveConfig()
end)

KeyBtn.MouseButton1Click:Connect(function()
	if listeningForKey then return end
	listeningForKey = true
	KeyBtn.Text = "..."
	KeyBtn.BackgroundColor3 = Color3.fromRGB(180, 120, 40)
	playSfx("Keybind")
end)

UIS.InputBegan:Connect(function(input, gpe)
	if gpe then return end

	if listeningForKey then
		local isKeyboard = input.UserInputType == Enum.UserInputType.Keyboard
		local isGamepad  = input.UserInputType == Enum.UserInputType.Gamepad1
			or input.UserInputType == Enum.UserInputType.Gamepad2
			or input.UserInputType == Enum.UserInputType.Gamepad3
			or input.UserInputType == Enum.UserInputType.Gamepad4

		if (isKeyboard or isGamepad) and input.KeyCode ~= Enum.KeyCode.Unknown and input.KeyCode ~= Enum.KeyCode.Escape then
			listeningForKey = false
			applyKeybind(keyToName(input.KeyCode))
			KeyBtn.BackgroundColor3 = BG_BUTTON
			playSfx("Keybind")
			saveConfig()
		elseif input.KeyCode == Enum.KeyCode.Escape then
			listeningForKey = false
			KeyBtn.Text = toggleKeyName
			KeyBtn.BackgroundColor3 = BG_BUTTON
		end
		return
	end

	if input.KeyCode == toggleKey then
		playSfx("Toggle")
		if lagging then stopLagging() else startLagging() end
	end
end)

-- ============ DRAG ============
local dragging, dragStart, startPos
Header.InputBegan:Connect(function(input)
	if uiLocked then return end
	if input.UserInputType == Enum.UserInputType.MouseButton1
	or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = Main.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
				saveConfig()
			end
		end)
	end
end)

UIS.InputChanged:Connect(function(input)
	if uiLocked then return end
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
	or input.UserInputType == Enum.UserInputType.Touch) then
		local d = input.Position - dragStart
		Main.Position = UDim2.new(
			startPos.X.Scale, startPos.X.Offset + d.X,
			startPos.Y.Scale, startPos.Y.Offset + d.Y
		)
	end
end)

-- ============ INTRO ============
Main.Size = UDim2.new(0, 420, 0, 0)
Main.BackgroundTransparency = 1
task.defer(function()
	loadConfig()
	setExpanded(expanded)
	setPSToggleVisual(packetStudsEnabled)
	setStreamerVisual(streamerMode)
	setStatus(false)
end)
tween(Main, {Size = UDim2.new(0, 420, 0, 280), BackgroundTransparency = 0}, 0.35)
setStatus(false)
setExpanded(true)
setPSToggleVisual(false)
setStreamerVisual(false)
setLockVisual(false)