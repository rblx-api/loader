--[[
	OR'S PACKET LAGGER

	Diseño profesional negro / blanco / gris
	Rectangular con curvas suaves, tamaño medio
	Opciones ordenadas de más a menos importante
]]

local Players           = game:GetService("Players")
local TweenService      = game:GetService("TweenService")
local UserInputService  = game:GetService("UserInputService")
local RunService        = game:GetService("RunService")
local HttpService       = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player    = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("ORS_PACKET_LAGGER")
if old then old:Destroy() end

--------------------------------------------------------------------------
-- Config
--------------------------------------------------------------------------
local FILE = "ors_packet_lagger.json"
local cfg = {
	Key = "G",
	Sounds = true,
	Collapsed = true,
	Locked = false,
	CardPos = nil,
	Width = 360,
	V = 1,
	Intensity = 10000,
	WalkStuds = 8,
	WalkDelay = 0.1
}

pcall(function()
	if isfile and isfile(FILE) then
		local data = HttpService:JSONDecode(readfile(FILE))
		for k in pairs(cfg) do
			if data[k] ~= nil then cfg[k] = data[k] end
		end
	end
end)

cfg.Locked = false
cfg.V = 1

local saveToken = 0
local function save()
	saveToken += 1
	local token = saveToken
	task.delay(0.35, function()
		if token ~= saveToken then return end
		pcall(function()
			if writefile then
				writefile(FILE, HttpService:JSONEncode(cfg))
			end
		end)
	end)
end

local function packPos(p)
	return { p.X.Scale, p.X.Offset, p.Y.Scale, p.Y.Offset }
end

local function unpackPos(t, fallback)
	if type(t) == "table" and #t == 4 then
		return UDim2.new(t[1], t[2], t[3], t[4])
	end
	return fallback
end

--------------------------------------------------------------------------
-- Look (Professional Black / White / Gray)
--------------------------------------------------------------------------
local C = {
	Bg      = Color3.fromRGB(8, 8, 10),
	Raise   = Color3.fromRGB(18, 18, 22),
	Raise2  = Color3.fromRGB(28, 28, 34),
	Line    = Color3.fromRGB(48, 48, 56),
	Dim     = Color3.fromRGB(110, 110, 120),
	Sub     = Color3.fromRGB(160, 160, 170),
	Text    = Color3.fromRGB(235, 235, 240),
	White   = Color3.fromRGB(255, 255, 255),
	Accent  = Color3.fromRGB(230, 230, 235),
	On      = Color3.fromRGB(255, 255, 255),
	OnSoft  = Color3.fromRGB(200, 200, 210),
}

local FONT   = Enum.Font.Gotham
local FONT_B = Enum.Font.GothamMedium
local FONT_K = Enum.Font.GothamBold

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

local function corner(r)
	return new("UICorner", { CornerRadius = UDim.new(0, r) })
end

local function round()
	return new("UICorner", { CornerRadius = UDim.new(1, 0) })
end

local function stroke(col, tr, th)
	return new("UIStroke", {
		Color = col,
		Transparency = tr or 0,
		Thickness = th or 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	})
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
	LeftShift = "L-Shift", RightShift = "R-Shift",
	LeftControl = "L-Ctrl", RightControl = "R-Ctrl",
	LeftAlt = "L-Alt", RightAlt = "R-Alt",
	Return = "Enter", Backspace = "Bksp", Space = "Space",
	CapsLock = "Caps", Tab = "Tab",
	ButtonA = "A", ButtonB = "B", ButtonX = "X", ButtonY = "Y",
	ButtonL1 = "L1", ButtonR1 = "R1", ButtonL2 = "L2", ButtonR2 = "R2",
	ButtonL3 = "L3", ButtonR3 = "R3", ButtonStart = "Start", ButtonSelect = "Select",
	DPadUp = "D-Up", DPadDown = "D-Down", DPadLeft = "D-Left", DPadRight = "D-Right",
}

--------------------------------------------------------------------------
-- GUI
--------------------------------------------------------------------------
local gui = new("ScreenGui", {
	Name = "ORS_PACKET_LAGGER",
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	DisplayOrder = 100,
	Parent = playerGui,
})

local function play() end -- sonidos desactivados

-- State
local active = false
local activeSince = 0
local hooks = {}
local setActive

local touchOnly = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
local W, H = math.clamp(tonumber(cfg.Width) or 360, 300, 520), 520
local MINI_W, MINI_H = 270, 118

--------------------------------------------------------------------------
-- The window
--------------------------------------------------------------------------
local card = new("Frame", {
	AnchorPoint = Vector2.new(0.5, 0),
	Position = unpackPos(cfg.CardPos, UDim2.new(0.5, 0, 0, 18)),
	Size = UDim2.fromOffset(W, H),
	BackgroundColor3 = C.Bg,
	BackgroundTransparency = 0.08,
	BorderSizePixel = 0,
	ClipsDescendants = true,
	Parent = gui,
}, { corner(16) })

local cardStroke = stroke(C.Line, 0.35, 1.2)
cardStroke.Parent = card

-- subtle top highlight line
new("Frame", {
	Size = UDim2.new(1, 0, 0, 1),
	BackgroundColor3 = Color3.fromRGB(70, 70, 80),
	BackgroundTransparency = 0.55,
	BorderSizePixel = 0,
	ZIndex = 2,
	Parent = card,
})

local cardScale = new("UIScale", { Parent = card })

local function fitScale()
	local cam = workspace.CurrentCamera
	local vs = cam and cam.ViewportSize or Vector2.new(1280, 720)
	local base = (cfg.Collapsed and 1) or (touchOnly and 1.08 or 1)
	local targetW = cfg.Collapsed and MINI_W or W
	local targetH = cfg.Collapsed and MINI_H or H
	cardScale.Scale = math.clamp(math.min(base, (vs.X - 20) / targetW, (vs.Y - 20) / targetH), 0.35, 1.25)
end
fitScale()

local function clampCard()
	local cam = workspace.CurrentCamera
	local vs = cam and cam.ViewportSize or Vector2.new(1280, 720)
	local sc = cardScale.Scale
	local w = (cfg.Collapsed and MINI_W or W) * sc
	local h = (cfg.Collapsed and MINI_H or H) * sc
	local px = card.Position.X.Scale * vs.X + card.Position.X.Offset
	local py = card.Position.Y.Scale * vs.Y + card.Position.Y.Offset
	px = math.clamp(px, w / 2 + 8, math.max(w / 2 + 8, vs.X - w / 2 - 8))
	py = math.clamp(py, 8, math.max(8, vs.Y - h - 8))
	card.Position = UDim2.fromOffset(px, py)
end

if workspace.CurrentCamera then
	workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
		fitScale()
		clampCard()
	end)
end

--------------------------------------------------------------------------
-- Header
--------------------------------------------------------------------------
local title = label({
	Text = "OR'S",
	Font = FONT_K,
	TextSize = 20,
	TextColor3 = C.White,
	Position = UDim2.fromOffset(18, 11),
	Size = UDim2.new(0, 80, 0, 26),
	Parent = card,
})

local subtitle = label({
	Text = "PACKET LAGGER",
	Font = FONT_B,
	TextSize = 11,
	TextColor3 = C.Dim,
	Position = UDim2.fromOffset(18, 34),
	Size = UDim2.new(0, 160, 0, 16),
	Parent = card,
})

-- Mini buttons
local expandBtn = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -10, 0, 12),
	Size = UDim2.fromOffset(32, 32),
	BackgroundColor3 = C.Raise,
	AutoButtonColor = false,
	Font = FONT_K,
	TextSize = 18,
	TextColor3 = C.White,
	Text = "+",
	Visible = false,
	ZIndex = 10,
	Parent = card,
}, { corner(8) })
stroke(C.Line, 0.3, 1).Parent = expandBtn

local lockBtn = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -48, 0, 12),
	Size = UDim2.fromOffset(32, 32),
	BackgroundColor3 = C.Raise,
	AutoButtonColor = false,
	Font = FONT_K,
	TextSize = 15,
	TextColor3 = C.Dim,
	Text = cfg.Locked and "🔒" or "🔓",
	Visible = false,
	ZIndex = 10,
	Parent = card,
}, { corner(8) })
stroke(C.Line, 0.3, 1).Parent = lockBtn

local minBtn = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -10, 0, 10),
	Size = UDim2.fromOffset(28, 24),
	BackgroundColor3 = C.Raise,
	AutoButtonColor = false,
	Font = FONT_B,
	TextSize = 14,
	TextColor3 = C.Dim,
	Text = "—",
	ZIndex = 10,
	Parent = card,
}, { corner(6) })
stroke(C.Line, 0.4, 1).Parent = minBtn

minBtn.MouseEnter:Connect(function()
	tween(minBtn, 0.12, { TextColor3 = C.White, BackgroundColor3 = C.Raise2 })
end)
minBtn.MouseLeave:Connect(function()
	tween(minBtn, 0.18, { TextColor3 = C.Dim, BackgroundColor3 = C.Raise })
end)

-- Divider
new("Frame", {
	Position = UDim2.fromOffset(0, 56),
	Size = UDim2.new(1, 0, 0, 1),
	BackgroundColor3 = C.Line,
	BackgroundTransparency = 0.45,
	BorderSizePixel = 0,
	Parent = card,
})

--------------------------------------------------------------------------
-- 1. MAIN TOGGLE (más importante)
--------------------------------------------------------------------------
local BTN_H = 52
local btn = new("TextButton", {
	Position = UDim2.fromOffset(16, 72),
	Size = UDim2.new(1, -32, 0, BTN_H),
	BackgroundColor3 = C.Raise,
	AutoButtonColor = false,
	Text = "",
	ClipsDescendants = true,
	Parent = card,
}, { corner(12) })

local btnStroke = stroke(C.Line, 0.25, 1.3)
btnStroke.Parent = btn

local btnScale = new("UIScale", { Parent = btn })

local wash = new("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromScale(0, 1),
	BackgroundColor3 = C.White,
	BackgroundTransparency = 0.92,
	BorderSizePixel = 0,
	Parent = btn,
})

local sweep = new("Frame", {
	Position = UDim2.new(0, -70, 0, 0),
	Size = UDim2.fromOffset(70, BTN_H),
	BackgroundColor3 = C.White,
	BackgroundTransparency = 0.88,
	BorderSizePixel = 0,
	Visible = false,
	Parent = btn,
}, {
	new("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.5, 0),
			NumberSequenceKeypoint.new(1, 1)
		})
	})
})

local stateText = label({
	Text = "OFF",
	Font = FONT_K,
	TextSize = 17,
	TextColor3 = C.Text,
	Position = UDim2.fromOffset(0, 0),
	Size = UDim2.new(1, 0, 1, 0),
	TextXAlignment = Enum.TextXAlignment.Center,
	Parent = btn,
})

local subText = label({
	Text = "",
	Font = FONT,
	TextSize = 10,
	TextColor3 = C.Dim,
	Position = UDim2.fromOffset(0, 32),
	Size = UDim2.new(1, 0, 0, 14),
	TextXAlignment = Enum.TextXAlignment.Center,
	Parent = btn,
})

--------------------------------------------------------------------------
-- 2. POWER
--------------------------------------------------------------------------
local powerLabel = label({
	Text = "POWER",
	Font = FONT_B,
	TextSize = 11,
	TextColor3 = C.Sub,
	Position = UDim2.fromOffset(18, 140),
	Size = UDim2.new(0.5, 0, 0, 18),
	Parent = card,
})

local intBox = new("TextBox", {
	Position = UDim2.fromOffset(70, 164),
	Size = UDim2.new(1, -150, 0, 38),
	BackgroundColor3 = C.Raise,
	BackgroundTransparency = 0.25,
	BorderSizePixel = 0,
	Text = tostring(cfg.Intensity),
	Font = FONT_B,
	TextSize = 14,
	TextColor3 = C.White,
	ClearTextOnFocus = false,
	TextXAlignment = Enum.TextXAlignment.Center,
	Parent = card,
}, { corner(9) })
stroke(C.Line, 0.4).Parent = intBox

local powerMinus = new("TextButton", {
	Position = UDim2.fromOffset(16, 164),
	Size = UDim2.fromOffset(46, 38),
	BackgroundColor3 = C.Raise,
	Text = "−",
	Font = FONT_K,
	TextSize = 20,
	TextColor3 = C.White,
	AutoButtonColor = false,
	Parent = card,
}, { corner(9) })
stroke(C.Line, 0.35).Parent = powerMinus

local powerPlus = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -16, 0, 164),
	Size = UDim2.fromOffset(46, 38),
	BackgroundColor3 = C.Raise,
	Text = "+",
	Font = FONT_K,
	TextSize = 20,
	TextColor3 = C.White,
	AutoButtonColor = false,
	Parent = card,
}, { corner(9) })
stroke(C.Line, 0.35).Parent = powerPlus

--------------------------------------------------------------------------
-- 3. KEYBIND
--------------------------------------------------------------------------
local keyLbl = label({
	Text = "KEYBIND",
	Font = FONT_B,
	TextSize = 11,
	TextColor3 = C.Sub,
	Position = UDim2.fromOffset(18, 218),
	Size = UDim2.new(0.5, 0, 0, 18),
	Parent = card,
})

local cap = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -16, 0, 242),
	Size = UDim2.fromOffset(0, 32),
	AutomaticSize = Enum.AutomaticSize.X,
	BackgroundColor3 = C.Raise,
	BackgroundTransparency = 0.2,
	AutoButtonColor = false,
	Selectable = true,
	Text = "",
	Parent = card,
}, {
	corner(8),
	new("UIPadding", { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) })
})
local capStroke = stroke(C.Line, 0.35)
capStroke.Parent = cap
local capScale = new("UIScale", { Parent = cap })

local capText = label({
	Text = "",
	Font = FONT_B,
	TextSize = 12,
	TextColor3 = C.White,
	TextXAlignment = Enum.TextXAlignment.Center,
	Size = UDim2.new(0, 0, 1, 0),
	AutomaticSize = Enum.AutomaticSize.X,
	Parent = cap,
})

local listening = false
local GAMEPAD_TYPES = {
	[Enum.UserInputType.Gamepad1] = true, [Enum.UserInputType.Gamepad2] = true,
	[Enum.UserInputType.Gamepad3] = true, [Enum.UserInputType.Gamepad4] = true,
	[Enum.UserInputType.Gamepad5] = true, [Enum.UserInputType.Gamepad6] = true,
	[Enum.UserInputType.Gamepad7] = true, [Enum.UserInputType.Gamepad8] = true,
}

local function isBindableInput(input)
	return input.UserInputType == Enum.UserInputType.Keyboard or GAMEPAD_TYPES[input.UserInputType] == true
end

local function paintKey()
	listening = false
	capText.Text = KEYNAMES[cfg.Key] or cfg.Key
	capText.TextColor3 = C.White
	tween(capStroke, 0.18, { Color = C.Line })
end
paintKey()

--------------------------------------------------------------------------
-- 4. CFRAME WALK
--------------------------------------------------------------------------
local walkBox = new("Frame", {
	Name = "CFrameWalkBox",
	Position = UDim2.fromOffset(16, 292),
	Size = UDim2.new(1, -32, 0, 118),
	BackgroundColor3 = C.Raise,
	BackgroundTransparency = 0.35,
	BorderSizePixel = 0,
	Parent = card,
}, { corner(12) })
stroke(C.Line, 0.4, 1).Parent = walkBox

local walkTitle = label({
	Text = "CFRAME WALK",
	Font = FONT_B,
	TextSize = 11,
	TextColor3 = C.Sub,
	Position = UDim2.fromOffset(14, 8),
	Size = UDim2.new(1, -28, 0, 16),
	Parent = walkBox,
})

local studsLbl = label({
	Text = "studs",
	Font = FONT,
	TextSize = 10,
	TextColor3 = C.Dim,
	Position = UDim2.fromOffset(14, 32),
	Size = UDim2.fromOffset(40, 28),
	Parent = walkBox,
})

local studsInput = new("TextBox", {
	Position = UDim2.fromOffset(54, 32),
	Size = UDim2.fromOffset(72, 28),
	BackgroundColor3 = C.Bg,
	BackgroundTransparency = 0.25,
	BorderSizePixel = 0,
	Text = tostring(cfg.WalkStuds),
	Font = FONT_B,
	TextSize = 12,
	TextColor3 = C.White,
	ClearTextOnFocus = false,
	TextXAlignment = Enum.TextXAlignment.Center,
	Parent = walkBox,
}, { corner(7) })
stroke(C.Line, 0.45).Parent = studsInput

local delayLbl = label({
	Text = "delay",
	Font = FONT,
	TextSize = 10,
	TextColor3 = C.Dim,
	Position = UDim2.fromOffset(140, 32),
	Size = UDim2.fromOffset(40, 28),
	Parent = walkBox,
})

local delayInput = new("TextBox", {
	Position = UDim2.fromOffset(180, 32),
	Size = UDim2.fromOffset(72, 28),
	BackgroundColor3 = C.Bg,
	BackgroundTransparency = 0.25,
	BorderSizePixel = 0,
	Text = tostring(cfg.WalkDelay),
	Font = FONT_B,
	TextSize = 12,
	TextColor3 = C.White,
	ClearTextOnFocus = false,
	TextXAlignment = Enum.TextXAlignment.Center,
	Parent = walkBox,
}, { corner(7) })
stroke(C.Line, 0.45).Parent = delayInput

local walkBtn = new("TextButton", {
	Position = UDim2.fromOffset(14, 70),
	Size = UDim2.new(1, -28, 0, 36),
	BackgroundColor3 = C.Raise2,
	AutoButtonColor = false,
	Font = FONT_K,
	TextSize = 12,
	TextColor3 = C.White,
	Text = "WALK",
	Parent = walkBox,
}, { corner(8) })
local walkBtnStroke = stroke(C.Line, 0.3, 1.1)
walkBtnStroke.Parent = walkBtn

local walking = false
local walkThread = nil

local function paintWalk()
	if walking then
		walkBtn.Text = "WALKING"
		walkBtn.TextColor3 = C.White
		walkBtn.BackgroundColor3 = C.Bg
		tween(walkBtnStroke, 0.2, { Color = C.White })
	else
		walkBtn.Text = "WALK"
		walkBtn.TextColor3 = C.White
		walkBtn.BackgroundColor3 = C.Raise2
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
		if walkThread then
			pcall(task.cancel, walkThread)
			walkThread = nil
		end
	end
end)

--------------------------------------------------------------------------
-- 5. SIZE
--------------------------------------------------------------------------
local sizePanel = new("Frame", {
	Position = UDim2.fromOffset(16, 424),
	Size = UDim2.new(1, -32, 0, 42),
	BackgroundColor3 = C.Raise,
	BackgroundTransparency = 0.3,
	BorderSizePixel = 0,
	Parent = card,
}, { corner(10) })

local sizeLabel = label({
	Text = "SIZE",
	Font = FONT_B,
	TextSize = 11,
	Position = UDim2.fromOffset(14, 0),
	Size = UDim2.fromOffset(50, 42),
	Parent = sizePanel,
})

local sizeValue = label({
	Text = tostring(W),
	Font = FONT_K,
	TextSize = 13,
	TextXAlignment = Enum.TextXAlignment.Center,
	Position = UDim2.new(0.5, -30, 0, 0),
	Size = UDim2.fromOffset(60, 42),
	Parent = sizePanel,
})

local sizeMinus = new("TextButton", {
	Position = UDim2.fromOffset(64, 6),
	Size = UDim2.fromOffset(36, 30),
	BackgroundColor3 = C.Bg,
	Text = "−",
	Font = FONT_K,
	TextSize = 16,
	TextColor3 = C.White,
	Parent = sizePanel,
}, { corner(7) })

local sizePlus = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -8, 0, 6),
	Size = UDim2.fromOffset(36, 30),
	BackgroundColor3 = C.Bg,
	Text = "+",
	Font = FONT_K,
	TextSize = 16,
	TextColor3 = C.White,
	Parent = sizePanel,
}, { corner(7) })

--------------------------------------------------------------------------
-- 6. AUTO BRAINROT (menos importante)
--------------------------------------------------------------------------
local autoBrainrot = false
local autoPanel = new("Frame", {
	Position = UDim2.fromOffset(16, 476),
	Size = UDim2.new(1, -32, 0, 36),
	BackgroundColor3 = C.Raise,
	BackgroundTransparency = 0.35,
	BorderSizePixel = 0,
	Parent = card,
}, { corner(9) })

local autoLabel = label({
	Text = "AUTO BRAINROT",
	Font = FONT_B,
	TextSize = 11,
	Position = UDim2.fromOffset(14, 0),
	Size = UDim2.new(1, -90, 1, 0),
	Parent = autoPanel,
})

local autoSwitch = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -10, 0.5, 0),
	Size = UDim2.fromOffset(54, 26),
	BackgroundColor3 = C.Line,
	Text = "OFF",
	Font = FONT_K,
	TextSize = 10,
	TextColor3 = C.White,
	Parent = autoPanel,
}, { corner(13) })

autoSwitch.MouseButton1Click:Connect(function()
	autoBrainrot = not autoBrainrot
	autoSwitch.Text = autoBrainrot and "ON" or "OFF"
	autoSwitch.BackgroundColor3 = autoBrainrot and C.White or C.Line
	autoSwitch.TextColor3 = autoBrainrot and C.Bg or C.White
end)

--------------------------------------------------------------------------
-- Drag
--------------------------------------------------------------------------
local dragHandle
do
	dragHandle = new("TextButton", {
		Name = "DragHeader",
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.new(1, -90, 0, cfg.Collapsed and 56 or 56),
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
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input == dragInput then
				finishDrag()
			end
		end
	end)
end

--------------------------------------------------------------------------
-- Minimize / Restore
--------------------------------------------------------------------------
local function setCollapsed(collapsed)
	cfg.Collapsed = collapsed
	save()

	local hideList = {
		powerLabel, intBox, powerMinus, powerPlus,
		keyLbl, cap, walkBox, sizePanel, autoPanel
	}

	if collapsed then
		dragHandle.Size = UDim2.new(1, -90, 0, 56)
		minBtn.Visible = false
		for _, v in ipairs(hideList) do v.Visible = false end
		expandBtn.Visible = true
		lockBtn.Visible = true
		lockBtn.Position = UDim2.new(1, -48, 0, 12)
		lockBtn.Size = UDim2.fromOffset(32, 32)

		btn.Position = UDim2.fromOffset(16, 64)
		btn.Size = UDim2.new(1, -32, 0, 42)
		stateText.TextSize = 15
		stateText.Text = active and "ON" or "OFF"
		subText.Visible = false

		title.Text = "OR'S"
		title.TextSize = 18
		title.Position = UDim2.fromOffset(16, 10)
		subtitle.Visible = true
		subtitle.Text = "PACKET LAGGER"
		subtitle.Position = UDim2.fromOffset(16, 32)

		card.Size = UDim2.fromOffset(MINI_W, MINI_H)
	else
		dragHandle.Size = UDim2.new(1, -80, 0, 56)
		expandBtn.Visible = false
		lockBtn.Visible = true
		lockBtn.Size = UDim2.fromOffset(28, 24)
		lockBtn.Position = UDim2.new(1, -42, 0, 14)
		minBtn.Visible = true

		for _, v in ipairs(hideList) do v.Visible = true end

		btn.Position = UDim2.fromOffset(16, 72)
		btn.Size = UDim2.new(1, -32, 0, BTN_H)
		stateText.TextSize = 17
		subText.Visible = true

		title.Text = "OR'S"
		title.TextSize = 20
		title.Position = UDim2.fromOffset(18, 11)
		subtitle.Visible = true
		subtitle.Text = "PACKET LAGGER"
		subtitle.Position = UDim2.fromOffset(18, 34)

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
	lockBtn.TextColor3 = cfg.Locked and C.White or C.Dim
	save()
end)

local setIntensity
local function refreshWidth(newWidth)
	W = math.clamp(math.floor(newWidth), 300, 520)
	cfg.Width = W
	sizeValue.Text = tostring(W)
	if not cfg.Collapsed then
		card.Size = UDim2.fromOffset(W, H)
	end
	fitScale()
	clampCard()
	save()
end

sizeMinus.MouseButton1Click:Connect(function() refreshWidth(W - 20) end)
sizePlus.MouseButton1Click:Connect(function() refreshWidth(W + 20) end)
powerMinus.MouseButton1Click:Connect(function() setIntensity(cfg.Intensity - 100) end)
powerPlus.MouseButton1Click:Connect(function() setIntensity(cfg.Intensity + 100) end)

minBtn.MouseButton1Click:Connect(function() setCollapsed(true) end)
expandBtn.MouseButton1Click:Connect(function() setCollapsed(false) end)

--------------------------------------------------------------------------
-- Intensity
--------------------------------------------------------------------------
local function clampIntensity(v)
	v = tonumber(v)
	if not v then return cfg.Intensity end
	return math.clamp(math.floor(v), 1, 100000)
end

setIntensity = function(v)
	cfg.Intensity = clampIntensity(v)
	intBox.Text = tostring(cfg.Intensity)
	save()
end

intBox.FocusLost:Connect(function() setIntensity(intBox.Text) end)

--------------------------------------------------------------------------
-- Lagging Logic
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
-- Render / Animations
--------------------------------------------------------------------------
local pulseTweens = {}
local function stopPulse()
	for _, t in ipairs(pulseTweens) do t:Cancel() end
	pulseTweens = {}
end

local function render(instant)
	local t = instant and 0 or 0.32
	stopPulse()

	if active then
		tween(wash, t, { Size = UDim2.fromScale(1, 1) }, Enum.EasingStyle.Quint)
		tween(btnStroke, t, { Color = C.White, Transparency = 0.1 })
		tween(stateText, t, { TextColor3 = C.White })
		stateText.Text = "ON"
		sweep.Visible = true
		sweep.Position = UDim2.new(0, -70, 0, 0)

		local loop = TweenInfo.new(1.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1)
		local sweepTw = TweenService:Create(sweep, loop, { Position = UDim2.new(1, 0, 0, 0) })
		sweepTw:Play()
		table.insert(pulseTweens, sweepTw)

	else
		tween(wash, t, { Size = UDim2.fromScale(0, 1) }, Enum.EasingStyle.Quint)
		tween(btnStroke, t, { Color = C.Line, Transparency = 0.25 })
		tween(stateText, t, { TextColor3 = C.Text })
		stateText.Text = cfg.Collapsed and "OFF" or "OFF"
		subText.Text = ""
		sweep.Visible = false
	end
end

setActive = function(v, quiet)
	v = v and true or false
	if v == active then return end
	active = v
	activeSince = os.clock()
	render(false)
	if v then startLagging() else stopLagging() end

	btnScale.Scale = 0.93
	tween(btnScale, 0.32, { Scale = 1 }, Enum.EasingStyle.Back)

	for _, fn in ipairs(hooks) do
		task.spawn(fn, active)
	end
end

btn.MouseButton1Down:Connect(function()
	tween(btnScale, 0.07, { Scale = 0.95 })
end)
btn.MouseButton1Up:Connect(function()
	tween(btnScale, 0.22, { Scale = 1 }, Enum.EasingStyle.Back)
end)
btn.MouseEnter:Connect(function()
	if not active then
		tween(btnStroke, 0.14, { Color = C.Dim })
	end
end)
btn.MouseLeave:Connect(function()
	tween(btnScale, 0.18, { Scale = 1 })
	if not active then
		tween(btnStroke, 0.18, { Color = C.Line })
	end
end)
btn.MouseButton1Click:Connect(function()
	setActive(not active)
end)

-- Timer
do
	local acc = 0
	RunService.Heartbeat:Connect(function(dt)
		if not active then return end
		acc += dt
		if acc < 0.25 then return end
		acc = 0
		local s = math.floor(os.clock() - activeSince)
		subText.Text = string.format("%02d:%02d", s // 60, s % 60)
	end)
end

--------------------------------------------------------------------------
-- Keybind
--------------------------------------------------------------------------
cap.MouseButton1Down:Connect(function()
	tween(capScale, 0.07, { Scale = 0.93 })
end)
cap.MouseButton1Up:Connect(function()
	tween(capScale, 0.22, { Scale = 1 }, Enum.EasingStyle.Back)
end)

local function beginKeybindCapture()
	listening = true
	capText.Text = "..."
	capText.TextColor3 = C.Dim
	tween(capStroke, 0.18, { Color = C.White })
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
		end
		paintKey()
		return
	end

	if processed then return end
	if input.KeyCode.Name == cfg.Key then
		setActive(not active)
		capScale.Scale = 0.9
		tween(capScale, 0.3, { Scale = 1 }, Enum.EasingStyle.Back)
	end
end)

--------------------------------------------------------------------------
-- Public API
--------------------------------------------------------------------------
_G.ORSPacketLagger = {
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
setCollapsed(cfg.Collapsed)
render(true)
lockBtn.Text = cfg.Locked and "🔒" or "🔓"
lockBtn.TextColor3 = cfg.Locked and C.White or C.Dim
save()