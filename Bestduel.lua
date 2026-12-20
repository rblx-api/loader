--[[ Puregs Packet Lagger · By zinx (New UI Integrated) ]]
print("[Puregs Packet Lagger] Loaded - By zinx")

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")

local LP = Players.LocalPlayer
local CONFIG_FILE = "VioletteLagger_Config.json"

-- الألوان المطابقة للواجهة الجديدة
local Colors = {
	Background   = Color3.fromRGB(7, 6, 11),
	ElementBg    = Color3.fromRGB(25, 22, 34),
	ElementHover = Color3.fromRGB(38, 32, 52),
	BorderRed = Color3.fromRGB(154, 88, 235),
	AccentMain = Color3.fromRGB(116, 45, 190),
	AccentRed    = Color3.fromRGB(145, 58, 210),
	AccentGreen  = Color3.fromRGB(45, 195, 110),
	TextWhite    = Color3.fromRGB(255, 255, 255),
	TextMuted    = Color3.fromRGB(178, 163, 200),
	TextRed   = Color3.fromRGB(221, 188, 255),
	Divider      = Color3.fromRGB(52, 38, 70)
}

local ThemeOrder = {"RED", "GREEN", "WHITE", "PINK", "BLUE", "CYAN", "PURPLE", "ORANGE", "YELLOW", "RAINBOW"}
local ThemeAccentColors = {
	RED = Color3.fromRGB(235, 55, 65),
	GREEN = Color3.fromRGB(55, 210, 115),
	WHITE = Color3.fromRGB(245, 245, 245),
	PINK = Color3.fromRGB(255, 95, 175),
	BLUE = Color3.fromRGB(65, 145, 255),
	CYAN = Color3.fromRGB(55, 210, 230),
	PURPLE = Color3.fromRGB(165, 90, 245),
	ORANGE = Color3.fromRGB(255, 145, 55),
	YELLOW = Color3.fromRGB(245, 210, 65)
}

-- تنظيف النسخ السابقة
pcall(function()
	local pg = LP:FindFirstChild("PlayerGui")
	if pg then
		for _, n in ipairs({"PuregsPacketLagger", "ViolettePacketLagger", "BlindPacketLagger", "AnasPacketLaggerUI"}) do
			local old = pg:FindFirstChild(n)
			if old then old:Destroy() end
		end
	end
	if gethui then
		for _, g in ipairs(gethui():GetChildren()) do
			if g.Name == "PuregsPacketLagger" or g.Name == "ViolettePacketLagger" or g.Name == "AnasPacketLaggerUI" then
				g:Destroy()
			end
		end
	end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "PuregsPacketLagger"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 999
pcall(function() if gethui then gui.Parent = gethui() end end)
if not gui.Parent then gui.Parent = LP:WaitForChild("PlayerGui") end

local function addCorner(o, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r)
	c.Parent = o
	return c
end

local function addStroke(o, col, th, tr)
	local s = Instance.new("UIStroke")
	s.Color = col
	s.Thickness = th or 1.4
	s.Transparency = tr or 0.25
	s.Parent = o
	return s
end

-- ==========================================
-- الحالة والبيانات (State)
-- ==========================================
local State = {
	ThemeName = "RED",
	PacketPower = 15000,
	ToggleKey = Enum.KeyCode.V,
	ToggleKeyName = "V",
	WaitingForKey = false,
	ControlModes = {"KEYBOARD", "PAD 1", "PAD 2"},
	CurrentControlIndex = 1,
	PadBind = "NONE",
	PadBindKeyCode = nil,
	WaitingForPad = false,
	IsRunning = false,
	IsLocked = false,
	IsMinimized = false,
	WalkStuds = 4,
	WalkDelay = 0.1,
	WalkArmed = false,
	AutoWalkLag = false,
	SavedCFrame = nil
}

local lagging = false
local lagThread = nil
local walkThread = nil
local HIT_COUNT = 40
local HIT_DELAY = 0.1

local GAMEPAD_TYPES = {
	[Enum.UserInputType.Gamepad1] = true,
	[Enum.UserInputType.Gamepad2] = true,
	[Enum.UserInputType.Gamepad3] = true,
	[Enum.UserInputType.Gamepad4] = true,
	[Enum.UserInputType.Gamepad5] = true,
	[Enum.UserInputType.Gamepad6] = true,
	[Enum.UserInputType.Gamepad7] = true,
	[Enum.UserInputType.Gamepad8] = true,
}

local function isGamepadInput(input)
	return GAMEPAD_TYPES[input.UserInputType] == true
end

-- الريموت: الابن رقم 6 من Net
local Event
local function resolveEvent()
	local ok, net = pcall(function()
		local pkgs = ReplicatedStorage:WaitForChild("Packages", 5)
		return pkgs and pkgs:WaitForChild("Net", 5)
	end)
	if ok and net then
		local kids = net:GetChildren()
		Event = kids[6]
	end
	return Event
end
resolveEvent()
print("[Puregs Packet Lagger] remote: " .. (Event and Event:GetFullName() or "nil"))

-- ==========================================
-- الإطار الرئيسي (MainFrame)
-- ==========================================
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.fromOffset(382, 170)
MainFrame.Position = UDim2.new(0.5, -191, 0.5, -85)
MainFrame.BackgroundColor3 = Colors.Background
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Active = true
MainFrame.Parent = gui
addCorner(MainFrame, 14)
addStroke(MainFrame, Colors.BorderRed, 1.4, 0.25)

local MainPanelImage = Instance.new("ImageLabel")
MainPanelImage.Name = "PacketImage"
MainPanelImage.Size = UDim2.fromScale(1, 1)
MainPanelImage.BackgroundTransparency = 1
MainPanelImage.Image = "rbxthumb://type=Asset&id=82813508315152&w=420&h=420"
MainPanelImage.ImageTransparency = 0.72
MainPanelImage.ScaleType = Enum.ScaleType.Crop
MainPanelImage.ZIndex = 0
MainPanelImage.Parent = MainFrame

-- ==========================================
-- إطار الوضع المصغر (MinimizedFrame)
-- ==========================================
local MinimizedFrame = Instance.new("Frame")
MinimizedFrame.Name = "MinimizedFrame"
MinimizedFrame.Size = UDim2.fromOffset(230, 92)
MinimizedFrame.Position = UDim2.new(0.5, -115, 0.5, -46)
MinimizedFrame.BackgroundColor3 = Colors.Background
MinimizedFrame.BorderSizePixel = 0
MinimizedFrame.Visible = false
MinimizedFrame.Active = true
MinimizedFrame.Parent = gui
addCorner(MinimizedFrame, 14)
addStroke(MinimizedFrame, Colors.BorderRed, 1.4, 0.25)

local MiniPanelImage = Instance.new("ImageLabel")
MiniPanelImage.Name = "PacketImage"
MiniPanelImage.Size = UDim2.fromScale(1, 1)
MiniPanelImage.BackgroundTransparency = 1
MiniPanelImage.Image = "rbxthumb://type=Asset&id=82813508315152&w=420&h=420"
MiniPanelImage.ImageTransparency = 0.72
MiniPanelImage.ScaleType = Enum.ScaleType.Crop
MiniPanelImage.ZIndex = 0
MiniPanelImage.Parent = MinimizedFrame

local MiniTitle = Instance.new("TextLabel")
MiniTitle.Size = UDim2.new(1, -50, 0, 18)
MiniTitle.Position = UDim2.fromOffset(14, 11)
MiniTitle.BackgroundTransparency = 1
MiniTitle.Font = Enum.Font.GothamBlack
MiniTitle.Text = "Puregs hub"
MiniTitle.TextColor3 = Colors.TextWhite
MiniTitle.TextSize = 14
MiniTitle.TextXAlignment = Enum.TextXAlignment.Left
MiniTitle.Parent = MinimizedFrame

local MiniSubTitle = Instance.new("TextLabel")
MiniSubTitle.Size = UDim2.new(1, -50, 0, 14)
MiniSubTitle.Position = UDim2.fromOffset(14, 28)
MiniSubTitle.BackgroundTransparency = 1
MiniSubTitle.Font = Enum.Font.GothamBold
MiniSubTitle.Text = "PACKET LAGGER"
MiniSubTitle.TextColor3 = Colors.TextRed
MiniSubTitle.TextSize = 9
MiniSubTitle.TextXAlignment = Enum.TextXAlignment.Left
MiniSubTitle.Parent = MinimizedFrame

local ExpandBtn = Instance.new("TextButton")
ExpandBtn.Size = UDim2.fromOffset(24, 24)
ExpandBtn.Position = UDim2.new(1, -34, 0, 12)
ExpandBtn.BackgroundTransparency = 1
ExpandBtn.Font = Enum.Font.GothamBlack
ExpandBtn.Text = "+"
ExpandBtn.TextColor3 = Colors.TextWhite
ExpandBtn.TextSize = 16
ExpandBtn.Parent = MinimizedFrame

local MiniStartBtn = Instance.new("TextButton")
MiniStartBtn.Size = UDim2.fromOffset(110, 36)
MiniStartBtn.Position = UDim2.fromOffset(14, 60)
MiniStartBtn.BackgroundColor3 = Colors.AccentMain
MiniStartBtn.BorderSizePixel = 0
MiniStartBtn.Font = Enum.Font.GothamBlack
MiniStartBtn.Text = "OFF"
MiniStartBtn.TextColor3 = Colors.TextWhite
MiniStartBtn.TextSize = 13
MiniStartBtn.AutoButtonColor = false
MiniStartBtn.Parent = MinimizedFrame
addCorner(MiniStartBtn, 10)

-- دالة إنشاء أزرار حبوب داكنة
local function CreatePillButton(parent, text, pos, size, textColor)
	local btn = Instance.new("TextButton")
	btn.Size = size or UDim2.new(1, -28, 0, 34)
	btn.Position = pos
	btn.BackgroundColor3 = Colors.ElementBg
	btn.BorderSizePixel = 0
	btn.Font = Enum.Font.GothamBold
	btn.Text = text
	btn.TextColor3 = textColor or Colors.TextWhite
	btn.TextSize = 10.5
	btn.AutoButtonColor = false
	btn.Parent = parent
	addCorner(btn, 10)

	btn.MouseEnter:Connect(function()
		btn.BackgroundColor3 = Colors.ElementHover
	end)
	btn.MouseLeave:Connect(function()
		btn.BackgroundColor3 = Colors.ElementBg
	end)

	return btn
end

-- ==========================================
-- الصفحة 1: الواجهة الرئيسية (MainPage)
-- ==========================================
local MainPage = Instance.new("Frame")
MainPage.Name = "MainPage"
MainPage.Size = UDim2.new(1, 0, 1, 0)
MainPage.BackgroundTransparency = 1
MainPage.Parent = MainFrame

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -110, 0, 24)
TitleLabel.Position = UDim2.fromOffset(55, 15)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Font = Enum.Font.GothamBlack
TitleLabel.Text = "Puregs hub"
TitleLabel.TextColor3 = Colors.TextRed
TitleLabel.TextSize = 16
TitleLabel.TextXAlignment = Enum.TextXAlignment.Center
TitleLabel.Parent = MainPage

local SubTitleLabel = Instance.new("TextLabel")
SubTitleLabel.Size = UDim2.new(1, -110, 0, 12)
SubTitleLabel.Position = UDim2.fromOffset(55, 36)
SubTitleLabel.BackgroundTransparency = 1
SubTitleLabel.Font = Enum.Font.GothamBold
SubTitleLabel.Text = "PACKET LAGGER"
SubTitleLabel.TextColor3 = Colors.TextRed
SubTitleLabel.TextSize = 10
SubTitleLabel.TextXAlignment = Enum.TextXAlignment.Center
SubTitleLabel.Parent = MainPage

local SettingsBtn = Instance.new("TextButton")
SettingsBtn.Size = UDim2.fromOffset(28, 28)
SettingsBtn.Position = UDim2.new(1, -76, 0, 12)
SettingsBtn.BackgroundColor3 = Colors.ElementBg
SettingsBtn.BorderSizePixel = 0
SettingsBtn.Font = Enum.Font.GothamBold
SettingsBtn.Text = "⚙"
SettingsBtn.TextColor3 = Colors.TextMuted
SettingsBtn.TextSize = 14
SettingsBtn.Parent = MainPage
addCorner(SettingsBtn, 8)

local LockBtn = Instance.new("TextButton")
LockBtn.Size = UDim2.fromOffset(28, 28)
LockBtn.Position = UDim2.new(1, -42, 0, 12)
LockBtn.BackgroundColor3 = Colors.ElementBg
LockBtn.BorderSizePixel = 0
LockBtn.Font = Enum.Font.GothamBold
LockBtn.Text = "🔓"
LockBtn.TextColor3 = Colors.TextRed
LockBtn.TextSize = 13
LockBtn.Parent = MainPage
addCorner(LockBtn, 8)

local MinimizeBtn = Instance.new("TextButton")
MinimizeBtn.Size = UDim2.fromOffset(22, 22)
MinimizeBtn.Position = UDim2.new(1, -30, 0, 14)
MinimizeBtn.BackgroundTransparency = 1
MinimizeBtn.Font = Enum.Font.GothamBlack
MinimizeBtn.Text = "-"
MinimizeBtn.TextColor3 = Colors.TextWhite
MinimizeBtn.TextSize = 18
MinimizeBtn.Parent = MainPage
MinimizeBtn.Visible = false

local Divider = Instance.new("Frame")
Divider.Size = UDim2.new(1, -28, 0, 1)
Divider.Position = UDim2.fromOffset(14, 50)
Divider.BackgroundColor3 = Colors.Divider
Divider.BorderSizePixel = 0
Divider.Parent = MainPage
Divider.Visible = false

local PowerTitle = Instance.new("TextLabel")
PowerTitle.Size = UDim2.new(1, -28, 0, 16)
PowerTitle.Position = UDim2.fromOffset(16, 60)
PowerTitle.BackgroundTransparency = 1
PowerTitle.Font = Enum.Font.GothamBold
PowerTitle.Text = "PACKET POWER"
PowerTitle.TextColor3 = Colors.TextMuted
PowerTitle.TextSize = 10
PowerTitle.TextXAlignment = Enum.TextXAlignment.Left
PowerTitle.Parent = MainPage
PowerTitle.Visible = false

local PowerBox = Instance.new("Frame")
PowerBox.Size = UDim2.new(1, -28, 0, 34)
PowerBox.Position = UDim2.fromOffset(14, 80)
PowerBox.BackgroundColor3 = Colors.ElementBg
PowerBox.BorderSizePixel = 0
PowerBox.Parent = MainPage
PowerBox.Visible = false
addCorner(PowerBox, 10)

local MinusBtn = Instance.new("TextButton")
MinusBtn.Size = UDim2.new(0, 34, 1, 0)
MinusBtn.Position = UDim2.fromOffset(0, 0)
MinusBtn.BackgroundTransparency = 1
MinusBtn.Font = Enum.Font.GothamBold
MinusBtn.Text = "-"
MinusBtn.TextColor3 = Colors.TextWhite
MinusBtn.TextSize = 16
MinusBtn.Parent = PowerBox

local PlusBtn = Instance.new("TextButton")
PlusBtn.Size = UDim2.new(0, 34, 1, 0)
PlusBtn.Position = UDim2.new(1, -34, 0, 0)
PlusBtn.BackgroundTransparency = 1
PlusBtn.Font = Enum.Font.GothamBold
PlusBtn.Text = "+"
PlusBtn.TextColor3 = Colors.TextWhite
PlusBtn.TextSize = 16
PlusBtn.Parent = PowerBox

local PowerValueInput = Instance.new("TextBox")
PowerValueInput.Size = UDim2.new(1, -68, 1, 0)
PowerValueInput.Position = UDim2.fromOffset(34, 0)
PowerValueInput.BackgroundTransparency = 1
PowerValueInput.Font = Enum.Font.GothamBlack
PowerValueInput.Text = tostring(State.PacketPower)
PowerValueInput.TextColor3 = Colors.TextRed
PowerValueInput.TextSize = 13
PowerValueInput.ClearTextOnFocus = false
PowerValueInput.Parent = PowerBox

local KeybindTitle = Instance.new("TextLabel")
KeybindTitle.Size = UDim2.new(1, -28, 0, 16)
KeybindTitle.Position = UDim2.fromOffset(16, 122)
KeybindTitle.BackgroundTransparency = 1
KeybindTitle.Font = Enum.Font.GothamBold
KeybindTitle.Text = "Keybind"
KeybindTitle.TextColor3 = Colors.TextMuted
KeybindTitle.TextSize = 10
KeybindTitle.TextXAlignment = Enum.TextXAlignment.Left
KeybindTitle.Parent = MainPage
KeybindTitle.Visible = false

local KeybindBtn = CreatePillButton(MainPage, State.ToggleKeyName, UDim2.fromOffset(14, 142), UDim2.new(1, -28, 0, 34))
KeybindBtn.Visible = false
local ControlBtn = CreatePillButton(MainPage, "CONTROL: KEYBOARD", UDim2.fromOffset(14, 182), UDim2.new(1, -28, 0, 34))
ControlBtn.Visible = false
local PadBindBtn = CreatePillButton(MainPage, "PAD BIND: NONE", UDim2.fromOffset(14, 222), UDim2.new(1, -28, 0, 34))
PadBindBtn.Visible = false

local StartStopBtn = Instance.new("TextButton")
StartStopBtn.Size = UDim2.new(1, -28, 0, 52)
StartStopBtn.Position = UDim2.fromOffset(14, 86)
StartStopBtn.BackgroundColor3 = Colors.AccentMain
StartStopBtn.BorderSizePixel = 0
StartStopBtn.Font = Enum.Font.GothamBlack
StartStopBtn.Text = "OFF"
StartStopBtn.TextColor3 = Colors.TextWhite
StartStopBtn.TextSize = 15
StartStopBtn.AutoButtonColor = false
StartStopBtn.Parent = MainPage
addCorner(StartStopBtn, 12)
addStroke(StartStopBtn, Color3.fromRGB(177, 104, 255), 1, 0.35)

-- ==========================================
-- الصفحة 2: صفحة الإعدادات (SettingsPage)
-- ==========================================
local SettingsPage = Instance.new("Frame")
SettingsPage.Name = "SettingsPage"
SettingsPage.Size = UDim2.new(1, 0, 1, 0)
SettingsPage.BackgroundTransparency = 1
SettingsPage.Visible = false
SettingsPage.Parent = MainFrame

local SettingsHeader = Instance.new("TextLabel")
SettingsHeader.Size = UDim2.fromOffset(140, 20)
SettingsHeader.Position = UDim2.fromOffset(16, 12)
SettingsHeader.BackgroundTransparency = 1
SettingsHeader.Font = Enum.Font.GothamBlack
SettingsHeader.Text = "Settings"
SettingsHeader.TextColor3 = Colors.TextRed
SettingsHeader.TextSize = 14
SettingsHeader.TextXAlignment = Enum.TextXAlignment.Left
SettingsHeader.Parent = SettingsPage

local CloseSettingsBtn = Instance.new("TextButton")
CloseSettingsBtn.Size = UDim2.fromOffset(28, 28)
CloseSettingsBtn.Position = UDim2.new(1, -36, 0, 11)
CloseSettingsBtn.BackgroundColor3 = Colors.ElementBg
CloseSettingsBtn.BorderSizePixel = 0
CloseSettingsBtn.Font = Enum.Font.GothamBold
CloseSettingsBtn.Text = "X"
CloseSettingsBtn.TextColor3 = Colors.TextWhite
CloseSettingsBtn.TextSize = 12
CloseSettingsBtn.Parent = SettingsPage
addCorner(CloseSettingsBtn, 6)

local ThemeBtn = Instance.new("TextButton")
ThemeBtn.Name = "ThemeSelector"
ThemeBtn.Size = UDim2.fromOffset(38, 28)
ThemeBtn.Position = UDim2.new(1, -82, 0, 11)
ThemeBtn.BackgroundColor3 = Colors.ElementBg
ThemeBtn.BorderSizePixel = 0
ThemeBtn.Font = Enum.Font.GothamBold
ThemeBtn.Text = ""
ThemeBtn.TextColor3 = Colors.TextRed
ThemeBtn.TextSize = 9
ThemeBtn.AutoButtonColor = false
ThemeBtn.Parent = SettingsPage
addCorner(ThemeBtn, 6)
addStroke(ThemeBtn, Colors.BorderRed, 1, 0.2)

local SettingsImage = Instance.new("ImageLabel")
SettingsImage.Name = "SettingsImage"
SettingsImage.Size = UDim2.fromOffset(22, 22)
SettingsImage.Position = UDim2.new(0.5, -11, 0.5, -11)
SettingsImage.BackgroundTransparency = 1
SettingsImage.Image = "rbxthumb://type=Asset&id=82813508315152&w=420&h=420"
SettingsImage.ScaleType = Enum.ScaleType.Fit
SettingsImage.Parent = ThemeBtn
SettingsImage.Visible = false

local function CreateCompactInput(parent, defaultText, yPos)
	local box = Instance.new("TextBox")
	box.Size = UDim2.new(1, -28, 0, 29)
	box.Position = UDim2.fromOffset(14, yPos)
	box.BackgroundColor3 = Colors.ElementBg
	box.BorderSizePixel = 0
	box.Font = Enum.Font.GothamBold
	box.Text = defaultText
	box.TextColor3 = Colors.TextWhite
	box.TextSize = 10.5
	box.ClearTextOnFocus = false
	box.Parent = parent
	addCorner(box, 8)
	return box
end

local SettingsPowerLabel = Instance.new("TextLabel")
SettingsPowerLabel.Size = UDim2.new(1, -28, 0, 14)
SettingsPowerLabel.Position = UDim2.fromOffset(14, 36)
SettingsPowerLabel.BackgroundTransparency = 1
SettingsPowerLabel.Font = Enum.Font.GothamBold
SettingsPowerLabel.Text = "Packet Power"
SettingsPowerLabel.TextColor3 = Colors.TextMuted
SettingsPowerLabel.TextSize = 10
SettingsPowerLabel.TextXAlignment = Enum.TextXAlignment.Left
SettingsPowerLabel.Parent = SettingsPage

local SettingPowerInput = CreateCompactInput(SettingsPage, tostring(State.PacketPower), 52)
SettingPowerInput.Size = UDim2.new(1, -112, 0, 38)
SettingPowerInput.Position = UDim2.fromOffset(14, 52)
SettingPowerInput.TextColor3 = Colors.TextRed
SettingPowerInput.TextSize = 13
local SettingsMinusBtn = CreatePillButton(SettingsPage, "-", UDim2.fromOffset(205, 52), UDim2.fromOffset(38, 38))
local SettingsPlusBtn = CreatePillButton(SettingsPage, "+", UDim2.fromOffset(247, 52), UDim2.fromOffset(38, 38))
SettingsMinusBtn.TextSize = 15
SettingsPlusBtn.TextSize = 15
local SettingSpeedInput = CreateCompactInput(SettingsPage, tostring(State.WalkStuds), 100)
local SettingDelayInput = CreateCompactInput(SettingsPage, tostring(State.WalkDelay), 134)

local CFrameSectionLabel = Instance.new("TextLabel")
CFrameSectionLabel.Size = UDim2.new(1, -28, 0, 14)
CFrameSectionLabel.Position = UDim2.fromOffset(16, 294)
CFrameSectionLabel.BackgroundTransparency = 1
CFrameSectionLabel.Font = Enum.Font.GothamBold
CFrameSectionLabel.Text = "CFRAME WALK"
CFrameSectionLabel.TextColor3 = Colors.TextRed
CFrameSectionLabel.TextSize = 9.5
CFrameSectionLabel.TextXAlignment = Enum.TextXAlignment.Left
CFrameSectionLabel.Parent = SettingsPage

local OpenCFrameBtn = CreatePillButton(SettingsPage, "CFRAME WALK", UDim2.fromOffset(14, 310), UDim2.new(1, -28, 0, 27))
local SettingsSaveBtn = CreatePillButton(SettingsPage, "SAVE", UDim2.fromOffset(14, 341), UDim2.new(1, -28, 0, 27))
local SettingsKeyBtn = CreatePillButton(SettingsPage, "KEY: " .. State.ToggleKeyName, UDim2.fromOffset(14, 174), UDim2.new(1, -28, 0, 34))
local SettingsAutoLagBtn = CreatePillButton(SettingsPage, "AUTO WALK + LAG: OFF", UDim2.fromOffset(14, 216), UDim2.new(1, -28, 0, 34))
local SettingsLockBtn = CreatePillButton(SettingsPage, "LOCK: OFF", UDim2.fromOffset(14, 258), UDim2.new(1, -28, 0, 27))

-- ==========================================
-- الصفحة 3: قائمة CFrame Walk (CFramePage)
-- ==========================================
local CFramePage = Instance.new("Frame")
CFramePage.Name = "CFramePage"
CFramePage.Size = UDim2.new(1, 0, 1, 0)
CFramePage.BackgroundTransparency = 1
CFramePage.Visible = false
CFramePage.Parent = MainFrame

local CFrameHeader = Instance.new("TextLabel")
CFrameHeader.Size = UDim2.fromOffset(140, 18)
CFrameHeader.Position = UDim2.fromOffset(16, 14)
CFrameHeader.BackgroundTransparency = 1
CFrameHeader.Font = Enum.Font.GothamBold
CFrameHeader.Text = "CFRAME WALK"
CFrameHeader.TextColor3 = Colors.TextRed
CFrameHeader.TextSize = 10
CFrameHeader.TextXAlignment = Enum.TextXAlignment.Left
CFrameHeader.Parent = CFramePage

local BackFromCFrameBtn = Instance.new("TextButton")
BackFromCFrameBtn.Size = UDim2.fromOffset(24, 22)
BackFromCFrameBtn.Position = UDim2.new(1, -36, 0, 12)
BackFromCFrameBtn.BackgroundTransparency = 1
BackFromCFrameBtn.Font = Enum.Font.GothamBold
BackFromCFrameBtn.Text = "←"
BackFromCFrameBtn.TextColor3 = Colors.TextMuted
BackFromCFrameBtn.TextSize = 14
BackFromCFrameBtn.Parent = CFramePage

local WalkToggleBtn = CreatePillButton(CFramePage, "WALK", UDim2.fromOffset(14, 38), UDim2.new(1, -28, 0, 34))
local SavePosBtn = CreatePillButton(CFramePage, "SAVE", UDim2.fromOffset(14, 78), UDim2.new(1, -28, 0, 34))
local CFrameKeyBtn = CreatePillButton(CFramePage, "KEY: " .. State.ToggleKeyName, UDim2.fromOffset(14, 118), UDim2.new(1, -28, 0, 34))
local CFrameControlBtn = CreatePillButton(CFramePage, "CONTROL: KEYBOARD", UDim2.fromOffset(14, 158), UDim2.new(1, -28, 0, 34))
local AutoWalkLagBtn = CreatePillButton(CFramePage, "AUTO WALK + LAG: OFF", UDim2.fromOffset(14, 198), UDim2.new(1, -28, 0, 34))

local CFrameLockBtn = Instance.new("TextButton")
CFrameLockBtn.Size = UDim2.fromOffset(100, 20)
CFrameLockBtn.Position = UDim2.fromOffset(16, 244)
CFrameLockBtn.BackgroundColor3 = Colors.ElementBg
LockBtn.BorderSizePixel = 0
CFrameLockBtn.Font = Enum.Font.GothamBold
CFrameLockBtn.Text = "LOCK: OFF"
CFrameLockBtn.TextColor3 = Colors.TextMuted
CFrameLockBtn.TextSize = 10
CFrameLockBtn.TextXAlignment = Enum.TextXAlignment.Left
CFrameLockBtn.Parent = CFramePage

local function buildThemePalette(accent)
	local black = Color3.fromRGB(0, 0, 0)
	local white = Color3.fromRGB(255, 255, 255)
	return {
		Background = accent:Lerp(black, 0.94),
		ElementBg = accent:Lerp(black, 0.87),
		ElementHover = accent:Lerp(black, 0.80),
		BorderRed = accent:Lerp(black, 0.20),
		AccentMain = accent,
		AccentRed = accent:Lerp(black, 0.25),
		AccentGreen = accent,
		TextWhite = white,
		TextMuted = accent:Lerp(white, 0.38),
		TextRed = accent:Lerp(white, 0.12),
		Divider = accent:Lerp(black, 0.76)
	}
end

local function applyTheme(themeName, rainbowAccent)
	local accent = rainbowAccent or ThemeAccentColors[themeName] or ThemeAccentColors.RED
	local previous = {}
	for key, color in pairs(Colors) do previous[key] = color end
	local nextPalette = buildThemePalette(accent)
	for key, color in pairs(nextPalette) do Colors[key] = color end

	local function remapColor(color)
		for key, previousColor in pairs(previous) do
			if color == previousColor then return Colors[key] end
		end
		return nil
	end

	for _, obj in ipairs(gui:GetDescendants()) do
		if obj:IsA("GuiObject") then
			local background = remapColor(obj.BackgroundColor3)
			if background then obj.BackgroundColor3 = background end
			if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
				local textColor = remapColor(obj.TextColor3)
				if textColor then obj.TextColor3 = textColor end
			end
			if obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
				local imageColor = remapColor(obj.ImageColor3)
				if imageColor then obj.ImageColor3 = imageColor end
			end
		elseif obj:IsA("UIStroke") then
			local strokeColor = remapColor(obj.Color)
			if strokeColor then obj.Color = strokeColor end
		end
	end

	State.ThemeName = themeName
	ThemeBtn.Text = "COLOR: " .. themeName
end

local rainbowThemeToken = 0
local function startRainbowTheme()
	rainbowThemeToken += 1
	local token = rainbowThemeToken
	task.spawn(function()
		local hue = 0
		while token == rainbowThemeToken and State.ThemeName == "RAINBOW" and gui.Parent do
			applyTheme("RAINBOW", Color3.fromHSV(hue, 0.88, 1))
			hue = (hue + 0.025) % 1
			task.wait(0.16)
		end
	end)
end

-- ==========================================
-- الدوال والمنطق البرمجي الكامل
-- ==========================================
local function clampPower(v)
	v = tonumber(v)
	if not v then return State.PacketPower end
	return math.clamp(math.floor(v), 1000, 1000000)
end

local function syncPowerDisplays()
	PowerValueInput.Text = tostring(State.PacketPower)
	SettingPowerInput.Text = tostring(State.PacketPower)
end

local function updatePowerFromInputs(sourceBox)
	State.PacketPower = clampPower(sourceBox.Text)
	syncPowerDisplays()
end

local function syncWalkInputs()
	local s = tonumber(SettingSpeedInput.Text)
	if s then
		State.WalkStuds = math.clamp(s, 0.5, 25)
	end
	SettingSpeedInput.Text = tostring(State.WalkStuds)

	local d = tonumber(SettingDelayInput.Text)
	if d then
		State.WalkDelay = math.clamp(d, 0.02, 2)
	end
	SettingDelayInput.Text = tostring(State.WalkDelay)
end

local function paintStartButtons()
	if lagging then
		StartStopBtn.Text = "ON"
		StartStopBtn.BackgroundColor3 = Color3.fromRGB(255, 105, 115)
		MiniStartBtn.Text = "ON"
		MiniStartBtn.BackgroundColor3 = Color3.fromRGB(255, 105, 115)
	else
		StartStopBtn.Text = "OFF"
		StartStopBtn.BackgroundColor3 = Colors.AccentMain
		MiniStartBtn.Text = "OFF"
		MiniStartBtn.BackgroundColor3 = Colors.AccentMain
	end
end

local function paintWalkButtons()
	if State.WalkArmed then
		WalkToggleBtn.Text = "WALK: ON"
		WalkToggleBtn.BackgroundColor3 = Colors.AccentMain
		OpenCFrameBtn.Text = "WALK: ON"
		OpenCFrameBtn.BackgroundColor3 = Colors.AccentMain
	else
		WalkToggleBtn.Text = "WALK"
		WalkToggleBtn.BackgroundColor3 = Colors.ElementBg
		OpenCFrameBtn.Text = "WALK"
		OpenCFrameBtn.BackgroundColor3 = Colors.ElementBg
	end
end

local function stopCFrameLoop()
	if walkThread then
		pcall(task.cancel, walkThread)
		walkThread = nil
	end
end

local function syncCFrameWalk()
	local shouldRunWalk = State.WalkArmed and (lagging or State.AutoWalkLag)
	if shouldRunWalk then
		if walkThread then return end
		walkThread = task.spawn(function()
			while State.WalkArmed and (lagging or State.AutoWalkLag) do
				syncWalkInputs()
				local char = LP.Character
				local hum = char and char:FindFirstChildOfClass("Humanoid")
				local root = char and char:FindFirstChild("HumanoidRootPart")

				if hum and root and hum.MoveDirection.Magnitude > 0.05 then
					local flatDir = Vector3.new(hum.MoveDirection.X, 0, hum.MoveDirection.Z)
					if flatDir.Magnitude > 0.01 then
						root.AssemblyLinearVelocity = Vector3.zero
						root.AssemblyAngularVelocity = Vector3.zero
						root.CFrame = root.CFrame + (flatDir.Unit * State.WalkStuds)
					end
				end

				task.wait(State.WalkDelay)
			end
			walkThread = nil
		end)
	else
		stopCFrameLoop()
	end
end

local stopLagging -- forward declaration

local function startLagging()
	if lagging then return end
	updatePowerFromInputs(PowerValueInput)
	lagging = true
	paintStartButtons()
	if not Event then resolveEvent() end
	syncCFrameWalk()

	local payload = table.create(State.PacketPower, function() end)

	lagThread = task.spawn(function()
		for _ = 1, HIT_COUNT do
			if not lagging then break end
			if Event then
				pcall(function() Event:FireServer(payload) end)
			end
			task.wait(HIT_DELAY)
		end
		lagging = false
		lagThread = nil
		syncCFrameWalk()
		paintStartButtons()
	end)
end

stopLagging = function()
	if not lagging then
		syncCFrameWalk()
		return
	end
	lagging = false
	if lagThread then
		pcall(task.cancel, lagThread)
		lagThread = nil
	end
	syncCFrameWalk()
	paintStartButtons()
end

local function toggleLagSession()
	if lagging then
		stopLagging()
	else
		startLagging()
	end
end

local function applyKeybind(name)
	State.ToggleKeyName = name or "V"
	local ok, key = pcall(function() return Enum.KeyCode[State.ToggleKeyName] end)
	State.ToggleKey = (ok and key) or Enum.KeyCode.V
	KeybindBtn.Text = State.ToggleKeyName
	CFrameKeyBtn.Text = "KEY: " .. State.ToggleKeyName
	SettingsKeyBtn.Text = "KEY: " .. State.ToggleKeyName
end

local function cycleControlMode()
	State.CurrentControlIndex = (State.CurrentControlIndex % #State.ControlModes) + 1
	local mode = State.ControlModes[State.CurrentControlIndex]
	ControlBtn.Text = "CONTROL: " .. mode
	CFrameControlBtn.Text = "CONTROL: " .. mode
end

local function updateLockVisuals()
	LockBtn.Text = State.IsLocked and "🔒" or "🔓"
	CFrameLockBtn.Text = State.IsLocked and "LOCK: ON" or "LOCK: OFF"
	SettingsLockBtn.Text = State.IsLocked and "LOCK: ON" or "LOCK: OFF"
end

local function toggleLock()
	State.IsLocked = not State.IsLocked
	updateLockVisuals()
	LockBtn.TextColor3 = State.IsLocked and Color3.fromRGB(255, 105, 115) or Colors.TextRed
end

local function toggleAutoWalkLag()
	State.AutoWalkLag = not State.AutoWalkLag
	local txt = State.AutoWalkLag and "AUTO WALK + LAG: ON" or "AUTO WALK + LAG: OFF"
	AutoWalkLagBtn.Text = txt
	SettingsAutoLagBtn.Text = txt
	if State.AutoWalkLag then
		State.WalkArmed = true
		paintWalkButtons()
		if not lagging then
			startLagging()
		end
	end
	syncCFrameWalk()
end

local function saveCurrentPosition()
	local char = LP.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if root then
		State.SavedCFrame = root.CFrame
	end
end

local function flashButtonText(btn, tempText, originalText)
	btn.Text = tempText
	btn.TextColor3 = Colors.AccentGreen
	task.delay(1.2, function()
		if btn and btn.Parent then
			btn.Text = originalText
			btn.TextColor3 = Colors.TextWhite
		end
	end)
end

local function saveConfig()
	updatePowerFromInputs(PowerValueInput)
	syncWalkInputs()
	local posTable = nil
	if State.SavedCFrame then
		local p = State.SavedCFrame.Position
		posTable = {p.X, p.Y, p.Z}
	end
	pcall(function()
		if writefile then
			writefile(CONFIG_FILE, HttpService:JSONEncode({
				Power = State.PacketPower,
				Keybind = State.ToggleKeyName,
				ControlModeIndex = State.CurrentControlIndex,
			PadBind = State.PadBind,
			WalkStuds = State.WalkStuds,
			WalkDelay = State.WalkDelay,
			AutoWalkLag = State.AutoWalkLag,
			Theme = State.ThemeName,
			SavedPos = posTable
			}))
		end
	end)
end

local function loadConfig()
	if not (readfile and isfile and isfile(CONFIG_FILE)) then return end
	local ok, cfg = pcall(function() return HttpService:JSONDecode(readfile(CONFIG_FILE)) end)
	if not (ok and type(cfg) == "table") then return end

	if type(cfg.Theme) == "string" then
		local validTheme = false
		for _, name in ipairs(ThemeOrder) do
			if cfg.Theme == name then validTheme = true break end
		end
		if validTheme then
			State.ThemeName = cfg.Theme
			if cfg.Theme == "RAINBOW" then startRainbowTheme()
			else rainbowThemeToken += 1; applyTheme(cfg.Theme) end
		end
	end

	if tonumber(cfg.Power) then
		State.PacketPower = clampPower(cfg.Power)
		syncPowerDisplays()
	end
	if type(cfg.Keybind) == "string" and cfg.Keybind ~= "" then
		applyKeybind(cfg.Keybind)
	end
	if tonumber(cfg.ControlModeIndex) then
		State.CurrentControlIndex = math.clamp(math.floor(cfg.ControlModeIndex), 1, #State.ControlModes)
		local mode = State.ControlModes[State.CurrentControlIndex]
		ControlBtn.Text = "CONTROL: " .. mode
		CFrameControlBtn.Text = "CONTROL: " .. mode
	end
	if type(cfg.PadBind) == "string" then
		State.PadBind = cfg.PadBind
		PadBindBtn.Text = "PAD BIND: " .. State.PadBind
	end
	if tonumber(cfg.WalkStuds) then
		State.WalkStuds = math.clamp(tonumber(cfg.WalkStuds), 0.5, 25)
		SettingSpeedInput.Text = tostring(State.WalkStuds)
	end
	if tonumber(cfg.WalkDelay) then
		State.WalkDelay = math.clamp(tonumber(cfg.WalkDelay), 0.02, 2)
		SettingDelayInput.Text = tostring(State.WalkDelay)
	end
	if type(cfg.AutoWalkLag) == "boolean" then
		State.AutoWalkLag = cfg.AutoWalkLag
		local txt = State.AutoWalkLag and "AUTO WALK + LAG: ON" or "AUTO WALK + LAG: OFF"
		AutoWalkLagBtn.Text = txt
		SettingsAutoLagBtn.Text = txt
	end
	if type(cfg.SavedPos) == "table" and #cfg.SavedPos == 3 then
		State.SavedCFrame = CFrame.new(cfg.SavedPos[1], cfg.SavedPos[2], cfg.SavedPos[3])
	end
end

ThemeBtn.MouseButton1Click:Connect(function()
	local currentIndex = 1
	for i, name in ipairs(ThemeOrder) do
		if name == State.ThemeName then currentIndex = i break end
	end
	local nextTheme = ThemeOrder[(currentIndex % #ThemeOrder) + 1]
	State.ThemeName = nextTheme
	if nextTheme == "RAINBOW" then
		startRainbowTheme()
	else
		rainbowThemeToken += 1
		applyTheme(nextTheme)
	end
	saveConfig()
end)

-- ==========================================
-- ربط جميع الأزرار (Connections)
-- ==========================================
MinusBtn.MouseButton1Click:Connect(function()
	State.PacketPower = clampPower(State.PacketPower - 1000)
	syncPowerDisplays()
end)

PlusBtn.MouseButton1Click:Connect(function()
	State.PacketPower = clampPower(State.PacketPower + 1000)
	syncPowerDisplays()
end)

PowerValueInput.FocusLost:Connect(function()
	updatePowerFromInputs(PowerValueInput)
end)

SettingPowerInput.FocusLost:Connect(function()
	updatePowerFromInputs(SettingPowerInput)
end)

SettingsMinusBtn.MouseButton1Click:Connect(function()
	State.PacketPower = clampPower(State.PacketPower - 1000)
	syncPowerDisplays()
end)

SettingsPlusBtn.MouseButton1Click:Connect(function()
	State.PacketPower = clampPower(State.PacketPower + 1000)
	syncPowerDisplays()
end)

SettingSpeedInput.FocusLost:Connect(syncWalkInputs)
SettingDelayInput.FocusLost:Connect(syncWalkInputs)

StartStopBtn.MouseButton1Click:Connect(toggleLagSession)
MiniStartBtn.MouseButton1Click:Connect(toggleLagSession)

ControlBtn.MouseButton1Click:Connect(cycleControlMode)
CFrameControlBtn.MouseButton1Click:Connect(cycleControlMode)

PadBindBtn.MouseButton1Click:Connect(function()
	State.WaitingForPad = not State.WaitingForPad
	if State.WaitingForPad then
		PadBindBtn.Text = "PRESS PAD BUTTON..."
	else
		PadBindBtn.Text = "PAD BIND: " .. State.PadBind
	end
end)

local function promptKeybind()
	State.WaitingForKey = true
	KeybindBtn.Text = "..."
	CFrameKeyBtn.Text = "KEY: ..."
	SettingsKeyBtn.Text = "KEY: ..."
end

KeybindBtn.MouseButton1Click:Connect(promptKeybind)
CFrameKeyBtn.MouseButton1Click:Connect(promptKeybind)
SettingsKeyBtn.MouseButton1Click:Connect(promptKeybind)

LockBtn.MouseButton1Click:Connect(toggleLock)
CFrameLockBtn.MouseButton1Click:Connect(toggleLock)
SettingsLockBtn.MouseButton1Click:Connect(toggleLock)

-- التنقل بين الصفحات
local function showPage(target)
	MainPage.Visible = (target == MainPage)
	SettingsPage.Visible = (target == SettingsPage)
	CFramePage.Visible = (target == CFramePage)
	if target == MainPage then
		MainFrame.Size = UDim2.fromOffset(382, 170)
		MainFrame.Position = UDim2.new(0.5, -191, 0.5, -85)
	else
		MainFrame.Size = UDim2.fromOffset(382, 405)
		MainFrame.Position = UDim2.new(0.5, -191, 0.5, -202)
	end
end

SettingsBtn.MouseButton1Click:Connect(function()
	showPage(SettingsPage)
end)

CloseSettingsBtn.MouseButton1Click:Connect(function()
	showPage(MainPage)
end)

OpenCFrameBtn.MouseButton1Click:Connect(function()
	showPage(CFramePage)
end)

BackFromCFrameBtn.MouseButton1Click:Connect(function()
	showPage(MainPage)
end)

-- أزرار CFrame Walk والإعدادات
WalkToggleBtn.MouseButton1Click:Connect(function()
	State.WalkArmed = not State.WalkArmed
	paintWalkButtons()
	syncCFrameWalk()
end)

SavePosBtn.MouseButton1Click:Connect(function()
	saveCurrentPosition()
	saveConfig()
	flashButtonText(SavePosBtn, "SAVED!", "SAVE")
end)

SettingsSaveBtn.MouseButton1Click:Connect(function()
	saveCurrentPosition()
	saveConfig()
	flashButtonText(SettingsSaveBtn, "SAVED!", "SAVE")
end)

AutoWalkLagBtn.MouseButton1Click:Connect(toggleAutoWalkLag)
SettingsAutoLagBtn.MouseButton1Click:Connect(toggleAutoWalkLag)

-- التصغير والتوسيع


ExpandBtn.MouseButton1Click:Connect(function()
	State.IsMinimized = false
	MainFrame.Position = MinimizedFrame.Position
	MinimizedFrame.Visible = false
	MainFrame.Visible = true
end)

-- إدخال الكيبورد واليد (Gamepad)
UIS.InputBegan:Connect(function(input, gpe)
	if State.WaitingForKey then
		if input.UserInputType == Enum.UserInputType.Keyboard or isGamepadInput(input) then
			if input.KeyCode ~= Enum.KeyCode.Unknown then
				State.WaitingForKey = false
				applyKeybind(input.KeyCode.Name)
			end
		end
		return
	end

	if State.WaitingForPad then
		if isGamepadInput(input) and input.KeyCode ~= Enum.KeyCode.Unknown then
			State.PadBind = input.KeyCode.Name
			State.PadBindKeyCode = input.KeyCode
			State.WaitingForPad = false
			PadBindBtn.Text = "PAD BIND: " .. State.PadBind
		end
		return
	end

	if gpe then return end

	if (input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == State.ToggleKey)
		or (isGamepadInput(input) and State.PadBindKeyCode and input.KeyCode == State.PadBindKeyCode) then
		toggleLagSession()
	end
end)

-- نظام السحب (Dragging) مع احترام القفل LOCK
local function makeDraggable(frame)
	local dragging, dragStart, startPos
	frame.InputBegan:Connect(function(input)
		if State.IsLocked then return end
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = frame.Position
		end
	end)

	UIS.InputChanged:Connect(function(input)
		if not dragging or State.IsLocked then return end
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			local d = input.Position - dragStart
			frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)

	UIS.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)
end

makeDraggable(MainFrame)
makeDraggable(MinimizedFrame)

-- التهيئة الأولية
task.defer(function()
	loadConfig()
	syncPowerDisplays()
	paintStartButtons()
	paintWalkButtons()
	updateLockVisuals()
end)