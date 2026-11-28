local Players           = game:GetService("Players")
local RunService        = game:GetService("RunService")
local UserInputService  = game:GetService("UserInputService")
local TweenService      = game:GetService("TweenService")
local localPlayer       = Players.LocalPlayer

if _G.JK7AntiBatStandaloneRunning then
	warn("[JK7 HUB Anti Bat] Already running")
	return
end
_G.JK7AntiBatStandaloneRunning = true

local connection = nil

local spikeAmplitude   = 10000
local spikePhase       = 0
local spikeDirection   = 1

_G.JK7AntiBatEnabled      = (_G.JK7AntiBatEnabled == true)
_G._JK7AntiBatDesiredXZ   = nil
_G._JK7AntiBatSpiking      = false

local function disableSpike()
	if connection then
		pcall(function()
			connection:Disconnect()
		end)
		connection = nil
	end

	spikeAmplitude = 10000
	spikePhase     = 0
	spikeDirection = 1
	_G._JK7AntiBatDesiredXZ = nil
	_G._JK7AntiBatSpiking   = false
end

local function enableSpike()
	disableSpike()

	connection = RunService.Heartbeat:Connect(function()
		if not _G.JK7AntiBatEnabled then
			return
		end

		local character = localPlayer.Character
		local root = character and character:FindFirstChild("HumanoidRootPart")
		if not root or not root.Parent then
			return
		end

		local savedXZ = Vector3.new(root.Velocity.X, 0, root.Velocity.Z)

		spikeAmplitude = spikeAmplitude + 500 * spikeDirection

		if spikeAmplitude >= 20000 then
			spikeAmplitude = 10000
			spikeDirection = -1
		elseif spikeAmplitude <= 10000 then
			spikeAmplitude = 10000
			spikeDirection = 1
		end

		spikePhase = spikePhase + math.random() * 0.5
		local magnitude = spikeAmplitude + math.random(-5000, 5000)
		local spikeX = math.cos(spikePhase) * magnitude
		local spikeZ = math.sin(spikePhase) * magnitude

		_G._JK7AntiBatSpiking = true
		root.Velocity = Vector3.new(spikeX, root.Velocity.Y, spikeZ)

		RunService.RenderStepped:Wait()

		if root.Parent then
			local desired = _G._JK7AntiBatDesiredXZ
			if desired then
				root.Velocity = Vector3.new(desired.X, root.Velocity.Y, desired.Z)
			else
				root.Velocity = Vector3.new(savedXZ.X, root.Velocity.Y, savedXZ.Z)
			end
		end

		_G._JK7AntiBatSpiking = false
	end)
end

local function setEnabled(enabled)
	enabled = enabled and true or false
	_G.JK7AntiBatEnabled = enabled
	if enabled then
		enableSpike()
	else
		disableSpike()
	end
end

_G.JK7AntiBat = {
	setEnabled = setEnabled,
	isEnabled  = function()
		return _G.JK7AntiBatEnabled == true
	end,
	toggle = function()
		setEnabled(not (_G.JK7AntiBatEnabled == true))
	end,
}

task.spawn(function()
	while _G.JK7AntiBatStandaloneRunning do
		task.wait(0.5)
		if _G.JK7AntiBatEnabled then
			if not connection then
				pcall(enableSpike)
			end
		elseif connection then
			pcall(disableSpike)
		end
	end
end)

localPlayer.CharacterAdded:Connect(function()
	task.wait(0.1)
	if _G.JK7AntiBatEnabled then
		enableSpike()
	else
		disableSpike()
	end
end)

local function safeParent(gui)
	pcall(function()
		if gethui then
			gui.Parent = gethui()
		end
	end)
	if not gui.Parent then
		pcall(function()
			gui.Parent = game:GetService("CoreGui")
		end)
	end
	if not gui.Parent then
		pcall(function()
			gui.Parent = localPlayer:WaitForChild("PlayerGui")
		end)
	end
end

pcall(function()
	local names = { "JK7AntiBat", "JK7 HUB Anti Bat" }
	local parents = {}
	pcall(function()
		if gethui then
			table.insert(parents, gethui())
		end
	end)
	pcall(function()
		table.insert(parents, game:GetService("CoreGui"))
	end)
	pcall(function()
		if localPlayer:FindFirstChild("PlayerGui") then
			table.insert(parents, localPlayer.PlayerGui)
		end
	end)
	for _, parent in ipairs(parents) do
		for _, name in ipairs(names) do
			local existing = parent:FindFirstChild(name)
			if existing then
				pcall(function() existing:Destroy() end)
			end
		end
	end
end)

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "JK7AntiBat"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.DisplayOrder = 99
safeParent(screenGui)

local mainFrame = Instance.new("Frame")
mainFrame.Name = "Main"
mainFrame.Size = UDim2.new(0, 220, 0, 118)
mainFrame.Position = UDim2.new(0.5, -110, 0.5, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(18, 12, 14)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Parent = screenGui

do
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 14)
	corner.Parent = mainFrame
end

do
	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(220, 220, 220)
	stroke.Thickness = 1.4
	stroke.Transparency = 0.35
	stroke.Parent = mainFrame
end

local titleBar = Instance.new("Frame")
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, 36)
titleBar.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
titleBar.BorderSizePixel = 0
titleBar.Parent = mainFrame

do
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 14)
	corner.Parent = titleBar
end

do
	local strip = Instance.new("Frame")
	strip.Size = UDim2.new(1, 0, 0, 14)
	strip.Position = UDim2.new(0, 0, 1, -14)
	strip.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
	strip.BorderSizePixel = 0
	strip.Parent = titleBar
end

do
	local titleLabel = Instance.new("TextLabel")
	titleLabel.BackgroundTransparency = 1
	titleLabel.Size = UDim2.new(1, -40, 1, 0)
	titleLabel.Position = UDim2.new(0, 14, 0, 0)
	titleLabel.Font = Enum.Font.GothamBold
	titleLabel.TextSize = 14
	titleLabel.TextXAlignment = Enum.TextXAlignment.Left
	titleLabel.TextColor3 = Color3.fromRGB(245, 245, 245)
	titleLabel.Text = "JK7 HUB Anti Bat"
	titleLabel.Parent = titleBar
end

local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Name = "Minimize"
minimizeBtn.Size = UDim2.new(0, 28, 0, 28)
minimizeBtn.Position = UDim2.new(1, -32, 0.5, -14)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
minimizeBtn.Text = "–"
minimizeBtn.TextColor3 = Color3.fromRGB(245, 245, 245)
minimizeBtn.TextSize = 18
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.AutoButtonColor = false
minimizeBtn.BorderSizePixel = 0
minimizeBtn.Parent = titleBar
Instance.new("UICorner", minimizeBtn).CornerRadius = UDim.new(0, 8)

local minimized = false
local fullSize  = UDim2.new(0, 220, 0, 118)
local miniSize  = UDim2.new(0, 220, 0, 36)

minimizeBtn.MouseButton1Click:Connect(function()
	minimized = not minimized
	local content = mainFrame:FindFirstChild("Toggle")
	local status  = mainFrame:FindFirstChild("Status")
	if minimized then
		mainFrame.Size = miniSize
		if content then content.Visible = false end
		if status  then status.Visible  = false end
		minimizeBtn.Text = "+"
	else
		mainFrame.Size = fullSize
		if content then content.Visible = true end
		if status  then status.Visible  = true end
		minimizeBtn.Text = "–"
	end
end)

local function removeBillboard(character)
	if not character then return end
	local head = character:FindFirstChild("Head")
	if head then
		local existing = head:FindFirstChild("JK7AntiBatBillboard")
		if existing then
			pcall(function() existing:Destroy() end)
		end
	end
end

local function attachBillboard(character)
	if not character then return end
	task.wait(0.2)
	if localPlayer.Character ~= character then return end

	removeBillboard(character)
	local head = character:FindFirstChild("Head") or character:WaitForChild("Head", 5)
	if not head then return end

	local billboard = Instance.new("BillboardGui")
	billboard.Name = "JK7AntiBatBillboard"
	billboard.Adornee = head
	billboard.Size = UDim2.new(0, 220, 0, 52)
	billboard.StudsOffset = Vector3.new(0, 2.5, 0)
	billboard.AlwaysOnTop = true
	billboard.MaxDistance = 120
	billboard.Parent = head

	local container = Instance.new("Frame")
	container.BackgroundTransparency = 1
	container.Size = UDim2.new(1, 0, 1, 0)
	container.Parent = billboard

	local line1 = Instance.new("TextLabel")
	line1.BackgroundTransparency = 1
	line1.Size = UDim2.new(1, 0, 0, 26)
	line1.Position = UDim2.new(0, 0, 0, 0)
	line1.Font = Enum.Font.GothamBlack
	line1.TextSize = 16
	line1.TextColor3 = Color3.fromRGB(255, 255, 255)
	line1.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	line1.TextStrokeTransparency = 0.5
	line1.Text = "JK7 HUB Anti Bat"
	line1.Parent = container

	local line2 = Instance.new("TextLabel")
	line2.BackgroundTransparency = 1
	line2.Size = UDim2.new(1, 0, 0, 22)
	line2.Position = UDim2.new(0, 0, 0, 26)
	line2.Font = Enum.Font.GothamSemibold
	line2.TextSize = 13
	line2.TextColor3 = Color3.fromRGB(220, 220, 220)
	line2.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	line2.TextStrokeTransparency = 0.4
	line2.Text = "JK7 HUB"
	line2.Parent = container
end

if localPlayer.Character then
	task.spawn(attachBillboard, localPlayer.Character)
end
localPlayer.CharacterAdded:Connect(function(character)
	task.spawn(attachBillboard, character)
end)

local statusLabel = Instance.new("TextLabel")
statusLabel.Name = "Status"
statusLabel.BackgroundTransparency = 1
statusLabel.Size = UDim2.new(1, -28, 0, 18)
statusLabel.Position = UDim2.new(0, 14, 0, 44)
statusLabel.Font = Enum.Font.GothamSemibold
statusLabel.TextSize = 12
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.Text = "OFF"
statusLabel.TextColor3 = Color3.fromRGB(255, 90, 90)
statusLabel.Parent = mainFrame

local toggleBtn = Instance.new("TextButton")
toggleBtn.Name = "Toggle"
toggleBtn.Size = UDim2.new(1, -28, 0, 36)
toggleBtn.Position = UDim2.new(0, 14, 0, 68)
toggleBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
toggleBtn.Text = "TURN ON"
toggleBtn.TextColor3 = Color3.fromRGB(245, 245, 245)
toggleBtn.TextSize = 14
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.AutoButtonColor = false
toggleBtn.BorderSizePixel = 0
toggleBtn.Parent = mainFrame
Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(0, 10)

do
	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(200, 200, 200)
	stroke.Thickness = 1.4
	stroke.Transparency = 0.4
	stroke.Parent = toggleBtn
end

local function refreshToggleVisual()
	if _G.JK7AntiBatEnabled == true then
		statusLabel.Text = "ON"
		statusLabel.TextColor3 = Color3.fromRGB(160, 255, 160)
		toggleBtn.Text = "TURN OFF"
		toggleBtn.BackgroundColor3 = Color3.fromRGB(220, 220, 220)
		toggleBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
	else
		statusLabel.Text = "OFF"
		statusLabel.TextColor3 = Color3.fromRGB(255, 90, 90)
		toggleBtn.Text = "TURN ON"
		toggleBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
		toggleBtn.TextColor3 = Color3.fromRGB(245, 245, 245)
	end
end

toggleBtn.MouseButton1Click:Connect(function()
	setEnabled(not (_G.JK7AntiBatEnabled == true))
	refreshToggleVisual()
end)

local dragging = false
local dragStart = nil
local startPos  = nil

titleBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		dragging  = true
		dragStart = input.Position
		startPos  = mainFrame.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
		or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - dragStart
		mainFrame.Position = UDim2.new(
			startPos.X.Scale, startPos.X.Offset + delta.X,
			startPos.Y.Scale, startPos.Y.Offset + delta.Y
		)
	end
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.KeyCode == Enum.KeyCode.T then
		setEnabled(not (_G.JK7AntiBatEnabled == true))
		refreshToggleVisual()
	end
end)

refreshToggleVisual()
if _G.JK7AntiBatEnabled then
	enableSpike()
end

print("[JK7 HUB Anti Bat] Loaded | JK7 HUB | Keybind: T")