local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AutoPingPong"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 300, 0, 420)
MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 14)
UICorner.Parent = MainFrame

local UIStroke = Instance.new("UIStroke")
UIStroke.Thickness = 1
UIStroke.Transparency = 0.9
UIStroke.Parent = MainFrame

-- Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 56)
Header.BackgroundTransparency = 1
Header.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -50, 1, 0)
Title.Position = UDim2.new(0, 16, 0, 0)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBold
Title.Text = "Auto Ping-pong"
Title.TextSize = 22
Title.TextColor3 = Color3.fromRGB(240, 240, 240)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.TextYAlignment = Enum.TextYAlignment.Center
Title.Parent = Header

-- Close / Hide button
local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 28, 0, 28)
CloseButton.Position = UDim2.new(1, -36, 0.5, -14)
CloseButton.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.Text = "X"
CloseButton.TextSize = 20
CloseButton.TextColor3 = Color3.fromRGB(240, 240, 240)
CloseButton.AutoButtonColor = false
CloseButton.Parent = Header

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 8)
CloseCorner.Parent = CloseButton

local CloseStroke = Instance.new("UIStroke")
CloseStroke.Thickness = 1
CloseStroke.Transparency = 0.9
CloseStroke.Parent = CloseButton

-- Floating button to show/hide UI (works on mobile + PC)
local ToggleButton = Instance.new("TextButton")
ToggleButton.Name = "ToggleButton"
ToggleButton.Size = UDim2.new(0, 44, 0, 44)
ToggleButton.Position = UDim2.new(1, -60, 0.5, -22)
ToggleButton.AnchorPoint = Vector2.new(0, 0.5)
ToggleButton.BackgroundColor3 = Color3.fromRGB(45, 135, 255)
ToggleButton.Text = "PP"
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.TextSize = 16
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.AutoButtonColor = false
ToggleButton.ZIndex = 10
ToggleButton.Parent = ScreenGui

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(1, 0)
ToggleCorner.Parent = ToggleButton

local ToggleStroke = Instance.new("UIStroke")
ToggleStroke.Thickness = 1
ToggleStroke.Transparency = 0.7
ToggleStroke.Parent = ToggleButton

local function ToggleUI()
	MainFrame.Visible = not MainFrame.Visible
end

-- Hide with X
CloseButton.MouseButton1Click:Connect(function()
	MainFrame.Visible = false
end)

-- Floating button (mobile + PC)
ToggleButton.MouseButton1Click:Connect(ToggleUI)

-- RightShift also works on PC
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.KeyCode == Enum.KeyCode.RightShift then
		ToggleUI()
	end
end)

-- Scrolling Frame
local ScrollingFrame = Instance.new("ScrollingFrame")
ScrollingFrame.Size = UDim2.new(1, -24, 1, -80)
ScrollingFrame.Position = UDim2.new(0, 12, 0, 64)
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.ScrollBarThickness = 8
ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ScrollingFrame.Parent = MainFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Padding = UDim.new(0, 12)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayout.Parent = ScrollingFrame

UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
	ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + 8)
end)

-- ======================
-- Toggle Creator
-- ======================
local function CreateToggle(name)
	local Holder = Instance.new("Frame")
	Holder.Size = UDim2.new(0.95, 0, 0, 66)
	Holder.BackgroundTransparency = 1
	Holder.Parent = ScrollingFrame

	local Tile = Instance.new("Frame")
	Tile.Size = UDim2.new(1, 0, 1, 0)
	Tile.BackgroundColor3 = Color3.fromRGB(33, 33, 33)
	Tile.BorderSizePixel = 0
	Tile.Parent = Holder

	local TileCorner = Instance.new("UICorner")
	TileCorner.CornerRadius = UDim.new(0, 12)
	TileCorner.Parent = Tile

	local TileStroke = Instance.new("UIStroke")
	TileStroke.Thickness = 1
	TileStroke.Transparency = 0.9
	TileStroke.Parent = Tile

	-- Icon circle
	local IconFrame = Instance.new("Frame")
	IconFrame.Size = UDim2.new(0, 46, 0, 46)
	IconFrame.Position = UDim2.new(0, 10, 0.5, -23)
	IconFrame.BackgroundColor3 = Color3.fromRGB(46, 46, 46)
	IconFrame.Parent = Tile

	local IconCorner = Instance.new("UICorner")
	IconCorner.CornerRadius = UDim.new(0, 10)
	IconCorner.Parent = IconFrame

	local IconLabel = Instance.new("TextLabel")
	IconLabel.Size = UDim2.new(1, 0, 1, 0)
	IconLabel.BackgroundTransparency = 1
	IconLabel.Font = Enum.Font.GothamBold
	IconLabel.Text = string.sub(name, 1, 1)
	IconLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
	IconLabel.TextSize = 18
	IconLabel.TextYAlignment = Enum.TextYAlignment.Center
	IconLabel.Parent = IconFrame

	-- Name
	local NameLabel = Instance.new("TextLabel")
	NameLabel.Size = UDim2.new(0.58, 0, 1, 0)
	NameLabel.Position = UDim2.new(0, 66, 0, 0)
	NameLabel.BackgroundTransparency = 1
	NameLabel.Font = Enum.Font.GothamSemibold
	NameLabel.Text = name
	NameLabel.TextSize = 16
	NameLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
	NameLabel.TextXAlignment = Enum.TextXAlignment.Left
	NameLabel.TextYAlignment = Enum.TextYAlignment.Center
	NameLabel.Parent = Tile

	-- Toggle track
	local Track = Instance.new("Frame")
	Track.Size = UDim2.new(0, 84, 0, 36)
	Track.Position = UDim2.new(1, -100, 0.5, -18)
	Track.BackgroundColor3 = Color3.fromRGB(58, 58, 58)
	Track.BorderSizePixel = 0
	Track.Parent = Tile

	local TrackCorner = Instance.new("UICorner")
	TrackCorner.CornerRadius = UDim.new(0, 18)
	TrackCorner.Parent = Track

	local TrackStroke = Instance.new("UIStroke")
	TrackStroke.Thickness = 1
	TrackStroke.Transparency = 0.9
	TrackStroke.Parent = Track

	-- Toggle knob
	local Knob = Instance.new("Frame")
	Knob.Size = UDim2.new(0, 28, 0, 28)
	Knob.Position = UDim2.new(0, 6, 0, 4)
	Knob.BackgroundColor3 = Color3.fromRGB(240, 240, 240)
	Knob.BorderSizePixel = 0
	Knob.Parent = Track

	local KnobCorner = Instance.new("UICorner")
	KnobCorner.CornerRadius = UDim.new(0, 14)
	KnobCorner.Parent = Knob

	-- Invisible button
	local Button = Instance.new("TextButton")
	Button.Size = UDim2.new(1, 0, 1, 0)
	Button.BackgroundTransparency = 1
	Button.Text = ""
	Button.AutoButtonColor = false
	Button.Parent = Tile

	local state = false
	local Changed = Instance.new("BindableEvent")

	local function SetState(newState)
		state = newState

		local tweenInfo = TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

		if state then
			TweenService:Create(Knob, tweenInfo, {Position = UDim2.new(1, -34, 0, 4)}):Play()
			TweenService:Create(Track, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(45, 135, 255)}):Play()
			TweenService:Create(IconFrame, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(38, 120, 255)}):Play()
		else
			TweenService:Create(Knob, tweenInfo, {Position = UDim2.new(0, 6, 0, 4)}):Play()
			TweenService:Create(Track, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(58, 58, 58)}):Play()
			TweenService:Create(IconFrame, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(46, 46, 46)}):Play()
		end

		Changed:Fire(state)
	end

	Button.MouseButton1Click:Connect(function()
		SetState(not state)
	end)

	return {
		Holder = Holder,
		Tile = Tile,
		GetState = function()
			return state
		end,
		SetState = SetState,
		Changed = Changed.Event,
	}
end

-- ======================
-- Create Toggles
-- ======================
local Toggles = {}

local featureNames = {
	"Anchor",
	"Auto Buy",
}

for i, name in ipairs(featureNames) do
	local toggle = CreateToggle(name)
	toggle.Holder.LayoutOrder = i
	Toggles[name] = toggle
end

-- ======================
-- File System Helpers
-- ======================
local function HasFileSystem()
	if type(writefile) == "function" and type(readfile) == "function" then
		return true
	end
	if type(syn) == "table" and type(syn.write_file) == "function" and type(syn.read_file) == "function" then
		return true
	end
	return false
end

local function WriteFile(path, content)
	if type(writefile) == "function" then
		writefile(path, content)
		return true
	end
	if type(syn) == "table" and type(syn.write_file) == "function" then
		syn.write_file(path, content)
		return true
	end
	return false
end

local function ReadFile(path)
	if type(readfile) == "function" then
		return readfile(path)
	end
	if type(syn) == "table" and type(syn.read_file) == "function" then
		return syn.read_file(path)
	end
	return nil
end

local CONFIG_FILE = "AutoPingPong_Config.json"

local function SaveConfig()
	if not HasFileSystem() then return end

	local data = {}
	for name, toggle in pairs(Toggles) do
		data[name] = toggle.GetState()
	end

	local success, encoded = pcall(function()
		return HttpService:JSONEncode(data)
	end)

	if success then
		WriteFile(CONFIG_FILE, encoded)
	end
end

local function LoadConfig()
	if not HasFileSystem() then return end

	local content = ReadFile(CONFIG_FILE)
	if not content then return end

	local success, data = pcall(function()
		return HttpService:JSONDecode(content)
	end)

	if success and type(data) == "table" then
		for name, value in pairs(data) do
			if Toggles[name] and type(Toggles[name].SetState) == "function" then
				pcall(function()
					Toggles[name].SetState(value)
				end)
			end
		end
	end
end

-- Auto save when any toggle changes
for _, toggle in pairs(Toggles) do
	toggle.Changed:Connect(function()
		SaveConfig()
	end)
end

-- Load saved config
task.spawn(function()
	task.wait(0.5)
	LoadConfig()
end)

-- ======================
-- Feature: Anchor
-- ======================
local function SetCharacterAnchored(anchored)
	local character = LocalPlayer.Character
	if not character then return end

	for _, part in ipairs(character:GetDescendants()) do
		if part:IsA("BasePart") then
			part.Anchored = anchored
		end
	end
end

if Toggles["Anchor"] then
	Toggles["Anchor"].Changed:Connect(function(state)
		SetCharacterAnchored(state)
	end)

	LocalPlayer.CharacterAdded:Connect(function()
		task.wait(0.5)
		if Toggles["Anchor"].GetState() then
			SetCharacterAnchored(true)
		end
	end)
end

-- ======================
-- Feature: Auto Buy
-- ======================
local autoBuyConnection = nil
local promptConnections = {}
local activePrompts = {}
local lastFire = {}

local function GetPromptPosition(prompt)
	if not prompt or not prompt.Parent then return nil end

	-- Attachment
	if prompt.Parent:IsA("Attachment") then
		local parent = prompt.Parent.Parent
		if parent and parent:IsA("BasePart") then
			return parent.Position
		end
	end

	-- Direct BasePart
	if prompt.Parent:IsA("BasePart") then
		return prompt.Parent.Position
	end

	-- Model
	if prompt.Parent:IsA("Model") then
		if prompt.Parent.PrimaryPart then
			return prompt.Parent.PrimaryPart.Position
		end
		local part = prompt.Parent:FindFirstChildWhichIsA("BasePart")
		if part then
			return part.Position
		end
	end

	return nil
end

local function FirePrompt(prompt)
	if not prompt or not prompt.Parent then return end

	-- Prefer fireproximityprompt (most executors)
	if type(fireproximityprompt) == "function" then
		pcall(fireproximityprompt, prompt)
		return
	end

	-- Fallback: InputHoldBegin / InputHoldEnd on the prompt itself
	pcall(function()
		prompt:InputHoldBegin()
		task.delay(prompt.HoldDuration > 0 and prompt.HoldDuration or 0.05, function()
			if prompt and prompt.Parent then
				pcall(function()
					prompt:InputHoldEnd()
				end)
			end
		end)
	end)
end

local function StartAutoBuy()
	if autoBuyConnection then return end

	-- Find existing prompts
	for _, descendant in ipairs(workspace:GetDescendants()) do
		if descendant:IsA("ProximityPrompt") then
			activePrompts[descendant] = true
		end
	end

	-- Listen for new prompts
	promptConnections.DescendantAdded = workspace.DescendantAdded:Connect(function(obj)
		if obj:IsA("ProximityPrompt") then
			activePrompts[obj] = true
		end
	end)

	autoBuyConnection = RunService.Heartbeat:Connect(function()
		local character = LocalPlayer.Character
		if not character then return end

		local root = character:FindFirstChild("HumanoidRootPart")
		if not root then return end

		local now = tick()

		for prompt, _ in pairs(activePrompts) do
			if not prompt or not prompt.Parent then
				activePrompts[prompt] = nil
				lastFire[prompt] = nil
			else
				local pos = GetPromptPosition(prompt)
				if pos then
					local distance = (root.Position - pos).Magnitude
					local maxDistance = prompt.MaxActivationDistance > 0 and prompt.MaxActivationDistance or 15

					if distance <= maxDistance then
						-- Cooldown so it doesn't spam every frame
						if not lastFire[prompt] or (now - lastFire[prompt]) >= 0.35 then
							FirePrompt(prompt)
							lastFire[prompt] = now
						end
					end
				end
			end
		end
	end)
end

local function StopAutoBuy()
	if autoBuyConnection then
		autoBuyConnection:Disconnect()
		autoBuyConnection = nil
	end

	if promptConnections.DescendantAdded then
		promptConnections.DescendantAdded:Disconnect()
		promptConnections.DescendantAdded = nil
	end

	activePrompts = {}
	lastFire = {}
end

if Toggles["Auto Buy"] then
	Toggles["Auto Buy"].Changed:Connect(function(state)
		if state then
			StartAutoBuy()
		else
			StopAutoBuy()
		end
	end)

	-- If already enabled from config
	if Toggles["Auto Buy"].GetState() then
		StartAutoBuy()
	end

	LocalPlayer.CharacterRemoving:Connect(function()
		StopAutoBuy()
	end)

	LocalPlayer.CharacterAdded:Connect(function()
		task.wait(1)
		if Toggles["Auto Buy"].GetState() then
			StartAutoBuy()
		end
	end)
end

print("[Auto Ping-pong] Loaded | RightShift to toggle UI")