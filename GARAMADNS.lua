--[[
    GARAMA DNS
    Modificado desde MAXXX DNS
    Colores: azul fuerte / blanco / gris / negro
    + abre config desde abajo | Unlock/Lock | partículas | animaciones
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
-- ENGINE (sin cambios)
-- ─────────────────────────────────────────────
local Engine = {}
Engine.running = false
Engine.thread = nil
Engine.remote = nil
Engine.resolving = false
Engine.fires = 0
Engine.lastError = nil
Engine.power = 4200000
Engine.delay = 0.185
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
-- COLORES GARAMA
-- ─────────────────────────────────────────────
local C = {
	bg          = Color3.fromRGB(8, 10, 16),
	panel       = Color3.fromRGB(14, 16, 24),
	input       = Color3.fromRGB(22, 24, 34),
	accent      = Color3.fromRGB(0, 110, 255),      -- azul fuerte
	accentDark  = Color3.fromRGB(0, 70, 190),
	white       = Color3.fromRGB(245, 247, 255),
	gray        = Color3.fromRGB(140, 148, 165),
	darkGray    = Color3.fromRGB(35, 38, 50),
	green       = Color3.fromRGB(60, 220, 140),
	amber       = Color3.fromRGB(240, 185, 60),
	red         = Color3.fromRGB(230, 55, 90),
	shadow      = Color3.fromRGB(0, 0, 0),
}

-- ─────────────────────────────────────────────
-- UI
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
	c.CornerRadius = UDim.new(0, r or 10)
	c.Parent = obj
	return c
end

local function stroke(obj, color, thickness, transparency)
	local s = Instance.new("UIStroke")
	s.Color = color or C.accent
	s.Thickness = thickness or 1.4
	s.Transparency = transparency or 0.35
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = obj
	return s
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GARAMA_DNS"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.DisplayOrder = 999
protect(ScreenGui)

local W, H = 280, 210
local CONFIG_H = 175

-- Sombra exterior
local Shadow = Instance.new("ImageLabel")
Shadow.Name = "Shadow"
Shadow.Size = UDim2.new(0, W + 50, 0, H + 50)
Shadow.Position = UDim2.new(0.5, -(W + 50) / 2, 0.5, -(H + 50) / 2)
Shadow.BackgroundTransparency = 1
Shadow.Image = "rbxassetid://6014261993"
Shadow.ImageColor3 = C.shadow
Shadow.ImageTransparency = 0.45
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
corner(Main, 14)
stroke(Main, C.accent, 1.6, 0.4)

-- Partículas (puntos blancos)
local Particles = Instance.new("Folder")
Particles.Name = "Particles"
Particles.Parent = Main

local particleList = {}
for i = 1, 18 do
	local p = Instance.new("Frame")
	p.Size = UDim2.new(0, math.random(2, 4), 0, math.random(2, 4))
	p.Position = UDim2.new(0, math.random(8, W - 12), 0, math.random(50, H - 20))
	p.BackgroundColor3 = C.white
	p.BackgroundTransparency = math.random(45, 80) / 100
	p.BorderSizePixel = 0
	p.ZIndex = 1
	p.Parent = Particles
	corner(p, 99)

	table.insert(particleList, {
		frame = p,
		speedX = (math.random() - 0.5) * 18,
		speedY = (math.random() - 0.5) * 14,
		baseTrans = p.BackgroundTransparency
	})
end

-- Header
local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, 46)
Header.BackgroundColor3 = C.accentDark
Header.BorderSizePixel = 0
Header.Parent = Main
corner(Header, 14)

local HeaderFix = Instance.new("Frame")
HeaderFix.Size = UDim2.new(1, 0, 0, 16)
HeaderFix.Position = UDim2.new(0, 0, 1, -16)
HeaderFix.BackgroundColor3 = C.accentDark
HeaderFix.BorderSizePixel = 0
HeaderFix.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -110, 1, 0)
Title.Position = UDim2.new(0, 14, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "GARAMA DNS"
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.TextColor3 = C.white
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

-- Status
local StatusDot = Instance.new("Frame")
StatusDot.Size = UDim2.new(0, 7, 0, 7)
StatusDot.Position = UDim2.new(0, 14, 0, 32)
StatusDot.BackgroundColor3 = C.green
StatusDot.BorderSizePixel = 0
StatusDot.Parent = Header
corner(StatusDot, 99)

local SubTitle = Instance.new("TextLabel")
SubTitle.Size = UDim2.new(1, -120, 0, 14)
SubTitle.Position = UDim2.new(0, 26, 0, 28)
SubTitle.BackgroundTransparency = 1
SubTitle.Text = "0 fps · 0 ms"
SubTitle.Font = Enum.Font.Gotham
SubTitle.TextSize = 11
SubTitle.TextColor3 = Color3.fromRGB(180, 195, 230)
SubTitle.TextXAlignment = Enum.TextXAlignment.Left
SubTitle.Parent = Header

-- Unlock / Lock (texto, no icono)
local LockBtn = Instance.new("TextButton")
LockBtn.Name = "LockBtn"
LockBtn.Size = UDim2.new(0, 58, 0, 26)
LockBtn.Position = UDim2.new(1, -100, 0.5, -13)
LockBtn.BackgroundColor3 = C.darkGray
LockBtn.BorderSizePixel = 0
LockBtn.Text = "Unlock"
LockBtn.Font = Enum.Font.GothamMedium
LockBtn.TextSize = 12
LockBtn.TextColor3 = C.white
LockBtn.AutoButtonColor = false
LockBtn.Parent = Header
corner(LockBtn, 7)

-- Botón +
local PlusBtn = Instance.new("TextButton")
PlusBtn.Name = "PlusBtn"
PlusBtn.Size = UDim2.new(0, 28, 0, 28)
PlusBtn.Position = UDim2.new(1, -38, 0.5, -14)
PlusBtn.BackgroundColor3 = C.accent
PlusBtn.BorderSizePixel = 0
PlusBtn.Text = "+"
PlusBtn.Font = Enum.Font.GothamBold
PlusBtn.TextSize = 20
PlusBtn.TextColor3 = C.white
PlusBtn.AutoButtonColor = false
PlusBtn.Parent = Header
corner(PlusBtn, 7)

-- Contenido principal
local Content = Instance.new("Frame")
Content.Name = "Content"
Content.Size = UDim2.new(1, -20, 1, -60)
Content.Position = UDim2.new(0, 10, 0, 54)
Content.BackgroundTransparency = 1
Content.Parent = Main

local StartBtn = Instance.new("TextButton")
StartBtn.Size = UDim2.new(1, 0, 0, 38)
StartBtn.Position = UDim2.new(0, 0, 0, 6)
StartBtn.BackgroundColor3 = C.accent
StartBtn.BorderSizePixel = 0
StartBtn.Text = "START"
StartBtn.Font = Enum.Font.GothamBold
StartBtn.TextSize = 14
StartBtn.TextColor3 = C.white
StartBtn.AutoButtonColor = false
StartBtn.Parent = Content
corner(StartBtn, 10)
stroke(StartBtn, C.white, 1, 0.85)

local PowerDisplay = Instance.new("TextLabel")
PowerDisplay.Size = UDim2.new(0.5, -6, 0, 28)
PowerDisplay.Position = UDim2.new(0, 0, 0, 56)
PowerDisplay.BackgroundColor3 = C.panel
PowerDisplay.BorderSizePixel = 0
PowerDisplay.Text = "Power  4.2 MB"
PowerDisplay.Font = Enum.Font.GothamMedium
PowerDisplay.TextSize = 12
PowerDisplay.TextColor3 = C.white
PowerDisplay.Parent = Content
corner(PowerDisplay, 8)

local DelayDisplay = Instance.new("TextLabel")
DelayDisplay.Size = UDim2.new(0.5, -6, 0, 28)
DelayDisplay.Position = UDim2.new(0.5, 6, 0, 56)
DelayDisplay.BackgroundColor3 = C.panel
DelayDisplay.BorderSizePixel = 0
DelayDisplay.Text = "Delay  0.185s"
DelayDisplay.Font = Enum.Font.GothamMedium
DelayDisplay.TextSize = 12
DelayDisplay.TextColor3 = C.white
DelayDisplay.Parent = Content
corner(DelayDisplay, 8)

local KeyDisplay = Instance.new("TextLabel")
KeyDisplay.Size = UDim2.new(1, 0, 0, 26)
KeyDisplay.Position = UDim2.new(0, 0, 0, 94)
KeyDisplay.BackgroundColor3 = C.panel
KeyDisplay.BorderSizePixel = 0
KeyDisplay.Text = "Keybind  G"
KeyDisplay.Font = Enum.Font.GothamMedium
KeyDisplay.TextSize = 12
KeyDisplay.TextColor3 = C.gray
KeyDisplay.Parent = Content
corner(KeyDisplay, 8)

-- ─────────────────────────────────────────────
-- PANEL DE CONFIGURACIÓN (se abre desde abajo)
-- ─────────────────────────────────────────────
local ConfigOpen = false

local ConfigPanel = Instance.new("Frame")
ConfigPanel.Name = "ConfigPanel"
ConfigPanel.Size = UDim2.new(1, 0, 0, 0)
ConfigPanel.Position = UDim2.new(0, 0, 1, 0)
ConfigPanel.BackgroundColor3 = Color3.fromRGB(12, 14, 22)
ConfigPanel.BorderSizePixel = 0
ConfigPanel.ClipsDescendants = true
ConfigPanel.ZIndex = 10
ConfigPanel.Parent = Main
corner(ConfigPanel, 14)

local ConfigInner = Instance.new("Frame")
ConfigInner.Size = UDim2.new(1, -20, 0, CONFIG_H - 16)
ConfigInner.Position = UDim2.new(0, 10, 0, 10)
ConfigInner.BackgroundTransparency = 1
ConfigInner.Parent = ConfigPanel

local ConfigTitle = Instance.new("TextLabel")
ConfigTitle.Size = UDim2.new(1, 0, 0, 22)
ConfigTitle.BackgroundTransparency = 1
ConfigTitle.Text = "Configuración"
ConfigTitle.Font = Enum.Font.GothamBold
ConfigTitle.TextSize = 14
ConfigTitle.TextColor3 = C.white
ConfigTitle.TextXAlignment = Enum.TextXAlignment.Left
ConfigTitle.Parent = ConfigInner

-- Power
local function makeConfigRow(parent, label, default, y)
	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(0, 55, 0, 26)
	lbl.Position = UDim2.new(0, 0, 0, y)
	lbl.BackgroundTransparency = 1
	lbl.Text = label
	lbl.Font = Enum.Font.Gotham
	lbl.TextSize = 12
	lbl.TextColor3 = C.gray
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.Parent = parent

	local box = Instance.new("TextBox")
	box.Size = UDim2.new(1, -60, 0, 28)
	box.Position = UDim2.new(0, 58, 0, y - 1)
	box.BackgroundColor3 = C.input
	box.BorderSizePixel = 0
	box.Text = default
	box.Font = Enum.Font.GothamMedium
	box.TextSize = 13
	box.TextColor3 = C.white
	box.ClearTextOnFocus = false
	box.Parent = parent
	corner(box, 8)
	return box
end

local PowerBox = makeConfigRow(ConfigInner, "Power", "4.2", 32)
local DelayBox = makeConfigRow(ConfigInner, "Delay", "0.185", 68)

-- Keybind row
local KeyLabel = Instance.new("TextLabel")
KeyLabel.Size = UDim2.new(0, 55, 0, 26)
KeyLabel.Position = UDim2.new(0, 0, 0, 104)
KeyLabel.BackgroundTransparency = 1
KeyLabel.Text = "Key"
KeyLabel.Font = Enum.Font.Gotham
KeyLabel.TextSize = 12
KeyLabel.TextColor3 = C.gray
KeyLabel.TextXAlignment = Enum.TextXAlignment.Left
KeyLabel.Parent = ConfigInner

local KeyBtn = Instance.new("TextButton")
KeyBtn.Size = UDim2.new(1, -60, 0, 28)
KeyBtn.Position = UDim2.new(0, 58, 0, 103)
KeyBtn.BackgroundColor3 = C.input
KeyBtn.BorderSizePixel = 0
KeyBtn.Text = "G"
KeyBtn.Font = Enum.Font.GothamMedium
KeyBtn.TextSize = 13
KeyBtn.TextColor3 = C.white
KeyBtn.AutoButtonColor = false
KeyBtn.Parent = ConfigInner
corner(KeyBtn, 8)

-- Apply + Save
local ApplyBtn = Instance.new("TextButton")
ApplyBtn.Size = UDim2.new(0.48, 0, 0, 30)
ApplyBtn.Position = UDim2.new(0, 0, 0, 140)
ApplyBtn.BackgroundColor3 = C.accent
ApplyBtn.BorderSizePixel = 0
ApplyBtn.Text = "Aplicar"
ApplyBtn.Font = Enum.Font.GothamBold
ApplyBtn.TextSize = 13
ApplyBtn.TextColor3 = C.white
ApplyBtn.AutoButtonColor = false
ApplyBtn.Parent = ConfigInner
corner(ApplyBtn, 8)

local SaveBtn = Instance.new("TextButton")
SaveBtn.Size = UDim2.new(0.48, 0, 0, 30)
SaveBtn.Position = UDim2.new(0.52, 0, 0, 140)
SaveBtn.BackgroundColor3 = C.darkGray
SaveBtn.BorderSizePixel = 0
SaveBtn.Text = "Save"
SaveBtn.Font = Enum.Font.GothamBold
SaveBtn.TextSize = 13
SaveBtn.TextColor3 = C.white
SaveBtn.AutoButtonColor = false
SaveBtn.Parent = ConfigInner
corner(SaveBtn, 8)

-- ─────────────────────────────────────────────
-- ANIMACIONES
-- ─────────────────────────────────────────────
local locked = false
local keybind = Enum.KeyCode.G
local capturing = false

local function tween(obj, props, time, style, dir)
	local t = TweenService:Create(obj, TweenInfo.new(time or 0.28, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
	t:Play()
	return t
end

local function openConfig()
	ConfigOpen = true
	PlusBtn.Text = "−"
	tween(Main, { Size = UDim2.new(0, W, 0, H + CONFIG_H) }, 0.32)
	tween(Shadow, { Size = UDim2.new(0, W + 50, 0, H + CONFIG_H + 50) }, 0.32)
	tween(ConfigPanel, {
		Size = UDim2.new(1, 0, 0, CONFIG_H),
		Position = UDim2.new(0, 0, 1, -CONFIG_H)
	}, 0.32)
end

local function closeConfig()
	ConfigOpen = false
	PlusBtn.Text = "+"
	tween(ConfigPanel, {
		Size = UDim2.new(1, 0, 0, 0),
		Position = UDim2.new(0, 0, 1, 0)
	}, 0.28)
	tween(Main, { Size = UDim2.new(0, W, 0, H) }, 0.28)
	tween(Shadow, { Size = UDim2.new(0, W + 50, 0, H + 50) }, 0.28)
end

PlusBtn.MouseButton1Click:Connect(function()
	if ConfigOpen then closeConfig() else openConfig() end
	-- efecto de escala al click
	tween(PlusBtn, { Size = UDim2.new(0, 24, 0, 24) }, 0.08)
	task.delay(0.09, function()
		tween(PlusBtn, { Size = UDim2.new(0, 28, 0, 28) }, 0.12)
	end)
end)

-- Hover effects
local function addHover(btn, normal, hover)
	btn.MouseEnter:Connect(function()
		tween(btn, { BackgroundColor3 = hover }, 0.15)
	end)
	btn.MouseLeave:Connect(function()
		tween(btn, { BackgroundColor3 = normal }, 0.15)
	end)
end

addHover(PlusBtn, C.accent, Color3.fromRGB(40, 140, 255))
addHover(LockBtn, C.darkGray, Color3.fromRGB(50, 55, 70))
addHover(StartBtn, C.accent, Color3.fromRGB(40, 140, 255))
addHover(ApplyBtn, C.accent, Color3.fromRGB(40, 140, 255))
addHover(SaveBtn, C.darkGray, Color3.fromRGB(50, 55, 70))
addHover(KeyBtn, C.input, Color3.fromRGB(32, 36, 50))

-- ─────────────────────────────────────────────
-- LÓGICA
-- ─────────────────────────────────────────────
local function updateDisplays()
	PowerDisplay.Text = string.format("Power  %.1f MB", Engine.power / 1000000)
	DelayDisplay.Text = string.format("Delay  %.3fs", Engine.delay)
	KeyDisplay.Text = "Keybind  " .. keybind.Name
	KeyBtn.Text = keybind.Name
end

local function updateStartVisual()
	if Engine.running then
		StartBtn.Text = "STOP"
		StartBtn.BackgroundColor3 = C.red
	else
		StartBtn.Text = "START"
		StartBtn.BackgroundColor3 = C.accent
	end
end

PowerBox.FocusLost:Connect(function()
	local n = tonumber(PowerBox.Text)
	if n and n > 0 and n <= 50 then
		Engine.power = math.floor(n * 1000000)
		Engine.cache = nil
		Engine.cacheKey = nil
		PowerBox.Text = string.format("%.1f", n)
	else
		PowerBox.Text = string.format("%.1f", Engine.power / 1000000)
	end
	updateDisplays()
end)

DelayBox.FocusLost:Connect(function()
	local n = tonumber(DelayBox.Text)
	if n and n >= 0.01 and n <= 10 then
		Engine.delay = n
		DelayBox.Text = string.format("%.3f", n)
	else
		DelayBox.Text = string.format("%.3f", Engine.delay)
	end
	updateDisplays()
end)

ApplyBtn.MouseButton1Click:Connect(function()
	local n = tonumber(PowerBox.Text)
	if n and n > 0 and n <= 50 then
		Engine.power = math.floor(n * 1000000)
		Engine.cache = nil
		Engine.cacheKey = nil
	end
	local d = tonumber(DelayBox.Text)
	if d and d >= 0.01 and d <= 10 then
		Engine.delay = d
	end
	updateDisplays()
	ApplyBtn.Text = "✓ Aplicado"
	task.delay(0.9, function()
		if ApplyBtn and ApplyBtn.Parent then ApplyBtn.Text = "Aplicar" end
	end)
end)

local function toggleEngine()
	if Engine.running then Engine.stop() else Engine.start() end
	updateStartVisual()
end

StartBtn.MouseButton1Click:Connect(toggleEngine)

-- Key capture
local function beginCapture()
	capturing = true
	KeyBtn.Text = "..."
	KeyDisplay.Text = "Keybind  ..."
end

local function endCapture()
	capturing = false
	KeyBtn.Text = keybind.Name
	KeyDisplay.Text = "Keybind  " .. keybind.Name
end

KeyBtn.MouseButton1Click:Connect(beginCapture)

SaveBtn.MouseButton1Click:Connect(function()
	pcall(function()
		writefile("garama_dns_config.json", HttpService:JSONEncode({
			power = Engine.power,
			delay = Engine.delay,
			key = keybind.Name
		}))
	end)
	SaveBtn.Text = "Saved!"
	task.delay(0.9, function()
		if SaveBtn and SaveBtn.Parent then SaveBtn.Text = "Save" end
	end)
end)

-- Lock / Unlock
LockBtn.MouseButton1Click:Connect(function()
	locked = not locked
	LockBtn.Text = locked and "Lock" or "Unlock"
	tween(LockBtn, {
		BackgroundColor3 = locked and Color3.fromRGB(60, 40, 40) or C.darkGray
	}, 0.15)
end)

-- Drag (respetando lock)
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
		Shadow.Position = UDim2.new(newPos.X.Scale, newPos.X.Offset - 25, newPos.Y.Scale, newPos.Y.Offset - 25)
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

-- Partículas animadas
RunService.RenderStepped:Connect(function(dt)
	for _, p in ipairs(particleList) do
		local f = p.frame
		local x = f.Position.X.Offset + p.speedX * dt
		local y = f.Position.Y.Offset + p.speedY * dt

		if x < 4 or x > W - 10 then p.speedX = -p.speedX end
		if y < 48 or y > H - 10 then p.speedY = -p.speedY end

		f.Position = UDim2.new(0, math.clamp(x, 4, W - 10), 0, math.clamp(y, 48, H - 10))
	end
end)

-- FPS + Ping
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

-- Entrada suave al iniciar
Main.Size = UDim2.new(0, 0, 0, 0)
Main.BackgroundTransparency = 1
Shadow.ImageTransparency = 1

tween(Main, { Size = UDim2.new(0, W, 0, H), BackgroundTransparency = 0 }, 0.4, Enum.EasingStyle.Back)
tween(Shadow, { ImageTransparency = 0.45 }, 0.5)

updateDisplays()
updateStartVisual()
tryResolveAsync()