local CONFIG = {
	Title = "ANAS",
	ByShabh = "by shabh",
	SubTitle = "ANAS / CONTROL",
	Footer = "ANAS PACKET SYSTEM // by shabh // https://discord.gg/jvGy8Q5zzt",
	Discord = "https://discord.gg/jvGy8Q5zzt",
	BG_Asset_ID = "rbxassetid://130222667851093",
	ConfigFile = "AnasPacket_Config.json",
	Invite_01 = "https://discord.gg/jvGy8Q5zzt",
	Invite_02 = "https://discord.gg/jvGy8Q5zzt",
	Invite_03 = "https://discord.gg/jvGy8Q5zzt",
	Invite_04 = "https://discord.gg/jvGy8Q5zzt",
	Invite_05 = "https://discord.gg/jvGy8Q5zzt",
	Invite_06 = "https://discord.gg/jvGy8Q5zzt",
	Invite_07 = "https://discord.gg/jvGy8Q5zzt",
	Invite_08 = "https://discord.gg/jvGy8Q5zzt",
	Invite_09 = "https://discord.gg/jvGy8Q5zzt",
	Invite_10 = "https://discord.gg/jvGy8Q5zzt",
	Invite_11 = "https://discord.gg/jvGy8Q5zzt",
	Invite_12 = "https://discord.gg/jvGy8Q5zzt",
	Invite_13 = "https://discord.gg/jvGy8Q5zzt",
	Invite_14 = "https://discord.gg/jvGy8Q5zzt",
	Invite_15 = "https://discord.gg/jvGy8Q5zzt",
	Invite_16 = "https://discord.gg/jvGy8Q5zzt",
	Invite_17 = "https://discord.gg/jvGy8Q5zzt"
}

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer

local parentGui = (pcall(function() return CoreGui.Name end) and CoreGui) or LocalPlayer:WaitForChild("PlayerGui")
if parentGui:FindFirstChild("AnasCore") then
	parentGui.AnasCore:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AnasCore"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = parentGui

local State = {
	Owner = "by shabh",
	Invite = "https://discord.gg/jvGy8Q5zzt",
	PacketPower = 120000,
	WalkSpeedVal = 8,
	WalkDelay = 0.1,
	WalkEnabled = false,
	StartV = false,
	AutoSteal = false,
	AntiLag = false,
	ESP = false,
	FOV = 90,
	ViewTall = true,
	Locked = false,
	SidePanelLocked = false,
	UISize = 90,
	ControlMode = false,
	Progress = 0,
	ToggleKey = Enum.KeyCode.V,
	ToggleKeyName = "V"
}

local Colors = {
	BgDark = Color3.fromRGB(11, 11, 14),
	BoxDark = Color3.fromRGB(18, 18, 22),
	RedAccent = Color3.fromRGB(215, 34, 34),
	RedBright = Color3.fromRGB(255, 45, 55),
	RedBtn = Color3.fromRGB(205, 32, 32),
	RedDark = Color3.fromRGB(58, 14, 16),
	TextWhite = Color3.fromRGB(248, 248, 250),
	TextGray = Color3.fromRGB(175, 175, 185),
	GreenOn = Color3.fromRGB(35, 210, 95)
}

local function MakeDraggable(frame, lockCheckFn)
	local dragging, dragInput, dragStart, startPos
	frame.InputBegan:Connect(function(input)
		if lockCheckFn and lockCheckFn() then return end
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = frame.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
	frame.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging and not (lockCheckFn and lockCheckFn()) then
			local delta = input.Position - dragStart
			frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)
end

local function CreatePanel(name, size, pos, redBorder, lockCheckFn, imgTransparency, shadeTransparency)
	local frame = Instance.new("Frame")
	frame.Name = name
	frame.Size = size
	frame.Position = pos
	frame.BackgroundColor3 = Colors.BgDark
	frame.BackgroundTransparency = 0.2
	frame.BorderSizePixel = 0
	frame.ClipsDescendants = true
	frame.Parent = ScreenGui

	Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)
	local stroke = Instance.new("UIStroke", frame)
	stroke.Color = redBorder and Colors.RedAccent or Color3.fromRGB(42, 42, 50)
	stroke.Thickness = redBorder and 1.3 or 1

	local bg = Instance.new("ImageLabel", frame)
	bg.Name = "Wallpaper"
	bg.Size = UDim2.new(1, 0, 1, 0)
	bg.BackgroundTransparency = 1
	bg.Image = CONFIG.BG_Asset_ID
	bg.ImageTransparency = imgTransparency or 0.08
	bg.ScaleType = Enum.ScaleType.Crop
	bg.ZIndex = 1

	local shade = Instance.new("Frame", frame)
	shade.Name = "Shade"
	shade.Size = UDim2.new(1, 0, 1, 0)
	shade.BackgroundColor3 = Color3.fromRGB(9, 9, 12)
	shade.BackgroundTransparency = shadeTransparency or 0.58
	shade.BorderSizePixel = 0
	shade.ZIndex = 2

	MakeDraggable(frame, lockCheckFn)
	return frame
end

local function CreateLabel(parent, text, size, pos, color, fontSize, align, font)
	local lbl = Instance.new("TextLabel", parent)
	lbl.Text = text
	lbl.Size = size
	lbl.Position = pos
	lbl.BackgroundTransparency = 1
	lbl.TextColor3 = color or Colors.TextWhite
	lbl.TextSize = fontSize or 12
	lbl.Font = font or Enum.Font.GothamBold
	lbl.TextXAlignment = align or Enum.TextXAlignment.Center
	lbl.ZIndex = 6
	return lbl
end

local function CreateButton(parent, text, size, pos, bgColor, textColor, fontSize, radius, transparency)
	local btn = Instance.new("TextButton", parent)
	btn.Text = text
	btn.Size = size
	btn.Position = pos
	btn.BackgroundColor3 = bgColor or Colors.BoxDark
	btn.BackgroundTransparency = transparency or 0.22
	btn.TextColor3 = textColor or Colors.TextWhite
	btn.TextSize = fontSize or 11
	btn.Font = Enum.Font.GothamBold
	btn.AutoButtonColor = true
	btn.ZIndex = 6
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, radius or 8)
	return btn
end

local overheadGui
local overheadStatusLabel
local function attachOverheadTag(character)
	if overheadGui then pcall(function() overheadGui:Destroy() end) end
	local head = character and character:WaitForChild("Head", 5)
	if not head then return end

	local bb = Instance.new("BillboardGui")
	bb.Name = "AnasOverheadTag"
	bb.Adornee = head
	bb.Size = UDim2.new(0, 190, 0, 34)
	bb.StudsOffset = Vector3.new(0, 2.8, 0)
	bb.AlwaysOnTop = true
	bb.Parent = ScreenGui

	local holder = Instance.new("Frame", bb)
	holder.Size = UDim2.new(1, 0, 1, 0)
	holder.BackgroundColor3 = Colors.BgDark
	holder.BackgroundTransparency = 0.25
	holder.BorderSizePixel = 0
	Instance.new("UICorner", holder).CornerRadius = UDim.new(0, 8)
	local st = Instance.new("UIStroke", holder)
	st.Color = Colors.RedAccent
	st.Thickness = 1

	local topTxt = Instance.new("TextLabel", holder)
	topTxt.Size = UDim2.new(1, -8, 0, 16)
	topTxt.Position = UDim2.new(0, 4, 0, 2)
	topTxt.BackgroundTransparency = 1
	topTxt.Font = Enum.Font.FredokaOne
	topTxt.TextSize = 12
	topTxt.TextColor3 = Colors.RedAccent
	topTxt.Text = CONFIG.Title .. " · " .. CONFIG.ByShabh

	overheadStatusLabel = Instance.new("TextLabel", holder)
	overheadStatusLabel.Size = UDim2.new(1, -8, 0, 13)
	overheadStatusLabel.Position = UDim2.new(0, 4, 0, 18)
	overheadStatusLabel.BackgroundTransparency = 1
	overheadStatusLabel.Font = Enum.Font.GothamBold
	overheadStatusLabel.TextSize = 9
	overheadStatusLabel.TextColor3 = Colors.TextWhite
	overheadStatusLabel.Text = "PACKET: IDLE | STEAL: OFF"

	overheadGui = bb
end

if LocalPlayer.Character then
	task.spawn(attachOverheadTag, LocalPlayer.Character)
end
LocalPlayer.CharacterAdded:Connect(attachOverheadTag)

local MainPanel = CreatePanel("MainPanel", UDim2.new(0, 326, 0, 315), UDim2.new(0.5, -163, 0.28, 0), false, function() return State.Locked end, 0.08, 0.55)
local MainScale = Instance.new("UIScale", MainPanel)

local TitleContainer = Instance.new("Frame", MainPanel)
TitleContainer.Name = "TitleContainer"
TitleContainer.Size = UDim2.new(0, 195, 0, 30)
TitleContainer.Position = UDim2.new(0, 14, 0, 8)
TitleContainer.BackgroundTransparency = 1
TitleContainer.ZIndex = 6

local TitleA = CreateLabel(TitleContainer, "A", UDim2.new(0, 22, 1, 0), UDim2.new(0, 0, 0, 0), Color3.fromRGB(220, 34, 34), 25, Enum.TextXAlignment.Left, Enum.Font.FredokaOne)
local TitleNAS = CreateLabel(TitleContainer, "NAS", UDim2.new(0, 75, 1, 0), UDim2.new(0, 19, 0, 1), Color3.fromRGB(145, 145, 152), 23, Enum.TextXAlignment.Left, Enum.Font.FredokaOne)
CreateLabel(TitleContainer, CONFIG.ByShabh, UDim2.new(0, 95, 0, 16), UDim2.new(0, 82, 0, 9), Colors.TextGray, 9, Enum.TextXAlignment.Left, Enum.Font.GothamBlack)

local TitleAStroke = Instance.new("UIStroke", TitleA)
TitleAStroke.Color = Color3.fromRGB(70, 8, 8)
TitleAStroke.Thickness = 1.1
TitleAStroke.Transparency = 0.25

local TitleNASGrad = Instance.new("UIGradient", TitleNAS)
TitleNASGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(175, 175, 182)),
	ColorSequenceKeypoint.new(0.65, Color3.fromRGB(115, 115, 122)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(75, 75, 82))
})

CreateLabel(MainPanel, CONFIG.Discord, UDim2.new(0, 215, 0, 16), UDim2.new(0, 14, 0, 36), Colors.RedAccent, 10, Enum.TextXAlignment.Left, Enum.Font.GothamBold)
CreateLabel(MainPanel, "PC", UDim2.new(0, 20, 0, 22), UDim2.new(0, 203, 0, 12), Colors.RedAccent, 9, Enum.TextXAlignment.Center, Enum.Font.GothamBold)

local function StyleTopBtn(btn)
	local s = Instance.new("UIStroke", btn)
	s.Color = Color3.fromRGB(255, 85, 85)
	s.Thickness = 0.65
	s.Transparency = 0.6
end

local BtnGear = CreateButton(MainPanel, "⚙", UDim2.new(0, 24, 0, 23), UDim2.new(0, 228, 0, 12), Colors.RedBtn, Colors.TextWhite, 12, 6, 0)
local BtnLockTop = CreateButton(MainPanel, "🔓", UDim2.new(0, 24, 0, 23), UDim2.new(0, 257, 0, 12), Colors.RedBtn, Colors.TextWhite, 10, 6, 0)
local BtnMin = CreateButton(MainPanel, "-", UDim2.new(0, 24, 0, 23), UDim2.new(0, 286, 0, 12), Colors.RedBtn, Colors.TextWhite, 14, 6, 0)
StyleTopBtn(BtnGear)
StyleTopBtn(BtnLockTop)
StyleTopBtn(BtnMin)

CreateLabel(MainPanel, "PACKET POWER", UDim2.new(0, 120, 0, 16), UDim2.new(0, 14, 0, 72), Colors.RedAccent, 10, Enum.TextXAlignment.Left)

local PowerBox = Instance.new("Frame", MainPanel)
PowerBox.Size = UDim2.new(1, -28, 0, 32)
PowerBox.Position = UDim2.new(0, 14, 0, 92)
PowerBox.BackgroundColor3 = Colors.BoxDark
PowerBox.BackgroundTransparency = 0.35
PowerBox.ZIndex = 5
Instance.new("UICorner", PowerBox).CornerRadius = UDim.new(0, 16)

local BtnPowerMinus = CreateButton(PowerBox, "-", UDim2.new(0, 32, 1, 0), UDim2.new(0, 0, 0, 0), Color3.fromRGB(28, 28, 34), Colors.TextWhite, 14, 16, 0.15)
local LblPowerMain = CreateLabel(PowerBox, tostring(State.PacketPower), UDim2.new(1, -64, 1, 0), UDim2.new(0, 32, 0, 0), Colors.RedAccent, 13, Enum.TextXAlignment.Center)
local BtnPowerPlus = CreateButton(PowerBox, "+", UDim2.new(0, 32, 1, 0), UDim2.new(1, -32, 0, 0), Color3.fromRGB(28, 28, 34), Colors.TextWhite, 14, 16, 0.15)

CreateLabel(MainPanel, "CFRAME WALK", UDim2.new(0, 120, 0, 16), UDim2.new(0, 14, 0, 135), Colors.RedAccent, 10, Enum.TextXAlignment.Left)

local BoxSpeedMain = CreateButton(MainPanel, tostring(State.WalkSpeedVal), UDim2.new(0, 56, 0, 28), UDim2.new(0, 14, 0, 155), Colors.BoxDark, Colors.TextWhite, 11, 8, 0.25)
local BoxDelayMain = CreateButton(MainPanel, tostring(State.WalkDelay), UDim2.new(0, 56, 0, 28), UDim2.new(0, 78, 0, 155), Colors.BoxDark, Colors.TextWhite, 11, 8, 0.25)
local BtnWalkMain = CreateButton(MainPanel, "WALK", UDim2.new(0, 62, 0, 28), UDim2.new(1, -76, 0, 155), Colors.RedAccent, Colors.TextWhite, 11, 8, 0.05)

local BtnStartV = CreateButton(MainPanel, "START V", UDim2.new(1, -28, 0, 42), UDim2.new(0, 14, 0, 212), Color3.fromRGB(248, 248, 250), Color3.fromRGB(15, 15, 18), 13, 12, 0)
local BtnAutoStealMain = CreateButton(MainPanel, "AUTO STEAL: OFF", UDim2.new(1, -28, 0, 34), UDim2.new(0, 14, 0, 264), Colors.RedDark, Colors.RedAccent, 11, 10, 0.12)

local ControlPanel = CreatePanel("ControlPanel", UDim2.new(0, 355, 0, 430), UDim2.new(0.68, 0, 0.28, 0), false, function() return State.Locked or State.SidePanelLocked end, 0.12, 0.62)
local ControlScale = Instance.new("UIScale", ControlPanel)

CreateLabel(ControlPanel, CONFIG.SubTitle .. " · " .. CONFIG.ByShabh, UDim2.new(0, 265, 0, 24), UDim2.new(0, 16, 0, 12), Colors.RedAccent, 13, Enum.TextXAlignment.Left, Enum.Font.FredokaOne)
local BtnLockSideSmall = CreateButton(ControlPanel, "🔓", UDim2.new(0, 22, 0, 22), UDim2.new(1, -66, 0, 13), Colors.BoxDark, Colors.RedAccent, 10, 6, 0.18)
local BtnCloseControl = CreateButton(ControlPanel, "X", UDim2.new(0, 24, 0, 24), UDim2.new(1, -38, 0, 12), Colors.BoxDark, Colors.RedAccent, 11, 6, 0.18)

CreateLabel(ControlPanel, "01 / PACKET POWER", UDim2.new(0, 160, 0, 16), UDim2.new(0, 16, 0, 46), Colors.RedAccent, 10, Enum.TextXAlignment.Left)
local LblPowerCtrl = CreateButton(ControlPanel, tostring(State.PacketPower), UDim2.new(0, 185, 0, 30), UDim2.new(0, 16, 0, 66), Colors.BoxDark, Colors.TextWhite, 12, 8, 0.28)
local BtnCtrlPwrMinus = CreateButton(ControlPanel, "-", UDim2.new(0, 58, 0, 30), UDim2.new(0, 210, 0, 66), Colors.BoxDark, Colors.RedAccent, 14, 8, 0.28)
local BtnCtrlPwrPlus = CreateButton(ControlPanel, "+", UDim2.new(0, 58, 0, 30), UDim2.new(0, 276, 0, 66), Colors.BoxDark, Colors.RedAccent, 14, 8, 0.28)

local BtnMobile160 = CreateButton(ControlPanel, "MOBILE 160K", UDim2.new(0, 155, 0, 28), UDim2.new(0, 16, 0, 104), Colors.BoxDark, Colors.RedAccent, 10, 8, 0.28)
local BtnPC320 = CreateButton(ControlPanel, "PC 320K", UDim2.new(0, 155, 0, 28), UDim2.new(0, 179, 0, 104), Colors.BoxDark, Colors.RedAccent, 10, 8, 0.28)

CreateLabel(ControlPanel, "02 / CFRAME WALK", UDim2.new(0, 160, 0, 16), UDim2.new(0, 16, 0, 144), Colors.RedAccent, 10, Enum.TextXAlignment.Left)
local BtnCtrlSpd = CreateButton(ControlPanel, tostring(State.WalkSpeedVal), UDim2.new(0, 102, 0, 28), UDim2.new(0, 16, 0, 164), Colors.BoxDark, Colors.TextWhite, 11, 8, 0.28)
local BtnCtrlDly = CreateButton(ControlPanel, tostring(State.WalkDelay), UDim2.new(0, 102, 0, 28), UDim2.new(0, 126, 0, 164), Colors.BoxDark, Colors.TextWhite, 11, 8, 0.28)
local BtnCtrlKey = CreateButton(ControlPanel, "KEY: V", UDim2.new(0, 98, 0, 28), UDim2.new(0, 236, 0, 164), Colors.BoxDark, Colors.RedAccent, 10, 8, 0.28)

local BtnCtrlWalkToggle = CreateButton(ControlPanel, "WALK: OFF", UDim2.new(0, 155, 0, 28), UDim2.new(0, 16, 0, 200), Colors.BoxDark, Colors.RedAccent, 10, 8, 0.28)
local BtnCtrlMode = CreateButton(ControlPanel, "CONTROL", UDim2.new(0, 155, 0, 28), UDim2.new(0, 179, 0, 200), Colors.BoxDark, Colors.RedAccent, 10, 8, 0.28)

CreateLabel(ControlPanel, "03 / DISPLAY + STEAL", UDim2.new(0, 160, 0, 16), UDim2.new(0, 16, 0, 240), Colors.RedAccent, 10, Enum.TextXAlignment.Left)
local BtnCtrlSteal = CreateButton(ControlPanel, "STEAL: OFF", UDim2.new(0, 102, 0, 28), UDim2.new(0, 16, 0, 260), Colors.BoxDark, Colors.RedAccent, 10, 8, 0.28)
local BtnCtrlView = CreateButton(ControlPanel, "VIEW: TALL", UDim2.new(0, 102, 0, 28), UDim2.new(0, 126, 0, 260), Colors.BoxDark, Colors.RedAccent, 10, 8, 0.28)
local BtnCtrlLock = CreateButton(ControlPanel, "LOCK: OFF", UDim2.new(0, 98, 0, 28), UDim2.new(0, 236, 0, 260), Colors.BoxDark, Colors.RedAccent, 10, 8, 0.28)

CreateLabel(ControlPanel, "04 / UI SIZE", UDim2.new(0, 160, 0, 16), UDim2.new(0, 16, 0, 300), Colors.RedAccent, 10, Enum.TextXAlignment.Left)
CreateLabel(ControlPanel, "size", UDim2.new(0, 40, 0, 26), UDim2.new(0, 16, 0, 320), Colors.TextWhite, 11, Enum.TextXAlignment.Left)
local LblSizeVal = CreateLabel(ControlPanel, "90%", UDim2.new(0, 50, 0, 26), UDim2.new(0, 65, 0, 320), Colors.RedAccent, 11, Enum.TextXAlignment.Center)
local BtnSizeMinus = CreateButton(ControlPanel, "-", UDim2.new(0, 90, 0, 26), UDim2.new(0, 145, 0, 320), Colors.BoxDark, Colors.RedAccent, 14, 8, 0.28)
local BtnSizePlus = CreateButton(ControlPanel, "+", UDim2.new(0, 90, 0, 26), UDim2.new(0, 244, 0, 320), Colors.BoxDark, Colors.RedAccent, 14, 8, 0.28)

CreateLabel(ControlPanel, CONFIG.Footer, UDim2.new(1, -32, 0, 14), UDim2.new(0, 16, 0, 356), Colors.TextGray, 8, Enum.TextXAlignment.Left)
local BtnCtrlAntiLag = CreateButton(ControlPanel, "ANTI LAG", UDim2.new(0, 102, 0, 24), UDim2.new(0, 16, 0, 374), Colors.BoxDark, Colors.TextWhite, 10, 6, 0.28)
local BtnCtrlESP = CreateButton(ControlPanel, "ESP", UDim2.new(0, 102, 0, 24), UDim2.new(0, 126, 0, 374), Colors.BoxDark, Colors.TextWhite, 10, 6, 0.28)
local BtnCtrlFOV = CreateButton(ControlPanel, "FOV", UDim2.new(0, 98, 0, 24), UDim2.new(0, 236, 0, 374), Colors.BoxDark, Colors.TextWhite, 10, 6, 0.28)

local BtnPCPanel = CreateButton(ControlPanel, "PC PANEL", UDim2.new(0, 82, 0, 22), UDim2.new(0, 16, 0, 402), Colors.BoxDark, Colors.RedAccent, 9, 6, 0.28)
local BtnMiniOpenSmall = CreateButton(ControlPanel, "MINI", UDim2.new(0, 34, 0, 22), UDim2.new(0, 102, 0, 402), Colors.RedDark, Colors.TextWhite, 8, 6, 0.1)

local MiniPanel = CreatePanel("MiniPanel", UDim2.new(0, 168, 0, 200), UDim2.new(0.03, 0, 0.36, 0), true, function() return State.Locked end, 0.12, 0.58)
local MiniScale = Instance.new("UIScale", MiniPanel)

local Row1 = CreateButton(MiniPanel, "", UDim2.new(1, -16, 0, 28), UDim2.new(0, 8, 0, 10), Colors.BoxDark, Colors.TextWhite, 10, 6, 0.32)
CreateLabel(Row1, "POWER [M]", UDim2.new(0, 65, 1, 0), UDim2.new(0, 6, 0, 0), Colors.TextWhite, 9, Enum.TextXAlignment.Left)
CreateLabel(Row1, "M", UDim2.new(0, 18, 1, 0), UDim2.new(0, 74, 0, 0), Colors.RedAccent, 9, Enum.TextXAlignment.Center)
local LblMiniPower = CreateLabel(Row1, tostring(State.PacketPower), UDim2.new(0, 52, 1, 0), UDim2.new(1, -56, 0, 0), Colors.RedAccent, 9, Enum.TextXAlignment.Right)

local Row2 = CreateButton(MiniPanel, "", UDim2.new(1, -16, 0, 28), UDim2.new(0, 8, 0, 44), Colors.BoxDark, Colors.TextWhite, 10, 6, 0.32)
CreateLabel(Row2, "CFRAME [F]", UDim2.new(0, 65, 1, 0), UDim2.new(0, 6, 0, 0), Colors.TextWhite, 9, Enum.TextXAlignment.Left)
CreateLabel(Row2, "F", UDim2.new(0, 14, 1, 0), UDim2.new(0, 76, 0, 0), Colors.RedAccent, 9, Enum.TextXAlignment.Center)
local LblMiniSpd = CreateLabel(Row2, tostring(State.WalkSpeedVal), UDim2.new(0, 18, 1, 0), UDim2.new(0, 96, 0, 0), Colors.RedAccent, 9, Enum.TextXAlignment.Center)
local LblMiniDly = CreateLabel(Row2, tostring(State.WalkDelay), UDim2.new(0, 24, 1, 0), UDim2.new(1, -28, 0, 0), Colors.RedAccent, 9, Enum.TextXAlignment.Right)

local Row3 = CreateButton(MiniPanel, "", UDim2.new(1, -16, 0, 28), UDim2.new(0, 8, 0, 78), Colors.BoxDark, Colors.TextWhite, 10, 6, 0.32)
CreateLabel(Row3, "SETTING [T]", UDim2.new(0, 65, 1, 0), UDim2.new(0, 6, 0, 0), Colors.TextWhite, 9, Enum.TextXAlignment.Left)
CreateLabel(Row3, "T", UDim2.new(0, 14, 1, 0), UDim2.new(0, 74, 0, 0), Colors.RedAccent, 9, Enum.TextXAlignment.Center)
CreateLabel(Row3, "STUDS / DELAY", UDim2.new(0, 62, 1, 0), UDim2.new(1, -64, 0, 0), Colors.TextWhite, 7, Enum.TextXAlignment.Right)

local BtnMiniAntiLag = CreateButton(MiniPanel, "ANTI LAG", UDim2.new(0, 72, 0, 28), UDim2.new(0, 8, 0, 112), Colors.BoxDark, Colors.TextWhite, 9, 6, 0.32)
local BtnMiniESP = CreateButton(MiniPanel, "ESP", UDim2.new(0, 72, 0, 28), UDim2.new(0, 88, 0, 112), Colors.BoxDark, Colors.TextWhite, 9, 6, 0.32)

local BtnMiniFOV = CreateButton(MiniPanel, "FOV", UDim2.new(0, 72, 0, 28), UDim2.new(0, 8, 0, 146), Colors.BoxDark, Colors.TextWhite, 9, 6, 0.32)
local BtnMiniFOVVal = CreateButton(MiniPanel, tostring(State.FOV), UDim2.new(0, 72, 0, 28), UDim2.new(0, 88, 0, 146), Colors.BoxDark, Colors.RedAccent, 10, 6, 0.32)

local BottomBar = CreatePanel("BottomBar", UDim2.new(0, 230, 0, 34), UDim2.new(0.5, -115, 0.72, 0), true, function() return State.Locked end, 0.14, 0.58)
local LblBarStatus = CreateLabel(BottomBar, "OFF", UDim2.new(0, 90, 0, 14), UDim2.new(0, 14, 0, 3), Colors.RedBright, 8, Enum.TextXAlignment.Left)

local BarTrack = Instance.new("Frame", BottomBar)
BarTrack.Size = UDim2.new(1, -65, 0, 6)
BarTrack.Position = UDim2.new(0, 14, 0, 20)
BarTrack.BackgroundColor3 = Color3.fromRGB(58, 12, 14)
BarTrack.BorderSizePixel = 0
BarTrack.ZIndex = 5
Instance.new("UICorner", BarTrack).CornerRadius = UDim.new(1, 0)

local BarFill = Instance.new("Frame", BarTrack)
BarFill.Size = UDim2.new(0, 0, 1, 0)
BarFill.BackgroundColor3 = Colors.RedBright
BarFill.BorderSizePixel = 0
BarFill.ZIndex = 6
Instance.new("UICorner", BarFill).CornerRadius = UDim.new(1, 0)

local BarGrad = Instance.new("UIGradient", BarFill)
BarGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(165, 16, 22)),
	ColorSequenceKeypoint.new(0.55, Color3.fromRGB(225, 32, 38)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 72, 72))
})

local LblBarPercent = CreateLabel(BottomBar, "0%", UDim2.new(0, 38, 1, 0), UDim2.new(1, -44, 0, 0), Colors.RedBright, 10, Enum.TextXAlignment.Right)

local ZERO_VEC = Vector3.zero
local HIT_DELAY = 0.05
local lagging = false
local lagThread = nil
local walkThread = nil
local listeningForKey = false
local isLoading = false
local saveQueued = false

local Steal = {
	Author = "by shabh",
	Discord = "https://discord.gg/jvGy8Q5zzt",
	AutoStealEnabled = false,
	StealRadius = 55,
	StealDuration = 0.2,
	Mode = "half",
	HalfFireRange = 10,
	HalfHoldMin = 1.3,
	HalfHoldMax = 2.6,
	HalfEntryDelay = 0.1,
	Data = {}
}

local isStealing = false
local stealStartTime = nil
local autoConn = nil

local function isMyPlotByName(plotName)
	local plots = workspace:FindFirstChild("Plots")
	if not plots then return false end
	local plot = plots:FindFirstChild(plotName)
	if not plot then return false end
	local sign = plot:FindFirstChild("PlotSign")
	if sign then
		local yourBase = sign:FindFirstChild("YourBase")
		if yourBase and yourBase:IsA("BillboardGui") then
			return yourBase.Enabled == true
		end
	end
	return false
end

local function findNearestPrompt()
	local char = LocalPlayer.Character
	if not char then return nil end
	local root = char:FindFirstChild("HumanoidRootPart")
		or char:FindFirstChild("UpperTorso")
		or char:FindFirstChild("Torso")
	if not root then return nil end

	local plots = workspace:FindFirstChild("Plots")
	if not plots then return nil end

	local nearest, dist = nil, math.huge
	for _, plot in ipairs(plots:GetChildren()) do
		if plot:IsA("Model") and not isMyPlotByName(plot.Name) then
			local pods = plot:FindFirstChild("AnimalPodiums")
			if pods then
				for _, pod in ipairs(pods:GetChildren()) do
					local base = pod:FindFirstChild("Base")
					local spawn = base and base:FindFirstChild("Spawn")
					if spawn then
						local d = (spawn.Position - root.Position).Magnitude
						if d <= Steal.StealRadius and d < dist then
							local found = nil
							local att = spawn:FindFirstChild("PromptAttachment")
							if att then
								for _, pr in ipairs(att:GetChildren()) do
									if pr:IsA("ProximityPrompt") and pr.ActionText and pr.ActionText:find("Steal") then
										found = pr
									end
								end
							end
							if not found then
								for _, pr in ipairs(spawn:GetDescendants()) do
									if pr:IsA("ProximityPrompt") and pr.ActionText and pr.ActionText:find("Steal") then
										found = pr
									end
								end
							end
							if found then
								nearest, dist = found, d
							end
						end
					end
				end
			end
		end
	end
	return nearest
end

local function promptDist(prompt)
	local char = LocalPlayer.Character
	if not char then return math.huge end
	local root = char:FindFirstChild("HumanoidRootPart")
		or char:FindFirstChild("UpperTorso")
		or char:FindFirstChild("Torso")
	if not root then return math.huge end

	local part = prompt.Parent
	if part and part:IsA("Attachment") then part = part.Parent end
	if part and part:IsA("BasePart") then
		return (part.Position - root.Position).Magnitude
	end
	local ok, worldPos = pcall(function()
		return prompt.Parent and prompt.Parent.WorldPosition
	end)
	if ok and worldPos then
		return (worldPos - root.Position).Magnitude
	end
	return math.huge
end

local function executeSteal(prompt)
	if isStealing then return end

	if not Steal.Data[prompt] then
		Steal.Data[prompt] = {hold = {}, trigger = {}, ready = true}
		if getconnections then
			for _, c in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
				if c.Function then table.insert(Steal.Data[prompt].hold, c.Function) end
			end
			for _, c in ipairs(getconnections(prompt.Triggered)) do
				if c.Function then table.insert(Steal.Data[prompt].trigger, c.Function) end
			end
		end
	end

	local data = Steal.Data[prompt]
	if not data.ready then return end
	data.ready = false
	isStealing = true
	stealStartTime = tick()

	if Steal.Mode == "half" then
		task.spawn(function()
			for _, fn in ipairs(data.hold) do task.spawn(fn) end
			task.wait(Steal.HalfHoldMin)

			local inRange = promptDist(prompt) <= Steal.HalfFireRange
			while true do
				local elapsed = tick() - stealStartTime
				if elapsed > Steal.HalfHoldMax or not prompt.Parent then break end
				if promptDist(prompt) <= Steal.HalfFireRange then
					if not inRange then task.wait(Steal.HalfEntryDelay) end
					for _, fn in ipairs(data.trigger) do task.spawn(fn) end
					break
				end
				task.wait()
			end

			task.wait(0.05)
			data.ready = true
			isStealing = false
			stealStartTime = nil
		end)
	else
		task.spawn(function()
			for _, fn in ipairs(data.hold) do task.spawn(fn) end
			local elapsed = 0
			while elapsed < Steal.StealDuration do
				elapsed = elapsed + task.wait()
			end
			for _, fn in ipairs(data.trigger) do task.spawn(fn) end
			task.wait(0.05)
			data.ready = true
			isStealing = false
			stealStartTime = nil
		end)
	end
end

local function startAutoSteal()
	if autoConn then return end
	autoConn = RunService.Heartbeat:Connect(function()
		if not Steal.AutoStealEnabled or isStealing then return end
		local prompt = findNearestPrompt()
		if prompt then executeSteal(prompt) end
	end)
end

local function stopAutoSteal()
	if autoConn then
		autoConn:Disconnect()
		autoConn = nil
	end
	isStealing = false
	stealStartTime = nil
end

local PacketEvent
do
	local ok, net = pcall(function()
		local pkgs = ReplicatedStorage:WaitForChild("Packages", 5)
		return pkgs and pkgs:WaitForChild("Net", 5)
	end)
	if ok and net then
		local kids = net:GetChildren()
		PacketEvent = kids[806]
	end
end

local function writeConfigNow()
	saveQueued = false
	local data = {
		Author = CONFIG.ByShabh,
		Discord = "https://discord.gg/jvGy8Q5zzt",
		Power = State.PacketPower,
		Keybind = State.ToggleKeyName,
		WalkArmed = State.WalkEnabled,
		WalkStuds = State.WalkSpeedVal,
		WalkDelay = State.WalkDelay,
		AutoSteal = State.AutoSteal,
		FOV = State.FOV,
		UISize = State.UISize,
		Locked = State.Locked,
		SideLocked = State.SidePanelLocked,
		PosXScale = MainPanel.Position.X.Scale,
		PosXOffset = MainPanel.Position.X.Offset,
		PosYScale = MainPanel.Position.Y.Scale,
		PosYOffset = MainPanel.Position.Y.Offset
	}
	pcall(function() if getgenv then getgenv().ANAS_LAGGER_CFG = data end end)
	pcall(function() if writefile then writefile(CONFIG.ConfigFile, HttpService:JSONEncode(data)) end end)
end

local function saveConfig(immediate)
	if isLoading then return end
	if immediate then writeConfigNow(); return end
	if not saveQueued then
		saveQueued = true
		task.delay(0.35, writeConfigNow)
	end
end

local function syncOverheadTag()
	if overheadStatusLabel then
		local pState = lagging and ("PWR:" .. tostring(State.PacketPower)) or "PWR:IDLE"
		local sState = State.AutoSteal and "STEAL:ON" or "STEAL:OFF"
		overheadStatusLabel.Text = pState .. " | " .. sState
	end
end

local function SyncLabels()
	LblPowerMain.Text = tostring(State.PacketPower)
	LblPowerCtrl.Text = tostring(State.PacketPower)
	LblMiniPower.Text = tostring(State.PacketPower)

	BoxSpeedMain.Text = tostring(State.WalkSpeedVal)
	BtnCtrlSpd.Text = tostring(State.WalkSpeedVal)
	LblMiniSpd.Text = tostring(State.WalkSpeedVal)

	BoxDelayMain.Text = tostring(State.WalkDelay)
	BtnCtrlDly.Text = tostring(State.WalkDelay)
	LblMiniDly.Text = tostring(State.WalkDelay)

	BtnCtrlKey.Text = "KEY: " .. State.ToggleKeyName
	BtnMiniFOVVal.Text = tostring(State.FOV)
	LblSizeVal.Text = tostring(State.UISize) .. "%"
	syncOverheadTag()
end

local function applyKeybind(name)
	State.ToggleKeyName = name or "V"
	local ok, key = pcall(function() return Enum.KeyCode[State.ToggleKeyName] end)
	State.ToggleKey = (ok and key) or Enum.KeyCode.V
	SyncLabels()
	saveConfig()
end

local function computePacketCFrameStep()
	local powerScale = math.clamp(State.PacketPower / 24000, 0.25, 16)
	local studScale = math.clamp(State.WalkSpeedVal / 8, 0.25, 4)
	return powerScale * studScale
end

local function syncCFrameWalk()
	if State.WalkEnabled and lagging then
		if walkThread then return end
		walkThread = task.spawn(function()
			local char, hum, root
			while State.WalkEnabled and lagging do
				if LocalPlayer.Character ~= char then
					char = LocalPlayer.Character
					hum = char and char:FindFirstChildOfClass("Humanoid")
					root = char and char:FindFirstChild("HumanoidRootPart")
				end
				if hum and root and hum.MoveDirection.Magnitude > 0.05 then
					local md = hum.MoveDirection
					local flat = Vector3.new(md.X, 0, md.Z)
					if flat.Magnitude > 0.01 then
						local stepDist = computePacketCFrameStep()
						root.AssemblyLinearVelocity = ZERO_VEC
						root.AssemblyAngularVelocity = ZERO_VEC
						root.CFrame = root.CFrame + (flat.Unit * stepDist)
					end
				end
				task.wait(math.clamp(tonumber(State.WalkDelay) or 0.1, 0.02, 2))
			end
			walkThread = nil
		end)
	elseif walkThread then
		pcall(task.cancel, walkThread)
		walkThread = nil
	end
end

local function paintPacketState()
	BtnStartV.Text = lagging and "STOP V" or "START V"
	BtnStartV.BackgroundColor3 = lagging and Colors.RedAccent or Color3.fromRGB(248, 248, 250)
	BtnStartV.TextColor3 = lagging and Colors.TextWhite or Color3.fromRGB(15, 15, 18)
	BtnCtrlWalkToggle.Text = State.WalkEnabled and "WALK: ON" or "WALK: OFF"
	BtnCtrlWalkToggle.TextColor3 = State.WalkEnabled and Colors.GreenOn or Colors.RedAccent
	BtnWalkMain.BackgroundColor3 = (lagging or State.WalkEnabled) and Color3.fromRGB(35, 180, 80) or Colors.RedAccent
	syncOverheadTag()
end

local function stopLagging()
	if not lagging then syncCFrameWalk(); paintPacketState(); return end
	lagging = false
	if lagThread then pcall(task.cancel, lagThread); lagThread = nil end
	syncCFrameWalk()
	paintPacketState()
end

local function startLagging()
	if lagging then return end
	lagging = true
	paintPacketState()
	syncCFrameWalk()

	lagThread = task.spawn(function()
		local curPower = State.PacketPower
		local payload = table.create(curPower, function() end)
		while lagging do
			if State.PacketPower ~= curPower then
				curPower = State.PacketPower
				payload = table.create(curPower, function() end)
				syncCFrameWalk()
			end
			if PacketEvent then
				pcall(function() PacketEvent:FireServer(payload) end)
			end
			task.wait(HIT_DELAY)
		end
		lagThread = nil
	end)
end

local function UpdatePower(val)
	State.PacketPower = math.clamp(math.floor(tonumber(val) or State.PacketPower), 1000, 1000000)
	SyncLabels()
	if lagging and State.WalkEnabled then
		syncCFrameWalk()
	end
	saveConfig()
end

local function SetSideLock(v)
	State.SidePanelLocked = v
	BtnLockSideSmall.Text = State.SidePanelLocked and "🔒" or "🔓"
	BtnLockSideSmall.TextColor3 = State.SidePanelLocked and Colors.GreenOn or Colors.RedAccent
	saveConfig()
end

local function SetLocked(v)
	State.Locked = v
	BtnCtrlLock.Text = State.Locked and "LOCK: ON" or "LOCK: OFF"
	BtnCtrlLock.TextColor3 = State.Locked and Colors.GreenOn or Colors.RedAccent
	BtnLockTop.Text = State.Locked and "🔒" or "🔓"
	saveConfig()
end

local function SetFOV(val)
	State.FOV = val
	local cam = workspace.CurrentCamera
	if cam then cam.FieldOfView = State.FOV end
	SyncLabels()
	saveConfig()
end

local function ToggleAntiLag()
	State.AntiLag = not State.AntiLag
	local col = State.AntiLag and Colors.GreenOn or Colors.TextWhite
	BtnCtrlAntiLag.TextColor3 = col
	BtnMiniAntiLag.TextColor3 = col
	pcall(function()
		Lighting.GlobalShadows = not State.AntiLag
		for _, v in ipairs(workspace:GetDescendants()) do
			if v:IsA("BasePart") then
				v.Material = State.AntiLag and Enum.Material.SmoothPlastic or v.Material
			end
		end
	end)
end

local espFolder = Instance.new("Folder", ScreenGui)
espFolder.Name = "AnasESP"

local function RefreshESP()
	espFolder:ClearAllChildren()
	if not State.ESP then return end
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
			local hl = Instance.new("Highlight")
			hl.Adornee = plr.Character
			hl.FillColor = Colors.RedAccent
			hl.OutlineColor = Colors.TextWhite
			hl.FillTransparency = 0.65
			hl.Parent = espFolder
		end
	end
end

local function ToggleESP()
	State.ESP = not State.ESP
	local col = State.ESP and Colors.GreenOn or Colors.TextWhite
	BtnCtrlESP.TextColor3 = col
	BtnMiniESP.TextColor3 = col
	RefreshESP()
end

local function SetAutoSteal(enabled)
	State.AutoSteal = enabled and true or false
	Steal.AutoStealEnabled = State.AutoSteal
	if State.AutoSteal then
		pcall(startAutoSteal)
	else
		stopAutoSteal()
	end
	BtnAutoStealMain.Text = State.AutoSteal and "AUTO STEAL: ON" or "AUTO STEAL: OFF"
	BtnAutoStealMain.BackgroundColor3 = State.AutoSteal and Colors.RedAccent or Colors.RedDark
	BtnAutoStealMain.TextColor3 = State.AutoSteal and Colors.TextWhite or Colors.RedAccent
	BtnCtrlSteal.Text = State.AutoSteal and "STEAL: ON" or "STEAL: OFF"
	BtnCtrlSteal.TextColor3 = State.AutoSteal and Colors.GreenOn or Colors.RedAccent
	LblBarStatus.Text = State.AutoSteal and "ON" or "OFF"
	syncOverheadTag()
	saveConfig()
end

BtnPowerMinus.MouseButton1Click:Connect(function() UpdatePower(State.PacketPower - 20000) end)
BtnPowerPlus.MouseButton1Click:Connect(function() UpdatePower(State.PacketPower + 20000) end)
BtnCtrlPwrMinus.MouseButton1Click:Connect(function() UpdatePower(State.PacketPower - 20000) end)
BtnCtrlPwrPlus.MouseButton1Click:Connect(function() UpdatePower(State.PacketPower + 20000) end)
BtnMobile160.MouseButton1Click:Connect(function() UpdatePower(160000) end)
BtnPC320.MouseButton1Click:Connect(function() UpdatePower(320000) end)

local function CycleSpeed()
	State.WalkSpeedVal = (State.WalkSpeedVal >= 24) and 4 or (State.WalkSpeedVal + 4)
	SyncLabels()
	saveConfig()
end

local function CycleDelay()
	State.WalkDelay = (State.WalkDelay >= 0.5) and 0.05 or math.floor((State.WalkDelay + 0.05) * 100) / 100
	SyncLabels()
	saveConfig()
end

BoxSpeedMain.MouseButton1Click:Connect(CycleSpeed)
BtnCtrlSpd.MouseButton1Click:Connect(CycleSpeed)
BoxDelayMain.MouseButton1Click:Connect(CycleDelay)
BtnCtrlDly.MouseButton1Click:Connect(CycleDelay)

BtnWalkMain.MouseButton1Click:Connect(function()
	State.WalkEnabled = not State.WalkEnabled
	syncCFrameWalk()
	paintPacketState()
	saveConfig()
end)

BtnCtrlWalkToggle.MouseButton1Click:Connect(function()
	State.WalkEnabled = not State.WalkEnabled
	syncCFrameWalk()
	paintPacketState()
	saveConfig()
end)

BtnStartV.MouseButton1Click:Connect(function()
	if lagging then stopLagging() else startLagging() end
end)

BtnCtrlKey.MouseButton1Click:Connect(function()
	listeningForKey = true
	BtnCtrlKey.Text = "KEY: ..."
end)

BtnAutoStealMain.MouseButton1Click:Connect(function() SetAutoSteal(not State.AutoSteal) end)
BtnCtrlSteal.MouseButton1Click:Connect(function() SetAutoSteal(not State.AutoSteal) end)

BtnLockSideSmall.MouseButton1Click:Connect(function() SetSideLock(not State.SidePanelLocked) end)
BtnCtrlLock.MouseButton1Click:Connect(function() SetLocked(not State.Locked) end)
BtnLockTop.MouseButton1Click:Connect(function() SetLocked(not State.Locked) end)

BtnCtrlMode.MouseButton1Click:Connect(function()
	State.ControlMode = not State.ControlMode
	BtnCtrlMode.TextColor3 = State.ControlMode and Colors.GreenOn or Colors.RedAccent
end)

local isMinimized = false
local function ToggleTallView()
	isMinimized = not isMinimized
	MainPanel.Size = isMinimized and UDim2.new(0, 326, 0, 130) or UDim2.new(0, 326, 0, 315)
	BtnStartV.Position = isMinimized and UDim2.new(0, 14, 0, 74) or UDim2.new(0, 14, 0, 212)
	for _, obj in ipairs({BtnAutoStealMain, PowerBox, BoxSpeedMain, BoxDelayMain, BtnWalkMain}) do
		obj.Visible = not isMinimized
	end
	BtnCtrlView.Text = isMinimized and "VIEW: COMPACT" or "VIEW: TALL"
end
BtnMin.MouseButton1Click:Connect(ToggleTallView)
BtnCtrlView.MouseButton1Click:Connect(ToggleTallView)

BtnGear.MouseButton1Click:Connect(function() ControlPanel.Visible = not ControlPanel.Visible end)
BtnCloseControl.MouseButton1Click:Connect(function() ControlPanel.Visible = false end)
BtnPCPanel.MouseButton1Click:Connect(function() MiniPanel.Visible = not MiniPanel.Visible end)
BtnMiniOpenSmall.MouseButton1Click:Connect(function() MiniPanel.Visible = not MiniPanel.Visible end)

BtnCtrlAntiLag.MouseButton1Click:Connect(ToggleAntiLag)
BtnMiniAntiLag.MouseButton1Click:Connect(ToggleAntiLag)
BtnCtrlESP.MouseButton1Click:Connect(ToggleESP)
BtnMiniESP.MouseButton1Click:Connect(ToggleESP)

local function CycleFOV()
	local nextFov = (State.FOV == 90) and 110 or ((State.FOV == 110) and 75 or 90)
	SetFOV(nextFov)
end
BtnCtrlFOV.MouseButton1Click:Connect(CycleFOV)
BtnMiniFOV.MouseButton1Click:Connect(CycleFOV)
BtnMiniFOVVal.MouseButton1Click:Connect(CycleFOV)

local function UpdateUISize(delta)
	State.UISize = math.clamp(State.UISize + delta, 60, 130)
	local s = State.UISize / 90
	MainScale.Scale, ControlScale.Scale, MiniScale.Scale = s, s, s
	SyncLabels()
	saveConfig()
end
BtnSizeMinus.MouseButton1Click:Connect(function() UpdateUISize(-5) end)
BtnSizePlus.MouseButton1Click:Connect(function() UpdateUISize(5) end)

do
	local cfg
	pcall(function()
		if readfile and isfile and isfile(CONFIG.ConfigFile) then
			cfg = HttpService:JSONDecode(readfile(CONFIG.ConfigFile))
		end
	end)
	if type(cfg) ~= "table" and getgenv and type(getgenv().ANAS_LAGGER_CFG) == "table" then
		cfg = getgenv().ANAS_LAGGER_CFG
	end
	if type(cfg) == "table" then
		isLoading = true
		if tonumber(cfg.Power) then State.PacketPower = math.clamp(math.floor(cfg.Power), 1000, 1000000) end
		if type(cfg.Keybind) == "string" and cfg.Keybind ~= "" then applyKeybind(cfg.Keybind) end
		if tonumber(cfg.WalkStuds) then State.WalkSpeedVal = tonumber(cfg.WalkStuds) end
		if tonumber(cfg.WalkDelay) then State.WalkDelay = tonumber(cfg.WalkDelay) end
		if type(cfg.WalkArmed) == "boolean" then State.WalkEnabled = cfg.WalkArmed end
		if type(cfg.AutoSteal) == "boolean" then State.AutoSteal = cfg.AutoSteal end
		if tonumber(cfg.FOV) then SetFOV(tonumber(cfg.FOV)) end
		if tonumber(cfg.UISize) then
			State.UISize = math.clamp(tonumber(cfg.UISize), 60, 130)
			local s = State.UISize / 90
			MainScale.Scale, ControlScale.Scale, MiniScale.Scale = s, s, s
		end
		if type(cfg.Locked) == "boolean" then SetLocked(cfg.Locked) end
		if type(cfg.SideLocked) == "boolean" then SetSideLock(cfg.SideLocked) end
		if tonumber(cfg.PosXScale) and tonumber(cfg.PosXOffset) and tonumber(cfg.PosYScale) and tonumber(cfg.PosYOffset) then
			MainPanel.Position = UDim2.new(cfg.PosXScale, cfg.PosXOffset, cfg.PosYScale, cfg.PosYOffset)
		end
		isLoading = false
	end
end

SyncLabels()
paintPacketState()
SetAutoSteal(State.AutoSteal)

UserInputService.InputBegan:Connect(function(input, gpe)
	local t = input.UserInputType
	local isKeyOrPad = (t == Enum.UserInputType.Keyboard) or tostring(t):find("Gamepad")
	if listeningForKey then
		if isKeyOrPad and input.KeyCode ~= Enum.KeyCode.Unknown then
			listeningForKey = false
			applyKeybind(input.KeyCode.Name)
		end
		return
	end
	if gpe then return end
	if isKeyOrPad and input.KeyCode == State.ToggleKey then
		if lagging then stopLagging() else startLagging() end
	elseif input.KeyCode == Enum.KeyCode.T then
		ControlPanel.Visible = not ControlPanel.Visible
	elseif input.KeyCode == Enum.KeyCode.M then
		UpdatePower(State.PacketPower == 160000 and 320000 or 160000)
	elseif input.KeyCode == Enum.KeyCode.F then
		CycleSpeed()
	end
end)

RunService.RenderStepped:Connect(function()
	local progress = 0
	if isStealing and stealStartTime then
		progress = math.clamp((tick() - stealStartTime) / Steal.StealDuration, 0, 1)
		LblBarStatus.Text = "STEAL"
	else
		LblBarStatus.Text = State.AutoSteal and "ON" or "OFF"
	end
	State.Progress = progress * 100
	BarFill.Size = UDim2.new(progress, 0, 1, 0)
	LblBarPercent.Text = tostring(math.floor(progress * 100 + 0.5)) .. "%"
end)

Players.PlayerAdded:Connect(function() if State.ESP then RefreshESP() end end)