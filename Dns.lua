-- VALLOWT DNS (full)
local Players           = game:GetService("Players")
local UserInputService  = game:GetService("UserInputService")
local RunService        = game:GetService("RunService")
local HttpService       = game:GetService("HttpService")

local LockState = { on = false }

local function integrityCheck()
	do return true end
	local isfh = isfunctionhooked
	if type(isfh) ~= "function" and type(syn) == "table" then isfh = syn.isfunctionhooked end
	local isCC = iscclosure
	local watched = {}
	local function add(fn) if type(fn) == "function" then watched[#watched + 1] = fn end end
	add(loadstring) add(Instance.new) add(game.GetService) add(game.FindFirstChild)
	local okRe, re = pcall(Instance.new, "RemoteEvent")
	if okRe and typeof(re) == "Instance" then add(re.FireServer) pcall(function() re:Destroy() end) end
	if type(isfh) == "function" then
		for _, fn in ipairs(watched) do
			local ok, hooked = pcall(isfh, fn)
			if ok and hooked == true then return false end
		end
	end
	if type(isCC) == "function" then
		local natives = { Instance.new, game.GetService, game.FindFirstChild }
		local okRe2, re2 = pcall(Instance.new, "RemoteEvent")
		if okRe2 and typeof(re2) == "Instance" then natives[#natives + 1] = re2.FireServer pcall(function() re2:Destroy() end) end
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
	local prev = ENV.__vallowt_dns_gui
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
Engine.autoGrab  = false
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
-- UI  (FIBER components)
-- ============================================================
local Workspace        = game:GetService("Workspace")
local CoreGuiService   = game:GetService("CoreGui")

local L = {
	bg = Color3.fromRGB(17, 19, 24), bg2 = Color3.fromRGB(27, 30, 37),
	bar = Color3.fromRGB(24, 27, 34), card = Color3.fromRGB(20, 23, 29),
	cardStroke = Color3.fromRGB(68, 75, 88), ctrl = Color3.fromRGB(38, 43, 53),
	ctrlHi = Color3.fromRGB(49, 55, 67), field = Color3.fromRGB(14, 17, 22),
	fieldStroke = Color3.fromRGB(65, 73, 87), hair = Color3.fromRGB(74, 83, 98),
	track = Color3.fromRGB(46, 53, 65), on = Color3.fromRGB(160, 239, 206),
	accent = Color3.fromRGB(120, 222, 179), accentDeep = Color3.fromRGB(64, 163, 127),
	knobOff = Color3.fromRGB(139, 151, 170), knobOn = Color3.fromRGB(16, 36, 28),
	text = Color3.fromRGB(240, 244, 250), textDim = Color3.fromRGB(171, 183, 201),
	textMuted = Color3.fromRGB(133, 148, 169), off = Color3.fromRGB(122, 136, 158),
	good = Color3.fromRGB(120, 222, 179), warn = Color3.fromRGB(230, 190, 90),
	alarm = Color3.fromRGB(230, 90, 100), info = Color3.fromRGB(145, 188, 246),
	white = Color3.fromRGB(255, 255, 255), black = Color3.fromRGB(0, 0, 0),
	bad = Color3.fromRGB(205, 75, 91), badDeep = Color3.fromRGB(126, 40, 58),
}

local CARD_W   = 320
local PADDING  = 18
local HEADER_H = 112
local MINI_W   = 320
local MINI_H   = 144
local GAP      = 10
local SEC_H    = 24
local ROW_H    = 42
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
local SAVE_PATH = "vallowt_dns.json"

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
ENV.__vallowt_dns_gui = screenGui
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

local card = make("Frame", { Name = "Card", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, CARD_W, 0, 400), BackgroundColor3 = L.card, BackgroundTransparency = 0.02, ClipsDescendants = true, Parent = screenGui })
surface(card, R_CARD, L.bg2, L.card, L.cardStroke, 0.05)
local uiScale = scaleOf(card, 1)

local header = make("Frame", { Name = "Header", Size = UDim2.new(1, 0, 0, HEADER_H), BackgroundTransparency = 1, ZIndex = 2, Parent = card })
do
	local emblem = make("Frame", { Position = UDim2.fromOffset(18, 14), Size = UDim2.fromOffset(38, 38), BackgroundColor3 = L.ctrl, ZIndex = 3, Parent = header })
	surface(emblem, 10, L.ctrlHi, L.ctrl, L.hair, 0.2)
	make("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "V", TextColor3 = L.text, TextSize = 25, ZIndex = 4, Parent = emblem, _font = FONT.display })
	make("TextLabel", { Position = UDim2.fromOffset(66, 13), Size = UDim2.new(1, -84, 0, 23), BackgroundTransparency = 1, Text = "CONFIGURATION", TextColor3 = L.text, TextSize = 18, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 3, Parent = header, _font = FONT.heavy })
	make("TextLabel", { Position = UDim2.fromOffset(67, 37), Size = UDim2.new(1, -85, 0, 14), BackgroundTransparency = 1, Text = "VALLOWT  /  DNS CONTROL", TextColor3 = L.textDim, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 3, Parent = header, _font = FONT.numBold })
	make("TextLabel", { Position = UDim2.fromOffset(18, 74), Size = UDim2.fromOffset(92, 24), BackgroundTransparency = 1, Text = "UI SIZE", TextColor3 = L.textDim, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 3, Parent = header, _font = FONT.numBold })
	make("Frame", { Position = UDim2.new(0, 18, 1, -1), Size = UDim2.new(1, -36, 0, 1), BackgroundColor3 = L.hair, BackgroundTransparency = 0.5, ZIndex = 3, Parent = header })
end

local function chipLabel(btn, text)
	return make("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = text, TextColor3 = L.textDim, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Center, ZIndex = 6, Parent = btn, _font = FONT.bold })
end
local function headerChip(xOffset, w, label)
	local b = make("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, xOffset, 0, 86), Size = UDim2.new(0, w, 0, 30), BackgroundColor3 = L.ctrl, Text = "", ZIndex = 4, Parent = header })
	surface(b, R_CTRL, L.ctrlHi, L.ctrl, L.hair, 0.4)
	if label and label ~= "" then chipLabel(b, label) end
	pressFeedback(b, scaleOf(b), { hover = 1.06 })
	return b
end
local minBtn = headerChip(-PADDING, 30, "")
mark(make("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 6, Parent = minBtn }), "minus", 13, L.textDim, 6)

local scalePlus = headerChip(-(PADDING + 34), 28, "+")
local scaleValChip = headerChip(-(PADDING + 34 + 32), 44, "100%")
local scaleValLbl = scaleValChip:FindFirstChildWhichIsA("TextLabel") or chipLabel(scaleValChip, "100%")
if scaleValLbl then scaleValLbl.TextSize = 11 end
local scaleMinus = headerChip(-(PADDING + 34 + 32 + 48), 28, "−")
local streamBtn = make("TextButton", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, PADDING, 0, 34), Size = UDim2.new(0, 62, 0, 30), BackgroundColor3 = L.ctrl, Text = "", Visible = false, ZIndex = 4, Parent = header })
surface(streamBtn, R_CTRL, L.ctrlHi, L.ctrl, L.hair, 0.4)
local streamLabel = chipLabel(streamBtn, "STREAM")
pressFeedback(streamBtn, scaleOf(streamBtn), { hover = 1.06 })
local streamBtnSt = streamBtn:FindFirstChildWhichIsA("UIStroke")

local body = make("Frame", { Name = "Body", Position = UDim2.new(0, 0, 0, HEADER_H), Size = UDim2.new(1, 0, 1, -HEADER_H), BackgroundTransparency = 1, ZIndex = 2, Parent = card })
make("UIPadding", { PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, PADDING), PaddingLeft = UDim.new(0, PADDING), PaddingRight = UDim.new(0, PADDING), Parent = body })
local bodyLayout = make("UIListLayout", { FillDirection = Enum.FillDirection.Vertical, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, GAP), Parent = body })

local function settingsSection(title, height, order)
 local panel = make("Frame", { Size = UDim2.new(1, 0, 0, height), BackgroundColor3 = L.bg2, LayoutOrder = order, ZIndex = 3, Parent = body })
 corner(panel, 14)
 stroke(panel, L.hair, 0.65, 1)
 make("Frame", { Position = UDim2.fromOffset(12, 14), Size = UDim2.fromOffset(3, 12), BackgroundColor3 = L.accent, BorderSizePixel = 0, ZIndex = 4, Parent = panel })
 make("TextLabel", { Position = UDim2.fromOffset(23, 9), Size = UDim2.new(1, -35, 0, 22), BackgroundTransparency = 1, Text = title, TextColor3 = L.textDim, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 4, Parent = panel, _font = FONT.heavy })
 return panel
end

local function fieldWell(parent, props)
	local w = make("Frame", { BackgroundColor3 = L.field, ZIndex = (props.z or 4), Parent = parent, Size = props.size, Position = props.pos })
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

local function stepPill(parent, kind, layoutOrder)
	local b = make("TextButton", { Size = UDim2.new(1/4, -6, 1, 0), BackgroundColor3 = L.ctrl, Text = "", LayoutOrder = layoutOrder, ZIndex = 4, Parent = parent })
	surface(b, R_FIELD, L.ctrlHi, L.ctrl, L.hair, 0.4)
	mark(make("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 6, Parent = b }), kind, 20, L.text, 6)
	pressFeedback(b, scaleOf(b), { hover = 1.05 })
	return b
end

local function button(parent, text, size, pos, layoutOrder, primary)
	local b = make("TextButton", { Size = size, Position = pos, LayoutOrder = layoutOrder, BackgroundColor3 = primary and L.accent or L.ctrl, Text = "", ZIndex = 4, Parent = parent })
	corner(b, R_FIELD)
	if primary then grad(b, L.accent, L.accentDeep, 90) stroke(b, L.hair, 1, 1)
	else surface(b, R_FIELD, L.ctrlHi, L.ctrl, L.hair, 0.4) end
	make("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = text, TextColor3 = primary and L.knobOn or L.text, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Center, ZIndex = 6, Parent = b, _font = FONT.bold })
	pressFeedback(b, scaleOf(b), { hover = 1.02, press = 0.97 })
	return b
end

local powerPanel = settingsSection("POWER / DELAY", 100, 3)
local verContainer = make("Frame", { Position = UDim2.fromOffset(12, 42), Size = UDim2.new(1, -24, 0, 44), BackgroundTransparency = 1, ZIndex = 4, Parent = powerPanel })
local powerPill = fieldWell(verContainer, { size = UDim2.new(0.5, -4, 1, 0), pos = UDim2.new(0, 0, 0, 0), placeholder = "POWER", unit = "M", unitW = 14, mono = true })
local delayPill = fieldWell(verContainer, { size = UDim2.new(0.5, -4, 1, 0), pos = UDim2.new(0.5, 4, 0, 0), placeholder = "DELAY", unit = "S", unitW = 14, mono = true })
local powerBox, customBox = powerPill.box, delayPill.box
local miniLogo, miniLogoLabel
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
local function updateVersionUI() if miniLogoLabel then miniLogoLabel.Text = "V" end end
local function applyActive()
	if Engine.carry then Engine.delay, Engine.power = Engine.carryDelay, Engine.carryPower
	else Engine.delay, Engine.power = Engine.custom, Engine.customPower end
	updateVersionUI()
end

local keyPanel = settingsSection("ACTIVATION KEY", 94, 5)
local keyRow = make("TextButton", { Position = UDim2.fromOffset(12, 38), Size = UDim2.new(1, -24, 0, 44), BackgroundColor3 = L.field, Text = "", ZIndex = 4, Parent = keyPanel })
corner(keyRow, R_FIELD)
local keyRowSt = stroke(keyRow, L.fieldStroke, 0, 1)
pressFeedback(keyRow, scaleOf(keyRow), { hover = 1.01, press = 0.985 })
local keyVal = make("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "RightShift", TextColor3 = L.text, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Center, ZIndex = 4, Parent = keyRow, _font = FONT.num })

local autoContainer = make("Frame", { Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, LayoutOrder = 10, Visible = false, ZIndex = 1, Parent = body })
local autoRowBox = autoContainer
local autoToggle = nil
local carryRow = autoContainer
carryBox = make("TextBox", { Visible = false, Parent = screenGui })
carryPowerBox = make("TextBox", { Visible = false, Parent = screenGui })
Engine.autoCarry = false
Engine.carry = false

local automationPanel = settingsSection("AUTOMATION", 90, 11)
local autoMationBox = make("Frame", { Position = UDim2.fromOffset(12, 38), Size = UDim2.new(1, -24, 0, 40), BackgroundColor3 = L.bg, BackgroundTransparency = 0.15, ZIndex = 4, Parent = automationPanel })
surface(autoMationBox, R_FIELD, L.bg2, L.bg, L.hair, 0.5)
make("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), Parent = autoMationBox })
local grabToggle

local codeBox = make("TextBox", { Visible = false, Parent = screenGui })
local codeBtnRow = make("Frame", { Visible = false, Parent = screenGui })
local exportBtn = make("TextButton", { Visible = false, Parent = screenGui })
local importBtn = make("TextButton", { Visible = false, Parent = screenGui })

local actGroup = make("Frame", { Size = UDim2.new(1, 0, 0, TOGGLE_H), BackgroundTransparency = 1, LayoutOrder = 20, ZIndex = 3, Parent = body })
local actGlow = make("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.fromScale(1, 1), BackgroundColor3 = L.good, BackgroundTransparency = 1, ZIndex = 3, Parent = actGroup })
corner(actGlow, R_CTRL)
local toggle = make("TextButton", { Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = L.ctrl, Text = "", ZIndex = 4, Parent = actGroup })
corner(toggle, R_CTRL)
local toggleGrad = grad(toggle, L.ctrlHi, L.ctrl, 90)
local toggleSt = stroke(toggle, L.hair, 0.35, 1.2)
local toggleLabel = make("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "ACTIVATE", TextColor3 = L.text, TextSize = 16, TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Center, ZIndex = 5, Parent = toggle, _font = FONT.heavy })
pressFeedback(toggle, scaleOf(toggle), { hover = 1.02, press = 0.97 })

local miniBar = make("Frame", { Name = "MiniBar", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false, ZIndex = 2, Parent = card })

local miniName = make("TextLabel", { Position = UDim2.fromOffset(16, 12), Size = UDim2.new(1, -132, 0, 28), BackgroundTransparency = 1, Text = "VALLOWT", TextColor3 = L.text, TextSize = 20, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 4, Parent = miniBar, _font = FONT.display })
make("Frame", { Position = UDim2.fromOffset(16, 46), Size = UDim2.new(1, -32, 0, 1), BackgroundColor3 = L.hair, BackgroundTransparency = 0.5, BorderSizePixel = 0, ZIndex = 4, Parent = miniBar })

local miniLock = make("TextButton", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(0, 68, 0, 112), Size = UDim2.fromOffset(52, 16), BackgroundColor3 = L.ctrl, Text = "", ZIndex = 12, Active = true, Parent = miniBar })
corner(miniLock, 8)
stroke(miniLock, L.hair, 0.3, 1)
local miniLockLbl = make("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "LOCK", TextColor3 = L.textDim, TextSize = 10, ZIndex = 13, Parent = miniLock, _font = FONT.bold })
local function paintMiniLock()
 local on = LockState.on == true
 miniLockLbl.Text = on and "LOCKED" or "LOCK"
 miniLockLbl.TextColor3 = on and L.knobOn or L.textDim
 miniLock.BackgroundColor3 = on and L.accent or L.ctrl
end
miniLock.MouseButton1Click:Connect(function()
 LockState.on = not LockState.on
 guiLocked = LockState.on
 paintMiniLock()
 pcall(function() if type(saveSettings) == "function" then saveSettings() end end)
end)
paintMiniLock()

local miniSettings = make("TextButton", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -16, 0, 12), Size = UDim2.fromOffset(96, 28), BackgroundColor3 = L.ctrl, Text = "SETTINGS", TextColor3 = L.textDim, TextSize = 11, ZIndex = 4, Parent = miniBar, _font = FONT.bold })
corner(miniSettings, 10)
stroke(miniSettings, L.hair, 0.5, 1)
pressFeedback(miniSettings, scaleOf(miniSettings), { hover = 1.02, press = 0.97 })
make("TextLabel", { Position = UDim2.fromOffset(78, 113), Size = UDim2.new(1, -142, 0, 14), BackgroundTransparency = 1, Text = "AUTO STEAL", TextColor3 = L.textDim, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 4, Parent = miniBar, _font = FONT.numBold })
local miniLineTrack = make("Frame", { Position = UDim2.fromOffset(16, 132), Size = UDim2.new(1, -32, 0, 4), BackgroundColor3 = L.track, BorderSizePixel = 0, ZIndex = 5, Parent = miniBar })
corner(miniLineTrack, R_FULL)
local miniLineFill = make("Frame", { Size = UDim2.fromScale(0, 1), BackgroundColor3 = L.accent, BorderSizePixel = 0, ZIndex = 6, Parent = miniLineTrack })
corner(miniLineFill, R_FULL)
local miniLinePct = make("TextLabel", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -16, 0, 113), Size = UDim2.fromOffset(36, 14), BackgroundTransparency = 1, Text = "0%", TextColor3 = L.textDim, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 6, Parent = miniBar, _font = FONT.numBold })

miniBtn = make("TextButton", { Position = UDim2.fromOffset(12, 54), Size = UDim2.new(1, -24, 0, 52), BackgroundColor3 = L.ctrl, Text = "", ZIndex = 3, Parent = miniBar })
corner(miniBtn, 14)
miniGrad = grad(miniBtn, L.ctrlHi, L.ctrl, 90)
miniSt = stroke(miniBtn, L.accent, 0.35, 1.2)
miniLabel = make("TextLabel", { Position = UDim2.fromOffset(8, 0), Size = UDim2.new(1, -32, 1, 0), BackgroundTransparency = 1, Text = "ACTIVATE", TextColor3 = L.text, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 4, Parent = miniBtn, _font = FONT.heavy })
miniDot = make("Frame", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -13, 0.5, 0), Size = UDim2.fromOffset(8, 8), BackgroundColor3 = L.off, ZIndex = 4, Parent = miniBtn })
corner(miniDot, R_FULL)
pressFeedback(miniBtn, scaleOf(miniBtn), { hover = 1.02, press = 0.97 })

miniLockBtn = nil
miniPlus = nil
miniStatus = nil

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

local function clampCardOnScreen(preferW, preferH, offset)
	local cam = workspace.CurrentCamera
	local vs = (cam and cam.ViewportSize) or Vector2.new(1920, 1080)
	local abs = card.AbsoluteSize
	local w = (preferW and preferW > 0 and preferW) or (abs.X > 0 and abs.X) or CARD_W
	local h = (preferH and preferH > 0 and preferH) or (abs.Y > 0 and abs.Y) or 400
	local sc = 1
	pcall(function() if uiScale and uiScale.Scale and uiScale.Scale > 0 then sc = uiScale.Scale end end)
	w = w * sc h = h * sc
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

local function setMinimized(state)
	if state == minimized then return end
	if state then
		pcall(function() lastFullOffset = Vector2.new(card.Position.X.Offset, card.Position.Y.Offset) end)
		minimized = true
		header.Visible = false
		body.Visible = false
		miniBar.Visible = true
		spring(card, "gentle", { Size = UDim2.new(0, MINI_W, 0, MINI_H) })
		task.defer(function()
			local o = clampCardOnScreen(MINI_W, MINI_H, lastMiniOffset)
			lastMiniOffset = o
			cardOffset = o
			pcall(saveSettings)
		end)
	else
		pcall(function()
			lastMiniOffset = Vector2.new(card.Position.X.Offset, card.Position.Y.Offset)
			cardOffset = lastMiniOffset
		end)
		minimized = false
		header.Visible = true
		body.Visible = true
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

local cardOffset = Vector2.new(0, 0)
local grabOffset = nil
local suppressSaveToast = true
local guiLocked = false

local function saveSettings()
	local wrote = false
	pcall(function()
		if type(writefile) ~= "function" then return end
		writefile(SAVE_PATH, HttpService:JSONEncode({
			custom = Engine.custom, customPower = Engine.customPower, carryDelay = Engine.carryDelay, carryPower = Engine.carryPower,
			scale = guiScale, auto = Engine.autoCarry and true or false, streamer = Engine.streamer and true or false,
			autoGrab = Engine.autoGrab and true or false, cframeWalk = Engine.cframeWalk and true or false, activate = keybinds.activate.Name,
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

local function setScale(s)
	s = math.clamp(math.floor(s * 100 + 0.5) / 100, 0.5, 2.0)
	guiScale = s
	uiScale.Scale = s
	toastScale.Scale = s
	scaleValLbl.Text = string.format("%d%%", math.floor(s * 100 + 0.5))
	syncHeight(false)
	saveSettings()
end
scaleMinus.MouseButton1Click:Connect(function() setScale(guiScale - 0.1) end)
scalePlus.MouseButton1Click:Connect(function() setScale(guiScale + 0.1) end)

local faulted, faultToast = false, nil
local function paintToggles()
	local label = faulted and "FAULT" or (Engine.running and "DEACTIVATE" or "ACTIVATE")
	toggleLabel.Text = label
	miniLabel.Text = label
	if faulted then
		actGlow.BackgroundColor3 = L.bad spring(actGlow, "gentle", { BackgroundTransparency = 0.76 })
		toggleGrad.Color = ColorSequence.new(L.bad, L.badDeep) miniGrad.Color = toggleGrad.Color
		spring(toggle, "snappy", { BackgroundColor3 = L.bad }) spring(miniBtn, "snappy", { BackgroundColor3 = L.bad })
		strokeTo(toggleSt, L.bad, 0, "snappy") strokeTo(miniSt, L.bad, 0, "snappy")
		spring(toggleLabel, "snappy", { TextColor3 = L.white }) spring(miniLabel, "snappy", { TextColor3 = L.white }) spring(miniDot, "snappy", { BackgroundColor3 = L.white })
	elseif Engine.running then
		actGlow.BackgroundColor3 = L.accent spring(actGlow, "gentle", { BackgroundTransparency = 0.72 })
		toggleGrad.Color = ColorSequence.new(L.accent, L.accentDeep) miniGrad.Color = toggleGrad.Color
		spring(toggle, "snappy", { BackgroundColor3 = L.accent }) spring(miniBtn, "snappy", { BackgroundColor3 = L.accent })
		strokeTo(toggleSt, L.accent, 0, "snappy") strokeTo(miniSt, L.accent, 0, "snappy")
		spring(toggleLabel, "snappy", { TextColor3 = L.knobOn }) spring(miniLabel, "snappy", { TextColor3 = L.knobOn }) spring(miniDot, "snappy", { BackgroundColor3 = L.knobOn })
	else
		spring(actGlow, "gentle", { BackgroundTransparency = 1 })
		toggleGrad.Color = ColorSequence.new(L.ctrlHi, L.ctrl)
		miniGrad.Color = ColorSequence.new(L.accent, L.on)
		spring(toggle, "snappy", { BackgroundColor3 = L.ctrl }) spring(miniBtn, "snappy", { BackgroundColor3 = L.white })
		strokeTo(toggleSt, L.hair, 0.35, "snappy") strokeTo(miniSt, L.accent, 0, "snappy")
		spring(toggleLabel, "snappy", { TextColor3 = L.text }) spring(miniLabel, "snappy", { TextColor3 = L.knobOn }) spring(miniDot, "snappy", { BackgroundColor3 = L.knobOn })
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
		local err = Engine.lastError or ENV.__vallowt_fault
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
	if miniLock then
		miniLock.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then ignoreDrag = true end
		end)
	end
	local function beginDrag(input)
		if LockState.on then dragging = false return end
		if ignoreDrag then ignoreDrag = false return end
		dragging = true dragStart = input.Position startPos = card.Position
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
		local offX = nx - 0.5 * vs.X
		local offY = ny - 0.5 * vs.Y
		local maxX = math.max(0, (vs.X - w) * 0.5 - 8)
		local maxY = math.max(0, (vs.Y - h) * 0.5 - 8)
		offX = math.clamp(offX, -maxX, maxX)
		offY = math.clamp(offY, -maxY, maxY)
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
	if ok then saveSettings() else toast("warn", "!", "Carry delay unchanged", { key = "parse" }) end
end)
carryPowerBox.FocusLost:Connect(function()
	local v, ok = parsePowerM(carryPowerBox.Text, Engine.carryPower)
	Engine.carryPower = v carryPowerBox.Text = string.format("%g", Engine.carryPower / 1000000) if Engine.carry then applyActive() end
	if ok then saveSettings() else toast("warn", "!", "Carry size unchanged", { key = "parse" }) end
end)

local GRAB = {
	busy = false, active = false, progress = 0, generation = 0, startTime = 0,
	phase = "idle", totalSteals = 0, failedSteals = 0, lastResult = "",
	data = setmetatable({}, { __mode = "k" }),
}
local GCFG = { RADIUS = 15, HOLD_MIN = 1.3, HOLD_MAX = 2.6, NEAR_TARGET_RANGE = 20, ENTRY_DELAY = 0.3, FIRE_RANGE = 12, COOLDOWN = 0.45, TRIGGER_RADIUS = 10, SAFE = 0.5 }
local GJ = 0
local gTargetCache = { prompt = nil, radius = 0, expiresAt = 0 }
local gPromptByHost = setmetatable({}, { __mode = "k" })

local function grabRoot()
	local ch = LocalPlayer and LocalPlayer.Character
	local r = ch and (ch:FindFirstChild("HumanoidRootPart") or ch:FindFirstChild("UpperTorso") or ch:FindFirstChild("Torso"))
	return r
end
local function findStealPrompt(host)
	if not host then return nil end
	local cached = gPromptByHost[host]
	if cached and cached.Parent and cached:IsA("ProximityPrompt") and cached.ActionText and cached.ActionText:find("Steal") then return cached end
	local attach = host:FindFirstChild("PromptAttachment")
	local list = (attach and attach:GetChildren()) or host:GetDescendants()
	for _, d in ipairs(list) do
		if d:IsA("ProximityPrompt") and d.ActionText and d.ActionText:find("Steal") then
			gPromptByHost[host] = d
			return d
		end
	end
	gPromptByHost[host] = nil
	return nil
end
local function findTarget(radius)
	radius = math.max(0, tonumber(radius) or GCFG.RADIUS)
	if gTargetCache.expiresAt > tick() and gTargetCache.radius == radius and gTargetCache.prompt and gTargetCache.prompt.Parent then return gTargetCache.prompt end
	local root = grabRoot()
	local plots = Workspace:FindFirstChild("Plots")
	local best, bestD2, target = math.huge, radius * radius, nil
	if root and plots then
		for _, plot in ipairs(plots:GetChildren()) do
			local sign = plot:FindFirstChild("PlotSign")
			local yourBase = sign and sign:FindFirstChild("YourBase")
			if plot:IsA("Model") and not (yourBase and yourBase:IsA("BillboardGui") and yourBase.Enabled) then
				local podiums = plot:FindFirstChild("AnimalPodiums")
				if podiums then
					for _, podium in ipairs(podiums:GetChildren()) do
						local base = podium:FindFirstChild("Base")
						local spawn = base and base:FindFirstChild("Spawn")
						if spawn and spawn:IsA("BasePart") then
							local off = spawn.Position - root.Position
							local d2 = off:Dot(off)
							if d2 <= bestD2 and d2 < best then
								local p = findStealPrompt(spawn)
								if p then best, target = d2, p end
							end
						end
					end
				end
			end
		end
	end
	gTargetCache.prompt, gTargetCache.radius, gTargetCache.expiresAt = target, radius, tick() + 0.12
	return target
end
_G.__YandreAutoGrabTargetInRadius = function(r) return findTarget(tonumber(r) or GCFG.RADIUS) ~= nil end
local function promptDistance(p)
	local root = grabRoot()
	if not root then return math.huge end
	local par = p.Parent
	local bp = par
	if bp and bp:IsA("Attachment") then bp = bp.Parent end
	if bp and bp:IsA("BasePart") then return (bp.Position - root.Position).Magnitude end
	local ok, wp = pcall(function() return par and par.WorldPosition end)
	if ok and typeof(wp) == "Vector3" then return (wp - root.Position).Magnitude end
	return math.huge
end
local function captureConns(p)
	local d = GRAB.data[p]
	if d then return d end
	d = { hold = {}, trigger = {}, ready = true }
	if typeof(getconnections) == "function" then
		pcall(function() for _, c in ipairs(getconnections(p.PromptButtonHoldBegan)) do if c.Function then table.insert(d.hold, c.Function) end end end)
		pcall(function() for _, c in ipairs(getconnections(p.Triggered)) do if c.Function then table.insert(d.trigger, c.Function) end end end)
	end
	GRAB.data[p] = d
	return d
end
local function fireGrab(p, d)
	if not p or not p.Parent or stealingNow() then return false end
	local ok = false
	for _, fn in ipairs(d.trigger) do if pcall(fn) then ok = true end end
	if not ok and not stealingNow() and typeof(fireproximityprompt) == "function" then ok = pcall(fireproximityprompt, p) or ok end
	if not ok and not stealingNow() then ok = pcall(function() p:InputHoldBegin() task.wait(0.05) p:InputHoldEnd() end) end
	return ok
end
local function orchestrate(p)
	if GRAB.busy or not p or not p.Parent or stealingNow() then return end
	local d = captureConns(p)
	if #d.trigger == 0 then GRAB.data[p] = nil d = captureConns(p) end
	if not d.ready then return end
	d.ready = false
	GRAB.busy, GRAB.active, GRAB.startTime, GRAB.progress, GRAB.phase = true, true, tick(), 0, "holding"
	GRAB.generation += 1
	local gen = GRAB.generation
	task.spawn(function()
		for _, fn in ipairs(d.hold) do task.spawn(function() pcall(fn) end) end
		local start = tick()
		while GRAB.busy and tick() - start < GCFG.HOLD_MIN do
			if gen ~= GRAB.generation then return end
			GRAB.progress = math.clamp((tick() - start) / GCFG.HOLD_MIN, 0, 1) GJ = GRAB.progress
			task.wait(0.05)
		end
		if gen ~= GRAB.generation then return end
		GRAB.progress, GJ, GRAB.phase = 1, 1, "waiting"
		local nearAtStart, fired = promptDistance(p) <= GCFG.FIRE_RANGE, false
		while gen == GRAB.generation and p.Parent and Engine.autoGrab and not stealingNow() do
			GRAB.progress, GJ = 1, 1
			local dist = promptDistance(p)
			if dist > GCFG.NEAR_TARGET_RANGE and tick() - start > GCFG.HOLD_MAX then break end
			if dist <= GCFG.FIRE_RANGE then
				if not nearAtStart then
					task.wait(GCFG.ENTRY_DELAY)
					if gen ~= GRAB.generation or not p.Parent or promptDistance(p) > GCFG.FIRE_RANGE then task.wait(0.05) continue end
				end
				GRAB.phase = "triggering"
				if not fireGrab(p, d) then GRAB.phase = "waiting" task.wait(0.05) continue end
				GRAB.totalSteals += 1 GRAB.lastResult = "Stole" GRAB.phase = "success" fired = true break
			end
			task.wait(0.05)
		end
		if gen ~= GRAB.generation then return end
		GRAB.active, GRAB.busy, d.ready = false, false, true
		if not fired then GRAB.failedSteals += 1 GRAB.lastResult = "Missed window" GRAB.phase = "failed" end
		task.wait(GCFG.COOLDOWN)
		if gen ~= GRAB.generation then return end
		GRAB.progress, GJ, GRAB.phase = 0, 0, "idle"
	end)
end
do
	local acc = 0
	RunService.Heartbeat:Connect(function(dt)
		if not Engine.autoGrab then return end
		acc += dt
		if acc < 0.15 then return end
		acc = 0
		if stealingNow() or GRAB.busy then return end
		local t = findTarget(GCFG.RADIUS)
		if t then orchestrate(t) end
	end)
end

local grabGui = make("ScreenGui", { Name = randName(), ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true, DisplayOrder = 9998, Enabled = false, Parent = hostGui() })
ENV.__vallowt_grab_bar = grabGui
local BAR_W, BAR_H = 232, 56
local grabBar = make("Frame", { AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.8, 0), Size = UDim2.fromOffset(BAR_W, BAR_H), BackgroundColor3 = L.white, ZIndex = 2, Parent = grabGui })
corner(grabBar, 16)
grad(grabBar, Color3.fromRGB(32, 32, 35), Color3.fromRGB(24, 24, 26), 90)
local grabBarSt = stroke(grabBar, Color3.fromRGB(64, 64, 70), 0.2, 1.5)
local grabScale = scaleOf(grabBar)
local grabPip = make("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 20, 0.5, 0), Size = UDim2.fromOffset(7, 7), BackgroundColor3 = L.off, ZIndex = 6, Parent = grabBar })
corner(grabPip, R_FULL)
make("TextLabel", { Position = UDim2.new(0, 33, 0, 7), Size = UDim2.new(0, 90, 0, 20), BackgroundTransparency = 1, Text = "STEAL", TextColor3 = Color3.fromRGB(237, 237, 237), TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center, ZIndex = 6, Parent = grabBar, _font = FONT.heavy })
local grabStats = make("TextLabel", { Position = UDim2.new(0, 33, 0, 28), Size = UDim2.new(1, -120, 0, 14), BackgroundTransparency = 1, Text = "FPS 0 · PING 0ms", TextColor3 = Color3.fromRGB(150, 150, 156), TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center, ZIndex = 6, Parent = grabBar, _font = FONT.med })
local grabTrack = make("Frame", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(70, BAR_H - 20), BackgroundColor3 = Color3.fromRGB(14, 14, 16), ZIndex = 5, Parent = grabBar })
corner(grabTrack, 11)
stroke(grabTrack, Color3.fromRGB(50, 50, 55), 0.4, 1)
local grabFill = make("Frame", { Size = UDim2.fromScale(0, 1), BackgroundColor3 = L.accentDeep, ZIndex = 5, Parent = grabTrack })
corner(grabFill, 11)
grad(grabFill, L.accent:Lerp(L.white, 0.25), L.accent, 90)
local grabPct = make("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "0%", TextColor3 = Color3.fromRGB(237, 237, 237), TextSize = 15, TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Center, ZIndex = 7, Parent = grabTrack, _font = FONT.heavy })

do
	local dragging, dragStart, startPos = false, nil, nil
	grabBar.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging, dragStart, startPos = true, i.Position, grabBar.Position end end)
	UserInputService.InputChanged:Connect(function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - dragStart
			grabBar.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
	UserInputService.InputEnded:Connect(function(i)
		if (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) and dragging then
			dragging = false grabOffset = Vector2.new(grabBar.Position.X.Offset, grabBar.Position.Y.Offset) saveSettings()
		end
	end)
end

do
	local disp, statFrames, statElapsed = 0, 0, 0
	RunService.Heartbeat:Connect(function(dt)
		if grabGui.Enabled then grabGui.Enabled = false end
		local target = (Engine.autoGrab or GJ > 0.001) and math.clamp(GJ, 0, 1) or 0
		local rate = target > disp and 9 or 12
		disp += (target - disp) * (1 - math.exp(-rate * dt))
		if math.abs(disp - target) < 0.005 then disp = target end
		if miniLineFill then miniLineFill.Size = UDim2.fromScale(math.clamp(disp, 0, 1), 1) end
		local pct = math.clamp(math.floor(target * 100 + 0.5), 0, 100)
		if miniLinePct then miniLinePct.Text = (Engine.autoGrab and pct > 0) and (pct .. "%") or "" end
		if grabFill then grabFill.Size = UDim2.fromScale(math.clamp(disp, 0, 1), 1) end
		if grabPct then grabPct.Text = pct .. "%" end
		local active = GJ > 0 or GRAB.phase == "holding" or GRAB.phase == "waiting" or GRAB.phase == "triggering"
		grabPip.BackgroundColor3 = active and L.accent or L.off
		statFrames += 1 statElapsed += dt
		if statElapsed >= 0.5 then
			local ping = 0
			pcall(function() ping = math.floor(LocalPlayer:GetNetworkPing() * 1000 + 0.5) end)
			grabStats.Text = string.format("FPS %d · PING %dms", math.floor(statFrames / statElapsed + 0.5), ping)
			statFrames, statElapsed = 0, 0
		end
	end)
end

local function setAutoGrab(on)
	Engine.autoGrab = on
	if on then
		GJ = 0 GRAB.phase = "idle"
		grabGui.Enabled = false
		strokeTo(grabBarSt, L.accent, 0.1, "snappy") toast("ok", "✓", "Auto grab on · 15 studs", { key = "grab" })
	else
		GRAB.generation += 1 GRAB.busy = false GJ = 0
		strokeTo(grabBarSt, Color3.fromRGB(64, 64, 70), 0.2, "snappy")
		grabPip.BackgroundColor3 = L.off toast("info", "~", "Auto grab off", { key = "grab" })
	end
	saveSettings()
end
grabToggle = switchRow(autoMationBox, 0, "Auto grab", Engine.autoGrab, setAutoGrab)

local streamerOn = false
local streamGradients = {}
local MASK_TEXT = "Vallowt DNS"

local frostTargets = { verContainer, autoContainer }
local frostPanels = {}
for i = 1, #frostTargets do
	local p = make("Frame", { Name = "Frost", BackgroundColor3 = L.ctrlHi, BackgroundTransparency = 0, Active = true, Visible = false, ZIndex = 40, Parent = card })
	corner(p, R_FIELD)
	grad(p, L.ctrlHi, L.ctrl, 115)
	frostPanels[i] = p
end

local maskedEntries = {}
local function elevateIdentity()
	if type(setthreadidentity) == "function" then pcall(setthreadidentity, 8) end
	if type(setidentity) == "function" then pcall(setidentity, 8) end
	if type(syn) == "table" and type(syn.set_thread_identity) == "function" then pcall(syn.set_thread_identity, 8) end
end
local function maskName(s, uname, disp)
	local out, i, n = {}, 1, #s
	local mlen = #MASK_TEXT
	while i <= n do
		if string.sub(s, i, i + mlen - 1) == MASK_TEXT then out[#out + 1] = MASK_TEXT i = i + mlen
		elseif uname ~= "" and string.sub(s, i, i + #uname - 1) == uname then out[#out + 1] = MASK_TEXT i = i + #uname
		elseif disp ~= "" and string.sub(s, i, i + #disp - 1) == disp then out[#out + 1] = MASK_TEXT i = i + #disp
		else out[#out + 1] = string.sub(s, i, i) i = i + 1 end
	end
	return table.concat(out)
end
local function maskRoots(scanCore)
	local roots = {}
	local okPg, pg = pcall(function() return LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui") end)
	if okPg and pg then roots[#roots + 1] = pg end
	if scanCore then roots[#roots + 1] = CoreGuiService end
	local okPl, players = pcall(function() return Players:GetPlayers() end)
	if okPl and players then
		for _, plr in ipairs(players) do local char = plr.Character if char then roots[#roots + 1] = char end end
	end
	return roots
end
local function maskScan(scanCore)
	if not LocalPlayer then return end
	local uname = LocalPlayer.Name or ""
	if uname == "" then return end
	local okD, disp = pcall(function() return LocalPlayer.DisplayName end)
	disp = (okD and type(disp) == "string") and disp or ""
	for obj, entry in pairs(maskedEntries) do
		if not obj.Parent then
			if entry.grad then pcall(function() entry.grad:Destroy() end) end
			if entry.original ~= nil then pcall(function() obj.Text = entry.original end) end
			maskedEntries[obj] = nil
		end
	end
	for _, root in ipairs(maskRoots(scanCore)) do
		local okDesc, descs = pcall(function() return root:GetDescendants() end)
		if okDesc and descs then
			for _, obj in ipairs(descs) do
				local cls = obj.ClassName
				if cls == "TextLabel" or cls == "TextButton" or cls == "TextBox" then
					local okTxt, txt = pcall(function() return obj.Text end)
					if okTxt and type(txt) == "string" and txt ~= "" then
						local hit = string.find(txt, uname, 1, true) ~= nil or (disp ~= "" and string.find(txt, disp, 1, true) ~= nil)
						if hit then
							local entry = maskedEntries[obj]
							if not entry then entry = { original = txt } maskedEntries[obj] = entry end
							if txt ~= entry.applied then
								local new = maskName(txt, uname, disp)
								if new ~= txt then pcall(function() obj.Text = new end) end
								entry.applied = new
							end
							if not entry.grad then
								local g = Instance.new("UIGradient")
								g.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0.00, L.black), ColorSequenceKeypoint.new(0.50, L.good), ColorSequenceKeypoint.new(1.00, L.black) })
								local okP = pcall(function() g.Parent = obj end)
								if okP and g.Parent then entry.grad = g streamGradients[#streamGradients + 1] = g else g:Destroy() end
							end
						end
					end
				end
			end
		end
	end
end
local function maskClear()
	for obj, entry in pairs(maskedEntries) do
		pcall(function()
			if entry.grad then entry.grad:Destroy() end
			if obj and obj.Parent and entry.original ~= nil then obj.Text = entry.original end
		end)
	end
	table.clear(maskedEntries) table.clear(streamGradients)
end
local function setStreamer(on)
	streamerOn = on Engine.streamer = on
	streamLabel.TextColor3 = on and L.accent or L.textDim
	strokeTo(streamBtnSt, on and L.info or L.hair, on and 0 or 0.4, "snappy")
	if on then elevateIdentity() pcall(maskScan, true)
	else for i = 1, #frostPanels do frostPanels[i].Visible = false end maskClear() end
	saveSettings()
end

task.spawn(function()
	elevateIdentity()
	local rescanAcc, coreAcc, frostAcc, gradAcc = 0, 0, 0, 0
	while true do
		local dt = RunService.Heartbeat:Wait()
		if not screenGui or not screenGui.Parent then break end
		if streamerOn then
			frostAcc += dt
			if frostAcc >= 0.1 then
				frostAcc = 0
				for i = 1, #frostTargets do
					local t, p = frostTargets[i], frostPanels[i]
					if (not minimized) and t and t.Parent then
						local s = uiScale.Scale if s <= 0 then s = 1 end
						local rel = (t.AbsolutePosition - card.AbsolutePosition) / s
						p.Position = UDim2.fromOffset(math.floor(rel.X) - 4, math.floor(rel.Y) - 4)
						p.Size = UDim2.fromOffset(math.floor(t.AbsoluteSize.X / s) + 8, math.floor(t.AbsoluteSize.Y / s) + 8)
						p.Visible = true
					else
						p.Visible = false
					end
				end
			end
			if #streamGradients > 0 then
				gradAcc += dt
				if gradAcc >= 0.03 then
					gradAcc = 0
					local off = os.clock() % 2 - 1
					for i = #streamGradients, 1, -1 do
						local g = streamGradients[i]
						if g and g.Parent then pcall(function() g.Offset = Vector2.new(off, 0) end) else table.remove(streamGradients, i) end
					end
				end
			end
			rescanAcc += dt coreAcc += dt
			if rescanAcc >= 1.0 then
				rescanAcc = 0
				local doCore = coreAcc >= 3.0
				if doCore then coreAcc = 0 end
				elevateIdentity()
				pcall(maskScan, doCore)
			end
		end
	end
end)

local B64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local function b64encode(data)
	return ((data:gsub(".", function(x)
		local r, b = "", x:byte()
		for i = 8, 1, -1 do r = r .. (b % 2 ^ i - b % 2 ^ (i - 1) > 0 and "1" or "0") end
		return r
	end) .. "0000"):gsub("%d%d%d?%d?%d?%d?", function(x)
		if #x < 6 then return "" end
		local c = 0
		for i = 1, 6 do c = c + (x:sub(i, i) == "1" and 2 ^ (6 - i) or 0) end
		return B64:sub(c + 1, c + 1)
	end) .. ({ "", "==", "=" })[#data % 3 + 1])
end
local function b64decode(data)
	data = data:gsub("[^" .. B64 .. "=]", "")
	return (data:gsub(".", function(x)
		if x == "=" then return "" end
		local r, f = "", (B64:find(x) - 1)
		for i = 6, 1, -1 do r = r .. (f % 2 ^ i - f % 2 ^ (i - 1) > 0 and "1" or "0") end
		return r
	end):gsub("%d%d%d?%d?%d?%d?%d?%d?", function(x)
		if #x ~= 8 then return "" end
		local c = 0
		for i = 1, 8 do c = c + (x:sub(i, i) == "1" and 2 ^ (8 - i) or 0) end
		return string.char(c)
	end))
end
local function exportCode()
	local payload = { d = Engine.custom, p = Engine.customPower, cd = Engine.carryDelay, cp = Engine.carryPower, a = Engine.autoCarry and 1 or 0, s = guiScale, k = keybinds.activate.Name, g = Engine.autoGrab and 1 or 0, w = Engine.cframeWalk and 1 or 0 }
	local ok, json = pcall(function() return HttpService:JSONEncode(payload) end)
	if not ok or type(json) ~= "string" then return nil end
	return "VALLOWTDNS:" .. b64encode(json) .. ":ENDVALLOWTDNS"
end
local function refreshBoxes()
	powerBox.Text      = string.format("%g", Engine.customPower / 1000000)
	customBox.Text     = string.format("%g", Engine.custom)
	carryBox.Text      = string.format("%g", Engine.carryDelay)
	carryPowerBox.Text = string.format("%g", Engine.carryPower / 1000000)
end
local function importCode(code)
	if type(code) ~= "string" then return false end
	local inner = code:match("^%s*VALLOWTDNS:(.-):ENDVALLOWTDNS%s*$") or code:match("^%s*VYRODNS:(.-):ENDVYRODNS%s*$")
	if not inner then return false end
	local ok, json = pcall(b64decode, inner)
	if not ok or type(json) ~= "string" then return false end
	local ok2, data = pcall(function() return HttpService:JSONDecode(json) end)
	if not ok2 or type(data) ~= "table" then return false end
	if type(data.d)  == "number" then Engine.custom      = math.clamp(data.d, DELAY_MIN, DELAY_MAX) end
	if type(data.p)  == "number" then Engine.customPower = math.clamp(math.floor(data.p), POWER_MIN, POWER_MAX) end
	if type(data.cd) == "number" then Engine.carryDelay  = math.clamp(data.cd, DELAY_MIN, DELAY_MAX) end
	if type(data.cp) == "number" then Engine.carryPower  = math.clamp(math.floor(data.cp), POWER_MIN, POWER_MAX) end
	if type(data.a)  == "number" then Engine.autoCarry   = data.a ~= 0 end
	if type(data.k)  == "string" then keybinds.activate  = keyFromName(data.k, keybinds.activate) end
	if type(data.g)  == "number" then Engine.autoGrab    = data.g ~= 0 end
	if type(data.w)  == "number" then Engine.cframeWalk  = data.w ~= 0 end
	refreshBoxes()
	if type(data.s) == "number" then setScale(data.s) end
	applyActive() refreshKey() paintAuto() applyCarry()
	if grabToggle then grabToggle.set(Engine.autoGrab, true) end
	if Engine.autoGrab ~= grabGui.Enabled then setAutoGrab(Engine.autoGrab) end
	saveSettings()
	return true
end
exportBtn.MouseButton1Click:Connect(function()
	local code = exportCode()
	if not code then toast("alarm", "×", "Export failed", { key = "code" }) return end
	codeBox.Text = code
	local copied = false
	pcall(function() if setclipboard then setclipboard(code) copied = true end end)
	if not copied then pcall(function() if toclipboard then toclipboard(code) copied = true end end) end
	if copied then toast("ok", "✓", "Copied!", { key = "code" }) else toast("warn", "!", "Exported · copy it from the box", { key = "code" }) end
end)
importBtn.MouseButton1Click:Connect(function()
	if importCode(codeBox.Text) then toast("ok", "↓", "Applied!", { key = "code" }) else toast("alarm", "×", "Bad code", { key = "code" }) end
end)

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
	if type(saved.autoGrab) == "boolean" then Engine.autoGrab = saved.autoGrab end
	Engine.cframeWalk = false
	if type(saved.miniX) == "number" and type(saved.miniY) == "number" then
		lastMiniOffset = Vector2.new(saved.miniX, saved.miniY)
		cardOffset = lastMiniOffset
	elseif type(saved.cardX) == "number" and type(saved.cardY) == "number" then
		cardOffset = Vector2.new(saved.cardX, saved.cardY)
		lastMiniOffset = cardOffset
	else
		cardOffset = Vector2.new(0, 0)
		lastMiniOffset = Vector2.new(0, 0)
	end
	if type(saved.grabX) == "number" and type(saved.grabY) == "number" then grabOffset = Vector2.new(saved.grabX, saved.grabY) end
end

refreshBoxes()
if startScale == nil then
	startScale = (UserInputService.TouchEnabled and not UserInputService.MouseEnabled) and 1.0 or 0.85
end
if not cardOffset then cardOffset = Vector2.new(0, 0) end
LockState.on = false
guiLocked = false
if paintMiniLock then pcall(paintMiniLock) end
card.Position = UDim2.new(0.5, cardOffset.X, 0.5, cardOffset.Y)
if grabOffset then grabBar.Position = UDim2.new(0.5, grabOffset.X, 0.8, grabOffset.Y) end

setScale(startScale)
applyActive() refreshKey() paintAuto() applyCarry()
if grabToggle then grabToggle.set(Engine.autoGrab, false) end

grabGui.Enabled = false
paintToggles()
syncHeight(false)
Engine.streamer = false streamerOn = false

setMinimized(false)

-- ============================================================
-- VICTORY / DEFEAT / ROUND DETECTOR
-- ============================================================
local WIN_KEYWORD        = "won the duel"
local LOSE_KEYWORD       = "lost the duel"
local WIN_ROUND_KEYWORDS = {
	"won the round", "won this round", "won a round",
	"win the round", "win this round", "win a round",
	"wins the round", "wins this round", "wins a round",
}
local WIN_MESSAGE        = "@ Vallowt buyer won the duel!"
local LOSE_MESSAGE       = "@ Vallowt buyer lose!"
local WIN_ROUND_MESSAGE  = "@ Vallowt buyer win this round!"
local ROUND_LOSE_MESSAGE = "@ Vallowt buyer lose this round!"
local RESULT_MIN_SIZE    = 30
local RESULT_MAX_SIZE    = 48

local victoryHandled       = setmetatable({}, { __mode = "k" })
local origTextSizes        = setmetatable({}, { __mode = "k" })
local hookedVictoryObjs    = setmetatable({}, { __mode = "k" })
local hookedVictoryRoots   = setmetatable({}, { __mode = "k" })
local victoryToastLastTime = 0
local VICTORY_TOAST_COOLDOWN = 5

local function hasWinKeyword(text)
	if typeof(text) ~= "string" then return false end
	return string.find(string.lower(text), string.lower(WIN_KEYWORD), 1, true) ~= nil
end
local function hasLoseKeyword(text)
	if typeof(text) ~= "string" then return false end
	return string.find(string.lower(text), string.lower(LOSE_KEYWORD), 1, true) ~= nil
end
local function hasRoundKeyword(text)
	if typeof(text) ~= "string" then return false end
	local lower = string.lower(text)
	for _, kw in ipairs(WIN_ROUND_KEYWORDS) do
		if string.find(lower, string.lower(kw), 1, true) then return true end
	end
	return false
end
local function isLocalPlayerWin(text)
	if typeof(text) ~= "string" then return false end
	local lower = string.lower(text)
	local uname = (LocalPlayer and LocalPlayer.Name) or ""
	if uname ~= "" and string.find(text, uname, 1, true) then return true end
	local okD, disp = pcall(function() return LocalPlayer.DisplayName end)
	if okD and type(disp) == "string" and disp ~= "" and string.find(text, disp, 1, true) then return true end
	if string.find(lower, "you won", 1, true)
		or string.find(lower, "you win", 1, true)
		or string.find(lower, "you've won", 1, true) then
		return true
	end
	return false
end
local function addResultGradient(label, isWin)
	local old = label:FindFirstChild("VictoryGradient")
	if old then pcall(function() old:Destroy() end) end
	pcall(function()
		local gr = Instance.new("UIGradient")
		gr.Name = "VictoryGradient"
		if isWin then
			gr.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0.00, Color3.fromRGB(120, 210, 255)),
				ColorSequenceKeypoint.new(0.50, Color3.fromRGB(50, 130, 255)),
				ColorSequenceKeypoint.new(1.00, Color3.fromRGB(20, 70, 190)),
			})
		else
			gr.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 160, 160)),
				ColorSequenceKeypoint.new(0.50, Color3.fromRGB(255, 80, 80)),
				ColorSequenceKeypoint.new(1.00, Color3.fromRGB(180, 40, 40)),
			})
		end
		gr.Rotation = 90
		gr.Parent = label
	end)
end
local function triggerResultToast(toastText, isWin)
	if not toast then return end
	local now = os.clock()
	if now - victoryToastLastTime < VICTORY_TOAST_COOLDOWN then return end
	victoryToastLastTime = now
	pcall(function()
		toast(isWin and "ok" or "alarm", isWin and "✓" or "×", toastText or "", { key = "result" })
	end)
end
local function applyResult(obj, mode)
	victoryHandled[obj] = true
	pcall(function()
		local newText, isWin, toastText
		if mode == "round_win" then
			newText = WIN_ROUND_MESSAGE isWin = true toastText = "Round won"
		elseif mode == "round_lose" then
			newText = ROUND_LOSE_MESSAGE isWin = false toastText = "Round lost"
		elseif mode == "duel_win" then
			newText = WIN_MESSAGE isWin = true toastText = "Duel won"
		else
			newText = LOSE_MESSAGE isWin = false toastText = "Duel lost"
		end
		obj.Text = newText
		pcall(function() obj.TextColor3 = Color3.fromRGB(255, 255, 255) end)
		addResultGradient(obj, isWin)
		pcall(function()
			obj.TextScaled = false
			obj.TextWrapped = false
			if not origTextSizes[obj] then origTextSizes[obj] = obj.TextSize or 14 end
			local newSize = origTextSizes[obj] * 2
			if newSize < RESULT_MIN_SIZE then newSize = RESULT_MIN_SIZE end
			if newSize > RESULT_MAX_SIZE then newSize = RESULT_MAX_SIZE end
			obj.TextSize = newSize
		end)
		triggerResultToast(toastText, isWin)
	end)
end
local function checkVictoryText(obj)
	local okCls, ok = pcall(function()
		return obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox")
	end)
	if not okCls or not ok then return end
	local okTxt, txt = pcall(function() return obj.Text end)
	if not okTxt or type(txt) ~= "string" then return end
	if victoryHandled[obj] then
		if txt == WIN_MESSAGE or txt == LOSE_MESSAGE
			or txt == WIN_ROUND_MESSAGE or txt == ROUND_LOSE_MESSAGE then return end
		victoryHandled[obj] = nil
	end
	if hasRoundKeyword(txt) then
		if isLocalPlayerWin(txt) then applyResult(obj, "round_win")
		else applyResult(obj, "round_lose") end
		return
	end
	if hasWinKeyword(txt) then
		if isLocalPlayerWin(txt) then applyResult(obj, "duel_win")
		else applyResult(obj, "duel_lose") end
		return
	end
	if hasLoseKeyword(txt) then
		applyResult(obj, "duel_lose")
		return
	end
end
local function hookVictoryObject(obj)
	if not obj or hookedVictoryObjs[obj] then return end
	local okCls, isText = pcall(function()
		return obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox")
	end)
	if not okCls or not isText then return end
	hookedVictoryObjs[obj] = true
	pcall(function()
		obj:GetPropertyChangedSignal("Text"):Connect(function()
			pcall(checkVictoryText, obj)
		end)
	end)
	pcall(checkVictoryText, obj)
end
local function hookVictoryRoot(root)
	if not root or hookedVictoryRoots[root] then return end
	hookedVictoryRoots[root] = true
	pcall(function()
		root.DescendantAdded:Connect(function(obj)
			pcall(hookVictoryObject, obj)
		end)
		for _, obj in ipairs(root:GetDescendants()) do
			pcall(hookVictoryObject, obj)
		end
	end)
end
local function hookAllVictoryRoots()
	local okPg, pg = pcall(function() return LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui") end)
	if okPg and pg then hookVictoryRoot(pg) end
	if CoreGuiService then hookVictoryRoot(CoreGuiService) end
	local okPl, players = pcall(function() return Players:GetPlayers() end)
	if okPl and players then
		for _, plr in ipairs(players) do
			local okChar, char = pcall(function() return plr.Character end)
			if okChar and char then hookVictoryRoot(char) end
		end
	end
end
local function hookPlayerCharacter(plr)
	if not plr then return end
	pcall(function()
		plr.CharacterAdded:Connect(function(char)
			task.defer(function() hookVictoryRoot(char) end)
		end)
		local char = plr.Character
		if char then hookVictoryRoot(char) end
	end)
end
if LocalPlayer then hookPlayerCharacter(LocalPlayer) end
Players.PlayerAdded:Connect(hookPlayerCharacter)
pcall(function()
	for _, plr in ipairs(Players:GetPlayers()) do hookPlayerCharacter(plr) end
end)
task.spawn(function()
	task.wait(0.5)
	hookAllVictoryRoots()
	while screenGui and screenGui.Parent do
		task.wait(2)
		hookAllVictoryRoots()
	end
end)

task.defer(function()
	RunService.Heartbeat:Wait()
	syncHeight(false)
	pcall(function() clampCardOnScreen(CARD_W, expandedHeight()) end)
	suppressSaveToast = false
end)