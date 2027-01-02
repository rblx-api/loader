--[[
	GARAMA HUB  ·  SkyDNS Engine
	Diseño visual = GARAMA DNS (balloon 3D cartoon)
	Motor + animaciones + Color/Font/Size = SkyDNS
	Título "GARAMA HUB" cartoon 3D · LOCK/UNLOCK texto · botón Gui
]]

local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService      = game:GetService("HttpService")
local SoundService     = game:GetService("SoundService")

local LocalPlayer = Players.LocalPlayer
local playerGui   = LocalPlayer:WaitForChild("PlayerGui")

local function randName()
	local alpha = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
	local t = {}
	for i = 1, 12 do
		local k = math.random(1, #alpha)
		t[i] = string.sub(alpha, k, k)
	end
	return table.concat(t)
end

local function hostGui()
	local ok, h = pcall(function() return gethui() end)
	if ok and typeof(h) == "Instance" then return h end
	return playerGui
end

local ENV = (type(getgenv) == "function") and getgenv() or _G
do
	for _, key in ipairs({ "__garama_hub", "__planetagui", "__vallowt_dns_gui", "__garama_dns_gui" }) do
		local prev = ENV[key]
		if typeof(prev) == "Instance" then
			pcall(function() prev:Destroy() end)
		end
	end
end

local Persist = { file = "garama_hub.json", pending = false }

pcall(function()
	game:GetService("NetworkClient"):SetOutgoingKBPSLimit(math.huge)
end)

-- ============================================================
-- CLICK SOUND
-- ============================================================
local function makeClickSound(parent)
	local holder = Instance.new("Folder")
	holder.Name = randName()
	holder.Parent = parent
	local function add(id, vol, pitch)
		local s = Instance.new("Sound")
		s.Name = randName()
		s.SoundId = id
		s.Volume = vol
		s.PlaybackSpeed = pitch
		s.Parent = holder
		return s
	end
	local candidates = {
		add("rbxassetid://9118823103", 0.55, 1.15),
		add("rbxassetid://6895079853", 0.45, 1.25),
		add("rbxassetid://876939830",  0.40, 1.30),
	}
	local function play()
		for _, s in ipairs(candidates) do
			pcall(function()
				s.TimePosition = 0
				s:Play()
			end)
		end
	end
	return play, holder
end
local clickPlay = makeClickSound(SoundService)

-- ============================================================
-- PAYLOAD ENGINE (SkyDNS / Vallowt — intacto)
-- ============================================================
local Engine = {}
Engine.running     = false
Engine.thread      = nil
Engine.remote      = nil
Engine.fires       = 0
Engine.lastError   = nil
Engine.power       = 4000000
Engine.delay       = 0.17
Engine.custom      = 0.17
Engine.customPower = 4000000
Engine.carryDelay  = 0.09
Engine.carryPower  = 3150000
Engine.method      = 2
Engine.autoCarry   = false
Engine.carry       = false
Engine.streamer    = false
Engine.autoGrab    = false
Engine.cframeWalk  = false
Engine.cache       = nil
Engine.cacheKey    = nil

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
		"cloneref","getrenv","getgenv","getreg","getgc","getupvalues","getupvalue","setupvalue",
		"getconstants","getproto","getnamecallmethod","setnamecallmethod","superflow_bytecode",
		"hookfunction","hookmetamethod","newcclosure","clonefunction","getrawmetatable",
		"setrawmetatable","setreadonly","isreadonly","getsenv","getcallingscript",
		"getscriptclosure","getinstances","getnilinstances","getloadedmodules","getconnections",
		"firesignal","checkcaller","islclosure","iscclosure","setthreadidentity",
		"getthreadidentity","request","http_request","setclipboard","writefile","readfile",
		"listfiles","loadstring","decompile","saveinstance","gethui","identifyexecutor","syn",
	}
	local STANDARD = {
		"assert","error","pcall","xpcall","select","type","typeof","tostring","tonumber","ipairs",
		"pairs","next","rawget","rawset","rawequal","setmetatable","getmetatable","unpack","print",
		"warn","require","getfenv","setfenv","string","table","math","os","coroutine","debug",
		"bit32","buffer","utf8","task","game","workspace","Instance","Enum","Vector2","Vector3",
		"CFrame","Color3","UDim","UDim2","Ray","TweenInfo","NumberRange","Random","DateTime",
		"tick","time","wait","spawn",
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
			pcall(function() for key, value in pairs(source) do env[key] = value end end)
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
			for _, key in ipairs({"pcall","getfenv","type","typeof","table","string"}) do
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
		if not finished then return nil, "no answer after " .. TIMEOUT .. "s" end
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
		if not module then return nil, "ReplicatedStorage.Packages.Net is not here" end
		local require1 = function() return require(module) end
		scrub(require1)
		local result = onCleanThread(require1)
		if not looksLikeNet(result) then return nil, "could not get a working Net table" end
		Net = result
	end
	local kinds = (KIND == "auto") and ORDER or { KIND }
	local reasons = {}
	for _, kind in ipairs(kinds) do
		local getter = rawget(Net, kind)
		if type(getter) ~= "function" then
			table.insert(reasons, kind .. ": no such getter")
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
	return nil, "no remote named " .. NAME .. " -- " .. table.concat(reasons, " | ")
end

if getgenv then getgenv().getRemote = getRemote end

local function resolveVallowt()
	local ok, r = pcall(function()
		local pkgs = game:GetService("ReplicatedStorage"):WaitForChild("Packages", 5)
		if not pkgs then return nil end
		local net = pkgs:WaitForChild("Net", 5)
		if not net then return nil end
		return net:GetChildren()[809] or net:GetChildren()[807]
	end)
	if ok and typeof(r) == "Instance" then return r end
	return nil
end

local function resolveLegacy()
	local ok, r = pcall(function()
		return game.ReplicatedStorage.Packages.Net:GetChildren()[6]
	end)
	if ok and typeof(r) == "Instance" then return r end
	return nil
end

local function resolveHashed()
	local ok, _, remote = pcall(getRemote)
	if ok and typeof(remote) == "Instance" then return remote end
	return nil
end

local function resolveRemote()
	return resolveVallowt() or resolveLegacy() or resolveHashed()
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
	if not Engine.remote then
		Engine.lastError = "no remote"
		return false
	end
	local payload = Engine.buildCurrent()
	if payload == nil then
		Engine.lastError = "no payload"
		return false
	end
	local ok, err = pcall(function() Engine.remote:FireServer(payload) end)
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
	if Engine.thread then pcall(task.cancel, Engine.thread) end
	Engine.thread = nil
end

-- ============================================================
-- CONFIG + SKYDNS THEME SYSTEM
-- ============================================================
local CONFIG = {
	Nombre = "GARAMA HUB",
	Tamano = 0.9,
	Fuente = "Fredoka",
	Color = Color3.fromRGB(238, 38, 50),
	Keybind = Enum.KeyCode.RightShift,
	TeclaMinimizar = Enum.KeyCode.RightControl,
	Power = 4,
	Delay = 0.17,
}

local FUENTES = {
	{ "Fredoka", "FredokaOne", 1 },
	{ "Gotham", "GothamBlack", 0.9 },
	{ "Luckiest", "LuckiestGuy", 0.88 },
	{ "Bangers", "Bangers", 1.05 },
	{ "Michroma", "Michroma", 0.9 },
	{ "Arcade", "Arcade", 0.62 },
	{ "Creepster", "Creepster", 1.1 },
	{ "Marker", "PermanentMarker", 1.1 },
	{ "Sarpanch", "Sarpanch", 1.25 },
	{ "Gothic", "GrenzeGotisch", 1.45 },
	{ "Indie", "IndieFlower", 1.35 },
	{ "Oswald", "Oswald", 1.2 },
	{ "Cartoon", "Cartoon", 1.1 },
	{ "Highway", "HighwayGothic", 1.0 },
	{ "Source", "SourceSansPro", 1.0 },
	{ "Ubuntu", "Ubuntu", 1.05 },
	{ "Merriweather", "Merriweather", 1.0 },
	{ "Nunito", "Nunito", 1.05 },
}

local COLORES = {
	Color3.fromRGB(238, 38, 50),
	Color3.fromRGB(34, 148, 255),
	Color3.fromRGB(0, 208, 220),
	Color3.fromRGB(40, 210, 120),
	Color3.fromRGB(255, 160, 36),
	Color3.fromRGB(255, 64, 76),
	Color3.fromRGB(255, 92, 176),
	Color3.fromRGB(148, 88, 255),
	Color3.fromRGB(208, 220, 242),
}

-- Load saved
do
	local ok, dados = pcall(function()
		if type(isfile) ~= "function" or type(readfile) ~= "function" then return nil end
		if not isfile(Persist.file) then return nil end
		return HttpService:JSONDecode(readfile(Persist.file))
	end)
	if ok and type(dados) == "table" then
		if type(dados.power) == "number" then CONFIG.Power = math.clamp(dados.power, 0.1, 50) end
		if type(dados.delay) == "number" then CONFIG.Delay = math.clamp(dados.delay, 0.01, 10) end
		if type(dados.size) == "number" then CONFIG.Tamano = math.clamp(dados.size, 0.6, 1.6) end
		if type(dados.color) == "table" and #dados.color == 3 then
			CONFIG.Color = Color3.fromRGB(dados.color[1], dados.color[2], dados.color[3])
		end
		if type(dados.font) == "string" then
			for _, f in ipairs(FUENTES) do
				if f[1] == dados.font then CONFIG.Fuente = f[1] break end
			end
		end
		if dados.keybind == false then
			CONFIG.Keybind = nil
		elseif type(dados.keybind) == "string" and dados.keybind ~= "" then
			local okk, kc = pcall(function() return Enum.KeyCode[dados.keybind] end)
			if okk and typeof(kc) == "EnumItem" then CONFIG.Keybind = kc end
		end
	end
end

for _, nombre in ipairs({ "SkyDNSGUI", "NeptunoGUI", "GaramaDNS", "GARAMA_HUB" }) do
	local anterior = playerGui:FindFirstChild(nombre)
	if anterior then anterior:Destroy() end
end

-- ============================================================
-- PALETTE (GARAMA style) + dynamic theme from SkyDNS
-- ============================================================
local L = {
	bg = Color3.fromRGB(8, 8, 10),
	bg2 = Color3.fromRGB(20, 20, 25),
	card = Color3.fromRGB(15, 15, 19),
	cardTop = Color3.fromRGB(38, 38, 48),
	cardStroke = Color3.fromRGB(235, 42, 54),
	ctrl = Color3.fromRGB(40, 40, 48),
	ctrlHi = Color3.fromRGB(70, 70, 82),
	field = Color3.fromRGB(7, 7, 9),
	fieldStroke = Color3.fromRGB(100, 100, 115),
	hair = Color3.fromRGB(72, 72, 84),
	track = Color3.fromRGB(50, 50, 58),
	on = Color3.fromRGB(255, 105, 105),
	accent = Color3.fromRGB(238, 38, 50),
	accentHi = Color3.fromRGB(255, 100, 108),
	accentDeep = Color3.fromRGB(118, 10, 18),
	knobOff = Color3.fromRGB(165, 165, 178),
	knobOn = Color3.fromRGB(255, 255, 255),
	text = Color3.fromRGB(250, 250, 255),
	textDim = Color3.fromRGB(188, 188, 200),
	textMuted = Color3.fromRGB(132, 132, 148),
	white = Color3.fromRGB(255, 255, 255),
	black = Color3.fromRGB(0, 0, 0),
}

local function derivar(base)
	local h, s, v = base:ToHSV()
	local giro = -math.cos((h - 0.417) * math.pi * 2) * 0.07
	return {
		agua = base,
		clara = Color3.fromHSV((h + giro) % 1, s * 0.36, 1),
		media = Color3.fromHSV((h + giro * 0.5) % 1, s * 0.78, math.min(1, v * 1.08)),
		profunda = Color3.fromHSV((h - giro) % 1, math.min(1, s * 1.12), v * 0.45),
		fondo = Color3.fromHSV((h - giro) % 1, s * 0.9, v * 0.18),
	}
end

local colorActual = CONFIG.Color
local colorMeta = CONFIG.Color
local tema = derivar(colorActual)

local function aplicarTema(t)
	L.accent = t.agua
	L.accentHi = t.clara
	L.accentDeep = t.profunda
	L.cardStroke = t.media
	L.on = t.clara
end
aplicarTema(tema)

-- ============================================================
-- HELPERS
-- ============================================================
local function make(class, props)
	local o = Instance.new(class)
	if o:IsA("GuiObject") then o.BorderSizePixel = 0 end
	if o:IsA("TextButton") then o.AutoButtonColor = false end
	local parent, font = nil, nil
	for k, v in pairs(props) do
		if k == "Parent" then parent = v
		elseif k == "_font" then font = v
		else o[k] = v end
	end
	if parent then o.Parent = parent end
	return o
end

local function corner(parent, r)
	return make("UICorner", { CornerRadius = (typeof(r) == "UDim") and r or UDim.new(0, r or 18), Parent = parent })
end

local function stroke(parent, col, tr, th)
	return make("UIStroke", {
		Color = col or L.hair,
		Transparency = tr or 0,
		Thickness = th or 1.5,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		LineJoinMode = Enum.LineJoinMode.Round,
		Parent = parent,
	})
end

local function scaleOf(parent, v)
	return make("UIScale", { Scale = v or 1, Parent = parent })
end

local function balloonSurface(host, radius, cTop, cMid, cBot, borderCol, borderTr, borderTh)
	corner(host, radius)
	local g = make("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, cTop),
			ColorSequenceKeypoint.new(0.22, cTop:Lerp(cMid, 0.40)),
			ColorSequenceKeypoint.new(0.50, cMid),
			ColorSequenceKeypoint.new(0.78, cMid:Lerp(cBot, 0.60)),
			ColorSequenceKeypoint.new(1.00, cBot),
		}),
		Rotation = 90,
		Parent = host,
	})
	host.BackgroundColor3 = L.white
	local st = stroke(host, borderCol or L.hair, borderTr == nil and 0.20 or borderTr, borderTh or 1.8)
	return g, st
end

local function addBalloonGloss(host, radius, strength)
	local gloss = make("Frame", {
		Name = "GlossTop",
		Size = UDim2.new(1, -10, 0.46, 0),
		Position = UDim2.fromOffset(5, 3),
		BackgroundColor3 = L.white,
		BackgroundTransparency = 1,
		ZIndex = (host.ZIndex or 1) + 1,
		Parent = host,
	})
	corner(gloss, radius or 18)
	make("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0.00, math.clamp((strength or 0.5) - 0.25, 0, 1)),
			NumberSequenceKeypoint.new(0.35, math.clamp((strength or 0.5), 0, 1)),
			NumberSequenceKeypoint.new(0.70, 1),
			NumberSequenceKeypoint.new(1.00, 1),
		}),
		Rotation = 90,
		Parent = gloss,
	})
	gloss.Active = false
	return gloss
end

local function animar(obj, segundos, metas, estilo, sentido)
	local tween = TweenService:Create(
		obj,
		TweenInfo.new(segundos, estilo or Enum.EasingStyle.Quad, sentido or Enum.EasingDirection.Out),
		metas
	)
	tween:Play()
	return tween
end

-- ============================================================
-- SPRING (suave)
-- ============================================================
local spring, cancelSpring
do
	local PRE = {
		snappy  = { 34, 0.80 },
		gentle  = { 18, 1.0 },
		bouncy  = { 26, 0.32 },
		balloon = { 24, 0.26 },
		fast    = { 44, 0.72 },
		smooth  = { 26, 1.0 },
	}
	local live = setmetatable({}, { __mode = "k" })
	local function pack(v)
		local t = typeof(v)
		if t == "number" then return { v }, t end
		if t == "UDim2" then return { v.X.Scale, v.X.Offset, v.Y.Scale, v.Y.Offset }, t end
		if t == "Color3" then return { v.R, v.G, v.B }, t end
		if t == "Vector2" then return { v.X, v.Y }, t end
		return nil, t
	end
	local function build(x, t)
		if t == "number" then return x[1] end
		if t == "UDim2" then return UDim2.new(x[1], x[2], x[3], x[4]) end
		if t == "Color3" then return Color3.new(math.clamp(x[1], 0, 1), math.clamp(x[2], 0, 1), math.clamp(x[3], 0, 1)) end
		return Vector2.new(x[1], x[2])
	end
	local function tol(t, k)
		if t == "Vector2" or (t == "UDim2" and (k == 2 or k == 4)) then return 0.08 end
		return 0.0006
	end
	RunService.Heartbeat:Connect(function(dt)
		if next(live) == nil then return end
		dt = math.min(dt, 0.05)
		local n = math.max(1, math.ceil(dt * 240))
		local h = dt / n
		for inst, props in pairs(live) do
			if not inst.Parent then live[inst] = nil continue end
			for prop, st in pairs(props) do
				local x, v, g, w, z = st.x, st.v, st.g, st.w, st.z
				for _ = 1, n do
					for k = 1, #x do
						v[k] += (-w * w * (x[k] - g[k]) - 2 * z * w * v[k]) * h
						x[k] += v[k] * h
					end
				end
				local done = true
				for k = 1, #x do
					local tl = tol(st.t, k)
					if math.abs(x[k] - g[k]) > tl or math.abs(v[k]) > tl * 12 then done = false break end
				end
				if done then for k = 1, #x do x[k] = g[k] end props[prop] = nil end
				pcall(function() inst[prop] = build(x, st.t) end)
			end
			if next(props) == nil then live[inst] = nil end
		end
	end)
	function spring(inst, preset, goals)
		if not inst then return end
		local pr = PRE[preset] or PRE.snappy
		local props = live[inst]
		if not props then props = {} live[inst] = props end
		for prop, goal in pairs(goals) do
			local g, t = pack(goal)
			if g then
				local st = props[prop]
				if not st or st.t ~= t then
					local cur = pack(inst[prop]) or table.clone(g)
					st = { x = cur, v = table.create(#g, 0), t = t }
					props[prop] = st
				end
				st.g, st.w, st.z = g, pr[1], pr[2]
			end
		end
	end
	function cancelSpring(inst) live[inst] = nil end
end

local function strokeTo(st, col, tr, preset)
	local goals = { Color = col }
	if tr ~= nil then goals.Transparency = tr end
	if preset then spring(st, preset, goals)
	else cancelSpring(st) st.Color = col if tr ~= nil then st.Transparency = tr end end
end

local function pressFeedback(btn, sc, opts)
	opts = opts or {}
	local hover = opts.hover or 1.04
	local press = opts.press or 0.92
	btn.MouseEnter:Connect(function()
		if sc then spring(sc, "snappy", { Scale = hover }) end
	end)
	btn.MouseLeave:Connect(function()
		if sc then spring(sc, "snappy", { Scale = 1 }) end
	end)
	btn.MouseButton1Down:Connect(function()
		if sc then spring(sc, "snappy", { Scale = press }) end
	end)
	btn.MouseButton1Up:Connect(function()
		if sc then spring(sc, "snappy", { Scale = hover }) end
	end)
end

-- ============================================================
-- GUI ROOT
-- ============================================================
local gui = make("ScreenGui", {
	Name = "GARAMA_HUB",
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	DisplayOrder = 120,
	Parent = hostGui(),
})
ENV.__garama_hub = gui

local CARD_W = 320
local MINI_H = 168
local PADDING = 16
local R_CARD = 28
local R_CTRL = 16
local R_FIELD = 14

local root = make("Frame", {
	Name = "Root",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(CARD_W, MINI_H),
	BackgroundColor3 = L.card,
	ClipsDescendants = true,
	Parent = gui,
})
local rootGrad, rootSt = balloonSurface(root, R_CARD, L.cardTop, L.card, L.bg, L.cardStroke, 0.05, 2.2)
addBalloonGloss(root, R_CARD, 0.4)
local rootScale = scaleOf(root, CONFIG.Tamano)

-- ============================================================
-- HEADER — "GARAMA HUB" cartoon 3D text
-- ============================================================
local header = make("Frame", {
	Size = UDim2.new(1, 0, 0, 44),
	BackgroundTransparency = 1,
	ZIndex = 5,
	Parent = root,
})

local function make3DTitle(parent)
	local holder = make("Frame", {
		Position = UDim2.fromOffset(14, 6),
		Size = UDim2.new(1, -120, 0, 34),
		BackgroundTransparency = 1,
		ZIndex = 6,
		Parent = parent,
	})
	-- shadow layers for 3D cartoon look
	local depths = {
		{ 3, 3, Color3.fromRGB(20, 4, 8), 0.55 },
		{ 2, 2, Color3.fromRGB(40, 8, 12), 0.4 },
		{ 1, 1, Color3.fromRGB(80, 12, 20), 0.25 },
	}
	for _, d in ipairs(depths) do
		local sh = make("TextLabel", {
			Position = UDim2.fromOffset(d[1], d[2]),
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "GARAMA HUB",
			TextColor3 = d[3],
			TextTransparency = d[4],
			TextSize = 22,
			Font = Enum.Font.GothamBlack,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 6,
			Parent = holder,
		})
	end
	local main = make("TextLabel", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "GARAMA HUB",
		TextColor3 = L.white,
		TextSize = 22,
		Font = Enum.Font.GothamBlack,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 8,
		Parent = holder,
	})
	local mainGrad = make("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 220, 220)),
			ColorSequenceKeypoint.new(0.45, L.accentHi),
			ColorSequenceKeypoint.new(1, L.accent),
		}),
		Rotation = 90,
		Parent = main,
	})
	return holder, main, mainGrad
end

local titleHolder, titleMain, titleGrad = make3DTitle(header)

-- LOCK / UNLOCK button (text, not icon)
local lockBtn = make("TextButton", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -52, 0.5, 0),
	Size = UDim2.fromOffset(64, 28),
	BackgroundColor3 = L.ctrl,
	Text = "",
	ZIndex = 10,
	Parent = header,
})
local lockGrad, lockSt = balloonSurface(lockBtn, 12, L.ctrlHi, L.ctrl, L.bg2, L.hair, 0.2, 1.4)
addBalloonGloss(lockBtn, 12, 0.5)
local lockLbl = make("TextLabel", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Text = "LOCK",
	TextColor3 = L.text,
	TextSize = 12,
	Font = Enum.Font.GothamBold,
	ZIndex = 12,
	Parent = lockBtn,
})
local lockScale = scaleOf(lockBtn)
pressFeedback(lockBtn, lockScale, { hover = 1.06, press = 0.92 })

-- Gui button (opens Color / Font / Size)
local guiBtn = make("TextButton", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -10, 0.5, 0),
	Size = UDim2.fromOffset(38, 28),
	BackgroundColor3 = L.ctrl,
	Text = "",
	ZIndex = 10,
	Parent = header,
})
local guiGrad, guiSt = balloonSurface(guiBtn, 12, L.ctrlHi, L.ctrl, L.bg2, L.hair, 0.2, 1.4)
addBalloonGloss(guiBtn, 12, 0.5)
local guiLbl = make("TextLabel", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Text = "Gui",
	TextColor3 = L.text,
	TextSize = 13,
	Font = Enum.Font.GothamBold,
	ZIndex = 12,
	Parent = guiBtn,
})
local guiScale = scaleOf(guiBtn)
pressFeedback(guiBtn, guiScale, { hover = 1.06, press = 0.92 })

-- ============================================================
-- ACTIVATE BUTTON
-- ============================================================
local miniBtn = make("TextButton", {
	Position = UDim2.fromOffset(16, 52),
	Size = UDim2.new(1, -32, 0, 58),
	BackgroundColor3 = L.accent,
	Text = "",
	ZIndex = 8,
	Parent = root,
})
local miniGrad, miniSt = balloonSurface(miniBtn, R_CTRL, L.accentHi, L.accent, L.accentDeep, L.accentDeep, 0.15, 2)
addBalloonGloss(miniBtn, R_CTRL, 0.55)
local miniLabel = make("TextLabel", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Text = "ACTIVATE",
	TextColor3 = L.white,
	TextSize = 20,
	Font = Enum.Font.GothamBlack,
	ZIndex = 12,
	Parent = miniBtn,
})
local miniScale = scaleOf(miniBtn)
pressFeedback(miniBtn, miniScale, { hover = 1.03, press = 0.94 })

local actGlow = make("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = L.accentHi,
	BackgroundTransparency = 1,
	ZIndex = 7,
	Parent = miniBtn,
})
corner(actGlow, R_CTRL)

-- ============================================================
-- EXPAND / CONFIG AREA
-- ============================================================
local configClip = make("Frame", {
	Name = "ConfigClip",
	Position = UDim2.fromOffset(0, MINI_H),
	Size = UDim2.new(1, 0, 0, 0),
	BackgroundTransparency = 1,
	ClipsDescendants = true,
	Visible = false,
	ZIndex = 6,
	Parent = root,
})
local configContent = make("Frame", {
	Size = UDim2.new(1, 0, 0, 0),
	BackgroundTransparency = 1,
	ZIndex = 6,
	Parent = configClip,
})
local configLayout = make("UIListLayout", {
	Padding = UDim.new(0, 10),
	SortOrder = Enum.SortOrder.LayoutOrder,
	Parent = configContent,
})
make("UIPadding", {
	PaddingTop = UDim.new(0, 8),
	PaddingLeft = UDim.new(0, 14),
	PaddingRight = UDim.new(0, 14),
	PaddingBottom = UDim.new(0, 12),
	Parent = configContent,
})

local function settingsSection(title, height, order)
	local panel = make("Frame", {
		Size = UDim2.new(1, 0, 0, height),
		BackgroundColor3 = L.field,
		LayoutOrder = order,
		ZIndex = 8,
		Parent = configContent,
	})
	balloonSurface(panel, R_FIELD, L.ctrl:Lerp(L.field, 0.5), L.field, L.black, L.fieldStroke, 0.12, 1.4)
	addBalloonGloss(panel, R_FIELD, 0.35)
	make("TextLabel", {
		Position = UDim2.fromOffset(12, 6),
		Size = UDim2.new(1, -24, 0, 20),
		BackgroundTransparency = 1,
		Text = title,
		TextColor3 = L.textDim,
		TextSize = 11,
		Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 10,
		Parent = panel,
	})
	return panel
end

-- POWER / DELAY
local powerPanel = settingsSection("POWER / DELAY", 92, 1)
local powerBox = make("TextBox", {
	Position = UDim2.fromOffset(12, 34),
	Size = UDim2.new(0.48, -6, 0, 42),
	BackgroundColor3 = L.bg,
	Text = tostring(CONFIG.Power),
	PlaceholderText = "POWER",
	TextColor3 = L.text,
	PlaceholderColor3 = L.textMuted,
	TextSize = 16,
	Font = Enum.Font.Code,
	ClearTextOnFocus = false,
	ZIndex = 12,
	Parent = powerPanel,
})
corner(powerBox, 12)
stroke(powerBox, L.fieldStroke, 0.15, 1.3)
make("TextLabel", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -8, 0.5, 0),
	Size = UDim2.fromOffset(18, 20),
	BackgroundTransparency = 1,
	Text = "M",
	TextColor3 = L.textMuted,
	TextSize = 13,
	Font = Enum.Font.GothamBold,
	ZIndex = 13,
	Parent = powerBox,
})

local delayBox = make("TextBox", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -12, 0, 34),
	Size = UDim2.new(0.48, -6, 0, 42),
	BackgroundColor3 = L.bg,
	Text = tostring(CONFIG.Delay),
	PlaceholderText = "DELAY",
	TextColor3 = L.text,
	PlaceholderColor3 = L.textMuted,
	TextSize = 16,
	Font = Enum.Font.Code,
	ClearTextOnFocus = false,
	ZIndex = 12,
	Parent = powerPanel,
})
corner(delayBox, 12)
stroke(delayBox, L.fieldStroke, 0.15, 1.3)
make("TextLabel", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -8, 0.5, 0),
	Size = UDim2.fromOffset(18, 20),
	BackgroundTransparency = 1,
	Text = "S",
	TextColor3 = L.textMuted,
	TextSize = 13,
	Font = Enum.Font.GothamBold,
	ZIndex = 13,
	Parent = delayBox,
})

-- ACTIVATION KEY
local keyPanel = settingsSection("ACTIVATION KEY", 86, 2)
local keyRow = make("TextButton", {
	Position = UDim2.fromOffset(12, 32),
	Size = UDim2.new(1, -24, 0, 42),
	BackgroundColor3 = L.bg,
	Text = "",
	ZIndex = 12,
	Parent = keyPanel,
})
balloonSurface(keyRow, 12, L.ctrl:Lerp(L.field, 0.6), L.field, L.black, L.fieldStroke, 0.12, 1.4)
addBalloonGloss(keyRow, 12, 0.45)
local keyVal = make("TextLabel", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Text = CONFIG.Keybind and CONFIG.Keybind.Name or "None",
	TextColor3 = L.text,
	TextSize = 15,
	Font = Enum.Font.Code,
	ZIndex = 14,
	Parent = keyRow,
})
local keyScale = scaleOf(keyRow)
pressFeedback(keyRow, keyScale, { hover = 1.02, press = 0.96 })

-- ============================================================
-- STATE
-- ============================================================
local isLocked = false
local configOpen = false
local guiOpen = false
local capturing = false
local tecla = CONFIG.Keybind
local guiScaleVal = CONFIG.Tamano
local cardOffset = Vector2.new(0, 0)
local fuenteActual = nil
for _, f in ipairs(FUENTES) do
	if f[1] == CONFIG.Fuente then fuenteActual = f break end
end
if not fuenteActual then fuenteActual = FUENTES[1] end

local valores = { Power = CONFIG.Power, Delay = CONFIG.Delay }

local function saveSettings()
	if type(writefile) ~= "function" then return end
	if Persist.pending then return end
	Persist.pending = true
	task.delay(0.35, function()
		Persist.pending = false
		pcall(function()
			writefile(Persist.file, HttpService:JSONEncode({
				color = {
					math.floor(colorActual.R * 255 + 0.5),
					math.floor(colorActual.G * 255 + 0.5),
					math.floor(colorActual.B * 255 + 0.5),
				},
				font = fuenteActual and fuenteActual[1] or "Fredoka",
				size = guiScaleVal,
				keybind = tecla and tecla.Name or false,
				power = valores.Power,
				delay = valores.Delay,
				locked = isLocked,
				cardX = cardOffset.X,
				cardY = cardOffset.Y,
			}))
		end)
	end)
end
Persist.save = saveSettings

local function paintLock()
	if isLocked then
		lockLbl.Text = "UNLOCK"
		lockLbl.TextColor3 = L.white
		lockGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, L.accentHi),
			ColorSequenceKeypoint.new(0.5, L.accent),
			ColorSequenceKeypoint.new(1, L.accentDeep),
		})
		strokeTo(lockSt, L.accentHi, 0, "snappy")
	else
		lockLbl.Text = "LOCK"
		lockLbl.TextColor3 = L.text
		lockGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, L.ctrlHi),
			ColorSequenceKeypoint.new(0.5, L.ctrl),
			ColorSequenceKeypoint.new(1, L.bg2),
		})
		strokeTo(lockSt, L.hair, 0.2, "snappy")
	end
end

local function paintActivate()
	if Engine.running then
		miniLabel.Text = "DEACTIVATE"
		spring(actGlow, "gentle", { BackgroundTransparency = 0.55 })
		miniGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, L.accentHi),
			ColorSequenceKeypoint.new(0.45, L.accent),
			ColorSequenceKeypoint.new(1, L.accentDeep),
		})
		strokeTo(miniSt, L.accentDeep, 0.1, "snappy")
	else
		miniLabel.Text = "ACTIVATE"
		spring(actGlow, "gentle", { BackgroundTransparency = 1 })
		miniGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, L.accentHi),
			ColorSequenceKeypoint.new(0.45, L.accent),
			ColorSequenceKeypoint.new(1, L.accentDeep),
		})
		strokeTo(miniSt, L.accentDeep, 0.15, "snappy")
	end
end

local function setEnabled(on)
	if on == Engine.running then return end
	if on then
		Engine.customPower = math.clamp(math.floor(valores.Power * 1000000 + 0.5), 100000, 50000000)
		Engine.power = Engine.customPower
		Engine.custom = math.clamp(valores.Delay, 0.01, 10)
		Engine.delay = Engine.custom
		Engine.start()
	else
		Engine.stop()
	end
	clickPlay()
	paintActivate()
	if on then
		spring(miniBtn, "balloon", { Size = UDim2.new(1, -24, 0, 62) })
		task.delay(0.16, function()
			spring(miniBtn, "snappy", { Size = UDim2.new(1, -32, 0, 58) })
		end)
	end
end

local function configHeight()
	return 8 + 92 + 10 + 86 + 12
end

local function currentTotalHeight()
	local h = MINI_H
	if configOpen then h = h + configHeight() end
	return h
end

local function viewportSize()
	local cam = workspace.CurrentCamera
	if cam then return cam.ViewportSize end
	return Vector2.new(1280, 720)
end

local function clampPosition()
	local vs = viewportSize()
	local s = guiScaleVal > 0 and guiScaleVal or 1
	local totalW = CARD_W * s
	local totalH = currentTotalHeight() * s
	local maxX = math.max(0, (vs.X - totalW) * 0.5 - 8)
	local maxY = math.max(0, (vs.Y - totalH) * 0.5 - 8)
	cardOffset = Vector2.new(
		math.clamp(cardOffset.X, -maxX, maxX),
		math.clamp(cardOffset.Y, -maxY, maxY)
	)
	root.Position = UDim2.new(0.5, cardOffset.X, 0.5, cardOffset.Y)
end

local function syncRootHeight(animated)
	local totalH = currentTotalHeight()
	if configOpen then
		local ch = configHeight()
		configContent.Size = UDim2.new(1, 0, 0, ch)
		configClip.Size = UDim2.new(1, 0, 0, ch)
	end
	local goal = UDim2.fromOffset(CARD_W, totalH)
	if animated then
		spring(root, "smooth", { Size = goal })
	else
		root.Size = goal
	end
	clampPosition()
end

local function setConfigOpen(state)
	if state == configOpen then return end
	configOpen = state
	if state then
		configClip.Visible = true
		configClip.Size = UDim2.new(1, 0, 0, 0)
		local ch = configHeight()
		configContent.Size = UDim2.new(1, 0, 0, ch)
		spring(configClip, "smooth", { Size = UDim2.new(1, 0, 0, ch) })
		syncRootHeight(true)
		clickPlay()
	else
		spring(configClip, "smooth", { Size = UDim2.new(1, 0, 0, 0) })
		syncRootHeight(true)
		task.delay(0.22, function()
			if not configOpen then configClip.Visible = false end
		end)
		clickPlay()
	end
end

-- Expand button under activate
local expandBtn = make("TextButton", {
	Position = UDim2.fromOffset(16, 118),
	Size = UDim2.new(1, -32, 0, 32),
	BackgroundColor3 = L.ctrl,
	Text = "",
	ZIndex = 8,
	Parent = root,
})
local expandGrad, expandSt = balloonSurface(expandBtn, 12, L.ctrlHi, L.ctrl, L.bg2, L.hair, 0.2, 1.4)
addBalloonGloss(expandBtn, 12, 0.45)
local expandLbl = make("TextLabel", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Text = "OPTIONS  ▾",
	TextColor3 = L.textDim,
	TextSize = 13,
	Font = Enum.Font.GothamBold,
	ZIndex = 10,
	Parent = expandBtn,
})
local expandScale = scaleOf(expandBtn)
pressFeedback(expandBtn, expandScale, { hover = 1.03, press = 0.94 })

expandBtn.MouseButton1Click:Connect(function()
	setConfigOpen(not configOpen)
	expandLbl.Text = configOpen and "OPTIONS  ▴" or "OPTIONS  ▾"
end)

-- ============================================================
-- GUI PANEL (Color / Font / Size) — SkyDNS style tabs
-- ============================================================
local guiPanel = make("Frame", {
	Name = "GuiPanel",
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 1, 12),
	Size = UDim2.fromOffset(CARD_W, 0),
	BackgroundColor3 = L.card,
	Visible = false,
	ClipsDescendants = true,
	ZIndex = 20,
	Parent = root,
})
local guiPanelGrad, guiPanelSt = balloonSurface(guiPanel, R_CARD, L.cardTop, L.card, L.bg, L.cardStroke, 0.05, 2)
addBalloonGloss(guiPanel, R_CARD, 0.35)

local guiTabs = make("Frame", {
	Position = UDim2.fromOffset(12, 10),
	Size = UDim2.new(1, -24, 0, 30),
	BackgroundColor3 = L.field,
	ZIndex = 22,
	Parent = guiPanel,
})
corner(guiTabs, 12)
stroke(guiTabs, L.fieldStroke, 0.2, 1.2)

local tabMarker = make("Frame", {
	Size = UDim2.fromScale(1/3, 1),
	BackgroundColor3 = L.accent,
	ZIndex = 23,
	Parent = guiTabs,
})
corner(tabMarker, 12)
local tabMarkerGrad = make("UIGradient", {
	Color = ColorSequence.new(L.accentHi, L.accent),
	Rotation = 90,
	Parent = tabMarker,
})

local PESTANAS = { "Color", "Font", "Size" }
local paginas, botonesPestana = {}, {}
local pestana = "Color"
local ALTO_MENU = { Color = 168, Font = 220, Size = 150 }

local function pintarPestanas()
	tabMarkerGrad.Color = ColorSequence.new(L.accentHi, L.accent)
	for nombre, obj in pairs(botonesPestana) do
		obj.TextColor3 = nombre == pestana and L.white or L.textDim
	end
end

for i, nombre in ipairs(PESTANAS) do
	paginas[nombre] = make("Frame", {
		Name = "Pagina" .. nombre,
		Position = UDim2.fromOffset(12, 48),
		Size = UDim2.new(1, -24, 0, ALTO_MENU[nombre] - 58),
		BackgroundTransparency = 1,
		Visible = nombre == pestana,
		ZIndex = 22,
		Parent = guiPanel,
	})
	botonesPestana[nombre] = make("TextButton", {
		Name = nombre,
		Position = UDim2.fromScale((i - 1) / 3, 0),
		Size = UDim2.fromScale(1 / 3, 1),
		BackgroundTransparency = 1,
		Text = nombre,
		TextColor3 = L.textDim,
		TextSize = 13,
		Font = Enum.Font.GothamBold,
		ZIndex = 24,
		Parent = guiTabs,
	})
end

local function mostrarPestana(nome)
	pestana = nome
	for n, p in pairs(paginas) do
		p.Visible = (n == nome)
	end
	local idx = 1
	for i, n in ipairs(PESTANAS) do
		if n == nome then idx = i break end
	end
	animar(tabMarker, 0.2, { Position = UDim2.fromScale((idx - 1) / 3, 0) }, Enum.EasingStyle.Quart)
	pintarPestanas()
	local altura = ALTO_MENU[nome] or 160
	spring(guiPanel, "smooth", { Size = UDim2.fromOffset(CARD_W, altura) })
end

for nome, botao in pairs(botonesPestana) do
	botao.MouseButton1Click:Connect(function()
		clickPlay()
		mostrarPestana(nome)
	end)
end

-- COLOR PAGE
do
	local cielo = paginas.Color
	local function crearMini(i, color, x)
		local zona = make("TextButton", {
			Position = UDim2.fromOffset(x, 8),
			Size = UDim2.fromOffset(28, 28),
			BackgroundColor3 = color,
			Text = "",
			ZIndex = 24,
			Parent = cielo,
		})
		corner(zona, 14)
		stroke(zona, L.white, 0.3, 1.5)
		zona.MouseButton1Click:Connect(function()
			clickPlay()
			colorMeta = color
			colorActual = color
			tema = derivar(color)
			aplicarTema(tema)
			-- update accents live
			titleGrad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 220, 220)),
				ColorSequenceKeypoint.new(0.45, L.accentHi),
				ColorSequenceKeypoint.new(1, L.accent),
			})
			miniGrad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, L.accentHi),
				ColorSequenceKeypoint.new(0.45, L.accent),
				ColorSequenceKeypoint.new(1, L.accentDeep),
			})
			tabMarkerGrad.Color = ColorSequence.new(L.accentHi, L.accent)
			strokeTo(rootSt, L.cardStroke, 0.05, "snappy")
			strokeTo(miniSt, L.accentDeep, 0.12, "snappy")
			paintActivate()
			paintLock()
			saveSettings()
		end)
	end
	for i, c in ipairs(COLORES) do
		crearMini(i, c, 4 + (i - 1) * 32)
	end
	-- hue slider
	local zonaTono = make("TextButton", {
		Position = UDim2.fromOffset(4, 48),
		Size = UDim2.new(1, -8, 0, 28),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 24,
		Parent = cielo,
	})
	local pistaTono = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.new(1, -16, 0, 10),
		BackgroundColor3 = L.white,
		ZIndex = 24,
		Parent = zonaTono,
	})
	corner(pistaTono, 5)
	local puntosTono = {}
	for i = 0, 6 do
		puntosTono[i + 1] = ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6, 0.82, 1))
	end
	make("UIGradient", { Color = ColorSequence.new(puntosTono) }, pistaTono)
	local perillaTono = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(16, 16),
		BackgroundColor3 = Color3.fromHSV(CONFIG.Color:ToHSV()),
		ZIndex = 26,
		Parent = pistaTono,
	})
	corner(perillaTono, 8)
	stroke(perillaTono, L.white, 0, 2)
	local h0 = select(1, CONFIG.Color:ToHSV())
	perillaTono.Position = UDim2.fromScale(h0, 0.5)

	local draggingHue = false
	zonaTono.InputBegan:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			draggingHue = true
			local rel = math.clamp((inp.Position.X - pistaTono.AbsolutePosition.X) / math.max(1, pistaTono.AbsoluteSize.X), 0, 1)
			perillaTono.Position = UDim2.fromScale(rel, 0.5)
			perillaTono.BackgroundColor3 = Color3.fromHSV(rel, 0.82, 1)
			colorMeta = Color3.fromHSV(rel, 0.82, 1)
			colorActual = colorMeta
			tema = derivar(colorActual)
			aplicarTema(tema)
			titleGrad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 220, 220)),
				ColorSequenceKeypoint.new(0.45, L.accentHi),
				ColorSequenceKeypoint.new(1, L.accent),
			})
			miniGrad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, L.accentHi),
				ColorSequenceKeypoint.new(0.45, L.accent),
				ColorSequenceKeypoint.new(1, L.accentDeep),
			})
			paintActivate()
			paintLock()
		end
	end)
	UserInputService.InputChanged:Connect(function(inp)
		if not draggingHue then return end
		if inp.UserInputType ~= Enum.UserInputType.MouseMovement and inp.UserInputType ~= Enum.UserInputType.Touch then return end
		local rel = math.clamp((inp.Position.X - pistaTono.AbsolutePosition.X) / math.max(1, pistaTono.AbsoluteSize.X), 0, 1)
		perillaTono.Position = UDim2.fromScale(rel, 0.5)
		perillaTono.BackgroundColor3 = Color3.fromHSV(rel, 0.82, 1)
		colorMeta = Color3.fromHSV(rel, 0.82, 1)
		colorActual = colorMeta
		tema = derivar(colorActual)
		aplicarTema(tema)
		titleGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 220, 220)),
			ColorSequenceKeypoint.new(0.45, L.accentHi),
			ColorSequenceKeypoint.new(1, L.accent),
		})
		miniGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, L.accentHi),
			ColorSequenceKeypoint.new(0.45, L.accent),
			ColorSequenceKeypoint.new(1, L.accentDeep),
		})
		paintActivate()
		paintLock()
	end)
	UserInputService.InputEnded:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			if draggingHue then
				draggingHue = false
				saveSettings()
			end
		end
	end)
end

-- FONT PAGE
do
	local fichas = {}
	local function pintarFichas()
		for _, f in ipairs(fichas) do
			local elegida = f.fuente == fuenteActual
			f.obj.BackgroundColor3 = elegida and L.accent or L.field
			f.obj.TextColor3 = elegida and L.white or L.text
		end
	end
	for i, fuente in ipairs(FUENTES) do
		local columna, fila = (i - 1) % 3, math.floor((i - 1) / 3)
		local ficha = make("TextButton", {
			Position = UDim2.new(columna / 3, columna * 2, 0, fila * 34),
			Size = UDim2.new(1 / 3, -4, 0, 30),
			BackgroundColor3 = L.field,
			Text = fuente[1],
			TextColor3 = L.text,
			TextSize = 12,
			Font = Enum.Font.GothamBold,
			ZIndex = 24,
			Parent = paginas.Font,
		})
		corner(ficha, 10)
		stroke(ficha, L.fieldStroke, 0.25, 1)
		fichas[i] = { obj = ficha, fuente = fuente }
		ficha.MouseButton1Click:Connect(function()
			clickPlay()
			fuenteActual = fuente
			-- apply font to main labels
			pcall(function()
				titleMain.Font = Enum.Font[fuente[2]] or Enum.Font.GothamBlack
				miniLabel.Font = Enum.Font[fuente[2]] or Enum.Font.GothamBlack
			end)
			pintarFichas()
			saveSettings()
		end)
	end
	pintarFichas()
end

-- SIZE PAGE
do
	local tarjeta = paginas.Size
	local numero = make("TextLabel", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -8, 0, 4),
		Size = UDim2.fromOffset(60, 24),
		BackgroundTransparency = 1,
		Text = math.floor(guiScaleVal * 100 + 0.5) .. "%",
		TextColor3 = L.text,
		TextSize = 16,
		Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Right,
		ZIndex = 24,
		Parent = tarjeta,
	})
	local function setScale(s)
		s = math.clamp(math.floor(s * 20 + 0.5) / 20, 0.6, 1.6)
		guiScaleVal = s
		spring(rootScale, "balloon", { Scale = s })
		numero.Text = math.floor(s * 100 + 0.5) .. "%"
		clampPosition()
		saveSettings()
	end
	local menos = make("TextButton", {
		Position = UDim2.fromOffset(8, 36),
		Size = UDim2.fromOffset(40, 36),
		BackgroundColor3 = L.ctrl,
		Text = "−",
		TextColor3 = L.white,
		TextSize = 22,
		Font = Enum.Font.GothamBlack,
		ZIndex = 24,
		Parent = tarjeta,
	})
	corner(menos, 12)
	stroke(menos, L.hair, 0.2, 1.3)
	local mas = make("TextButton", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -8, 0, 36),
		Size = UDim2.fromOffset(40, 36),
		BackgroundColor3 = L.ctrl,
		Text = "+",
		TextColor3 = L.white,
		TextSize = 22,
		Font = Enum.Font.GothamBlack,
		ZIndex = 24,
		Parent = tarjeta,
	})
	corner(mas, 12)
	stroke(mas, L.hair, 0.2, 1.3)
	menos.MouseButton1Click:Connect(function() clickPlay() setScale(guiScaleVal - 0.1) end)
	mas.MouseButton1Click:Connect(function() clickPlay() setScale(guiScaleVal + 0.1) end)
	local reset = make("TextButton", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 40),
		Size = UDim2.fromOffset(70, 28),
		BackgroundColor3 = L.field,
		Text = "Reset",
		TextColor3 = L.textDim,
		TextSize = 13,
		Font = Enum.Font.GothamBold,
		ZIndex = 24,
		Parent = tarjeta,
	})
	corner(reset, 10)
	reset.MouseButton1Click:Connect(function() clickPlay() setScale(0.9) end)
end

local function openGuiPanel(open)
	if open == guiOpen then return end
	guiOpen = open
	if open then
		guiPanel.Visible = true
		guiPanel.Size = UDim2.fromOffset(CARD_W, 0)
		mostrarPestana(pestana)
		local altura = ALTO_MENU[pestana] or 160
		spring(guiPanel, "smooth", { Size = UDim2.fromOffset(CARD_W, altura) })
		strokeTo(guiSt, L.accentHi, 0, "snappy")
		clickPlay()
	else
		spring(guiPanel, "smooth", { Size = UDim2.fromOffset(CARD_W, 0) })
		task.delay(0.22, function()
			if not guiOpen then guiPanel.Visible = false end
		end)
		strokeTo(guiSt, L.hair, 0.2, "snappy")
		clickPlay()
	end
end

guiBtn.MouseButton1Click:Connect(function()
	openGuiPanel(not guiOpen)
end)

-- ============================================================
-- CONNECTIONS
-- ============================================================
miniBtn.MouseButton1Click:Connect(function()
	setEnabled(not Engine.running)
end)

lockBtn.MouseButton1Click:Connect(function()
	isLocked = not isLocked
	clickPlay()
	paintLock()
	saveSettings()
end)

keyRow.MouseButton1Click:Connect(function()
	clickPlay()
	capturing = true
	keyVal.Text = "PRESS KEY"
	keyVal.TextColor3 = L.accentHi
end)

local DELAY_MIN, DELAY_MAX = 0.01, 10
local POWER_MIN, POWER_MAX = 100000, 50000000

powerBox.FocusLost:Connect(function()
	local m = tonumber((tostring(powerBox.Text):gsub("%s*[Mm]$", "")))
	if m and m > 0 then
		valores.Power = math.clamp(m, 0.1, 50)
		Engine.customPower = math.clamp(math.floor(valores.Power * 1000000 + 0.5), POWER_MIN, POWER_MAX)
		Engine.power = Engine.customPower
	end
	powerBox.Text = tostring(valores.Power)
	saveSettings()
end)

delayBox.FocusLost:Connect(function()
	local v = tonumber(delayBox.Text)
	if v then
		valores.Delay = math.clamp(v, DELAY_MIN, DELAY_MAX)
		Engine.custom = valores.Delay
		Engine.delay = Engine.custom
	end
	delayBox.Text = tostring(valores.Delay)
	saveSettings()
end)

-- Keybind + gamepad
local PAD_NAMES = {
	ButtonA = "A", ButtonB = "B", ButtonX = "X", ButtonY = "Y",
	ButtonL1 = "LB", ButtonR1 = "RB", ButtonL2 = "LT", ButtonR2 = "RT",
	ButtonL3 = "L3", ButtonR3 = "R3", ButtonStart = "START", ButtonSelect = "SEL",
	DPadUp = "D-UP", DPadDown = "D-DN", DPadLeft = "D-LT", DPadRight = "D-RT",
}
local function keyLabel(k)
	if not k then return "None" end
	if PAD_NAMES[k.Name] then return PAD_NAMES[k.Name] end
	return k.Name
end

UserInputService.InputBegan:Connect(function(input, processed)
	local isKey = input.UserInputType == Enum.UserInputType.Keyboard
	local isPad = input.UserInputType == Enum.UserInputType.Gamepad1
		or input.UserInputType == Enum.UserInputType.Gamepad2
		or input.UserInputType == Enum.UserInputType.Gamepad3
		or input.UserInputType == Enum.UserInputType.Gamepad4

	if capturing then
		if isKey then
			if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Backspace then
				capturing = false
				keyVal.Text = keyLabel(tecla)
				keyVal.TextColor3 = L.text
				return
			end
			if input.KeyCode ~= Enum.KeyCode.Unknown then
				tecla = input.KeyCode
				capturing = false
				keyVal.Text = keyLabel(tecla)
				keyVal.TextColor3 = L.text
				saveSettings()
			end
		elseif isPad then
			if input.KeyCode.Name:find("Thumbstick") then return end
			if input.KeyCode == Enum.KeyCode.ButtonB then
				capturing = false
				keyVal.Text = keyLabel(tecla)
				keyVal.TextColor3 = L.text
				return
			end
			tecla = input.KeyCode
			capturing = false
			keyVal.Text = keyLabel(tecla)
			keyVal.TextColor3 = L.text
			saveSettings()
		end
		return
	end

	if isKey then
		if processed then return end
		if UserInputService:GetFocusedTextBox() then return end
		if tecla and input.KeyCode == tecla then
			setEnabled(not Engine.running)
		end
	elseif isPad then
		if tecla and input.KeyCode == tecla then
			setEnabled(not Engine.running)
		end
	end
end)

-- Drag
do
	local dragging, dragStart, startPos = false, nil, nil
	header.InputBegan:Connect(function(i)
		if isLocked then return end
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = i.Position
			startPos = root.Position
		end
	end)
	UserInputService.InputChanged:Connect(function(i)
		if isLocked then dragging = false return end
		if not dragging then return end
		if i.UserInputType ~= Enum.UserInputType.MouseMovement and i.UserInputType ~= Enum.UserInputType.Touch then return end
		local d = i.Position - dragStart
		local vs = viewportSize()
		local s = guiScaleVal > 0 and guiScaleVal or 1
		local w = CARD_W * s
		local h = currentTotalHeight() * s
		local nx = startPos.X.Scale * vs.X + startPos.X.Offset + d.X
		local ny = startPos.Y.Scale * vs.Y + startPos.Y.Offset + d.Y
		local offX = nx - 0.5 * vs.X
		local offY = ny - 0.5 * vs.Y
		local maxX = math.max(0, (vs.X - w) * 0.5 - 8)
		local maxY = math.max(0, (vs.Y - h) * 0.5 - 8)
		cardOffset = Vector2.new(math.clamp(offX, -maxX, maxX), math.clamp(offY, -maxY, maxY))
		root.Position = UDim2.new(0.5, cardOffset.X, 0.5, cardOffset.Y)
	end)
	UserInputService.InputEnded:Connect(function(i)
		if (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) and dragging then
			dragging = false
			clampPosition()
			saveSettings()
		end
	end)
end

-- Load saved position / lock
do
	local ok, dados = pcall(function()
		if type(isfile) ~= "function" or type(readfile) ~= "function" then return nil end
		if not isfile(Persist.file) then return nil end
		return HttpService:JSONDecode(readfile(Persist.file))
	end)
	if ok and type(dados) == "table" then
		if type(dados.locked) == "boolean" then isLocked = dados.locked end
		if type(dados.cardX) == "number" and type(dados.cardY) == "number" then
			cardOffset = Vector2.new(dados.cardX, dados.cardY)
		end
	end
end

-- Init
Engine.customPower = math.clamp(math.floor(CONFIG.Power * 1000000 + 0.5), 100000, 50000000)
Engine.power = Engine.customPower
Engine.custom = CONFIG.Delay
Engine.delay = Engine.custom
valores.Power = CONFIG.Power
valores.Delay = CONFIG.Delay

paintLock()
paintActivate()
pintarPestanas()
rootScale.Scale = guiScaleVal
root.Position = UDim2.new(0.5, cardOffset.X, 0.5, cardOffset.Y)
syncRootHeight(false)
clampPosition()

print("GARAMA HUB · SkyDNS Engine · ready")