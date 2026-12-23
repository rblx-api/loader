-- ============================================================
-- UI  (FIBER components · ELITE PACKET LAGGER)
-- ============================================================
-- Layout:
--   ┌─────────────────────────────┐
--   │ [LOCK]  ELITE PACKET LAGGER [+]│
--   │        [   ACTIVATE   ]     │
--   └─────────────────────────────┘
--            (expandible con "+")
--   ┌─────────────────────────────┐
--   │  POWER / DELAY  ·  AUTOMATION│
--   │  SETTINGS  ·  KEYBIND        │
--   └─────────────────────────────┘

local TweenService = game:GetService("TweenService")
local CoreGuiService = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")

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
-- 1 · palette (negro / blanco / rojo)
----------------------------------------------------------------------
local L = {
	bg         = Color3.fromRGB(6, 6, 8),
	bg2        = Color3.fromRGB(16, 16, 20),
	card       = Color3.fromRGB(11, 11, 14),
	cardStroke = Color3.fromRGB(255, 40, 55),
	ctrl       = Color3.fromRGB(28, 28, 34),
	ctrlHi     = Color3.fromRGB(52, 52, 62),
	field      = Color3.fromRGB(4, 4, 6),
	fieldStroke= Color3.fromRGB(190, 28, 40),
	hair       = Color3.fromRGB(120, 26, 36),
	track      = Color3.fromRGB(60, 28, 34),
	on         = Color3.fromRGB(248, 248, 250),
	accent     = Color3.fromRGB(255, 44, 58),
	accentDeep = Color3.fromRGB(180, 14, 28),
	knobOff    = Color3.fromRGB(185, 185, 192),
	knobOn     = Color3.fromRGB(18, 18, 22),
	text       = Color3.fromRGB(248, 248, 250),
	textDim    = Color3.fromRGB(214, 164, 170),
	textMuted  = Color3.fromRGB(148, 148, 158),
	off        = Color3.fromRGB(78, 78, 84),
	good       = Color3.fromRGB(80, 210, 120),
	bad        = Color3.fromRGB(235, 70, 70),
	warn       = Color3.fromRGB(240, 190, 90),
	info       = Color3.fromRGB(120, 170, 250),
	white      = Color3.new(1, 1, 1),
	black      = Color3.new(0, 0, 0),
}

local CARD_W   = 270
local MAIN_H   = 110
local CONFIG_H = 360
local GAP      = 6
local R_CARD   = 14
local R_CTRL   = 9
local R_FIELD  = 6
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
local function grad(parent, c0, c1, rot)
	if parent:IsA("GuiObject") then parent.BackgroundColor3 = L.white end
	return make("UIGradient", { Color = (typeof(c0) == "ColorSequence") and c0 or ColorSequence.new(c0, c1 or c0), Rotation = rot or 90, Parent = parent })
end
local function scaleOf(parent, v)
	return make("UIScale", { Scale = v or 1, Parent = parent })
end

local function surface(host, radius, c0, c1, strokeCol, strokeTr)
	corner(host, radius)
	grad(host, c0, c1 or c0, 90)
	return stroke(host, strokeCol or L.hair, strokeTr == nil and 0.35 or strokeTr, 1.2)
end

local function pressFeedback(btn, sc, opt)
	opt = opt or {}
	local touch = UserInputService.TouchEnabled and not UserInputService.MouseEnabled
	local up = touch and 1 or (opt.hover or 1.04)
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

-- Sombras 3D para botones (fondo negro offset)
local function addShadow(parent, radius)
	local sh = make("Frame", {
		Size = UDim2.new(1, 0, 1, 0),
		Position = UDim2.new(0, 3, 0, 4),
		BackgroundColor3 = L.black,
		BackgroundTransparency = 0.55,
		ZIndex = parent.ZIndex - 1,
		Parent = parent.Parent,
	})
	corner(sh, radius or R_CTRL)
	return sh
end

-- Brillo deslizante (shine) que recorre toda la GUI
local function addShine(parent, opts)
	opts = opts or {}
	local speed  = opts.speed  or 2.0
	local pause  = opts.pause  or 2.4
	local width  = opts.width  or 40
	local trans  = opts.trans  or 0.82
	local shine = make("Frame", {
		Size = UDim2.new(0, width, 1, 0),
		Position = UDim2.new(-0.2, 0, 0, 0),
		BackgroundColor3 = L.white,
		BackgroundTransparency = trans,
		Rotation = 18,
		ZIndex = opts.zindex or 20,
		Parent = parent,
	})
	corner(shine, 3)
	make("UIGradient", {
		Color = ColorSequence.new(L.white),
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.5, 0.55),
			NumberSequenceKeypoint.new(1, 1),
		}),
		Parent = shine,
	})
	task.spawn(function()
		while parent and parent.Parent do
			shine.Position = UDim2.new(-0.2, 0, 0, 0)
			TweenService:Create(shine, TweenInfo.new(speed, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
				Position = UDim2.new(1.2, 0, 0, 0)
			}):Play()
			task.wait(speed + pause)
		end
	end)
end

-- Puntos blancos flotantes (partículas ambientales)
local function addDots(parent, count)
	count = count or 8
	for _ = 1, count do
		local sz = math.random(2, 4)
		local dot = make("Frame", {
			Size = UDim2.fromOffset(sz, sz),
			BackgroundColor3 = L.white,
			BackgroundTransparency = 0.35 + math.random() * 0.35,
			Position = UDim2.new(math.random(), 0, math.random(), 0),
			ZIndex = 3,
			Parent = parent,
		})
		corner(dot, R_FULL)
		task.spawn(function()
			while dot and dot.Parent do
				local np = UDim2.new(math.random(), 0, math.random(), 0)
				local nt = 0.4 + math.random() * 0.4
				TweenService:Create(dot, TweenInfo.new(2.6 + math.random() * 2.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
					Position = np,
					BackgroundTransparency = nt,
				}):Play()
				task.wait(2.8 + math.random() * 2)
			end
		end)
	end
end

----------------------------------------------------------------------
-- 5 · engine state / globals
----------------------------------------------------------------------
local WALK_STUDS, WALK_CARRY_STUDS, WALK_DELAY = 7, 5, 0.1
local DELAY_MIN, DELAY_MAX = 0.01, 10
local POWER_MIN, POWER_MAX = 100000, 50000000

local keybinds  = { activate = Enum.KeyCode.RightShift }
local capturing = nil
local guiScale  = 1.0
local locked    = false
local configExpanded = false
local SAVE_PATH = "resselmy_dns_config.json"

local function keyFromName(name, fallback)
	local ok, kc = pcall(function() return Enum.KeyCode[name] end)
	if ok and typeof(kc) == "EnumItem" then return kc end
	return fallback
end
local function stealingNow()
	return LocalPlayer ~= nil and LocalPlayer:GetAttribute("Stealing") == true
end
local function charParts()
	local ch = LocalPlayer and LocalPlayer.Character
	if not ch then return nil, nil end
	local root = ch:FindFirstChild("HumanoidRootPart") or ch:FindFirstChild("UpperTorso") or ch:FindFirstChild("Torso")
	return ch:FindFirstChildOfClass("Humanoid"), root
end

----------------------------------------------------------------------
-- 6 · screen gui + name rotation
----------------------------------------------------------------------
local screenGui = make("ScreenGui", {
	Name = randName(),
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	IgnoreGuiInset = true,
	DisplayOrder = 9999,
	Parent = hostGui(),
})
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
-- 7 · toasts
----------------------------------------------------------------------
local TOAST_W, TOAST_H, TOAST_MAX = 250, 40, 3
local TOAST_DWELL, ALARM_DWELL = 2.2, 4.5
local TONE = { ok = L.good, warn = L.warn, alarm = L.bad, info = L.info }

local toastHost = make("Frame", {
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 14),
	Size = UDim2.new(0, TOAST_W, 0, 160),
	BackgroundTransparency = 1,
	ZIndex = 400,
	Parent = screenGui,
})
make("UIListLayout", {
	FillDirection = Enum.FillDirection.Vertical,
	SortOrder = Enum.SortOrder.LayoutOrder,
	HorizontalAlignment = Enum.HorizontalAlignment.Center,
	Padding = UDim.new(0, 8),
	Parent = toastHost,
})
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
local function closeByKey(key)
	for _, e in ipairs(table.clone(liveToasts)) do if e.key == key then closeToast(e) end end
end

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
	local frame = make("Frame", {
		Size = UDim2.new(0, TOAST_W, 0, TOAST_H),
		BackgroundTransparency = 1,
		LayoutOrder = -toastSeq,
		ZIndex = 410,
		Parent = toastHost,
	})
	local panel = make("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = L.card,
		BackgroundTransparency = 0.02,
		ClipsDescendants = true,
		ZIndex = 411,
		Parent = frame,
	})
	corner(panel, 10)
	grad(panel, L.bg2, L.card, 90)
	local border = stroke(panel, col, 0.15, 1.2)
	local cap = make("Frame", {
		Size = UDim2.new(0, 4, 1, 0),
		BackgroundColor3 = col,
		ZIndex = 413,
		Parent = panel,
	})
	corner(cap, UDim.new(0, 2))
	local inner = make("Frame", {
		Size = UDim2.fromScale(1, 1),
		Position = UDim2.new(0, 0, 0, -10),
		BackgroundTransparency = 1,
		ZIndex = 414,
		Parent = panel,
	})
	local glyphLbl = make("TextLabel", {
		Position = UDim2.new(0, 14, 0, 0),
		Size = UDim2.new(0, 18, 1, 0),
		BackgroundTransparency = 1,
		Text = glyph,
		TextColor3 = col,
		TextSize = 16,
		TextXAlignment = Enum.TextXAlignment.Center,
		ZIndex = 415,
		Parent = inner,
		_font = FONT.heavy,
	})
	local textLbl = make("TextLabel", {
		Position = UDim2.new(0, 38, 0, 0),
		Size = UDim2.new(1, -48, 1, 0),
		BackgroundTransparency = 1,
		Text = text,
		TextColor3 = L.text,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 415,
		Parent = inner,
		_font = FONT.bold,
	})
	local hit = make("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 416, Parent = panel })
	local entry = {
		frame = frame, panel = panel, inner = inner, glyph = glyphLbl, label = textLbl,
		border = border, cap = cap, key = opts.key, stamp = os.clock(),
		closing = false, dwell = opts.dwell,
	}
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
-- 8 · CONTENEDOR principal + mainCard + configPanel
----------------------------------------------------------------------

-- Contenedor invisible que agrupa mainCard + configPanel.
-- Anclado arriba-centro para que al expandir, crezca hacia abajo.
local container = make("Frame", {
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0.28, 0),
	Size = UDim2.fromOffset(CARD_W, MAIN_H),
	BackgroundTransparency = 1,
	Parent = screenGui,
})
local containerScale = scaleOf(container, 1)

-- ───────────── MAIN CARD (compacta, siempre visible) ─────────────
local mainCard = make("Frame", {
	Size = UDim2.fromOffset(CARD_W, MAIN_H),
	Position = UDim2.fromOffset(0, 0),
	BackgroundColor3 = L.card,
	ClipsDescendants = true,
	Parent = container,
})
surface(mainCard, R_CARD, L.bg2, L.card, L.cardStroke, 0.05)
addDots(mainCard, 7)
addShine(mainCard, { speed = 2.2, pause = 2.6, width = 46, trans = 0.82, zindex = 20 })

-- Drag handle transparente sobre el top del mainCard (detrás de botones)
local dragHandle = make("Frame", {
	Size = UDim2.new(1, 0, 0, 46),
	Position = UDim2.fromOffset(0, 0),
	BackgroundTransparency = 1,
	Active = true,
	ZIndex = 4,
	Parent = mainCard,
})

-- Title: dos líneas (ELITE rojo / PACKET LAGGER blanco)
local title1 = make("TextLabel", {
	Position = UDim2.new(0, 0, 0, 8),
	Size = UDim2.new(1, 0, 0, 16),
	BackgroundTransparency = 1,
	Text = "ELITE",
	TextColor3 = L.accent,
	TextSize = 13,
	TextXAlignment = Enum.TextXAlignment.Center,
	TextYAlignment = Enum.TextYAlignment.Center,
	ZIndex = 3,
	Parent = mainCard,
	_font = FONT.display,
})
local title2 = make("TextLabel", {
	Position = UDim2.new(0, 0, 0, 22),
	Size = UDim2.new(1, 0, 0, 22),
	BackgroundTransparency = 1,
	Text = "PACKET LAGGER",
	TextColor3 = L.text,
	TextSize = 18,
	TextXAlignment = Enum.TextXAlignment.Center,
	TextYAlignment = Enum.TextYAlignment.Center,
	ZIndex = 3,
	Parent = mainCard,
	_font = FONT.heavy,
})

-- Botón LOCK/UNLOCK (texto, arriba-izquierda)
local lockBtn = make("TextButton", {
	Position = UDim2.new(0, 8, 0, 8),
	Size = UDim2.fromOffset(46, 22),
	BackgroundColor3 = L.ctrl,
	Text = "LOCK",
	TextColor3 = L.textDim,
	TextSize = 10,
	TextXAlignment = Enum.TextXAlignment.Center,
	TextYAlignment = Enum.TextYAlignment.Center,
	ZIndex = 6,
	Parent = mainCard,
	_font = FONT.heavy,
})
corner(lockBtn, 6)
local lockStroke = stroke(lockBtn, L.hair, 0.2, 1)
local lockScale = scaleOf(lockBtn, 1)
pressFeedback(lockBtn, lockScale, { hover = 1.06, press = 0.92 })

-- Botón "+" (expandir, arriba-derecha)
local plusBtn = make("TextButton", {
	Position = UDim2.new(1, -34, 0, 8),
	Size = UDim2.fromOffset(26, 22),
	BackgroundColor3 = L.accent,
	Text = "+",
	TextColor3 = L.white,
	TextSize = 16,
	TextXAlignment = Enum.TextXAlignment.Center,
	TextYAlignment = Enum.TextYAlignment.Center,
	ZIndex = 6,
	Parent = mainCard,
	_font = FONT.heavy,
})
corner(plusBtn, 6)
stroke(plusBtn, L.accentDeep, 0.1, 1.2)
local plusScale = scaleOf(plusBtn, 1)
pressFeedback(plusBtn, plusScale, { hover = 1.08, press = 0.9 })

-- Botón ACTIVATE (grande, abajo)
local activateBtn = make("TextButton", {
	Position = UDim2.new(0, 10, 0, 52),
	Size = UDim2.new(1, -20, 0, 50),
	BackgroundColor3 = L.accent,
	Text = "ACTIVATE",
	TextColor3 = L.white,
	TextSize = 17,
	TextXAlignment = Enum.TextXAlignment.Center,
	TextYAlignment = Enum.TextYAlignment.Center,
	ZIndex = 6,
	Parent = mainCard,
	_font = FONT.heavy,
})
corner(activateBtn, R_CTRL)
local actStroke = stroke(activateBtn, L.accentDeep, 0.05, 1.4)
addShadow(activateBtn, R_CTRL)
local actScale = scaleOf(activateBtn, 1)
pressFeedback(activateBtn, actScale, { hover = 1.02, press = 0.96 })
-- Brillo deslizante en el botón ACTIVATE
addShine(activateBtn, { speed = 1.6, pause = 1.8, width = 30, trans = 0.78, zindex = 7 })

-- ───────────── CONFIG PANEL (expandible) ─────────────
local configPanel = make("Frame", {
	Position = UDim2.new(0, 0, 0, MAIN_H + GAP),
	Size = UDim2.fromOffset(CARD_W, 0),  -- colapsado
	BackgroundColor3 = L.card,
	ClipsDescendants = true,
	Parent = container,
})
surface(configPanel, R_CARD, L.bg2, L.card, L.cardStroke, 0.05)
addDots(configPanel, 6)
addShine(configPanel, { speed = 2.6, pause = 3.0, width = 44, trans = 0.85, zindex = 20 })

-- Contenido interior (se coloca dentro, con layout vertical)
local configBody = make("Frame", {
	Size = UDim2.new(1, -20, 0, CONFIG_H - 8),
	Position = UDim2.fromOffset(10, 6),
	BackgroundTransparency = 1,
	Parent = configPanel,
})
make("UIListLayout", {
	FillDirection = Enum.FillDirection.Vertical,
	SortOrder = Enum.SortOrder.LayoutOrder,
	Padding = UDim.new(0, 4),
	Parent = configBody,
})

----------------------------------------------------------------------
-- 9 · helpers de controles (field, toggle, keybind, scale)
----------------------------------------------------------------------

local function sectionLabel(text, order)
	local lbl = make("TextLabel", {
		Size = UDim2.new(1, 0, 0, 18),
		BackgroundTransparency = 1,
		Text = text,
		TextColor3 = L.accent,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Bottom,
		LayoutOrder = order,
		Parent = configBody,
		_font = FONT.heavy,
	})
	return lbl
end

-- Fila con label izquierda + campo numérico derecha
local function numberRow(label, order, get, set, min, max)
	local row = make("Frame", {
		Size = UDim2.new(1, 0, 0, 40),
		BackgroundColor3 = L.ctrl,
		BackgroundTransparency = 0.35,
		LayoutOrder = order,
		Parent = configBody,
	})
	corner(row, R_CTRL)
	stroke(row, L.hair, 0.55, 1)

	make("TextLabel", {
		Position = UDim2.new(0, 10, 0, 0),
		Size = UDim2.new(0, 80, 1, 0),
		BackgroundTransparency = 1,
		Text = label,
		TextColor3 = L.text,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		Parent = row,
		_font = FONT.bold,
	})

	local field = make("TextBox", {
		Position = UDim2.new(1, -110, 0, 6),
		Size = UDim2.fromOffset(96, 28),
		BackgroundColor3 = L.field,
		Text = tostring(get()),
		TextColor3 = L.text,
		TextSize = 12,
		PlaceholderText = "value",
		PlaceholderColor3 = L.textMuted,
		ClearTextOnFocus = false,
		TextXAlignment = Enum.TextXAlignment.Center,
		TextYAlignment = Enum.TextYAlignment.Center,
		Parent = row,
		_font = FONT.numBold,
	})
	corner(field, R_FIELD)
	stroke(field, L.fieldStroke, 0.35, 1)

	local focused = false
	field.Focused:Connect(function() focused = true stroke(field, L.accent, 0.1, 1.4) end)
	field.FocusLost:Connect(function()
		focused = false
		stroke(field, L.fieldStroke, 0.35, 1)
		local num = tonumber(field.Text)
		if num then
			num = math.clamp(num, min, max)
			set(num)
			field.Text = tostring(num)
		else
			field.Text = tostring(get())
		end
	end)

	return field
end

-- Fila con label + toggle
local function toggleRow(label, order, get, set)
	local row = make("Frame", {
		Size = UDim2.new(1, 0, 0, 40),
		BackgroundColor3 = L.ctrl,
		BackgroundTransparency = 0.35,
		LayoutOrder = order,
		Parent = configBody,
	})
	corner(row, R_CTRL)
	stroke(row, L.hair, 0.55, 1)

	make("TextLabel", {
		Position = UDim2.new(0, 10, 0, 0),
		Size = UDim2.new(0, 140, 1, 0),
		BackgroundTransparency = 1,
		Text = label,
		TextColor3 = L.text,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		Parent = row,
		_font = FONT.bold,
	})

	local btn = make("TextButton", {
		Position = UDim2.new(1, -56, 0.5, 0),
		AnchorPoint = Vector2.new(1, 0.5),
		Size = UDim2.fromOffset(46, 24),
		BackgroundColor3 = L.field,
		Text = "",
		Parent = row,
	})
	corner(btn, R_FULL)
	local bs = stroke(btn, L.fieldStroke, 0.35, 1)

	local knob = make("Frame", {
		Size = UDim2.fromOffset(18, 18),
		Position = UDim2.new(0, 3, 0.5, 0),
		AnchorPoint = Vector2.new(0, 0.5),
		BackgroundColor3 = L.knobOff,
		Parent = btn,
	})
	corner(knob, R_FULL)

	local on = get() and true or false
	local function apply()
		if on then
			spring(knob, "snappy", { Position = UDim2.new(1, -21, 0.5, 0), BackgroundColor3 = L.knobOn })
			btn.BackgroundColor3 = L.accent
			bs.Color = L.accentDeep
		else
			spring(knob, "snappy", { Position = UDim2.new(0, 3, 0.5, 0), BackgroundColor3 = L.knobOff })
			btn.BackgroundColor3 = L.field
			bs.Color = L.fieldStroke
		end
	end
	apply()

	btn.MouseButton1Click:Connect(function()
		on = not on
		set(on)
		apply()
	end)
	return btn
end

-- Fila keybind
local function keybindRow(order)
	local row = make("Frame", {
		Size = UDim2.new(1, 0, 0, 40),
		BackgroundColor3 = L.ctrl,
		BackgroundTransparency = 0.35,
		LayoutOrder = order,
		Parent = configBody,
	})
	corner(row, R_CTRL)
	stroke(row, L.hair, 0.55, 1)

	make("TextLabel", {
		Position = UDim2.new(0, 10, 0, 0),
		Size = UDim2.new(0, 100, 1, 0),
		BackgroundTransparency = 1,
		Text = "KEYBIND",
		TextColor3 = L.text,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		Parent = row,
		_font = FONT.bold,
	})

	local btn = make("TextButton", {
		Position = UDim2.new(1, -110, 0, 6),
		Size = UDim2.fromOffset(96, 28),
		BackgroundColor3 = L.field,
		Text = keybinds.activate.Name,
		TextColor3 = L.text,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Center,
		TextYAlignment = Enum.TextYAlignment.Center,
		Parent = row,
		_font = FONT.numBold,
	})
	corner(btn, R_FIELD)
	local bs = stroke(btn, L.fieldStroke, 0.35, 1)

	btn.MouseButton1Click:Connect(function()
		if capturing == "activate" then
			capturing = nil
			btn.Text = keybinds.activate.Name
			bs.Color = L.fieldStroke
			return
		end
		capturing = "activate"
		btn.Text = "press a key..."
		bs.Color = L.accent
	end)

	return btn
end

-- Fila scale con -/+ 
local function scaleRow(order)
	local row = make("Frame", {
		Size = UDim2.new(1, 0, 0, 40),
		BackgroundColor3 = L.ctrl,
		BackgroundTransparency = 0.35,
		LayoutOrder = order,
		Parent = configBody,
	})
	corner(row, R_CTRL)
	stroke(row, L.hair, 0.55, 1)

	make("TextLabel", {
		Position = UDim2.new(0, 10, 0, 0),
		Size = UDim2.new(0, 100, 1, 0),
		BackgroundTransparency = 1,
		Text = "UI SCALE",
		TextColor3 = L.text,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		Parent = row,
		_font = FONT.bold,
	})

	local valLbl = make("TextLabel", {
		Position = UDim2.new(1, -100, 0, 0),
		Size = UDim2.fromOffset(42, 40),
		BackgroundTransparency = 1,
		Text = string.format("%.2f", guiScale),
		TextColor3 = L.text,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Center,
		TextYAlignment = Enum.TextYAlignment.Center,
		Parent = row,
		_font = FONT.numBold,
	})

	local function mkBtn(txt, offx)
		local b = make("TextButton", {
			Position = UDim2.new(1, offx, 0.5, 0),
			AnchorPoint = Vector2.new(1, 0.5),
			Size = UDim2.fromOffset(22, 22),
			BackgroundColor3 = L.ctrlHi,
			Text = txt,
			TextColor3 = L.text,
			TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			Parent = row,
			_font = FONT.heavy,
		})
		corner(b, 6)
		stroke(b, L.hair, 0.4, 1)
		return b
	end
	local minus = mkBtn("−", -4)
	local plus  = mkBtn("+", -30)

	local function apply()
		valLbl.Text = string.format("%.2f", guiScale)
		spring(containerScale, "snappy", { Scale = guiScale })
		spring(toastScale, "snappy", { Scale = guiScale })
	end
	minus.MouseButton1Click:Connect(function()
		guiScale = math.clamp(guiScale - 0.05, 0.5, 2.0)
		apply()
	end)
	plus.MouseButton1Click:Connect(function()
		guiScale = math.clamp(guiScale + 0.05, 0.5, 2.0)
		apply()
	end)
	return valLbl
end

----------------------------------------------------------------------
-- 10 · construir contenido del config panel
----------------------------------------------------------------------

local order = 0
local function nextOrder() order += 1 return order end

sectionLabel("POWER / DELAY", nextOrder())
numberRow("POWER", nextOrder(),
	function() return Engine.power end,
	function(v)
		Engine.customPower = v
		if not Engine.carry then Engine.power = v end
	end,
	POWER_MIN, POWER_MAX)
numberRow("DELAY", nextOrder(),
	function() return Engine.delay end,
	function(v)
		Engine.custom = v
		if not Engine.carry then Engine.delay = v end
	end,
	DELAY_MIN, DELAY_MAX)

sectionLabel("AUTOMATION", nextOrder())
toggleRow("STREAMER MODE", nextOrder(),
	function() return Engine.streamer end,
	function(v) Engine.streamer = v end)
toggleRow("CFRAME WALK", nextOrder(),
	function() return Engine.cframeWalk end,
	function(v) Engine.cframeWalk = v end)
toggleRow("AUTO SWITCH ON CARRY", nextOrder(),
	function() return Engine.autoCarry end,
	function(v) Engine.autoCarry = v end)

sectionLabel("SETTINGS", nextOrder())
keybindRow(nextOrder())
scaleRow(nextOrder())

----------------------------------------------------------------------
-- 11 · EXPAND / COLLAPSE con animación
----------------------------------------------------------------------
local function setExpanded(expanded)
	if configExpanded == expanded then return end
	configExpanded = expanded
	local targetConfigH = expanded and CONFIG_H or 0
	local targetContH   = expanded and (MAIN_H + GAP + CONFIG_H) or MAIN_H
	local style = expanded and Enum.EasingStyle.Quad or Enum.EasingStyle.Quad
	local dir   = expanded and Enum.EasingDirection.Out or Enum.EasingDirection.In
	local info  = TweenInfo.new(0.28, style, dir)
	TweenService:Create(configPanel, info, { Size = UDim2.fromOffset(CARD_W, targetConfigH) }):Play()
	TweenService:Create(container,   info, { Size = UDim2.fromOffset(CARD_W, targetContH) }):Play()
	plusBtn.Text = expanded and "−" or "+"
	-- micro-feedback
	spring(plusBtn, "bouncy", { Scale = 1 })
end

plusBtn.MouseButton1Click:Connect(function()
	setExpanded(not configExpanded)
end)

----------------------------------------------------------------------
-- 12 · LOCK / UNLOCK (texto, bloquea el arrastre)
----------------------------------------------------------------------
local function applyLock()
	lockBtn.Text = locked and "UNLOCK" or "LOCK"
	if locked then
		lockBtn.BackgroundColor3 = L.accent
		lockBtn.TextColor3 = L.white
		lockStroke.Color = L.accentDeep
	else
		lockBtn.BackgroundColor3 = L.ctrl
		lockBtn.TextColor3 = L.textDim
		lockStroke.Color = L.hair
	end
end
applyLock()

lockBtn.MouseButton1Click:Connect(function()
	locked = not locked
	applyLock()
	toast(locked and "warn" or "ok", locked and "!" or "✓",
		locked and "GUI bloqueada" or "GUI desbloqueada",
		{ key = "lock" })
end)

----------------------------------------------------------------------
-- 13 · DRAG (solo si no está bloqueado)
----------------------------------------------------------------------
local dragging, dragStart, dragStartPos = false, nil, nil
dragHandle.InputBegan:Connect(function(input)
	if locked then return end
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		dragStartPos = container.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)
UserInputService.InputChanged:Connect(function(input)
	if not dragging or locked then return end
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		local delta = input.Position - dragStart
		container.Position = UDim2.new(
			dragStartPos.X.Scale, dragStartPos.X.Offset + delta.X,
			dragStartPos.Y.Scale, dragStartPos.Y.Offset + delta.Y
		)
	end
end)

----------------------------------------------------------------------
-- 14 · ACTIVATE / Engine hookup
----------------------------------------------------------------------
local function refreshActivate()
	if Engine.running then
		activateBtn.Text = "DEACTIVATE"
		activateBtn.BackgroundColor3 = L.good
		actStroke.Color = Color3.fromRGB(56, 170, 92)
	else
		activateBtn.Text = "ACTIVATE"
		activateBtn.BackgroundColor3 = L.accent
		actStroke.Color = L.accentDeep
	end
end

activateBtn.MouseButton1Click:Connect(function()
	if Engine.running then
		Engine.stop()
		toast("ok", "■", "Lagger detenido", { key = "act" })
	else
		Engine.power = Engine.carry and Engine.carryPower or Engine.customPower
		Engine.delay = Engine.carry and Engine.carryDelay or Engine.custom
		Engine.start()
		toast("alarm", "▶", "Lagger activo", { key = "act" })
	end
	refreshActivate()
end)
refreshActivate()

----------------------------------------------------------------------
-- 15 · KEYBIND listener (activación global)
----------------------------------------------------------------------
UserInputService.InputBegan:Connect(function(input, gpe)
	if gpe then return end
	if capturing == "activate" then
		if input.UserInputType == Enum.UserInputType.Keyboard then
			keybinds.activate = input.KeyCode
			capturing = nil
			for _, d in ipairs(configBody:GetDescendants()) do
				if d:IsA("TextButton") and d.Text == "press a key..." then
					d.Text = input.KeyCode.Name
					local s = d:FindFirstChildOfClass("UIStroke")
					if s then s.Color = L.fieldStroke end
				end
			end
		end
		return
	end
	if input.KeyCode == keybinds.activate then
		if Engine.running then
			Engine.stop()
			toast("ok", "■", "Lagger detenido (keybind)", { key = "act" })
		else
			Engine.power = Engine.carry and Engine.carryPower or Engine.customPower
			Engine.delay = Engine.carry and Engine.carryDelay or Engine.custom
			Engine.start()
			toast("alarm", "▶", "Lagger activo (keybind)", { key = "act" })
		end
		refreshActivate()
	end
end)

----------------------------------------------------------------------
-- 16 · CFRAME WALK (solo mientras lagger activo + moviéndose)
----------------------------------------------------------------------
task.spawn(function()
	while screenGui and screenGui.Parent do
		local dt = task.wait(WALK_DELAY)
		if Engine.cframeWalk and Engine.running then
			local hum, root = charParts()
			if hum and root then
				local mv = hum.MoveDirection
				if mv.Magnitude > 0.05 then
					local steps = Engine.carry and WALK_CARRY_STUDS or WALK_STUDS
					root.CFrame = root.CFrame + mv * steps
				end
			end
		end
	end
end)

----------------------------------------------------------------------
-- 17 · AUTO SWITCH ON CARRY
----------------------------------------------------------------------
task.spawn(function()
	while screenGui and screenGui.Parent do
		task.wait(0.15)
		if Engine.autoCarry then
			local steal = stealingNow()
			if steal ~= Engine.carry then
				Engine.carry = steal
				if steal then
					Engine.power = Engine.carryPower
					Engine.delay = Engine.carryDelay
					toast("info", "◆", "CARRY set aplicado", { key = "carry" })
				else
					Engine.power = Engine.customPower
					Engine.delay = Engine.custom
					toast("info", "◆", "Base set restaurado", { key = "carry" })
				end
				Engine.cacheKey = nil
			end
		end
	end
end)

----------------------------------------------------------------------
-- 18 · PERSISTENCIA (save/load)
----------------------------------------------------------------------
local function persistData()
	return {
		guiScale  = guiScale,
		locked    = locked,
		key       = keybinds.activate.Name,
		power     = Engine.customPower,
		delay     = Engine.custom,
		carryP    = Engine.carryPower,
		carryD    = Engine.carryDelay,
		streamer  = Engine.streamer,
		cframe    = Engine.cframeWalk,
		autoCarry = Engine.autoCarry,
	}
end

local function saveConfig()
	if not writefile then return end
	pcall(function()
		writefile(SAVE_PATH, HttpService:JSONEncode(persistData()))
	end)
end

local function loadConfig()
	if not readfile or not isfile then return end
	if not isfile(SAVE_PATH) then return end
	local ok, raw = pcall(readfile, SAVE_PATH)
	if not ok or not raw then return end
	local ok2, data = pcall(function() return HttpService:JSONDecode(raw) end)
	if not ok2 or type(data) ~= "table" then return end
	guiScale  = data.guiScale  or guiScale
	locked    = data.locked    or locked
	keybinds.activate = keyFromName(data.key or "RightShift", keybinds.activate)
	Engine.customPower = data.power  or Engine.customPower
	Engine.custom      = data.delay  or Engine.custom
	Engine.carryPower  = data.carryP or Engine.carryPower
	Engine.carryDelay  = data.carryD or Engine.carryDelay
	Engine.streamer    = data.streamer  or Engine.streamer
	Engine.cframeWalk  = data.cframe  or Engine.cframeWalk
	Engine.autoCarry   = data.autoCarry or Engine.autoCarry
	Engine.power = Engine.carry and Engine.carryPower or Engine.customPower
	Engine.delay = Engine.carry and Engine.carryDelay or Engine.custom
	spring(containerScale, "snappy", { Scale = guiScale })
	spring(toastScale, "snappy", { Scale = guiScale })
	applyLock()
end
loadConfig()

task.spawn(function()
	while screenGui and screenGui.Parent do
		task.wait(3)
		saveConfig()
	end
end)

----------------------------------------------------------------------
-- 19 · STREAMER MODE (oculta la GUI temporalmente con botón flotante)
----------------------------------------------------------------------
local streamerHidden = false
local streamerBtn = make("TextButton", {
	Position = UDim2.new(1, -44, 1, -44),
	Size = UDim2.fromOffset(36, 36),
	BackgroundColor3 = L.accent,
	Text = "◈",
	TextColor3 = L.white,
	TextSize = 18,
	TextXAlignment = Enum.TextXAlignment.Center,
	TextYAlignment = Enum.TextYAlignment.Center,
	Visible = false,
	ZIndex = 500,
	Parent = screenGui,
	_font = FONT.heavy,
})
corner(streamerBtn, R_FULL)
stroke(streamerBtn, L.accentDeep, 0.05, 1.4)

local function applyStreamer()
	if Engine.streamer and not streamerHidden then
		streamerHidden = true
		container.Visible = false
		streamerBtn.Visible = true
	elseif streamerHidden then
		streamerHidden = false
		container.Visible = true
		streamerBtn.Visible = false
	end
end
streamerBtn.MouseButton1Click:Connect(applyStreamer)
-- El toggle de streamer en el panel actualiza esto al instante:
toggleRow = toggleRow -- (no-op reference, el toggle setter ya escribe Engine.streamer)

task.spawn(function()
	while screenGui and screenGui.Parent do
		task.wait(0.3)
		if Engine.streamer and not streamerHidden then
			applyStreamer()
		elseif (not Engine.streamer) and streamerHidden then
			applyStreamer()
		end
	end
end)

----------------------------------------------------------------------
-- 20 · extras de feedback (fade al activar, shine en botones)
----------------------------------------------------------------------
activateBtn.MouseEnter:Connect(function()
	TweenService:Create(actStroke, TweenInfo.new(0.2), { Transparency = 0, Thickness = 2 }):Play()
end)
activateBtn.MouseLeave:Connect(function()
	TweenService:Create(actStroke, TweenInfo.new(0.2), { Transparency = 0.05, Thickness = 1.4 }):Play()
end)