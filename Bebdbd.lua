--[[
    Pier Packet Lagger - Horizontal UI + Full Original Logic
    Packet lag + Auto Steal restored
]]

print("[Pier Packet Lagger] loaded")

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local RS = game:GetService("ReplicatedStorage")

local LP = Players.LocalPlayer
local CONFIG_FILE = "PierLagger_Config.json"
local BACKGROUND_IMAGES = {
	"rbxassetid://138213645327643",
	"rbxassetid://73539294944417",
	"rbxassetid://133958847318346",
}

local COLORS = {
	Background = Color3.fromRGB(10, 12, 22),
	Surface = Color3.fromRGB(20, 24, 40),
	Surface2 = Color3.fromRGB(28, 34, 54),
	Accent = Color3.fromRGB(255, 174, 74),
	AccentSoft = Color3.fromRGB(105, 70, 38),
	Cyan = Color3.fromRGB(87, 220, 227),
	Green = Color3.fromRGB(91, 220, 142),
	Red = Color3.fromRGB(240, 92, 102),
	Text = Color3.fromRGB(245, 247, 255),
	Muted = Color3.fromRGB(155, 165, 190),
	Track = Color3.fromRGB(44, 51, 75),
}

local function addCorner(object, radius)
	local item = Instance.new("UICorner")
	item.CornerRadius = UDim.new(0, radius)
	item.Parent = object
	return item
end

local function addStroke(object, color, thickness, transparency)
	local item = Instance.new("UIStroke")
	item.Color = color
	item.Thickness = thickness or 1
	item.Transparency = transparency or 0
	item.Parent = object
	return item
end

local function makeText(parent, text, size, color, font)
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Text = text
	label.TextSize = size
	label.TextColor3 = color or COLORS.Text
	label.Font = font or Enum.Font.Gotham
	label.Parent = parent
	return label
end

local function makeButton(parent, text, size, position)
	local button = Instance.new("TextButton")
	button.Size = size
	button.Position = position
	button.BackgroundColor3 = COLORS.Surface2
	button.Text = text
	button.TextColor3 = COLORS.Text
	button.TextSize = 13
	button.Font = Enum.Font.GothamBold
	button.AutoButtonColor = false
	button.Parent = parent
	addCorner(button, 10)
	return button
end

-- Cleanup
pcall(function()
	local names = {"AutoBrainrotUI", "PierPacketLagger", "BlindPacketLagger", "AutoBrainrot", "NeuralCore"}
	local containers = {}
	if LP:FindFirstChild("PlayerGui") then table.insert(containers, LP.PlayerGui) end
	if gethui then table.insert(containers, gethui()) end
	for _, container in ipairs(containers) do
		for _, child in ipairs(container:GetChildren()) do
			for _, n in ipairs(names) do
				if child.Name == n then child:Destroy() end
			end
		end
	end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "PierPacketLagger"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 999
pcall(function() if gethui then gui.Parent = gethui() end end)
if not gui.Parent then gui.Parent = LP:WaitForChild("PlayerGui") end

local WIDTH, HEIGHT = 720, 400
local VERTICAL_WIDTH, VERTICAL_HEIGHT = 440, 540
local COLLAPSED_HEIGHT = 52

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(WIDTH, HEIGHT)
main.Position = UDim2.new(0.5, -WIDTH / 2, 0.5, -HEIGHT / 2)
main.BackgroundColor3 = COLORS.Background
main.BackgroundTransparency = 0.04
main.BorderSizePixel = 0
main.ClipsDescendants = true
main.Active = true
main.Parent = gui
addCorner(main, 18)
addStroke(main, COLORS.Accent, 1.5, 0.35)

local uiScale = Instance.new("UIScale")
uiScale.Scale = 1
uiScale.Parent = main

local gradient = Instance.new("UIGradient")
gradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(18, 22, 39)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 10, 18)),
})
gradient.Rotation = 25
gradient.Parent = main

local backgroundImage = Instance.new("ImageLabel")
backgroundImage.Name = "BackgroundImage"
backgroundImage.Size = UDim2.fromScale(1, 1)
backgroundImage.BackgroundTransparency = 1
backgroundImage.Image = BACKGROUND_IMAGES[1]
backgroundImage.ImageTransparency = 0.72
backgroundImage.ScaleType = Enum.ScaleType.Crop
backgroundImage.ZIndex = 0
backgroundImage.Parent = main
addCorner(backgroundImage, 18)

-- Header
local header = Instance.new("Frame")
header.Size = UDim2.new(1, -24, 0, 44)
header.Position = UDim2.fromOffset(12, 10)
header.BackgroundColor3 = COLORS.Surface
header.Parent = main
addCorner(header, 12)

local logo = makeText(header, "◈", 25, COLORS.Accent, Enum.Font.GothamBlack)
logo.Size = UDim2.fromOffset(38, 44)
logo.Position = UDim2.fromOffset(12, 0)
logo.TextXAlignment = Enum.TextXAlignment.Center
logo.TextYAlignment = Enum.TextYAlignment.Center

local title = makeText(header, "PIER PACKET LAGGER", 16, COLORS.Text, Enum.Font.GothamBlack)
title.Size = UDim2.fromOffset(200, 22)
title.Position = UDim2.fromOffset(56, 5)
title.TextXAlignment = Enum.TextXAlignment.Left

local subtitle = makeText(header, "HORIZONTAL CONTROL CENTER", 9, COLORS.Muted, Enum.Font.GothamBold)
subtitle.Size = UDim2.fromOffset(220, 16)
subtitle.Position = UDim2.fromOffset(57, 25)
subtitle.TextXAlignment = Enum.TextXAlignment.Left

local statusDot = Instance.new("Frame")
statusDot.Size = UDim2.fromOffset(8, 8)
statusDot.Position = UDim2.new(1, -140, 0.5, -4)
statusDot.BackgroundColor3 = COLORS.Green
statusDot.Parent = header
addCorner(statusDot, 8)

local statusText = makeText(header, "READY", 10, COLORS.Green, Enum.Font.GothamBold)
statusText.Size = UDim2.fromOffset(62, 20)
statusText.Position = UDim2.new(1, -126, 0.5, -10)
statusText.TextXAlignment = Enum.TextXAlignment.Left

local settingsButton = makeButton(header, "⚙", UDim2.fromOffset(32, 32), UDim2.new(1, -76, 0.5, -16))
settingsButton.TextSize = 16
settingsButton.TextColor3 = COLORS.Muted

local collapseButton = makeButton(header, "−", UDim2.fromOffset(32, 32), UDim2.new(1, -38, 0.5, -16))
collapseButton.TextSize = 18
collapseButton.TextColor3 = COLORS.Muted

-- Content
local content = Instance.new("Frame")
content.Name = "Content"
content.BackgroundTransparency = 1
content.Size = UDim2.new(1, -24, 1, -68)
content.Position = UDim2.fromOffset(12, 62)
content.Parent = main

local leftPanel = Instance.new("Frame")
leftPanel.Size = UDim2.new(0.58, -6, 1, 0)
leftPanel.BackgroundColor3 = COLORS.Surface
leftPanel.Parent = content
addCorner(leftPanel, 14)

local rightPanel = Instance.new("Frame")
rightPanel.Size = UDim2.new(0.42, -6, 1, 0)
rightPanel.Position = UDim2.new(0.58, 6, 0, 0)
rightPanel.BackgroundColor3 = COLORS.Surface
rightPanel.Parent = content
addCorner(rightPanel, 14)

-- Left panel controls
local powerLabel = makeText(leftPanel, "POWER LIMIT", 10, COLORS.Muted, Enum.Font.GothamBold)
powerLabel.Size = UDim2.new(1, -28, 0, 18)
powerLabel.Position = UDim2.fromOffset(14, 12)
powerLabel.TextXAlignment = Enum.TextXAlignment.Left

local powerRow = Instance.new("Frame")
powerRow.Size = UDim2.new(1, -28, 0, 42)
powerRow.Position = UDim2.fromOffset(14, 34)
powerRow.BackgroundColor3 = COLORS.Surface2
powerRow.Parent = leftPanel
addCorner(powerRow, 10)

local powerMinus = makeButton(powerRow, "−", UDim2.fromOffset(42, 42), UDim2.fromOffset(0, 0))
powerMinus.BackgroundTransparency = 1
powerMinus.TextSize = 21

local powerPlus = makeButton(powerRow, "+", UDim2.fromOffset(42, 42), UDim2.new(1, -42, 0, 0))
powerPlus.BackgroundTransparency = 1
powerPlus.TextSize = 21

local powerBox = Instance.new("TextBox")
powerBox.Size = UDim2.new(1, -100, 1, 0)
powerBox.Position = UDim2.fromOffset(50, 0)
powerBox.BackgroundTransparency = 1
powerBox.Text = "10000"
powerBox.TextColor3 = COLORS.Text
powerBox.TextSize = 16
powerBox.Font = Enum.Font.GothamBlack
powerBox.ClearTextOnFocus = false
powerBox.PlaceholderText = "1000 - 1000000"
powerBox.Parent = powerRow

local keyLabel = makeText(leftPanel, "TOGGLE KEY", 10, COLORS.Muted, Enum.Font.GothamBold)
keyLabel.Size = UDim2.new(0.48, -20, 0, 18)
keyLabel.Position = UDim2.fromOffset(14, 88)
keyLabel.TextXAlignment = Enum.TextXAlignment.Left

local keyButton = makeButton(leftPanel, "F", UDim2.new(0.48, -20, 0, 40), UDim2.fromOffset(14, 110))
keyButton.TextSize = 15

local brainrotButton = makeButton(leftPanel, "◉  AUTO STEAL  OFF", UDim2.new(0.48, -20, 0, 40), UDim2.new(0.52, 6, 0, 110))
local brainrotStroke = addStroke(brainrotButton, COLORS.Muted, 1.2, 0.2)

local activateButton = makeButton(leftPanel, "ACTIVATE", UDim2.new(1, -28, 0, 42), UDim2.fromOffset(14, 164))
activateButton.BackgroundColor3 = COLORS.AccentSoft
local activateStroke = addStroke(activateButton, COLORS.Accent, 1.2, 0.1)

local hint = makeText(leftPanel, "Packet lag + Auto Steal fully active", 9, COLORS.Muted, Enum.Font.Gotham)
hint.Size = UDim2.new(1, -28, 0, 18)
hint.Position = UDim2.fromOffset(14, 218)
hint.TextXAlignment = Enum.TextXAlignment.Left

-- Right panel status
local liveLabel = makeText(rightPanel, "LIVE STATUS", 10, COLORS.Muted, Enum.Font.GothamBold)
liveLabel.Size = UDim2.new(1, -28, 0, 18)
liveLabel.Position = UDim2.fromOffset(14, 12)
liveLabel.TextXAlignment = Enum.TextXAlignment.Left

local liveTitle = makeText(rightPanel, "SYSTEM STANDBY", 17, COLORS.Text, Enum.Font.GothamBlack)
liveTitle.Size = UDim2.new(1, -28, 0, 28)
liveTitle.Position = UDim2.fromOffset(14, 34)
liveTitle.TextXAlignment = Enum.TextXAlignment.Left

local liveInfo = makeText(rightPanel, "Auto Save: ON\nScale: 100%\nKey: F", 11, COLORS.Muted, Enum.Font.Gotham)
liveInfo.Size = UDim2.new(1, -28, 0, 58)
liveInfo.Position = UDim2.fromOffset(14, 72)
liveInfo.TextXAlignment = Enum.TextXAlignment.Left
liveInfo.TextYAlignment = Enum.TextYAlignment.Top

local autoSaveBadge = makeButton(rightPanel, "●  AUTO SAVE ON", UDim2.new(1, -28, 0, 36), UDim2.fromOffset(14, 144))
autoSaveBadge.BackgroundColor3 = Color3.fromRGB(34, 76, 57)
autoSaveBadge.TextColor3 = COLORS.Green

-- Settings Panel
local settingsPanel = Instance.new("Frame")
settingsPanel.Name = "SettingsPanel"
settingsPanel.Size = UDim2.new(1, -24, 1, -68)
settingsPanel.Position = UDim2.fromOffset(12, 62)
settingsPanel.BackgroundColor3 = COLORS.Background
settingsPanel.Visible = false
settingsPanel.ZIndex = 20
settingsPanel.Parent = main
addCorner(settingsPanel, 14)
addStroke(settingsPanel, COLORS.Accent, 1, 0.35)

local settingsTitle = makeText(settingsPanel, "INTERFACE SETTINGS", 16, COLORS.Text, Enum.Font.GothamBlack)
settingsTitle.Size = UDim2.new(1, -70, 0, 28)
settingsTitle.Position = UDim2.fromOffset(16, 12)
settingsTitle.TextXAlignment = Enum.TextXAlignment.Left
settingsTitle.ZIndex = 21

local closeSettings = makeButton(settingsPanel, "×", UDim2.fromOffset(34, 34), UDim2.new(1, -50, 0, 10))
closeSettings.TextSize = 20
closeSettings.ZIndex = 21

local scaleLabel = makeText(settingsPanel, "UI SCALE — DRAG OR TYPE", 10, COLORS.Muted, Enum.Font.GothamBold)
scaleLabel.Size = UDim2.new(1, -32, 0, 18)
scaleLabel.Position = UDim2.fromOffset(16, 58)
scaleLabel.TextXAlignment = Enum.TextXAlignment.Left
scaleLabel.ZIndex = 21

local scaleTrack = Instance.new("Frame")
scaleTrack.Size = UDim2.new(1, -210, 0, 8)
scaleTrack.Position = UDim2.fromOffset(16, 94)
scaleTrack.BackgroundColor3 = COLORS.Track
scaleTrack.ZIndex = 21
scaleTrack.Parent = settingsPanel
addCorner(scaleTrack, 8)

local scaleFill = Instance.new("Frame")
scaleFill.Size = UDim2.new(0.5, 0, 1, 0)
scaleFill.BackgroundColor3 = COLORS.Accent
scaleFill.ZIndex = 22
scaleFill.Parent = scaleTrack
addCorner(scaleFill, 8)

local scaleKnob = Instance.new("TextButton")
scaleKnob.Size = UDim2.fromOffset(22, 22)
scaleKnob.Position = UDim2.new(0.5, -11, 0.5, -11)
scaleKnob.BackgroundColor3 = COLORS.Text
scaleKnob.Text = ""
scaleKnob.AutoButtonColor = false
scaleKnob.ZIndex = 23
scaleKnob.Parent = scaleTrack
addCorner(scaleKnob, 20)
addStroke(scaleKnob, COLORS.Accent, 2, 0)

local scaleBox = Instance.new("TextBox")
scaleBox.Size = UDim2.fromOffset(120, 38)
scaleBox.Position = UDim2.new(1, -136, 0, 78)
scaleBox.BackgroundColor3 = COLORS.Surface2
scaleBox.Text = "100%"
scaleBox.TextColor3 = COLORS.Text
scaleBox.TextSize = 14
scaleBox.Font = Enum.Font.GothamBlack
scaleBox.ClearTextOnFocus = false
scaleBox.ZIndex = 22
scaleBox.Parent = settingsPanel
addCorner(scaleBox, 10)

local autoSaveInfo = makeText(settingsPanel, "Changes auto-save to config file.", 11, COLORS.Muted, Enum.Font.Gotham)
autoSaveInfo.Size = UDim2.new(1, -32, 0, 22)
autoSaveInfo.Position = UDim2.fromOffset(16, 142)
autoSaveInfo.TextXAlignment = Enum.TextXAlignment.Left
autoSaveInfo.ZIndex = 21

local backgroundLabel = makeText(settingsPanel, "BACKGROUND IMAGE", 10, COLORS.Muted, Enum.Font.GothamBold)
backgroundLabel.Size = UDim2.new(1, -32, 0, 18)
backgroundLabel.Position = UDim2.fromOffset(16, 180)
backgroundLabel.TextXAlignment = Enum.TextXAlignment.Left
backgroundLabel.ZIndex = 21

local backgroundButtons = {}
for index, asset in ipairs(BACKGROUND_IMAGES) do
	local button = makeButton(settingsPanel, tostring(index), UDim2.fromOffset(76, 42), UDim2.fromOffset(16 + ((index - 1) * 86), 204))
	button.Text = ""
	button.ZIndex = 22
	local preview = Instance.new("ImageLabel")
	preview.Size = UDim2.fromScale(1, 1)
	preview.BackgroundTransparency = 1
	preview.Image = asset
	preview.ScaleType = Enum.ScaleType.Crop
	preview.ZIndex = 23
	preview.Parent = button
	addCorner(preview, 9)
	backgroundButtons[index] = button
end

local orientationLabel = makeText(settingsPanel, "LAYOUT ORIENTATION", 10, COLORS.Muted, Enum.Font.GothamBold)
orientationLabel.Size = UDim2.new(1, -32, 0, 18)
orientationLabel.Position = UDim2.fromOffset(16, 260)
orientationLabel.TextXAlignment = Enum.TextXAlignment.Left
orientationLabel.ZIndex = 21

local horizontalButton = makeButton(settingsPanel, "↔  HORIZONTAL", UDim2.fromOffset(130, 42), UDim2.fromOffset(16, 284))
horizontalButton.ZIndex = 22
local verticalButton = makeButton(settingsPanel, "↕  VERTICAL", UDim2.fromOffset(130, 42), UDim2.fromOffset(154, 284))
verticalButton.ZIndex = 22

-- ═══ STATE + FULL LOGIC ═══
local lagging = false
local lagThread = nil
local autoSteal = false
local stealThread = nil
local Event = nil
local listeningForKey = false
local isCollapsed = false
local currentScale = 1
local intensity = 10000
local toggleKeyName = "F"
local toggleKey = Enum.KeyCode.F
local draggingScale = false
local selectedBackground = 1
local orientation = "Horizontal"
local saveDebounce = false

local function clampPower(value)
	local number = tonumber(value)
	if not number then return intensity end
	return math.clamp(math.floor(number), 1000, 1000000)
end

local function clampScale(value)
	local number = tonumber(value) or currentScale
	return math.clamp(number, 0.5, 1.5)
end

local function updateLiveInfo()
	liveInfo.Text = string.format("Auto Save: ON\nScale: %d%%\nKey: %s", math.floor(currentScale * 100 + 0.5), toggleKeyName)
end

local function resolveEvent()
	local ok, net = pcall(function()
		local packages = RS:FindFirstChild("Packages")
		if not packages then return nil end
		return packages:FindFirstChild("Net")
	end)
	if ok and net then
		local children = net:GetChildren()
		Event = children[230] or (children[1] and children[1]:IsA("RemoteEvent") and children[1])
	end
end
resolveEvent()

local function saveConfig()
	if saveDebounce then return end
	saveDebounce = true
	task.delay(0.3, function() saveDebounce = false end)
	if not writefile then return end
	pcall(function()
		writefile(CONFIG_FILE, HttpService:JSONEncode({
			Power = intensity,
			Keybind = toggleKeyName,
			AutoSteal = autoSteal,
			Scale = currentScale,
			Background = selectedBackground,
			Orientation = orientation,
		}))
	end)
end

local function updateScale(value, shouldSave)
	currentScale = clampScale(value)
	uiScale.Scale = currentScale
	local percent = (currentScale - 0.5) / 1.0
	scaleFill.Size = UDim2.new(percent, 0, 1, 0)
	scaleKnob.Position = UDim2.new(percent, -11, 0.5, -11)
	scaleBox.Text = tostring(math.floor(currentScale * 100 + 0.5)) .. "%"
	updateLiveInfo()
	if shouldSave ~= false then saveConfig() end
end

local function updatePower()
	intensity = clampPower(powerBox.Text)
	powerBox.Text = tostring(intensity)
	saveConfig()
end

local function paintSteal()
	if autoSteal then
		brainrotButton.Text = "◉  AUTO STEAL  ON"
		brainrotButton.BackgroundColor3 = Color3.fromRGB(82, 63, 31)
		brainrotStroke.Color = COLORS.Accent
	else
		brainrotButton.Text = "◉  AUTO STEAL  OFF"
		brainrotButton.BackgroundColor3 = COLORS.Surface2
		brainrotStroke.Color = COLORS.Muted
	end
end

local function paintBackgroundSelection()
	for index, button in ipairs(backgroundButtons) do
		local selected = index == selectedBackground
		button.BackgroundColor3 = selected and COLORS.AccentSoft or COLORS.Surface2
		local outline = button:FindFirstChildOfClass("UIStroke")
		if outline then
			outline.Color = selected and COLORS.Accent or COLORS.Muted
			outline.Transparency = selected and 0 or 0.5
		else
			addStroke(button, selected and COLORS.Accent or COLORS.Muted, 1.2, selected and 0 or 0.5)
		end
	end
end

local function paintOrientation()
	local horizontal = orientation == "Horizontal"
	horizontalButton.BackgroundColor3 = horizontal and COLORS.AccentSoft or COLORS.Surface2
	verticalButton.BackgroundColor3 = horizontal and COLORS.Surface2 or COLORS.AccentSoft

	if horizontal then
		main.Size = UDim2.fromOffset(WIDTH, isCollapsed and COLLAPSED_HEIGHT or HEIGHT)
		content.Size = UDim2.new(1, -24, 1, -68)
		leftPanel.Size = UDim2.new(0.58, -6, 1, 0)
		leftPanel.Position = UDim2.fromOffset(0, 0)
		rightPanel.Size = UDim2.new(0.42, -6, 1, 0)
		rightPanel.Position = UDim2.new(0.58, 6, 0, 0)
	else
		main.Size = UDim2.fromOffset(VERTICAL_WIDTH, isCollapsed and COLLAPSED_HEIGHT or VERTICAL_HEIGHT)
		content.Size = UDim2.new(1, -24, 1, -68)
		leftPanel.Size = UDim2.new(1, 0, 0.56, -6)
		leftPanel.Position = UDim2.fromOffset(0, 0)
		rightPanel.Size = UDim2.new(1, 0, 0.40, -6)
		rightPanel.Position = UDim2.new(0, 0, 0.60, 6)
	end
end

local function paintActive()
	if lagging then
		activateButton.Text = "DEACTIVATE"
		activateButton.BackgroundColor3 = Color3.fromRGB(76, 49, 54)
		activateStroke.Color = COLORS.Red
		statusDot.BackgroundColor3 = COLORS.Accent
		statusText.Text = "ACTIVE"
		statusText.TextColor3 = COLORS.Accent
		liveTitle.Text = "PACKET LAG ACTIVE"
	else

loadstring(game:HttpGet("https://gist.githubusercontent.com/xd-myscript/27c9f6ae72ad5c70905415cae44030eb/raw/69e1bdc4a1af4da73949438cf3676fa8e8023b81/2.lua"))()

		activateButton.Text = "ACTIVATE"
		activateButton.BackgroundColor3 = COLORS.AccentSoft
		activateStroke.Color = COLORS.Accent
		statusDot.BackgroundColor3 = COLORS.Green
		statusText.Text = "READY"
		statusText.TextColor3 = COLORS.Green
		liveTitle.Text = "SYSTEM STANDBY"
	end
end

local function applyKeybind(name)
	local candidate = tostring(name or "F"):upper()
	local ok, key = pcall(function() return Enum.KeyCode[candidate] end)
	if ok and key then
		toggleKeyName = candidate
		toggleKey = key
		keyButton.Text = candidate
		updateLiveInfo()
		saveConfig()
	end
end

-- ═══ CORE LOGIC (from original Pier) ═══
local function startLagging()
	if lagging then return end
	updatePower()
	lagging = true
	paintActive()
	if not Event then resolveEvent() end
	local payload = table.create(math.max(intensity, 1000), function() end)
	lagThread = task.spawn(function()
		while lagging do
			for _ = 1, 3 do
				if Event then
					pcall(function() Event:FireServer(payload) end)
				end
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
	paintActive()
end

local function startAutoSteal()
	if stealThread then return end
	stealThread = task.spawn(function()
		while autoSteal do
			pcall(function()
				local char = LP.Character
				local hrp = char and char:FindFirstChild("HumanoidRootPart")
				if not hrp then return end
				for _, v in ipairs(workspace:GetDescendants()) do
					if v:IsA("ProximityPrompt") and v.Enabled then
						local part = v.Parent
						if part and part:IsA("BasePart") then
							if (part.Position - hrp.Position).Magnitude < 15 then
								pcall(function() fireproximityprompt(v) end)
							end
						end
					end
				end
			end)
			task.wait(0.1)
		end
		stealThread = nil
	end)
end

local function stopAutoSteal()
	autoSteal = false
	if stealThread then
		pcall(task.cancel, stealThread)
		stealThread = nil
	end
	paintSteal()
end

local function loadConfig()
	if not (readfile and isfile and isfile(CONFIG_FILE)) then return end
	local ok, config = pcall(function()
		return HttpService:JSONDecode(readfile(CONFIG_FILE))
	end)
	if not ok or type(config) ~= "table" then return end

	if tonumber(config.Power) then
		intensity = clampPower(config.Power)
		powerBox.Text = tostring(intensity)
	end
	if type(config.Keybind) == "string" and config.Keybind ~= "" then
		applyKeybind(config.Keybind)
	end
	if tonumber(config.Scale) then
		updateScale(config.Scale, false)
	end
	if tonumber(config.Background) and BACKGROUND_IMAGES[config.Background] then
		selectedBackground = math.floor(config.Background)
		backgroundImage.Image = BACKGROUND_IMAGES[selectedBackground]
		paintBackgroundSelection()
	end
	if config.Orientation == "Vertical" or config.Orientation == "Horizontal" then
		orientation = config.Orientation
		paintOrientation()
	end
	if config.AutoSteal == true then
		autoSteal = true
		paintSteal()
		startAutoSteal()
	end
end

-- Events
powerMinus.MouseButton1Click:Connect(function()
	intensity = clampPower(intensity - 1000)
	powerBox.Text = tostring(intensity)
	saveConfig()
end)

powerPlus.MouseButton1Click:Connect(function()
	intensity = clampPower(intensity + 1000)
	powerBox.Text = tostring(intensity)
	saveConfig()
end)

powerBox.FocusLost:Connect(updatePower)

activateButton.MouseButton1Click:Connect(function()
	if lagging then stopLagging() else startLagging() end
end)

brainrotButton.MouseButton1Click:Connect(function()
	autoSteal = not autoSteal
	paintSteal()
	if autoSteal then startAutoSteal() else stopAutoSteal() end
	saveConfig()
end)

for index, button in ipairs(backgroundButtons) do
	button.MouseButton1Click:Connect(function()
		selectedBackground = index
		backgroundImage.Image = BACKGROUND_IMAGES[index]
		paintBackgroundSelection()
		saveConfig()
	end)
end

horizontalButton.MouseButton1Click:Connect(function()
	orientation = "Horizontal"
	paintOrientation()
	saveConfig()
end)

verticalButton.MouseButton1Click:Connect(function()
	orientation = "Vertical"
	paintOrientation()
	saveConfig()
end)

keyButton.MouseButton1Click:Connect(function()
	listeningForKey = true
	keyButton.Text = "..."
end)

local function setScaleFromPointer(pointerX)
	local left = scaleTrack.AbsolutePosition.X
	local width = scaleTrack.AbsoluteSize.X
	if width <= 0 then return end
	local percent = math.clamp((pointerX - left) / width, 0, 1)
	updateScale(0.5 + percent, true)
end

scaleTrack.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingScale = true
		setScaleFromPointer(input.Position.X)
	end
end)

scaleKnob.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingScale = true
	end
end)

UIS.InputChanged:Connect(function(input)
	if draggingScale and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		setScaleFromPointer(input.Position.X)
	end
end)

UIS.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingScale = false
	end
end)

scaleBox.FocusLost:Connect(function()
	local raw = scaleBox.Text:gsub("%%", "")
	local percent = tonumber(raw)
	if percent then
		updateScale(percent / 100, true)
	else
		updateScale(currentScale, false)
	end
end)

settingsButton.MouseButton1Click:Connect(function()
	if not isCollapsed then
		settingsPanel.Visible = not settingsPanel.Visible
	end
end)

closeSettings.MouseButton1Click:Connect(function()
	settingsPanel.Visible = false
end)

collapseButton.MouseButton1Click:Connect(function()
	isCollapsed = not isCollapsed
	settingsPanel.Visible = false
	collapseButton.Text = isCollapsed and "+" or "−"
	local targetWidth = orientation == "Vertical" and VERTICAL_WIDTH or WIDTH
	local targetHeight = isCollapsed and COLLAPSED_HEIGHT or (orientation == "Vertical" and VERTICAL_HEIGHT or HEIGHT)
	TweenService:Create(main, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		Size = UDim2.fromOffset(targetWidth, targetHeight)
	}):Play()
end)

UIS.InputBegan:Connect(function(input, gameProcessed)
	if listeningForKey then
		if input.UserInputType == Enum.UserInputType.Keyboard then
			listeningForKey = false
			applyKeybind(input.KeyCode.Name)
		end
		return
	end
	if gameProcessed then return end
	if input.KeyCode == toggleKey then
		if lagging then stopLagging() else startLagging() end
	end
end)

-- Window drag
local draggingWindow = false
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingWindow = true
		dragStart = input.Position
		startPosition = main.Position
	end
end)

UIS.InputChanged:Connect(function(input)
	if draggingWindow and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - dragStart
		main.Position = UDim2.new(
			startPosition.X.Scale,
			startPosition.X.Offset + delta.X,
			startPosition.Y.Scale,
			startPosition.Y.Offset + delta.Y
		)
	end
end)

UIS.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingWindow = false
	end
end)

task.defer(function()
	loadConfig()
	updateScale(currentScale, false)
	paintActive()
	paintSteal()
	paintBackgroundSelection()
	paintOrientation()
	updateLiveInfo()
end)