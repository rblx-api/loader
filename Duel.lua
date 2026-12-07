--[[
	NINE PACKET LAGGER

	Color principal: AZUL
	- Guarda posiciones, tamaños y estados
	- "MENU SIZE": controla el tamaño del menú principal
	- "CONFIG SIZE": controla el tamaño del menú config. Si se achica,
	  la letra se agranda relativa al marco para mantenerla legible.
	- El menú config no se cierra al tocar fuera, solo con la ⚙
	- Fondo de imagen en ambos menús (BG_IMAGE)
]]

local Players           = game:GetService("Players")
local TweenService      = game:GetService("TweenService")
local UserInputService  = game:GetService("UserInputService")
local RunService        = game:GetService("RunService")
local HttpService       = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player    = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("NINE_PACKET_LAGGER")
if old then old:Destroy() end
local oldCfg = playerGui:FindFirstChild("NINE_PACKET_LAGGER_CONFIG")
if oldCfg then oldCfg:Destroy() end

--------------------------------------------------------------------------
-- Config
--------------------------------------------------------------------------
local FILE = "nine_packet_lagger.json"

-- 👇👇👇 IMAGEN DE FONDO 👇👇👇
local BG_IMAGE = "rbxassetid://117506604414812"

local cfg = {
	Key = "G",
	Locked = false,
	CardPos = nil,
	CfgPos = nil,
	SizeScale = 1.0,
	CfgScale = 1.0,
	CfgCollapsed = false,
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
-- Look (Azul)
--------------------------------------------------------------------------
local C = {
	Bg      = Color3.fromRGB(6, 12, 26),
	Raise   = Color3.fromRGB(14, 26, 52),
	Raise2  = Color3.fromRGB(22, 40, 76),
	Line    = Color3.fromRGB(36, 74, 150),
	LineHi  = Color3.fromRGB(64, 128, 230),
	Dim     = Color3.fromRGB(90, 130, 200),
	Sub     = Color3.fromRGB(130, 170, 230),
	Text    = Color3.fromRGB(210, 230, 255),
	White   = Color3.fromRGB(255, 255, 255),
	Accent  = Color3.fromRGB(50, 130, 255),
	Accent2 = Color3.fromRGB(90, 170, 255),
	Off     = Color3.fromRGB(40, 60, 100),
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
-- State
--------------------------------------------------------------------------
local active = false
local activeSince = 0
local hooks = {}
local setActive
local walking = false

--------------------------------------------------------------------------
-- MAIN GUI
--------------------------------------------------------------------------
local gui = new("ScreenGui", {
	Name = "NINE_PACKET_LAGGER",
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	DisplayOrder = 100,
	Parent = playerGui,
})

local BASE_W, BASE_H = 320, 148

local card = new("Frame", {
	AnchorPoint = Vector2.new(0.5, 0),
	Position = unpackPos(cfg.CardPos, UDim2.new(0.5, 0, 0, 18)),
	Size = UDim2.fromOffset(BASE_W, BASE_H),
	BackgroundColor3 = C.Bg,
	BackgroundTransparency = 0.05,
	BorderSizePixel = 0,
	ClipsDescendants = true,
	Parent = gui,
}, { corner(16) })

-- FONDO del menú principal
local bgMain = new("ImageLabel", {
	Name = "BgImage",
	Size = UDim2.fromScale(1, 1),
	Position = UDim2.fromScale(0, 0),
	BackgroundTransparency = 1,
	Image = BG_IMAGE,
	ImageTransparency = 0.25,
	ScaleType = Enum.ScaleType.Crop,
	ZIndex = 0,
	Parent = card,
}, { corner(16) })

new("Frame", {
	Name = "BgOverlay",
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = C.Bg,
	BackgroundTransparency = 0.55,
	BorderSizePixel = 0,
	ZIndex = 1,
	Parent = card,
}, { corner(16) })

local cardStroke = stroke(C.LineHi, 0.15, 1.5)
cardStroke.Parent = card

new("Frame", {
	Size = UDim2.new(1, 0, 0, 2),
	BackgroundColor3 = C.Accent,
	BackgroundTransparency = 0.25,
	BorderSizePixel = 0,
	ZIndex = 2,
	Parent = card,
})

local cardScale = new("UIScale", { Parent = card })

local function clampCard()
	local cam = workspace.CurrentCamera
	local vs = cam and cam.ViewportSize or Vector2.new(1280, 720)
	local sc = cardScale.Scale
	local w = BASE_W * sc
	local h = BASE_H * sc
	local px = card.Position.X.Scale * vs.X + card.Position.X.Offset
	local py = card.Position.Y.Scale * vs.Y + card.Position.Y.Offset
	px = math.clamp(px, w / 2 + 8, math.max(w / 2 + 8, vs.X - w / 2 - 8))
	py = math.clamp(py, 8, math.max(8, vs.Y - h - 8))
	card.Position = UDim2.fromOffset(px, py)
end

local function applySizeScale()
	local cam = workspace.CurrentCamera
	local vs = cam and cam.ViewportSize or Vector2.new(1280, 720)
	local want = math.clamp(cfg.SizeScale or 1, 0.5, 2.5)
	local fitCap = math.min(1.25, (vs.X - 20) / BASE_W, (vs.Y - 20) / BASE_H)
	cardScale.Scale = math.clamp(want, 0.35, math.max(0.35, fitCap))
	if MENU_SIZE_VAL then
		MENU_SIZE_VAL.Text = string.format("%d%%", math.floor((cfg.SizeScale or 1) * 100 + 0.5))
	end
end

--------------------------------------------------------------------------
-- Header
--------------------------------------------------------------------------
label({
	Text = "NINE PACKET LAGGER",
	Font = FONT_K,
	TextSize = 18,
	TextColor3 = C.White,
	Position = UDim2.fromOffset(18, 18),
	Size = UDim2.new(1, -70, 0, 26),
	ZIndex = 5,
	Parent = card,
})

local gearBtn = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -12, 0, 14),
	Size = UDim2.fromOffset(34, 34),
	BackgroundColor3 = C.Raise,
	AutoButtonColor = false,
	Font = FONT_K,
	TextSize = 17,
	TextColor3 = C.Accent2,
	Text = "⚙",
	ZIndex = 10,
	Parent = card,
}, { corner(9) })
stroke(C.LineHi, 0.35, 1).Parent = gearBtn

gearBtn.MouseEnter:Connect(function()
	tween(gearBtn, 0.12, { TextColor3 = C.White, BackgroundColor3 = C.Raise2 })
end)
gearBtn.MouseLeave:Connect(function()
	tween(gearBtn, 0.18, { TextColor3 = C.Accent2, BackgroundColor3 = C.Raise })
end)

new("Frame", {
	Position = UDim2.fromOffset(0, 58),
	Size = UDim2.new(1, 0, 0, 1),
	BackgroundColor3 = C.Line,
	BackgroundTransparency = 0.4,
	BorderSizePixel = 0,
	ZIndex = 5,
	Parent = card,
})

--------------------------------------------------------------------------
-- MAIN TOGGLE
--------------------------------------------------------------------------
local BTN_H = 56
local btn = new("TextButton", {
	Position = UDim2.fromOffset(16, 74),
	Size = UDim2.new(1, -32, 0, BTN_H),
	BackgroundColor3 = C.Raise,
	AutoButtonColor = false,
	Text = "",
	ClipsDescendants = true,
	ZIndex = 5,
	Parent = card,
}, { corner(12) })

local btnStroke = stroke(C.Line, 0.2, 1.4)
btnStroke.Parent = btn

local btnScale = new("UIScale", { Parent = btn })

local wash = new("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromScale(0, 1),
	BackgroundColor3 = C.Accent,
	BackgroundTransparency = 0.55,
	BorderSizePixel = 0,
	Parent = btn,
})

local sweep = new("Frame", {
	Position = UDim2.new(0, -70, 0, 0),
	Size = UDim2.fromOffset(70, BTN_H),
	BackgroundColor3 = C.White,
	BackgroundTransparency = 0.85,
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
	Text = "ENABLE",
	Font = FONT_K,
	TextSize = 18,
	TextColor3 = C.White,
	Position = UDim2.fromOffset(0, 0),
	Size = UDim2.new(1, 0, 1, 0),
	TextXAlignment = Enum.TextXAlignment.Center,
	Parent = btn,
})

local subText = label({
	Text = "",
	Font = FONT,
	TextSize = 10,
	TextColor3 = C.Sub,
	Position = UDim2.fromOffset(0, 34),
	Size = UDim2.new(1, 0, 0, 14),
	TextXAlignment = Enum.TextXAlignment.Center,
	Parent = btn,
})

--------------------------------------------------------------------------
-- Drag tarjeta principal
--------------------------------------------------------------------------
local dragHandle = new("TextButton", {
	Name = "DragHeader",
	Position = UDim2.fromOffset(0, 0),
	Size = UDim2.new(1, -60, 0, 58),
	BackgroundTransparency = 1,
	Text = "",
	AutoButtonColor = false,
	Active = true,
	Selectable = false,
	ZIndex = 8,
	Parent = card,
})

do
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
-- CONFIG GUI (flotante, colapsable)
--------------------------------------------------------------------------
local cfgGui = new("ScreenGui", {
	Name = "NINE_PACKET_LAGGER_CONFIG",
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	DisplayOrder = 110,
	Enabled = false,
	Parent = playerGui,
})

local CFG_W_FULL, CFG_H_FULL = 380, 550
local CFG_W_MINI, CFG_H_MINI = 260, 58

local cfgCard = new("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = unpackPos(cfg.CfgPos, UDim2.fromScale(0.5, 0.5)),
	Size = UDim2.fromOffset(CFG_W_FULL, CFG_H_FULL),
	BackgroundColor3 = C.Bg,
	BackgroundTransparency = 0.03,
	BorderSizePixel = 0,
	ClipsDescendants = true,
	Parent = cfgGui,
}, { corner(16) })

-- FONDO del menú config
local bgCfg = new("ImageLabel", {
	Name = "BgImage",
	Size = UDim2.fromScale(1, 1),
	Position = UDim2.fromScale(0, 0),
	BackgroundTransparency = 1,
	Image = BG_IMAGE,
	ImageTransparency = 0.25,
	ScaleType = Enum.ScaleType.Crop,
	ZIndex = 0,
	Parent = cfgCard,
}, { corner(16) })

new("Frame", {
	Name = "BgOverlay",
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = C.Bg,
	BackgroundTransparency = 0.55,
	BorderSizePixel = 0,
	ZIndex = 1,
	Parent = cfgCard,
}, { corner(16) })

local cfgStroke = stroke(C.LineHi, 0.05, 1.6)
cfgStroke.Parent = cfgCard

new("Frame", {
	Size = UDim2.new(1, 0, 0, 2),
	BackgroundColor3 = C.Accent,
	BackgroundTransparency = 0.15,
	BorderSizePixel = 0,
	ZIndex = 2,
	Parent = cfgCard,
})

-- UIScale pequeño para el ajuste fino de CONFIG SIZE
local cfgScale = new("UIScale", { Parent = cfgCard })

-- UIScale INVERSO: la letra crece al achicar el panel
local textScale = new("UIScale", { Parent = cfgCard })

local function updateCfgLayout()
	local cam = workspace.CurrentCamera
	local vs = cam and cam.ViewportSize or Vector2.new(1280, 720)
	local want = math.clamp(cfg.CfgScale or 1, 0.6, 1.4)
	local w = cfg.CfgCollapsed and CFG_W_MINI or CFG_W_FULL
	local h = cfg.CfgCollapsed and CFG_H_MINI or CFG_H_FULL
	local fitCap = math.min(1, (vs.X - 24) / w, (vs.Y - 24) / h)
	cfgScale.Scale = math.clamp(want, 0.35, math.max(0.35, fitCap))

	local inv = 1 / math.max(cfgScale.Scale, 0.1)
	textScale.Scale = math.clamp(inv, 1, 1.9)
	if CONFIG_SIZE_VAL then
		CONFIG_SIZE_VAL.Text = string.format("%d%%", math.floor((cfg.CfgScale or 1) * 100 + 0.5))
	end
end
updateCfgLayout()

local function clampCfgCard()
	local cam = workspace.CurrentCamera
	local vs = cam and cam.ViewportSize or Vector2.new(1280, 720)
	local sc = cfgScale.Scale
	local w = (cfg.CfgCollapsed and CFG_W_MINI or CFG_W_FULL) * sc
	local h = (cfg.CfgCollapsed and CFG_H_MINI or CFG_H_FULL) * sc
	local px = cfgCard.Position.X.Scale * vs.X + cfgCard.Position.X.Offset
	local py = cfgCard.Position.Y.Scale * vs.Y + cfgCard.Position.Y.Offset
	px = math.clamp(px, w / 2 + 8, math.max(w / 2 + 8, vs.X - w / 2 - 8))
	py = math.clamp(py, h / 2 + 8, math.max(h / 2 + 8, vs.Y - h / 2 - 8))
	cfgCard.Position = UDim2.fromOffset(px, py)
end

if workspace.CurrentCamera then
	workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
		updateCfgLayout()
		applySizeScale()
		clampCard()
		clampCfgCard()
	end)
end

-- Header config
local cfgTitle = label({
	Text = "CONFIGURACIÓN",
	Font = FONT_K,
	TextSize = 18,
	TextColor3 = C.White,
	Position = UDim2.fromOffset(20, 14),
	Size = UDim2.new(0, 200, 0, 24),
	ZIndex = 5,
	Parent = cfgCard,
})

local cfgSubtitle = label({
	Text = "NINE PACKET LAGGER",
	Font = FONT_B,
	TextSize = 10,
	TextColor3 = C.Accent2,
	Position = UDim2.fromOffset(20, 36),
	Size = UDim2.new(0, 220, 0, 14),
	ZIndex = 5,
	Parent = cfgCard,
})

-- Botones − / + (colapsar / expandir)
local headMinus = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -52, 0, 14),
	Size = UDim2.fromOffset(32, 32),
	BackgroundColor3 = C.Raise,
	AutoButtonColor = false,
	Font = FONT_K,
	TextSize = 16,
	TextColor3 = C.White,
	Text = "−",
	Visible = not cfg.CfgCollapsed,
	ZIndex = 10,
	Parent = cfgCard,
}, { corner(8) })
stroke(C.Line, 0.35, 1).Parent = headMinus

local headPlus = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -14, 0, 14),
	Size = UDim2.fromOffset(32, 32),
	BackgroundColor3 = C.Raise,
	AutoButtonColor = false,
	Font = FONT_K,
	TextSize = 16,
	TextColor3 = C.White,
	Text = "+",
	Visible = cfg.CfgCollapsed,
	ZIndex = 10,
	Parent = cfgCard,
}, { corner(8) })
stroke(C.Line, 0.35, 1).Parent = headPlus

for _, b in ipairs({headMinus, headPlus}) do
	b.MouseEnter:Connect(function()
		tween(b, 0.12, { TextColor3 = C.White, BackgroundColor3 = C.Raise2 })
	end)
	b.MouseLeave:Connect(function()
		tween(b, 0.18, { TextColor3 = C.White, BackgroundColor3 = C.Raise })
	end)
end

local cfgDivider = new("Frame", {
	Position = UDim2.fromOffset(0, 58),
	Size = UDim2.new(1, 0, 0, 1),
	BackgroundColor3 = C.Line,
	BackgroundTransparency = 0.4,
	BorderSizePixel = 0,
	ZIndex = 5,
	Parent = cfgCard,
})

local function rowBg(y, h)
	return new("Frame", {
		Position = UDim2.fromOffset(16, y),
		Size = UDim2.new(1, -32, 0, h),
		BackgroundColor3 = C.Raise,
		BackgroundTransparency = 0.15,
		BorderSizePixel = 0,
		ZIndex = 5,
		Parent = cfgCard,
	}, { corner(10) })
end

-- Fila: KEYBIND
local keyRow = rowBg(72, 46)
stroke(C.Line, 0.4, 1).Parent = keyRow

label({
	Text = "KEYBIND",
	Font = FONT_B,
	TextSize = 12,
	TextColor3 = C.Sub,
	Position = UDim2.fromOffset(14, 0),
	Size = UDim2.new(0, 120, 1, 0),
	Parent = keyRow,
})

local cap = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -10, 0.5, 0),
	Size = UDim2.fromOffset(0, 30),
	AutomaticSize = Enum.AutomaticSize.X,
	BackgroundColor3 = C.Raise2,
	AutoButtonColor = false,
	Selectable = true,
	Text = "",
	Parent = keyRow,
}, {
	corner(8),
	new("UIPadding", { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) })
})
local capStroke = stroke(C.LineHi, 0.25, 1.1)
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
	tween(capStroke, 0.18, { Color = C.LineHi })
end
paintKey()

-- Fila: POWER
local powerRow = rowBg(128, 54)
stroke(C.Line, 0.4, 1).Parent = powerRow

label({
	Text = "POWER",
	Font = FONT_B,
	TextSize = 12,
	TextColor3 = C.Sub,
	Position = UDim2.fromOffset(14, 0),
	Size = UDim2.new(0, 80, 1, 0),
	Parent = powerRow,
})

local intBox = new("TextBox", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -96, 0.5, 0),
	Size = UDim2.fromOffset(84, 32),
	BackgroundColor3 = C.Bg,
	BackgroundTransparency = 0.1,
	BorderSizePixel = 0,
	Text = tostring(cfg.Intensity),
	Font = FONT_B,
	TextSize = 13,
	TextColor3 = C.White,
	ClearTextOnFocus = false,
	TextXAlignment = Enum.TextXAlignment.Center,
	Parent = powerRow,
}, { corner(7) })
stroke(C.LineHi, 0.4).Parent = intBox

local powerMinus = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -52, 0.5, 0),
	Size = UDim2.fromOffset(34, 32),
	BackgroundColor3 = C.Raise2,
	Text = "−",
	Font = FONT_K,
	TextSize = 18,
	TextColor3 = C.White,
	AutoButtonColor = false,
	Parent = powerRow,
}, { corner(7) })
stroke(C.Line, 0.35).Parent = powerMinus

local powerPlus = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -10, 0.5, 0),
	Size = UDim2.fromOffset(34, 32),
	BackgroundColor3 = C.Raise2,
	Text = "+",
	Font = FONT_K,
	TextSize = 18,
	TextColor3 = C.White,
	AutoButtonColor = false,
	Parent = powerRow,
}, { corner(7) })
stroke(C.Line, 0.35).Parent = powerPlus

-- Fila: MENU SIZE
local menuSizeRow = rowBg(192, 54)
stroke(C.Line, 0.4, 1).Parent = menuSizeRow

label({
	Text = "MENU SIZE",
	Font = FONT_B,
	TextSize = 12,
	TextColor3 = C.Sub,
	Position = UDim2.fromOffset(14, 0),
	Size = UDim2.new(0, 100, 1, 0),
	Parent = menuSizeRow,
})

local menuSizeMinus = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -140, 0.5, 0),
	Size = UDim2.fromOffset(34, 32),
	BackgroundColor3 = C.Raise2,
	Text = "−",
	Font = FONT_K,
	TextSize = 18,
	TextColor3 = C.White,
	AutoButtonColor = false,
	Parent = menuSizeRow,
}, { corner(7) })
stroke(C.Line, 0.35).Parent = menuSizeMinus

MENU_SIZE_VAL = label({
	Text = string.format("%d%%", math.floor((cfg.SizeScale or 1) * 100 + 0.5)),
	Font = FONT_B,
	TextSize = 13,
	TextColor3 = C.Accent2,
	TextXAlignment = Enum.TextXAlignment.Center,
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -52, 0.5, 0),
	Size = UDim2.fromOffset(84, 32),
	Parent = menuSizeRow,
})

local menuSizePlus = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -10, 0.5, 0),
	Size = UDim2.fromOffset(34, 32),
	BackgroundColor3 = C.Raise2,
	Text = "+",
	Font = FONT_K,
	TextSize = 18,
	TextColor3 = C.White,
	AutoButtonColor = false,
	Parent = menuSizeRow,
}, { corner(7) })
stroke(C.Line, 0.35).Parent = menuSizePlus

local function changeMenuSize(delta)
	cfg.SizeScale = math.clamp((cfg.SizeScale or 1) + delta, 0.5, 2.5)
	applySizeScale()
	clampCard()
	cfg.CardPos = packPos(card.Position)
	save()
end

menuSizeMinus.MouseButton1Click:Connect(function() changeMenuSize(-0.1) end)
menuSizePlus.MouseButton1Click:Connect(function() changeMenuSize(0.1) end)

-- Fila: CONFIG SIZE
local configSizeRow = rowBg(256, 54)
stroke(C.Line, 0.4, 1).Parent = configSizeRow

label({
	Text = "CONFIG SIZE",
	Font = FONT_B,
	TextSize = 12,
	TextColor3 = C.Sub,
	Position = UDim2.fromOffset(14, 0),
	Size = UDim2.new(0, 100, 1, 0),
	Parent = configSizeRow,
})

local configSizeMinus = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -140, 0.5, 0),
	Size = UDim2.fromOffset(34, 32),
	BackgroundColor3 = C.Raise2,
	Text = "−",
	Font = FONT_K,
	TextSize = 18,
	TextColor3 = C.White,
	AutoButtonColor = false,
	Parent = configSizeRow,
}, { corner(7) })
stroke(C.Line, 0.35).Parent = configSizeMinus

CONFIG_SIZE_VAL = label({
	Text = string.format("%d%%", math.floor((cfg.CfgScale or 1) * 100 + 0.5)),
	Font = FONT_B,
	TextSize = 13,
	TextColor3 = C.Accent2,
	TextXAlignment = Enum.TextXAlignment.Center,
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -52, 0.5, 0),
	Size = UDim2.fromOffset(84, 32),
	Parent = configSizeRow,
})

local configSizePlus = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -10, 0.5, 0),
	Size = UDim2.fromOffset(34, 32),
	BackgroundColor3 = C.Raise2,
	Text = "+",
	Font = FONT_K,
	TextSize = 18,
	TextColor3 = C.White,
	AutoButtonColor = false,
	Parent = configSizeRow,
}, { corner(7) })
stroke(C.Line, 0.35).Parent = configSizePlus

local function changeConfigSize(delta)
	cfg.CfgScale = math.clamp((cfg.CfgScale or 1) + delta, 0.6, 1.4)
	updateCfgLayout()
	clampCfgCard()
	cfg.CfgPos = packPos(cfgCard.Position)
	save()
end

configSizeMinus.MouseButton1Click:Connect(function() changeConfigSize(-0.1) end)
configSizePlus.MouseButton1Click:Connect(function() changeConfigSize(0.1) end)

-- Fila: CFRAME WALK
local walkRow = rowBg(320, 138)
stroke(C.Line, 0.4, 1).Parent = walkRow

label({
	Text = "CFRAME WALK",
	Font = FONT_B,
	TextSize = 12,
	TextColor3 = C.Sub,
	Position = UDim2.fromOffset(14, 8),
	Size = UDim2.new(1, -28, 0, 16),
	Parent = walkRow,
})

label({
	Text = "studs",
	Font = FONT,
	TextSize = 10,
	TextColor3 = C.Dim,
	Position = UDim2.fromOffset(14, 32),
	Size = UDim2.fromOffset(40, 28),
	Parent = walkRow,
})

local studsInput = new("TextBox", {
	Position = UDim2.fromOffset(54, 32),
	Size = UDim2.fromOffset(72, 28),
	BackgroundColor3 = C.Bg,
	BackgroundTransparency = 0.1,
	BorderSizePixel = 0,
	Text = tostring(cfg.WalkStuds),
	Font = FONT_B,
	TextSize = 12,
	TextColor3 = C.White,
	ClearTextOnFocus = false,
	TextXAlignment = Enum.TextXAlignment.Center,
	Parent = walkRow,
}, { corner(7) })
stroke(C.LineHi, 0.45).Parent = studsInput

label({
	Text = "delay",
	Font = FONT,
	TextSize = 10,
	TextColor3 = C.Dim,
	Position = UDim2.fromOffset(140, 32),
	Size = UDim2.fromOffset(40, 28),
	Parent = walkRow,
})

local delayInput = new("TextBox", {
	Position = UDim2.fromOffset(180, 32),
	Size = UDim2.fromOffset(72, 28),
	BackgroundColor3 = C.Bg,
	BackgroundTransparency = 0.1,
	BorderSizePixel = 0,
	Text = tostring(cfg.WalkDelay),
	Font = FONT_B,
	TextSize = 12,
	TextColor3 = C.White,
	ClearTextOnFocus = false,
	TextXAlignment = Enum.TextXAlignment.Center,
	Parent = walkRow,
}, { corner(7) })
stroke(C.LineHi, 0.45).Parent = delayInput

local walkBtn = new("TextButton", {
	Position = UDim2.fromOffset(14, 72),
	Size = UDim2.new(1, -28, 0, 50),
	BackgroundColor3 = C.Raise2,
	AutoButtonColor = false,
	Font = FONT_K,
	TextSize = 13,
	TextColor3 = C.White,
	Text = "START WALK",
	Parent = walkRow,
}, { corner(9) })
local walkBtnStroke = stroke(C.LineHi, 0.25, 1.2)
walkBtnStroke.Parent = walkBtn

local walkThread = nil

local function paintWalk()
	if walking then
		walkBtn.Text = "STOP WALK"
		walkBtn.BackgroundColor3 = C.Accent
		tween(walkBtnStroke, 0.2, { Color = C.Accent2 })
	else
		walkBtn.Text = "START WALK"
		walkBtn.BackgroundColor3 = C.Raise2
		tween(walkBtnStroke, 0.2, { Color = C.LineHi })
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

-- Fila: LOCK
local lockRow = rowBg(472, 46)
stroke(C.Line, 0.4, 1).Parent = lockRow

label({
	Text = "LOCK POSITION",
	Font = FONT_B,
	TextSize = 12,
	TextColor3 = C.Sub,
	Position = UDim2.fromOffset(14, 0),
	Size = UDim2.new(1, -120, 1, 0),
	Parent = lockRow,
})

local lockSwitch = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -10, 0.5, 0),
	Size = UDim2.fromOffset(58, 28),
	BackgroundColor3 = cfg.Locked and C.Accent or C.Off,
	Text = cfg.Locked and "ON" or "OFF",
	Font = FONT_K,
	TextSize = 10,
	TextColor3 = C.White,
	Parent = lockRow,
}, { corner(14) })

lockSwitch.MouseButton1Click:Connect(function()
	cfg.Locked = not cfg.Locked
	lockSwitch.Text = cfg.Locked and "ON" or "OFF"
	tween(lockSwitch, 0.18, { BackgroundColor3 = cfg.Locked and C.Accent or C.Off })
	save()
end)

-- Footer
local footer = label({
	Text = "v1.0 · NINE",
	Font = FONT,
	TextSize = 10,
	TextColor3 = C.Dim,
	AnchorPoint = Vector2.new(0, 1),
	Position = UDim2.new(0, 20, 1, -14),
	Size = UDim2.new(0, 100, 0, 14),
	ZIndex = 5,
	Parent = cfgCard,
})

local resetBtn = new("TextButton", {
	AnchorPoint = Vector2.new(1, 1),
	Position = UDim2.new(1, -16, 1, -10),
	Size = UDim2.fromOffset(96, 30),
	BackgroundColor3 = C.Raise,
	AutoButtonColor = false,
	Font = FONT_B,
	TextSize = 11,
	TextColor3 = C.Dim,
	Text = "RESET POS",
	ZIndex = 5,
	Parent = cfgCard,
}, { corner(7) })
stroke(C.Line, 0.4, 1).Parent = resetBtn

resetBtn.MouseButton1Click:Connect(function()
	card.Position = UDim2.new(0.5, 0, 0, 18)
	cfg.CardPos = packPos(card.Position)
	clampCard()
	save()
end)

--------------------------------------------------------------------------
-- Drag del menú de configuración
--------------------------------------------------------------------------
local cfgDrag = new("TextButton", {
	Position = UDim2.fromOffset(0, 0),
	Size = UDim2.new(1, -110, 0, 58),
	BackgroundTransparency = 1,
	Text = "",
	AutoButtonColor = false,
	Active = true,
	Selectable = false,
	ZIndex = 8,
	Parent = cfgCard,
})

do
	local dragging = false
	local dragInput = nil
	local startInputPosition = nil
	local startCardPosition = nil

	local function beginDrag(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1
			and input.UserInputType ~= Enum.UserInputType.Touch then
			return
		end
		dragging = true
		dragInput = input
		startInputPosition = input.Position
		startCardPosition = cfgCard.Position
	end

	local function moveDrag(inputPosition)
		if not dragging then return end
		local delta = (inputPosition - startInputPosition) / math.max(cfgScale.Scale, 0.01)
		cfgCard.Position = UDim2.new(
			startCardPosition.X.Scale,
			startCardPosition.X.Offset + delta.X,
			startCardPosition.Y.Scale,
			startCardPosition.Y.Offset + delta.Y
		)
		clampCfgCard()
	end

	local function finishDrag()
		if not dragging then return end
		dragging = false
		dragInput = nil
		cfg.CfgPos = packPos(cfgCard.Position)
		save()
	end

	cfgDrag.InputBegan:Connect(beginDrag)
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
-- Colapsar / Expandir
--------------------------------------------------------------------------
local cfgBodyList = {
	keyRow, powerRow, menuSizeRow, configSizeRow, walkRow, lockRow,
	resetBtn, footer, cfgDivider, cfgSubtitle
}

local function setCfgCollapsed(collapsed)
	cfg.CfgCollapsed = collapsed

	if collapsed then
		headMinus.Visible = false
		headPlus.Visible = true
		headPlus.Position = UDim2.new(1, -14, 0, 13)
		for _, v in ipairs(cfgBodyList) do v.Visible = false end
		cfgCard.Size = UDim2.fromOffset(CFG_W_MINI, CFG_H_MINI)
		cfgTitle.Text = "NINE PACKET LAGGER"
		cfgTitle.TextSize = 15
		cfgTitle.Position = UDim2.fromOffset(16, 18)
	else
		headMinus.Visible = true
		headPlus.Visible = false
		for _, v in ipairs(cfgBodyList) do v.Visible = true end
		cfgCard.Size = UDim2.fromOffset(CFG_W_FULL, CFG_H_FULL)
		cfgTitle.Text = "CONFIGURACIÓN"
		cfgTitle.TextSize = 18
		cfgTitle.Position = UDim2.fromOffset(20, 14)
	end

	updateCfgLayout()
	clampCfgCard()
	cfg.CfgPos = packPos(cfgCard.Position)
	save()
end

headMinus.MouseButton1Click:Connect(function()
	setCfgCollapsed(true)
end)

headPlus.MouseButton1Click:Connect(function()
	setCfgCollapsed(false)
end)

--------------------------------------------------------------------------
-- Abrir / Cerrar config
--------------------------------------------------------------------------
local function openConfig()
	cfgGui.Enabled = true
	setCfgCollapsed(cfg.CfgCollapsed or false)
	updateCfgLayout()
	clampCfgCard()
	local targetScale = cfgScale.Scale
	cfgScale.Scale = targetScale * 0.85
	cfgCard.BackgroundTransparency = 1
	tween(cfgScale, 0.22, { Scale = targetScale }, Enum.EasingStyle.Back)
	tween(cfgCard, 0.22, { BackgroundTransparency = 0.03 })
end

local function closeConfig()
	cfgGui.Enabled = false
end

gearBtn.MouseButton1Click:Connect(function()
	if cfgGui.Enabled then
		closeConfig()
	else
		openConfig()
	end
end)

--------------------------------------------------------------------------
-- Intensity
--------------------------------------------------------------------------
local function clampIntensity(v)
	v = tonumber(v)
	if not v then return cfg.Intensity end
	return math.clamp(math.floor(v), 1, 100000)
end

local function setIntensity(v)
	cfg.Intensity = clampIntensity(v)
	intBox.Text = tostring(cfg.Intensity)
	save()
end

powerMinus.MouseButton1Click:Connect(function() setIntensity(cfg.Intensity - 500) end)
powerPlus.MouseButton1Click:Connect(function() setIntensity(cfg.Intensity + 500) end)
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
-- Render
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
		tween(btnStroke, t, { Color = C.Accent2, Transparency = 0.05 })
		tween(stateText, t, { TextColor3 = C.White })
		stateText.Text = "DISABLE"
		sweep.Visible = true
		sweep.Position = UDim2.new(0, -70, 0, 0)

		local loop = TweenInfo.new(1.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1)
		local sweepTw = TweenService:Create(sweep, loop, { Position = UDim2.new(1, 0, 0, 0) })
		sweepTw:Play()
		table.insert(pulseTweens, sweepTw)
	else
		tween(wash, t, { Size = UDim2.fromScale(0, 1) }, Enum.EasingStyle.Quint)
		tween(btnStroke, t, { Color = C.Line, Transparency = 0.2 })
		tween(stateText, t, { TextColor3 = C.White })
		stateText.Text = "ENABLE"
		subText.Text = ""
		sweep.Visible = false
	end
end

setActive = function(v)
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
		tween(btnStroke, 0.14, { Color = C.LineHi })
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
_G.NinePacketLagger = {
	On = function(fn) table.insert(hooks, fn) end,
	Get = function() return active end,
	Set = function(v) setActive(v) end,
	Key = function() return cfg.Key end,
	Walk = function() return walking end,
	SetWalk = function(v)
		if v ~= walking then walkBtn.MouseButton1Click:Fire() end
	end,
	OpenConfig = openConfig,
	CloseConfig = closeConfig,
	SetSize = function(s)
		cfg.SizeScale = math.clamp(s, 0.5, 2.5)
		applySizeScale()
		clampCard()
		cfg.CardPos = packPos(card.Position)
		save()
	end,
	SetCfgSize = function(s)
		cfg.CfgScale = math.clamp(s, 0.6, 1.4)
		updateCfgLayout()
		clampCfgCard()
		cfg.CfgPos = packPos(cfgCard.Position)
		save()
	end,
}

--------------------------------------------------------------------------
-- Start
--------------------------------------------------------------------------
paintWalk()
render(true)
applySizeScale()
updateCfgLayout()
clampCard()
clampCfgCard()
setCfgCollapsed(cfg.CfgCollapsed)
save()