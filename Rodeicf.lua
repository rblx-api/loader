-- ⏱ KEY CON EXPIRACIÓN
local keyExpiry = 2774660359564
local now = os.time() * 1000
if now > keyExpiry then
  pcall(function()
    game:GetService("Players").LocalPlayer:Kick("KEY EXPIRADA")
  end)
  return
end

-- 🔐 USUARIOS AUTORIZADOS
local authorizedUsers = {"7sese_7"}
local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer
if not localPlayer then return end
local isAuthorized = false
for _, u in ipairs(authorizedUsers) do if u == localPlayer.Name then isAuthorized = true break end end
if not isAuthorized then pcall(function() localPlayer:Kick("RESET HWID - No autorizado") end) return end

-- Mk Duels Packet Lagger
-- GUI horizontal (MK Packet + INACTIVE/ACTIVE) — lag igual que el script limpio

local Players      = game:GetService("Players")
local UIS          = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RS           = game:GetService("ReplicatedStorage")
local HttpService  = game:GetService("HttpService")
local SoundService = game:GetService("SoundService")

local LP = Players.LocalPlayer
local CONFIG_FILE = "Mk_Duels_PacketLagger_Config.json"

local ACCENT       = Color3.fromRGB(100, 180, 255)
local BG_MAIN      = Color3.fromRGB(12, 12, 16)
local BG_PANEL     = Color3.fromRGB(22, 24, 32)
local TEXT_WHITE   = Color3.fromRGB(255, 255, 255)
local TEXT_DIM     = Color3.fromRGB(160, 170, 190)
local DISABLED_COL = Color3.fromRGB(230, 230, 240)
local ENABLED_COL  = Color3.fromRGB(80, 255, 140)

-- SFX (igual que el script limpio)
local sfxFolder = Instance.new("Folder")
sfxFolder.Name = "MkSFX"
sfxFolder.Parent = SoundService

local function makeSfx(name, id, vol, pitch)
	local s = Instance.new("Sound")
	s.Name = name
	s.SoundId = "rbxassetid://" .. tostring(id)
	s.Volume = vol or 0.45
	s.PlaybackSpeed = pitch or 1
	s.Parent = sfxFolder
	return s
end

local SFX = {
	Click   = makeSfx("Click",   9114282417, 0.35, 1.0),
	Hover   = makeSfx("Hover",   9114294822, 0.12, 1.3),
	Start   = makeSfx("Start",   9114300981, 0.5, 0.95),
	Stop    = makeSfx("Stop",    9114303932, 0.4, 0.8),
	Toggle  = makeSfx("Toggle",  9114307441, 0.35, 1.15),
	Keybind = makeSfx("Keybind", 9114310303, 0.35, 1.5),
	Error   = makeSfx("Error",   9114316718, 0.4, 0.6),
}

local function playSfx(name)
	local s = SFX[name]
	if not s then return end
	s:Stop()
	s:Play()
end

local function tween(obj, props, t)
	TweenService:Create(obj, TweenInfo.new(t or 0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
end

local gui = Instance.new("ScreenGui")
gui.Name = "Mk_Duels_PacketLagger"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 999
gui.Parent = LP:WaitForChild("PlayerGui")

-- ========================
-- MAIN HORIZONTAL PANEL
-- ========================
local MAIN_W, MAIN_H = 175, 68

local Main = Instance.new("Frame", gui)
Main.Name = "MainWindow"
Main.Size = UDim2.fromOffset(MAIN_W, MAIN_H)
Main.Position = UDim2.new(0.5, -MAIN_W/2, 0.5, -MAIN_H/2)
Main.BackgroundColor3 = Color3.fromRGB(10, 10, 14)
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Active = true
Main.ZIndex = 10
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 16)

local OuterGlow = Instance.new("UIStroke", Main)
OuterGlow.Name = "OuterGlow"
OuterGlow.Color = Color3.fromRGB(210, 225, 255)
OuterGlow.Thickness = 2.2
OuterGlow.Transparency = 0.3
OuterGlow.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

local Shine = Instance.new("Frame", Main)
Shine.Name = "Shine"
Shine.Size = UDim2.new(1, -10, 0, 18)
Shine.Position = UDim2.fromOffset(5, 4)
Shine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Shine.BackgroundTransparency = 0.9
Shine.BorderSizePixel = 0
Shine.ZIndex = 11
Instance.new("UICorner", Shine).CornerRadius = UDim.new(0, 10)

-- Top bar: MK Packet + +
local TopBar = Instance.new("Frame", Main)
TopBar.Name = "TopBar"
TopBar.Size = UDim2.new(1, -10, 0, 28)
TopBar.Position = UDim2.fromOffset(5, 5)
TopBar.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
TopBar.BorderSizePixel = 0
TopBar.ZIndex = 12
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 10)

local TopStroke = Instance.new("UIStroke", TopBar)
TopStroke.Color = Color3.fromRGB(50, 55, 70)
TopStroke.Thickness = 1
TopStroke.Transparency = 0.45

local NameLbl = Instance.new("TextLabel", TopBar)
NameLbl.Name = "NameLbl"
NameLbl.Size = UDim2.new(1, -40, 1, 0)
NameLbl.Position = UDim2.fromOffset(12, 0)
NameLbl.BackgroundTransparency = 1
NameLbl.Text = "MK Packet"
NameLbl.Font = Enum.Font.GothamBlack
NameLbl.TextSize = 14
NameLbl.TextColor3 = ACCENT
NameLbl.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
NameLbl.TextStrokeTransparency = 0.4
NameLbl.TextXAlignment = Enum.TextXAlignment.Left
NameLbl.ZIndex = 13

local PlusBtn = Instance.new("TextButton", TopBar)
PlusBtn.Name = "PlusBtn"
PlusBtn.Size = UDim2.fromOffset(22, 22)
PlusBtn.Position = UDim2.new(1, -26, 0.5, -11)
PlusBtn.BackgroundColor3 = Color3.fromRGB(28, 30, 38)
PlusBtn.BorderSizePixel = 0
PlusBtn.Text = "+"
PlusBtn.Font = Enum.Font.GothamBold
PlusBtn.TextSize = 16
PlusBtn.TextColor3 = TEXT_WHITE
PlusBtn.AutoButtonColor = false
PlusBtn.ZIndex = 14
Instance.new("UICorner", PlusBtn).CornerRadius = UDim.new(0, 7)

local PlusStroke = Instance.new("UIStroke", PlusBtn)
PlusStroke.Color = Color3.fromRGB(160, 180, 210)
PlusStroke.Thickness = 1.2
PlusStroke.Transparency = 0.35

-- Bottom status bar
local StatusBar = Instance.new("Frame", Main)
StatusBar.Name = "StatusBar"
StatusBar.Size = UDim2.new(1, -10, 0, 24)
StatusBar.Position = UDim2.fromOffset(5, 37)
StatusBar.BackgroundColor3 = Color3.fromRGB(8, 8, 12)
StatusBar.BorderSizePixel = 0
StatusBar.ZIndex = 12
Instance.new("UICorner", StatusBar).CornerRadius = UDim.new(0, 9)

local StatusStroke = Instance.new("UIStroke", StatusBar)
StatusStroke.Color = Color3.fromRGB(40, 45, 55)
StatusStroke.Thickness = 1
StatusStroke.Transparency = 0.4

local StatusLbl = Instance.new("TextLabel", StatusBar)
StatusLbl.Name = "StatusLbl"
StatusLbl.Size = UDim2.new(1, 0, 1, 0)
StatusLbl.BackgroundTransparency = 1
StatusLbl.Text = "INACTIVE"
StatusLbl.Font = Enum.Font.GothamBlack
StatusLbl.TextSize = 13
StatusLbl.TextColor3 = DISABLED_COL
StatusLbl.ZIndex = 13

local StatusBtn = Instance.new("TextButton", StatusBar)
StatusBtn.Name = "StatusBtn"
StatusBtn.Size = UDim2.new(1, 0, 1, 0)
StatusBtn.BackgroundTransparency = 1
StatusBtn.Text = ""
StatusBtn.ZIndex = 14
StatusBtn.AutoButtonColor = false

-- ========================
-- SETTINGS PANEL
-- ========================
local SettingsOpen = false

local SettingsPanel = Instance.new("Frame", gui)
SettingsPanel.Size = UDim2.fromOffset(260, 200)
SettingsPanel.Position = UDim2.new(0.5, -130, 0.5, 90)
SettingsPanel.BackgroundColor3 = BG_MAIN
SettingsPanel.BackgroundTransparency = 0.05
SettingsPanel.BorderSizePixel = 0
SettingsPanel.Visible = false
SettingsPanel.Active = true
SettingsPanel.ZIndex = 50
Instance.new("UICorner", SettingsPanel).CornerRadius = UDim.new(0, 14)

local SettingsStroke = Instance.new("UIStroke", SettingsPanel)
SettingsStroke.Color = Color3.fromRGB(90, 110, 140)
SettingsStroke.Thickness = 1.4
SettingsStroke.Transparency = 0.3

local SettingsTitle = Instance.new("TextLabel", SettingsPanel)
SettingsTitle.BackgroundTransparency = 1
SettingsTitle.Position = UDim2.fromOffset(14, 8)
SettingsTitle.Size = UDim2.new(1, -48, 0, 24)
SettingsTitle.Text = "SETTINGS"
SettingsTitle.Font = Enum.Font.GothamBlack
SettingsTitle.TextSize = 15
SettingsTitle.TextXAlignment = Enum.TextXAlignment.Left
SettingsTitle.TextColor3 = TEXT_WHITE
SettingsTitle.ZIndex = 51
SettingsTitle.Active = true

local CloseSettings = Instance.new("TextButton", SettingsPanel)
CloseSettings.Size = UDim2.fromOffset(26, 26)
CloseSettings.Position = UDim2.new(1, -34, 0, 8)
CloseSettings.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
CloseSettings.BorderSizePixel = 0
CloseSettings.Text = "×"
CloseSettings.Font = Enum.Font.GothamBold
CloseSettings.TextSize = 16
CloseSettings.TextColor3 = TEXT_WHITE
CloseSettings.AutoButtonColor = false
CloseSettings.ZIndex = 52
Instance.new("UICorner", CloseSettings).CornerRadius = UDim.new(0, 6)

local PowerLabel = Instance.new("TextLabel", SettingsPanel)
PowerLabel.BackgroundTransparency = 1
PowerLabel.Position = UDim2.fromOffset(14, 42)
PowerLabel.Size = UDim2.new(1, -28, 0, 14)
PowerLabel.Text = "POWER VALUE"
PowerLabel.Font = Enum.Font.GothamBold
PowerLabel.TextSize = 11
PowerLabel.TextXAlignment = Enum.TextXAlignment.Left
PowerLabel.TextColor3 = TEXT_DIM
PowerLabel.ZIndex = 51

local PowerBox = Instance.new("TextBox", SettingsPanel)
PowerBox.Size = UDim2.new(1, -28, 0, 34)
PowerBox.Position = UDim2.fromOffset(14, 60)
PowerBox.BackgroundColor3 = BG_PANEL
PowerBox.BorderSizePixel = 0
PowerBox.Text = "15000"
PowerBox.Font = Enum.Font.GothamBlack
PowerBox.TextSize = 15
PowerBox.TextColor3 = ACCENT
PowerBox.ClearTextOnFocus = false
PowerBox.ZIndex = 51
Instance.new("UICorner", PowerBox).CornerRadius = UDim.new(0, 8)

local PowerStroke = Instance.new("UIStroke", PowerBox)
PowerStroke.Color = Color3.fromRGB(70, 90, 120)
PowerStroke.Thickness = 1
PowerStroke.Transparency = 0.4

local KeyLabel = Instance.new("TextLabel", SettingsPanel)
KeyLabel.BackgroundTransparency = 1
KeyLabel.Position = UDim2.fromOffset(14, 106)
KeyLabel.Size = UDim2.new(1, -28, 0, 14)
KeyLabel.Text = "TOGGLE KEYBIND"
KeyLabel.Font = Enum.Font.GothamBold
KeyLabel.TextSize = 11
KeyLabel.TextXAlignment = Enum.TextXAlignment.Left
KeyLabel.TextColor3 = TEXT_DIM
KeyLabel.ZIndex = 51

local KeyFrame = Instance.new("Frame", SettingsPanel)
KeyFrame.Size = UDim2.new(1, -28, 0, 36)
KeyFrame.Position = UDim2.fromOffset(14, 124)
KeyFrame.BackgroundColor3 = BG_PANEL
KeyFrame.BorderSizePixel = 0
KeyFrame.ZIndex = 51
Instance.new("UICorner", KeyFrame).CornerRadius = UDim.new(0, 8)

local KeyStroke = Instance.new("UIStroke", KeyFrame)
KeyStroke.Color = Color3.fromRGB(70, 90, 120)
KeyStroke.Thickness = 1
KeyStroke.Transparency = 0.4

local KeyBtn = Instance.new("TextButton", KeyFrame)
KeyBtn.Size = UDim2.new(1, 0, 1, 0)
KeyBtn.BackgroundTransparency = 1
KeyBtn.Text = "G"
KeyBtn.Font = Enum.Font.GothamBlack
KeyBtn.TextSize = 16
KeyBtn.TextColor3 = ACCENT
KeyBtn.AutoButtonColor = false
KeyBtn.ZIndex = 52

-- Logic
local lagging = false
local lagThread
local intensity = 15000
local toggleKey = Enum.KeyCode.G
local toggleKeyName = "G"
local listeningForKey = false

-- Event finder (igual que el script limpio)
local Event
do
	local ok, net = pcall(function()
		local pkgs = RS:WaitForChild("Packages", 5)
		return pkgs and pkgs:WaitForChild("Net", 5)
	end)
	if ok and net then
		local kids = net:GetChildren()
		Event = kids[6]
	end
end

local function updateIntensity()
	intensity = math.clamp(math.floor(tonumber(PowerBox.Text) or intensity), 1, 100000)
	PowerBox.Text = tostring(intensity)
end

local function applyKeybind(name)
	toggleKeyName = name or "G"
	local ok, key = pcall(function() return Enum.KeyCode[toggleKeyName] end)
	toggleKey = ok and key or Enum.KeyCode.G
	KeyBtn.Text = toggleKeyName
end

local function saveConfig()
	updateIntensity()
	local cfg = {
		Intensity = intensity,
		Keybind = toggleKeyName,
		PX_S = Main.Position.X.Scale, PX_O = Main.Position.X.Offset,
		PY_S = Main.Position.Y.Scale, PY_O = Main.Position.Y.Offset,
	}
	if writefile then
		pcall(function() writefile(CONFIG_FILE, HttpService:JSONEncode(cfg)) end)
	end
end

local function loadConfig()
	if not readfile or not isfile or not isfile(CONFIG_FILE) then return end
	local ok, cfg = pcall(function() return HttpService:JSONDecode(readfile(CONFIG_FILE)) end)
	if ok and type(cfg) == "table" then
		if tonumber(cfg.Intensity) then
			intensity = math.clamp(cfg.Intensity, 1, 100000)
			PowerBox.Text = tostring(intensity)
		end
		if cfg.Keybind then applyKeybind(cfg.Keybind) end
		if tonumber(cfg.PX_O) and tonumber(cfg.PY_O) then
			Main.Position = UDim2.new(cfg.PX_S, cfg.PX_O, cfg.PY_S, cfg.PY_O)
		end
	end
end

local function paintDisabled()
	StatusLbl.Text = "INACTIVE"
	StatusLbl.TextColor3 = DISABLED_COL
	tween(StatusBar, {BackgroundColor3 = Color3.fromRGB(8, 8, 12)}, 0.2)
	tween(OuterGlow, {Color = Color3.fromRGB(200, 215, 245), Transparency = 0.35}, 0.25)
end

local function paintEnabled()
	StatusLbl.Text = "ACTIVE"
	StatusLbl.TextColor3 = ENABLED_COL
	tween(StatusBar, {BackgroundColor3 = Color3.fromRGB(8, 28, 16)}, 0.2)
	tween(OuterGlow, {Color = Color3.fromRGB(80, 255, 140), Transparency = 0.12}, 0.25)
end

-- Packet lag EXACTO como el script limpio
local function toggleLag()
	if lagging then
		lagging = false
		if lagThread then pcall(task.cancel, lagThread); lagThread = nil end
		paintDisabled()
		playSfx("Stop")
	else
		if not Event then
			playSfx("Error")
			StatusLbl.Text = "NO EVENT"
			task.delay(1.2, function()
				if not lagging then paintDisabled() end
			end)
			return
		end
		updateIntensity()
		lagging = true
		paintEnabled()
		playSfx("Start")

		local payload = table.create(intensity, function() end)
		lagThread = task.spawn(function()
			while lagging do
				for _ = 1, 3 do
					pcall(function()
						Event:FireServer(payload)
					end)
				end
				task.wait(0.01)
			end
		end)
	end
end

local function openSettings()
	SettingsOpen = true
	SettingsPanel.Visible = true
	SettingsPanel.Position = UDim2.new(0.5, -130, 0.5, 80)
	tween(SettingsPanel, {Position = UDim2.new(0.5, -130, 0.5, 90)}, 0.2)
end

local function closeSettings()
	SettingsOpen = false
	tween(SettingsPanel, {Position = UDim2.new(0.5, -130, 0.5, -280)}, 0.15)
	task.delay(0.15, function()
		SettingsPanel.Visible = false
	end)
	saveConfig()
end

-- Drag Settings
local settingsDragging, settingsDragStart, settingsStartPos
local function startSettingsDrag(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		settingsDragging = true
		settingsDragStart = input.Position
		settingsStartPos = SettingsPanel.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				settingsDragging = false
			end
		end)
	end
end
SettingsTitle.InputBegan:Connect(startSettingsDrag)
SettingsPanel.InputBegan:Connect(startSettingsDrag)
PowerLabel.InputBegan:Connect(startSettingsDrag)
KeyLabel.InputBegan:Connect(startSettingsDrag)

PlusBtn.MouseEnter:Connect(function()
	tween(PlusBtn, {BackgroundColor3 = Color3.fromRGB(45, 50, 62)}, 0.12)
	playSfx("Hover")
end)
PlusBtn.MouseLeave:Connect(function()
	tween(PlusBtn, {BackgroundColor3 = Color3.fromRGB(28, 30, 38)}, 0.12)
end)

StatusBtn.MouseButton1Click:Connect(function()
	playSfx("Click")
	toggleLag()
end)

PlusBtn.MouseButton1Click:Connect(function()
	playSfx("Click")
	if SettingsOpen then
		closeSettings()
	else
		openSettings()
	end
end)

CloseSettings.MouseButton1Click:Connect(function()
	playSfx("Click")
	closeSettings()
end)

PowerBox.FocusLost:Connect(function()
	updateIntensity()
	playSfx("Click")
	saveConfig()
end)

KeyBtn.MouseButton1Click:Connect(function()
	if listeningForKey then return end
	listeningForKey = true
	KeyBtn.Text = "..."
	tween(KeyStroke, {Transparency = 0, Color = ACCENT}, 0.15)
	playSfx("Keybind")
end)

UIS.InputBegan:Connect(function(input, gpe)
	if gpe then return end

	if listeningForKey then
		local newKey = nil
		if input.UserInputType == Enum.UserInputType.Keyboard or tostring(input.UserInputType.Name):match("Gamepad") then
			newKey = input.KeyCode.Name
		end
		if newKey and newKey ~= "Unknown" then
			listeningForKey = false
			applyKeybind(newKey)
			tween(KeyStroke, {Transparency = 0.4, Color = Color3.fromRGB(70, 90, 120)}, 0.15)
			playSfx("Keybind")
			saveConfig()
		end
		return
	end

	if input.KeyCode == toggleKey then
		playSfx("Toggle")
		toggleLag()
	end
end)

-- Drag Main
local dragging, dragStart, startPos
Main.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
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
	if settingsDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - settingsDragStart
		SettingsPanel.Position = UDim2.new(
			settingsStartPos.X.Scale, settingsStartPos.X.Offset + delta.X,
			settingsStartPos.Y.Scale, settingsStartPos.Y.Offset + delta.Y
		)
	end

	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - dragStart
		Main.Position = UDim2.new(
			startPos.X.Scale, startPos.X.Offset + delta.X,
			startPos.Y.Scale, startPos.Y.Offset + delta.Y
		)
	end
end)

-- Pulse brillo
task.spawn(function()
	while gui.Parent do
		local t = tick()
		local pulse = 0.5 + 0.5 * math.sin(t * 2.2)
		if lagging then
			OuterGlow.Transparency = 0.06 + 0.16 * pulse
		else
			OuterGlow.Transparency = 0.28 + 0.12 * pulse
		end
		task.wait(0.05)
	end
end)

task.defer(loadConfig)
paintDisabled()
print("[Mk Duels] Packet Lagger ready")