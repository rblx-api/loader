-- ============================================================
-- Y/OUT PACKET LAGGER
-- Power editable · CFrame on/off · Minimizar + START · Streamer (S)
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

local CFG_PATH = "LuckYoutPacket_cfg.json"
local CACHE_KEY = "__YPacketSavedConfig"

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
local initPos = UDim2.new(0.5, -100, 0.35, 0)
if type(cfg.pos) == "table" and #cfg.pos == 4 then
	initPos = UDim2.new(cfg.pos[1], cfg.pos[2], cfg.pos[3], cfg.pos[4])
end
local cframeEnabled = cfg.cframeEnabled == true
local streamerMode = cfg.streamerMode == true
local minimized = cfg.minimized == true
local dragLocked = cfg.dragLocked == true

-- ============================================================
-- PALETA ROJA
-- ============================================================
local C = {
	bg      = Color3.fromRGB(255, 255, 255),
	bg2     = Color3.fromRGB(60, 35, 35),
	input   = Color3.fromRGB(45, 30, 30),
	panel   = Color3.fromRGB(70, 40, 40),
	stroke  = Color3.fromRGB(140, 60, 60),
	accent  = Color3.fromRGB(255, 90, 90),
	accent2 = Color3.fromRGB(255, 180, 180),
	text    = Color3.fromRGB(255, 255, 255),
	dim     = Color3.fromRGB(220, 190, 190),
	on      = Color3.fromRGB(220, 60, 60),
	off     = Color3.fromRGB(50, 25, 25),
	black   = Color3.fromRGB(0, 0, 0),
	green   = Color3.fromRGB(80, 220, 120),
}

local function New(class, props)
	local o = Instance.new(class)
	for k, v in pairs(props or {}) do o[k] = v end
	return o
end

local function corner(o, r)
	return New("UICorner", { CornerRadius = UDim.new(0, r), Parent = o })
end

local function strokeText(o, thickness, color)
	New("UIStroke", {
		Color = color or Color3.fromRGB(0, 0, 0),
		Thickness = thickness or 1.5,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
		Parent = o,
	})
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
local WIDTH    = 200
local HEADER_H = 34
local BODY_H   = 102
local FULL_H   = HEADER_H + BODY_H
local MINI_H   = 80

local gui = New("ScreenGui", {
	Name = "YoutPacket",
	ResetOnSpawn = false,
	DisplayOrder = 2147483000,
	IgnoreGuiInset = true,
})

local win = New("Frame", {
	Position = initPos,
	Size = UDim2.fromOffset(WIDTH, minimized and MINI_H or FULL_H),
	BackgroundColor3 = C.bg,
	BorderSizePixel = 0,
	Active = true,
	Parent = gui,
	ClipsDescendants = true,
})
corner(win, 10)

local bgImage = New("ImageLabel", {
	Visible = true,
	Size = UDim2.fromScale(1, 1),
	Position = UDim2.fromOffset(0, 0),
	BackgroundTransparency = 1,
	Image = "rbxassetid://138717336535622",
	ImageTransparency = 0,
	ScaleType = Enum.ScaleType.Crop,
	ZIndex = 1,
	Parent = win,
})
corner(bgImage, 10)

local innerBorder = New("Frame", {
	Size = UDim2.new(1, -4, 1, -4),
	Position = UDim2.fromOffset(2, 2),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ZIndex = 0,
	Parent = win,
})
New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = innerBorder })
corner(innerBorder, 9)

-- HEADER
local head = New("Frame", {
	Size = UDim2.new(1, 0, 0, HEADER_H),
	BackgroundColor3 = C.bg2,
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ZIndex = 2,
	ClipsDescendants = true,
	Parent = win,
})
corner(head, 10)

local logo = New("ImageLabel", {
	Size = UDim2.fromOffset(135, 30),
	Position = UDim2.fromOffset(-10, 2),
	BackgroundTransparency = 1,
	Image = "rbxassetid://114834610047202",
	ScaleType = Enum.ScaleType.Fit,
	ZIndex = 6,
	Parent = head,
})

-- Streamer (S)
local sBtn = New("TextButton", {
	Name = "StreamerBtn",
	BackgroundColor3 = C.panel,
	BackgroundTransparency = 0.1,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = "S",
	TextSize = 11,
	TextColor3 = C.accent2,
	Font = Enum.Font.GothamBlack,
	Position = UDim2.new(1, -102, 0.5, -10),
	Size = UDim2.fromOffset(20, 20),
	ZIndex = 7,
	Parent = head,
})
corner(sBtn, 5)
local sStroke = New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = sBtn })

-- Keybind
local toggleKey = Enum.KeyCode[initKeyName] or Enum.KeyCode.V
local keyBtn = New("TextButton", {
	BackgroundColor3 = C.bg2,
	BackgroundTransparency = 0.1,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = toggleKey.Name,
	TextSize = 7,
	TextColor3 = C.accent2,
	Font = Enum.Font.GothamBlack,
	Position = UDim2.new(1, -78, 0.5, -10),
	Size = UDim2.fromOffset(20, 20),
	ZIndex = 7,
	Parent = head,
})
corner(keyBtn, 5)
strokeText(keyBtn, 1)

-- Lock (drag)
local lockBtn = New("TextButton", {
	Name = "DragLockButton",
	BackgroundColor3 = C.panel,
	BackgroundTransparency = 0.1,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = "",
	Position = UDim2.new(1, -54, 0.5, -10),
	Size = UDim2.fromOffset(20, 20),
	ZIndex = 7,
	Parent = head,
})
corner(lockBtn, 6)
local lockShackle = New("Frame", {
	Name = "LockShackle",
	Position = UDim2.fromOffset(6, 3),
	Size = UDim2.fromOffset(8, 10),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ZIndex = 8,
	Parent = lockBtn,
})
corner(lockShackle, 6)
local lockShackleStroke = New("UIStroke", { Color = C.accent, Thickness = 1.5, Parent = lockShackle })
local lockBody = New("Frame", {
	Name = "LockBody",
	Position = UDim2.fromOffset(4, 10),
	Size = UDim2.fromOffset(12, 7),
	BackgroundColor3 = C.accent,
	BorderSizePixel = 0,
	ZIndex = 9,
	Parent = lockBtn,
})
corner(lockBody, 3)
local lockBodyStroke = New("UIStroke", { Color = C.accent2, Thickness = 0.8, Parent = lockBody })
local lockKeyhole = New("Frame", {
	Name = "LockKeyhole",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.38, 0),
	Size = UDim2.fromOffset(3, 3),
	BackgroundColor3 = C.bg,
	BorderSizePixel = 0,
	ZIndex = 10,
	Parent = lockBody,
})
corner(lockKeyhole, 2)
local lockKeyholeStem = New("Frame", {
	Name = "LockKeyholeStem",
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0.38, 1),
	Size = UDim2.fromOffset(2, 2),
	BackgroundColor3 = C.bg,
	BorderSizePixel = 0,
	ZIndex = 10,
	Parent = lockBody,
})
corner(lockKeyholeStem, 1)

local function refreshDragLock()
	lockBody.BackgroundColor3 = dragLocked and C.accent or C.accent2
	lockBodyStroke.Color = dragLocked and C.accent2 or C.accent
	lockShackleStroke.Color = dragLocked and C.accent or C.accent2
	lockShackle.Position = dragLocked and UDim2.fromOffset(6, 3) or UDim2.fromOffset(9, 2)
end
lockBtn.Activated:Connect(function()
	dragLocked = not dragLocked
	saveCfg("dragLocked", dragLocked)
	refreshDragLock()
end)

-- Minimize
local minBtn = New("TextButton", {
	BackgroundColor3 = C.panel,
	BackgroundTransparency = 0.1,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = minimized and "+" or "–",
	TextSize = 14,
	TextColor3 = C.accent,
	Font = Enum.Font.GothamBold,
	Position = UDim2.new(1, -30, 0.5, -10),
	Size = UDim2.fromOffset(20, 20),
	ZIndex = 7,
	Parent = head,
})
corner(minBtn, 6)

local separator = New("Frame", {
	Position = UDim2.new(0, 10, 0, HEADER_H),
	Size = UDim2.new(1, -20, 0, 1),
	BackgroundColor3 = C.stroke,
	BorderSizePixel = 0,
	ZIndex = 6,
	Parent = win,
})

-- BODY (expanded)
local body = New("Frame", {
	Position = UDim2.fromOffset(0, HEADER_H),
	Size = UDim2.new(1, 0, 0, BODY_H),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ZIndex = 2,
	Visible = not minimized,
	Parent = win,
})

-- POWER editable
local powerRow = New("Frame", {
	Position = UDim2.fromOffset(8, 6),
	Size = UDim2.new(1, -16, 0, 26),
	BackgroundColor3 = C.panel,
	BackgroundTransparency = 0.12,
	BorderSizePixel = 0,
	ZIndex = 5,
	Parent = body,
})
corner(powerRow, 7)
New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = powerRow })

local pwrLabel = New("TextLabel", {
	BackgroundTransparency = 1,
	Text = "POWER",
	TextSize = 10,
	TextColor3 = C.accent2,
	Font = Enum.Font.GothamBlack,
	TextXAlignment = Enum.TextXAlignment.Left,
	Position = UDim2.fromOffset(8, 0),
	Size = UDim2.fromOffset(44, 28),
	ZIndex = 6,
	Parent = powerRow,
})
strokeText(pwrLabel, 1.2)

local minusBtn = New("TextButton", {
	BackgroundColor3 = C.bg2,
	BackgroundTransparency = 0.1,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = "–",
	TextSize = 15,
	TextColor3 = C.accent,
	Font = Enum.Font.GothamBold,
	Position = UDim2.new(0, 52, 0.5, -11),
	Size = UDim2.fromOffset(22, 22),
	ZIndex = 6,
	Parent = powerRow,
})
corner(minusBtn, 5)
New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = minusBtn })

local boxWrap = New("Frame", {
	Position = UDim2.new(0, 78, 0.5, -10),
	Size = UDim2.new(1, -134, 0, 20),
	BackgroundColor3 = C.bg,
	BackgroundTransparency = 0.1,
	BorderSizePixel = 0,
	ZIndex = 6,
	Parent = powerRow,
})
corner(boxWrap, 5)
New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = boxWrap })

local box = New("TextBox", {
	Size = UDim2.new(1, -8, 1, 0),
	Position = UDim2.fromOffset(4, 0),
	BackgroundTransparency = 1,
	Text = tostring(initValue),
	PlaceholderText = MIN_V .. " - " .. MAX_V,
	PlaceholderColor3 = C.dim,
	TextColor3 = C.accent,
	Font = Enum.Font.Code,
	TextSize = 12,
	ClearTextOnFocus = false,
	TextXAlignment = Enum.TextXAlignment.Center,
	ZIndex = 7,
	Parent = boxWrap,
})
strokeText(box, 1.2)

local plusBtn = New("TextButton", {
	BackgroundColor3 = C.bg2,
	BackgroundTransparency = 0.1,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = "+",
	TextSize = 15,
	TextColor3 = C.accent,
	Font = Enum.Font.GothamBold,
	Position = UDim2.new(1, -28, 0.5, -11),
	Size = UDim2.fromOffset(22, 22),
	ZIndex = 6,
	Parent = powerRow,
})
corner(plusBtn, 5)
New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = plusBtn })

-- CFRAME row
local cfRow = New("Frame", {
	Position = UDim2.fromOffset(8, 36),
	Size = UDim2.new(1, -16, 0, 26),
	BackgroundColor3 = C.panel,
	BackgroundTransparency = 0.12,
	BorderSizePixel = 0,
	ZIndex = 5,
	Parent = body,
})
corner(cfRow, 7)
New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = cfRow })

local cfLabel = New("TextLabel", {
	BackgroundTransparency = 1,
	Text = "CFRAME",
	TextSize = 10,
	TextColor3 = C.accent2,
	Font = Enum.Font.GothamBlack,
	TextXAlignment = Enum.TextXAlignment.Left,
	Position = UDim2.fromOffset(8, 0),
	Size = UDim2.fromOffset(50, 28),
	ZIndex = 6,
	Parent = cfRow,
})
strokeText(cfLabel, 1.2)

local cframeStudsBox = New("TextBox", {
	Name = "CFrameStudsBox",
	Position = UDim2.fromOffset(58, 4),
	Size = UDim2.fromOffset(34, 20),
	BackgroundColor3 = C.bg2,
	BackgroundTransparency = 0.1,
	BorderSizePixel = 0,
	ClearTextOnFocus = false,
	Text = tostring(initStuds),
	PlaceholderText = "studs",
	PlaceholderColor3 = C.dim,
	TextColor3 = C.accent2,
	TextSize = 10,
	Font = Enum.Font.Code,
	TextXAlignment = Enum.TextXAlignment.Center,
	ZIndex = 7,
	Parent = cfRow,
})
corner(cframeStudsBox, 4)
strokeText(cframeStudsBox, 1)

local cframeDelayBox = New("TextBox", {
	Name = "CFrameDelayBox",
	Position = UDim2.fromOffset(96, 4),
	Size = UDim2.fromOffset(36, 20),
	BackgroundColor3 = C.bg2,
	BackgroundTransparency = 0.1,
	BorderSizePixel = 0,
	ClearTextOnFocus = false,
	Text = tostring(initDelay),
	PlaceholderText = "delay",
	PlaceholderColor3 = C.dim,
	TextColor3 = C.accent2,
	TextSize = 10,
	Font = Enum.Font.Code,
	TextXAlignment = Enum.TextXAlignment.Center,
	ZIndex = 7,
	Parent = cfRow,
})
corner(cframeDelayBox, 4)
strokeText(cframeDelayBox, 1)

local cframeToggle = New("TextButton", {
	Position = UDim2.new(1, -54, 0.5, -10),
	Size = UDim2.fromOffset(46, 20),
	BackgroundColor3 = C.off,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = "OFF",
	TextSize = 10,
	TextColor3 = C.text,
	Font = Enum.Font.GothamBlack,
	ZIndex = 7,
	Parent = cfRow,
})
corner(cframeToggle, 5)
local cframeToggleStroke = New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = cframeToggle })

-- ON/OFF packet button (expanded)
local on = false
local btn = New("TextButton", {
	Position = UDim2.fromOffset(8, 68),
	Size = UDim2.new(1, -16, 0, 30),
	AutoButtonColor = false,
	Text = "OFF",
	TextSize = 14,
	TextColor3 = C.text,
	Font = Enum.Font.GothamBlack,
	BackgroundColor3 = C.off,
	BackgroundTransparency = 0.05,
	BorderSizePixel = 0,
	ZIndex = 5,
	Parent = body,
})
corner(btn, 10)
local btnStroke = New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = btn })
strokeText(btn, 1.5)

-- MINI START (when minimized)
local miniStart = New("TextButton", {
	Position = UDim2.fromOffset(8, HEADER_H + 6),
	Size = UDim2.new(1, -16, 0, 34),
	AutoButtonColor = false,
	Text = "START",
	TextSize = 15,
	TextColor3 = C.text,
	Font = Enum.Font.GothamBlack,
	BackgroundColor3 = C.off,
	BackgroundTransparency = 0.05,
	BorderSizePixel = 0,
	ZIndex = 5,
	Visible = minimized,
	Parent = win,
})
corner(miniStart, 9)
local miniStroke = New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = miniStart })
strokeText(miniStart, 1.2)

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
	if streamerMode then return "---" end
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
		sBtn.BackgroundColor3 = C.accent
		sBtn.TextColor3 = C.black
		sStroke.Color = C.accent2
	else
		sBtn.BackgroundColor3 = C.panel
		sBtn.TextColor3 = C.accent2
		sStroke.Color = C.stroke
	end
	refreshStreamerBoxes()
end

local function paintCFrame()
	if cframeEnabled then
		cframeToggle.Text = "ON"
		cframeToggle.BackgroundColor3 = C.on
		cframeToggleStroke.Color = C.accent2
	else
		cframeToggle.Text = "OFF"
		cframeToggle.BackgroundColor3 = C.off
		cframeToggleStroke.Color = C.stroke
	end
end

local function paintOn()
	if on then
		btn.BackgroundColor3 = C.on
		btn.Text = "ON"
		btnStroke.Color = C.accent
		miniStart.BackgroundColor3 = C.green
		miniStart.Text = "STOP"
		miniStroke.Color = C.accent
	else
		btn.BackgroundColor3 = C.off
		btn.Text = "OFF"
		btnStroke.Color = C.stroke
		miniStart.BackgroundColor3 = C.off
		miniStart.Text = "START"
		miniStroke.Color = C.stroke
	end
end

local function applyMinimized()
	if minimized then
		win.Size = UDim2.fromOffset(WIDTH, MINI_H)
		body.Visible = false
		miniStart.Visible = true
		minBtn.Text = "+"
	else
		win.Size = UDim2.fromOffset(WIDTH, FULL_H)
		body.Visible = true
		miniStart.Visible = false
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
	streamerMode = not streamerMode
	saveCfg("streamerMode", streamerMode)
	paintStreamer()
end)

cframeToggle.MouseButton1Click:Connect(function()
	cframeEnabled = not cframeEnabled
	saveCfg("cframeEnabled", cframeEnabled)
	paintCFrame()
	if on then
		if cframeEnabled then startLuckMovement() else stopLuckMovement() end
	end
end)

btn.MouseButton1Click:Connect(function() setOn(not on) end)
miniStart.MouseButton1Click:Connect(function() setOn(not on) end)

minBtn.MouseButton1Click:Connect(function()
	minimized = not minimized
	saveCfg("minimized", minimized)
	applyMinimized()
end)

minusBtn.MouseButton1Click:Connect(function()
	local n = math.clamp(Packet.value - STEP, MIN_V, MAX_V)
	Packet.value = n
	box.Text = maskText(n)
	saveCfg("value", n)
	if fireserving then stopFireServer() startFireServer() end
end)

plusBtn.MouseButton1Click:Connect(function()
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
	listeningForInput = true
	keyBtn.Text = "?"
	keyBtn.BackgroundColor3 = C.accent2
	keyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
end)

UserInputService.InputBegan:Connect(function(input, gp)
	if listeningForInput then
		if gp then return end
		if input.KeyCode and input.KeyCode ~= Enum.KeyCode.Unknown then
			toggleKey = input.KeyCode
			listeningForInput = false
			keyBtn.BackgroundColor3 = C.bg2
			keyBtn.TextColor3 = C.accent2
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
	for _, t in ipairs({ head, body, bgImage, logo, powerRow, cfRow, miniStart }) do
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
	pcall(function() gui:Destroy() end)
	if _G.__PacketLagger == Packet then _G.__PacketLagger = nil end
end

-- INIT
paintStreamer()
paintCFrame()
paintOn()
applyMinimized()
refreshDragLock()
gui.Parent = guiParent()