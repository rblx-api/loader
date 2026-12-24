local Players      = game:GetService("Players")
local UIS          = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RS           = game:GetService("ReplicatedStorage")
local HttpService  = game:GetService("HttpService")
local SoundService = game:GetService("SoundService")

local LP = Players.LocalPlayer
local CONFIG_FILE = "PepsiPacketLagger_Config.json"

-- ============ THEME (Pepsi style) ============
local BG_MAIN     = Color3.fromRGB(12, 12, 14)
local BG_PANEL    = Color3.fromRGB(18, 18, 22)
local BG_BUTTON   = Color3.fromRGB(28, 28, 34)
local BG_HOVER    = Color3.fromRGB(40, 40, 48)
local BG_INPUT    = Color3.fromRGB(24, 24, 30)
local TEXT_WHITE  = Color3.fromRGB(245, 245, 245)
local TEXT_DIM    = Color3.fromRGB(140, 140, 150)
local TEXT_RED    = Color3.fromRGB(255, 60, 60)
local ACCENT_RED  = Color3.fromRGB(220, 30, 40)
local START_RED   = Color3.fromRGB(210, 25, 35)
local STOP_GRAY   = Color3.fromRGB(35, 35, 42)

-- ============ SFX ============
local sfxFolder = Instance.new("Folder")
sfxFolder.Name = "PepsiLaggerSFX"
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
	Click     = makeSfx("Click",     9114282417, 0.35, 1.0),
	Hover     = makeSfx("Hover",     9114294822, 0.15, 1.4),
	Start     = makeSfx("Start",     9114300981, 0.55, 0.9),
	Stop      = makeSfx("Stop",      9114303932, 0.45, 0.75),
	Toggle    = makeSfx("Toggle",    9114307441, 0.40, 1.2),
	Keybind   = makeSfx("Keybind",   9114310303, 0.40, 1.6),
	Saved     = makeSfx("Saved",     9114313755, 0.40, 1.3),
	Error     = makeSfx("Error",     9114316718, 0.40, 0.6),
}

local function playSfx(name)
	local s = SFX[name]
	if not s then return end
	s:Stop()
	s:Play()
end

-- ============ GUI ============
local gui = Instance.new("ScreenGui")
gui.Name = "PepsiPacketLagger"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 999
gui.Parent = LP:WaitForChild("PlayerGui")

local Main = Instance.new("Frame", gui)
Main.Size = UDim2.new(0, 340, 0, 480)
Main.Position = UDim2.new(0.5, -170, 0.5, -240)
Main.BackgroundColor3 = BG_MAIN
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 14)

local MainStroke = Instance.new("UIStroke", Main)
MainStroke.Color = Color3.fromRGB(40, 40, 50)
MainStroke.Thickness = 1
MainStroke.Transparency = 0.3

-- ============ HEADER ============
local Header = Instance.new("Frame", Main)
Header.Size = UDim2.new(1, 0, 0, 70)
Header.BackgroundColor3 = BG_PANEL
Header.BorderSizePixel = 0
Header.ZIndex = 2
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 14)

-- mask bottom of header so only top corners are rounded
local HeaderMask = Instance.new("Frame", Header)
HeaderMask.Size = UDim2.new(1, 0, 0, 20)
HeaderMask.Position = UDim2.new(0, 0, 1, -20)
HeaderMask.BackgroundColor3 = BG_PANEL
HeaderMask.BorderSizePixel = 0
HeaderMask.ZIndex = 2

-- Pepsi-style logo
local Logo = Instance.new("Frame", Header)
Logo.Size = UDim2.new(0, 28, 0, 28)
Logo.Position = UDim2.new(0, 16, 0.5, -14)
Logo.BackgroundColor3 = Color3.fromRGB(220, 30, 40)
Logo.BorderSizePixel = 0
Logo.ZIndex = 3
Instance.new("UICorner", Logo).CornerRadius = UDim.new(1, 0)

local LogoBlue = Instance.new("Frame", Logo)
LogoBlue.Size = UDim2.new(1, 0, 0.5, 0)
LogoBlue.Position = UDim2.new(0, 0, 0.5, 0)
LogoBlue.BackgroundColor3 = Color3.fromRGB(0, 70, 180)
LogoBlue.BorderSizePixel = 0
LogoBlue.ZIndex = 3
Instance.new("UICorner", LogoBlue).CornerRadius = UDim.new(0, 14)

local LogoWhite = Instance.new("Frame", Logo)
LogoWhite.Size = UDim2.new(1, 0, 0.18, 0)
LogoWhite.Position = UDim2.new(0, 0, 0.41, 0)
LogoWhite.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
LogoWhite.BorderSizePixel = 0
LogoWhite.ZIndex = 4

local Title = Instance.new("TextLabel", Header)
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 54, 0, 10)
Title.Size = UDim2.new(1, -70, 0, 26)
Title.Text = "PEPSI PACKET LAGGER"
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.TextColor3 = TEXT_WHITE
Title.ZIndex = 3

local Tagline = Instance.new("TextLabel", Header)
Tagline.BackgroundTransparency = 1
Tagline.Position = UDim2.new(0, 54, 0, 36)
Tagline.Size = UDim2.new(1, -70, 0, 18)
Tagline.Text = "crisp. carbonated. catastrophic."
Tagline.Font = Enum.Font.Gotham
Tagline.TextSize = 11
Tagline.TextXAlignment = Enum.TextXAlignment.Left
Tagline.TextColor3 = TEXT_DIM
Tagline.ZIndex = 3

-- red accent line
local AccentLine = Instance.new("Frame", Main)
AccentLine.Size = UDim2.new(1, 0, 0, 2)
AccentLine.Position = UDim2.new(0, 0, 0, 70)
AccentLine.BackgroundColor3 = ACCENT_RED
AccentLine.BorderSizePixel = 0
AccentLine.ZIndex = 3

-- ============ BODY ============
local Body = Instance.new("Frame", Main)
Body.Position = UDim2.new(0, 0, 0, 72)
Body.Size = UDim2.new(1, 0, 1, -72)
Body.BackgroundTransparency = 1
Body.ZIndex = 2

local Pad = Instance.new("UIPadding", Body)
Pad.PaddingTop = UDim.new(0, 18)
Pad.PaddingBottom = UDim.new(0, 14)
Pad.PaddingLeft = UDim.new(0, 18)
Pad.PaddingRight = UDim.new(0, 18)

-- ============ INTENSITY ============
local IntLabel = Instance.new("TextLabel", Body)
IntLabel.BackgroundTransparency = 1
IntLabel.Size = UDim2.new(1, 0, 0, 14)
IntLabel.Text = "INTENSITY"
IntLabel.Font = Enum.Font.GothamBold
IntLabel.TextSize = 11
IntLabel.TextXAlignment = Enum.TextXAlignment.Left
IntLabel.TextColor3 = TEXT_DIM
IntLabel.ZIndex = 3

local IntRow = Instance.new("Frame", Body)
IntRow.Position = UDim2.new(0, 0, 0, 22)
IntRow.Size = UDim2.new(1, 0, 0, 42)
IntRow.BackgroundTransparency = 1
IntRow.ZIndex = 3

local function makeSquareBtn(parent, text, x)
	local b = Instance.new("TextButton", parent)
	b.Size = UDim2.new(0, 42, 1, 0)
	b.Position = UDim2.new(0, x, 0, 0)
	b.BackgroundColor3 = BG_BUTTON
	b.BorderSizePixel = 0
	b.Text = text
	b.Font = Enum.Font.GothamBlack
	b.TextSize = 20
	b.TextColor3 = TEXT_WHITE
	b.AutoButtonColor = false
	b.ZIndex = 3
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 10)
	return b
end

local Minus = makeSquareBtn(IntRow, "−", 0)
local Plus  = makeSquareBtn(IntRow, "+", 262)

local IntBox = Instance.new("TextBox", IntRow)
IntBox.Position = UDim2.new(0, 50, 0, 0)
IntBox.Size = UDim2.new(0, 204, 1, 0)
IntBox.BackgroundColor3 = BG_INPUT
IntBox.BorderSizePixel = 0
IntBox.Text = "10000"
IntBox.PlaceholderText = "intensity"
IntBox.Font = Enum.Font.GothamBold
IntBox.TextSize = 18
IntBox.TextColor3 = TEXT_WHITE
IntBox.PlaceholderColor3 = TEXT_DIM
IntBox.ClearTextOnFocus = false
IntBox.ZIndex = 3
Instance.new("UICorner", IntBox).CornerRadius = UDim.new(0, 10)

-- ============ PRESETS ============
local PresetRow = Instance.new("Frame", Body)
PresetRow.Position = UDim2.new(0, 0, 0, 74)
PresetRow.Size = UDim2.new(1, 0, 0, 34)
PresetRow.BackgroundTransparency = 1
PresetRow.ZIndex = 3

local function makePreset(text, pos, width)
	local b = Instance.new("TextButton", PresetRow)
	b.Size = UDim2.new(width, 0, 1, 0)
	b.Position = UDim2.new(pos, 0, 0, 0)
	b.BackgroundColor3 = BG_BUTTON
	b.BorderSizePixel = 0
	b.Text = text
	b.Font = Enum.Font.GothamBold
	b.TextSize = 12
	b.TextColor3 = TEXT_DIM
	b.AutoButtonColor = false
	b.ZIndex = 3
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
	return b
end

local P1k  = makePreset("1K",  0,     0.235)
local P10k = makePreset("10K", 0.255, 0.235)
local P25k = makePreset("25K", 0.510, 0.235)
local P50k = makePreset("50K", 0.765, 0.235)

-- ============ DIVIDER ============
local Div1 = Instance.new("Frame", Body)
Div1.Position = UDim2.new(0, 0, 0, 120)
Div1.Size = UDim2.new(1, 0, 0, 1)
Div1.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
Div1.BorderSizePixel = 0
Div1.ZIndex = 3

-- ============ CONFIG ============
local ConfigLabel = Instance.new("TextLabel", Body)
ConfigLabel.BackgroundTransparency = 1
ConfigLabel.Position = UDim2.new(0, 0, 0, 136)
ConfigLabel.Size = UDim2.new(1, 0, 0, 14)
ConfigLabel.Text = "CONFIG"
ConfigLabel.Font = Enum.Font.GothamBold
ConfigLabel.TextSize = 11
ConfigLabel.TextXAlignment = Enum.TextXAlignment.Left
ConfigLabel.TextColor3 = TEXT_DIM
ConfigLabel.ZIndex = 3

local ConfigRow = Instance.new("Frame", Body)
ConfigRow.Position = UDim2.new(0, 0, 0, 156)
ConfigRow.Size = UDim2.new(1, 0, 0, 40)
ConfigRow.BackgroundTransparency = 1
ConfigRow.ZIndex = 3

local SaveBtn = Instance.new("TextButton", ConfigRow)
SaveBtn.Size = UDim2.new(0.48, 0, 1, 0)
SaveBtn.Position = UDim2.new(0, 0, 0, 0)
SaveBtn.BackgroundColor3 = BG_BUTTON
SaveBtn.BorderSizePixel = 0
SaveBtn.Text = "SAVE"
SaveBtn.Font = Enum.Font.GothamBold
SaveBtn.TextSize = 14
SaveBtn.TextColor3 = TEXT_WHITE
SaveBtn.AutoButtonColor = false
SaveBtn.ZIndex = 3
Instance.new("UICorner", SaveBtn).CornerRadius = UDim.new(0, 10)

local LoadBtn = Instance.new("TextButton", ConfigRow)
LoadBtn.Size = UDim2.new(0.48, 0, 1, 0)
LoadBtn.Position = UDim2.new(0.52, 0, 0, 0)
LoadBtn.BackgroundColor3 = BG_BUTTON
LoadBtn.BorderSizePixel = 0
LoadBtn.Text = "LOAD"
LoadBtn.Font = Enum.Font.GothamBold
LoadBtn.TextSize = 14
LoadBtn.TextColor3 = TEXT_WHITE
LoadBtn.AutoButtonColor = false
LoadBtn.ZIndex = 3
Instance.new("UICorner", LoadBtn).CornerRadius = UDim.new(0, 10)

-- ============ CONTROL / KEYBIND ============
local KeyLabel = Instance.new("TextLabel", Body)
KeyLabel.BackgroundTransparency = 1
KeyLabel.Position = UDim2.new(0, 0, 0, 212)
KeyLabel.Size = UDim2.new(1, 0, 0, 16)
KeyLabel.Text = "CONTROL  ·  press G to toggle"
KeyLabel.Font = Enum.Font.Gotham
KeyLabel.TextSize = 12
KeyLabel.TextXAlignment = Enum.TextXAlignment.Left
KeyLabel.TextColor3 = TEXT_DIM
KeyLabel.ZIndex = 3

-- hidden keybind button (still works, just not shown as a big button)
local KeyBtn = Instance.new("TextButton", Body)
KeyBtn.Size = UDim2.new(0, 0, 0, 0)
KeyBtn.BackgroundTransparency = 1
KeyBtn.Text = ""
KeyBtn.ZIndex = 1

local listeningForKey = false

-- ============ START / STOP ============
local StartBtn = Instance.new("TextButton", Body)
StartBtn.Position = UDim2.new(0, 0, 0, 240)
StartBtn.Size = UDim2.new(1, 0, 0, 52)
StartBtn.BackgroundColor3 = START_RED
StartBtn.BorderSizePixel = 0
StartBtn.Text = "START"
StartBtn.Font = Enum.Font.GothamBlack
StartBtn.TextSize = 20
StartBtn.TextColor3 = TEXT_WHITE
StartBtn.AutoButtonColor = false
StartBtn.ZIndex = 3
Instance.new("UICorner", StartBtn).CornerRadius = UDim.new(0, 12)

local StopBtn = Instance.new("TextButton", Body)
StopBtn.Position = UDim2.new(0, 0, 0, 302)
StopBtn.Size = UDim2.new(1, 0, 0, 46)
StopBtn.BackgroundColor3 = STOP_GRAY
StopBtn.BorderSizePixel = 0
StopBtn.Text = "STOP"
StopBtn.Font = Enum.Font.GothamBold
StopBtn.TextSize = 16
StopBtn.TextColor3 = TEXT_DIM
StopBtn.AutoButtonColor = false
StopBtn.ZIndex = 3
Instance.new("UICorner", StopBtn).CornerRadius = UDim.new(0, 12)

-- ============ STATUS ============
local StatusBar = Instance.new("Frame", Body)
StatusBar.Position = UDim2.new(0, 0, 1, -28)
StatusBar.Size = UDim2.new(1, 0, 0, 28)
StatusBar.BackgroundColor3 = BG_PANEL
StatusBar.BorderSizePixel = 0
StatusBar.ZIndex = 3
Instance.new("UICorner", StatusBar).CornerRadius = UDim.new(0, 8)

local StatusDot = Instance.new("Frame", StatusBar)
StatusDot.Size = UDim2.new(0, 8, 0, 8)
StatusDot.Position = UDim2.new(0, 14, 0.5, -4)
StatusDot.BackgroundColor3 = Color3.fromRGB(120, 120, 130)
StatusDot.BorderSizePixel = 0
StatusDot.ZIndex = 4
Instance.new("UICorner", StatusDot).CornerRadius = UDim.new(1, 0)

local StatusText = Instance.new("TextLabel", StatusBar)
StatusText.BackgroundTransparency = 1
StatusText.Position = UDim2.new(0, 30, 0, 0)
StatusText.Size = UDim2.new(1, -40, 1, 0)
StatusText.Text = "stopped"
StatusText.Font = Enum.Font.Gotham
StatusText.TextSize = 13
StatusText.TextXAlignment = Enum.TextXAlignment.Left
StatusText.TextColor3 = TEXT_DIM
StatusText.ZIndex = 4

-- ============ STATE ============
local lagging = false
local lagThread
local intensity = 10000
local toggleKey = Enum.KeyCode.G
local toggleKeyName = "G"

local function tween(obj, props, t)
	TweenService:Create(obj, TweenInfo.new(t or 0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
end

local function clampIntensity(v)
	v = tonumber(v)
	if not v then return intensity end
	return math.clamp(math.floor(v), 1, 100000)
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

-- ============ KEY HELPERS ============
local function keyToName(keyCode)
	if not keyCode then return "G" end
	return keyCode.Name
end

local function nameToKey(name)
	if not name then return Enum.KeyCode.G end
	local ok, key = pcall(function() return Enum.KeyCode[name] end)
	if ok and key then return key end
	return Enum.KeyCode.G
end

local function applyKeybind(name)
	toggleKeyName = name or "G"
	toggleKey = nameToKey(toggleKeyName)
	KeyLabel.Text = "CONTROL  ·  press " .. toggleKeyName .. " to toggle"
end

-- ============ SAVE / LOAD ============
local function saveConfig()
	updateIntensity()
	local cfg = {
		Intensity = intensity,
		Keybind   = toggleKeyName,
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
		if tonumber(cfg.PX_S) and tonumber(cfg.PX_O) and tonumber(cfg.PY_S) and tonumber(cfg.PY_O) then
			Main.Position = UDim2.new(cfg.PX_S, cfg.PX_O, cfg.PY_S, cfg.PY_O)
		end
		playSfx("Saved")
	end
end

-- ============ EVENT ============
local Event
do
	local ok, net = pcall(function()
		return RS:WaitForChild("Packages"):WaitForChild("Net")
	end)
	if ok and net then
		local kids = net:GetChildren()
		Event = kids[230]
	end
end

local function setStatus(running)
	if running then
		StatusText.Text = "running"
		StatusDot.BackgroundColor3 = Color3.fromRGB(50, 220, 100)
		tween(StartBtn, {BackgroundColor3 = Color3.fromRGB(30, 160, 70)}, 0.15)
		StartBtn.Text = "RUNNING"
	else
		StatusText.Text = "stopped"
		StatusDot.BackgroundColor3 = Color3.fromRGB(120, 120, 130)
		tween(StartBtn, {BackgroundColor3 = START_RED}, 0.15)
		StartBtn.Text = "START"
	end
end

local function startLagging()
	if lagging then return end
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
		while lagging do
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

for _, b in ipairs({Minus, Plus, P1k, P10k, P25k, P50k, SaveBtn, LoadBtn}) do
	attachHover(b)
end

StartBtn.MouseEnter:Connect(function()
	if not lagging then
		tween(StartBtn, {BackgroundColor3 = Color3.fromRGB(240, 40, 50)}, 0.12)
	end
	playSfx("Hover")
end)
StartBtn.MouseLeave:Connect(function()
	if not lagging then
		tween(StartBtn, {BackgroundColor3 = START_RED}, 0.12)
	end
end)

StopBtn.MouseEnter:Connect(function()
	tween(StopBtn, {BackgroundColor3 = Color3.fromRGB(50, 50, 60)}, 0.12)
	playSfx("Hover")
end)
StopBtn.MouseLeave:Connect(function()
	tween(StopBtn, {BackgroundColor3 = STOP_GRAY}, 0.12)
end)

-- ============ CONNECTIONS ============
IntBox.FocusLost:Connect(function()
	updateIntensity()
	playSfx("Click")
end)

Minus.MouseButton1Click:Connect(function()
	updateIntensity()
	setIntensity(intensity - 1000)
end)
Plus.MouseButton1Click:Connect(function()
	updateIntensity()
	setIntensity(intensity + 1000)
end)

P1k.MouseButton1Click:Connect(function()  setIntensity(1000)  end)
P10k.MouseButton1Click:Connect(function() setIntensity(10000) end)
P25k.MouseButton1Click:Connect(function() setIntensity(25000) end)
P50k.MouseButton1Click:Connect(function() setIntensity(50000) end)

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

StopBtn.MouseButton1Click:Connect(function()
	playSfx("Click")
	stopLagging()
end)

-- ============ KEYBIND (Controller Compatible) ============
-- Click the CONTROL text area to rebind (or keep G default)
KeyLabel.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		if listeningForKey then return end
		listeningForKey = true
		KeyLabel.Text = "CONTROL  ·  press a key / button..."
		KeyLabel.TextColor3 = TEXT_RED
		playSfx("Keybind")
	end
end)

UIS.InputBegan:Connect(function(input, gpe)
	if gpe then return end

	if listeningForKey then
		local isKeyboard = input.UserInputType == Enum.UserInputType.Keyboard
		local isGamepad  = input.UserInputType == Enum.UserInputType.Gamepad1
			or input.UserInputType == Enum.UserInputType.Gamepad2
			or input.UserInputType == Enum.UserInputType.Gamepad3
			or input.UserInputType == Enum.UserInputType.Gamepad4

		if (isKeyboard or isGamepad) and input.KeyCode ~= Enum.KeyCode.Unknown then
			listeningForKey = false
			applyKeybind(keyToName(input.KeyCode))
			KeyLabel.TextColor3 = TEXT_DIM
			playSfx("Keybind")
			saveConfig()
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
Main.Size = UDim2.new(0, 340, 0, 0)
Main.BackgroundTransparency = 1
task.defer(loadConfig)
tween(Main, {Size = UDim2.new(0, 340, 0, 480), BackgroundTransparency = 0}, 0.35)
setStatus(false)