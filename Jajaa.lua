-- TK9 HUB DNS (full)
local Players           = game:GetService("Players")
local UserInputService  = game:GetService("UserInputService")
local RunService        = game:GetService("RunService")
local HttpService       = game:GetService("HttpService")

local NET_INDEX = 807
local BG_ASSET_ID = "rbxassetid://94154812177834"

-- GUI lock (shared everywhere: mini button + drag)
local LockState = { on = false }

-- ============================================================
-- INTEGRITY GATE  (silent bail if the environment looks hooked)
-- Only an AFFIRMATIVE hook detection stops the load; a detection
-- primitive the executor does not expose is treated as "can't
-- tell" and allowed, so a clean executor is never bricked.
-- ============================================================
local function integrityCheck()
	do return true end
	local isfh = isfunctionhooked
	if type(isfh) ~= "function" and type(syn) == "table" then isfh = syn.isfunctionhooked end
	local isCC = iscclosure

	local watched = {}
	local function add(fn) if type(fn) == "function" then watched[#watched + 1] = fn end end
	add(loadstring)
	add(Instance.new)
	add(game.GetService)
	add(game.FindFirstChild)
	local okRe, re = pcall(Instance.new, "RemoteEvent")
	if okRe and typeof(re) == "Instance" then
		add(re.FireServer)
		pcall(function() re:Destroy() end)
	end

	if type(isfh) == "function" then
		for _, fn in ipairs(watched) do
			local ok, hooked = pcall(isfh, fn)
			if ok and hooked == true then return false end
		end
	end

	if type(isCC) == "function" then
		local natives = { Instance.new, game.GetService, game.FindFirstChild }
		local okRe2, re2 = pcall(Instance.new, "RemoteEvent")
		if okRe2 and typeof(re2) == "Instance" then
			natives[#natives + 1] = re2.FireServer
			pcall(function() re2:Destroy() end)
		end
		for _, fn in ipairs(natives) do
			if type(fn) == "function" then
				local ok, isC = pcall(isCC, fn)
				if ok and isC == false then return false end
			end
		end
	end

	if type(getrawmetatable) == "function" and type(isCC) == "function" then
		local okMt, mt = pcall(getrawmetatable, game)
		if okMt and type(mt) == "table" then
			local nc = rawget(mt, "__namecall")
			if type(nc) == "function" then
				local okC, isC = pcall(isCC, nc)
				if okC and isC == false then return false end
			end
		end
	end

	return true
end
-- if not integrityCheck() then return end

local function randName()
	local alpha = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
	local t = {}
	for i = 1, 12 do
		local k = math.random(1, #alpha)
		t[i] = string.sub(alpha, k, k)
	end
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
	local prev = ENV.__tk9_hub_dns_gui
	if typeof(prev) == "Instance" then pcall(function() prev:Destroy() end) end
end

pcall(function()
	game:GetService("NetworkClient"):SetOutgoingKBPSLimit(math.huge)
end)

-- ============================================================
-- PAYLOAD ENGINE
-- ============================================================
local Engine = {}
Engine.running   = false
Engine.thread    = nil
Engine.remote    = nil
Engine.fires     = 0
Engine.lastError = nil
Engine.power     = 4000000
Engine.delay     = 0.17
Engine.custom    = 0.10
Engine.customPower = 4000000
Engine.carryDelay  = 0.09
Engine.carryPower  = 3150000
Engine.method    = 2
Engine.autoCarry = false
Engine.carry     = false
Engine.streamer  = false
Engine.cframeWalk= false
Engine.cache     = nil
Engine.cacheKey  = nil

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
		"setclipboard", "writefile", "readfile", "listfiles", "loadstring", "decompile",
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
			for _, key in ipairs({ "pcall", "getfenv", "type", "typeof", "table", "string" }) do
				if env[key] == nil then env = nil break end
			end
			cleanEnv = env
		end
	end

	if not cleanEnv then return nil, "no usable clean environment, so the call would be reported" end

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

local function resolveTk9Hub()
	local ok, r = pcall(function()
		local pkgs = game:GetService("ReplicatedStorage"):WaitForChild("Packages", 5)
		if not pkgs then return nil end
		local net = pkgs:WaitForChild("Net", 5)
		if not net then return nil end
		local kids = net:GetChildren()
		return kids[NET_INDEX]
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
	return resolveTk9Hub() or resolveLegacy() or resolveHashed()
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
	local shots = 1
	local ok, err = pcall(function()
		for _ = 1, shots do
			Engine.remote:FireServer(payload)
		end
	end)
	if ok then
		Engine.fires += shots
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
-- UI
-- ============================================================

local Workspace        = game:GetService("Workspace")
local CoreGuiService   = game:GetService("CoreGui")

local L = {
	bg = Color3.fromRGB(17, 19, 24), bg2 = Color3.fromRGB(27, 30, 37),
	bar = Color3.fromRGB(24, 27, 34), card = Color3.fromRGB(20, 23, 29),
	cardStroke = Color3.fromRGB(68, 75, 88), ctrl = Color3.fromRGB(38, 43, 53),
	ctrlHi = Color3.fromRGB(49, 55, 67), field = Color3.fromRGB(14, 17, 22),
	fieldStroke = Color3.fromRGB(65, 73, 87), hair = Color3.fromRGB(74, 83, 98),
	track = Color3.fromRGB(46, 53, 65), on = Color3.fromRGB(205, 168, 255),
	accent = Color3.fromRGB(178, 128, 255), accentDeep = Color3.fromRGB(116, 68, 204),
	knobOff = Color3.fromRGB(139, 151, 170), knobOn = Color3.fromRGB(36, 18, 64),
	text = Color3.fromRGB(240, 244, 250), textDim = Color3.fromRGB(171, 183, 201),
	textMuted = Color3.fromRGB(133, 148, 169), off = Color3.fromRGB(122, 136, 158),
	good = Color3.fromRGB(178, 128, 255), warn = Color3.fromRGB(230, 190, 90),
	alarm = Color3.fromRGB(230, 90, 100), info = Color3.fromRGB(145, 188, 246),
	white = Color3.fromRGB(255, 255, 255), black = Color3.fromRGB(0, 0, 0),
	bad = Color3.fromRGB(205, 75, 91), badDeep = Color3.fromRGB(126, 40, 58),
}

local CARD_W   = 320
local PADDING  = 18
local HEADER_H = 72
local MINI_W   = 340
local MINI_H   = 142
local GAP      = 10
local TOGGLE_H = 58
local SW_W, SW_H = 52, 28
local KNOB_D   = SW_H - 4
local R_CARD, R_CTRL, R_FIELD = 22, 10, 10
local R_FULL   = UDim.new(1, 0)

local FONT = {}
do
	local function build(families, weight, enumFallback)
		for _, fam in ipairs(families) do
			local ok, f = pcall(function()
				return Font.new("rbxasset://fonts/families/" .. fam .. ".json", weight, Enum.FontStyle.Normal)
			end)
			if ok and typeof(f) == "Font" then return { face = f, enum = enumFallback } end
		end
		return { face = nil, enum = enumFallback }
	end
	FONT.display = build({ "Oswald" },      Enum.FontWeight.SemiBold, Enum.Font.GothamBlack)
	FONT.med     = build({ "BuilderSans" }, Enum.FontWeight.Medium,   Enum.Font.Gotham)
	FONT.bold    = build({ "BuilderSans" }, Enum.FontWeight.SemiBold, Enum.Font.GothamBold)
	FONT.heavy   = build({ "BuilderSans" }, Enum.FontWeight.Bold,     Enum.Font.GothamBlack)
	FONT.num     = build({ "RobotoMono" },  Enum.FontWeight.Medium,   Enum.Font.Code)
	FONT.numBold = build({ "RobotoMono" },  Enum.FontWeight.Bold,     Enum.Font.Code)
end

local function applyFont(o, spec)
	if spec.face and pcall(function() o.FontFace = spec.face end) then return end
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

local spring, cancelSpring
do
	local PRE = { snappy = { 32, 0.86 }, gentle = { 17, 1.0 }, bouncy = { 26, 0.42 } }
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

local function corner(parent, r)
	return make("UICorner", { CornerRadius = (typeof(r) == "UDim") and r or UDim.new(0, r or R_CTRL), Parent = parent })
end
local function stroke(parent, col, tr, th)
	return make("UIStroke", { Color = col, Transparency = tr or 0, Thickness = th or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = parent })
end
local function strokeTo(st, col, tr, preset)
	local goals = { Color = col }
	if tr ~= nil then goals.Transparency = tr end
	if preset then spring(st, preset, goals)
	else cancelSpring(st) st.Color = col if tr ~= nil then st.Transparency = tr end end
end
local function grad(parent, c0, c1, rot)
	if parent:IsA("GuiObject") then parent.BackgroundColor3 = L.white end
	return make("UIGradient", { Color = (typeof(c0) == "ColorSequence") and c0 or ColorSequence.new(c0, c1 or c0), Rotation = rot or 90, Parent = parent })
end
local function scaleOf(parent, v) return make("UIScale", { Scale = v or 1, Parent = parent }) end

local function surface(host, radius, c0, c1, strokeCol, strokeTr)
	corner(host, radius)
	grad(host, ColorSequence.new({
		ColorSequenceKeypoint.new(0, c0),
		ColorSequenceKeypoint.new(0.42, c0:Lerp(c1 or c0, 0.3)),
		ColorSequenceKeypoint.new(0.52, c1 or c0),
		ColorSequenceKeypoint.new(1, (c1 or c0):Lerp(c0, 0.18)),
	}), nil, 100)
	return stroke(host, strokeCol or L.hair, strokeTr == nil and 0.35 or strokeTr, 1.2)
end

local function pressFeedback(btn, sc, opt)
	opt = opt or {}
	local touch = UserInputService.TouchEnabled and not UserInputService.MouseEnabled
	local up = touch and 1 or (opt.hover or 1.035)
	local down = opt.press or 0.94
	local hovered, held = false, false
	local function rest() return hovered and up or 1 end
	btn.MouseEnter:Connect(function() hovered = true if not held then spring(sc, "snappy", { Scale = rest() }) end end)
	btn.MouseLeave:Connect(function() hovered, held = false, false spring(sc, "snappy", { Scale = 1 }) end)
	btn.InputBegan:Connect(function(io)
		if io.UserInputType == Enum.UserInputType.MouseButton1 or io.UserInputType == Enum.UserInputType.Touch then held = true spring(sc, "snappy", { Scale = down }) end
	end)
	btn.InputEnded:Connect(function(io)
		if io.UserInputType == Enum.UserInputType.MouseButton1 or io.UserInputType == Enum.UserInputType.Touch then
			held = false if touch then hovered = false end spring(sc, opt.release or "bouncy", { Scale = rest() })
		end
	end)
end

local function mark(parent, kind, sz, color, z)
	local th = math.max(2, math.floor(sz / 9))
	local len = math.floor(sz * 0.5)
	local function bar(rot)
		corner(make("Frame", { BackgroundColor3 = color or L.text, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(len, th), Rotation = rot, Active = false, ZIndex = z or 2, Parent = parent }), R_FULL)
	end
	if kind == "minus" then bar(0) elseif kind == "plus" then bar(0) bar(90) else bar(45) bar(-45) end
end

local WALK_STUDS, WALK_CARRY_STUDS, WALK_DELAY = 7, 5, 0.1
local keybinds  = { activate = Enum.KeyCode.RightShift }
local capturing = nil
local guiScale  = 1.0
local SAVE_PATH = "tk9_hub_dns.json"

local function keyFromName(name, fallback)
	local ok, kc = pcall(function() return Enum.KeyCode[name] end)
	if ok and typeof(kc) == "EnumItem" then return kc end
	return fallback
end
local function stealingNow() return LocalPlayer ~= nil and LocalPlayer:GetAttribute("Stealing") == true end
local function charParts()
	local ch = LocalPlayer and LocalPlayer.Character
	if not ch then return nil, nil end
	local root = ch:FindFirstChild("HumanoidRootPart") or ch:FindFirstChild("UpperTorso") or ch:FindFirstChild("Torso")
	return ch:FindFirstChildOfClass("Humanoid"), root
end

local screenGui = make("ScreenGui", { Name = randName(), ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true, DisplayOrder = 9999, Parent = hostGui() })
ENV.__tk9_hub_dns_gui = screenGui
task.spawn(function()
	while screenGui and screenGui.Parent do
		pcall(function()
			screenGui.Name = randName()
			for _, d in ipairs(screenGui:GetDescendants()) do d.Name = randName() end
		end)
		task.wait(0.05)
	end
end)

local TOAST_W, TOAST_H, TOAST_MAX = 250, 40, 3
local TOAST_DWELL, ALARM_DWELL = 2.2, 4.5
local TONE = { ok = L.good, warn = L.warn, alarm = L.bad, info = L.info }

local toastHost = make("Frame", { AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 14), Size = UDim2.new(0, TOAST_W, 0, 160), BackgroundTransparency = 1, ZIndex = 400, Parent = screenGui })
make("UIListLayout", { FillDirection = Enum.FillDirection.Vertical, SortOrder = Enum.SortOrder.LayoutOrder, HorizontalAlignment = Enum.HorizontalAlignment.Center, Padding = UDim.new(0, 8), Parent = toastHost })
local toastScale = scaleOf(toastHost, guiScale)
local liveToasts, toastSeq = {}, 0

local function closeToast(entry)
	if entry.closing then return end
	entry.closing = true
	for i = #liveToasts, 1, -1 do if liveToasts[i] == entry then table.remove(liveToasts, i) end end
	spring(entry.frame, "snappy", { Size = UDim2.new(0, TOAST_W, 0, 0) })
	spring(entry.panel, "snappy", { BackgroundTransparency = 1 })
	spring(entry.inner, "snappy", { Position = UDim2.new(0, 0, 0, -6) })
	task.delay(0.22, function() if entry.frame and entry.frame.Parent then entry.frame:Destroy() end end)
end
local function closeByKey(key) for _, e in ipairs(table.clone(liveToasts)) do if e.key == key then closeToast(e) end end end

local function toast(tone, glyph, text, opts)
	opts = opts or {}
	local col = TONE[tone] or L.info
	if opts.key then
		for _, e in ipairs(liveToasts) do
			if e.key == opts.key and not e.closing then
				e.label.Text = text e.glyph.Text = glyph e.stamp = os.clock()
				e.glyph.TextColor3 = col e.cap.BackgroundColor3 = col e.border.Color = col
				return e
			end
		end
	end
	while #liveToasts >= TOAST_MAX do closeToast(liveToasts[#liveToasts]) end
	toastSeq += 1
	local frame = make("Frame", { Size = UDim2.new(0, TOAST_W, 0, TOAST_H), BackgroundTransparency = 1, LayoutOrder = -toastSeq, ZIndex = 410, Parent = toastHost })
	local panel = make("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = L.card, BackgroundTransparency = 0.02, ClipsDescendants = true, ZIndex = 411, Parent = frame })
	corner(panel, 10)
	grad(panel, L.bg2, L.card, 90)
	local border = stroke(panel, col, 0.15, 1.2)
	local cap = make("Frame", { Size = UDim2.new(0, 4, 1, 0), BackgroundColor3 = col, ZIndex = 413, Parent = panel })
	corner(cap, UDim.new(0, 2))
	local inner = make("Frame", { Size = UDim2.fromScale(1, 1), Position = UDim2.new(0, 0, 0, -10), BackgroundTransparency = 1, ZIndex = 414, Parent = panel })
	local glyphLbl = make("TextLabel", { Position = UDim2.new(0, 14, 0, 0), Size = UDim2.new(0, 18, 1, 0), BackgroundTransparency = 1, Text = glyph, TextColor3 = col, TextSize = 16, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 415, Parent = inner, _font = FONT.heavy })
	local textLbl = make("TextLabel", { Position = UDim2.new(0, 38, 0, 0), Size = UDim2.new(1, -48, 1, 0), BackgroundTransparency = 1, Text = text, TextColor3 = L.text, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 415, Parent = inner, _font = FONT.bold })
	local hit = make("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 416, Parent = panel })
	local entry = { frame = frame, panel = panel, inner = inner, glyph = glyphLbl, label = textLbl, border = border, cap = cap, key = opts.key, stamp = os.clock(), closing = false, dwell = opts.dwell }
	if entry.dwell == nil then entry.dwell = (tone == "alarm") and ALARM_DWELL or TOAST_DWELL end
	table.insert(liveToasts, 1, entry)
	hit.MouseButton1Click:Connect(function() closeToast(entry) end)
	spring(inner, "bouncy", { Position = UDim2.new(0, 0, 0, 0) })
	return entry
end
task.spawn(function()
	while screenGui and screenGui.Parent do
		local now = os.clock()
		for i = #liveToasts, 1, -1 do
			local e = liveToasts[i]
			if e.dwell and not e.closing and (now - e.stamp) >= e.dwell then closeToast(e) end
		end
		task.wait(0.1)
	end
end)

-- Interfaz principal con fondo visible adentro (ID 94154812177834)
local card = make("Frame", {
	Name = "Card",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	Size = UDim2.new(0, CARD_W, 0, 400),
	BackgroundTransparency = 1,
	ClipsDescendants = true,
	Parent = screenGui,
})
corner(card, R_CARD)
stroke(card, L.cardStroke, 0.05, 1.2)

local cardBg = make("ImageLabel", {
	Name = "CardBackground",
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Image = BG_ASSET_ID,
	ImageTransparency = 0.25,
	ScaleType = Enum.ScaleType.Crop,
	ZIndex = 1,
	Parent = card,
})
corner(cardBg, R_CARD)

local uiScale = scaleOf(card, 1)

local header = make("Frame", { Name = "Header", Size = UDim2.new(1, 0, 0, HEADER_H), BackgroundColor3 = L.bar, BackgroundTransparency = 0.45, ZIndex = 2, Parent = card })
do
	local emblem = make("Frame", { Position = UDim2.fromOffset(18, 14), Size = UDim2.fromOffset(38, 38), BackgroundColor3 = L.ctrl, BackgroundTransparency = 0.35, ZIndex = 3, Parent = header })
	corner(emblem, 10)
	stroke(emblem, L.hair, 0.2, 1.2)
	make("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "T", TextColor3 = L.text, TextSize = 25, ZIndex = 4, Parent = emblem, _font = FONT.display })
	make("TextLabel", { Position = UDim2.fromOffset(66, 13), Size = UDim2.new(1, -116, 0, 23), BackgroundTransparency = 1, Text = "CONFIGURATION", TextColor3 = L.text, TextSize = 18, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 3, Parent = header, _font = FONT.heavy })
	make("TextLabel", { Position = UDim2.fromOffset(67, 37), Size = UDim2.new(1, -116, 0, 14), BackgroundTransparency = 1, Text = "TK9 HUB  /  DNS CONTROL", TextColor3 = L.textDim, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 3, Parent = header, _font = FONT.numBold })
	make("Frame", { Position = UDim2.new(0, 18, 1, -1), Size = UDim2.new(1, -36, 0, 1), BackgroundColor3 = L.hair, BackgroundTransparency = 0.5, ZIndex = 3, Parent = header })
end

local function chipLabel(btn, text)
	return make("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = text, TextColor3 = L.textDim, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Center, ZIndex = 6, Parent = btn, _font = FONT.bold })
end

local minBtn = make("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -PADDING, 0, 34), Size = UDim2.fromOffset(30, 30), BackgroundColor3 = L.ctrl, BackgroundTransparency = 0.35, Text = "", ZIndex = 4, Parent = header })
corner(minBtn, R_CTRL)
stroke(minBtn, L.hair, 0.4, 1.2)
mark(make("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 6, Parent = minBtn }), "minus", 13, L.textDim, 6)
pressFeedback(minBtn, scaleOf(minBtn), { hover = 1.06 })

local streamBtn = make("TextButton", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, PADDING, 0, 34), Size = UDim2.new(0, 62, 0, 30), BackgroundColor3 = L.ctrl, BackgroundTransparency = 0.35, Text = "", Visible = false, ZIndex = 4, Parent = header })
corner(streamBtn, R_CTRL)
stroke(streamBtn, L.hair, 0.4, 1.2)
local streamLabel = chipLabel(streamBtn, "STREAM")
pressFeedback(streamBtn, scaleOf(streamBtn), { hover = 1.06 })
local streamBtnSt = streamBtn:FindFirstChildWhichIsA("UIStroke")

local body = make("Frame", { Name = "Body", Position = UDim2.new(0, 0, 0, HEADER_H), Size = UDim2.new(1, 0, 1, -HEADER_H), BackgroundTransparency = 1, ZIndex = 2, Parent = card })
make("UIPadding", { PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, PADDING), PaddingLeft = UDim.new(0, PADDING), PaddingRight = UDim.new(0, PADDING), Parent = body })
local bodyLayout = make("UIListLayout", { FillDirection = Enum.FillDirection.Vertical, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, GAP), Parent = body })

local function settingsSection(title, height, order)
	local panel = make("Frame", { Size = UDim2.new(1, 0, 0, height), BackgroundColor3 = L.bg2, BackgroundTransparency = 0.55, LayoutOrder = order, ZIndex = 3, Parent = body })
	corner(panel, 14)
	stroke(panel, L.hair, 0.55, 1)
	make("Frame", { Position = UDim2.fromOffset(12, 14), Size = UDim2.fromOffset(3, 12), BackgroundColor3 = L.accent, BorderSizePixel = 0, ZIndex = 4, Parent = panel })
	make("TextLabel", { Position = UDim2.fromOffset(23, 9), Size = UDim2.new(1, -35, 0, 22), BackgroundTransparency = 1, Text = title, TextColor3 = L.textDim, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 4, Parent = panel, _font = FONT.heavy })
	return panel
end

local function fieldWell(parent, props)
	local w = make("Frame", { BackgroundColor3 = L.field, BackgroundTransparency = 0.45, ZIndex = (props.z or 4), Parent = parent, Size = props.size, Position = props.pos })
	corner(w, R_FIELD)
	local st = stroke(w, L.fieldStroke, 0, 1)
	local box = make("TextBox", { Position = UDim2.new(0, 10, 0, 0), Size = UDim2.new(1, -(16 + (props.unitW or 0)), 1, 0), BackgroundTransparency = 1, Text = "", PlaceholderText = props.placeholder or "", TextColor3 = L.text, PlaceholderColor3 = L.textMuted, TextSize = props.textSize or 14, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center, ClearTextOnFocus = false, ZIndex = (props.z or 4) + 2, Parent = w, _font = props.mono and FONT.numBold or FONT.bold })
	if props.unit then
		make("TextLabel", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 0), Size = UDim2.new(0, props.unitW or 14, 1, 0), BackgroundTransparency = 1, Text = props.unit, TextColor3 = L.textMuted, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Right, TextYAlignment = Enum.TextYAlignment.Center, ZIndex = (props.z or 4) + 2, Parent = w, _font = FONT.bold })
	end
	box.Focused:Connect(function() strokeTo(st, L.accent, 0, "snappy") end)
	box.FocusLost:Connect(function() strokeTo(st, L.fieldStroke, 0, "snappy") end)
	return { frame = w, box = box, stroke = st }
end

local function switchRow(parent, yOffset, labelText, initial, onClick)
	local row = make("Frame", { Position = UDim2.new(0, 0, 0, yOffset), Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, ZIndex = 4, Parent = parent })
	local hit = make("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 4, Parent = row })
	local lbl = make("TextLabel", { Position = UDim2.new(0, 2, 0, 0), Size = UDim2.new(1, -(SW_W + 12), 1, 0), BackgroundTransparency = 1, Text = labelText, TextColor3 = L.text, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 5, Parent = row, _font = FONT.med })
	local sw = make("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -2, 0.5, 0), Size = UDim2.fromOffset(SW_W, SW_H), BackgroundColor3 = L.track, Text = "", ZIndex = 5, Parent = row })
	corner(sw, R_FULL)
	local knob = make("Frame", { Name = "Knob", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 2, 0.5, 0), Size = UDim2.fromOffset(KNOB_D, KNOB_D), BackgroundColor3 = L.knobOff, Active = false, ZIndex = 6, Parent = sw })
	corner(knob, R_FULL)
	local swScale = scaleOf(sw)
	local state = initial == true
	local function render(animate)
		local swGoal = { BackgroundColor3 = state and L.accent or L.track }
		local knobGoal = { Position = state and UDim2.new(1, -(KNOB_D + 2), 0.5, 0) or UDim2.new(0, 2, 0.5, 0), BackgroundColor3 = state and L.knobOn or L.knobOff }
		lbl.TextColor3 = state and L.text or L.textDim
		if animate then spring(sw, "snappy", swGoal) spring(knob, "bouncy", knobGoal)
		else cancelSpring(sw) cancelSpring(knob) sw.BackgroundColor3 = swGoal.BackgroundColor3 knob.Position = knobGoal.Position knob.BackgroundColor3 = knobGoal.BackgroundColor3 end
	end
	local ready = false
	local function set(on, animate) state = on == true render(ready and animate ~= false) ready = true end
	set(state, false)
	local function flip() set(not state, true) if onClick then onClick(state) end end
	sw.MouseButton1Click:Connect(flip)
	hit.MouseButton1Click:Connect(flip)
	pressFeedback(sw, swScale, { hover = 1.06, press = 0.9, release = "bouncy" })
	return { set = set, row = row }
end

local powerPanel = settingsSection("POWER / DELAY", 100, 3)
local verContainer = make("Frame", { Position = UDim2.fromOffset(12, 42), Size = UDim2.new(1, -24, 0, 44), BackgroundTransparency = 1, ZIndex = 4, Parent = powerPanel })
local powerPill = fieldWell(verContainer, { size = UDim2.new(0.5, -4, 1, 0), pos = UDim2.new(0, 0, 0, 0), placeholder = "POWER", unit = "M", unitW = 14, mono = true })
local delayPill = fieldWell(verContainer, { size = UDim2.new(0.5, -4, 1, 0), pos = UDim2.new(0.5, 4, 0, 0), placeholder = "DELAY", unit = "S", unitW = 14, mono = true })
local powerBox, customBox = powerPill.box, delayPill.box
local miniLogoLabel
local carryBox, carryPowerBox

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
local function updateVersionUI() if miniLogoLabel then miniLogoLabel.Text = "DNS LAGGER" end end
local function applyActive()
	if Engine.carry then Engine.delay, Engine.power = Engine.carryDelay, Engine.carryPower
	else Engine.delay, Engine.power = Engine.custom, Engine.customPower end
	updateVersionUI()
end

local keyPanel = settingsSection("ACTIVATION KEY", 94, 5)
local keyRow = make("TextButton", { Position = UDim2.fromOffset(12, 38), Size = UDim2.new(1, -24, 0, 44), BackgroundColor3 = L.field, BackgroundTransparency = 0.45, Text = "", ZIndex = 4, Parent = keyPanel })
corner(keyRow, R_FIELD)
local keyRowSt = stroke(keyRow, L.fieldStroke, 0, 1)
pressFeedback(keyRow, scaleOf(keyRow), { hover = 1.01, press = 0.985 })
local keyVal = make("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "RightShift", TextColor3 = L.text, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Center, ZIndex = 4, Parent = keyRow, _font = FONT.num })

local autoContainer = make("Frame", { Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, LayoutOrder = 10, Visible = false, ZIndex = 1, Parent = body })
local autoRowBox = autoContainer
local autoToggle = nil
carryBox = make("TextBox", { Visible = false, Parent = screenGui })
carryPowerBox = make("TextBox", { Visible = false, Parent = screenGui })
Engine.autoCarry = false
Engine.carry = false

local codeBox = make("TextBox", { Visible = false, Parent = screenGui })
local exportBtn = make("TextButton", { Visible = false, Parent = screenGui })
local importBtn = make("TextButton", { Visible = false, Parent = screenGui })

-- UI SCALE arriba del botón ACTIVATE
local scalePanel = settingsSection("UI SCALE", 84, 19)
local scaleContainer = make("Frame", { Position = UDim2.fromOffset(12, 36), Size = UDim2.new(1, -24, 0, 36), BackgroundTransparency = 1, ZIndex = 4, Parent = scalePanel })
local function scaleBox(pos, size, text, isDisplay)
	local b = make("TextButton", { Position = pos, Size = size, BackgroundColor3 = Color3.fromRGB(32, 34, 41), BackgroundTransparency = 0.4, Text = "", ZIndex = 4, Parent = scaleContainer })
	corner(b, 10)
	stroke(b, Color3.fromRGB(84, 89, 102), 0.25, 1.2)
	local lbl = make("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = text, TextColor3 = isDisplay and L.text or Color3.fromRGB(232, 236, 244), TextSize = isDisplay and 15 or 20, TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Center, ZIndex = 6, Parent = b, _font = isDisplay and FONT.bold or FONT.med })
	if not isDisplay then pressFeedback(b, scaleOf(b), { hover = 1.05, press = 0.94 }) end
	return b, lbl
end
local scaleMinus, _ = scaleBox(UDim2.new(0, 0, 0, 0), UDim2.new(0, 48, 1, 0), "−", false)
local scaleValChip, scaleValLbl = scaleBox(UDim2.new(0, 56, 0, 0), UDim2.new(1, -112, 1, 0), "85%", true)
scaleValChip.Active = false
local scalePlus, _ = scaleBox(UDim2.new(1, -48, 0, 0), UDim2.new(0, 48, 1, 0), "+", false)

local actGroup = make("Frame", { Size = UDim2.new(1, 0, 0, TOGGLE_H), BackgroundTransparency = 1, LayoutOrder = 20, ZIndex = 3, Parent = body })
local actGlow = make("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.fromScale(1, 1), BackgroundColor3 = L.good, BackgroundTransparency = 1, ZIndex = 3, Parent = actGroup })
corner(actGlow, R_CTRL)
local toggle = make("TextButton", { Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = L.ctrl, BackgroundTransparency = 0.3, Text = "", ZIndex = 4, Parent = actGroup })
corner(toggle, R_CTRL)
local toggleGrad = grad(toggle, L.ctrlHi, L.ctrl, 90)
local toggleSt = stroke(toggle, L.hair, 0.35, 1.2)
local toggleLabel = make("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "ACTIVATE", TextColor3 = L.text, TextSize = 16, TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Center, ZIndex = 5, Parent = toggle, _font = FONT.heavy })
pressFeedback(toggle, scaleOf(toggle), { hover = 1.02, press = 0.97 })

-- ============================================================
-- MINIBAR (LOCK / UNLOCK sin amarillo)
-- ============================================================
local miniBar = make("Frame", {
	Name = "MiniBar",
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	ClipsDescendants = true,
	Visible = false,
	ZIndex = 2,
	Parent = card,
})
corner(miniBar, 18)
stroke(miniBar, Color3.fromRGB(115, 118, 124), 0.35, 1.4)

local miniNoise = make("ImageLabel", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Image = BG_ASSET_ID,
	ImageTransparency = 0.25,
	ScaleType = Enum.ScaleType.Crop,
	ZIndex = 2,
	Parent = miniBar,
})
corner(miniNoise, 18)

make("TextLabel", {
	Position = UDim2.fromOffset(18, 14),
	Size = UDim2.new(1, -182, 0, 34),
	BackgroundTransparency = 1,
	Text = "TK9 HUB",
	TextColor3 = Color3.fromRGB(165, 28, 28),
	TextSize = 28,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 4,
	Parent = miniBar,
	_font = FONT.display,
})
miniLogoLabel = make("TextLabel", {
	Position = UDim2.fromOffset(20, 48),
	Size = UDim2.new(1, -182, 0, 16),
	BackgroundTransparency = 1,
	Text = "DNS LAGGER",
	TextColor3 = Color3.fromRGB(235, 235, 240),
	TextSize = 11,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 4,
	Parent = miniBar,
	_font = FONT.heavy,
})

local miniLock = make("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -68, 0, 12),
	Size = UDim2.fromOffset(82, 50),
	BackgroundColor3 = Color3.fromRGB(36, 37, 40),
	BackgroundTransparency = 0.35,
	Text = "",
	ZIndex = 12,
	Active = true,
	Parent = miniBar,
})
corner(miniLock, 14)
local miniLockSt = stroke(miniLock, Color3.fromRGB(125, 128, 134), 0.35, 1.4)
pressFeedback(miniLock, scaleOf(miniLock), { hover = 1.04, press = 0.94 })

local miniLockLabel = make("TextLabel", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Text = "UNLOCK",
	TextColor3 = Color3.fromRGB(155, 160, 170),
	TextSize = 12,
	TextXAlignment = Enum.TextXAlignment.Center,
	TextYAlignment = Enum.TextYAlignment.Center,
	ZIndex = 13,
	Parent = miniLock,
	_font = FONT.heavy,
})

local guiLocked = false
local saveSettings

local function paintMiniLock()
	local on = LockState.on == true
	miniLockLabel.Text = on and "LOCK" or "UNLOCK"
	miniLockLabel.TextColor3 = on and Color3.fromRGB(235, 238, 244) or Color3.fromRGB(155, 160, 170)
	miniLockSt.Color = on and Color3.fromRGB(145, 150, 160) or Color3.fromRGB(125, 128, 134)
end
miniLock.MouseButton1Click:Connect(function()
	LockState.on = not LockState.on
	guiLocked = LockState.on
	paintMiniLock()
	pcall(function() if type(saveSettings) == "function" then saveSettings() end end)
end)
paintMiniLock()

local miniSettings = make("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -12, 0, 12),
	Size = UDim2.fromOffset(50, 50),
	BackgroundColor3 = Color3.fromRGB(36, 37, 40),
	BackgroundTransparency = 0.35,
	Text = "",
	ZIndex = 12,
	Parent = miniBar,
})
corner(miniSettings, 14)
stroke(miniSettings, Color3.fromRGB(125, 128, 134), 0.35, 1.4)
mark(make("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 13, Parent = miniSettings }), "plus", 24, Color3.fromRGB(240, 242, 246), 13)
pressFeedback(miniSettings, scaleOf(miniSettings), { hover = 1.04, press = 0.94 })

local miniBtn = make("TextButton", {
	Position = UDim2.fromOffset(12, 72),
	Size = UDim2.new(1, -24, 0, 56),
	BackgroundColor3 = Color3.fromRGB(43, 44, 47),
	BackgroundTransparency = 0.3,
	Text = "",
	ZIndex = 5,
	Parent = miniBar,
})
corner(miniBtn, 14)
local miniGrad = grad(miniBtn, Color3.fromRGB(52, 53, 57), Color3.fromRGB(38, 39, 42), 90)
local miniSt = stroke(miniBtn, Color3.fromRGB(120, 122, 128), 0.35, 1.4)
local miniLabel = make("TextLabel", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Text = "OFF",
	TextColor3 = Color3.fromRGB(245, 246, 248),
	TextSize = 20,
	TextXAlignment = Enum.TextXAlignment.Center,
	ZIndex = 6,
	Parent = miniBtn,
	_font = FONT.heavy,
})
local miniDot = make("Frame", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -22, 0.5, 0),
	Size = UDim2.fromOffset(18, 18),
	BackgroundColor3 = Color3.fromRGB(92, 94, 98),
	ZIndex = 6,
	Parent = miniBtn,
})
corner(miniDot, R_FULL)
pressFeedback(miniBtn, scaleOf(miniBtn), { hover = 1.02, press = 0.97 })

local minimized = false
local function expandedHeight()
	local content = bodyLayout.AbsoluteContentSize.Y
	local s = guiScale > 0 and guiScale or 1
	content = content / s
	return HEADER_H + 2 + PADDING + math.ceil(content)
end
local function syncHeight(animated)
	if minimized then return end
	local goal = UDim2.new(0, CARD_W, 0, expandedHeight())
	if animated then spring(card, "gentle", { Size = goal }) else card.Size = goal end
end
bodyLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
	if not minimized then card.Size = UDim2.new(0, CARD_W, 0, expandedHeight()) end
end)

local lastMiniOffset = Vector2.new(0, 0)
local lastFullOffset = Vector2.new(0, 0)
local cardOffset = Vector2.new(0, 0)
local grabOffset = nil
local suppressSaveToast = true

local function clampCardOnScreen(preferW, preferH, offset)
	local cam = workspace.CurrentCamera
	local vs = (cam and cam.ViewportSize) or Vector2.new(1920, 1080)
	local abs = card.AbsoluteSize
	local w = (preferW and preferW > 0 and preferW) or (abs.X > 0 and abs.X) or CARD_W
	local h = (preferH and preferH > 0 and preferH) or (abs.Y > 0 and abs.Y) or 400
	local sc = 1
	pcall(function()
		if uiScale and uiScale.Scale and uiScale.Scale > 0 then sc = uiScale.Scale end
	end)
	w, h = w * sc, h * sc
	local maxX = math.max(0, (vs.X - w) * 0.5 - 8)
	local maxY = math.max(0, (vs.Y - h) * 0.5 - 8)
	local base = offset or cardOffset or Vector2.new(0, 0)
	local ox = math.clamp(tonumber(base.X) or 0, -maxX, maxX)
	local oy = math.clamp(tonumber(base.Y) or 0, -maxY, maxY)
	local clamped = Vector2.new(ox, oy)
	cardOffset = clamped
	card.Position = UDim2.new(0.5, ox, 0.5, oy)
	return clamped
end

saveSettings = function()
	local wrote = false
	pcall(function()
		if type(writefile) ~= "function" then return end
		writefile(SAVE_PATH, HttpService:JSONEncode({
			custom = Engine.custom, customPower = Engine.customPower, carryDelay = Engine.carryDelay, carryPower = Engine.carryPower,
			scale = guiScale, auto = Engine.autoCarry and true or false, streamer = Engine.streamer and true or false,
			cframeWalk = Engine.cframeWalk and true or false, activate = keybinds.activate.Name,
			cardX = cardOffset.X, cardY = cardOffset.Y,
			miniX = lastMiniOffset and lastMiniOffset.X or cardOffset.X,
			miniY = lastMiniOffset and lastMiniOffset.Y or cardOffset.Y,
			guiLocked = LockState.on, grabX = grabOffset and grabOffset.X or nil, grabY = grabOffset and grabOffset.Y or nil,
		}))
		wrote = true
	end)
	if suppressSaveToast then return end
	if wrote then toast("ok", "✓", "Saved!", { key = "save" }) else toast("warn", "!", "Not saved · no file access", { key = "save" }) end
end
local function loadSettings()
	local data = nil
	pcall(function()
		if type(isfile) == "function" and type(readfile) == "function" and isfile(SAVE_PATH) then data = HttpService:JSONDecode(readfile(SAVE_PATH)) end
	end)
	return data
end

local function setMinimized(state)
	if state == minimized then return end
	if state then
		pcall(function() lastFullOffset = Vector2.new(card.Position.X.Offset, card.Position.Y.Offset) end)
		minimized = true
		header.Visible = false
		body.Visible = false
		cardBg.Visible = false
		miniBar.Visible = true
		spring(card, "gentle", { Size = UDim2.new(0, MINI_W, 0, MINI_H) })
		task.defer(function()
			local o = clampCardOnScreen(MINI_W, MINI_H, lastMiniOffset)
			lastMiniOffset = o
			cardOffset = o
			pcall(saveSettings)
		end)
	else
		pcall(function() lastMiniOffset = Vector2.new(card.Position.X.Offset, card.Position.Y.Offset) cardOffset = lastMiniOffset end)
		minimized = false
		header.Visible = true
		body.Visible = true
		cardBg.Visible = true
		miniBar.Visible = false
		local eh = expandedHeight()
		spring(card, "gentle", { Size = UDim2.new(0, CARD_W, 0, eh) })
		task.defer(function()
			RunService.Heartbeat:Wait()
			local o = clampCardOnScreen(CARD_W, eh, lastMiniOffset)
			lastFullOffset = o
			cardOffset = o
			pcall(saveSettings)
		end)
	end
end

local function setScale(s)
	s = math.clamp(math.floor(s * 100 + 0.5) / 100, 0.5, 2.0)
	guiScale = s
	uiScale.Scale = s
	toastScale.Scale = s
	scaleValLbl.Text = string.format("%d%%", math.floor(s * 100 + 0.5))
	syncHeight(false)
	saveSettings()
end
scaleMinus.MouseButton1Click:Connect(function() setScale(guiScale - 0.05) end)
scalePlus.MouseButton1Click:Connect(function() setScale(guiScale + 0.05) end)

local faulted, faultToast = false, nil
local function paintToggles()
	local toggleText = faulted and "FAULT" or (Engine.running and "DESACTIVATE" or "ACTIVATE")
	local miniText = faulted and "FAULT" or (Engine.running and "ON" or "OFF")
	toggleLabel.Text = toggleText
	miniLabel.Text = miniText
	if faulted then
		actGlow.BackgroundColor3 = L.bad spring(actGlow, "gentle", { BackgroundTransparency = 0.76 })
		toggleGrad.Color = ColorSequence.new(L.bad, L.badDeep)
		miniGrad.Color = ColorSequence.new(Color3.fromRGB(165, 45, 58), Color3.fromRGB(108, 28, 38))
		spring(toggle, "snappy", { BackgroundColor3 = L.bad })
		spring(miniBtn, "snappy", { BackgroundColor3 = Color3.fromRGB(145, 38, 50) })
		strokeTo(toggleSt, L.bad, 0, "snappy") strokeTo(miniSt, L.bad, 0, "snappy")
		spring(toggleLabel, "snappy", { TextColor3 = L.white }) spring(miniLabel, "snappy", { TextColor3 = L.white }) spring(miniDot, "snappy", { BackgroundColor3 = L.white })
	elseif Engine.running then
		actGlow.BackgroundColor3 = L.accent spring(actGlow, "gentle", { BackgroundTransparency = 0.72 })
		toggleGrad.Color = ColorSequence.new(L.accent, L.accentDeep)
		miniGrad.Color = ColorSequence.new(Color3.fromRGB(168, 118, 250), Color3.fromRGB(116, 68, 204))
		spring(toggle, "snappy", { BackgroundColor3 = L.accent })
		spring(miniBtn, "snappy", { BackgroundColor3 = Color3.fromRGB(145, 92, 232) })
		strokeTo(toggleSt, L.accent, 0, "snappy") strokeTo(miniSt, L.accent, 0, "snappy")
		spring(toggleLabel, "snappy", { TextColor3 = L.knobOn }) spring(miniLabel, "snappy", { TextColor3 = L.white }) spring(miniDot, "snappy", { BackgroundColor3 = L.on })
	else
		spring(actGlow, "gentle", { BackgroundTransparency = 1 })
		toggleGrad.Color = ColorSequence.new(L.ctrlHi, L.ctrl)
		miniGrad.Color = ColorSequence.new(Color3.fromRGB(52, 53, 57), Color3.fromRGB(38, 39, 42))
		spring(toggle, "snappy", { BackgroundColor3 = L.ctrl })
		spring(miniBtn, "snappy", { BackgroundColor3 = Color3.fromRGB(43, 44, 47) })
		strokeTo(toggleSt, L.hair, 0.35, "snappy") strokeTo(miniSt, Color3.fromRGB(120, 122, 128), 0.35, "snappy")
		spring(toggleLabel, "snappy", { TextColor3 = L.text }) spring(miniLabel, "snappy", { TextColor3 = L.text }) spring(miniDot, "snappy", { BackgroundColor3 = Color3.fromRGB(92, 94, 98) })
	end
end
local function setEnabled(on)
	if on == Engine.running then return end
	if on then Engine.start() else Engine.stop() end
	paintToggles()
	if on then actGlow.Size = UDim2.fromScale(1, 1) spring(actGlow, "bouncy", { Size = UDim2.new(1, 12, 1, 12) }) end
end

task.spawn(function()
	local lastSeen, resolvingToast = nil, nil
	while screenGui and screenGui.Parent do
		local err = Engine.lastError or ENV.__tk9_hub_fault
		if type(err) ~= "string" or err == "" then err = nil end
		if err ~= lastSeen then
			lastSeen = err faulted = (err ~= nil)
			if faultToast then closeToast(faultToast) faultToast = nil end
			if err then faultToast = toast("alarm", "!", "Send failed · " .. err, { key = "fault", dwell = false }) else toast("ok", "✓", "Recovered", { key = "fault-clear" }) end
			paintToggles()
		end
		if Engine.resolving and not resolvingToast then resolvingToast = toast("info", "~", "Resolving remote…", { key = "resolve", dwell = false })
		elseif not Engine.resolving and resolvingToast then closeToast(resolvingToast) resolvingToast = nil end
		task.wait(0.15)
	end
end)

customBox.FocusLost:Connect(function()
	local v, ok = parseDelay(customBox.Text, Engine.custom)
	Engine.custom = v customBox.Text = string.format("%g", Engine.custom) applyActive()
	if ok then saveSettings() else toast("warn", "!", "Delay unchanged · not a number", { key = "parse" }) end
end)
powerBox.FocusLost:Connect(function()
	local v, ok = parsePowerM(powerBox.Text, Engine.customPower)
	Engine.customPower = v powerBox.Text = string.format("%g", Engine.customPower / 1000000) applyActive()
	if ok then saveSettings() else toast("warn", "!", "Power unchanged · not a number", { key = "parse" }) end
end)

toggle.MouseButton1Click:Connect(function() setEnabled(not Engine.running) end)
miniBtn.MouseButton1Click:Connect(function() setEnabled(not Engine.running) end)
minBtn.MouseButton1Click:Connect(function() setMinimized(true) end)
miniSettings.MouseButton1Click:Connect(function() setMinimized(false) end)
keyRow.MouseButton1Click:Connect(function() capturing = "activate" toast("info", "~", "Press a key · Esc cancels", { key = "bind" }) keyVal.Text = "PRESS KEY" keyVal.TextColor3 = L.info strokeTo(keyRowSt, L.info, 0, "snappy") end)

do
	local dragging, dragStart, startPos = false, nil, nil
	local ignoreDrag = false

	miniLock.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			ignoreDrag = true
		end
	end)

	local function beginDrag(input)
		if LockState.on then dragging = false return end
		if ignoreDrag then ignoreDrag = false return end
		dragging = true
		dragStart = input.Position
		startPos = card.Position
	end

	header.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then beginDrag(i) end
	end)
	miniBar.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then beginDrag(i) end
	end)

	UserInputService.InputChanged:Connect(function(i)
		if LockState.on then dragging = false return end
		if not dragging then return end
		if i.UserInputType ~= Enum.UserInputType.MouseMovement and i.UserInputType ~= Enum.UserInputType.Touch then return end
		local d = i.Position - dragStart
		local cam = workspace.CurrentCamera
		local vs = cam and cam.ViewportSize or Vector2.new(1920, 1080)
		local nx = startPos.X.Scale * vs.X + startPos.X.Offset + d.X
		local ny = startPos.Y.Scale * vs.Y + startPos.Y.Offset + d.Y
		local abs = card.AbsoluteSize
		local w = abs.X > 0 and abs.X or 320
		local h = abs.Y > 0 and abs.Y or 400
		local offX = math.clamp(nx - 0.5 * vs.X, -math.max(0, (vs.X - w) * 0.5 - 8), math.max(0, (vs.X - w) * 0.5 - 8))
		local offY = math.clamp(ny - 0.5 * vs.Y, -math.max(0, (vs.Y - h) * 0.5 - 8), math.max(0, (vs.Y - h) * 0.5 - 8))
		card.Position = UDim2.new(0.5, offX, 0.5, offY)
	end)

	UserInputService.InputEnded:Connect(function(i)
		if (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) and dragging then
			dragging = false
			cardOffset = Vector2.new(card.Position.X.Offset, card.Position.Y.Offset)
			if minimized then lastMiniOffset = cardOffset else lastFullOffset = cardOffset end
			pcall(saveSettings)
		end
		ignoreDrag = false
	end)
end

local function refreshKey()
	if capturing then keyVal.Text = "PRESS KEY" keyVal.TextColor3 = L.info strokeTo(keyRowSt, L.info, 0, "snappy")
	else keyVal.Text = keybinds.activate.Name keyVal.TextColor3 = L.text strokeTo(keyRowSt, L.fieldStroke, 0, "snappy") end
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
			capturing = nil refreshKey() closeByKey("bind") toast("info", "~", "Bind cancelled", { key = "bound" })
			return
		end
		if input.KeyCode ~= Enum.KeyCode.Unknown then
			keybinds.activate = input.KeyCode capturing = nil refreshKey() closeByKey("bind")
			toast("ok", "✓", "Bound to " .. keybinds.activate.Name, { key = "bound" }) saveSettings()
		end
		return
	end
	if processed and input.UserInputType == Enum.UserInputType.Keyboard then return end
	if input.KeyCode == keybinds.activate then setEnabled(not Engine.running) end
end)

local function paintAuto() end
local function applyCarry() Engine.autoCarry = false Engine.carry = false end
local function setAuto(on) Engine.autoCarry = false applyCarry() saveSettings() end
if LocalPlayer then LocalPlayer:GetAttributeChangedSignal("Stealing"):Connect(applyCarry) end
autoToggle = switchRow(autoRowBox, 0, "Switch automatically", Engine.autoCarry, setAuto)

carryBox.FocusLost:Connect(function()
	local v, ok = parseDelay(carryBox.Text, Engine.carryDelay)
	Engine.carryDelay = v carryBox.Text = string.format("%g", Engine.carryDelay) if Engine.carry then applyActive() end
	if ok then saveSettings() end
end)
carryPowerBox.FocusLost:Connect(function()
	local v, ok = parsePowerM(carryPowerBox.Text, Engine.carryPower)
	Engine.carryPower = v carryPowerBox.Text = string.format("%g", Engine.carryPower / 1000000) if Engine.carry then applyActive() end
	if ok then saveSettings() end
end)

local streamerOn = false
local function refreshBoxes()
	powerBox.Text      = string.format("%g", Engine.customPower / 1000000)
	customBox.Text     = string.format("%g", Engine.custom)
	carryBox.Text      = string.format("%g", Engine.carryDelay)
	carryPowerBox.Text = string.format("%g", Engine.carryPower / 1000000)
end

local saved = loadSettings()
local startScale = nil
if saved then
	if type(saved.custom) == "number" and saved.custom > 0 then Engine.custom = math.clamp(saved.custom, DELAY_MIN, DELAY_MAX) end
	if type(saved.customPower) == "number" and saved.customPower > 0 then Engine.customPower = math.clamp(math.floor(saved.customPower), POWER_MIN, POWER_MAX) end
	if type(saved.carryDelay) == "number" and saved.carryDelay > 0 then Engine.carryDelay = math.clamp(saved.carryDelay, DELAY_MIN, DELAY_MAX) end
	if type(saved.carryPower) == "number" and saved.carryPower > 0 then Engine.carryPower = math.clamp(math.floor(saved.carryPower), POWER_MIN, POWER_MAX) end
	Engine.autoCarry = false
	if type(saved.scale) == "number" then startScale = saved.scale end
	if type(saved.activate) == "string" then keybinds.activate = keyFromName(saved.activate, keybinds.activate) end
	Engine.streamer = false
	Engine.cframeWalk = false
	if type(saved.miniX) == "number" and type(saved.miniY) == "number" then
		lastMiniOffset = Vector2.new(saved.miniX, saved.miniY)
		cardOffset = lastMiniOffset
	elseif type(saved.cardX) == "number" and type(saved.cardY) == "number" then
		cardOffset = Vector2.new(saved.cardX, saved.cardY)
		lastMiniOffset = cardOffset
	end
	if type(saved.grabX) == "number" and type(saved.grabY) == "number" then grabOffset = Vector2.new(saved.grabX, saved.grabY) end
end

refreshBoxes()
if startScale == nil then startScale = (UserInputService.TouchEnabled and not UserInputService.MouseEnabled) and 1.0 or 0.85 end
LockState.on = false
guiLocked = false
paintMiniLock()
card.Position = UDim2.new(0.5, cardOffset.X, 0.5, cardOffset.Y)

setScale(startScale)
applyActive() refreshKey() paintAuto() applyCarry()

paintToggles()
syncHeight(false)
Engine.streamer = false streamerOn = false
setMinimized(false)

task.defer(function()
	RunService.Heartbeat:Wait()
	syncHeight(false)
	pcall(function() clampCardOnScreen(CARD_W, expandedHeight()) end)
	suppressSaveToast = false
end)