-- X Y R O N   P A C K E T   L A G G E R  ❄
-- strike soucer https://discord.gg/78Kbb4F9Xd

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local lp = Players.LocalPlayer
local pGui = lp:WaitForChild("PlayerGui")

if pGui:FindFirstChild("XyronMenuGui") then
	pGui.XyronMenuGui:Destroy()
end

local cfgFile = "xyron_config.json"
local cfg = {
	Version = 2,
	Key = "M",
	Minimized = false,
	Locked = false,
	CardPos = nil,
	Intensity = 10000,
	GuiScale = 100,
}

pcall(function()
	if isfile and isfile(cfgFile) then
		local saved = HttpService:JSONDecode(readfile(cfgFile))
		for k, v in pairs(saved) do
			if cfg[k] ~= nil then
				cfg[k] = v
			end
		end
	end
end)
cfg.Version = 2

-- GUARDADO INMEDIATO (sin debounce) para no perder nada al cerrar
local function saveCfg()
	pcall(function()
		if writefile then
			writefile(cfgFile, HttpService:JSONEncode(cfg))
		end
	end)
end

local function posToTable(p)
	return { p.X.Scale, p.X.Offset, p.Y.Scale, p.Y.Offset }
end
local function tableToPos(t)
	if type(t) == "table" and #t == 4 then
		return UDim2.new(t[1], t[2], t[3], t[4])
	end
	return UDim2.new(0.5, 0, 0.5, 0)
end

local EXPANDED  = UDim2.fromOffset(268, 236)
local MINIMIZED = UDim2.fromOffset(268, 124)

-- PALETA B/N/G
local COL_BG       = Color3.fromRGB(10, 10, 10)
local COL_HEAD     = Color3.fromRGB(18, 18, 18)
local COL_BOX      = Color3.fromRGB(22, 22, 22)
local COL_LINE     = Color3.fromRGB(58, 58, 58)
local COL_WHITE    = Color3.fromRGB(245, 245, 245)
local COL_GREY     = Color3.fromRGB(165, 165, 165)
local COL_DARKGREY = Color3.fromRGB(95, 95, 95)

local active = false
local binding = false
local boundKey = Enum.KeyCode[cfg.Key] or Enum.KeyCode.M

local keyLabels = {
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

local gamepads = {
	[Enum.UserInputType.Gamepad1] = true, [Enum.UserInputType.Gamepad2] = true,
	[Enum.UserInputType.Gamepad3] = true, [Enum.UserInputType.Gamepad4] = true,
	[Enum.UserInputType.Gamepad5] = true, [Enum.UserInputType.Gamepad6] = true,
	[Enum.UserInputType.Gamepad7] = true, [Enum.UserInputType.Gamepad8] = true,
}

local function validBindInput(input)
	return input.UserInputType == Enum.UserInputType.Keyboard or gamepads[input.UserInputType] == true
end

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "XyronMenuGui"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = pGui

local frame = Instance.new("Frame")
frame.Name = "MainFrame"
frame.Size = cfg.Minimized and MINIMIZED or EXPANDED
frame.Position = tableToPos(cfg.CardPos)
frame.AnchorPoint = Vector2.new(0.5, 0.5)
frame.BackgroundColor3 = COL_BG
frame.BorderSizePixel = 0
frame.ClipsDescendants = true
frame.Parent = gui

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 18)
frameCorner.Parent = frame

local frameStroke = Instance.new("UIStroke")
frameStroke.Color = COL_DARKGREY
frameStroke.Transparency = 0.55
frameStroke.Thickness = 1
frameStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
frameStroke.Parent = frame

local framePad = Instance.new("UIPadding")
framePad.PaddingTop = UDim.new(0, 14)
framePad.PaddingBottom = UDim.new(0, 14)
framePad.PaddingLeft = UDim.new(0, 18)
framePad.PaddingRight = UDim.new(0, 18)
framePad.Parent = frame

local scaleObj = Instance.new("UIScale")
scaleObj.Scale = (cfg.GuiScale or 100) / 100
scaleObj.Parent = frame

-- ===================== NIEVE NAVIDEÑA =====================
local snowLayer = Instance.new("Frame")
snowLayer.Name = "SnowLayer"
snowLayer.Size = UDim2.new(1, 36, 1, 28)
snowLayer.Position = UDim2.fromOffset(-18, -14)
snowLayer.BackgroundTransparency = 1
snowLayer.ZIndex = 5
snowLayer.ClipsDescendants = true
snowLayer.Parent = frame

local function spawnSnowflake()
	local flake = Instance.new("Frame")
	local s = math.random(2, 4)
	flake.Size = UDim2.fromOffset(s, s)
	flake.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	flake.BackgroundTransparency = math.random(35, 70) / 100
	flake.BorderSizePixel = 0
	flake.ZIndex = 5
	flake.Parent = snowLayer

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(1, 0)
	corner.Parent = flake

	local function fall()
		if not flake.Parent then return end
		local startX = math.random(0, 100) / 100
		local endX   = math.clamp(startX + math.random(-15, 15) / 100, -0.05, 1.05)
		local fallTime = math.random(30, 90) / 10
		flake.Position = UDim2.new(startX, 0, -0.05, 0)
		local tween = TweenService:Create(
			flake,
			TweenInfo.new(fallTime, Enum.EasingStyle.Linear),
			{ Position = UDim2.new(endX, 0, 1.05, 0) }
		)
		tween:Play()
		tween.Completed:Connect(function()
			if not flake.Parent then return end
			task.wait(math.random(0, 30) / 10)
			if flake.Parent then fall() end
		end)
	end

	task.delay(math.random(0, 60) / 10, fall)
end

for _ = 1, 30 do
	spawnSnowflake()
end
-- ==========================================================

-- HEADER
local headerBar = Instance.new("Frame")
headerBar.Name = "HeaderBar"
headerBar.Size = UDim2.new(1, 36, 0, 58)
headerBar.Position = UDim2.fromOffset(-18, -14)
headerBar.BackgroundColor3 = COL_HEAD
headerBar.BorderSizePixel = 0
headerBar.ZIndex = 6
headerBar.Parent = frame

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 18)
headerCorner.Parent = headerBar

local headerLine = Instance.new("Frame")
headerLine.Size = UDim2.new(1, -36, 0, 1)
headerLine.Position = UDim2.new(0, 18, 1, -1)
headerLine.BackgroundColor3 = COL_LINE
headerLine.BackgroundTransparency = 0.25
headerLine.BorderSizePixel = 0
headerLine.ZIndex = 6
headerLine.Parent = headerBar

local titleLbl = Instance.new("TextLabel")
titleLbl.Size = UDim2.new(0, 170, 0, 22)
titleLbl.Position = UDim2.fromOffset(18, 9)
titleLbl.BackgroundTransparency = 1
titleLbl.Font = Enum.Font.GothamBlack
titleLbl.Text = "X Y R O N"
titleLbl.TextColor3 = COL_WHITE
titleLbl.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
titleLbl.TextStrokeTransparency = 0.85
titleLbl.TextSize = 18
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.ZIndex = 7
titleLbl.Parent = headerBar

local subLbl = Instance.new("TextLabel")
subLbl.Size = UDim2.new(0, 170, 0, 12)
subLbl.Position = UDim2.fromOffset(18, 30)
subLbl.BackgroundTransparency = 1
subLbl.Font = Enum.Font.GothamBold
subLbl.Text = "PACKET LAGGER  ❄"
subLbl.TextColor3 = COL_GREY
subLbl.TextSize = 9
subLbl.TextXAlignment = Enum.TextXAlignment.Left
subLbl.ZIndex = 7
subLbl.Parent = headerBar

local lockBtn = Instance.new("TextButton")
lockBtn.Name = "LockButton"
lockBtn.Size = UDim2.fromOffset(26, 26)
lockBtn.Position = UDim2.new(1, -68, 0, 16)
lockBtn.BackgroundColor3 = COL_BOX
lockBtn.AutoButtonColor = false
lockBtn.Font = Enum.Font.GothamBold
lockBtn.Text = cfg.Locked and "🔒" or "🔓"
lockBtn.TextColor3 = COL_WHITE
lockBtn.TextSize = 14
lockBtn.ZIndex = 7
lockBtn.Parent = headerBar

local lockCorner = Instance.new("UICorner")
lockCorner.CornerRadius = UDim.new(0, 8)
lockCorner.Parent = lockBtn

local lockStroke = Instance.new("UIStroke")
lockStroke.Color = COL_LINE
lockStroke.Transparency = 0.2
lockStroke.Thickness = 1
lockStroke.Parent = lockBtn

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.fromOffset(26, 26)
minBtn.Position = UDim2.new(1, -36, 0, 16)
minBtn.BackgroundColor3 = COL_BOX
minBtn.AutoButtonColor = false
minBtn.Font = Enum.Font.GothamBold
minBtn.Text = cfg.Minimized and "+" or "-"
minBtn.TextColor3 = COL_WHITE
minBtn.TextSize = 16
minBtn.ZIndex = 7
minBtn.Parent = headerBar

local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(0, 8)
minCorner.Parent = minBtn

local minStroke = Instance.new("UIStroke")
minStroke.Color = COL_LINE
minStroke.Transparency = 0.2
minStroke.Thickness = 1
minStroke.Parent = minBtn

-- BODY
local body = Instance.new("Frame")
body.Name = "Body"
body.Size = UDim2.new(1, 0, 0, 108)
body.Position = UDim2.fromOffset(0, 50)
body.BackgroundTransparency = 1
body.Visible = not cfg.Minimized
body.ZIndex = 6
body.Parent = frame

local amtRow = Instance.new("Frame")
amtRow.Size = UDim2.new(1, 0, 0, 32)
amtRow.Position = UDim2.fromOffset(0, 0)
amtRow.BackgroundColor3 = COL_BOX
amtRow.BorderSizePixel = 0
amtRow.ZIndex = 6
amtRow.Parent = body

local amtCorner = Instance.new("UICorner")
amtCorner.CornerRadius = UDim.new(0, 9)
amtCorner.Parent = amtRow

local amtStroke = Instance.new("UIStroke")
amtStroke.Color = COL_LINE
amtStroke.Transparency = 0.35
amtStroke.Thickness = 1
amtStroke.Parent = amtRow

local minusAmt = Instance.new("TextButton")
minusAmt.Size = UDim2.fromOffset(28, 32)
minusAmt.Position = UDim2.fromOffset(8, 0)
minusAmt.BackgroundTransparency = 1
minusAmt.Font = Enum.Font.GothamBold
minusAmt.Text = "-"
minusAmt.TextColor3 = COL_WHITE
minusAmt.TextSize = 18
minusAmt.ZIndex = 7
minusAmt.Parent = amtRow

local amtInput = Instance.new("TextBox")
amtInput.Size = UDim2.new(1, -78, 1, 0)
amtInput.Position = UDim2.fromOffset(38, 0)
amtInput.BackgroundTransparency = 1
amtInput.Font = Enum.Font.RobotoMono
amtInput.Text = tostring(cfg.Intensity)
amtInput.TextColor3 = COL_WHITE
amtInput.TextSize = 13
amtInput.ClearTextOnFocus = false
amtInput.ZIndex = 7
amtInput.Parent = amtRow

local plusAmt = Instance.new("TextButton")
plusAmt.Size = UDim2.fromOffset(28, 32)
plusAmt.Position = UDim2.new(1, -36, 0, 0)
plusAmt.BackgroundTransparency = 1
plusAmt.Font = Enum.Font.GothamBold
plusAmt.Text = "+"
plusAmt.TextColor3 = COL_WHITE
plusAmt.TextSize = 16
plusAmt.ZIndex = 7
plusAmt.Parent = amtRow

local bindRow = Instance.new("Frame")
bindRow.Size = UDim2.new(1, 0, 0, 30)
bindRow.Position = UDim2.fromOffset(0, 40)
bindRow.BackgroundColor3 = COL_BOX
bindRow.BorderSizePixel = 0
bindRow.ZIndex = 6
bindRow.Parent = body

local bindCorner = Instance.new("UICorner")
bindCorner.CornerRadius = UDim.new(0, 9)
bindCorner.Parent = bindRow

local bindStroke = Instance.new("UIStroke")
bindStroke.Color = COL_LINE
bindStroke.Transparency = 0.35
bindStroke.Thickness = 1
bindStroke.Parent = bindRow

local bindLbl = Instance.new("TextLabel")
bindLbl.Size = UDim2.new(0.5, 0, 1, 0)
bindLbl.Position = UDim2.fromOffset(12, 0)
bindLbl.BackgroundTransparency = 1
bindLbl.Font = Enum.Font.GothamSemibold
bindLbl.Text = "Keybind"
bindLbl.TextColor3 = COL_WHITE
bindLbl.TextSize = 13
bindLbl.TextXAlignment = Enum.TextXAlignment.Left
bindLbl.ZIndex = 7
bindLbl.Parent = bindRow

local bindBtn = Instance.new("TextButton")
bindBtn.Size = UDim2.fromOffset(84, 30)
bindBtn.Position = UDim2.new(1, -88, 0, 0)
bindBtn.BackgroundTransparency = 1
bindBtn.Font = Enum.Font.GothamBold
bindBtn.Text = "[" .. (keyLabels[cfg.Key] or cfg.Key) .. "]"
bindBtn.TextColor3 = COL_WHITE
bindBtn.TextSize = 13
bindBtn.TextXAlignment = Enum.TextXAlignment.Right
bindBtn.ZIndex = 7
bindBtn.Parent = bindRow

local scaleRow = Instance.new("Frame")
scaleRow.Size = UDim2.new(1, 0, 0, 30)
scaleRow.Position = UDim2.fromOffset(0, 76)
scaleRow.BackgroundColor3 = COL_BOX
scaleRow.BorderSizePixel = 0
scaleRow.ZIndex = 6
scaleRow.Parent = body

local scaleRowCorner = Instance.new("UICorner")
scaleRowCorner.CornerRadius = UDim.new(0, 9)
scaleRowCorner.Parent = scaleRow

local scaleRowStroke = Instance.new("UIStroke")
scaleRowStroke.Color = COL_LINE
scaleRowStroke.Transparency = 0.35
scaleRowStroke.Thickness = 1
scaleRowStroke.Parent = scaleRow

local scaleLbl = Instance.new("TextLabel")
scaleLbl.Size = UDim2.new(0.5, 0, 1, 0)
scaleLbl.Position = UDim2.fromOffset(12, 0)
scaleLbl.BackgroundTransparency = 1
scaleLbl.Font = Enum.Font.GothamSemibold
scaleLbl.Text = "GUI"
scaleLbl.TextColor3 = COL_WHITE
scaleLbl.TextSize = 13
scaleLbl.TextXAlignment = Enum.TextXAlignment.Left
scaleLbl.ZIndex = 7
scaleLbl.Parent = scaleRow

local scaleBox = Instance.new("Frame")
scaleBox.Size = UDim2.fromOffset(96, 30)
scaleBox.Position = UDim2.new(1, -104, 0, 0)
scaleBox.BackgroundTransparency = 1
scaleBox.ZIndex = 7
scaleBox.Parent = scaleRow

local minusScale = Instance.new("TextButton")
minusScale.Size = UDim2.fromOffset(24, 30)
minusScale.Position = UDim2.fromOffset(0, 0)
minusScale.BackgroundTransparency = 1
minusScale.Font = Enum.Font.GothamBold
minusScale.Text = "-"
minusScale.TextColor3 = COL_WHITE
minusScale.TextSize = 15
minusScale.ZIndex = 8
minusScale.Parent = scaleBox

local scaleVal = Instance.new("TextLabel")
scaleVal.Size = UDim2.fromOffset(48, 30)
scaleVal.Position = UDim2.fromOffset(24, 0)
scaleVal.BackgroundTransparency = 1
scaleVal.Font = Enum.Font.RobotoMono
scaleVal.Text = tostring(cfg.GuiScale) .. "%"
scaleVal.TextColor3 = COL_GREY
scaleVal.TextSize = 11
scaleVal.ZIndex = 8
scaleVal.Parent = scaleBox

local plusScale = Instance.new("TextButton")
plusScale.Size = UDim2.fromOffset(24, 30)
plusScale.Position = UDim2.fromOffset(72, 0)
plusScale.BackgroundTransparency = 1
plusScale.Font = Enum.Font.GothamBold
plusScale.Text = "+"
plusScale.TextColor3 = COL_WHITE
plusScale.TextSize = 14
plusScale.ZIndex = 8
plusScale.Parent = scaleBox

-- BOTÓN ACTIVATE / DEACTIVATE
local toggleBtn = Instance.new("TextButton")
toggleBtn.Name = "StatusButton"
toggleBtn.Size = UDim2.new(1, 0, 0, 34)
toggleBtn.Position = UDim2.new(0, 0, 1, -34)
toggleBtn.BackgroundColor3 = COL_BOX
toggleBtn.BorderSizePixel = 0
toggleBtn.Font = Enum.Font.GothamBlack
toggleBtn.Text = "ACTIVATE"
toggleBtn.TextColor3 = COL_WHITE
toggleBtn.TextSize = 13
toggleBtn.AutoButtonColor = false
toggleBtn.ZIndex = 6
toggleBtn.Parent = frame

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 10)
toggleCorner.Parent = toggleBtn

local toggleStroke = Instance.new("UIStroke")
toggleStroke.Color = Color3.fromRGB(115, 115, 115)
toggleStroke.Transparency = 0.25
toggleStroke.Thickness = 1.2
toggleStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
toggleStroke.Parent = toggleBtn

-- REMOTE
local remoteEvent
pcall(function()
	local pkgs = ReplicatedStorage:WaitForChild("Packages", 5)
	local net = pkgs and pkgs:WaitForChild("Net", 5)
	if net then
		remoteEvent = net:GetChildren()[6]
	end
end)

local running = false
local loopThread

local function startSpam()
	if running or not remoteEvent then return end
	running = true
	local count = math.clamp(math.floor(tonumber(cfg.Intensity) or 10000), 1, 999000)
	local junk = table.create(count, function() end)
	loopThread = task.spawn(function()
		while running do
			for _ = 1, 3 do
				pcall(function()
					remoteEvent:FireServer(junk)
				end)
			end
			task.wait(0.01)
		end
	end)
end

local function stopSpam()
	running = false
	if loopThread then
		pcall(task.cancel, loopThread)
		loopThread = nil
	end
end

-- PULSO NAVIDEÑO EN EL BOTÓN CUANDO ESTÁ ACTIVO
local pulseTween
local function startPulse()
	if pulseTween then pulseTween:Cancel() end
	pulseTween = TweenService:Create(
		toggleStroke,
		TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
		{ Transparency = 0.65, Thickness = 2.2 }
	)
	pulseTween:Play()
end
local function stopPulse()
	if pulseTween then pulseTween:Cancel() pulseTween = nil end
	toggleStroke.Transparency = 0.25
	toggleStroke.Thickness = 1.2
end

local function setState(enabled)
	active = enabled and true or false
	local info = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

	if active then
		toggleBtn.Text = "DEACTIVATE"
		TweenService:Create(toggleBtn, info, {
			BackgroundColor3 = Color3.fromRGB(38, 38, 38),
			TextColor3 = Color3.fromRGB(255, 255, 255),
		}):Play()
		TweenService:Create(toggleStroke, info, {
			Color = Color3.fromRGB(230, 230, 230),
			Transparency = 0,
			Thickness = 1.8,
		}):Play()
		startPulse()
		startSpam()
	else
		stopPulse()
		toggleBtn.Text = "ACTIVATE"
		TweenService:Create(toggleBtn, info, {
			BackgroundColor3 = COL_BOX,
			TextColor3 = Color3.fromRGB(225, 225, 225),
		}):Play()
		TweenService:Create(toggleStroke, info, {
			Color = Color3.fromRGB(115, 115, 115),
			Transparency = 0.25,
			Thickness = 1.2,
		}):Play()
		stopSpam()
	end
end

toggleBtn.MouseButton1Click:Connect(function()
	setState(not active)
end)

toggleBtn.MouseEnter:Connect(function()
	if not active then
		TweenService:Create(toggleStroke, TweenInfo.new(0.12), { Transparency = 0.05 }):Play()
	end
end)

toggleBtn.MouseLeave:Connect(function()
	if not active then
		TweenService:Create(toggleStroke, TweenInfo.new(0.12), { Transparency = 0.25 }):Play()
	end
end)

-- INTENSIDAD (se guarda al instante)
local function applyIntensity(raw)
	local n = tonumber(raw)
	if n then
		cfg.Intensity = math.clamp(math.floor(n), 0, 999000)
	end
	amtInput.Text = tostring(cfg.Intensity)
	saveCfg()
end

minusAmt.MouseButton1Click:Connect(function()
	applyIntensity(cfg.Intensity - 1000)
end)

plusAmt.MouseButton1Click:Connect(function()
	applyIntensity(cfg.Intensity + 1000)
end)

amtInput.FocusLost:Connect(function()
	applyIntensity(amtInput.Text)
end)

-- ESCALA con animación (hacia arriba Y hacia abajo)
local function applyScale(pct, animate)
	cfg.GuiScale = math.clamp(pct, 60, 150)
	scaleVal.Text = tostring(cfg.GuiScale) .. "%"
	if animate then
		TweenService:Create(
			scaleObj,
			TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
			{ Scale = cfg.GuiScale / 100 }
		):Play()
	else
		scaleObj.Scale = cfg.GuiScale / 100
	end
	saveCfg()
end

minusScale.MouseButton1Click:Connect(function()
	applyScale(cfg.GuiScale - 10, true)
end)

plusScale.MouseButton1Click:Connect(function()
	applyScale(cfg.GuiScale + 10, true)
end)

-- MINIMIZAR / EXPANDIR HACIA ABAJO (top fijo)
local function toggleMinimize()
	local oldY = cfg.Minimized and MINIMIZED.Y.Offset or EXPANDED.Y.Offset
	cfg.Minimized = not cfg.Minimized
	body.Visible = not cfg.Minimized
	minBtn.Text = cfg.Minimized and "+" or "-"
	local targetSize = cfg.Minimized and MINIMIZED or EXPANDED
	local newY = targetSize.Y.Offset
	local deltaY = (newY - oldY) / 2

	local targetPos = UDim2.new(
		frame.Position.X.Scale, frame.Position.X.Offset,
		frame.Position.Y.Scale, frame.Position.Y.Offset + deltaY
	)

	local info = TweenInfo.new(0.30, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
	TweenService:Create(frame, info, { Size = targetSize, Position = targetPos }):Play()

	cfg.CardPos = posToTable(targetPos)
	saveCfg()
end

minBtn.MouseButton1Click:Connect(toggleMinimize)

-- CANDADO
local function refreshLock()
	if cfg.Locked then
		lockBtn.Text = "🔒"
		lockStroke.Color = Color3.fromRGB(235, 235, 235)
		lockStroke.Transparency = 0.05
		frameStroke.Color = Color3.fromRGB(150, 150, 150)
		frameStroke.Transparency = 0.35
	else
		lockBtn.Text = "🔓"
		lockStroke.Color = COL_LINE
		lockStroke.Transparency = 0.2
		frameStroke.Color = COL_DARKGREY
		frameStroke.Transparency = 0.55
	end
end

lockBtn.MouseButton1Click:Connect(function()
	cfg.Locked = not cfg.Locked
	refreshLock()
	saveCfg()
end)
refreshLock()

local function resetBindText()
	binding = false
	bindBtn.Text = "[" .. (keyLabels[cfg.Key] or cfg.Key) .. "]"
	bindBtn.TextColor3 = COL_WHITE
end

bindBtn.MouseButton1Click:Connect(function()
	binding = true
	bindBtn.Text = "[...]"
	bindBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
end)

UserInputService.InputBegan:Connect(function(input, processed)
	if not validBindInput(input) then return end
	if binding then
		if input.KeyCode ~= Enum.KeyCode.Escape and input.KeyCode ~= Enum.KeyCode.ButtonB and input.KeyCode ~= Enum.KeyCode.Unknown then
			cfg.Key = input.KeyCode.Name
			boundKey = input.KeyCode
			saveCfg()
		end
		resetBindText()
		return
	end
	if not processed and input.KeyCode == boundKey then
		setState(not active)
	end
end)

-- DRAG (guarda al soltar, al instante)
local dragging = false
local dragOrigin
local frameOrigin

frame.InputBegan:Connect(function(input)
	if cfg.Locked then return end
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragOrigin = input.Position
		frameOrigin = frame.Position
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if not dragging or cfg.Locked then return end
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		local move = (input.Position - dragOrigin) / math.max(scaleObj.Scale, 0.01)
		frame.Position = UDim2.new(
			frameOrigin.X.Scale, frameOrigin.X.Offset + move.X,
			frameOrigin.Y.Scale, frameOrigin.Y.Offset + move.Y
		)
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
		dragging = false
		cfg.CardPos = posToTable(frame.Position)
		saveCfg()
	end
end)

saveCfg()