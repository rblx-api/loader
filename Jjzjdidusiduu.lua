--[[
	PACKET LAGGER (v5 - rediseño)
	- Negro / blanco / gris, botones con contorno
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
local FILE = "packet_lagger.json"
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
-- Estado + Colores
--------------------------------------------------------------------------
local WHITE = Color3.fromRGB(255, 255, 255)
local BLACK = Color3.fromRGB(12, 12, 12)
local GRAY  = Color3.fromRGB(70, 70, 70)
local GRAY2 = Color3.fromRGB(110, 110, 110)
local PANEL_TRANSP = 0.42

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
	local old = guiParent():FindFirstChild("PacketUI")
	if old then old:Destroy() end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "PacketUI"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
local okParent = pcall(function() gui.Parent = guiParent() end)
if not okParent or not gui.Parent then
	gui.Parent = LP:WaitForChild("PlayerGui")
end

--------------------------------------------------------------------------
-- Helpers de UI + Animaciones
--------------------------------------------------------------------------
local function corner(obj, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r)
	c.Parent = obj
	return c
end

local function stroke(obj, transp, thick)
	local s = Instance.new("UIStroke")
	s.Color = WHITE
	s.Thickness = thick or 1
	s.Transparency = transp
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = obj
	return s
end

local function text(parent, str, size, bold)
	local l = Instance.new("TextLabel")
	l.BackgroundTransparency = 1
	l.Text = str
	l.TextSize = size
	l.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
	l.TextColor3 = WHITE
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.Parent = parent
	return l
end

local function outlineBtn(parent, str, size, w, h)
	local b = Instance.new("TextButton")
	b.AutoButtonColor = false
	b.BorderSizePixel = 0
	b.Text = str
	b.TextSize = size
	b.Font = Enum.Font.GothamBold
	b.TextColor3 = WHITE
	b.BackgroundColor3 = WHITE
	b.BackgroundTransparency = 0.92
	b.Size = UDim2.fromOffset(w, h)
	b.TextTruncate = Enum.TextTruncate.AtEnd
	corner(b, 8)
	stroke(b, 0.55, 1)
	b.Parent = parent

	-- efecto hover + press (estilo dibujo animado)
	b.MouseEnter:Connect(function()
		TweenService:Create(b, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {
			BackgroundTransparency = 0.78
		}):Play()
	end)
	b.MouseLeave:Connect(function()
		TweenService:Create(b, TweenInfo.new(0.22, Enum.EasingStyle.Quad), {
			BackgroundTransparency = 0.92
		}):Play()
	end)
	b.MouseButton1Down:Connect(function()
		TweenService:Create(b, TweenInfo.new(0.08, Enum.EasingStyle.Back), {
			Size = b.Size - UDim2.fromOffset(4, 4)
		}):Play()
	end)
	b.MouseButton1Up:Connect(function()
		TweenService:Create(b, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
			Size = UDim2.fromOffset(w, h)
		}):Play()
	end)

	return b
end

local function paint(btn, on)
	local st = btn:FindFirstChildOfClass("UIStroke")
	TweenService:Create(btn, TweenInfo.new(0.22, Enum.EasingStyle.Quad), {
		BackgroundTransparency = on and 0 or 0.92,
		TextColor3 = on and BLACK or WHITE,
	}):Play()
	if st then
		TweenService:Create(st, TweenInfo.new(0.22), {Transparency = on and 1 or 0.55}):Play()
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
	t.PlaceholderColor3 = GRAY2
	t.Text = str
	t.BackgroundColor3 = WHITE
	t.BackgroundTransparency = 0.92
	t.Size = UDim2.fromOffset(w, h)
	corner(t, 8)
	stroke(t, 0.55, 1)
	t.Parent = parent
	return t
end

-- Animación de entrada tipo “dibujo”
local function animateIn(obj, delay)
	obj.BackgroundTransparency = 1
	local st = obj:FindFirstChildOfClass("UIStroke")
	if st then st.Transparency = 1 end
	task.delay(delay or 0, function()
		TweenService:Create(obj, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
			BackgroundTransparency = PANEL_TRANSP
		}):Play()
		if st then
			TweenService:Create(st, TweenInfo.new(0.4), {Transparency = 0.7}):Play()
		end
	end)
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
-- CFrame (sin tocar)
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
-- Panel
--------------------------------------------------------------------------
local W = 280

local root = Instance.new("Frame")
root.Name = "Panel"
root.AutomaticSize = Enum.AutomaticSize.Y
root.Size = UDim2.fromOffset(W, 0)
if type(cfg.Pos) == "table" and #cfg.Pos == 4 then
	root.Position = UDim2.new(cfg.Pos[1], cfg.Pos[2], cfg.Pos[3], cfg.Pos[4])
else
	root.Position = UDim2.new(0.5, -W / 2, 0.3, 0)
end
root.BackgroundColor3 = BLACK
root.BackgroundTransparency = 1 -- empieza invisible para animar
root.BorderSizePixel = 0
root.Active = true
corner(root, 14)
stroke(root, 1, 1)
root.Parent = gui

local pad = Instance.new("UIPadding")
pad.PaddingTop, pad.PaddingBottom = UDim.new(0, 12), UDim.new(0, 12)
pad.PaddingLeft, pad.PaddingRight = UDim.new(0, 12), UDim.new(0, 12)
pad.Parent = root

local list = Instance.new("UIListLayout")
list.SortOrder = Enum.SortOrder.LayoutOrder
list.Padding = UDim.new(0, 8)
list.Parent = root

local uiScale = Instance.new("UIScale")
uiScale.Scale = math.clamp(tonumber(cfg.Scale) or 1, 0.5, 1.2)
uiScale.Parent = root

-- Cabecera
local header = Instance.new("Frame")
header.BackgroundTransparency = 1
header.Size = UDim2.new(1, 0, 0, 48)
header.LayoutOrder = 1
header.Parent = root

-- Nuevo logo
local logo = Instance.new("ImageLabel")
logo.Name = "Logo"
logo.BackgroundTransparency = 1
logo.Position = UDim2.fromOffset(0, 2)
logo.Size = UDim2.fromOffset(42, 42)
logo.Image = "rbxassetid://102707612331004"
logo.ScaleType = Enum.ScaleType.Fit
logo.Parent = header

local title = text(header, "PACKET LAGGER", 13, true)
title.Name = "Title"
title.Position = UDim2.fromOffset(50, 8)
title.Size = UDim2.fromOffset(140, 18)

local subtitle = text(header, "v5", 10, false)
subtitle.Position = UDim2.fromOffset(50, 26)
subtitle.Size = UDim2.fromOffset(60, 14)
subtitle.TextColor3 = GRAY2

-- ⚙️ expandir
local expandBtn = outlineBtn(header, "⚙️", 16, 28, 28)
expandBtn.AnchorPoint = Vector2.new(1, 0.5)
expandBtn.Position = UDim2.new(1, 0, 0.5, 0)
expandBtn.TextSize = 15

-- 🔒 / 🔓
local lockBtn = Instance.new("TextButton")
lockBtn.AutoButtonColor = false
lockBtn.BackgroundTransparency = 1
lockBtn.BorderSizePixel = 0
lockBtn.Font = Enum.Font.GothamBold
lockBtn.TextSize = 18
lockBtn.TextColor3 = WHITE
lockBtn.Text = "🔓"
lockBtn.AnchorPoint = Vector2.new(1, 0.5)
lockBtn.Position = UDim2.new(1, -36, 0.5, 0)
lockBtn.Size = UDim2.fromOffset(30, 28)
lockBtn.Parent = header

local function divider(order)
	local d = Instance.new("Frame")
	d.BackgroundColor3 = WHITE
	d.BackgroundTransparency = 0.88
	d.BorderSizePixel = 0
	d.Size = UDim2.new(1, 0, 0, 1)
	d.LayoutOrder = order
	d.Parent = root
	return d
end
divider(2)

-- Botones principales
local mainRow = Instance.new("Frame")
mainRow.BackgroundTransparency = 1
mainRow.Size = UDim2.new(1, 0, 0, 46)
mainRow.LayoutOrder = 4
mainRow.Parent = root

local powerBtn = outlineBtn(mainRow, "POWER", 16, 0, 0)
powerBtn.Size = UDim2.new(1, 0, 1, 0)
corner(powerBtn, 12)

local cframeBtn = outlineBtn(mainRow, "CFRAME", 13, 0, 0)
cframeBtn.AnchorPoint = Vector2.new(1, 0)
cframeBtn.Position = UDim2.new(1, 0, 0, 0)
cframeBtn.Size = UDim2.new(0.38, -4, 1, 0)
corner(cframeBtn, 12)

-- Ajustes (orden: más importante → menos importante)
local settings = Instance.new("Frame")
settings.BackgroundTransparency = 1
settings.AutomaticSize = Enum.AutomaticSize.Y
settings.Size = UDim2.new(1, 0, 0, 0)
settings.LayoutOrder = 6
settings.Visible = state.expanded
settings.Parent = root

local sList = Instance.new("UIListLayout")
sList.SortOrder = Enum.SortOrder.LayoutOrder
sList.Padding = UDim.new(0, 5)
sList.Parent = settings

-- 1. MODO (más importante)
local modeBar = Instance.new("Frame")
modeBar.BackgroundColor3 = WHITE
modeBar.BackgroundTransparency = 0.92
modeBar.BorderSizePixel = 0
modeBar.Size = UDim2.new(1, 0, 0, 30)
modeBar.LayoutOrder = 1
corner(modeBar, 9)
modeBar.Parent = settings

local v1Btn = outlineBtn(modeBar, "V1", 12, 0, 0)
v1Btn.Size = UDim2.new(0.5, -4, 1, -6)
v1Btn.Position = UDim2.fromOffset(3, 3)
v1Btn.BackgroundTransparency = 1
v1Btn:FindFirstChildOfClass("UIStroke"):Destroy()
local v2Btn = outlineBtn(modeBar, "V2", 12, 0, 0)
v2Btn.Size = UDim2.new(0.5, -4, 1, -6)
v2Btn.Position = UDim2.new(0.5, 1, 0, 3)
v2Btn.BackgroundTransparency = 1
v2Btn:FindFirstChildOfClass("UIStroke"):Destroy()

local function makeRow(order, title)
	local r = Instance.new("Frame")
	r.BackgroundTransparency = 1
	r.Size = UDim2.new(1, 0, 0, 32)
	r.LayoutOrder = order
	r.Parent = settings
	local l = text(r, title, 10, true)
	l.Size = UDim2.new(0.4, 0, 1, 0)
	return r
end

local function place(obj, xFromRight)
	obj.AnchorPoint = Vector2.new(1, 0.5)
	obj.Position = UDim2.new(1, -xFromRight, 0.5, 0)
end

-- 2. AMOUNT (intensidad del lag)
local rowAmount = makeRow(2, "AMOUNT")
local pMinus = outlineBtn(rowAmount, "-", 16, 26, 26); place(pMinus, 118)
local valueBox = inputBox(rowAmount, tostring(cfg.Intensity), "1000 - 200000", 84, 26); place(valueBox, 30)
local pPlus = outlineBtn(rowAmount, "+", 16, 26, 26); place(pPlus, 0)

-- 3. KEYBIND
local rowKeys = makeRow(3, "KEYBIND")
rowKeys.Size = UDim2.new(1, 0, 0, 44)
local keyPacketBtn = outlineBtn(rowKeys, bindText(binds.packet), 11, 96, 26)
local keyCFrameBtn = outlineBtn(rowKeys, bindText(binds.cframe), 11, 74, 26)
local capPacket = text(rowKeys, "POWER", 9, true)
local capCFrame = text(rowKeys, "CFRAME", 9, true)
capPacket.TextXAlignment = Enum.TextXAlignment.Center
capCFrame.TextXAlignment = Enum.TextXAlignment.Center
local function placeKey(btn, cap, xFromRight, w)
	btn.Size = UDim2.fromOffset(w, 26)
	btn.AnchorPoint = Vector2.new(1, 1)
	btn.Position = UDim2.new(1, -xFromRight, 1, -3)
	cap.Size = UDim2.fromOffset(w, 11)
	cap.AnchorPoint = Vector2.new(1, 0)
	cap.Position = UDim2.new(1, -xFromRight, 0, 2)
end
placeKey(keyPacketBtn, capPacket, 0, 96)
placeKey(keyCFrameBtn, capCFrame, 0, 74)

-- 4. CFRAME STUDS
local rowStuds = makeRow(4, "CFRAME STUDS")
local studsBox = inputBox(rowStuds, tostring(cfg.CFrameStuds), "0.1 - 20", 96, 26); place(studsBox, 0)

-- 5. CFRAME DELAY
local rowDelay = makeRow(5, "CFRAME DELAY")
local delayBox = inputBox(rowDelay, tostring(cfg.CFrameDelay), "0.01 - 2", 96, 26); place(delayBox, 0)

-- 6. SIZE (menos importante)
local rowSize = makeRow(6, "SIZE")
local sMinus = outlineBtn(rowSize, "-", 16, 26, 26); place(sMinus, 118)
local sizeLabel = text(rowSize, "", 12, true)
sizeLabel.Size = UDim2.fromOffset(84, 26)
sizeLabel.TextXAlignment = Enum.TextXAlignment.Center
place(sizeLabel, 30)
local sPlus = outlineBtn(rowSize, "+", 16, 26, 26); place(sPlus, 0)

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
	lockBtn.Text = state.locked and "🔒" or "🔓"
	-- pequeño bounce
	TweenService:Create(lockBtn, TweenInfo.new(0.15, Enum.EasingStyle.Back), {
		TextSize = 20
	}):Play()
	task.delay(0.12, function()
		TweenService:Create(lockBtn, TweenInfo.new(0.2), {TextSize = 18}):Play()
	end)
end

local function setScale(v)
	v = math.clamp(math.floor((tonumber(v) or 1) * 10 + 0.5) / 10, 0.5, 1.2)
	cfg.Scale = v
	TweenService:Create(uiScale, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {Scale = v}):Play()
	sizeLabel.Text = math.floor(v * 100 + 0.5) .. "%"
	save()
end

local function layoutMode(v2)
	paint(v1Btn, not v2)
	paint(v2Btn, v2)
	powerBtn.Size = v2 and UDim2.new(0.62, -4, 1, 0) or UDim2.new(1, 0, 1, 0)
	cframeBtn.Visible = v2
	keyCFrameBtn.Visible = v2
	capCFrame.Visible = v2
	if v2 then
		placeKey(keyCFrameBtn, capCFrame, 0, 74)
		placeKey(keyPacketBtn, capPacket, 78, 74)
	else
		placeKey(keyPacketBtn, capPacket, 0, 96)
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
	expandBtn.Text = "⚙️"
	settings.Visible = v

	-- animación suave al abrir/cerrar
	if v then
		settings.BackgroundTransparency = 1
		TweenService:Create(settings, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
			BackgroundTransparency = 1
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
		dragging, dragStart, startPos = true, i.Position, root.Position
		i.Changed:Connect(function()
			if i.UserInputState == Enum.UserInputState.End then
				if dragging then
					cfg.Pos = {
						root.Position.X.Scale, root.Position.X.Offset,
						root.Position.Y.Scale, root.Position.Y.Offset,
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
		root.Position = UDim2.new(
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
-- Init + Animación de entrada
--------------------------------------------------------------------------
paint(powerBtn, false)
paint(cframeBtn, state.cframe)
layoutMode(state.mode == "V2")
setScale(uiScale.Scale)
setLocked(state.locked)
expandBtn.Text = "⚙️"

-- Animación de aparición tipo dibujo
task.spawn(function()
	root.BackgroundTransparency = 1
	local st = root:FindFirstChildOfClass("UIStroke")
	if st then st.Transparency = 1 end
	task.wait(0.05)
	TweenService:Create(root, TweenInfo.new(0.55, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		BackgroundTransparency = PANEL_TRANSP
	}):Play()
	if st then
		TweenService:Create(st, TweenInfo.new(0.5), {Transparency = 0.7}):Play()
	end
end)

return VisibleUI

end, function(e)
	warn("[Packet] error al cargar: " .. tostring(e))
	warn(debug.traceback())
end)

return __res