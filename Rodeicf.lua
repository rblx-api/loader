-- ⏱ KEY CON EXPIRACIÓN
local keyExpiry = 2774670389867
local now = os.time() * 1000
if now > keyExpiry then
  pcall(function()
    game:GetService("Players").LocalPlayer:Kick("KEY EXPIRADA")
  end)
  return
end

-- 🔐 USUARIOS AUTORIZADOS
local authorizedUsers = {"poxhoo7", "memeelmaspro6767"}
local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer
if not localPlayer then return end
local isAuthorized = false
for _, u in ipairs(authorizedUsers) do if u == localPlayer.Name then isAuthorized = true break end end
if not isAuthorized then pcall(function() localPlayer:Kick("RESET HWID - No autorizado") end) return end

-- Mk Packet Lagger
-- Clean UI + Settings panel (Power + Keybind)

local Players      = game:GetService("Players")
local UIS          = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RS           = game:GetService("ReplicatedStorage")
local HttpService  = game:GetService("HttpService")
local SoundService = game:GetService("SoundService")

local LP = Players.LocalPlayer
local CONFIG_FILE = "Mk_PacketLagger_Config.json"

local ACCENT       = Color3.fromRGB(180, 220, 255)
local BG_MAIN      = Color3.fromRGB(12, 12, 16)
local BG_INNER     = Color3.fromRGB(18, 18, 24)
local BG_PANEL     = Color3.fromRGB(22, 24, 32)
local TEXT_WHITE   = Color3.fromRGB(255, 255, 255)
local TEXT_DIM     = Color3.fromRGB(160, 170, 190)
local DISABLED_COL = Color3.fromRGB(220, 220, 230)
local ENABLED_COL  = Color3.fromRGB(80, 220, 120)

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

local gui = Instance.new("ScreenGui")
gui.Name = "Mk_PacketLagger"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 999
gui.Parent = LP:WaitForChild("PlayerGui")

local DEF_W, DEF_H = 260, 125
local Main = Instance.new("Frame", gui)
Main.Size = UDim2.new(0, DEF_W, 0, DEF_H)
Main.Position = UDim2.new(0.5, -DEF_W/2, 0.5, -DEF_H/2)
Main.BackgroundColor3 = BG_MAIN
Main.BackgroundTransparency = 0.08
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 16)

-- Background Image
local BgImage = Instance.new("ImageLabel", Main)
BgImage.Name = "Background"
BgImage.Size = UDim2.new(1, 0, 1, 0)
BgImage.Position = UDim2.new(0, 0, 0, 0)
BgImage.BackgroundTransparency = 1
BgImage.Image = "rbxassetid://99813620234614"
BgImage.ScaleType = Enum.ScaleType.Crop
BgImage.ZIndex = 0
Instance.new("UICorner", BgImage).CornerRadius = UDim.new(0, 16)

local MainStroke = Instance.new("UIStroke", Main)
MainStroke.Color = Color3.fromRGB(90, 110, 140)
MainStroke.Thickness = 1.4
MainStroke.Transparency = 0.35

-- Top header
local Header = Instance.new("Frame", Main)
Header.Size = UDim2.new(1, 0, 0, 44)
Header.BackgroundTransparency = 1
Header.ZIndex = 2

local Title = Instance.new("TextLabel", Header)
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 14, 0, 4)
Title.Size = UDim2.new(1, -60, 0, 24)
Title.Text = "Mk Packet Lagger"
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 15
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.TextColor3 = TEXT_WHITE
Title.ZIndex = 3

local Subtitle = Instance.new("TextLabel", Header)
Subtitle.BackgroundTransparency = 1
Subtitle.Position = UDim2.new(0, 14, 0, 26)
Subtitle.Size = UDim2.new(1, -60, 0, 16)
Subtitle.Text = "PACKET LAGGER"
Subtitle.Font = Enum.Font.Gotham
Subtitle.TextSize = 11
Subtitle.TextXAlignment = Enum.TextXAlignment.Left
Subtitle.TextColor3 = TEXT_DIM
Subtitle.ZIndex = 3

-- Settings button (gear only)
local SettingsBtn = Instance.new("TextButton", Header)
SettingsBtn.Size = UDim2.new(0, 28, 0, 28)
SettingsBtn.Position = UDim2.new(1, -38, 0.5, -14)
SettingsBtn.BackgroundColor3 = Color3.fromRGB(30, 32, 40)
SettingsBtn.BackgroundTransparency = 0.15
SettingsBtn.BorderSizePixel = 0
SettingsBtn.Text = "⚙"
SettingsBtn.Font = Enum.Font.GothamBold
SettingsBtn.TextSize = 16
SettingsBtn.TextColor3 = TEXT_WHITE
SettingsBtn.AutoButtonColor = false
SettingsBtn.ZIndex = 4
Instance.new("UICorner", SettingsBtn).CornerRadius = UDim.new(0, 8)

-- Divider line
local Divider = Instance.new("Frame", Main)
Divider.Size = UDim2.new(1, -20, 0, 1)
Divider.Position = UDim2.new(0, 10, 0, 44)
Divider.BackgroundColor3 = Color3.fromRGB(70, 80, 100)
Divider.BackgroundTransparency = 0.5
Divider.BorderSizePixel = 0
Divider.ZIndex = 2

-- Big status / toggle area
local StatusFrame = Instance.new("Frame", Main)
StatusFrame.Size = UDim2.new(1, -20, 0, 54)
StatusFrame.Position = UDim2.new(0, 10, 0, 54)
StatusFrame.BackgroundColor3 = BG_INNER
StatusFrame.BackgroundTransparency = 0.15
StatusFrame.BorderSizePixel = 0
StatusFrame.ZIndex = 2
Instance.new("UICorner", StatusFrame).CornerRadius = UDim.new(0, 12)

local StatusStroke = Instance.new("UIStroke", StatusFrame)
StatusStroke.Color = Color3.fromRGB(60, 70, 90)
StatusStroke.Thickness = 1
StatusStroke.Transparency = 0.4

local StatusBtn = Instance.new("TextButton", StatusFrame)
StatusBtn.Size = UDim2.new(1, 0, 1, 0)
StatusBtn.BackgroundTransparency = 1
StatusBtn.Text = "DISABLED"
StatusBtn.Font = Enum.Font.GothamBlack
StatusBtn.TextSize = 18
StatusBtn.TextColor3 = DISABLED_COL
StatusBtn.AutoButtonColor = false
StatusBtn.ZIndex = 3

local Dot = Instance.new("Frame", StatusFrame)
Dot.Size = UDim2.new(0, 7, 0, 7)
Dot.Position = UDim2.new(0, 14, 0.5, -3.5)
Dot.BackgroundColor3 = Color3.fromRGB(160, 160, 170)
Dot.BorderSizePixel = 0
Dot.ZIndex = 4
Instance.new("UICorner", Dot).CornerRadius = UDim.new(1, 0)

-- ========================
-- SETTINGS PANEL
-- ========================
local SettingsOpen = false

local SettingsPanel = Instance.new("Frame", gui)
SettingsPanel.Size = UDim2.new(0, 260, 0, 200)
SettingsPanel.Position = UDim2.new(0.5, -130, 0.5, 90)
SettingsPanel.BackgroundColor3 = BG_MAIN
SettingsPanel.BackgroundTransparency = 0.05
SettingsPanel.BorderSizePixel = 0
SettingsPanel.Visible = false
SettingsPanel.ZIndex = 50
Instance.new("UICorner", SettingsPanel).CornerRadius = UDim.new(0, 14)

local SettingsStroke = Instance.new("UIStroke", SettingsPanel)
SettingsStroke.Color = Color3.fromRGB(90, 110, 140)
SettingsStroke.Thickness = 1.4
SettingsStroke.Transparency = 0.3

local SettingsTitle = Instance.new("TextLabel", SettingsPanel)
SettingsTitle.BackgroundTransparency = 1
SettingsTitle.Position = UDim2.new(0, 14, 0, 8)
SettingsTitle.Size = UDim2.new(1, -48, 0, 24)
SettingsTitle.Text = "SETTINGS"
SettingsTitle.Font = Enum.Font.GothamBlack
SettingsTitle.TextSize = 15
SettingsTitle.TextXAlignment = Enum.TextXAlignment.Left
SettingsTitle.TextColor3 = TEXT_WHITE
SettingsTitle.ZIndex = 51

local CloseSettings = Instance.new("TextButton", SettingsPanel)
CloseSettings.Size = UDim2.new(0, 26, 0, 26)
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

-- Power
local PowerLabel = Instance.new("TextLabel", SettingsPanel)
PowerLabel.BackgroundTransparency = 1
PowerLabel.Position = UDim2.new(0, 14, 0, 42)
PowerLabel.Size = UDim2.new(1, -28, 0, 14)
PowerLabel.Text = "POWER VALUE"
PowerLabel.Font = Enum.Font.GothamBold
PowerLabel.TextSize = 11
PowerLabel.TextXAlignment = Enum.TextXAlignment.Left
PowerLabel.TextColor3 = TEXT_DIM
PowerLabel.ZIndex = 51

local PowerBox = Instance.new("TextBox", SettingsPanel)
PowerBox.Size = UDim2.new(1, -28, 0, 34)
PowerBox.Position = UDim2.new(0, 14, 0, 60)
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

-- Keybind
local KeyLabel = Instance.new("TextLabel", SettingsPanel)
KeyLabel.BackgroundTransparency = 1
KeyLabel.Position = UDim2.new(0, 14, 0, 106)
KeyLabel.Size = UDim2.new(1, -28, 0, 14)
KeyLabel.Text = "TOGGLE KEYBIND"
KeyLabel.Font = Enum.Font.GothamBold
KeyLabel.TextSize = 11
KeyLabel.TextXAlignment = Enum.TextXAlignment.Left
KeyLabel.TextColor3 = TEXT_DIM
KeyLabel.ZIndex = 51

local KeyFrame = Instance.new("Frame", SettingsPanel)
KeyFrame.Size = UDim2.new(1, -28, 0, 36)
KeyFrame.Position = UDim2.new(0, 14, 0, 124)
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

-- ========================
-- RESET POSITION
-- ========================
local ResetBtn = Instance.new("TextButton", gui)
ResetBtn.Name = "ResetPositionBtn"
ResetBtn.Size = UDim2.new(0, 130, 0, 30)
ResetBtn.Position = UDim2.new(1, -145, 1, -44)
ResetBtn.BackgroundColor3 = Color3.fromRGB(160, 35, 35)
ResetBtn.BorderSizePixel = 0
ResetBtn.Text = "RESET POSITION"
ResetBtn.Font = Enum.Font.GothamBold
ResetBtn.TextSize = 11
ResetBtn.TextColor3 = TEXT_WHITE
ResetBtn.AutoButtonColor = false
ResetBtn.ZIndex = 30
Instance.new("UICorner", ResetBtn).CornerRadius = UDim.new(0, 7)

local ResetStroke = Instance.new("UIStroke", ResetBtn)
ResetStroke.Color = Color3.fromRGB(255, 70, 70)
ResetStroke.Thickness = 1.3
ResetStroke.Transparency = 0.25

-- Logic
local lagging = false
local lagThread
local intensity = 15000
local toggleKey = Enum.KeyCode.G
local toggleKeyName = "G"
local listeningForKey = false

-- Event finder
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

local function tween(obj, props, t)
	TweenService:Create(obj, TweenInfo.new(t or 0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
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
	StatusBtn.Text = "DISABLED"
	StatusBtn.TextColor3 = DISABLED_COL
	tween(Dot, {BackgroundColor3 = Color3.fromRGB(160, 160, 170)}, 0.2)
	tween(StatusStroke, {Color = Color3.fromRGB(60, 70, 90)}, 0.2)
end

local function paintEnabled()
	StatusBtn.Text = "ENABLED"
	StatusBtn.TextColor3 = ENABLED_COL
	tween(Dot, {BackgroundColor3 = Color3.fromRGB(80, 255, 140)}, 0.2)
	tween(StatusStroke, {Color = Color3.fromRGB(60, 180, 100)}, 0.2)
end

local function toggleLag()
	if lagging then
		lagging = false
		if lagThread then pcall(task.cancel, lagThread); lagThread = nil end
		paintDisabled()
		playSfx("Stop")
	else
		if not Event then
			playSfx("Error")
			StatusBtn.Text = "NO EVENT"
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

-- Drag settings panel from its title area
local settingsDragging, settingsDragStart, settingsStartPos
SettingsTitle.InputBegan:Connect(function(input)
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
end)

-- Hover
local function attachHover(btn, normalT)
	normalT = normalT or 0.15
	btn.MouseEnter:Connect(function()
		tween(btn, {BackgroundTransparency = 0}, 0.12)
		playSfx("Hover")
	end)
	btn.MouseLeave:Connect(function()
		tween(btn, {BackgroundTransparency = normalT}, 0.12)
	end)
end

attachHover(SettingsBtn, 0.15)
attachHover(ResetBtn, 0)
attachHover(CloseSettings, 0)

-- Connections
StatusBtn.MouseButton1Click:Connect(function()
	playSfx("Click")
	toggleLag()
end)

SettingsBtn.MouseButton1Click:Connect(function()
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

ResetBtn.MouseButton1Click:Connect(function()
	playSfx("Click")
	tween(Main, {
		Position = UDim2.new(0.5, -DEF_W/2, 0.5, -DEF_H/2)
	}, 0.3)
	task.delay(0.35, saveConfig)
end)

-- Keybind input
UIS.InputBegan:Connect(function(input, gpe)
	if gpe then return end

	if listeningForKey then
		local newKey = nil
		if input.UserInputType == Enum.UserInputType.Keyboard or input.UserInputType.Name:match("Gamepad") then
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

-- Drag main
local dragging, dragStart, startPos
Header.InputBegan:Connect(function(input)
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

task.defer(loadConfig)
paintDisabled()