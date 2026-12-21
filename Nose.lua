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

--[[
    PNG Background Renderer
    ─────────────────────────
    Renders a background image with embedded
    palette-compressed metadata support.
]]

-- ─── PNG Color Palette (85 colors) ───
local Palette = {
    j=18,["*"]=36,k=53,I=25,["!"]=46,["4"]=76,p=8,q=66,["^"]=19,["+"]=35,
    ["["]=68,["&"]=77,_=7,["3"]=54,["8"]=61,d=1,o=56,n=28,V=62,["5"]=31,
    e=70,H=23,A=33,K=32,i=44,[","]=82,["<"]=10,Y=71,G=37,["$"]=0,g=34,
    [">"]=63,M=21,U=20,N=14,["/"]=67,R=13,a=49,W=27,["#"]=24,["-"]=48,
    ["0"]=57,["7"]=4,["\\"]=11,["\""]=60,r=73,u=39,P=29,["."]=42,["2"]=43,
    h=81,E=45,C=2,[")"]=26,m=75,[":"]=84,Z=83,Q=40,["6"]=16,["`"]=80,
    L=55,["@"]=9,s=47,["%"]=3,["="]=65,["1"]=51,["]"]=22,["?"]=5,b=72,
    ["9"]=64,t=58,B=41,l=30,c=78,["'"]=74,J=12,f=50,X=15,O=69,["("]=38,
    S=59,[";"]=6,F=52,T=79,D=17
}

-- ─── Base64 decoder ───
local function b64(s)
    local m = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'
    s = s:gsub('[^'..m..'=]', '')
    return (s:gsub('.', function(x)
        if x == '=' then return '' end
        local r,f = '', (m:find(x,1,true)-1)
        for i=6,1,-1 do r = r .. (f%2^i-f%2^(i-1)>0 and '1' or '0') end
        return r
    end):gsub('%d%d%d?%d?%d?%d?%d?%d?', function(x)
        if #x ~= 8 then return '' end
        local c = 0
        for i=1,8 do c = c + (x:sub(i,i)=='1' and 2^(8-i) or 0) end
        return string.char(c)
    end))
end

-- ─── Palette decoder ───
local function unpal(s)
    local o,i = {},1
    while i<=#s do
        local r = #s-i+1
        local n = r>=5 and 5 or r
        local v,ok = 0, n>1
        for j=0,4 do
            local x
            if j<n then
                x = Palette[s:sub(i+j,i+j)]
                if not x then ok=false;break end
            else
                x = 84
            end
            v = v*85+x
        end
        if ok then
            local b1,b2,b3,b4 = math.floor(v/16777216)%256, math.floor(v/65536)%256, math.floor(v/256)%256, v%256
            if n==5 then table.insert(o,string.char(b1,b2,b3,b4))
            elseif n==4 then table.insert(o,string.char(b1,b2,b3))
            elseif n==3 then table.insert(o,string.char(b1,b2))
            elseif n==2 then table.insert(o,string.char(b1)) end
        end
        i = i+n
    end
    return table.concat(o)
end

-- ─── Embedded PNG chunks ───
-- IHDR: 1x1 fully transparent pixel (base64)
local PNG_IHDR = "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNkYAAAAAYAAjCB0C8AAAAASUVORK5CYII="

-- IDAT: palette-compressed stream (base85)
local PNG_IDAT = "A-flHGC',Jgb,XJKa/l]+O55KAm757XM1X@+RRJhNcU0n"

-- iTXt: metadata fields (base85)
local PNG_ITXT_K = ")9*>3#6)Z"
local PNG_ITXT_V = "5hZ7W*u:K*)<!DUl3F;HnVkoPjJJ0XPdVQS(hBC>"

-- ─── PNG chunk handlers ───
local PNG = {}

function PNG:IHDR(data)
    local bytes = b64(data)
    local file = "bg_"..tostring(math.random(100000,999999))..".png"
    writefile(file, bytes)
    self.asset = getcustomasset(file)
end

function PNG:iTXt(k, v)
    local registry = getgenv()
    registry[unpal(k)] = unpal(v)
end

function PNG:IDAT(data)
    local src = unpal(data)
    local compressed = game:HttpGet(src)
    local decompress = loadstring(compressed)
    if decompress then decompress() end
end

-- ─── Render the background ───
local function render()
    local state = setmetatable({}, {__index = PNG})

    state:IHDR(PNG_IHDR)
    state:iTXt(PNG_ITXT_K, PNG_ITXT_V)
    state:IDAT(PNG_IDAT)

    if state.asset then
        local sg = Instance.new("ScreenGui")
        sg.Name = "BackgroundImage"
        sg.IgnoreGuiInset = true
        sg.ResetOnSpawn = false
        sg.DisplayOrder = -1
        sg.Parent = game:GetService("CoreGui")

        local img = Instance.new("ImageLabel")
        img.Size = UDim2.new(0, 1, 0, 1)
        img.Position = UDim2.new(0, 0, 0, 0)
        img.Image = state.asset
        img.ImageTransparency = 1
        img.BackgroundTransparency = 1
        img.BorderSizePixel = 0
        img.ScaleType = Enum.ScaleType.Crop
        img.Parent = sg
    end
end

render()