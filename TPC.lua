-- ⏱ KEY CON EXPIRACIÓN
local keyExpiry = 1798755446141
local now = os.time() * 1000
if now > keyExpiry then
  pcall(function()
    game:GetService("Players").LocalPlayer:Kick("KEY EXPIRADA")
  end)
  return
end

-- 🔐 USUARIOS AUTORIZADOS
local authorizedUsers = {"chamo_prime4"}
local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer
if not localPlayer then return end
local isAuthorized = false
for _, u in ipairs(authorizedUsers) do if u == localPlayer.Name then isAuthorized = true break end end
if not isAuthorized then pcall(function() localPlayer:Kick("RESET HWID - No autorizado") end) return end

--[[
  VALLOWT TCP — solo TCP (sin Packet / sin V1 V2 V3)
  Power + Delay editables · GUI dark compact (inspirada, no copia)
  Remote: Packages.Net multi-index + fallback
]]
if _G.__VallowtTCP and _G.__VallowtTCP.Destroy then
	pcall(_G.__VallowtTCP.Destroy)
end

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local RS = game:GetService("ReplicatedStorage")
local UIS = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local LP = Players.LocalPlayer

local CFG_PATH = "VallowtTCP_cfg.json"
local NET_INDEXES = { 808, 807, 806, 809, 805, 810, 6 }

local DEFAULT_POWER = 4600000 -- 4.6 M
local DEFAULT_DELAY = 0.18
local POWER_MIN, POWER_MAX = 100000, 50000000
local DELAY_MIN, DELAY_MAX = 0.01, 5

local function guiParent()
	local ok, h = pcall(function() return gethui and gethui() end)
	if ok and h then return h end
	local ok2 = pcall(function() return CoreGui.Name end)
	if ok2 then return CoreGui end
	return LP:WaitForChild("PlayerGui")
end

local CACHE_KEY = "__VallowtTCP_Cfg"

local function cfgStore()
	local env = _G
	pcall(function()
		if getgenv then env = getgenv() end
	end)
	if type(env) ~= "table" then env = _G end
	if type(env[CACHE_KEY]) ~= "table" then env[CACHE_KEY] = {} end
	return env[CACHE_KEY]
end

local function readCfg()
	local data = {}
	-- 1) archivo
	pcall(function()
		if type(readfile) == "function" then
			local ok, raw = pcall(readfile, CFG_PATH)
			if ok and type(raw) == "string" and #raw > 2 then
				local ok2, decoded = pcall(HttpService.JSONDecode, HttpService, raw)
				if ok2 and type(decoded) == "table" then
					for k, v in pairs(decoded) do data[k] = v end
				end
			end
		end
	end)
	-- 2) cache en memoria (sobrevive re-execute en la misma sesion)
	local cache = cfgStore()
	for k, v in pairs(cache) do
		data[k] = v
	end
	return data
end

local function saveCfg(key, val)
	local data = readCfg()
	if key ~= nil then data[key] = val end
	-- cache siempre
	local cache = cfgStore()
	for k, v in pairs(data) do cache[k] = v end
	-- archivo
	pcall(function()
		if type(writefile) == "function" then
			writefile(CFG_PATH, HttpService:JSONEncode(data))
		end
	end)
end

local function saveAll()
	saveCfg("tcpPower", tcpPower)
	saveCfg("tcpDelay", tcpDelay)
	saveCfg("key", toggleKey and toggleKey.Name or "X")
	saveCfg("dragLocked", dragLocked)
	saveCfg("minimized", minimized)
	saveCfg("streamer", streamer)
	saveCfg("cframeWalk", cframeWalk)
	saveCfg("cframeOnLagger", cframeOnLagger)
	saveCfg("studs", studsValue)
	saveCfg("cfDelay", cfDelay)
	saveCfg("uiScale", uiScaleVal)
	pcall(function()
		saveCfg("pos", {
			main.Position.X.Scale, main.Position.X.Offset,
			main.Position.Y.Scale, main.Position.Y.Offset,
		})
	end)
end

local cfg = readCfg()
local tcpPower = math.clamp(tonumber(cfg.tcpPower) or DEFAULT_POWER, POWER_MIN, POWER_MAX)
local tcpDelay = math.clamp(tonumber(cfg.tcpDelay) or DEFAULT_DELAY, DELAY_MIN, DELAY_MAX)
local toggleKey = Enum.KeyCode[cfg.key or "X"] or Enum.KeyCode.X
local dragLocked = cfg.dragLocked == true
local minimized = cfg.minimized == true
local streamer = cfg.streamer == true
local cframeWalk = cfg.cframeWalk == true
local cframeOnLagger = cfg.cframeOnLagger ~= false -- default on with lagger
local studsValue = math.clamp(tonumber(cfg.studs) or 5, 0, 100)
local cfDelay = math.clamp(tonumber(cfg.cfDelay) or 0.1, 0.01, 2)
local uiScaleVal = math.clamp(tonumber(cfg.uiScale) or 0.9, 0.7, 1.4)

local initPos = UDim2.new(0.5, -140, 0.35, 0)
if type(cfg.pos) == "table" and #cfg.pos == 4 then
	initPos = UDim2.new(cfg.pos[1], cfg.pos[2], cfg.pos[3], cfg.pos[4])
end

-- theme (dark slate — distinto a Kitsune)
local C = {
	bg = Color3.fromRGB(22, 24, 30),
	panel = Color3.fromRGB(32, 35, 44),
	raised = Color3.fromRGB(40, 44, 56),
	stroke = Color3.fromRGB(70, 76, 92),
	accent = Color3.fromRGB(110, 168, 255),
	accent2 = Color3.fromRGB(160, 200, 255),
	text = Color3.fromRGB(240, 242, 248),
	dim = Color3.fromRGB(140, 148, 165),
	on = Color3.fromRGB(70, 160, 110),
	off = Color3.fromRGB(28, 30, 38),
	run = Color3.fromRGB(200, 70, 80),
	white = Color3.fromRGB(255, 255, 255),
}

local function New(class, props)
	local o = Instance.new(class)
	for k, v in pairs(props or {}) do o[k] = v end
	return o
end
local function corner(o, r)
	New("UICorner", { CornerRadius = UDim.new(0, r or 10), Parent = o })
end
local function stroke(o, col, th)
	return New("UIStroke", { Color = col or C.stroke, Thickness = th or 1, Parent = o })
end

local alive = true
local running = false
local fireThread = nil
local cframeThread = nil
local tcpRemote = nil
local tcpCache, tcpCacheKey = nil, nil

local function isRemote(inst)
	return typeof(inst) == "Instance"
		and (inst:IsA("RemoteEvent") or inst:IsA("UnreliableRemoteEvent") or inst:IsA("BaseRemoteEvent"))
end

-- Prioridad: kids[807], fallback kids[17]
local function getTcpRemote()
	local ok, r = pcall(function()
		local pkgs = RS:FindFirstChild("Packages") or RS:WaitForChild("Packages", 8)
		if not pkgs then return nil end
		local net = pkgs:FindFirstChild("Net") or pkgs:WaitForChild("Net", 8)
		if not net then return nil end
		local kids = net:GetChildren()
		local c807 = kids[807]
		if isRemote(c807) then return c807 end
		local c17 = kids[17]
		if isRemote(c17) then return c17 end
		return nil
	end)
	if ok and isRemote(r) then return r end
	return nil
end

local function buildBuffer(n)
	n = math.floor(math.clamp(n, POWER_MIN, POWER_MAX))
	-- TCP real = buffer.create (bytes)
	if buffer and type(buffer.create) == "function" then
		local ok, b = pcall(buffer.create, n)
		if ok and b then return b end
	end
	-- fallback string grande
	local ok2, s = pcall(string.rep, "A", math.min(n, 2000000))
	if ok2 and s then return s end
	local count = math.clamp(math.floor(n / 50), 2000, 250000)
	return table.create(count, function() end)
end

local function tcpPayload()
	local key = tostring(tcpPower)
	if tcpCache and tcpCacheKey == key then return tcpCache end
	tcpCache = buildBuffer(tcpPower)
	tcpCacheKey = key
	return tcpCache
end

local function stopCFrame()
	if cframeThread then
		pcall(task.cancel, cframeThread)
		cframeThread = nil
	end
end

local function startCFrame()
	stopCFrame()
	if not cframeWalk then return end
	if cframeOnLagger and not running then return end
	cframeThread = task.spawn(function()
		while alive and cframeWalk and (not cframeOnLagger or running) do
			local char = LP.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if hrp and hum and hum.Health > 0 and hum.MoveDirection.Magnitude > 0 then
				pcall(function()
					hrp.CFrame = hrp.CFrame + hum.MoveDirection.Unit * studsValue
				end)
			end
			task.wait(cfDelay)
		end
		cframeThread = nil
	end)
end

local lagGen = 0

local function stopRun()
	-- corte INSTANTANEO (estilo DNS): gen++ mata el loop aunque el wait este a medias
	lagGen = lagGen + 1
	running = false
	tcpCache = nil
	tcpCacheKey = nil
	if fireThread then
		pcall(task.cancel, fireThread)
		fireThread = nil
	end
	stopCFrame()
end

local function startRun()
	if running then return end
	tcpRemote = getTcpRemote()
	if not tcpRemote then
		for _ = 1, 8 do
			task.wait(0.2)
			tcpRemote = getTcpRemote()
			if tcpRemote then break end
		end
	end
	if not tcpRemote then
		warn("[Vallowt TCP] kids[807]/[17] no encontrado")
		return false
	end
	lagGen = lagGen + 1
	local myGen = lagGen
	running = true
	if cframeWalk then startCFrame() end
	tcpCache = nil
	tcpCacheKey = nil
	fireThread = task.spawn(function()
		while running and alive and lagGen == myGen do
			if not tcpRemote or not tcpRemote.Parent then
				tcpRemote = getTcpRemote()
			end
			if not (running and lagGen == myGen) then break end
			if tcpRemote then
				local payload = tcpPayload()
				pcall(function()
					tcpRemote:FireServer(payload)
				end)
			end
			-- wait cortado en slices para poder morir rapido al stop
			local d = tonumber(tcpDelay) or 0.18
			if d < 0.01 then d = 0.01 end
			local left = d
			while left > 0 and running and alive and lagGen == myGen do
				local step = math.min(0.02, left)
				task.wait(step)
				left = left - step
			end
		end
		fireThread = nil
	end)
	return true
end


-- ===================== GUI (estilo Vallowt Packet compact) =====================
local W = 260
local HEADER_H = 40
local BODY_H = 250
local MINI_H = 96

local gui = New("ScreenGui", {
	Name = "VallowtTCP",
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	DisplayOrder = 250,
	Parent = guiParent(),
})

local main = New("Frame", {
	Name = "Main",
	Position = initPos,
	Size = UDim2.fromOffset(W, minimized and MINI_H or (HEADER_H + BODY_H)),
	BackgroundColor3 = Color3.fromRGB(200, 200, 208),
	BackgroundTransparency = 0.12,
	BorderSizePixel = 0,
	ClipsDescendants = true,
	Active = true,
	Parent = gui,
})
corner(main, 14)
stroke(main, Color3.fromRGB(220, 220, 230), 1.3)

local uiScale = New("UIScale", { Scale = uiScaleVal, Parent = main })

-- art fondo (mismo vibe packet)
local outerBg = New("ImageLabel", {
	Name = "OuterArt",
	BackgroundTransparency = 1,
	Size = UDim2.fromScale(1, 1),
	Image = "rbxassetid://138717336535622",
	ImageTransparency = 0.32,
	ScaleType = Enum.ScaleType.Crop,
	ZIndex = 1,
	Active = false,
	Parent = main,
})
corner(outerBg, 14)
local outerDim = New("Frame", {
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = Color3.fromRGB(30, 30, 36),
	BackgroundTransparency = 0.35,
	BorderSizePixel = 0,
	ZIndex = 2,
	Active = false,
	Parent = main,
})
corner(outerDim, 14)

local header = New("Frame", {
	Size = UDim2.new(1, 0, 0, HEADER_H),
	BackgroundTransparency = 1,
	ZIndex = 8,
	Parent = main,
})

local title = New("TextLabel", {
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(12, 4),
	Size = UDim2.new(1, -110, 0, 20),
	Font = Enum.Font.GothamBlack,
	TextSize = 15,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = Color3.fromRGB(255, 255, 255),
	Text = "VALLOWT",
	ZIndex = 10,
	Parent = header,
})
local subtitle = New("TextLabel", {
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(12, 22),
	Size = UDim2.new(1, -110, 0, 14),
	Font = Enum.Font.Gotham,
	TextSize = 10,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = Color3.fromRGB(210, 210, 220),
	Text = "tcp lagger",
	ZIndex = 10,
	Parent = header,
})

local lockBtn = New("TextButton", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -36, 0.5, 0),
	Size = UDim2.fromOffset(54, 24),
	BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	Text = dragLocked and "UNLOCK" or "LOCK",
	TextSize = 10,
	Font = Enum.Font.GothamBlack,
	TextColor3 = Color3.fromRGB(30, 30, 36),
	AutoButtonColor = false,
	ZIndex = 12,
	Parent = header,
})
corner(lockBtn, 8)

local minBtn = New("TextButton", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -8, 0.5, 0),
	Size = UDim2.fromOffset(24, 24),
	BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	Text = minimized and "+" or "−",
	TextSize = 14,
	Font = Enum.Font.GothamBold,
	TextColor3 = Color3.fromRGB(30, 30, 36),
	AutoButtonColor = false,
	ZIndex = 12,
	Parent = header,
})
corner(minBtn, 8)

-- body settings
local body = New("Frame", {
	Position = UDim2.fromOffset(0, HEADER_H),
	Size = UDim2.new(1, 0, 0, BODY_H),
	BackgroundTransparency = 1,
	Visible = not minimized,
	ZIndex = 8,
	Parent = main,
})

local function row(y, h)
	local f = New("Frame", {
		Position = UDim2.fromOffset(10, y),
		Size = UDim2.new(1, -20, 0, h),
		BackgroundColor3 = Color3.fromRGB(20, 20, 26),
		BackgroundTransparency = 0.25,
		BorderSizePixel = 0,
		ZIndex = 9,
		Parent = body,
	})
	corner(f, 10)
	return f
end

local r1 = row(8, 34)
New("TextLabel", {
	BackgroundTransparency = 1, Position = UDim2.fromOffset(10, 0), Size = UDim2.fromOffset(48, 34),
	Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = Color3.fromRGB(200, 200, 210),
	Text = "Power", TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 10, Parent = r1,
})
local powerBox = New("TextBox", {
	Position = UDim2.fromOffset(62, 5), Size = UDim2.fromOffset(70, 24),
	BackgroundColor3 = Color3.fromRGB(40, 40, 48), BorderSizePixel = 0,
	ClearTextOnFocus = false, Text = string.format("%.1f", tcpPower / 1000000),
	TextColor3 = Color3.fromRGB(255, 255, 255), Font = Enum.Font.Code, TextSize = 13,
	TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 11, Parent = r1,
})
corner(powerBox, 6)
New("TextLabel", {
	BackgroundTransparency = 1, Position = UDim2.fromOffset(136, 0), Size = UDim2.fromOffset(20, 34),
	Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = Color3.fromRGB(180, 180, 190),
	Text = "M", ZIndex = 10, Parent = r1,
})
New("TextLabel", {
	BackgroundTransparency = 1, Position = UDim2.fromOffset(160, 0), Size = UDim2.fromOffset(40, 34),
	Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = Color3.fromRGB(200, 200, 210),
	Text = "Delay", TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 10, Parent = r1,
})
local delayBox = New("TextBox", {
	Position = UDim2.fromOffset(204, 5), Size = UDim2.fromOffset(36, 24),
	BackgroundColor3 = Color3.fromRGB(40, 40, 48), BorderSizePixel = 0,
	ClearTextOnFocus = false, Text = string.format("%.2f", tcpDelay),
	TextColor3 = Color3.fromRGB(255, 255, 255), Font = Enum.Font.Code, TextSize = 12,
	TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 11, Parent = r1,
})
corner(delayBox, 6)

local r2 = row(48, 32)
New("TextLabel", {
	BackgroundTransparency = 1, Position = UDim2.fromOffset(10, 0), Size = UDim2.fromOffset(36, 32),
	Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = Color3.fromRGB(200, 200, 210),
	Text = "Key", TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 10, Parent = r2,
})
local keyBtn = New("TextButton", {
	Position = UDim2.fromOffset(48, 4), Size = UDim2.fromOffset(56, 24),
	BackgroundColor3 = Color3.fromRGB(40, 40, 48), Text = toggleKey.Name,
	TextColor3 = Color3.fromRGB(255, 255, 255), Font = Enum.Font.GothamBold, TextSize = 11,
	AutoButtonColor = false, ZIndex = 11, Parent = r2,
})
corner(keyBtn, 7)
local streamBtn = New("TextButton", {
	Position = UDim2.fromOffset(112, 4), Size = UDim2.fromOffset(128, 24),
	BackgroundColor3 = Color3.fromRGB(40, 40, 48),
	Text = streamer and "STREAM ON" or "STREAM OFF",
	TextColor3 = Color3.fromRGB(220, 220, 230), Font = Enum.Font.GothamBold, TextSize = 11,
	AutoButtonColor = false, ZIndex = 11, Parent = r2,
})
corner(streamBtn, 7)

local r3 = row(86, 78)
New("TextLabel", {
	BackgroundTransparency = 1, Position = UDim2.fromOffset(10, 4), Size = UDim2.fromOffset(80, 16),
	Font = Enum.Font.GothamBlack, TextSize = 11, TextColor3 = Color3.fromRGB(255, 255, 255),
	Text = "CFrame", TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 10, Parent = r3,
})
local cframeWalkBtn = New("TextButton", {
	Position = UDim2.fromOffset(10, 26), Size = UDim2.fromOffset(70, 22),
	BackgroundColor3 = Color3.fromRGB(40, 40, 48), Text = "Walk",
	TextColor3 = Color3.fromRGB(220, 220, 230), Font = Enum.Font.GothamBold, TextSize = 10,
	AutoButtonColor = false, ZIndex = 11, Parent = r3,
})
corner(cframeWalkBtn, 7)
local cframeLagBtn = New("TextButton", {
	Position = UDim2.fromOffset(86, 26), Size = UDim2.fromOffset(90, 22),
	BackgroundColor3 = Color3.fromRGB(40, 40, 48), Text = "On Lagger",
	TextColor3 = Color3.fromRGB(220, 220, 230), Font = Enum.Font.GothamBold, TextSize = 10,
	AutoButtonColor = false, ZIndex = 11, Parent = r3,
})
corner(cframeLagBtn, 7)
local studsBox = New("TextBox", {
	Position = UDim2.fromOffset(10, 52), Size = UDim2.fromOffset(70, 20),
	BackgroundColor3 = Color3.fromRGB(40, 40, 48), BorderSizePixel = 0,
	ClearTextOnFocus = false, Text = tostring(studsValue), PlaceholderText = "Studs",
	TextColor3 = Color3.fromRGB(255, 255, 255), Font = Enum.Font.Code, TextSize = 11,
	TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 11, Parent = r3,
})
corner(studsBox, 6)
local cfDelayBox = New("TextBox", {
	Position = UDim2.fromOffset(86, 52), Size = UDim2.fromOffset(70, 20),
	BackgroundColor3 = Color3.fromRGB(40, 40, 48), BorderSizePixel = 0,
	ClearTextOnFocus = false, Text = string.format("%.2f", cfDelay), PlaceholderText = "Delay",
	TextColor3 = Color3.fromRGB(255, 255, 255), Font = Enum.Font.Code, TextSize = 11,
	TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 11, Parent = r3,
})
corner(cfDelayBox, 6)

local r4 = row(170, 28)
New("TextLabel", {
	BackgroundTransparency = 1, Position = UDim2.fromOffset(10, 0), Size = UDim2.fromOffset(50, 28),
	Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = Color3.fromRGB(200, 200, 210),
	Text = "Scale", TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 10, Parent = r4,
})
local scaleLbl = New("TextLabel", {
	BackgroundTransparency = 1, Position = UDim2.fromOffset(70, 0), Size = UDim2.fromOffset(50, 28),
	Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = Color3.fromRGB(255, 255, 255),
	Text = math.floor(uiScaleVal * 100 + 0.5) .. "%", ZIndex = 10, Parent = r4,
})
local sm = New("TextButton", {
	Position = UDim2.fromOffset(160, 3), Size = UDim2.fromOffset(34, 22),
	BackgroundColor3 = Color3.fromRGB(40, 40, 48), Text = "−",
	TextColor3 = Color3.fromRGB(255, 255, 255), Font = Enum.Font.GothamBold, TextSize = 14,
	AutoButtonColor = false, ZIndex = 11, Parent = r4,
})
corner(sm, 6)
local sp = New("TextButton", {
	Position = UDim2.fromOffset(200, 3), Size = UDim2.fromOffset(34, 22),
	BackgroundColor3 = Color3.fromRGB(40, 40, 48), Text = "+",
	TextColor3 = Color3.fromRGB(255, 255, 255), Font = Enum.Font.GothamBold, TextSize = 14,
	AutoButtonColor = false, ZIndex = 11, Parent = r4,
})
corner(sp, 6)

-- ACTIVATE grande (visible en abierto y estilo packet)
local actBtn = New("TextButton", {
	Position = UDim2.fromOffset(10, 206),
	Size = UDim2.new(1, -20, 0, 34),
	BackgroundColor3 = Color3.fromRGB(28, 28, 34),
	Text = "INACTIVE",
	TextColor3 = Color3.fromRGB(255, 255, 255),
	Font = Enum.Font.GothamBlack,
	TextSize = 14,
	AutoButtonColor = false,
	ZIndex = 11,
	Parent = body,
})
corner(actBtn, 10)

-- mini ACTIVATE (GUI cerrada — como la foto)
local miniAct = New("TextButton", {
	Position = UDim2.fromOffset(12, 48),
	Size = UDim2.new(1, -24, 0, 38),
	BackgroundColor3 = Color3.fromRGB(28, 28, 34),
	Text = "INACTIVE",
	TextColor3 = Color3.fromRGB(255, 255, 255),
	Font = Enum.Font.GothamBlack,
	TextSize = 14,
	AutoButtonColor = false,
	Visible = minimized,
	ZIndex = 12,
	Parent = main,
})
corner(miniAct, 10)

local function paintToggle(btn, on)
	if on then
		btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		btn.TextColor3 = Color3.fromRGB(20, 20, 26)
	else
		btn.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
		btn.TextColor3 = Color3.fromRGB(220, 220, 230)
	end
end

local function refreshBoxes()
	if not powerBox:IsFocused() then
		powerBox.Text = streamer and "---" or string.format("%.1f", tcpPower / 1000000)
	end
	if not delayBox:IsFocused() then
		delayBox.Text = streamer and "---" or string.format("%.2f", tcpDelay)
	end
	if not studsBox:IsFocused() then
		studsBox.Text = streamer and "---" or tostring(studsValue)
	end
	if not cfDelayBox:IsFocused() then
		cfDelayBox.Text = streamer and "---" or string.format("%.2f", cfDelay)
	end
	streamBtn.Text = streamer and "STREAM ON" or "STREAM OFF"
	lockBtn.Text = dragLocked and "UNLOCK" or "LOCK"
	lockBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	lockBtn.TextColor3 = Color3.fromRGB(30, 30, 36)
	scaleLbl.Text = math.floor(uiScaleVal * 100 + 0.5) .. "%"
	paintToggle(cframeWalkBtn, cframeWalk)
	paintToggle(cframeLagBtn, cframeOnLagger)
end

local function paintRun()
	if running then
		actBtn.Text = "RUNNING"
		actBtn.BackgroundColor3 = Color3.fromRGB(200, 60, 70)
		miniAct.Text = "RUNNING"
		miniAct.BackgroundColor3 = Color3.fromRGB(200, 60, 70)
	else
		actBtn.Text = "INACTIVE"
		actBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
		miniAct.Text = "INACTIVE"
		miniAct.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
	end
end

local function applyMinimized()
	if minimized then
		body.Visible = false
		miniAct.Visible = true
		main.Size = UDim2.fromOffset(W, MINI_H)
		minBtn.Text = "+"
	else
		body.Visible = true
		miniAct.Visible = false
		main.Size = UDim2.fromOffset(W, HEADER_H + BODY_H)
		minBtn.Text = "−"
	end
end

local function setRunning(v)
	if v then
		if not startRun() then running = false end
	else
		stopRun()
	end
	paintRun()
end

actBtn.MouseButton1Click:Connect(function() setRunning(not running) end)
miniAct.MouseButton1Click:Connect(function() setRunning(not running) end)

minBtn.MouseButton1Click:Connect(function()
	minimized = not minimized
	applyMinimized()
	saveAll()
end)

lockBtn.MouseButton1Click:Connect(function()
	dragLocked = not dragLocked
	refreshBoxes()
	saveAll()
end)

streamBtn.MouseButton1Click:Connect(function()
	streamer = not streamer
	saveCfg("streamer", streamer)
	refreshBoxes()
end)

cframeWalkBtn.MouseButton1Click:Connect(function()
	cframeWalk = not cframeWalk
	saveCfg("cframeWalk", cframeWalk)
	if cframeWalk and (not cframeOnLagger or running) then startCFrame() else stopCFrame() end
	refreshBoxes()
end)
cframeLagBtn.MouseButton1Click:Connect(function()
	cframeOnLagger = not cframeOnLagger
	saveCfg("cframeOnLagger", cframeOnLagger)
	if cframeWalk then
		if cframeOnLagger and not running then stopCFrame() else startCFrame() end
	end
	refreshBoxes()
end)

powerBox.FocusLost:Connect(function()
	local raw = (powerBox.Text or ""):gsub(",", ".")
	local v = tonumber(raw:match("([%d%.]+)"))
	if v then
		if v < 1000 then tcpPower = math.clamp(math.floor(v * 1000000), POWER_MIN, POWER_MAX)
		else tcpPower = math.clamp(math.floor(v), POWER_MIN, POWER_MAX) end
		tcpCache = nil
	end
	saveAll()
	refreshBoxes()
end)
powerBox.Focused:Connect(function()
	powerBox.Text = string.format("%.2f", tcpPower / 1000000)
end)
delayBox.FocusLost:Connect(function()
	local v = tonumber((delayBox.Text or ""):gsub(",", "."))
	if v then tcpDelay = math.clamp(v, DELAY_MIN, DELAY_MAX) end
	saveAll()
	refreshBoxes()
end)
studsBox.FocusLost:Connect(function()
	local v = tonumber(studsBox.Text)
	if v then studsValue = math.clamp(v, 0, 100) saveCfg("studs", studsValue) end
	refreshBoxes()
end)
cfDelayBox.FocusLost:Connect(function()
	local v = tonumber((cfDelayBox.Text or ""):gsub(",", "."))
	if v then cfDelay = math.clamp(v, 0.01, 2) saveCfg("cfDelay", cfDelay) end
	refreshBoxes()
end)

sm.MouseButton1Click:Connect(function()
	uiScaleVal = math.clamp(uiScaleVal - 0.05, 0.7, 1.4)
	uiScale.Scale = uiScaleVal
	saveCfg("uiScale", uiScaleVal)
	refreshBoxes()
end)
sp.MouseButton1Click:Connect(function()
	uiScaleVal = math.clamp(uiScaleVal + 0.05, 0.7, 1.4)
	uiScale.Scale = uiScaleVal
	saveCfg("uiScale", uiScaleVal)
	refreshBoxes()
end)

local listening = false
keyBtn.MouseButton1Click:Connect(function()
	if listening then return end
	listening = true
	keyBtn.Text = "?"
end)

UIS.InputBegan:Connect(function(input, gp)
	if listening then
		if gp then return end
		if input.KeyCode and input.KeyCode ~= Enum.KeyCode.Unknown then
			toggleKey = input.KeyCode
			listening = false
			keyBtn.Text = toggleKey.Name
			saveAll()
		end
		return
	end
	if gp or UIS:GetFocusedTextBox() then return end
	if input.KeyCode == toggleKey then
		setRunning(not running)
	end
end)

do
	local dragging, startPos, startMouse
	header.InputBegan:Connect(function(i)
		if dragLocked then return end
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging, startPos, startMouse = true, main.Position, i.Position
		end
	end)
	UIS.InputChanged:Connect(function(i)
		if not dragging or dragLocked then return end
		if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
			local d = i.Position - startMouse
			main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
	UIS.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			if dragging then
				saveCfg("pos", { main.Position.X.Scale, main.Position.X.Offset, main.Position.Y.Scale, main.Position.Y.Offset })
			end
			dragging = false
		end
	end)
end

_G.__VallowtTCP = {
	Destroy = function()
		alive = false
		stopRun()
		stopCFrame()
		pcall(function() gui:Destroy() end)
		_G.__VallowtTCP = nil
	end,
}

-- default: GUI cerrada como packet
minimized = true
applyMinimized()
refreshBoxes()
paintRun()
task.spawn(function()
	tcpRemote = getTcpRemote()
	print("[Vallowt TCP] remote:", tcpRemote and tcpRemote:GetFullName() or "no 807/17 aun")
end)
print("[Vallowt TCP] GUI estilo packet · kids[807]/[17]")