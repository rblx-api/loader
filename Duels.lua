-- LocalScript (положи в StarterPlayerScripts или StarterGui)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Stats = game:GetService("Stats")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

for _, name in ipairs({ "MirageAutoStealGui", "DesireccAutoStealGui" }) do
	local oldGui = playerGui:FindFirstChild(name)
	if oldGui then
		oldGui:Destroy()
	end
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MirageAutoStealGui"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

local FULL_SIZE = UDim2.fromOffset(205, 134)
local COLLAPSED_SIZE = UDim2.fromOffset(205, 64)

-- Внешняя рамка с водно-голубым градиентом
local outerStrokeFrame = Instance.new("Frame")
outerStrokeFrame.Name = "OuterFrame"
outerStrokeFrame.Size = FULL_SIZE
outerStrokeFrame.Position = UDim2.new(0.5, -102, 0.5, -67)
outerStrokeFrame.BackgroundColor3 = Color3.fromRGB(125, 211, 252)
outerStrokeFrame.BackgroundTransparency = 0.05
outerStrokeFrame.ClipsDescendants = true
outerStrokeFrame.BorderSizePixel = 0
outerStrokeFrame.Parent = screenGui

local outerCorner = Instance.new("UICorner")
outerCorner.CornerRadius = UDim.new(0, 14)
outerCorner.Parent = outerStrokeFrame

local outerGrad = Instance.new("UIGradient")
outerGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(186, 230, 253)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(56, 189, 248)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 116, 144)),
})
outerGrad.Rotation = 20
outerGrad.Parent = outerStrokeFrame

-- Внутренний контейнер (аквариум)
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(1, -4, 1, -4)
mainFrame.Position = UDim2.fromOffset(2, 2)
mainFrame.BackgroundColor3 = Color3.fromRGB(8, 36, 58)
mainFrame.BackgroundTransparency = 0.12
mainFrame.ClipsDescendants = true
mainFrame.BorderSizePixel = 0
mainFrame.Parent = outerStrokeFrame

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = mainFrame

-- Слой аквариума (жёстко обрезается по углам MainFrame)
local aquariumLayer = Instance.new("Frame")
aquariumLayer.Name = "AquariumLayer"
aquariumLayer.Size = UDim2.fromScale(1, 1)
aquariumLayer.BackgroundTransparency = 1
aquariumLayer.ClipsDescendants = true
aquariumLayer.ZIndex = 1
aquariumLayer.Parent = mainFrame

Instance.new("UICorner", aquariumLayer).CornerRadius = UDim.new(0, 12)

local waterBg = Instance.new("Frame")
waterBg.Size = UDim2.fromScale(1, 1)
waterBg.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
waterBg.BackgroundTransparency = 0.62
waterBg.BorderSizePixel = 0
waterBg.ZIndex = 1
waterBg.Parent = aquariumLayer

local waterGrad = Instance.new("UIGradient")
waterGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(56, 189, 248)),
	ColorSequenceKeypoint.new(0.55, Color3.fromRGB(14, 116, 144)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(6, 38, 64)),
})
waterGrad.Rotation = 90
waterGrad.Parent = waterBg

-- Волновая линия внутри верхнего края (не выходит за углы)
local surfaceWave = Instance.new("Frame")
surfaceWave.Size = UDim2.new(1, -16, 0, 5)
surfaceWave.Position = UDim2.fromOffset(8, 2)
surfaceWave.BackgroundColor3 = Color3.fromRGB(186, 230, 253)
surfaceWave.BackgroundTransparency = 0.78
surfaceWave.BorderSizePixel = 0
surfaceWave.ZIndex = 2
surfaceWave.Parent = aquariumLayer
Instance.new("UICorner", surfaceWave).CornerRadius = UDim.new(1, 0)

-- Дно аквариума
local sandFloor = Instance.new("Frame")
sandFloor.Size = UDim2.new(1, -12, 0, 6)
sandFloor.Position = UDim2.new(0, 6, 1, -8)
sandFloor.BackgroundColor3 = Color3.fromRGB(103, 232, 249)
sandFloor.BackgroundTransparency = 0.85
sandFloor.BorderSizePixel = 0
sandFloor.ZIndex = 2
sandFloor.Parent = aquariumLayer
Instance.new("UICorner", sandFloor).CornerRadius = UDim.new(1, 0)

-- Пузырьки
local bubbles = {}
for i = 1, 7 do
	local size = math.random(3, 6)
	local b = Instance.new("Frame")
	b.Size = UDim2.fromOffset(size, size)
	b.Position = UDim2.fromOffset(math.random(14, 178), math.random(16, 108))
	b.BackgroundColor3 = Color3.fromRGB(224, 247, 255)
	b.BackgroundTransparency = 0.55
	b.BorderSizePixel = 0
	b.ZIndex = 2
	b.Parent = aquariumLayer
	Instance.new("UICorner", b).CornerRadius = UDim.new(1, 0)

	table.insert(bubbles, {
		frame = b,
		size = size,
		speed = math.random(10, 22),
		phase = math.random() * math.pi * 2,
		baseX = b.Position.X.Offset,
	})
end

-- Рыбки
local fishes = {}
local fishColors = {
	Color3.fromRGB(125, 211, 252),
	Color3.fromRGB(165, 243, 252),
	Color3.fromRGB(56, 189, 248),
}
for i = 1, 3 do
	local fish = Instance.new("Frame")
	fish.Size = UDim2.fromOffset(10, 5)
	fish.Position = UDim2.fromOffset(math.random(18, 156), math.random(34, 96))
	fish.BackgroundColor3 = fishColors[i]
	fish.BackgroundTransparency = 0.35
	fish.BorderSizePixel = 0
	fish.ZIndex = 3
	fish.Parent = aquariumLayer
	Instance.new("UICorner", fish).CornerRadius = UDim.new(1, 0)

	local tail = Instance.new("Frame")
	tail.Size = UDim2.fromOffset(4, 4)
	tail.Position = UDim2.fromOffset(-3, 0.5)
	tail.BackgroundColor3 = fishColors[i]
	tail.BackgroundTransparency = 0.4
	tail.BorderSizePixel = 0
	tail.Parent = fish
	Instance.new("UICorner", tail).CornerRadius = UDim.new(0, 2)

	table.insert(fishes, {
		frame = fish,
		dir = (i % 2 == 0) and -1 or 1,
		speed = math.random(14, 24),
		baseY = fish.Position.Y.Offset,
		phase = i * 1.7,
	})
end

-- Слой интерфейса поверх аквариума
local uiLayer = Instance.new("Frame")
uiLayer.Name = "UILayer"
uiLayer.Size = UDim2.fromScale(1, 1)
uiLayer.BackgroundTransparency = 1
uiLayer.ClipsDescendants = true
uiLayer.ZIndex = 5
uiLayer.Parent = mainFrame

Instance.new("UICorner", uiLayer).CornerRadius = UDim.new(0, 12)

local padding = Instance.new("UIPadding")
padding.PaddingTop = UDim.new(0, 8)
padding.PaddingBottom = UDim.new(0, 8)
padding.PaddingLeft = UDim.new(0, 11)
padding.PaddingRight = UDim.new(0, 11)
padding.Parent = uiLayer

-- Шапка
local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 26)
header.BackgroundTransparency = 1
header.ZIndex = 6
header.Parent = uiLayer

local statusToggleBtn = Instance.new("TextButton")
statusToggleBtn.Name = "StatusToggle"
statusToggleBtn.Size = UDim2.fromOffset(14, 14)
statusToggleBtn.Position = UDim2.new(0, -2, 0.5, -7)
statusToggleBtn.BackgroundTransparency = 1
statusToggleBtn.Text = ""
statusToggleBtn.ZIndex = 8
statusToggleBtn.Parent = header

local statusDot = Instance.new("Frame")
statusDot.Size = UDim2.fromOffset(9, 9)
statusDot.Position = UDim2.fromOffset(2, 2)
statusDot.BackgroundColor3 = Color3.fromRGB(71, 102, 126)
statusDot.BorderSizePixel = 0
statusDot.ZIndex = 7
statusDot.Parent = statusToggleBtn
Instance.new("UICorner", statusDot).CornerRadius = UDim.new(1, 0)

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -40, 0, 15)
titleLabel.Position = UDim2.fromOffset(15, -1)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "mirage"
titleLabel.TextColor3 = Color3.fromRGB(224, 247, 255)
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 14
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.ZIndex = 6
titleLabel.Parent = header

local subLabel = Instance.new("TextLabel")
subLabel.Size = UDim2.new(1, -40, 0, 10)
subLabel.Position = UDim2.fromOffset(15, 14)
subLabel.BackgroundTransparency = 1
subLabel.Text = "STEAL MIRAGE"
subLabel.TextColor3 = Color3.fromRGB(165, 243, 252)
subLabel.Font = Enum.Font.GothamBold
subLabel.TextSize = 7
subLabel.TextXAlignment = Enum.TextXAlignment.Left
subLabel.ZIndex = 6
subLabel.Parent = header

-- Кнопка сворачивания (- / +)
local collapseBtn = Instance.new("TextButton")
collapseBtn.Name = "CollapseButton"
collapseBtn.Size = UDim2.fromOffset(20, 20)
collapseBtn.Position = UDim2.new(1, -20, 0, 3)
collapseBtn.BackgroundColor3 = Color3.fromRGB(14, 70, 105)
collapseBtn.BackgroundTransparency = 0.25
collapseBtn.Text = "−"
collapseBtn.TextColor3 = Color3.fromRGB(224, 247, 255)
collapseBtn.Font = Enum.Font.GothamBold
collapseBtn.TextSize = 13
collapseBtn.ZIndex = 7
collapseBtn.Parent = header
Instance.new("UICorner", collapseBtn).CornerRadius = UDim.new(0, 5)

-- Разделитель
local divider = Instance.new("Frame")
divider.Name = "CleanDivider"
divider.Size = UDim2.new(1, 0, 0, 1)
divider.Position = UDim2.fromOffset(0, 32)
divider.BackgroundColor3 = Color3.fromRGB(125, 211, 252)
divider.BackgroundTransparency = 0.45
divider.BorderSizePixel = 0
divider.ZIndex = 6
divider.Parent = uiLayer

-- Полоска стила (видна в свёрнутом состоянии)
local collapsedStealFrame = Instance.new("Frame")
collapsedStealFrame.Name = "CollapsedStealBar"
collapsedStealFrame.Size = UDim2.new(1, 0, 0, 18)
collapsedStealFrame.Position = UDim2.fromOffset(0, 30)
collapsedStealFrame.BackgroundTransparency = 1
collapsedStealFrame.Visible = false
collapsedStealFrame.ZIndex = 7
collapsedStealFrame.Parent = uiLayer

local stealTextLabel = Instance.new("TextLabel")
stealTextLabel.Size = UDim2.new(0.6, 0, 0, 8)
stealTextLabel.Position = UDim2.fromOffset(0, 0)
stealTextLabel.BackgroundTransparency = 1
stealTextLabel.Text = "STEAL"
stealTextLabel.TextColor3 = Color3.fromRGB(186, 230, 253)
stealTextLabel.Font = Enum.Font.GothamBold
stealTextLabel.TextSize = 7
stealTextLabel.TextXAlignment = Enum.TextXAlignment.Left
stealTextLabel.ZIndex = 8
stealTextLabel.Parent = collapsedStealFrame

local stealPercentLabel = Instance.new("TextLabel")
stealPercentLabel.Size = UDim2.new(0.4, 0, 0, 8)
stealPercentLabel.Position = UDim2.new(0.6, 0, 0, 0)
stealPercentLabel.BackgroundTransparency = 1
stealPercentLabel.Text = "0%"
stealPercentLabel.TextColor3 = Color3.fromRGB(125, 211, 252)
stealPercentLabel.Font = Enum.Font.GothamBold
stealPercentLabel.TextSize = 7
stealPercentLabel.TextXAlignment = Enum.TextXAlignment.Right
stealPercentLabel.ZIndex = 8
stealPercentLabel.Parent = collapsedStealFrame

local stealTrack = Instance.new("Frame")
stealTrack.Size = UDim2.new(1, 0, 0, 7)
stealTrack.Position = UDim2.fromOffset(0, 10)
stealTrack.BackgroundColor3 = Color3.fromRGB(8, 36, 58)
stealTrack.BackgroundTransparency = 0.25
stealTrack.BorderSizePixel = 0
stealTrack.ZIndex = 8
stealTrack.Parent = collapsedStealFrame
Instance.new("UICorner", stealTrack).CornerRadius = UDim.new(1, 0)

local stealFill = Instance.new("Frame")
stealFill.Size = UDim2.new(0, 0, 1, 0)
stealFill.BackgroundColor3 = Color3.fromRGB(56, 239, 214)
stealFill.BorderSizePixel = 0
stealFill.ZIndex = 9
stealFill.Parent = stealTrack
Instance.new("UICorner", stealFill).CornerRadius = UDim.new(1, 0)

-- Контейнер содержимого
local contentFrame = Instance.new("Frame")
contentFrame.Name = "Content"
contentFrame.Size = UDim2.new(1, 0, 1, -38)
contentFrame.Position = UDim2.fromOffset(0, 38)
contentFrame.BackgroundTransparency = 1
contentFrame.ZIndex = 6
contentFrame.Parent = uiLayer

-- radius + %
local radiusLabel = Instance.new("TextLabel")
radiusLabel.Size = UDim2.new(0.6, 0, 0, 12)
radiusLabel.Position = UDim2.fromOffset(0, 1)
radiusLabel.BackgroundTransparency = 1
radiusLabel.Text = "radius 61"
radiusLabel.TextColor3 = Color3.fromRGB(186, 230, 253)
radiusLabel.Font = Enum.Font.GothamMedium
radiusLabel.TextSize = 10
radiusLabel.TextXAlignment = Enum.TextXAlignment.Left
radiusLabel.ZIndex = 7
radiusLabel.Parent = contentFrame

local percentLabel = Instance.new("TextLabel")
percentLabel.Size = UDim2.new(0.4, 0, 0, 12)
percentLabel.Position = UDim2.new(0.6, 0, 0, 1)
percentLabel.BackgroundTransparency = 1
percentLabel.Text = "71%"
percentLabel.TextColor3 = Color3.fromRGB(125, 211, 252)
percentLabel.Font = Enum.Font.GothamBold
percentLabel.TextSize = 10
percentLabel.TextXAlignment = Enum.TextXAlignment.Right
percentLabel.ZIndex = 7
percentLabel.Parent = contentFrame

-- Полностью пустая полоса слайдера
local sliderTrack = Instance.new("Frame")
sliderTrack.Size = UDim2.new(1, 0, 0, 8)
sliderTrack.Position = UDim2.fromOffset(0, 16)
sliderTrack.BackgroundColor3 = Color3.fromRGB(12, 48, 76)
sliderTrack.BackgroundTransparency = 0.25
sliderTrack.BorderSizePixel = 0
sliderTrack.ZIndex = 7
sliderTrack.Parent = contentFrame
Instance.new("UICorner", sliderTrack).CornerRadius = UDim.new(1, 0)

-- Строка V1 / V2 + FPS + ms
local metaRow = Instance.new("Frame")
metaRow.Size = UDim2.new(1, 0, 0, 18)
metaRow.Position = UDim2.fromOffset(0, 31)
metaRow.BackgroundTransparency = 1
metaRow.ZIndex = 7
metaRow.Parent = contentFrame

local v1Btn = Instance.new("TextButton")
v1Btn.Name = "V1Button"
v1Btn.Size = UDim2.fromOffset(26, 18)
v1Btn.Position = UDim2.fromOffset(0, 0)
v1Btn.BackgroundColor3 = Color3.fromRGB(56, 189, 248)
v1Btn.Text = "V1"
v1Btn.TextColor3 = Color3.fromRGB(6, 24, 40)
v1Btn.Font = Enum.Font.GothamBold
v1Btn.TextSize = 9
v1Btn.ZIndex = 8
v1Btn.Parent = metaRow
Instance.new("UICorner", v1Btn).CornerRadius = UDim.new(0, 5)

local v2Btn = Instance.new("TextButton")
v2Btn.Name = "V2Button"
v2Btn.Size = UDim2.fromOffset(26, 18)
v2Btn.Position = UDim2.fromOffset(30, 0)
v2Btn.BackgroundColor3 = Color3.fromRGB(14, 58, 88)
v2Btn.Text = "V2"
v2Btn.TextColor3 = Color3.fromRGB(186, 230, 253)
v2Btn.Font = Enum.Font.GothamBold
v2Btn.TextSize = 9
v2Btn.ZIndex = 8
v2Btn.Parent = metaRow
Instance.new("UICorner", v2Btn).CornerRadius = UDim.new(0, 5)

local fpsLabel = Instance.new("TextLabel")
fpsLabel.Size = UDim2.fromOffset(58, 18)
fpsLabel.Position = UDim2.fromOffset(62, 0)
fpsLabel.BackgroundTransparency = 1
fpsLabel.Text = "FPS 60"
fpsLabel.TextColor3 = Color3.fromRGB(186, 230, 253)
fpsLabel.Font = Enum.Font.GothamMedium
fpsLabel.TextSize = 9
fpsLabel.TextXAlignment = Enum.TextXAlignment.Left
fpsLabel.ZIndex = 8
fpsLabel.Parent = metaRow

local pingLabel = Instance.new("TextLabel")
pingLabel.Size = UDim2.new(1, -122, 1, 0)
pingLabel.Position = UDim2.fromOffset(122, 0)
pingLabel.BackgroundTransparency = 1
pingLabel.Text = "0 ms"
pingLabel.TextColor3 = Color3.fromRGB(186, 230, 253)
pingLabel.Font = Enum.Font.GothamMedium
pingLabel.TextSize = 9
pingLabel.TextXAlignment = Enum.TextXAlignment.Right
pingLabel.ZIndex = 8
pingLabel.Parent = metaRow

-- Нижняя кнопка включить / выключить авто-стил
local powerBtn = Instance.new("TextButton")
powerBtn.Name = "PowerButton"
powerBtn.Size = UDim2.new(1, 0, 0, 22)
powerBtn.Position = UDim2.new(0, 0, 1, -22)
powerBtn.BackgroundColor3 = Color3.fromRGB(14, 70, 105)
powerBtn.Text = "AUTO STEAL: OFF"
powerBtn.TextColor3 = Color3.fromRGB(224, 247, 255)
powerBtn.Font = Enum.Font.GothamBold
powerBtn.TextSize = 9
powerBtn.AutoButtonColor = false
powerBtn.ZIndex = 8
powerBtn.Parent = contentFrame
Instance.new("UICorner", powerBtn).CornerRadius = UDim.new(0, 6)

-- ==================== ЛОГИКА АВТО-СТИЛА ====================
local State = {
	AutoStealEnabled = false,
	StealRadius = 61,
	StealDuration = 1.3,
	Mode = "V1",
	TriggerRadius = 14,
	Data = {},
}

local isStealing = false
local heartbeatConn = nil

local function setStealProgress(ratio)
	ratio = math.clamp(ratio, 0, 1)
	stealFill.Size = UDim2.new(ratio, 0, 1, 0)
	stealPercentLabel.Text = tostring(math.floor(ratio * 100)) .. "%"
end

local function isOwnPlot(plotName)
	local plots = workspace:FindFirstChild("Plots")
	if not plots then return false end

	local plot = plots:FindFirstChild(plotName)
	if not plot then return false end

	local plotSign = plot:FindFirstChild("PlotSign")
	local yourBase = plotSign and plotSign:FindFirstChild("YourBase")
	if yourBase and yourBase:IsA("BillboardGui") then
		return yourBase.Enabled == true
	end
	return false
end

local function findNearestStealPrompt()
	local character = player.Character
	local hrp = character and character:FindFirstChild("HumanoidRootPart")
	if not hrp then return nil, nil end

	local plots = workspace:FindFirstChild("Plots")
	if not plots then return nil, nil end

	local bestPrompt = nil
	local bestName = nil
	local bestDist = math.huge

	for _, plot in ipairs(plots:GetChildren()) do
		if not isOwnPlot(plot.Name) then
			local animalPodiums = plot:FindFirstChild("AnimalPodiums")
			if animalPodiums then
				for _, podium in ipairs(animalPodiums:GetChildren()) do
					pcall(function()
						local base = podium:FindFirstChild("Base")
						local spawnPart = base and base:FindFirstChild("Spawn")
						if spawnPart then
							local dist = (spawnPart.Position - hrp.Position).Magnitude
							local triggerRadius = State.Mode == "V2" and State.TriggerRadius or State.StealRadius

							if dist < bestDist and dist <= triggerRadius then
								local attachment = spawnPart:FindFirstChild("PromptAttachment")
								if attachment then
									for _, child in ipairs(attachment:GetChildren()) do
										if child:IsA("ProximityPrompt")
											and child.ActionText
											and string.find(child.ActionText, "Steal") then
											bestPrompt = child
											bestName = podium.Name
											bestDist = dist
											break
										end
									end
								end
							end
						end
					end)
				end
			end
		end
	end

	return bestPrompt, bestName
end

local function executeSteal(prompt, podiumName)
	if isStealing or not prompt then return end

	if not State.Data[prompt] then
		State.Data[prompt] = { hold = {}, trigger = {}, ready = true }
		pcall(function()
			if getconnections then
				for _, conn in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
					if conn.Function then
						table.insert(State.Data[prompt].hold, conn.Function)
					end
				end
				for _, conn in ipairs(getconnections(prompt.Triggered)) do
					if conn.Function then
						table.insert(State.Data[prompt].trigger, conn.Function)
					end
				end
			end
		end)
	end

	local entry = State.Data[prompt]
	if not entry.ready then return end

	entry.ready = false
	isStealing = true
	setStealProgress(0)

	task.spawn(function()
		for _, fn in ipairs(entry.hold) do
			task.spawn(fn)
		end

		local startTick = tick()
		local stealDuration = State.StealDuration

		while isStealing and State.AutoStealEnabled do
			local elapsed = tick() - startTick
			if elapsed >= 0.96 then
				break
			end
			setStealProgress(math.clamp(elapsed / stealDuration, 0, 1))

			if not prompt.Parent or not prompt.Parent.Parent then
				break
			end

			local char = player.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			if hrp and (hrp.Position - prompt.Parent.Parent.Position).Magnitude > State.StealRadius then
				break
			end

			task.wait()
		end

		local stageRatio = State.Mode == "V2" and 0.8 or math.clamp(0.96 / stealDuration, 0, 1)
		setStealProgress(stageRatio)

		local waitLimit = math.max(2.03 - math.max(stealDuration - 0.96, 0), 0.05)
		local waitStart = tick()

		while isStealing and State.AutoStealEnabled do
			if tick() - waitStart >= waitLimit then
				setStealProgress(0)
				entry.ready = true
				isStealing = false
				task.wait()
				local nextPrompt, nextName = findNearestStealPrompt()
				if nextPrompt then
					executeSteal(nextPrompt, nextName)
				end
				return
			end

			if not prompt.Parent or not prompt.Parent.Parent then
				break
			end

			local char = player.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			if hrp then
				local dist = (hrp.Position - prompt.Parent.Parent.Position).Magnitude
				if dist <= 9 then
					local finishStart = tick()
					local finishDuration = math.max(stealDuration - 0.96, 0.05)

					while isStealing and State.AutoStealEnabled do
						local progress = math.clamp((tick() - finishStart) / finishDuration, 0, 1)
						setStealProgress(stageRatio + progress * (1 - stageRatio))

						if progress >= 1 then
							pcall(function()
								for _, fn in ipairs(entry.trigger) do
									task.spawn(fn)
								end
								local remote = ReplicatedStorage:FindFirstChild("StealAnimal")
								if remote and podiumName then
									remote:FireServer(podiumName)
								end
								if prompt and fireproximityprompt then
									fireproximityprompt(prompt)
								elseif prompt and prompt.Fire then
									prompt:Fire()
								end
							end)
							break
						end
						task.wait()
					end
					break
				elseif dist > State.StealRadius then
					break
				end
			end

			task.wait()
		end

		setStealProgress(0)
		isStealing = false
		entry.ready = true
	end)
end

local function startAutoStealLoop()
	if heartbeatConn then return end
	heartbeatConn = RunService.Heartbeat:Connect(function()
		if not State.AutoStealEnabled or isStealing then return end
		local prompt, name = findNearestStealPrompt()
		if prompt then
			executeSteal(prompt, name)
		end
	end)
end

local function stopAutoStealLoop()
	if heartbeatConn then
		heartbeatConn:Disconnect()
		heartbeatConn = nil
	end
	isStealing = false
	setStealProgress(0)
end

-- ==================== UI ВЗАИМОДЕЙСТВИЕ ====================
local MIN_RADIUS = 10
local MAX_RADIUS = 86
local isCollapsed = false

local function updatePowerUI()
	local enabled = State.AutoStealEnabled
	statusDot.BackgroundColor3 = enabled and Color3.fromRGB(56, 239, 214) or Color3.fromRGB(71, 102, 126)
	powerBtn.Text = enabled and "AUTO STEAL: ON" or "AUTO STEAL: OFF"
	powerBtn.BackgroundColor3 = enabled and Color3.fromRGB(14, 165, 233) or Color3.fromRGB(14, 70, 105)
	powerBtn.TextColor3 = enabled and Color3.fromRGB(6, 24, 40) or Color3.fromRGB(224, 247, 255)
end

local function setAutoSteal(enabled)
	State.AutoStealEnabled = enabled
	updatePowerUI()
	if enabled then
		startAutoStealLoop()
	else
		stopAutoStealLoop()
	end
end

local function setMode(mode)
	if mode ~= "V1" and mode ~= "V2" then return end
	State.Mode = mode

	if mode == "V1" then
		v1Btn.BackgroundColor3 = Color3.fromRGB(56, 189, 248)
		v1Btn.TextColor3 = Color3.fromRGB(6, 24, 40)
		v2Btn.BackgroundColor3 = Color3.fromRGB(14, 58, 88)
		v2Btn.TextColor3 = Color3.fromRGB(186, 230, 253)
	else
		v2Btn.BackgroundColor3 = Color3.fromRGB(34, 211, 238)
		v2Btn.TextColor3 = Color3.fromRGB(6, 24, 40)
		v1Btn.BackgroundColor3 = Color3.fromRGB(14, 58, 88)
		v1Btn.TextColor3 = Color3.fromRGB(186, 230, 253)
	end
end

local function setPercent(pct)
	pct = math.clamp(pct, 0, 1)
	local radius = math.round(MIN_RADIUS + (MAX_RADIUS - MIN_RADIUS) * pct)
	local percentInt = math.round(pct * 100)

	State.StealRadius = radius
	radiusLabel.Text = "radius " .. tostring(radius)
	percentLabel.Text = tostring(percentInt) .. "%"
end

local function setCollapsed(state)
	isCollapsed = state
	contentFrame.Visible = not state
	divider.Visible = not state
	collapsedStealFrame.Visible = state
	outerStrokeFrame.Size = state and COLLAPSED_SIZE or FULL_SIZE
	collapseBtn.Text = state and "+" or "−"
end

powerBtn.MouseButton1Click:Connect(function()
	setAutoSteal(not State.AutoStealEnabled)
end)

statusToggleBtn.MouseButton1Click:Connect(function()
	setAutoSteal(not State.AutoStealEnabled)
end)

v1Btn.MouseButton1Click:Connect(function()
	setMode("V1")
end)

v2Btn.MouseButton1Click:Connect(function()
	setMode("V2")
end)

collapseBtn.MouseButton1Click:Connect(function()
	setCollapsed(not isCollapsed)
end)

-- Слайдер радиуса (полоса остаётся пустой)
local draggingSlider = false
local function updateSliderFromInput(input)
	local absPos = sliderTrack.AbsolutePosition.X
	local absSize = math.max(sliderTrack.AbsoluteSize.X, 1)
	setPercent((input.Position.X - absPos) / absSize)
end

sliderTrack.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingSlider = true
		updateSliderFromInput(input)
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if draggingSlider and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		updateSliderFromInput(input)
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingSlider = false
	end
end)

-- Перетаскивание окна
local draggingWindow = false
local dragStart, startPos

outerStrokeFrame.InputBegan:Connect(function(input)
	if draggingSlider then return end
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingWindow = true
		dragStart = input.Position
		startPos = outerStrokeFrame.Position
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if draggingWindow and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - dragStart
		outerStrokeFrame.Position = UDim2.new(
			startPos.X.Scale, startPos.X.Offset + delta.X,
			startPos.Y.Scale, startPos.Y.Offset + delta.Y
		)
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingWindow = false
	end
end)

-- Клавиша U: включить/выключить авто-стил
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.KeyCode == Enum.KeyCode.U then
		setAutoSteal(not State.AutoStealEnabled)
	end
end)

-- Анимация аквариума + FPS и Ping
local frames = 0
local elapsed = 0
local clock = 0

RunService.RenderStepped:Connect(function(dt)
	clock += dt

	local w = math.max(mainFrame.AbsoluteSize.X, 120)
	local h = math.max(mainFrame.AbsoluteSize.Y, 44)

	-- Волна в пределах верхнего края
	surfaceWave.Position = UDim2.fromOffset(8 + math.sin(clock * 2.2) * 4, 2 + math.cos(clock * 3.1) * 0.8)

	-- Пузырьки строго внутри аквариума
	for _, b in ipairs(bubbles) do
		local y = b.frame.Position.Y.Offset - b.speed * dt
		if y < 10 then
			y = h - b.size - 10
		end
		local x = math.clamp(b.baseX + math.sin(clock * 3 + b.phase) * 2, 10, w - b.size - 10)
		b.frame.Position = UDim2.fromOffset(x, y)
	end

	-- Рыбки строго внутри аквариума
	for _, f in ipairs(fishes) do
		local x = f.frame.Position.X.Offset + f.dir * f.speed * dt
		if x > w - 20 then
			f.dir = -1
			x = w - 20
		elseif x < 14 then
			f.dir = 1
			x = 14
		end
		local y = math.clamp(f.baseY + math.sin(clock * 2.4 + f.phase) * 2.5, 22, h - 18)
		f.frame.Position = UDim2.fromOffset(x, y)
	end

	frames += 1
	elapsed += dt
	if elapsed >= 0.5 then
		fpsLabel.Text = "FPS " .. tostring(math.round(frames / elapsed))
		frames = 0
		elapsed = 0

		local pingItem = Stats.Network.ServerStatsItem:FindFirstChild("Data Ping")
		if pingItem then
			pingLabel.Text = tostring(math.round(pingItem:GetValue())) .. " ms"
		end
	end
end)

-- Стартовые значения
setMode("V1")
setPercent((61 - MIN_RADIUS) / (MAX_RADIUS - MIN_RADIUS))
updatePowerUI()
setStealProgress(0)