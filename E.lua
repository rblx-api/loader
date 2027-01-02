-- ============================================================
-- TK9 DNS LAGGER  (CFRAME activa DNS+CFrame, NORMAL solo DNS)
-- ============================================================
if _G.__PacketLagger and _G.__PacketLagger.Destroy then
	pcall(_G.__PacketLagger.Destroy)
end

local Players           = game:GetService("Players")
local CoreGui           = game:GetService("CoreGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService  = game:GetService("UserInputService")
local HttpService       = game:GetService("HttpService")
local RunService        = game:GetService("RunService")
local LocalPlayer       = Players.LocalPlayer

-- ============================================================
-- CONFIG
-- ============================================================
local CFG_PATH  = "Tk9Dns_cfg.json"
local CACHE_KEY = "__Tk9DnsSavedConfig"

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
		for key, value in pairs(cache) do data[key] = value end
	end
	return data
end

local function saveCfg(key, val)
	local data = readCfg()
	data[key] = val
	local cache = getConfigCache()
	if cache then
		for savedKey, savedValue in pairs(data) do cache[savedKey] = savedValue end
	end
	local okEncode, encoded = pcall(function()
		return HttpService:JSONEncode(data)
	end)
	if not okEncode then return false end
	if type(writefile) ~= "function" then return false end
	local okWrite = pcall(function() writefile(CFG_PATH, encoded) end)
	return okWrite == true
end

local cfg = readCfg()

-- ============================================================
-- DNS ENGINE
-- ============================================================
local NET_INDEX = 807
local DELAY_MIN, DELAY_MAX = 0.01, 10
local POWER_MIN, POWER_MAX = 100000, 50000000

local Engine = {}
Engine.running   = false
Engine.thread    = nil
Engine.remote    = nil
Engine.fires     = 0
Engine.lastError = nil
Engine.power     = 4200000
Engine.delay     = 0.185
Engine.custom    = 0.185
Engine.customPower = 4200000
Engine.carryDelay  = 0.09
Engine.carryPower  = 3150000
Engine.autoCarry = false
Engine.carry     = false
Engine.cache     = nil
Engine.cacheKey  = nil

local function getRemote()
	local NAME = "c6425381-a7ec-4433-aaf9-4992e641a82c"
	local KIND = "auto"
	local IDENTITY = 8
	local MEMORY_CATEGORY = "Packages.Net"
	local TIMEOUT = 13
	local ORDER = { "RemoteEvent", "RemoteFunction", "UnreliableRemoteEvent" }
	local store = getgenv and select(2, pcall(getgenv)) or nil
	local cacheKey = NAME .. "/" .. KIND
	if type(store) == "table" then
		local hit = rawget(store, "__getRemoteCache")
		if type(hit) == "table" and hit[cacheKey] then
			return hit[cacheKey].name, hit[cacheKey].remote
		end
	end
	local setIdentity = setthreadidentity or setidentity or set_thread_identity
	local getIdentity = getthreadidentity or getidentity or get_thread_identity
	local BLOCK = {
		"cloneref","getrenv","getgenv","getreg","getgc","getupvalues","getupvalue",
		"setupvalue","getconstants","getproto","getnamecallmethod","setnamecallmethod",
		"superflow_bytecode","hookfunction","hookmetamethod","newcclosure","clonefunction",
		"getrawmetatable","setrawmetatable","setreadonly","isreadonly","getsenv",
		"getcallingscript","getscriptclosure","getinstances","getnilinstances",
		"getloadedmodules","getconnections","firesignal","checkcaller","islclosure",
		"iscclosure","setthreadidentity","getthreadidentity","request","http_request",
		"setclipboard","writefile","readfile","listfiles","loadstring","decompile",
		"saveinstance","gethui","identifyexecutor","syn",
	}
	local STANDARD = {
		"assert","error","pcall","xpcall","select","type","typeof","tostring",
		"tonumber","ipairs","pairs","next","rawget","rawset","rawequal","setmetatable",
		"getmetatable","unpack","print","warn","require","getfenv","setfenv","string",
		"table","math","os","coroutine","debug","bit32","buffer","utf8","task","game",
		"workspace","Instance","Enum","Vector2","Vector3","CFrame","Color3","UDim",
		"UDim2","Ray","TweenInfo","NumberRange","Random","DateTime","tick","time",
		"wait","spawn",
	}
	local function dirtyNames(env)
		local found = {}
		for _, key in ipairs(BLOCK) do
			local ok, value = pcall(function() return env[key] end)
			if ok and value ~= nil then table.insert(found, key) end
		end
		return found
	end
	local cleanEnv
	do
		local renv
		if getrenv then
			local ok, env = pcall(getrenv)
			if ok and type(env) == "table" then renv = env end
		end
		if renv and #dirtyNames(renv) == 0 then
			cleanEnv = renv
		else
			local source = renv or (getgenv and getgenv()) or _G
			local env = {}
			pcall(function()
				for key, value in pairs(source) do env[key] = value end
			end)
			for _, key in ipairs(STANDARD) do
				if env[key] == nil then
					local ok, value = pcall(function() return source[key] end)
					if ok then env[key] = value end
				end
			end
			for _, key in ipairs(BLOCK) do env[key] = nil end
			env._G = env
			env.shared = {}
			env.script = nil
			for _, key in ipairs({ "pcall","getfenv","type","typeof","table","string" }) do
				if env[key] == nil then env = nil break end
			end
			cleanEnv = env
		end
	end
	if not cleanEnv then return nil, "no usable clean environment" end
	local function scrub(fn)
		if setfenv then pcall(setfenv, fn, cleanEnv) end
		return fn
	end
	local function onCleanThread(fn)
		local out, failure, finished
		local callerIdentity
		if getIdentity then
			local ok, value = pcall(getIdentity)
			if ok and type(value) == "number" then callerIdentity = value end
		end
		local function restore()
			if setIdentity and callerIdentity then pcall(setIdentity, callerIdentity) end
		end
		local body = function()
			if setIdentity then pcall(setIdentity, IDENTITY) end
			if setfenv then pcall(setfenv, 0, cleanEnv) end
			if debug and debug.setmemorycategory then pcall(debug.setmemorycategory, MEMORY_CATEGORY) end
			local ok, result = pcall(fn)
			if ok then out = result else failure = result end
			finished = true
		end
		scrub(body)
		local thread = coroutine.create(body)
		local resumed, err = coroutine.resume(thread)
		restore()
		if not resumed then return nil, tostring(err) end
		local waited = 0
		while not finished and waited < TIMEOUT do
			task.wait(0.05)
			waited += 0.05
			restore()
		end
		restore()
		if not finished then return nil, "timeout" end
		return out, failure
	end
	local function looksLikeNet(value)
		if type(value) ~= "table" then return false end
		local ok, result = pcall(function()
			return type(rawget(value, "RemoteEvent")) == "function"
				and type(rawget(value, "RemoteFunction")) == "function"
		end)
		return ok and result == true
	end
	local Net
	if getgc then
		local ok, objects = pcall(getgc, true)
		if ok and type(objects) == "table" then
			for _, obj in ipairs(objects) do
				if looksLikeNet(obj) then Net = obj break end
			end
		end
	end
	if not Net then
		local packages = game:GetService("ReplicatedStorage"):FindFirstChild("Packages")
		local module = packages and packages:FindFirstChild("Net")
		if not module then return nil, "missing Net module" end
		local require1 = function() return require(module) end
		scrub(require1)
		local result = onCleanThread(require1)
		if not looksLikeNet(result) then return nil, "invalid Net table" end
		Net = result
	end
	local kinds = (KIND == "auto") and ORDER or { KIND }
	local reasons = {}
	for _, kind in ipairs(kinds) do
		local getter = rawget(Net, kind)
		if type(getter) ~= "function" then
			table.insert(reasons, kind .. ": no getter")
		else
			local call = function() return getter(Net, NAME) end
			scrub(call)
			local remote, failure = onCleanThread(call)
			if remote ~= nil then
				local full = tostring(remote)
				pcall(function() full = remote.Name end)
				if type(store) == "table" then
					local cache = rawget(store, "__getRemoteCache")
					if type(cache) ~= "table" then
						cache = {}
						pcall(function() store.__getRemoteCache = cache end)
					end
					cache[cacheKey] = { name = full, remote = remote }
				end
				return full, remote
			end
			table.insert(reasons, kind .. ": " .. tostring(failure))
		end
	end
	return nil, "remote not found"
end

if getgenv then getgenv().getRemote = getRemote end

local function resolveLegacy()
	local ok, r = pcall(function() return game.ReplicatedStorage.Packages.Net:GetChildren()[NET_INDEX] end)
	if ok and typeof(r) == "Instance" then return r end
	return nil
end
local function resolveHashed()
	local ok, _, remote = pcall(getRemote)
	if ok and typeof(remote) == "Instance" then return remote end
	return nil
end
local function resolveRemote()
	return resolveLegacy() or resolveHashed()
end

Engine.resolving = false
local function tryResolveAsync()
	if Engine.resolving then return end
	Engine.resolving = true
	task.spawn(function()
		local r = resolveRemote()
		if r then Engine.remote = r end
		Engine.resolving = false
	end)
end

local function buildBuffer(n)
	local ok, b = pcall(function() return buffer.create(n) end)
	if ok and b then return b end
	return string.rep("\0", n)
end

function Engine.buildCurrent()
	local n = Engine.power
	local key = tostring(n)
	if Engine.cache ~= nil and Engine.cacheKey == key then return Engine.cache end
	Engine.cache = buildBuffer(n)
	Engine.cacheKey = key
	return Engine.cache
end

function Engine.fireOnce()
	if not Engine.remote then return false end
	local ok, err = pcall(function()
		Engine.remote:FireServer(Engine.buildCurrent())
	end)
	Engine.fires += 1
	if not ok then Engine.lastError = tostring(err) return false end
	return true
end

function Engine.start()
	if Engine.running then return end
	if not Engine.remote then tryResolveAsync() end
	Engine.running = true
	Engine.lastError = nil
	Engine.thread = task.spawn(function()
		while Engine.running do
			Engine.fireOnce()
			task.wait(math.clamp(Engine.delay, DELAY_MIN, DELAY_MAX))
		end
	end)
end

function Engine.stop()
	Engine.running = false
	if Engine.thread then pcall(task.cancel, Engine.thread) Engine.thread = nil end
end

-- ============================================================
-- PALETA TK9
-- ============================================================
local C = {
	bg      = Color3.fromRGB(18, 14, 26),
	bg2     = Color3.fromRGB(32, 24, 46),
	panel   = Color3.fromRGB(22, 22, 26),
	stroke  = Color3.fromRGB(110, 88, 150),
	accent  = Color3.fromRGB(150, 120, 210),
	accent2 = Color3.fromRGB(190, 165, 230),
	text    = Color3.fromRGB(235, 230, 245),
	dim     = Color3.fromRGB(170, 160, 190),
	on      = Color3.fromRGB(245, 245, 250),
	off     = Color3.fromRGB(54, 54, 60),
	black   = Color3.fromRGB(0, 0, 0),
	white   = Color3.fromRGB(255, 255, 255),
}

local function New(class, props)
	local o = Instance.new(class)
	for k, v in pairs(props or {}) do o[k] = v end
	return o
end

local function corner(o, r)
	return New("UICorner", { CornerRadius = UDim.new(0, r), Parent = o })
end

local function guiParent()
	local ok, h = pcall(function() return gethui and gethui() end)
	if ok and h then return h end
	local ok2, cg = pcall(function() return CoreGui end)
	if ok2 and cg then
		local ok3 = pcall(function() local f = Instance.new("Folder"); f.Parent = cg; f:Destroy() end)
		if ok3 then return cg end
	end
	return LocalPlayer:WaitForChild("PlayerGui")
end

-- ============================================================
-- TAMAÑOS
-- ============================================================
local WIDTH    = 230
local HEADER_H = 54
local BTN_H    = 38
local PAD      = 6
local MINI_H   = HEADER_H + BTN_H + (PAD * 2)
local FULL_H   = MINI_H + 318

local initValue     = math.clamp(tonumber(cfg.value) or 4200000, POWER_MIN, POWER_MAX)
local initDelay     = math.clamp(tonumber(cfg.delay) or 0.185, DELAY_MIN, DELAY_MAX)
local initCarryP    = math.clamp(tonumber(cfg.carryPower) or 3150000, POWER_MIN, POWER_MAX)
local initCarryD    = math.clamp(tonumber(cfg.carryDelay) or 0.09, DELAY_MIN, DELAY_MAX)
local initAuto      = cfg.autoCarry == true
local initNormalKey = type(cfg.normalKey) == "string" and cfg.normalKey or (type(cfg.key) == "string" and cfg.key or "RightShift")
local initCframeKey = type(cfg.cframeKey) == "string" and cfg.cframeKey or "RightControl"
local initPos       = UDim2.new(0.5, -115, 0.35, 0)
if type(cfg.pos) == "table" and #cfg.pos == 4 then
	initPos = UDim2.new(cfg.pos[1], cfg.pos[2], cfg.pos[3], cfg.pos[4])
end
local cframeEnabled = cfg.cframeEnabled == true
local dragLocked    = cfg.dragLocked == true
local PANEL_SIZE    = math.clamp(tonumber(cfg.panelSize) or 85, 70, 150)

local V1_STUDS = 6
local V1_DELAY = 0.1

Engine.custom      = initDelay
Engine.customPower = initValue
Engine.carryDelay  = initCarryD
Engine.carryPower  = initCarryP
Engine.autoCarry   = initAuto
Engine.power       = initValue
Engine.delay       = initDelay

-- ============================================================
-- ESTADO
-- ============================================================
local on = false
local cframeEnabled = cframeEnabled

local function syncEngine()
	local wantDns = on or cframeEnabled
	if wantDns and not Engine.running then
		if not Engine.remote then tryResolveAsync() end
		Engine.start()
	elseif not wantDns and Engine.running then
		Engine.stop()
	end
end

-- ============================================================
-- GUI (SIN TOCAR NADA DE AFUERA DEL BOTÓN MINIMIZADO)
-- ============================================================
local gui = New("ScreenGui", {
	Name = "Tk9Dns",
	ResetOnSpawn = false,
	DisplayOrder = 2147483000,
	IgnoreGuiInset = true,
})

local win = New("Frame", {
	Position = initPos,
	Size = UDim2.fromOffset(WIDTH, MINI_H),
	BackgroundColor3 = C.bg,
	BackgroundTransparency = 0.1,
	BorderSizePixel = 0,
	Active = true,
	Parent = gui,
	ClipsDescendants = true,
})
corner(win, 10)

local panelScale = New("UIScale", { Scale = PANEL_SIZE / 100, Parent = win })

local bgClean = New("ImageLabel", {
	Size = UDim2.new(1, 0, 1, 0),
	Position = UDim2.fromOffset(0, 0),
	BackgroundTransparency = 1,
	Image = "rbxassetid://94154812177834",
	ImageTransparency = 0.2,
	ScaleType = Enum.ScaleType.Crop,
	ZIndex = 1,
	Parent = win,
})
corner(bgClean, 10)

local head = New("Frame", {
	Size = UDim2.new(1, 0, 0, HEADER_H),
	BackgroundColor3 = C.bg2,
	BackgroundTransparency = 0.35,
	BorderSizePixel = 0,
	ZIndex = 2,
	Parent = win,
	ClipsDescendants = true,
})
corner(head, 10)

-- Logo TK9 (se desactiva la textura AVO para evitar que aparezca en el header)
local logo = New("ImageLabel", {
	Size = UDim2.fromOffset(100, 36),
	Position = UDim2.fromOffset(8, 4),
	BackgroundTransparency = 1,
	Image = "",
	ImageTransparency = 1,
	ScaleType = Enum.ScaleType.Fit,
	ZIndex = 5,
	Visible = false,
	Parent = head,
})
local logoText = New("TextLabel", {
	Size = UDim2.fromOffset(100, 26),
	Position = UDim2.fromOffset(8, 4),
	BackgroundTransparency = 1,
	Text = "TK9",
	TextSize = 24,
	TextColor3 = Color3.fromRGB(190, 130, 255),
	Font = Enum.Font.GothamBlack,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 6,
	Visible = true,
	Parent = head,
})
local logoSub = New("TextLabel", {
	Size = UDim2.fromOffset(100, 12),
	Position = UDim2.fromOffset(10, 38),
	BackgroundTransparency = 1,
	Text = "TK9 DNS",
	TextSize = 8,
	TextColor3 = C.text,
	Font = Enum.Font.GothamMedium,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 5,
	Parent = head,
})

local lockBtn = New("TextButton", {
	BackgroundColor3 = Color3.fromRGB(32, 28, 42),
	BackgroundTransparency = 0,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = "🔒",
	TextSize = 12,
	TextColor3 = Color3.fromRGB(255, 185, 70),
	Font = Enum.Font.GothamBold,
	Position = UDim2.new(1, -68, 0, 8),
	Size = UDim2.fromOffset(26, 26),
	ZIndex = 6,
	Parent = head,
})
corner(lockBtn, 7)
New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = lockBtn })

local function refreshDragLock()
	if dragLocked then
		lockBtn.Text = "🔒"
		lockBtn.TextColor3 = Color3.fromRGB(255, 185, 70)
	else
		lockBtn.Text = "🔓"
		lockBtn.TextColor3 = Color3.fromRGB(200, 200, 210)
	end
end
lockBtn.Activated:Connect(function()
	dragLocked = not dragLocked
	saveCfg("dragLocked", dragLocked)
	refreshDragLock()
end)

local panelOpen = false
local minBtn = New("TextButton", {
	BackgroundColor3 = Color3.fromRGB(32, 28, 42),
	BackgroundTransparency = 0,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = "+",
	TextSize = 16,
	TextColor3 = C.text,
	Font = Enum.Font.GothamBold,
	Position = UDim2.new(1, -38, 0, 8),
	Size = UDim2.fromOffset(26, 26),
	ZIndex = 6,
	Parent = head,
})
corner(minBtn, 7)
New("UIStroke", { Color = C.stroke, Thickness = 1, Parent = minBtn })

local packetBtn = New("TextButton", {
	Position = UDim2.fromOffset(PAD, HEADER_H + PAD),
	Size = UDim2.new(0.5, -PAD - 3, 0, BTN_H),
	AutoButtonColor = false,
	Text = "NORMAL",
	TextSize = 11,
	TextColor3 = C.black,
	Font = Enum.Font.GothamBold,
	BackgroundColor3 = C.white,
	BackgroundTransparency = 0,
	BorderSizePixel = 0,
	ZIndex = 5,
	Parent = win,
})
corner(packetBtn, 8)

local cframeBtn = New("TextButton", {
	Position = UDim2.new(0.5, 3, 0, HEADER_H + PAD),
	Size = UDim2.new(0.5, -PAD - 3, 0, BTN_H),
	AutoButtonColor = false,
	Text = "CFRAME",
	TextSize = 11,
	TextColor3 = C.black,
	Font = Enum.Font.GothamBold,
	BackgroundColor3 = C.white,
	BackgroundTransparency = 0,
	BorderSizePixel = 0,
	ZIndex = 5,
	Parent = win,
})
corner(cframeBtn, 8)

-- ============================================================
-- PANEL CONFIG INTERNO (ESTILO IMAGEN)
-- ============================================================
local body = New("Frame", {
	Position = UDim2.fromOffset(0, MINI_H),
	Size = UDim2.new(1, 0, 0, FULL_H - MINI_H),
	BackgroundColor3 = C.bg,
	BackgroundTransparency = 0.28,
	BorderSizePixel = 0,
	ZIndex = 2,
	Visible = false,
	Parent = win,
})
corner(body, 10)

local function sectionLabel(text, y)
	return New("TextLabel", {
		BackgroundTransparency = 1,
		Text = text,
		TextSize = 9,
		TextColor3 = C.white,
		Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Left,
		Position = UDim2.fromOffset(10, y),
		Size = UDim2.new(1, -20, 0, 14),
		ZIndex = 5,
		Parent = body,
	})
end

local function makeMetricField(xScale, xOff, wScale, wOff, suffix, initText)
	local wrap = New("Frame", {
		Position = UDim2.new(xScale, xOff, 0, 22),
		Size = UDim2.new(wScale, wOff, 0, 38),
		BackgroundColor3 = C.panel,
		BackgroundTransparency = 0.15,
		BorderSizePixel = 0,
		ZIndex = 5,
		Parent = body,
	})
	corner(wrap, 9)
	New("UIStroke", { Color = C.stroke, Thickness = 1, Transparency = 0.45, Parent = wrap })

	local tb = New("TextBox", {
		Position = UDim2.fromOffset(10, 0),
		Size = UDim2.new(1, -30, 1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClearTextOnFocus = false,
		Text = initText,
		PlaceholderColor3 = C.dim,
		TextColor3 = C.white,
		TextSize = 14,
		Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 6,
		Parent = wrap,
	})

	New("TextLabel", {
		BackgroundTransparency = 1,
		Text = suffix,
		TextSize = 10,
		TextColor3 = C.dim,
		Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Right,
		Position = UDim2.new(1, -22, 0, 0),
		Size = UDim2.fromOffset(14, 38),
		ZIndex = 6,
		Parent = wrap,
	})

	return tb
end

-- POWER / DELAY
sectionLabel("POWER / DELAY", 6)
local powerBox = makeMetricField(0, 10, 0.5, -14, "M", string.format("%g", Engine.customPower / 1000000))
local delayBox = makeMetricField(0.5, 4, 0.5, -14, "S", string.format("%g", Engine.custom))

-- KEYBINDS
sectionLabel("KEYBINDS", 70)

local toggleNormalKey = Enum.KeyCode[initNormalKey] or Enum.KeyCode.RightShift
local toggleCframeKey = Enum.KeyCode[initCframeKey] or Enum.KeyCode.RightControl

local function makeBindRow(labelText, y, initName)
	local row = New("Frame", {
		Position = UDim2.fromOffset(10, y),
		Size = UDim2.new(1, -20, 0, 36),
		BackgroundColor3 = C.panel,
		BackgroundTransparency = 0.18,
		BorderSizePixel = 0,
		ZIndex = 5,
		Parent = body,
	})
	corner(row, 9)
	New("UIStroke", { Color = C.stroke, Thickness = 1, Transparency = 0.45, Parent = row })

	New("TextLabel", {
		BackgroundTransparency = 1,
		Text = labelText,
		TextSize = 11,
		TextColor3 = C.white,
		Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Left,
		Position = UDim2.fromOffset(10, 0),
		Size = UDim2.new(0.45, 0, 1, 0),
		ZIndex = 6,
		Parent = row,
	})

	local btn = New("TextButton", {
		Position = UDim2.new(1, -104, 0.5, -12),
		Size = UDim2.fromOffset(96, 24),
		BackgroundColor3 = C.bg2,
		BackgroundTransparency = 0.15,
		BorderSizePixel = 0,
		AutoButtonColor = false,
		Text = initName,
		TextSize = 10,
		TextColor3 = C.text,
		Font = Enum.Font.Code,
		ZIndex = 7,
		Parent = row,
	})
	corner(btn, 7)
	New("UIStroke", { Color = C.stroke, Thickness = 1, Transparency = 0.45, Parent = btn })

	return btn
end

local normalKeyBtn = makeBindRow("NORMAL", 88, toggleNormalKey.Name)
local cframeKeyBtn = makeBindRow("CFRAME", 130, toggleCframeKey.Name)

-- UI SCALE
sectionLabel("UI SCALE", 176)

local sizeMinus = New("TextButton", {
	Position = UDim2.fromOffset(10, 194),
	Size = UDim2.fromOffset(42, 38),
	BackgroundColor3 = C.panel,
	BackgroundTransparency = 0.15,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = "–",
	TextSize = 18,
	TextColor3 = C.white,
	Font = Enum.Font.GothamBold,
	ZIndex = 6,
	Parent = body,
})
corner(sizeMinus, 9)
New("UIStroke", { Color = C.stroke, Thickness = 1, Transparency = 0.45, Parent = sizeMinus })

local sizeBox = New("TextBox", {
	Position = UDim2.fromOffset(58, 194),
	Size = UDim2.new(1, -116, 0, 38),
	BackgroundColor3 = C.panel,
	BackgroundTransparency = 0.15,
	BorderSizePixel = 0,
	ClearTextOnFocus = false,
	Text = tostring(PANEL_SIZE) .. "%",
	TextColor3 = C.white,
	TextSize = 12,
	Font = Enum.Font.GothamBold,
	TextXAlignment = Enum.TextXAlignment.Center,
	ZIndex = 6,
	Parent = body,
})
corner(sizeBox, 9)
New("UIStroke", { Color = C.stroke, Thickness = 1, Transparency = 0.45, Parent = sizeBox })

local sizePlus = New("TextButton", {
	Position = UDim2.new(1, -52, 0, 194),
	Size = UDim2.fromOffset(42, 38),
	BackgroundColor3 = C.panel,
	BackgroundTransparency = 0.15,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = "+",
	TextSize = 18,
	TextColor3 = C.white,
	Font = Enum.Font.GothamBold,
	ZIndex = 6,
	Parent = body,
})
corner(sizePlus, 9)
New("UIStroke", { Color = C.stroke, Thickness = 1, Transparency = 0.45, Parent = sizePlus })

-- BOTÓN OFF / ON
local mainOffBtn = New("TextButton", {
	Position = UDim2.fromOffset(10, 242),
	Size = UDim2.new(1, -20, 0, 44),
	BackgroundColor3 = C.off,
	BackgroundTransparency = 0.15,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = "OFF",
	TextSize = 14,
	TextColor3 = C.white,
	Font = Enum.Font.GothamBold,
	ZIndex = 6,
	Parent = body,
})
corner(mainOffBtn, 10)
New("UIStroke", { Color = C.stroke, Thickness = 1, Transparency = 0.45, Parent = mainOffBtn })

local function applySize(v)
	PANEL_SIZE = math.clamp(math.floor(v or 85), 70, 150)
	panelScale.Scale = PANEL_SIZE / 100
	if not sizeBox:IsFocused() then
		sizeBox.Text = tostring(PANEL_SIZE) .. "%"
	end
	saveCfg("panelSize", PANEL_SIZE)
end
applySize(PANEL_SIZE)

local okParent, parentErr = pcall(function()
	gui.Parent = guiParent()
end)
if not okParent then
	warn("[TK9] Error al parentear GUI: " .. tostring(parentErr))
	pcall(function() gui.Parent = LocalPlayer:WaitForChild("PlayerGui") end)
end

-- ============================================================
-- LÓGICA UI
-- ============================================================
local function refreshBoxes()
	if not powerBox:IsFocused() then
		powerBox.Text = string.format("%g", Engine.customPower / 1000000)
	end
	if not delayBox:IsFocused() then
		delayBox.Text = string.format("%g", Engine.custom)
	end
	if not sizeBox:IsFocused() then
		sizeBox.Text = tostring(PANEL_SIZE) .. "%"
	end
end

local function paintCFrame()
	if cframeEnabled then
		cframeBtn.BackgroundColor3 = Color3.fromRGB(210, 170, 255)
		cframeBtn.TextColor3 = C.black
	else
		cframeBtn.BackgroundColor3 = C.white
		cframeBtn.TextColor3 = C.black
	end
end

local function paintOn()
	if on then
		packetBtn.BackgroundColor3 = Color3.fromRGB(210, 170, 255)
		packetBtn.TextColor3 = C.black
	else
		packetBtn.BackgroundColor3 = C.white
		packetBtn.TextColor3 = C.black
	end
	local active = on or cframeEnabled
	mainOffBtn.Text = active and "ON" or "OFF"
	mainOffBtn.BackgroundColor3 = active and C.on or C.off
	mainOffBtn.TextColor3 = active and C.black or C.white
end

local function applyPanel()
	if panelOpen then
		win.Size = UDim2.fromOffset(WIDTH, FULL_H)
		body.Visible = true
		minBtn.Text = "–"
	else
		win.Size = UDim2.fromOffset(WIDTH, MINI_H)
		body.Visible = false
		minBtn.Text = "+"
	end
end

-- ============================================================
-- CFrame V1 — solo cuando cframeEnabled
-- ============================================================
task.spawn(function()
	while gui and gui.Parent do
		if cframeEnabled then
			local char = LocalPlayer.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if hrp and hum and hum.Health > 0 and hum.MoveDirection.Magnitude > 0.05 then
				local moveDir = hum.MoveDirection.Unit
				pcall(function()
					hrp.CFrame = hrp.CFrame + (moveDir * V1_STUDS)
				end)
			end
			task.wait(V1_DELAY)
		else
			task.wait(0.05)
		end
	end
end)

-- ============================================================
-- AUTO CARRY
-- ============================================================
local function stealingNow()
	return LocalPlayer ~= nil and LocalPlayer:GetAttribute("Stealing") == true
end

local function applyCarry()
	local want = Engine.autoCarry and stealingNow()
	if want ~= Engine.carry then
		Engine.carry = want
		if Engine.carry then
			Engine.delay, Engine.power = Engine.carryDelay, Engine.carryPower
		else
			Engine.delay, Engine.power = Engine.custom, Engine.customPower
		end
		refreshBoxes()
	end
end
if LocalPlayer then
	LocalPlayer:GetAttributeChangedSignal("Stealing"):Connect(applyCarry)
end

-- ============================================================
-- PARSERS
-- ============================================================
local function parseDelay(s, fallback)
	local v = tonumber(s)
	if not v then return fallback, false end
	return math.clamp(v, DELAY_MIN, DELAY_MAX), true
end

local function parsePowerM(s, fallback)
	local m = tonumber((tostring(s):gsub("%s*[Mm]$", "")))
	if not m or m <= 0 then return fallback, false end
	return math.clamp(math.floor(m * 1000000 + 0.5), POWER_MIN, POWER_MAX), true
end

-- ============================================================
-- EVENTOS (MUTUAMENTE EXCLUYENTES: NORMAL vs CFRAME)
-- ============================================================
local function toggleNormal()
	on = not on
	if on then
		cframeEnabled = false
		saveCfg("cframeEnabled", false)
	end
	syncEngine()
	paintCFrame()
	paintOn()
end

local function toggleCframe()
	cframeEnabled = not cframeEnabled
	if cframeEnabled then
		on = false
	end
	saveCfg("cframeEnabled", cframeEnabled)
	syncEngine()
	paintCFrame()
	paintOn()
end

packetBtn.MouseButton1Click:Connect(toggleNormal)
cframeBtn.MouseButton1Click:Connect(toggleCframe)

mainOffBtn.MouseButton1Click:Connect(function()
	if on or cframeEnabled then
		on = false
		cframeEnabled = false
		saveCfg("cframeEnabled", false)
		syncEngine()
		paintCFrame()
		paintOn()
	else
		toggleNormal()
	end
end)

minBtn.MouseButton1Click:Connect(function()
	panelOpen = not panelOpen
	applyPanel()
end)

powerBox.FocusLost:Connect(function()
	local v, ok = parsePowerM(powerBox.Text, Engine.customPower)
	Engine.customPower = v
	powerBox.Text = string.format("%g", Engine.customPower / 1000000)
	if ok then saveCfg("value", Engine.customPower) end
	applyCarry()
end)
powerBox.Focused:Connect(function()
	powerBox.Text = tostring(Engine.customPower / 1000000)
end)

delayBox.FocusLost:Connect(function()
	local v, ok = parseDelay(delayBox.Text, Engine.custom)
	Engine.custom = v
	delayBox.Text = string.format("%g", Engine.custom)
	if ok then saveCfg("delay", Engine.custom) end
	applyCarry()
end)
delayBox.Focused:Connect(function()
	delayBox.Text = tostring(Engine.custom)
end)

sizeMinus.MouseButton1Click:Connect(function()
	applySize(PANEL_SIZE - 5)
end)
sizePlus.MouseButton1Click:Connect(function()
	applySize(PANEL_SIZE + 5)
end)
sizeBox.FocusLost:Connect(function()
	local v = tonumber((sizeBox.Text:gsub("[^%d]", "")))
	applySize(v or PANEL_SIZE)
end)
sizeBox.Focused:Connect(function()
	sizeBox.Text = tostring(PANEL_SIZE)
end)

local listeningTarget = nil
normalKeyBtn.MouseButton1Click:Connect(function()
	if listeningTarget then return end
	listeningTarget = "normal"
	normalKeyBtn.Text = "?"
end)
cframeKeyBtn.MouseButton1Click:Connect(function()
	if listeningTarget then return end
	listeningTarget = "cframe"
	cframeKeyBtn.Text = "?"
end)

UserInputService.InputBegan:Connect(function(input, gp)
	if listeningTarget then
		if gp then return end
		if input.KeyCode and input.KeyCode ~= Enum.KeyCode.Unknown then
			if listeningTarget == "normal" then
				toggleNormalKey = input.KeyCode
				normalKeyBtn.Text = toggleNormalKey.Name
				saveCfg("normalKey", toggleNormalKey.Name)
			elseif listeningTarget == "cframe" then
				toggleCframeKey = input.KeyCode
				cframeKeyBtn.Text = toggleCframeKey.Name
				saveCfg("cframeKey", toggleCframeKey.Name)
			end
			listeningTarget = nil
		end
		return
	end
	if gp or UserInputService:GetFocusedTextBox() then return end
	if input.KeyCode == toggleNormalKey then
		toggleNormal()
	elseif input.KeyCode == toggleCframeKey then
		toggleCframe()
	end
end)

-- ============================================================
-- DRAG
-- ============================================================
local globalConns = {}
do
	local dragging, startPos, startMouse
	local function startDrag(i)
		if dragLocked then return end
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging, startPos, startMouse = true, win.Position, i.Position
		end
	end
	for _, t in ipairs({ head, body }) do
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

-- ============================================================
-- DESTROY / INIT
-- ============================================================
local Packet = { Destroy = function() end }
Packet.Destroy = function()
	pcall(Engine.stop)
	for _, c in ipairs(globalConns) do
		pcall(function() c:Disconnect() end)
	end
	table.clear(globalConns)
	pcall(function() gui:Destroy() end)
	if _G.__PacketLagger == Packet then _G.__PacketLagger = nil end
end
_G.__PacketLagger = Packet

paintCFrame()
paintOn()
refreshDragLock()
applyPanel()
refreshBoxes()
applyCarry()