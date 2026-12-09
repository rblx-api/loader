--[[
	NINE DUELS — Packet Lagger UI (V2)
	Black / Cyan / Strong Blue / White / Gray
	Compact rectangle + expandable config (+)
	Power + Keybind persist across restart / re-execute
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RS = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")

local LP = Players.LocalPlayer
local plr = LP
local CONFIG_FILE = "NineDuels_Config_V2.json"

-- Palette: black, cyan, strong blue, white, gray
local ACCENT     = Color3.fromRGB(0, 210, 255)   -- cyan
local BLUE       = Color3.fromRGB(0, 120, 255)   -- strong blue
local NAVY       = Color3.fromRGB(6, 10, 18)     -- near black
local DARK       = Color3.fromRGB(12, 18, 28)
local CTRL       = Color3.fromRGB(18, 28, 42)
local WHITE      = Color3.fromRGB(255, 255, 255)
local GRAY       = Color3.fromRGB(140, 160, 180)
local DIM        = Color3.fromRGB(90, 110, 130)
local ON_COL     = Color3.fromRGB(0, 180, 255)
local OFF_COL    = Color3.fromRGB(28, 38, 52)

local function corner(o, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r)
	c.Parent = o
	return c
end

local function stroke(o, col, th, tr)
	local s = Instance.new("UIStroke")
	s.Color = col
	s.Thickness = th or 1
	s.Transparency = tr or 0.25
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = o
	return s
end

local function label(parent, text, x, y, w, size, color, font)
	local l = Instance.new("TextLabel")
	l.BackgroundTransparency = 1
	l.Position = UDim2.fromOffset(x, y)
	l.Size = w
	l.Text = text
	l.Font = font or Enum.Font.GothamBold
	l.TextSize = size
	l.TextColor3 = color
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.ZIndex = 4
	l.Parent = parent
	return l
end

-- Cleanup old UIs
pcall(function()
	local pg = LP:FindFirstChild("PlayerGui")
	if pg then
		for _, n in ipairs({"VynxPacketLagger", "ViolettePacketLagger", "BlindPacketLagger", "NineDuels"}) do
			local old = pg:FindFirstChild(n)
			if old then old:Destroy() end
		end
	end
	if gethui then
		for _, g in ipairs(gethui():GetChildren()) do
			if g.Name == "NineDuels" or g.Name == "VynxPacketLagger" or g.Name == "ViolettePacketLagger" then
				g:Destroy()
			end
		end
	end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "NineDuels"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 999
pcall(function() if gethui then gui.Parent = gethui() end end)
if not gui.Parent then gui.Parent = LP:WaitForChild("PlayerGui") end

-- Sizes
local W = 300
local H_COMPACT = 132
local H_OPEN = 320
local UI_SCALE = 0.78
local uiLocked = false
local isOpen = false

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(W, H_COMPACT)
Main.Position = UDim2.new(0, 14, 0.5, -H_COMPACT * UI_SCALE / 2)
Main.BackgroundColor3 = NAVY
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Active = true
Main.Parent = gui
local mainScale = Instance.new("UIScale")
mainScale.Scale = UI_SCALE
mainScale.Parent = Main
local mainCorner = corner(Main, 16)
local mainStroke = stroke(Main, ACCENT, 1.6, 0.35)

-- Soft vertical gradient
local bgGrad = Instance.new("Frame")
bgGrad.Size = UDim2.new(1, 0, 1, 0)
bgGrad.BackgroundColor3 = WHITE
bgGrad.BorderSizePixel = 0
bgGrad.ZIndex = 0
bgGrad.Parent = Main
corner(bgGrad, 16)
local g = Instance.new("UIGradient")
g.Rotation = 90
g.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(8, 14, 24)),
	ColorSequenceKeypoint.new(0.55, Color3.fromRGB(10, 20, 36)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(5, 10, 18)),
})
g.Parent = bgGrad
TweenService:Create(g, TweenInfo.new(10, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {
	Rotation = 360
}):Play()

-- Animated cyan border pulse
local borderGrad = Instance.new("UIGradient")
borderGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, BLUE),
	ColorSequenceKeypoint.new(0.5, ACCENT),
	ColorSequenceKeypoint.new(1, WHITE),
})
borderGrad.Parent = mainStroke
TweenService:Create(borderGrad, TweenInfo.new(4.5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {
	Rotation = 360
}):Play()

-- ========== HEADER ==========
local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 44)
header.BackgroundTransparency = 1
header.ZIndex = 2
header.Parent = Main

local logo = Instance.new("TextLabel")
logo.BackgroundTransparency = 1
logo.Position = UDim2.fromOffset(14, 8)
logo.Size = UDim2.fromOffset(160, 28)
logo.Text = "NINE DUELS"
logo.Font = Enum.Font.GothamBlack
logo.TextSize = 18
logo.TextColor3 = ACCENT
logo.TextXAlignment = Enum.TextXAlignment.Left
logo.ZIndex = 5
logo.Parent = Main
local logoStroke = Instance.new("UIStroke")
logoStroke.Color = BLUE
logoStroke.Thickness = 1.2
logoStroke.Transparency = 0.45
logoStroke.Parent = logo
local logoGrad = Instance.new("UIGradient")
logoGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, BLUE),
	ColorSequenceKeypoint.new(0.5, ACCENT),
	ColorSequenceKeypoint.new(1, WHITE),
})
logoGrad.Parent = logo
TweenService:Create(logoGrad, TweenInfo.new(3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {
	Rotation = 360
}):Play()

-- Cyan accent line under title
local line = Instance.new("Frame")
line.Position = UDim2.fromOffset(12, 42)
line.Size = UDim2.new(1, -24, 0, 2)
line.BackgroundColor3 = ACCENT
line.BackgroundTransparency = 0.15
line.BorderSizePixel = 0
line.ZIndex = 5
line.Parent = Main
TweenService:Create(line, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
	BackgroundTransparency = 0.55
}):Play()

-- Lock button
local lockBtn = Instance.new("TextButton")
lockBtn.Name = "Lock"
lockBtn.Position = UDim2.new(1, -78, 0, 8)
lockBtn.Size = UDim2.fromOffset(28, 28)
lockBtn.BackgroundColor3 = CTRL
lockBtn.Text = ""
lockBtn.AutoButtonColor = false
lockBtn.ZIndex = 6
lockBtn.Parent = Main
corner(lockBtn, 8)
stroke(lockBtn, ACCENT, 1, 0.5)
local lockIcon = Instance.new("TextLabel")
lockIcon.BackgroundTransparency = 1
lockIcon.Size = UDim2.new(1, 0, 1, 0)
lockIcon.Text = "🔓"
lockIcon.TextSize = 14
lockIcon.ZIndex = 7
lockIcon.Parent = lockBtn

local function paintLock()
	lockIcon.Text = uiLocked and "🔒" or "🔓"
end

-- + / − toggle config
local plusBtn = Instance.new("TextButton")
plusBtn.Name = "Plus"
plusBtn.Position = UDim2.new(1, -42, 0, 8)
plusBtn.Size = UDim2.fromOffset(28, 28)
plusBtn.BackgroundColor3 = CTRL
plusBtn.Text = "+"
plusBtn.Font = Enum.Font.GothamBlack
plusBtn.TextSize = 18
plusBtn.TextColor3 = WHITE
plusBtn.AutoButtonColor = false
plusBtn.ZIndex = 6
plusBtn.Parent = Main
corner(plusBtn, 8)
stroke(plusBtn, ACCENT, 1, 0.4)

-- ========== BIG ON / OFF BUTTON ==========
local StartBtn = Instance.new("TextButton")
StartBtn.Name = "Activate"
StartBtn.Position = UDim2.fromOffset(14, 54)
StartBtn.Size = UDim2.new(1, -28, 0, 62)
StartBtn.BackgroundColor3 = ON_COL
StartBtn.BorderSizePixel = 0
StartBtn.Text = "On"
StartBtn.Font = Enum.Font.GothamBlack
StartBtn.TextSize = 26
StartBtn.TextColor3 = WHITE
StartBtn.AutoButtonColor = false
StartBtn.ZIndex = 5
StartBtn.Parent = Main
corner(StartBtn, 14)
stroke(StartBtn, WHITE, 1.2, 0.55)
local startGrad = Instance.new("UIGradient")
startGrad.Rotation = 90
startGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(180, 220, 255)),
})
startGrad.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0.15),
	NumberSequenceKeypoint.new(1, 0.45),
})
startGrad.Parent = StartBtn

-- ========== CONFIG DRAWER (opens with +) ==========
local Content = Instance.new("Frame")
Content.Name = "Config"
Content.Position = UDim2.fromOffset(0, H_COMPACT)
Content.Size = UDim2.new(1, 0, 0, H_OPEN - H_COMPACT)
Content.BackgroundTransparency = 1
Content.Visible = false
Content.ZIndex = 3
Content.Parent = Main

local function card(y, h)
	local f = Instance.new("Frame")
	f.Position = UDim2.fromOffset(12, y)
	f.Size = UDim2.new(1, -24, 0, h)
	f.BackgroundColor3 = DARK
	f.BackgroundTransparency = 0.15
	f.BorderSizePixel = 0
	f.ZIndex = 4
	f.Parent = Content
	corner(f, 12)
	stroke(f, ACCENT, 1, 0.55)
	return f
end

-- Power card (with LOW / MED / HIGH)
local powerCard = card(8, 118)
label(powerCard, "POWER", 12, 8, UDim2.fromOffset(80, 16), 11, GRAY, Enum.Font.GothamBlack)

local powerValue = Instance.new("TextLabel")
powerValue.BackgroundTransparency = 1
powerValue.Position = UDim2.new(1, -90, 0, 6)
powerValue.Size = UDim2.fromOffset(78, 18)
powerValue.Text = "40k"
powerValue.Font = Enum.Font.GothamBlack
powerValue.TextSize = 15
powerValue.TextColor3 = ACCENT
powerValue.TextXAlignment = Enum.TextXAlignment.Right
powerValue.ZIndex = 5
powerValue.Parent = powerCard

-- −  [box]  +
local powerRow = Instance.new("Frame")
powerRow.BackgroundTransparency = 1
powerRow.Position = UDim2.fromOffset(10, 30)
powerRow.Size = UDim2.new(1, -20, 0, 32)
powerRow.ZIndex = 5
powerRow.Parent = powerCard

local minusBtn = Instance.new("TextButton")
minusBtn.Size = UDim2.fromOffset(36, 32)
minusBtn.Position = UDim2.fromOffset(0, 0)
minusBtn.BackgroundColor3 = CTRL
minusBtn.Text = "−"
minusBtn.Font = Enum.Font.GothamBlack
minusBtn.TextSize = 20
minusBtn.TextColor3 = WHITE
minusBtn.AutoButtonColor = false
minusBtn.ZIndex = 6
minusBtn.Parent = powerRow
corner(minusBtn, 9)
stroke(minusBtn, ACCENT, 1, 0.5)

local plusPowerBtn = Instance.new("TextButton")
plusPowerBtn.Size = UDim2.fromOffset(36, 32)
plusPowerBtn.Position = UDim2.new(1, -36, 0, 0)
plusPowerBtn.BackgroundColor3 = CTRL
plusPowerBtn.Text = "+"
plusPowerBtn.Font = Enum.Font.GothamBlack
plusPowerBtn.TextSize = 20
plusPowerBtn.TextColor3 = WHITE
plusPowerBtn.AutoButtonColor = false
plusPowerBtn.ZIndex = 6
plusPowerBtn.Parent = powerRow
corner(plusPowerBtn, 9)
stroke(plusPowerBtn, ACCENT, 1, 0.5)

local PowerBox = Instance.new("TextBox")
PowerBox.Position = UDim2.fromOffset(42, 0)
PowerBox.Size = UDim2.new(1, -84, 1, 0)
PowerBox.BackgroundColor3 = CTRL
PowerBox.BackgroundTransparency = 0.2
PowerBox.Text = "40k"
PowerBox.Font = Enum.Font.GothamBlack
PowerBox.TextSize = 16
PowerBox.TextColor3 = WHITE
PowerBox.TextXAlignment = Enum.TextXAlignment.Center
PowerBox.ClearTextOnFocus = false
PowerBox.ZIndex = 6
PowerBox.Parent = powerRow
corner(PowerBox, 9)
stroke(PowerBox, BLUE, 1, 0.45)

-- LOW / MED / HIGH presets (same values as before)
local PRESET_POWER = { LOW = 40000, MED = 70000, HIGH = 105000 }
local presetButtons = {}
local selectedPreset = nil

local presetRow = Instance.new("Frame")
presetRow.Name = "Presets"
presetRow.BackgroundTransparency = 1
presetRow.Position = UDim2.fromOffset(10, 70)
presetRow.Size = UDim2.new(1, -20, 0, 34)
presetRow.ZIndex = 5
presetRow.Parent = powerCard
local presetList = Instance.new("UIListLayout", presetRow)
presetList.FillDirection = Enum.FillDirection.Horizontal
presetList.Padding = UDim.new(0, 6)
presetList.SortOrder = Enum.SortOrder.LayoutOrder

local function paintPresetSelection(name)
	selectedPreset = name
	for _, item in ipairs(presetButtons) do
		local active = item.Name == name
		item.BackgroundColor3 = active and ACCENT or CTRL
		item.TextColor3 = active and WHITE or GRAY
		item.BackgroundTransparency = active and 0 or 0.1
	end
end

for index, name in ipairs({ "LOW", "MED", "HIGH" }) do
	local b = Instance.new("TextButton")
	b.Name = name
	b.LayoutOrder = index
	b.Size = UDim2.new(1/3, -4, 1, 0)
	b.BackgroundColor3 = CTRL
	b.BackgroundTransparency = 0.1
	b.BorderSizePixel = 0
	b.Text = name
	b.Font = Enum.Font.GothamBlack
	b.TextSize = 12
	b.TextColor3 = GRAY
	b.AutoButtonColor = false
	b.ZIndex = 6
	b.Parent = presetRow
	corner(b, 8)
	stroke(b, ACCENT, 1, 0.55)
	table.insert(presetButtons, b)
end

-- Keybind card
local keyCard = card(134, 56)
label(keyCard, "TOGGLE KEY", 12, 8, UDim2.fromOffset(120, 16), 11, GRAY, Enum.Font.GothamBlack)

local KeyBtn = Instance.new("TextButton")
KeyBtn.Position = UDim2.new(1, -100, 0, 14)
KeyBtn.Size = UDim2.fromOffset(88, 30)
KeyBtn.BackgroundColor3 = CTRL
KeyBtn.Text = "V"
KeyBtn.Font = Enum.Font.GothamBlack
KeyBtn.TextSize = 15
KeyBtn.TextColor3 = WHITE
KeyBtn.AutoButtonColor = false
KeyBtn.ZIndex = 6
KeyBtn.Parent = keyCard
corner(KeyBtn, 9)
stroke(KeyBtn, ACCENT, 1, 0.45)

local keyHint = label(keyCard, "Click to rebind", 12, 30, UDim2.fromOffset(120, 16), 10, DIM, Enum.Font.Gotham)

-- ===================== CORE STATE =====================
local lagging = false
local lagThread = nil
local intensity = 40000
local toggleKey = Enum.KeyCode.V
local toggleKeyName = "V"
local listeningForKey = false
local Event
local manualOverride = false

local function parsePower(v)
	if type(v) == "string" then
		local raw = v:lower():gsub("%s+", "")
		local k = raw:match("^([%d%.]+)k$")
		if k then return tonumber(k) and tonumber(k) * 1000 end
	end
	return tonumber(v)
end

local function formatPower(v)
	if v >= 1000 and v % 1000 == 0 then
		return tostring(math.floor(v / 1000)) .. "k"
	end
	return tostring(v)
end

local function clampPower(v)
	v = parsePower(v)
	if not v then return intensity end
	return math.clamp(math.floor(v), 1000, 1000000)
end

local function refreshPowerUI()
	PowerBox.Text = formatPower(intensity)
	powerValue.Text = formatPower(intensity)
	if intensity == PRESET_POWER.LOW then
		paintPresetSelection("LOW")
	elseif intensity == PRESET_POWER.MED then
		paintPresetSelection("MED")
	elseif intensity == PRESET_POWER.HIGH then
		paintPresetSelection("HIGH")
	else
		paintPresetSelection(nil)
	end
end

local function updatePower()
	intensity = clampPower(PowerBox.Text)
	refreshPowerUI()
end

local function applyKeybind(name)
	toggleKeyName = name or "V"
	local ok, key = pcall(function() return Enum.KeyCode[toggleKeyName] end)
	toggleKey = (ok and key) or Enum.KeyCode.V
	KeyBtn.Text = toggleKeyName
end

local function paintActivate()
	if lagging then
		StartBtn.Text = "On"
		StartBtn.BackgroundColor3 = ON_COL
		StartBtn.TextColor3 = WHITE
	else
		StartBtn.Text = "Off"
		StartBtn.BackgroundColor3 = OFF_COL
		StartBtn.TextColor3 = GRAY
	end
end

-- Find remote (same logic as original)
task.spawn(function()
	local ok1, net1 = pcall(function()
		local pkgs = RS:WaitForChild("Packages", 5)
		return pkgs and pkgs:WaitForChild("Net", 5)
	end)
	if ok1 and net1 then
		local kids = net1:GetChildren()
		Event = kids[6]
		if Event then return end
	end
	local tries = 0
	local pkgs
	while tries < 10 do
		local ok, found = pcall(function() return RS:FindFirstChild("Packages") end)
		if ok and found then pkgs = found break end
		tries = tries + 1
		task.wait(0.5)
	end
	if not pkgs then return end
	local netObj = pkgs:FindFirstChild("Net")
	if not netObj then
		task.wait(5)
		netObj = pkgs:FindFirstChild("Net")
	end
	if not netObj then return end
	local ok2, found2 = pcall(function() return netObj:GetChildren()[230] end)
	if ok2 then Event = found2 end
end)

local function startLagging()
	if lagging then return end
	updatePower()
	lagging = true
	paintActivate()
	local payload = table.create(intensity, function() end)
	lagThread = task.spawn(function()
		while lagging do
			if Event then
				pcall(function() Event:FireServer(payload) end)
			end
			task.wait(0.05)
		end
	end)
end

local function stopLagging()
	if not lagging then return end
	lagging = false
	if lagThread then pcall(task.cancel, lagThread); lagThread = nil end
	paintActivate()
end

-- Open / close config drawer
local function setOpen(open)
	isOpen = open
	plusBtn.Text = open and "−" or "+"
	Content.Visible = open
	local targetH = open and H_OPEN or H_COMPACT
	TweenService:Create(Main, TweenInfo.new(0.22, Enum.EasingStyle.Quad), {
		Size = UDim2.fromOffset(W, targetH)
	}):Play()
end

-- ===================== CONFIG SAVE / LOAD =====================
local function saveConfig()
	updatePower()
	pcall(function()
		if writefile then
			writefile(CONFIG_FILE, HttpService:JSONEncode({
				Power = intensity,
				Keybind = toggleKeyName,
				Locked = uiLocked,
				Open = isOpen,
				MainPosition = {
					XScale = Main.Position.X.Scale,
					XOffset = Main.Position.X.Offset,
					YScale = Main.Position.Y.Scale,
					YOffset = Main.Position.Y.Offset,
				},
			}))
		end
	end)
end

local function loadConfig()
	if not (readfile and isfile and isfile(CONFIG_FILE)) then
		refreshPowerUI()
		paintActivate()
		paintLock()
		return
	end
	local ok, saved = pcall(function() return HttpService:JSONDecode(readfile(CONFIG_FILE)) end)
	if not (ok and type(saved) == "table") then
		refreshPowerUI()
		paintActivate()
		paintLock()
		return
	end

	if tonumber(saved.Power) then
		intensity = clampPower(saved.Power)
	end
	if type(saved.Keybind) == "string" and saved.Keybind ~= "" then
		applyKeybind(saved.Keybind)
	end
	if type(saved.Locked) == "boolean" then
		uiLocked = saved.Locked
	end
	if type(saved.MainPosition) == "table" then
		local p = saved.MainPosition
		Main.Position = UDim2.new(
			p.XScale or 0,
			p.XOffset or 14,
			p.YScale or 0.5,
			p.YOffset or -H_COMPACT * UI_SCALE / 2
		)
	end
	-- Always start compact; user opens with +
	isOpen = false
	setOpen(false)

	refreshPowerUI()
	paintActivate()
	paintLock()
end

-- ===================== CONNECTIONS =====================
StartBtn.MouseButton1Click:Connect(function()
	manualOverride = true
	if lagging then stopLagging() else startLagging() end
	saveConfig()
end)

plusBtn.MouseButton1Click:Connect(function()
	setOpen(not isOpen)
	saveConfig()
end)

lockBtn.MouseButton1Click:Connect(function()
	uiLocked = not uiLocked
	paintLock()
	saveConfig()
end)

minusBtn.MouseButton1Click:Connect(function()
	intensity = clampPower(intensity - 1000)
	refreshPowerUI()
	saveConfig()
end)

plusPowerBtn.MouseButton1Click:Connect(function()
	intensity = clampPower(intensity + 1000)
	refreshPowerUI()
	saveConfig()
end)

for _, pb in ipairs(presetButtons) do
	pb.MouseButton1Click:Connect(function()
		intensity = clampPower(PRESET_POWER[pb.Name])
		refreshPowerUI()
		saveConfig()
	end)
end

PowerBox.FocusLost:Connect(function()
	updatePower()
	saveConfig()
end)

KeyBtn.MouseButton1Click:Connect(function()
	listeningForKey = true
	KeyBtn.Text = "..."
end)

UIS.InputBegan:Connect(function(input, gpe)
	if listeningForKey then
		if input.UserInputType == Enum.UserInputType.Keyboard then
			listeningForKey = false
			applyKeybind(input.KeyCode.Name)
			saveConfig()
		end
		return
	end
	if gpe then return end
	if input.KeyCode == toggleKey then
		manualOverride = true
		if lagging then stopLagging() else startLagging() end
		saveConfig()
	end
end)

-- Drag
local function makeDrag(handle, target)
	local dragging, dragStart, startPos
	handle.InputBegan:Connect(function(input)
		if uiLocked then return end
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = target.Position
		end
	end)
	UIS.InputChanged:Connect(function(input)
		if not dragging then return end
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			local d = input.Position - dragStart
			target.Position = UDim2.new(
				startPos.X.Scale, startPos.X.Offset + d.X,
				startPos.Y.Scale, startPos.Y.Offset + d.Y
			)
		end
	end)
	UIS.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			if dragging then
				dragging = false
				saveConfig()
			end
		end
	end)
end
makeDrag(header, Main)
makeDrag(logo, Main)

gui.Destroying:Connect(saveConfig)

loadConfig()
paintActivate()
paintLock()
refreshPowerUI()

print("NINE DUELS V2 loaded — On/Off + Power + Key persist")