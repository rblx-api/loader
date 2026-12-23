-- ============================================================
-- GARAMA PACKET LAGGER
-- Power editable · CFrame on/off · Minimizar + START · Streamer (S)
-- Estilo: Azul / Negro / Blanco · Animaciones + sombras
-- ============================================================
if _G.__PacketLagger and _G.__PacketLagger.Destroy then
	pcall(_G.__PacketLagger.Destroy)
end

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local MIN_V, MAX_V = 1000, 200000
local NET_INDEX = 806
local DEFAULT_VALUE = 30000
local STEP = 1000

local function getRemote()
	local pk = ReplicatedStorage:FindFirstChild("Packages") or ReplicatedStorage:WaitForChild("Packages", 10)
	if not pk then return nil end
	local net = pk:FindFirstChild("Net") or pk:WaitForChild("Net", 10)
	if not net then return nil end
	local child = net:GetChildren()[NET_INDEX]
	if child and child:IsA("BaseRemoteEvent") then
		return child
	end
	return nil
end

local CFG_PATH = "GaramaPacket_cfg.json"
local CACHE_KEY = "__GaramaPacketSavedConfig"

local function getConfigCache()
	local ok, env = pcall(function()
		if type(getgenv) == "function" then return getgenv() end
		return _G
	end)
	if not ok or type(env) ~= "table" then return nil end
	if type(env[CACHE_KEY]) ~= "table" then env[CACHE_KEY] = {} end
	return env[CACHE_KEY]
end

local function readCfg()
	local data = {}
	local ok, raw = pcall(function()
		if type(readfile) ~= "function" then return nil end
		return readfile(CFG_PATH)
	end)
	if ok and type(raw) == "string" and raw ~= "" then
		local okDecode, decoded = pcall(function()
			return HttpService:JSONDecode(raw)
		end)
		if okDecode and type(decoded) == "table" then data = decoded end
	end
	local cache = getConfigCache()
	if cache then
		for key, value in pairs(cache) do
			data[key] = value
		end
	end
	return data
end

local function saveCfg(key, val)
	local data = readCfg()
	data[key] = val
	local cache = getConfigCache()
	if cache then
		for savedKey, savedValue in pairs(data) do
			cache[savedKey] = savedValue
		end
	end
	local okEncode, encoded = pcall(function()
		return HttpService:JSONEncode(data)
	end)
	if not okEncode then return false end
	if type(writefile) ~= "function" then return false end
	local okWrite = pcall(function()
		writefile(CFG_PATH, encoded)
	end)
	return okWrite == true
end

local cfg = readCfg()
local initValue = math.clamp(tonumber(cfg.value) or DEFAULT_VALUE, MIN_V, MAX_V)
local initStuds = math.clamp(tonumber(cfg.studs) or 8, 0, 100)
local initDelay = math.max(0.01, tonumber(cfg.delay) or 0.1)
local initKeyName = type(cfg.key) == "string" and cfg.key or "V"
local initPos = UDim2.new(0.5, -110, 0.32, 0)
if type(cfg.pos) == "table" and #cfg.pos == 4 then
	initPos = UDim2.new(cfg.pos[1], cfg.pos[2], cfg.pos[3], cfg.pos[4])
end
local cframeEnabled = cfg.cframeEnabled == true
local streamerMode = cfg.streamerMode == true
local minimized = cfg.minimized == true
local dragLocked = cfg.dragLocked == true

-- ============================================================
-- PALETA AZUL / NEGRO / BLANCO / GRIS
-- ============================================================
local C = {
	bg        = Color3.fromRGB(12, 14, 22),
	bg2       = Color3.fromRGB(18, 22, 34),
	panel     = Color3.fromRGB(24, 30, 46),
	input     = Color3.fromRGB(16, 20, 32),
	stroke    = Color3.fromRGB(55, 75, 120),
	accent    = Color3.fromRGB(70, 140, 255),
	accent2   = Color3.fromRGB(140, 200, 255),
	cyan      = Color3.fromRGB(80, 220, 255),
	text      = Color3.fromRGB(240, 245, 255),
	dim       = Color3.fromRGB(150, 165, 190),
	on        = Color3.fromRGB(40, 160, 255),
	off       = Color3.fromRGB(30, 35, 50),
	green     = Color3.fromRGB(60, 220, 140),
	white     = Color3.fromRGB(255, 255, 255),
	black     = Color3.fromRGB(0, 0, 0),
	shadow    = Color3.fromRGB(0, 0, 0),
}

local function New(class, props)
	local o = Instance.new(class)
	for k, v in pairs(props or {}) do o[k] = v end
	return o
end

local function corner(o, r)
	return New("UICorner", { CornerRadius = UDim.new(0, r), Parent = o })
end

local function stroke(o, thickness, color, transparency)
	return New("UIStroke", {
		Color = color or C.stroke,
		Thickness = thickness or 1.2,
		Transparency = transparency or 0.15,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = o,
	})
end

local function softShadow(parent, radius)
	local sh = New("Frame", {
		Name = "SoftShadow",
		Size = UDim2.new(1, 10, 1, 10),
		Position = UDim2.fromOffset(-5, 4),
		BackgroundColor3 = C.shadow,
		BackgroundTransparency = 0.72,
		BorderSizePixel = 0,
		ZIndex = parent.ZIndex - 1,
		Parent = parent.Parent,
	})
	corner(sh, radius or 14)
	return sh
end

local function tween(obj, props, time, style, dir)
	return TweenService:Create(obj, TweenInfo.new(time or 0.28, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
end

local function buttonPress(btn)
	local original = btn.Size
	tween(btn, {Size = UDim2.new(original.X.Scale, original.X.Offset * 0.92, original.Y.Scale, original.Y.Offset * 0.92)}, 0.08, Enum.EasingStyle.Quad):Play()
	task.delay(0.08, function()
		tween(btn, {Size = original}, 0.18, Enum.EasingStyle.Back):Play()
	end)
end

local function guiParent()
	local ok, h = pcall(function() return gethui and gethui() end)
	if ok and h then return h end
	local ok2 = pcall(function() return CoreGui.Name end)
	if ok2 then return CoreGui end
	return LocalPlayer:WaitForChild("PlayerGui")
end

-- ============================================================
-- GUI SIZES
-- ============================================================
local WIDTH    = 220
local HEADER_H = 38
local BODY_H   = 118
local FULL_H   = HEADER_H + BODY_H
local MINI_H   = 86

local gui = New("ScreenGui", {
	Name = "GaramaPacket",
	ResetOnSpawn = false,
	DisplayOrder = 2147483000,
	IgnoreGuiInset = true,
})

-- Main window with fade-in
local win = New("Frame", {
	Position = initPos,
	Size = UDim2.fromOffset(WIDTH, minimized and MINI_H or FULL_H),
	BackgroundColor3 = C.bg,
	BorderSizePixel = 0,
	Active = true,
	Parent = gui,
	ClipsDescendants = true,
	BackgroundTransparency = 1,
})
corner(win, 14)
local winStroke = stroke(win, 1.6, C.accent, 0.35)

-- Soft outer glow/shadow
local outerGlow = New("Frame", {
	Size = UDim2.new(1, 16, 1, 16),
	Position = UDim2.fromOffset(-8, 6),
	BackgroundColor3 = C.accent,
	BackgroundTransparency = 0.88,
	BorderSizePixel = 0,
	ZIndex = 0,
	Parent = win,
})
corner(outerGlow, 18)

-- Header
local head = New("Frame", {
	Size = UDim2.new(1, 0, 0, HEADER_H),
	BackgroundColor3 = C.bg2,
	BackgroundTransparency = 0.15,
	BorderSizePixel = 0,
	ZIndex = 3,
	ClipsDescendants = true,
	Parent = win,
})
corner(head, 14)

-- Title
local title = New("TextLabel", {
	BackgroundTransparency = 1,
	Text = "GARAMA",
	TextSize = 15,
	TextColor3 = C.accent2,
	Font = Enum.Font.GothamBlack,
	TextXAlignment = Enum.TextXAlignment.Left,
	Position = UDim2.fromOffset(12, 0),
	Size = UDim2.new(0, 110, 1, 0),
	ZIndex = 6,
	Parent = head,
})
New("UIStroke", {
	Color = Color3.fromRGB(0, 40, 90),
	Thickness = 1.1,
	Transparency = 0.4,
	Parent = title,
})

local subtitle = New("TextLabel", {
	BackgroundTransparency = 1,
	Text = "PACKET",
	TextSize = 9,
	TextColor3 = C.dim,
	Font = Enum.Font.GothamBold,
	TextXAlignment = Enum.TextXAlignment.Left,
	Position = UDim2.fromOffset(12, 18),
	Size = UDim2.new(0, 80, 0, 14),
	ZIndex = 6,
	Parent = head,
})

-- Streamer (S)
local sBtn = New("TextButton", {
	Name = "StreamerBtn",
	BackgroundColor3 = C.panel,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = "S",
	TextSize = 12,
	TextColor3 = C.accent2,
	Font = Enum.Font.GothamBlack,
	Position = UDim2.new(1, -112, 0.5, -11),
	Size = UDim2.fromOffset(22, 22),
	ZIndex = 7,
	Parent = head,
})
corner(sBtn, 7)
stroke(sBtn, 1, C.stroke, 0.3)

-- Keybind
local toggleKey = Enum.KeyCode[initKeyName] or Enum.KeyCode.V
local keyBtn = New("TextButton", {
	BackgroundColor3 = C.panel,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = toggleKey.Name,
	TextSize = 9,
	TextColor3 = C.accent2,
	Font = Enum.Font.GothamBlack,
	Position = UDim2.new(1, -86, 0.5, -11),
	Size = UDim2.fromOffset(22, 22),
	ZIndex = 7,
	Parent = head,
})
corner(keyBtn, 7)
stroke(keyBtn, 1, C.stroke, 0.3)

-- Lock (drag)
local lockBtn = New("TextButton", {
	Name = "DragLockButton",
	BackgroundColor3 = C.panel,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = "🔒",
	TextSize = 11,
	TextColor3 = C.accent2,
	Position = UDim2.new(1, -60, 0.5, -11),
	Size = UDim2.fromOffset(22, 22),
	ZIndex = 7,
	Parent = head,
})
corner(lockBtn, 7)
stroke(lockBtn, 1, C.stroke, 0.3)

local function refreshDragLock()
	if dragLocked then
		lockBtn.Text = "🔒"
		lockBtn.TextColor3 = C.cyan
		lockBtn.BackgroundColor3 = Color3.fromRGB(30, 50, 80)
	else
		lockBtn.Text = "🔓"
		lockBtn.TextColor3 = C.dim
		lockBtn.BackgroundColor3 = C.panel
	end
end

lockBtn.Activated:Connect(function()
	buttonPress(lockBtn)
	dragLocked = not dragLocked
	saveCfg("dragLocked", dragLocked)
	refreshDragLock()
end)

-- Minimize
local minBtn = New("TextButton", {
	BackgroundColor3 = C.panel,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = minimized and "▢" or "–",
	TextSize = 14,
	TextColor3 = C.accent,
	Font = Enum.Font.GothamBold,
	Position = UDim2.new(1, -34, 0.5, -11),
	Size = UDim2.fromOffset(22, 22),
	ZIndex = 7,
	Parent = head,
})
corner(minBtn, 7)
stroke(minBtn, 1, C.stroke, 0.3)

-- Separator line
local separator = New("Frame", {
	Position = UDim2.new(0, 10, 0, HEADER_H - 1),
	Size = UDim2.new(1, -20, 0, 1),
	BackgroundColor3 = C.accent,
	BackgroundTransparency = 0.65,
	BorderSizePixel = 0,
	ZIndex = 6,
	Parent = win,
})

-- BODY
local body = New("Frame", {
	Position = UDim2.fromOffset(0, HEADER_H),
	Size = UDim2.new(1, 0, 0, BODY_H),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ZIndex = 2,
	Visible = not minimized,
	Parent = win,
})

-- POWER row
local powerRow = New("Frame", {
	Position = UDim2.fromOffset(10, 8),
	Size = UDim2.new(1, -20, 0, 28),
	BackgroundColor3 = C.panel,
	BackgroundTransparency = 0.2,
	BorderSizePixel = 0,
	ZIndex = 5,
	Parent = body,
})
corner(powerRow, 9)
stroke(powerRow, 1, C.stroke, 0.4)

local pwrLabel = New("TextLabel", {
	BackgroundTransparency = 1,
	Text = "POWER",
	TextSize = 10,
	TextColor3 = C.accent2,
	Font = Enum.Font.GothamBlack,
	TextXAlignment = Enum.TextXAlignment.Left,
	Position = UDim2.fromOffset(9, 0),
	Size = UDim2.fromOffset(48, 28),
	ZIndex = 6,
	Parent = powerRow,
})

local minusBtn = New("TextButton", {
	BackgroundColor3 = C.bg2,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = "−",
	TextSize = 16,
	TextColor3 = C.accent,
	Font = Enum.Font.GothamBold,
	Position = UDim2.new(0, 56, 0.5, -11),
	Size = UDim2.fromOffset(22, 22),
	ZIndex = 6,
	Parent = powerRow,
})
corner(minusBtn, 6)
stroke(minusBtn, 1, C.stroke, 0.35)

local boxWrap = New("Frame", {
	Position = UDim2.new(0, 82, 0.5, -11),
	Size = UDim2.new(1, -138, 0, 22),
	BackgroundColor3 = C.input,
	BorderSizePixel = 0,
	ZIndex = 6,
	Parent = powerRow,
})
corner(boxWrap, 6)
stroke(boxWrap, 1, C.stroke, 0.4)

local box = New("TextBox", {
	Size = UDim2.new(1, -8, 1, 0),
	Position = UDim2.fromOffset(4, 0),
	BackgroundTransparency = 1,
	Text = tostring(initValue),
	PlaceholderText = MIN_V .. " - " .. MAX_V,
	PlaceholderColor3 = C.dim,
	TextColor3 = C.cyan,
	Font = Enum.Font.Code,
	TextSize = 12,
	ClearTextOnFocus = false,
	TextXAlignment = Enum.TextXAlignment.Center,
	ZIndex = 7,
	Parent = boxWrap,
})

local plusBtn = New("TextButton", {
	BackgroundColor3 = C.bg2,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = "+",
	TextSize = 16,
	TextColor3 = C.accent,
	Font = Enum.Font.GothamBold,
	Position = UDim2.new(1, -28, 0.5, -11),
	Size = UDim2.fromOffset(22, 22),
	ZIndex = 6,
	Parent = powerRow,
})
corner(plusBtn, 6)
stroke(plusBtn, 1, C.stroke, 0.35)

-- CFRAME row
local cfRow = New("Frame", {
	Position = UDim2.fromOffset(10, 42),
	Size = UDim2.new(1, -20, 0, 28),
	BackgroundColor3 = C.panel,
	BackgroundTransparency = 0.2,
	BorderSizePixel = 0,
	ZIndex = 5,
	Parent = body,
})
corner(cfRow, 9)
stroke(cfRow, 1, C.stroke, 0.4)

local cfLabel = New("TextLabel", {
	BackgroundTransparency = 1,
	Text = "CFRAME",
	TextSize = 10,
	TextColor3 = C.accent2,
	Font = Enum.Font.GothamBlack,
	TextXAlignment = Enum.TextXAlignment.Left,
	Position = UDim2.fromOffset(9, 0),
	Size = UDim2.fromOffset(52, 28),
	ZIndex = 6,
	Parent = cfRow,
})

local cframeStudsBox = New("TextBox", {
	Name = "CFrameStudsBox",
	Position = UDim2.fromOffset(60, 4),
	Size = UDim2.fromOffset(36, 20),
	BackgroundColor3 = C.input,
	BorderSizePixel = 0,
	ClearTextOnFocus = false,
	Text = tostring(initStuds),
	PlaceholderText = "studs",
	PlaceholderColor3 = C.dim,
	TextColor3 = C.accent2,
	TextSize = 11,
	Font = Enum.Font.Code,
	TextXAlignment = Enum.TextXAlignment.Center,
	ZIndex = 7,
	Parent = cfRow,
})
corner(cframeStudsBox, 5)
stroke(cframeStudsBox, 1, C.stroke, 0.4)

local cframeDelayBox = New("TextBox", {
	Name = "CFrameDelayBox",
	Position = UDim2.fromOffset(100, 4),
	Size = UDim2.fromOffset(38, 20),
	BackgroundColor3 = C.input,
	BorderSizePixel = 0,
	ClearTextOnFocus = false,
	Text = tostring(initDelay),
	PlaceholderText = "delay",
	PlaceholderColor3 = C.dim,
	TextColor3 = C.accent2,
	TextSize = 11,
	Font = Enum.Font.Code,
	TextXAlignment = Enum.TextXAlignment.Center,
	ZIndex = 7,
	Parent = cfRow,
})
corner(cframeDelayBox, 5)
stroke(cframeDelayBox, 1, C.stroke, 0.4)

local cframeToggle = New("TextButton", {
	Position = UDim2.new(1, -56, 0.5, -11),
	Size = UDim2.fromOffset(48, 22),
	BackgroundColor3 = C.off,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = "OFF",
	TextSize = 11,
	TextColor3 = C.text,
	Font = Enum.Font.GothamBlack,
	ZIndex = 7,
	Parent = cfRow,
})
corner(cframeToggle, 7)
local cframeToggleStroke = stroke(cframeToggle, 1.2, C.stroke, 0.3)

-- Main ON/OFF button
local on = false
local btn = New("TextButton", {
	Position = UDim2.fromOffset(10, 78),
	Size = UDim2.new(1, -20, 0, 32),
	AutoButtonColor = false,
	Text = "OFF",
	TextSize = 14,
	TextColor3 = C.text,
	Font = Enum.Font.GothamBlack,
	BackgroundColor3 = C.off,
	BorderSizePixel = 0,
	ZIndex = 5,
	Parent = body,
})
corner(btn, 10)
local btnStroke = stroke(btn, 1.4, C.stroke, 0.25)

-- MINI START
local miniStart = New("TextButton", {
	Position = UDim2.fromOffset(10, HEADER_H + 8),
	Size = UDim2.new(1, -20, 0, 36),
	AutoButtonColor = false,
	Text = "START",
	TextSize = 15,
	TextColor3 = C.text,
	Font = Enum.Font.GothamBlack,
	BackgroundColor3 = C.off,
	BorderSizePixel = 0,
	ZIndex = 5,
	Visible = minimized,
	Parent = win,
})
corner(miniStart, 10)
local miniStroke = stroke(miniStart, 1.4, C.stroke, 0.25)

-- ============================================================
-- LOGIC
-- ============================================================
local Packet = { value = initValue, remote = nil }
_G.__PacketLagger = Packet
local alive = true
local fireserving = false
local fireThread = nil
local cframeThread = nil
local studsValue = initStuds
local delayValue = initDelay

local function maskText(real)
	if streamerMode then return "•••" end
	return tostring(real)
end

local function refreshStreamerBoxes()
	if box:IsFocused() then return end
	box.Text = maskText(Packet.value)
	if not cframeStudsBox:IsFocused() then
		cframeStudsBox.Text = maskText(studsValue)
	end
	if not cframeDelayBox:IsFocused() then
		cframeDelayBox.Text = maskText(delayValue)
	end
end

local function paintStreamer()
	if streamerMode then
		tween(sBtn, {BackgroundColor3 = C.accent, TextColor3 = C.white}, 0.25):Play()
	else
		tween(sBtn, {BackgroundColor3 = C.panel, TextColor3 = C.accent2}, 0.25):Play()
	end
	refreshStreamerBoxes()
end

local function paintCFrame()
	if cframeEnabled then
		cframeToggle.Text = "ON"
		tween(cframeToggle, {BackgroundColor3 = C.on}, 0.22):Play()
		cframeToggleStroke.Color = C.cyan
	else
		cframeToggle.Text = "OFF"
		tween(cframeToggle, {BackgroundColor3 = C.off}, 0.22):Play()
		cframeToggleStroke.Color = C.stroke
	end
end

local function paintOn()
	if on then
		btn.Text = "ON"
		tween(btn, {BackgroundColor3 = C.on}, 0.25):Play()
		btnStroke.Color = C.cyan
		miniStart.Text = "STOP"
		tween(miniStart, {BackgroundColor3 = C.green}, 0.25):Play()
		miniStroke.Color = C.green
	else
		btn.Text = "OFF"
		tween(btn, {BackgroundColor3 = C.off}, 0.25):Play()
		btnStroke.Color = C.stroke
		miniStart.Text = "START"
		tween(miniStart, {BackgroundColor3 = C.off}, 0.25):Play()
		miniStroke.Color = C.stroke
	end
end

local function applyMinimized(animated)
	if minimized then
		if animated then
			tween(win, {Size = UDim2.fromOffset(WIDTH, MINI_H)}, 0.32, Enum.EasingStyle.Quint):Play()
			task.delay(0.12, function()
				body.Visible = false
				miniStart.Visible = true
				miniStart.BackgroundTransparency = 1
				tween(miniStart, {BackgroundTransparency = 0}, 0.2):Play()
			end)
		else
			win.Size = UDim2.fromOffset(WIDTH, MINI_H)
			body.Visible = false
			miniStart.Visible = true
		end
		minBtn.Text = "▢"
	else
		miniStart.Visible = false
		body.Visible = true
		if animated then
			tween(win, {Size = UDim2.fromOffset(WIDTH, FULL_H)}, 0.34, Enum.EasingStyle.Quint):Play()
		else
			win.Size = UDim2.fromOffset(WIDTH, FULL_H)
		end
		minBtn.Text = "–"
	end
end

local function stopLuckMovement()
	if cframeThread then
		pcall(task.cancel, cframeThread)
		cframeThread = nil
	end
end

local function startLuckMovement()
	stopLuckMovement()
	if not cframeEnabled then return end
	cframeThread = task.spawn(function()
		while alive and on do
			local char = LocalPlayer.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if hrp and hum and hum.Health > 0 and hum.MoveDirection.Magnitude > 0 then
				pcall(function()
					hrp.CFrame = hrp.CFrame + hum.MoveDirection.Unit * studsValue
				end)
			end
			task.wait(delayValue)
		end
	end)
end

local function stopFireServer()
	if not fireserving then return end
	fireserving = false
	stopLuckMovement()
	if fireThread then
		pcall(task.cancel, fireThread)
		fireThread = nil
	end
end

local function startFireServer()
	if fireserving then return end
	local remote = Packet.remote
	if not remote then return end
	fireserving = true
	startLuckMovement()
	local payload = table.create(Packet.value, function() end)
	fireThread = task.spawn(function()
		while fireserving and alive do
			pcall(function() remote:FireServer(payload) end)
			task.wait(0.05)
		end
	end)
end

local function readValue()
	local n = tonumber((box.Text:gsub("[^%d]", "")))
	n = math.clamp(math.floor(n or Packet.value or DEFAULT_VALUE), MIN_V, MAX_V)
	Packet.value = n
	box.Text = maskText(n)
	return n
end

local function setOn(v)
	on = v and true or false
	if on then
		if not streamerMode then readValue() end
		if not Packet.remote then
			Packet.remote = getRemote()
		end
		if not alive then return end
		if Packet.remote then
			startFireServer()
		else
			on = false
		end
	else
		stopFireServer()
	end
	paintOn()
end

local function saveCFrameSetting(name, text, fallback)
	local value = tonumber((text or ""):gsub("[^%d%.%-]", ""))
	if name == "studs" then
		studsValue = math.clamp(value or fallback or 8, 0, 100)
		cframeStudsBox.Text = maskText(studsValue)
		saveCfg("studs", studsValue)
	elseif name == "delay" then
		delayValue = math.max(0.01, value or fallback or 0.1)
		cframeDelayBox.Text = maskText(delayValue)
		saveCfg("delay", delayValue)
	end
end

-- Events
sBtn.MouseButton1Click:Connect(function()
	buttonPress(sBtn)
	streamerMode = not streamerMode
	saveCfg("streamerMode", streamerMode)
	paintStreamer()
end)

cframeToggle.MouseButton1Click:Connect(function()
	buttonPress(cframeToggle)
	cframeEnabled = not cframeEnabled
	saveCfg("cframeEnabled", cframeEnabled)
	paintCFrame()
	if on then
		if cframeEnabled then startLuckMovement() else stopLuckMovement() end
	end
end)

btn.MouseButton1Click:Connect(function()
	buttonPress(btn)
	setOn(not on)
end)
miniStart.MouseButton1Click:Connect(function()
	buttonPress(miniStart)
	setOn(not on)
end)

minBtn.MouseButton1Click:Connect(function()
	buttonPress(minBtn)
	minimized = not minimized
	saveCfg("minimized", minimized)
	applyMinimized(true)
end)

minusBtn.MouseButton1Click:Connect(function()
	buttonPress(minusBtn)
	local n = math.clamp(Packet.value - STEP, MIN_V, MAX_V)
	Packet.value = n
	box.Text = maskText(n)
	saveCfg("value", n)
	if fireserving then stopFireServer() startFireServer() end
end)

plusBtn.MouseButton1Click:Connect(function()
	buttonPress(plusBtn)
	local n = math.clamp(Packet.value + STEP, MIN_V, MAX_V)
	Packet.value = n
	box.Text = maskText(n)
	saveCfg("value", n)
	if fireserving then stopFireServer() startFireServer() end
end)

box.FocusLost:Connect(function()
	readValue()
	saveCfg("value", Packet.value)
end)
box.Focused:Connect(function()
	box.Text = tostring(Packet.value)
end)

cframeStudsBox.FocusLost:Connect(function()
	saveCFrameSetting("studs", cframeStudsBox.Text, studsValue)
end)
cframeDelayBox.FocusLost:Connect(function()
	saveCFrameSetting("delay", cframeDelayBox.Text, delayValue)
end)
cframeStudsBox.Focused:Connect(function()
	cframeStudsBox.Text = tostring(studsValue)
end)
cframeDelayBox.Focused:Connect(function()
	cframeDelayBox.Text = tostring(delayValue)
end)

-- KEYBIND
local listeningForInput = false
keyBtn.MouseButton1Click:Connect(function()
	if listeningForInput then return end
	buttonPress(keyBtn)
	listeningForInput = true
	keyBtn.Text = "?"
	tween(keyBtn, {BackgroundColor3 = C.accent, TextColor3 = C.white}, 0.2):Play()
end)

UserInputService.InputBegan:Connect(function(input, gp)
	if listeningForInput then
		if gp then return end
		if input.KeyCode and input.KeyCode ~= Enum.KeyCode.Unknown then
			toggleKey = input.KeyCode
			listeningForInput = false
			tween(keyBtn, {BackgroundColor3 = C.panel, TextColor3 = C.accent2}, 0.2):Play()
			keyBtn.Text = toggleKey.Name
			saveCfg("key", toggleKey.Name)
		end
		return
	end
	if gp or UserInputService:GetFocusedTextBox() then return end
	if input.KeyCode == toggleKey then
		setOn(not on)
	end
end)

-- DRAG
local globalConns = {}
do
	local dragging, startPos, startMouse
	local function startDrag(i)
		if dragLocked then return end
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging, startPos, startMouse = true, win.Position, i.Position
		end
	end
	for _, t in ipairs({ head, body, powerRow, cfRow, miniStart, title }) do
		pcall(function() t.InputBegan:Connect(startDrag) end)
	end
	globalConns[#globalConns + 1] = UserInputService.InputChanged:Connect(function(i)
		if dragging and not dragLocked and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - startMouse
			win.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
	globalConns[#globalConns + 1] = UserInputService.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			if dragging then
				saveCfg("pos", { win.Position.X.Scale, win.Position.X.Offset, win.Position.Y.Scale, win.Position.Y.Offset })
			end
			dragging = false
		end
	end)
end

task.spawn(function()
	local r = getRemote()
	if alive and r then Packet.remote = r end
end)

function Packet.Destroy()
	alive = false
	stopFireServer()
	stopLuckMovement()
	for _, c in ipairs(globalConns) do
		pcall(function() c:Disconnect() end)
	end
	table.clear(globalConns)
	pcall(function()
		tween(win, {BackgroundTransparency = 1, Size = UDim2.fromOffset(WIDTH * 0.85, (minimized and MINI_H or FULL_H) * 0.85)}, 0.25):Play()
		task.wait(0.26)
		gui:Destroy()
	end)
	if _G.__PacketLagger == Packet then _G.__PacketLagger = nil end
end

-- INIT + entrada suave
paintStreamer()
paintCFrame()
paintOn()
applyMinimized(false)
refreshDragLock()
gui.Parent = guiParent()

-- Fade in al abrir
task.defer(function()
	tween(win, {BackgroundTransparency = 0}, 0.45, Enum.EasingStyle.Quint):Play()
	tween(outerGlow, {BackgroundTransparency = 0.88}, 0.6):Play()
end)