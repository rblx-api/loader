-- MIRAGE AUTO STEAL — V2 half-style + фото-фон + водяной декор (файл < 70 КБ)
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local LP = Players.LocalPlayer

local GUI_NAME = "MirageAutoSteal"
local WIDTH, HEIGHT = 310, 66
local MIN_SCALE, MAX_SCALE, SCALE_STEP = 0.6, 1.6, 0.1

local BLACK = Color3.fromRGB(0, 0, 0)
local PANEL = Color3.fromRGB(14, 14, 14)
local GREY = Color3.fromRGB(130, 130, 130)
local WHITE = Color3.fromRGB(255, 255, 255)

local parent
if typeof(gethui) == "function" then
	parent = gethui()
else
	local ok, coreGui = pcall(function()
		local service = game:GetService("CoreGui")
		local probe = Instance.new("Folder")
		probe.Parent = service
		probe:Destroy()
		return service
	end)
	parent = ok and coreGui or LP:WaitForChild("PlayerGui")
end

local old = parent:FindFirstChild(GUI_NAME)
if old then old:Destroy() end

local function create(className, props, children)
	local object = Instance.new(className)
	for key, value in pairs(props) do object[key] = value end
	for _, child in ipairs(children or {}) do child.Parent = object end
	return object
end

local function corner(radius)
	return create("UICorner", { CornerRadius = UDim.new(0, radius) })
end

local function stroke(color, thickness)
	return create("UIStroke", {
		Color = color,
		Thickness = thickness,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	})
end

local gui = create("ScreenGui", {
	Name = GUI_NAME,
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	DisplayOrder = 100,
})

local main = create("Frame", {
	Parent = gui,
	Active = true,
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 60),
	Size = UDim2.fromOffset(WIDTH, HEIGHT),
	BackgroundColor3 = PANEL,
	BackgroundTransparency = 0.27, -- прозрачность +27%
}, { corner(10), stroke(GREY, 1.5) })

local scale = create("UIScale", { Parent = main })

-- ═══ ФОН: фото (base64 → файл → getcustomasset) ═══
-- base64 decoder (pure Lua)
local __b64chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'
local __b64tab = {}
for __i = 1, #__b64chars do __b64tab[__b64chars:sub(__i,__i)] = __i - 1 end
local function __b64decode(data)
	data = data:gsub('[^'..__b64chars..'=]', '')
	return (data:gsub('.', function(x)
		if x == '=' then return '' end
		local r, f = '', (__b64tab[x] or 0)
		for i = 6, 1, -1 do r = r .. (f % 2^i - f % 2^(i-1) > 0 and '1' or '0') end
		return r
	end):gsub('%d%d%d?%d?%d?%d?%d?%d?', function(x)
		if #x ~= 8 then return '' end
		local c = 0
		for i = 1, 8 do c = c + (x:sub(i,i) == '1' and 2^(8-i) or 0) end
		return string.char(c)
	end))
end

local BG_B64 = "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"

local bgImage = create("ImageLabel", {
	Parent = main,
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	ImageTransparency = 0.2,
	ScaleType = Enum.ScaleType.Crop,
	ZIndex = 0,
}, { corner(10) })
do
	local BG_PATH = "mirage_auto_steal_bg.jpg"
	if typeof(writefile) == "function" and typeof(getcustomasset) == "function" then
		pcall(function()
			writefile(BG_PATH, __b64decode(BG_B64))
			bgImage.Image = getcustomasset(BG_PATH)
		end)
	end
end

create("TextLabel", {
	Parent = main,
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(9, 5),
	Size = UDim2.fromOffset(104, 30),
	Font = Enum.Font.GothamBlack,
	Text = "MIRAGE\nAUTO STEAL",
	TextColor3 = WHITE,
	TextSize = 13,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextStrokeTransparency = 0.6,
})

local function button(text, x, width)
	return create("TextButton", {
		Parent = main,
		Position = UDim2.fromOffset(x, 7),
		Size = UDim2.fromOffset(width, 26),
		BackgroundColor3 = BLACK,
		BackgroundTransparency = 0.35,
		AutoButtonColor = false,
		Font = Enum.Font.GothamBlack,
		Text = text,
		TextColor3 = WHITE,
		TextSize = 13,
	}, { corner(7), stroke(GREY, 1.5) })
end

local toggle = button("ON", 109, 34)
local v1 = button("V1", 147, 22)
local v2 = button("V2", 172, 22)
local v3 = button("V3", 197, 22)
local minus = button("-", 222, 22)
local plus = button("+", 246, 22)
local lock = button("", 270, 26)

local shackleClip = create("Frame", {
	Parent = lock,
	BackgroundTransparency = 1,
	Size = UDim2.fromOffset(26, 12),
	ClipsDescendants = true,
})
local shackle = create("Frame", {
	Parent = shackleClip,
	BackgroundTransparency = 1,
	Size = UDim2.fromOffset(8, 11),
	ZIndex = 1,
}, {
	corner(4),
	create("UIStroke", { Color = WHITE, Thickness = 2 }),
})
create("Frame", {
	Parent = lock,
	BackgroundColor3 = WHITE,
	BorderSizePixel = 0,
	Position = UDim2.fromOffset(7, 12),
	Size = UDim2.fromOffset(12, 9),
	ZIndex = 2,
}, { corner(2) })

local bar = create("Frame", {
	Parent = main,
	Position = UDim2.fromOffset(9, 40),
	Size = UDim2.fromOffset(WIDTH - 18, 18),
	BackgroundColor3 = BLACK,
	BackgroundTransparency = 0.35,
}, { corner(6), stroke(GREY, 1.5) })

local fill = create("Frame", {
	Parent = bar,
	Position = UDim2.fromOffset(3, 3),
	Size = UDim2.new(0, 0, 1, -6),
	BackgroundColor3 = WHITE,
	BackgroundTransparency = 0.15,
	BorderSizePixel = 0,
	Visible = false,
}, { corner(3) })

-- ── steal state ─────────────────────────────────────────────────────────
local Steal = {
	AutoStealEnabled = true,
	StealRadius = 61,
	StealDuration = 1.3,
	StealDelay = 0.25,
	Mode = "V1",
	TriggerRadius = 14,
	Data = {},
	HalfStealRadius = 55,
	HalfFireRange = 10,
	HalfHoldMin = 1.3,
	HalfHoldMax = 2.6,
	HalfEntryDelay = 0.3,
}
local V3 = {
	StealRadius = 55,
	StealDuration = 0.2,
	HalfFireRange = 10,
	HalfHoldMin = 1.3,
	HalfHoldMax = 2.6,
	HalfEntryDelay = 0.1,
}
local stealStartTime = nil
local isStealing = false
local autoGrabSetDelayRadius = 9
local autoGrabStopTime = 0.96
local autoGrabStopEnabled = true
local Conns = { autoSteal = nil }
local locked = false
local connections = {}

local function setProgress(alpha)
	if type(alpha) ~= "number" or alpha ~= alpha then return end
	alpha = math.clamp(alpha, 0, 1)
	fill.Visible = Steal.AutoStealEnabled and alpha > 0
	fill.Size = UDim2.new(alpha, -6 * alpha, 1, -6)
end

local progressFill = { Size = UDim2.new(0, 0, 1, 0) }
local progressPct = { Text = "0%" }
do
	local mtFill = {
		__newindex = function(_, k, v)
			if k == "Size" and typeof(v) == "UDim2" then setProgress(v.X.Scale) end
		end,
		__index = function(_, k)
			if k == "Size" then return UDim2.new(0, 0, 1, 0) end
			return nil
		end,
	}
	progressFill = setmetatable({}, mtFill)
	local mtPct = {
		__newindex = function(_, k, v)
			if k == "Text" and type(v) == "string" then
				local n = tonumber((v:gsub("%%", "")))
				if n then setProgress(n / 100) end
			end
		end,
		__index = function() return "0%" end,
	}
	progressPct = setmetatable({}, mtPct)
end

local function paint(target, active)
	target.BackgroundColor3 = active and WHITE or BLACK
	target.TextColor3 = active and BLACK or WHITE
end

local function refresh()
	toggle.Text = Steal.AutoStealEnabled and "ON" or "OFF"
	paint(toggle, Steal.AutoStealEnabled)
	paint(v1, Steal.Mode == "V1")
	paint(v2, Steal.Mode == "V2")
	paint(v3, Steal.Mode == "V3")
	shackle.Position = locked and UDim2.fromOffset(9, 5) or UDim2.fromOffset(3, 3)
	if not Steal.AutoStealEnabled then setProgress(0) end
end

local function stopAutoSteal()
	if Conns.autoSteal then
		Conns.autoSteal:Disconnect()
		Conns.autoSteal = nil
	end
	isStealing = false
	setProgress(0)
end

local function isMyPlotByName(plotName)
	local plots = workspace:FindFirstChild("Plots")
	if not plots then return false end
	local plot = plots:FindFirstChild(plotName)
	if not plot then return false end
	local sign = plot:FindFirstChild("PlotSign")
	if sign then
		local yb = sign:FindFirstChild("YourBase")
		if yb and yb:IsA("BillboardGui") then
			return yb.Enabled == true
		end
	end
	return false
end

local function _promptDist(prompt)
	local char = LP.Character
	if not char then return math.huge end
	local root = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
	if not root then return math.huge end
	local part = prompt.Parent
	if part and part:IsA("Attachment") then part = part.Parent end
	if part and part:IsA("BasePart") then return (part.Position - root.Position).Magnitude end
	local ok, cf = pcall(function() return prompt.Parent and prompt.Parent.WorldPosition end)
	if ok and cf then return (cf - root.Position).Magnitude end
	return math.huge
end

local function findNearestPrompt()
	local char = LP.Character
	if not char then return nil, nil end
	local root = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
	if not root then return nil, nil end
	local plots = workspace:FindFirstChild("Plots")
	if not plots then return nil, nil end

	local nearestPrompt, nearestDist, nearestName = nil, math.huge, nil
	local maxDetectDist = (Steal.Mode == "V2") and Steal.HalfStealRadius
		or (Steal.Mode == "V3") and V3.StealRadius
		or Steal.StealRadius

	for _, plot in ipairs(plots:GetChildren()) do
		if isMyPlotByName(plot.Name) then continue end
		local pods = plot:FindFirstChild("AnimalPodiums")
		if not pods then continue end
		for _, pod in ipairs(pods:GetChildren()) do
			pcall(function()
				local base = pod:FindFirstChild("Base")
				local spawn = base and base:FindFirstChild("Spawn")
				if spawn then
					local dist = (spawn.Position - root.Position).Magnitude
					if dist < nearestDist and dist <= maxDetectDist then
						local att = spawn:FindFirstChild("PromptAttachment")
						if att then
							for _, child in ipairs(att:GetChildren()) do
								if child:IsA("ProximityPrompt") and child.ActionText and child.ActionText:find("Steal") then
									nearestPrompt = child
									nearestDist = dist
									nearestName = pod.Name
									break
								end
							end
						end
						if not nearestPrompt then
							for _, pr in ipairs(spawn:GetDescendants()) do
								if pr:IsA("ProximityPrompt") and pr.ActionText and pr.ActionText:find("Steal") then
									nearestPrompt = pr
									nearestDist = dist
									nearestName = pod.Name
									break
								end
							end
						end
					end
				end
			end)
		end
	end

	return nearestPrompt, nearestName
end

local function executeSteal(prompt, podName)
	if isStealing then return end

	if not Steal.Data[prompt] then
		Steal.Data[prompt] = { hold = {}, trigger = {}, ready = true }
		pcall(function()
			if getconnections then
				for _, c in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
					if c.Function then table.insert(Steal.Data[prompt].hold, c.Function) end
				end
				for _, c in ipairs(getconnections(prompt.Triggered)) do
					if c.Function then table.insert(Steal.Data[prompt].trigger, c.Function) end
				end
			end
		end)
	end

	local data = Steal.Data[prompt]
	if not data.ready then return end
	data.ready = false
	isStealing = true

	setProgress(0)

	if Steal.Mode == "V2" then
		-- ═══ HALF-STYLE ("STEAL 46%" logic) — фул логика, без его меню ═══
		task.spawn(function()
			for _, f in ipairs(data.hold) do task.spawn(f) end

			local startTime = tick()

			while true do
				local el = tick() - startTime
				setProgress(math.clamp(el / Steal.HalfHoldMin, 0, 1))
				if el >= Steal.HalfHoldMin then break end
				if not prompt.Parent or not Steal.AutoStealEnabled then break end
				task.wait()
			end

			local inRange = _promptDist(prompt) <= Steal.HalfFireRange
			while true do
				local el = tick() - startTime
				if el > Steal.HalfHoldMax or not prompt.Parent or not Steal.AutoStealEnabled then break end
				if _promptDist(prompt) <= Steal.HalfFireRange then
					if not inRange then task.wait(Steal.HalfEntryDelay) end
					for _, f in ipairs(data.trigger) do task.spawn(f) end
					break
				end
				task.wait()
			end

			task.wait(0.05)
			setProgress(0)
			data.ready = true
			isStealing = false
		end)
		return
	end

	if Steal.Mode == "V3" then
		-- ═══ VIOLETTE (.gg/VioletteCC by Y78) — фул half-лог ═══
		task.spawn(function()
			stealStartTime = tick()

			for _, f in ipairs(data.hold) do task.spawn(f) end
			task.wait(V3.HalfHoldMin)

			local inRange = _promptDist(prompt) <= V3.HalfFireRange
			while true do
				local elapsed = tick() - stealStartTime
				if elapsed > V3.HalfHoldMax or not prompt.Parent or not Steal.AutoStealEnabled then break end
				if _promptDist(prompt) <= V3.HalfFireRange then
					if not inRange then task.wait(V3.HalfEntryDelay) end
					for _, f in ipairs(data.trigger) do task.spawn(f) end
					break
				end
				task.wait()
			end

			task.wait(0.05)
			setProgress(0)
			stealStartTime = nil
			data.ready = true
			isStealing = false
		end)
		return
	end

	-- ═══ V1 (mirage original) ═══
	task.spawn(function()
		for _, f in ipairs(data.hold) do task.spawn(f) end

		local startTime = tick()
		local duration = Steal.StealDuration
		local promptFired = false

		if autoGrabStopEnabled then
			while isStealing and Steal.AutoStealEnabled do
				local elapsed = tick() - startTime
				if elapsed >= autoGrabStopTime then break end
				setProgress(math.clamp(elapsed / duration, 0, 1))
				if not prompt.Parent or not prompt.Parent.Parent then break end
				local char = LP.Character
				local hrp = char and char:FindFirstChild("HumanoidRootPart")
				if hrp and (hrp.Position - prompt.Parent.Parent.Position).Magnitude > Steal.StealRadius then
					break
				end
				task.wait()
			end

			local stopProgress = math.clamp(autoGrabStopTime / duration, 0, 1)
			setProgress(stopProgress)

			local phase2Timeout = math.max(2.99 - autoGrabStopTime - math.max(duration - autoGrabStopTime, 0), 0.05)
			local phase2Start = tick()

			while isStealing and Steal.AutoStealEnabled do
				if tick() - phase2Start > phase2Timeout then break end
				if not prompt.Parent or not prompt.Parent.Parent then break end
				local char = LP.Character
				local hrp = char and char:FindFirstChild("HumanoidRootPart")
				if hrp then
					local d = (hrp.Position - prompt.Parent.Parent.Position).Magnitude
					if d <= autoGrabSetDelayRadius then break end
					if d > Steal.StealRadius then
						data.ready = true
						isStealing = false
						setProgress(0)
						return
					end
				end
				task.wait()
			end

			if isStealing and Steal.AutoStealEnabled then
				local fillStart = tick()
				local fillDuration = math.max(duration - autoGrabStopTime, 0.05)
				while true do
					local fp = math.clamp((tick() - fillStart) / fillDuration, 0, 1)
					setProgress(stopProgress + fp * (1 - stopProgress))
					if fp >= 1 and not promptFired then
						promptFired = true
						pcall(function()
							for _, f in ipairs(data.trigger) do task.spawn(f) end
							local remote = ReplicatedStorage:FindFirstChild("StealAnimal")
							if remote and podName then remote:FireServer(podName) end
							if prompt then prompt:Fire() end
						end)
						break
					end
					task.wait()
				end
			end
		else
			while isStealing and Steal.AutoStealEnabled do
				local elapsed = tick() - startTime
				local progress = math.clamp(elapsed / duration, 0, 1)
				setProgress(progress)
				if not prompt.Parent or not prompt.Parent.Parent then break end
				local char = LP.Character
				local hrp = char and char:FindFirstChild("HumanoidRootPart")
				if hrp and (hrp.Position - prompt.Parent.Parent.Position).Magnitude > Steal.StealRadius then
					break
				end
				if elapsed >= duration and not promptFired then
					promptFired = true
					pcall(function()
						for _, f in ipairs(data.trigger) do task.spawn(f) end
						local remote = ReplicatedStorage:FindFirstChild("StealAnimal")
						if remote and podName then remote:FireServer(podName) end
						if prompt then prompt:Fire() end
					end)
					break
				end
				task.wait()
			end
		end

		setProgress(0)
		data.ready = true
		isStealing = false
	end)
end

-- V3: прогресс-бар по реальному таймеру кражи (0 → 100 за StealDuration=0.2)
RunService.RenderStepped:Connect(function()
	if Steal.Mode ~= "V3" or not isStealing or not stealStartTime then return end
	setProgress(math.clamp((tick() - stealStartTime) / V3.StealDuration, 0, 1))
end)

local function startAutoSteal()
	if Conns.autoSteal then return end
	Conns.autoSteal = RunService.Heartbeat:Connect(function()
		if not Steal.AutoStealEnabled or isStealing then return end
		local p, n = findNearestPrompt()
		if p then executeSteal(p, n) end
	end)
end

toggle.Activated:Connect(function()
	Steal.AutoStealEnabled = not Steal.AutoStealEnabled
	refresh()
	if Steal.AutoStealEnabled then
		startAutoSteal()
	else
		stopAutoSteal()
	end
end)

v1.Activated:Connect(function()
	Steal.Mode = "V1"
	refresh()
end)
v2.Activated:Connect(function()
	Steal.Mode = "V2"
	refresh()
end)
v3.Activated:Connect(function()
	Steal.Mode = "V3" -- Violette: r55, hold 1.3–2.6, fire r10
	refresh()
end)
minus.Activated:Connect(function()
	scale.Scale = math.max(MIN_SCALE, scale.Scale - SCALE_STEP)
end)
plus.Activated:Connect(function()
	scale.Scale = math.min(MAX_SCALE, scale.Scale + SCALE_STEP)
end)

local dragInput, dragStart, startPosition
lock.Activated:Connect(function()
	locked = not locked
	dragInput = nil
	refresh()
end)

main.InputBegan:Connect(function(input)
	local kind = input.UserInputType
	if locked or (kind ~= Enum.UserInputType.MouseButton1 and kind ~= Enum.UserInputType.Touch) then
		return
	end
	dragInput, dragStart, startPosition = input, input.Position, main.Position
end)

table.insert(connections, UserInputService.InputChanged:Connect(function(input)
	if not dragInput then return end
	local isMouse = dragInput.UserInputType == Enum.UserInputType.MouseButton1
		and input.UserInputType == Enum.UserInputType.MouseMovement
	if input == dragInput or isMouse then
		local delta = input.Position - dragStart
		main.Position = UDim2.new(
			startPosition.X.Scale, startPosition.X.Offset + delta.X,
			startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
	end
end))

table.insert(connections, UserInputService.InputEnded:Connect(function(input)
	if dragInput and (input == dragInput or input.UserInputType == dragInput.UserInputType
		and input.UserInputType == Enum.UserInputType.MouseButton1) then
		dragInput = nil
	end
end))

gui.Destroying:Connect(function()
	stopAutoSteal()
	for _, c in ipairs(connections) do pcall(function() c:Disconnect() end) end
end)

refresh()
gui.Parent = parent
if Steal.AutoStealEnabled then startAutoSteal() end

print("[MIRAGE AUTO STEAL] V1=mirage 61 | V2=half-style r55 fire10 | V3=VIOLETTE r55 d0.2 fire10 | фото-фон + вода")