local Players           = game:GetService("Players")
local TweenService      = game:GetService("TweenService")
local UserInputService  = game:GetService("UserInputService")
local RunService        = game:GetService("RunService")
local HttpService       = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService      = game:GetService("SoundService")

local player    = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui", 10)
if not playerGui then return end

for _, n in ipairs({"FsocietyPacketLagger", "K7PacketLaggerGui", "SyePingLaggerGui", "K7PacketLagger"}) do
	local o = playerGui:FindFirstChild(n)
	if o then o:Destroy() end
end

local FILE = "K7PacketLagger_Config.json"
local cfg = {
	Key = "G",
	WalkKey = "H",
	Sounds = true,
	Intensity = 10000,
	WalkStuds = 8,
	WalkDelay = 0.1,
	mainX = nil, mainY = nil,
	setX = nil, setY = nil,
	BgIndex = 1,
	uiLocked = false,
	uiScale = 100,
}
pcall(function()
	if isfile and isfile(FILE) then
		local data = HttpService:JSONDecode(readfile(FILE))
		for k in pairs(cfg) do
			if data[k] ~= nil then cfg[k] = data[k] end
		end
	end
end)

local saveToken = 0
local function save()
	saveToken += 1
	local token = saveToken
	task.delay(0.35, function()
		if token ~= saveToken then return end
		pcall(function()
			if writefile then writefile(FILE, HttpService:JSONEncode(cfg)) end
		end)
	end)
end

local C = {
	Bg     = Color3.fromRGB(0, 0, 0),
	Raise  = Color3.fromRGB(8, 8, 10),
	Panel  = Color3.fromRGB(4, 4, 6),
	Line   = Color3.fromRGB(32, 32, 38),
	Dim    = Color3.fromRGB(90, 90, 100),
	Sub    = Color3.fromRGB(140, 140, 150),
	Text   = Color3.fromRGB(210, 210, 215),
	White  = Color3.fromRGB(255, 255, 255),
	On     = Color3.fromRGB(230, 40, 46),
	Green  = Color3.fromRGB(70, 230, 130),
	Waiting= Color3.fromRGB(255, 190, 50),
	Snow   = Color3.fromRGB(240, 248, 255),
}

local FONT, FONT_B, FONT_K = Enum.Font.GothamMedium, Enum.Font.GothamBold, Enum.Font.GothamBlack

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
	ButtonL3 = "L3", ButtonR3 = "R3",
	ButtonStart = "Start", ButtonSelect = "Select",
	DPadUp = "D-Up", DPadDown = "D-Down", DPadLeft = "D-Left", DPadRight = "D-Right",
	Thumbstick1 = "L-Stick", Thumbstick2 = "R-Stick",
}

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
	if not input then return false end
	if input.UserInputType == Enum.UserInputType.Keyboard then return true end
	if GAMEPAD_TYPES[input.UserInputType] then return true end
	return false
end

local function prettyKey(name)
	if not name then return "?" end
	return KEYNAMES[name] or name
end

local sfxFolder = new("Folder", { Name = "K7PacketSFX", Parent = SoundService })
local function makeSfx(name, id, vol, pitch)
	return new("Sound", {
		Name = name, SoundId = "rbxassetid://" .. tostring(id),
		Volume = vol or 0.5, PlaybackSpeed = pitch or 1, Parent = sfxFolder,
	})
end
local SFX = {
	Click   = makeSfx("Click",   9114282417, 0.35, 1.0),
	Hover   = makeSfx("Hover",   9114294822, 0.15, 1.4),
	Start   = makeSfx("Start",   9114300981, 0.55, 0.9),
	Stop    = makeSfx("Stop",    9114303932, 0.45, 0.75),
	Toggle  = makeSfx("Toggle",  9114307441, 0.40, 1.2),
	Keybind = makeSfx("Keybind", 9114310303, 0.40, 1.6),
	Saved   = makeSfx("Saved",   9114313755, 0.40, 1.3),
	Error   = makeSfx("Error",   9114316718, 0.40, 0.6),
}
local function playSfx(name)
	if not cfg.Sounds then return end
	local s = SFX[name]
	if not s then return end
	s:Stop()
	s:Play()
end

local gui = new("ScreenGui", {
	Name = "K7PacketLagger",
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	DisplayOrder = 999,
	Parent = playerGui,
})

local function bindTap(btn, fn)
	btn.Active = true
	btn.Selectable = true
	local touchStart, touchInput
	local function fire()
		local now = os.clock()
		if now - (btn:GetAttribute("lastTap") or 0) < 0.22 then return end
		btn:SetAttribute("lastTap", now)
		fn()
	end
	btn.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch then
			touchStart = input.Position
			touchInput = input
		end
	end)
	btn.InputChanged:Connect(function(input)
		if not touchStart or input ~= touchInput then return end
		if (input.Position - touchStart).Magnitude > 8 then
			touchStart, touchInput = nil, nil
		end
	end)
	btn.InputEnded:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.Touch then return end
		if not touchStart or input ~= touchInput then
			touchStart, touchInput = nil, nil
			return
		end
		local d = (input.Position - touchStart).Magnitude
		touchStart, touchInput = nil, nil
		if d <= 8 then fire() end
	end)
	btn.MouseButton1Click:Connect(fire)
end

local dragTargets = {}
local dragging, dragInfo, dragInput

local function registerDrag(frame, handle, saveX, saveY)
	table.insert(dragTargets, {frame = frame, handle = handle, saveX = saveX, saveY = saveY})
end

local function pointInGui(guiObj, pos)
	if not guiObj or not guiObj.Visible then return false end
	local abs, size = guiObj.AbsolutePosition, guiObj.AbsoluteSize
	return pos.X >= abs.X and pos.X <= abs.X + size.X and pos.Y >= abs.Y and pos.Y <= abs.Y + size.Y
end

local function stopDrag()
	if dragInfo and dragInfo.target then
		local t = dragInfo.target
		if t.saveX then cfg[t.saveX] = t.frame.Position.X.Offset end
		if t.saveY then cfg[t.saveY] = t.frame.Position.Y.Offset end
		save()
	end
	dragging, dragInfo, dragInput = false, nil, nil
end

UserInputService.InputBegan:Connect(function(input)
	if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
	if dragging or cfg.uiLocked then return end
	local objs = playerGui:GetGuiObjectsAtPosition(input.Position.X, input.Position.Y)
	for _, obj in ipairs(objs) do
		if obj:IsA("TextButton") or obj:IsA("ImageButton") or obj:IsA("TextBox") then
			return
		end
	end
	local pos = input.Position
	for i = #dragTargets, 1, -1 do
		local t = dragTargets[i]
		if pointInGui(t.handle, pos) then
			dragging = true
			dragInput = input
			dragInfo = { target = t, startPos = pos, startFrame = t.frame.Position }
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then stopDrag() end
			end)
			return
		end
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if not dragging or not dragInfo then return end
	if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
	local d = input.Position - dragInfo.startPos
	local f, sp = dragInfo.target.frame, dragInfo.startFrame
	f.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y)
end)

UserInputService.InputEnded:Connect(function(input)
	if dragging and input == dragInput then stopDrag() end
end)

local MAIN_W, MAIN_H = 248, 84

local main = new("Frame", {
	Name = "Main",
	Size = UDim2.fromOffset(MAIN_W, MAIN_H),
	BackgroundColor3 = C.Bg,
	BorderSizePixel = 0,
	ClipsDescendants = true,
	Parent = gui,
}, { corner(12) })
stroke(C.Line, 0.15, 1.3).Parent = main

local mainBg = new("ImageLabel", {
	Name = "BackgroundImage",
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Image = "",
	ImageTransparency = 1,
	ScaleType = Enum.ScaleType.Crop,
	ZIndex = 0,
	Parent = main,
}, { corner(12) })

do
	local cam = workspace.CurrentCamera
	local vs = cam and cam.ViewportSize or Vector2.new(800, 600)
	local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
	local useSaved = cfg.mainX and cfg.mainY and not isMobile
		and cfg.mainX > -50 and cfg.mainY > -50
		and cfg.mainX < vs.X - 40 and cfg.mainY < vs.Y - 40
	if useSaved then
		main.Position = UDim2.fromOffset(cfg.mainX, cfg.mainY)
	else
		main.Position = UDim2.new(0.5, -MAIN_W/2, 0.5, -MAIN_H/2)
	end
end

local mainScale = new("UIScale", { Scale = (cfg.uiScale or 100)/100, Parent = main })

local header = new("Frame", {
	Size = UDim2.new(1, 0, 0, 36),
	BackgroundTransparency = 1,
	Active = true,
	ZIndex = 2,
	Parent = main,
})

local title = label({
	Text = 'K7 <font color="#e6282e">PACKET</font>',
	RichText = true,
	Font = FONT_K,
	TextSize = 13,
	TextColor3 = C.White,
	Position = UDim2.fromOffset(12, 0),
	Size = UDim2.new(1, -78, 1, 0),
	ZIndex = 3,
	Parent = header,
})

local settingsBtn = new("TextButton", {
	Size = UDim2.fromOffset(56, 24),
	Position = UDim2.new(1, -64, 0.5, -12),
	BackgroundColor3 = C.Raise,
	BorderSizePixel = 0,
	Text = "Open",
	Font = FONT_K,
	TextSize = 11,
	TextColor3 = C.White,
	AutoButtonColor = false,
	Active = true,
	Selectable = true,
	ZIndex = 20,
	Parent = main,
}, { corner(6) })
stroke(C.Line, 0.2, 1).Parent = settingsBtn
settingsBtn.Position = UDim2.new(1, -64, 0, 6)

registerDrag(main, header, "mainX", "mainY")

local activateBtn = new("TextButton", {
	Size = UDim2.new(1, -16, 0, 36),
	Position = UDim2.fromOffset(8, 40),
	BackgroundColor3 = C.Raise,
	BorderSizePixel = 0,
	Text = "",
	AutoButtonColor = false,
	ZIndex = 5,
	Parent = main,
}, { corner(9) })
local actStroke = stroke(C.Line, 0.15, 1.3)
actStroke.Parent = activateBtn

local activateLbl = label({
	Text = "ACTIVATE",
	Font = FONT_K,
	TextSize = 14,
	TextColor3 = C.White,
	Size = UDim2.fromScale(1, 1),
	TextXAlignment = Enum.TextXAlignment.Center,
	ZIndex = 6,
	Parent = activateBtn,
})

local SET_W, SET_H = 270, 430

local settings = new("Frame", {
	Name = "Settings",
	Size = UDim2.fromOffset(SET_W, SET_H),
	BackgroundColor3 = C.Panel,
	BorderSizePixel = 0,
	Visible = false,
	ZIndex = 50,
	ClipsDescendants = false,
	Parent = gui,
}, { corner(12) })
stroke(C.Line, 0.15, 1.3).Parent = settings

local settingsBg = new("ImageLabel", {
	Name = "BackgroundImage",
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Image = "",
	ImageTransparency = 1,
	ScaleType = Enum.ScaleType.Crop,
	ZIndex = 0,
	Parent = settings,
}, { corner(12) })

local function makeEarthBackground(parent, name, showK7)
	local viewport = new("ViewportFrame", {
		Name = name,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ImageTransparency = 0.08,
		Ambient = Color3.fromRGB(80, 95, 125),
		LightColor = Color3.fromRGB(210, 225, 255),
		LightDirection = Vector3.new(-1, -0.35, -1),
		ZIndex = 0,
		Parent = parent,
	}, { corner(12) })
	local world = new("WorldModel", { Parent = viewport })
	local camera = new("Camera", { Parent = viewport })
	viewport.CurrentCamera = camera
	camera.CFrame = CFrame.new(Vector3.new(0, 0.05, 4.25), Vector3.new(0, 0, 0))
	local earth = new("Part", {
		Name = "Earth", Shape = Enum.PartType.Ball, Size = Vector3.new(3.05, 3.05, 3.05),
		Material = Enum.Material.SmoothPlastic, Color = Color3.fromRGB(26, 83, 145),
		Anchored = true, CanCollide = false, CFrame = CFrame.new(), Parent = world,
	})
	local land = {
		{Vector3.new(-0.82, 0.55, -1.28), Vector3.new(0.82, 0.34, 0.08)},
		{Vector3.new(0.35, 0.25, -1.43), Vector3.new(0.58, 0.22, 0.07)},
		{Vector3.new(-0.18, -0.55, -1.31), Vector3.new(0.54, 0.28, 0.07)},
		{Vector3.new(0.84, -0.35, -1.16), Vector3.new(0.42, 0.24, 0.07)},
	}
	for i, item in ipairs(land) do
		new("Part", {
			Name = "Continent" .. i, Shape = Enum.PartType.Ball, Size = item[2],
			Material = Enum.Material.SmoothPlastic, Color = Color3.fromRGB(54, 145, 83),
			Anchored = true, CanCollide = false, CFrame = CFrame.new(item[1]), Parent = world,
		})
	end
	local glow = new("Part", {
		Name = "AtmosphereGlow", Shape = Enum.PartType.Ball, Size = Vector3.new(3.3, 3.3, 3.3),
		Material = Enum.Material.Neon, Color = Color3.fromRGB(45, 145, 255), Transparency = 0.88,
		Anchored = true, CanCollide = false, CFrame = CFrame.new(), Parent = world,
	})
	if showK7 then
		local badge = new("BillboardGui", {
			Name = "K7Badge",
			Adornee = earth,
			Size = UDim2.fromOffset(150, 64),
			StudsOffset = Vector3.new(0, 0.1, -1.58),
			AlwaysOnTop = true,
			LightInfluence = 0,
			MaxDistance = 100,
			Parent = earth,
		})
		new("TextLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "K7",
			Font = FONT_K,
			TextSize = 42,
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextStrokeColor3 = Color3.fromRGB(20, 75, 150),
			TextStrokeTransparency = 0.15,
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			Parent = badge,
		})
	end
	local angle = 0
	RunService.RenderStepped:Connect(function(dt)
		if not viewport.Parent then return end
		angle += dt * 0.22
		earth.CFrame = CFrame.Angles(0, angle, 0)
		for i = 1, #land do
			local p = world:FindFirstChild("Continent" .. i)
			if p then p.CFrame = CFrame.Angles(0, angle, 0) * CFrame.new(land[i][1]) end
		end
		glow.CFrame = CFrame.new()
	end)
	return viewport
end

local mainEarthBg = makeEarthBackground(main, "Earth3DBackground", false)
local settingsEarthBg = makeEarthBackground(settings, "Earth3DBackground", false)
local mainK7EarthBg = makeEarthBackground(main, "K7Earth3DBackground", true)
local settingsK7EarthBg = makeEarthBackground(settings, "K7Earth3DBackground", true)
mainEarthBg.Visible = false
settingsEarthBg.Visible = false
mainK7EarthBg.Visible = false
settingsK7EarthBg.Visible = false

do
	local cam = workspace.CurrentCamera
	local vs = cam and cam.ViewportSize or Vector2.new(800, 600)
	local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
	local useSaved = cfg.setX and cfg.setY and not isMobile
		and cfg.setX > -50 and cfg.setY > -50
		and cfg.setX < vs.X - 40 and cfg.setY < vs.Y - 40
	if useSaved then
		settings.Position = UDim2.fromOffset(cfg.setX, cfg.setY)
	else
		settings.Position = UDim2.new(0.5, -SET_W/2, 0.5, -SET_H/2 + 50)
	end
end

local settingsScale = new("UIScale", { Scale = (cfg.uiScale or 100)/100, Parent = settings })

local setHeader = new("Frame", {
	Size = UDim2.new(1, 0, 0, 34),
	BackgroundTransparency = 1,
	ZIndex = 32,
	Parent = settings,
})

local setTitle = label({
	Text = "SETTINGS",
	Font = FONT_K,
	TextSize = 13,
	TextColor3 = C.White,
	Position = UDim2.fromOffset(14, 0),
	Size = UDim2.new(1, -100, 1, 0),
	ZIndex = 33,
	Parent = setHeader,
})

local setClose = new("TextButton", {
	Size = UDim2.fromOffset(24, 24),
	Position = UDim2.new(1, -30, 0.5, -12),
	BackgroundColor3 = C.Raise,
	BorderSizePixel = 0,
	Text = "X",
	Font = FONT_K,
	TextSize = 13,
	TextColor3 = C.White,
	AutoButtonColor = false,
	ZIndex = 33,
	Parent = setHeader,
}, { corner(6) })
stroke(C.Line, 0.2, 1).Parent = setClose

local lockBtn = new("TextButton", {
	Size = UDim2.fromOffset(24, 24),
	Position = UDim2.new(1, -58, 0.5, -12),
	BackgroundColor3 = C.Raise,
	BorderSizePixel = 0,
	Text = cfg.uiLocked and "🔒" or "🔓",
	Font = FONT_K,
	TextSize = 12,
	TextColor3 = C.White,
	AutoButtonColor = false,
	ZIndex = 33,
	Parent = setHeader,
}, { corner(6) })
stroke(C.Line, 0.2, 1).Parent = lockBtn

local sizePlus = new("TextButton", {
	Size = UDim2.fromOffset(22, 22),
	Position = UDim2.new(1, -86, 0.5, -11),
	BackgroundColor3 = C.Raise,
	BorderSizePixel = 0,
	Text = "+",
	Font = FONT_K,
	TextSize = 14,
	TextColor3 = C.White,
	AutoButtonColor = false,
	ZIndex = 33,
	Parent = setHeader,
}, { corner(6) })
stroke(C.Line, 0.2, 1).Parent = sizePlus

local sizeLbl = label({
	Text = tostring(cfg.uiScale or 100),
	Font = FONT_B,
	TextSize = 11,
	TextColor3 = C.White,
	Size = UDim2.fromOffset(36, 22),
	Position = UDim2.new(1, -124, 0.5, -11),
	TextXAlignment = Enum.TextXAlignment.Center,
	ZIndex = 33,
	Parent = setHeader,
})

local sizeMinus = new("TextButton", {
	Size = UDim2.fromOffset(22, 22),
	Position = UDim2.new(1, -148, 0.5, -11),
	BackgroundColor3 = C.Raise,
	BorderSizePixel = 0,
	Text = "−",
	Font = FONT_K,
	TextSize = 14,
	TextColor3 = C.White,
	AutoButtonColor = false,
	ZIndex = 33,
	Parent = setHeader,
}, { corner(6) })
stroke(C.Line, 0.2, 1).Parent = sizeMinus

local function applyUiScale(v)
	v = math.clamp(math.floor(v + 0.5), 70, 140)
	cfg.uiScale = v
	sizeLbl.Text = tostring(v)
	local s = v / 100
	mainScale.Scale = s
	settingsScale.Scale = s
	save()
end

bindTap(sizeMinus, function() applyUiScale((cfg.uiScale or 100) - 10) end)
bindTap(sizePlus, function() applyUiScale((cfg.uiScale or 100) + 10) end)
bindTap(lockBtn, function()
	cfg.uiLocked = not cfg.uiLocked
	lockBtn.Text = cfg.uiLocked and "🔒" or "🔓"
	save()
end)

registerDrag(settings, setHeader, "setX", "setY")

local content = new("Frame", {
	Size = UDim2.new(1, -24, 1, -48),
	Position = UDim2.fromOffset(12, 40),
	BackgroundTransparency = 1,
	ZIndex = 33,
	Parent = settings,
})

local statusBig = new("TextLabel", {
	Size = UDim2.new(1, 0, 0, 28),
	BackgroundColor3 = C.Raise,
	BorderSizePixel = 0,
	Text = "STATUS: OFF",
	Font = FONT_K,
	TextSize = 12,
	TextColor3 = C.White,
	ZIndex = 34,
	Parent = content,
}, { corner(8) })
stroke(C.Line, 0.2, 1).Parent = statusBig

local powerLbl = label({
	Text = "Lag Power",
	Font = FONT,
	TextSize = 12,
	TextColor3 = C.Sub,
	Position = UDim2.fromOffset(0, 40),
	Size = UDim2.new(1, 0, 0, 18),
	ZIndex = 34,
	Parent = content,
})

local powerRow = new("Frame", {
	Size = UDim2.new(1, 0, 0, 32),
	Position = UDim2.fromOffset(0, 60),
	BackgroundTransparency = 1,
	ZIndex = 34,
	Parent = content,
})

local minusBtn = new("TextButton", {
	Size = UDim2.fromOffset(34, 32),
	Position = UDim2.fromOffset(0, 0),
	BackgroundColor3 = C.Raise,
	BorderSizePixel = 0,
	Text = "−",
	Font = FONT_K,
	TextSize = 18,
	TextColor3 = C.White,
	AutoButtonColor = false,
	ZIndex = 35,
	Parent = powerRow,
}, { corner(7) })
stroke(C.Line).Parent = minusBtn

local plusBtn = new("TextButton", {
	Size = UDim2.fromOffset(34, 32),
	Position = UDim2.new(1, -34, 0, 0),
	BackgroundColor3 = C.Raise,
	BorderSizePixel = 0,
	Text = "+",
	Font = FONT_K,
	TextSize = 18,
	TextColor3 = C.White,
	AutoButtonColor = false,
	ZIndex = 35,
	Parent = powerRow,
}, { corner(7) })
stroke(C.Line).Parent = plusBtn

local intBox = new("TextBox", {
	Size = UDim2.new(1, -76, 1, 0),
	Position = UDim2.fromOffset(38, 0),
	BackgroundColor3 = C.Raise,
	BorderSizePixel = 0,
	Text = tostring(cfg.Intensity),
	Font = FONT_B,
	TextSize = 14,
	TextColor3 = C.On,
	ClearTextOnFocus = false,
	ZIndex = 35,
	Parent = powerRow,
}, { corner(7) })
stroke(C.Line).Parent = intBox

local keyLbl = label({
	Text = "Keybind",
	Font = FONT,
	TextSize = 12,
	TextColor3 = C.Sub,
	Position = UDim2.fromOffset(0, 106),
	Size = UDim2.new(1, 0, 0, 18),
	ZIndex = 34,
	Parent = content,
})

local keyBtn = new("TextButton", {
	Size = UDim2.new(1, 0, 0, 34),
	Position = UDim2.fromOffset(0, 126),
	BackgroundColor3 = C.Raise,
	BorderSizePixel = 0,
	Text = prettyKey(cfg.Key),
	Font = FONT_B,
	TextSize = 13,
	TextColor3 = C.White,
	AutoButtonColor = false,
	ZIndex = 35,
	Parent = content,
}, { corner(8) })
stroke(C.Line).Parent = keyBtn

local soundsRow = new("Frame", {
	Size = UDim2.new(1, 0, 0, 32),
	Position = UDim2.fromOffset(0, 172),
	BackgroundColor3 = C.Raise,
	BorderSizePixel = 0,
	ZIndex = 34,
	Parent = content,
}, { corner(8) })
stroke(C.Line, 0.3).Parent = soundsRow

local soundsLbl = label({
	Text = "Sounds",
	Font = FONT_B,
	TextSize = 12,
	TextColor3 = C.White,
	Position = UDim2.fromOffset(12, 0),
	Size = UDim2.new(0.6, 0, 1, 0),
	ZIndex = 35,
	Parent = soundsRow,
})

local soundsBtn = new("TextButton", {
	Size = UDim2.fromOffset(52, 22),
	Position = UDim2.new(1, -62, 0.5, -11),
	BackgroundColor3 = cfg.Sounds and C.On or Color3.fromRGB(30, 30, 34),
	BorderSizePixel = 0,
	Text = cfg.Sounds and "ON" or "OFF",
	Font = FONT_K,
	TextSize = 11,
	TextColor3 = C.White,
	AutoButtonColor = false,
	ZIndex = 36,
	Parent = soundsRow,
}, { corner(11) })

local BG_IDS = {
	{ name = "off", image = "" },
	{ name = "3D Earth", image = "__EARTH3D__" },
	{ name = "K7", image = "__K7EARTH3D__" },
}

local bgButtons = {}
local function applyBg(index)
	index = math.clamp(tonumber(index) or 0, 0, #BG_IDS - 1)
	cfg.BgIndex = index
	save()
	local opt = BG_IDS[index + 1]
	if opt and opt.image == "__K7EARTH3D__" then
		mainBg.Image, settingsBg.Image = "", ""
		mainBg.ImageTransparency, settingsBg.ImageTransparency = 1, 1
		mainEarthBg.Visible, settingsEarthBg.Visible = false, false
		mainK7EarthBg.Visible, settingsK7EarthBg.Visible = true, true
		main.BackgroundTransparency, settings.BackgroundTransparency = 0.22, 0.18
	elseif opt and opt.image == "__EARTH3D__" then
		mainBg.Image, settingsBg.Image = "", ""
		mainBg.ImageTransparency, settingsBg.ImageTransparency = 1, 1
		mainEarthBg.Visible, settingsEarthBg.Visible = true, true
		mainK7EarthBg.Visible, settingsK7EarthBg.Visible = false, false
		main.BackgroundTransparency, settings.BackgroundTransparency = 0.22, 0.18
	else
		mainEarthBg.Visible, settingsEarthBg.Visible = false, false
		mainK7EarthBg.Visible, settingsK7EarthBg.Visible = false, false
		mainBg.Image, mainBg.ImageTransparency = "", 1
		settingsBg.Image, settingsBg.ImageTransparency = "", 1
		main.BackgroundTransparency, settings.BackgroundTransparency = 0, 0
	end
	for i, b in ipairs(bgButtons) do
		local on = (i - 1) == index
		local s = b:FindFirstChildOfClass("UIStroke")
		if s then
			s.Color = on and C.On or C.Line
			s.Transparency = on and 0.05 or 0.35
			s.Thickness = on and 1.5 or 1
		end
	end
end

local bgSectionY = 212
label({
	Text = "Background",
	Font = FONT,
	TextSize = 12,
	TextColor3 = C.Sub,
	Position = UDim2.fromOffset(0, bgSectionY),
	Size = UDim2.new(1, 0, 0, 18),
	ZIndex = 34,
	Parent = content,
})

local bgRow = new("Frame", {
	Size = UDim2.new(1, 0, 0, 36),
	Position = UDim2.fromOffset(0, bgSectionY + 20),
	BackgroundTransparency = 1,
	ZIndex = 34,
	Parent = content,
})
new("UIListLayout", {
	FillDirection = Enum.FillDirection.Horizontal,
	Padding = UDim.new(0, 6),
	VerticalAlignment = Enum.VerticalAlignment.Center,
	Parent = bgRow,
})

for i, opt in ipairs(BG_IDS) do
	local b = new("TextButton", {
		Size = UDim2.fromOffset(opt.image == "__EARTH3D__" and 84 or 56, 32),
		BackgroundColor3 = C.Raise,
		BorderSizePixel = 0,
		Text = opt.name,
		Font = FONT_B,
		TextSize = 11,
		TextColor3 = C.White,
		AutoButtonColor = false,
		LayoutOrder = i,
		ZIndex = 35,
		Parent = bgRow,
	}, { corner(8) })
	if opt.image ~= "" and opt.image ~= "__EARTH3D__" and opt.image ~= "__K7EARTH3D__" then
		new("ImageLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Image = opt.image,
			ImageTransparency = 0.15,
			ScaleType = Enum.ScaleType.Crop,
			ZIndex = 0,
			Parent = b,
		}, { corner(8) })
		b.Text = ""
	end
	stroke(C.Line, 0.35, 1).Parent = b
	bgButtons[i] = b
	bindTap(b, function()
		playSfx("Click")
		applyBg(i - 1)
	end)
end
applyBg(cfg.BgIndex or 0)

local walkY = bgSectionY + 64
label({
	Text = "CFrame Walk",
	Font = FONT,
	TextSize = 12,
	TextColor3 = C.Sub,
	Position = UDim2.fromOffset(0, walkY),
	Size = UDim2.new(1, 0, 0, 18),
	ZIndex = 34,
	Parent = content,
})

local walkRow = new("Frame", {
	Size = UDim2.new(1, 0, 0, 32),
	Position = UDim2.fromOffset(0, walkY + 20),
	BackgroundTransparency = 1,
	ZIndex = 34,
	Parent = content,
})

label({
	Text = "Studs",
	Font = FONT,
	TextSize = 11,
	TextColor3 = C.Dim,
	Position = UDim2.fromOffset(0, 0),
	Size = UDim2.fromOffset(36, 32),
	TextYAlignment = Enum.TextYAlignment.Center,
	ZIndex = 35,
	Parent = walkRow,
})
local studsBox = new("TextBox", {
	Size = UDim2.fromOffset(48, 28),
	Position = UDim2.fromOffset(40, 2),
	BackgroundColor3 = C.Raise,
	BorderSizePixel = 0,
	Text = tostring(cfg.WalkStuds or 8),
	Font = FONT_B,
	TextSize = 12,
	TextColor3 = C.On,
	ClearTextOnFocus = false,
	TextXAlignment = Enum.TextXAlignment.Center,
	ZIndex = 35,
	Parent = walkRow,
}, { corner(7) })
stroke(C.Line).Parent = studsBox

label({
	Text = "Delay",
	Font = FONT,
	TextSize = 11,
	TextColor3 = C.Dim,
	Position = UDim2.fromOffset(96, 0),
	Size = UDim2.fromOffset(36, 32),
	TextYAlignment = Enum.TextYAlignment.Center,
	ZIndex = 35,
	Parent = walkRow,
})
local delayBox = new("TextBox", {
	Size = UDim2.fromOffset(48, 28),
	Position = UDim2.fromOffset(136, 2),
	BackgroundColor3 = C.Raise,
	BorderSizePixel = 0,
	Text = tostring(cfg.WalkDelay or 0.1),
	Font = FONT_B,
	TextSize = 12,
	TextColor3 = C.On,
	ClearTextOnFocus = false,
	TextXAlignment = Enum.TextXAlignment.Center,
	ZIndex = 35,
	Parent = walkRow,
}, { corner(7) })
stroke(C.Line).Parent = delayBox

local walkBtn = new("TextButton", {
	Size = UDim2.fromOffset(52, 28),
	Position = UDim2.new(1, -52, 0, 2),
	BackgroundColor3 = C.Raise,
	BorderSizePixel = 0,
	Text = "OFF",
	Font = FONT_K,
	TextSize = 11,
	TextColor3 = C.White,
	AutoButtonColor = false,
	ZIndex = 36,
	Parent = walkRow,
}, { corner(7) })
local walkBtnStroke = stroke(C.Line)
walkBtnStroke.Parent = walkBtn

local walkKeyLbl = label({
	Text = "Walk Key",
	Font = FONT,
	TextSize = 12,
	TextColor3 = C.Sub,
	Position = UDim2.fromOffset(0, walkY + 58),
	Size = UDim2.new(1, 0, 0, 18),
	ZIndex = 34,
	Parent = content,
})

local walkKeyBtn = new("TextButton", {
	Size = UDim2.new(1, 0, 0, 32),
	Position = UDim2.fromOffset(0, walkY + 78),
	BackgroundColor3 = C.Raise,
	BorderSizePixel = 0,
	Text = prettyKey(cfg.WalkKey or "H"),
	Font = FONT_B,
	TextSize = 13,
	TextColor3 = C.White,
	AutoButtonColor = false,
	ZIndex = 35,
	Parent = content,
}, { corner(8) })
stroke(C.Line).Parent = walkKeyBtn

local walking = false
local walkThread = nil
local listeningWalk = false

local function paintWalk()
	if walking then
		walkBtn.Text = "ON"
		walkBtn.BackgroundColor3 = C.On
		walkBtnStroke.Color = C.On
	else
		walkBtn.Text = "OFF"
		walkBtn.BackgroundColor3 = C.Raise
		walkBtnStroke.Color = C.Line
	end
end

local function setWalking(v)
	v = v and true or false
	if v == walking then return end
	walking = v
	paintWalk()
	if walking then
		local studs = math.clamp(math.floor(tonumber(studsBox.Text) or cfg.WalkStuds or 8), 1, 500)
		local delay = math.clamp(tonumber(delayBox.Text) or cfg.WalkDelay or 0.1, 0.01, 2)
		cfg.WalkStuds = studs
		cfg.WalkDelay = delay
		save()
		walkThread = task.spawn(function()
			while walking do
				local char = player.Character
				local hrp = char and char:FindFirstChild("HumanoidRootPart")
				local hum = char and char:FindFirstChildOfClass("Humanoid")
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
		playSfx("Toggle")
	else
		if walkThread then pcall(task.cancel, walkThread); walkThread = nil end
		playSfx("Click")
	end
end

local function toggleWalk()
	setWalking(not walking)
end

bindTap(walkBtn, function() toggleWalk() end)

local function updateWalkSettings()
	local s = tonumber(studsBox.Text)
	if s then cfg.WalkStuds = math.clamp(math.floor(s), 1, 500) end
	local d = tonumber(delayBox.Text)
	if d then cfg.WalkDelay = math.clamp(d, 0.01, 2) end
	studsBox.Text = tostring(cfg.WalkStuds)
	delayBox.Text = tostring(cfg.WalkDelay)
	save()
end
studsBox.FocusLost:Connect(updateWalkSettings)
delayBox.FocusLost:Connect(updateWalkSettings)

bindTap(walkKeyBtn, function()
	if listening or listeningWalk then return end
	listeningWalk = true
	walkKeyBtn.Text = "press key/button..."
	walkKeyBtn.TextColor3 = C.Waiting
	playSfx("Keybind")
end)

paintWalk()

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
local active = false
local settingsOpen = false
local listening = false
local hooks = {}

local function clampIntensity(v)
	v = tonumber(v)
	if not v then return cfg.Intensity end
	return math.clamp(math.floor(v), 1, 100000)
end

local function setIntensity(v, silent)
	cfg.Intensity = clampIntensity(v)
	intBox.Text = tostring(cfg.Intensity)
	if not silent then playSfx("Click") end
	save()
end

local function setUIActive(on)
	if on then
		activateLbl.Text = "DEACTIVATE"
		activateLbl.TextColor3 = C.Green
		actStroke.Color = C.Green
		actStroke.Transparency = 0
		tween(activateBtn, 0.2, { BackgroundColor3 = Color3.fromRGB(10, 36, 24) })
		statusBig.Text = "STATUS: ON"
		statusBig.TextColor3 = C.Green
	else
		activateLbl.Text = "ACTIVATE"
		activateLbl.TextColor3 = C.White
		actStroke.Color = C.Line
		actStroke.Transparency = 0.15
		tween(activateBtn, 0.2, { BackgroundColor3 = C.Raise })
		statusBig.Text = "STATUS: OFF"
		statusBig.TextColor3 = C.White
	end
end

local function startLagging()
	if lagging then return end
	if not Event then playSfx("Error"); return end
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

local function setActive(v, quiet)
	v = v and true or false
	if v == active then return end
	active = v
	setUIActive(v)
	if v then startLagging() else stopLagging() end
	if not quiet then playSfx(v and "Start" or "Stop") end
	for _, fn in ipairs(hooks) do task.spawn(fn, active) end
end

bindTap(activateBtn, function()
	playSfx("Click")
	setActive(not active)
end)

local function openSettings()
	settingsOpen = true
	settings.Visible = true
	settings.Size = UDim2.fromOffset(SET_W, SET_H)
	settings.AnchorPoint = Vector2.new(0, 0)
	settings.ZIndex = 50
	local cam = workspace.CurrentCamera
	local vs = cam and cam.ViewportSize or Vector2.new(800, 600)
	local mp = main.AbsolutePosition
	local ms = main.AbsoluteSize
	local x = math.clamp(mp.X + (ms.X - SET_W) / 2, 8, math.max(8, vs.X - SET_W - 8))
	local y = math.clamp(mp.Y + ms.Y + 12, 8, math.max(8, vs.Y - SET_H - 8))
	settings.Position = UDim2.fromOffset(x, y)
	settings.BackgroundTransparency = 0
	settings.BackgroundColor3 = C.Panel
	pcall(function()
		intBox.Text = tostring(cfg.Intensity)
		keyBtn.Text = prettyKey(cfg.Key)
		if walkKeyBtn then
			walkKeyBtn.Text = prettyKey(cfg.WalkKey or "H")
		end
		statusBig.Text = active and "STATUS: ON" or "STATUS: OFF"
		statusBig.TextColor3 = active and C.Green or C.White
	end)
	pcall(playSfx, "Click")
	settings.Parent = gui
	settings.Visible = true
	if settingsBtn then settingsBtn.Text = "Open" end
end

local function closeSettings()
	settingsOpen = false
	listening = false
	listeningWalk = false
	settings.Visible = false
	settings.Size = UDim2.fromOffset(SET_W, SET_H)
	if settingsBtn then settingsBtn.Text = "Open" end
end

settingsBtn.Active = true
settingsBtn.AutoButtonColor = true
settingsBtn.Text = "Open"
settingsBtn.MouseButton1Click:Connect(function()
	openSettings()
	settingsBtn.Text = "Open"
end)
setClose.MouseButton1Click:Connect(function()
	closeSettings()
end)

bindTap(minusBtn, function() setIntensity(cfg.Intensity - 1000) end)
bindTap(plusBtn, function() setIntensity(cfg.Intensity + 1000) end)
intBox.FocusLost:Connect(function() setIntensity(intBox.Text) end)

bindTap(keyBtn, function()
	if listening then return end
	listening = true
	keyBtn.Text = "press key/button..."
	keyBtn.TextColor3 = C.Waiting
	playSfx("Keybind")
end)

bindTap(soundsBtn, function()
	cfg.Sounds = not cfg.Sounds
	soundsBtn.Text = cfg.Sounds and "ON" or "OFF"
	soundsBtn.BackgroundColor3 = cfg.Sounds and C.On or Color3.fromRGB(30, 30, 34)
	save()
	playSfx("Click")
end)

UserInputService.InputBegan:Connect(function(input, processed)
	if not isBindableInput(input) then return end
	if not input.KeyCode or input.KeyCode == Enum.KeyCode.Unknown then return end

	if listening or listeningWalk then
		local cancelled = input.KeyCode == Enum.KeyCode.Escape
			or input.KeyCode == Enum.KeyCode.ButtonB
		if listening then
			listening = false
			if not cancelled then
				cfg.Key = input.KeyCode.Name
				save()
				playSfx("Keybind")
			end
			keyBtn.Text = prettyKey(cfg.Key)
			keyBtn.TextColor3 = C.White
		else
			listeningWalk = false
			if not cancelled then
				cfg.WalkKey = input.KeyCode.Name
				save()
				playSfx("Keybind")
			end
			walkKeyBtn.Text = prettyKey(cfg.WalkKey or "H")
			walkKeyBtn.TextColor3 = C.White
		end
		return
	end

	if processed then return end
	if UserInputService:GetFocusedTextBox() then return end

	if input.UserInputType == Enum.UserInputType.Keyboard
		and input.KeyCode == Enum.KeyCode.LeftControl then
		main.Visible = not main.Visible
		if not main.Visible then closeSettings() end
		return
	end

	local name = input.KeyCode.Name
	if name == cfg.Key then
		playSfx("Toggle")
		setActive(not active)
	elseif name == (cfg.WalkKey or "H") then
		toggleWalk()
	end
end)

local pill = new("TextButton", {
	Name = "K7PacketReopen",
	Size = UDim2.fromOffset(160, 34),
	Position = UDim2.new(0.5, -80, 1, -90),
	BackgroundColor3 = C.Bg,
	BorderSizePixel = 0,
	Text = "K7 Packet",
	Font = FONT_K,
	TextSize = 12,
	TextColor3 = C.On,
	Visible = false,
	ZIndex = 100,
	Parent = gui,
}, { corner(10) })
stroke(C.Line, 0.2, 1.2).Parent = pill

bindTap(pill, function()
	main.Visible = true
	pill.Visible = false
	main.Position = UDim2.new(0.5, -MAIN_W/2, 0.5, -MAIN_H/2)
end)

main:GetPropertyChangedSignal("Visible"):Connect(function()
	pill.Visible = not main.Visible
end)

_G.K7PacketLagger = {
	On  = function(fn) table.insert(hooks, fn) end,
	Get = function() return active end,
	Set = function(v) setActive(v) end,
	Key = function() return cfg.Key end,
	Walk = function() return walking end,
	WalkKey = function() return cfg.WalkKey end,
	SetWalk = function(v) setWalking(v) end,
}

setUIActive(false)
main.Visible = true
print("[K7 Packet Lagger] loaded")