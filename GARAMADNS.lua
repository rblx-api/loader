--[[
    GARAMA DNS  |  Compact + AutoSave + Size UI animado
    Solo START · Config desde abajo · Auto-guarda todo
    Size UI con animación suave
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer

-- ─────────────────────────────────────────────
-- CONFIG PERSISTENTE
-- ─────────────────────────────────────────────
local CONFIG_FILE = "garama_dns_config.json"
local Defaults = {
	power = 4200000,
	delay = 0.185,
	key = "G",
	size = 1.0,
}

local function loadConfig()
	local ok, data = pcall(function()
		if isfile and isfile(CONFIG_FILE) then
			return HttpService:JSONDecode(readfile(CONFIG_FILE))
		end
	end)
	if ok and type(data) == "table" then
		return {
			power = tonumber(data.power) or Defaults.power,
			delay = tonumber(data.delay) or Defaults.delay,
			key   = tostring(data.key or Defaults.key),
			size  = tonumber(data.size) or Defaults.size,
		}
	end
	return {
		power = Defaults.power,
		delay = Defaults.delay,
		key   = Defaults.key,
		size  = Defaults.size,
	}
end

local function saveConfig(cfg)
	pcall(function()
		writefile(CONFIG_FILE, HttpService:JSONEncode({
			power = cfg.power,
			delay = cfg.delay,
			key   = cfg.key,
			size  = cfg.size,
		}))
	end)
end

local Saved = loadConfig()

-- ─────────────────────────────────────────────
-- ENGINE
-- ─────────────────────────────────────────────
local Engine = {}
Engine.running = false
Engine.thread = nil
Engine.remote = nil
Engine.resolving = false
Engine.fires = 0
Engine.lastError = nil
Engine.power = Saved.power
Engine.delay = Saved.delay
Engine.cache = nil
Engine.cacheKey = nil
Engine.startTime = 0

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
		"cloneref", "getrenv", "getgenv", "getreg", "getgc", "getupvalues", "getupvalue",
		"setupvalue", "getconstants", "getproto", "getnamecallmethod", "setnamecallmethod",
		"superflow_bytecode", "hookfunction", "hookmetamethod", "newcclosure", "clonefunction",
		"getrawmetatable", "setrawmetatable", "setreadonly", "isreadonly", "getsenv",
		"getcallingscript", "getscriptclosure", "getinstances", "getnilinstances",
		"getloadedmodules", "getconnections", "firesignal", "checkcaller", "islclosure",
		"iscclosure", "setthreadidentity", "getthreadidentity", "request", "http_request",
		"setclipboard", "writefile", "readfile", "listfiles", "decompile",
		"saveinstance", "gethui", "identifyexecutor", "syn",
	}

	local STANDARD = {
		"assert", "error", "pcall", "xpcall", "select", "type", "typeof", "tostring",
		"tonumber", "ipairs", "pairs", "next", "rawget", "rawset", "rawequal", "setmetatable",
		"getmetatable", "unpack", "print", "warn", "require", "getfenv", "setfenv", "string",
		"table", "math", "os", "coroutine", "debug", "bit32", "buffer", "utf8", "task", "game",
		"workspace", "Instance", "Enum", "Vector2", "Vector3", "CFrame", "Color3", "UDim",
		"UDim2", "Ray", "TweenInfo", "NumberRange", "Random", "DateTime", "tick", "time",
		"wait", "spawn",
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
		local renv = getrenv and select(2, pcall(getrenv)) or nil
		if type(renv) == "table" and #dirtyNames(renv) == 0 then
			cleanEnv = renv
		else
			local source = (type(renv) == "table" and renv) or (getgenv and getgenv()) or _G
			local env = {}
			pcall(function()
				for k, v in pairs(source) do env[k] = v end
			end)
			for _, k in ipairs(STANDARD) do
				if env[k] == nil then
					local ok, v = pcall(function() return source[k] end)
					if ok then env[k] = v end
				end
			end
			for _, k in ipairs(BLOCK) do env[k] = nil end
			env._G, env.shared, env.script = env, {}, nil
			for _, k in ipairs({ "pcall", "getfenv", "type", "typeof", "table", "string" }) do
				if env[k] == nil then env = nil break end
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
		local callerIdentity = getIdentity and select(2, pcall(getIdentity)) or nil
		local function restore()
			if setIdentity and type(callerIdentity) == "number" then
				pcall(setIdentity, callerIdentity)
			end
		end
		local body = scrub(function()
			if setIdentity then pcall(setIdentity, IDENTITY) end
			if setfenv then pcall(setfenv, 0, cleanEnv) end
			if debug and debug.setmemorycategory then pcall(debug.setmemorycategory, MEMORY_CATEGORY) end
			local ok, result = pcall(fn)
			if ok then out = result else failure = result end
			finished = true
		end)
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
		local ok, res = pcall(function()
			return type(rawget(value, "RemoteEvent")) == "function"
				and type(rawget(value, "RemoteFunction")) == "function"
		end)
		return ok and res == true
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
		local packages = ReplicatedStorage:FindFirstChild("Packages")
		local module = packages and packages:FindFirstChild("Net")
		if not module then return nil, "missing Net" end
		local result = onCleanThread(scrub(function() return require(module) end))
		if not looksLikeNet(result) then return nil, "invalid Net" end
		Net = result
	end

	local kinds = (KIND == "auto") and ORDER or { KIND }
	for _, kind in ipairs(kinds) do
		local getter = rawget(Net, kind)
		if type(getter) == "function" then
			local remote = onCleanThread(scrub(function() return getter(Net, NAME) end))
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
		end
	end
	return nil, "not found"
end

local function resolveRemote()
	local okLegacy, rLegacy = pcall(function()
		return ReplicatedStorage.Packages.Net:GetChildren()[806]
	end)
	if okLegacy and typeof(rLegacy) == "Instance" then return rLegacy end

	local okHashed, _, rHashed = pcall(getRemote)
	if okHashed and typeof(rHashed) == "Instance" then return rHashed end
	return nil
end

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
	if Engine.cache ~= nil and Engine.cacheKey == key then
		return Engine.cache
	end
	Engine.cache = buildBuffer(n)
	Engine.cacheKey = key
	return Engine.cache
end

function Engine.fireOnce()
	if not Engine.remote then
		Engine.lastError = "no remote"
		return false
	end
	local payload = Engine.buildCurrent()
	if payload == nil then
		Engine.lastError = "no payload"
		return false
	end
	local ok, err = pcall(function()
		Engine.remote:FireServer(payload)
	end)
	if ok then
		Engine.fires += 1
		Engine.lastError = nil
		return true
	else
		Engine.lastError = tostring(err)
		return false
	end
end

function Engine.start()
	if Engine.running then return end
	Engine.running = true
	Engine.startTime = os.clock()
	tryResolveAsync()
	Engine.thread = task.spawn(function()
		while Engine.running do
			if Engine.remote then
				pcall(Engine.fireOnce)
				if Engine.delay > 0 then
					task.wait(Engine.delay)
				else
					RunService.Heartbeat:Wait()
				end
			else
				tryResolveAsync()
				task.wait(0.2)
			end
		end
	end)
end

function Engine.stop()
	Engine.running = false
	if Engine.thread then
		pcall(task.cancel, Engine.thread)
		Engine.thread = nil
	end
end

-- ─────────────────────────────────────────────
-- COLORES
-- ─────────────────────────────────────────────
local C = {
	bg         = Color3.fromRGB(8, 10, 16),
	panel      = Color3.fromRGB(14, 16, 24),
	input      = Color3.fromRGB(22, 25, 36),
	accent     = Color3.fromRGB(0, 125, 255),
	accentDark = Color3.fromRGB(0, 72, 190),
	white      = Color3.fromRGB(250, 252, 255),
	gray       = Color3.fromRGB(135, 145, 165),
	darkGray   = Color3.fromRGB(30, 34, 46),
	green      = Color3.fromRGB(50, 225, 145),
	amber      = Color3.fromRGB(245, 190, 50),
	red        = Color3.fromRGB(235, 50, 85),
}

-- ─────────────────────────────────────────────
-- HELPERS
-- ─────────────────────────────────────────────
local function protect(gui)
	if syn and syn.protect_gui then
		syn.protect_gui(gui)
		gui.Parent = CoreGui
	elseif gethui then
		gui.Parent = gethui()
	else
		gui.Parent = CoreGui
	end
end

local function corner(obj, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r or 9)
	c.Parent = obj
	return c
end

local function stroke(obj, color, thick, trans)
	local s = Instance.new("UIStroke")
	s.Color = color or C.accent
	s.Thickness = thick or 1.3
	s.Transparency = trans or 0.4
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = obj
	return s
end

local function textStroke(label, color, thick)
	local s = Instance.new("UIStroke")
	s.Color = color or Color3.fromRGB(0, 40, 120)
	s.Thickness = thick or 1.1
	s.Transparency = 0.35
	s.Parent = label
	return s
end

local function tween(obj, props, t, style, dir)
	local tw = TweenService:Create(obj, TweenInfo.new(t or 0.25, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
	tw:Play()
	return tw
end

local function make3DButton(parent, text, size, pos, bgColor)
	local btn = Instance.new("TextButton")
	btn.Size = size
	btn.Position = pos
	btn.BackgroundColor3 = bgColor
	btn.BorderSizePixel = 0
	btn.Text = text
	btn.Font = Enum.Font.GothamBlack
	btn.TextSize = 13
	btn.TextColor3 = C.white
	btn.AutoButtonColor = false
	btn.ClipsDescendants = true
	btn.Parent = parent
	corner(btn, 9)
	textStroke(btn, Color3.fromRGB(0, 30, 90), 1.2)

	local grad = Instance.new("UIGradient")
	grad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
		ColorSequenceKeypoint.new(0.45, Color3.fromRGB(230, 235, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 160, 190)),
	})
	grad.Rotation = 90
	grad.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.72),
		NumberSequenceKeypoint.new(0.5, 0.9),
		NumberSequenceKeypoint.new(1, 0.5),
	})
	grad.Parent = btn

	local shine = Instance.new("Frame")
	shine.Size = UDim2.new(0.32, 0, 1.5, 0)
	shine.Position = UDim2.new(-0.5, 0, -0.25, 0)
	shine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	shine.BackgroundTransparency = 0.8
	shine.BorderSizePixel = 0
	shine.Rotation = 20
	shine.ZIndex = 2
	shine.Parent = btn
	corner(shine, 4)

	local shineGrad = Instance.new("UIGradient")
	shineGrad.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.35, 0.25),
		NumberSequenceKeypoint.new(0.65, 0.25),
		NumberSequenceKeypoint.new(1, 1),
	})
	shineGrad.Parent = shine

	task.spawn(function()
		while btn and btn.Parent do
			shine.Position = UDim2.new(-0.55, 0, -0.25, 0)
			tween(shine, { Position = UDim2.new(1.25, 0, -0.25, 0) }, 1.5, Enum.EasingStyle.Linear)
			task.wait(2.6 + math.random() * 1.4)
		end
	end)

	return btn
end

-- ─────────────────────────────────────────────
-- UI
-- ─────────────────────────────────────────────
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GARAMA_DNS"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.DisplayOrder = 999
protect(ScreenGui)

local BASE_W, BASE_H = 210, 110
local BASE_CONFIG_H = 168
local uiScale = math.clamp(Saved.size, 0.75, 1.5)

local function S(n)
	return math.floor(n * uiScale + 0.5)
end

local W = S(BASE_W)
local H = S(BASE_H)
local CH = S(BASE_CONFIG_H)

local Shadow = Instance.new("ImageLabel")
Shadow.Name = "Shadow"
Shadow.Size = UDim2.new(0, W + 36, 0, H + 36)
Shadow.Position = UDim2.new(0.5, -(W + 36) / 2, 0.5, -(H + 36) / 2)
Shadow.BackgroundTransparency = 1
Shadow.Image = "rbxassetid://6014261993"
Shadow.ImageColor3 = Color3.new(0, 0, 0)
Shadow.ImageTransparency = 0.48
Shadow.ScaleType = Enum.ScaleType.Slice
Shadow.SliceCenter = Rect.new(49, 49, 450, 450)
Shadow.ZIndex = 0
Shadow.Parent = ScreenGui

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, W, 0, H)
Main.Position = UDim2.new(0.5, -W / 2, 0.5, -H / 2)
Main.BackgroundColor3 = C.bg
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Parent = ScreenGui
corner(Main, S(11))
stroke(Main, C.accent, 1.5, 0.42)

local Particles = Instance.new("Folder")
Particles.Name = "Particles"
Particles.Parent = Main

local particleList = {}
for i = 1, 11 do
	local p = Instance.new("Frame")
	p.Size = UDim2.new(0, math.random(2, 3), 0, math.random(2, 3))
	p.Position = UDim2.new(0, math.random(5, math.max(10, W - 8)), 0, math.random(38, math.max(45, H - 10)))
	p.BackgroundColor3 = C.white
	p.BackgroundTransparency = math.random(48, 80) / 100
	p.BorderSizePixel = 0
	p.ZIndex = 1
	p.Parent = Particles
	corner(p, 99)
	table.insert(particleList, {
		frame = p,
		sx = (math.random() - 0.5) * 15,
		sy = (math.random() - 0.5) * 11,
	})
end

local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, S(36))
Header.BackgroundColor3 = C.accentDark
Header.BorderSizePixel = 0
Header.Parent = Main
corner(Header, S(11))

local HeaderFix = Instance.new("Frame")
HeaderFix.Size = UDim2.new(1, 0, 0, S(12))
HeaderFix.Position = UDim2.new(0, 0, 1, -S(12))
HeaderFix.BackgroundColor3 = C.accentDark
HeaderFix.BorderSizePixel = 0
HeaderFix.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -S(90), 0, S(16))
Title.Position = UDim2.new(0, S(10), 0, S(3))
Title.BackgroundTransparency = 1
Title.Text = "GARAMA DNS"
Title.Font = Enum.Font.GothamBlack
Title.TextSize = S(13)
Title.TextColor3 = C.white
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header
textStroke(Title, Color3.fromRGB(0, 30, 100), 1.3)

local StatusDot = Instance.new("Frame")
StatusDot.Size = UDim2.new(0, S(6), 0, S(6))
StatusDot.Position = UDim2.new(0, S(10), 0, S(22))
StatusDot.BackgroundColor3 = C.green
StatusDot.BorderSizePixel = 0
StatusDot.Parent = Header
corner(StatusDot, 99)

local SubTitle = Instance.new("TextLabel")
SubTitle.Size = UDim2.new(1, -S(95), 0, S(12))
SubTitle.Position = UDim2.new(0, S(20), 0, S(20))
SubTitle.BackgroundTransparency = 1
SubTitle.Text = "0 fps · 0 ms"
SubTitle.Font = Enum.Font.GothamMedium
SubTitle.TextSize = S(10)
SubTitle.TextColor3 = Color3.fromRGB(175, 195, 235)
SubTitle.TextXAlignment = Enum.TextXAlignment.Left
SubTitle.Parent = Header

local LockBtn = Instance.new("TextButton")
LockBtn.Name = "LockBtn"
LockBtn.Size = UDim2.new(0, S(48), 0, S(20))
LockBtn.Position = UDim2.new(1, -S(80), 0.5, -S(10))
LockBtn.BackgroundColor3 = C.darkGray
LockBtn.BorderSizePixel = 0
LockBtn.Text = "Unlock"
LockBtn.Font = Enum.Font.GothamBold
LockBtn.TextSize = S(10)
LockBtn.TextColor3 = C.white
LockBtn.AutoButtonColor = false
LockBtn.Parent = Header
corner(LockBtn, 6)
textStroke(LockBtn, Color3.fromRGB(0, 0, 0), 0.8)

local PlusBtn = Instance.new("TextButton")
PlusBtn.Name = "PlusBtn"
PlusBtn.Size = UDim2.new(0, S(22), 0, S(22))
PlusBtn.Position = UDim2.new(1, -S(30), 0.5, -S(11))
PlusBtn.BackgroundColor3 = C.accent
PlusBtn.BorderSizePixel = 0
PlusBtn.Text = "+"
PlusBtn.Font = Enum.Font.GothamBlack
PlusBtn.TextSize = S(16)
PlusBtn.TextColor3 = C.white
PlusBtn.AutoButtonColor = false
PlusBtn.Parent = Header
corner(PlusBtn, 6)
textStroke(PlusBtn, Color3.fromRGB(0, 40, 120), 1)

local StartBtn = make3DButton(Main, "START", UDim2.new(1, -S(18), 0, S(34)), UDim2.new(0, S(9), 0, S(46)), C.accent)
StartBtn.TextSize = S(14)

-- ─────────────────────────────────────────────
-- CONFIG
-- ─────────────────────────────────────────────
local ConfigOpen = false

local ConfigPanel = Instance.new("Frame")
ConfigPanel.Name = "ConfigPanel"
ConfigPanel.Size = UDim2.new(1, 0, 0, 0)
ConfigPanel.Position = UDim2.new(0, 0, 1, 0)
ConfigPanel.BackgroundColor3 = Color3.fromRGB(10, 12, 19)
ConfigPanel.BorderSizePixel = 0
ConfigPanel.ClipsDescendants = true
ConfigPanel.ZIndex = 10
ConfigPanel.Parent = Main
corner(ConfigPanel, S(11))

local ConfigShine = Instance.new("Frame")
ConfigShine.Size = UDim2.new(0.38, 0, 1.6, 0)
ConfigShine.Position = UDim2.new(-0.5, 0, -0.3, 0)
ConfigShine.BackgroundColor3 = Color3.fromRGB(70, 140, 255)
ConfigShine.BackgroundTransparency = 0.86
ConfigShine.BorderSizePixel = 0
ConfigShine.Rotation = 18
ConfigShine.ZIndex = 11
ConfigShine.Parent = ConfigPanel
corner(ConfigShine, 5)

task.spawn(function()
	while ConfigPanel and ConfigPanel.Parent do
		ConfigShine.Position = UDim2.new(-0.55, 0, -0.3, 0)
		tween(ConfigShine, { Position = UDim2.new(1.3, 0, -0.3, 0) }, 2.1, Enum.EasingStyle.Linear)
		task.wait(3.4)
	end
end)

local ConfigInner = Instance.new("Frame")
ConfigInner.Size = UDim2.new(1, -S(14), 0, CH - S(10))
ConfigInner.Position = UDim2.new(0, S(7), 0, S(6))
ConfigInner.BackgroundTransparency = 1
ConfigInner.ZIndex = 12
ConfigInner.Parent = ConfigPanel

local ConfigTitle = Instance.new("TextLabel")
ConfigTitle.Size = UDim2.new(1, 0, 0, S(16))
ConfigTitle.BackgroundTransparency = 1
ConfigTitle.Text = "CONFIG"
ConfigTitle.Font = Enum.Font.GothamBlack
ConfigTitle.TextSize = S(12)
ConfigTitle.TextColor3 = C.white
ConfigTitle.TextXAlignment = Enum.TextXAlignment.Left
ConfigTitle.ZIndex = 12
ConfigTitle.Parent = ConfigInner
textStroke(ConfigTitle, Color3.fromRGB(0, 40, 110), 1.1)

local function makeRow(parent, label, default, y)
	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(0, S(46), 0, S(22))
	lbl.Position = UDim2.new(0, 0, 0, y)
	lbl.BackgroundTransparency = 1
	lbl.Text = label
	lbl.Font = Enum.Font.GothamBold
	lbl.TextSize = S(11)
	lbl.TextColor3 = C.gray
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 12
	lbl.Parent = parent

	local box = Instance.new("TextBox")
	box.Size = UDim2.new(1, -S(50), 0, S(24))
	box.Position = UDim2.new(0, S(48), 0, y - 1)
	box.BackgroundColor3 = C.input
	box.BorderSizePixel = 0
	box.Text = default
	box.Font = Enum.Font.GothamBold
	box.TextSize = S(12)
	box.TextColor3 = C.white
	box.ClearTextOnFocus = false
	box.ZIndex = 12
	box.Parent = parent
	corner(box, 7)
	return box
end

local PowerBox = makeRow(ConfigInner, "Power", string.format("%.1f", Engine.power / 1000000), S(24))
local DelayBox = makeRow(ConfigInner, "Delay", string.format("%.3f", Engine.delay), S(52))

local KeyLabel = Instance.new("TextLabel")
KeyLabel.Size = UDim2.new(0, S(46), 0, S(22))
KeyLabel.Position = UDim2.new(0, 0, 0, S(80))
KeyLabel.BackgroundTransparency = 1
KeyLabel.Text = "Key"
KeyLabel.Font = Enum.Font.GothamBold
KeyLabel.TextSize = S(11)
KeyLabel.TextColor3 = C.gray
KeyLabel.TextXAlignment = Enum.TextXAlignment.Left
KeyLabel.ZIndex = 12
KeyLabel.Parent = ConfigInner

local KeyBtn = Instance.new("TextButton")
KeyBtn.Size = UDim2.new(1, -S(50), 0, S(24))
KeyBtn.Position = UDim2.new(0, S(48), 0, S(79))
KeyBtn.BackgroundColor3 = C.input
KeyBtn.BorderSizePixel = 0
KeyBtn.Text = Saved.key
KeyBtn.Font = Enum.Font.GothamBold
KeyBtn.TextSize = S(12)
KeyBtn.TextColor3 = C.white
KeyBtn.AutoButtonColor = false
KeyBtn.ZIndex = 12
KeyBtn.Parent = ConfigInner
corner(KeyBtn, 7)

-- Size UI
local SizeLabel = Instance.new("TextLabel")
SizeLabel.Size = UDim2.new(0, S(46), 0, S(22))
SizeLabel.Position = UDim2.new(0, 0, 0, S(108))
SizeLabel.BackgroundTransparency = 1
SizeLabel.Text = "Size"
SizeLabel.Font = Enum.Font.GothamBold
SizeLabel.TextSize = S(11)
SizeLabel.TextColor3 = C.gray
SizeLabel.TextXAlignment = Enum.TextXAlignment.Left
SizeLabel.ZIndex = 12
SizeLabel.Parent = ConfigInner

local SizeRow = Instance.new("Frame")
SizeRow.Size = UDim2.new(1, -S(50), 0, S(24))
SizeRow.Position = UDim2.new(0, S(48), 0, S(107))
SizeRow.BackgroundTransparency = 1
SizeRow.ZIndex = 12
SizeRow.Parent = ConfigInner

local SizeMinus = Instance.new("TextButton")
SizeMinus.Size = UDim2.new(0, S(28), 1, 0)
SizeMinus.BackgroundColor3 = C.darkGray
SizeMinus.BorderSizePixel = 0
SizeMinus.Text = "−"
SizeMinus.Font = Enum.Font.GothamBlack
SizeMinus.TextSize = S(16)
SizeMinus.TextColor3 = C.white
SizeMinus.AutoButtonColor = false
SizeMinus.ZIndex = 12
SizeMinus.Parent = SizeRow
corner(SizeMinus, 6)

local SizeValue = Instance.new("TextLabel")
SizeValue.Size = UDim2.new(1, -S(60), 1, 0)
SizeValue.Position = UDim2.new(0, S(30), 0, 0)
SizeValue.BackgroundColor3 = C.input
SizeValue.BorderSizePixel = 0
SizeValue.Text = string.format("%.0f%%", uiScale * 100)
SizeValue.Font = Enum.Font.GothamBold
SizeValue.TextSize = S(11)
SizeValue.TextColor3 = C.white
SizeValue.ZIndex = 12
SizeValue.Parent = SizeRow
corner(SizeValue, 6)

local SizePlus = Instance.new("TextButton")
SizePlus.Size = UDim2.new(0, S(28), 1, 0)
SizePlus.Position = UDim2.new(1, -S(28), 0, 0)
SizePlus.BackgroundColor3 = C.darkGray
SizePlus.BorderSizePixel = 0
SizePlus.Text = "+"
SizePlus.Font = Enum.Font.GothamBlack
SizePlus.TextSize = S(16)
SizePlus.TextColor3 = C.white
SizePlus.AutoButtonColor = false
SizePlus.ZIndex = 12
SizePlus.Parent = SizeRow
corner(SizePlus, 6)

local SizeHint = Instance.new("TextLabel")
SizeHint.Size = UDim2.new(1, 0, 0, S(14))
SizeHint.Position = UDim2.new(0, 0, 0, S(138))
SizeHint.BackgroundTransparency = 1
SizeHint.Text = "Auto-guarda al cambiar"
SizeHint.Font = Enum.Font.Gotham
SizeHint.TextSize = S(9)
SizeHint.TextColor3 = Color3.fromRGB(90, 100, 120)
SizeHint.TextXAlignment = Enum.TextXAlignment.Left
SizeHint.ZIndex = 12
SizeHint.Parent = ConfigInner

-- ─────────────────────────────────────────────
-- STATE + LOGIC
-- ─────────────────────────────────────────────
local locked = false
local keybind = Enum.KeyCode[Saved.key] or Enum.KeyCode.G
local capturing = false
local sizing = false

local function persist()
	saveConfig({
		power = Engine.power,
		delay = Engine.delay,
		key   = keybind.Name,
		size  = uiScale,
	})
end

-- Size con animación suave
local function applySize(newScale)
	if sizing then return end
	local target = math.clamp(newScale, 0.75, 1.5)
	if math.abs(target - uiScale) < 0.01 then return end

	sizing = true
	uiScale = target

	local newW = S(BASE_W)
	local newH = S(BASE_H)
	local newCH = S(BASE_CONFIG_H)

	local wasOpen = ConfigOpen
	local targetMainH = wasOpen and (newH + newCH) or newH
	local curPos = Main.Position

	-- Animar tamaño principal + sombra
	tween(Main, { Size = UDim2.new(0, newW, 0, targetMainH) }, 0.32, Enum.EasingStyle.Quint)
	tween(Shadow, {
		Size = UDim2.new(0, newW + 36, 0, targetMainH + 36),
		Position = UDim2.new(curPos.X.Scale, curPos.X.Offset - 18, curPos.Y.Scale, curPos.Y.Offset - 18)
	}, 0.32, Enum.EasingStyle.Quint)

	if wasOpen then
		tween(ConfigPanel, {
			Size = UDim2.new(1, 0, 0, newCH),
			Position = UDim2.new(0, 0, 1, -newCH)
		}, 0.32, Enum.EasingStyle.Quint)
	end

	-- Actualizar variables y textos
	W, H, CH = newW, newH, newCH
	SizeValue.Text = string.format("%.0f%%", uiScale * 100)

	-- Re-escalar elementos clave con tween suave
	tween(Header, { Size = UDim2.new(1, 0, 0, S(36)) }, 0.28)
	Title.TextSize = S(13)
	SubTitle.TextSize = S(10)
	LockBtn.Size = UDim2.new(0, S(48), 0, S(20))
	LockBtn.Position = UDim2.new(1, -S(80), 0.5, -S(10))
	LockBtn.TextSize = S(10)
	PlusBtn.Size = UDim2.new(0, S(22), 0, S(22))
	PlusBtn.Position = UDim2.new(1, -S(30), 0.5, -S(11))
	PlusBtn.TextSize = S(16)
	StartBtn.Size = UDim2.new(1, -S(18), 0, S(34))
	StartBtn.Position = UDim2.new(0, S(9), 0, S(46))
	StartBtn.TextSize = S(14)

	persist()

	task.delay(0.35, function()
		sizing = false
	end)
end

local function openConfig()
	ConfigOpen = true
	PlusBtn.Text = "−"
	CH = S(BASE_CONFIG_H)
	tween(Main, { Size = UDim2.new(0, W, 0, H + CH) }, 0.28)
	tween(Shadow, { Size = UDim2.new(0, W + 36, 0, H + CH + 36) }, 0.28)
	tween(ConfigPanel, {
		Size = UDim2.new(1, 0, 0, CH),
		Position = UDim2.new(0, 0, 1, -CH)
	}, 0.28)
end

local function closeConfig()
	ConfigOpen = false
	PlusBtn.Text = "+"
	tween(ConfigPanel, {
		Size = UDim2.new(1, 0, 0, 0),
		Position = UDim2.new(0, 0, 1, 0)
	}, 0.24)
	tween(Main, { Size = UDim2.new(0, W, 0, H) }, 0.24)
	tween(Shadow, { Size = UDim2.new(0, W + 36, 0, H + 36) }, 0.24)
end

PlusBtn.MouseButton1Click:Connect(function()
	if ConfigOpen then closeConfig() else openConfig() end
	tween(PlusBtn, { Size = UDim2.new(0, S(18), 0, S(18)) }, 0.06)
	task.delay(0.07, function()
		tween(PlusBtn, { Size = UDim2.new(0, S(22), 0, S(22)) }, 0.09)
	end)
end)

local function addHover(btn, normal, hover)
	btn.MouseEnter:Connect(function()
		tween(btn, { BackgroundColor3 = hover }, 0.12)
	end)
	btn.MouseLeave:Connect(function()
		tween(btn, { BackgroundColor3 = normal }, 0.12)
	end)
end

addHover(PlusBtn, C.accent, Color3.fromRGB(50, 150, 255))
addHover(LockBtn, C.darkGray, Color3.fromRGB(48, 54, 70))
addHover(StartBtn, C.accent, Color3.fromRGB(50, 150, 255))
addHover(KeyBtn, C.input, Color3.fromRGB(32, 36, 50))
addHover(SizeMinus, C.darkGray, Color3.fromRGB(48, 54, 70))
addHover(SizePlus, C.darkGray, Color3.fromRGB(48, 54, 70))

-- Auto-save Power
PowerBox.FocusLost:Connect(function()
	local n = tonumber(PowerBox.Text)
	if n and n > 0 and n <= 50 then
		Engine.power = math.floor(n * 1000000)
		Engine.cache = nil
		Engine.cacheKey = nil
		PowerBox.Text = string.format("%.1f", n)
		persist()
	else
		PowerBox.Text = string.format("%.1f", Engine.power / 1000000)
	end
end)

-- Auto-save Delay
DelayBox.FocusLost:Connect(function()
	local n = tonumber(DelayBox.Text)
	if n and n >= 0.01 and n <= 10 then
		Engine.delay = n
		DelayBox.Text = string.format("%.3f", n)
		persist()
	else
		DelayBox.Text = string.format("%.3f", Engine.delay)
	end
end)

-- Size UI con animación
SizeMinus.MouseButton1Click:Connect(function()
	applySize(uiScale - 0.1)
end)
SizePlus.MouseButton1Click:Connect(function()
	applySize(uiScale + 0.1)
end)

local function updateStartVisual()
	if Engine.running then
		StartBtn.Text = "STOP"
		StartBtn.BackgroundColor3 = C.red
	else
		StartBtn.Text = "START"
		StartBtn.BackgroundColor3 = C.accent
	end
end

local function toggleEngine()
	if Engine.running then Engine.stop() else Engine.start() end
	updateStartVisual()
end

StartBtn.MouseButton1Click:Connect(toggleEngine)

local function beginCapture()
	capturing = true
	KeyBtn.Text = "..."
end

local function endCapture()
	capturing = false
	KeyBtn.Text = keybind.Name
	persist()
end

KeyBtn.MouseButton1Click:Connect(beginCapture)

LockBtn.MouseButton1Click:Connect(function()
	locked = not locked
	LockBtn.Text = locked and "Lock" or "Unlock"
	tween(LockBtn, {
		BackgroundColor3 = locked and Color3.fromRGB(55, 32, 40) or C.darkGray
	}, 0.12)
end)

-- Drag
local dragging, dragStart, startPos
Header.InputBegan:Connect(function(input)
	if locked then return end
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = Main.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then dragging = false end
		end)
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and not locked and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - dragStart
		local newPos = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		Main.Position = newPos
		Shadow.Position = UDim2.new(newPos.X.Scale, newPos.X.Offset - 18, newPos.Y.Scale, newPos.Y.Offset - 18)
	end
end)

UserInputService.InputBegan:Connect(function(input, gpe)
	if capturing then
		if input.KeyCode ~= Enum.KeyCode.Unknown and input.KeyCode ~= Enum.KeyCode.Escape then
			keybind = input.KeyCode
			endCapture()
		elseif input.KeyCode == Enum.KeyCode.Escape then
			endCapture()
		end
		return
	end
	if gpe then return end
	if input.KeyCode == keybind then
		toggleEngine()
	end
end)

-- Partículas
RunService.RenderStepped:Connect(function(dt)
	for _, p in ipairs(particleList) do
		local f = p.frame
		local x = f.Position.X.Offset + p.sx * dt
		local y = f.Position.Y.Offset + p.sy * dt
		if x < 3 or x > W - 6 then p.sx = -p.sx end
		if y < 36 or y > H - 6 then p.sy = -p.sy end
		f.Position = UDim2.new(0, math.clamp(x, 3, W - 6), 0, math.clamp(y, 36, H - 6))
	end
end)

local function getClientPing()
	local ping = 0
	pcall(function()
		ping = math.floor(LocalPlayer:GetNetworkPing() * 1000 + 0.5)
	end)
	return ping
end

task.spawn(function()
	local frames, elapsed = 0, 0
	RunService.Heartbeat:Connect(function(dt)
		frames += 1
		elapsed += dt
		if elapsed >= 0.5 then
			local fps = math.floor(frames / elapsed + 0.5)
			local clientPing = getClientPing()
			SubTitle.Text = fps .. " fps · " .. clientPing .. " ms"
			if clientPing < 80 then
				StatusDot.BackgroundColor3 = C.green
			elseif clientPing < 150 then
				StatusDot.BackgroundColor3 = C.amber
			else
				StatusDot.BackgroundColor3 = C.red
			end
			frames, elapsed = 0, 0
		end
	end)
end)

task.spawn(function()
	while ScreenGui.Parent do
		updateStartVisual()
		task.wait(0.12)
	end
end)

-- Entrada suave
Main.Size = UDim2.new(0, 0, 0, 0)
Main.BackgroundTransparency = 1
Shadow.ImageTransparency = 1
tween(Main, { Size = UDim2.new(0, W, 0, H), BackgroundTransparency = 0 }, 0.32, Enum.EasingStyle.Back)
tween(Shadow, { ImageTransparency = 0.48 }, 0.4)

updateStartVisual()
tryResolveAsync()