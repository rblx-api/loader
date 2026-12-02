--[[
	4KT PACKET LAGGER

	Features:
	- Transparent dark blue theme with cyan accents (like the photo).
	- Mobile support: Touch draggable, scales to fit screen.
	- Minimize into a compact pill with a quick-toggle switch.
	- Keybind system.
	- CFrame Walk (ported from Violette, restyled to Visible colors).
]]

local Players           = game:GetService("Players")
local TweenService      = game:GetService("TweenService")
local UserInputService  = game:GetService("UserInputService")
local RunService        = game:GetService("RunService")
local HttpService       = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ContentProvider   = game:GetService("ContentProvider")

local player    = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("4KTPACKETLAGGER")
if old then old:Destroy() end

--------------------------------------------------------------------------
-- Config
--------------------------------------------------------------------------
local FILE = "4kt_packet_lagger.json"
local cfg = { Key = "G", Sounds = true, Collapsed = true, Locked = false, CardPos = nil, Width = 380, V = 0, Intensity = 10000, WalkStuds = 8, WalkDelay = 0.1 }
pcall(function()
	if isfile and isfile(FILE) then
		local data = HttpService:JSONDecode(readfile(FILE))
		for k in pairs(cfg) do
			if data[k] ~= nil then cfg[k] = data[k] end
		end
	end
end)
cfg.Locked = false -- siempre arranca desbloqueado para poder moverlo
if cfg.V < 2 then cfg.Width = 380 end -- migra el ancho viejo guardado
if cfg.V < 3 then cfg.CardPos = nil end -- el ancla cambio: resetea la posicion guardada
cfg.V = 3
local saveToken = 0
local function save()
	saveToken += 1
	local token = saveToken
	task.delay(0.4, function()
		if token ~= saveToken then return end
		pcall(function()
			if writefile then writefile(FILE, HttpService:JSONEncode(cfg)) end
		end)
	end)
end
local function packPos(p) return { p.X.Scale, p.X.Offset, p.Y.Scale, p.Y.Offset } end
local function unpackPos(t, fallback)
	if type(t) == "table" and #t == 4 then return UDim2.new(t[1], t[2], t[3], t[4]) end
	return fallback
end

--------------------------------------------------------------------------
-- Look (Visible Hub Theme)
--------------------------------------------------------------------------
local C = {
	Bg    = Color3.fromRGB(10, 12, 16),
	Raise = Color3.fromRGB(18, 22, 30),
	Line  = Color3.fromRGB(35, 45, 60),
	Dim   = Color3.fromRGB(120, 140, 160),
	Sub   = Color3.fromRGB(160, 180, 200),
	Text  = Color3.fromRGB(240, 245, 255),
	White = Color3.fromRGB(255, 255, 255),
	On    = Color3.fromRGB(255, 105, 180),
	On2   = Color3.fromRGB(225, 70, 150),
}
local FONT, FONT_B, FONT_K = Enum.Font.Gotham, Enum.Font.GothamMedium, Enum.Font.FredokaOne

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
local function round() return new("UICorner", { CornerRadius = UDim.new(1, 0) }) end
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

local KEYNAMES = {
	LeftShift = "L-Shift", RightShift = "R-Shift", LeftControl = "L-Ctrl", RightControl = "R-Ctrl",
	LeftAlt = "L-Alt", RightAlt = "R-Alt", Return = "Enter", Backspace = "Bksp", Space = "Space",
	CapsLock = "Caps", Tab = "Tab",
	ButtonA = "A", ButtonB = "B", ButtonX = "X", ButtonY = "Y",
	ButtonL1 = "L1", ButtonR1 = "R1", ButtonL2 = "L2", ButtonR2 = "R2",
	ButtonL3 = "L3", ButtonR3 = "R3", ButtonStart = "Start", ButtonSelect = "Select",
	DPadUp = "D-Up", DPadDown = "D-Down", DPadLeft = "D-Left", DPadRight = "D-Right",
}

--------------------------------------------------------------------------
-- Sound effects disabled
local gui = new("ScreenGui", {
	Name = "4KTPACKETLAGGER", ResetOnSpawn = false, IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 100, Parent = playerGui,
})
local function play(name, pitch) return end

-- State
--------------------------------------------------------------------------
local active = false
local activeSince = 0
local hooks = {}
local setActive

local touchOnly = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
local W, H = math.clamp(tonumber(cfg.Width) or 380, 320, 900), 650
local MINI_W, MINI_H = 290, 150

--------------------------------------------------------------------------
-- The window
--------------------------------------------------------------------------
local card = new("Frame", {
	-- Ancla ARRIBA-centro: al abrir/cerrar el menu, el encabezado se queda donde lo dejaste
	AnchorPoint = Vector2.new(0.5, 0),
	Position = unpackPos(cfg.CardPos, UDim2.new(0.5, 0, 0, 12)),
	Size = UDim2.fromOffset(W, H),
	BackgroundColor3 = C.Bg,
	BackgroundTransparency = 0.15,
	BorderSizePixel = 0, ClipsDescendants = true, Parent = gui,
}, { corner(22) })
local cardStroke = stroke(C.Line, 0.5, 1.5)
cardStroke.Parent = card
local bgImage = new("ImageLabel", {
	Name = "4KTBackground", BackgroundTransparency = 1, Image = "rbxassetid://100258673086767",
	ImageTransparency = 0.12, ScaleType = Enum.ScaleType.Crop,
	Size = UDim2.fromScale(1, 1), ZIndex = 0, Parent = card,
}, { corner(22) })
local cardScale = new("UIScale", { Parent = card })

local function fitScale()
	local cam = workspace.CurrentCamera
	local vs = cam and cam.ViewportSize or Vector2.new(1280, 720)
	local base = (cfg.Collapsed and 1) or (touchOnly and 1.12 or 1)
	local targetW = cfg.Collapsed and MINI_W or W
	local targetH = cfg.Collapsed and MINI_H or H
	cardScale.Scale = math.clamp(math.min(base, (vs.X - 16) / targetW, (vs.Y - 16) / targetH), 0.3, 1.3)
end
fitScale()

-- Mantiene el panel completo dentro de la pantalla (si no, el menu abierto se sale)
local function clampCard()
	local cam = workspace.CurrentCamera
	local vs = cam and cam.ViewportSize or Vector2.new(1280, 720)
	local sc = cardScale.Scale
	local w = (cfg.Collapsed and MINI_W or W) * sc
	local h = (cfg.Collapsed and MINI_H or H) * sc
	local px = card.Position.X.Scale * vs.X + card.Position.X.Offset
	local py = card.Position.Y.Scale * vs.Y + card.Position.Y.Offset
	px = math.clamp(px, w / 2 + 6, math.max(w / 2 + 6, vs.X - w / 2 - 6))
	py = math.clamp(py, 6, math.max(6, vs.Y - h - 6))
	card.Position = UDim2.fromOffset(px, py)
end

if workspace.CurrentCamera then
	workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
		fitScale()
		clampCard()
	end)
end

-- Header
local title = label({
	Text = "4KT", RichText = false,
	Font = FONT_K, TextSize = 26, TextColor3 = C.On,
	Position = UDim2.fromOffset(20, 14), Size = UDim2.new(0, 150, 0, 34),
	Parent = card,
})
local miniSubtitle = label({
	Text = "PACKET LAGGER", Font = FONT_K, TextSize = 11,
	TextColor3 = C.On, Position = UDim2.fromOffset(22, 44),
	Size = UDim2.new(0, 150, 0, 18), Parent = card,
})

-- Mini-mode buttons
local miniToggleBtn = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -40, 0.5, -13), Size = UDim2.fromOffset(40, 26),
	BackgroundColor3 = C.Raise, AutoButtonColor = false, Font = FONT_K, TextSize = 11,
	TextColor3 = C.White, Text = "START", Visible = false, ZIndex = 10, Parent = card,
}, { corner(6) })
local miniToggleStroke = stroke(C.Line, 0.2, 1.5)
miniToggleStroke.Parent = miniToggleBtn

local expandBtn = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 14), Size = UDim2.fromOffset(36, 36),
	BackgroundColor3 = C.Raise, AutoButtonColor = false, Font = FONT_K, TextSize = 20,
	TextColor3 = C.White, Text = "+", Visible = false, ZIndex = 10, Parent = card,
}, { corner(4) })
local expandStroke = stroke(C.Line, 0.2, 1.5)
expandStroke.Parent = expandBtn

local lockBtn = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -54, 0, 14),
	Size = UDim2.fromOffset(36, 36), BackgroundColor3 = C.Raise,
	AutoButtonColor = false, Font = FONT_K, TextSize = 18,
	TextColor3 = C.On, Text = cfg.Locked and "🔒" or "🔓",
	Visible = false, ZIndex = 10, Parent = card,
}, { corner(6) })
local lockStroke = stroke(C.Line, 0.2, 1.2)
lockStroke.Parent = lockBtn

local minBtn = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 8), Size = UDim2.fromOffset(24, 20),
	BackgroundColor3 = C.Raise, AutoButtonColor = false, Font = FONT_B, TextSize = 14, TextColor3 = C.Dim, Text = "—", ZIndex = 10, Parent = card,
}, { corner(4) })
local minBtnStroke = stroke(C.Line, 0.5, 1); minBtnStroke.Parent = minBtn

minBtn.MouseEnter:Connect(function() tween(minBtn, 0.12, { TextColor3 = C.White, BackgroundColor3 = C.Line }) end)
minBtn.MouseLeave:Connect(function() tween(minBtn, 0.2, { TextColor3 = C.Dim, BackgroundColor3 = C.Raise }) end)

new("Frame", { Position = UDim2.fromOffset(0, 38), Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = C.Line, BackgroundTransparency = 0.5, BorderSizePixel = 0, Parent = card })

-- SIZE control
local sizePanel = new("Frame", { Position = UDim2.fromOffset(16, 48), Size = UDim2.new(1, -32, 0, 48), BackgroundColor3 = C.Raise, BackgroundTransparency = 0.2, BorderSizePixel = 0, Parent = card }, { corner(10) })
local sizeLabel = label({ Text = "SIZE", Font = FONT_B, TextSize = 12, Position = UDim2.fromOffset(14, 0), Size = UDim2.fromOffset(70, 48), Parent = sizePanel })
local sizeValue = label({ Text = tostring(W), Font = FONT_K, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Center, Position = UDim2.new(0.5, -35, 0, 0), Size = UDim2.fromOffset(70, 48), Parent = sizePanel })
local sizeMinus = new("TextButton", { Position = UDim2.fromOffset(70, 6), Size = UDim2.fromOffset(42, 36), BackgroundColor3 = C.Bg, Text = "−", Font = FONT_K, TextSize = 20, TextColor3 = C.White, Parent = sizePanel }, { corner(8) })
local sizePlus = new("TextButton", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 6), Size = UDim2.fromOffset(42, 36), BackgroundColor3 = C.Bg, Text = "+", Font = FONT_K, TextSize = 20, TextColor3 = C.White, Parent = sizePanel }, { corner(8) })

-- The big button
local BTN_W, BTN_H = W - 32, 48
local btn = new("TextButton", {
	Position = UDim2.new(0, 16, 0, 566), Size = UDim2.new(1, -32, 0, 48),
	BackgroundColor3 = C.Raise, AutoButtonColor = false, Text = "", ClipsDescendants = true, Parent = card,
}, { corner(16) })
local btnStroke = stroke(C.Line, 0.2, 1.5)
btnStroke.Parent = btn
local btnScale = new("UIScale", { Parent = btn })

local wash = new("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0, 1),
	BackgroundColor3 = C.On, BackgroundTransparency = 0.85, BorderSizePixel = 0, Parent = btn,
})
local sweep = new("Frame", {
	Position = UDim2.new(0, -80, 0, 0), Size = UDim2.fromOffset(80, BTN_H),
	BackgroundColor3 = C.White, BackgroundTransparency = 0.9, BorderSizePixel = 0, Visible = false, Parent = btn,
}, {
	new("UIGradient", { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) }) }),
})
local dotRing = new("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(16, BTN_H / 2), Size = UDim2.fromOffset(14, 14),
	BackgroundTransparency = 1, Parent = btn,
}, { round() })
local ringStroke = stroke(C.On, 1, 2)
ringStroke.Parent = dotRing
dotRing.Visible = false
local ringScale = new("UIScale", { Parent = dotRing })
local dot = new("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(16, BTN_H / 2), Size = UDim2.fromOffset(12, 12),
	BackgroundColor3 = C.Dim, BorderSizePixel = 0, Visible = false, Parent = btn,
}, { round() })
local stateText = label({
	Text = "APAGADO", Font = FONT_K, TextSize = 19, TextColor3 = C.Text,
	Position = UDim2.fromOffset(18, 8), Size = UDim2.new(1, -36, 0, 30), TextXAlignment = Enum.TextXAlignment.Center, Parent = btn,
})
local subText = label({
	Text = "", Font = FONT, TextSize = 11, TextColor3 = C.Dim,
	Position = UDim2.fromOffset(18, 34), Size = UDim2.new(1, -36, 0, 12), TextXAlignment = Enum.TextXAlignment.Center, Parent = btn,
})

-- Intensity row
local intensityLbl = label({
	Text = "POWER", Font = FONT, TextSize = 12, TextColor3 = C.Sub,
	Position = UDim2.fromOffset(18, 280), Size = UDim2.new(0.5, 0, 0, 22), Parent = card,
})
local intBox = new("TextBox", {
	Position = UDim2.new(0, 16, 0, 310), Size = UDim2.new(1, -32, 0, 42),
	BackgroundColor3 = C.Raise, BackgroundTransparency = 0.5, BorderSizePixel = 0, Text = tostring(cfg.Intensity),
	Font = FONT_B, TextSize = 14, TextColor3 = C.On, ClearTextOnFocus = false, Parent = card,
}, { corner(7) })
local intBoxStroke = stroke(C.Line, 0.5); intBoxStroke.Parent = intBox
intBox.TextXAlignment = Enum.TextXAlignment.Center
intBox.Size = UDim2.new(1, -150, 0, 42)
intBox.Position = UDim2.new(0, 75, 0, 310)
local powerMinus = new("TextButton", { Position = UDim2.fromOffset(16, 310), Size = UDim2.fromOffset(50, 42), BackgroundColor3 = C.Raise, Text = "−", Font = FONT_K, TextSize = 22, TextColor3 = C.White, AutoButtonColor = true, Parent = card }, { corner(8) })
local powerPlus = new("TextButton", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -16, 0, 310), Size = UDim2.fromOffset(50, 42), BackgroundColor3 = C.Raise, Text = "+", Font = FONT_K, TextSize = 22, TextColor3 = C.White, AutoButtonColor = true, Parent = card }, { corner(8) })

-- Keybind row
local keyLbl = label({
	Text = "Keybind", Font = FONT, TextSize = 12, TextColor3 = C.Sub,
	Position = UDim2.fromOffset(18, 375), Size = UDim2.new(0.5, 0, 0, 26), Parent = card,
})
local cap = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -48, 0, 375),
	Size = UDim2.fromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X,
	BackgroundColor3 = C.Raise, BackgroundTransparency = 0.5, AutoButtonColor = false, Selectable = true, Text = "", Parent = card,
}, { corner(7), new("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }) })
local capStroke = stroke(C.Line, 0.5)
capStroke.Parent = cap
local capScale = new("UIScale", { Parent = cap })
new("Frame", {
	AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -2), Size = UDim2.new(1, -10, 0, 2),
	BackgroundColor3 = C.Line, BorderSizePixel = 0, Parent = cap,
}, { round() })
local capText = label({
	Text = "", Font = FONT_B, TextSize = 12, TextColor3 = C.White, TextXAlignment = Enum.TextXAlignment.Center,
	Size = UDim2.new(0, 0, 1, -2), AutomaticSize = Enum.AutomaticSize.X, Parent = cap,
})
local listening = false
local GAMEPAD_TYPES = {
	[Enum.UserInputType.Gamepad1] = true,
	[Enum.UserInputType.Gamepad2] = true,
	[Enum.UserInputType.Gamepad3] = true,
	[Enum.UserInputType.Gamepad4] = true,
	[Enum.UserInputType.Gamepad5] = true,
	[Enum.UserInputType.Gamepad6] = true,
	[Enum.UserInputType.Gamepad7] = true,
	[Enum.UserInputType.Gamepad8] = true,
}
local function isBindableInput(input)
	return input.UserInputType == Enum.UserInputType.Keyboard or GAMEPAD_TYPES[input.UserInputType] == true
end
local function paintKey()
	listening = false
	capText.Text = KEYNAMES[cfg.Key] or cfg.Key
	capText.TextColor3 = C.White
	tween(capStroke, 0.2, { Color = C.Line })
end
paintKey()

-- Auto Brainrot switch (UI control only; no automated item collection is run).
local autoBrainrot = false
local autoPanel = new("Frame", { Position = UDim2.fromOffset(16, 420), Size = UDim2.new(1, -32, 0, 58), BackgroundColor3 = C.Raise, BackgroundTransparency = 0.2, BorderSizePixel = 0, Parent = card }, { corner(10) })
local autoLabel = label({ Text = "AUTO BRAINROT", Font = FONT_B, TextSize = 13, Position = UDim2.fromOffset(16, 0), Size = UDim2.new(1, -100, 1, 0), Parent = autoPanel })
local autoSwitch = new("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(62, 32), BackgroundColor3 = C.Line, Text = "OFF", Font = FONT_K, TextSize = 10, TextColor3 = C.White, Parent = autoPanel }, { corner(16) })
autoSwitch.MouseButton1Click:Connect(function()
	autoBrainrot = not autoBrainrot
	autoSwitch.Text = autoBrainrot and "ON" or "OFF"
	autoSwitch.BackgroundColor3 = autoBrainrot and C.On2 or C.Line
end)

--------------------------------------------------------------------------
-- CFRAME WALK (ported, restyled to Visible theme)
--------------------------------------------------------------------------
local walkBox = new("Frame", {
	Name = "CFrameWalkBox",
	Position = UDim2.fromOffset(16, 112), Size = UDim2.new(1, -32, 0, 150),
	BackgroundColor3 = C.Raise, BackgroundTransparency = 0.5, BorderSizePixel = 0, Parent = card,
}, { corner(10) })
local walkBoxStroke = stroke(C.Line, 0.5, 1)
walkBoxStroke.Parent = walkBox

local walkTitle = label({
	Text = "CFrame Walk", Font = FONT_B, TextSize = 12, TextColor3 = C.Sub,
	Position = UDim2.fromOffset(12, 6), Size = UDim2.new(1, -24, 0, 18), Parent = walkBox,
})

local studsLbl = label({
	Text = "studs", Font = FONT, TextSize = 11, TextColor3 = C.Dim,
	Position = UDim2.fromOffset(12, 34), Size = UDim2.fromOffset(45, 30), Parent = walkBox,
})
local studsInput = new("TextBox", {
	Position = UDim2.fromOffset(56, 34), Size = UDim2.fromOffset(80, 30),
	BackgroundColor3 = C.Bg, BackgroundTransparency = 0.3, BorderSizePixel = 0,
	Text = tostring(cfg.WalkStuds), Font = FONT_B, TextSize = 13, TextColor3 = C.On,
	ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Center, Parent = walkBox,
}, { corner(6) })
local studsStroke = stroke(C.Line, 0.5); studsStroke.Parent = studsInput

local delayLbl = label({
	Text = "delay", Font = FONT, TextSize = 11, TextColor3 = C.Dim,
	Position = UDim2.fromOffset(150, 34), Size = UDim2.fromOffset(45, 30), Parent = walkBox,
})
local delayInput = new("TextBox", {
	Position = UDim2.fromOffset(196, 34), Size = UDim2.fromOffset(80, 30),
	BackgroundColor3 = C.Bg, BackgroundTransparency = 0.3, BorderSizePixel = 0,
	Text = tostring(cfg.WalkDelay), Font = FONT_B, TextSize = 13, TextColor3 = C.On,
	ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Center, Parent = walkBox,
}, { corner(6) })
local delayStroke = stroke(C.Line, 0.5); delayStroke.Parent = delayInput

local walkBtn = new("TextButton", {
	Position = UDim2.fromOffset(16, 82), Size = UDim2.new(1, -32, 0, 48),
	BackgroundColor3 = C.Raise, AutoButtonColor = false, Font = FONT_K, TextSize = 13,
	TextColor3 = C.White, Text = "WALK", Parent = walkBox,
}, { corner(7) })
local walkBtnStroke = stroke(C.Line, 0.2, 1.2)
walkBtnStroke.Parent = walkBtn

local walking    = false
local walkThread = nil

local function paintWalk()
	if walking then
		walkBtn.TextColor3 = C.On
		walkBtn.BackgroundColor3 = C.Bg
		tween(walkBtnStroke, 0.2, { Color = C.On })
	else
		walkBtn.TextColor3 = C.White
		walkBtn.BackgroundColor3 = C.Raise
		tween(walkBtnStroke, 0.2, { Color = C.Line })
	end
end

local function updateWalkSettings()
	local s = tonumber(studsInput.Text)
	if s then cfg.WalkStuds = math.clamp(math.floor(s), 1, 500) end
	local d = tonumber(delayInput.Text)
	if d then cfg.WalkDelay = math.clamp(d, 0.01, 2) end
	studsInput.Text = tostring(cfg.WalkStuds)
	delayInput.Text = tostring(cfg.WalkDelay)
	save()
end
studsInput.FocusLost:Connect(updateWalkSettings)
delayInput.FocusLost:Connect(updateWalkSettings)

walkBtn.MouseButton1Click:Connect(function()
	walking = not walking
	if walking then
		paintWalk()
		local studs = math.clamp(math.floor(tonumber(studsInput.Text) or 8), 1, 500)
		local delay = math.clamp(tonumber(delayInput.Text) or 0.1, 0.01, 2)
		walkThread = task.spawn(function()
			while walking do
				local char = player.Character
				local hrp  = char and char:FindFirstChild("HumanoidRootPart")
				local hum  = char and char:FindFirstChildOfClass("Humanoid")
				if hrp and hum then
					local dir = hum.MoveDirection
					if dir.Magnitude > 0.1 then
						pcall(function()
							hrp.CFrame = hrp.CFrame + dir * studs
						end)
					end
				end
				task.wait(delay)
			end
		end)
	else
		paintWalk()
		if walkThread then pcall(task.cancel, walkThread); walkThread = nil end
	end
	play("Tick")
end)

--------------------------------------------------------------------------
-- drag the window by its header
--------------------------------------------------------------------------
local dragHandle
do
	dragHandle = new("TextButton", {
		Name = "DragHeader",
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.new(1, -100, 0, cfg.Collapsed and 64 or 38),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		Active = true,
		Selectable = false,
		ZIndex = 8,
		Parent = card,
	})

	local dragging = false
	local dragInput = nil
	local startInputPosition = nil
	local startCardPosition = nil

	local function beginDrag(input)
		if cfg.Locked then return end
		if input.UserInputType ~= Enum.UserInputType.MouseButton1
			and input.UserInputType ~= Enum.UserInputType.Touch then
			return
		end
		dragging = true
		dragInput = input
		startInputPosition = input.Position
		startCardPosition = card.Position
	end

	local function moveDrag(inputPosition)
		if not dragging or cfg.Locked then return end
		local delta = (inputPosition - startInputPosition) / math.max(cardScale.Scale, 0.01)
		card.Position = UDim2.new(
			startCardPosition.X.Scale,
			startCardPosition.X.Offset + delta.X,
			startCardPosition.Y.Scale,
			startCardPosition.Y.Offset + delta.Y
		)
		clampCard()
	end

	local function finishDrag()
		if not dragging then return end
		dragging = false
		dragInput = nil
		cfg.CardPos = packPos(card.Position)
		pcall(function()
			if writefile then
				writefile(FILE, HttpService:JSONEncode(cfg))
			end
		end)
		save()
	end

	dragHandle.InputBegan:Connect(beginDrag)

	UserInputService.InputChanged:Connect(function(input)
		if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
			moveDrag(input.Position)
		end
	end)

	UserInputService.TouchMoved:Connect(function(input)
		if dragging and dragInput == input then
			moveDrag(input.Position)
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if dragging then
			if input.UserInputType == Enum.UserInputType.MouseButton1
				or input == dragInput then
				finishDrag()
			end
		end
	end)
end

--------------------------------------------------------------------------
-- Minimize / Restore Logic
--------------------------------------------------------------------------
local function setCollapsed(collapsed)
	cfg.Collapsed = collapsed
	save()
	local hideList = { sizePanel, intensityLbl, intBox, powerMinus, powerPlus, keyLbl, cap, walkBox, autoPanel }
	if collapsed then
		dragHandle.Size = UDim2.new(1, -100, 0, 64)
		minBtn.Visible = false
		for _, v in ipairs(hideList) do v.Visible = false end
		expandBtn.Visible = true
		lockBtn.Visible = true
		lockBtn.Size = UDim2.fromOffset(36, 36)
		miniToggleBtn.Visible = false
		btn.Visible = true
		btn.Position = UDim2.fromOffset(16, 68)
		btn.Size = UDim2.new(1, -32, 0, 58)
		stateText.TextSize = 19
		stateText.Position = UDim2.fromOffset(10, 10)
		stateText.Size = UDim2.new(1, -20, 0, 36)
		stateText.Text = active and "ACTIVADO" or "INACTIVE"
		subText.Visible = false
		title.RichText = false
		title.Text = "4KT"
		title.TextSize = 26
		title.Position = UDim2.fromOffset(20, 14)
		title.Size = UDim2.new(0, 150, 0, 34)
		miniSubtitle.Visible = true
		miniSubtitle.Position = UDim2.fromOffset(22, 44)
		expandBtn.Position = UDim2.new(1, -10, 0, 14)
		lockBtn.Position = UDim2.new(1, -54, 0, 14)
		card.Size = UDim2.fromOffset(MINI_W, MINI_H)
	else
		dragHandle.Size = UDim2.new(1, -76, 0, 38)
		expandBtn.Visible = false
		-- el candado tambien se ve con el menu abierto
		lockBtn.Visible = true
		lockBtn.Size = UDim2.fromOffset(28, 22)
		lockBtn.Position = UDim2.new(1, -38, 0, 8)
		miniToggleBtn.Visible = false
		minBtn.Visible = true
		for _, v in ipairs(hideList) do v.Visible = true end
		btn.Position = UDim2.new(0, 16, 0, 566)
		btn.Size = UDim2.new(1, -32, 0, 48)
		stateText.TextSize = 19
		stateText.Position = UDim2.fromOffset(18, 8)
		stateText.Size = UDim2.new(1, -36, 0, 30)
		subText.Visible = true
		-- "4KT PACKET LAGGER" en la misma linea
		title.RichText = true
		title.Text = '4KT <font size="15" color="#ff69b4">PACKET LAGGER</font>'
		title.TextSize = 24
		title.Position = UDim2.fromOffset(16, 0)
		title.Size = UDim2.new(1, -80, 0, 38)
		miniSubtitle.Visible = false
		card.Size = UDim2.fromOffset(W, H)
	end
	fitScale()
	clampCard()
	cfg.CardPos = packPos(card.Position)
	save()
end

lockBtn.MouseButton1Click:Connect(function()
	cfg.Locked = not cfg.Locked
	lockBtn.Text = cfg.Locked and "🔒" or "🔓"
	lockBtn.TextColor3 = cfg.Locked and C.On or C.White
	save()
end)

local setIntensity
local function refreshWidth(newWidth)
	W = math.clamp(math.floor(newWidth), 320, 900)
	cfg.Width = W
	sizeValue.Text = tostring(W)
	if not cfg.Collapsed then card.Size = UDim2.fromOffset(W, H) end
	btn.Size = cfg.Collapsed and UDim2.new(1, -32, 0, 58) or UDim2.new(1, -32, 0, BTN_H)
	intBox.Size = UDim2.new(1, -150, 0, 42)
	walkBox.Size = UDim2.new(1, -32, 0, 150)
	sizePanel.Size = UDim2.new(1, -32, 0, 48)
	autoPanel.Size = UDim2.new(1, -32, 0, 58)
	fitScale()
	clampCard()
	save()
end
sizeMinus.MouseButton1Click:Connect(function() refreshWidth(W - 20) end)
sizePlus.MouseButton1Click:Connect(function() refreshWidth(W + 20) end)
powerMinus.MouseButton1Click:Connect(function() setIntensity(cfg.Intensity - 100) end)
powerPlus.MouseButton1Click:Connect(function() setIntensity(cfg.Intensity + 100) end)

minBtn.MouseButton1Click:Connect(function() play("Tick") setCollapsed(true) end)
expandBtn.MouseButton1Click:Connect(function() play("Tick") setCollapsed(false) end)

--------------------------------------------------------------------------
-- Intensity control
--------------------------------------------------------------------------
local function clampIntensity(v)
	v = tonumber(v)
	if not v then return cfg.Intensity end
	return math.clamp(math.floor(v), 1, 100000)
end
setIntensity = function(v, silent)
	cfg.Intensity = clampIntensity(v)
	intBox.Text = tostring(cfg.Intensity)
	if not silent then play("Tick") end
	save()
end

intBox.FocusLost:Connect(function() setIntensity(intBox.Text) end)

--------------------------------------------------------------------------
-- Lagging Logic (ported from Visible Packet Lagger)
--------------------------------------------------------------------------
local Event
do
	local ok, net = pcall(function()
		local pkgs = ReplicatedStorage:WaitForChild("Packages", 5)
		return pkgs and pkgs:WaitForChild("Net", 5)
	end)
	if ok and net then
		local kids = net:GetChildren()
		Event = kids[6]
	end
end

local lagging = false
local lagThread

local function startLagging()
	if lagging then return end
	if not Event then return end
	lagging = true
	local intensity = math.clamp(math.floor(tonumber(cfg.Intensity) or 10000), 1, 100000)
	local payload = table.create(intensity, function() end)
	lagThread = task.spawn(function()
		while lagging do
			for _ = 1, 3 do
				pcall(function() Event:FireServer(payload) end)
			end
			task.wait(0.01)
		end
	end)
end

local function stopLagging()
	if not lagging then return end
	lagging = false
	if lagThread then
		pcall(task.cancel, lagThread)
		lagThread = nil
	end
end

--------------------------------------------------------------------------
-- Switching / render
--------------------------------------------------------------------------
local pulseTweens = {}
local function stopPulse()
	for _, t in ipairs(pulseTweens) do t:Cancel() end
	pulseTweens = {}
end

local function render(instant)
	local t = instant and 0 or 0.35
	stopPulse()
	if active then
		tween(wash, t, { Size = UDim2.fromScale(1, 1) }, Enum.EasingStyle.Quint)
		tween(btnStroke, t, { Color = C.On })
		tween(dot, t, { BackgroundColor3 = C.On })
		tween(stateText, t, { TextColor3 = C.White })
		stateText.Text = "ACTIVADO"
		sweep.Visible = true
		sweep.Position = UDim2.new(0, -80, 0, 0)

		local loop = TweenInfo.new(1.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, -1)
		ringStroke.Transparency = 0.2
		ringScale.Scale = 1
		for _, tw in ipairs({
			TweenService:Create(ringScale, loop, { Scale = 2.6 }),
			TweenService:Create(ringStroke, loop, { Transparency = 1 }),
			TweenService:Create(sweep, TweenInfo.new(1.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1), { Position = UDim2.new(1, 0, 0, 0) }),
		}) do
			tw:Play()
			table.insert(pulseTweens, tw)
		end

		miniToggleBtn.Text = "ON"
		tween(miniToggleBtn, t, { TextColor3 = C.On })
		tween(miniToggleStroke, t, { Color = C.On })
	else
		tween(wash, t, { Size = UDim2.fromScale(0, 1) }, Enum.EasingStyle.Quint)
		tween(btnStroke, t, { Color = C.Line })
		tween(dot, t, { BackgroundColor3 = C.Dim })
		tween(stateText, t, { TextColor3 = C.Text })
		stateText.Text = cfg.Collapsed and "INACTIVE" or "APAGADO"
		subText.Text = ""
		sweep.Visible = false
		ringStroke.Transparency = 1

		miniToggleBtn.Text = "OFF"
		tween(miniToggleBtn, t, { TextColor3 = C.White })
		tween(miniToggleStroke, t, { Color = C.Line })
	end
end

setActive = function(v, quiet)
	v = v and true or false
	if v == active then return end
	active = v
	activeSince = os.clock()
	render(false)
	if v then startLagging() else stopLagging() end
	if not quiet then play(v and "On" or "Off") end

	btnScale.Scale = 0.94
	tween(btnScale, 0.35, { Scale = 1 }, Enum.EasingStyle.Back)

	if cfg.Collapsed then
		miniToggleBtn.Size = UDim2.fromOffset(38, 24)
		tween(miniToggleBtn, 0.3, { Size = UDim2.fromOffset(40, 26) }, Enum.EasingStyle.Back)
	end

	for _, fn in ipairs(hooks) do task.spawn(fn, active) end
end

btn.MouseButton1Down:Connect(function() tween(btnScale, 0.08, { Scale = 0.96 }) end)
btn.MouseButton1Up:Connect(function() tween(btnScale, 0.25, { Scale = 1 }, Enum.EasingStyle.Back) end)
btn.MouseEnter:Connect(function() if not active then tween(btnStroke, 0.15, { Color = C.Dim }) end end)
btn.MouseLeave:Connect(function()
	tween(btnScale, 0.2, { Scale = 1 })
	if not active then tween(btnStroke, 0.2, { Color = C.Line }) end
end)
btn.MouseButton1Click:Connect(function() setActive(not active) end)
miniToggleBtn.MouseButton1Click:Connect(function() setActive(not active) end)

-- running time while it is on
do
	local acc = 0
	RunService.Heartbeat:Connect(function(dt)
		if not active then return end
		acc += dt
		if acc < 0.2 then return end
		acc = 0
		local s = math.floor(os.clock() - activeSince)
		subText.Text = string.format("Active  %02d:%02d", s // 60, s % 60)
	end)
end

--------------------------------------------------------------------------
-- Keybind
--------------------------------------------------------------------------
cap.MouseButton1Down:Connect(function() tween(capScale, 0.08, { Scale = 0.92 }) end)
cap.MouseButton1Up:Connect(function() tween(capScale, 0.25, { Scale = 1 }, Enum.EasingStyle.Back) end)
local function beginKeybindCapture()
	listening = true
	capText.Text = "press an input..."
	capText.TextColor3 = C.On
	tween(capStroke, 0.2, { Color = C.On })
	play("Tick")
end
cap.Activated:Connect(beginKeybindCapture)

UserInputService.InputBegan:Connect(function(input, processed)
	if not isBindableInput(input) then return end

	if listening then
		listening = false
		local cancelled = input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.ButtonB
		if not cancelled then
			cfg.Key = input.KeyCode.Name
			save()
			play("Tick", 1.3)
		end
		paintKey()
		return
	end

	if processed then return end
	if input.KeyCode.Name == cfg.Key then
		setActive(not active)
		capScale.Scale = 0.88
		tween(capScale, 0.35, { Scale = 1 }, Enum.EasingStyle.Back)
	end
end)

--------------------------------------------------------------------------
-- Public hooks
--------------------------------------------------------------------------
_G.KT4PacketLagger = {
	On = function(fn) table.insert(hooks, fn) end,
	Get = function() return active end,
	Set = function(v) setActive(v) end,
	Key = function() return cfg.Key end,
	Walk = function() return walking end,
	SetWalk = function(v)
		if v ~= walking then walkBtn.MouseButton1Click:Fire() end
	end,
}

--------------------------------------------------------------------------
-- Start
--------------------------------------------------------------------------
paintWalk()
render(true)
-- siempre aplica el layout correcto (abierto o cerrado) al iniciar
setCollapsed(cfg.Collapsed)
render(true)
lockBtn.Text = cfg.Locked and "🔒" or "🔓"
lockBtn.TextColor3 = cfg.Locked and C.On or C.White
save()