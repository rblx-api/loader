-- ============================================================
-- GARAMA PACKET LAGGER  PRO
-- Todas las funciones del original + GUI grande
-- Efectos: puntos blancos, brillos, botones 3D, animaciones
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

local CFG_PATH = "GaramaPacketPro_cfg.json"
local CACHE_KEY = "__GaramaPacketProConfig"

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
local initPos = UDim2.new(0.5, -130, 0.28, 0)
if type(cfg.pos) == "table" and #cfg.pos == 4 then
	initPos = UDim2.new(cfg.pos[1], cfg.pos[2], cfg.pos[3], cfg.pos[4])
end
local cframeEnabled = cfg.cframeEnabled == true
local streamerMode = cfg.streamerMode == true
local minimized = cfg.minimized == true
local dragLocked = cfg.dragLocked == true

-- ============================================================
-- PALETA AZUL / NEGRO / BLANCO / GRIS + BRILLOS
-- ============================================================
local C = {
	bg        = Color3.fromRGB(8, 10, 18),
	bg2       = Color3.fromRGB(14, 18, 30),
	panel     = Color3.fromRGB(20, 26, 42),
	input     = Color3.fromRGB(12, 16, 28),
	stroke    = Color3.fromRGB(50, 80, 140),
	accent    = Color3.fromRGB(60, 140, 255),
	accent2   = Color3.fromRGB(130, 200, 255),
	cyan      = Color3.fromRGB(70, 220, 255),
	text      = Color3.fromRGB(245, 248, 255),
	dim       = Color3.fromRGB(140, 160, 190),
	on        = Color3.fromRGB(35, 150, 255),
	off       = Color3.fromRGB(22, 28, 42),
	green     = Color3.fromRGB(50, 230, 140),
	white     = Color3.fromRGB(255, 255, 255),
	black     = Color3.fromRGB(0, 0, 0),
	glow      = Color3.fromRGB(80, 160, 255),
	highlight = Color3.fromRGB(180, 220, 255),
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
		Thickness = thickness or 1.3,
		Transparency = transparency or 0.2,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = o,
	})
end

local function tween(obj, props, time, style, dir)
	return TweenService:Create(obj, TweenInfo.new(time or 0.3, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
end

-- Botón 3D con desvanecido blanco/negro
local function make3DButton(parent, props)
	local btn = New("TextButton", {
		BackgroundColor3 = props.bg or C.panel,
		BorderSizePixel = 0,
		AutoButtonColor = false,
		Text = props.text or "",
		TextSize = props.textSize or 13,
		TextColor3 = props.textColor or C.text,
		Font = props.font or Enum.Font.GothamBlack,
		Position = props.pos,
		Size = props.size,
		ZIndex = props.z or 6,
		Parent = parent,
	})
	corner(btn, props.radius or 8)
	stroke(btn, 1.3, props.strokeColor or C.stroke, 0.25)

	-- Highlight superior (efecto 3D)
	local highlight = New("Frame", {
		Size = UDim2.new(1, -4, 0, math.max(4, props.size.Y.Offset * 0.28)),
		Position = UDim2.fromOffset(2, 2),
		BackgroundColor3 = C.white,
		BackgroundTransparency = 0.82,
		BorderSizePixel = 0,
		ZIndex = btn.ZIndex + 1,
		Parent = btn,
	})
	corner(highlight, (props.radius or 8) - 2)

	-- Sombra inferior
	local shadow = New("Frame", {
		Size = UDim2.new(1, -4, 0, 3),
		Position = UDim2.new(0, 2, 1, -5),
		BackgroundColor3 = C.black,
		BackgroundTransparency = 0.55,
		BorderSizePixel = 0,
		ZIndex = btn.ZIndex + 1,
		Parent = btn,
	})
	corner(shadow, 2)

	return btn, highlight, shadow
end

local function buttonPress(btn)
	local original = btn.Size
	local pressSize = UDim2.new(original.X.Scale, original.X.Offset * 0.93, original.Y.Scale, original.Y.Offset * 0.93)
	tween(btn, {Size = pressSize}, 0.07, Enum.EasingStyle.Quad):Play()
	task.delay(0.07, function()
		tween(btn, {Size = original}, 0.2, Enum.EasingStyle.Back):Play()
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
-- TAMAÑOS MÁS GRANDES
-- ============================================================
local WIDTH    = 260
local HEADER_H = 48
local BODY_H   = 155
local FULL_H   = HEADER_H + BODY_H
local MINI_H   = 105

local gui = New("ScreenGui", {
	Name = "GaramaPacketPro",
	ResetOnSpawn = false,
	DisplayOrder = 2147483000,
	IgnoreGuiInset = true,
})

-- Ventana principal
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
corner(win, 16)
stroke(win, 1.8, C.accent, 0.3)

-- Glow exterior
local outerGlow = New("Frame", {
	Size = UDim2.new(1, 22, 1, 22),
	Position = UDim2.fromOffset(-11, 8),
	BackgroundColor3 = C.glow,
	BackgroundTransparency = 0.9,
	BorderSizePixel = 0,
	ZIndex = 0,
	Parent = win,
})
corner(outerGlow, 22)

-- Contenedor de partículas (puntos blancos)
local particlesFolder = New("Folder", { Name = "Particles", Parent = win })

local function createFloatingDots()
	for i = 1, 18 do
		local dot = New("Frame", {
			Size = UDim2.fromOffset(math.random(2, 4), math.random(2, 4)),
			Position = UDim2.new(math.random(), 0, math.random(), 0),
			BackgroundColor3 = C.white,
			BackgroundTransparency = math.random(40, 75) / 100,
			BorderSizePixel = 0,
			ZIndex = 1,
			Parent = particlesFolder,
		})
		corner(dot, 10)

		-- Movimiento continuo
		task.spawn(function()
			while dot and dot.Parent do
				local target = UDim2.new(
					math.clamp(dot.Position.X.Scale + (math.random() - 0.5) * 0.35, 0.02, 0.98),
					0,
					math.clamp(dot.Position.Y.Scale + (math.random() - 0.5) * 0.4, 0.02, 0.98),
					0
				)
				local t = tween(dot, {
					Position = target,
					BackgroundTransparency = math.random(45, 80) / 100
				}, math.random(25, 55) / 10, Enum.EasingStyle.Sine)
				t:Play()
				t.Completed:Wait()
			end
		end)
	end
end

-- Header
local head = New("Frame", {
	Size = UDim2.new(1, 0, 0, HEADER_H),
	BackgroundColor3 = C.bg2,
	BackgroundTransparency = 0.1,
	BorderSizePixel = 0,
	ZIndex = 3,
	ClipsDescendants = true,
	Parent = win,
})
corner(head, 16)

-- Título grande
local title = New("TextLabel", {
	BackgroundTransparency = 1,
	Text = "GARAMA",
	TextSize = 18,
	TextColor3 = C.accent2,
	Font = Enum.Font.GothamBlack,
	TextXAlignment = Enum.TextXAlignment.Left,
	Position = UDim2.fromOffset(14, 2),
	Size = UDim2.new(0, 140, 0, 26),
	ZIndex = 6,
	Parent = head,
})
New("UIStroke", {
	Color = Color3.fromRGB(0, 50, 120),
	Thickness = 1.3,
	Transparency = 0.35,
	Parent = title,
})

local subtitle = New("TextLabel", {
	BackgroundTransparency = 1,
	Text = "PACKET LAGGER  PRO",
	TextSize = 10,
	TextColor3 = C.dim,
	Font = Enum.Font.GothamBold,
	TextXAlignment = Enum.TextXAlignment.Left,
	Position = UDim2.fromOffset(14, 26),
	Size = UDim2.new(0, 160, 0, 16),
	ZIndex = 6,
	Parent = head,
})

-- Botones del header
local sBtn = make3DButton(head, {
	text = "S",
	textSize = 13,
	textColor = C.accent2,
	pos = UDim2.new(1, -128, 0.5, -13),
	size = UDim2.fromOffset(26, 26),
	radius = 8,
	bg = C.panel,
})

local toggleKey = Enum.KeyCode[initKeyName] or Enum.KeyCode.V
local keyBtn = make3DButton(head, {
	text = toggleKey.Name,
	textSize = 10,
	textColor = C.accent2,
	pos = UDim2.new(1, -98, 0.5, -13),
	size = UDim2.fromOffset(26, 26),
	radius = 8,
	bg = C.panel,
})

local lockBtn = make3DButton(head, {
	text = "🔒",
	textSize = 12,
	textColor = C.accent2,
	pos = UDim2.new(1, -68, 0.5, -13),
	size = UDim2.fromOffset(26, 26),
	radius = 8,
	bg = C.panel,
})

local function refreshDragLock()
	if dragLocked then
		lockBtn.Text = "🔒"
		lockBtn.TextColor3 = C.cyan
		tween(lockBtn, {BackgroundColor3 = Color3.fromRGB(25, 45, 80)}, 0.2):Play()
	else
		lockBtn.Text = "🔓"
		lockBtn.TextColor3 = C.dim
		tween(lockBtn, {BackgroundColor3 = C.panel}, 0.2):Play()
	end
end

lockBtn.Activated:Connect(function()
	buttonPress(lockBtn)
	dragLocked = not dragLocked
	saveCfg("dragLocked", dragLocked)
	refreshDragLock()
end)

local minBtn = make3DButton(head, {
	text = minimized and "▢" or "–",
	textSize = 15,
	textColor = C.accent,
	pos = UDim2.new(1, -38, 0.5, -13),
	size = UDim2.fromOffset(26, 26),
	radius = 8,
	bg = C.panel,
})

-- Línea separadora con brillo
local separator = New("Frame", {
	Position = UDim2.new(0, 12, 0, HEADER_H - 1),
	Size = UDim2.new(1, -24, 0, 2),
	BackgroundColor3 = C.accent,
	BackgroundTransparency = 0.5,
	BorderSizePixel = 0,
	ZIndex = 6,
	Parent = win,
})
local sepGlow = New("Frame", {
	Size = UDim2.new(1, 0, 1, 4),
	Position = UDim2.fromOffset(0, -1),
	BackgroundColor3 = C.cyan,
	BackgroundTransparency = 0.85,
	BorderSizePixel = 0,
	ZIndex = 5,
	Parent = separator,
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

-- POWER row (más grande)
local powerRow = New("Frame", {
	Position = UDim2.fromOffset(12, 12),
	Size = UDim2.new(1, -24, 0, 36),
	BackgroundColor3 = C.panel,
	BackgroundTransparency = 0.15,
	BorderSizePixel = 0,
	ZIndex = 5,
	Parent = body,
})
corner(powerRow, 11)
stroke(powerRow, 1.2, C.stroke, 0.35)

local pwrLabel = New("TextLabel", {
	BackgroundTransparency = 1,
	Text = "POWER",
	TextSize = 12,
	TextColor3 = C.accent2,
	Font = Enum.Font.GothamBlack,
	TextXAlignment = Enum.TextXAlignment.Left,
	Position = UDim2.fromOffset(12, 0),
	Size = UDim2.fromOffset(58, 36),
	ZIndex = 6,
	Parent = powerRow,
})

local minusBtn = make3DButton(powerRow, {
	text = "−",
	textSize = 18,
	textColor = C.accent,
	pos = UDim2.new(0, 70, 0.5, -13),
	size = UDim2.fromOffset(26, 26),
	radius = 7,
	bg = C.bg2,
})

local boxWrap = New("Frame", {
	Position = UDim2.new(0, 102, 0.5, -13),
	Size = UDim2.new(1, -168, 0, 26),
	BackgroundColor3 = C.input,
	BorderSizePixel = 0,
	ZIndex = 6,
	Parent = powerRow,
})
corner(boxWrap, 7)
stroke(boxWrap, 1.2, C.stroke, 0.35)

local box = New("TextBox", {
	Size = UDim2.new(1, -10, 1, 0),
	Position = UDim2.fromOffset(5, 0),
	BackgroundTransparency = 1,
	Text = tostring(initValue),
	PlaceholderText = MIN_V .. " - " .. MAX_V,
	PlaceholderColor3 = C.dim,
	TextColor3 = C.cyan,
	Font = Enum.Font.Code,
	TextSize = 14,
	ClearTextOnFocus = false,
	TextXAlignment = Enum.TextXAlignment.Center,
	ZIndex = 7,
	Parent = boxWrap,
})

local plusBtn = make3DButton(powerRow, {
	text = "+",
	textSize = 18,
	textColor = C.accent,
	pos = UDim2.new(1, -34, 0.5, -13),
	size = UDim2.fromOffset(26, 26),
	radius = 7,
	bg = C.bg2,
})

-- CFRAME row (más grande)
local cfRow = New("Frame", {
	Position = UDim2.fromOffset(12, 56),
	Size = UDim2.new(1, -24, 0, 36),
	BackgroundColor3 = C.panel,
	BackgroundTransparency = 0.15,
	BorderSizePixel = 0,
	ZIndex = 5,
	Parent = body,
})
corner(cfRow, 11)
stroke(cfRow, 1.2, C.stroke, 0.35)

local cfLabel = New("TextLabel", {
	BackgroundTransparency = 1,
	Text = "CFRAME",
	TextSize = 12,
	TextColor3 = C.accent2,
	Font = Enum.Font.GothamBlack,
	TextXAlignment = Enum.TextXAlignment.Left,
	Position = UDim2.fromOffset(12, 0),
	Size = UDim2.fromOffset(62, 36),
	ZIndex = 6,
	Parent = cfRow,
})

local cframeStudsBox = New("TextBox", {
	Name = "CFrameStudsBox",
	Position = UDim2.fromOffset(74, 6),
	Size = UDim2.fromOffset(42, 24),
	BackgroundColor3 = C.input,
	BorderSizePixel = 0,
	ClearTextOnFocus = false,
	Text = tostring(initStuds),
	PlaceholderText = "studs",
	PlaceholderColor3 = C.dim,
	TextColor3 = C.accent2,
	TextSize = 12,
	Font = Enum.Font.Code,
	TextXAlignment = Enum.TextXAlignment.Center,
	ZIndex = 7,
	Parent = cfRow,
})
corner(cframeStudsBox, 6)
stroke(cframeStudsBox, 1, C.stroke, 0.35)

local cframeDelayBox = New("TextBox", {
	Name = "CFrameDelayBox",
	Position = UDim2.fromOffset(122, 6),
	Size = UDim2.fromOffset(44, 24),
	BackgroundColor3 = C.input,
	BorderSizePixel = 0,
	ClearTextOnFocus = false,
	Text = tostring(initDelay),
	PlaceholderText = "delay",
	PlaceholderColor3 = C.dim,
	TextColor3 = C.accent2,
	TextSize = 12,
	Font = Enum.Font.Code,
	TextXAlignment = Enum.TextXAlignment.Center,
	ZIndex = 7,
	Parent = cfRow,
})
corner(cframeDelayBox, 6)
stroke(cframeDelayBox, 1, C.stroke, 0.35)

local cframeToggle = make3DButton(cfRow, {
	text = "OFF",
	textSize = 12,
	textColor = C.text,
	pos = UDim2.new(1, -68, 0.5, -13),
	size = UDim2.fromOffset(56, 26),
	radius = 8,
	bg = C.off,
})

-- Botón principal ON/OFF (grande)
local on = false
local btn = make3DButton(body, {
	text = "OFF",
	textSize = 16,
	textColor = C.text,
	pos = UDim2.fromOffset(12, 104),
	size = UDim2.new(1, -24, 0, 40),
	radius = 12,
	bg = C.off,
	z = 5,
})

-- MINI START
local miniStart = make3DButton(win, {
	text = "START",
	textSize = 17,
	textColor = C.text,
	pos = UDim2.fromOffset(12, HEADER_H + 12),
	size = UDim2.new(1, -24, 0, 42),
	radius = 12,
	bg = C.off,
	z = 5,
})
miniStart.Visible = minimized

-- ============================================================
-- LÓGICA (todas las funciones del original)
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
		tween(sBtn, {BackgroundColor3 = C.accent, TextColor3 = C.white}, 0.28):Play()
	else
		tween(sBtn, {BackgroundColor3 = C.panel, TextColor3 = C.accent2}, 0.28):Play()
	end
	refreshStreamerBoxes()
end

local function paintCFrame()
	if cframeEnabled then
		cframeToggle.Text = "ON"
		tween(cframeToggle, {BackgroundColor3 = C.on}, 0.25):Play()
	else
		cframeToggle.Text = "OFF"
		tween(cframeToggle, {BackgroundColor3 = C.off}, 0.25):Play()
	end
end

local function paintOn()
	if on then
		btn.Text = "ON"
		tween(btn, {BackgroundColor3 = C.on}, 0.28):Play()
		miniStart.Text = "STOP"
		tween(miniStart, {BackgroundColor3 = C.green}, 0.28):Play()
	else
		btn.Text = "OFF"
		tween(btn, {BackgroundColor3 = C.off}, 0.28):Play()
		miniStart.Text = "START"
		tween(miniStart, {BackgroundColor3 = C.off}, 0.28):Play()
	end
end

local function applyMinimized(animated)
	if minimized then
		if animated then
			tween(win, {Size = UDim2.fromOffset(WIDTH, MINI_H)}, 0.38, Enum.EasingStyle.Quint):Play()
			task.delay(0.15, function()
				body.Visible = false
				miniStart.Visible = true
				miniStart.BackgroundTransparency = 1
				tween(miniStart, {BackgroundTransparency = 0}, 0.22):Play()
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
			tween(win, {Size = UDim2.fromOffset(WIDTH, FULL_H)}, 0.4, Enum.EasingStyle.Quint):Play()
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
		tween(win, {
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(WIDTH * 0.88, (minimized and MINI_H or FULL_H) * 0.88)
		}, 0.28):Play()
		task.wait(0.3)
		gui:Destroy()
	end)
	if _G.__PacketLagger == Packet then _G.__PacketLagger = nil end
end

-- INIT
paintStreamer()
paintCFrame()
paintOn()
applyMinimized(false)
refreshDragLock()
gui.Parent = guiParent()

-- Crear puntos flotantes
createFloatingDots()

-- Fade-in de entrada
task.defer(function()
	tween(win, {BackgroundTransparency = 0}, 0.5, Enum.EasingStyle.Quint):Play()
	tween(outerGlow, {BackgroundTransparency = 0.88}, 0.7):Play()
end)

-- Brillo suave del glow exterior (latido)
task.spawn(function()
	while alive and win and win.Parent do
		tween(outerGlow, {BackgroundTransparency = 0.82}, 1.4, Enum.EasingStyle.Sine):Play()
		task.wait(1.4)
		if not alive then break end
		tween(outerGlow, {BackgroundTransparency = 0.92}, 1.4, Enum.EasingStyle.Sine):Play()
		task.wait(1.4)
	end
end)