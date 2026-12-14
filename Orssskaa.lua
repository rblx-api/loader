--[[
	OR'S PACKET LAGGER (v6 - Cartoon Style)
	- Diseño tipo dibujo animado: bordes gruesos, sombras suaves, animaciones bounce
	- Paleta: negro / blanco / gris
	- V1: solo POWER (packet)  |  V2: POWER + CFRAME
	- CFRAME solo se mueve mientras POWER esté activo
]]

local __ok, __res = xpcall(function()

local Players           = game:GetService("Players")
local TweenService      = game:GetService("TweenService")
local UserInputService  = game:GetService("UserInputService")
local HttpService       = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LP = Players.LocalPlayer

local MIN_V, MAX_V = 1000, 200000
local NET_INDEX = 6

--------------------------------------------------------------------------
-- Config
--------------------------------------------------------------------------
local FILE = "ors_packet_lagger.json"
local cfg = {
	Mode = "V1",
	Key = "M",
	KeyGp = "",
	CKey = "C",
	CKeyGp = "",
	Collapsed = true,
	Intensity = 150000,
	Locked = false,
	Scale = 1,
	CFrameOn = false,
	CFrameStuds = 1,
	CFrameDelay = 0.1,
	Pos = nil,
}

pcall(function()
	if isfile and isfile(FILE) then
		local data = HttpService:JSONDecode(readfile(FILE))
		if type(data) == "table" then
			for k in pairs(cfg) do
				if data[k] ~= nil then cfg[k] = data[k] end
			end
			if data.Pos ~= nil then cfg.Pos = data.Pos end
		end
	end
end)

if cfg.Mode ~= "V1" and cfg.Mode ~= "V2" then cfg.Mode = "V1" end
cfg.Intensity = math.clamp(tonumber(cfg.Intensity) or 150000, MIN_V, MAX_V)
cfg.CFrameStuds = math.clamp(tonumber(cfg.CFrameStuds) or 1, 0.1, 20)
cfg.CFrameDelay = math.clamp(tonumber(cfg.CFrameDelay) or 0.1, 0.01, 2)

local saveToken = 0
local function save()
	saveToken = saveToken + 1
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

--------------------------------------------------------------------------
-- Colores Cartoon (negro / blanco / gris)
--------------------------------------------------------------------------
local WHITE      = Color3.fromRGB(255, 255, 255)
local BLACK      = Color3.fromRGB(18, 18, 22)
local DARK_GRAY  = Color3.fromRGB(35, 35, 42)
local MID_GRAY   = Color3.fromRGB(70, 70, 80)
local LIGHT_GRAY = Color3.fromRGB(160, 160, 170)
local SOFT_WHITE = Color3.fromRGB(240, 240, 245)
local PANEL_TRANSP = 0.25

-- Easing cartoon
local BOUNCE = Enum.EasingStyle.Back
local SOFT   = Enum.EasingStyle.Quint
local FAST   = TweenInfo.new(0.22, BOUNCE, Enum.EasingDirection.Out)
local SMOOTH = TweenInfo.new(0.28, SOFT, Enum.EasingDirection.Out)
local QUICK  = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

local state = {
	mode = cfg.Mode,
	active = false,
	cframe = cfg.CFrameOn == true and cfg.Mode == "V2",
	power = cfg.Intensity,
	expanded = not cfg.Collapsed,
	locked = cfg.Locked == true,
	binding = false,
}

local VisibleUI = {
	state = state,
	onToggle = function(active) end,
	onPower = function(value) end,
	onCFrame = function(on) end,
	onMode = function(mode) end,
}

--------------------------------------------------------------------------
-- Keybinds
--------------------------------------------------------------------------
local GAMEPAD_KEYS = {
	[Enum.KeyCode.ButtonA] = true, [Enum.KeyCode.ButtonB] = true,
	[Enum.KeyCode.ButtonX] = true, [Enum.KeyCode.ButtonY] = true,
	[Enum.KeyCode.ButtonL1] = true, [Enum.KeyCode.ButtonR1] = true,
	[Enum.KeyCode.ButtonL2] = true, [Enum.KeyCode.ButtonR2] = true,
	[Enum.KeyCode.ButtonL3] = true, [Enum.KeyCode.ButtonR3] = true,
	[Enum.KeyCode.ButtonStart] = true, [Enum.KeyCode.ButtonSelect] = true,
	[Enum.KeyCode.DPadUp] = true, [Enum.KeyCode.DPadDown] = true,
	[Enum.KeyCode.DPadLeft] = true, [Enum.KeyCode.DPadRight] = true,
}

local function isGamepadInput(inp)
	return inp and inp.UserInputType and inp.UserInputType.Name:match("^Gamepad") ~= nil
end

local function isBindableInput(inp)
	if not inp or inp.KeyCode == Enum.KeyCode.Unknown then return false end
	if inp.UserInputType == Enum.UserInputType.Keyboard then return true end
	return isGamepadInput(inp) and GAMEPAD_KEYS[inp.KeyCode] == true
end

local function safeKeyCode(name)
	if type(name) ~= "string" or name == "" then return nil end
	local ok, kc = pcall(function() return Enum.KeyCode[name] end)
	if ok then return kc end
	return nil
end

local binds = {
	packet = { kb = safeKeyCode(cfg.Key), gp = safeKeyCode(cfg.KeyGp) },
	cframe = { kb = safeKeyCode(cfg.CKey), gp = safeKeyCode(cfg.CKeyGp) },
}
if not binds.packet.kb and not binds.packet.gp then binds.packet.kb = Enum.KeyCode.M end
if not binds.cframe.kb and not binds.cframe.gp then binds.cframe.kb = Enum.KeyCode.C end

local function bindText(b)
	return (b.gp and b.gp.Name) or (b.kb and b.kb.Name) or "None"
end

local function bindMatch(b, kc)
	return kc ~= nil and (kc == b.kb or kc == b.gp)
end

local anyKeyListening = false

--------------------------------------------------------------------------
-- ScreenGui
--------------------------------------------------------------------------
local function guiParent()
	local ok, hui = pcall(function() return gethui and gethui() end)
	if ok and hui then return hui end
	local ok2 = pcall(function() return game:GetService("CoreGui").Name end)
	if ok2 then return game:GetService("CoreGui") end
	return LP:WaitForChild("PlayerGui")
end

pcall(function()
	local old = guiParent():FindFirstChild("OrsPacketLagger")
	if old then old:Destroy() end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "OrsPacketLagger"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
local okParent = pcall(function() gui.Parent = guiParent() end)
if not okParent or not gui.Parent then
	gui.Parent = LP:WaitForChild("PlayerGui")
end

--------------------------------------------------------------------------
-- Helpers UI Cartoon
--------------------------------------------------------------------------
local function corner(obj, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r)
	c.Parent = obj
	return c
end

local function stroke(obj, color, thick, transp)
	local s = Instance.new("UIStroke")
	s.Color = color or WHITE
	s.Thickness = thick or 2.5
	s.Transparency = transp or 0
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = obj
	return s
end

local function shadow(parent, offsetY, sizeExtra)
	local sh = Instance.new("Frame")
	sh.Name = "Shadow"
	sh.BackgroundColor3 = BLACK
	sh.BackgroundTransparency = 0.55
	sh.BorderSizePixel = 0
	sh.Size = UDim2.new(1, sizeExtra or 6, 1, sizeExtra or 6)
	sh.Position = UDim2.fromOffset(-((sizeExtra or 6)/2), offsetY or 4)
	sh.ZIndex = parent.ZIndex - 1
	corner(sh, 16)
	sh.Parent = parent
	return sh
end

local function text(parent, str, size, bold)
	local l = Instance.new("TextLabel")
	l.BackgroundTransparency = 1
	l.Text = str
	l.TextSize = size
	l.Font = bold and Enum.Font.GothamBlack or Enum.Font.GothamBold
	l.TextColor3 = WHITE
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.Parent = parent
	return l
end

-- Botón cartoon con sombra + animación bounce
local function cartoonBtn(parent, str, size, w, h)
	local holder = Instance.new("Frame")
	holder.BackgroundTransparency = 1
	holder.Size = UDim2.fromOffset(w, h)
	holder.Parent = parent

	local sh = Instance.new("Frame")
	sh.Name = "BtnShadow"
	sh.BackgroundColor3 = BLACK
	sh.BackgroundTransparency = 0.45
	sh.BorderSizePixel = 0
	sh.Size = UDim2.new(1, 0, 1, 0)
	sh.Position = UDim2.fromOffset(0, 3)
	corner(sh, 12)
	sh.Parent = holder

	local b = Instance.new("TextButton")
	b.Name = "Btn"
	b.AutoButtonColor = false
	b.BorderSizePixel = 0
	b.Text = str
	b.TextSize = size
	b.Font = Enum.Font.GothamBlack
	b.TextColor3 = WHITE
	b.BackgroundColor3 = DARK_GRAY
	b.Size = UDim2.new(1, 0, 1, 0)
	b.TextTruncate = Enum.TextTruncate.AtEnd
	corner(b, 12)
	stroke(b, WHITE, 2.2, 0.15)
	b.Parent = holder

	-- Hover / press animaciones
	b.MouseEnter:Connect(function()
		TweenService:Create(b, QUICK, {BackgroundColor3 = MID_GRAY}):Play()
		TweenService:Create(sh, QUICK, {BackgroundTransparency = 0.35}):Play()
	end)
	b.MouseLeave:Connect(function()
		TweenService:Create(b, QUICK, {BackgroundColor3 = DARK_GRAY}):Play()
		TweenService:Create(sh, QUICK, {BackgroundTransparency = 0.45}):Play()
	end)
	b.MouseButton1Down:Connect(function()
		TweenService:Create(b, TweenInfo.new(0.08), {
			Size = UDim2.new(1, -2, 1, -2),
			Position = UDim2.fromOffset(1, 2)
		}):Play()
		TweenService:Create(sh, TweenInfo.new(0.08), {
			Position = UDim2.fromOffset(0, 1),
			BackgroundTransparency = 0.6
		}):Play()
	end)
	b.MouseButton1Up:Connect(function()
		TweenService:Create(b, FAST, {
			Size = UDim2.new(1, 0, 1, 0),
			Position = UDim2.fromOffset(0, 0)
		}):Play()
		TweenService:Create(sh, FAST, {
			Position = UDim2.fromOffset(0, 3),
			BackgroundTransparency = 0.45
		}):Play()
	end)

	return b, holder, sh
end

local function paint(btn, on)
	local targetBg = on and WHITE or DARK_GRAY
	local targetTxt = on and BLACK or WHITE
	local st = btn:FindFirstChildOfClass("UIStroke")
	TweenService:Create(btn, FAST, {
		BackgroundColor3 = targetBg,
		TextColor3 = targetTxt,
	}):Play()
	if st then
		TweenService:Create(st, FAST, {
			Color = on and BLACK or WHITE,
			Transparency = on and 0.1 or 0.15
		}):Play()
	end
end

local function inputBox(parent, str, placeholder, w, h)
	local t = Instance.new("TextBox")
	t.BorderSizePixel = 0
	t.ClearTextOnFocus = false
	t.Font = Enum.Font.Code
	t.TextSize = 13
	t.TextColor3 = WHITE
	t.PlaceholderText = placeholder or ""
	t.PlaceholderColor3 = LIGHT_GRAY
	t.Text = str
	t.BackgroundColor3 = DARK_GRAY
	t.Size = UDim2.fromOffset(w, h)
	corner(t, 10)
	stroke(t, WHITE, 2, 0.25)
	t.Parent = parent

	t.Focused:Connect(function()
		TweenService:Create(t, QUICK, {BackgroundColor3 = MID_GRAY}):Play()
	end)
	t.FocusLost:Connect(function()
		TweenService:Create(t, QUICK, {BackgroundColor3 = DARK_GRAY}):Play()
	end)
	return t
end

--------------------------------------------------------------------------
-- Lógica de packet
--------------------------------------------------------------------------
local Event = nil
local function findEvent()
	if Event and Event.Parent then return Event end
	local ok, res = pcall(function()
		local pk = ReplicatedStorage:FindFirstChild("Packages")
		if not pk then return nil end
		local net = pk:FindFirstChild("Net")
		if not net then return nil end
		local child = net:GetChildren()[NET_INDEX]
		if child and child:IsA("BaseRemoteEvent") then return child end
		return nil
	end)
	if ok then Event = res end
	return Event
end

task.spawn(function()
	pcall(function()
		local pk = ReplicatedStorage:WaitForChild("Packages", 10)
		if pk then pk:WaitForChild("Net", 10) end
	end)
	findEvent()
end)

local alive = true
local firing = false
local fireThread = nil
local payload = table.create(cfg.Intensity, function() end)

local function stopFireServer()
	firing = false
	if fireThread then
		pcall(task.cancel, fireThread)
		fireThread = nil
	end
end

local function startFireServer()
	if firing or not alive then return end
	firing = true
	fireThread = task.spawn(function()
		while firing and alive do
			local remote = findEvent()
			if remote then
				local current = payload
				for _ = 1, 3 do
					pcall(function() remote:FireServer(current) end)
				end
				task.wait(0.01)
			else
				task.wait(0.5)
			end
		end
	end)
end

--------------------------------------------------------------------------
-- Lógica CFrame
--------------------------------------------------------------------------
local cframeLoopOn = false
local cframeRunId = 0

local function getParts()
	local ch = LP.Character
	if not ch then return nil, nil end
	return ch:FindFirstChildOfClass("Humanoid"), ch:FindFirstChild("HumanoidRootPart")
end

local function stopCFrameLoop()
	cframeLoopOn = false
	cframeRunId = cframeRunId + 1
end

local function startCFrameLoop()
	if cframeLoopOn or not alive then return end
	if state.mode ~= "V2" or not state.active then return end
	cframeLoopOn = true
	cframeRunId = cframeRunId + 1
	local run = cframeRunId
	task.spawn(function()
		while cframeLoopOn and cframeRunId == run and alive do
			local hum, root = getParts()
			if hum and root and hum.Health > 0 then
				local dir = hum.MoveDirection
				if dir.Magnitude > 0 then
					root.CFrame = root.CFrame + dir * cfg.CFrameStuds
				end
			end
			task.wait(cfg.CFrameDelay)
		end
	end)
end

local function refreshCFrame()
	if state.mode == "V2" and state.cframe and state.active then
		startCFrameLoop()
	elseif cframeLoopOn then
		stopCFrameLoop()
	end
end

local charConn = LP.CharacterAdded:Connect(function(ch)
	ch:WaitForChild("Humanoid", 10)
	if state.mode == "V2" and state.cframe and state.active then
		cframeLoopOn = false
		task.wait(0.2)
		if alive then refreshCFrame() end
	end
end)

--------------------------------------------------------------------------
-- Panel principal (estilo cartoon)
--------------------------------------------------------------------------
local W = 300

-- Contenedor sombra exterior
local shadowRoot = Instance.new("Frame")
shadowRoot.Name = "ShadowRoot"
shadowRoot.BackgroundTransparency = 1
shadowRoot.Size = UDim2.fromOffset(W + 12, 0)
shadowRoot.AutomaticSize = Enum.AutomaticSize.Y
if type(cfg.Pos) == "table" and #cfg.Pos == 4 then
	shadowRoot.Position = UDim2.new(cfg.Pos[1], cfg.Pos[2], cfg.Pos[3], cfg.Pos[4])
else
	shadowRoot.Position = UDim2.new(0.5, -W / 2, 0.28, 0)
end
shadowRoot.Parent = gui

local outerShadow = Instance.new("Frame")
outerShadow.Name = "OuterShadow"
outerShadow.BackgroundColor3 = BLACK
outerShadow.BackgroundTransparency = 0.5
outerShadow.BorderSizePixel = 0
outerShadow.Size = UDim2.new(1, 0, 1, 0)
outerShadow.Position = UDim2.fromOffset(5, 7)
corner(outerShadow, 20)
outerShadow.Parent = shadowRoot

local root = Instance.new("Frame")
root.Name = "Panel"
root.AutomaticSize = Enum.AutomaticSize.Y
root.Size = UDim2.fromOffset(W, 0)
root.BackgroundColor3 = BLACK
root.BackgroundTransparency = PANEL_TRANSP
root.BorderSizePixel = 0
root.Active = true
root.ClipsDescendants = false
corner(root, 18)
stroke(root, WHITE, 2.8, 0.2)
root.Parent = shadowRoot

-- Brillo sutil arriba
local topGlow = Instance.new("Frame")
topGlow.Name = "TopGlow"
topGlow.BackgroundColor3 = WHITE
topGlow.BackgroundTransparency = 0.92
topGlow.BorderSizePixel = 0
topGlow.Size = UDim2.new(1, 0, 0, 28)
topGlow.Position = UDim2.fromOffset(0, 0)
corner(topGlow, 18)
topGlow.Parent = root

local pad = Instance.new("UIPadding")
pad.PaddingTop, pad.PaddingBottom = UDim.new(0, 14), UDim.new(0, 14)
pad.PaddingLeft, pad.PaddingRight = UDim.new(0, 14), UDim.new(0, 14)
pad.Parent = root

local list = Instance.new("UIListLayout")
list.SortOrder = Enum.SortOrder.LayoutOrder
list.Padding = UDim.new(0, 9)
list.Parent = root

local uiScale = Instance.new("UIScale")
uiScale.Scale = math.clamp(tonumber(cfg.Scale) or 1, 0.5, 1.2)
uiScale.Parent = shadowRoot

-- Cabecera
local header = Instance.new("Frame")
header.BackgroundTransparency = 1
header.Size = UDim2.new(1, 0, 0, 52)
header.LayoutOrder = 1
header.Parent = root

local logo = Instance.new("ImageLabel")
logo.Name = "Logo"
logo.BackgroundTransparency = 1
logo.Position = UDim2.fromOffset(0, 2)
logo.Size = UDim2.fromOffset(90, 26)
logo.Image = "rbxassetid://126250118826373"
logo.ScaleType = Enum.ScaleType.Fit
logo.Parent = header

local title = text(header, "OR'S PACKET LAGGER", 13, true)
title.Name = "Title"
title.Position = UDim2.fromOffset(2, 30)
title.Size = UDim2.fromOffset(180, 16)
title.TextSize = 11
title.TextColor3 = SOFT_WHITE

local expandBtn, expandHolder = cartoonBtn(header, "+", 18, 30, 30)
expandHolder.AnchorPoint = Vector2.new(1, 0.5)
expandHolder.Position = UDim2.new(1, 0, 0.5, 0)

local lockBtn = Instance.new("TextButton")
lockBtn.AutoButtonColor = false
lockBtn.BackgroundColor3 = DARK_GRAY
lockBtn.BorderSizePixel = 0
lockBtn.Font = Enum.Font.GothamBlack
lockBtn.TextSize = 10
lockBtn.TextColor3 = WHITE
lockBtn.Text = "UNLOCK"
lockBtn.AnchorPoint = Vector2.new(1, 0.5)
lockBtn.Position = UDim2.new(1, -38, 0.5, 0)
lockBtn.Size = UDim2.fromOffset(62, 28)
corner(lockBtn, 10)
stroke(lockBtn, WHITE, 2, 0.2)
lockBtn.Parent = header

local function divider(order)
	local d = Instance.new("Frame")
	d.BackgroundColor3 = WHITE
	d.BackgroundTransparency = 0.82
	d.BorderSizePixel = 0
	d.Size = UDim2.new(1, 0, 0, 2)
	d.LayoutOrder = order
	corner(d, 2)
	d.Parent = root
	return d
end
divider(2)

-- Botones principales
local mainRow = Instance.new("Frame")
mainRow.BackgroundTransparency = 1
mainRow.Size = UDim2.new(1, 0, 0, 48)
mainRow.LayoutOrder = 4
mainRow.Parent = root

local powerBtn, powerHolder = cartoonBtn(mainRow, "POWER", 17, 0, 0)
powerHolder.Size = UDim2.new(1, 0, 1, 0)
corner(powerBtn, 14)

local cframeBtn, cframeHolder = cartoonBtn(mainRow, "CFRAME", 14, 0, 0)
cframeHolder.AnchorPoint = Vector2.new(1, 0)
cframeHolder.Position = UDim2.new(1, 0, 0, 0)
cframeHolder.Size = UDim2.new(0.38, -5, 1, 0)
corner(cframeBtn, 14)

-- Ajustes
local settings = Instance.new("Frame")
settings.BackgroundTransparency = 1
settings.AutomaticSize = Enum.AutomaticSize.Y
settings.Size = UDim2.new(1, 0, 0, 0)
settings.LayoutOrder = 6
settings.Visible = state.expanded
settings.Parent = root

local sList = Instance.new("UIListLayout")
sList.SortOrder = Enum.SortOrder.LayoutOrder
sList.Padding = UDim.new(0, 6)
sList.Parent = settings

-- Selector de modo
local modeBar = Instance.new("Frame")
modeBar.BackgroundColor3 = DARK_GRAY
modeBar.BorderSizePixel = 0
modeBar.Size = UDim2.new(1, 0, 0, 34)
modeBar.LayoutOrder = 0
corner(modeBar, 12)
stroke(modeBar, WHITE, 2, 0.3)
modeBar.Parent = settings

local v1Btn = Instance.new("TextButton")
v1Btn.AutoButtonColor = false
v1Btn.Text = "V1"
v1Btn.TextSize = 13
v1Btn.Font = Enum.Font.GothamBlack
v1Btn.TextColor3 = WHITE
v1Btn.BackgroundColor3 = DARK_GRAY
v1Btn.BackgroundTransparency = 1
v1Btn.Size = UDim2.new(0.5, -4, 1, -6)
v1Btn.Position = UDim2.fromOffset(3, 3)
v1Btn.BorderSizePixel = 0
corner(v1Btn, 10)
v1Btn.Parent = modeBar

local v2Btn = Instance.new("TextButton")
v2Btn.AutoButtonColor = false
v2Btn.Text = "V2"
v2Btn.TextSize = 13
v2Btn.Font = Enum.Font.GothamBlack
v2Btn.TextColor3 = WHITE
v2Btn.BackgroundColor3 = DARK_GRAY
v2Btn.BackgroundTransparency = 1
v2Btn.Size = UDim2.new(0.5, -4, 1, -6)
v2Btn.Position = UDim2.new(0.5, 1, 0, 3)
v2Btn.BorderSizePixel = 0
corner(v2Btn, 10)
v2Btn.Parent = modeBar

local function makeRow(order, titleStr)
	local r = Instance.new("Frame")
	r.BackgroundTransparency = 1
	r.Size = UDim2.new(1, 0, 0, 34)
	r.LayoutOrder = order
	r.Parent = settings
	local l = text(r, titleStr, 11, true)
	l.Size = UDim2.new(0.38, 0, 1, 0)
	l.TextColor3 = LIGHT_GRAY
	return r
end

local function place(obj, xFromRight)
	obj.AnchorPoint = Vector2.new(1, 0.5)
	obj.Position = UDim2.new(1, -xFromRight, 0.5, 0)
end

-- AMOUNT
local rowAmount = makeRow(1, "AMOUNT")
local pMinus, pMinusH = cartoonBtn(rowAmount, "-", 18, 30, 30); place(pMinusH, 122)
local valueBox = inputBox(rowAmount, tostring(cfg.Intensity), "1000 - 200000", 86, 30); place(valueBox, 32)
local pPlus, pPlusH = cartoonBtn(rowAmount, "+", 18, 30, 30); place(pPlusH, 0)

-- KEYBIND
local rowKeys = makeRow(2, "KEYBIND")
rowKeys.Size = UDim2.new(1, 0, 0, 48)
local keyPacketBtn, keyPacketH = cartoonBtn(rowKeys, bindText(binds.packet), 12, 100, 28)
local keyCFrameBtn, keyCFrameH = cartoonBtn(rowKeys, bindText(binds.cframe), 12, 78, 28)
local capPacket = text(rowKeys, "POWER", 9, true)
local capCFrame = text(rowKeys, "CFRAME", 9, true)
capPacket.TextXAlignment = Enum.TextXAlignment.Center
capCFrame.TextXAlignment = Enum.TextXAlignment.Center
capPacket.TextColor3 = LIGHT_GRAY
capCFrame.TextColor3 = LIGHT_GRAY

local function placeKey(btnHolder, cap, xFromRight, w)
	btnHolder.Size = UDim2.fromOffset(w, 28)
	btnHolder.AnchorPoint = Vector2.new(1, 1)
	btnHolder.Position = UDim2.new(1, -xFromRight, 1, -2)
	cap.Size = UDim2.fromOffset(w, 12)
	cap.AnchorPoint = Vector2.new(1, 0)
	cap.Position = UDim2.new(1, -xFromRight, 0, 1)
end
placeKey(keyPacketH, capPacket, 0, 100)
placeKey(keyCFrameH, capCFrame, 0, 78)

-- CFrame settings
local rowStuds = makeRow(4, "CFRAME STUDS")
local studsBox = inputBox(rowStuds, tostring(cfg.CFrameStuds), "0.1 - 20", 100, 30); place(studsBox, 0)
local rowDelay = makeRow(5, "CFRAME DELAY")
local delayBox = inputBox(rowDelay, tostring(cfg.CFrameDelay), "0.01 - 2", 100, 30); place(delayBox, 0)

-- SIZE
local rowSize = makeRow(6, "SIZE")
local sMinus, sMinusH = cartoonBtn(rowSize, "-", 18, 30, 30); place(sMinusH, 122)
local sizeLabel = text(rowSize, "", 13, true)
sizeLabel.Size = UDim2.fromOffset(86, 30)
sizeLabel.TextXAlignment = Enum.TextXAlignment.Center
sizeLabel.TextYAlignment = Enum.TextYAlignment.Center
place(sizeLabel, 32)
local sPlus, sPlusH = cartoonBtn(rowSize, "+", 18, 30, 30); place(sPlusH, 0)

--------------------------------------------------------------------------
-- Funciones de interfaz
--------------------------------------------------------------------------
local function setActive(v)
	state.active = v and true or false
	paint(powerBtn, state.active)
	if state.active then startFireServer() else stopFireServer() end
	refreshCFrame()
	pcall(VisibleUI.onToggle, state.active)
end

local function setCFrame(v)
	if state.mode ~= "V2" then v = false end
	state.cframe = v and true or false
	cfg.CFrameOn = state.cframe
	save()
	paint(cframeBtn, state.cframe)
	refreshCFrame()
	pcall(VisibleUI.onCFrame, state.cframe)
end

local function setPower(v)
	local digits = tostring(v):gsub("[^%d]", "")
	v = math.clamp(math.floor(tonumber(digits) or state.power), MIN_V, MAX_V)
	state.power = v
	cfg.Intensity = v
	valueBox.Text = tostring(v)
	payload = table.create(v, function() end)
	save()
	pcall(VisibleUI.onPower, v)
end

local function setLocked(v)
	state.locked = v and true or false
	cfg.Locked = state.locked
	save()
	lockBtn.Text = state.locked and "LOCK" or "UNLOCK"
	TweenService:Create(lockBtn, FAST, {
		BackgroundColor3 = state.locked and MID_GRAY or DARK_GRAY
	}):Play()
end

local function setScale(v)
	v = math.clamp(math.floor((tonumber(v) or 1) * 10 + 0.5) / 10, 0.5, 1.2)
	cfg.Scale = v
	uiScale.Scale = v
	sizeLabel.Text = math.floor(v * 100 + 0.5) .. "%"
	save()
end

local function layoutMode(v2)
	paint(v1Btn, not v2)
	paint(v2Btn, v2)
	powerHolder.Size = v2 and UDim2.new(0.60, -5, 1, 0) or UDim2.new(1, 0, 1, 0)
	cframeHolder.Visible = v2
	keyCFrameH.Visible = v2
	capCFrame.Visible = v2
	if v2 then
		placeKey(keyCFrameH, capCFrame, 0, 78)
		placeKey(keyPacketH, capPacket, 84, 78)
	else
		placeKey(keyPacketH, capPacket, 0, 100)
	end
	rowStuds.Visible = v2
	rowDelay.Visible = v2
end

local function setMode(mode)
	if mode ~= "V1" and mode ~= "V2" then return end
	if state.mode == mode then return end
	state.mode = mode
	cfg.Mode = mode
	if mode == "V1" and state.cframe then
		setCFrame(false)
	end
	layoutMode(mode == "V2")
	refreshCFrame()
	save()
	pcall(VisibleUI.onMode, mode)
end

local function setExpanded(v)
	state.expanded = v
	cfg.Collapsed = not v
	save()
	expandBtn.Text = v and "−" or "+"
	settings.Visible = v

	-- Animación suave de aparición
	if v then
		settings.Size = UDim2.new(1, 0, 0, 0)
		TweenService:Create(settings, SMOOTH, {
			Size = UDim2.new(1, 0, 0, settings.AbsoluteSize.Y)
		}):Play()
	end
end

--------------------------------------------------------------------------
-- Conexiones
--------------------------------------------------------------------------
powerBtn.Activated:Connect(function() setActive(not state.active) end)
cframeBtn.Activated:Connect(function() setCFrame(not state.cframe) end)
expandBtn.Activated:Connect(function() setExpanded(not state.expanded) end)
lockBtn.Activated:Connect(function() setLocked(not state.locked) end)
v1Btn.Activated:Connect(function() setMode("V1") end)
v2Btn.Activated:Connect(function() setMode("V2") end)

pMinus.Activated:Connect(function() setPower(state.power - 1000) end)
pPlus.Activated:Connect(function() setPower(state.power + 1000) end)
valueBox.FocusLost:Connect(function() setPower(valueBox.Text) end)

studsBox.FocusLost:Connect(function()
	local n = tonumber(studsBox.Text)
	if n and n > 0 then cfg.CFrameStuds = math.clamp(n, 0.1, 20) end
	studsBox.Text = tostring(cfg.CFrameStuds)
	save()
end)

delayBox.FocusLost:Connect(function()
	local n = tonumber(delayBox.Text)
	if n and n > 0 then cfg.CFrameDelay = math.clamp(n, 0.01, 2) end
	delayBox.Text = tostring(cfg.CFrameDelay)
	save()
end)

sMinus.Activated:Connect(function() setScale(uiScale.Scale - 0.1) end)
sPlus.Activated:Connect(function() setScale(uiScale.Scale + 0.1) end)

-- Keybinds
local listening = nil
local listenConn = nil
local listenStart = 0

local function refreshKeyButtons()
	keyPacketBtn.Text = bindText(binds.packet)
	keyCFrameBtn.Text = bindText(binds.cframe)
end

local function stopListening()
	listening = nil
	anyKeyListening = false
	state.binding = false
	if listenConn then listenConn:Disconnect(); listenConn = nil end
	refreshKeyButtons()
end

local function startListening(which, btn)
	if listening == which then stopListening() return end
	stopListening()
	listening, anyKeyListening, state.binding = which, true, true
	listenStart = os.clock()
	btn.Text = "..."
	listenConn = UserInputService.InputBegan:Connect(function(inp)
		if not listening then return end
		if inp.KeyCode == Enum.KeyCode.Escape then stopListening() return end
		local isGp = isGamepadInput(inp)
		if isGp and os.clock() - listenStart < 0.15 then return end
		if not isBindableInput(inp) then return end
		local b = binds[listening]
		if isGp then b.gp, b.kb = inp.KeyCode, nil else b.kb, b.gp = inp.KeyCode, nil end
		if listening == "packet" then
			cfg.Key = b.kb and b.kb.Name or ""
			cfg.KeyGp = b.gp and b.gp.Name or ""
		else
			cfg.CKey = b.kb and b.kb.Name or ""
			cfg.CKeyGp = b.gp and b.gp.Name or ""
		end
		save()
		stopListening()
	end)
end

keyPacketBtn.Activated:Connect(function() startListening("packet", keyPacketBtn) end)
keyCFrameBtn.Activated:Connect(function() startListening("cframe", keyCFrameBtn) end)

local inputConn = UserInputService.InputBegan:Connect(function(input, processed)
	if anyKeyListening then return end
	if input.UserInputType == Enum.UserInputType.Keyboard then
		if processed or UserInputService:GetFocusedTextBox() then return end
	elseif not isGamepadInput(input) then
		return
	end
	if not isBindableInput(input) then return end
	if bindMatch(binds.packet, input.KeyCode) then
		setActive(not state.active)
	elseif state.mode == "V2" and bindMatch(binds.cframe, input.KeyCode) then
		setCFrame(not state.cframe)
	end
end)

-- Arrastrar
local dragging, dragStart, startPos = false, nil, nil
root.InputBegan:Connect(function(i)
	if state.locked then return end
	if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
		dragging, dragStart, startPos = true, i.Position, shadowRoot.Position
		i.Changed:Connect(function()
			if i.UserInputState == Enum.UserInputState.End then
				if dragging then
					cfg.Pos = {
						shadowRoot.Position.X.Scale, shadowRoot.Position.X.Offset,
						shadowRoot.Position.Y.Scale, shadowRoot.Position.Y.Offset,
					}
					save()
				end
				dragging = false
			end
		end)
	end
end)

local dragConn = UserInputService.InputChanged:Connect(function(i)
	if state.locked or not dragging then return end
	if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
		local d = (i.Position - dragStart) / uiScale.Scale
		shadowRoot.Position = UDim2.new(
			startPos.X.Scale, startPos.X.Offset + d.X,
			startPos.Y.Scale, startPos.Y.Offset + d.Y
		)
	end
end)

--------------------------------------------------------------------------
-- Limpieza
--------------------------------------------------------------------------
gui.AncestryChanged:Connect(function(_, parent)
	if parent then return end
	alive = false
	stopFireServer()
	stopCFrameLoop()
	stopListening()
	pcall(function() charConn:Disconnect() end)
	pcall(function() inputConn:Disconnect() end)
	pcall(function() dragConn:Disconnect() end)
end)

--------------------------------------------------------------------------
-- Init
--------------------------------------------------------------------------
paint(powerBtn, false)
paint(cframeBtn, state.cframe)
layoutMode(state.mode == "V2")
setScale(uiScale.Scale)
setLocked(state.locked)
expandBtn.Text = state.expanded and "−" or "+"

-- Animación de entrada suave
shadowRoot.Size = UDim2.fromOffset(W + 12, 0)
root.BackgroundTransparency = 1
task.defer(function()
	TweenService:Create(root, SMOOTH, {BackgroundTransparency = PANEL_TRANSP}):Play()
end)

return VisibleUI

end, function(e)
	warn("[OR'S Packet Lagger] error al cargar: " .. tostring(e))
	warn(debug.traceback())
end)

return __res