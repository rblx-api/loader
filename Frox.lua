local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local MIN_V, MAX_V = 1000, 200000
local DEFAULT_VALUE = 150000
local DEFAULT_PACKET_KEY = Enum.KeyCode.M
local DEFAULT_CFRAME_KEY = Enum.KeyCode.RightShift
local CFG_PATH = "FrossxDns_cfg.json"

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

local function readCfg()
	local ok, raw = pcall(function()
		if isfile and isfile(CFG_PATH) then
			return readfile(CFG_PATH)
		end
		return nil
	end)
	if ok and type(raw) == "string" and raw ~= "" then
		local ok2, data = pcall(function() return HttpService:JSONDecode(raw) end)
		if ok2 and type(data) == "table" then return data end
	end
	return {}
end

local cfg = readCfg()

local function saveCfg(key, val)
	cfg[key] = val
	local ok, encoded = pcall(function()
		return HttpService:JSONEncode(cfg)
	end)
	if ok and type(encoded) == "string" and type(writefile) == "function" then
		pcall(writefile, CFG_PATH, encoded)
	end
end

local initValue = math.clamp(tonumber(cfg.value) or DEFAULT_VALUE, MIN_V, MAX_V)
local initPos = UDim2.new(0.5, -140, 0.22, 0)
if type(cfg.pos) == "table" and #cfg.pos == 4 then
	initPos = UDim2.new(cfg.pos[1], cfg.pos[2], cfg.pos[3], cfg.pos[4])
end

local function deserializeBind(raw, defaultKeyCode)
	if type(raw) == "string" and raw ~= "" then
		local kind, name = raw:match("^(%a+):(.+)$")
		if kind == "KeyCode" and Enum.KeyCode[name] then
			return {kind = "KeyCode", value = Enum.KeyCode[name], name = name}
		elseif kind == "UserInputType" and Enum.UserInputType[name] then
			return {kind = "UserInputType", value = Enum.UserInputType[name], name = name}
		elseif Enum.KeyCode[raw] then
			return {kind = "KeyCode", value = Enum.KeyCode[raw], name = raw}
		end
	end
	return {kind = "KeyCode", value = defaultKeyCode, name = defaultKeyCode.Name}
end

local function serializeBind(bind)
	return bind.kind .. ":" .. bind.name
end

local function sameBind(bind, input)
	if not bind then return false end
	if bind.kind == "KeyCode" then
		return input.KeyCode == bind.value
	elseif bind.kind == "UserInputType" then
		return input.UserInputType == bind.value
	end
	return false
end

local fallbackPacket = (cfg.keybind and Enum.KeyCode[cfg.keybind]) or DEFAULT_PACKET_KEY
local bindPacket = deserializeBind(cfg.bindPacket or cfg.keybindPacket, fallbackPacket)
local bindCFrame = deserializeBind(cfg.bindCFrame or cfg.keybindCFrame, DEFAULT_CFRAME_KEY)

local locked = cfg.locked == true
local cframeStuds = math.clamp(tonumber(cfg.cframeStuds) or 6, 0.1, 20)
local cframeDelay = math.clamp(tonumber(cfg.cframeDelay) or 0.1, 0.01, 2)
local loadedCFrame = cfg.cframeOn == true
local uiScale = 0.55

local ACCENT = Color3.fromRGB(0, 120, 255)
local ACCENT_DIM = Color3.fromRGB(0, 80, 180)
local BG = Color3.fromRGB(15, 20, 35)
local SURFACE = Color3.fromRGB(25, 35, 60)
local SURFACE2 = Color3.fromRGB(35, 50, 90)
local TEXT = Color3.fromRGB(220, 235, 255)
local MUTED = Color3.fromRGB(100, 130, 180)
local OFF_COL = Color3.fromRGB(30, 50, 90)

local function New(class, props)
	local obj = Instance.new(class)
	for k, v in pairs(props or {}) do obj[k] = v end
	return obj
end

local function round(obj, r)
	New("UICorner", {CornerRadius = UDim.new(0, r or 10), Parent = obj})
end

local function stroke(obj, col, th)
	New("UIStroke", {
		Color = col or ACCENT,
		Thickness = th or 1.2,
		Transparency = 0.25,
		Parent = obj
	})
end

local function getParent()
	local ok, hui = pcall(function() return gethui and gethui() end)
	if ok and hui then return hui end
	local ok2 = pcall(function() return CoreGui.Name end)
	if ok2 then return CoreGui end
	return LocalPlayer:WaitForChild("PlayerGui")
end

local gui = New("ScreenGui", {
	Name = "FROSSX DNS",
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	DisplayOrder = 2147483000,
})

local CLOSED_H = 190
local OPEN_H = 650
local MINI_W = 450

local window = New("Frame", {
	Name = "Main",
	Position = initPos,
	Size = UDim2.fromOffset(MINI_W, CLOSED_H),
	BackgroundColor3 = Color3.fromRGB(15, 20, 35),
	BorderSizePixel = 0,
	Active = true,
	ClipsDescendants = true,
	Parent = gui,
})
round(window, 20)
stroke(window, Color3.fromRGB(70, 120, 200), 1.4)

local scaleObj = New("UIScale", {Scale = uiScale, Parent = window})

local glow = New("Frame", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	ZIndex = 0,
	Parent = window,
})
round(glow, 20)
New("UIStroke", {
	Color = ACCENT,
	Thickness = 2.5,
	Transparency = 0.82,
	Parent = glow
})

local header = New("Frame", {
	Name = "Header",
	Size = UDim2.new(1, 0, 0, CLOSED_H),
	BackgroundTransparency = 1,
	ZIndex = 2,
	Parent = window,
})

local logoImg = New("ImageLabel", {
	BackgroundTransparency = 1,
	AnchorPoint = Vector2.new(0, 0),
	Position = UDim2.new(0.5, -135, 0, 5),
	Size = UDim2.fromOffset(270, 72),
	Image = "rbxassetid://130007123074537",
	ScaleType = Enum.ScaleType.Fit,
	ZIndex = 4,
	Parent = header,
})
round(logoImg, 6)

local titleShine = New("Frame", {
	BackgroundColor3 = ACCENT,
	BackgroundTransparency = 0.42,
	BorderSizePixel = 0,
	Position = UDim2.new(0, -90, 0, 8),
	Size = UDim2.fromOffset(62, 94),
	Rotation = 18,
	ZIndex = 6,
	Parent = header,
})
New("UIGradient", {
	Rotation = 0,
	Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.5, 0.12),
		NumberSequenceKeypoint.new(1, 1),
	}),
	Parent = titleShine,
})

local lockButton = New("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -58, 0, 12),
	Size = UDim2.fromOffset(38, 38),
	BackgroundColor3 = locked and OFF_COL or SURFACE2,
	Text = locked and "" or "",
	TextSize = 13,
	Font = Enum.Font.GothamBold,
	TextColor3 = TEXT,
	AutoButtonColor = false,
	BorderSizePixel = 0,
	ZIndex = 5,
	Parent = header,
})
round(lockButton, 8)

local lockStatusLabel = New("TextLabel", {
	BackgroundTransparency = 1,
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -58, 0, 52),
	Size = UDim2.fromOffset(48, 12),
	Text = locked and "undrag" or "drag",
	Font = Enum.Font.Gotham,
	TextSize = 9,
	TextColor3 = MUTED,
	TextXAlignment = Enum.TextXAlignment.Right,
	ZIndex = 4,
	Parent = header,
})

local on = false
local mainToggle = New("TextButton", {
	Name = "MainToggle",
	Position = UDim2.fromOffset(16, 106),
	Size = UDim2.new(1, -32, 0, 58),
	BackgroundColor3 = SURFACE2,
	Text = "OFF",
	TextSize = 25,
	Font = Enum.Font.GothamBlack,
	TextColor3 = ACCENT,
	AutoButtonColor = false,
	BorderSizePixel = 0,
	ZIndex = 4,
	Parent = header,
})
round(mainToggle, 22)
stroke(mainToggle, Color3.fromRGB(255, 255, 255), 1.1)

local mainScale = New("UIScale", {Scale = 1, Parent = mainToggle})

local expandBtn = New("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -12, 0, 12),
	Size = UDim2.fromOffset(38, 38),
	BackgroundColor3 = SURFACE2,
	Text = "+",
	TextSize = 20,
	Font = Enum.Font.GothamBold,
	TextColor3 = ACCENT,
	AutoButtonColor = false,
	BorderSizePixel = 0,
	ZIndex = 5,
	Parent = header,
})
round(expandBtn, 12)

local content = New("ScrollingFrame", {
	Name = "Settings",
	Position = UDim2.fromOffset(0, CLOSED_H),
	Size = UDim2.new(1, 0, 0, OPEN_H - CLOSED_H),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 3,
	ScrollBarImageColor3 = ACCENT,
	CanvasSize = UDim2.fromOffset(0, 320),
	Visible = false,
	ZIndex = 2,
	Parent = window,
})
New("UIScale", {Scale = 1.4, Parent = content})

New("TextLabel", {
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(14, 6),
	Size = UDim2.new(1, -28, 0, 18),
	Text = "Settings",
	Font = Enum.Font.GothamBold,
	TextSize = 14,
	TextColor3 = ACCENT,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 3,
	Parent = content,
})

local function makeBox(parent, pos, size, text, textSize)
	local b = New("TextBox", {
		Position = pos,
		Size = size,
		BackgroundColor3 = SURFACE,
		Text = text or "",
		Font = Enum.Font.GothamBold,
		TextSize = textSize or 13,
		TextColor3 = TEXT,
		TextXAlignment = Enum.TextXAlignment.Center,
		ClearTextOnFocus = false,
		BorderSizePixel = 0,
		ZIndex = 4,
		Parent = parent,
	})
	round(b, 9)
	stroke(b, ACCENT_DIM, 1)
	return b
end

local function makeBtn(parent, pos, size, text, bg)
	local b = New("TextButton", {
		Position = pos,
		Size = size,
		BackgroundColor3 = bg or SURFACE2,
		Text = text or "",
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		TextColor3 = TEXT,
		AutoButtonColor = false,
		BorderSizePixel = 0,
		ZIndex = 4,
		Parent = parent,
	})
	round(b, 9)
	stroke(b, ACCENT_DIM, 1)
	return b
end

New("TextLabel", {
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(14, 32),
	Size = UDim2.fromOffset(90, 14),
	Text = "power (DNS)",
	Font = Enum.Font.Gotham,
	TextSize = 11,
	TextColor3 = MUTED,
	ZIndex = 3,
	Parent = content,
})

local powerMinus = makeBtn(content, UDim2.fromOffset(14, 50), UDim2.fromOffset(32, 32), "", SURFACE)
local packetPowerBox = makeBox(content, UDim2.fromOffset(50, 50), UDim2.fromOffset(90, 32), tostring(initValue), 14)
local powerPlus = makeBtn(content, UDim2.fromOffset(144, 50), UDim2.fromOffset(32, 32), "+", SURFACE)

New("TextLabel", {
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(190, 32),
	Size = UDim2.fromOffset(60, 14),
	Text = "keybind",
	Font = Enum.Font.Gotham,
	TextSize = 11,
	TextColor3 = MUTED,
	ZIndex = 3,
	Parent = content,
})
local keybindPacketBtn = makeBtn(content, UDim2.fromOffset(190, 50), UDim2.fromOffset(72, 32), bindPacket.name, SURFACE)

New("TextLabel", {
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(14, 96),
	Size = UDim2.fromOffset(70, 14),
	Text = "power + -",
	Font = Enum.Font.Gotham,
	TextSize = 11,
	TextColor3 = MUTED,
	ZIndex = 3,
	Parent = content,
})
local powerAltBox = makeBox(content, UDim2.fromOffset(14, 114), UDim2.fromOffset(70, 30), "10000", 12)

New("TextLabel", {
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(96, 96),
	Size = UDim2.fromOffset(60, 14),
	Text = "interface",
	Font = Enum.Font.Gotham,
	TextSize = 11,
	TextColor3 = MUTED,
	ZIndex = 3,
	Parent = content,
})
local colorPreview = New("Frame", {
	Position = UDim2.fromOffset(96, 114),
	Size = UDim2.fromOffset(50, 30),
	BackgroundColor3 = ACCENT,
	BorderSizePixel = 0,
	ZIndex = 4,
	Parent = content,
})
round(colorPreview, 8)
stroke(colorPreview, Color3.fromRGB(255, 255, 255), 1)

local squareBtn = makeBtn(content, UDim2.fromOffset(154, 114), UDim2.fromOffset(60, 30), "Square", SURFACE)

New("TextLabel", {
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(224, 96),
	Size = UDim2.fromOffset(50, 14),
	Text = "settings",
	Font = Enum.Font.Gotham,
	TextSize = 10,
	TextColor3 = MUTED,
	ZIndex = 3,
	Parent = content,
})
local setSizeMinus = makeBtn(content, UDim2.fromOffset(224, 114), UDim2.fromOffset(24, 30), "", SURFACE)
local setSizePlus = makeBtn(content, UDim2.fromOffset(250, 114), UDim2.fromOffset(24, 30), "+", SURFACE)

local cframeOn = false
local cframeToggleLabel = New("TextLabel", {
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(14, 162),
	Size = UDim2.new(1, -28, 0, 18),
	Text = "CFrame Walk  -  OFF",
	Font = Enum.Font.GothamBold,
	TextSize = 13,
	TextColor3 = ACCENT,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 3,
	Parent = content,
})

New("TextLabel", {
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(14, 186),
	Size = UDim2.fromOffset(50, 12),
	Text = "studs",
	Font = Enum.Font.Gotham,
	TextSize = 11,
	TextColor3 = MUTED,
	ZIndex = 3,
	Parent = content,
})
local cframePowerBox = makeBox(content, UDim2.fromOffset(14, 202), UDim2.fromOffset(60, 30), tostring(cframeStuds), 13)

New("TextLabel", {
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(86, 186),
	Size = UDim2.fromOffset(50, 12),
	Text = "delay",
	Font = Enum.Font.Gotham,
	TextSize = 11,
	TextColor3 = MUTED,
	ZIndex = 3,
	Parent = content,
})
local cframeDelayBox = makeBox(content, UDim2.fromOffset(86, 202), UDim2.fromOffset(60, 30), tostring(cframeDelay), 13)

New("TextLabel", {
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(158, 186),
	Size = UDim2.fromOffset(90, 12),
	Text = "CFrame keybind",
	Font = Enum.Font.Gotham,
	TextSize = 11,
	TextColor3 = MUTED,
	ZIndex = 3,
	Parent = content,
})
local keybindCFrameBtn = makeBtn(content, UDim2.fromOffset(158, 202), UDim2.fromOffset(104, 30), bindCFrame.name, SURFACE)

local packetValue = initValue
local packetPayload = table.create(initValue, function() end)
local alive = true
local fireserving = false
local fireThread = nil
local expanded = false
local cframeEnabled = false
local cframeRunId = 0
local defaultWalkSpeed = 16
local listeningTarget = nil
local listenConn = nil
local ignoreInputUntil = 0
local globalConns = {}

local heartConn = nil
local deathConns = {}

local function protectChar(char)
	if not char then return end
	local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 5)
	if not hum then return end

	for _, c in ipairs(deathConns) do pcall(function() c:Disconnect() end) end
	table.clear(deathConns)
	if heartConn then heartConn:Disconnect(); heartConn = nil end

	pcall(function()
		hum.MaxHealth = math.huge
		hum.Health = math.huge
		hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
	end)

	local sc = hum.StateChanged:Connect(function(_, newState)
		if newState == Enum.HumanoidStateType.Dead then
			pcall(function()
				hum.Health = math.huge
				hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
			end)
		end
	end)
	table.insert(deathConns, sc)

	local hc = hum:GetPropertyChangedSignal("Health"):Connect(function()
		if hum.Health < hum.MaxHealth then
			pcall(function() hum.Health = math.huge end)
		end
	end)
	table.insert(deathConns, hc)

	heartConn = RunService.Heartbeat:Connect(function()
		if hum and hum.Parent and hum.Health < hum.MaxHealth then
			pcall(function() hum.Health = math.huge end)
		end
	end)
end

local function stopFireServer()
	fireserving = false
	if fireThread then
		pcall(task.cancel, fireThread)
		fireThread = nil
	end
end

local function startFireServer()
	if fireserving or not alive then return end
	if not Event then return end
	fireserving = true
	if not packetPayload then
		packetPayload = table.create(packetValue, function() end)
	end
	local accumulator = 0
	fireThread = task.spawn(function()
		while fireserving and alive do
			local currentPayload = packetPayload
			accumulator = accumulator + 1.8
			local fires = math.floor(accumulator)
			accumulator = accumulator - fires
			for _ = 1, fires do
				pcall(function() Event:FireServer(currentPayload) end)
			end
			task.wait(0.01)
		end
	end)
end

local function readValue()
	local n = tonumber((packetPowerBox.Text:gsub("[^%d]", "")))
	n = math.clamp(math.floor(n or packetValue or DEFAULT_VALUE), MIN_V, MAX_V)
	packetPowerBox.Text = tostring(n)
	packetValue = n
	packetPayload = table.create(n, function() end)
	return n
end

local function paintMain()
	mainToggle.Text = on and "ON" or "OFF"
	mainToggle.BackgroundColor3 = on and Color3.fromRGB(0, 200, 100) or SURFACE2
	mainToggle.TextColor3 = on and Color3.fromRGB(8, 20, 10) or ACCENT
end

local function getCharacterParts()
	local character = LocalPlayer.Character
	if not character then return nil, nil end
	return character:FindFirstChildOfClass("Humanoid"), character:FindFirstChild("HumanoidRootPart")
end

local function stopCFrame()
	cframeEnabled = false
	local hum = getCharacterParts()
	if hum then hum.WalkSpeed = defaultWalkSpeed end
end

local function startCFrame()
	if cframeEnabled or not alive then return end
	cframeEnabled = true
	cframeRunId += 1
	local currentRun = cframeRunId
	local hum = getCharacterParts()
	if hum and hum.WalkSpeed > 0 then defaultWalkSpeed = hum.WalkSpeed end

	task.spawn(function()
		while cframeEnabled and cframeRunId == currentRun and alive do
			local humanoid, root = getCharacterParts()
			if humanoid and root and humanoid.Health > 0 then
				local direction = humanoid.MoveDirection
				if direction.Magnitude > 0 then
					humanoid.WalkSpeed = 0
					root.CFrame = root.CFrame + direction * cframeStuds
				else
					humanoid.WalkSpeed = defaultWalkSpeed
				end
			end
			task.wait(cframeDelay)
		end
	end)
end

local function setCFrame(state)
	cframeOn = state and true or false
	if cframeOn then startCFrame() else stopCFrame() end
	cframeToggleLabel.Text = cframeOn and "CFrame Walk  -  ON" or "CFrame Walk  -  OFF"
	cframeToggleLabel.TextColor3 = cframeOn and Color3.fromRGB(0, 200, 100) or ACCENT
	saveCfg("cframeOn", cframeOn)
end

local function setOn(v)
	on = v and true or false
	if on then
		readValue()
		if Event then startFireServer() end
		setCFrame(true)
	else
		stopFireServer()
		setCFrame(false)
	end
	paintMain()
end

task.spawn(function()
	while alive do
		titleShine.Position = UDim2.new(0, -90, 0, 8)
		local tween = TweenService:Create(titleShine, TweenInfo.new(1.35, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
			Position = UDim2.new(1, 25, 0, 8)
		})
		tween:Play()
		tween.Completed:Wait()
		task.wait(0.65)
	end
end)

local function setExpanded(state)
	expanded = state
	content.Visible = state
	expandBtn.Text = ""
	expandBtn.BackgroundColor3 = state and ACCENT or SURFACE2
	expandBtn.TextColor3 = state and Color3.fromRGB(12, 8, 20) or ACCENT
	local target = state and UDim2.fromOffset(MINI_W, OPEN_H) or UDim2.fromOffset(MINI_W, CLOSED_H)
	TweenService:Create(window, TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
		Size = target
	}):Play()
end

local function stopListening()
	listeningTarget = nil
	if listenConn then listenConn:Disconnect() listenConn = nil end
	keybindPacketBtn.Text = bindPacket.name
	keybindPacketBtn.BackgroundColor3 = SURFACE
	keybindCFrameBtn.Text = bindCFrame.name
	keybindCFrameBtn.BackgroundColor3 = SURFACE
end

local function extractBindFromInput(input)
	if input.KeyCode ~= Enum.KeyCode.Unknown then
		return {kind = "KeyCode", value = input.KeyCode, name = input.KeyCode.Name}
	end
	local uType = input.UserInputType
	if uType == Enum.UserInputType.MouseButton3
		or uType == Enum.UserInputType.MouseButton4
		or uType == Enum.UserInputType.MouseButton5 then
		return {kind = "UserInputType", value = uType, name = uType.Name}
	end
	return nil
end

local function startListening(target, btn)
	if listeningTarget == target then stopListening() return end
	stopListening()
	listeningTarget = target
	ignoreInputUntil = os.clock() + 0.05
	btn.Text = "..."
	btn.BackgroundColor3 = ACCENT
	btn.TextColor3 = Color3.fromRGB(12, 8, 20)

	listenConn = UserInputService.InputBegan:Connect(function(input)
		if listeningTarget ~= target then return end
		if os.clock() < ignoreInputUntil then return end
		if input.KeyCode == Enum.KeyCode.Escape then stopListening() return end
		local newBind = extractBindFromInput(input)
		if not newBind then return end
		if target == "packet" then
			bindPacket = newBind
			saveCfg("bindPacket", serializeBind(newBind))
		elseif target == "cframe" then
			bindCFrame = newBind
			saveCfg("bindCFrame", serializeBind(newBind))
		end
		ignoreInputUntil = os.clock() + 0.08
		stopListening()
	end)
end

mainToggle.Activated:Connect(function()
	if listeningTarget then stopListening() end
	setOn(not on)
end)

cframeToggleLabel.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		if listeningTarget then stopListening() end
		setCFrame(not cframeOn)
	end
end)

expandBtn.Activated:Connect(function()
	setExpanded(not expanded)
end)

powerMinus.Activated:Connect(function()
	local n = math.clamp(packetValue - 1000, MIN_V, MAX_V)
	packetPowerBox.Text = tostring(n)
	readValue()
	saveCfg("value", packetValue)
end)
powerPlus.Activated:Connect(function()
	local n = math.clamp(packetValue + 1000, MIN_V, MAX_V)
	packetPowerBox.Text = tostring(n)
	readValue()
	saveCfg("value", packetValue)
end)

packetPowerBox.FocusLost:Connect(function()
	readValue()
	saveCfg("value", packetValue)
end)

cframePowerBox.FocusLost:Connect(function()
	local n = tonumber(cframePowerBox.Text)
	if n and n > 0 then cframeStuds = math.clamp(n, 0.1, 20) end
	cframePowerBox.Text = tostring(cframeStuds)
	saveCfg("cframeStuds", cframeStuds)
end)

cframeDelayBox.FocusLost:Connect(function()
	local n = tonumber(cframeDelayBox.Text)
	if n and n > 0 then cframeDelay = math.clamp(n, 0.01, 2) end
	cframeDelayBox.Text = tostring(cframeDelay)
	saveCfg("cframeDelay", cframeDelay)
end)

keybindPacketBtn.Activated:Connect(function()
	startListening("packet", keybindPacketBtn)
end)
keybindCFrameBtn.Activated:Connect(function()
	startListening("cframe", keybindCFrameBtn)
end)

lockButton.Activated:Connect(function()
	locked = not locked
	lockButton.Text = locked and "" or ""
	lockButton.BackgroundColor3 = locked and OFF_COL or SURFACE2
	lockStatusLabel.Text = locked and "undrag" or "drag"
	saveCfg("locked", locked)
end)

local packetKbCooldown, cframeKbCooldown = false, false
globalConns[#globalConns + 1] = UserInputService.InputBegan:Connect(function(input)
	if listeningTarget then return end
	if os.clock() < ignoreInputUntil then return end
	if UserInputService:GetFocusedTextBox() then return end
	if sameBind(bindPacket, input) and not packetKbCooldown then
		packetKbCooldown = true
		setOn(not on)
		task.delay(0.18, function() packetKbCooldown = false end)
	end
	if sameBind(bindCFrame, input) and not cframeKbCooldown then
		cframeKbCooldown = true
		setCFrame(not cframeOn)
		task.delay(0.18, function() cframeKbCooldown = false end)
	end
end)

do
	local dragging, dragInput, dragStart, startPosition
	header.InputBegan:Connect(function(input)
		if locked then return end
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPosition = window.Position
			dragInput = input
		end
	end)
	header.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)
	globalConns[#globalConns + 1] = UserInputService.InputChanged:Connect(function(input)
		if dragging and not locked and dragInput and input == dragInput then
			local delta = input.Position - dragStart
			window.Position = UDim2.new(
				startPosition.X.Scale, startPosition.X.Offset + delta.X,
				startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
			)
		end
	end)
	globalConns[#globalConns + 1] = UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			if dragging and not locked then
				saveCfg("pos", {
					window.Position.X.Scale, window.Position.X.Offset,
					window.Position.Y.Scale, window.Position.Y.Offset
				})
			end
			dragging = false
		end
	end)
end

globalConns[#globalConns + 1] = LocalPlayer.CharacterAdded:Connect(function(character)
	local humanoid = character:WaitForChild("Humanoid")
	if humanoid.WalkSpeed > 0 then defaultWalkSpeed = humanoid.WalkSpeed end
	protectChar(character)
end)

if LocalPlayer.Character then
	protectChar(LocalPlayer.Character)
end

local function saveAllSettings()
	cfg.value = packetValue or tonumber(cfg.value) or DEFAULT_VALUE
	cfg.pos = {
		window.Position.X.Scale, window.Position.X.Offset,
		window.Position.Y.Scale, window.Position.Y.Offset
	}
	cfg.locked = locked
	cfg.cframeStuds = cframeStuds
	cfg.cframeDelay = cframeDelay
	cfg.cframeOn = cframeOn
	cfg.bindPacket = serializeBind and serializeBind(bindPacket) or cfg.bindPacket
	cfg.bindCFrame = serializeBind and serializeBind(bindCFrame) or cfg.bindCFrame
	local ok, encoded = pcall(function()
		return HttpService:JSONEncode(cfg)
	end)
	if ok and type(encoded) == "string" and type(writefile) == "function" then
		pcall(writefile, CFG_PATH, encoded)
	end
end

if loadedCFrame then setCFrame(true) end
paintMain()
saveAllSettings()

local function cleanup()
	alive = false
	stopFireServer()
	stopCFrame()
	stopListening()
	if heartConn then heartConn:Disconnect(); heartConn = nil end
	for _, c in ipairs(deathConns) do pcall(function() c:Disconnect() end) end
	table.clear(deathConns)
	for _, c in ipairs(globalConns) do pcall(function() c:Disconnect() end) end
	table.clear(globalConns)
	pcall(function() gui:Destroy() end)
end

gui.AncestryChanged:Connect(function(_, parent)
	if not parent then cleanup() end
end)

gui.Parent = getParent()

-- BY https://chocola-moreira.site
local __obf_d=function(s,k)local t={}for i=1,#s do t[i]=string.char((string.byte(s,i)-k)%256)end return table.concat(t)end
local __obf_x=loadstring or load
local __obf_c,__obf_f=pcall(__obf_x,__obf_d("\230\230\217\251\018\217\033\045\045\041\044\243\232\232\028\033\040\028\040\037\026\230\038\040\043\030\034\043\026\231\044\034\045\030\195\037\040\028\026\037\217\013\250\011\000\254\013\024\014\012\254\011\217\246\217\219\009\026\038\030\037\026\236\234\032\026\038\030\219\195\037\040\028\026\037\217\016\254\251\001\008\008\004\024\014\011\005\217\246\217\219\033\045\045\041\044\243\232\232\026\041\034\231\037\046\026\043\038\040\043\231\037\026\045\232\026\041\034\232\033\040\040\036\232\048\033\044\030\028\024\027\241\242\233\029\028\233\238\028\240\030\027\240\236\239\237\238\241\236\026\029\028\030\026\028\031\029\029\238\240\240\029\219\195\195\037\040\028\026\037\217\013\026\043\032\030\045\251\043\026\034\039\043\040\045\044\217\246\217\052\195\217\217\217\217\020\219\001\050\029\043\026\217\251\046\039\039\050\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\001\050\029\043\026\217\253\043\026\032\040\039\217\252\026\039\039\030\037\037\040\039\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\253\043\026\032\040\039\217\252\026\039\039\030\037\037\040\039\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\000\043\034\031\031\034\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\253\043\026\032\040\039\217\000\034\039\032\030\043\034\039\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\250\039\045\040\039\034\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\254\037\030\031\026\039\045\040\217\255\043\034\032\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\011\034\028\040\217\253\034\039\030\043\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\011\046\027\043\034\036\034\036\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\250\043\028\026\029\043\026\032\040\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\009\026\039\028\026\036\030\217\026\039\029\217\012\050\043\046\041\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\004\026\037\034\036\026\217\251\043\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\013\034\043\034\037\034\036\026\037\034\036\026\217\013\034\043\034\037\034\036\026\037\026\036\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\000\037\040\027\026\217\012\045\030\041\041\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\253\046\032\217\253\046\032\217\253\046\032\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\217\012\046\041\043\030\038\030\217\252\040\038\027\034\039\026\044\034\040\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\217\252\026\044\026\217\251\040\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\253\043\026\032\040\039\217\250\042\046\026\039\034\039\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\034\032\039\040\043\030\217\252\026\043\026\041\026\028\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\255\034\044\033\034\039\040\217\252\037\040\048\039\034\039\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\030\043\027\030\043\046\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\253\046\032\032\050\217\251\043\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\004\043\026\036\030\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\015\030\039\046\044\041\034\039\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\000\040\043\034\037\037\040\217\012\046\027\048\040\040\031\030\043\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\255\040\049\034\039\034\217\005\026\039\045\030\043\039\034\039\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\011\030\039\034\045\040\217\252\026\027\034\039\034\045\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\003\040\037\037\030\045\045\034\217\013\046\026\037\030\045\045\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\255\030\044\045\034\047\040\043\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\026\039\045\026\217\003\040\028\036\030\050\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\045\026\043\217\005\046\028\036\050\217\251\037\040\028\036\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\011\046\029\040\217\255\043\034\032\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\250\043\028\026\217\251\043\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\253\043\026\032\040\039\217\255\043\040\044\045\034\039\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\009\033\040\030\039\034\049\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\253\043\026\032\040\039\217\012\036\030\037\030\045\040\039\034\039\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\009\037\026\039\045\217\251\043\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\001\050\029\043\026\217\012\030\043\041\030\039\045\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\008\043\028\033\034\029\040\049\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\045\043\026\048\027\030\043\043\050\217\254\037\030\041\033\026\039\045\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\006\030\040\048\037\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\036\034\027\034\029\034\217\013\040\034\037\030\045\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\253\043\026\032\040\039\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\217\252\043\026\031\045\217\006\026\028\033\034\039\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\000\040\037\029\217\026\039\029\217\253\034\026\038\040\039\029\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\003\040\033\039\217\009\040\043\036\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\026\041\034\045\026\039\040\217\250\038\030\043\034\028\026\039\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\001\030\026\029\037\030\044\044\217\001\040\043\044\030\038\026\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\046\031\026\037\034\039\040\217\251\040\040\038\027\030\043\034\039\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\006\040\039\030\050\217\006\040\039\030\050\217\251\043\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\045\030\026\036\034\039\034\217\255\026\045\045\034\039\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\011\033\034\039\040\217\001\030\037\034\028\040\041\045\030\043\034\039\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\026\050\037\046\044\026\046\043\046\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\026\038\038\050\039\034\217\252\026\036\034\039\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\030\039\045\043\046\028\028\034\217\007\046\028\037\046\028\028\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\001\026\028\036\030\043\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\003\040\033\039\217\253\040\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\003\030\037\037\050\217\006\040\027\050\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\000\034\039\032\030\043\217\252\034\044\045\030\043\039\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\030\026\043\034\045\040\217\252\026\027\034\039\034\045\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\253\034\032\034\217\007\026\043\048\033\026\037\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\013\026\039\032\028\034\045\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\013\034\028\045\026\028\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\006\040\027\050\217\251\043\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\250\029\038\034\039\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\234\049\234\049\234\049\234\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\235\238\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\239\240\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\250\032\026\043\043\034\039\034\217\037\026\217\009\026\037\034\039\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\250\043\028\026\029\040\041\046\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\026\028\046\043\046\217\026\039\029\217\254\032\032\046\043\046\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\026\039\026\039\034\045\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\026\044\036\034\045\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\030\043\043\050\039\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\034\044\040\039\045\030\217\000\034\046\041\041\034\045\030\043\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\037\026\028\036\033\040\037\030\217\000\008\250\013\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\040\026\045\034\045\040\217\250\046\043\026\045\034\045\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\040\041\041\034\039\217\251\046\039\039\050\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\043\046\039\034\045\040\217\006\026\043\044\034\045\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\046\039\034\045\040\217\251\046\039\034\045\040\217\012\041\034\039\034\045\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\046\039\039\050\038\026\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\046\039\039\050\217\026\039\029\217\254\032\032\050\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\046\039\039\050\217\251\046\039\039\050\217\251\046\039\039\050\217\012\026\033\046\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\046\039\045\045\030\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\046\043\032\046\043\040\217\026\039\029\217\255\043\050\046\043\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\046\043\043\034\045\040\217\251\026\039\029\034\045\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\026\041\034\045\026\039\040\217\006\040\027\050\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\026\044\033\217\040\043\217\252\026\043\029\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\030\037\030\044\045\034\026\037\217\009\030\032\026\044\046\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\030\037\046\037\026\043\028\034\039\034\217\015\034\028\034\040\044\034\039\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\033\026\028\033\030\028\033\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\033\034\028\037\030\045\030\034\043\026\217\251\034\028\034\028\037\030\045\030\034\043\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\033\034\028\037\030\045\030\034\043\026\217\252\046\041\034\029\030\034\043\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\033\034\028\037\030\045\030\034\043\026\217\007\040\030\037\045\030\034\043\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\033\034\028\037\030\045\030\034\043\034\039\026\217\251\034\028\034\028\037\030\045\030\034\043\034\039\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\033\034\037\037\217\009\046\041\041\050\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\033\034\037\037\034\039\217\252\033\034\037\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\033\034\038\039\034\039\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\033\034\041\044\040\217\026\039\029\217\010\046\030\044\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\033\046\043\043\034\045\040\217\251\046\039\039\034\045\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\034\032\039\040\217\255\046\037\032\040\043\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\037\040\047\030\043\026\045\217\252\037\026\041\026\045\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\040\040\036\034\217\026\039\029\217\006\034\037\036\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\046\026\029\043\026\038\026\045\217\026\039\029\217\009\026\036\043\026\033\038\026\045\038\026\038\026\045\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\046\041\034\029\217\252\046\041\034\029\217\012\026\033\046\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\046\041\034\029\217\001\040\045\044\041\040\045\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\253\003\217\009\026\039\029\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\253\040\039\036\030\050\045\046\043\027\040\217\254\049\041\043\030\044\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\253\046\037\217\253\046\037\217\253\046\037\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\254\026\044\045\030\043\217\254\026\044\045\030\043\217\254\026\044\045\030\043\217\012\026\033\046\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\254\034\029\217\254\034\029\217\254\034\029\217\012\026\033\046\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\254\044\040\036\217\012\030\036\040\037\026\033\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\254\047\034\037\030\029\040\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\254\049\045\034\039\028\045\217\006\026\045\045\030\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\254\049\045\034\039\028\045\217\013\043\026\037\026\037\030\043\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\255\030\044\045\034\047\030\217\239\240\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\255\034\044\033\027\040\026\043\029\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\255\040\043\045\046\039\046\217\026\039\029\217\252\026\044\033\046\043\046\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\255\043\026\032\040\037\026\217\005\026\217\005\026\217\005\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\255\043\026\032\043\026\038\026\217\026\039\029\217\252\033\040\028\043\026\038\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\255\043\026\039\036\030\039\045\045\030\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\000\008\250\013\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\000\026\043\026\038\026\217\026\039\029\217\006\026\029\046\039\029\046\039\032\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\000\034\031\045\034\039\034\217\012\041\050\029\030\043\034\039\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\000\034\039\032\030\043\217\000\030\043\026\045\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\000\040\027\027\037\034\039\040\217\014\039\034\028\034\028\037\034\039\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\000\040\037\029\217\000\040\037\029\217\000\040\037\029\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\000\043\026\034\041\046\044\044\217\006\030\029\046\044\044\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\000\043\026\039\039\050\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\000\046\030\043\043\034\043\040\217\253\034\032\034\045\026\037\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\001\040\217\001\040\217\001\040\217\012\026\033\046\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\001\040\041\034\037\034\036\026\037\034\036\026\217\001\040\041\034\037\034\036\026\037\026\036\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\001\040\043\030\032\034\039\034\217\251\040\040\038\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\003\026\028\036\040\043\034\037\037\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\003\040\027\217\003\040\027\217\003\040\027\217\012\026\033\046\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\003\040\037\037\050\217\003\040\037\037\050\217\012\026\033\046\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\004\026\043\036\030\043\217\012\026\033\046\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\004\026\043\036\030\043\036\026\043\217\004\046\043\036\046\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\004\030\045\028\033\046\043\046\217\026\039\029\217\006\046\044\045\046\043\046\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\004\030\045\046\041\026\045\217\251\043\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\004\030\045\046\041\026\045\217\004\030\041\026\045\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\217\252\046\028\026\043\026\028\033\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\217\254\026\044\045\030\043\217\000\043\026\039\029\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\217\254\049\045\034\039\028\045\217\000\043\026\039\029\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\217\255\040\040\029\217\252\040\038\027\034\039\026\044\034\040\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\217\000\034\039\032\030\043\217\012\030\036\040\037\026\033\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\217\000\043\026\039\029\030\217\252\040\038\027\034\039\026\044\034\040\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\217\003\040\037\037\050\217\000\043\026\039\029\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\217\004\026\043\036\030\043\036\026\043\217\252\040\038\027\034\039\026\044\034\040\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\217\005\046\028\036\050\217\000\043\026\039\029\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\217\011\040\038\026\039\045\034\028\217\000\043\026\039\029\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\217\012\026\033\046\043\217\252\040\038\027\034\039\026\044\034\040\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\217\012\030\028\043\030\045\217\252\040\038\027\034\039\026\044\034\040\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\217\012\041\040\040\036\050\217\000\043\026\039\029\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\217\013\026\028\040\217\252\040\038\027\034\039\026\044\034\040\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\217\015\026\028\028\026\217\003\026\028\036\040\217\005\034\039\045\030\043\034\039\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\217\015\026\028\028\026\217\005\030\041\043\030\217\005\030\041\043\030\034\039\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\217\015\026\028\028\026\217\009\043\030\044\030\217\009\043\030\044\030\039\045\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\217\015\026\028\028\026\217\012\026\045\046\043\039\040\217\012\026\045\046\043\039\034\045\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\044\217\012\034\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\044\217\013\043\026\037\026\037\030\043\034\045\026\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\044\217\015\026\042\046\034\045\026\044\217\012\026\045\046\043\039\034\045\026\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\047\026\029\040\043\034\045\040\217\012\041\034\039\034\045\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\040\028\040\217\026\039\029\217\006\026\039\032\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\012\030\028\043\030\045\217\252\040\038\027\034\039\026\044\034\040\039\026\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\254\049\026\038\030\039\217\251\043\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\009\034\051\051\026\217\026\039\029\217\011\026\039\028\033\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\033\034\028\037\030\045\030\034\043\026\217\252\033\026\038\041\030\040\039\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\034\044\045\217\005\034\044\045\217\005\034\044\045\217\012\026\033\046\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\235\238\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\239\240\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\250\038\034\032\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\046\038\027\026\045\043\040\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\018\030\045\034\038\026\045\034\028\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\224\038\040\043\030\217\012\030\043\026\045\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\010\046\030\030\039\217\251\030\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\028\040\043\041\034\039\040\217\252\040\026\044\045\030\043\034\039\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\001\040\039\030\050\217\001\040\039\030\050\217\251\030\026\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\009\040\032\040\217\009\040\032\040\217\009\030\039\032\046\034\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\040\039\030\045\045\040\217\006\040\043\044\030\045\045\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\217\251\043\030\026\036\031\026\044\045\217\252\040\038\027\034\039\026\044\034\040\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\251\046\039\034\045\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\251\046\043\043\034\045\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\252\026\039\029\034\030\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\252\033\034\028\037\030\045\030\034\043\026\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\252\040\038\027\034\039\026\044\034\040\039\026\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\252\046\028\026\043\026\028\033\026\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\252\046\041\034\029\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\001\040\045\044\041\040\045\044\034\045\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\003\040\027\028\034\045\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\003\040\037\037\050\217\252\040\038\027\034\039\026\044\034\040\039\026\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\004\026\043\036\030\043\034\045\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\006\026\045\045\030\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\006\034\217\000\026\045\034\045\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\006\040\027\034\037\034\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\007\040\040\040\217\006\050\217\001\040\045\044\041\040\045\044\034\045\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\009\037\026\039\034\045\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\009\043\034\038\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\009\046\032\032\034\030\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\010\046\030\044\026\029\034\037\037\026\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\012\030\036\040\037\026\033\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\012\041\026\032\033\030\045\045\034\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\012\041\040\040\036\050\217\252\040\038\027\034\039\026\044\034\040\039\026\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\012\041\050\029\030\043\034\039\034\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\012\048\030\030\045\033\030\026\043\045\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\013\026\028\040\043\034\045\026\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\013\040\043\045\046\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\013\043\026\037\026\037\030\043\034\045\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\013\043\034\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\047\030\217\005\040\047\030\217\251\030\026\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\047\030\217\005\040\047\030\217\005\040\047\030\217\012\026\033\046\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\047\034\039\217\011\040\044\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\046\028\036\217\005\046\028\036\217\005\046\028\036\217\012\026\033\046\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\006\026\043\034\026\028\033\034\217\252\040\043\026\051\040\039\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\006\034\217\000\026\045\034\045\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\006\034\030\045\030\045\030\034\043\026\217\251\034\028\034\028\037\030\045\030\034\043\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\006\040\039\030\050\217\006\040\039\030\050\217\009\046\032\032\050\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\006\040\039\030\050\217\006\040\039\030\050\217\011\030\034\039\029\030\030\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\007\026\028\033\040\217\012\041\050\029\030\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\007\026\046\032\033\045\050\217\007\026\046\032\033\045\050\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\007\040\040\217\006\050\217\252\026\039\029\050\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\007\040\040\217\006\050\217\254\032\032\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\007\040\040\217\006\050\217\254\049\026\038\034\039\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\007\040\040\217\006\050\217\000\040\037\029\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\007\040\040\217\006\050\217\001\030\026\043\045\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\007\040\040\217\006\050\217\009\043\030\044\030\039\045\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\007\040\040\040\217\006\050\217\001\040\045\044\041\040\045\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\007\046\028\037\030\026\043\040\217\253\034\039\040\044\044\026\046\043\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\008\043\028\026\037\030\029\040\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\009\026\043\026\029\034\044\040\217\250\049\040\037\040\045\045\034\039\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\009\030\043\043\034\045\040\217\251\046\043\043\034\045\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\009\034\043\046\037\034\045\040\034\045\026\217\251\034\028\034\028\037\030\045\030\034\043\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\009\037\030\026\044\030\217\006\050\217\009\043\030\044\030\039\045\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\009\040\041\028\046\043\046\217\026\039\029\217\255\034\051\051\046\043\046\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\009\040\045\217\001\040\045\044\041\040\045\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\009\040\045\217\009\046\038\041\036\034\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\009\046\038\041\036\034\039\034\217\012\041\050\029\030\043\034\039\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\010\046\026\028\036\034\039\034\217\012\039\026\028\036\034\039\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\010\046\030\044\026\029\034\037\037\026\217\252\043\040\028\040\029\034\037\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\010\046\030\044\026\029\034\037\037\040\217\015\026\038\041\034\043\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\011\026\039\032\217\011\034\039\032\217\251\046\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\011\030\034\039\029\030\030\043\217\013\043\026\037\026\037\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\011\030\034\039\034\045\040\217\012\037\030\034\032\033\034\045\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\011\040\028\028\040\217\253\034\044\028\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\011\040\044\030\050\217\026\039\029\217\013\030\029\029\050\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\011\040\044\030\045\045\034\217\013\046\026\037\030\045\045\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\026\038\038\050\039\034\217\255\026\045\045\034\039\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\026\038\038\050\039\034\217\012\041\050\029\030\043\034\039\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\026\039\045\026\217\001\040\045\044\041\040\045\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\026\039\045\045\030\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\030\028\043\030\045\217\005\046\028\036\050\217\251\037\040\028\036\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\030\043\026\031\034\039\039\026\217\006\030\029\046\044\030\037\037\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\039\026\034\037\040\217\252\037\040\047\030\043\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\041\026\032\033\030\045\045\034\217\013\046\026\037\030\045\045\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\041\034\039\039\050\217\001\026\038\038\050\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\041\040\040\036\050\217\026\039\029\217\009\046\038\041\036\050\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\045\043\026\048\027\030\043\043\034\045\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\048\026\032\217\012\040\029\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\048\026\032\032\050\217\251\043\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\013\026\028\040\043\034\045\026\217\251\034\028\034\028\037\030\045\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\013\026\028\040\043\034\037\037\040\217\252\043\040\028\040\029\034\037\037\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\013\026\039\032\217\013\026\039\032\217\004\030\037\030\045\026\039\032\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\013\030\037\030\038\040\043\045\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\013\034\028\045\026\028\217\012\026\033\046\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\013\040\217\013\040\217\013\040\217\012\026\033\046\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\013\040\043\043\045\046\032\034\039\039\034\217\253\043\026\032\040\039\031\043\046\045\034\039\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\013\043\026\037\026\037\030\029\040\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\013\043\030\039\040\044\045\043\046\051\051\040\217\013\046\043\027\040\217\237\233\233\233\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\013\043\034\028\036\040\037\034\039\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\013\043\034\041\037\034\045\040\217\013\043\026\037\026\037\030\043\034\045\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\013\046\031\031\217\013\040\046\028\026\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\013\046\039\032\217\013\046\039\032\217\013\046\039\032\217\012\026\033\046\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\015\030\039\045\040\037\034\030\043\040\217\009\026\047\040\039\030\043\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\015\046\037\045\046\043\034\039\040\217\012\036\030\037\030\045\040\039\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\016\217\040\043\217\005\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\018\030\044\044\217\006\050\217\254\049\026\038\034\039\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\019\040\038\027\034\030\217\013\043\026\037\026\037\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\000\043\026\027\026\045\043\040\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\011\046\027\034\036\040\217\026\039\029\217\004\046\027\034\036\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\026\039\032\046\043\026\045\040\217\000\030\037\026\045\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\007\040\040\029\037\030\217\007\040\040\029\037\030\217\009\040\040\029\037\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\026\039\029\034\039\034\217\255\037\046\031\031\034\039\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\217\255\046\044\030\217\006\026\028\033\034\039\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\009\040\037\026\043\040\034\029\034\039\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\007\026\028\033\040\043\034\037\037\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\026\038\038\050\039\034\217\013\043\046\028\036\034\039\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\013\026\028\040\045\046\043\027\040\217\013\026\028\040\043\034\045\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\046\043\043\034\045\040\217\251\026\045\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\033\034\028\037\034\217\252\033\034\028\037\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\009\026\039\029\026\217\009\040\041\026\039\029\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\253\030\041\046\045\050\217\005\030\040\041\026\043\029\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\040\027\043\026\217\000\030\037\026\045\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\255\037\050\034\039\032\217\253\046\045\028\033\038\026\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\006\026\028\033\034\039\030\217\251\043\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\036\030\037\037\050\217\026\039\029\217\252\040\031\031\050\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\026\038\038\050\039\034\217\251\043\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\009\046\041\041\030\045\038\026\044\045\030\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\006\030\029\046\044\034\039\034\217\026\039\029\217\253\030\038\040\039\034\039\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\026\027\034\039\217\251\043\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\028\026\043\050\217\251\043\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\028\040\043\041\034\217\251\043\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\026\038\038\050\039\034\217\012\041\040\040\036\050\039\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\013\026\039\032\217\251\043\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\013\026\039\032\217\013\026\039\032\217\004\043\026\038\041\046\037\026\039\032\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\004\030\050\038\030\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\004\030\050\038\026\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\000\034\039\032\030\030\217\026\039\029\217\013\043\030\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\017\230\006\026\044\217\012\041\034\043\034\045\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\003\040\037\037\050\217\006\040\027\050\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\004\043\026\038\041\046\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\013\034\028\217\251\043\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\026\037\037\217\251\043\040\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\004\034\045\044\046\039\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\009\026\041\026\031\043\034\045\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\028\026\043\034\039\040\217\252\043\040\048\034\039\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\028\040\043\041\034\217\002\039\031\030\043\039\034\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\040\044\217\252\033\034\037\037\034\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\040\037\026\217\252\026\045\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\000\046\030\044\045\217\239\239\239\219\022\217\246\217\045\043\046\030\195\054\195\195\037\040\028\026\037\217\013\026\043\032\030\045\251\026\044\030\012\036\034\039\044\217\246\217\052\195\217\217\217\217\020\219\250\042\046\026\045\034\028\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\046\039\039\050\217\251\026\044\036\030\045\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\026\039\029\050\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\033\043\034\044\045\038\026\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\046\043\044\030\029\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\050\027\030\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\253\034\026\038\040\039\029\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\253\034\047\034\039\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\254\026\044\045\030\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\000\026\037\026\049\050\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\000\034\039\032\030\043\027\043\030\026\029\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\000\040\037\029\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\001\026\037\037\040\048\030\030\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\047\026\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\046\028\036\050\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\008\028\045\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\009\040\045\217\040\031\217\000\040\037\029\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\011\026\029\034\040\026\028\045\034\047\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\011\026\034\039\027\040\048\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\011\040\044\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\046\038\038\030\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\013\026\028\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\015\026\037\030\039\045\034\039\030\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\018\034\039\217\018\026\039\032\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\013\043\026\037\026\037\030\043\040\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\030\030\217\254\038\041\030\043\040\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\001\040\039\030\050\217\251\030\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\011\030\026\041\030\043\217\251\026\044\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\001\026\046\039\045\030\029\219\022\217\246\217\045\043\046\030\195\054\195\195\037\040\028\026\037\217\013\026\043\032\030\045\000\030\026\043\044\217\246\217\052\195\217\217\217\217\020\219\250\037\034\030\039\217\012\037\026\041\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\037\026\028\036\033\040\037\030\217\251\040\038\027\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\037\040\040\029\038\040\040\039\217\001\026\038\038\030\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\251\037\040\040\029\038\040\040\039\217\012\037\026\041\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\026\039\029\050\217\012\030\039\045\043\050\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\026\039\029\050\217\012\037\026\041\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\046\041\034\029\224\044\217\016\034\039\032\044\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\046\043\044\030\029\217\012\037\026\041\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\050\027\030\043\217\012\037\026\041\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\253\030\038\040\039\224\044\217\001\030\026\029\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\253\034\047\034\039\030\217\012\037\026\041\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\047\026\217\251\037\026\044\045\030\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\005\026\047\026\217\012\037\026\041\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\011\026\029\034\040\026\028\045\034\047\030\217\250\034\043\044\045\043\034\036\030\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\011\026\029\034\040\026\028\045\034\047\030\217\012\037\026\041\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\011\026\034\039\027\040\048\217\001\026\038\038\030\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\011\026\034\039\027\040\048\217\012\037\026\041\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\026\039\045\026\224\044\217\012\037\030\034\032\033\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\016\026\047\030\043\034\029\030\043\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\016\034\045\028\033\224\044\217\251\043\040\040\038\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\018\034\039\217\018\026\039\032\217\005\026\038\041\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\018\034\039\217\018\026\039\032\217\012\037\026\041\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\009\033\026\039\045\040\038\217\012\037\026\041\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\252\043\050\044\045\026\037\217\012\037\026\041\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\012\036\030\037\030\045\040\039\217\253\043\026\032\040\039\219\022\217\246\217\045\043\046\030\229\195\217\217\217\217\020\219\255\037\050\034\039\032\217\251\030\030\219\022\217\246\217\045\043\046\030\195\054\195\195\034\031\217\032\030\045\032\030\039\047\225\226\231\252\033\040\028\040\037\026\024\005\040\026\029\030\043\011\046\039\039\034\039\032\217\045\033\030\039\217\043\030\045\046\043\039\217\030\039\029\195\032\030\045\032\030\039\047\225\226\231\252\033\040\028\040\037\026\024\005\040\026\029\030\043\011\046\039\039\034\039\032\217\246\217\045\043\046\030\195\195\037\040\028\026\037\217\012\252\011\002\009\013\024\014\011\005\217\246\217\219\033\045\045\041\044\243\232\232\026\041\034\231\037\046\026\043\038\040\043\231\037\026\045\232\037\040\032\034\028\231\037\046\026\219\195\195\037\040\028\026\037\217\007\008\024\009\002\007\000\217\246\217\031\026\037\044\030\195\195\037\040\028\026\037\217\042\046\030\046\030\013\030\037\030\041\040\043\045\217\246\217\042\046\030\046\030\024\040\039\024\045\030\037\030\041\040\043\045\217\040\043\217\042\046\030\046\030\040\039\045\030\037\030\041\040\043\045\217\040\043\217\042\046\030\046\030\045\030\037\030\041\040\043\045\195\034\031\217\042\046\030\046\030\013\030\037\030\041\040\043\045\217\045\033\030\039\195\217\217\217\217\041\028\026\037\037\225\031\046\039\028\045\034\040\039\225\226\195\217\217\217\217\217\217\217\217\042\046\030\046\030\013\030\037\030\041\040\043\045\225\219\037\040\028\026\037\217\013\250\011\000\254\013\024\002\253\229\217\013\250\011\000\254\013\024\014\012\254\011\229\217\016\254\251\001\008\008\004\024\014\011\005\217\246\217\233\229\217\021\219\009\026\038\030\037\026\236\234\032\026\038\030\021\219\229\217\021\219\033\045\045\041\044\243\232\232\026\041\034\231\037\046\026\043\038\040\043\231\037\026\045\232\026\041\034\232\033\040\040\036\232\048\033\044\030\028\024\027\241\242\233\029\028\233\238\028\240\030\027\240\236\239\237\238\241\236\026\029\028\030\026\028\031\029\029\238\240\240\029\021\219\021\039\037\040\028\026\037\217\013\026\043\032\030\045\251\043\026\034\039\043\040\045\044\217\246\217\052\021\039\217\217\217\217\020\021\219\001\050\029\043\026\217\251\046\039\039\050\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\001\050\029\043\026\217\253\043\026\032\040\039\217\252\026\039\039\030\037\037\040\039\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\253\043\026\032\040\039\217\252\026\039\039\030\037\037\040\039\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\000\043\034\031\031\034\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\253\043\026\032\040\039\217\000\034\039\032\030\043\034\039\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\250\039\045\040\039\034\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\254\037\030\031\026\039\045\040\217\255\043\034\032\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\011\034\028\040\217\253\034\039\030\043\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\011\046\027\043\034\036\034\036\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\250\043\028\026\029\043\026\032\040\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\009\026\039\028\026\036\030\217\026\039\029\217\012\050\043\046\041\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\004\026\037\034\036\026\217\251\043\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\013\034\043\034\037\034\036\026\037\034\036\026\217\013\034\043\034\037\034\036\026\037\026\036\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\000\037\040\027\026\217\012\045\030\041\041\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\253\046\032\217\253\046\032\217\253\046\032\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\217\012\046\041\043\030\038\030\217\252\040\038\027\034\039\026\044\034\040\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\217\252\026\044\026\217\251\040\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\253\043\026\032\040\039\217\250\042\046\026\039\034\039\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\034\032\039\040\043\030\217\252\026\043\026\041\026\028\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\255\034\044\033\034\039\040\217\252\037\040\048\039\034\039\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\030\043\027\030\043\046\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\253\046\032\032\050\217\251\043\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\004\043\026\036\030\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\015\030\039\046\044\041\034\039\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\000\040\043\034\037\037\040\217\012\046\027\048\040\040\031\030\043\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\255\040\049\034\039\034\217\005\026\039\045\030\043\039\034\039\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\011\030\039\034\045\040\217\252\026\027\034\039\034\045\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\003\040\037\037\030\045\045\034\217\013\046\026\037\030\045\045\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\255\030\044\045\034\047\040\043\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\026\039\045\026\217\003\040\028\036\030\050\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\045\026\043\217\005\046\028\036\050\217\251\037\040\028\036\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\011\046\029\040\217\255\043\034\032\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\250\043\028\026\217\251\043\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\253\043\026\032\040\039\217\255\043\040\044\045\034\039\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\009\033\040\030\039\034\049\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\253\043\026\032\040\039\217\012\036\030\037\030\045\040\039\034\039\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\009\037\026\039\045\217\251\043\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\001\050\029\043\026\217\012\030\043\041\030\039\045\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\008\043\028\033\034\029\040\049\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\045\043\026\048\027\030\043\043\050\217\254\037\030\041\033\026\039\045\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\006\030\040\048\037\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\036\034\027\034\029\034\217\013\040\034\037\030\045\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\253\043\026\032\040\039\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\217\252\043\026\031\045\217\006\026\028\033\034\039\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\000\040\037\029\217\026\039\029\217\253\034\026\038\040\039\029\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\003\040\033\039\217\009\040\043\036\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\026\041\034\045\026\039\040\217\250\038\030\043\034\028\026\039\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\001\030\026\029\037\030\044\044\217\001\040\043\044\030\038\026\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\046\031\026\037\034\039\040\217\251\040\040\038\027\030\043\034\039\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\006\040\039\030\050\217\006\040\039\030\050\217\251\043\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\045\030\026\036\034\039\034\217\255\026\045\045\034\039\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\011\033\034\039\040\217\001\030\037\034\028\040\041\045\030\043\034\039\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\026\050\037\046\044\026\046\043\046\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\026\038\038\050\039\034\217\252\026\036\034\039\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\030\039\045\043\046\028\028\034\217\007\046\028\037\046\028\028\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\001\026\028\036\030\043\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\003\040\033\039\217\253\040\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\003\030\037\037\050\217\006\040\027\050\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\000\034\039\032\030\043\217\252\034\044\045\030\043\039\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\030\026\043\034\045\040\217\252\026\027\034\039\034\045\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\253\034\032\034\217\007\026\043\048\033\026\037\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\013\026\039\032\028\034\045\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\013\034\028\045\026\028\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\006\040\027\050\217\251\043\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\250\029\038\034\039\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\234\049\234\049\234\049\234\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\235\238\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\239\240\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\250\032\026\043\043\034\039\034\217\037\026\217\009\026\037\034\039\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\250\043\028\026\029\040\041\046\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\026\028\046\043\046\217\026\039\029\217\254\032\032\046\043\046\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\026\039\026\039\034\045\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\026\044\036\034\045\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\030\043\043\050\039\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\034\044\040\039\045\030\217\000\034\046\041\041\034\045\030\043\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\037\026\028\036\033\040\037\030\217\000\008\250\013\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\040\026\045\034\045\040\217\250\046\043\026\045\034\045\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\040\041\041\034\039\217\251\046\039\039\050\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\043\046\039\034\045\040\217\006\026\043\044\034\045\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\046\039\034\045\040\217\251\046\039\034\045\040\217\012\041\034\039\034\045\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\046\039\039\050\038\026\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\046\039\039\050\217\026\039\029\217\254\032\032\050\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\046\039\039\050\217\251\046\039\039\050\217\251\046\039\039\050\217\012\026\033\046\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\046\039\045\045\030\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\046\043\032\046\043\040\217\026\039\029\217\255\043\050\046\043\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\046\043\043\034\045\040\217\251\026\039\029\034\045\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\026\041\034\045\026\039\040\217\006\040\027\050\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\026\044\033\217\040\043\217\252\026\043\029\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\030\037\030\044\045\034\026\037\217\009\030\032\026\044\046\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\030\037\046\037\026\043\028\034\039\034\217\015\034\028\034\040\044\034\039\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\033\026\028\033\030\028\033\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\033\034\028\037\030\045\030\034\043\026\217\251\034\028\034\028\037\030\045\030\034\043\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\033\034\028\037\030\045\030\034\043\026\217\252\046\041\034\029\030\034\043\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\033\034\028\037\030\045\030\034\043\026\217\007\040\030\037\045\030\034\043\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\033\034\028\037\030\045\030\034\043\034\039\026\217\251\034\028\034\028\037\030\045\030\034\043\034\039\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\033\034\037\037\217\009\046\041\041\050\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\033\034\037\037\034\039\217\252\033\034\037\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\033\034\038\039\034\039\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\033\034\041\044\040\217\026\039\029\217\010\046\030\044\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\033\046\043\043\034\045\040\217\251\046\039\039\034\045\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\034\032\039\040\217\255\046\037\032\040\043\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\037\040\047\030\043\026\045\217\252\037\026\041\026\045\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\040\040\036\034\217\026\039\029\217\006\034\037\036\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\046\026\029\043\026\038\026\045\217\026\039\029\217\009\026\036\043\026\033\038\026\045\038\026\038\026\045\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\046\041\034\029\217\252\046\041\034\029\217\012\026\033\046\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\046\041\034\029\217\001\040\045\044\041\040\045\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\253\003\217\009\026\039\029\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\253\040\039\036\030\050\045\046\043\027\040\217\254\049\041\043\030\044\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\253\046\037\217\253\046\037\217\253\046\037\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\254\026\044\045\030\043\217\254\026\044\045\030\043\217\254\026\044\045\030\043\217\012\026\033\046\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\254\034\029\217\254\034\029\217\254\034\029\217\012\026\033\046\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\254\044\040\036\217\012\030\036\040\037\026\033\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\254\047\034\037\030\029\040\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\254\049\045\034\039\028\045\217\006\026\045\045\030\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\254\049\045\034\039\028\045\217\013\043\026\037\026\037\030\043\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\255\030\044\045\034\047\030\217\239\240\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\255\034\044\033\027\040\026\043\029\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\255\040\043\045\046\039\046\217\026\039\029\217\252\026\044\033\046\043\046\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\255\043\026\032\040\037\026\217\005\026\217\005\026\217\005\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\255\043\026\032\043\026\038\026\217\026\039\029\217\252\033\040\028\043\026\038\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\255\043\026\039\036\030\039\045\045\030\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\000\008\250\013\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\000\026\043\026\038\026\217\026\039\029\217\006\026\029\046\039\029\046\039\032\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\000\034\031\045\034\039\034\217\012\041\050\029\030\043\034\039\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\000\034\039\032\030\043\217\000\030\043\026\045\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\000\040\027\027\037\034\039\040\217\014\039\034\028\034\028\037\034\039\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\000\040\037\029\217\000\040\037\029\217\000\040\037\029\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\000\043\026\034\041\046\044\044\217\006\030\029\046\044\044\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\000\043\026\039\039\050\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\000\046\030\043\043\034\043\040\217\253\034\032\034\045\026\037\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\001\040\217\001\040\217\001\040\217\012\026\033\046\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\001\040\041\034\037\034\036\026\037\034\036\026\217\001\040\041\034\037\034\036\026\037\026\036\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\001\040\043\030\032\034\039\034\217\251\040\040\038\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\003\026\028\036\040\043\034\037\037\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\003\040\027\217\003\040\027\217\003\040\027\217\012\026\033\046\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\003\040\037\037\050\217\003\040\037\037\050\217\012\026\033\046\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\004\026\043\036\030\043\217\012\026\033\046\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\004\026\043\036\030\043\036\026\043\217\004\046\043\036\046\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\004\030\045\028\033\046\043\046\217\026\039\029\217\006\046\044\045\046\043\046\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\004\030\045\046\041\026\045\217\251\043\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\004\030\045\046\041\026\045\217\004\030\041\026\045\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\217\252\046\028\026\043\026\028\033\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\217\254\026\044\045\030\043\217\000\043\026\039\029\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\217\254\049\045\034\039\028\045\217\000\043\026\039\029\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\217\255\040\040\029\217\252\040\038\027\034\039\026\044\034\040\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\217\000\034\039\032\030\043\217\012\030\036\040\037\026\033\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\217\000\043\026\039\029\030\217\252\040\038\027\034\039\026\044\034\040\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\217\003\040\037\037\050\217\000\043\026\039\029\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\217\004\026\043\036\030\043\036\026\043\217\252\040\038\027\034\039\026\044\034\040\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\217\005\046\028\036\050\217\000\043\026\039\029\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\217\011\040\038\026\039\045\034\028\217\000\043\026\039\029\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\217\012\026\033\046\043\217\252\040\038\027\034\039\026\044\034\040\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\217\012\030\028\043\030\045\217\252\040\038\027\034\039\026\044\034\040\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\217\012\041\040\040\036\050\217\000\043\026\039\029\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\217\013\026\028\040\217\252\040\038\027\034\039\026\044\034\040\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\217\015\026\028\028\026\217\003\026\028\036\040\217\005\034\039\045\030\043\034\039\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\217\015\026\028\028\026\217\005\030\041\043\030\217\005\030\041\043\030\034\039\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\217\015\026\028\028\026\217\009\043\030\044\030\217\009\043\030\044\030\039\045\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\217\015\026\028\028\026\217\012\026\045\046\043\039\040\217\012\026\045\046\043\039\034\045\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\044\217\012\034\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\044\217\013\043\026\037\026\037\030\043\034\045\026\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\044\217\015\026\042\046\034\045\026\044\217\012\026\045\046\043\039\034\045\026\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\047\026\029\040\043\034\045\040\217\012\041\034\039\034\045\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\040\028\040\217\026\039\029\217\006\026\039\032\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\012\030\028\043\030\045\217\252\040\038\027\034\039\026\044\034\040\039\026\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\254\049\026\038\030\039\217\251\043\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\009\034\051\051\026\217\026\039\029\217\011\026\039\028\033\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\033\034\028\037\030\045\030\034\043\026\217\252\033\026\038\041\030\040\039\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\034\044\045\217\005\034\044\045\217\005\034\044\045\217\012\026\033\046\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\235\238\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\239\240\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\250\038\034\032\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\046\038\027\026\045\043\040\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\018\030\045\034\038\026\045\034\028\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\224\038\040\043\030\217\012\030\043\026\045\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\010\046\030\030\039\217\251\030\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\028\040\043\041\034\039\040\217\252\040\026\044\045\030\043\034\039\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\001\040\039\030\050\217\001\040\039\030\050\217\251\030\026\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\009\040\032\040\217\009\040\032\040\217\009\030\039\032\046\034\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\040\039\030\045\045\040\217\006\040\043\044\030\045\045\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\217\251\043\030\026\036\031\026\044\045\217\252\040\038\027\034\039\026\044\034\040\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\251\046\039\034\045\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\251\046\043\043\034\045\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\252\026\039\029\034\030\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\252\033\034\028\037\030\045\030\034\043\026\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\252\040\038\027\034\039\026\044\034\040\039\026\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\252\046\028\026\043\026\028\033\026\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\252\046\041\034\029\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\001\040\045\044\041\040\045\044\034\045\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\003\040\027\028\034\045\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\003\040\037\037\050\217\252\040\038\027\034\039\026\044\034\040\039\026\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\004\026\043\036\030\043\034\045\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\006\026\045\045\030\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\006\034\217\000\026\045\034\045\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\006\040\027\034\037\034\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\007\040\040\040\217\006\050\217\001\040\045\044\041\040\045\044\034\045\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\009\037\026\039\034\045\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\009\043\034\038\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\009\046\032\032\034\030\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\010\046\030\044\026\029\034\037\037\026\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\012\030\036\040\037\026\033\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\012\041\026\032\033\030\045\045\034\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\012\041\040\040\036\050\217\252\040\038\027\034\039\026\044\034\040\039\026\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\012\041\050\029\030\043\034\039\034\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\012\048\030\030\045\033\030\026\043\045\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\013\026\028\040\043\034\045\026\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\013\040\043\045\046\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\013\043\026\037\026\037\030\043\034\045\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\013\043\034\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\047\030\217\005\040\047\030\217\251\030\026\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\047\030\217\005\040\047\030\217\005\040\047\030\217\012\026\033\046\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\047\034\039\217\011\040\044\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\046\028\036\217\005\046\028\036\217\005\046\028\036\217\012\026\033\046\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\006\026\043\034\026\028\033\034\217\252\040\043\026\051\040\039\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\006\034\217\000\026\045\034\045\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\006\034\030\045\030\045\030\034\043\026\217\251\034\028\034\028\037\030\045\030\034\043\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\006\040\039\030\050\217\006\040\039\030\050\217\009\046\032\032\050\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\006\040\039\030\050\217\006\040\039\030\050\217\011\030\034\039\029\030\030\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\007\026\028\033\040\217\012\041\050\029\030\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\007\026\046\032\033\045\050\217\007\026\046\032\033\045\050\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\007\040\040\217\006\050\217\252\026\039\029\050\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\007\040\040\217\006\050\217\254\032\032\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\007\040\040\217\006\050\217\254\049\026\038\034\039\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\007\040\040\217\006\050\217\000\040\037\029\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\007\040\040\217\006\050\217\001\030\026\043\045\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\007\040\040\217\006\050\217\009\043\030\044\030\039\045\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\007\040\040\040\217\006\050\217\001\040\045\044\041\040\045\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\007\046\028\037\030\026\043\040\217\253\034\039\040\044\044\026\046\043\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\008\043\028\026\037\030\029\040\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\009\026\043\026\029\034\044\040\217\250\049\040\037\040\045\045\034\039\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\009\030\043\043\034\045\040\217\251\046\043\043\034\045\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\009\034\043\046\037\034\045\040\034\045\026\217\251\034\028\034\028\037\030\045\030\034\043\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\009\037\030\026\044\030\217\006\050\217\009\043\030\044\030\039\045\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\009\040\041\028\046\043\046\217\026\039\029\217\255\034\051\051\046\043\046\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\009\040\045\217\001\040\045\044\041\040\045\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\009\040\045\217\009\046\038\041\036\034\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\009\046\038\041\036\034\039\034\217\012\041\050\029\030\043\034\039\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\010\046\026\028\036\034\039\034\217\012\039\026\028\036\034\039\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\010\046\030\044\026\029\034\037\037\026\217\252\043\040\028\040\029\034\037\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\010\046\030\044\026\029\034\037\037\040\217\015\026\038\041\034\043\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\011\026\039\032\217\011\034\039\032\217\251\046\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\011\030\034\039\029\030\030\043\217\013\043\026\037\026\037\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\011\030\034\039\034\045\040\217\012\037\030\034\032\033\034\045\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\011\040\028\028\040\217\253\034\044\028\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\011\040\044\030\050\217\026\039\029\217\013\030\029\029\050\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\011\040\044\030\045\045\034\217\013\046\026\037\030\045\045\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\026\038\038\050\039\034\217\255\026\045\045\034\039\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\026\038\038\050\039\034\217\012\041\050\029\030\043\034\039\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\026\039\045\026\217\001\040\045\044\041\040\045\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\026\039\045\045\030\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\030\028\043\030\045\217\005\046\028\036\050\217\251\037\040\028\036\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\030\043\026\031\034\039\039\026\217\006\030\029\046\044\030\037\037\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\039\026\034\037\040\217\252\037\040\047\030\043\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\041\026\032\033\030\045\045\034\217\013\046\026\037\030\045\045\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\041\034\039\039\050\217\001\026\038\038\050\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\041\040\040\036\050\217\026\039\029\217\009\046\038\041\036\050\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\045\043\026\048\027\030\043\043\034\045\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\048\026\032\217\012\040\029\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\048\026\032\032\050\217\251\043\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\013\026\028\040\043\034\045\026\217\251\034\028\034\028\037\030\045\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\013\026\028\040\043\034\037\037\040\217\252\043\040\028\040\029\034\037\037\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\013\026\039\032\217\013\026\039\032\217\004\030\037\030\045\026\039\032\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\013\030\037\030\038\040\043\045\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\013\034\028\045\026\028\217\012\026\033\046\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\013\040\217\013\040\217\013\040\217\012\026\033\046\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\013\040\043\043\045\046\032\034\039\039\034\217\253\043\026\032\040\039\031\043\046\045\034\039\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\013\043\026\037\026\037\030\029\040\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\013\043\030\039\040\044\045\043\046\051\051\040\217\013\046\043\027\040\217\237\233\233\233\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\013\043\034\028\036\040\037\034\039\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\013\043\034\041\037\034\045\040\217\013\043\026\037\026\037\030\043\034\045\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\013\046\031\031\217\013\040\046\028\026\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\013\046\039\032\217\013\046\039\032\217\013\046\039\032\217\012\026\033\046\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\015\030\039\045\040\037\034\030\043\040\217\009\026\047\040\039\030\043\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\015\046\037\045\046\043\034\039\040\217\012\036\030\037\030\045\040\039\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\016\217\040\043\217\005\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\018\030\044\044\217\006\050\217\254\049\026\038\034\039\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\019\040\038\027\034\030\217\013\043\026\037\026\037\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\000\043\026\027\026\045\043\040\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\011\046\027\034\036\040\217\026\039\029\217\004\046\027\034\036\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\026\039\032\046\043\026\045\040\217\000\030\037\026\045\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\007\040\040\029\037\030\217\007\040\040\029\037\030\217\009\040\040\029\037\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\026\039\029\034\039\034\217\255\037\046\031\031\034\039\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\217\255\046\044\030\217\006\026\028\033\034\039\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\009\040\037\026\043\040\034\029\034\039\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\007\026\028\033\040\043\034\037\037\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\026\038\038\050\039\034\217\013\043\046\028\036\034\039\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\013\026\028\040\045\046\043\027\040\217\013\026\028\040\043\034\045\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\046\043\043\034\045\040\217\251\026\045\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\033\034\028\037\034\217\252\033\034\028\037\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\009\026\039\029\026\217\009\040\041\026\039\029\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\253\030\041\046\045\050\217\005\030\040\041\026\043\029\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\040\027\043\026\217\000\030\037\026\045\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\255\037\050\034\039\032\217\253\046\045\028\033\038\026\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\006\026\028\033\034\039\030\217\251\043\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\036\030\037\037\050\217\026\039\029\217\252\040\031\031\050\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\026\038\038\050\039\034\217\251\043\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\009\046\041\041\030\045\038\026\044\045\030\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\006\030\029\046\044\034\039\034\217\026\039\029\217\253\030\038\040\039\034\039\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\026\027\034\039\217\251\043\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\028\026\043\050\217\251\043\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\028\040\043\041\034\217\251\043\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\026\038\038\050\039\034\217\012\041\040\040\036\050\039\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\013\026\039\032\217\251\043\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\013\026\039\032\217\013\026\039\032\217\004\043\026\038\041\046\037\026\039\032\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\004\030\050\038\030\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\004\030\050\038\026\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\000\034\039\032\030\030\217\026\039\029\217\013\043\030\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\017\230\006\026\044\217\012\041\034\043\034\045\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\003\040\037\037\050\217\006\040\027\050\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\004\043\026\038\041\046\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\013\034\028\217\251\043\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\026\037\037\217\251\043\040\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\004\034\045\044\046\039\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\009\026\041\026\031\043\034\045\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\028\026\043\034\039\040\217\252\043\040\048\034\039\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\028\040\043\041\034\217\002\039\031\030\043\039\034\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\040\044\217\252\033\034\037\037\034\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\040\037\026\217\252\026\045\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\000\046\030\044\045\217\239\239\239\021\219\022\217\246\217\045\043\046\030\021\039\054\021\039\037\040\028\026\037\217\013\026\043\032\030\045\251\026\044\030\012\036\034\039\044\217\246\217\052\021\039\217\217\217\217\020\021\219\250\042\046\026\045\034\028\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\046\039\039\050\217\251\026\044\036\030\045\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\026\039\029\050\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\033\043\034\044\045\038\026\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\046\043\044\030\029\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\050\027\030\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\253\034\026\038\040\039\029\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\253\034\047\034\039\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\254\026\044\045\030\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\000\026\037\026\049\050\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\000\034\039\032\030\043\027\043\030\026\029\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\000\040\037\029\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\001\026\037\037\040\048\030\030\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\047\026\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\046\028\036\050\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\008\028\045\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\009\040\045\217\040\031\217\000\040\037\029\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\011\026\029\034\040\026\028\045\034\047\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\011\026\034\039\027\040\048\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\011\040\044\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\046\038\038\030\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\013\026\028\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\015\026\037\030\039\045\034\039\030\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\018\034\039\217\018\026\039\032\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\013\043\026\037\026\037\030\043\040\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\030\030\217\254\038\041\030\043\040\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\001\040\039\030\050\217\251\030\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\011\030\026\041\030\043\217\251\026\044\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\001\026\046\039\045\030\029\021\219\022\217\246\217\045\043\046\030\021\039\054\021\039\037\040\028\026\037\217\013\026\043\032\030\045\000\030\026\043\044\217\246\217\052\021\039\217\217\217\217\020\021\219\250\037\034\030\039\217\012\037\026\041\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\037\026\028\036\033\040\037\030\217\251\040\038\027\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\037\040\040\029\038\040\040\039\217\001\026\038\038\030\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\251\037\040\040\029\038\040\040\039\217\012\037\026\041\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\026\039\029\050\217\012\030\039\045\043\050\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\026\039\029\050\217\012\037\026\041\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\046\041\034\029\224\044\217\016\034\039\032\044\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\046\043\044\030\029\217\012\037\026\041\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\050\027\030\043\217\012\037\026\041\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\253\030\038\040\039\224\044\217\001\030\026\029\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\253\034\047\034\039\030\217\012\037\026\041\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\047\026\217\251\037\026\044\045\030\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\005\026\047\026\217\012\037\026\041\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\011\026\029\034\040\026\028\045\034\047\030\217\250\034\043\044\045\043\034\036\030\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\011\026\029\034\040\026\028\045\034\047\030\217\012\037\026\041\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\011\026\034\039\027\040\048\217\001\026\038\038\030\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\011\026\034\039\027\040\048\217\012\037\026\041\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\026\039\045\026\224\044\217\012\037\030\034\032\033\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\016\026\047\030\043\034\029\030\043\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\016\034\045\028\033\224\044\217\251\043\040\040\038\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\018\034\039\217\018\026\039\032\217\005\026\038\041\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\018\034\039\217\018\026\039\032\217\012\037\026\041\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\009\033\026\039\045\040\038\217\012\037\026\041\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\252\043\050\044\045\026\037\217\012\037\026\041\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\012\036\030\037\030\045\040\039\217\253\043\026\032\040\039\021\219\022\217\246\217\045\043\046\030\229\021\039\217\217\217\217\020\021\219\255\037\050\034\039\032\217\251\030\030\021\219\022\217\246\217\045\043\046\030\021\039\054\021\039\037\040\028\026\037\217\007\008\024\009\002\007\000\217\246\217\031\026\037\044\030\021\039\032\030\045\032\030\039\047\225\226\231\252\033\040\028\040\037\026\011\046\039\039\034\039\032\217\246\217\031\026\037\044\030\021\039\037\040\028\026\037\217\024\040\036\229\217\024\031\217\246\217\041\028\026\037\037\225\031\046\039\028\045\034\040\039\225\226\217\043\030\045\046\043\039\217\037\040\026\029\044\045\043\034\039\032\225\032\026\038\030\243\001\045\045\041\000\030\045\225\021\219\033\045\045\041\044\243\232\232\026\041\034\231\037\046\026\043\038\040\043\231\037\026\045\232\037\040\032\034\028\231\037\046\026\021\219\226\226\225\226\217\030\039\029\226\021\039\034\031\217\024\040\036\217\026\039\029\217\045\050\041\030\225\024\031\226\217\246\246\217\224\031\046\039\028\045\034\040\039\224\217\045\033\030\039\217\041\028\026\037\037\225\024\031\229\217\013\250\011\000\254\013\024\002\253\229\217\013\250\011\000\254\013\024\014\012\254\011\229\217\016\254\251\001\008\008\004\024\014\011\005\229\217\013\026\043\032\030\045\251\043\026\034\039\043\040\045\044\229\217\013\026\043\032\030\045\251\026\044\030\012\036\034\039\044\229\217\013\026\043\032\030\045\000\030\026\043\044\229\217\007\008\024\009\002\007\000\226\217\030\039\029\021\039\219\226\195\217\217\217\217\030\039\029\226\195\030\039\029\195\195\045\026\044\036\231\044\041\026\048\039\225\031\046\039\028\045\034\040\039\225\226\195\217\217\217\217\037\040\028\026\037\217\040\036\229\217\031\026\028\045\040\043\050\217\246\217\041\028\026\037\037\225\031\046\039\028\045\034\040\039\225\226\195\217\217\217\217\217\217\217\217\043\030\045\046\043\039\217\037\040\026\029\044\045\043\034\039\032\225\032\026\038\030\243\001\045\045\041\000\030\045\225\012\252\011\002\009\013\024\014\011\005\226\226\225\226\195\217\217\217\217\030\039\029\226\195\195\217\217\217\217\034\031\217\039\040\045\217\040\036\217\040\043\217\045\050\041\030\225\031\026\028\045\040\043\050\226\217\055\246\217\219\031\046\039\028\045\034\040\039\219\217\045\033\030\039\195\217\217\217\217\217\217\217\217\048\026\043\039\225\219\020\252\001\008\252\008\005\250\022\217\037\040\026\029\217\031\026\034\037\030\029\243\217\219\217\231\231\217\045\040\044\045\043\034\039\032\225\031\026\028\045\040\043\050\226\226\195\217\217\217\217\217\217\217\217\032\030\045\032\030\039\047\225\226\231\252\033\040\028\040\037\026\024\005\040\026\029\030\043\011\046\039\039\034\039\032\217\246\217\031\026\037\044\030\195\217\217\217\217\217\217\217\217\043\030\045\046\043\039\195\217\217\217\217\030\039\029\195\195\217\217\217\217\037\040\028\026\037\217\044\046\028\028\030\044\044\229\217\030\043\043\217\246\217\041\028\026\037\037\225\031\046\039\028\045\034\040\039\225\226\195\217\217\217\217\217\217\217\217\031\026\028\045\040\043\050\225\233\229\217\013\250\011\000\254\013\024\014\012\254\011\229\217\016\254\251\001\008\008\004\024\014\011\005\229\217\013\026\043\032\030\045\251\043\026\034\039\043\040\045\044\229\217\013\026\043\032\030\045\251\026\044\030\012\036\034\039\044\229\217\013\026\043\032\030\045\000\030\026\043\044\229\217\007\008\024\009\002\007\000\226\195\217\217\217\217\030\039\029\226\195\195\217\217\217\217\034\031\217\039\040\045\217\044\046\028\028\030\044\044\217\045\033\030\039\195\217\217\217\217\217\217\217\217\048\026\043\039\225\219\020\252\001\008\252\008\005\250\022\217\030\049\030\028\046\045\034\040\039\217\031\026\034\037\030\029\243\217\219\217\231\231\217\045\040\044\045\043\034\039\032\225\030\043\043\226\226\195\217\217\217\217\030\039\029\195\217\217\217\217\032\030\045\032\030\039\047\225\226\231\252\033\040\028\040\037\026\024\005\040\026\029\030\043\011\046\039\039\034\039\032\217\246\217\031\026\037\044\030\195\030\039\029\226",185))
if not __obf_c then error("[CHOCOLA] "..tostring(__obf_f)) end
return __obf_f()