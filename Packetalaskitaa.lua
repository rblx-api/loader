--[[
	ALASKA — PACKET LAGGER (v4, UI nueva desde cero)
	- Lógica de packet de Legendary (FireServer con payload de tamaño POWER)
	- CFrame de Legendary: solo funciona mientras el botón POWER esté activo
	- Fondo semi transparente, Lock para arrastrar, SIZE, keybinds con teclado o control
]]

local Players           = game:GetService("Players")
local TweenService      = game:GetService("TweenService")
local UserInputService  = game:GetService("UserInputService")
local HttpService       = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LP = Players.LocalPlayer

--------------------------------------------------------------------------
-- Constantes (iguales a Legendary)
--------------------------------------------------------------------------
local MIN_V, MAX_V = 1000, 200000
local NET_INDEX = 6

--------------------------------------------------------------------------
-- Config
--------------------------------------------------------------------------
local FILE = "alaska_visible_lagger.json"
local cfg = {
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

cfg.Intensity = math.clamp(tonumber(cfg.Intensity) or 150000, MIN_V, MAX_V)
cfg.CFrameStuds = math.clamp(tonumber(cfg.CFrameStuds) or 1, 0.1, 20)
cfg.CFrameDelay = math.clamp(tonumber(cfg.CFrameDelay) or 0.1, 0.01, 2)

--------------------------------------------------------------------------
-- Colores
--------------------------------------------------------------------------
local WHITE   = Color3.fromRGB(255, 255, 255)
local BLACK   = Color3.fromRGB(8, 8, 10)
local BLACK_2 = Color3.fromRGB(24, 24, 28)
local MUTED   = Color3.fromRGB(180, 180, 188)
local LINE    = Color3.fromRGB(95, 95, 105)

local PANEL_TRANSP = 0.32 -- fondo del panel semi transparente
local ROW_TRANSP   = 0.45

--------------------------------------------------------------------------
-- Estado
--------------------------------------------------------------------------
local state = {
	active = false,        -- botón POWER
	cframe = cfg.CFrameOn == true,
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
}

--------------------------------------------------------------------------
-- Keybinds (teclado o control, Esc cancela)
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
	local old = guiParent():FindFirstChild("AlaskaUI")
	if old then old:Destroy() end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "AlaskaUI"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
local okParent = pcall(function() gui.Parent = guiParent() end)
if not okParent or not gui.Parent then
	gui.Parent = LP:WaitForChild("PlayerGui")
end

--------------------------------------------------------------------------
-- Helpers de UI
--------------------------------------------------------------------------
local function corner(obj, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r)
	c.Parent = obj
	return c
end

local function stroke(obj, color, thick, transp)
	local s = Instance.new("UIStroke")
	s.Color = color
	s.Thickness = thick
	s.Transparency = transp or 0
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = obj
	return s
end

local function label(parent, text, size, pos, sz, color, align)
	local l = Instance.new("TextLabel")
	l.BackgroundTransparency = 1
	l.Text = text
	l.TextSize = size
	l.Position = pos
	l.Size = sz
	l.Font = Enum.Font.GothamBold
	l.TextColor3 = color or WHITE
	l.TextXAlignment = align or Enum.TextXAlignment.Left
	l.Parent = parent
	return l
end

local function button(parent, text, size, pos, sz, bg, transp)
	local b = Instance.new("TextButton")
	b.AutoButtonColor = false
	b.BorderSizePixel = 0
	b.Text = text
	b.TextSize = size
	b.Font = Enum.Font.GothamBold
	b.TextColor3 = WHITE
	b.Position = pos
	b.Size = sz
	b.BackgroundColor3 = bg or BLACK_2
	b.BackgroundTransparency = transp or 0.2
	b.TextTruncate = Enum.TextTruncate.AtEnd
	corner(b, 8)
	b.Parent = parent
	return b
end

local function textBox(parent, text, pos, sz, placeholder)
	local t = Instance.new("TextBox")
	t.BorderSizePixel = 0
	t.ClearTextOnFocus = false
	t.Font = Enum.Font.Code
	t.TextSize = 13
	t.TextColor3 = WHITE
	t.PlaceholderText = placeholder or ""
	t.PlaceholderColor3 = MUTED
	t.Text = text
	t.Position = pos
	t.Size = sz
	t.BackgroundColor3 = BLACK
	t.BackgroundTransparency = 0.2
	corner(t, 8)
	t.Parent = parent
	return t
end

--------------------------------------------------------------------------
-- Lógica de packet (Legendary)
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

-- Se busca en segundo plano para no bloquear la carga del panel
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
				task.wait(0.5) -- el remote todavía no existe, se reintenta
			end
		end
	end)
end

--------------------------------------------------------------------------
-- Lógica de CFrame (Legendary), atada al botón POWER
--------------------------------------------------------------------------
local cframeLoopOn = false
local cframeRunId = 0
local defaultWalkSpeed = 16

local function getParts()
	local ch = LP.Character
	if not ch then return nil, nil end
	return ch:FindFirstChildOfClass("Humanoid"), ch:FindFirstChild("HumanoidRootPart")
end

local function stopCFrameLoop()
	cframeLoopOn = false
	cframeRunId = cframeRunId + 1
	local hum = getParts()
	if hum then hum.WalkSpeed = defaultWalkSpeed end
end

local function startCFrameLoop()
	if cframeLoopOn or not alive then return end
	cframeLoopOn = true
	cframeRunId = cframeRunId + 1
	local run = cframeRunId

	local hum0 = getParts()
	if hum0 and hum0.WalkSpeed > 0 then defaultWalkSpeed = hum0.WalkSpeed end

	task.spawn(function()
		while cframeLoopOn and cframeRunId == run and alive do
			local hum, root = getParts()
			if hum and root and hum.Health > 0 then
				local dir = hum.MoveDirection
				if dir.Magnitude > 0 then
					hum.WalkSpeed = 0
					root.CFrame = root.CFrame + dir * cfg.CFrameStuds
				else
					hum.WalkSpeed = defaultWalkSpeed
				end
			end
			task.wait(cfg.CFrameDelay)
		end
	end)
end

-- El movimiento del CFrame solo corre si CFRAME está en ON y POWER está activo
local function refreshCFrame()
	if state.cframe and state.active then
		startCFrameLoop()
	elseif cframeLoopOn then
		stopCFrameLoop()
	end
end

local charConn = LP.CharacterAdded:Connect(function(ch)
	local hum = ch:WaitForChild("Humanoid", 10)
	if hum and hum.WalkSpeed > 0 then defaultWalkSpeed = hum.WalkSpeed end
end)

--------------------------------------------------------------------------
-- Panel
--------------------------------------------------------------------------
local W = 280
local H_COLLAPSED = 108
local H_EXPANDED = 302

local root = Instance.new("Frame")
root.Name = "Panel"
root.Size = UDim2.fromOffset(W, state.expanded and H_EXPANDED or H_COLLAPSED)
if type(cfg.Pos) == "table" and #cfg.Pos == 4 then
	root.Position = UDim2.new(cfg.Pos[1], cfg.Pos[2], cfg.Pos[3], cfg.Pos[4])
else
	root.Position = UDim2.new(0.5, -W / 2, 0.5, -H_COLLAPSED / 2)
end
root.BackgroundColor3 = BLACK
root.BackgroundTransparency = PANEL_TRANSP -- fondo semi transparente
root.BorderSizePixel = 0
root.Active = true
root.ClipsDescendants = true
corner(root, 18)
stroke(root, LINE, 1, 0.45)
root.Parent = gui

local uiScale = Instance.new("UIScale")
uiScale.Scale = math.clamp(tonumber(cfg.Scale) or 1, 0.5, 1.2)
uiScale.Parent = root

-- Cabecera
local logo = Instance.new("ImageLabel")
logo.Name = "AlaskaLogo"
logo.BackgroundTransparency = 1
logo.Position = UDim2.fromOffset(6, 4)
logo.Size = UDim2.fromOffset(96, 26)
logo.Image = "rbxassetid://126250118826373"
logo.ScaleType = Enum.ScaleType.Fit
logo.Parent = root

label(root, "PACKET LAGGER", 9, UDim2.fromOffset(14, 30), UDim2.fromOffset(120, 12), MUTED)

local expandBtn = button(root, "+", 16, UDim2.new(1, -10, 0, 8), UDim2.fromOffset(26, 24), BLACK_2, 0.35)
expandBtn.AnchorPoint = Vector2.new(1, 0)
local lockBtn = button(root, "UNLOCK", 9, UDim2.new(1, -42, 0, 8), UDim2.fromOffset(60, 24), BLACK_2, 1)
lockBtn.AnchorPoint = Vector2.new(1, 0)

-- Botones principales: POWER (activar) y CFRAME
local powerBtn = button(root, "POWER", 14, UDim2.fromOffset(12, 50), UDim2.fromOffset(152, 46), BLACK_2, 0.2)
corner(powerBtn, 12)
local cframeBtn = button(root, "CFRAME", 12, UDim2.fromOffset(172, 50), UDim2.fromOffset(96, 46), BLACK_2, 0.2)
corner(cframeBtn, 12)

-- Filas de ajustes (solo expandido)
local rows = Instance.new("Frame")
rows.BackgroundTransparency = 1
rows.Position = UDim2.fromOffset(12, 108)
rows.Size = UDim2.new(1, -24, 0, 182)
rows.Visible = state.expanded
rows.Parent = root

local RW = W - 24 -- ancho de fila (256)

local function makeRow(y, title)
	local r = Instance.new("Frame")
	r.Position = UDim2.fromOffset(0, y)
	r.Size = UDim2.new(1, 0, 0, 40)
	r.BackgroundColor3 = BLACK_2
	r.BackgroundTransparency = ROW_TRANSP
	r.BorderSizePixel = 0
	corner(r, 10)
	r.Parent = rows
	label(r, title, 9, UDim2.fromOffset(10, 0), UDim2.fromOffset(70, 40), MUTED)
	return r
end

-- Fila 1: POWER (cantidad del packet)
local rowPower = makeRow(0, "AMOUNT")
local pMinus = button(rowPower, "−", 16, UDim2.fromOffset(RW - 32 - 4 - 80 - 4 - 26, 7), UDim2.fromOffset(26, 26), BLACK, 0.2)
local valueBox = textBox(rowPower, tostring(cfg.Intensity), UDim2.fromOffset(RW - 32 - 4 - 80, 7), UDim2.fromOffset(80, 26), "1000 - 200000")
local pPlus = button(rowPower, "+", 16, UDim2.fromOffset(RW - 32, 7), UDim2.fromOffset(26, 26), BLACK, 0.2)

-- Fila 2: Keybinds
local rowKeys = makeRow(46, "KEYBIND")
label(rowKeys, "POWER", 7, UDim2.fromOffset(84, 2), UDim2.fromOffset(78, 10), MUTED, Enum.TextXAlignment.Center)
label(rowKeys, "CFRAME", 7, UDim2.fromOffset(168, 2), UDim2.fromOffset(78, 10), MUTED, Enum.TextXAlignment.Center)
local keyPacketBtn = button(rowKeys, bindText(binds.packet), 11, UDim2.fromOffset(84, 13), UDim2.fromOffset(78, 22), BLACK, 0.2)
local keyCFrameBtn = button(rowKeys, bindText(binds.cframe), 11, UDim2.fromOffset(168, 13), UDim2.fromOffset(78, 22), BLACK, 0.2)

-- Fila 3: ajustes del CFrame
local rowCF = makeRow(92, "CFRAME")
label(rowCF, "STUDS", 7, UDim2.fromOffset(84, 2), UDim2.fromOffset(78, 10), MUTED, Enum.TextXAlignment.Center)
label(rowCF, "DELAY", 7, UDim2.fromOffset(168, 2), UDim2.fromOffset(78, 10), MUTED, Enum.TextXAlignment.Center)
local studsBox = textBox(rowCF, tostring(cfg.CFrameStuds), UDim2.fromOffset(84, 13), UDim2.fromOffset(78, 22), "0.1 - 20")
local delayBox = textBox(rowCF, tostring(cfg.CFrameDelay), UDim2.fromOffset(168, 13), UDim2.fromOffset(78, 22), "0.01 - 2")

-- Fila 4: tamaño de la GUI
local rowSize = makeRow(138, "SIZE")
local sMinus = button(rowSize, "−", 16, UDim2.fromOffset(RW - 32 - 4 - 80 - 4 - 26, 7), UDim2.fromOffset(26, 26), BLACK, 0.2)
local sizeLabel = label(rowSize, "", 12, UDim2.fromOffset(RW - 32 - 4 - 80, 7), UDim2.fromOffset(80, 26), WHITE, Enum.TextXAlignment.Center)
local sPlus = button(rowSize, "+", 16, UDim2.fromOffset(RW - 32, 7), UDim2.fromOffset(26, 26), BLACK, 0.2)

--------------------------------------------------------------------------
-- Funciones de interfaz
--------------------------------------------------------------------------
local function paintToggle(btn, on)
	TweenService:Create(btn, TweenInfo.new(0.15), {
		BackgroundColor3 = on and WHITE or BLACK_2,
		BackgroundTransparency = on and 0.1 or 0.2,
		TextColor3 = on and BLACK or WHITE,
	}):Play()
end

local function setActive(v)
	state.active = v and true or false
	paintToggle(powerBtn, state.active)
	if state.active then startFireServer() else stopFireServer() end
	refreshCFrame()
	pcall(VisibleUI.onToggle, state.active)
end

local function setCFrame(v)
	state.cframe = v and true or false
	cfg.CFrameOn = state.cframe
	save()
	paintToggle(cframeBtn, state.cframe)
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
end

local function setScale(v)
	v = math.clamp(math.floor((tonumber(v) or 1) * 10 + 0.5) / 10, 0.5, 1.2)
	cfg.Scale = v
	uiScale.Scale = v
	sizeLabel.Text = math.floor(v * 100 + 0.5) .. "%"
	save()
end

local function setExpanded(v)
	state.expanded = v
	cfg.Collapsed = not v
	save()
	expandBtn.Text = v and "−" or "+"
	rows.Visible = v
	TweenService:Create(root, TweenInfo.new(0.22, Enum.EasingStyle.Quad), {
		Size = UDim2.fromOffset(W, v and H_EXPANDED or H_COLLAPSED),
	}):Play()
end

--------------------------------------------------------------------------
-- Conexiones
--------------------------------------------------------------------------
powerBtn.Activated:Connect(function() setActive(not state.active) end)
cframeBtn.Activated:Connect(function() setCFrame(not state.cframe) end)
expandBtn.Activated:Connect(function() setExpanded(not state.expanded) end)
lockBtn.Activated:Connect(function() setLocked(not state.locked) end)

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

-- Keybinds: clic = escuchar ("..."), clic otra vez o Esc = cancelar
local listening = nil -- "packet" | "cframe" | nil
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
	elseif bindMatch(binds.cframe, input.KeyCode) then
		setCFrame(not state.cframe)
	end
end)

-- Arrastrar el panel (solo si no está en LOCK)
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
-- Init
--------------------------------------------------------------------------
paintToggle(powerBtn, false)
paintToggle(cframeBtn, state.cframe)
setScale(uiScale.Scale)
setLocked(state.locked)
expandBtn.Text = state.expanded and "−" or "+"

local hum0 = getParts()
if hum0 and hum0.WalkSpeed > 0 then defaultWalkSpeed = hum0.WalkSpeed end

return VisibleUI