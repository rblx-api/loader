local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RS = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")

local LP = Players.LocalPlayer
local plr = LP
local CONFIG_FILE = "LuckHub_Settings.json"

local SETTINGS_IMAGES = {"rbxassetid://103567198829422"} -- BACKGROUND PRINCIPAL

-- Colors (Exact Vynx Remake Palette)
local ACCENT      = Color3.fromRGB(255, 105, 180) -- ROSA
local SKY_TEXT    = Color3.fromRGB(255, 180, 215) -- ROSA CLARO
local NAVY        = Color3.fromRGB(24, 10, 18) -- FONDO ROSA OSCURO
local DARK_BOX    = Color3.fromRGB(30, 12, 22)
local CTRL_BG     = Color3.fromRGB(45, 18, 32) -- CAJAS ROSA OSCURO
local AVATAR_BG   = Color3.fromRGB(120, 20, 70) -- ROSA OSCURO
local AVATAR_RING = Color3.fromRGB(255, 105, 180) -- ROSA
local WHITE       = Color3.fromRGB(255, 255, 255)
local DIM         = Color3.fromRGB(200, 160, 180)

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
	s.Transparency = tr or 0.2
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
	l.ZIndex = 3
	l.Parent = parent
	return l
end

local function smallBtn(parent, text, pos, size)
	local b = Instance.new("TextButton")
	b.Size = size or UDim2.fromOffset(22, 22)
	b.Position = pos
	b.BackgroundColor3 = CTRL_BG
	b.BackgroundTransparency = 0.25
	b.Text = text
	b.Font = Enum.Font.GothamBlack
	b.TextSize = 13
	b.TextColor3 = WHITE
	b.AutoButtonColor = false
	b.ZIndex = 4
	b.Parent = parent
	corner(b, 6)
	return b
end

-- Cleanup old instances
pcall(function()
	local pg = LP:FindFirstChild("PlayerGui")
	if pg then
		for _, n in ipairs({"LuckHub", "LuckHub", "BlindPacketLagger"}) do
			local old = pg:FindFirstChild(n)
			if old then old:Destroy() end
		end
	end
	if gethui then
		for _, g in ipairs(gethui():GetChildren()) do
			if g.Name == "LuckHub" or g.Name == "LuckHub" then
				g:Destroy()
			end
		end
	end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "LuckHub"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 999
pcall(function() if gethui then gui.Parent = gethui() end end)
if not gui.Parent then gui.Parent = LP:WaitForChild("PlayerGui") end

-- // BOTON FLOTANTE + LUCK : abre / cierra todo el menu //
local MenuOpen = true
local isLocked = false
local wasLaggingBeforeLock = false
local setLock -- forward: se asigna despues de la logica de lag
local FloatBtn = Instance.new("TextButton")
FloatBtn.Name = "LuckFloatPlus"
FloatBtn.Size = UDim2.fromOffset(58, 58)
FloatBtn.Position = UDim2.new(0.5, -29, 0.5, -29)
FloatBtn.BackgroundColor3 = Color3.fromRGB(255, 105, 180) -- ROSA
FloatBtn.Text = "+"
FloatBtn.Font = Enum.Font.GothamBlack
FloatBtn.TextSize = 32
FloatBtn.TextColor3 = WHITE
FloatBtn.Visible = false
FloatBtn.Active = true
FloatBtn.ZIndex = 999
FloatBtn.Parent = gui
corner(FloatBtn, 29)
stroke(FloatBtn, AVATAR_RING, 2, 0.1)
local SetMenuOpen -- forward declare: se asigna despues de crear Main/Settings/minBtn
FloatBtn.MouseButton1Click:Connect(function() SetMenuOpen(not MenuOpen) end)
-- El boton X del header ahora esconde a flotante + en vez de destruir (asi el + lo reabre)


-- Dimensions
local W = 236
local H = 228
local collapsedH = 106

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(W, H)
Main.Position = UDim2.new(0.5, -W/2, 0.5, -H/2)
Main.BackgroundColor3 = NAVY
Main.BackgroundTransparency = 0.15
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Active = true
Main.Parent = gui
local mainCorner = corner(Main, 14)
stroke(Main, AVATAR_RING, 1.2, 0.45)


local overlay = Instance.new("Frame")
overlay.Size = UDim2.new(1, 0, 1, 0)
overlay.BackgroundColor3 = NAVY
overlay.BackgroundTransparency = 0.78 -- imagen bien visible, solo un velo oscuro suave
overlay.BorderSizePixel = 0
overlay.ZIndex = 1
overlay.Parent = Main
local ovCorner = corner(overlay, 14)

-- // BACKGROUND PRINCIPAL LUCK - imagen 103567198829422 en los 2 menus //
local MainBg = Instance.new("ImageLabel")
MainBg.Name = "MainBg"
MainBg.Size = UDim2.new(1, 0, 1, 0)
MainBg.BackgroundTransparency = 1
MainBg.Image = "rbxassetid://103567198829422"
MainBg.ImageTransparency = 0 -- imagen full
MainBg.ScaleType = Enum.ScaleType.Crop
MainBg.ZIndex = 0
MainBg.Parent = Main
corner(MainBg, 14)
-- Mover overlay encima del fondo
overlay.ZIndex = 1


-- Header
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 50)
header.BackgroundTransparency = 1
header.ZIndex = 5
header.Parent = Main

-- // TEXTO LUCK en el header (el banner no aparecia) //
local HeaderLuck = Instance.new("TextLabel")
HeaderLuck.Name = "HeaderLuck"
HeaderLuck.Size = UDim2.new(1, -122, 0, 42)
HeaderLuck.Position = UDim2.fromOffset(8, 4)
HeaderLuck.BackgroundTransparency = 1
HeaderLuck.Text = "Luck"
HeaderLuck.Font = Enum.Font.GothamBlack
HeaderLuck.TextSize = 28
HeaderLuck.TextColor3 = Color3.fromRGB(0, 0, 0)
HeaderLuck.TextXAlignment = Enum.TextXAlignment.Left
HeaderLuck.TextYAlignment = Enum.TextYAlignment.Center
HeaderLuck.ZIndex = 3
HeaderLuck.Parent = header

local lockBtn  = smallBtn(header, "🔓", UDim2.new(1, -108, 0, 14), UDim2.fromOffset(22, 22))
local gearBtn  = smallBtn(header, "⚙", UDim2.new(1, -82, 0, 14), UDim2.fromOffset(22, 22))
local minBtn   = smallBtn(header, "−", UDim2.new(1, -56, 0, 14), UDim2.fromOffset(22, 22))
local closeBtn = smallBtn(header, "×", UDim2.new(1, -30, 0, 14), UDim2.fromOffset(22, 22))
for _, b in ipairs({lockBtn, gearBtn, minBtn, closeBtn}) do
	b.BackgroundTransparency = 1
end

-- ACTIVATE button
local StartBtn = Instance.new("TextButton")
StartBtn.Position = UDim2.fromOffset(12, 56)
StartBtn.Size = UDim2.new(1, -24, 0, 38)
StartBtn.BackgroundColor3 = DARK_BOX
StartBtn.BackgroundTransparency = 0.25
StartBtn.Text = "ACTIVATE"
StartBtn.Font = Enum.Font.GothamBlack
StartBtn.TextSize = 15
StartBtn.TextColor3 = SKY_TEXT
StartBtn.AutoButtonColor = false
StartBtn.ZIndex = 3
StartBtn.Parent = Main
corner(StartBtn, 10)
stroke(StartBtn, ACCENT, 1, 0.72)

-- Power row
local powerLbl = label(Main, "Power", 14, 110, UDim2.fromOffset(65, 26), 12, WHITE, Enum.Font.GothamBold)

local powerRow = Instance.new("Frame")
powerRow.Size = UDim2.fromOffset(118, 26)
powerRow.Position = UDim2.new(1, -130, 0, 110)
powerRow.BackgroundTransparency = 1
powerRow.ZIndex = 3
powerRow.Parent = Main

local minusBtn = smallBtn(powerRow, "−", UDim2.fromOffset(0, 0), UDim2.fromOffset(26, 26))
minusBtn.BackgroundColor3 = CTRL_BG
minusBtn.BackgroundTransparency = 0.35
stroke(minusBtn, ACCENT, 1, 0.75)

local plusBtn = smallBtn(powerRow, "+", UDim2.new(1, -26, 0, 0), UDim2.fromOffset(26, 26))
plusBtn.BackgroundColor3 = CTRL_BG
plusBtn.BackgroundTransparency = 0.35
stroke(plusBtn, ACCENT, 1, 0.75)

local PowerBox = Instance.new("TextBox")
PowerBox.Position = UDim2.fromOffset(28, 0)
PowerBox.Size = UDim2.new(1, -56, 1, 0)
PowerBox.BackgroundTransparency = 1
PowerBox.Text = "152000"
PowerBox.Font = Enum.Font.GothamBlack
PowerBox.TextSize = 13
PowerBox.TextColor3 = SKY_TEXT
PowerBox.TextXAlignment = Enum.TextXAlignment.Center
PowerBox.ClearTextOnFocus = false
PowerBox.ZIndex = 4
PowerBox.Parent = powerRow

-- Keybind row (Default L)
local keyLbl = label(Main, "Keybind", 14, 148, UDim2.fromOffset(65, 26), 12, WHITE, Enum.Font.GothamBold)

local KeyBtn = Instance.new("TextButton")
KeyBtn.Position = UDim2.new(1, -116, 0, 148)
KeyBtn.Size = UDim2.fromOffset(90, 26)
KeyBtn.BackgroundColor3 = CTRL_BG
KeyBtn.BackgroundTransparency = 0.35
KeyBtn.Text = "L"
KeyBtn.Font = Enum.Font.GothamBlack
KeyBtn.TextSize = 13
KeyBtn.TextColor3 = SKY_TEXT
KeyBtn.AutoButtonColor = false
KeyBtn.ZIndex = 3
KeyBtn.Parent = Main
corner(KeyBtn, 7)
stroke(KeyBtn, ACCENT, 1, 0.75)

-- Thin subtle divider line
local divider = Instance.new("Frame")
divider.Size = UDim2.new(1, -24, 0, 1)
divider.Position = UDim2.fromOffset(12, 184)
divider.BackgroundColor3 = DIM
divider.BackgroundTransparency = 0.85
divider.BorderSizePixel = 0
divider.ZIndex = 3
divider.Parent = Main


-- ===================== SETTINGS MENU =====================
local SW, SH = 236, 392
local Settings = Instance.new("Frame")
Settings.Name = "Settings"
Settings.Size = UDim2.fromOffset(SW, SH)
Settings.BackgroundColor3 = NAVY
Settings.BackgroundTransparency = 0.15
Settings.BorderSizePixel = 0
Settings.Visible = false
Settings.Active = true
Settings.ZIndex = 10
Settings.Parent = gui
corner(Settings, 14)
local SettingsBg = Instance.new("ImageLabel")
SettingsBg.Name = "SettingsBg"
SettingsBg.Size = UDim2.new(1, 0, 1, 0)
SettingsBg.BackgroundTransparency = 1
SettingsBg.Image = "rbxassetid://103567198829422"
SettingsBg.ImageTransparency = 0 -- imagen full
SettingsBg.ScaleType = Enum.ScaleType.Crop
SettingsBg.ZIndex = 0
SettingsBg.Parent = Settings
corner(SettingsBg, 14)

-- SetMenuOpen real (aqui ya existen Main, Settings y minBtn)
SetMenuOpen = function(open)
    MenuOpen = open
    Main.Visible = open
    if Settings then Settings.Visible = false end
    FloatBtn.Visible = not open
end
stroke(Settings, AVATAR_RING, 1.2, 0.45)

local sTitle = label(Settings, "SETTINGS", 14, 12, UDim2.new(1, -60, 0, 16), 13, WHITE, Enum.Font.GothamBlack)
sTitle.ZIndex = 11
local sClose = smallBtn(Settings, "×", UDim2.new(1, -30, 0, 10))
sClose.BackgroundTransparency = 1
sClose.ZIndex = 11



-- // POWER PRESETS LUCK en espacio vacio de Settings //
local presetLbl = label(Settings, "POWER PRESET", 14, 40, UDim2.new(1, -28, 0, 14), 10, DIM)
presetLbl.ZIndex = 11
local LUCK_PRESETS = {
    {name = "LOW", val = 152000},
    {name = "LOW+", val = 200000},
    {name = "MED", val = 250000},
    {name = "HIGH", val = 350000},
}
local presetBtns = {}
-- paintPresetBtns / choosePreset se definen DESPUES de la logica de lag (para que vean intensity real)
local paintPresetBtns
local choosePreset
for i, info in ipairs(LUCK_PRESETS) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(48, 28)
    b.Position = UDim2.fromOffset(14 + (i - 1) * 54, 60)
    b.BackgroundColor3 = CTRL_BG
    b.BackgroundTransparency = 0.15
    b.Text = info.name
    b.Font = Enum.Font.GothamBlack
    b.TextSize = 10
    b.TextColor3 = SKY_TEXT
    b.AutoButtonColor = false
    b.ZIndex = 12
    b.Parent = Settings
    corner(b, 7)
    stroke(b, ACCENT, 1, 0.75)
    presetBtns[i] = {btn = b, val = info.val}
    -- conexion se hace despues de definir choosePreset (abajo)
end
-- Size adjusters
local isCollapsed = false
local function setCornerRadius(r)
	mainCorner.CornerRadius = UDim.new(0, r)
	ovCorner.CornerRadius = UDim.new(0, r)
end

local function applySize()
	Main.Size = UDim2.fromOffset(W, isCollapsed and collapsedH or H)
	setCornerRadius(isCollapsed and 25 or 14)
end

local function sizeRow(y, name, get, set, minV, maxV)
	local l = label(Settings, name, 14, y, UDim2.fromOffset(100, 26), 12, WHITE)
	l.ZIndex = 11
	local row = Instance.new("Frame")
	row.Size = UDim2.fromOffset(110, 26)
	row.Position = UDim2.new(1, -122, 0, y)
	row.BackgroundColor3 = CTRL_BG
	row.BackgroundTransparency = 0.25
	row.ZIndex = 11
	row.Parent = Settings
	corner(row, 7)
	local m = smallBtn(row, "−", UDim2.fromOffset(2, 2)); m.ZIndex = 12; m.BackgroundColor3 = DARK_BOX
	local p = smallBtn(row, "+", UDim2.new(1, -24, 0, 2)); p.ZIndex = 12; p.BackgroundColor3 = DARK_BOX
	local box = Instance.new("TextBox")
	box.Position = UDim2.fromOffset(26, 0)
	box.Size = UDim2.new(1, -52, 1, 0)
	box.BackgroundTransparency = 1
	box.Font = Enum.Font.GothamBlack
	box.TextSize = 13
	box.TextColor3 = SKY_TEXT
	box.ClearTextOnFocus = false
	box.ZIndex = 12
	box.Parent = row
	local function refresh() box.Text = tostring(get()) end
	local function setv(v)
		v = tonumber(v) or get()
		set(math.clamp(math.floor(v), minV, maxV))
		applySize()
		refresh()
	end
	m.MouseButton1Click:Connect(function() setv(get() - 10) end)
	p.MouseButton1Click:Connect(function() setv(get() + 10) end)
	box.FocusLost:Connect(function() setv(box.Text) end)
	refresh()
	return refresh
end

local refreshW = sizeRow(106, "Menu Width",  function() return W end, function(v) W = v end, 220, 500)
local refreshH = sizeRow(140, "Menu Height", function() return H end, function(v) H = v end, 228, 600)

-- ===================== CFRAME SECTION IN SETTINGS =====================
local sDiv = Instance.new("Frame")
sDiv.Size = UDim2.new(1, -28, 0, 1)
sDiv.Position = UDim2.fromOffset(14, 176)
sDiv.BackgroundColor3 = DIM
sDiv.BackgroundTransparency = 0.82
sDiv.BorderSizePixel = 0
sDiv.ZIndex = 11
sDiv.Parent = Settings

local cfHeader = label(Settings, "CFRAME TP", 14, 184, UDim2.new(1, -28, 0, 14), 10, DIM)
cfHeader.ZIndex = 11

-- CFrame Toggle Row
local cframeEnabled = false
local cframeStud = 9 -- LOGICA LUCK: Studs
local cframeTime = 0.1 -- LOGICA LUCK: Delay
local cframeKey = Enum.KeyCode.V
local cframeKeyName = "V"
local listeningForCFrameKey = false

local cfToggleLbl = label(Settings, "CFrame Active", 14, 204, UDim2.fromOffset(120, 22), 12, WHITE)
cfToggleLbl.ZIndex = 11

local cfTrack = Instance.new("TextButton")
cfTrack.Size = UDim2.fromOffset(38, 20)
cfTrack.Position = UDim2.new(1, -52, 0, 205)
cfTrack.BackgroundColor3 = CTRL_BG
cfTrack.BackgroundTransparency = 0.15
cfTrack.Text = ""
cfTrack.AutoButtonColor = false
cfTrack.ZIndex = 11
cfTrack.Parent = Settings
corner(cfTrack, 10)
stroke(cfTrack, ACCENT, 1, 0.75)

local cfKnob = Instance.new("Frame")
cfKnob.Size = UDim2.fromOffset(16, 16)
cfKnob.Position = UDim2.fromOffset(2, 2)
cfKnob.BackgroundColor3 = WHITE
cfKnob.ZIndex = 12
cfKnob.Parent = cfTrack
corner(cfKnob, 8)

local function paintCFrame()
	TweenService:Create(cfKnob, TweenInfo.new(0.15), {
		Position = cframeEnabled and UDim2.fromOffset(20, 2) or UDim2.fromOffset(2, 2)
	}):Play()
	cfTrack.BackgroundColor3 = cframeEnabled and ACCENT or CTRL_BG
end

-- Stud Input Row
local studLbl = label(Settings, "Stud", 14, 236, UDim2.fromOffset(90, 26), 12, WHITE)
studLbl.ZIndex = 11

local studBoxFrame = Instance.new("Frame")
studBoxFrame.Size = UDim2.fromOffset(110, 26)
studBoxFrame.Position = UDim2.new(1, -122, 0, 236)
studBoxFrame.BackgroundColor3 = CTRL_BG
studBoxFrame.BackgroundTransparency = 0.25
studBoxFrame.ZIndex = 11
studBoxFrame.Parent = Settings
corner(studBoxFrame, 7)
stroke(studBoxFrame, ACCENT, 1, 0.75)

local StudBox = Instance.new("TextBox")
StudBox.Size = UDim2.new(1, 0, 1, 0)
StudBox.BackgroundTransparency = 1
StudBox.Text = tostring(cframeStud)
StudBox.Font = Enum.Font.GothamBlack
StudBox.TextSize = 13
StudBox.TextColor3 = SKY_TEXT
StudBox.TextXAlignment = Enum.TextXAlignment.Center
StudBox.ClearTextOnFocus = false
StudBox.ZIndex = 12
StudBox.Parent = studBoxFrame

-- Time Input Row
local timeLbl = label(Settings, "Time (s)", 14, 270, UDim2.fromOffset(90, 26), 12, WHITE)
timeLbl.ZIndex = 11

local timeBoxFrame = Instance.new("Frame")
timeBoxFrame.Size = UDim2.fromOffset(110, 26)
timeBoxFrame.Position = UDim2.new(1, -122, 0, 270)
timeBoxFrame.BackgroundColor3 = CTRL_BG
timeBoxFrame.BackgroundTransparency = 0.25
timeBoxFrame.ZIndex = 11
timeBoxFrame.Parent = Settings
corner(timeBoxFrame, 7)
stroke(timeBoxFrame, ACCENT, 1, 0.75)

local TimeBox = Instance.new("TextBox")
TimeBox.Size = UDim2.new(1, 0, 1, 0)
TimeBox.BackgroundTransparency = 1
TimeBox.Text = tostring(cframeTime)
TimeBox.Font = Enum.Font.GothamBlack
TimeBox.TextSize = 13
TimeBox.TextColor3 = SKY_TEXT
TimeBox.TextXAlignment = Enum.TextXAlignment.Center
TimeBox.ClearTextOnFocus = false
TimeBox.ZIndex = 12
TimeBox.Parent = timeBoxFrame

-- PC Keybind Row for CFrame (Default V)
local cfKeyLbl = label(Settings, "PC Key", 14, 304, UDim2.fromOffset(90, 26), 12, WHITE)
cfKeyLbl.ZIndex = 11

local CFKeyBtn = Instance.new("TextButton")
CFKeyBtn.Size = UDim2.fromOffset(110, 26)
CFKeyBtn.Position = UDim2.new(1, -122, 0, 304)
CFKeyBtn.BackgroundColor3 = CTRL_BG
CFKeyBtn.BackgroundTransparency = 0.35
CFKeyBtn.Text = "V"
CFKeyBtn.Font = Enum.Font.GothamBlack
CFKeyBtn.TextSize = 13
CFKeyBtn.TextColor3 = SKY_TEXT
CFKeyBtn.AutoButtonColor = false
CFKeyBtn.ZIndex = 12
CFKeyBtn.Parent = Settings
corner(CFKeyBtn, 7)
stroke(CFKeyBtn, ACCENT, 1, 0.75)


local function openSettings()
	Settings.Position = UDim2.new(Main.Position.X.Scale, Main.Position.X.Offset + W + 10, Main.Position.Y.Scale, Main.Position.Y.Offset)
	Settings.Visible = not Settings.Visible
end
gearBtn.MouseButton1Click:Connect(openSettings)
lockBtn.MouseButton1Click:Connect(function() setLock(not isLocked) end)
sClose.MouseButton1Click:Connect(function() Settings.Visible = false end)


-- ===================== PACKET LAGGER LOGIC (UNTOUCHED CORE) =====================
local lagging = false
local lagThread = nil
local intensity = 152000 -- LOGICA LUCK: preset por defecto
local toggleKey = Enum.KeyCode.V -- LOGICA LUCK
local toggleKeyName = "V"
local listeningForKey = false
local padKey = Enum.KeyCode.DPadDown -- LOGICA LUCK: pad fijo
local padKeyName = "DPadDown"
local Event

local function setElementsVisible(visible)
	local elements = {powerLbl, powerRow, keyLbl, KeyBtn, divider}
	for _, el in ipairs(elements) do
		el.Visible = visible
	end
end

-- Power libre: cualquier numero 1000 - 1000000
local function clampPower(v)
	v = tonumber(v)
	if not v then return intensity end
	return math.clamp(math.floor(v), 1000, 1000000)
end

local function updatePower()
	intensity = clampPower(PowerBox.Text)
	PowerBox.Text = tostring(intensity)
	pcall(function() paintPresetBtns() end)
end

local function applyKeybind(name)
	toggleKeyName = name or "V"
	local ok, key = pcall(function() return Enum.KeyCode[toggleKeyName] end)
	toggleKey = (ok and key) or Enum.KeyCode.V
	KeyBtn.Text = toggleKeyName
end

local function applyCFrameKeybind(name)
	cframeKeyName = name or "V"
	local ok, key = pcall(function() return Enum.KeyCode[cframeKeyName] end)
	cframeKey = (ok and key) or Enum.KeyCode.V
	CFKeyBtn.Text = cframeKeyName
end

local function updateCFrameInputs()
	local s = tonumber(StudBox.Text)
	if s and s > 0 then
		cframeStud = math.clamp(s, 0.1, 500)
	end
	StudBox.Text = tostring(cframeStud)

	local t = tonumber(TimeBox.Text)
	if t and t >= 0.01 then
		cframeTime = math.clamp(t, 0.01, 60)
	end
	TimeBox.Text = tostring(cframeTime)
end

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

end)

local function paintActivate()
	if lagging then
		StartBtn.Text = "DEACTIVATE"
		StartBtn.BackgroundColor3 = Color3.fromRGB(255, 20, 147) -- MUY ROSA cuando esta activado
		StartBtn.TextColor3 = WHITE
	else
		StartBtn.Text = "ACTIVATE"
		StartBtn.BackgroundColor3 = Color3.fromRGB(255, 105, 180) -- ROSA
		StartBtn.TextColor3 = SKY_TEXT
	end
end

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

-- // CANDADO: si lo activas solo se queda quieto el UI, el script SI se puede activar //
setLock = function(locked)
    isLocked = locked
    if lockBtn then
        lockBtn.Text = locked and "🔒" or "🔓"
        lockBtn.BackgroundColor3 = locked and Color3.fromRGB(255, 20, 147) or CTRL_BG
    end
    -- NO se toca lagging / START: el script sigue funcionando aunque el UI este bloqueado
    saveConfig()
end

-- // PRESETS LOW / LOW+ / MED / HIGH - ahora si ponen el Power //
paintPresetBtns = function()
    for _, info in ipairs(presetBtns) do
        local active = (intensity == info.val)
        info.btn.BackgroundColor3 = active and ACCENT or CTRL_BG
        info.btn.TextColor3 = active and WHITE or SKY_TEXT
    end
end
choosePreset = function(val)
    intensity = clampPower(val)
    PowerBox.Text = tostring(intensity)
    paintPresetBtns()
    if lagging then stopLagging() startLagging() end
    saveConfig()
end
for _, info in ipairs(presetBtns) do
    info.btn.MouseButton1Click:Connect(function() choosePreset(info.val) end)
end
paintPresetBtns()

local function flipLag(state)
	if state then
		startLagging()
	else
		stopLagging()
	end
end


-- ===================== CFRAME TP LOOP =====================
-- Works ONLY when:
-- 1) cframeEnabled is ON
-- 2) Packet Lagger ACTIVATE button is ON (lagging == true)
-- 3) Player is walking (MoveDirection.Magnitude > 0)
task.spawn(function()
	while gui.Parent do
		if cframeEnabled and lagging then
			local char = LP.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if hrp and hum and hum.Health > 0 and hum.MoveDirection.Magnitude > 0.05 then
				local moveDir = hum.MoveDirection.Unit
				hrp.CFrame = hrp.CFrame + (moveDir * cframeStud)
			end
			task.wait(cframeTime)
		else
			task.wait(0.05)
		end
	end
end)

-- ===================== CONFIG SAVE / LOAD =====================
local function saveConfig()
	updatePower()
	updateCFrameInputs()
	pcall(function()
		if writefile then
			writefile(CONFIG_FILE, HttpService:JSONEncode({
				Power = intensity,
				Keybind = toggleKeyName,
				PadKeybind = padKeyName, -- LOGICA LUCK
				CFrameKeybind = cframeKeyName,
				CFrameEnabled = cframeEnabled,
				CFrameStud = cframeStud,
				CFrameTime = cframeTime,
				Width = W,
				Height = H,
				Collapsed = isCollapsed,
				Locked = isLocked,
				MainPosition = {
					XScale = Main.Position.X.Scale,
					XOffset = Main.Position.X.Offset,
					YScale = Main.Position.Y.Scale,
					YOffset = Main.Position.Y.Offset
				},
				SettingsVisible = Settings.Visible
			}))
		end
	end)
end

local function loadConfig()
	if not (readfile and isfile and isfile(CONFIG_FILE)) then return end
	local ok, saved = pcall(function() return HttpService:JSONDecode(readfile(CONFIG_FILE)) end)
	if not (ok and type(saved) == "table") then return end

	if tonumber(saved.Power) then
		intensity = clampPower(saved.Power)
		PowerBox.Text = tostring(intensity)
	end
	if type(saved.Keybind) == "string" and saved.Keybind ~= "" then
		applyKeybind(saved.Keybind)
	end
	if type(saved.CFrameKeybind) == "string" and saved.CFrameKeybind ~= "" then
		applyCFrameKeybind(saved.CFrameKeybind)
	end
	if type(saved.CFrameEnabled) == "boolean" then
		cframeEnabled = saved.CFrameEnabled
		paintCFrame()
	end
	if tonumber(saved.CFrameStud) then
		cframeStud = math.clamp(saved.CFrameStud, 0.1, 500)
		StudBox.Text = tostring(cframeStud)
	end
	if tonumber(saved.CFrameTime) then
		cframeTime = math.clamp(saved.CFrameTime, 0.01, 60)
		TimeBox.Text = tostring(cframeTime)
	end
	if tonumber(saved.Width) then W = math.clamp(saved.Width, 220, 500) end
	if tonumber(saved.Height) then H = math.clamp(saved.Height, 228, 600) end

	if type(saved.Collapsed) == "boolean" then
		isCollapsed = saved.Collapsed
		setElementsVisible(not isCollapsed)
		minBtn.Text = isCollapsed and "+" or "−"
	end

	refreshW(); refreshH(); applySize()

	if type(saved.MainPosition) == "table" then
		local p = saved.MainPosition
		Main.Position = UDim2.new(
			p.XScale or 0.5,
			p.XOffset or -W/2,
			p.YScale or 0.5,
			p.YOffset or -H/2
		)
	end

	Settings.Visible = saved.SettingsVisible == true

end

-- Connections
minusBtn.MouseButton1Click:Connect(function()
	intensity = clampPower(intensity - 1000)
	PowerBox.Text = tostring(intensity)
	saveConfig()
end)

plusBtn.MouseButton1Click:Connect(function()
	intensity = clampPower(intensity + 1000)
	PowerBox.Text = tostring(intensity)
	saveConfig()
end)

PowerBox.FocusLost:Connect(function()
	updatePower()
	saveConfig()
end)

StudBox.FocusLost:Connect(function()
	updateCFrameInputs()
	saveConfig()
end)

TimeBox.FocusLost:Connect(function()
	updateCFrameInputs()
	saveConfig()
end)

StartBtn.MouseButton1Click:Connect(function()
		if lagging then stopLagging() else startLagging() end
end)

KeyBtn.MouseButton1Click:Connect(function()
	listeningForKey = true
	listeningForCFrameKey = false
	KeyBtn.Text = "..."
end)

CFKeyBtn.MouseButton1Click:Connect(function()
	listeningForCFrameKey = true
	listeningForKey = false
	CFKeyBtn.Text = "..."
end)

cfTrack.MouseButton1Click:Connect(function()
	cframeEnabled = not cframeEnabled
	paintCFrame()
	saveConfig()
end)


closeBtn.MouseButton1Click:Connect(function()
	saveConfig()
	SetMenuOpen(false)
end)

-- Minimize
minBtn.MouseButton1Click:Connect(function()
	isCollapsed = not isCollapsed
	if isCollapsed then
		minBtn.Text = "+"
		setElementsVisible(false)
		TweenService:Create(Main, TweenInfo.new(0.22, Enum.EasingStyle.Quad), {
			Size = UDim2.fromOffset(W, collapsedH)
		}):Play()
		TweenService:Create(mainCorner, TweenInfo.new(0.22, Enum.EasingStyle.Quad), {
			CornerRadius = UDim.new(0, 25)
		}):Play()
		TweenService:Create(ovCorner, TweenInfo.new(0.22, Enum.EasingStyle.Quad), {
			CornerRadius = UDim.new(0, 25)
		}):Play()
	else
		minBtn.Text = "−"
		TweenService:Create(Main, TweenInfo.new(0.22, Enum.EasingStyle.Quad), {
			Size = UDim2.fromOffset(W, H)
		}):Play()
		TweenService:Create(mainCorner, TweenInfo.new(0.22, Enum.EasingStyle.Quad), {
			CornerRadius = UDim.new(0, 14)
		}):Play()
		TweenService:Create(ovCorner, TweenInfo.new(0.22, Enum.EasingStyle.Quad), {
			CornerRadius = UDim.new(0, 14)
		}):Play()
		task.delay(0.14, function()
			if not isCollapsed then
				setElementsVisible(true)
			end
		end)
	end
	saveConfig()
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
	if listeningForCFrameKey then
		if input.UserInputType == Enum.UserInputType.Keyboard then
			listeningForCFrameKey = false
			applyCFrameKeybind(input.KeyCode.Name)
			saveConfig()
		end
		return
	end
	if gpe then return end

	-- L (Main Keybind) -> Activates / Deactivates Packet Lagger
	if input.KeyCode == toggleKey then
				if lagging then stopLagging() else startLagging() end
	end

	-- V (CFrame PC Keybind) -> Toggles CFrame Active
	if input.KeyCode == cframeKey then
		cframeEnabled = not cframeEnabled
		paintCFrame()
		saveConfig()
	end
end)

-- Drag System
local function makeDrag(handle, target)
	local dragging, dragStart, startPos
	handle.InputBegan:Connect(function(input)
		if isLocked then return end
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
			target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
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
makeDrag(Settings, Settings)


gui.Destroying:Connect(saveConfig)

loadConfig()
if saved and saved.Locked then pcall(function() setLock(true) end) end
pcall(function() paintPresetBtns() end)
paintActivate()
paintCFrame()