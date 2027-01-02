-- GARAMA DNS (full) — 3D CARTOON GLOW EDITION v15
local Players           = game:GetService("Players")
local UserInputService  = game:GetService("UserInputService")
local RunService        = game:GetService("RunService")
local HttpService       = game:GetService("HttpService")
local SoundService      = game:GetService("SoundService")

local function randName()
	local alpha = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
	local t = {}
	for i = 1, 12 do local k = math.random(1, #alpha) t[i] = string.sub(alpha, k, k) end
	return table.concat(t)
end

local LocalPlayer = Players.LocalPlayer
local playerGui   = LocalPlayer:WaitForChild("PlayerGui")

local function hostGui()
	local ok, h = pcall(function() return gethui() end)
	if ok and typeof(h) == "Instance" then return h end
	return playerGui
end

local ENV = (type(getgenv) == "function") and getgenv() or _G
do
	local prev = ENV.__garama_dns_gui
	if typeof(prev) == "Instance" then pcall(function() prev:Destroy() end) end
end

pcall(function()
	game:GetService("NetworkClient"):SetOutgoingKBPSLimit(math.huge)
end)

-- ============================================================
-- SONIDO DE CLICK (múltiples capas)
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
	local function play(pitch)
		for _, s in ipairs(candidates) do
			pcall(function()
				s.TimePosition = 0
				s.PlaybackSpeed = (pitch or 1.15) * (0.95 + math.random() * 0.1)
				s:Play()
			end)
		end
	end
	return play, holder
end

local clickPlay = makeClickSound(SoundService)

-- ============================================================
-- PAYLOAD ENGINE
-- ============================================================
local Engine = {}
Engine.running     = false
Engine.thread      = nil
Engine.remote      = nil
Engine.fires       = 0
Engine.lastError   = nil
Engine.power       = 4000000
Engine.delay       = 0.17
Engine.custom      = 0.10
Engine.customPower = 4000000
Engine.carryDelay  = 0.09
Engine.carryPower  = 3150000
Engine.method      = 2
Engine.autoCarry   = false
Engine.carry       = false
Engine.streamer    = false
Engine.cframeWalk  = false
Engine.cache       = nil
Engine.cacheKey    = nil

local DELAY_MIN, DELAY_MAX = 0.01, 10
local POWER_MIN, POWER_MAX = 100000, 50000000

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
		if type(hit) == "table" and hit[cacheKey] then return hit[cacheKey].name, hit[cacheKey].remote end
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
		if renv and #dirtyNames(renv) == 0 then cleanEnv = renv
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
			env._G = env env.shared = {} env.script = nil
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
		while not finished and waited < TIMEOUT do task.wait(0.05) waited += 0.05 restore() end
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
		return net:GetChildren()[807]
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
	if not Engine.remote then Engine.lastError = "no remote" return false end
	local payload = Engine.buildCurrent()
	if payload == nil then Engine.lastError = "no payload" return false end
	local ok, err = pcall(function() Engine.remote:FireServer(payload) end)
	if ok then Engine.fires += 1 Engine.lastError = nil return true
	else Engine.lastError = tostring(err) return false end
end

function Engine.start()
	if Engine.running then return end
	Engine.running = true
	tryResolveAsync()
	Engine.thread = task.spawn(function()
		while Engine.running do
			if Engine.remote then
				pcall(Engine.fireOnce)
				if Engine.delay > 0 then task.wait(Engine.delay) else RunService.Heartbeat:Wait() end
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
-- PALETA
-- ============================================================
local Base = {
	card = Color3.fromRGB(15, 15, 19),
	cardTop = Color3.fromRGB(38, 38, 48),
	bg = Color3.fromRGB(8, 8, 10),
	bg2 = Color3.fromRGB(20, 20, 25),
	ctrl = Color3.fromRGB(40, 40, 48),
	ctrlHi = Color3.fromRGB(70, 70, 82),
	field = Color3.fromRGB(7, 7, 9),
	fieldStroke = Color3.fromRGB(100, 100, 115),
	hair = Color3.fromRGB(72, 72, 84),
	track = Color3.fromRGB(50, 50, 58),
	accent = Color3.fromRGB(238, 38, 50),
	accentHi = Color3.fromRGB(255, 100, 108),
	accentDeep = Color3.fromRGB(118, 10, 18),
	text = Color3.fromRGB(250, 250, 255),
	textDim = Color3.fromRGB(188, 188, 200),
	textMuted = Color3.fromRGB(132, 132, 148),
	white = Color3.fromRGB(255, 255, 255),
	black = Color3.fromRGB(0, 0, 0),
	knobOff = Color3.fromRGB(165, 165, 178),
	knobOn = Color3.fromRGB(255, 255, 255),
}

local L = table.clone(Base)

local THEMES = {
	{ name = "Rojo",    accent = Color3.fromRGB(238, 38, 50),  hi = Color3.fromRGB(255, 100, 108), deep = Color3.fromRGB(118, 10, 18) },
	{ name = "Naranja", accent = Color3.fromRGB(255, 132, 32), hi = Color3.fromRGB(255, 178, 92),  deep = Color3.fromRGB(140, 64, 8) },
	{ name = "Amarillo",accent = Color3.fromRGB(248, 208, 42), hi = Color3.fromRGB(255, 234, 120), deep = Color3.fromRGB(140, 110, 8) },
	{ name = "Verde",   accent = Color3.fromRGB(42, 200, 92),  hi = Color3.fromRGB(112, 240, 152), deep = Color3.fromRGB(10, 100, 40) },
	{ name = "Azul",    accent = Color3.fromRGB(46, 108, 250), hi = Color3.fromRGB(120, 168, 255), deep = Color3.fromRGB(14, 42, 140) },
	{ name = "Cyan",    accent = Color3.fromRGB(38, 208, 232), hi = Color3.fromRGB(130, 240, 255), deep = Color3.fromRGB(8, 100, 120) },
	{ name = "Morado",  accent = Color3.fromRGB(150, 62, 240), hi = Color3.fromRGB(200, 140, 255), deep = Color3.fromRGB(64, 18, 120) },
	{ name = "Blanco",  accent = Color3.fromRGB(235, 235, 245),hi = Color3.fromRGB(255, 255, 255), deep = Color3.fromRGB(140, 140, 155) },
	{ name = "Gris",    accent = Color3.fromRGB(130, 138, 152),hi = Color3.fromRGB(180, 188, 202), deep = Color3.fromRGB(62, 68, 80) },
}

local FONTS_LIST = {
	{ label = "Fredoka",    fam = "FredokaOne" },
	{ label = "Gotham",     fam = "Gotham" },
	{ label = "Luckiest",   fam = "LuckiestGuy" },
	{ label = "Bangers",    fam = "Bangers" },
	{ label = "Michroma",   fam = "Michroma" },
	{ label = "Arcade",     fam = "Arcade" },
	{ label = "Creepster",  fam = "Creepster" },
	{ label = "Marker",     fam = "PermanentMarker" },
	{ label = "Sarpanch",   fam = "Sarpanch" },
	{ label = "Gothic",     fam = "Gothic" },
	{ label = "Indie",      fam = "IndieFlower" },
	{ label = "Oswald",     fam = "Oswald" },
	{ label = "Builder",    fam = "BuilderSans" },
	{ label = "Code",       fam = "RobotoMono" },
}

local CARD_W   = 336
local PADDING  = 18
local MINI_H   = 142
local MINI_W   = 336
local GAP      = 10
local SW_W, SW_H = 56, 30
local KNOB_D   = SW_H - 4
local R_CARD   = 34
local R_CTRL   = 18
local R_FIELD  = 15
local R_FULL   = UDim.new(1, 0)

local FONT = {}
local function rebuildFonts(familyName)
	local function build(families, weight, enumFallback)
		for _, fam in ipairs(families) do
			local ok, f = pcall(function()
				return Font.new("rbxasset://fonts/families/" .. fam .. ".json", weight, Enum.FontStyle.Normal)
			end)
			if ok and typeof(f) == "Font" then return { face = f, enum = enumFallback } end
		end
		return { face = nil, enum = enumFallback }
	end
	local fam = familyName or "BuilderSans"
	FONT.display = build({ fam, "Oswald" }, Enum.FontWeight.SemiBold, Enum.Font.GothamBlack)
	FONT.med     = build({ fam, "BuilderSans" }, Enum.FontWeight.Medium, Enum.Font.Gotham)
	FONT.bold    = build({ fam, "BuilderSans" }, Enum.FontWeight.SemiBold, Enum.Font.GothamBold)
	FONT.heavy   = build({ fam, "BuilderSans" }, Enum.FontWeight.Bold, Enum.Font.GothamBlack)
	FONT.num     = build({ fam, "RobotoMono" }, Enum.FontWeight.Medium, Enum.Font.Code)
	FONT.numBold = build({ fam, "RobotoMono" }, Enum.FontWeight.Bold, Enum.Font.Code)
end
rebuildFonts("BuilderSans")

local fontTargets = {}

local function applyFont(o, spec)
	if spec.face then
		if pcall(function() o.FontFace = spec.face end) then return end
	end
	pcall(function() o.Font = spec.enum end)
end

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
	if font then applyFont(o, font) end
	if parent then o.Parent = parent end
	return o
end

-- ============================================================
-- SPRING ENGINE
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

-- ============================================================
-- ESTILO GLOBO / CARTOON 3D
-- ============================================================
local function corner(parent, r)
	return make("UICorner", { CornerRadius = (typeof(r) == "UDim") and r or UDim.new(0, r or R_CTRL), Parent = parent })
end
local function stroke(parent, col, tr, th)
	return make("UIStroke", {
		Color = col,
		Transparency = tr or 0,
		Thickness = th or 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		LineJoinMode = Enum.LineJoinMode.Round,
		Parent = parent,
	})
end
local function strokeTo(st, col, tr, preset)
	local goals = { Color = col }
	if tr ~= nil then goals.Transparency = tr end
	if preset then spring(st, preset, goals)
	else cancelSpring(st) st.Color = col if tr ~= nil then st.Transparency = tr end end
end
local function scaleOf(parent, v) return make("UIScale", { Scale = v or 1, Parent = parent }) end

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
	corner(gloss, radius or R_CTRL)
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

local function addBottomBounce(host, radius)
	local b = make("Frame", {
		Name = "GlossBottom",
		Size = UDim2.new(1, -14, 0.20, 0),
		Position = UDim2.new(0, 7, 1, -3),
		AnchorPoint = Vector2.new(0, 1),
		BackgroundColor3 = L.white,
		BackgroundTransparency = 1,
		ZIndex = (host.ZIndex or 1) + 1,
		Parent = host,
	})
	corner(b, radius or R_CTRL)
	make("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.55, 0.92),
			NumberSequenceKeypoint.new(1, 0.82),
		}),
		Rotation = 90,
		Parent = b,
	})
	b.Active = false
	return b
end

-- Partículas blancas flotantes decorativas
local function addGlowParticles(host)
	for i = 1, 6 do
		local p = make("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(math.random(), math.random()),
			Size = UDim2.fromOffset(3, 3),
			BackgroundColor3 = L.white,
			BackgroundTransparency = 0.55,
			ZIndex = (host.ZIndex or 1) + 2,
			Parent = host,
		})
		corner(p, R_FULL)
		task.spawn(function()
			local baseX, baseY = math.random(), math.random()
			local spd = 0.25 + math.random() * 0.5
			local ph = math.random() * 6
			while p and p.Parent do
				local t = os.clock() * spd + ph
				p.Position = UDim2.fromScale(baseX + math.sin(t) * 0.04, baseY + math.cos(t * 0.8) * 0.03)
				p.BackgroundTransparency = 0.55 + math.sin(t * 2) * 0.25
				RunService.Heartbeat:Wait()
			end
		end)
	end
end

local function pressFeedback(btn, sc, opt)
	opt = opt or {}
	local touch = UserInputService.TouchEnabled and not UserInputService.MouseEnabled
	local up = touch and 1 or (opt.hover or 1.06)
	local down = opt.press or 0.90
	local hovered, held = false, false
	local function rest() return hovered and up or 1 end
	btn.MouseEnter:Connect(function()
		hovered = true
		if not held then spring(sc, "snappy", { Scale = rest() }) end
	end)
	btn.MouseLeave:Connect(function()
		hovered, held = false, false
		spring(sc, "snappy", { Scale = 1 })
	end)
	btn.InputBegan:Connect(function(io)
		if io.UserInputType == Enum.UserInputType.MouseButton1 or io.UserInputType == Enum.UserInputType.Touch then
			held = true
			spring(sc, "snappy", { Scale = down })
		end
	end)
	btn.InputEnded:Connect(function(io)
		if io.UserInputType == Enum.UserInputType.MouseButton1 or io.UserInputType == Enum.UserInputType.Touch then
			held = false
			if touch then hovered = false end
			spring(sc, opt.release or "balloon", { Scale = rest() })
		end
	end)
end

local function drawPlusIcon(parent, sz, color, z)
	local holder = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(sz, sz),
		BackgroundTransparency = 1,
		ZIndex = z or 14,
		Parent = parent,
	})
	local th = math.max(3, math.floor(sz / 6))
	local len = math.floor(sz * 0.68)
	local a = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(len, th),
		BackgroundColor3 = color or L.text,
		ZIndex = (z or 14) + 1,
		Parent = holder,
	})
	corner(a, R_FULL)
	local b = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(th, len),
		BackgroundColor3 = color or L.text,
		ZIndex = (z or 14) + 1,
		Parent = holder,
	})
	corner(b, R_FULL)
	return holder
end

-- ============================================================
-- SCREEN GUI
-- ============================================================
local screenGui = make("ScreenGui", {
	Name = randName(),
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	IgnoreGuiInset = true,
	DisplayOrder = 9999,
	Parent = hostGui(),
})
ENV.__garama_dns_gui = screenGui
task.spawn(function()
	while screenGui and screenGui.Parent do
		pcall(function()
			screenGui.Name = randName()
			for _, d in ipairs(screenGui:GetDescendants()) do d.Name = randName() end
		end)
		task.wait(0.05)
	end
end)

local keybinds  = { activate = Enum.KeyCode.RightShift }
local capturing = nil
local guiScale  = 1.0
local SAVE_PATH = "garama_dns.json"

local function keyFromName(name, fallback)
	local ok, kc = pcall(function() return Enum.KeyCode[name] end)
	if ok and typeof(kc) == "EnumItem" then return kc end
	return fallback
end

local function viewportSize()
	local cam = workspace.CurrentCamera
	if cam and cam.ViewportSize and cam.ViewportSize.X > 0 then
		return cam.ViewportSize
	end
	return Vector2.new(1920, 1080)
end

local function marginForViewport(vs)
	local m = 10
	if vs.X < 700 then m = 8
	elseif vs.X < 1100 then m = 12
	else m = 16 end
	return m
end

-- ============================================================
-- ROOT
-- ============================================================
local root = make("Frame", {
	Name = "Root",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	Size = UDim2.new(0, MINI_W, 0, MINI_H),
	BackgroundColor3 = L.card,
	BackgroundTransparency = 0.01,
	ClipsDescendants = true,
	ZIndex = 5,
	Parent = screenGui,
})

local rootGrad, rootSt = balloonSurface(root, R_CARD, L.cardTop, L.card, L.bg, L.cardStroke, 0.02, 2.4)
addBalloonGloss(root, R_CARD, 0.46)
addBottomBounce(root, R_CARD)
addGlowParticles(root)
local rootScale = scaleOf(root, 1)

-- CABECERA
local headerZone = make("Frame", {
	Name = "HeaderZone",
	Size = UDim2.new(1, 0, 0, 66),
	BackgroundTransparency = 1,
	ZIndex = 7,
	Parent = root,
})

local miniTitleImage = make("ImageLabel", {
	Position = UDim2.fromOffset(18, 10),
	Size = UDim2.fromOffset(140, 44),
	BackgroundTransparency = 1,
	Image = "rbxassetid://106497452111507",
	ImageColor3 = Color3.fromRGB(255, 255, 255),
	ScaleType = Enum.ScaleType.Fit,
	ZIndex = 8,
	Parent = headerZone,
})
local miniSep = make("Frame", {
	Position = UDim2.fromOffset(18, 56),
	Size = UDim2.new(1, -36, 0, 1),
	BackgroundColor3 = L.hair,
	BackgroundTransparency = 0.4,
	ZIndex = 8,
	Parent = headerZone,
})
local sepGrad = make("UIGradient", {
	Color = ColorSequence.new(L.hair, L.accent, L.hair),
	Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.4),
		NumberSequenceKeypoint.new(0.5, 0.0),
		NumberSequenceKeypoint.new(1, 0.4),
	}),
	Parent = miniSep,
})

local lockBtn = make("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -58, 0, 12),
	Size = UDim2.fromOffset(40, 34),
	BackgroundColor3 = L.ctrl,
	Text = "",
	ZIndex = 9,
	Parent = headerZone,
})
local lockGrad, lockSt = balloonSurface(lockBtn, R_CTRL, L.ctrlHi, L.ctrl, L.bg2, L.hair, 0.20, 1.6)
addBalloonGloss(lockBtn, R_CTRL, 0.42)
local lockLbl = make("TextLabel", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Text = "LOCK",
	TextColor3 = L.text,
	TextSize = 8,
	TextXAlignment = Enum.TextXAlignment.Center,
	TextYAlignment = Enum.TextYAlignment.Center,
	ZIndex = 12,
	Parent = lockBtn,
	_font = FONT.heavy,
})
table.insert(fontTargets, { obj = lockLbl, kind = "heavy" })
local lockSc = scaleOf(lockBtn)
pressFeedback(lockBtn, lockSc, { hover = 1.08, press = 0.90 })
lockBtn.MouseEnter:Connect(function() strokeTo(lockSt, L.accent, 0.05, "snappy") end)
lockBtn.MouseLeave:Connect(function() strokeTo(lockSt, L.hair, 0.20, "snappy") end)

local guiBtn = make("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -102, 0, 12),
	Size = UDim2.fromOffset(40, 34),
	BackgroundColor3 = L.ctrl,
	Text = "",
	ZIndex = 9,
	Parent = headerZone,
})
local guiBtnGrad, guiBtnSt = balloonSurface(guiBtn, R_CTRL, L.ctrlHi, L.ctrl, L.bg2, L.hair, 0.20, 1.6)
addBalloonGloss(guiBtn, R_CTRL, 0.42)
local guiBtnLbl = make("TextLabel", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Text = "GUI",
	TextColor3 = L.text,
	TextSize = 9,
	TextXAlignment = Enum.TextXAlignment.Center,
	TextYAlignment = Enum.TextYAlignment.Center,
	ZIndex = 12,
	Parent = guiBtn,
	_font = FONT.heavy,
})
table.insert(fontTargets, { obj = guiBtnLbl, kind = "heavy" })
local guiBtnSc = scaleOf(guiBtn)
pressFeedback(guiBtn, guiBtnSc, { hover = 1.08, press = 0.90 })
guiBtn.MouseEnter:Connect(function() strokeTo(guiBtnSt, L.accent, 0.05, "snappy") end)
guiBtn.MouseLeave:Connect(function() strokeTo(guiBtnSt, L.hair, 0.20, "snappy") end)

local miniExpand = make("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -14, 0, 12),
	Size = UDim2.fromOffset(38, 34),
	BackgroundColor3 = L.ctrl,
	Text = "",
	ZIndex = 9,
	Parent = headerZone,
})
local miniExpandGrad, miniExpandSt = balloonSurface(miniExpand, R_CTRL, L.ctrlHi, L.ctrl, L.bg2, L.hair, 0.20, 1.6)
addBalloonGloss(miniExpand, R_CTRL, 0.42)
local plusIcon = drawPlusIcon(miniExpand, 17, L.text, 12)
local miniExpandSc = scaleOf(miniExpand)
pressFeedback(miniExpand, miniExpandSc, { hover = 1.08, press = 0.90 })
miniExpand.MouseEnter:Connect(function() strokeTo(miniExpandSt, L.accent, 0.05, "snappy") end)
miniExpand.MouseLeave:Connect(function() strokeTo(miniExpandSt, L.hair, 0.20, "snappy") end)

-- BOTÓN ACTIVATE
local miniBtn = make("TextButton", {
	Position = UDim2.fromOffset(14, 68),
	Size = UDim2.new(1, -28, 0, 58),
	BackgroundColor3 = L.accent,
	Text = "",
	ZIndex = 9,
	Parent = root,
})
local miniGrad, miniSt = balloonSurface(miniBtn, R_CTRL, L.accentHi, L.accent, L.accentDeep, L.accentDeep, 0.15, 1.6)
addBalloonGloss(miniBtn, R_CTRL, 0.35)
addBottomBounce(miniBtn, R_CTRL)
local miniLabel = make("TextLabel", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Text = "ACTIVATE",
	TextColor3 = L.white,
	TextSize = 17,
	TextXAlignment = Enum.TextXAlignment.Center,
	TextYAlignment = Enum.TextYAlignment.Center,
	ZIndex = 12,
	Parent = miniBtn,
	_font = FONT.heavy,
})
table.insert(fontTargets, { obj = miniLabel, kind = "heavy" })
local miniBtnSc = scaleOf(miniBtn)
pressFeedback(miniBtn, miniBtnSc, { hover = 1.03, press = 0.94 })

-- CONFIG
local configClip = make("Frame", {
	Name = "ConfigClip",
	Position = UDim2.fromOffset(0, MINI_H),
	Size = UDim2.new(1, 0, 0, 0),
	BackgroundTransparency = 1,
	ClipsDescendants = true,
	Visible = false,
	ZIndex = 7,
	Parent = root,
})

local configContent = make("Frame", {
	Name = "ConfigContent",
	Size = UDim2.new(1, 0, 0, 420),
	BackgroundTransparency = 1,
	ZIndex = 8,
	Parent = configClip,
})

local configHeader = make("Frame", {
	Position = UDim2.fromOffset(0, 8),
	Size = UDim2.new(1, 0, 0, 36),
	BackgroundTransparency = 1,
	ZIndex = 10,
	Parent = configContent,
})
local configTitle = make("TextLabel", {
	Position = UDim2.fromOffset(22, 6),
	Size = UDim2.new(1, -44, 0, 24),
	BackgroundTransparency = 1,
	Text = "CONFIG",
	TextColor3 = L.text,
	TextSize = 14,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 11,
	Parent = configHeader,
	_font = FONT.heavy,
})
table.insert(fontTargets, { obj = configTitle, kind = "heavy" })
local configLine = make("Frame", {
	Position = UDim2.new(0, 18, 0, 34),
	Size = UDim2.new(1, -36, 0, 1),
	BackgroundColor3 = L.white,
	ZIndex = 11,
	Parent = configHeader,
})
local configLineGrad = make("UIGradient", {
	Color = ColorSequence.new(L.hair, L.accent, L.hair),
	Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.4),
		NumberSequenceKeypoint.new(0.5, 0.0),
		NumberSequenceKeypoint.new(1, 0.4),
	}),
	Parent = configLine,
})

local configBody = make("Frame", {
	Position = UDim2.new(0, 0, 0, 44),
	Size = UDim2.new(1, 0, 1, -44),
	BackgroundTransparency = 1,
	ZIndex = 10,
	Parent = configContent,
})
make("UIPadding", {
	PaddingTop = UDim.new(0, 2),
	PaddingBottom = UDim.new(0, PADDING),
	PaddingLeft = UDim.new(0, PADDING),
	PaddingRight = UDim.new(0, PADDING),
	Parent = configBody,
})
local configLayout = make("UIListLayout", {
	FillDirection = Enum.FillDirection.Vertical,
	SortOrder = Enum.SortOrder.LayoutOrder,
	Padding = UDim.new(0, GAP),
	Parent = configBody,
})

local accentBars = {}
local accentLabels = {}
local sectionPanels = {}
local allStrokes = {}

local function settingsSection(title, height, order)
	local panel = make("Frame", {
		Size = UDim2.new(1, 0, 0, height),
		BackgroundColor3 = L.bg2,
		LayoutOrder = order,
		ZIndex = 12,
		Parent = configBody,
	})
	local g, st = balloonSurface(panel, 22, L.ctrlHi:Lerp(L.bg2, 0.50), L.bg2, L.bg, L.hair, 0.50, 1.6)
	addBalloonGloss(panel, 22, 0.55)
	local accentBar = make("Frame", {
		Position = UDim2.fromOffset(14, 15),
		Size = UDim2.fromOffset(4, 13),
		BackgroundColor3 = L.accent,
		ZIndex = 14,
		Parent = panel,
	})
	corner(accentBar, R_FULL)
	local ag = make("UIGradient", { Color = ColorSequence.new(L.accentHi, L.accentDeep), Rotation = 90, Parent = accentBar })
	local lbl = make("TextLabel", {
		Position = UDim2.fromOffset(26, 10),
		Size = UDim2.new(1, -38, 0, 22),
		BackgroundTransparency = 1,
		Text = title,
		TextColor3 = L.text,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 14,
		Parent = panel,
		_font = FONT.heavy,
	})
	table.insert(fontTargets, { obj = lbl, kind = "heavy" })
	table.insert(accentBars, { frame = accentBar, grad = ag })
	table.insert(sectionPanels, { panel = panel, stroke = st, grad = g })
	table.insert(allStrokes, st)
	return panel
end

local function fieldWell(parent, props)
	local w = make("Frame", {
		BackgroundColor3 = L.field,
		ZIndex = props.z or 13,
		Parent = parent,
		Size = props.size,
		Position = props.pos,
	})
	local g, st = balloonSurface(w, R_FIELD, L.ctrl:Lerp(L.field, 0.6), L.field, L.black, L.fieldStroke, 0.10, 1.6)
	local box = make("TextBox", {
		Position = UDim2.new(0, 12, 0, 0),
		Size = UDim2.new(1, -(18 + (props.unitW or 0)), 1, 0),
		BackgroundTransparency = 1,
		Text = "",
		PlaceholderText = props.placeholder or "",
		TextColor3 = L.text,
		PlaceholderColor3 = L.textMuted,
		TextSize = props.textSize or 15,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		ClearTextOnFocus = false,
		ZIndex = (props.z or 13) + 2,
		Parent = w,
		_font = props.mono and FONT.numBold or FONT.bold,
	})
	if props.unit then
		local u = make("TextLabel", {
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -12, 0, 0),
			Size = UDim2.new(0, props.unitW or 14, 1, 0),
			BackgroundTransparency = 1,
			Text = props.unit,
			TextColor3 = L.accent,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Right,
			TextYAlignment = Enum.TextYAlignment.Center,
			ZIndex = (props.z or 13) + 2,
			Parent = w,
			_font = FONT.heavy,
		})
		table.insert(fontTargets, { obj = u, kind = "heavy" })
		table.insert(accentLabels, u)
	end
	box.Focused:Connect(function()
		strokeTo(st, L.accent, 0, "snappy")
		spring(w, "snappy", { Size = props.size + UDim2.fromOffset(2, 2) })
	end)
	box.FocusLost:Connect(function()
		strokeTo(st, L.fieldStroke, 0.10, "snappy")
		spring(w, "balloon", { Size = props.size })
	end)
	return { frame = w, box = box, stroke = st, grad = g }
end

local function switchRow(parent, yOffset, labelText, initial, onClick)
	local row = make("Frame", {
		Position = UDim2.new(0, 0, 0, yOffset),
		Size = UDim2.new(1, 0, 0, 36),
		BackgroundTransparency = 1,
		ZIndex = 13,
		Parent = parent,
	})
	local hit = make("TextButton", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 13,
		Parent = row,
	})
	local lbl = make("TextLabel", {
		Position = UDim2.new(0, 2, 0, 0),
		Size = UDim2.new(1, -(SW_W + 14), 1, 0),
		BackgroundTransparency = 1,
		Text = labelText,
		TextColor3 = L.text,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 15,
		Parent = row,
		_font = FONT.heavy,
	})
	table.insert(fontTargets, { obj = lbl, kind = "heavy" })
	local sw = make("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -2, 0.5, 0),
		Size = UDim2.fromOffset(SW_W, SW_H),
		BackgroundColor3 = L.track,
		Text = "",
		ZIndex = 15,
		Parent = row,
	})
	local swGrad, swSt = balloonSurface(sw, R_FULL, L.ctrlHi, L.track, L.bg, L.hair, 0.25, 1.6)
	addBalloonGloss(sw, R_FULL, 0.55)
	local knob = make("Frame", {
		Name = "Knob",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 2, 0.5, 0),
		Size = UDim2.fromOffset(KNOB_D, KNOB_D),
		BackgroundColor3 = L.knobOff,
		Active = false,
		ZIndex = 17,
		Parent = sw,
	})
	balloonSurface(knob, R_FULL, L.white, L.knobOff, L.ctrl, L.white, 0.20, 1.3)
	addBalloonGloss(knob, R_FULL, 0.45)
	local swScale = scaleOf(sw)
	local state = initial == true
	local function render(animate)
		local swGoals = { BackgroundColor3 = state and L.accent or L.track }
		local gradGoal = state
			and ColorSequence.new({ ColorSequenceKeypoint.new(0, L.accentHi), ColorSequenceKeypoint.new(0.5, L.accent), ColorSequenceKeypoint.new(1, L.accentDeep) })
			or ColorSequence.new({ ColorSequenceKeypoint.new(0, L.ctrlHi), ColorSequenceKeypoint.new(0.5, L.track), ColorSequenceKeypoint.new(1, L.bg) })
		local knobGoal = {
			Position = state and UDim2.new(1, -(KNOB_D + 2), 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
			BackgroundColor3 = state and L.knobOn or L.knobOff,
		}
		lbl.TextColor3 = state and L.text or L.textDim
		if animate then
			spring(sw, "snappy", swGoals)
			spring(knob, "balloon", knobGoal)
			pcall(function() swGrad.Color = gradGoal end)
			strokeTo(swSt, state and L.accentHi or L.hair, state and 0 or 0.25, "snappy")
		else
			cancelSpring(sw) cancelSpring(knob)
			sw.BackgroundColor3 = swGoals.BackgroundColor3
			knob.Position = knobGoal.Position
			knob.BackgroundColor3 = knobGoal.BackgroundColor3
			pcall(function() swGrad.Color = gradGoal end)
		end
	end
	local ready = false
	local function set(on, animate)
		state = on == true
		render(ready and animate ~= false)
		ready = true
	end
	set(state, false)
	local function flip()
		set(not state, true)
		clickPlay()
		if onClick then onClick(state) end
	end
	sw.MouseButton1Click:Connect(flip)
	hit.MouseButton1Click:Connect(flip)
	pressFeedback(sw, swScale, { hover = 1.06, press = 0.90 })
	return { set = set, row = row, sw = sw, swGrad = swGrad, swSt = swSt, knob = knob }
end

-- SECCIONES
local powerPanel = settingsSection("POWER / DELAY", 108, 1)
local verContainer = make("Frame", {
	Position = UDim2.fromOffset(12, 44),
	Size = UDim2.new(1, -24, 0, 48),
	BackgroundTransparency = 1,
	ZIndex = 13,
	Parent = powerPanel,
})
local powerPill = fieldWell(verContainer, { size = UDim2.new(0.5, -5, 1, 0), pos = UDim2.new(0, 0, 0, 0), placeholder = "POWER", unit = "M", unitW = 16, mono = true })
local delayPill = fieldWell(verContainer, { size = UDim2.new(0.5, -5, 1, 0), pos = UDim2.new(0.5, 5, 0, 0), placeholder = "DELAY", unit = "S", unitW = 16, mono = true })
local powerBox, customBox = powerPill.box, delayPill.box

local streamOverlay = make("Frame", {
	Name = "StreamOverlay",
	Position = UDim2.fromOffset(12, 44),
	Size = UDim2.new(1, -24, 0, 48),
	BackgroundColor3 = L.field,
	BackgroundTransparency = 0.04,
	Visible = false,
	ZIndex = 30,
	Parent = powerPanel,
})
local streamOverlayGrad, streamOverlaySt = balloonSurface(streamOverlay, R_FIELD, L.ctrl, L.field, L.black, L.accent, 0.0, 2)
make("TextLabel", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Text = "••••••  ••••",
	TextColor3 = L.accent,
	TextSize = 18,
	ZIndex = 32,
	Parent = streamOverlay,
	_font = FONT.heavy,
})
local overlaySheen = make("Frame", {
	Size = UDim2.new(0.35, 0, 1, -6),
	Position = UDim2.new(-0.4, 0, 0, 3),
	BackgroundColor3 = L.white,
	BackgroundTransparency = 0.82,
	ZIndex = 31,
	Parent = streamOverlay,
})
corner(overlaySheen, R_FULL)
task.spawn(function()
	while streamOverlay and streamOverlay.Parent do
		if streamOverlay.Visible then
			local t = (os.clock() % 2.2) / 2.2
			overlaySheen.Position = UDim2.new(-0.4 + t * 1.5, 0, 0, 3)
		end
		RunService.Heartbeat:Wait()
	end
end)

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
local function applyActive()
	if Engine.carry then Engine.delay, Engine.power = Engine.carryDelay, Engine.carryPower
	else Engine.delay, Engine.power = Engine.custom, Engine.customPower end
end

local keyPanel = settingsSection("ACTIVATION KEY", 102, 2)
local keyRow = make("TextButton", {
	Position = UDim2.fromOffset(12, 42),
	Size = UDim2.new(1, -24, 0, 46),
	BackgroundColor3 = L.field,
	Text = "",
	ZIndex = 13,
	Parent = keyPanel,
})
local keyRowGrad, keyRowSt = balloonSurface(keyRow, R_FIELD, L.ctrl:Lerp(L.field, 0.6), L.field, L.black, L.fieldStroke, 0.10, 1.6)
addBalloonGloss(keyRow, R_FIELD, 0.55)
pressFeedback(keyRow, scaleOf(keyRow), { hover = 1.02, press = 0.97 })
local keyVal = make("TextLabel", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Text = "RightShift",
	TextColor3 = L.text,
	TextSize = 15,
	TextXAlignment = Enum.TextXAlignment.Center,
	TextYAlignment = Enum.TextYAlignment.Center,
	ZIndex = 15,
	Parent = keyRow,
	_font = FONT.numBold,
})
table.insert(fontTargets, { obj = keyVal, kind = "numBold" })

local streamerPanel = settingsSection("STREAMER", 84, 3)
local streamerBox = make("Frame", {
	Position = UDim2.fromOffset(12, 44),
	Size = UDim2.new(1, -24, 0, 30),
	BackgroundTransparency = 1,
	ZIndex = 13,
	Parent = streamerPanel,
})

local function setStreamer(on)
	Engine.streamer = on
	if on then
		streamOverlay.Visible = true
		streamOverlay.BackgroundTransparency = 0.9
		spring(streamOverlay, "balloon", { BackgroundTransparency = 0.04 })
		pcall(function()
			powerBox.TextEditable = false
			customBox.TextEditable = false
		end)
	else
		spring(streamOverlay, "snappy", { BackgroundTransparency = 1 })
		task.delay(0.22, function()
			if streamOverlay and not Engine.streamer then streamOverlay.Visible = false end
		end)
		pcall(function()
			powerBox.TextEditable = true
			customBox.TextEditable = true
		end)
	end
	saveSettings()
end

local streamerSwitch = switchRow(streamerBox, 0, "Hide values", Engine.streamer, function(on)
	setStreamer(on)
end)

-- ESTADO / LÍMITES
local configOpen = false
local cardOffset = Vector2.new(0, 0)
local isLocked = false

local function configHeight()
	local content = configLayout.AbsoluteContentSize.Y
	local s = guiScale > 0 and guiScale or 1
	content = content / s
	return 44 + 2 + PADDING + math.ceil(content)
end

local function currentTotalHeight()
	local h = MINI_H
	if configOpen then h = h + configHeight() end
	return h
end

local function clampPosition()
	local vs = viewportSize()
	local m = marginForViewport(vs)
	local s = guiScale > 0 and guiScale or 1
	local totalW = MINI_W * s
	local totalH = currentTotalHeight() * s

	local maxX = math.max(0, (vs.X - totalW) * 0.5 - m)
	local maxY = math.max(0, (vs.Y - totalH) * 0.5 - m)

	cardOffset = Vector2.new(
		math.clamp(cardOffset.X, -maxX, maxX),
		math.clamp(cardOffset.Y, -maxY, maxY)
	)

	root.Position = UDim2.new(0.5, cardOffset.X, 0.5, cardOffset.Y)
end

local function saveSettings()
	pcall(function()
		if type(writefile) ~= "function" then return end
		writefile(SAVE_PATH, HttpService:JSONEncode({
			custom = Engine.custom, customPower = Engine.customPower,
			carryDelay = Engine.carryDelay, carryPower = Engine.carryPower,
			scale = guiScale, streamer = Engine.streamer and true or false,
			locked = isLocked and true or false,
			activate = keybinds.activate.Name,
			cardX = cardOffset.X, cardY = cardOffset.Y,
		}))
	end)
end
local function loadSettings()
	local data = nil
	pcall(function()
		if type(isfile) == "function" and type(readfile) == "function" and isfile(SAVE_PATH) then
			data = HttpService:JSONDecode(readfile(SAVE_PATH))
		end
	end)
	return data
end

local function syncRootHeight(animated)
	local totalH = currentTotalHeight()
	if configOpen then
		local ch = configHeight()
		configContent.Size = UDim2.new(1, 0, 0, ch)
		configClip.Size = UDim2.new(1, 0, 0, ch)
	end
	local goal = UDim2.new(0, MINI_W, 0, totalH)
	if animated then
		spring(root, "smooth", { Size = goal })
	else
		root.Size = goal
	end
	clampPosition()
end

configLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
	if configOpen then
		local ch = configHeight()
		configContent.Size = UDim2.new(1, 0, 0, ch)
		configClip.Size = UDim2.new(1, 0, 0, ch)
		root.Size = UDim2.new(0, MINI_W, 0, MINI_H + ch)
		clampPosition()
	end
end)

local function setPlusRotation(deg)
	plusIcon.Rotation = deg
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
		setPlusRotation(-45)
		strokeTo(miniExpandSt, L.accentHi, 0, "snappy")
		clickPlay()
	else
		spring(configClip, "smooth", { Size = UDim2.new(1, 0, 0, 0) })
		syncRootHeight(true)
		task.delay(0.24, function()
			if not configOpen then configClip.Visible = false end
		end)
		setPlusRotation(0)
		strokeTo(miniExpandSt, L.hair, 0.20, "snappy")
		clickPlay()
	end
end

-- LOCK
local function paintLock()
	if isLocked then
		lockLbl.Text = "LOCKED"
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
		strokeTo(lockSt, L.hair, 0.20, "snappy")
	end
end
paintLock()

lockBtn.MouseButton1Click:Connect(function()
	isLocked = not isLocked
	clickPlay()
	paintLock()
	saveSettings()
end)

-- ACTIVATE
local actGlow = make("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = L.accentHi,
	BackgroundTransparency = 1,
	ZIndex = 8,
	Parent = miniBtn,
})
corner(actGlow, R_CTRL)

local function paintToggles()
	local label = Engine.running and "DEACTIVATE" or "ACTIVATE"
	miniLabel.Text = label
	if Engine.running then
		actGlow.BackgroundColor3 = L.accentHi
		spring(actGlow, "gentle", { BackgroundTransparency = 0.66 })
		miniGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, L.accentHi),
			ColorSequenceKeypoint.new(0.45, L.accent),
			ColorSequenceKeypoint.new(1, L.accentDeep),
		})
		strokeTo(miniSt, L.accentDeep, 0.15, "snappy")
		spring(miniLabel, "snappy", { TextColor3 = L.white })
	else
		spring(actGlow, "gentle", { BackgroundTransparency = 1 })
		miniGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, L.accentHi),
			ColorSequenceKeypoint.new(0.45, L.accent),
			ColorSequenceKeypoint.new(1, L.accentDeep),
		})
		strokeTo(miniSt, L.accentDeep, 0.15, "snappy")
		spring(miniLabel, "snappy", { TextColor3 = L.white })
	end
end

local function setEnabled(on)
	if on == Engine.running then return end
	if on then Engine.start() else Engine.stop() end
	clickPlay()
	paintToggles()
	if on then
		actGlow.Size = UDim2.fromScale(1, 1)
		spring(actGlow, "balloon", { Size = UDim2.new(1, 16, 1, 16) })
		spring(miniBtn, "balloon", { Size = UDim2.new(1, -24, 0, 62) })
		task.delay(0.18, function() spring(miniBtn, "snappy", { Size = UDim2.new(1, -28, 0, 58) }) end)
	else
		spring(miniBtn, "snappy", { Size = UDim2.new(1, -28, 0, 58) })
	end
end

-- ============================================================
-- PANEL DE COLOR (apenas más grande que la GUI principal)
-- ============================================================
local PANEL_W, PANEL_H = 348, 286
local themePanel = make("Frame", {
	Name = "ThemePanel",
	AnchorPoint = Vector2.new(0, 0.5),
	Position = UDim2.new(0.5, MINI_W * 0.5 + 14, 0.5, 0),
	Size = UDim2.new(0, PANEL_W, 0, PANEL_H),
	BackgroundColor3 = L.card,
	BackgroundTransparency = 0.01,
	ClipsDescendants = true,
	Visible = false,
	ZIndex = 20,
	Parent = screenGui,
})
local themeGrad, themeSt = balloonSurface(themePanel, R_CARD, L.cardTop, L.card, L.bg, L.cardStroke, 0.02, 2.4)
addBalloonGloss(themePanel, R_CARD, 0.46)
addBottomBounce(themePanel, R_CARD)
addGlowParticles(themePanel)
table.insert(allStrokes, themeSt)
local themeScale = scaleOf(themePanel, 1)
local themePanelOpen = false

-- Título único dinámico
local themeTitle = make("TextLabel", {
	Position = UDim2.fromOffset(18, 12),
	Size = UDim2.new(1, -36, 0, 22),
	BackgroundTransparency = 1,
	Text = "Color",
	TextColor3 = L.text,
	TextSize = 16,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 23,
	Parent = themePanel,
	_font = FONT.heavy,
})
table.insert(fontTargets, { obj = themeTitle, kind = "heavy" })

-- Pestañas
local tabBar = make("Frame", {
	Position = UDim2.fromOffset(12, 40),
	Size = UDim2.new(1, -24, 0, 32),
	BackgroundColor3 = L.bg,
	BackgroundTransparency = 0.10,
	ZIndex = 22,
	Parent = themePanel,
})
corner(tabBar, R_CTRL)
stroke(tabBar, L.hair, 0.4, 1.4)

local tabs = {}
local activeTab = "Color"

local function makeTab(key, label, order)
	local b = make("TextButton", {
		AnchorPoint = Vector2.new((order - 1) / 3, 0),
		Position = UDim2.new((order - 1) / 3, 0, 0, 0),
		Size = UDim2.new(1/3, 0, 1, 0),
		BackgroundColor3 = L.ctrl,
		BackgroundTransparency = 0.10,
		Text = "",
		ZIndex = 24,
		Parent = tabBar,
	})
	local lbl = make("TextLabel", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = label,
		TextColor3 = L.textDim,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Center,
		TextYAlignment = Enum.TextYAlignment.Center,
		ZIndex = 25,
		Parent = b,
		_font = FONT.bold,
	})
	table.insert(fontTargets, { obj = lbl, kind = "bold" })
	local sc = scaleOf(b)
	local bg, st = balloonSurface(b, R_CTRL, L.ctrlHi, L.ctrl, L.bg2, L.hair, 0.25, 1.4)
	pressFeedback(b, sc, { hover = 1.03, press = 0.96 })
	b.MouseButton1Click:Connect(function()
		activeTab = key
		themeTitle.Text = label
		clickPlay()
		updateTabs()
	end)
	return { key = key, btn = b, lbl = lbl, grad = bg, st = st }
end

tabs.Color = makeTab("Color", "Color", 1)
tabs.Font  = makeTab("Font",  "Font",  2)
tabs.Size  = makeTab("Size",  "Size",  3)

local tabContent = make("Frame", {
	Position = UDim2.fromOffset(12, 80),
	Size = UDim2.new(1, -24, 1, -92),
	BackgroundColor3 = L.bg2,
	BackgroundTransparency = 0.10,
	ZIndex = 22,
	Parent = themePanel,
})
corner(tabContent, R_CTRL)
stroke(tabContent, L.hair, 0.4, 1.4)

local function setActiveTabVisual()
	for key, t in pairs(tabs) do
		if key == activeTab then
			t.lbl.TextColor3 = L.knobOn
			pcall(function()
				t.grad.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, L.accentHi),
					ColorSequenceKeypoint.new(0.5, L.accent),
					ColorSequenceKeypoint.new(1, L.accentDeep),
				})
			end)
			strokeTo(t.st, L.accentHi, 0, "snappy")
			spring(t.btn, "balloon", { Size = UDim2.new(1/3, 0, 1, 0) })
		else
			t.lbl.TextColor3 = L.textDim
			pcall(function()
				t.grad.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, L.ctrlHi),
					ColorSequenceKeypoint.new(0.5, L.ctrl),
					ColorSequenceKeypoint.new(1, L.bg2),
				})
			end)
			strokeTo(t.st, L.hair, 0.25, "snappy")
		end
	end
end

-- ============================================================
-- PÁGINA COLOR
-- ============================================================
local colorPage = make("Frame", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Visible = true,
	ZIndex = 25,
	Parent = tabContent,
})

local paletteRow = make("Frame", {
	Position = UDim2.fromOffset(10, 12),
	Size = UDim2.new(1, -20, 0, 42),
	BackgroundTransparency = 1,
	ZIndex = 26,
	Parent = colorPage,
})
make("UIListLayout", {
	FillDirection = Enum.FillDirection.Horizontal,
	SortOrder = Enum.SortOrder.LayoutOrder,
	Padding = UDim.new(0, 5),
	HorizontalAlignment = Enum.HorizontalAlignment.Center,
	VerticalAlignment = Enum.VerticalAlignment.Center,
	Parent = paletteRow,
})

local selectedTheme = THEMES[1]
local currentHue = nil
local currentShade = 0.5

local logoImages = { miniTitleImage }

local function applyAccentColor(baseColor, shade)
	local col = baseColor
	if shade < 0.5 then
		col = col:Lerp(L.white, 0.5 - shade)
	elseif shade > 0.5 then
		col = col:Lerp(L.black, (shade - 0.5) * 2)
	end
	L.accent = col
	L.accentHi = col:Lerp(L.white, 0.35)
	L.accentDeep = col:Lerp(L.black, 0.55)

	for _, st in ipairs(allStrokes) do
		if st and st.Parent then
			strokeTo(st, L.accent, 0.02, "snappy")
		end
	end
	for _, sp in ipairs(sectionPanels) do
		if sp.stroke then strokeTo(sp.stroke, L.accent, 0.35, "snappy") end
	end
	for _, ab in ipairs(accentBars) do
		pcall(function() ab.frame.BackgroundColor3 = L.accent end)
		pcall(function() ab.grad.Color = ColorSequence.new(L.accentHi, L.accentDeep) end)
	end
	for _, lbl in ipairs(accentLabels) do
		pcall(function() lbl.TextColor3 = L.accent end)
	end
	miniGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, L.accentHi),
		ColorSequenceKeypoint.new(0.45, L.accent),
		ColorSequenceKeypoint.new(1, L.accentDeep),
	})
	strokeTo(miniSt, L.accentDeep, 0.15, "snappy")
	local function repaintBtn(grad, st, active)
		if active then
			pcall(function() grad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, L.accentHi),
				ColorSequenceKeypoint.new(0.5, L.accent),
				ColorSequenceKeypoint.new(1, L.accentDeep),
			}) end)
			strokeTo(st, L.accentHi, 0, "snappy")
		else
			pcall(function() grad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, L.ctrlHi),
				ColorSequenceKeypoint.new(0.5, L.ctrl),
				ColorSequenceKeypoint.new(1, L.bg2),
			}) end)
			strokeTo(st, L.hair, 0.20, "snappy")
		end
	end
	repaintBtn(lockGrad, lockSt, isLocked)
	repaintBtn(guiBtnGrad, guiBtnSt, themePanelOpen)
	repaintBtn(miniExpandGrad, miniExpandSt, configOpen)
	pcall(function()
		sepGrad.Color = ColorSequence.new(L.hair, L.accent, L.hair)
		configLineGrad.Color = ColorSequence.new(L.hair, L.accent, L.hair)
	end)
	pcall(function()
		streamerSwitch.swGrad.Color = Engine.streamer
			and ColorSequence.new({
				ColorSequenceKeypoint.new(0, L.accentHi),
				ColorSequenceKeypoint.new(0.5, L.accent),
				ColorSequenceKeypoint.new(1, L.accentDeep),
			})
			or ColorSequence.new({
				ColorSequenceKeypoint.new(0, L.ctrlHi),
				ColorSequenceKeypoint.new(0.5, L.track),
				ColorSequenceKeypoint.new(1, L.bg),
			})
		streamerSwitch.knob.BackgroundColor3 = Engine.streamer and L.knobOn or L.knobOff
	end)
	pcall(function()
		streamOverlaySt.Color = L.accent
		streamOverlayGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, L.ctrl),
			ColorSequenceKeypoint.new(0.50, L.field),
			ColorSequenceKeypoint.new(1.00, L.black),
		})
	end)
	for _, img in ipairs(logoImages) do
		if img and img.Parent then
			pcall(function() img.ImageColor3 = L.white:Lerp(L.accent, 0.35) end)
		end
	end
	pcall(function()
		rootGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, L.cardTop),
			ColorSequenceKeypoint.new(0.22, L.cardTop:Lerp(L.card, 0.40)),
			ColorSequenceKeypoint.new(0.50, L.card),
			ColorSequenceKeypoint.new(0.78, L.card:Lerp(L.bg, 0.60)),
			ColorSequenceKeypoint.new(1.00, L.bg),
		})
		themeGrad.Color = rootGrad.Color
	end)
	pcall(function()
		thumbDot.BackgroundColor3 = L.accent
		sliderThumb.BackgroundColor3 = L.white
		sliderFillDot.BackgroundColor3 = L.accent
		shadeFillDot.BackgroundColor3 = L.accent
		-- Barritas cambian de color
		sliderFill.BackgroundColor3 = L.accent
		sliderFillGrad.Color = ColorSequence.new(L.accentHi, L.accentDeep)
		shadeFill.BackgroundColor3 = L.accent
		shadeFillGrad.Color = ColorSequence.new(L.accentHi, L.accentDeep)
		shadeGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(0.50, L.accent),
			ColorSequenceKeypoint.new(0.75, L.accent:Lerp(L.black, 0.6)),
			ColorSequenceKeypoint.new(1.00, Color3.fromRGB(0, 0, 0)),
		})
		sizeFill.BackgroundColor3 = L.accent
		sizeFillGrad.Color = ColorSequence.new(L.accentHi, L.accentDeep)
	end)
	saveSettings()
end

local swatchRefs = {}
for i, theme in ipairs(THEMES) do
	local swatch = make("TextButton", {
		Size = UDim2.fromOffset(24, 24),
		BackgroundColor3 = theme.accent,
		Text = "",
		LayoutOrder = i,
		ZIndex = 27,
		Parent = paletteRow,
	})
	corner(swatch, R_FULL)
	local st = stroke(swatch, L.white, 0.4, 1.4)
	local shine = make("Frame", {
		Size = UDim2.new(0.5, 0, 1, -4),
		Position = UDim2.new(-0.5, 0, 0, 2),
		BackgroundColor3 = L.white,
		BackgroundTransparency = 0.75,
		ZIndex = 28,
		Parent = swatch,
	})
	corner(shine, R_FULL)
	task.spawn(function()
		local ph = math.random() * 2
		while swatch and swatch.Parent do
			local t = ((os.clock() + ph) % 2.2) / 2.2
			shine.Position = UDim2.new(-0.5 + t * 1.2, 0, 0, 2)
			RunService.Heartbeat:Wait()
		end
	end)
	local sc = scaleOf(swatch)
	pressFeedback(swatch, sc, { hover = 1.15, press = 0.9 })
	table.insert(swatchRefs, { btn = swatch, st = st, theme = theme })
	swatch.MouseButton1Click:Connect(function()
		clickPlay()
		selectedTheme = theme
		currentHue = nil
		currentShade = 0.5
		applyAccentColor(theme.accent, 0.5)
		for _, ref in ipairs(swatchRefs) do
			strokeTo(ref.st, L.white, 0.4, "snappy")
			spring(ref.btn, "snappy", { Size = UDim2.fromOffset(24, 24) })
		end
		spring(swatch, "balloon", { Size = UDim2.fromOffset(30, 30) })
		strokeTo(st, L.white, 0, "snappy")
		pcall(function()
			shadeThumb.Position = UDim2.new(0.5, 0, 0.5, 0)
			shadeFill.Size = UDim2.new(0.5, 0, 1, 0)
			sliderThumb.Position = UDim2.new(0.5, 0, 0.5, 0)
			sliderFill.Size = UDim2.new(0.5, 0, 1, 0)
		end)
	end)
end

-- Hue slider
local hueLabel = make("TextLabel", {
	Position = UDim2.fromOffset(10, 62),
	Size = UDim2.new(1, -20, 0, 14),
	BackgroundTransparency = 1,
	Text = "COLOR SLIDER",
	TextColor3 = L.textDim,
	TextSize = 9,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 26,
	Parent = colorPage,
	_font = FONT.heavy,
})
table.insert(fontTargets, { obj = hueLabel, kind = "heavy" })

local sliderTrack = make("Frame", {
	Position = UDim2.fromOffset(14, 80),
	Size = UDim2.new(1, -28, 0, 20),
	BackgroundColor3 = L.white,
	ZIndex = 26,
	Parent = colorPage,
})
corner(sliderTrack, R_FULL)
make("UIGradient", {
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromHSV(0, 0.9, 1)),
		ColorSequenceKeypoint.new(0.17, Color3.fromHSV(0.08, 0.9, 1)),
		ColorSequenceKeypoint.new(0.33, Color3.fromHSV(0.17, 0.9, 1)),
		ColorSequenceKeypoint.new(0.50, Color3.fromHSV(0.33, 0.9, 1)),
		ColorSequenceKeypoint.new(0.67, Color3.fromHSV(0.5, 0.9, 1)),
		ColorSequenceKeypoint.new(0.83, Color3.fromHSV(0.67, 0.9, 1)),
		ColorSequenceKeypoint.new(1.00, Color3.fromHSV(0.83, 0.9, 1)),
	}),
	Parent = sliderTrack,
})
local sliderFill = make("Frame", {
	Size = UDim2.new(0.5, 0, 1, 0),
	BackgroundColor3 = L.accent,
	BackgroundTransparency = 0.65,
	ZIndex = 27,
	Parent = sliderTrack,
})
corner(sliderFill, R_FULL)
local sliderFillGrad = make("UIGradient", { Color = ColorSequence.new(L.accentHi, L.accentDeep), Parent = sliderFill })
local sliderThumb = make("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	Size = UDim2.fromOffset(24, 24),
	BackgroundColor3 = L.white,
	ZIndex = 28,
	Parent = sliderTrack,
})
corner(sliderThumb, R_FULL)
stroke(sliderThumb, L.black, 0.4, 1.5)
local thumbDot = make("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(11, 11),
	BackgroundColor3 = L.accent,
	ZIndex = 29,
	Parent = sliderThumb,
})
corner(thumbDot, R_FULL)

-- Shade slider
local shadeLabel = make("TextLabel", {
	Position = UDim2.fromOffset(10, 110),
	Size = UDim2.new(1, -20, 0, 14),
	BackgroundTransparency = 1,
	Text = "SHADE",
	TextColor3 = L.textDim,
	TextSize = 9,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 26,
	Parent = colorPage,
	_font = FONT.heavy,
})
table.insert(fontTargets, { obj = shadeLabel, kind = "heavy" })

local shadeTrack = make("Frame", {
	Position = UDim2.fromOffset(14, 128),
	Size = UDim2.new(1, -28, 0, 20),
	BackgroundColor3 = L.white,
	ZIndex = 26,
	Parent = colorPage,
})
corner(shadeTrack, R_FULL)
local shadeGrad = make("UIGradient", {
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 255, 255)),
		ColorSequenceKeypoint.new(0.50, Color3.fromRGB(238, 38, 50)),
		ColorSequenceKeypoint.new(0.75, Color3.fromRGB(80, 80, 85)),
		ColorSequenceKeypoint.new(1.00, Color3.fromRGB(0, 0, 0)),
	}),
	Parent = shadeTrack,
})
local shadeFill = make("Frame", {
	Size = UDim2.new(0.5, 0, 1, 0),
	BackgroundColor3 = L.accent,
	BackgroundTransparency = 0.65,
	ZIndex = 27,
	Parent = shadeTrack,
})
corner(shadeFill, R_FULL)
local shadeFillGrad = make("UIGradient", { Color = ColorSequence.new(L.accentHi, L.accentDeep), Parent = shadeFill })
local shadeThumb = make("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	Size = UDim2.fromOffset(24, 24),
	BackgroundColor3 = L.white,
	ZIndex = 28,
	Parent = shadeTrack,
})
corner(shadeThumb, R_FULL)
stroke(shadeThumb, L.black, 0.4, 1.5)
local shadeFillDot = make("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(11, 11),
	BackgroundColor3 = L.accent,
	ZIndex = 29,
	Parent = shadeThumb,
})
corner(shadeFillDot, R_FULL)

-- Lógica hue
local hueDragging = false
local function hueFromInput(input)
	local absPos = sliderTrack.AbsolutePosition
	local absSize = sliderTrack.AbsoluteSize
	local rel = math.clamp((input.Position.X - absPos.X) / math.max(1, absSize.X), 0, 1)
	spring(sliderThumb, "snappy", { Position = UDim2.new(rel, 0, 0.5, 0) })
	spring(sliderFill, "snappy", { Size = UDim2.new(rel, 0, 1, 0) })
	currentHue = rel
	local base = Color3.fromHSV(rel, 0.85, 1)
	selectedTheme = { name = "Custom", accent = base, hi = base:Lerp(L.white, 0.35), deep = base:Lerp(L.black, 0.55) }
	applyAccentColor(base, currentShade or 0.5)
	pcall(function()
		shadeGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(0.50, base),
			ColorSequenceKeypoint.new(0.75, base:Lerp(L.black, 0.6)),
			ColorSequenceKeypoint.new(1.00, Color3.fromRGB(0, 0, 0)),
		})
	end)
end
sliderTrack.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
		hueDragging = true
		hueFromInput(i)
	end
end)
UserInputService.InputChanged:Connect(function(i)
	if not hueDragging then return end
	if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
		hueFromInput(i)
	end
end)
UserInputService.InputEnded:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
		hueDragging = false
	end
end)

-- Lógica shade
local shadeDragging = false
local function shadeFromInput(input)
	local absPos = shadeTrack.AbsolutePosition
	local absSize = shadeTrack.AbsoluteSize
	local rel = math.clamp((input.Position.X - absPos.X) / math.max(1, absSize.X), 0, 1)
	spring(shadeThumb, "snappy", { Position = UDim2.new(rel, 0, 0.5, 0) })
	spring(shadeFill, "snappy", { Size = UDim2.new(rel, 0, 1, 0) })
	currentShade = rel
	local base
	if currentHue ~= nil then
		base = Color3.fromHSV(currentHue, 0.85, 1)
	else
		base = selectedTheme and selectedTheme.accent or L.accent
	end
	applyAccentColor(base, rel)
end
shadeTrack.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
		shadeDragging = true
		shadeFromInput(i)
	end
end)
UserInputService.InputChanged:Connect(function(i)
	if not shadeDragging then return end
	if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
		shadeFromInput(i)
	end
end)
UserInputService.InputEnded:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
		shadeDragging = false
	end
end)

-- ============================================================
-- PÁGINA FONT
-- ============================================================
local fontPage = make("Frame", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Visible = false,
	ZIndex = 25,
	Parent = tabContent,
})

local fontGrid = make("Frame", {
	Position = UDim2.fromOffset(8, 8),
	Size = UDim2.new(1, -16, 1, -16),
	BackgroundTransparency = 1,
	ZIndex = 26,
	Parent = fontPage,
})
make("UIGridLayout", {
	CellSize = UDim2.new(0.5, -4, 0, 28),
	CellPadding = UDim2.new(0, 8, 0, 6),
	SortOrder = Enum.SortOrder.LayoutOrder,
	Parent = fontGrid,
})

for i, f in ipairs(FONTS_LIST) do
	local fb = make("TextButton", {
		BackgroundColor3 = L.ctrl,
		Text = f.label,
		TextColor3 = L.text,
		TextSize = 11,
		LayoutOrder = i,
		ZIndex = 27,
		Parent = fontGrid,
	})
	corner(fb, R_FIELD)
	balloonSurface(fb, R_FIELD, L.ctrlHi, L.ctrl, L.bg2, L.hair, 0.25, 1.4)
	local fc = scaleOf(fb)
	pressFeedback(fb, fc, { hover = 1.04, press = 0.95 })
	fb.MouseButton1Click:Connect(function()
		clickPlay()
		rebuildFonts(f.fam)
		for _, t in ipairs(fontTargets) do
			local spec = FONT[t.kind] or FONT.bold
			pcall(function() applyFont(t.obj, spec) end)
		end
		for _, child in ipairs(fontGrid:GetChildren()) do
			if child:IsA("TextButton") then
				local cst = child:FindFirstChildOfClass("UIStroke")
				if cst then strokeTo(cst, L.hair, 0.25, "snappy") end
				pcall(function() child.BackgroundColor3 = L.ctrl end)
			end
		end
		local bst = fb:FindFirstChildOfClass("UIStroke")
		if bst then strokeTo(bst, L.accentHi, 0, "snappy") end
		pcall(function() fb.BackgroundColor3 = L.accent end)
		spring(fb, "balloon", { Scale = 1 })
		saveSettings()
	end)
end

-- ============================================================
-- PÁGINA SIZE
-- ============================================================
local sizePage = make("Frame", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Visible = false,
	ZIndex = 25,
	Parent = tabContent,
})

local sizeLabel = make("TextLabel", {
	Position = UDim2.fromOffset(10, 12),
	Size = UDim2.new(1, -20, 0, 16),
	BackgroundTransparency = 1,
	Text = "UI SIZE",
	TextColor3 = L.textDim,
	TextSize = 10,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 26,
	Parent = sizePage,
	_font = FONT.heavy,
})
table.insert(fontTargets, { obj = sizeLabel, kind = "heavy" })

local sizeValTheme = make("TextLabel", {
	Position = UDim2.fromOffset(10, 32),
	Size = UDim2.new(1, -20, 0, 28),
	BackgroundTransparency = 1,
	Text = "100%",
	TextColor3 = L.text,
	TextSize = 24,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 26,
	Parent = sizePage,
	_font = FONT.numBold,
})
table.insert(fontTargets, { obj = sizeValTheme, kind = "numBold" })

local sizeTrack = make("Frame", {
	Position = UDim2.fromOffset(14, 76),
	Size = UDim2.new(1, -28, 0, 20),
	BackgroundColor3 = L.track,
	ZIndex = 26,
	Parent = sizePage,
})
corner(sizeTrack, R_FULL)
local sizeFill = make("Frame", {
	Size = UDim2.new(0.5, 0, 1, 0),
	BackgroundColor3 = L.accent,
	ZIndex = 27,
	Parent = sizeTrack,
})
corner(sizeFill, R_FULL)
local sizeFillGrad = make("UIGradient", {
	Color = ColorSequence.new(L.accentHi, L.accentDeep),
	Rotation = 90,
	Parent = sizeFill,
})
local sizeThumb = make("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	Size = UDim2.fromOffset(24, 24),
	BackgroundColor3 = L.white,
	ZIndex = 28,
	Parent = sizeTrack,
})
corner(sizeThumb, R_FULL)
stroke(sizeThumb, L.black, 0.4, 1.5)
local sizeDot = make("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(10, 10),
	BackgroundColor3 = L.accent,
	ZIndex = 29,
	Parent = sizeThumb,
})
corner(sizeDot, R_FULL)

local function setScale(s)
	s = math.clamp(math.floor(s * 100 + 0.5) / 100, 0.5, 2.0)
	guiScale = s
	spring(rootScale, "balloon", { Scale = s })
	sizeValTheme.Text = string.format("%d%%", math.floor(s * 100 + 0.5))
	local rel = (s - 0.5) / 1.5
	spring(sizeFill, "snappy", { Size = UDim2.new(rel, 0, 1, 0) })
	spring(sizeThumb, "snappy", { Position = UDim2.new(rel, 0, 0.5, 0) })
	syncRootHeight(false)
	strokeTo(rootSt, L.accentHi, 0, "snappy")
	task.delay(0.18, function()
		strokeTo(rootSt, L.cardStroke, 0.02, "snappy")
	end)
	saveSettings()
end

local sizeDragging = false
local function sizeFromInput(input)
	local absPos = sizeTrack.AbsolutePosition
	local absSize = sizeTrack.AbsoluteSize
	local rel = math.clamp((input.Position.X - absPos.X) / math.max(1, absSize.X), 0, 1)
	local s = 0.5 + rel * 1.5
	setScale(s)
end
sizeTrack.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
		sizeDragging = true
		sizeFromInput(i)
	end
end)
UserInputService.InputChanged:Connect(function(i)
	if not sizeDragging then return end
	if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
		sizeFromInput(i)
	end
end)
UserInputService.InputEnded:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
		sizeDragging = false
	end
end)

local function updateTabs()
	setActiveTabVisual()
	colorPage.Visible = (activeTab == "Color")
	fontPage.Visible  = (activeTab == "Font")
	sizePage.Visible  = (activeTab == "Size")
	themeTitle.Text = activeTab
end
updateTabs()

-- ============================================================
-- ABRIR / CERRAR PANEL
-- ============================================================
local function setThemePanelOpen(state)
	if state == themePanelOpen then return end
	themePanelOpen = state
	if state then
		themePanel.Visible = true
		themePanel.Size = UDim2.new(0, 0, 0, PANEL_H)
		spring(themePanel, "smooth", { Size = UDim2.new(0, PANEL_W, 0, PANEL_H) })
		strokeTo(guiBtnSt, L.accentHi, 0, "snappy")
		clickPlay()
		pcall(function()
			guiBtnGrad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, L.accentHi),
				ColorSequenceKeypoint.new(0.5, L.accent),
				ColorSequenceKeypoint.new(1, L.accentDeep),
			})
		end)
	else
		spring(themePanel, "smooth", { Size = UDim2.new(0, 0, 0, PANEL_H) })
		task.delay(0.22, function()
			if not themePanelOpen then themePanel.Visible = false end
		end)
		strokeTo(guiBtnSt, L.hair, 0.20, "snappy")
		pcall(function()
			guiBtnGrad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, L.ctrlHi),
				ColorSequenceKeypoint.new(0.5, L.ctrl),
				ColorSequenceKeypoint.new(1, L.bg2),
			})
		end)
		clickPlay()
	end
end

guiBtn.MouseButton1Click:Connect(function()
	setThemePanelOpen(not themePanelOpen)
end)

-- ============================================================
-- INPUTS
-- ============================================================
customBox.FocusLost:Connect(function()
	local v, ok = parseDelay(customBox.Text, Engine.custom)
	Engine.custom = v
	customBox.Text = string.format("%g", Engine.custom)
	applyActive()
	if ok then saveSettings() end
end)
powerBox.FocusLost:Connect(function()
	local v, ok = parsePowerM(powerBox.Text, Engine.customPower)
	Engine.customPower = v
	powerBox.Text = string.format("%g", Engine.customPower / 1000000)
	applyActive()
	if ok then saveSettings() end
end)

miniBtn.MouseButton1Click:Connect(function() setEnabled(not Engine.running) end)
keyRow.MouseButton1Click:Connect(function()
	clickPlay()
	capturing = "activate"
	keyVal.Text = "PRESS KEY"
	keyVal.TextColor3 = L.accentHi
	strokeTo(keyRowSt, L.accentHi, 0, "snappy")
end)
miniExpand.MouseButton1Click:Connect(function()
	setConfigOpen(not configOpen)
end)

-- DRAG
do
	local dragging, dragStart, startPos = false, nil, nil
	local function beginDrag(input)
		if isLocked then return end
		dragging = true
		dragStart = input.Position
		startPos = root.Position
	end
	headerZone.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			beginDrag(i)
		end
	end)
	local themeDragStart, themeDragging = nil, false
	themeTitle.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			themeDragging = true
			themeDragStart = i.Position
		end
	end)

	UserInputService.InputChanged:Connect(function(i)
		if isLocked then dragging = false themeDragging = false return end
		if i.UserInputType ~= Enum.UserInputType.MouseMovement and i.UserInputType ~= Enum.UserInputType.Touch then return end
		if not dragging and not themeDragging then return end
		local refPos = dragging and dragStart or themeDragStart
		local d = i.Position - refPos
		local vs = viewportSize()
		local m = marginForViewport(vs)
		local s = guiScale > 0 and guiScale or 1
		local w = MINI_W * s
		local h = currentTotalHeight() * s

		local nx = startPos.X.Scale * vs.X + startPos.X.Offset + d.X
		local ny = startPos.Y.Scale * vs.Y + startPos.Y.Offset + d.Y

		local offX = nx - 0.5 * vs.X
		local offY = ny - 0.5 * vs.Y

		local maxX = math.max(0, (vs.X - w) * 0.5 - m)
		local maxY = math.max(0, (vs.Y - h) * 0.5 - m)

		cardOffset = Vector2.new(math.clamp(offX, -maxX, maxX), math.clamp(offY, -maxY, maxY))
		root.Position = UDim2.new(0.5, cardOffset.X, 0.5, cardOffset.Y)
	end)
	UserInputService.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			if dragging or themeDragging then
				dragging, themeDragging = false, false
				clampPosition()
				pcall(saveSettings)
			end
		end
	end)
end

do
	local lastVs = viewportSize()
	RunService.Heartbeat:Connect(function()
		local vs = viewportSize()
		if vs ~= lastVs then
			lastVs = vs
			clampPosition()
		end
	end)
end

RunService.Heartbeat:Connect(function()
	if not themePanel then return end
	local s = guiScale > 0 and guiScale or 1
	local offX = cardOffset.X + (MINI_W * s) * 0.5 + 14
	themePanel.Position = UDim2.new(0.5, offX, 0.5, cardOffset.Y)
end)

local function refreshKey()
	if capturing then
		keyVal.Text = "PRESS KEY"
		keyVal.TextColor3 = L.accentHi
		strokeTo(keyRowSt, L.accentHi, 0, "snappy")
	else
		keyVal.Text = keybinds.activate.Name
		keyVal.TextColor3 = L.text
		strokeTo(keyRowSt, L.fieldStroke, 0.10, "snappy")
	end
end
local function isKeyOrGamepad(i)
	return i.UserInputType == Enum.UserInputType.Keyboard
		or i.UserInputType == Enum.UserInputType.Gamepad1 or i.UserInputType == Enum.UserInputType.Gamepad2
		or i.UserInputType == Enum.UserInputType.Gamepad3 or i.UserInputType == Enum.UserInputType.Gamepad4
end
UserInputService.InputBegan:Connect(function(input, processed)
	if not isKeyOrGamepad(input) then return end
	if capturing then
		if input.KeyCode == Enum.KeyCode.Escape then
			capturing = nil
			refreshKey()
			return
		end
		if input.KeyCode ~= Enum.KeyCode.Unknown then
			keybinds.activate = input.KeyCode
			capturing = nil
			refreshKey()
			saveSettings()
		end
		return
	end
	if processed and input.UserInputType == Enum.UserInputType.Keyboard then return end
	if input.KeyCode == keybinds.activate then setEnabled(not Engine.running) end
end)

-- LOAD SETTINGS
local saved = loadSettings()
local startScale = nil
if saved then
	if type(saved.custom) == "number" and saved.custom > 0 then Engine.custom = math.clamp(saved.custom, DELAY_MIN, DELAY_MAX) end
	if type(saved.customPower) == "number" and saved.customPower > 0 then Engine.customPower = math.clamp(math.floor(saved.customPower), POWER_MIN, POWER_MAX) end
	if type(saved.carryDelay) == "number" and saved.carryDelay > 0 then Engine.carryDelay = math.clamp(saved.carryDelay, DELAY_MIN, DELAY_MAX) end
	if type(saved.carryPower) == "number" and saved.carryPower > 0 then Engine.carryPower = math.clamp(math.floor(saved.carryPower), POWER_MIN, POWER_MAX) end
	if type(saved.scale) == "number" then startScale = saved.scale end
	if type(saved.activate) == "string" then keybinds.activate = keyFromName(saved.activate, keybinds.activate) end
	if type(saved.streamer) == "boolean" then Engine.streamer = saved.streamer end
	if type(saved.locked) == "boolean" then isLocked = saved.locked end
	if type(saved.cardX) == "number" and type(saved.cardY) == "number" then
		cardOffset = Vector2.new(saved.cardX, saved.cardY)
	else
		cardOffset = Vector2.new(0, 0)
	end
end

if startScale == nil then
	startScale = (UserInputService.TouchEnabled and not UserInputService.MouseEnabled) and 1.0 or 0.85
end

powerBox.Text = string.format("%g", Engine.customPower / 1000000)
customBox.Text = string.format("%g", Engine.custom)
keyVal.Text = keybinds.activate.Name
streamerSwitch.set(Engine.streamer, false)
if Engine.streamer then
	streamOverlay.Visible = true
	streamOverlay.BackgroundTransparency = 0.04
else
	streamOverlay.Visible = false
end

setScale(startScale)
applyActive()
refreshKey()
paintToggles()
paintLock()
syncRootHeight(false)

-- Aplicar tema inicial y color
applyAccentColor(THEMES[1].accent, 0.5)

task.defer(function()
	RunService.Heartbeat:Wait()
	syncRootHeight(false)
end)