-- Desire DNS (UI Blanco/Gris + botón rojo con brillo plateado + Auto Steal)
if _G.__DesireDNS and _G.__DesireDNS.Destroy then
	pcall(_G.__DesireDNS.Destroy)
end

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local RS = game:GetService("ReplicatedStorage")
local UIS = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local LP = Players.LocalPlayer

local NET_INDEX = 807
local CFG_PATH = "DesireDNS_cfg.json"
local POWER_MIN, POWER_MAX = 100000, 50000000
local DELAY_MIN, DELAY_MAX = 0.01, 10
local DEFAULT_POWER, DEFAULT_DELAY = 4200000, 0.18
local TITLE_IMAGE_ID = "rbxassetid://117676787252566"

pcall(function()
	game:GetService("NetworkClient"):SetOutgoingKBPSLimit(math.huge)
end)

local cfgCache, saveToken = nil, 0
local function loadCfg()
	if cfgCache then return cfgCache end
	local ok, raw = pcall(function()
		if isfile and isfile(CFG_PATH) then return readfile(CFG_PATH) end
	end)
	if ok and type(raw) == "string" and raw ~= "" then
		local ok2, data = pcall(function() return HttpService:JSONDecode(raw) end)
		if ok2 and type(data) == "table" then cfgCache = data; return cfgCache end
	end
	cfgCache = {}
	return cfgCache
end

local function saveCfg(key, val)
	local data = loadCfg()
	data[key] = val
	saveToken += 1
	local token = saveToken
	task.delay(0.35, function()
		if token ~= saveToken then return end
		local ok, enc = pcall(function() return HttpService:JSONEncode(data) end)
		if ok and writefile then pcall(writefile, CFG_PATH, enc) end
	end)
end

local cfg = loadCfg()
cfg.power = math.clamp(math.floor(tonumber(cfg.power) or DEFAULT_POWER), POWER_MIN, POWER_MAX)
cfg.delay = math.clamp(tonumber(cfg.delay) or DEFAULT_DELAY, DELAY_MIN, DELAY_MAX)
cfg.guiPercent = math.clamp(tonumber(cfg.guiPercent) or 100, 70, 150)
cfg.open = cfg.open ~= false
local isOpen = cfg.open == true
local uiLocked = cfg.locked == true
local autoCarry = cfg.autoCarry == true
local streamerOn = cfg.streamer == true
local MASK = "••••"

local initPos = UDim2.new(0.5, -118, 0.30, 0)
if type(cfg.pos) == "table" and #cfg.pos == 4 then
	local sx, ox, sy, oy = cfg.pos[1], cfg.pos[2], cfg.pos[3], cfg.pos[4]
	if type(sx) == "number" and type(ox) == "number" and type(sy) == "number" and type(oy) == "number" then
		local testPos = UDim2.new(sx, ox, sy, oy)
		local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(800, 600)
		if testPos.X.Offset > -200 and testPos.X.Offset < vp.X and testPos.Y.Offset > -100 and testPos.Y.Offset < vp.Y then
			initPos = testPos
		end
	end
end

-- ===== PALETA: NEGRO / BLANCO / GRIS / PLATEADO (rojo solo botón principal) =====
local C = {
	bg = Color3.fromRGB(8, 8, 10),
	bg2 = Color3.fromRGB(16, 16, 20),
	input = Color3.fromRGB(26, 26, 32),
	inputLight = Color3.fromRGB(38, 38, 46),
	stroke = Color3.fromRGB(105, 105, 115),
	white = Color3.fromRGB(255, 255, 255),
	silver = Color3.fromRGB(220, 220, 232),
	silverMid = Color3.fromRGB(150, 150, 165),
	silverDark = Color3.fromRGB(85, 85, 95),
	dim = Color3.fromRGB(165, 165, 175),
	black = Color3.fromRGB(0, 0, 0),
	red = Color3.fromRGB(255, 30, 30),
	redDeep = Color3.fromRGB(165, 12, 12),
}

local function New(class, props)
	local o = Instance.new(class)
	for k, v in pairs(props or {}) do o[k] = v end
	return o
end

local function corner(o, r)
	return New("UICorner", { CornerRadius = UDim.new(0, r), Parent = o })
end

local function styleText(obj, size)
	obj.Font = Enum.Font.GothamBlack
	if size then obj.TextSize = size end
	obj.TextColor3 = C.white
	pcall(function()
		obj.TextStrokeColor3 = C.black
		obj.TextStrokeTransparency = 0
	end)
end

local function styleBox(box, size)
	box.Font = Enum.Font.GothamBlack
	box.TextSize = size or 11
	box.TextColor3 = C.white
	box.PlaceholderColor3 = C.dim
	pcall(function()
		box.TextStrokeColor3 = C.black
		box.TextStrokeTransparency = 0
	end)
end

local function guiParent()
	if gethui then
		local ok, h = pcall(gethui)
		if ok and h then return h end
	end
	local okCore = pcall(function()
		local test = Instance.new("Folder")
		test.Parent = CoreGui
		test:Destroy()
	end)
	if okCore then return CoreGui end
	return LP:WaitForChild("PlayerGui")
end

local WIDTH = 238
local HEADER_H = 48
local BTN_H = 38
local BTN_Y_IN_BODY = 184
local CORNER_WIN = 16
local CORNER_ROW = 9

local gui = New("ScreenGui", {
	Name = "DesireDNS",
	ResetOnSpawn = false,
	DisplayOrder = 2147483000,
	IgnoreGuiInset = true,
})

local win = New("Frame", {
	Position = initPos,
	Size = UDim2.fromOffset(WIDTH, HEADER_H + BTN_Y_IN_BODY + BTN_H + 12),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	Active = true,
	ClipsDescendants = false,
	Parent = gui,
})
local guiScale = New("UIScale", { Scale = cfg.guiPercent / 100, Parent = win })

-- Sombra negra + resplandor plateado
local shadowImg = New("ImageLabel", {
	Position = UDim2.new(0, -16, 0, -14),
	Size = UDim2.new(1, 32, 1, 38),
	BackgroundTransparency = 1,
	Image = "rbxassetid://6014863297",
	ScaleType = Enum.ScaleType.Slice,
	SliceCenter = Rect.new(49, 49, 450, 450),
	ImageColor3 = C.black,
	ImageTransparency = 0.22,
	ZIndex = 1,
	Parent = win,
})
local glowImg = New("ImageLabel", {
	Position = UDim2.new(0, -18, 0, -14),
	Size = UDim2.new(1, 36, 1, 38),
	BackgroundTransparency = 1,
	Image = "rbxassetid://6014863297",
	ScaleType = Enum.ScaleType.Slice,
	SliceCenter = Rect.new(49, 49, 450, 450),
	ImageColor3 = C.silver,
	ImageTransparency = 0.80,
	ZIndex = 1,
	Parent = win,
})

local clip = New("Frame", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ClipsDescendants = true,
	ZIndex = 2,
	Parent = win,
})
corner(clip, CORNER_WIN)

local bgFrame = New("Frame", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundColor3 = C.bg,
	BackgroundTransparency = 0.04,
	BorderSizePixel = 0,
	ZIndex = 2,
	Parent = clip,
})
corner(bgFrame, CORNER_WIN)

-- Gradiente negro → gris → plata → gris → negro
local bgGradient = New("UIGradient", {
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(4, 4, 6)),
		ColorSequenceKeypoint.new(0.28, Color3.fromRGB(24, 24, 30)),
		ColorSequenceKeypoint.new(0.50, Color3.fromRGB(150, 150, 168)),
		ColorSequenceKeypoint.new(0.72, Color3.fromRGB(24, 24, 30)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(4, 4, 6)),
	}),
	Rotation = 28,
	Transparency = NumberSequence.new(0.55),
	Parent = bgFrame,
})

task.spawn(function()
	while gui.Parent do
		TweenService:Create(bgGradient, TweenInfo.new(5.0, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
			Offset = Vector2.new(0.38, 0.2), Rotation = 44,
		}):Play()
		task.wait(5.0)
		TweenService:Create(bgGradient, TweenInfo.new(5.0, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
			Offset = Vector2.new(-0.38, -0.2), Rotation = 12,
		}):Play()
		task.wait(5.0)
	end
end)

local function createOrb(size, alpha, col)
	local orb = New("Frame", {
		Size = UDim2.fromOffset(size, size),
		Position = UDim2.fromOffset(math.random(0, WIDTH - 30), math.random(0, 220)),
		BackgroundColor3 = col,
		BackgroundTransparency = alpha,
		BorderSizePixel = 0,
		Active = false,
		ZIndex = 2,
		Parent = clip,
	})
	corner(orb, size / 2)
	task.spawn(function()
		while orb.Parent do
			TweenService:Create(orb, TweenInfo.new(math.random(6, 11), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
				Position = UDim2.fromOffset(math.random(-30, WIDTH - 10), math.random(-20, 300)),
			}):Play()
			task.wait(math.random(6, 11))
		end
	end)
end
createOrb(140, 0.86, Color3.fromRGB(210, 210, 225))
createOrb(95, 0.90, Color3.fromRGB(32, 32, 38))
createOrb(60, 0.88, Color3.fromRGB(245, 245, 255))
createOrb(44, 0.91, Color3.fromRGB(80, 80, 92))

-- Contorno negro + línea plateada interior
local innerBorder = New("Frame", {
	Size = UDim2.new(1, -2, 1, -2),
	Position = UDim2.fromOffset(1, 1),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ZIndex = 4,
	Parent = clip,
})
corner(innerBorder, CORNER_WIN - 1)
local blackStroke = New("UIStroke", {
	Color = C.black,
	Thickness = 2.2,
	Transparency = 0,
	Parent = innerBorder,
})
New("UIStroke", {
	Color = C.silverDark,
	Thickness = 0.8,
	Transparency = 0.5,
	Parent = innerBorder,
})

-- ===== HEADER =====
local head = New("Frame", {
	Size = UDim2.new(1, 0, 0, HEADER_H),
	BackgroundColor3 = C.bg2,
	BackgroundTransparency = 0.5,
	BorderSizePixel = 0,
	ZIndex = 5,
	Parent = clip,
})
corner(head, CORNER_WIN)
New("Frame", {
	Size = UDim2.new(1, 0, 0, 14),
	Position = UDim2.new(0, 0, 1, -14),
	BackgroundColor3 = C.bg2,
	BackgroundTransparency = 0.5,
	BorderSizePixel = 0,
	ZIndex = 5,
	Parent = head,
})

New("ImageLabel", {
	Position = UDim2.fromOffset(12, 4),
	Size = UDim2.fromOffset(126, 40),
	BackgroundTransparency = 1,
	Image = TITLE_IMAGE_ID,
	ScaleType = Enum.ScaleType.Fit,
	ImageColor3 = C.white,
	ZIndex = 6,
	Parent = head,
})

-- Línea animada blanca/plateada
local separator = New("Frame", {
	Position = UDim2.new(0, 12, 0, HEADER_H - 1),
	Size = UDim2.new(1, -24, 0, 1.5),
	BackgroundColor3 = C.white,
	BorderSizePixel = 0,
	ZIndex = 6,
	Parent = clip,
})
local sepGrad = New("UIGradient", {
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, C.silverDark),
		ColorSequenceKeypoint.new(0.35, C.silver),
		ColorSequenceKeypoint.new(0.5, C.white),
		ColorSequenceKeypoint.new(0.65, C.silver),
		ColorSequenceKeypoint.new(1, C.silverDark),
	}),
	Parent = separator,
})
task.spawn(function()
	while separator.Parent do
		TweenService:Create(sepGrad, TweenInfo.new(2.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
			Offset = Vector2.new(0.6, 0),
		}):Play()
		task.wait(2.4)
		TweenService:Create(sepGrad, TweenInfo.new(2.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
			Offset = Vector2.new(-0.6, 0),
		}):Play()
		task.wait(2.4)
	end
end)

local lockBtn = New("TextButton", {
	BackgroundColor3 = C.input,
	BackgroundTransparency = 0.3,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Selectable = true,
	Text = "LOCK",
	Position = UDim2.new(1, -78, 0.5, -11),
	Size = UDim2.fromOffset(44, 22),
	ZIndex = 6,
	Parent = head,
})
styleText(lockBtn, 9)
corner(lockBtn, 7)
local lockStroke = New("UIStroke", { Color = C.stroke, Thickness = 1, Transparency = 0.22, Parent = lockBtn })
local lockScale = New("UIScale", { Scale = 1, Parent = lockBtn })

local minBtn = New("TextButton", {
	BackgroundColor3 = C.input,
	BackgroundTransparency = 0.3,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Selectable = true,
	Text = "–",
	Position = UDim2.new(1, -29, 0.5, -11),
	Size = UDim2.fromOffset(22, 22),
	ZIndex = 6,
	Parent = head,
})
styleText(minBtn, 14)
corner(minBtn, 7)
local minStroke = New("UIStroke", { Color = C.stroke, Thickness = 1, Transparency = 0.22, Parent = minBtn })
local minScale = New("UIScale", { Scale = 1, Parent = minBtn })

-- ===== BODY =====
local body = New("Frame", {
	Position = UDim2.fromOffset(0, HEADER_H),
	Size = UDim2.new(1, 0, 1, -HEADER_H),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ZIndex = 6,
	Parent = clip,
})

local function makeRow(y, h, labelText)
	local row = New("Frame", {
		Position = UDim2.fromOffset(10, y),
		Size = UDim2.new(1, -20, 0, h),
		BackgroundColor3 = C.input,
		BackgroundTransparency = 0.38,
		BorderSizePixel = 0,
		ZIndex = 7,
		Parent = body,
	})
	corner(row, CORNER_ROW)
	local st = New("UIStroke", { Color = C.stroke, Thickness = 1, Transparency = 0.28, Parent = row })
	local lbl = New("TextLabel", {
		BackgroundTransparency = 1,
		Text = labelText,
		TextXAlignment = Enum.TextXAlignment.Left,
		Position = UDim2.fromOffset(10, 0),
		Size = UDim2.new(0, 64, 1, 0),
		ZIndex = 8,
		Parent = row,
	})
	styleText(lbl, 10)
	row.MouseEnter:Connect(function()
		TweenService:Create(st, TweenInfo.new(0.15), { Color = C.silver, Transparency = 0 }):Play()
		TweenService:Create(row, TweenInfo.new(0.15), { BackgroundTransparency = 0.26 }):Play()
	end)
	row.MouseLeave:Connect(function()
		TweenService:Create(st, TweenInfo.new(0.18), { Color = C.stroke, Transparency = 0.28 }):Play()
		TweenService:Create(row, TweenInfo.new(0.18), { BackgroundTransparency = 0.38 }):Play()
	end)
	return row, lbl, st
end

-- POWER
local powerRow = makeRow(8, 32, "POWER")
local powerBox = New("TextBox", {
	Position = UDim2.new(1, -82, 0.5, -11),
	Size = UDim2.fromOffset(72, 22),
	BackgroundColor3 = C.bg,
	BackgroundTransparency = 0.22,
	BorderSizePixel = 0,
	Text = string.format("%g", cfg.power / 1000000),
	PlaceholderText = "M",
	ClearTextOnFocus = false,
	TextXAlignment = Enum.TextXAlignment.Center,
	ZIndex = 9,
	Parent = powerRow,
})
styleBox(powerBox, 11)
corner(powerBox, 7)
local powerStroke = New("UIStroke", { Color = C.stroke, Thickness = 1, Transparency = 0.3, Parent = powerBox })

-- DELAY
local delayRow = makeRow(46, 32, "DELAY")
local delayBox = New("TextBox", {
	Position = UDim2.new(1, -82, 0.5, -11),
	Size = UDim2.fromOffset(72, 22),
	BackgroundColor3 = C.bg,
	BackgroundTransparency = 0.22,
	BorderSizePixel = 0,
	Text = string.format("%g", cfg.delay),
	PlaceholderText = "s",
	ClearTextOnFocus = false,
	TextXAlignment = Enum.TextXAlignment.Center,
	ZIndex = 9,
	Parent = delayRow,
})
styleBox(delayBox, 11)
corner(delayBox, 7)
local delayStroke = New("UIStroke", { Color = C.stroke, Thickness = 1, Transparency = 0.3, Parent = delayBox })

-- Keybind
local keyRow = makeRow(84, 26, "Keybind")
local toggleKey = Enum.KeyCode.X
if type(cfg.key) == "string" then
	toggleKey = Enum.KeyCode[cfg.key] or Enum.KeyCode.X
end
local keyBtn = New("TextButton", {
	BackgroundColor3 = C.bg2,
	BackgroundTransparency = 0.3,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Selectable = true,
	Text = "[" .. toggleKey.Name .. "]",
	Position = UDim2.new(1, -68, 0.5, -10),
	Size = UDim2.fromOffset(60, 20),
	ZIndex = 9,
	Parent = keyRow,
})
styleText(keyBtn, 10)
corner(keyBtn, 6)
local keyStroke = New("UIStroke", { Color = C.stroke, Thickness = 1, Transparency = 0.3, Parent = keyBtn })
local keyScale = New("UIScale", { Scale = 1, Parent = keyBtn })

-- GUI size
local guiRow = makeRow(116, 26, "GUI")
local guiMinus = New("TextButton", {
	BackgroundColor3 = C.bg2,
	BackgroundTransparency = 0.3,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = "−",
	Position = UDim2.new(1, -82, 0.5, -10),
	Size = UDim2.fromOffset(22, 20),
	ZIndex = 9,
	Parent = guiRow,
})
styleText(guiMinus, 14)
corner(guiMinus, 6)
local guiMinusScale = New("UIScale", { Scale = 1, Parent = guiMinus })

local guiSizeLabel = New("TextLabel", {
	BackgroundTransparency = 1,
	Text = tostring(cfg.guiPercent) .. "%",
	TextXAlignment = Enum.TextXAlignment.Center,
	Position = UDim2.new(1, -58, 0.5, -10),
	Size = UDim2.fromOffset(32, 20),
	ZIndex = 9,
	Parent = guiRow,
})
styleText(guiSizeLabel, 9)
local guiLabelScale = New("UIScale", { Scale = 1, Parent = guiSizeLabel })

local guiPlus = New("TextButton", {
	BackgroundColor3 = C.bg2,
	BackgroundTransparency = 0.3,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = "+",
	Position = UDim2.new(1, -24, 0.5, -10),
	Size = UDim2.fromOffset(22, 20),
	ZIndex = 9,
	Parent = guiRow,
})
styleText(guiPlus, 14)
corner(guiPlus, 6)
local guiPlusScale = New("UIScale", { Scale = 1, Parent = guiPlus })

-- STREAM + AUTO STEAL
local streamBtn = New("TextButton", {
	BackgroundColor3 = C.input,
	BackgroundTransparency = 0.35,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = "STREAM OFF",
	Position = UDim2.fromOffset(10, 148),
	Size = UDim2.new(0.5, -14, 0, 25),
	ZIndex = 7,
	Parent = body,
})
styleText(streamBtn, 9)
corner(streamBtn, 8)
local streamStroke = New("UIStroke", { Color = C.stroke, Thickness = 1, Transparency = 0.25, Parent = streamBtn })
local streamScale = New("UIScale", { Scale = 1, Parent = streamBtn })

local carryBtn = New("TextButton", {
	BackgroundColor3 = C.input,
	BackgroundTransparency = 0.35,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = "AUTO STEAL OFF",
	Position = UDim2.new(0.5, 2, 0, 148),
	Size = UDim2.new(0.5, -12, 0, 25),
	ZIndex = 7,
	Parent = body,
})
styleText(carryBtn, 9)
corner(carryBtn, 8)
local carryStroke = New("UIStroke", { Color = C.stroke, Thickness = 1, Transparency = 0.25, Parent = carryBtn })
local carryScale = New("UIScale", { Scale = 1, Parent = carryBtn })

-- ===== BOTÓN PRINCIPAL ROJO CON PLATA MOVIÉNDOSE =====
local btn = New("TextButton", {
	Position = UDim2.fromOffset(10, HEADER_H + BTN_Y_IN_BODY),
	Size = UDim2.new(1, -20, 0, BTN_H),
	AutoButtonColor = false,
	Selectable = true,
	Text = "INACTIVE",
	BackgroundColor3 = C.red,
	BackgroundTransparency = 0,
	BorderSizePixel = 0,
	ZIndex = 12,
	Parent = clip,
})
styleText(btn, 14)
corner(btn, 11)
local btnScale = New("UIScale", { Scale = 1, Parent = btn })
local btnStroke = New("UIStroke", {
	Color = C.black,
	Thickness = 2,
	Transparency = 0.1,
	Parent = btn,
})

local btnGrad = New("UIGradient", {
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(155, 10, 10)),
		ColorSequenceKeypoint.new(0.22, Color3.fromRGB(220, 20, 20)),
		ColorSequenceKeypoint.new(0.40, Color3.fromRGB(235, 235, 245)),
		ColorSequenceKeypoint.new(0.50, Color3.fromRGB(175, 175, 188)),
		ColorSequenceKeypoint.new(0.60, Color3.fromRGB(245, 245, 255)),
		ColorSequenceKeypoint.new(0.78, Color3.fromRGB(220, 20, 20)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(155, 10, 10)),
	}),
	Rotation = 18,
	Offset = Vector2.new(-0.5, 0),
	Parent = btn,
})

local btnSheen = New("Frame", {
	Size = UDim2.new(1, -4, 0, 12),
	Position = UDim2.new(0, 2, 0, 2),
	BackgroundColor3 = C.white,
	BackgroundTransparency = 0.82,
	BorderSizePixel = 0,
	ZIndex = 13,
	Parent = btn,
})
corner(btnSheen, 8)

-- ===== HOVER / PRESS =====
local function addHoverPress(button, scaleObj, strokeObj, baseStrokeTrans, skipBg)
	local baseTrans = button.BackgroundTransparency
	button.MouseEnter:Connect(function()
		if not skipBg then
			TweenService:Create(button, TweenInfo.new(0.14), { BackgroundTransparency = math.max(0, baseTrans - 0.12) }):Play()
		end
		if scaleObj then
			TweenService:Create(scaleObj, TweenInfo.new(0.14, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.045 }):Play()
		end
		if strokeObj then
			TweenService:Create(strokeObj, TweenInfo.new(0.14), { Color = C.white, Transparency = 0 }):Play()
		end
	end)
	button.MouseLeave:Connect(function()
		if not skipBg then
			TweenService:Create(button, TweenInfo.new(0.16), { BackgroundTransparency = baseTrans }):Play()
		end
		if scaleObj then
			TweenService:Create(scaleObj, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
		end
		if strokeObj then
			TweenService:Create(strokeObj, TweenInfo.new(0.16), { Color = C.stroke, Transparency = baseStrokeTrans or 0.22 }):Play()
		end
	end)
	button.MouseButton1Down:Connect(function()
		if scaleObj then
			TweenService:Create(scaleObj, TweenInfo.new(0.07), { Scale = 0.92 }):Play()
		end
	end)
	button.MouseButton1Up:Connect(function()
		if scaleObj then
			TweenService:Create(scaleObj, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.04 }):Play()
			task.delay(0.15, function()
				TweenService:Create(scaleObj, TweenInfo.new(0.12), { Scale = 1 }):Play()
			end)
		end
	end)
end

addHoverPress(lockBtn, lockScale, lockStroke, 0.22)
addHoverPress(minBtn, minScale, minStroke, 0.22)
addHoverPress(keyBtn, keyScale, keyStroke, 0.3)
addHoverPress(guiMinus, guiMinusScale, nil, nil)
addHoverPress(guiPlus, guiPlusScale, nil, nil)
addHoverPress(streamBtn, streamScale, streamStroke, 0.25, true)
addHoverPress(carryBtn, carryScale, carryStroke, 0.25, true)

-- Hover especial botón principal
local btnHovered = false
btn.MouseEnter:Connect(function()
	btnHovered = true
	TweenService:Create(btnScale, TweenInfo.new(0.15, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.035 }):Play()
	TweenService:Create(btnStroke, TweenInfo.new(0.15), { Color = C.white, Transparency = 0 }):Play()
end)
btn.MouseLeave:Connect(function()
	btnHovered = false
	TweenService:Create(btnScale, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
	TweenService:Create(btnStroke, TweenInfo.new(0.16), { Color = C.black, Transparency = 0.1 }):Play()
end)
btn.MouseButton1Down:Connect(function()
	TweenService:Create(btnScale, TweenInfo.new(0.07), { Scale = 0.95 }):Play()
end)
btn.MouseButton1Up:Connect(function()
	TweenService:Create(btnScale, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = btnHovered and 1.035 or 1 }):Play()
end)

-- Foco en cajas de texto
local function addBoxFocus(box, st)
	box.Focused:Connect(function()
		TweenService:Create(st, TweenInfo.new(0.15), { Color = C.white, Transparency = 0 }):Play()
		TweenService:Create(box, TweenInfo.new(0.15), { BackgroundTransparency = 0.08 }):Play()
	end)
	box.FocusLost:Connect(function()
		TweenService:Create(st, TweenInfo.new(0.18), { Color = C.stroke, Transparency = 0.3 }):Play()
		TweenService:Create(box, TweenInfo.new(0.18), { BackgroundTransparency = 0.22 }):Play()
	end)
end
addBoxFocus(powerBox, powerStroke)
addBoxFocus(delayBox, delayStroke)

-- ========== ENGINE ==========
local Packet = {}
_G.__DesireDNS = Packet

local powerValue = cfg.power
local delayValue = cfg.delay
local carryPower = math.clamp(math.floor(tonumber(cfg.carryPower) or 3150000), POWER_MIN, POWER_MAX)
local carryDelay = math.clamp(tonumber(cfg.carryDelay) or 0.09, DELAY_MIN, DELAY_MAX)
local onCarry = false
local lagging, lagThread = false, nil
local Event
local payloadCache, payloadKey = nil, nil
local globalConns = {}
local listening = false
local destroyed = false

-- ==== RESOLVE EVENT (index 807, WaitForChild 5s) ====
local function resolveEvent()
	if Event and Event.Parent then return Event end
	Event = nil
	pcall(function()
		local pkgs = RS:WaitForChild("Packages", 5)
		if not pkgs then return end
		local net = pkgs:WaitForChild("Net", 5)
		if not net then return end
		local kids = net:GetChildren()
		local c = kids[NET_INDEX]
		if c and (c:IsA("RemoteEvent") or c:IsA("UnreliableRemoteEvent")) then
			Event = c
		end
	end)
	return Event
end

task.spawn(function()
	for _ = 1, 20 do
		if resolveEvent() then return end
		task.wait(0.5)
	end
end)

local function buildPayload(n)
	local key = tostring(n)
	if payloadCache and payloadKey == key then return payloadCache end
	if buffer and buffer.create then
		local ok, b = pcall(buffer.create, n)
		if ok and b then
			payloadCache, payloadKey = b, key
			return b
		end
	end
	payloadCache = string.rep("\0", math.min(n, 2000000))
	payloadKey = key
	return payloadCache
end

local activePulseConn = nil
local function paintRunning()
	btn.Text = "ACTIVE"
	btn.TextColor3 = C.white
	btnStroke.Color = C.white
	btnStroke.Transparency = 0
	if activePulseConn then activePulseConn:Disconnect() end
	activePulseConn = RunService.RenderStepped:Connect(function()
		if destroyed or not lagging then return end
		local t = os.clock()
		local a = (math.sin(t * 6) * 0.5 + 0.5)
		btnStroke.Transparency = 1 - a * 0.75
		glowImg.ImageTransparency = 0.70 - a * 0.22
		btnStroke.Color = Color3.fromRGB(255, 255 - math.floor(a * 80), 255 - math.floor(a * 80))
	end)
end

local function paintIdle()
	if activePulseConn then activePulseConn:Disconnect(); activePulseConn = nil end
	btn.Text = "INACTIVE"
	btn.TextColor3 = C.white
	btnStroke.Color = C.black
	btnStroke.Transparency = 0.1
	glowImg.ImageTransparency = 0.80
end

local function startLagging()
	if lagging then return end
	if not resolveEvent() then
		local pkgs = RS:FindFirstChild("Packages")
		local net = pkgs and pkgs:FindFirstChild("Net")
		warn("[Desire DNS] No se encontró kids[" .. NET_INDEX .. "]. Net existe: " .. tostring(net ~= nil) .. " | Hijos: " .. tostring(net and #net:GetChildren() or 0))
		return
	end
	print("[Desire DNS] Evento encontrado: " .. Event:GetFullName())
	lagging = true
	paintRunning()
	TweenService:Create(btnScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.08 }):Play()
	task.delay(0.16, function()
		if btnScale then
			TweenService:Create(btnScale, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = btnHovered and 1.035 or 1 }):Play()
		end
	end)
	lagThread = task.spawn(function()
		while lagging do
			if not resolveEvent() then
				task.wait(0.5)
			else
				local n = onCarry and carryPower or powerValue
				local d = onCarry and carryDelay or delayValue
				local ok, err = pcall(function() Event:FireServer(buildPayload(n)) end)
				if not ok then warn("[Desire DNS] Error FireServer: " .. tostring(err)) end
				task.wait(d)
			end
		end
	end)
end

local function stopLagging()
	if not lagging then return end
	lagging = false
	if lagThread then pcall(task.cancel, lagThread); lagThread = nil end
	paintIdle()
	TweenService:Create(btnScale, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
end

local function setOn(v)
	if v then startLagging() else stopLagging() end
end

local function refreshPowerDelayBoxes()
	if streamerOn then
		powerBox.Text = MASK
		delayBox.Text = MASK
		powerBox.TextEditable = false
		delayBox.TextEditable = false
	else
		powerBox.Text = string.format("%g", powerValue / 1000000)
		delayBox.Text = string.format("%g", delayValue)
		powerBox.TextEditable = true
		delayBox.TextEditable = true
	end
end

local function paintStream()
	if streamerOn then
		TweenService:Create(streamBtn, TweenInfo.new(0.2), { BackgroundColor3 = C.silverMid, BackgroundTransparency = 0.05 }):Play()
		TweenService:Create(streamStroke, TweenInfo.new(0.2), { Color = C.white, Transparency = 0 }):Play()
		streamBtn.Text = "STREAM ON"
	else
		TweenService:Create(streamBtn, TweenInfo.new(0.2), { BackgroundColor3 = C.input, BackgroundTransparency = 0.35 }):Play()
		TweenService:Create(streamStroke, TweenInfo.new(0.2), { Color = C.stroke, Transparency = 0.25 }):Play()
		streamBtn.Text = "STREAM OFF"
	end
	refreshPowerDelayBoxes()
end

local function paintCarry()
	if autoCarry then
		TweenService:Create(carryBtn, TweenInfo.new(0.2), { BackgroundColor3 = C.silverMid, BackgroundTransparency = 0.05 }):Play()
		TweenService:Create(carryStroke, TweenInfo.new(0.2), { Color = C.white, Transparency = 0 }):Play()
		carryBtn.Text = "AUTO STEAL ON"
	else
		TweenService:Create(carryBtn, TweenInfo.new(0.2), { BackgroundColor3 = C.input, BackgroundTransparency = 0.35 }):Play()
		TweenService:Create(carryStroke, TweenInfo.new(0.2), { Color = C.stroke, Transparency = 0.25 }):Play()
		carryBtn.Text = "AUTO STEAL OFF"
	end
end

local function updateUI(animate)
	local openH = HEADER_H + BTN_Y_IN_BODY + BTN_H + 12
	local closedH = HEADER_H + BTN_H + 16
	local targetH = isOpen and openH or closedH
	local targetBtnY = isOpen and (HEADER_H + BTN_Y_IN_BODY) or (HEADER_H + 8)

	body.Visible = isOpen
	separator.Visible = isOpen
	minBtn.Text = isOpen and "–" or "+"
	btn.Visible = true

	if animate then
		TweenService:Create(win, TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
			Size = UDim2.fromOffset(WIDTH, targetH),
		}):Play()
		TweenService:Create(btn, TweenInfo.new(0.26, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
			Position = UDim2.fromOffset(10, targetBtnY),
		}):Play()
	else
		win.Size = UDim2.fromOffset(WIDTH, targetH)
		btn.Position = UDim2.fromOffset(10, targetBtnY)
	end
end

local function setOpen(v)
	isOpen = v == true
	saveCfg("open", isOpen)
	updateUI(true)
end

local function updateGuiScale(v)
	cfg.guiPercent = math.clamp(v, 70, 150)
	local target = cfg.guiPercent / 100
	TweenService:Create(guiScale, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Scale = target,
	}):Play()
	guiSizeLabel.Text = tostring(cfg.guiPercent) .. "%"
	TweenService:Create(guiLabelScale, TweenInfo.new(0.12, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.22 }):Play()
	task.delay(0.12, function()
		TweenService:Create(guiLabelScale, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
	end)
	saveCfg("guiPercent", cfg.guiPercent)
end

-- Gradiente plateado moviéndose dentro del botón
globalConns[#globalConns + 1] = RunService.RenderStepped:Connect(function()
	if destroyed then return end
	local speed = lagging and 1.55 or 0.72
	local wave = ((os.clock() * speed) % 1)
	btnGrad.Offset = Vector2.new(wave - 0.5, 0)
	if not lagging then
		local pulse = 0.5 + 0.5 * math.sin(os.clock() * 2.2)
		btnSheen.BackgroundTransparency = 0.86 - pulse * 0.10
	end
end)

-- Connections
globalConns[#globalConns + 1] = btn.MouseButton1Click:Connect(function() setOn(not lagging) end)
globalConns[#globalConns + 1] = minBtn.MouseButton1Click:Connect(function() setOpen(not isOpen) end)

globalConns[#globalConns + 1] = powerBox.FocusLost:Connect(function()
	if streamerOn then refreshPowerDelayBoxes(); return end
	local n = tonumber(powerBox.Text)
	if n then
		if n < 1000 then n = n * 1000000 end
		powerValue = math.clamp(math.floor(n), POWER_MIN, POWER_MAX)
		payloadCache = nil
		saveCfg("power", powerValue)
	end
	refreshPowerDelayBoxes()
end)

globalConns[#globalConns + 1] = delayBox.FocusLost:Connect(function()
	if streamerOn then refreshPowerDelayBoxes(); return end
	local n = tonumber(delayBox.Text)
	if n then
		delayValue = math.clamp(n, DELAY_MIN, DELAY_MAX)
		saveCfg("delay", delayValue)
	end
	refreshPowerDelayBoxes()
end)

globalConns[#globalConns + 1] = streamBtn.MouseButton1Click:Connect(function()
	streamerOn = not streamerOn
	paintStream()
	saveCfg("streamer", streamerOn)
end)

globalConns[#globalConns + 1] = carryBtn.MouseButton1Click:Connect(function()
	autoCarry = not autoCarry
	if not autoCarry then onCarry = false end
	paintCarry()
	saveCfg("autoCarry", autoCarry)
end)

-- Animación al escuchar tecla (pulso blanco)
local keyListenConn = nil
local function stopKeyListenAnim()
	if keyListenConn then keyListenConn:Disconnect(); keyListenConn = nil end
	TweenService:Create(keyBtn, TweenInfo.new(0.18), { BackgroundColor3 = C.bg2 }):Play()
	TweenService:Create(keyStroke, TweenInfo.new(0.18), { Color = C.stroke, Transparency = 0.3 }):Play()
end
local function startKeyListenAnim()
	if keyListenConn then return end
	keyListenConn = RunService.RenderStepped:Connect(function()
		if destroyed or not listening then return end
		local a = 0.5 + 0.5 * math.sin(os.clock() * 8)
		keyStroke.Color = Color3.fromRGB(255, 255, 255)
		keyStroke.Transparency = 1 - a * 0.9
		keyBtn.BackgroundColor3 = Color3.fromRGB(80 + math.floor(a * 120), 80 + math.floor(a * 120), 90 + math.floor(a * 120))
	end)
end

globalConns[#globalConns + 1] = keyBtn.MouseButton1Click:Connect(function()
	if listening then return end
	listening = true
	keyBtn.Text = "[?]"
	TweenService:Create(keyBtn, TweenInfo.new(0.15), { BackgroundColor3 = C.silverDark }):Play()
	startKeyListenAnim()
end)

globalConns[#globalConns + 1] = guiMinus.MouseButton1Click:Connect(function() updateGuiScale(cfg.guiPercent - 10) end)
globalConns[#globalConns + 1] = guiPlus.MouseButton1Click:Connect(function() updateGuiScale(cfg.guiPercent + 10) end)

local function isPad(input)
	return tostring(input.UserInputType):find("Gamepad") ~= nil
end

globalConns[#globalConns + 1] = UIS.InputBegan:Connect(function(input, gp)
	if listening then
		if input.KeyCode and input.KeyCode ~= Enum.KeyCode.Unknown and (not gp or isPad(input)) then
			if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.ButtonStart then
				listening = false
				stopKeyListenAnim()
				keyBtn.Text = "[" .. toggleKey.Name .. "]"
				return
			end
			toggleKey = input.KeyCode
			listening = false
			stopKeyListenAnim()
			keyBtn.Text = "[" .. toggleKey.Name .. "]"
			TweenService:Create(keyScale, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.15 }):Play()
			task.delay(0.16, function()
				TweenService:Create(keyScale, TweenInfo.new(0.14), { Scale = 1 }):Play()
			end)
			saveCfg("key", toggleKey.Name)
		end
		return
	end
	if UIS:GetFocusedTextBox() then return end
	if input.KeyCode == toggleKey and (not gp or isPad(input)) then
		setOn(not lagging)
	end
end)

local function refreshLock()
	lockBtn.Text = uiLocked and "LOCKED" or "UNLOCK"
end
globalConns[#globalConns + 1] = lockBtn.MouseButton1Click:Connect(function()
	uiLocked = not uiLocked
	saveCfg("locked", uiLocked)
	refreshLock()
end)
refreshLock()

-- Drag con elevación
do
	local dragging, startPos, startMouse = false, nil, nil
	local function dragStartFx()
		TweenService:Create(shadowImg, TweenInfo.new(0.15), { ImageTransparency = 0.10, Position = UDim2.new(0, -20, 0, -18), Size = UDim2.new(1, 40, 1, 46) }):Play()
		TweenService:Create(glowImg, TweenInfo.new(0.15), { ImageTransparency = 0.62 }):Play()
		TweenService:Create(blackStroke, TweenInfo.new(0.15), { Thickness = 2.8 }):Play()
		TweenService:Create(head, TweenInfo.new(0.15), { BackgroundTransparency = 0.32 }):Play()
	end
	local function dragEndFx()
		TweenService:Create(shadowImg, TweenInfo.new(0.2), { ImageTransparency = 0.22, Position = UDim2.new(0, -16, 0, -14), Size = UDim2.new(1, 32, 1, 38) }):Play()
		TweenService:Create(glowImg, TweenInfo.new(0.2), { ImageTransparency = lagging and 0.62 or 0.80 }):Play()
		TweenService:Create(blackStroke, TweenInfo.new(0.2), { Thickness = 2.2 }):Play()
		TweenService:Create(head, TweenInfo.new(0.2), { BackgroundTransparency = 0.5 }):Play()
	end

	globalConns[#globalConns + 1] = head.InputBegan:Connect(function(i)
		if not uiLocked and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
			dragging, startPos, startMouse = true, win.Position, i.Position
			dragStartFx()
		end
	end)
	globalConns[#globalConns + 1] = UIS.InputChanged:Connect(function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - startMouse
			win.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
	globalConns[#globalConns + 1] = UIS.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			if dragging then
				dragging = false
				dragEndFx()
				saveCfg("pos", { win.Position.X.Scale, win.Position.X.Offset, win.Position.Y.Scale, win.Position.Y.Offset })
			end
		end
	end)
end

local function isStealing()
	local char = LP.Character
	if not char then return false end
	for _, obj in ipairs({ LP, char }) do
		local a = obj:GetAttribute("Stealing") or obj:GetAttribute("IsStealing")
			or obj:GetAttribute("Carrying") or obj:GetAttribute("HoldingBrainrot")
		if a == true or (type(a) == "string" and a ~= "") then return true end
	end
	for _, child in ipairs(char:GetChildren()) do
		if child:IsA("Tool") then
			local n = string.lower(child.Name)
			if n:find("brainrot") or child:GetAttribute("Brainrot") ~= nil then return true end
		end
	end
	return false
end

globalConns[#globalConns + 1] = RunService.Heartbeat:Connect(function()
	if not autoCarry then
		onCarry = false
		return
	end
	local holding = isStealing()
	if holding and not onCarry then
		onCarry = true
		payloadCache = nil
	elseif not holding and onCarry then
		onCarry = false
		payloadCache = nil
	end
end)

function Packet.Destroy()
	destroyed = true
	if lagging then stopLagging() end
	if activePulseConn then activePulseConn:Disconnect(); activePulseConn = nil end
	if keyListenConn then keyListenConn:Disconnect(); keyListenConn = nil end
	for _, c in ipairs(globalConns) do pcall(function() c:Disconnect() end) end
	table.clear(globalConns)
	pcall(function() gui:Destroy() end)
	if _G.__DesireDNS == Packet then _G.__DesireDNS = nil end
end

gui.Parent = guiParent()
paintIdle()
paintStream()
paintCarry()
updateUI(false)

-- Animación de entrada
guiScale.Scale = 0.01
TweenService:Create(guiScale, TweenInfo.new(0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
	Scale = cfg.guiPercent / 100,
}):Play()
win.Size = UDim2.fromOffset(WIDTH, 12)
task.spawn(function()
	task.wait(0.04)
	updateUI(true)
end)

print("Desire DNS — UI Blanco/Gris | Auto Steal | kids[" .. NET_INDEX .. "]")