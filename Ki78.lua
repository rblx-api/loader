print("[Orbit] script loading...")
warn("[Orvyn] Initializing GUI...")
_G.OrvynTheme = {
	bg0 = Color3.fromRGB(4, 4, 5),
	bg1 = Color3.fromRGB(10, 10, 12),
	bg2 = Color3.fromRGB(17, 17, 20),
	bg3 = Color3.fromRGB(28, 28, 32),
	card = Color3.fromRGB(15, 15, 18),
	cardHover = Color3.fromRGB(25, 25, 29),
	cardSel = Color3.fromRGB(31, 31, 36),
	stroke = Color3.fromRGB(64, 64, 72),
	accent = Color3.fromRGB(255, 255, 255),
	accentHi = Color3.fromRGB(228, 228, 232),
	accent2 = Color3.fromRGB(150, 150, 158),
	text = Color3.fromRGB(244, 244, 247),
	muted = Color3.fromRGB(140, 140, 150),
	danger = Color3.fromRGB(205, 205, 211),
}
task.wait(0.05)
local Players = game:GetService("Players")
game:GetService("CollectionService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Stats = game:GetService("Stats")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterGui = game:GetService("StarterGui")
game:GetService("GuiService")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")
local localPlayer = Players.LocalPlayer
local playerGui = localPlayer:WaitForChild("PlayerGui")

-- ScreenGui must be parented directly to CoreGui or PlayerGui.
-- Parenting a ScreenGui inside the internal RobloxGui ScreenGui can make it invisible.
local function parentIntentGui(screenGui)
    if not screenGui then return false end

    local mounted = false
    pcall(function()
        screenGui.Parent = CoreGui
        mounted = screenGui.Parent == CoreGui
    end)
    if mounted then return true end

    pcall(function()
        screenGui.Parent = playerGui
        mounted = screenGui.Parent == playerGui
    end)
    return mounted
end
local virtualInputManager = nil

pcall(function()
	virtualInputManager = game:GetService("VirtualInputManager")
end)
if not virtualInputManager then
	pcall(function()
		virtualInputManager = Instance.new("VirtualInputManager")
	end)
end

local function getVirtualInputManager()
	if not virtualInputManager then
		pcall(function()
			virtualInputManager = game:GetService("VirtualInputManager")
		end)
	end
	return virtualInputManager
end

if virtualInputManager then
	pcall(function()
		virtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
	end)
end

if _G.Formega_Script_Purge then
	pcall(function()
		_G.Formega_Script_Purge()
	end)

	task.wait(0.2)
end

local tbl = {}
local flag = false

local function fn()
	local quickPickup = false
	local tbl2 = {}
	local flag2 = false

	local function fn2(arg)
		if not arg or not arg:IsA("Model") then
			return false
		end
		local plotSign = arg:FindFirstChild("PlotSign")
		if plotSign and plotSign:FindFirstChild("YourBase") and plotSign.YourBase.Enabled then
			return true
		end
		return false
	end

	local function fn3(arg)
		if not arg or not arg.Parent then
			return false
		end
		local parent = arg.Parent

		for i = 1, 12 do
			if not parent then
				return false
			end

			if parent:IsA("Model") and parent.Parent and parent.Parent.Name == "Plots" then
				return fn2(parent)
			end
			parent = parent.Parent
		end

		return false
	end

	local function fn4()
		if flag2 then
			return
		end
		local ok, result = pcall(getrawmetatable, game)
		if not ok or not result then
			return
		end
		pcall(setreadonly, result, false)
		local newindex = result.__newindex

		result.__newindex = (newcclosure or function(arg)
			return arg
		end)(function(arg, arg2, arg3)
			if not flag and arg2 == "HoldDuration" and quickPickup and typeof(arg) == "Instance" and arg:IsA("ProximityPrompt") and fn3(arg) then
				arg3 = 0.05
			end

			return newindex(arg, arg2, arg3)
		end)

		pcall(setreadonly, result, true)
		flag2 = true
	end

	return { set = function(arg)
		quickPickup = arg and true or false
		_G.QuickPickup = quickPickup

		if quickPickup then
			fn4()

			task.spawn(function()
				local tbl3 = { Workspace:FindFirstChild("Plots") or Workspace }
				local n = 0

				while #tbl3 > 0 and quickPickup do
					local v = table.remove(tbl3)

					for _, child in ipairs(v:GetChildren()) do
						if child:IsA("ProximityPrompt") and fn3(child) then
							if tbl2[child] == nil then
								tbl2[child] = child.HoldDuration
							end

							pcall(function()
								child.HoldDuration = 0.05
							end)
						end

						table.insert(tbl3, child)
					end

					n += 1

					if n % 50 == 0 then
						task.wait()
					end
				end
			end)
		else
			for k, v in pairs(tbl2) do
				if k and k.Parent then
					pcall(function()
						k.HoldDuration = v
					end)
				end
			end

			tbl2 = {}
		end
	end }
end

_G._175_QuickPickup = fn()
local tbl2 = {}
local flag2 = false
_G.RagdollBypass = false
_G.AutoResetOnBalloon = true
_G.AutoGiant = false
_G.AutoBlock = false
_G.APESPEnabled = false
_G.BackpackESP = false
_G.ShowGiantPotion = true
_G.ShowFlashTeleport = true
_G.ShowFlyingCarpet = true
_G.BrainrotHighlight = false
_G.FPSBoostEnabled = false
_G.AutoSelectBrainrot = false
_G.OrbitAutoSteal = true
_G.AutoSelectBrainrotName = ""
_G.AutoSelectBrainrotSlot = 0
_G.QuickAP = false
_G.DropBrainrotEnabled = false
_G.ESPBaseEnabled = false
_G.ESPBestEnabled = false
_G.antiGummyEnabled = false
_G.AutoTurretEnabled = false
_G.AutoReturnBase = false
_G.FlashSpeed = 200
_G.OrbitTravelMode = "Carpet"
_G.OrbitGrappleSpeed = 400
_G.OrbitArrivalSpeed = 200
_G.TransportIndex = 1
_G.AntiSteal = false
_G.QuickPickup = false
_G.AntiStealMode = "laser"
_G.AntiStealDelay = 1.8
_G.AntiStealAP = { balloon = true, tiny = false, jail = false, rocket = false, ragdoll = false }
local flag3 = false
local tbl3 = { X = 0.5, Y = 0.5 }
local flag4 = true
local n = 0.85
_G.VampireResetRemote = nil
_G.VampireResetGuid = ""

local function fn2(arg)
	if not arg then
		return 0
	end
	local str = tostring(arg):gsub(",", ""):gsub("%s", ""):upper()
	local match = str:match("([%d%.]+)")
	if not match then
		return 0
	end
	local n2 = tonumber(match) or 0
	if str:find("DC") then
		return n2 * 1e33
	elseif str:find("NO") then
		return n2 * 1e30
	elseif str:find("OC") then
		return n2 * 1e27
	elseif str:find("SP") then
		return n2 * 1e24
	elseif str:find("SX") then
		return n2 * 1e21
	elseif str:find("QI") then
		return n2 * 1e18
	elseif str:find("QA") or str:find("QD") or str:find("Q") then
		return n2 * 1e15
	elseif str:find("T") then
		return n2 * 1e12
	elseif str:find("B") then
		return n2 * 1e9
	elseif str:find("M") then
		return n2 * 1e6
	elseif str:find("K") then
		return n2 * 1e3
	end
	return n2
end

local function fn3(arg)
	local str = (arg or ""):lower()
	if str:find("godly") or str:find("celestial") or str:find("divine") or str:find("secret") or str:find("og") or str:find("exclusive") or str:find("exotic") then
		return 100
	end

	if str:find("mythic") or str:find("mitico") or str:find("relic") then
		return 80
	end

	if str:find("legendary") or str:find("legendario") then
		return 60
	end

	if str:find("epic") or str:find("epico") then
		return 40
	end

	if str:find("rare") or str:find("raro") then
		return 25
	end

	if str:find("uncommon") then
		return 15
	end
	return 5
end

local function fn4(arg, arg2)
	if not arg then
		return "?", 0
	end
	local attribute = arg:GetAttribute("Value") or arg:GetAttribute("Price") or arg:GetAttribute("Cash") or arg:GetAttribute("Generation")
	if attribute then
		local str = tostring(attribute)
		return str, fn2(str)
	end

	if not arg2 and arg.Parent then
		arg2 = arg.Parent.Parent
	end

	if arg2 then
		for _, descendant in ipairs(arg2:GetDescendants()) do
			if descendant:IsA("TextLabel") or descendant:IsA("TextButton") then
				local str = tostring(descendant.Text or "")
				if str:find("%$") or str:find("/s") or str:find("/S") or str:find("M/s") or str:find("K/s") or str:find("B/s") then
					return str, fn2(str)
				end
			end
		end
	end

	return "?", 0
end

local function fn5()
	local character = localPlayer and localPlayer.Character
	character = character and character:FindFirstChild("HumanoidRootPart")
	if not character then
		return nil
	end
	local huge = math.huge
	local v = nil

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= localPlayer then
			local character2 = player.Character
			character2 = character2 and character2:FindFirstChild("HumanoidRootPart")

			if character2 then
				local magnitude = (character2.Position - character.Position).Magnitude

				if magnitude < huge then
					huge = magnitude
					v = player
				end
			end
		end
	end

	return v
end

_G.BlockDelay = _G.BlockDelay or "fast"

local function fn6()
	if _G.BlockDelay == "normal" then
		return 0.5
	end

	if _G.BlockDelay == "slow" then
		return 1
	end
	return 0
end

local function fn7()
	local currentCamera = workspace.CurrentCamera
	if not currentCamera then
		return
	end
	local vim = getVirtualInputManager()
	if not vim then
		return
	end
	local viewportSize = currentCamera.ViewportSize
	local n2 = viewportSize.X / 2
	local n3 = viewportSize.Y / 2 + 30

	for i = 1, 4 do
		pcall(function()
			vim:SendMouseButtonEvent(n2, n3, 0, true, game, 1)
			vim:SendMouseButtonEvent(n2, n3, 0, false, game, 1)
		end)

		task.wait(0.001)
	end
end

local function fn8(arg)
	if not arg or arg == localPlayer then
		return
	end

	pcall(function()
		task.wait(fn6())
		StarterGui:SetCore("PromptBlockPlayer", arg)
		task.wait(0.05)
		fn7()
	end)
end

local function fn9()
	if not _G.AutoBlock then
		return
	end

	task.spawn(function()
		local v = fn5()

		if v then
			pcall(fn8, v)
		end
	end)
end

local fn10 = nil
local v = nil
local flag5 = false
local tbl4 = {}
local v2 = nil
local flag6 = false

local function fn11()
	flag5 = false

	for _, v3 in ipairs(tbl4) do
		if typeof(v3) == "RBXScriptConnection" then
			pcall(function()
				v3:Disconnect()
			end)
		end
	end

	tbl4 = {}

	if v2 then
		pcall(function()
			task.cancel(v2)
		end)

		v2 = nil
	end

	pcall(function()
		local character = localPlayer.Character

		if character then
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

			if humanoid then
				humanoid.PlatformStand = false
				humanoid.Sit = false
				local flag7 = humanoid.Health > 0

				if flag7 then
					local freefall = Enum.HumanoidStateType.Freefall
					flag7 = humanoid:GetState() ~= freefall
				end

				if flag7 then
					pcall(function()
						humanoid:ChangeState(Enum.HumanoidStateType.Running)
					end)
				end
			end

			if humanoidRootPart then
				humanoidRootPart.Anchored = false
				local z = humanoidRootPart.AssemblyLinearVelocity.Z
				humanoidRootPart.AssemblyLinearVelocity = Vector3.new(humanoidRootPart.AssemblyLinearVelocity.X, math.min(humanoidRootPart.AssemblyLinearVelocity.Y, 50), z)
			end
		end
	end)

	if v then
		v.BackgroundColor3 = Color3.fromRGB(35, 35, 38)
		v.Text = "Drop"
	end

	flag6 = false
end

local function fn12()
	if flag5 then
		fn11()
		return
	end

	if flag6 then
		fn11()
		return
	end
	flag6 = true
	flag5 = true

	local connection = RunService.Stepped:Connect(function()
		if not flag5 then
			return
		end

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= localPlayer and player.Character then
				for _, child in ipairs(player.Character:GetChildren()) do
					if child:IsA("BasePart") then
						child.CanCollide = false
					end
				end
			end
		end
	end)

	table.insert(tbl4, connection)

	v2 = task.spawn(function()
		local now = tick()
		local n2 = 0.85
		local n3

		if n then
			n3 = n2
		else
			n3 = 3
		end

		local n4 = now + n3

		while flag5 and tick() < n4 do
			RunService.Heartbeat:Wait()
			local character = localPlayer.Character
			character = character and character:FindFirstChild("HumanoidRootPart")

			if character then
				local velocity = character.Velocity
				character.Velocity = velocity * 10000 + Vector3.new(0, 10000, 0)
				RunService.RenderStepped:Wait()

				if character.Parent then
					character.Velocity = velocity
				end

				RunService.Stepped:Wait()

				if character.Parent then
					character.Velocity = velocity + Vector3.new(0, 0.1, 0)
				end
			else
				RunService.Heartbeat:Wait()
			end
		end

		fn11()
	end)

	if v then
		v.BackgroundColor3 = Color3.fromRGB(85, 85, 90)
		v.Text = "Drop ✓"
	end
end

local v3 = nil
local v4 = nil
local v5 = nil
v = nil
local flag7 = false

local function fn13()
	local oldDropGui = playerGui:FindFirstChild("DropBrainrotGui")
	if oldDropGui then
		oldDropGui:Destroy()
	end

	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "DropBrainrotGui"
	screenGui.ResetOnSpawn = false
	screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	screenGui.DisplayOrder = 2147483642
	parentIntentGui(screenGui)
	v3 = screenGui

	-- Serty-style compact Drop control, recolored to Orvyn monochrome.
	local frame = Instance.new("Frame")
	frame.Name = "DropControl"
	frame.AnchorPoint = Vector2.new(0, 0.5)
	frame.BackgroundTransparency = 1
	frame.BorderSizePixel = 0
	frame.Position = UDim2.new(tbl3.X or 0.5, 150, tbl3.Y or 0.7, 72)
	frame.Size = UDim2.fromOffset(138, 28)
	frame.Active = true
	frame.Parent = screenGui
	v5 = frame

	local scale = Instance.new("UIScale")
	scale.Scale = 0.6277333498
	scale:SetAttribute("ScaleKey", "DROP")
	scale.Parent = frame

	local dropButton = Instance.new("TextButton")
	dropButton.Name = "DropButton"
	dropButton.BackgroundColor3 = Color3.fromRGB(28, 28, 30)
	dropButton.BackgroundTransparency = 0.28
	dropButton.BorderSizePixel = 0
	dropButton.Position = UDim2.fromOffset(26, 0)
	dropButton.Size = UDim2.new(1, -26, 1, 0)
	dropButton.Active = true
	dropButton.AutoButtonColor = false
	dropButton.Font = Enum.Font.GothamBold
	dropButton.Text = "Drop"
	dropButton.TextColor3 = Color3.fromRGB(235, 235, 238)
	dropButton.TextSize = 11
	dropButton.TextStrokeTransparency = 0.7
	dropButton.TextTruncate = Enum.TextTruncate.AtEnd
	dropButton.Parent = frame
	Instance.new("UICorner", dropButton).CornerRadius = UDim.new(0, 6)
	local dropStroke = Instance.new("UIStroke")
	dropStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	dropStroke.Color = Color3.fromRGB(150, 150, 155)
	dropStroke.Transparency = 0.25
	dropStroke.Thickness = 1
	dropStroke.Parent = dropButton
	v = dropButton

	local lockButton = Instance.new("TextButton")
	lockButton.Name = "LockBtn"
	lockButton.AnchorPoint = Vector2.new(0, 0.5)
	lockButton.BackgroundColor3 = Color3.fromRGB(45, 45, 48)
	lockButton.BackgroundTransparency = 0.45
	lockButton.BorderSizePixel = 0
	lockButton.Position = UDim2.new(0, 2, 0.5, 0)
	lockButton.Size = UDim2.fromOffset(20, 20)
	lockButton.AutoButtonColor = false
	lockButton.Font = Enum.Font.GothamBold
	lockButton.Text = "🔓"
	lockButton.TextColor3 = Color3.fromRGB(225, 225, 230)
	lockButton.TextSize = 11
	lockButton.Parent = frame
	Instance.new("UICorner", lockButton).CornerRadius = UDim.new(0, 6)

	local resizeGrip = Instance.new("TextButton")
	resizeGrip.Name = "SertyResizeGrip"
	resizeGrip.AnchorPoint = Vector2.new(1, 1)
	resizeGrip.BackgroundTransparency = 1
	resizeGrip.BorderSizePixel = 0
	resizeGrip.Position = UDim2.new(1, 0, 1, 0)
	resizeGrip.Size = UDim2.fromOffset(14, 14)
	resizeGrip.ZIndex = 50
	resizeGrip.AutoButtonColor = false
	resizeGrip.Text = ""
	resizeGrip.Parent = frame
	for index, spec in ipairs({
		{Position = UDim2.new(1, -4, 1, -4), Width = 2},
		{Position = UDim2.new(1, -7, 1, -7), Width = 5},
		{Position = UDim2.new(1, -9, 1, -9), Width = 7},
	}) do
		local line = Instance.new("Frame")
		line.Name = "GripLine" .. index
		line.AnchorPoint = Vector2.new(0.5, 0.5)
		line.BackgroundColor3 = Color3.fromRGB(135, 135, 140)
		line.BackgroundTransparency = 0.25
		line.BorderSizePixel = 0
		line.Position = spec.Position
		line.Rotation = -45
		line.Size = UDim2.fromOffset(spec.Width, 1)
		line.ZIndex = 51
		line.Parent = resizeGrip
		Instance.new("UICorner", line).CornerRadius = UDim.new(0, 2)
	end

	local locked = false
	local dragging = false
	local resizing = false
	local moved = false
	local inputStart
	local startPosition
	local startScale
	local startDistance
	local camera = workspace.CurrentCamera
	local inputConnections = {}

	local function disconnectInputConnections()
		for _, connection in ipairs(inputConnections) do
			if connection then connection:Disconnect() end
		end
		table.clear(inputConnections)
	end

	local function beginPointer(input, isResize)
		if locked and not isResize then return end
		if input.UserInputType ~= Enum.UserInputType.MouseButton1
		and input.UserInputType ~= Enum.UserInputType.Touch then return end
		moved = false
		inputStart = input.Position
		startPosition = frame.Position
		startScale = scale.Scale
		startDistance = input.Position
		dragging = not isResize
		resizing = isResize
	end

	local function updatePointer(input)
		if not dragging and not resizing then return end
		if input.UserInputType ~= Enum.UserInputType.MouseMovement
		and input.UserInputType ~= Enum.UserInputType.Touch then return end
		local delta = input.Position - inputStart
		if delta.Magnitude > 3 then moved = true end
		if dragging and not locked then
			local viewport = camera and camera.ViewportSize or Vector2.new(800, 600)
			local x = math.max(viewport.X, 1)
			local y = math.max(viewport.Y, 1)
			frame.Position = UDim2.new(
				startPosition.X.Scale + delta.X / x, startPosition.X.Offset,
				startPosition.Y.Scale + delta.Y / y, startPosition.Y.Offset
			)
		elseif resizing then
			scale.Scale = math.clamp(startScale + (delta.X + delta.Y) / 220, 0.4, 1.8)
		end
	end

	local function endPointer(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1
		and input.UserInputType ~= Enum.UserInputType.Touch then return end
		if dragging or resizing then
			dragging = false
			resizing = false
			if moved then
				tbl3.X = frame.Position.X.Scale
				tbl3.Y = frame.Position.Y.Scale
				if fn10 then pcall(fn10) end
			end
		end
	end

	table.insert(inputConnections, UserInputService.InputChanged:Connect(updatePointer))
	table.insert(inputConnections, UserInputService.InputEnded:Connect(endPointer))
	frame.InputBegan:Connect(function(input) beginPointer(input, false) end)
	dropButton.InputBegan:Connect(function(input) beginPointer(input, false) end)
	lockButton.Activated:Connect(function()
		locked = not locked
		lockButton.Text = locked and "🔒" or "🔓"
		lockButton.TextTransparency = locked and 0 or 0.25
		lockButton.BackgroundColor3 = locked and Color3.fromRGB(75, 75, 80) or Color3.fromRGB(45, 45, 48)
	end)
	resizeGrip.InputBegan:Connect(function(input) beginPointer(input, true) end)
	dropButton.Activated:Connect(function()
		if not moved then fn12() end
	end)
	screenGui.Destroying:Connect(disconnectInputConnections)
	v4 = dropButton
end

local function fn14(dropBrainrotEnabled)
	if dropBrainrotEnabled == nil then
		dropBrainrotEnabled = not _G.DropBrainrotEnabled
	end

	_G.DropBrainrotEnabled = dropBrainrotEnabled

	if _G.DropBrainrotEnabled then
		fn13()
		flag7 = true
	else
		if v3 then
			v3:Destroy()
			v3 = nil
			v4 = nil
			v5 = nil
			v = nil
		end

		flag7 = false

		if flag5 then
			flag5 = false

			for _, v6 in ipairs(tbl4) do
				if typeof(v6) == "RBXScriptConnection" then
					v6:Disconnect()
				end
			end

			tbl4 = {}
		end
	end

	if fn10 then
		pcall(fn10)
	end
end

local function fn15()
	local ok, result = pcall(function()
		return game:GetService("HttpService"):JSONDecode(readfile("orbit_classic_layout.json"))
	end)

	if ok and type(result) == "table" then
		return result
	end
	return {}
end

local v6 = fn15()

if type(v6.OrbitBanner) == "boolean" and v6.OrbitBannerVisible == nil then
	v6.OrbitBannerVisible = true
	v6.OrbitBanner = nil
end

local flag8 = false

local function fn16(arg, arg2)
	if type(writefile) ~= "function" or type(readfile) ~= "function" then
		if not flag8 then
			warn("[Orbit] Local saving needs readfile/writefile support; settings apply for this session only.")
			flag8 = true
		end

		return false
	end

	local ok, result = pcall(function()
		writefile(arg, game:GetService("HttpService"):JSONEncode(arg2))
	end)

	if not ok then
		warn("[Intent] Could not save " .. arg .. ": " .. tostring(result))
	end

	return ok
end

local function fn17()
	return fn16("orbit_classic_layout.json", v6)
end

local function fn18(arg, arg2, position)
	local v7 = v6[arg2]

	local function fn19(arg3)
		return type(arg3) == "number" and arg3 == arg3 and math.abs(arg3) < 10000000
	end

	arg.Position = position or arg.Position

	if type(v7) == "table" and fn19(v7.sx) and fn19(v7.ox) and fn19(v7.sy) and fn19(v7.oy) then
		arg.Position = UDim2.new(v7.sx, v7.ox, v7.sy, v7.oy)
	end

	local currentCamera = Workspace.CurrentCamera

	if currentCamera then
		local viewportSize = currentCamera.ViewportSize
		local uiScale = arg:FindFirstChildOfClass("UIScale")
		local scale = uiScale and uiScale.Scale or 1
		local n2 = arg.Size.X.Offset * scale
		local n3 = arg.Size.Y.Offset * scale
		local position2 = arg.Position
		local n4 = position2.X.Scale * viewportSize.X + position2.X.Offset
		local n5 = position2.Y.Scale * viewportSize.Y + position2.Y.Offset
		local x = arg.AnchorPoint.X
		local y = arg.AnchorPoint.Y
		local n6 = math.clamp(n4, n2 * x, math.max(n2 * x, viewportSize.X - n2 * (1 - x)))
		local n7 = math.clamp(n5, n3 * y, math.max(n3 * y, viewportSize.Y - n3 * (1 - y)))

		if n6 ~= n4 or n7 ~= n5 then
			arg.Position = UDim2.fromOffset(n6, n7)
		end
	end
end

local function fn19(arg, arg2)
	v6[arg2] = {
		sx = arg.Position.X.Scale,
		ox = arg.Position.X.Offset,
		sy = arg.Position.Y.Scale,
		oy = arg.Position.Y.Offset,
	}

	fn17()
end

local function fn20()
	local ok, result = pcall(function()
		return game:GetService("HttpService"):JSONDecode(readfile("orbit_classic_settings.json"))
	end)

	if ok and type(result) == "table" then
		return result
	end
	return {}
end

fn10 = function()
	pcall(function()
		fn16("orbit_classic_settings.json", {
			AutoResetOnBalloon = _G.AutoResetOnBalloon,
			AutoGiant = _G.AutoGiant,
			AutoBlock = _G.AutoBlock,
			BlockDelay = _G.BlockDelay,
			APESPEnabled = _G.APESPEnabled,
			BackpackESP = _G.BackpackESP,
			BrainrotHighlight = _G.BrainrotHighlight,
			FPSBoostEnabled = _G.FPSBoostEnabled == true,
			AutoSelectBrainrot = _G.AutoSelectBrainrot == true,
			OrbitAutoSteal = _G.OrbitAutoSteal ~= false,
			ShowGiantPotion = _G.ShowGiantPotion,
			ShowFlashTeleport = _G.ShowFlashTeleport,
			ShowFlyingCarpet = _G.ShowFlyingCarpet,
			QapPos = _G.QapPos and {
				sx = _G.QapPos.X.Scale,
				ox = _G.QapPos.X.Offset,
				sy = _G.QapPos.Y.Scale,
				oy = _G.QapPos.Y.Offset,
			} or nil,
			AutoSelectBrainrotName = tostring(_G.AutoSelectBrainrotName or ""),
			AutoSelectBrainrotSlot = tonumber(_G.AutoSelectBrainrotSlot) or 0,
			QuickAP = _G.QuickAP,
			Aimbot = flag3,
			antiRagdollEnabled = flag2,
			RagdollBypass = _G.RagdollBypass,
			AntiGummy = _G.antiGummyEnabled,
			DropBrainrotEnabled = _G.DropBrainrotEnabled,
			ESPBaseEnabled = _G.ESPBaseEnabled,
			ESPBestEnabled = _G.ESPBestEnabled,
			AutoTurret = _G.AutoTurretEnabled,
			AutoReturnBase = _G.AutoReturnBase,
			FlashSpeed = _G.FlashSpeed,
			OrbitTravelMode = _G.OrbitTravelMode,
			OrbitGrappleSpeed = _G.OrbitGrappleSpeed,
			OrbitArrivalSpeed = _G.OrbitArrivalSpeed,
			TransportIndex = _G.TransportIndex,
			AntiSteal = _G.AntiSteal,
			QuickPickup = _G.QuickPickup,
			AntiStealMode = _G.AntiStealMode,
			AntiStealDelay = _G.AntiStealDelay,
			AntiStealAP = _G.AntiStealAP,
			dropPositionX = tbl3.X,
			dropPositionY = tbl3.Y,
			dropAutoOff = flag4,
			OrvynLayout = tonumber(_G.OrvynLayout) or 1,
		})
	end)
end

local v7 = fn20()
_G.OrbitAutoSteal = v7.OrbitAutoSteal ~= false
_G.OrvynLayout = tonumber(v7.OrvynLayout) or 1

for _, v8 in ipairs({ "ShowGiantPotion", "ShowFlashTeleport", "ShowFlyingCarpet" }) do
	if type(v7[v8]) == "boolean" then
		_G[v8] = v7[v8]
	end
end

if type(v7.QapPos) == "table" then
	local qapPos = v7.QapPos

	if type(qapPos.sx) == "number" and type(qapPos.ox) == "number" and type(qapPos.sy) == "number" and type(qapPos.oy) == "number" then
		_G.QapPos = UDim2.new(qapPos.sx, qapPos.ox, qapPos.sy, qapPos.oy)
	end
end

if v7.AutoResetOnBalloon ~= nil then
	_G.AutoResetOnBalloon = v7.AutoResetOnBalloon
end

if v7.AutoGiant ~= nil then
	_G.AutoGiant = v7.AutoGiant
end

if v7.AutoBlock ~= nil then
	_G.AutoBlock = v7.AutoBlock
end

if v7.BlockDelay ~= nil then
	_G.BlockDelay = v7.BlockDelay
end

if v7.APESPEnabled ~= nil then
	_G.APESPEnabled = v7.APESPEnabled
end

if v7.Aimbot ~= nil then
	flag3 = v7.Aimbot
end

if v7.antiRagdollEnabled ~= nil then
	flag2 = v7.antiRagdollEnabled
end

if v7.RagdollBypass ~= nil then
	_G.RagdollBypass = v7.RagdollBypass
end

if v7.ESPBaseEnabled ~= nil then
	_G.ESPBaseEnabled = v7.ESPBaseEnabled
end

if v7.ESPBestEnabled ~= nil then
	_G.ESPBestEnabled = v7.ESPBestEnabled
end

if v7.BackpackESP ~= nil then
	_G.BackpackESP = v7.BackpackESP
end

if v7.BrainrotHighlight ~= nil then
	_G.BrainrotHighlight = v7.BrainrotHighlight
end

if v7.FPSBoostEnabled ~= nil then
	_G.FPSBoostEnabled = v7.FPSBoostEnabled == true
end

if v7.AutoSelectBrainrot ~= nil then
	_G.AutoSelectBrainrot = v7.AutoSelectBrainrot == true
end

if v7.AutoSelectBrainrotName ~= nil then
	_G.AutoSelectBrainrotName = tostring(v7.AutoSelectBrainrotName)
end

if v7.AutoSelectBrainrotSlot ~= nil then
	_G.AutoSelectBrainrotSlot = tonumber(v7.AutoSelectBrainrotSlot) or 0
end

if v7.QuickAP ~= nil then
	_G.QuickAP = v7.QuickAP
end

if v7.AntiGummy ~= nil then
	_G.antiGummyEnabled = v7.AntiGummy
end

if v7.AutoTurret ~= nil then
	_G.AutoTurretEnabled = v7.AutoTurret
end

if v7.AutoReturnBase ~= nil then
	_G.AutoReturnBase = v7.AutoReturnBase
end

if v7.FlashSpeed ~= nil then
	_G.FlashSpeed = tonumber(v7.FlashSpeed) or 200
end

_G.OrbitArrivalSpeed = math.clamp(tonumber(v7.OrbitArrivalSpeed) or tonumber(_G.FlashSpeed) or 200, 20, 1000)
_G.OrbitTravelMode = v7.OrbitTravelMode == "Grapple" and "Grapple" or "Carpet"
_G.OrbitGrappleSpeed = math.clamp(tonumber(v7.OrbitGrappleSpeed) or 400, 100, 1000)
_G.FlashSpeed = 200
_G.OrbitArrivalSpeed = 200

if v7.TransportIndex ~= nil then
	_G.TransportIndex = tonumber(v7.TransportIndex) or 1
end

if v7.AntiSteal ~= nil then
	_G.AntiSteal = v7.AntiSteal
end

if v7.QuickPickup ~= nil then
	_G.QuickPickup = v7.QuickPickup
end

if _G.QuickPickup and _G._175_QuickPickup then
	task.defer(function()
		_G._175_QuickPickup.set(true)
	end)
end

if v7.AntiStealMode ~= nil then
	_G.AntiStealMode = v7.AntiStealMode
end

if v7.AntiStealDelay ~= nil then
	_G.AntiStealDelay = tonumber(v7.AntiStealDelay) or 1.8
end

if type(v7.AntiStealAP) == "table" then
	for k, v8 in pairs(v7.AntiStealAP) do
		_G.AntiStealAP[k] = v8
	end
end

if v7.dropPositionX ~= nil then
	tbl3.X = v7.dropPositionX
end

if v7.dropPositionY ~= nil then
	tbl3.Y = v7.dropPositionY
end

if v7.dropAutoOff ~= nil then
	flag4 = v7.dropAutoOff
end

if v7.DropBrainrotEnabled ~= nil then
	_G.DropBrainrotEnabled = v7.DropBrainrotEnabled

	if _G.DropBrainrotEnabled then
		task.spawn(function()
			fn13()
			flag7 = true
		end)
	end
end

local tbl5 = {}
local tbl6 = {}

local function fn21(arg)
	local character = arg.Character

	if character then
		local adminESP = character:FindFirstChild("AdminESP")

		if adminESP then
			pcall(function()
				adminESP:Destroy()
			end)
		end

		local adminTag = character:FindFirstChild("AdminTag")

		if adminTag then
			pcall(function()
				adminTag:Destroy()
			end)
		end

		local head = character:FindFirstChild("Head")

		if head then
			local adminTag2 = head:FindFirstChild("AdminTag")

			if adminTag2 then
				pcall(function()
					adminTag2:Destroy()
				end)
			end
		end
	end

	if tbl6[arg] then
		pcall(function()
			tbl6[arg]:Destroy()
		end)
	end

	tbl5[arg] = nil
	tbl6[arg] = nil
end

local function fn22(arg, arg2)
	local character = arg.Character
	if not character or arg == localPlayer then
		return
	end
	fn21(arg)
	if not arg2 then
		return
	end
	local humanoidRootPart = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Head")
	if not humanoidRootPart then
		return
	end
	local billboardGui = Instance.new("BillboardGui")
	billboardGui.Name = "AdminTag"
	billboardGui.Size = UDim2.new(0, 52, 0, 52)
	billboardGui.StudsOffset = Vector3.new(3.5, 7, 0)
	billboardGui.AlwaysOnTop = true
	billboardGui.Adornee = humanoidRootPart
	billboardGui.MaxDistance = 200
	billboardGui.Parent = character
	tbl6[arg] = billboardGui
	local imageLabel = Instance.new("ImageLabel")
	imageLabel.Size = UDim2.new(1, 0, 1, 0)
	imageLabel.BackgroundTransparency = 1
	imageLabel.Image = "rbxassetid://95529031547606"
	imageLabel.ScaleType = Enum.ScaleType.Fit
	imageLabel.Parent = billboardGui
end

local function fn23(arg)
	if not _G.APESPEnabled then
		return
	end

	if arg == localPlayer then
		return
	end

	if arg.Character then
		fn22(arg, arg:GetAttribute("AdminCommands") == true)
	else
		fn21(arg)
	end
end

local apEspConns = {}

local function fn24(arg)
	if arg == localPlayer then
		return
	end
	task.wait(0.5)
	fn23(arg)

	if apEspConns[arg] then
		for _, c in ipairs(apEspConns[arg]) do
			pcall(function() c:Disconnect() end)
		end
	end
	apEspConns[arg] = {}

	table.insert(apEspConns[arg], arg.CharacterAdded:Connect(function()
		task.wait(0.5)
		fn23(arg)
	end))

	table.insert(apEspConns[arg], arg:GetAttributeChangedSignal("AdminCommands"):Connect(function()
		fn23(arg)
	end))
end

local function fn25()
	for _, player in ipairs(Players:GetPlayers()) do
		fn24(player)
	end

	_G.APESPEnabled = true
end

local function fn26()
	_G.APESPEnabled = false

	for player, conns in pairs(apEspConns) do
		for _, c in ipairs(conns) do
			pcall(function() c:Disconnect() end)
		end
	end
	apEspConns = {}

	for _, player in ipairs(Players:GetPlayers()) do
		fn21(player)
	end

	for k in pairs(tbl5) do
		tbl5[k] = nil
	end

	for k in pairs(tbl6) do
		tbl6[k] = nil
	end
end

Players.ChildAdded:Connect(function(child)
	if child:IsA("Player") then
		task.wait(2)

		if _G.APESPEnabled then
			fn24(child)
		end
	end
end)

RunService.Heartbeat:Connect(function()
	if _G.APESPEnabled then
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= localPlayer and player.Character then
				local flag9 = player:GetAttribute("AdminCommands") == true
				local v8 = tbl5[player]

				if flag9 ~= (v8 and v8.FillColor == Color3.fromRGB(235, 35, 55)) then
					fn23(player)
				end
			end
		end
	end
end)

local character = localPlayer.Character
local humanoid = character and character:FindFirstChildOfClass("Humanoid")
local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
local currentCamera = Workspace.CurrentCamera

if not character then
	task.spawn(function()
		local character2 = localPlayer.Character or localPlayer.CharacterAdded:Wait()
		character = character2
		humanoid = character2:WaitForChild("Humanoid", 10)
		humanoidRootPart = character2:WaitForChild("HumanoidRootPart", 10)
		currentCamera = Workspace.CurrentCamera
	end)
end

local flag9 = false
local n2 = 0.3
local flag10 = false
local connection = nil
local prompt = nil
local slot = nil
local v8 = localPlayer
local resetCooldown = false
local startAntiRagdoll = nil

local function fn27(arg)
	local humanoid2 = arg:WaitForChild("Humanoid")
	local humanoidRootPart2 = arg:WaitForChild("HumanoidRootPart")
	local animator = humanoid2:FindFirstChildOfClass("Animator") or humanoid2:WaitForChild("Animator", 2)
	local vector = Vector3.zero
	local n3 = 0
	local flag11 = false

	pcall(function()
		humanoid2:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
		humanoid2:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
		humanoid2:SetStateEnabled(Enum.HumanoidStateType.Physics, false)
	end)

	local function fn28()
		local character2 = localPlayer.Character
		if not character2 then
			return false
		end

		for _, child in ipairs(character2:GetChildren()) do
			if child:IsA("Tool") then
				local str = child.Name:lower()
				if str:find("carpet") or str:find("fly") or str:find("cloud") or str:find("broom") or str:find("jet") or str:find("wing") or str:find("hover") or str:find("glider") or str:find("flying") then
					return true
				end
			end
		end

		return false
	end

	local function fn29()
		pcall(function()
			if resetCooldown then
				return
			end
			local currentCamera2 = workspace.CurrentCamera
			if not currentCamera2 then
				return
			end

			if currentCamera2.CameraType == Enum.CameraType.Scriptable then
				currentCamera2.CameraType = Enum.CameraType.Custom
			end

			local humanoid3 = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")

			if humanoid3 then
				currentCamera2.CameraSubject = humanoid3
			end
		end)
	end

	local function fn30()
		local state = humanoid2:GetState()
		return state == Enum.HumanoidStateType.Physics or state == Enum.HumanoidStateType.Ragdoll or state == Enum.HumanoidStateType.FallingDown or state == Enum.HumanoidStateType.GettingUp
	end

	local function fn31()
		local now = tick()
		if now - n3 < 0.05 then
			return
		end
		n3 = now

		pcall(function()
			local attribute = localPlayer:GetAttribute("RagdollEndTime")

			if attribute and attribute - workspace:GetServerTimeNow() > 0 then
				localPlayer:SetAttribute("RagdollEndTime", workspace:GetServerTimeNow())
			end
		end)

		for _, descendant in pairs(arg:GetDescendants()) do
			if descendant:IsA("BallSocketConstraint") or descendant:IsA("NoCollisionConstraint") or descendant:IsA("HingeConstraint") then
				pcall(function()
					descendant:Destroy()
				end)
			elseif descendant:IsA("Attachment") and (descendant.Name == "A" or descendant.Name == "B" or tostring(descendant.Name):find("Ragdoll")) then
				pcall(function()
					descendant:Destroy()
				end)
			elseif descendant:IsA("BodyVelocity") or descendant:IsA("BodyPosition") or descendant:IsA("BodyGyro") or descendant:IsA("LinearVelocity") and descendant.Name:lower():find("rag") then
				pcall(function()
					descendant:Destroy()
				end)
			elseif descendant:IsA("Motor6D") then
				descendant.Enabled = true
			end
		end

		if animator then
			for _, v9 in pairs(animator:GetPlayingAnimationTracks()) do
				local str = v9.Animation and v9.Animation.Name:lower() or ""

				if str:find("rag") or str:find("fall") or str:find("hurt") or str:find("down") then
					pcall(function()
						v9:Stop(0)
					end)
				end
			end
		end
	end

	local function fn32()
		pcall(function()
			local playerScripts = localPlayer:FindFirstChild("PlayerScripts")
			playerScripts = playerScripts and playerScripts:FindFirstChild("PlayerModule")

			if playerScripts then
				local ok, result = pcall(require, playerScripts)

				if ok and result and result.GetControls then
					result:GetControls():Enable()
				end
			end
		end)
	end

	local function fn33()
		if fn28() then
			return
		end
		humanoidRootPart2.Anchored = false

		pcall(function()
			humanoidRootPart2.AssemblyLinearVelocity = Vector3.zero
			humanoidRootPart2.AssemblyAngularVelocity = Vector3.zero
		end)

		for _, descendant in ipairs(arg:GetDescendants()) do
			if descendant:IsA("Motor6D") then
				descendant.Enabled = true
			end
		end

		pcall(function()
			humanoid2:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
			humanoid2:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
			humanoid2:SetStateEnabled(Enum.HumanoidStateType.Physics, false)
		end)

		humanoid2.PlatformStand = false
		humanoid2.Sit = false

		if humanoid2.Health > 0 then
			humanoid2:ChangeState(Enum.HumanoidStateType.Running)
		end

		fn29()
		fn32()
	end

	local connection2 = humanoid2.StateChanged:Connect(function(old, new)
		if not flag2 then
			return
		end

		if fn28() then
			return
		end

		if fn30() or new == Enum.HumanoidStateType.Physics or new == Enum.HumanoidStateType.Ragdoll or new == Enum.HumanoidStateType.FallingDown then
			flag11 = true
			fn31()
			fn33()
		else
			flag11 = false
			fn29()
		end
	end)

	table.insert(tbl2, connection2)
	table.insert(tbl, connection2)

	local connection3 = humanoid2:GetPropertyChangedSignal("PlatformStand"):Connect(function()
		if not flag2 or fn28() then
			return
		end

		if humanoid2.PlatformStand then
			task.defer(function()
				if flag2 then
					fn33()
					fn31()
				end
			end)
		end
	end)

	table.insert(tbl2, connection3)
	table.insert(tbl, connection3)

	local connection4 = RunService.Heartbeat:Connect(function()
		if not flag2 then
			return
		end

		if fn28() then
			return
		end
		local attribute = localPlayer:GetAttribute("RagdollEndTime")

		if attribute and attribute - workspace:GetServerTimeNow() > 0 then
			flag11 = true

			pcall(function()
				localPlayer:SetAttribute("RagdollEndTime", workspace:GetServerTimeNow())
			end)
		end

		if fn30() or humanoid2.PlatformStand then
			flag11 = true
		end

		if flag11 then
			fn31()

			pcall(function()
				humanoid2.PlatformStand = false
				humanoid2.Sit = false

				if humanoidRootPart2 and humanoidRootPart2.Parent then
					humanoidRootPart2.Anchored = false
					local assemblyLinearVelocity = humanoidRootPart2.AssemblyLinearVelocity

					if (assemblyLinearVelocity - vector).Magnitude > 40 and assemblyLinearVelocity.Magnitude > 25 then
						humanoidRootPart2.AssemblyLinearVelocity = assemblyLinearVelocity.Unit * math.min(assemblyLinearVelocity.Magnitude, 18)
					end

					vector = humanoidRootPart2.AssemblyLinearVelocity
				end

				if humanoid2.Health > 0 and fn30() then
					humanoid2:ChangeState(Enum.HumanoidStateType.Running)
				end
			end)

			fn29()
			fn32()

			if not fn30() and not humanoid2.PlatformStand then
				flag11 = false
			end
		end
	end)

	table.insert(tbl2, connection4)
	table.insert(tbl, connection4)

	local connection5 = arg.DescendantAdded:Connect(function(descendant)
		if not flag2 or fn28() then
			return
		end

		if descendant:IsA("BallSocketConstraint") or descendant:IsA("NoCollisionConstraint") or descendant:IsA("HingeConstraint") or descendant:IsA("Attachment") and tostring(descendant.Name):find("Ragdoll") then
			task.defer(function()
				if flag2 and descendant.Parent then
					pcall(function()
						descendant:Destroy()
					end)
				end
			end)
		end
	end)

	table.insert(tbl2, connection5)
	table.insert(tbl, connection5)
	fn31()
	fn33()
end

startAntiRagdoll = function()
	for _, v9 in pairs(tbl2) do
		pcall(function()
			v9:Disconnect()
		end)
	end

	tbl2 = {}

	task.spawn(function()
		local character2 = v8.Character or v8.CharacterAdded:Wait()

		if character2 then
			fn27(character2)
		end
	end)
end

local function fn28()
	for _, v9 in pairs(tbl2) do
		pcall(function()
			v9:Disconnect()
		end)
	end

	tbl2 = {}

	pcall(function()
		local character2 = localPlayer.Character
		character2 = character2 and character2:FindFirstChildOfClass("Humanoid")

		if character2 then
			character2:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			character2:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			character2:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
		end
	end)
end

local connection2 = v8.CharacterAdded:Connect(function(character2)
	if not flag2 then
		return
	end

	for _, v9 in pairs(tbl2) do
		pcall(function()
			v9:Disconnect()
		end)
	end

	tbl2 = {}

	task.spawn(function()
		fn27(character2)
	end)
end)

table.insert(tbl, connection2)
local v9 = nil
local v10 = nil
local connection3 = nil
local connection4 = nil
local connection5 = nil

local fn29 = cloneref or function(arg)
	return arg
end

local fn30 = clonefunction or function(arg)
	return arg
end

local getconstants_ = debug and debug.getconstants or getconstants

local function fn31(arg)
	local n3 = arg or 100
	if not localPlayer.Character or not localPlayer.Character:FindFirstChild("HumanoidRootPart") then
		return nil
	end
	local position = localPlayer.Character.HumanoidRootPart.Position
	local v11 = nil

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= localPlayer and player.Character then
			local humanoid2 = player.Character:FindFirstChildOfClass("Humanoid")
			local humanoidRootPart2 = player.Character:FindFirstChild("HumanoidRootPart")

			if humanoidRootPart2 and humanoid2 and humanoid2.Health > 0 then
				local magnitude = (humanoidRootPart2.Position - position).Magnitude

				if magnitude < n3 then
					n3 = magnitude
					v11 = player
				end
			end
		end
	end

	return v11
end

local function fn32(arg)
	if not arg or not v9 or not v10 then
		return
	end
	local tbl7 = { arg.Position, arg }

	pcall(function()
		v10(v9, unpack(tbl7))
	end)
end

local function fn33(arg)
	if not arg or not v9 or not v10 then
		return
	end
	local character2 = localPlayer.Character
	local backpack = localPlayer:FindFirstChild("Backpack")
	backpack = backpack and backpack:FindFirstChild("Web Slinger") or character2 and character2:FindFirstChild("Web Slinger")

	if backpack and backpack:FindFirstChild("Handle") then
		local handle = backpack.Handle
		local tbl7 = { Vector3.new(arg.Position.X, arg.Position.Y, arg.Position.Z), arg, handle }

		pcall(function()
			v10(v9, unpack(tbl7))
		end)
	end
end

local function fn34()
	local character2 = localPlayer.Character
	local backpack = localPlayer:FindFirstChild("Backpack")
	backpack = backpack and backpack:FindFirstChild("Laser Cape") or character2 and character2:FindFirstChild("Laser Cape")
	if not backpack then
		return
	end

	if connection3 then
		pcall(function()
			connection3:Disconnect()
		end)
	end

	connection3 = backpack.Activated:Connect(function()
		if not flag3 then
			return
		end
		local v11 = fn31(100)

		if v11 and v11.Character then
			local humanoidRootPart2 = v11.Character:FindFirstChild("HumanoidRootPart")

			if humanoidRootPart2 then
				fn32(humanoidRootPart2)
			end
		end
	end)
end

local function fn35()
	local character2 = localPlayer.Character
	local backpack = localPlayer:FindFirstChild("Backpack")
	backpack = backpack and backpack:FindFirstChild("Web Slinger") or character2 and character2:FindFirstChild("Web Slinger")
	if not backpack then
		return
	end

	if connection4 then
		pcall(function()
			connection4:Disconnect()
		end)
	end

	connection4 = backpack.Activated:Connect(function()
		if not flag3 then
			return
		end
		local v11 = fn31(100)

		if v11 and v11.Character then
			local humanoidRootPart2 = v11.Character:FindFirstChild("HumanoidRootPart")

			if humanoidRootPart2 then
				fn33(humanoidRootPart2)
			end
		end
	end)
end

local function fn36()
	if flag3 then
		pcall(fn34)
		pcall(fn35)
	else
		if connection3 then
			pcall(function()
				connection3:Disconnect()
			end)

			connection3 = nil
		end

		if connection4 then
			pcall(function()
				connection4:Disconnect()
			end)

			connection4 = nil
		end
	end
end

task.spawn(function()
	local packages = ReplicatedStorage:WaitForChild("Packages", 30)
	if not packages then
		return
	end
	local net = packages:WaitForChild("Net", 30)
	if not net then
		return
	end

	while true do
		if not v9 and not flag then
			if getconnections and getconstants_ then
				local flag11 = false

				for _, child in ipairs(net:GetChildren()) do
					if child:IsA("RemoteEvent") then
						local ok, result = pcall(getconnections, child.OnClientEvent)

						if ok and type(result) == "table" then
							for _, v11 in ipairs(result) do
								if v11 and type(v11.Function) == "function" then
									local ok2, result2 = pcall(getconstants_, v11.Function)

									if ok2 and type(result2) == "table" then
										for _, v12 in ipairs(result2) do
											if v12 == "PaintballHitted" then
												v9 = fn29(child)
												v10 = fn30(v9.FireServer)
												flag11 = true
												break
											end
										end
									end
								end

								if not flag11 then
									continue
								end
								break
							end
						end
					end

					if not flag11 then
						continue
					end
					break
				end
			end

			if v9 then
				fn36()
				break
			else
				task.wait(1)
				continue
			end
		end

		break
	end
end)

localPlayer.CharacterAdded:Connect(function(character2)
	task.wait(0.3)
	fn36()

	if character2 then
		character2.ChildAdded:Connect(function()
			task.wait(0.1)
			fn36()
		end)
	end
end)

if localPlayer.Character then
	localPlayer.Character.ChildAdded:Connect(function()
		task.wait(0.1)
		fn36()
	end)
end

if localPlayer.Backpack then
	connection5 = localPlayer.Backpack.ChildAdded:Connect(function()
		task.wait(0.1)
		fn36()
	end)

	table.insert(tbl, connection5)
end

local flag11 = false
local n3 = 0.4
local n4 = 50000
local flag12 = true
local n5 = 0.6
local n6 = 6
local flag13 = false

local function fn37(arg)
	if arg:IsA("BasePart") or arg:IsA("Decal") then
		arg.LocalTransparencyModifier = 1
	end
end

local function vampireInstaReset()
	if flag13 then
		return
	end
	local character2 = localPlayer.Character
	if not character2 or not character2.Parent then
		return
	end
	local humanoid2 = character2:FindFirstChildOfClass("Humanoid")
	if not humanoid2 or humanoid2.Health <= 0 then
		return
	end
	local rootPart = humanoid2.RootPart or character2:FindFirstChild("HumanoidRootPart")
	flag13 = true
	flag11 = true

	pcall(function()
		localPlayer:SetAttribute("Balloon", false)
		character2:SetAttribute("Balloon", false)
	end)

	task.spawn(function()
		local currentCamera2 = workspace.CurrentCamera
		local cFrame = currentCamera2 and currentCamera2.CFrame or CFrame.new()
		local cameraType = currentCamera2 and currentCamera2.CameraType or Enum.CameraType.Custom

		pcall(function()
			currentCamera2.CameraType = Enum.CameraType.Scriptable

			RunService:BindToRenderStep("175_FunnyHubInstaResetCam", Enum.RenderPriority.Camera.Value + 1, function()
				if currentCamera2 then
					currentCamera2.CFrame = cFrame
				end
			end)
		end)

		local connection6 = nil

		pcall(function()
			for _, descendant in ipairs(character2:GetDescendants()) do
				pcall(fn37, descendant)
			end

			connection6 = character2.DescendantAdded:Connect(function(descendant)
				pcall(fn37, descendant)
			end)
		end)

		local v11 = nil

		local connection7 = localPlayer.CharacterAdded:Connect(function(character3)
			v11 = character3
		end)

		local function fn38()
			pcall(function()
				humanoid2.PlatformStand = false
			end)

			pcall(function()
				humanoid2.Sit = false
			end)

			pcall(function()
				humanoid2.AutoRotate = true
			end)
		end

		fn38()

		for _, descendant in ipairs(character2:GetDescendants()) do
			if descendant:IsA("BasePart") then
				pcall(function()
					descendant.Anchored = false
				end)

				pcall(function()
					descendant.CanCollide = false
				end)
			elseif descendant.Name == "SeatWeld" then
				pcall(function()
					descendant:Destroy()
				end)
			end
		end

		local now = os.clock()

		local function fn39()
			if rootPart and rootPart.Parent then
				return rootPart
			end
			rootPart = humanoid2.RootPart or character2:FindFirstChild("HumanoidRootPart")
			if rootPart and rootPart.Parent then
				return rootPart
			end
			return nil
		end

		local n7 = os.clock() + n3

		while not v11 and os.clock() < n7 and humanoid2.Parent do
			fn38()

			pcall(function()
				humanoid2.HipHeight = 1e30
			end)

			local v12 = fn39()

			if v12 then
				pcall(function()
					v12.Anchored = false
				end)

				pcall(function()
					v12.AssemblyLinearVelocity = Vector3.new(0, 50000, 0)
				end)

				pcall(function()
					v12.Velocity = Vector3.new(0, 50000, 0)
				end)
			end

			RunService.Heartbeat:Wait()
		end

		local flag14 = true

		if flag12 then
			flag14 = not v11
		end

		if flag14 then
			local n8 = -500

			pcall(function()
				n8 = workspace.FallenPartsDestroyHeight
			end)

			local n9 = os.clock() + n5

			while true do
				if not v11 and os.clock() < n9 then
					local v12 = fn39()

					if v12 then
						pcall(function()
							v12.CFrame = CFrame.new(0, n8 - 500, 0)
						end)

						pcall(function()
							v12.AssemblyLinearVelocity = Vector3.new(0, -n4, 0)
						end)

						RunService.Heartbeat:Wait()
						continue
					end
				end

				break
			end
		end

		while not v11 and os.clock() - now < n6 do
			if humanoid2.Parent then
				pcall(function()
					humanoid2.Health = 0
				end)

				pcall(function()
					humanoid2:ChangeState(Enum.HumanoidStateType.Dead)
				end)
			end

			if character2.Parent then
				pcall(function()
					character2:BreakJoints()
				end)
			end

			task.wait(0.1)
		end

		pcall(function()
			connection7:Disconnect()
		end)

		if connection6 then
			pcall(function()
				connection6:Disconnect()
			end)
		end

		pcall(function()
			RunService:UnbindFromRenderStep("175_FunnyHubInstaResetCam")
		end)

		pcall(function()
			if currentCamera2 then
				currentCamera2.CameraType = cameraType == Enum.CameraType.Scriptable and Enum.CameraType.Custom or cameraType

				if v11 then
					local humanoid3 = v11:FindFirstChildOfClass("Humanoid") or v11:WaitForChild("Humanoid", 5)

					if humanoid3 then
						currentCamera2.CameraSubject = humanoid3
					end
				end
			end
		end)

		flag13 = false
		flag11 = false
	end)
end

local function fn38()
	pcall(vampireInstaReset)
end

_G.VampireInstaReset = vampireInstaReset
_G.ResetPlayer = vampireInstaReset
local connection6 = nil

connection6 = localPlayer:GetAttributeChangedSignal("Balloon"):Connect(function()
	if flag then
		pcall(function()
			connection6:Disconnect()
		end)

		return
	end

	if _G.AutoResetOnBalloon == true and localPlayer:GetAttribute("Balloon") == true then
		pcall(function()
			localPlayer:SetAttribute("Balloon", false)
			local character2 = localPlayer.Character

			if character2 then
				character2:SetAttribute("Balloon", false)
			end
		end)

		task.spawn(function()
			fn38()
		end)

		if _G.AutoGiant then
			task.spawn(function()
				task.wait(0.25)
				local function findTool(name)
					local char = localPlayer.Character
					local bp = localPlayer:FindFirstChildOfClass("Backpack")
					local n = string.lower(name)
					if char then
						for _, item in ipairs(char:GetChildren()) do
							if item:IsA("Tool") and string.find(string.lower(item.Name), n, 1, true) then
								return item
							end
						end
					end
					if bp then
						for _, item in ipairs(bp:GetChildren()) do
							if item:IsA("Tool") and string.find(string.lower(item.Name), n, 1, true) then
								return item
							end
						end
					end
					return nil
				end
				local v11 = findTool("giant potion")
				local character2 = localPlayer.Character
				character2 = character2 and character2:FindFirstChildOfClass("Humanoid")

				if v11 and character2 then
					character2:EquipTool(v11)
					task.wait(0.05)
					v11:Activate()
					task.wait(0.05)
					character2:UnequipTools()
				end
			end)
		end
	end
end)

table.insert(tbl, connection6)

local function fn39()
	local humanoid2 = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")

	if humanoid2 then
		local connection7 = humanoid2.Died:Connect(function()
			if _G.AutoResetOnBalloon then
				task.spawn(function()
					fn38()
				end)
			end
		end)

		table.insert(tbl, connection7)
	end
end

localPlayer.CharacterAdded:Connect(function()
	task.wait(0.3)
	fn39()
end)

fn39()

localPlayer.CharacterAdded:Connect(function(character2)
	flag11 = false

	task.spawn(function()
		local humanoid2 = character2:WaitForChild("Humanoid", 5)
		local humanoidRootPart2 = character2:WaitForChild("HumanoidRootPart", 5)
		task.wait(0.05)

		pcall(function()
			localPlayer:SetAttribute("Balloon", false)
			character2:SetAttribute("Balloon", false)

			if humanoid2 then
				humanoid2.PlatformStand = false
				humanoid2.Sit = false
				humanoid2.HipHeight = 2
			end

			if humanoidRootPart2 then
				humanoidRootPart2.Anchored = false
				humanoidRootPart2.CanCollide = true
			end

			local currentCamera2 = workspace.CurrentCamera

			if currentCamera2 and humanoid2 then
				currentCamera2.CameraType = Enum.CameraType.Custom
				currentCamera2.CameraSubject = humanoid2
			end
		end)
	end)
end)

local function fn40(arg, arg2)
	if not getconnections then
		return
	end
	local v11 = getconnections(arg[arg2])

	for _, v12 in ipairs(v11) do
		if v12.Function then
			task.spawn(v12.Function)
		end
	end
end

local function fn41(arg)
	local v11 = flag10
	local flag14

	if flag10 then
		flag14 = v11
	else
		flag14 = not arg
	end

	if flag14 or not arg.Parent then
		return
	end
	flag10 = true
	local n7 = 0.1

	pcall(function()
		if arg.HoldDuration and arg.HoldDuration > 0 then
			n7 = math.clamp(arg.HoldDuration, 0.05, 1.5)
		else
			n7 = 0.3
		end
	end)

	-- Auto Block: only for the grab that fires after a Flash / Swap Clone has
	-- ARRIVED at the position. Grabs before arrival never consume the arm.
	-- Block is TIMED to the grab: its click lands exactly when the grab hold
	-- finishes (hold duration n7). _G.FlashBlockOffset nudges it (seconds,
	-- negative = earlier, default 0.9 because the server finishes the grab ~0.9s
	-- after the prompt hold ends). Set _G.FlashBlockDelay to force a fixed delay instead.
	do
		local armedAt = _G.OrvynFlashBlockArmed
		if armedAt and os.clock() - armedAt > 60 then
			_G.OrvynFlashBlockArmed = nil
		elseif armedAt and _G.OrvynFlashArrivedAt and _G.AutoBlock == true then
			_G.OrvynFlashBlockArmed = nil
			_G.OrvynFlashArrivedAt = nil
			local blockDelay
			if _G.FlashBlockDelay ~= nil then
				blockDelay = tonumber(_G.FlashBlockDelay) or 0
			else
				-- fn8 waits fn6() + 0.05 before the click, so fire that much early
				local lead = fn6() + 0.05
				blockDelay = n7 + (tonumber(_G.FlashBlockOffset) or 0.9) - lead
			end
			task.delay(math.max(blockDelay, 0), function()
				pcall(fn9)
			end)
		elseif armedAt and _G.AutoBlock ~= true then
			_G.OrvynFlashBlockArmed = nil
		end
	end

	pcall(function()
		if fireproximityprompt then
			fireproximityprompt(arg, n7)
		end
	end)

	pcall(function()
		fn40(arg, "PromptButtonHoldBegan")
	end)

	task.wait(n7)

	pcall(function()
		fn40(arg, "PromptButtonHoldEnded")
		fn40(arg, "Triggered")
	end)

	pcall(function()
		if fireproximityprompt and arg and arg.Parent and arg.Enabled then
			fireproximityprompt(arg)
		end
	end)

	task.wait(0.05)
	flag10 = false
end

local connection7 = localPlayer.CharacterAdded:Connect(function(character2)
	if connection then
		pcall(function()
			connection:Disconnect()
		end)

		connection = nil
	end

	if type(_G._OrbitCancelTravel) == "function" then
		_G._OrbitCancelTravel("Respawned.")
	end

	character = character2
	humanoid = character2:WaitForChild("Humanoid")
	humanoidRootPart = character2:WaitForChild("HumanoidRootPart")
	currentCamera = Workspace.CurrentCamera
	flag9 = false
	flag10 = false
	task.wait()

	if humanoidRootPart then
		local linearVelocity = humanoidRootPart:FindFirstChild("LinearVelocity")

		if linearVelocity then
			linearVelocity:Destroy()
		end

		local attachment = humanoidRootPart:FindFirstChild("Attachment")

		if attachment then
			attachment:Destroy()
		end
	end
end)

table.insert(tbl, connection7)

local tbl7 = {
	{
		Positions = { Vector3.new(-345.4766, -6.0291, 1.5014) },
		CamOffset = Vector3.new(-354.1492, 4.035, 9.3823) - Vector3.new(-345.4766, -6.0291, 1.5014),
		CamAngles = { -0.8275, -0.6401, -0.576243 },
	},
	{
		Positions = { Vector3.new(-349.9259, -6.2791, -1.5767) },
		CamOffset = Vector3.new(-363.2081, 2.9403, 3.3074) - Vector3.new(-349.9259, -6.2791, -1.5767),
		CamAngles = { -1.007271, -0.967909, -0.916433 },
	},
	{
		Positions = { Vector3.new(-349.9259, -6.2791, -1.5758) },
		CamOffset = Vector3.new(-367.7556, 4.3232, 3.4983) - Vector3.new(-349.9259, -6.2791, -1.5758),
		CamAngles = { -1.062718, -1.0415, -0.997864 },
	},
	{
		Positions = { Vector3.new(-343.4199, -5.9197, 10.5505) },
		CamOffset = Vector3.new(-359.0885, 4.0544, 21.0001) - Vector3.new(-343.4199, -5.9197, 10.5505),
		CamAngles = { -0.681953, -0.861073, -0.551998 },
	},
	{
		Positions = { Vector3.new(-343.7608, -6.3272, -9.7994) },
		CamOffset = Vector3.new(-363.9226, -0.3924, -9.1459) - Vector3.new(-343.7608, -6.3272, -9.7994),
		CamAngles = { -1.424811, -1.351549, -1.421283 },
	},
	{
		Positions = { Vector3.new(-353.8207, -7.3018, 56.7123), Vector3.new(-317.9427, -7.002, 60.7723) },
		CamOffset = Vector3.new(-298.585, 3.3897424, 49.224636) - Vector3.new(-300.42212, -7.3018, 34.257305),
		CamAngles = { 0, 0.06, 0 },
		FixedCFrame = CFrame.new(-323.0857, -2.2188, 71.682) * CFrame.Angles(0, -0.44047141641185722, 0),
	},
	{
		Positions = { Vector3.new(-344.4383, -6.4281, 41.8672) },
		CamOffset = Vector3.new(-362.8094, -3.2299, 51.1552) - Vector3.new(-344.4383, -6.4281, 41.8672),
		CamAngles = { -0.181885, -1.095968, -0.162135 },
	},
	{
		Positions = { Vector3.new(-348.5228, -6.4281, 48.1022) },
		CamOffset = Vector3.new(-369.4075, -0.1123, 63.3763) - Vector3.new(-348.5228, -6.4281, 48.1022),
		CamAngles = { -0.30602, -0.916511, -0.245634 },
	},
	{
		Positions = { Vector3.new(-339.6349, -6.4281, 60.4164) },
		CamOffset = Vector3.new(-349.9293, -1.6218, 84.4119) - Vector3.new(-339.6349, -6.4281, 60.4164),
		CamAngles = { -0.137335, -0.401849, -0.054002 },
	},
	{
		Positions = { Vector3.new(-355.3322, -6.4281, 25.3526) },
		CamOffset = Vector3.new(-377.7117, 8.9106, 25.7208) - Vector3.new(-355.3322, -6.4281, 25.3526),
		CamAngles = { -1.544218, -1.016502, -1.53954 },
	},
	{
		Positions = { Vector3.new(-354.9932, -6.4281, -47.3879), Vector3.new(-331.5262, -6.4281, -47.3607) },
		CamOffset = Vector3.new(-333.2372, -9.9613, -64.2099) - Vector3.new(-331.5262, -6.4281, -47.3607),
		CamAngles = { 2.851853, -0.097011, 3.112724 },
	},
	{
		Positions = { Vector3.new(-354.9584, -6.4208, -42.652), Vector3.new(-338.729, -6.4281, -43.4713) },
		CamOffset = Vector3.new(-346.9807, -9.9578, -60.5865) - Vector3.new(-338.729, -6.4281, -43.4713),
		CamAngles = { 2.856299, -0.433315, 3.019061 },
	},
	{
		Positions = { Vector3.new(-354.8862, -6.2793, -37.9787), Vector3.new(-334.5183, -6.4281, -41.6819) },
		CamOffset = Vector3.new(-343.9747, -9.959, -57.3332) - Vector3.new(-334.5183, -6.4281, -41.6819),
		CamAngles = { 2.831168, -0.52207, 2.982964 },
	},
	{
		Positions = { Vector3.new(-351.8463, -6.5022, -37.0529), Vector3.new(-319.8298, -6.4281, -45.1476) },
		CamOffset = Vector3.new(-325.1408, -9.9618, -60.9837) - Vector3.new(-319.8298, -6.4281, -45.1476),
		CamAngles = { 2.834406, -0.309406, 3.045298 },
	},
	{
		Positions = { Vector3.new(-351.0894, -6.2833, -32.7751), Vector3.new(-317.917, -6.4281, -41.9999) },
		CamOffset = Vector3.new(-327.9996, -9.9581, -57.8876) - Vector3.new(-317.917, -6.4281, -41.9999),
		CamAngles = { 2.835549, -0.544183, 2.979445 },
	},
	{
		Positions = { Vector3.new(-338.2857, -6.4281, 57.206) },
		CamOffset = Vector3.new(-341.5551, -9.9642, 72.353) - Vector3.new(-338.2857, -6.4281, 57.206),
		CamAngles = { 0.320392, -0.202067, 0.066497 },
	},
	{
		Positions = { Vector3.new(-337.9285, -6.4281, 55.1757) },
		CamOffset = Vector3.new(-344.495, -9.9637, 69.4787) - Vector3.new(-337.9285, -6.4281, 55.1757),
		CamAngles = { 0.337895, -0.408747, 0.138758 },
	},
	{
		Positions = { Vector3.new(-332.1088, -6.4281, 53.1675) },
		CamOffset = Vector3.new(-338.829, -9.9674, 65.6692) - Vector3.new(-332.1088, -6.4281, 53.1675),
		CamAngles = { 0.382481, -0.462609, 0.177644 },
	},
	{
		Positions = { Vector3.new(-347.9923, -6.2933, -34.0232), Vector3.new(-328.579, -6.4281, -35.0857) },
		CamOffset = Vector3.new(-328.613, -10.0174, -40.4923) - Vector3.new(-328.579, -6.4281, -35.0857),
		CamAngles = { 2.387391, -0.004579, 3.137291 },
	},
	{
		Positions = { Vector3.new(-355.0801, -6.4404, -33.2302), Vector3.new(-321.5783, -6.4281, -33.5778) },
		CamOffset = Vector3.new(-321.6123, -10.0174, -38.9844) - Vector3.new(-321.5783, -6.4281, -33.5778),
		CamAngles = { 2.387391, -0.004579, 3.137291 },
	},
	{
		Positions = { Vector3.new(-351.5396, -7.5033, -41.797), Vector3.new(-314.088, -7.5033, -32.1806) },
		CamOffset = Vector3.new(-314.1147, -10.0174, -36.4214) - Vector3.new(-314.088, -7.5033, -32.1806),
		CamAngles = { 2.387391, -0.004579, 3.137291 },
		NeedJump = true,
	},
	{
		Positions = { Vector3.new(-351.5396, -7.5033, -41.797), Vector3.new(-306.8919, -7.5033, -33.9124) },
		CamOffset = Vector3.new(-306.923, -10.008, -38.86) - Vector3.new(-306.8919, -7.5033, -33.9124),
		CamAngles = { 2.4648, -0.004898, 3.137657 },
		NeedJump = true,
	},
	{
		Positions = { Vector3.new(-351.5396, -7.5033, -41.797), Vector3.new(-300.2759, -7.5033, -32.7047) },
		CamOffset = Vector3.new(-300.4669, -10.016, -37.044) - Vector3.new(-300.2759, -7.5033, -32.7047),
		CamAngles = { 2.399014, -0.032413, 3.111857 },
		NeedJump = true,
	},
	{
		Positions = { Vector3.new(-348.2407, -7.5033, 74.3719), Vector3.new(-330.0484, -7.5033, 48.183) },
		CamOffset = Vector3.new(-330.1124, -10.0063, 53.2779) - Vector3.new(-330.0484, -7.5033, 48.183),
		CamAngles = { 0.662308, -0.00991, 0.007727 },
		NeedJump = true,
	},
	{
		Positions = { Vector3.new(-348.2407, -7.5033, 74.3719), Vector3.new(-325.4576, -7.5033, 46.8182) },
		CamOffset = Vector3.new(-326.0541, -10.0104, 51.5397) - Vector3.new(-325.4576, -7.5033, 46.8182),
		CamAngles = { 0.700033, -0.09632, 0.080833 },
		NeedJump = true,
	},
	{
		Positions = { Vector3.new(-348.2407, -7.5033, 74.3719), Vector3.new(-324.6721, -7.5033, 47.2033) },
		CamOffset = Vector3.new(-326.6859, -10.0057, 51.9385) - Vector3.new(-324.6721, -7.5033, 47.2033),
		CamAngles = { 0.698024, -0.314979, 0.254268 },
		NeedJump = true,
	},
	{
		Positions = { Vector3.new(-348.2407, -7.5033, 74.3719), Vector3.new(-320.4196, -7.5033, 44.1) },
		CamOffset = Vector3.new(-322.9213, -10.0122, 49.5157) - Vector3.new(-320.4196, -7.5033, 44.1),
		CamAngles = { 0.876985, -0.422603, 0.397417 },
	},
}

local function fn42(arg)
	local char = localPlayer.Character or character
	if not char then
		return nil
	end

	for _, child in ipairs(char:GetChildren()) do
		if child:IsA("Tool") and child.Name:lower():find(arg:lower(), 1, true) then
			return child
		end
	end

	local bp = localPlayer:FindFirstChildOfClass("Backpack")
	if bp then
		for _, child in ipairs(bp:GetChildren()) do
			if child:IsA("Tool") and child.Name:lower():find(arg:lower(), 1, true) then
				return child
			end
		end
	end

	return nil
end

local tbl8 = {
	"Flying Carpet",
	"Magic Carpet",
	"Cloud",
	"Cupid's Wings",
	"Waverider",
	"Witch's Broom",
	"Santa's Sleigh",
}

_G.TransportIndex = tonumber(_G.TransportIndex) or 1
_G.FlashSpeed = tonumber(_G.FlashSpeed) or 200

local function fn43()
	local character2 = localPlayer.Character or character
	local humanoid2 = character2 and character2:FindFirstChildOfClass("Humanoid") or humanoid
	if not character2 or not humanoid2 then
		return false
	end
	local v11 = tbl8[math.clamp(tonumber(_G.TransportIndex) or 1, 1, #tbl8)]
	local carpet = nil

	local function fn44(arg, arg2)
		local v12 = string.lower(arg or "")
		local v13 = string.lower(arg2 or "")
		local pos = v12:find(v13, 1, true) or v13:find(v12, 1, true) or v12:find("carpet") and v13:find("carpet") or v12:find("wing") and v13:find("wing") or v12:find("broom") and v13:find("broom")
		local pos2

		if pos then
			pos2 = pos
		else
			pos2 = v12:find("waverider") and v13:find("waverider")
		end

		return pos2 or v12:find("sleigh") and v13:find("sleigh")
	end

	for _, child in ipairs(character2:GetChildren()) do
		if child:IsA("Tool") and fn44(child.Name, v11) then
			carpet = child
			break
		end
	end

	if not carpet then
		local backpack = localPlayer:FindFirstChildOfClass("Backpack")

		if backpack then
			for _, child in ipairs(backpack:GetChildren()) do
				if child:IsA("Tool") and fn44(child.Name, v11) then
					carpet = child
					break
				end
			end
		end
	end

	if not carpet then
		for _, v12 in ipairs(tbl8) do
			local v13 = fn42(v12)

			if v13 then
				carpet = v13
			else
				carpet = fn42(v12:match("^(%S+)") or v12)
			end

			if not carpet then
				continue
			end
			break
		end

		if not carpet then
			carpet = fn42("carpet") or fn42("broom") or fn42("wing")
		end
	end

	if not carpet then
		return false
	end

	pcall(function()
		humanoid2:UnequipTools()
		task.wait(0.03)
		humanoid2:EquipTool(carpet)
	end)

	task.wait(0.08)
	if carpet.Parent == character2 then
		-- Match Aurora Carpet Speed: activate once after the carpet is equipped.
		pcall(function() carpet:Activate() end)
	end
	return carpet.Parent == character2
end

local function fn44(arg)
	if not arg then
		return false
	end
	local plotSign = arg:FindFirstChild("PlotSign")

	if plotSign then
		local yourBase = plotSign:FindFirstChild("YourBase")
		if yourBase and yourBase:IsA("BillboardGui") and yourBase.Enabled then
			return true
		end
	end

	return false
end

local tbl9 = {}
local connection8 = nil

local function createBillboardGui(parent, adornee)
	if tbl9[parent.Name] then
		tbl9[parent.Name]:Destroy()
	end

	local billboardGui = Instance.new("BillboardGui")
	billboardGui.Name = "rznnq" .. parent.Name
	billboardGui.Size = UDim2.new(0, 50, 0, 25)
	billboardGui.StudsOffset = Vector3.new(0, 5, 0)
	billboardGui.AlwaysOnTop = true
	billboardGui.Adornee = adornee
	billboardGui.MaxDistance = 1000
	billboardGui.Parent = parent
	local textLabel = Instance.new("TextLabel")
	textLabel.Size = UDim2.new(1, 0, 1, 0)
	textLabel.BackgroundTransparency = 1
	textLabel.TextScaled = true
	textLabel.Font = Enum.Font.Arcade
	textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	textLabel.TextStrokeTransparency = 0
	textLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
	textLabel.Parent = billboardGui
	tbl9[parent.Name] = billboardGui
	return billboardGui
end

local function fn45()
	for k, v11 in pairs(tbl9) do
		if v11 then
			pcall(function()
				v11:Destroy()
			end)
		end

		tbl9[k] = nil
	end
end

local function fn46(arg)
	if not arg then
		return false
	end
	local attribute = arg:GetAttribute("Owner") or arg:GetAttribute("OwnerName") or arg:GetAttribute("Player")

	if type(attribute) == "string" and attribute ~= "" then
		for _, player in ipairs(Players:GetPlayers()) do
			if player.Name == attribute or player.DisplayName == attribute then
				return true
			end
		end
	elseif typeof(attribute) == "Instance" and attribute:IsA("Player") then
		return attribute.Parent ~= nil
	end

	local plotSign = arg:FindFirstChild("PlotSign")

	if plotSign then
		local tbl10 = {}

		for _, descendant in ipairs(plotSign:GetDescendants()) do
			if descendant:IsA("TextLabel") or descendant:IsA("TextBox") then
				local str = tostring(descendant.Text or "")

				if str ~= "" and str:lower() ~= "your base" and not str:find("empty") and not str:find("claim") then
					table.insert(tbl10, str)
				end
			end
		end

		for _, player in ipairs(Players:GetPlayers()) do
			if player == localPlayer then
				continue
			end
			local name = player.Name
			local displayName = player.DisplayName

			for _, v11 in ipairs(tbl10) do
				if v11 == name or v11 == displayName or v11:find(name, 1, true) or displayName and displayName ~= "" and v11:find(displayName, 1, true) then
					return true
				end
			end
		end
	end

	return false
end

local function fn47()
	local plots = Workspace:FindFirstChild("Plots")
	if not plots then
		return
	end

	for _, child in ipairs(plots:GetChildren()) do
		if fn44(child) or not fn46(child) then
			if tbl9[child.Name] then
				pcall(function()
					tbl9[child.Name]:Destroy()
				end)

				tbl9[child.Name] = nil
			end
		else
			local purchases = child:FindFirstChild("Purchases")
			purchases = purchases and purchases:FindFirstChild("PlotBlock")
			purchases = purchases and purchases:FindFirstChild("Main")
			local v11 = tbl9[child.Name]
			local remainingTime = purchases and purchases:FindFirstChild("BillboardGui") and purchases.BillboardGui:FindFirstChild("RemainingTime")

			if remainingTime and purchases then
				v11 = v11 or createBillboardGui(child, purchases)
				local textLabel = v11:FindFirstChildWhichIsA("TextLabel")

				if textLabel then
					textLabel.Text = remainingTime.Text
					textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
				end
			elseif v11 then
				pcall(function()
					v11:Destroy()
				end)

				tbl9[child.Name] = nil
			end
		end
	end
end

local function fn48()
	if connection8 then
		return
	end
	_G.ESPBaseEnabled = true
	connection8 = RunService.RenderStepped:Connect(fn47)
end

local function fn49()
	_G.ESPBaseEnabled = false

	if connection8 then
		connection8:Disconnect()
		connection8 = nil
	end

	fn45()
end

local function fn50(arg)
	if not arg or not arg.Parent or not arg.Enabled then
		return false
	end
	local attr = tostring(arg:GetAttribute("State") or ""):lower():gsub("%s+", "")
	local action = tostring(arg.ActionText or ""):lower():gsub("%s+", "")
	if attr == "steal" or attr == "grab" or action:find("steal") or action:find("grab") then
		return true
	end
	return false
end

local function fn51()
	local tbl10 = { Pending = false, Token = 0, Status = "Ready" }
	local v11 = nil
	local jobId = nil
	local tbl11 = nil

	local function fn52()
		local character2 = localPlayer.Character
		return character2, character2 and character2:FindFirstChildOfClass("Humanoid"), character2 and character2:FindFirstChild("HumanoidRootPart")
	end

	local function fn53(arg)
		local character2 = localPlayer.Character
		local backpack = localPlayer:FindFirstChildOfClass("Backpack")
		local v12 = character2 and character2:FindFirstChild(arg) or backpack and backpack:FindFirstChild(arg)
		return v12 and v12:IsA("Tool") and v12 or nil
	end

	local function fn54(arg)
		local children = arg:GetChildren()
		if #children < 8 then
			return nil
		end
		local tbl12 = {}
		local tbl13 = {}

		for _, child in ipairs(children) do
			local match, v12 = tostring(child.Name):match("^(R[EF])/(.+)$")

			if match and v12 and #v12 >= 32 and v12:match("^%x%x%x%x%x%x%x%x") then
				if match == "RE" then
					tbl12[v12] = child
				else
					tbl13[v12] = child
				end
			end
		end

		local v12 = nil
		local n7 = 0

		for k, v13 in pairs(tbl12) do
			if tbl13[k] then
				n7 += 1
				v12 = v13
			end
		end

		if n7 ~= 1 then
			return nil
		end

		for i, child in ipairs(children) do
			if child == v12 and i > 1 then
				local v13 = children[i - 1]
				if v13:IsA("RemoteEvent") then
					return v13
				end
			end
		end

		return nil
	end

	task.spawn(function()
		local now = os.clock()

		while not flag and os.clock() - now < 60 do
			local packages = ReplicatedStorage:FindFirstChild("Packages")
			packages = packages and packages:FindFirstChild("Net")

			if packages then
				local v12 = fn54(packages)

				if v12 then
					v11 = v12
					jobId = game.JobId
					return
				end
			end

			task.wait(1)
		end
	end)

	local function fn55(arg, arg2, arg3)
		local vector = Vector3.new(arg2.X - arg.Position.X, 0, arg2.Z - arg.Position.Z)
		if vector.Magnitude < 1 then
			return nil
		end
		local unit = vector.Unit
		local raycastParams = RaycastParams.new()
		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		raycastParams.FilterDescendantsInstances = { arg3 }
		local v12 = nil
		local v13 = nil

		local function fn56(arg4)
			if not arg4 then
				return
			end
			local n7 = arg4.Position - arg.Position
			local vector2 = Vector3.new(n7.X, 0, n7.Z)
			local magnitude = n7.Magnitude

			if magnitude >= 10 and magnitude <= 50 and vector2.Magnitude > 0.01 and vector2.Unit:Dot(unit) > 0 and (not v13 or magnitude < v13) then
				v12 = arg4
				v13 = magnitude
			end
		end

		for _, v14 in ipairs({ 9, 10, 11, 12, 13, 14, 16, 18, 21, 24, 28, 32, 36, 40, 45 }) do
			fn56(Workspace:Raycast(arg.Position + unit * v14 + Vector3.new(0, 3, 0), Vector3.new(0, -60, 0), raycastParams))
		end

		if not v12 then
			for _, v14 in ipairs({ 11, 14, 18, 24, 32, 42, 48 }) do
				fn56(Workspace:Raycast(arg.Position, unit * v14, raycastParams))
			end
		end

		return v12
	end

	local function fn56(arg, arg2, arg3, arg4)
		if not v11 or not v11.Parent or jobId ~= game.JobId then
			return false, "Grapple is not ready yet."
		end

		if localPlayer:GetAttribute("Stealing") then
			return false, "Grapple is unavailable while carrying a brainrot."
		end

		if (tonumber(arg:GetAttribute("CooldownTime")) or 0) > 0 then
			return false, "Grapple is on cooldown."
		end
		local v12 = fn55(arg4, arg2, arg3)
		if not v12 then
			return false, "No grapple surface found toward this route."
		end

		if not tbl11 then
			tbl11 = {}
			local tbl12 = {}

			local function fn57(arg5)
				if type(arg5) == "table" and not tbl12[arg5] then
					tbl12[arg5] = true
					table.insert(tbl11, arg5)
				end
			end

			pcall(function()
				fn57(require(ReplicatedStorage.Packages.PlayerMouse))
			end)

			pcall(function()
				if not getgc then
					return
				end

				for _, v13 in ipairs(getgc(true)) do
					if type(v13) == "table" and typeof(rawget(v13, "Hit")) == "CFrame" then
						local n7 = 0

						for k in pairs(v13) do
							n7 += 1
						end

						if n7 <= 3 then
							fn57(v13)
						end
					end
				end
			end)
		end

		local cframe = CFrame.new(v12.Position)
		local tbl12 = {}

		for i, v13 in ipairs(tbl11) do
			local v14 = rawget
			tbl12[i] = { rawget(v13, "Hit"), v14(v13, "Target") }

			pcall(function()
				v13.Hit = cframe
				v13.Target = v12.Instance
			end)
		end

		local currentCamera2 = Workspace.CurrentCamera
		local cFrame = currentCamera2 and currentCamera2.CFrame
		local cFrame2 = nil

		pcall(function()
			if not currentCamera2 then
				return
			end
			local mouseLocation = UserInputService:GetMouseLocation()
			local unit = currentCamera2.CFrame:VectorToObjectSpace(currentCamera2:ViewportPointToRay(mouseLocation.X, mouseLocation.Y).Direction).Unit
			local n7 = v12.Position - currentCamera2.CFrame.Position

			if n7.Magnitude > 0.01 then
				cFrame2 = CFrame.new(currentCamera2.CFrame.Position) * CFrame.lookAt(Vector3.zero, n7.Unit) * CFrame.lookAt(Vector3.zero, unit):Inverse()
				currentCamera2.CFrame = cFrame2
			end
		end)

		local ok = pcall(function()
			v11:FireServer((v12.Position - arg4.Position).Magnitude / 120, v12.Position)
		end)

		task.spawn(function()
			for i = 1, 4 do
				if not flag then
					if currentCamera2 and cFrame2 then
						currentCamera2.CFrame = cFrame2
					end

					for _, v13 in ipairs(tbl11) do
						pcall(function()
							v13.Hit = cframe
							v13.Target = v12.Instance
						end)
					end

					RunService.Heartbeat:Wait()
					continue
				end

				break
			end

			if currentCamera2 and cFrame then
				pcall(function()
					currentCamera2.CFrame = cFrame
				end)
			end

			for i, v13 in ipairs(tbl11) do
				pcall(function()
					v13.Hit = tbl12[i][1]
					v13.Target = tbl12[i][2]
				end)
			end
		end)

		return ok, ok and nil or "Grapple activation failed."
	end

	tbl10.CarpetSeconds = function(arg, arg2)
		if arg <= 5 then
			return 0
		end
		local log = math.log
		return (math.max(0, arg - 20) + 20 * log(math.min(arg, 20) / 5)) / arg2
	end

	tbl10.RouteSeconds = function(arg, arg2, arg3, arg4)
		local n7 = 0

		for _, v12 in ipairs(arg2) do
			local n8 = v12 - arg

			if arg4 == "Grapple" then
				n7 += math.max(math.max(0, n8.Magnitude - 3) / arg3, math.max(0, n8.Y - 3) / 60)
				arg = v12
			else
				n7 += tbl10.CarpetSeconds(Vector3.new(n8.X, 0, n8.Z).Magnitude, arg3)
				arg = v12
			end
		end

		return n7
	end

	tbl10.Cancel = function(status)
		tbl10.Token = tbl10.Token + 1
		tbl10.Pending = false

		if tbl10.Velocity then
			tbl10.Velocity:Destroy()
			tbl10.Velocity = nil
		end

		if tbl10.Attachment then
			tbl10.Attachment:Destroy()
			tbl10.Attachment = nil
		end

		if tbl10.Root and tbl10.Root.Parent then
			tbl10.Root.AssemblyLinearVelocity = Vector3.zero
			tbl10.Root.AssemblyAngularVelocity = Vector3.zero
		end

		tbl10.Root = nil

		if status then
			tbl10.Status = status
		end
	end

	tbl10.Begin = function(arg, arg2)
		tbl10.Cancel()
		local token = tbl10.Token
		local v12, v13, v14 = fn52()
		if not v12 or not v13 or not v14 or v13.Health <= 0 then
			return nil
		end
		local str = _G.OrbitTravelMode == "Grapple" and "Grapple" or "Carpet"
		local n7 = math.clamp(tonumber(str == "Grapple" and _G.OrbitGrappleSpeed or _G.FlashSpeed) or 180, 100, 1000)
		local n8 = math.clamp(tonumber(_G.OrbitArrivalSpeed) or 200, 20, 1000)
		local n9 = os.clock() + 0.11 + tbl10.RouteSeconds(v14.Position, arg, n8, "Carpet")
		local grappleHook = str == "Grapple" and fn53("Grapple Hook")
		if str == "Grapple" and not grappleHook then
			tbl10.Status = "Grapple Hook is missing."
			return nil
		end

		if str == "Grapple" and (not v11 or not v11.Parent) then
			tbl10.Status = "Grapple is not ready yet. Try again shortly."
			return nil
		end
		tbl10.Pending = true

		local function fn57()
			return token == tbl10.Token and not flag and localPlayer.Character == v12 and v14.Parent and v13.Health > 0 and arg2 and arg2.Parent
		end

		local function fn58(status)
			if token == tbl10.Token then
				tbl10.Pending = false
				tbl10.Status = status
			end

			if v14.Parent then
				v14.AssemblyLinearVelocity = Vector3.zero
				v14.AssemblyAngularVelocity = Vector3.zero
			end

			return nil
		end

		local n10 = str == "Grapple" and 0.27 or 0.11
		local v15 = tbl10.RouteSeconds(v14.Position, arg, n7, str)
		local n11 = math.max(0, n9 - os.clock() - n10 - v15)
		local n12 = os.clock() + n11

		while os.clock() < n12 do
			if not fn57() then
				return (fn58("Travel cancelled."))
			end
			v14.AssemblyLinearVelocity = Vector3.zero
			tbl10.Status = string.format("%s · starts in %.2fs", str, n12 - os.clock())
			RunService.Heartbeat:Wait()
		end

		if not fn57() then
			return (fn58("Travel cancelled."))
		end

		if str == "Grapple" then
			v13:EquipTool(grappleHook)
			local n13 = os.clock() + 0.5

			while grappleHook.Parent ~= v12 and os.clock() < n13 do
				if not fn57() then
					return (fn58("Travel cancelled."))
				end
				RunService.Heartbeat:Wait()
			end

			if grappleHook.Parent ~= v12 then
				return (fn58("Could not equip Grapple Hook."))
			end
			local v16, v17 = fn56(grappleHook, arg[1], v12, v14)
			if not v16 then
				return (fn58(v17))
			end
			task.wait(0.08)
			if not fn57() then
				return (fn58("Travel cancelled."))
			end
			v13:UnequipTools()
			task.wait(0.08)
		end

		if not fn57() then
			return (fn58("Travel cancelled."))
		end
		local v16 = fn43()
		if not fn57() then
			return (fn58("Travel cancelled."))
		end

		if not v16 then
			return (fn58("A carpet or selected flying transport is required."))
		end

		local function fn59()
			local tbl12 = {}
			if str ~= "Grapple" then
				return tbl12
			end
			local position = v14.Position
			local raycastParams = RaycastParams.new()
			raycastParams.FilterType = Enum.RaycastFilterType.Exclude
			local filterDescendantsInstances = {}

			for _, player in ipairs(Players:GetPlayers()) do
				if player.Character then
					table.insert(filterDescendantsInstances, player.Character)
				end
			end

			raycastParams.FilterDescendantsInstances = filterDescendantsInstances

			for i = 1, 3 do
				local vector = Vector3.new(arg[1].X - position.X, 0, arg[1].Z - position.Z)

				if not (vector.Magnitude < 1) then
					local n13 = position + vector.Unit * math.min(20, vector.Magnitude)
					local hit = Workspace:Raycast(position, n13 - position, raycastParams)

					if not (hit and hit.Instance.CanCollide) then
						table.insert(tbl12, n13)
						position = n13
						continue
					end
				end

				break
			end

			return tbl12
		end

		local v17 = fn59()
		local n13 = n9 - tbl10.RouteSeconds(v17[#v17] or v14.Position, arg, n7, str) + #v17 / 60

		while os.clock() < n13 do
			if not fn57() then
				return (fn58("Travel cancelled."))
			end
			v14.AssemblyLinearVelocity = Vector3.zero
			tbl10.Status = string.format("%s · starts in %.2fs", str, n13 - os.clock())
			RunService.Heartbeat:Wait()
		end

		if not fn57() then
			return (fn58("Travel cancelled."))
		end

		if str == "Grapple" then
			local v18 = fn59()

			for _, v19 in ipairs(v18) do
				if not fn57() then
					return (fn58("Travel cancelled."))
				end
				v14.CFrame = v14.CFrame - v14.Position + v19
				v14.AssemblyLinearVelocity = Vector3.zero
				v14.AssemblyAngularVelocity = Vector3.zero
				RunService.Heartbeat:Wait()
			end
		end

		if not fn57() then
			return (fn58("Travel cancelled."))
		end
		tbl10.Pending = false
		tbl10.Status = string.format("%s · %d speed", str, n7)
		local routeSeconds = tbl10.RouteSeconds
		local position = v14.Position

		return {
			Mode = str,
			Speed = n7,
			Deadline = n9,
			Root = v14,
			Character = v12,
			Token = token,
			Timeout = os.clock() + routeSeconds(position, arg, math.min(n7, 200), str) + 3,
		}
	end

	_G._OrbitCancelTravel = tbl10.Cancel
	return tbl10
end

local v11 = fn51()
local n7 = 20

local function fn52(arg, arg2)
	local v12 = tbl7[arg2] or tbl7[1]
	local positions = v12.Positions or { v12.Position }
	local flag14 = v12.NeedJump == true

	if arg2 >= 19 and arg2 <= 27 then
		flag14 = true
	end

	if connection then
		pcall(function()
			connection:Disconnect()
		end)

		connection = nil
	end

	if not humanoidRootPart or not humanoid then
		return
	end
	flag9 = true

	if _G.AutoReturnBase then
		task.spawn(function()
			local n8 = tick() + 12

			while tick() < n8 and not flag do
				local flag15 = false

				pcall(function()
					flag15 = localPlayer:GetAttribute("Stealing") == true or localPlayer:GetAttribute("IsStealing") == true
				end)

				if flag15 then
					local flag16 = false

					pcall(function()
						local humanoidRootPart2 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
						if not humanoidRootPart2 then
							return
						end
						local plots = Workspace:FindFirstChild("Plots")

						if plots then
							for _, child in ipairs(plots:GetChildren()) do
								local plotSign = child:FindFirstChild("PlotSign")
								local yourBase = plotSign and plotSign:FindFirstChild("YourBase")

								if yourBase and yourBase.Enabled then
									local ok, result = pcall(function()
										return child:GetPivot().Position
									end)

									if ok and result and (humanoidRootPart2.Position - result).Magnitude < 90 then
										flag16 = true
									end
								end
							end
						end
					end)

					if not flag16 then
						if connection then
							pcall(function()
								connection:Disconnect()
							end)
							connection = nil
						end

						flag9 = false
						if v11 and v11.Cancel then
							v11.Cancel("Returning to base.")
						end
						if type(_G._175_StartReturnBase) == "function" then
							pcall(_G._175_StartReturnBase)
						end

						return
					end
				end

				task.wait(0.05)
			end
		end)
	end

	local ok, result = pcall(v11.Begin, positions, arg)

	if not ok or not result then
		if not ok then
			v11.Cancel("Travel could not start.")
			warn("[Intent] " .. tostring(result))
		end

		flag9 = false
		return
	end

	local speed = result.Speed
	local n8 = 70
	local flag15 = false

	-- Use the same direct AssemblyLinearVelocity movement as Carpet Speed.
	-- No TweenService CFrame tween or LinearVelocity actuator is used here.
	local attachment = nil
	local linearVelocity = nil
	v11.Velocity = nil
	v11.Attachment = nil
	v11.Root = humanoidRootPart
	-- Same as Carpet Speed: remove the carpet's flight movers and stop the
	-- sit animation so nothing fights the direct velocity.
	local function isFlightMover(child)
		return child.Name == "FlightHold" or child.Name == "FlightPower" or child.Name == "FlightSpin"
	end
	local function stripCarpetMovers()
		if not humanoidRootPart or not humanoidRootPart.Parent then
			return
		end
		for _, child in ipairs(humanoidRootPart:GetChildren()) do
			if isFlightMover(child) then
				pcall(function() child:Destroy() end)
			end
		end
		if humanoid then
			for _, track in ipairs(humanoid:GetPlayingAnimationTracks()) do
				if track.Name:lower():find("sit") then
					pcall(function() track:Stop() end)
				end
			end
		end
	end
	local moverWatcher = humanoidRootPart.ChildAdded:Connect(function(child)
		if isFlightMover(child) then
			task.defer(function()
				if child and child.Parent then
					pcall(function() child:Destroy() end)
				end
			end)
		end
	end)
	local function stopMoverWatcher()
		if moverWatcher then
			moverWatcher:Disconnect()
			moverWatcher = nil
		end
	end
	local function setCarpetMotion(vector)
		if humanoidRootPart and humanoidRootPart.Parent then
			stripCarpetMovers()
			humanoidRootPart.AssemblyLinearVelocity = vector
		end
	end
	local n9 = 1
	local flag16 = false

	local function fn53(arg3)
		if linearVelocity and linearVelocity.Parent then linearVelocity:Destroy() end
		if attachment and attachment.Parent then attachment:Destroy() end

		if result.Root and result.Root.Parent then
			result.Root.AssemblyLinearVelocity = Vector3.zero
			result.Root.AssemblyAngularVelocity = Vector3.zero
		end

		stopMoverWatcher()

		if connection then
			connection:Disconnect()
			connection = nil
		end

		v11.Cancel(arg3)
		flag9 = false
	end

	connection = RunService.Heartbeat:Connect(function(deltaTime)
		if flag or v11.Token ~= result.Token or humanoidRootPart ~= result.Root or localPlayer.Character ~= result.Character or not humanoidRootPart or not humanoid or not humanoidRootPart.Parent or humanoid.Health <= 0 or not arg or not arg.Parent then
			fn53("Travel cancelled.")
			return
		end
		local timeout = result.Timeout
		if os.clock() > timeout then
			fn53("Approach timed out.")
			return
		end

		if flag16 then
			setCarpetMotion(Vector3.new(0, humanoidRootPart.AssemblyLinearVelocity.Y, 0))
			return
		end
		local v13 = positions[n9]
		if not v13 then
			return
		end
		local position = humanoidRootPart.Position
		local vector = result.Mode == "Grapple" and v13 - position or Vector3.new(v13.X - position.X, 0, v13.Z - position.Z)
		local magnitude = vector.Magnitude
		local v14 = positions[#positions]
		local magnitude2 = Vector3.new(v14.X - position.X, 0, v14.Z - position.Z).Magnitude

		if _G.OrbitAutoSteal ~= false and magnitude2 <= n8 and not flag15 then
			flag15 = true
			if _G.OrvynFlashBlockArmed then
				_G.OrvynFlashArrivedAt = os.clock() -- flash reached the grab position
			end

			task.spawn(function()
				for i = 1, 10 do
					local v15 = flag
					local flag17

					if flag then
						flag17 = v15
					else
						flag17 = _G.OrbitAutoSteal == false
					end

					flag17 = flag17 or not arg or not arg.Parent

					if not flag17 then
						if not flag10 then
							fn41(arg)
						end

						task.wait(0.4)
						continue
					end

					break
				end
			end)
		end

		-- Aurora Carpet Speed is constant horizontal velocity; do not ease
		-- the movement near a waypoint.
		local n10 = 1

		if magnitude <= (result.Mode == "Grapple" and 3 or 5) then
			if n9 < #positions then
				flag16 = true
				setCarpetMotion(Vector3.new(0, humanoidRootPart.AssemblyLinearVelocity.Y, 0))
				humanoidRootPart.AssemblyLinearVelocity = Vector3.zero

				task.spawn(function()
					n9 += 1
					flag16 = false
				end)

				return
			end

			setCarpetMotion(Vector3.new(0, humanoidRootPart.AssemblyLinearVelocity.Y, 0))
			humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
			local deadline = result.Deadline
			if os.clock() < deadline then
				return
			end
			stopMoverWatcher()
			v11.Status = "Arrived."
			v11.Velocity = nil
			v11.Attachment = nil
			v11.Root = nil
			if linearVelocity and linearVelocity.Parent then linearVelocity:Destroy() end
			if attachment and attachment.Parent then attachment:Destroy() end
			humanoidRootPart.CFrame = CFrame.new(v13)

			if connection then
				pcall(function()
					connection:Disconnect()
				end)

				connection = nil
			end

			task.wait(0.1)
			currentCamera.CameraType = Enum.CameraType.Scriptable

			if v12.FixedCFrame then
				currentCamera.CFrame = v12.FixedCFrame
			else
				currentCamera.CFrame = CFrame.new(humanoidRootPart.Position + v12.CamOffset) * CFrame.Angles(unpack(v12.CamAngles))
			end

			humanoid:UnequipTools()
			task.wait(0.05)

			if flag14 then
				humanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 55, 0)
				task.wait(0.06)
			end

			local flash = fn42("flash")

			if flash then
				humanoid:EquipTool(flash)
				task.wait(0.06)
				flash:Activate()

				if arg2 == 6 then
					pcall(function()
						workspace.CurrentCamera.CFrame = CFrame.new(-299.38, -3.06, 29.14, 0.914, -0.035, 0.405, 0, 0.996, 0.086, -0.407, -0.078, 0.91)
					end)
				end
			end

			task.wait(0.08)

			if _G.AutoGiant then
				local v15 = fn42("giant potion")

				if v15 then
					humanoid:EquipTool(v15)
					task.wait(0.08)
					v15:Activate()

					if _G.RagdollBypass then
						task.spawn(function()
							task.wait(0.35)

							pcall(function()
								local adminPanel = playerGui:FindFirstChild("AdminPanel")
								local adminPanel2 = adminPanel and adminPanel:FindFirstChild("AdminPanel")
								adminPanel2 = adminPanel2 and adminPanel2:FindFirstChild("CommandBox")
								adminPanel2 = adminPanel2 and adminPanel2:FindFirstChild("TextBox")

								if adminPanel2 then
									local visible = adminPanel2.Visible
									adminPanel2.Visible = false
									adminPanel2.Text = ";ragdoll " .. localPlayer.Name
									task.wait(0.04)

									if firesignal then
										pcall(firesignal, adminPanel2.FocusLost, true)
									elseif getconnections then
										for _, v16 in pairs(getconnections(adminPanel2.FocusLost)) do
											pcall(function()
												v16:Fire(true)
											end)
										end
									end

									task.wait(0.04)
									adminPanel2.Text = ""
									adminPanel2.Visible = visible
								end
							end)
						end)
					end

					task.wait(0.05)
					humanoid:UnequipTools()
				end
			end

			currentCamera.CameraType = Enum.CameraType.Custom

			task.spawn(function()
				task.wait(1)
				flag9 = false
			end)

			return
		end

		local n11 = math.min(speed * n10, magnitude / math.max(deltaTime or 0.016666666666666666, 0.001))

		if result.Mode == "Grapple" then
			if vector.Y > 5 and n9 < #positions then
				local state = humanoid:GetState()

				if state ~= Enum.HumanoidStateType.Jumping and state ~= Enum.HumanoidStateType.Freefall then
					pcall(function()
						humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
						humanoid.Jump = true
					end)
				end
			end

			local n12 = vector.Unit.Z * n11
			local vector2 = Vector3.new(vector.Unit.X * n11, math.min(60, vector.Unit.Y * n11), n12)
			setCarpetMotion(vector2)
		else
			-- Carpet mode follows the same horizontal-only velocity rule as
			-- the Carpet Speed controller while preserving vertical momentum.
			local currentY = humanoidRootPart.AssemblyLinearVelocity.Y
			setCarpetMotion(Vector3.new(vector.Unit.X * n11, currentY, vector.Unit.Z * n11))
		end
	end)

	table.insert(tbl, connection)
end

local v12 = nil
local tbl10 = {}
local fn53 = nil

fn53 = function()
	if flag then
		return
	end

	if not v12 then
		return
	end
	local plots = Workspace:FindFirstChild("Plots")
	if not plots then
		return
	end
	local tbl11 = {}

	for _, child in ipairs(plots:GetChildren()) do
		if not fn44(child) then
			local animalPodiums = child:FindFirstChild("AnimalPodiums")

			if animalPodiums then
				for _, child2 in ipairs(animalPodiums:GetChildren()) do
					local n8 = tonumber(child2.Name:match("%d+")) or 1
					local spawn = (child2:FindFirstChild("Base") or child2):FindFirstChild("Spawn")
					local promptAttachment = spawn and spawn:FindFirstChild("PromptAttachment")

					if promptAttachment then
						for _, child3 in ipairs(promptAttachment:GetChildren()) do
							if child3:IsA("ProximityPrompt") and fn50(child3) then
								local str = tostring(child3.ObjectText or "Pet"):gsub("%s*%[.-%]%s*", ""):gsub("^%s+", ""):gsub("%s+$", "")
								local worldPosition = nil

								pcall(function()
									if promptAttachment:IsA("Attachment") then
										worldPosition = promptAttachment.WorldPosition
									elseif spawn and spawn:IsA("BasePart") then
										worldPosition = spawn.Position
									end
								end)

								table.insert(tbl11, {
									prompt = child3,
									slot = n8,
									name = str,
									plot = child,
									podium = child2,
									spawnPos = worldPosition,
								})
							end
						end
					end
				end
			end
		end
	end

	table.sort(tbl11, function(arg, arg2)
		return arg.slot < arg2.slot
	end)

	tbl10 = {}

	for _, v13 in ipairs(tbl11) do
		tbl10[tostring(v13.plot.Name) .. "_" .. tostring(v13.slot) .. "_" .. tostring(v13.name)] = v13
	end

	if _G.AutoSelectBrainrot and type(_G.AutoSelectBrainrotName) == "string" and _G.AutoSelectBrainrotName ~= "" then
		local str = tostring(_G.AutoSelectBrainrotName):lower():gsub("^%s+", ""):gsub("%s+$", "")
		local n8 = tonumber(_G.AutoSelectBrainrotSlot) or 0
		local prompt2 = nil
		local slot2 = nil

		for _, v13 in ipairs(tbl11) do
			local str2 = tostring(v13.name or ""):lower()

			if str2 == str or str ~= "" and (str2:find(str, 1, true) or str:find(str2, 1, true)) then
				if n8 > 0 and v13.slot == n8 then
					prompt2 = v13.prompt
					slot2 = v13.slot
					break
				elseif not prompt2 then
					prompt2 = v13.prompt
					slot2 = v13.slot
				end
			end
		end

		if prompt2 then
			if not (prompt and prompt.Parent and prompt == prompt2) then
				prompt = prompt2
				slot = slot2
			end
		end
	elseif prompt and not prompt.Parent then
		prompt = nil
	end

	local tbl12 = {
		card = Color3.fromRGB(27, 27, 30),
		accent = Color3.fromRGB(190, 190, 198),
		stroke = Color3.fromRGB(86, 86, 92),
		bright = Color3.fromRGB(245, 245, 248),
		mute = Color3.fromRGB(170, 170, 178),
	}

	local tbl13 = {}

	for _, v13 in ipairs(tbl11) do
		tbl13[tostring(v13.plot.Name) .. "_" .. tostring(v13.slot) .. "_" .. tostring(v13.name)] = v13
	end

	for _, child in ipairs(v12:GetChildren()) do
		if child:IsA("Frame") then
			if child.Name == "EmptyCard" then
				child:Destroy()
			elseif not tbl13[child.Name] then
				child:Destroy()
			end
		end
	end

	if #tbl11 == 0 then
		return
	end


	-- ===== Orvyn v2 card helpers =====
	local function applyCardState(card, selected)
		local T = _G.OrvynTheme
		card:SetAttribute("Selected", selected and true or false)
		card.BackgroundColor3 = selected and T.cardSel or T.card
		local cardStroke = card:FindFirstChildOfClass("UIStroke")
		if cardStroke then
			cardStroke.Color = selected and T.accent or T.stroke
			cardStroke.Thickness = selected and 1.6 or 1
			cardStroke.Transparency = selected and 0.05 or 0.4
		end
		local rail = card:FindFirstChild("SelectedRail")
		if rail then rail.BackgroundTransparency = selected and 0 or 1 end
		local well = card:FindFirstChild("PhotoWell")
		local wellStroke = well and well:FindFirstChildOfClass("UIStroke")
		if wellStroke then
			wellStroke.Color = selected and T.accent or T.stroke
			wellStroke.Transparency = selected and 0.1 or 0.5
		end
		local status = card:FindFirstChild("Status")
		if status then
			status.Text = selected and "✓" or "›"
			status.TextSize = selected and 12 or 20
			status.TextColor3 = selected and Color3.fromRGB(8, 8, 10) or T.muted
			status.BackgroundTransparency = selected and 0 or 1
		end
	end

	local function normalizeName(value)
		return (tostring(value or ""):lower():gsub("[%s%p_]+", ""))
	end

	local function initialsOf(value)
		local letters = ""
		for word in tostring(value or "?"):gmatch("%a+") do
			letters = letters .. word:sub(1, 1):upper()
			if #letters >= 2 then break end
		end
		return letters ~= "" and letters or "?"
	end

	local function hasVisibleGeometry(inst)
		if inst:IsA("BasePart") then return inst.Transparency < 0.98 end
		return inst:FindFirstChildWhichIsA("BasePart", true) ~= nil
	end

	local function distanceTo(inst, position)
		if not position then return 0 end
		local part = inst:IsA("BasePart") and inst or (inst.PrimaryPart or inst:FindFirstChildWhichIsA("BasePart", true))
		return part and (part.Position - position).Magnitude or math.huge
	end

	local function searchRoot(root, wanted, position, mode)
		if not root then return nil end
		local best, bestDistance = nil, math.huge
		for _, descendant in ipairs(root:GetDescendants()) do
			if (descendant:IsA("Model") or descendant:IsA("BasePart")) and hasVisibleGeometry(descendant) then
				local candidate = normalizeName(descendant.Name)
				local hit = false
				if mode == "exact" then
					hit = candidate == wanted
				else
					hit = #candidate >= 4 and (candidate:find(wanted, 1, true) ~= nil or wanted:find(candidate, 1, true) ~= nil)
				end
				if hit then
					local distance = distanceTo(descendant, position)
					if distance < bestDistance then
						best, bestDistance = descendant, distance
					end
				end
			end
		end
		return best
	end

	-- Looks for THIS animal's model: its own podium first (exact, then loose name),
	-- then its plot (close to the spawn point), then ReplicatedStorage. It is retried
	-- because animals stream in late, which used to leave the card photo empty.
	local function findPreviewSource(entry, attempt)
		local wanted = normalizeName(entry.name)
		if wanted == "" then return nil end
		local found = nil
		if entry.podium and entry.podium.Parent then
			found = searchRoot(entry.podium, wanted, entry.spawnPos, "exact")
				or searchRoot(entry.podium, wanted, entry.spawnPos, "loose")
		end
		if not found and attempt >= 2 and entry.plot and entry.plot.Parent then
			found = searchRoot(entry.plot, wanted, entry.spawnPos, "exact")
			if found and entry.spawnPos and distanceTo(found, entry.spawnPos) > 40 then
				found = nil
			end
		end
		if not found and (attempt == 3 or attempt == 6) then
			found = searchRoot(ReplicatedStorage, wanted, nil, "exact")
		end
		return found
	end

	local function renderPreview(viewportFrame, source)
		local archivableBackup = {}
		local okClone, clone = pcall(function()
			archivableBackup[source] = source.Archivable
			source.Archivable = true
			for _, descendant in ipairs(source:GetDescendants()) do
				archivableBackup[descendant] = descendant.Archivable
				descendant.Archivable = true
			end
			return source:Clone()
		end)
		for instance, value in pairs(archivableBackup) do
			pcall(function() instance.Archivable = value end)
		end
		if not okClone or not clone then return false end

		if clone:IsA("BasePart") then
			local proxy = Instance.new("Model")
			clone.Parent = proxy
			clone = proxy
		end

		for _, descendant in ipairs(clone:GetDescendants()) do
			if descendant:IsA("LuaSourceContainer") or descendant:IsA("Highlight") or descendant:IsA("BillboardGui")
				or descendant:IsA("SurfaceGui") or descendant:IsA("ProximityPrompt") or descendant:IsA("ParticleEmitter")
				or descendant:IsA("Trail") or descendant:IsA("Beam") or descendant:IsA("Sound")
				or descendant:IsA("Humanoid") or descendant:IsA("Light") then
				pcall(function() descendant:Destroy() end)
			end
		end

		-- Frame only the VISIBLE geometry. Invisible hitboxes used to inflate the
		-- bounding box, which made the animal tiny or off-center in the photo.
		local minV, maxV = nil, nil
		local function include(part)
			local cf, half = part.CFrame, part.Size * 0.5
			for sx = -1, 1, 2 do
				for sy = -1, 1, 2 do
					for sz = -1, 1, 2 do
						local corner = (cf * CFrame.new(half.X * sx, half.Y * sy, half.Z * sz)).Position
						if minV then
							minV = Vector3.new(math.min(minV.X, corner.X), math.min(minV.Y, corner.Y), math.min(minV.Z, corner.Z))
							maxV = Vector3.new(math.max(maxV.X, corner.X), math.max(maxV.Y, corner.Y), math.max(maxV.Z, corner.Z))
						else
							minV, maxV = corner, corner
						end
					end
				end
			end
		end
		local anyPart = false
		for _, descendant in ipairs(clone:GetDescendants()) do
			if descendant:IsA("BasePart") then
				anyPart = true
				pcall(function()
					descendant.Anchored = true
					descendant.CanCollide = false
					descendant.CanQuery = false
					descendant.CanTouch = false
				end)
				local lowerName = descendant.Name:lower()
				local hidden = descendant.Transparency >= 0.98 or lowerName:find("hitbox", 1, true) or lowerName:find("collision", 1, true)
				if not hidden then include(descendant) end
			end
		end
		if not anyPart then
			clone:Destroy()
			return false
		end
		if not minV then
			for _, descendant in ipairs(clone:GetDescendants()) do
				if descendant:IsA("BasePart") then include(descendant) end
			end
		end
		if not minV then
			clone:Destroy()
			return false
		end

		local center = (minV + maxV) / 2
		local radius = math.max((maxV - minV).Magnitude * 0.5, 0.5)

		local worldModel = Instance.new("WorldModel")
		worldModel.Parent = viewportFrame
		clone.Parent = worldModel
		for _, descendant in ipairs(clone:GetDescendants()) do
			if descendant:IsA("BasePart") then
				descendant.CFrame = descendant.CFrame - center
			end
		end
		local pivot = Instance.new("Part")
		pivot.Name = "_VPPivot"
		pivot.Size = Vector3.new(0.05, 0.05, 0.05)
		pivot.Transparency = 1
		pivot.Anchored = true
		pivot.CanCollide = false
		pivot.CanQuery = false
		pivot.CanTouch = false
		pivot.CFrame = CFrame.new()
		pivot.Parent = clone
		clone.PrimaryPart = pivot

		local camera = viewportFrame.CurrentCamera
		if not camera then
			camera = Instance.new("Camera")
			camera.Parent = viewportFrame
			viewportFrame.CurrentCamera = camera
		end
		camera.FieldOfView = 34
		local distance = radius / math.sin(math.rad(camera.FieldOfView / 2)) * 0.9
		camera.CFrame = CFrame.lookAt(Vector3.new(radius * 0.3, radius * 0.4, distance), Vector3.zero)

		local angle = 25
		local accumulator = 0
		local spin = nil
		spin = RunService.Heartbeat:Connect(function(deltaTime)
			if flag or not viewportFrame:IsDescendantOf(game) or not clone.Parent then
				if spin then spin:Disconnect() end
				return
			end
			accumulator = accumulator + deltaTime
			if accumulator < 1 / 30 then return end
			angle = (angle + accumulator * 55) % 360
			accumulator = 0
			pcall(function() clone:PivotTo(CFrame.Angles(0, math.rad(angle), 0)) end)
		end)
		table.insert(tbl, spin)
		return true
	end

	local function loadCardPhoto(viewportFrame, placeholder, entry)
		task.spawn(function()
			for attempt = 1, 7 do
				if flag or not viewportFrame.Parent then return end
				local source = findPreviewSource(entry, attempt)
				if source and renderPreview(viewportFrame, source) then
					placeholder.Visible = false
					return
				end
				task.wait(attempt <= 2 and 0.6 or 1.5)
			end
		end)
	end
	-- ===== end helpers =====

	for i, v13 in ipairs(tbl11) do
		if not flag then
			local name = tostring(v13.plot.Name) .. "_" .. tostring(v13.slot) .. "_" .. tostring(v13.name)
			local flag14 = prompt == v13.prompt
			local v14 = v12:FindFirstChild(name)

			if v14 then
				v14.Size = UDim2.new(1, -6, 0, 72)
				v14.LayoutOrder = i
				v14:SetAttribute("SlotNum", v13.slot)
				v14:SetAttribute("PetName", v13.name)
				applyCardState(v14, flag14)
			else
				local T = _G.OrvynTheme
				local frame = Instance.new("Frame")
				frame.Name = name
				frame:SetAttribute("PetName", v13.name)
				frame:SetAttribute("SlotNum", v13.slot)
				frame.Size = UDim2.new(1, -6, 0, 72)
				frame.BackgroundColor3 = T.card
				frame.BorderSizePixel = 0
				frame.LayoutOrder = i
				frame.Parent = v12
				Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)
				local cardGradient = Instance.new("UIGradient")
				cardGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 200, 204)) })
				cardGradient.Rotation = 90
				cardGradient.Parent = frame
				local uiStroke = Instance.new("UIStroke")
				uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				uiStroke.Color = T.stroke
				uiStroke.Thickness = 1
				uiStroke.Transparency = 0.4
				uiStroke.Parent = frame

				local selectedRail = Instance.new("Frame")
				selectedRail.Name = "SelectedRail"
				selectedRail.Size = UDim2.new(0, 3, 1, -20)
				selectedRail.Position = UDim2.fromOffset(0, 10)
				selectedRail.BackgroundColor3 = T.accent
				selectedRail.BackgroundTransparency = 1
				selectedRail.BorderSizePixel = 0
				selectedRail.ZIndex = 4
				selectedRail.Parent = frame
				Instance.new("UICorner", selectedRail).CornerRadius = UDim.new(1, 0)
				local railGradient = Instance.new("UIGradient")
				railGradient.Color = ColorSequence.new(T.accent2, T.accent)
				railGradient.Rotation = 90
				railGradient.Parent = selectedRail

				local photoWell = Instance.new("Frame")
				photoWell.Name = "PhotoWell"
				photoWell.Size = UDim2.fromOffset(56, 56)
				photoWell.Position = UDim2.new(0, 12, 0.5, -28)
				photoWell.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				photoWell.BorderSizePixel = 0
				photoWell.ClipsDescendants = true
				photoWell.ZIndex = 3
				photoWell.Parent = frame
				Instance.new("UICorner", photoWell).CornerRadius = UDim.new(0, 11)
				local wellGradient = Instance.new("UIGradient")
				wellGradient.Color = ColorSequence.new(Color3.fromRGB(46, 46, 52), Color3.fromRGB(10, 10, 12))
				wellGradient.Rotation = 135
				wellGradient.Parent = photoWell
				local wellStroke = Instance.new("UIStroke")
				wellStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				wellStroke.Color = T.stroke
				wellStroke.Thickness = 1
				wellStroke.Transparency = 0.5
				wellStroke.Parent = photoWell

				local placeholder = Instance.new("TextLabel")
				placeholder.Name = "PhotoPlaceholder"
				placeholder.BackgroundTransparency = 1
				placeholder.Size = UDim2.fromScale(1, 1)
				placeholder.Font = Enum.Font.GothamBold
				placeholder.Text = initialsOf(v13.name)
				placeholder.TextColor3 = T.accentHi
				placeholder.TextTransparency = 0.35
				placeholder.TextSize = 19
				placeholder.ZIndex = 4
				placeholder.Parent = photoWell

				local viewportFrame = Instance.new("ViewportFrame")
				viewportFrame.Name = "Photo"
				viewportFrame.Size = UDim2.fromScale(1, 1)
				viewportFrame.BackgroundTransparency = 1
				viewportFrame.BorderSizePixel = 0
				viewportFrame.ZIndex = 5
				viewportFrame.Ambient = Color3.fromRGB(160, 160, 178)
				viewportFrame.LightColor = Color3.fromRGB(255, 250, 240)
				viewportFrame.LightDirection = Vector3.new(-0.6, -1, -0.5)
				viewportFrame.Parent = photoWell
				local camera = Instance.new("Camera")
				camera.Parent = viewportFrame
				viewportFrame.CurrentCamera = camera
				loadCardPhoto(viewportFrame, placeholder, v13)

				local textLabel = Instance.new("TextLabel")
				textLabel.Name = "PetName"
				textLabel.Text = v13.name
				textLabel.Size = UDim2.new(1, -128, 0, 22)
				textLabel.Position = UDim2.new(0, 80, 0, 13)
				textLabel.BackgroundTransparency = 1
				textLabel.TextColor3 = T.text
				textLabel.Font = Enum.Font.GothamBold
				textLabel.TextSize = 13
				textLabel.TextXAlignment = Enum.TextXAlignment.Left
				textLabel.TextYAlignment = Enum.TextYAlignment.Center
				textLabel.TextWrapped = false
				textLabel.TextTruncate = Enum.TextTruncate.AtEnd
				textLabel.ZIndex = 4
				textLabel.Parent = frame

				local slotChip = Instance.new("Frame")
				slotChip.Name = "SlotChip"
				slotChip.Size = UDim2.fromOffset(56, 18)
				slotChip.Position = UDim2.new(0, 80, 0, 40)
				slotChip.BackgroundColor3 = T.bg3
				slotChip.BorderSizePixel = 0
				slotChip.ZIndex = 4
				slotChip.Parent = frame
				Instance.new("UICorner", slotChip).CornerRadius = UDim.new(0, 6)
				local textLabel2 = Instance.new("TextLabel")
				textLabel2.Name = "SlotLabel"
				textLabel2.Text = "SLOT " .. tostring(v13.slot)
				textLabel2.Size = UDim2.fromScale(1, 1)
				textLabel2.BackgroundTransparency = 1
				textLabel2.TextColor3 = T.muted
				textLabel2.Font = Enum.Font.GothamBold
				textLabel2.TextSize = 9
				textLabel2.ZIndex = 5
				textLabel2.Parent = slotChip

				local status = Instance.new("TextLabel")
				status.Name = "Status"
				status.AnchorPoint = Vector2.new(1, 0.5)
				status.Position = UDim2.new(1, -14, 0.5, 0)
				status.Size = UDim2.fromOffset(22, 22)
				status.BackgroundColor3 = T.accent
				status.BackgroundTransparency = 1
				status.BorderSizePixel = 0
				status.Font = Enum.Font.GothamBold
				status.TextColor3 = T.muted
				status.TextSize = 20
				status.Text = "›"
				status.ZIndex = 4
				status.Parent = frame
				Instance.new("UICorner", status).CornerRadius = UDim.new(1, 0)

				applyCardState(frame, flag14)
				local function selectThisBrainrot()
					local selectedEntry = tbl10[name]
					if not selectedEntry or not selectedEntry.prompt or not selectedEntry.prompt.Parent then
						return
					end
					prompt = selectedEntry.prompt
					slot = selectedEntry.slot
					_G.OrvynSelectedBrainrot = {
						Name = tostring(selectedEntry.name or "Unknown"),
						Slot = tonumber(selectedEntry.slot) or 0,
						Plot = tostring(selectedEntry.plot and selectedEntry.plot.Name or ""),
					}
					if _G.AutoSelectBrainrot then
						_G.AutoSelectBrainrotName = tostring(selectedEntry.name or "")
						_G.AutoSelectBrainrotSlot = tonumber(selectedEntry.slot) or 0
						pcall(fn10)
					end
					fn53()
					local actions = _G.OrvynBrainrotActions
					if actions and type(actions.OnSelectionChanged) == "function" then
						pcall(actions.OnSelectionChanged, _G.OrvynSelectedBrainrot)
					end
				end

				local textButton = Instance.new("TextButton")
				textButton.Size = UDim2.new(1, 0, 1, 0)
				textButton.BackgroundTransparency = 1
				textButton.Text = ""
				textButton.BorderSizePixel = 0
				textButton.ZIndex = 10
				textButton.Parent = frame
				-- Tap anywhere on the card to select; no separate SELECT button.
				local hoverIn = textButton.MouseEnter:Connect(function()
					if frame:GetAttribute("Selected") then return end
					TweenService:Create(frame, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundColor3 = _G.OrvynTheme.cardHover }):Play()
					local hoverStroke = frame:FindFirstChildOfClass("UIStroke")
					if hoverStroke then TweenService:Create(hoverStroke, TweenInfo.new(0.14), { Transparency = 0.12, Color = _G.OrvynTheme.accent }):Play() end
				end)
				local hoverOut = textButton.MouseLeave:Connect(function()
					if frame:GetAttribute("Selected") then return end
					TweenService:Create(frame, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundColor3 = _G.OrvynTheme.card }):Play()
					local hoverStroke = frame:FindFirstChildOfClass("UIStroke")
					if hoverStroke then TweenService:Create(hoverStroke, TweenInfo.new(0.18), { Transparency = 0.4, Color = _G.OrvynTheme.stroke }):Play() end
				end)
				table.insert(tbl, hoverIn)
				table.insert(tbl, hoverOut)
				local connection9 = textButton.Activated:Connect(selectThisBrainrot)
				table.insert(tbl, connection9)
			end

			continue
		end

		break
	end
end

local ok, result = pcall(function()
	local tbl11 = {
		accent = Color3.fromRGB(157, 83, 255),
		accentHi = Color3.fromRGB(211, 174, 255),
		blueGlow = Color3.fromRGB(119, 55, 235),
		white = Color3.fromRGB(248, 244, 246),
		deepRed = Color3.fromRGB(17, 10, 32),
		body = Color3.fromRGB(17, 10, 32),
		panel = Color3.fromRGB(31, 18, 53),
		card = Color3.fromRGB(43, 25, 72),
		iconBg = Color3.fromRGB(66, 37, 110),
		stroke = Color3.fromRGB(170, 103, 255),
		strokeDim = Color3.fromRGB(104, 57, 166),
		textBright = Color3.fromRGB(237, 237, 237),
		textMute = Color3.fromRGB(166, 166, 166),
		textDim = Color3.fromRGB(135, 135, 135),
		textRed = Color3.fromRGB(201, 145, 255),
		knobOn = Color3.fromRGB(245, 245, 245),
		knobOff = Color3.fromRGB(137, 137, 137),
		trackOff = Color3.fromRGB(66, 37, 110),
	}

	local function fn54(arg, parent, arg2)
		local instance = Instance.new(arg)
		local v13 = pairs
		local tbl12 = arg2 or {}

		for k, v14 in v13(tbl12) do
			instance[k] = v14
		end

		instance.Parent = parent
		return instance
	end

	local function fn55(arg, arg2)
		fn54("UICorner", arg, { CornerRadius = UDim.new(0, arg2 or 6) })
	end

	local function fn56(arg, arg2)
		return fn54("UIStroke", arg, { Color = arg2 or tbl11.stroke, Thickness = 1 })
	end

	local function fn57(arg, arg2)
		local connection9 = arg:Connect(arg2)
		table.insert(tbl, connection9)
		return connection9
	end

	local function fn58(arg, arg2, arg3, arg4, arg5, arg6)
		return fn54("TextLabel", arg, {
			Size = arg3,
			Position = arg4 or UDim2.new(),
			BackgroundTransparency = 1,
			Text = arg2,
			TextColor3 = arg6 or tbl11.textBright,
			TextSize = arg5 or 13,
			Font = Enum.Font.GothamMedium,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
		})
	end

	local function fn59(arg, arg2, arg3, arg4)
		local TextButton = fn54("TextButton", arg, {
			Size = arg3,
			Position = arg4 or UDim2.new(),
			Text = arg2,
			TextSize = 13,
			Font = Enum.Font.GothamMedium,
			TextColor3 = tbl11.textBright,
			BackgroundColor3 = tbl11.card,
			BorderSizePixel = 0,
			AutoButtonColor = false,
		})

		fn55(TextButton, 10)
		fn56(TextButton)

		fn57(TextButton.MouseEnter, function()
			local tbl12 = { BackgroundColor3 = tbl11.iconBg }
			TweenService:Create(TextButton, TweenInfo.new(0.12), tbl12):Play()
		end)

		fn57(TextButton.MouseLeave, function()
			local tbl12 = { BackgroundColor3 = tbl11.card }
			TweenService:Create(TextButton, TweenInfo.new(0.12), tbl12):Play()
		end)

		return TextButton
	end

	for _, v13 in ipairs({ "IntentFlashBlock", "IntentHubBanner", "IntentFlashBlockButtons", "IntentHubBackground", "IntentBrainrotsGui" }) do
		local v14 = playerGui:FindFirstChild(v13)

		if v14 then
			v14:Destroy()
		end
	end

	local ScreenGui = fn54("ScreenGui", playerGui, {
		Name = "IntentFlashBlock",
		ResetOnSpawn = false,
		DisplayOrder = 999999,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		IgnoreGuiInset = true,
	})
	parentIntentGui(ScreenGui)

	local n8 = 448
	local n9 = 530

	local Frame = fn54("Frame", ScreenGui, {
		Name = "BorderFrame",
		Size = UDim2.fromOffset(n8 + 4, n9 + 4),
		Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = tbl11.stroke,
		BorderSizePixel = 0,
		ZIndex = 1,
	})

	fn55(Frame, 22)
	local outerGlow = fn56(Frame, Color3.fromRGB(186, 92, 255))
	outerGlow.Thickness = 2.5
	outerGlow.Transparency = 0.05

	local Frame2 = fn54("Frame", ScreenGui, {
		Name = "Win",
		Size = UDim2.fromOffset(448, 530),
		Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		ZIndex = 2,
	})

	local Frame3 = fn54("Frame", Frame2, {
		Name = "Body",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = tbl11.body,
		BorderSizePixel = 0,
		ClipsDescendants = true,
	})

	local ScreenGui2 = fn54("ScreenGui", playerGui, {
		Name = "IntentHubBackground",
		ResetOnSpawn = false,
		DisplayOrder = 999998,
		IgnoreGuiInset = true,
		Enabled = false,
	})

	fn55(Frame3, 22)
	fn54("UIGradient", Frame3, { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(32, 14, 52)), ColorSequenceKeypoint.new(0.52, Color3.fromRGB(17, 10, 31)), ColorSequenceKeypoint.new(1, Color3.fromRGB(43, 16, 66)) }), Rotation = 35 })

-- Background image removed: use the solid gradient theme only.

	fn55(fn54("Frame", Frame3, {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = tbl11.body,
		BackgroundTransparency = 0.32,
		BorderSizePixel = 0,
		ZIndex = 0,
	}), 18)

	local UIScale = fn54("UIScale", Frame2, { Scale = 1 })
	local UIScale2 = fn54("UIScale", Frame, { Scale = 1 })

	local function fn60()
		Frame.Position = Frame2.Position
		Frame.Size = UDim2.fromOffset(Frame2.Size.X.Offset + 4, Frame2.Size.Y.Offset + 4)
		UIScale2.Scale = UIScale.Scale
	end

	fn57(Frame2:GetPropertyChangedSignal("Position"), fn60)
	fn57(Frame2:GetPropertyChangedSignal("Size"), fn60)

	local function fn61()
		local currentCamera2 = Workspace.CurrentCamera

		if currentCamera2 then
			UIScale.Scale = math.min(1, math.max(0.25, math.min((currentCamera2.ViewportSize.X - 24) / n8, (currentCamera2.ViewportSize.Y - 96) / n9)))
		end

		fn60()
	end

	local v13 = nil

	local function fn62()
		if v13 then
			v13:Disconnect()
		end

		if Workspace.CurrentCamera then
			v13 = fn57(Workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), fn61)
		end

		fn61()
	end

	fn57(Workspace:GetPropertyChangedSignal("CurrentCamera"), fn62)
	fn62()

	local Frame5 = fn54("Frame", Frame3, {
		Name = "Header",
		Size = UDim2.new(1, 0, 0, 56),
		BackgroundColor3 = tbl11.body,
		BackgroundTransparency = 0.1,
		BorderSizePixel = 0,
		Active = true,
		ZIndex = 5,
		ClipsDescendants = true,
	})

	fn55(Frame5, 22)
	fn54("UIGradient", Frame5, { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(105, 44, 165)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(42, 22, 69)), ColorSequenceKeypoint.new(1, Color3.fromRGB(19, 12, 34)) }), Rotation = 0 })
	local headerEdge = fn54("Frame", Frame5, { Name = "HeaderGlowLine", Size = UDim2.new(1, -28, 0, 2), Position = UDim2.new(0, 14, 1, -2), BackgroundColor3 = Color3.fromRGB(194, 122, 255), BorderSizePixel = 0, ZIndex = 7 })
	fn55(headerEdge, 2)
	local orbit = fn58(Frame5, "Orvyn Hub", UDim2.new(1, -110, 1, 0), UDim2.fromOffset(20, 0), 17)
	orbit.Font = Enum.Font.GothamMedium
	orbit.ZIndex = 5
	local udim2 = UDim2.new
	local v14 = fn59(Frame5, "-", UDim2.fromOffset(28, 28), udim2(1, -74, 0.5, -14))
	local udim22 = UDim2.new
	local v15 = fn59(Frame5, "X", UDim2.fromOffset(28, 28), udim22(1, -42, 0.5, -14))

	for _, v16 in ipairs({ v14, v15 }) do
		v16.ZIndex = 6
		v16.TextColor3 = tbl11.accentHi
		v16.TextSize = 14
		v16.BackgroundTransparency = 0.1
		v16:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(0, 8)
		local uiStroke = v16:FindFirstChildOfClass("UIStroke")
		uiStroke.Color = tbl11.accent
		uiStroke.Transparency = 0.3
	end

	local Frame6 = fn54("Frame", Frame3, {
		Size = UDim2.new(1, -40, 0, 42),
		Position = UDim2.fromOffset(20, 66),
		BackgroundColor3 = tbl11.panel,
		BackgroundTransparency = 0.12,
		BorderSizePixel = 0,
		ZIndex = 5,
	})

	fn55(Frame6, 14)
	Frame6.BackgroundColor3 = Color3.fromRGB(25, 15, 43)
	fn56(Frame6, Color3.fromRGB(98, 54, 147)).Transparency = 0.25

	local function fn63(arg, arg2)
		local TextButton = fn54("TextButton", Frame6, {
			Size = UDim2.new(0.5, -6, 1, -8),
			Position = UDim2.new(arg2, 4, 0, 4),
			BackgroundColor3 = tbl11.card,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Text = arg,
			TextSize = 13,
			Font = Enum.Font.GothamMedium,
			TextColor3 = tbl11.textDim,
			AutoButtonColor = false,
			ZIndex = 5,
		})

		fn55(TextButton, 9)
		return TextButton
	end

	local Home = fn63("Home", 0)
	Home.Visible = false
	local Settings = fn63("Settings", 0)
	Settings.Size = UDim2.new(1, -8, 1, -8)
	Settings.Position = UDim2.fromOffset(4, 4)

	local Frame7 = fn54("Frame", Frame3, {
		Size = UDim2.new(1, 0, 0, 2),
		Position = UDim2.fromOffset(0, 116),
		BackgroundColor3 = tbl11.accent,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 5,
	})

	local Frame8 = fn54("Frame", Frame3, {
		Size = UDim2.new(1, -40, 1, -134),
		Position = UDim2.fromOffset(20, 124),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 5,
	})

	local Frame9 = fn54("Frame", Frame8, { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1 })

	-- Separate Eclipse-style Brainrots window; the existing list/search logic remains attached to Frame9.
	local BrainrotsGui = fn54("ScreenGui", playerGui, {
		Name = "IntentBrainrotsGui",
		ResetOnSpawn = false,
		DisplayOrder = 1000002,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	})
	local BrainrotsWindow = fn54("Frame", BrainrotsGui, {
		Name = "BrainrotsWindow",
		Size = UDim2.fromOffset(350, 410),
		Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = Color3.fromRGB(45, 20, 70),
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Active = true,
	})
	fn55(BrainrotsWindow, 16)
	fn54("UIStroke", BrainrotsWindow, { Color = Color3.fromRGB(204, 145, 255), Thickness = 2.4, Transparency = 0.02 })
	fn54("UIGradient", BrainrotsWindow, { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(69, 31, 103)), ColorSequenceKeypoint.new(0.45, Color3.fromRGB(37, 17, 58)), ColorSequenceKeypoint.new(1, Color3.fromRGB(83, 35, 120)) }), Rotation = 125 })
	-- Intentional layered glow for the new window style.
	fn56(BrainrotsWindow, Color3.fromRGB(183, 92, 255))
	local brainrotWindowStroke = BrainrotsWindow:FindFirstChildOfClass("UIStroke")
	if brainrotWindowStroke then
		brainrotWindowStroke.Thickness = 2.6
		brainrotWindowStroke.Transparency = 0.08
		brainrotWindowStroke.Color = Color3.fromRGB(183, 92, 255)
	end
	local BrainrotsHeader = fn54("Frame", BrainrotsWindow, {
		Name = "Header",
		Size = UDim2.new(1, 0, 0, 64),
		BackgroundColor3 = Color3.fromRGB(91, 36, 151),
		BorderSizePixel = 0,
		Active = true,
	})
	fn55(BrainrotsHeader, 16)
	local brainrotsHeaderGradient = fn54("UIGradient", BrainrotsHeader, { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(210, 125, 255)), ColorSequenceKeypoint.new(0.48, Color3.fromRGB(137, 58, 214)), ColorSequenceKeypoint.new(1, Color3.fromRGB(72, 25, 119)) }), Rotation = 20 })
	TweenService:Create(brainrotsHeaderGradient, TweenInfo.new(7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Rotation = 160 }):Play()
	local BrainrotsEyebrow = fn58(BrainrotsHeader, "NOXEN  /  TARGET SELECTOR", UDim2.new(1, -72, 0, 16), UDim2.fromOffset(16, 7), 8, Color3.fromRGB(238, 211, 255) )
	BrainrotsEyebrow.TextTransparency = 0.08
	local BrainrotsTitle = fn58(BrainrotsHeader, "BRAINROT LIST", UDim2.new(1, -72, 0, 26), UDim2.fromOffset(16, 25), 15, tbl11.textBright)
	BrainrotsTitle.Font = Enum.Font.GothamBold
	BrainrotsTitle.TextXAlignment = Enum.TextXAlignment.Left
	local BrainrotsClose = fn59(BrainrotsHeader, "×", UDim2.fromOffset(28, 28), UDim2.new(1, -36, 0.5, -14))
	BrainrotsClose.TextColor3 = tbl11.accentHi
	BrainrotsClose.Activated:Connect(function() BrainrotsGui.Enabled = false end)
	local brainrotAccent = fn54("Frame", BrainrotsWindow, {
		Name = "AccentLine",
		Size = UDim2.new(1, -28, 0, 3),
		Position = UDim2.fromOffset(14, 65),
		BackgroundColor3 = Color3.fromRGB(208, 143, 255),
		BorderSizePixel = 0,
	})
	fn55(brainrotAccent, 2)
	fn54("UIGradient", brainrotAccent, { Color = ColorSequence.new(Color3.fromRGB(230, 190, 255), Color3.fromRGB(128, 52, 230)), Rotation = 0 })
	local BrainrotsContent = fn54("Frame", BrainrotsWindow, {
		Name = "Content",
		Size = UDim2.new(1, -28, 1, -84),
		Position = UDim2.fromOffset(14, 78),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
	})
	BrainrotsContent.BackgroundColor3 = Color3.fromRGB(39, 19, 60)
	BrainrotsContent.BackgroundTransparency = 0
	BrainrotsContent.BorderSizePixel = 0
	fn55(BrainrotsContent, 12)
	fn56(BrainrotsContent, Color3.fromRGB(168, 91, 235)).Transparency = 0.18
	Frame9.Parent = BrainrotsContent
	Frame9.Position = UDim2.fromScale(0, 0)
	Frame9.Size = UDim2.fromScale(1, 1)
	Frame9.Visible = true
	BrainrotsGui.Enabled = false
	local warningToast = fn54("Frame", BrainrotsGui, {
		Name = "SelectionWarning",
		Size = UDim2.fromOffset(250, 46),
		Position = UDim2.new(0.5, 0, 1, -28),
		AnchorPoint = Vector2.new(0.5, 1),
		BackgroundColor3 = Color3.fromRGB(42, 18, 72),
		BackgroundTransparency = 0.04,
		BorderSizePixel = 0,
		Visible = false,
		ZIndex = 200,
	})
	fn55(warningToast, 12)
	fn56(warningToast, tbl11.accent)
	local warningText = fn58(warningToast, "Select a Brainrot first", UDim2.new(1, -16, 1, 0), UDim2.fromOffset(8, 0), 13, tbl11.accentHi)
	warningText.TextXAlignment = Enum.TextXAlignment.Center
	warningText.ZIndex = 201
	local warningToken = 0
	local function showBrainrotWarning()
		warningToken += 1
		local thisToken = warningToken
		BrainrotsGui.Enabled = false
		warningToast.Visible = true
		warningToast.BackgroundTransparency = 0.04
		TweenService:Create(warningToast, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = UDim2.new(0.5, 0, 1, -38) }):Play()
		task.delay(2.2, function()
			if thisToken == warningToken and warningToast.Parent then
				TweenService:Create(warningToast, TweenInfo.new(0.18), { BackgroundTransparency = 1, Position = UDim2.new(0.5, 0, 1, -24) }):Play()
				task.delay(0.2, function() if thisToken == warningToken and warningToast.Parent then warningToast.Visible = false end end)
			end
		end)
	end
	-- Drag the separate Brainrots window from its header on mouse or touch.
	local dragActive, dragInput, dragStart, dragOrigin = false, nil, nil, nil
	BrainrotsHeader.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragActive, dragInput, dragStart, dragOrigin = true, input, input.Position, BrainrotsWindow.Position
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if not dragActive then return end
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			local delta = input.Position - dragStart
			BrainrotsWindow.Position = UDim2.new(dragOrigin.X.Scale, dragOrigin.X.Offset + delta.X, dragOrigin.Y.Scale, dragOrigin.Y.Offset + delta.Y)
		end
	end)
	UserInputService.InputEnded:Connect(function(input)
		if input == dragInput or input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragActive = false end
	end)

	local Frame10 = fn54("Frame", Frame8, { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false })

	-- Clean list header: search bar removed to leave more room for cards.
	local textMute = tbl11.textMute
	local chooseABrainrot = fn58(Frame9, "Choose a brainrot", UDim2.new(1, 0, 0, 24), UDim2.fromOffset(2, 5), 11, textMute)

	local function fn64(arg, arg2)
		local ScrollingFrame = fn54("ScrollingFrame", arg, {
			Size = UDim2.new(1, 0, 1, -arg2),
			Position = UDim2.fromOffset(0, arg2),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			ScrollBarThickness = 3,
			ScrollBarImageColor3 = tbl11.accent,
			Active = true,
		})

		fn54("UIListLayout", ScrollingFrame, {
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 8),
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
		})

		fn54("UIPadding", ScrollingFrame, {
			PaddingTop = UDim.new(0, 3),
			PaddingBottom = UDim.new(0, 8),
			PaddingLeft = UDim.new(0, 3),
			PaddingRight = UDim.new(0, 7),
		})

		return ScrollingFrame
	end

	local v16 = fn64(Frame9, 34)
	v12 = v16
	local v17 = fn64(Frame10, 0)
	v17.AutomaticCanvasSize = Enum.AutomaticSize.None
	v17.CanvasSize = UDim2.new(0, 0, 0, 0)
	local settingsListLayout = v17:FindFirstChildOfClass("UIListLayout")
	if settingsListLayout then
		local function updateSettingsCanvas()
			v17.CanvasSize = UDim2.new(0, 0, 0, settingsListLayout.AbsoluteContentSize.Y + 18)
		end
		settingsListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(updateSettingsCanvas)
		task.defer(updateSettingsCanvas)
	end
	local textMute2 = tbl11.textMute
	local v18 = fn58(Frame9, "No brainrots found.\nWaiting for available plots...", UDim2.new(1, -24, 0, 70), UDim2.fromOffset(12, 78), 13, textMute2)
	v18.TextXAlignment = Enum.TextXAlignment.Center
	v18.TextWrapped = true
	local v19 = chooseABrainrot

	local function fn65(text)
		-- action logs are not shown any more; the selection label stays hidden
		local selected = _G.OrvynSelectedBrainrot
		if selected then
			v19.Text = "Selected: " .. tostring(selected.Name) .. "  •  Slot " .. tostring(selected.Slot)
		else
			v19.Text = "Choose a brainrot"
		end
	end
	v19.Visible = false
	v19:GetPropertyChangedSignal("Visible"):Connect(function()
		if v19.Visible then v19.Visible = false end
	end)

	local function fn66()
		local count = 0
		for _, child in ipairs(v16:GetChildren()) do
			if child:IsA("Frame") then
				child.Visible = true
				count += 1
			end
		end
		v18.Visible = count == 0
		v18.Text = "No animals found.\\nWaiting for available plots..."
	end
	local str = ""

	local function fn67(orbitActiveTab)
		if orbitActiveTab == str then
			return
		end
		str = orbitActiveTab
		v6.OrbitActiveTab = orbitActiveTab
		fn17()
		local tweenInfo = TweenInfo.new(0.42, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
		-- Keep the Animals card layer mounted while Settings glides in/out.
		Frame9.Visible = true
		Frame10.Visible = true
		Frame10.Position = UDim2.fromScale(orbitActiveTab == "settings" and 1 or 0, 0)
		TweenService:Create(Frame10, tweenInfo, {
			Position = UDim2.fromScale(orbitActiveTab == "settings" and 0 or 1, 0)
		}):Play()
		Home.TextColor3 = orbitActiveTab == "brainrots" and tbl11.accentHi or tbl11.textDim
		Settings.TextColor3 = orbitActiveTab == "settings" and tbl11.accentHi or tbl11.textDim
		Home.BackgroundTransparency = orbitActiveTab == "brainrots" and 0 or 1
		Settings.BackgroundTransparency = orbitActiveTab == "settings" and 0 or 1

		task.delay(0.43, function()
			if not ScreenGui.Parent then
				return
			end
			-- Do not couple the separate Brainrots window to Settings/other tabs.
			Frame9.Visible = true
			Frame10.Visible = str == "settings"
		end)
	end

	Frame10.Position = UDim2.fromScale(1, 0)

	fn57(Home.Activated, function()
		fn67("brainrots")
	end)

	fn57(Settings.Activated, function()
		fn67("settings")
	end)

	fn67(v6.OrbitActiveTab == "settings" and "settings" or "brainrots")
	local layoutOrder = 0
	local tbl12 = {}

	local function fn68(arg)
		layoutOrder += 1
		local Frame11 = fn54("Frame", v17, { Size = UDim2.new(1, 0, 0, 43), BackgroundColor3 = Color3.fromRGB(55, 27, 83), BackgroundTransparency = 0.04, BorderSizePixel = 0, LayoutOrder = layoutOrder })
		Frame11:SetAttribute("OrbitSection", true)
		fn55(Frame11, 10)
		local rail = fn54("Frame", Frame11, { Size = UDim2.new(0, 4, 1, -14), Position = UDim2.fromOffset(8, 7), BackgroundColor3 = Color3.fromRGB(203, 145, 255), BorderSizePixel = 0 })
		fn55(rail, 3)
		local str2 = arg:match("^%s*(.-)%s*$"):lower():gsub("^%l", string.upper)
		local v21 = fn58(Frame11, "✦   " .. str2, UDim2.new(1, -24, 1, 0), UDim2.fromOffset(20, 0), 11, Color3.fromRGB(223, 190, 255))
		v21.Font = Enum.Font.GothamBold
		v21.TextXAlignment = Enum.TextXAlignment.Left
		return Frame11
	end

	local function fn69(arg, arg2, arg3, arg4)
		layoutOrder += 1

		local Frame11 = fn54("Frame", v17, {
			Size = UDim2.new(1, 0, 0, 82),
			BackgroundColor3 = Color3.fromRGB(38, 21, 59),
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
			LayoutOrder = layoutOrder,
			ClipsDescendants = true,
		})

		Frame11:SetAttribute("OrbitSetting", arg)
		fn55(Frame11, 14)
		fn54("UIGradient", Frame11, { Color = ColorSequence.new(Color3.fromRGB(57, 32, 83), Color3.fromRGB(30, 17, 48)), Rotation = 0 })
		local settingEdge = fn54("Frame", Frame11, { Size = UDim2.new(0, 4, 1, -20), Position = UDim2.fromOffset(0, 10), BackgroundColor3 = Color3.fromRGB(193, 123, 255), BorderSizePixel = 0 })
		fn55(settingEdge, 3)
		local settingStroke = fn56(Frame11, Color3.fromRGB(137, 81, 186))
		settingStroke.Transparency = 0.25

		local Frame12 = fn54("Frame", Frame11, {
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = tbl11.accent,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
		})

		fn55(Frame12, 14)
		local iconTile = fn54("Frame", Frame11, { Size = UDim2.fromOffset(40, 40), Position = UDim2.new(0, 12, 0.5, -20), BackgroundColor3 = Color3.fromRGB(91, 48, 132), BorderSizePixel = 0, ZIndex = 2 })
		fn55(iconTile, 11)
		fn54("UIStroke", iconTile, { Color = Color3.fromRGB(179, 120, 232), Transparency = 0.35, Thickness = 1 })
		local glyph = fn58(iconTile, string.sub(arg, 1, 1):upper(), UDim2.fromScale(1, 1), UDim2.fromOffset(0, 0), 16, Color3.fromRGB(247, 230, 255))
		glyph.Font = Enum.Font.GothamBold
		glyph.ZIndex = 3
		local titleLabel = fn58(Frame11, arg, UDim2.new(1, -142, 0, 24), UDim2.fromOffset(60, 11), 13, Color3.fromRGB(250, 242, 255))
		titleLabel.Font = Enum.Font.GothamBold
		local textMute3 = Color3.fromRGB(190, 166, 211)
		local v20 = fn58(Frame11, arg2, UDim2.new(1, -142, 0, 36), UDim2.fromOffset(60, 36), 10, textMute3)
		v20.TextWrapped = true
		v20.TextYAlignment = Enum.TextYAlignment.Top
		v20.TextTruncate = Enum.TextTruncate.None
		local Frame13 = fn54("Frame", Frame11, { Size = UDim2.fromOffset(42, 23), Position = UDim2.new(1, -54, 0.5, -11), BorderSizePixel = 0, ZIndex = 3 })
		fn55(Frame13, 9)
		local Frame14 = fn54("Frame", Frame13, { Size = UDim2.fromOffset(19, 19), Position = UDim2.fromOffset(2, 2), BackgroundColor3 = tbl11.knobOn, BorderSizePixel = 0, ZIndex = 4 })
		fn55(Frame14, 7)
		local tbl13 = { on = arg3 == true, track = Frame13, knob = Frame14, toggleName = arg }

		local function render(arg5)
			local twInfo = TweenInfo.new(arg5 and 0.14 or 0)
			TweenService:Create(Frame13, twInfo, { BackgroundColor3 = tbl13.on and tbl11.accent or tbl11.trackOff }):Play()
			TweenService:Create(Frame14, twInfo, { Position = UDim2.fromOffset(tbl13.on and 21 or 2, 2) }):Play()
		end

		tbl13.render = render

        -- Orvyn bridge: expose the actual Orbit callback, not just a visual toggle.
        _G.OrvynOrbitControls = _G.OrvynOrbitControls or {}
        _G.OrvynOrbitControls[arg] = {
            Get = function() return tbl13.on end,
            Set = function(enabled)
                enabled = enabled == true
                if tbl13.on == enabled then return true end
                local ok, result = pcall(arg4, enabled)
                if ok then
                    tbl13.on = enabled
                    render(true)
                    pcall(fn10)
                    return true
                end
                warn("[Orvyn] " .. tostring(arg) .. " failed: " .. tostring(result))
                return false
            end,
        }

		render(false)
		local TextButton = fn54("TextButton", Frame11, { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 8 })

		fn57(TextButton.MouseEnter, function()
			TweenService:Create(Frame12, TweenInfo.new(0.2), { BackgroundTransparency = 0.88 }):Play()
		end)

		fn57(TextButton.MouseLeave, function()
			TweenService:Create(Frame12, TweenInfo.new(0.25), { BackgroundTransparency = 1 }):Play()
		end)

		fn57(TextButton.Activated, function()
			local on = not tbl13.on
			local ok, result = pcall(arg4, on)

			if ok then
				tbl13.on = on
				render(true)
				pcall(fn10)
			else
				fn65(arg .. " could not be updated")
				warn("[Intent] " .. tostring(result))
			end
		end)

		table.insert(tbl12, tbl13)
		return Frame11, tbl13
	end

	fn68("  AUTO RESET  ")

	fn69("Reset On Balloon", "Reset when affected by a balloon", _G.AutoResetOnBalloon, function(autoResetOnBalloon)
		_G.AutoResetOnBalloon = autoResetOnBalloon
		fn10()
	end)

	fn68("  FLASH TP  ")

	fn69("Auto Block", "Block lands when the Flash grab finishes", _G.AutoBlock, function(autoBlock)
		_G.AutoBlock = autoBlock
		fn10()
	end)

	layoutOrder += 1
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(1, 0, 0, 58)
	frame.BackgroundColor3 = tbl11.card
	frame.BorderSizePixel = 0
	frame.ZIndex = 4
	frame.LayoutOrder = layoutOrder
	frame.Parent = v17
	Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)
	local uiStroke = Instance.new("UIStroke")
	uiStroke.Color = tbl11.stroke
	uiStroke.Thickness = 1
	uiStroke.Parent = frame
	local frame2 = Instance.new("Frame")
	frame2.Size = UDim2.new(0, 3, 1, -10)
	frame2.Position = UDim2.new(0, 0, 0, 5)
	frame2.BackgroundColor3 = tbl11.accent
	frame2.BorderSizePixel = 0
	frame2.ZIndex = 5
	frame2.Parent = frame
	Instance.new("UICorner", frame2).CornerRadius = UDim.new(0, 3)
	local textLabel = Instance.new("TextLabel")
	textLabel.Size = UDim2.new(1, -14, 0, 16)
	textLabel.Position = UDim2.new(0, 10, 0, 4)
	textLabel.BackgroundTransparency = 1
	textLabel.Text = "Block Speed"
	textLabel.TextColor3 = tbl11.textBright
	textLabel.TextSize = 11
	textLabel.Font = Enum.Font.GothamMedium
	textLabel.TextXAlignment = Enum.TextXAlignment.Left
	textLabel.ZIndex = 5
	textLabel.Parent = frame
	local frame3 = Instance.new("Frame")
	frame3.Size = UDim2.new(1, -14, 0, 24)
	frame3.Position = UDim2.new(0, 7, 0, 24)
	frame3.BackgroundTransparency = 1
	frame3.ZIndex = 5
	frame3.Parent = frame
	local uiListLayout = Instance.new("UIListLayout")
	uiListLayout.FillDirection = Enum.FillDirection.Horizontal
	uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	uiListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	uiListLayout.Padding = UDim.new(0, 3)
	uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	uiListLayout.Parent = frame3
	local tbl13 = {}

	local function fn70()
		for k, v20 in pairs(tbl13) do
			local flag14 = _G.BlockDelay == k
			v20.BackgroundColor3 = flag14 and tbl11.accent or Color3.fromRGB(31, 31, 31)
			v20.TextColor3 = flag14 and Color3.fromRGB(255, 255, 255) or tbl11.textMute
			local uiStroke2 = v20:FindFirstChildOfClass("UIStroke")

			if uiStroke2 then
				uiStroke2.Color = flag14 and tbl11.accentHi or tbl11.strokeDim
			end
		end
	end

	local function createTextButton(text, blockDelay, layoutOrder2)
		local textButton = Instance.new("TextButton")
		textButton.Name = "Delay_" .. blockDelay
		textButton.Size = UDim2.new(0.33333333333333331, -3, 0, 24)
		textButton.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
		textButton.BorderSizePixel = 0
		textButton.Text = text
		textButton.TextColor3 = tbl11.textMute
		textButton.TextSize = 10
		textButton.Font = Enum.Font.GothamMedium
		textButton.AutoButtonColor = false
		textButton.LayoutOrder = layoutOrder2
		textButton.ZIndex = 6
		textButton.Parent = frame3
		Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 6)
		local uiStroke2 = Instance.new("UIStroke")
		uiStroke2.Color = tbl11.strokeDim
		uiStroke2.Thickness = 1
		uiStroke2.Parent = textButton

		textButton.MouseButton1Click:Connect(function()
			_G.BlockDelay = blockDelay
			fn10()
			fn70()
		end)

		tbl13[blockDelay] = textButton
		return textButton
	end

	createTextButton("FAST", "fast", 1)
	createTextButton("NORMAL", "normal", 2)
	createTextButton("SLOW", "slow", 3)
	fn70()

	fn69("Auto Giant", "Use Giant Potion after Flash", _G.AutoGiant, function(autoGiant)
		_G.AutoGiant = autoGiant
		fn10()
	end)

	layoutOrder += 1
	local Frame11 = fn54("Frame", v17, { Size = UDim2.new(1, 0, 0, 62), BackgroundTransparency = 1, LayoutOrder = layoutOrder })
	Frame11:SetAttribute("OrbitSetting", "Travel Mode")
	fn58(Frame11, "Travel Mode", UDim2.new(1, 0, 0, 22), UDim2.new(), 14)
	local udim23 = UDim2.fromOffset
	local carpet = fn59(Frame11, "Carpet", UDim2.new(0.5, -4, 0, 30), udim23(0, 26))
	local udim24 = UDim2.new
	local grapple = fn59(Frame11, "Grapple", UDim2.new(0.5, -4, 0, 30), udim24(0.5, 4, 0, 26))

	local function fn71()
		local flag14 = _G.OrbitTravelMode == "Grapple"
		carpet.TextColor3 = flag14 and tbl11.textDim or tbl11.accentHi
		grapple.TextColor3 = flag14 and tbl11.accentHi or tbl11.textDim
		carpet:FindFirstChildOfClass("UIStroke").Color = flag14 and tbl11.strokeDim or tbl11.accent
		grapple:FindFirstChildOfClass("UIStroke").Color = flag14 and tbl11.accent or tbl11.strokeDim
	end

	fn57(carpet.Activated, function()
		_G.OrbitTravelMode = "Carpet"
		fn71()
		fn10()
	end)

	fn57(grapple.Activated, function()
		_G.OrbitTravelMode = "Grapple"
		fn71()
		fn10()
	end)

	fn71()
	layoutOrder += 1
	local Frame12 = fn54("Frame", v17, { Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, LayoutOrder = layoutOrder })
	Frame12:SetAttribute("OrbitSetting", "Flying Tool")
	local udim25 = UDim2.fromOffset
	local v20 = fn59(Frame12, "<", UDim2.fromOffset(26, 26), udim25(0, 7))
	local udim26 = UDim2.new
	local v21 = fn59(Frame12, ">", UDim2.fromOffset(26, 26), udim26(1, -26, 0, 7))
	local accentHi = tbl11.accentHi
	local v22 = fn58(Frame12, "", UDim2.new(1, -64, 1, 0), UDim2.fromOffset(32, 0), 12, accentHi)
	v22.TextXAlignment = Enum.TextXAlignment.Center

	local function fn72()
		_G.TransportIndex = math.clamp(tonumber(_G.TransportIndex) or 1, 1, #tbl8)
		v22.Text = tbl8[_G.TransportIndex]
	end

	fn57(v20.Activated, function()
		_G.TransportIndex = ((_G.TransportIndex or 1) - 2) % #tbl8 + 1
		fn72()
		fn10()
	end)

	fn57(v21.Activated, function()
		_G.TransportIndex = (_G.TransportIndex or 1) % #tbl8 + 1
		fn72()
		fn10()
	end)

	fn72()

	local function fn73(arg, arg2, arg3)
		layoutOrder += 1
		local Frame13 = fn54("Frame", v17, { Size = UDim2.new(1, 0, 0, 64), BackgroundTransparency = 1, LayoutOrder = layoutOrder })
		Frame13:SetAttribute("OrbitSetting", arg)
		fn58(Frame13, arg, UDim2.new(1, -78, 0, 28), UDim2.new(), 14)

		local TextBox2 = fn54("TextBox", Frame13, {
			Size = UDim2.fromOffset(66, 26),
			Position = UDim2.new(1, -66, 0, 0),
			Text = tostring(_G[arg2] or arg3),
			ClearTextOnFocus = false,
			BackgroundColor3 = tbl11.card,
			BackgroundTransparency = 0.1,
			BorderSizePixel = 0,
			Font = Enum.Font.GothamMedium,
			TextColor3 = tbl11.accentHi,
			TextSize = 13,
		})

		fn55(TextBox2, 6)
		fn56(TextBox2, tbl11.strokeDim)

		local TextButton = fn54("TextButton", Frame13, {
			Size = UDim2.new(1, 0, 0, 26),
			Position = UDim2.fromOffset(0, 30),
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
		})

		local Frame14 = fn54("Frame", TextButton, {
			Size = UDim2.new(1, -12, 0, 4),
			Position = UDim2.new(0, 6, 0.5, -2),
			BackgroundColor3 = tbl11.strokeDim,
			BorderSizePixel = 0,
		})

		fn55(Frame14, 2)
		local Frame15 = fn54("Frame", Frame14, { Size = UDim2.fromScale(0, 1), BackgroundColor3 = tbl11.accent, BorderSizePixel = 0 })
		fn55(Frame15, 2)

		local Frame16 = fn54("Frame", Frame14, {
			Size = UDim2.fromOffset(12, 12),
			Position = UDim2.fromScale(0, 0.5),
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = tbl11.blueGlow,
			BorderSizePixel = 0,
		})

		fn55(Frame16, 6)

		local function fn74(arg4, arg5)
			local num = tonumber(arg4)

			if not num or num ~= num or num == math.huge or num == -math.huge then
				num = tonumber(_G[arg2]) or arg3
			end

			local n10 = math.floor(math.clamp(num, 100, 1000) + 0.5)
			_G[arg2] = n10
			TextBox2.Text = tostring(n10)
			local n11 = (n10 - 100) / 900
			Frame15.Size = UDim2.fromScale(n11, 1)
			Frame16.Position = UDim2.fromScale(n11, 0.5)

			if arg5 then
				fn10()
			end
		end

		local v23 = nil

		local function fn75(arg4)
			if Frame14.AbsoluteSize.X <= 0 then
				return
			end
			fn74(100 + 900 * math.clamp((arg4 - Frame14.AbsolutePosition.X) / Frame14.AbsoluteSize.X, 0, 1), false)
		end

		fn57(TextButton.InputBegan, function(arg4)
			if arg4.UserInputType == Enum.UserInputType.MouseButton1 or arg4.UserInputType == Enum.UserInputType.Touch then
				v23 = arg4
				fn75(arg4.Position.X)
			end
		end)

		fn57(UserInputService.InputChanged, function(arg4)
			if not v23 then
				return
			end

			if v23.UserInputType == Enum.UserInputType.Touch then
				if arg4 ~= v23 then
					return
				end
			elseif arg4.UserInputType ~= Enum.UserInputType.MouseMovement then
				return
			end

			fn75(arg4.Position.X)
		end)

		fn57(UserInputService.InputEnded, function(arg4)
			if v23 and (arg4 == v23 or arg4.UserInputType == Enum.UserInputType.MouseButton1 or arg4.UserInputType == Enum.UserInputType.Touch) then
				v23 = nil
				fn10()
			end
		end)

		fn57(TextBox2.FocusLost, function()
			fn74(TextBox2.Text, true)
		end)

		fn74(_G[arg2] or arg3, false)
	end

	fn73("Carpet Speed", "FlashSpeed", 200)
	fn73("Grapple Speed", "OrbitGrappleSpeed", 400)

	fn69("Auto Return Base", "Return to your base after a steal", _G.AutoReturnBase == true, function(autoReturnBase)
		_G.AutoReturnBase = autoReturnBase

		if not autoReturnBase and type(_G._175_StopReturnBase) == "function" then
			pcall(_G._175_StopReturnBase)
		end

		fn10()
	end)

	fn69("Anti Ragdoll", "Recover from ragdoll effects", flag2, function(arg)
		flag2 = arg

		if arg then
			startAntiRagdoll()
		else
			fn28()
		end

		fn10()
	end)

	fn69("Bypass Ragdoll", "Use the Flash / Giant ragdoll technique", _G.RagdollBypass, function(arg)
		_G.RagdollBypass = arg and true or false
		fn10()
	end)

	fn68("  MISC  ")

	fn69("AP ESP", "Highlight players with Admin Panel", _G.APESPEnabled, function(arg)
		if arg then
			fn25()
		else
			fn26()
		end

		fn10()
	end)

	fn69("FPS Boost", "Stretch + Anti Lag + Nuke optimiser", _G.FPSBoostEnabled == true, function(fpsBoostEnabled)
		_G.FPSBoostEnabled = fpsBoostEnabled

		pcall(function()
			if _G.AceFPSBoost then
				if fpsBoostEnabled then
					_G.AceFPSBoost.EnableAll()
				else
					_G.AceFPSBoost.DisableAll()
				end
			end
		end)

		fn10()
	end)

	fn69("Backpack ESP", "Show player Flash, Giant and Carpet tools", _G.BackpackESP, function(backpackESP)
		_G.BackpackESP = backpackESP

		if type(_G._175_SetBackpackESP) == "function" then
			_G._175_SetBackpackESP(backpackESP)
		end

		fn10()
	end)

	fn69("Brainrot Highlight", "Highlight brainrots in the world", _G.BrainrotHighlight, function(brainrotHighlight)
		_G.BrainrotHighlight = brainrotHighlight

		if type(_G._175_SetBrainrotHL) == "function" then
			_G._175_SetBrainrotHL(brainrotHighlight)
		end

		fn10()
	end)

	fn69("Auto Steal", "Grab the selected brainrot during Flash", _G.OrbitAutoSteal ~= false, function(orbitAutoSteal)
		_G.OrbitAutoSteal = orbitAutoSteal
		fn10()
	end)

	fn69("Auto Select Brainrot", "Restore your previous brainrot selection", _G.AutoSelectBrainrot == true, function(autoSelectBrainrot)
		_G.AutoSelectBrainrot = autoSelectBrainrot

		if autoSelectBrainrot and prompt then
			pcall(function()
				_G.AutoSelectBrainrotName = tostring(prompt.ObjectText or _G.AutoSelectBrainrotName or "")
				_G.AutoSelectBrainrotName = _G.AutoSelectBrainrotName:gsub("%s*%[.-%]%s*", ""):gsub("^%s+", ""):gsub("%s+$", "")
				_G.AutoSelectBrainrotSlot = tonumber(slot) or 0
			end)
		end

		fn10()
	end)

	fn69("Quick AP", "Open the draggable quick admin panel", _G.QuickAP, function(quickAP)
		_G.QuickAP = quickAP

		if type(_G._175_SetQuickAP) == "function" then
			_G._175_SetQuickAP(quickAP)
		end

		fn10()
	end)

	fn69("Aimbot", "Aim Laser Cape and Web Slinger", flag3, function(arg)
		flag3 = arg
		fn36()
		fn10()
	end)

	fn69("DROP BRAINROT", "Show the draggable DROP control", _G.DropBrainrotEnabled, function(arg)
		fn14(arg)
		fn10()
	end)

	fn69("ESP Base", "Show base lock timers", _G.ESPBaseEnabled, function(arg)
		if arg then
			fn48()
		else
			fn49()
		end

		fn10()
	end)

	fn69("Anti Gummy", "Remove the gummy movement effect", _G.antiGummyEnabled == true, function(antiGummyEnabled)
		_G.antiGummyEnabled = antiGummyEnabled
		fn10()
	end)

	fn68("  ANTI STEAL  ")

	fn69("Quick Pickup", "Reduce pickup hold time in your base", _G.QuickPickup == true, function(quickPickup)
		_G.QuickPickup = quickPickup

		if _G._175_QuickPickup then
			_G._175_QuickPickup.set(quickPickup)
		end

		fn10()
	end)

	fn69("Anti Steal", "React when a player attempts to steal", _G.AntiSteal == true, function(antiSteal)
		_G.AntiSteal = antiSteal
		fn10()
	end)

	layoutOrder += 1
	local frame4 = Instance.new("Frame")
	frame4.Size = UDim2.new(1, 0, 0, 36)
	frame4.BackgroundColor3 = tbl11.card
	frame4.BorderSizePixel = 0
	frame4.ZIndex = 4
	frame4.LayoutOrder = layoutOrder
	frame4.Parent = v17
	Instance.new("UICorner", frame4)
	local uiStroke2 = Instance.new("UIStroke")
	uiStroke2.Color = tbl11.stroke
	uiStroke2.Parent = frame4
	local textLabel2 = Instance.new("TextLabel")
	textLabel2.Size = UDim2.new(0, 90, 1, 0)
	textLabel2.Position = UDim2.new(0, 10, 0, 0)
	textLabel2.BackgroundTransparency = 1
	textLabel2.ZIndex = 5
	textLabel2.Text = "Delay (sec)"
	textLabel2.TextColor3 = tbl11.textBright
	textLabel2.TextSize = 11
	textLabel2.Font = Enum.Font.GothamMedium
	textLabel2.TextXAlignment = Enum.TextXAlignment.Left
	textLabel2.Parent = frame4
	local textBox = Instance.new("TextBox")
	textBox.Size = UDim2.new(0, 70, 0, 24)
	textBox.Position = UDim2.new(1, -80, 0.5, -12)
	textBox.BackgroundColor3 = tbl11.iconBg
	textBox.BorderSizePixel = 0
	textBox.ZIndex = 6
	textBox.Text = string.format("%.1f", tonumber(_G.AntiStealDelay) or 1.8)
	textBox.PlaceholderText = "1.8"
	textBox.TextColor3 = tbl11.textBright
	textBox.PlaceholderColor3 = tbl11.textDim
	textBox.TextSize = 12
	textBox.Font = Enum.Font.GothamMedium
	textBox.ClearTextOnFocus = false
	textBox.Parent = frame4
	Instance.new("UICorner", textBox).CornerRadius = UDim.new(0, 6)
	local uiStroke3 = Instance.new("UIStroke")
	uiStroke3.Color = tbl11.accent
	uiStroke3.Thickness = 1
	uiStroke3.Parent = textBox

	local function fn74(arg)
		local num = tonumber(textBox.Text)

		if not num then
			if arg then
				return
			end
			num = tonumber(_G.AntiStealDelay) or 1.8
		end

		local antiStealDelay = math.clamp(num, 0.3, 60)
		_G.AntiStealDelay = antiStealDelay

		if not arg then
			textBox.Text = string.format("%.1f", antiStealDelay)
			pcall(fn10)
		end
	end

	textBox.FocusLost:Connect(function()
		fn74(false)
	end)

	textBox:GetPropertyChangedSignal("Text"):Connect(function()
		local text = textBox.Text:gsub("[^%d%.]", "")
		if text ~= textBox.Text then
			textBox.Text = text
			return
		end
		local antiStealDelay = tonumber(text)

		if antiStealDelay and antiStealDelay >= 0.3 and antiStealDelay <= 60 then
			_G.AntiStealDelay = antiStealDelay
		end
	end)

	layoutOrder += 1
	local frame5 = Instance.new("Frame")
	frame5.Size = UDim2.new(1, 0, 0, 36)
	frame5.BackgroundColor3 = tbl11.card
	frame5.BorderSizePixel = 0
	frame5.ZIndex = 4
	frame5.LayoutOrder = layoutOrder
	frame5.Parent = v17
	Instance.new("UICorner", frame5)
	local uiStroke4 = Instance.new("UIStroke")
	uiStroke4.Color = tbl11.stroke
	uiStroke4.Parent = frame5

	local function createTextButton2(text, arg, arg2)
		local textButton = Instance.new("TextButton")
		textButton.Size = UDim2.new(0.46, 0, 0, 26)
		textButton.Position = UDim2.new(arg2, 4, 0.5, -13)
		textButton.BackgroundColor3 = _G.AntiStealMode == arg and tbl11.accent or Color3.fromRGB(31, 31, 31)
		textButton.BorderSizePixel = 0
		textButton.ZIndex = 6
		textButton.Text = text
		textButton.TextColor3 = Color3.fromRGB(255, 255, 255)
		textButton.TextSize = 11
		textButton.Font = Enum.Font.GothamMedium
		textButton.AutoButtonColor = false
		textButton.Parent = frame5
		Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 6)
		return textButton
	end

	local laserProtector = createTextButton2("Laser Protector", "laser", 0.02)
	local apProtector = createTextButton2("AP Protector", "ap", 0.52)

	local function fn75()
		laserProtector.BackgroundColor3 = _G.AntiStealMode == "laser" and tbl11.accent or Color3.fromRGB(31, 31, 31)
		apProtector.BackgroundColor3 = _G.AntiStealMode == "ap" and tbl11.accent or Color3.fromRGB(31, 31, 31)
	end

	laserProtector.MouseButton1Click:Connect(function()
		_G.AntiStealMode = "laser"
		fn75()
		fn10()
	end)

	apProtector.MouseButton1Click:Connect(function()
		_G.AntiStealMode = "ap"
		fn75()
		fn10()
	end)

	layoutOrder += 1
	local frame6 = Instance.new("Frame")
	frame6.Size = UDim2.new(1, 0, 0, 78)
	frame6.BackgroundColor3 = tbl11.card
	frame6.BorderSizePixel = 0
	frame6.ZIndex = 4
	frame6.LayoutOrder = layoutOrder
	frame6.Parent = v17
	Instance.new("UICorner", frame6)
	local uiStroke5 = Instance.new("UIStroke")
	uiStroke5.Color = tbl11.stroke
	uiStroke5.Parent = frame6
	local textLabel3 = Instance.new("TextLabel")
	textLabel3.Size = UDim2.new(1, -12, 0, 16)
	textLabel3.Position = UDim2.new(0, 8, 0, 4)
	textLabel3.BackgroundTransparency = 1
	textLabel3.ZIndex = 5
	textLabel3.Text = "AP Protector commands"
	textLabel3.TextColor3 = tbl11.textMute
	textLabel3.Font = Enum.Font.GothamMedium
	textLabel3.TextSize = 10
	textLabel3.TextXAlignment = Enum.TextXAlignment.Left
	textLabel3.Parent = frame6

	for i, v23 in ipairs({
		{ key = "balloon", label = "Balloon" },
		{ key = "tiny", label = "Tiny" },
		{ key = "jail", label = "Jail" },
		{ key = "rocket", label = "Rocket" },
		{ key = "ragdoll", label = "Ragdoll" },
	}) do
		local n10 = math.floor((i - 1) / 3)
		local textButton = Instance.new("TextButton")
		textButton.Size = UDim2.new(0, 72, 0, 22)
		textButton.Position = UDim2.new(0, 8 + (i - 1) % 3 * 78, 0, 24 + n10 * 26)
		textButton.BackgroundColor3 = _G.AntiStealAP[v23.key] and tbl11.accent or Color3.fromRGB(31, 31, 31)
		textButton.BorderSizePixel = 0
		textButton.ZIndex = 6
		textButton.Text = v23.label
		textButton.TextColor3 = Color3.fromRGB(255, 255, 255)
		textButton.TextSize = 10
		textButton.Font = Enum.Font.GothamMedium
		textButton.AutoButtonColor = false
		textButton.Parent = frame6
		Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 8)

		textButton.MouseButton1Click:Connect(function()
			_G.AntiStealAP[v23.key] = not _G.AntiStealAP[v23.key]
			textButton.BackgroundColor3 = _G.AntiStealAP[v23.key] and tbl11.accent or Color3.fromRGB(31, 31, 31)
			fn10()
		end)
	end

	fn69("Auto Destroy Turrets", "Deletes enemy turrets", _G.AutoTurretEnabled == true, function(autoTurretEnabled)
		_G.AutoTurretEnabled = autoTurretEnabled

		if type(_G._175_AT) == "function" then
			pcall(_G._175_AT, autoTurretEnabled)
		end

		fn10()
	end)

	fn69("ESP Best", "Find the best brainrot in this server", _G.ESPBestEnabled, function(espBestEnabled)
		_G.ESPBestEnabled = espBestEnabled

		if espBestEnabled then
			if type(_G._175_ClearBestNotify) == "function" then
				pcall(_G._175_ClearBestNotify)
			end

			_G.__bestPendingName = nil
			_G.__bestPendingTicks = 0
			_G.__bestLastNotifyTime = 0

			task.spawn(function()
				if type(_G._175_UpdateBestESP) == "function" then
					pcall(_G._175_UpdateBestESP)
				end
			end)
		else
			pcall(function()
				if clearBestESP then
					clearBestESP()
				end
			end)

			if type(_G._175_ClearBestNotify) == "function" then
				pcall(_G._175_ClearBestNotify)
			end

			_G.__bestPendingName = nil
			_G.__bestPendingTicks = 0
		end

		fn10()
	end)

	fn68("INTERFACE")

	local ScreenGui3 = fn54("ScreenGui", playerGui, {
		Name = "IntentFlashBlockButtons",
		ResetOnSpawn = false,
		DisplayOrder = 1000000,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	})

	local ScreenGui4 = fn54("ScreenGui", playerGui, {
		Name = "IntentHubBanner",
		ResetOnSpawn = false,
		DisplayOrder = 1000001,
		IgnoreGuiInset = true,
	})

	local Frame13 = fn54("Frame", ScreenGui4, {
		Name = "IntentHubBannerFrame",
		Size = UDim2.fromOffset(330, 54),
		Position = UDim2.new(0.5, -165, 0, 8),
		BackgroundColor3 = tbl11.panel,
		BackgroundTransparency = 0.06,
		BorderSizePixel = 0,
		Active = true,
	})

	fn55(Frame13, 10)
	local bannerGradient = fn54("UIGradient", Frame13, { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(52, 24, 79)), ColorSequenceKeypoint.new(0.55, Color3.fromRGB(27, 15, 43)), ColorSequenceKeypoint.new(1, Color3.fromRGB(72, 32, 106)) }), Rotation = 20 })
	TweenService:Create(bannerGradient, TweenInfo.new(8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Rotation = 155 }):Play()
	local bannerGlow = fn56(Frame13, Color3.fromRGB(177, 100, 255))
	bannerGlow.Thickness = 1.4
	bannerGlow.Transparency = 0.16
	local textBright = tbl11.textBright
	local center = Enum.TextXAlignment.Center
	local tagline = fn58(Frame13, "Noxen  •  discord.gg/Noxenhub", UDim2.new(1, -20, 0, 16), UDim2.fromOffset(10, 6), 9, Color3.fromRGB(235, 216, 255))
	tagline.Name = "NoxenDiscordInvite"
	tagline.TextXAlignment = Enum.TextXAlignment.Center
	tagline.Font = Enum.Font.GothamBold
	tagline.TextScaled = false
	tagline.TextTruncate = Enum.TextTruncate.AtEnd
	local bannerOpen = fn59(Frame13, "BRAINROT LIST", UDim2.fromOffset(174, 24), UDim2.fromOffset(8, 26))
	bannerOpen.Name = "BrainrotListButton"
	bannerOpen.TextSize = 10
	bannerOpen.Font = Enum.Font.GothamBold
	bannerOpen.BackgroundColor3 = Color3.fromRGB(119, 53, 190)
	fn54("UIGradient", bannerOpen, { Color = ColorSequence.new(Color3.fromRGB(166, 87, 245), Color3.fromRGB(86, 34, 139)), Rotation = 0 })
	local listButtonStroke = bannerOpen:FindFirstChildOfClass("UIStroke")
	if listButtonStroke then listButtonStroke.Thickness = 1.2; listButtonStroke.Color = Color3.fromRGB(220, 178, 255) end
	bannerOpen.TextColor3 = Color3.fromRGB(248, 237, 255)
	local bannerOpenStroke = bannerOpen:FindFirstChildOfClass("UIStroke")
	if bannerOpenStroke then
		TweenService:Create(bannerOpenStroke, TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Transparency = 0.08, Thickness = 1.8 }):Play()
	end
	local bannerSettings = fn59(Frame13, "SETTINGS", UDim2.fromOffset(140, 24), UDim2.fromOffset(182, 26))
	bannerSettings.TextSize = 10
	bannerSettings.Font = Enum.Font.GothamBold
	local settingsButtonStroke = bannerSettings:FindFirstChildOfClass("UIStroke")
	if settingsButtonStroke then settingsButtonStroke.Thickness = 1.1; settingsButtonStroke.Color = Color3.fromRGB(177, 121, 226) end
	bannerSettings.BackgroundColor3 = Color3.fromRGB(45, 25, 70)
	bannerSettings.TextColor3 = Color3.fromRGB(230, 207, 255)
	local tbl14 = {}
	local tbl15 = {}

	local function fn76(arg, arg2, arg3, arg4)
		local tbl16 = { moved = false, active = false }
		tbl15[arg2] = tbl16

		fn57(arg.InputBegan, function(input)
			if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
				return
			end
			tbl16.active = true
			tbl16.moved = false
			tbl16.input = input
			tbl16.start = input.Position
			tbl16.pos = arg2.Position
		end)

		fn57(UserInputService.InputChanged, function(arg5)
			if not tbl16.active then
				return
			end

			if tbl16.input.UserInputType == Enum.UserInputType.Touch then
				if arg5 ~= tbl16.input then
					return
				end
			elseif arg5.UserInputType ~= Enum.UserInputType.MouseMovement then
				return
			end

			local n10 = arg5.Position - tbl16.start

			if n10.Magnitude > 6 then
				tbl16.moved = true
			end

			if tbl16.moved then
				arg2.Position = UDim2.new(tbl16.pos.X.Scale, tbl16.pos.X.Offset + n10.X, tbl16.pos.Y.Scale, tbl16.pos.Y.Offset + n10.Y)
			end
		end)

		fn57(UserInputService.InputEnded, function(arg5)
			if not tbl16.active then
				return
			end
			local isMatch = (arg5 == tbl16.input)
				or (tbl16.input and tbl16.input.UserInputType == Enum.UserInputType.MouseButton1 and arg5.UserInputType == Enum.UserInputType.MouseButton1)
				or (arg5.UserInputType == Enum.UserInputType.Touch)
			if not isMatch then
				return
			end
			tbl16.active = false
			local currentCamera2 = Workspace.CurrentCamera

			if currentCamera2 and tbl16.moved then
				local viewportSize = currentCamera2.ViewportSize
				local scale = arg4 and UIScale.Scale or 1
				local n10 = arg2.Size.X.Offset * scale
				local n11 = arg2.Size.Y.Offset * scale
				local position = arg2.Position
				local n12 = position.X.Scale * viewportSize.X + position.X.Offset
				local n13 = position.Y.Scale * viewportSize.Y + position.Y.Offset
				local n14 = math.clamp(n12, n10 * arg2.AnchorPoint.X, math.max(n10 * arg2.AnchorPoint.X, viewportSize.X - n10 * (1 - arg2.AnchorPoint.X)))
				local n15 = math.clamp(n13, n11 * arg2.AnchorPoint.Y, math.max(n11 * arg2.AnchorPoint.Y, viewportSize.Y - n11 * (1 - arg2.AnchorPoint.Y)))
				arg2.Position = UDim2.fromOffset(n14, n15)

				if arg3 then
					fn19(arg2, arg3)
				end
			end
		end)

		return tbl16
	end

	fn18(Frame2, "IntentFlashBlockMain", UDim2.fromScale(0.5, 0.5))
	fn60()
	fn76(Frame5, Frame2, "IntentFlashBlockMain", true)
	Frame13.Position = UDim2.new(0.5, -165, 0, 8)
	fn18(Frame13, "IntentHubBannerFrame", Frame13.Position)
	fn76(Frame13, Frame13, "IntentHubBannerFrame", false)

	local controlPanel = fn54("Frame", ScreenGui3, {
		Name = "FlashBlockResetPanel",
		Size = UDim2.fromOffset(112, 166),
		Position = UDim2.new(1, -124, 0.5, -83),
		BackgroundColor3 = tbl11.panel,
		BackgroundTransparency = 0.04,
		BorderSizePixel = 0,
		ZIndex = 98,
	})
	fn55(controlPanel, 16)
	fn54("UIGradient", controlPanel, { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(42, 22, 68)), ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 11, 28)) }), Rotation = 0 })
	fn56(controlPanel, Color3.fromRGB(184, 112, 255))
	local panelGlow = controlPanel:FindFirstChildOfClass("UIStroke")
	if panelGlow then panelGlow.Thickness = 1.8; panelGlow.Transparency = 0.12 end
	local panelTitle = fn58(controlPanel, "QUICK", UDim2.new(1, -8, 0, 15), UDim2.fromOffset(4, 3), 9, tbl11.accentHi)
	panelTitle.TextXAlignment = Enum.TextXAlignment.Center

	local function fn77(arg, arg2, arg3)
		local Frame14 = fn54("Frame", controlPanel, {
			Name = "FLOAT_" .. arg,
			Size = UDim2.fromOffset(88, 30),
			Position = UDim2.fromOffset(12, 25 + (arg2 - 1) * 42),
			BackgroundColor3 = tbl11.card,
			BackgroundTransparency = 0.08,
			BorderSizePixel = 0,
			ZIndex = 100,
		})

		fn55(Frame14, 9)
		local actionStroke = fn56(Frame14, tbl11.strokeDim)
		actionStroke.Transparency = 0.12
		fn18(Frame14, "Intent" .. arg, Frame14.Position)

		local TextButton = fn54("TextButton", Frame14, {
			Name = "Action",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = arg:sub(1, 1) .. arg:sub(2):lower(),
			Font = Enum.Font.GothamMedium,
			TextSize = 12,
			TextColor3 = tbl11.textBright,
			ZIndex = 110,
			AutoButtonColor = false,
		})

		fn55(TextButton, 9)
		TextButton.TextSize = 11
		TextButton.Font = Enum.Font.GothamBold
		local v24 = fn76(TextButton, Frame14, "Intent" .. arg, false)

		fn57(TextButton.MouseEnter, function()
			local tbl16 = { BackgroundColor3 = tbl11.iconBg }
			TweenService:Create(Frame14, TweenInfo.new(0.15), tbl16):Play()
		end)

		fn57(TextButton.MouseLeave, function()
			local tbl16 = { BackgroundColor3 = tbl11.card }
			TweenService:Create(Frame14, TweenInfo.new(0.15), tbl16):Play()
		end)

		fn57(TextButton.Activated, function()
			if v24.moved or flag then
				return
			end
			local ok, result = pcall(arg3)

			if not ok then
				fn65(arg .. " unavailable")
				warn("[Intent] " .. tostring(result))
			end
		end)

		table.insert(tbl14, Frame14)
		return Frame14
	end

	local function runOrvynFlash()
		if not prompt or not prompt.Parent or not slot then
			showBrainrotWarning()
			fn65("Select a Brainrot first")
			return false
		end
		local alreadyActive = flag10 or flag9
		if alreadyActive then
			fn65("Flash is already active.")
			return false
		end
		fn65("Flash: " .. tostring(prompt.ObjectText))
		_G.OrvynFlashBlockArmed = os.clock()
		_G.OrvynFlashArrivedAt = nil
		fn52(prompt, slot)
		fn65(v11.Status)
		return true
	end

	local function runOrvynBlock()
		local targetPlayer = fn5()
		if targetPlayer then
			fn65("Block: " .. targetPlayer.DisplayName)
			task.spawn(fn8, targetPlayer)
			return true
		end
		fn65("No nearby player found.")
		return false
	end

	local function runOrvynReset()
		fn65("Reset requested.")
		fn38()
		return true
	end

	_G.OrvynBrainrotActions = {
		Flash = runOrvynFlash,
		Block = runOrvynBlock,
		Reset = runOrvynReset,
		Open = function() BrainrotsGui.Enabled = true end,
		Close = function() BrainrotsGui.Enabled = false end,
		GetSelection = function()
			if prompt and prompt.Parent and slot then
				return { Name = tostring(prompt.ObjectText or "Unknown"), Slot = tonumber(slot) or 0 }
			end
			return nil
		end,
		SelectNearest = function()
			local character = localPlayer and localPlayer.Character
			local root = character and character:FindFirstChild("HumanoidRootPart")
			if not root then return false end
			local bestEntry, bestDistance = nil, math.huge
			for _, entry in pairs(tbl10) do
				local targetPrompt = entry and entry.prompt
				if targetPrompt and targetPrompt.Parent and targetPrompt.Enabled ~= false then
					local targetModel = targetPrompt:FindFirstAncestorOfClass("Model")
					local targetPosition
					if targetModel then
						local ok, pivot = pcall(function() return targetModel:GetPivot() end)
						if ok and pivot then targetPosition = pivot.Position end
					end
					if not targetPosition then
						local parent = targetPrompt.Parent
						if parent:IsA("BasePart") then
							targetPosition = parent.Position
						elseif parent:IsA("Attachment") and parent.Parent and parent.Parent:IsA("BasePart") then
							targetPosition = parent.Parent.Position
						end
					end
					if targetPosition then
						local distance = (root.Position - targetPosition).Magnitude
						if distance < bestDistance then
							bestDistance, bestEntry = distance, entry
						end
					end
				end
			end
			if not bestEntry then return false end
			prompt = bestEntry.prompt
			slot = tonumber(bestEntry.slot) or 0
			_G.OrvynSelectedBrainrot = {
				Name = tostring(bestEntry.name or (prompt and prompt.ObjectText) or "Unknown"),
				Slot = tonumber(bestEntry.slot) or 0,
				Plot = tostring(bestEntry.plot and bestEntry.plot.Name or ""),
			}
			local actions = _G.OrvynBrainrotActions
			if actions and type(actions.OnSelectionChanged) == "function" then
				pcall(actions.OnSelectionChanged, _G.OrvynSelectedBrainrot)
			end
			return true
		end,
		OnSelectionChanged = nil,
		SelectionLabel = chooseABrainrot,
		Frame = Frame9,
		BrainrotsGui = BrainrotsGui,
	}

	fn77("FLASH", 1, runOrvynFlash)
	fn77("BLOCK", 2, runOrvynBlock)
	fn77("RESET", 3, runOrvynReset)

	local udim27 = UDim2.new
	local orbit2 = fn59(ScreenGui3, "", UDim2.fromOffset(1, 1), udim27(1, -2, 1, -2))
	orbit2.Visible = false
	orbit2.Active = false
	fn18(orbit2, "OrbitReopen", orbit2.Position)
	local orbitReopen = fn76(orbit2, orbit2, "OrbitReopen", false)
	-- Orvyn owns the visible interface; Orbit remains loaded as the feature backend.
	ScreenGui.Enabled = false
	ScreenGui2.Enabled = false
    ScreenGui3.Enabled = false
    ScreenGui4.Enabled = false
	orbit2.Visible = false
	local orbitMinimized = false

	local function n175RecoverGUIs()
		ScreenGui.Enabled = false
		orbit2.Visible = false
		orbitMinimized = false
		Frame6.Visible = true
		Frame7.Visible = true
		Frame8.Visible = true
		v19.Visible = true
		Frame2.Size = UDim2.fromOffset(448, 530)
		Frame2.Position = UDim2.fromScale(0.5, 0.5)
		v14.Text = "-"
		ScreenGui2.Enabled = false


		Frame13.Position = UDim2.new(0.5, -165, 0, 8)
		orbit2.Position = UDim2.new(1, -88, 1, -44)
		fn19(Frame2, "IntentFlashBlockMain")
		fn19(Frame13, "IntentHubBannerFrame")
		fn19(orbit2, "OrbitReopen")

		for _, v24 in ipairs(tbl14) do
			fn19(v24, "Orbit" .. v24.Name:gsub("FLOAT_", ""))
		end

		v6.OrbitMinimized = false
		v6.OrbitOpen = true
		fn17()
		fn60()
		fn65("Layout restored.")
	end

	_G._175_RecoverGUIs = n175RecoverGUIs	fn57(bannerOpen.Activated, function()
		BrainrotsGui.Enabled = false
		if BrainrotsGui.Enabled then
			BrainrotsWindow.Position = UDim2.new(0.5, 0, 0.5, 0)
		end
	end)
	fn57(bannerSettings.Activated, function()
		ScreenGui.Enabled = false
		ScreenGui2.Enabled = false
		orbit2.Visible = false
		v6.OrbitOpen = true
		fn17()
		fn67("settings")
	end)
	fn57(orbit2.Activated, function()
		if orbitReopen.moved then
			return
		end
		ScreenGui.Enabled = false
		ScreenGui2.Enabled = false
		orbit2.Visible = false
		v6.OrbitOpen = true
		fn17()
	end)

	fn57(v15.Activated, function()
		ScreenGui.Enabled = false
		ScreenGui2.Enabled = false
		orbit2.Visible = false
		v6.OrbitOpen = false
		fn17()
	end)

	fn57(UserInputService.InputBegan, function(arg, arg2)
        -- RightShift is reserved for the user's own Orvyn controls.
        if not arg2 and not UserInputService:GetFocusedTextBox() and arg.KeyCode == Enum.KeyCode.RightShift then
            ScreenGui.Enabled = false
            ScreenGui2.Enabled = false
            ScreenGui3.Enabled = false
            ScreenGui4.Enabled = false
            orbit2.Visible = false
        end
	end)

	fn57(v14.Activated, function()
		orbitMinimized = not orbitMinimized
		Frame6.Visible = not orbitMinimized
		Frame7.Visible = not orbitMinimized
		Frame8.Visible = not orbitMinimized
		v19.Visible = not orbitMinimized
		v6.OrbitMinimized = orbitMinimized
		fn17()
		v14.Text = orbitMinimized and "+" or "-"
		TweenService:Create(Frame2, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = UDim2.fromOffset(380, orbitMinimized and 64 or 470) }):Play()
	end)

	if v6.OrbitMinimized == true then
		orbitMinimized = true
		Frame6.Visible = false
		Frame7.Visible = false
		Frame8.Visible = false
		v19.Visible = false
		v14.Text = "+"
		Frame2.Size = UDim2.fromOffset(420, 64)
		fn60()
	end

	ScreenGui4.Enabled = false

	fn69("Show Banner", "Display the top status banner", v6.OrbitBannerVisible ~= false, function(showBanner)
		v6.OrbitBannerVisible = showBanner
		fn17()
		ScreenGui4.Enabled = false
	end)

	for _, v24 in ipairs(tbl14) do
		v24.Visible = false
	end

	fn69("Floating Buttons", "Show FLASH, BLOCK and RESET", v6.OrbitFloats ~= false, function(orbitFloats)
		v6.OrbitFloats = orbitFloats
		fn17()

		for _, v24 in ipairs(tbl14) do
			v24.Visible = false
		end
	end)

	layoutOrder += 1
	local restorePositions = fn59(v17, "Restore positions", UDim2.new(1, 0, 0, 34))
	restorePositions.LayoutOrder = layoutOrder
	fn57(restorePositions.Activated, n175RecoverGUIs)
	layoutOrder += 1
	local rejoinServer = fn59(v17, "Rejoin server", UDim2.new(1, 0, 0, 36))
	rejoinServer.LayoutOrder = layoutOrder

	_G._175_Rejoin = function()
		game:GetService("TeleportService"):Teleport(game.PlaceId, localPlayer)
	end

	fn57(rejoinServer.Activated, function()
		pcall(_G._175_Rejoin)
	end)

	local tbl16 = { "FLASH & MOVEMENT", "PROTECTION", "BRAINROTS", "ESP & VISUALS", "UTILITIES", "INTERFACE" }

	local tbl17 = {
		["Auto Block"] = { 1, 1 },
		["Block Speed"] = { 1, 2 },
		["Auto Giant"] = { 1, 3 },
		["Speed Carpet"] = { 1, 4 },
		["Travel Mode"] = { 1, 4 },
		["Flying Tool"] = { 1, 5 },
		["Carpet Speed"] = { 1, 6 },
		["Grapple Speed"] = { 1, 7 },
		["Auto Return Base"] = { 1, 8 },
		["Anti Ragdoll"] = { 2, 1 },
		["Bypass Ragdoll"] = { 2, 2 },
		["Reset On Balloon"] = { 2, 3 },
		["Anti Gummy"] = { 2, 4 },
		["Anti Steal"] = { 2, 5 },
		["Delay (sec)"] = { 2, 6 },
		["Laser Protector"] = { 2, 7 },
		["AP Protector commands"] = { 2, 8 },
		["Auto Destroy Turrets"] = { 2, 9 },
		["Auto Steal"] = { 3, 1 },
		["Auto Select Brainrot"] = { 3, 2 },
		["Quick Pickup"] = { 3, 3 },
		["DROP BRAINROT"] = { 3, 4 },
		["ESP Best"] = { 4, 1 },
		["Brainrot Highlight"] = { 4, 2 },
		["ESP Base"] = { 4, 3 },
		["AP ESP"] = { 4, 4 },
		["Backpack ESP"] = { 4, 5 },
		IP = { 4, 6 },
		Aimbot = { 5, 1 },
		["Quick AP"] = { 5, 2 },
		["FPS Boost"] = { 5, 3 },
		["Rejoin server"] = { 5, 4 },
		["Show Banner"] = { 6, 1 },
		["Floating Buttons"] = { 6, 2 },
		Animations = { 6, 3 },
		Sparkles = { 6, 4 },
		["Restore positions"] = { 6, 5 },
	}

	for _, child in ipairs(v17:GetChildren()) do
		if child:GetAttribute("OrbitSection") then
			child:Destroy()
		elseif child:IsA("GuiObject") then
			local attribute = child:GetAttribute("OrbitSetting")
			attribute = attribute and tbl17[attribute]

			if not attribute and child:IsA("TextButton") then
				attribute = tbl17[child.Text]
			end

			if not attribute then
				for _, descendant in ipairs(child:GetDescendants()) do
					if descendant:IsA("TextLabel") or descendant:IsA("TextButton") then
						if tbl17[descendant.Text] then
							attribute = tbl17[descendant.Text]
							break
						end
					end
				end
			end

			attribute = attribute or { 5, 90 }
			child.LayoutOrder = attribute[1] * 100 + attribute[2]

			if child:IsA("Frame") then
				child.BackgroundTransparency = child:GetAttribute("OrbitSetting") and 0.15 or 0.28
				child.BackgroundColor3 = tbl11.card

				if not child:FindFirstChildOfClass("UICorner") then
					fn55(child, 12)
				end

				local uiStroke6 = child:FindFirstChildOfClass("UIStroke")

				if uiStroke6 then
					uiStroke6.Transparency = 1
				end
			end
		end
	end

	for i, v24 in ipairs(tbl16) do
		fn68(v24).LayoutOrder = i * 100
	end

	fn60()
	local n10 = 0
	local n11 = 0

	fn57(RunService.RenderStepped, function(arg)
		n10 += 1
		n11 += arg

		if n11 >= 0.5 then
			local n12 = math.floor(n10 / n11 + 0.5)
			local str2 = "—"

			pcall(function()
				str2 = tostring(math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue() + 0.5)) .. "ms"
			end)

			v23.Text = string.format("FPS: %d   PING: %s", n12, str2)
			n10 = 0
			n11 = 0
		end
	end)

	task.spawn(function()
		while ScreenGui.Parent and not flag do
			if flag9 and not flag10 and not connection and not v11.Pending then
				flag9 = false
			end

			if prompt and not prompt.Parent then
				prompt = nil
				slot = nil
			end

			local ok, result = pcall(fn53)

			if not ok then
				warn("[Intent] Brainrots refresh: " .. tostring(result))
			end

			fn66()

			if v11.Pending or connection then
				chooseABrainrot.Text = v11.Status
			end

			task.wait(1)
		end
	end)

	if _G.APESPEnabled then
		fn25()
	end

	if flag3 then
		fn36()
	end

	if flag2 then
		startAntiRagdoll()
	end

	if _G.ESPBaseEnabled then
		fn48()
	end

	if _G.DropBrainrotEnabled then
		task.spawn(function()
			fn13()
			flag7 = true
		end)
	end

	_G.Formega_Script_Purge = function()
		flag = true
		v11.Cancel("Stopped.")
		pcall(fn28)
		pcall(fn26)
		pcall(fn49)
		pcall(fn11)

		if connection then
			pcall(function()
				connection:Disconnect()
			end)

			connection = nil
		end

		for _, v24 in ipairs({ "_175_StopReturnBase", "_175_ClearBestNotify" }) do
			if type(_G[v24]) == "function" then
				pcall(_G[v24])
			end
		end

		for _, v24 in ipairs({ "_175_SetBackpackESP", "_175_SetBrainrotHL", "_175_SetQuickAP", "_175_AT" }) do
			if type(_G[v24]) == "function" then
				pcall(_G[v24], false)
			end
		end

		if _G._175_QuickPickup then
			pcall(_G._175_QuickPickup.set, false)
		end

		if _G.AceFPSBoost then
			pcall(_G.AceFPSBoost.DisableAll)
		end

		if connection3 then
			connection3:Disconnect()
		end

		if connection4 then
			connection4:Disconnect()
		end

		if connection5 then
			connection5:Disconnect()
		end

		for _, v24 in ipairs(tbl) do
			pcall(function()
				v24:Disconnect()
			end)
		end

		table.clear(tbl)

		if v3 then
			v3:Destroy()
			v3 = nil
		end

		if ScreenGui then pcall(function() ScreenGui:Destroy() end) end
		if ScreenGui4 then pcall(function() ScreenGui4:Destroy() end) end
		if ScreenGui3 then pcall(function() ScreenGui3:Destroy() end) end
		if ScreenGui2 then pcall(function() ScreenGui2:Destroy() end) end
		_G.Formega_Script_Purge = nil
	end
end)

if not ok then
	warn("[Orbit] Error GUI:", result)
else
	print("[Orbit] GUI construida OK")
end

task.spawn(function()
	local v13 = nil
	local flag14 = false
	local connection9 = nil

	local function fn54()
		local plots = Workspace:FindFirstChild("Plots")
		if not plots then
			return nil, nil, nil
		end
		local humanoidRootPart2 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
		humanoidRootPart2 = humanoidRootPart2 and humanoidRootPart2.Position
		if not humanoidRootPart2 then
			return nil, nil, nil
		end
		local n8 = -1
		local n9 = -1
		local n10 = 99999
		local v14 = nil
		local v15 = nil
		local v16 = nil

		for _, child in ipairs(plots:GetChildren()) do
			if not fn44(child) then
				local animalPodiums = child:FindFirstChild("AnimalPodiums")

				if animalPodiums then
					for _, child2 in ipairs(animalPodiums:GetChildren()) do
						local base = child2:FindFirstChild("Base") or child2
						local spawn = base and base:FindFirstChild("Spawn")
						spawn = spawn and spawn:FindFirstChild("PromptAttachment")

						if spawn then
							for _, child3 in ipairs(spawn:GetChildren()) do
								if child3:IsA("ProximityPrompt") and fn50(child3) then
									local objectText = child3.ObjectText or "Pet"
									local v17, v18 = fn4(child3, child2)
									local v19 = fn3(objectText)
									local worldPosition = spawn:IsA("Attachment") and spawn.WorldPosition or spawn:IsA("BasePart") and spawn.Position

									if worldPosition then
										local magnitude = (worldPosition - humanoidRootPart2).Magnitude

										if v18 > n8 then
											n8 = v18
											n9 = v19
											n10 = magnitude
											v14 = child3
											v15 = objectText
											v16 = v17
										elseif v18 == n8 then
											if n9 < v19 then
												n8 = v18
												n9 = v19
												n10 = magnitude
												v14 = child3
												v15 = objectText
												v16 = v17
											elseif v19 == n9 and magnitude < n10 then
												n8 = v18
												n9 = v19
												n10 = magnitude
												v14 = child3
												v15 = objectText
												v16 = v17
											end
										end
									end
								end
							end
						end
					end
				end
			end
		end

		return v14, v15, v16
	end

	local billboardGui

	clearBestESP = function()
		if billboardGui then
			pcall(function()
				billboardGui:Destroy()
			end)

			billboardGui = nil
		end
	end

	local mp3 = nil

	pcall(function()
		local response = game:HttpGet("https://files.catbox.moe/5o5zso.mp3")
		writefile("best_notify_sound.mp3", response)
		mp3 = getcustomasset("best_notify_sound.mp3")
	end)

	mp3 = mp3 or "https://files.catbox.moe/5o5zso.mp3"

	local function fn55()
		pcall(function()
			local sound = Instance.new("Sound")
			sound.SoundId = mp3
			sound.Volume = 2
			sound.Parent = Workspace
			sound:Play()

			sound.Ended:Connect(function()
				sound:Destroy()
			end)

			task.delay(5, function()
				if sound then
					sound:Destroy()
				end
			end)
		end)
	end

	local function fn56(text, arg)
		do return end -- the "Best Brainrot" card was removed
		if flag14 then
			return
		end
		flag14 = true

		for _, child in ipairs(playerGui:GetChildren()) do
			if child.Name == "BestBrainrotNotify" then
				pcall(function()
					child:Destroy()
				end)
			end
		end

		fn55()
		local screenGui = Instance.new("ScreenGui")
		screenGui.Name = "BestBrainrotNotify"
		screenGui.ResetOnSpawn = false
		screenGui.DisplayOrder = 9999
		screenGui.IgnoreGuiInset = true
		parentIntentGui(screenGui)
		local frame = Instance.new("Frame")
		frame.Size = UDim2.new(0, 250, 0, 72)
		frame.Position = UDim2.new(0.5, -125, 0, -70)
		frame.BackgroundColor3 = Color3.fromRGB(27, 3, 8)
		frame.BorderSizePixel = 0
		frame.ClipsDescendants = true
		frame.Parent = screenGui
		Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)
		local uiStroke = Instance.new("UIStroke")
		uiStroke.Color = Color3.fromRGB(235, 35, 55)
		uiStroke.Thickness = 1.5
		uiStroke.Transparency = 0.15
		uiStroke.Parent = frame
		local uiGradient = Instance.new("UIGradient")
		local colorSequence = ColorSequence.new
		local tbl11 = {}
		local v14 = ColorSequenceKeypoint.new(0, Color3.fromRGB(27, 3, 8))
		local v15 = ColorSequenceKeypoint.new(0.5, Color3.fromRGB(27, 3, 8))
		local new = ColorSequenceKeypoint.new
		local color = Color3.fromRGB
		tbl11[1] = v14
		tbl11[2] = v15

		do
			local values = table.pack(new(1, color(24, 32, 44)))
			table.move(values, 1, values.n, 3, tbl11)
		end

		uiGradient.Color = colorSequence(tbl11)
		uiGradient.Rotation = 90
		uiGradient.Parent = frame
		local frame2 = Instance.new("Frame")
		frame2.Size = UDim2.new(0, 3, 1, 0)
		frame2.BackgroundColor3 = Color3.fromRGB(235, 35, 55)
		frame2.BorderSizePixel = 0
		frame2.ZIndex = 2
		frame2.Parent = frame
		local frame3 = Instance.new("Frame")
		frame3.Size = UDim2.new(0, 58, 0, 58)
		frame3.Position = UDim2.new(0, 7, 0.5, -29)
		frame3.BackgroundColor3 = Color3.fromRGB(27, 3, 8)
		frame3.BorderSizePixel = 0
		frame3.ZIndex = 3
		frame3.ClipsDescendants = true
		frame3.Parent = frame
		Instance.new("UICorner", frame3).CornerRadius = UDim.new(0, 10)
		local uiStroke2 = Instance.new("UIStroke")
		uiStroke2.Color = Color3.fromRGB(235, 35, 55)
		uiStroke2.Thickness = 1
		uiStroke2.Transparency = 0.35
		uiStroke2.Parent = frame3
		local viewportFrame = Instance.new("ViewportFrame")
		viewportFrame.Name = "PetViewport"
		viewportFrame.Size = UDim2.new(1, -2, 1, -2)
		viewportFrame.Position = UDim2.new(0, 1, 0, 1)
		viewportFrame.BackgroundTransparency = 1
		viewportFrame.BackgroundColor3 = Color3.fromRGB(35, 18, 54)
		viewportFrame.BorderSizePixel = 0
		viewportFrame.ZIndex = 4
		viewportFrame.Parent = frame3
		local camera = Instance.new("Camera")
		camera.Parent = viewportFrame
		viewportFrame.CurrentCamera = camera

		task.spawn(function()
			local plots = Workspace:FindFirstChild("Plots")
			if not plots or not text then
				return
			end
			local tbl12 = {}

			for _, player in pairs(Players:GetPlayers()) do
				tbl12[player.Name] = true
			end

			local v16 = nil

			local wantedName = tostring(text):lower():gsub("[%s%p_]+", "")
			for _, descendant in ipairs(plots:GetDescendants()) do
				if descendant:IsA("Model") and not tbl12[descendant.Name]
				and descendant:FindFirstChildWhichIsA("BasePart", true) then
					local candidateName = tostring(descendant.Name):lower():gsub("[%s%p_]+", "")
					if candidateName == wantedName then
						v16 = descendant
						break
					end
				end
			end

			if not v16 or not viewportFrame.Parent then
				return
			end
			local clone = v16:Clone()
			if not clone then
				return
			end

			for _, descendant in ipairs(clone:GetDescendants()) do
				if descendant:IsA("Script") or descendant:IsA("LocalScript") or descendant:IsA("Highlight") then
					descendant:Destroy()
				end
			end

			local worldModel = Instance.new("WorldModel")
			worldModel.Parent = viewportFrame
			clone.Parent = worldModel
			local boundsOK, boundingBox, v17 = pcall(function()
				local boxCFrame, boxSize = clone:GetBoundingBox()
				return boxCFrame, boxSize
			end)
			if not boundsOK or not v17 then
				clone:Destroy()
				return
			end
			local maxDimension = math.max(v17.X, v17.Y, v17.Z, 1)
			local n8 = math.max(maxDimension * 1.9, 3)
			local n9 = math.max(v17.Y * 0.12, 0.1)
			local basePivot = clone:GetPivot()

			pcall(function()
				for _, descendant in ipairs(clone:GetDescendants()) do
					if descendant:IsA("BasePart") then
						descendant.Anchored = true
					end
				end
				-- Move the model's bounding-box center to the viewport origin.
				clone:PivotTo(CFrame.new(-boundingBox.Position) * basePivot)
				basePivot = clone:GetPivot()
			end)

			local n10 = 0
			local connection10 = nil

			connection10 = RunService.Heartbeat:Connect(function(deltaTime)
				if not viewportFrame.Parent or not screenGui.Parent then
					if connection10 then
						connection10:Disconnect()
					end

					return
				end

				n10 = (n10 + deltaTime * 90) % 360
				local v18 = math.rad(n10)

				if clone and clone.Parent then
					pcall(function()
						clone:PivotTo(CFrame.Angles(0, v18, 0) * basePivot)
					end)
				end

				local vector = Vector3.new
				local n11 = n9 * 0.3
				camera.CFrame = CFrame.new(Vector3.new(0, n9, n8), vector(0, n11, 0))
			end)

			table.insert(tbl, connection10)
		end)

		local textLabel = Instance.new("TextLabel")
		textLabel.Size = UDim2.new(1, -78, 0, 12)
		textLabel.Position = UDim2.new(0, 72, 0, 10)
		textLabel.BackgroundTransparency = 1
		textLabel.Text = "BEST BRAINROT"
		textLabel.TextColor3 = Color3.fromRGB(235, 35, 55)
		textLabel.Font = Enum.Font.GothamBold
		textLabel.TextSize = 9
		textLabel.TextXAlignment = Enum.TextXAlignment.Left
		textLabel.ZIndex = 4
		textLabel.Parent = frame
		local textLabel2 = Instance.new("TextLabel")
		textLabel2.Size = UDim2.new(1, -78, 0, 20)
		textLabel2.Position = UDim2.new(0, 72, 0, 24)
		textLabel2.BackgroundTransparency = 1
		text = text or "Pet"
		textLabel2.Text = text
		textLabel2.TextColor3 = Color3.fromRGB(255, 235, 235)
		textLabel2.Font = Enum.Font.GothamBold
		textLabel2.TextSize = 13
		textLabel2.TextXAlignment = Enum.TextXAlignment.Left
		textLabel2.TextWrapped = true
		textLabel2.TextTruncate = Enum.TextTruncate.None
		textLabel2.ZIndex = 4
		textLabel2.Parent = frame
		local textLabel3 = Instance.new("TextLabel")
		textLabel3.Size = UDim2.new(1, -78, 0, 14)
		textLabel3.Position = UDim2.new(0, 72, 0, 48)
		textLabel3.BackgroundTransparency = 1
		textLabel3.Text = "Valor: " .. tostring(arg or "?")
		textLabel3.TextColor3 = Color3.fromRGB(235, 35, 55)
		textLabel3.Font = Enum.Font.Gotham
		textLabel3.TextSize = 11
		textLabel3.TextXAlignment = Enum.TextXAlignment.Left
		textLabel3.ZIndex = 4
		textLabel3.Parent = frame
		pcall(function()
			local tween = TweenService:Create(frame, TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0.5, -125, 0, 14) })
			tween:Play()
			pcall(function() tween.Completed:Wait() end)
			task.wait(2.2)
			local tween2 = TweenService:Create(frame, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Position = UDim2.new(0.5, -125, 0, -70) })
			tween2:Play()
			pcall(function() tween2.Completed:Wait() end)

			if screenGui then
				pcall(function() screenGui:Destroy() end)
			end
		end)

		flag14 = false
	end

	local function n175UpdateBestESP()
		if not _G.ESPBestEnabled then
			clearBestESP()
			return
		end
		local v14, v15, v16 = fn54()
		if not v14 or not v14.Parent then
			clearBestESP()
			return
		end
		local parent = v14.Parent
		local humanoidRootPart2 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
		local position = humanoidRootPart2 and humanoidRootPart2.Position
		local v17 = position and parent
		local n8 = 0

		if v17 then
			local worldPosition = parent:IsA("Attachment") and parent.WorldPosition or parent:IsA("BasePart") and parent.Position

			if worldPosition then
				n8 = math.floor((worldPosition - position).Magnitude)
			end
		end

		if v15 == _G.__bestPendingName then
			_G.__bestPendingTicks = (_G.__bestPendingTicks or 0) + 1
		else
			_G.__bestPendingName = v15
			_G.__bestPendingTicks = 1
		end

		if (_G.__bestPendingTicks or 0) >= 60 and v15 ~= v13 and not flag14 then
			local now = tick()

			if now - (_G.__bestLastNotifyTime or 0) >= 12 then
				v13 = v15
				_G.__bestLastNotifyTime = now

				task.spawn(function()
					fn56(v15, v16)
				end)
			end
		end

		if not billboardGui or billboardGui.Adornee ~= parent then
			clearBestESP()
			billboardGui = Instance.new("BillboardGui")
			billboardGui.Name = "BestPetESP"
			billboardGui.Size = UDim2.new(0, 160, 0, 55)
			billboardGui.StudsOffset = Vector3.new(0, 4, 0)
			billboardGui.AlwaysOnTop = true
			billboardGui.MaxDistance = 500
			billboardGui.Adornee = parent
			billboardGui.Parent = Workspace
			local textLabel = Instance.new("TextLabel")
			textLabel.Size = UDim2.new(1, 0, 1, 0)
			textLabel.BackgroundTransparency = 1
			textLabel.Text = (v15 or "Pet") .. "\n" .. (v16 or "?") .. "\n[" .. n8 .. "m]"
			textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
			textLabel.TextStrokeTransparency = 0.15
			textLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
			textLabel.Font = Enum.Font.GothamBold
			textLabel.TextSize = 13
			textLabel.Parent = billboardGui
		else
			local textLabel = billboardGui:FindFirstChildWhichIsA("TextLabel")

			if textLabel then
				textLabel.Text = (v15 or "Pet") .. "\n" .. (v16 or "?") .. "\n[" .. n8 .. "m]"
				textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
			end
		end
	end

	if connection9 then
		pcall(function()
			connection9:Disconnect()
		end)
	end

	connection9 = RunService.Heartbeat:Connect(n175UpdateBestESP)
	_G._175_UpdateBestESP = n175UpdateBestESP

	_G._175_ClearBestNotify = function()
		v13 = nil
	end

	if _G.ESPBestEnabled then
		task.spawn(function()
			n175UpdateBestESP()
		end)
	end
end)

task.spawn(function()
	local ok2, result2 = pcall(function()
		local tbl11 = {}

		local function fn54()
			for k, v13 in pairs(tbl11) do
				pcall(function()
					v13:Destroy()
				end)

				tbl11[k] = nil
			end
		end

		local function createBillboardGui2(parent, adornee, arg)
			local billboardGui = Instance.new("BillboardGui")
			billboardGui.Name = "_BackpackESP"
			billboardGui.Size = UDim2.new(0, 40, 0, 40 * #arg + 3 * math.max(0, #arg - 1))
			billboardGui.StudsOffset = Vector3.new(3.2, 0, 0)
			billboardGui.AlwaysOnTop = true
			billboardGui.Adornee = adornee
			billboardGui.MaxDistance = 200
			billboardGui.Parent = parent
			local uiListLayout = Instance.new("UIListLayout")
			uiListLayout.FillDirection = Enum.FillDirection.Vertical
			uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
			uiListLayout.Padding = UDim.new(0, 3)
			uiListLayout.Parent = billboardGui

			for _, v13 in ipairs(arg) do
				local imageLabel = Instance.new("ImageLabel")
				imageLabel.Size = UDim2.new(0, 40, 0, 40)
				imageLabel.BackgroundTransparency = 1
				imageLabel.Image = v13.texture and v13.texture ~= "" and v13.texture or ""
				imageLabel.ScaleType = Enum.ScaleType.Fit
				imageLabel.Parent = billboardGui
			end

			return billboardGui
		end

		local function fn55()
			if not _G.BackpackESP then
				fn54()
				return
			end
			local tbl12 = {}

			for _, player in ipairs(Players:GetPlayers()) do
				if player ~= localPlayer then
					local character2 = player.Character
					local humanoidRootPart2 = character2 and character2:FindFirstChild("HumanoidRootPart")

					if humanoidRootPart2 then
						tbl12[player.UserId] = true
						local tbl13 = {}

						local function fn56(arg)
							if not arg then
								return
							end

							for _, child in ipairs(arg:GetChildren()) do
								if child:IsA("Tool") then
									local name = child.Name

									if name == "Giant Potion" and _G.ShowGiantPotion then
										table.insert(tbl13, { texture = child.TextureId or "" })
									elseif (name == "Flash Teleport" or string.find(string.lower(name), "flash")) and _G.ShowFlashTeleport then
										table.insert(tbl13, { texture = child.TextureId or "" })
									elseif (name == "Flying Carpet" or string.find(string.lower(name), "carpet")) and _G.ShowFlyingCarpet then
										table.insert(tbl13, { texture = child.TextureId or "" })
									end
								end
							end
						end

						fn56(player:FindFirstChild("Backpack"))
						fn56(character2)

						if #tbl13 == 0 then
							if tbl11[player.UserId] then
								pcall(function()
									tbl11[player.UserId]:Destroy()
								end)

								tbl11[player.UserId] = nil
							end
						else
							local v13 = tbl11[player.UserId]

							if not v13 or v13.Parent == nil or v13.Adornee ~= humanoidRootPart2 then
								if v13 then
									pcall(function()
										v13:Destroy()
									end)
								end

								tbl11[player.UserId] = createBillboardGui2(character2, humanoidRootPart2, tbl13)
							end
						end
					end
				end
			end

			for k, v13 in pairs(tbl11) do
				if not tbl12[k] then
					pcall(function()
						v13:Destroy()
					end)

					tbl11[k] = nil
				end
			end
		end

		_G._175_SetBackpackESP = function(backpackESP)
			_G.BackpackESP = backpackESP

			if not backpackESP then
				fn54()
			end
		end

		task.spawn(function()
			while not flag do
				pcall(fn55)
				task.wait(1.2)
			end
		end)

		local tbl12 = {}

		local function fn56()
			for k, v13 in pairs(tbl12) do
				pcall(function()
					v13:Destroy()
				end)

				tbl12[k] = nil
			end
		end

		local function fn57()
			if not _G.BrainrotHighlight then
				fn56()
				return
			end
			local v13 = prompt
			if not v13 or not v13.Parent then
				fn56()
				return
			end
			local parent = v13.Parent
			local parent2 = parent and parent.Parent
			local parent3 = parent2 and parent2.Parent

			if parent3 and parent3.Name == "Base" then
				parent3 = parent3.Parent
			end

			local parent4 = parent3 and parent3.Parent and parent3.Parent
			local num = slot

			if not slot then
				if parent3 then
					num = tonumber(string.match(parent3.Name or "", "%d+"))
				else
					num = parent3
				end
			end

			local str = "selected_" .. tostring(num or 0) .. "_" .. tostring(v13:GetFullName())
			local tbl13 = { [str] = true }
			local v14 = nil

			pcall(function()
				local worldPosition = parent:IsA("Attachment") and parent.WorldPosition or parent2 and parent2:IsA("BasePart") and parent2.Position
				if not worldPosition then
					return
				end
				local tbl14 = {}

				for _, player in pairs(Players:GetPlayers()) do
					tbl14[player.Name] = true
				end

				local v15 = parent4 or Workspace
				local n8 = 8

				for _, descendant in ipairs(v15:GetDescendants()) do
					if descendant:IsA("Model") and not tbl14[descendant.Name] then
						local primaryPart = descendant.PrimaryPart or descendant:FindFirstChild("RootPart") or descendant:FindFirstChildWhichIsA("BasePart")

						if primaryPart then
							local magnitude = (primaryPart.Position - worldPosition).Magnitude

							if magnitude < n8 then
								v14 = descendant
								n8 = magnitude
							end
						end
					end
				end
			end)

			if v14 then
				local highlight = tbl12[str]

				if not (highlight and highlight.Parent and highlight.Adornee == v14) then
					if highlight then
						pcall(function()
							highlight:Destroy()
						end)
					end

					highlight = Instance.new("Highlight")
					highlight.Name = "_BrainrotHL"
					highlight.Adornee = v14
					highlight.FillColor = Color3.fromRGB(235, 235, 240)
					highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
					highlight.FillTransparency = 0.45
					highlight.OutlineTransparency = 0
					highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					highlight.Parent = v14
					tbl12[str] = highlight
				end
			end

			for k, v15 in pairs(tbl12) do
				if not tbl13[k] then
					pcall(function()
						v15:Destroy()
					end)

					tbl12[k] = nil
				end
			end
		end

		_G._175_SetBrainrotHL = function(brainrotHighlight)
			_G.BrainrotHighlight = brainrotHighlight

			if not brainrotHighlight then
				fn56()
			end
		end

		task.spawn(function()
			while not flag do
				pcall(fn57)
				task.wait(0.6)
			end
		end)

		local v13 = nil
		local textBox = nil
		local flag14 = false

		task.spawn(function()
			pcall(function()
				textBox = localPlayer.PlayerGui:WaitForChild("AdminPanel", 20):WaitForChild("AdminPanel", 10):WaitForChild("CommandBox", 10):WaitForChild("TextBox", 10)
			end)
		end)

		local function fn58(arg, arg2)
			if not arg2 then
				return
			end

			if not textBox or not textBox.Parent then
				pcall(function()
					local ap = playerGui:FindFirstChild("AdminPanel") or (gethui and gethui():FindFirstChild("AdminPanel")) or (CoreGui and CoreGui:FindFirstChild("AdminPanel"))
					local inner = ap and ap:FindFirstChild("AdminPanel")
					local cb = inner and inner:FindFirstChild("CommandBox")
					textBox = cb and cb:FindFirstChild("TextBox")
				end)
			end

			if not textBox then
				return
			end
			local visible = textBox.Visible
			textBox.Visible = false
			textBox.Text = ";" .. arg .. " " .. arg2
			task.wait(0.04)

			pcall(function()
				if firesignal then
					firesignal(textBox.FocusLost, true)
				elseif getconnections then
					for _, v14 in pairs(getconnections(textBox.FocusLost)) do
						if v14.Fire then
							v14:Fire(true)
						elseif v14.Function then
							v14.Function(true)
						end
					end
				else
					textBox:CaptureFocus()
					task.wait(0.02)
					textBox:ReleaseFocus(true)
				end
			end)

			task.wait(0.04)
			textBox.Text = ""
			textBox.Visible = visible
		end

		local function fn59()
			if v13 then
				pcall(function()
					v13:Destroy()
				end)
			end

			v13 = nil
			flag14 = false
		end

		local function fn60()
			fn59()
			local screenGui = Instance.new("ScreenGui")
			screenGui.Name = "OrvynQuickAdminPanel"
			screenGui.ResetOnSpawn = false
			screenGui.DisplayOrder = 2147483639
			screenGui.IgnoreGuiInset = true

			pcall(function()
				if gethui then
					screenGui.Parent = gethui()
				else
					screenGui.Parent = CoreGui
				end
			end)

			if not screenGui.Parent then
				parentIntentGui(screenGui)
			end

			v13 = screenGui
			local color = Color3.fromRGB(14, 20, 25)
			local color2 = Color3.fromRGB(16, 24, 30)
			local color3 = Color3.fromRGB(24, 28, 32)
			local color4 = Color3.fromRGB(35, 35, 38)
			local color5 = Color3.fromRGB(235, 235, 238)
			local color6 = Color3.fromRGB(255, 255, 255)
			local color7 = Color3.fromRGB(255, 255, 255)
			local n8 = 32
			local n9 = 36
			local n10 = 32
			local frame = Instance.new("Frame")
			frame.Size = UDim2.new(0, 320, 0, 80)
			frame.Position = _G.QapPos or UDim2.new(0.5, -160, 0.3, 0)
			frame.BackgroundColor3 = color
			frame.BackgroundTransparency = 0.604
			frame.BorderSizePixel = 0
			frame.Active = true
			frame.ClipsDescendants = true
			frame.Parent = screenGui
			Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)
			local uiStroke = Instance.new("UIStroke")
			uiStroke.Thickness = 1.4
			uiStroke.Color = Color3.fromRGB(255, 255, 255)
			uiStroke.Transparency = 0.3
			uiStroke.Parent = frame
			local uiGradient = Instance.new("UIGradient")
			local new = ColorSequenceKeypoint.new
			uiGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), new(1, Color3.fromRGB(184, 194, 200)) })
			uiGradient.Parent = uiStroke
			local frame2 = Instance.new("Frame")
			frame2.Size = UDim2.new(1, 0, 0, 32)
			frame2.BackgroundColor3 = color2
			frame2.BackgroundTransparency = 0.685
			frame2.BorderSizePixel = 0
			frame2.Parent = frame
			Instance.new("UICorner", frame2).CornerRadius = UDim.new(0, 12)
			local uiGradient2 = Instance.new("UIGradient")
			local new2 = ColorSequenceKeypoint.new
			local color8 = Color3.fromRGB
			uiGradient2.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), new2(1, Color3.fromRGB(214, 217, 226)) })
			uiGradient2.Parent = frame2
			local textLabel = Instance.new("TextLabel")
			textLabel.Size = UDim2.new(0, 140, 1, 0)
			textLabel.Position = UDim2.new(0, 10, 0, 0)
			textLabel.BackgroundTransparency = 1
			textLabel.Text = "Quick Admin"
			textLabel.TextColor3 = color7
			textLabel.Font = Enum.Font.GothamBold
			textLabel.TextSize = 13
			textLabel.TextXAlignment = Enum.TextXAlignment.Left
			textLabel.Parent = frame2
			local playerCountLabel = Instance.new("TextLabel")
			playerCountLabel.Name = "PlayerCount"
			playerCountLabel.AnchorPoint = Vector2.new(1, 0)
			playerCountLabel.Position = UDim2.new(1, -76, 0, 0)
			playerCountLabel.Size = UDim2.new(0, 86, 1, 0)
			playerCountLabel.BackgroundTransparency = 1
			playerCountLabel.Text = "0 players"
			playerCountLabel.TextColor3 = Color3.fromRGB(150, 165, 170)
			playerCountLabel.Font = Enum.Font.GothamMedium
			playerCountLabel.TextSize = 10
			playerCountLabel.TextXAlignment = Enum.TextXAlignment.Right
			playerCountLabel.TextTruncate = Enum.TextTruncate.AtEnd
			playerCountLabel.Parent = frame2
			local textButton = Instance.new("TextButton")
			textButton.Size = UDim2.new(0, 20, 0, 20)
			textButton.Position = UDim2.new(1, -50, 0.5, -10)
			textButton.BackgroundColor3 = Color3.fromRGB(35, 42, 48)
			textButton.BackgroundTransparency = 1
			textButton.Text = "-"
			textButton.TextColor3 = Color3.new(1, 1, 1)
			textButton.Font = Enum.Font.GothamBold
			textButton.TextSize = 13
			textButton.BorderSizePixel = 0
			textButton.Parent = frame2
			Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 5)
			local textButton2 = Instance.new("TextButton")
			textButton2.Size = UDim2.new(0, 20, 0, 20)
			textButton2.Position = UDim2.new(1, -26, 0.5, -10)
			textButton2.BackgroundColor3 = Color3.fromRGB(35, 42, 48)
			textButton2.BackgroundTransparency = 1
			textButton2.Text = "X"
			textButton2.TextColor3 = Color3.new(1, 1, 1)
			textButton2.Font = Enum.Font.GothamBold
			textButton2.TextSize = 11
			textButton2.BorderSizePixel = 0
			textButton2.Parent = frame2
			Instance.new("UICorner", textButton2).CornerRadius = UDim.new(0, 5)

			textButton2.MouseButton1Click:Connect(function()
				_G.QuickAP = false
				fn59()
				pcall(fn10)
			end)

			local frame3 = Instance.new("ScrollingFrame")
			frame3.Size = UDim2.new(1, -12, 1, -(n8 + 8))
			frame3.Position = UDim2.new(0, 6, 0, n8 + 6)
			frame3.BackgroundTransparency = 1
			frame3.BorderSizePixel = 0
			frame3.Active = true
			frame3.AutomaticCanvasSize = Enum.AutomaticSize.Y
			frame3.CanvasSize = UDim2.new(0, 0, 0, 0)
			frame3.ScrollBarThickness = 5
			frame3.ScrollBarImageColor3 = Color3.fromRGB(150, 160, 168)
			frame3.ScrollingDirection = Enum.ScrollingDirection.Y
			frame3.Parent = frame
			local uiListLayout = Instance.new("UIListLayout")
			uiListLayout.Padding = UDim.new(0, 3)
			uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
			uiListLayout.Parent = frame3

			local tbl13 = {
				{ name = "tiny", emoji = "🧍" },
				{ name = "jail", emoji = "🔒" },
				{ name = "rocket", emoji = "🚀" },
				{ name = "ragdoll", emoji = "😵" },
				{ name = "balloon", emoji = "🎈" },
			}

			local function fn61(arg)
				if flag14 then
					frame.Size = UDim2.new(0, 320, 0, n10)
					frame3.Visible = false
					return
				end

				frame3.Visible = true

				if arg <= 0 then
					frame.Size = UDim2.new(0, 320, 0, 80)
					frame3.Visible = true
				else
					frame.Size = UDim2.new(0, 320, 0, n8 + 8 + arg * (n9 + 4))
					frame3.Visible = true
				end
			end

			local fn62 = nil

			textButton.MouseButton1Click:Connect(function()
				flag14 = not flag14

				if flag14 then
					textButton.Text = "+"
					frame3.Visible = false
					frame.Size = UDim2.new(0, 320, 0, n10)
				else
					textButton.Text = "-"

					if fn62 then
						fn62()
					end
				end
			end)

			local flag15 = false
			local position = nil
			local position2 = nil

			frame2.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					flag15 = true
					position = input.Position
					position2 = frame.Position
				end
			end)

			UserInputService.InputChanged:Connect(function(input)
				local flag16 = flag15

				if flag15 then
					flag16 = input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch
				end

				if flag16 then
					local n11 = input.Position - position
					frame.Position = UDim2.new(position2.X.Scale, position2.X.Offset + n11.X, position2.Y.Scale, position2.Y.Offset + n11.Y)
					_G.QapPos = frame.Position
				end
			end)

			UserInputService.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					if flag15 then
						flag15 = false
						_G.QapPos = frame.Position
						pcall(fn10)
					end
				end
			end)

			fn62 = function()
				for _, child in ipairs(frame3:GetChildren()) do
					if child:IsA("Frame") then
						child:Destroy()
					end
				end

				local layoutOrder = 0

				for _, player in ipairs(Players:GetPlayers()) do
					if player ~= localPlayer then
						layoutOrder += 1
						local frame4 = Instance.new("Frame")
						frame4.Size = UDim2.new(1, -4, 0, 36)
						frame4.BackgroundColor3 = color3
						frame4.BorderSizePixel = 0
						frame4.LayoutOrder = layoutOrder
						frame4.Parent = frame3
						Instance.new("UICorner", frame4).CornerRadius = UDim.new(0, 6)
						local imageLabel = Instance.new("ImageLabel")
						imageLabel.Size = UDim2.new(0, 22, 0, 22)
						imageLabel.Position = UDim2.new(0, 6, 0.5, -11)
						imageLabel.BackgroundColor3 = color4
						imageLabel.BorderSizePixel = 0
						imageLabel.Parent = frame4
						Instance.new("UICorner", imageLabel).CornerRadius = UDim.new(1, 0)

						task.spawn(function()
							pcall(function()
								imageLabel.Image = Players:GetUserThumbnailAsync(player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
							end)
						end)

						local textLabel2 = Instance.new("TextLabel")
						textLabel2.Size = UDim2.new(0, 92, 1, 0)
						textLabel2.Position = UDim2.new(0, 34, 0, 0)
						textLabel2.BackgroundTransparency = 1
						textLabel2.Text = player.DisplayName
						textLabel2.TextColor3 = color7
						textLabel2.Font = Enum.Font.Gotham
						textLabel2.TextSize = 11
						textLabel2.TextXAlignment = Enum.TextXAlignment.Left
						textLabel2.TextTruncate = Enum.TextTruncate.AtEnd
						textLabel2.Parent = frame4

						for i, v14 in ipairs(tbl13) do
							local textButton3 = Instance.new("TextButton")
							textButton3.Size = UDim2.new(0, 20, 0, 20)
							textButton3.Position = UDim2.new(1, -((#tbl13 - i + 1) * 22) - 4, 0.5, -10)
							textButton3.BackgroundColor3 = color4
							textButton3.Text = v14.emoji
							textButton3.TextColor3 = Color3.new(1, 1, 1)
							textButton3.Font = Enum.Font.GothamBold
							textButton3.TextSize = 11
							textButton3.BorderSizePixel = 0
							textButton3.Parent = frame4
							Instance.new("UICorner", textButton3).CornerRadius = UDim.new(0, 4)

							textButton3.MouseButton1Click:Connect(function()
								task.spawn(function()
									fn58(v14.name, player.Name)
								end)
							end)
						end
					end
				end

				if layoutOrder == 0 then
					local empty = Instance.new("Frame")
					empty.Name = "Empty"
					empty.Size = UDim2.new(1, -4, 0, 36)
					empty.BackgroundColor3 = color3
					empty.BackgroundTransparency = 0.45
					empty.BorderSizePixel = 0
					empty.LayoutOrder = 1
					empty.Parent = frame3
					Instance.new("UICorner", empty).CornerRadius = UDim.new(0, 6)
					local emptyLabel = Instance.new("TextLabel")
					emptyLabel.BackgroundTransparency = 1
					emptyLabel.Size = UDim2.new(1, 0, 1, 0)
					emptyLabel.Text = "No other players"
					emptyLabel.TextColor3 = Color3.fromRGB(150, 165, 170)
					emptyLabel.Font = Enum.Font.GothamBold
					emptyLabel.TextSize = 11
					emptyLabel.Parent = empty
				end

				playerCountLabel.Text = tostring(layoutOrder) .. (layoutOrder == 1 and " player" or " players")
				fn61(layoutOrder)
			end

			fn62()

			Players.PlayerAdded:Connect(function()
				task.wait(0.3)

				if v13 then
					fn62()
				end
			end)

			Players.PlayerRemoving:Connect(function()
				task.wait(0.2)

				if v13 then
					fn62()
				end
			end)
		end

		_G._175_SetQuickAP = function(quickAP)
			_G.QuickAP = quickAP

			if quickAP then
				fn60()
			else
				fn59()
			end
		end

		task.spawn(function()
			local function fn61(arg)
				if not arg or not arg:IsA("Tool") then
					return false
				end
				local str = arg.Name:lower()
				if str:find("gun") or str:find("pistol") or str:find("rifle") then
					return false
				end

				if arg.Name == "Laser Cape" then
					return true
				end

				if str:find("laser") and str:find("cape") then
					return true
				end
				return false
			end

			local function fn62()
				local character2 = localPlayer.Character
				local backpack = localPlayer:FindFirstChild("Backpack")

				for _, v14 in ipairs({ backpack, character2 }) do
					if v14 then
						local laserCape = v14:FindFirstChild("Laser Cape")
						if laserCape and laserCape:IsA("Tool") then
							return laserCape
						end
					end
				end

				for _, v14 in ipairs({ backpack, character2 }) do
					if v14 then
						for _, child in ipairs(v14:GetChildren()) do
							if fn61(child) then
								return child
							end
						end
					end
				end

				return nil
			end

			local v14 = nil

			local function fn63()
				if v14 and v14.Parent then
					return v14
				end

				pcall(function()
					local packages = ReplicatedStorage:FindFirstChild("Packages")
					packages = packages and packages:FindFirstChild("Net")
					packages = packages and packages:FindFirstChild("RE")
					local useItem = packages and packages:FindFirstChild("UseItem")

					if useItem then
						v14 = useItem
					end
				end)

				return v14
			end

			local function fn64(arg)
				if not arg or not arg.Character then
					return
				end
				local humanoidRootPart2 = arg.Character:FindFirstChild("HumanoidRootPart")
				if not humanoidRootPart2 then
					return
				end
				local character2 = localPlayer.Character
				if not character2 then
					return
				end
				local humanoid2 = character2:FindFirstChildOfClass("Humanoid")
				if not humanoid2 then
					return
				end
				local v15 = fn62()
				if not v15 then
					return
				end

				if v15.Parent ~= character2 then
					pcall(function()
						humanoid2:UnequipTools()
					end)

					task.wait(0.05)

					pcall(function()
						humanoid2:EquipTool(v15)
					end)

					task.wait(0.12)
				end

				if not fn61(character2:FindFirstChildOfClass("Tool")) then
					return
				end
				local position = humanoidRootPart2.Position
				local v16 = fn63()

				if v16 then
					pcall(function()
						if v16:IsA("RemoteEvent") then
							v16:FireServer(position, humanoidRootPart2)
						elseif v16:IsA("RemoteFunction") then
							v16:InvokeServer(position, humanoidRootPart2)
						end
					end)
				end

				if v9 and v10 then
					pcall(function()
						v10(v9, position, humanoidRootPart2)
					end)
				end

				pcall(function()
					if v15.Parent == character2 then
						v15:Activate()
					end
				end)
			end

			local function fn65(arg)
				if not arg then
					return
				end
				local name = arg.Name
				local antiStealAP = _G.AntiStealAP

				if type(antiStealAP) ~= "table" then
					antiStealAP = { balloon = true }
				end

				local flag15 = false

				for _, v15 in ipairs({ "balloon", "ragdoll", "rocket", "jail", "tiny", "inverse", "jumpscare", "morph" }) do
					if antiStealAP[v15] == true then
						pcall(function()
							if type(fn58) == "function" then
								fn58(v15, name)
							end
						end)

						task.wait(0.12)
						flag15 = true
					end
				end

				if not flag15 then
					pcall(function()
						if type(fn58) == "function" then
							fn58("balloon", name)
						end
					end)
				end
			end

			local function fn66()
				local plots = Workspace:FindFirstChild("Plots")
				if not plots then
					return nil
				end

				for _, child in ipairs(plots:GetChildren()) do
					local flag15 = false

					pcall(function()
						if fn44(child) then
							flag15 = true
						end
					end)

					if not flag15 then
						pcall(function()
							local plotSign = child:FindFirstChild("PlotSign")
							if not plotSign then
								return
							end
							local yourBase = plotSign:FindFirstChild("YourBase")

							if yourBase and yourBase:IsA("BillboardGui") and yourBase.Enabled then
								flag15 = true
							end
						end)
					end

					if flag15 then
						local ok2, result2 = pcall(function()
							return child:GetBoundingBox()
						end)

						if ok2 and result2 then
							return result2.Position
						end
					end
				end

				return nil
			end

			local function fn67()
				local v15 = fn66()
				local huge = math.huge
				local v16 = nil

				for _, player in ipairs(Players:GetPlayers()) do
					if player ~= localPlayer and player.Character then
						local humanoidRootPart2 = player.Character:FindFirstChild("HumanoidRootPart")

						if humanoidRootPart2 then
							local flag15 = false

							pcall(function()
								flag15 = player:GetAttribute("Stealing") == true or player:GetAttribute("IsStealing") == true or player.Character:GetAttribute("Stealing") == true
							end)

							if flag15 then
								return player
							end

							if v15 then
								local magnitude = (humanoidRootPart2.Position - v15).Magnitude

								if magnitude < huge then
									v16 = player
									huge = magnitude
								end
							end
						end
					end
				end

				if v16 and huge < 120 then
					return v16
				end
				return v16
			end

			local flag15 = false
			local n8 = 0
			local str = ""

			local function fn68(arg)
				if not _G.AntiSteal or flag then
					return
				end

				if flag15 then
					return
				end
				local now = tick()
				if now - n8 < 3 then
					return
				end

				if arg and arg == str and now - n8 < 8 then
					return
				end

				if arg then
					str = arg
				end

				n8 = now
				flag15 = true
				local num = tonumber(_G.AntiStealDelay)

				if not num or num ~= num or num < 0.3 then
					num = 1.8
				end

				local n9 = math.clamp(num, 0.3, 60)

				task.spawn(function()
					task.wait(n9)
					if flag or not _G.AntiSteal then
						flag15 = false
						return
					end
					local v15 = fn67()

					if v15 then
						if tostring(_G.AntiStealMode or "laser"):lower() == "ap" then
							fn65(v15)
							task.wait(0.15)
							fn65(v15)
						else
							fn64(v15)
							task.wait(0.25)
							fn64(v15)
						end
					end

					task.wait(2)
					flag15 = false
				end)
			end

			local function fn69(arg)
				if type(arg) ~= "string" or #arg < 10 then
					return false
				end
				local str2 = arg:lower()
				if str2:find("someone is stealing your", 1, true) then
					return true
				end

				if str2:find("is stealing your", 1, true) then
					return true
				end
				return false
			end

			local obj = setmetatable({}, { __mode = "k" })

			local function fn70(arg)
				if not arg or obj[arg] then
					return
				end

				if not (arg:IsA("TextLabel") or arg:IsA("TextButton")) then
					return
				end
				obj[arg] = true

				pcall(function()
					arg:GetPropertyChangedSignal("Text"):Connect(function()
						if not _G.AntiSteal then
							return
						end
						local text = arg.Text

						if fn69(text) then
							fn68(text)
						end
					end)

					if _G.AntiSteal and fn69(arg.Text) then
						fn68(arg.Text)
					end
				end)
			end

			local function fn71(arg)
				if not arg then
					return
				end

				for _, descendant in ipairs(arg:GetDescendants()) do
					if descendant:IsA("TextLabel") or descendant:IsA("TextButton") then
						fn70(descendant)
					end
				end
			end

			pcall(function()
				fn71(playerGui)
			end)

			playerGui.DescendantAdded:Connect(function(descendant)
				if descendant:IsA("TextLabel") or descendant:IsA("TextButton") then
					task.defer(fn70, descendant)
				end
			end)

			task.spawn(function()
				while not flag do
					task.wait(1.5)

					if _G.AntiSteal then
						pcall(function()
							for _, descendant in ipairs(playerGui:GetDescendants()) do
								if descendant:IsA("TextLabel") and fn69(descendant.Text) then
									fn68(descendant.Text)
									break
								end
							end
						end)
					end
				end
			end)
		end)

		task.spawn(function()
			task.wait(0.5)

			local function fn61(arg)
				if not arg then
					return
				end

				pcall(function()
					if localPlayer:GetAttribute("BlockTools") then
						localPlayer:SetAttribute("BlockTools", false)
					end

					if localPlayer:GetAttribute("Web") then
						localPlayer:SetAttribute("Web", false)
					end

					if arg:GetAttribute("BlockTools") then
						arg:SetAttribute("BlockTools", false)
					end

					if arg:GetAttribute("Web") then
						arg:SetAttribute("Web", false)
					end

					if arg:GetAttribute("BackpackReady") == false then
						arg:SetAttribute("BackpackReady", true)
					end
				end)
			end

			pcall(function()
				workspace.ChildAdded:Connect(function(child)
					if _G.antiGummyEnabled and child.Name == "GummyBear" then
						pcall(function()
							child:Destroy()
						end)
					end
				end)
			end)

			while not flag do
				task.wait(0.2)

				if _G.antiGummyEnabled then
					pcall(fn61, localPlayer.Character)

					pcall(function()
						for _, child in pairs(workspace:GetChildren()) do
							if child.Name == "GummyBear" then
								pcall(function()
									child:Destroy()
								end)
							end
						end
					end)
				end
			end
		end)

		if _G.BackpackESP then
			_G._175_SetBackpackESP(true)
		end

		if _G.BrainrotHighlight then
			_G._175_SetBrainrotHL(true)
		end

		if _G.QuickAP then
			task.defer(function()
				_G._175_SetQuickAP(true)
			end)
		end

		print("[Orbit] Extra features OK")
	end)

	if not ok2 then
		warn("[Orbit] Extra error:", result2)
	end
end)

task.spawn(function()
	local autoTurretEnabled = _G.AutoTurretEnabled == true
	local lp = game:GetService("Players").LocalPlayer
	local turretConns = {}
	local turretLoopRunning = false
	local turretAttackBusy, turretAttackQueued, turretAttackCD = {}, {}, {}
	local turretAttackActive = false
	local RETRY_DELAY = 0.3

	local function isEnemyTurret(obj)
		if not obj or not obj:IsA("BasePart") then return false end
		local ownerId = obj.Name:match("^Sentry_(%d+)$")
		return ownerId ~= nil and ownerId ~= tostring(lp.UserId)
	end

	local function setTurretNoClip(turret)
		if isEnemyTurret(turret) then pcall(function() turret.CanCollide = false end) end
	end

	local function getTurretTimeLabel(turret)
		local sf = turret and turret:FindFirstChild("SetupFrame")
		local mf = sf and sf:FindFirstChild("MainFrame")
		local lbl = mf and mf:FindFirstChild("Time")
		return (lbl and lbl:IsA("TextLabel")) and lbl or nil
	end

	local function shouldAttackTurret(turret)
		if not lp then return false end
		local isStealing = (lp:GetAttribute("Stealing") == true) or (lp:GetAttribute("IsStealing") == true)
		if not isStealing and lp.Character then
			isStealing = (lp.Character:GetAttribute("Stealing") == true) or (lp.Character:GetAttribute("IsStealing") == true)
		end
		if isStealing then return false end
		if not isEnemyTurret(turret) then return false end
		setTurretNoClip(turret)
		local lbl = getTurretTimeLabel(turret)
		if not lbl then return false end
		local ok, text = pcall(function() return lbl.Text end)
		if not ok then return false end
		text = tostring(text or ""):gsub("^%s+", ""):gsub("%s+$", "")
		return text ~= "" and string.find(text, "^%d+s!$") ~= nil
	end

	local function bringTurretInFront(turret, hrp)
		if not turret or not hrp then return end
		local fwd = hrp.CFrame.LookVector
		local pos = hrp.Position + fwd * 4 + Vector3.new(0, 1.2, 0)
		pcall(function()
			if hrp.AssemblyLinearVelocity ~= nil then hrp.AssemblyLinearVelocity = Vector3.zero end
			turret.CFrame = CFrame.lookAt(pos, pos + fwd)
		end)
	end

	local function attackTurret(turret)
		local now = tick()
		if turretAttackBusy[turret] or turretAttackQueued[turret] or turretAttackActive then return end
		if not shouldAttackTurret(turret) then return end
		if (turretAttackCD[turret] or 0) > now then return end
		turretAttackQueued[turret] = true
		turretAttackCD[turret] = now + RETRY_DELAY
		task.spawn(function()
			turretAttackQueued[turret] = nil
			if turretAttackActive or turretAttackBusy[turret] then return end
			if not shouldAttackTurret(turret) then return end
			turretAttackActive = true
			turretAttackBusy[turret] = true
			pcall(function()
				local attempts = 0
				while attempts < 12 and autoTurretEnabled do
					if not turret or not turret.Parent or not shouldAttackTurret(turret) then break end
					local char = lp.Character
					local hrp = char and char:FindFirstChild("HumanoidRootPart")
					local hum = char and char:FindFirstChildOfClass("Humanoid")
					if not hrp or not hum or hum.Health <= 0 then break end
					local okD, dist = pcall(function() return (turret.Position - hrp.Position).Magnitude end)
					if okD and dist > 220 then break end
					setTurretNoClip(turret)
					bringTurretInFront(turret, hrp)
					local bp = lp:FindFirstChildOfClass("Backpack")
					local bat = (char and char:FindFirstChild("Bat")) or (bp and bp:FindFirstChild("Bat"))
					if bat and char and bat.Parent ~= char then pcall(function() hum:EquipTool(bat) end) end
					bat = (char and char:FindFirstChild("Bat")) or bat
					if bat then pcall(function() bat:Activate() end) end
					task.wait(0.03)
					attempts = attempts + 1
					task.wait(0.09)
				end
			end)
			turretAttackBusy[turret] = nil
			turretAttackActive = false
		end)
	end

	local function disconnectAll()
		for i = 1, #turretConns do pcall(function() turretConns[i]:Disconnect() end) end
		turretConns = {}
	end

	local function startAutoTurret()
		disconnectAll()
		table.insert(turretConns, Workspace.DescendantAdded:Connect(function(obj)
			if isEnemyTurret(obj) then setTurretNoClip(obj) end
			if autoTurretEnabled and shouldAttackTurret(obj) then
				task.spawn(function() attackTurret(obj) end)
			end
		end))
		if not turretLoopRunning then
			turretLoopRunning = true
			task.spawn(function()
				while autoTurretEnabled do
					task.wait(0.4)
					for _, obj in ipairs(Workspace:GetChildren()) do
						if isEnemyTurret(obj) then setTurretNoClip(obj) end
						if autoTurretEnabled and shouldAttackTurret(obj) then attackTurret(obj) end
					end
				end
				turretLoopRunning = false
			end)
		end
	end

	_G._175_AT = function(state)
		autoTurretEnabled = state and true or false
		_G.AutoTurretEnabled = autoTurretEnabled
		if autoTurretEnabled then startAutoTurret() else disconnectAll() end
	end

	if _G.AutoTurretEnabled == true then _G._175_AT(true) end
	print("[Orbit] AutoTurret ready")
end)

task.spawn(function()
	local vector = Vector3.new(-350.8919, -6.6011, 108.6947)
	local n8 = 22
	local n9 = 5
	local n10 = 22
	local connection9 = nil
	local flag14 = false

	local function n175StopReturnBase()
		flag14 = false

		if connection9 then
			pcall(function()
				connection9:Disconnect()
			end)

			connection9 = nil
		end

		local character2 = localPlayer.Character
		character2 = character2 and character2:FindFirstChild("HumanoidRootPart")

		if character2 then
			for _, v13 in ipairs({ "ReturnVelocity", "LinearVelocity", "ReturnAttachment", "Attachment" }) do
				local v14 = character2:FindFirstChild(v13)

				if v14 then
					pcall(function()
						v14:Destroy()
					end)
				end
			end
		end
	end

	local function n175StartReturnBase()
		if flag14 then
			return
		end
		local character2 = localPlayer.Character
		local humanoid2 = character2 and character2:FindFirstChildOfClass("Humanoid")
		local humanoidRootPart2 = character2 and character2:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart2 or not humanoid2 or humanoid2.Health <= 0 then
			return
		end

		if connection then
			pcall(function()
				connection:Disconnect()
			end)

			connection = nil
		end

		flag9 = false
		n175StopReturnBase()
		flag14 = true
		local walkSpeed = humanoid2.WalkSpeed
		local jumpPower = humanoid2.JumpPower

		pcall(function()
			humanoid2.WalkSpeed = 0
			humanoid2.JumpPower = 0
			humanoid2.AutoRotate = false
		end)

		local function fn54(arg)
			if not arg then
				return nil
			end

			for _, child in ipairs(arg:GetChildren()) do
				if child:IsA("Tool") then
					local str = child.Name:lower()
					if str:find("carpet") or str:find("broom") or str:find("waverider") or str:find("sleigh") or str:find("wings") then
						return child
					end
				end
			end

			return nil
		end

		local v13 = fn54(character2) or fn54(localPlayer:FindFirstChild("Backpack"))

		if v13 then
			pcall(function()
				humanoid2:UnequipTools()
			end)

			task.wait(0.05)

			pcall(function()
				humanoid2:EquipTool(v13)
			end)
		end

		for _, v14 in ipairs({ "ReturnVelocity", "LinearVelocity", "ReturnAttachment", "Attachment" }) do
			local v15 = humanoidRootPart2:FindFirstChild(v14)

			if v15 then
				pcall(function()
					v15:Destroy()
				end)
			end
		end

		local attachment = Instance.new("Attachment")
		attachment.Name = "ReturnAttachment"
		attachment.Parent = humanoidRootPart2
		local linearVelocity = Instance.new("LinearVelocity")
		linearVelocity.Name = "ReturnVelocity"
		linearVelocity.Attachment0 = attachment
		linearVelocity.RelativeTo = Enum.ActuatorRelativeTo.World
		linearVelocity.MaxForce = math.huge
		humanoidRootPart2.AssemblyLinearVelocity = Vector3.new(0, humanoidRootPart2.AssemblyLinearVelocity.Y, 0)
		linearVelocity.Parent = humanoidRootPart2
		local now = os.clock()

		local function fn55()
			pcall(function()
				if humanoid2 and humanoid2.Parent then
					humanoid2.WalkSpeed = walkSpeed
					humanoid2.JumpPower = jumpPower
					humanoid2.AutoRotate = true
				end
			end)

			pcall(function()
				if linearVelocity then
					linearVelocity:Destroy()
				end
			end)

			pcall(function()
				if attachment then
					attachment:Destroy()
				end
			end)
		end

		local vector2 = Vector3.new(-348.2184, -6.6011, 7.1711)
		local v14 = slot
		local flag15 = slot

		if v14 then
			flag15 = v14 >= 1
		end

		local flag16 = not (flag15 and v14 <= 10)

		connection9 = RunService.Heartbeat:Connect(function()
			if flag or not flag14 then
				fn55()
				n175StopReturnBase()
				return
			end

			if not humanoidRootPart2 or not humanoidRootPart2.Parent or not humanoid2 or humanoid2.Health <= 0 then
				fn55()
				n175StopReturnBase()
				return
			end

			local position = humanoidRootPart2.Position

			if not flag16 then
				local vector3 = Vector3.new(vector2.X - position.X, 0, vector2.Z - position.Z)
				local magnitude = vector3.Magnitude

				if not (magnitude <= n9) then
					local y = position.Y
					local n11 = math.clamp((vector2.Y + 3 + math.sin((os.clock() - now) * 2) * 1.5 - y) * 3, -8, 8)
					local n12 = magnitude < n10 and math.max(0.25, magnitude / n10) or 1

					if vector3.Magnitude > 0.1 then
						linearVelocity.VectorVelocity = Vector3.new(vector3.Unit.X * n8 * n12, n11, vector3.Unit.Z * n8 * n12)
					end

					return
				end

				flag16 = true
			end

			local vector3 = Vector3.new(vector.X - position.X, 0, vector.Z - position.Z)
			local magnitude = vector3.Magnitude

			if magnitude <= n9 then
				pcall(function()
					humanoidRootPart2.AssemblyLinearVelocity = Vector3.zero
				end)

				pcall(function()
					humanoidRootPart2.CFrame = CFrame.new(Vector3.new(-350.8919, -6.6011, 108.6947))
				end)

				fn55()
				n175StopReturnBase()
				return
			end

			local y = position.Y
			local n11 = math.clamp((vector.Y + 3 + math.sin((os.clock() - now) * 2) * 1.5 - y) * 3, -8, 8)
			local n12 = magnitude < n10 and math.max(0.25, magnitude / n10) or 1

			if vector3.Magnitude > 0.1 then
				linearVelocity.VectorVelocity = Vector3.new(vector3.Unit.X * n8 * n12, n11, vector3.Unit.Z * n8 * n12)
			end
		end)
	end

	_G._175_StartReturnBase = n175StartReturnBase
	_G._175_StopReturnBase = n175StopReturnBase

	local function fn54()
		local character2 = localPlayer.Character
		local humanoidRootPart2 = character2 and character2:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart2 then
			return false
		end

		if (humanoidRootPart2.Position - vector).Magnitude < 55 then
			return true
		end
		local plots = Workspace:FindFirstChild("Plots")
		if not plots then
			return false
		end

		for _, child in ipairs(plots:GetChildren()) do
			local plotSign = child:FindFirstChild("PlotSign")
			local yourBase = plotSign and plotSign:FindFirstChild("YourBase")

			if yourBase and yourBase:IsA("BillboardGui") and yourBase.Enabled then
				local ok2, result2 = pcall(function()
					return child:GetPivot()
				end)

				if ok2 and result2 and (humanoidRootPart2.Position - result2.Position).Magnitude < 90 then
					return true
				end
			end
		end

		return false
	end

	local function fn55()
		if not _G.AutoReturnBase or flag then
			return false
		end
		local flag15 = false

		pcall(function()
			flag15 = localPlayer:GetAttribute("Stealing") == true or localPlayer:GetAttribute("IsStealing") == true
		end)

		if not flag15 then
			return false
		end

		if fn54() then
			return false
		end
		return true
	end

	local function onStealingChanged()
		if not fn55() then
			return
		end

		task.defer(function()
			if fn55() and not flag14 then
				n175StartReturnBase()
			end
		end)
	end

	table.insert(tbl, localPlayer:GetAttributeChangedSignal("Stealing"):Connect(onStealingChanged))
	table.insert(tbl, localPlayer:GetAttributeChangedSignal("IsStealing"):Connect(onStealingChanged))
	table.insert(tbl, localPlayer.CharacterAdded:Connect(function(newChar)
		table.insert(tbl, newChar:GetAttributeChangedSignal("Stealing"):Connect(onStealingChanged))
		table.insert(tbl, newChar:GetAttributeChangedSignal("IsStealing"):Connect(onStealingChanged))
	end))
end)

task.spawn(function()
	local ok2, result2 = pcall(function()
		local Lighting = game:GetService("Lighting")
		local MaterialService = game:GetService("MaterialService")
		local flag14 = false
		local flag15 = false
		local flag16 = false
		local tbl11 = {}
		local tbl12 = {}
		local connection9 = nil

		local function fn54()
			flag14 = true

			pcall(function()
				if setfpscap then
					setfpscap(999)
				end

				local level01 = Enum.QualityLevel.Level01
				settings().Rendering.QualityLevel = level01
			end)
		end

		local function fn55()
			flag14 = false
		end

		local function fn56(arg)
			pcall(function()
				if arg:IsA("ParticleEmitter") or arg:IsA("Trail") or arg:IsA("Beam") or arg:IsA("Smoke") or arg:IsA("Fire") or arg:IsA("Sparkles") then
					arg.Enabled = false
					arg:Destroy()
				elseif arg:IsA("PointLight") or arg:IsA("SpotLight") or arg:IsA("SurfaceLight") then
					arg:Destroy()
				elseif arg:IsA("Decal") or arg:IsA("Texture") then
					if not (arg.Name == "face" and arg.Parent and arg.Parent.Name == "Head") then
						arg:Destroy()
					end
				elseif arg:IsA("SpecialMesh") then
					arg.TextureId = ""
				end
			end)
		end

		local function fn57()
			flag15 = true

			for _, descendant in ipairs(Workspace:GetDescendants()) do
				fn56(descendant)
			end

			for _, player in ipairs(Players:GetPlayers()) do
				if player.Character then
					for _, descendant in ipairs(player.Character:GetDescendants()) do
						fn56(descendant)
					end
				end
			end

			if connection9 then
				connection9:Disconnect()
			end

			connection9 = Workspace.DescendantAdded:Connect(function(descendant)
				if flag15 then
					task.defer(fn56, descendant)
				end
			end)
		end

		local function fn58()
			flag15 = false

			if connection9 then
				connection9:Disconnect()
				connection9 = nil
			end
		end

		local function fn59()
			if flag16 then
				return
			end
			flag16 = true

			local tbl13 = {
				"Shirt",
				"Pants",
				"ShirtGraphic",
				"Accessory",
				"Hat",
				"HairAccessory",
				"FaceAccessory",
				"NeckAccessory",
				"ShoulderAccessory",
				"FrontAccessory",
				"BackAccessory",
				"WaistAccessory",
			}

			local function fn60(arg)
				if arg and arg.Name == "Overhead" then
					return
				end

				pcall(function()
					arg:Destroy()
				end)
			end

			local function fn61(arg)
				for _, v13 in ipairs(tbl13) do
					if arg:IsA(v13) then
						return true
					end
				end

				return false
			end

			local function fn62(arg)
				for _, player in ipairs(Players:GetPlayers()) do
					if player.Character and arg:IsDescendantOf(player.Character) then
						return true
					end
				end

				return false
			end

			local function fn63(arg)
				pcall(function()
					if arg:IsA("SurfaceAppearance") or arg:IsA("Decal") or arg:IsA("Texture") then
						if not (arg.Name == "face" and arg.Parent and arg.Parent.Name == "Head") then
							fn60(arg)
						end
					elseif arg:IsA("SpecialMesh") then
						arg.TextureId = ""
					elseif arg:IsA("ParticleEmitter") or arg:IsA("Trail") or arg:IsA("Beam") or arg:IsA("PointLight") or arg:IsA("SpotLight") or arg:IsA("SurfaceLight") or arg:IsA("Fire") or arg:IsA("Smoke") or arg:IsA("Sparkles") or arg:IsA("Explosion") then
						fn60(arg)
					elseif arg:IsA("BasePart") then
						arg.CastShadow = false
						arg.Material = Enum.Material.Plastic
						arg.MaterialVariant = ""
						arg.Reflectance = 0
					end
				end)
			end

			local function fn64()
				pcall(function()
					for _, child in ipairs(Lighting:GetChildren()) do
						if child:IsA("Sky") then
							child:Destroy()
						end
					end

					local sky = Instance.new("Sky")
					sky.SkyboxBk = ""
					sky.SkyboxDn = ""
					sky.SkyboxFt = ""
					sky.SkyboxLf = ""
					sky.SkyboxRt = ""
					sky.SkyboxUp = ""
					sky.CelestialBodiesShown = false
					sky.Name = "_AceNukeSky"
					sky.Parent = Lighting
				end)
			end

			local function fn65()
				pcall(function()
					Lighting.GlobalShadows = false
					Lighting.FogEnd = 9e9
					Lighting.FogStart = 9e9
					Lighting.EnvironmentDiffuseScale = 0
					Lighting.EnvironmentSpecularScale = 0
					Lighting.Brightness = 1.5
					Lighting.Ambient = Color3.fromRGB(27, 3, 8)

					for _, child in ipairs(Lighting:GetChildren()) do
						if child:IsA("BloomEffect") or child:IsA("BlurEffect") or child:IsA("ColorCorrectionEffect") or child:IsA("SunRaysEffect") or child:IsA("DepthOfFieldEffect") or child:IsA("Atmosphere") or child:IsA("Clouds") then
							child:Destroy()
						end
					end

					fn64()
				end)
			end

			local function fn66()
				pcall(function()
					local terrain = workspace:FindFirstChildOfClass("Terrain")

					if terrain then
						terrain.Decoration = false
						terrain.WaterWaveSize = 0
						terrain.WaterWaveSpeed = 0
						terrain.WaterReflectance = 0
						terrain.WaterTransparency = 1
					end
				end)
			end

			local function fn67(character2)
				if not character2 then
					return
				end

				task.spawn(function()
					task.wait(0.3)
					if not flag16 then
						return
					end

					for _, descendant in ipairs(character2:GetDescendants()) do
						if fn61(descendant) then
							fn60(descendant)
						else
							fn63(descendant)
						end
					end
				end)
			end

			pcall(function()
				local level01 = Enum.QualityLevel.Level01
				settings().Rendering.QualityLevel = level01
				local level012 = Enum.MeshPartDetailLevel.Level01
				settings().Rendering.MeshPartDetailLevel = level012
			end)

			pcall(function()
				if setfpscap then
					setfpscap(999)
				end
			end)

			table.insert(tbl12, task.spawn(function()
				if not game:IsLoaded() then
					game.Loaded:Wait()
				end

				fn65()
				fn66()

				for _, descendant in ipairs(workspace:GetDescendants()) do
					if not flag16 then
						return
					end

					if fn61(descendant) then
						fn60(descendant)
					elseif not fn62(descendant) then
						fn63(descendant)
					end
				end
			end))

			table.insert(tbl11, workspace.DescendantAdded:Connect(function(descendant)
				if not flag16 then
					return
				end

				task.defer(function()
					if not flag16 then
						return
					end

					if fn61(descendant) then
						fn60(descendant)
					elseif not fn62(descendant) then
						fn63(descendant)
					end
				end)
			end))

			table.insert(tbl11, Lighting.DescendantAdded:Connect(function(descendant)
				if not flag16 then
					return
				end

				if descendant:IsA("Atmosphere") or descendant:IsA("Clouds") or descendant:IsA("PostEffect") then
					fn60(descendant)
				end
			end))

			table.insert(tbl11, MaterialService.DescendantAdded:Connect(function(descendant)
				if not flag16 then
					return
				end
				fn60(descendant)
			end))

			for _, player in ipairs(Players:GetPlayers()) do
				fn67(player.Character)
				table.insert(tbl11, player.CharacterAdded:Connect(fn67))
			end

			table.insert(tbl11, Players.PlayerAdded:Connect(function(player)
				table.insert(tbl11, player.CharacterAdded:Connect(fn67))
			end))

			table.insert(tbl12, task.spawn(function()
				while flag16 and not flag do
					task.wait(15)

					pcall(function()
						collectgarbage("collect")
					end)
				end
			end))
		end

		local function fn60()
			flag16 = false

			for _, v13 in ipairs(tbl11) do
				pcall(function()
					v13:Disconnect()
				end)
			end

			tbl11 = {}
			tbl12 = {}
		end

		local aceFPSBoost = {
			EnableAll = function()
				fn54()
				fn57()
				fn59()
			end,
			DisableAll = function()
				fn55()
				fn58()
				fn60()
			end,
			GetStatus = function()
				return { StretchRez = flag14, AntiLag = flag15, Nuke = flag16 }
			end,
		}

		_G.AceFPSBoost = aceFPSBoost

		if _G.FPSBoostEnabled then
			task.defer(function()
				pcall(function()
					aceFPSBoost.EnableAll()
				end)
			end)
		end
	end)

	if not ok2 then
		warn("[Orbit] FPS Boost error:", tostring(result2))
	end
end)

pcall(fn10)
fn17()
print("Orvyn feature backend loaded.")


-- ============================================================
-- NOXEN HUB — PURPLE THEME ENFORCER
-- Keeps the Brainrot List and Settings purple, including rows created later.
-- This pass changes colors only; it does not touch layout or positions.
-- ============================================================
task.defer(function()
    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer
    if not LocalPlayer then return end

    local PURPLE_DARK = Color3.fromRGB(5, 5, 6)
    local PURPLE_PANEL = Color3.fromRGB(10, 10, 12)
    local PURPLE_CARD = Color3.fromRGB(15, 15, 18)
    local PURPLE_MID = Color3.fromRGB(28, 28, 32)
    local PURPLE_ACCENT = Color3.fromRGB(150, 150, 158)
    local PURPLE_BRIGHT = Color3.fromRGB(228, 228, 232)
    local TEXT_LIGHT = Color3.fromRGB(244, 244, 247)
    local PURPLE_SEQUENCE = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(46, 46, 52)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(12, 12, 14)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(34, 34, 40)),
    })

    local function isTargetGui(gui)
        if not gui or not gui:IsA("ScreenGui") then return false end
        local name = string.lower(gui.Name)
        return name == "intentbrainrotsgui"
            or name == "intentflashblock"
            or name == "intenthubbanner"
            or string.find(name, "orbit", 1, true) ~= nil
    end

    local function applyPurple(gui)
        if not gui or not gui.Parent then return end
        for _, obj in ipairs(gui:GetDescendants()) do
            pcall(function()
                if obj:IsA("UIGradient") then
                    obj.Color = PURPLE_SEQUENCE
                elseif obj:IsA("UIStroke") then
                    obj.Color = PURPLE_ACCENT
                    if obj.Thickness >= 1 then obj.Transparency = math.min(obj.Transparency, 0.25) end
                elseif obj:IsA("ScrollingFrame") then
                    obj.BackgroundColor3 = PURPLE_PANEL
                    obj.ScrollBarImageColor3 = PURPLE_ACCENT
                elseif obj:IsA("ViewportFrame") then
                    obj.BackgroundColor3 = PURPLE_DARK
                elseif obj:IsA("Frame") then
                    local n = string.lower(obj.Name)
                    if n == "brainrotswindow" or n == "root" or n == "mainframe" then
                        obj.BackgroundColor3 = PURPLE_DARK
                    elseif n == "header" or n == "titlebar" or n == "brainrotlistbutton" then
                        obj.BackgroundColor3 = PURPLE_MID
                    elseif n == "content" or n == "brainrotscontent" then
                        obj.BackgroundColor3 = PURPLE_PANEL
                    elseif obj:GetAttribute("OrbitSetting") then
                        obj.BackgroundColor3 = PURPLE_CARD
                    elseif obj:GetAttribute("OrbitSection") then
                        obj.BackgroundColor3 = PURPLE_MID
                    elseif obj.BackgroundTransparency < 0.98 then
                        obj.BackgroundColor3 = PURPLE_PANEL
                    end
                elseif obj:IsA("TextBox") then
                    obj.BackgroundColor3 = PURPLE_CARD
                    obj.TextColor3 = TEXT_LIGHT
                    obj.PlaceholderColor3 = PURPLE_BRIGHT
                elseif obj:IsA("TextButton") then
                    obj.TextColor3 = TEXT_LIGHT
                    if obj.Name == "BrainrotListButton" then
                        obj.BackgroundColor3 = PURPLE_ACCENT
                    elseif obj.BackgroundTransparency < 0.98 then
                        obj.BackgroundColor3 = PURPLE_MID
                    end
                elseif obj:IsA("TextLabel") then
                    if obj.TextColor3 ~= Color3.new(1, 1, 1) then obj.TextColor3 = TEXT_LIGHT end
                end
            end)
        end
        -- Enforce the main Brainrot List surfaces explicitly after descendant styling.
        if string.lower(gui.Name) == "intentbrainrotsgui" then
            local window = gui:FindFirstChild("BrainrotsWindow", true)
            if window then
                window.BackgroundColor3 = PURPLE_DARK
                local header = window:FindFirstChild("Header")
                local content = window:FindFirstChild("Content")
                if header then header.BackgroundColor3 = PURPLE_MID end
                if content then content.BackgroundColor3 = PURPLE_PANEL; content.BackgroundTransparency = 0 end
            end
        end
    end

    local function scanAndApply()
        local guiRoot = LocalPlayer:FindFirstChildOfClass("PlayerGui")
        if guiRoot then
            for _, gui in ipairs(guiRoot:GetChildren()) do
                if isTargetGui(gui) then pcall(applyPurple, gui) end
            end
        end
        pcall(function()
            if type(gethui) == "function" then
                for _, gui in ipairs(gethui():GetChildren()) do
                    if isTargetGui(gui) then pcall(applyPurple, gui) end
                end
            end
        end)
    end

    scanAndApply()
    task.spawn(function()
        while task.wait(0.65) do pcall(scanAndApply) end
    end)
end)


-- ============================================================
-- ORVYN MAIN INTERFACE (connected to Orbit feature callbacks)
-- ============================================================

--[[
    ClosestPlotAnimals_GUI  (ScreenGui)
    Grabbed by Xavi GUI Copier v1.0.0 on 2026-11-09 12:14:11
    Discord: https://discord.gg/QhWDwSHvK
    721 instances
]]

local G = {}

-- ClosestPlotAnimals_GUI (ScreenGui)
G.ClosestPlotAnimals_GUI = Instance.new("ScreenGui")
G.ClosestPlotAnimals_GUI.Name = "ClosestPlotAnimals_GUI"
G.ClosestPlotAnimals_GUI.ResetOnSpawn = false
G.ClosestPlotAnimals_GUI.DisplayOrder = 2147483646

-- MainFrame (Frame)
G.MainFrame = Instance.new("Frame")
G.MainFrame.Name = "MainFrame"
G.MainFrame.BackgroundColor3 = Color3.fromRGB(14, 20, 25)
G.MainFrame.BackgroundTransparency = 0.58600002527236938
G.MainFrame.BorderSizePixel = 0
G.MainFrame.ClipsDescendants = true
G.MainFrame.Position = UDim2.new(1, -208, 0, 41)
G.MainFrame.Size = UDim2.new(0, 249, 0, 305)
G.MainFrame.Parent = G.ClosestPlotAnimals_GUI

-- UICorner (UICorner)
G.UICorner = Instance.new("UICorner")
G.UICorner.CornerRadius = UDim.new(0, 14)
G.UICorner.Parent = G.MainFrame

-- UIGradient (UIGradient)
G.UIGradient = Instance.new("UIGradient")
G.UIGradient.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(184, 194, 200))})
G.UIGradient.Rotation = 90
G.UIGradient.Parent = G.MainFrame

-- UIStroke (UIStroke)
G.UIStroke = Instance.new("UIStroke")
G.UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke.Color = Color3.fromRGB(255, 255, 255)
G.UIStroke.Thickness = 1.6000000238418579
G.UIStroke.Transparency = 0.30000001192092896
G.UIStroke.Parent = G.MainFrame

-- UIGradient_2 (UIGradient)
G.UIGradient_2 = Instance.new("UIGradient")
G.UIGradient_2.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_2.Rotation = 203.05722045898438
G.UIGradient_2.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.55000001192092896, 0), NumberSequenceKeypoint.new(1, 0, 0)})
G.UIGradient_2.Parent = G.UIStroke

-- Header (Frame)
G.Header = Instance.new("Frame")
G.Header.Name = "Header"
G.Header.BackgroundColor3 = Color3.fromRGB(16, 24, 30)
G.Header.BackgroundTransparency = 0.68500000238418579
G.Header.BorderSizePixel = 0
G.Header.ClipsDescendants = true
G.Header.Size = UDim2.new(1, 0, 0, 34)
G.Header.Parent = G.MainFrame

-- UICorner_2 (UICorner)
G.UICorner_2 = Instance.new("UICorner")
G.UICorner_2.CornerRadius = UDim.new(0, 14)
G.UICorner_2.Parent = G.Header

-- UIGradient_3 (UIGradient)
G.UIGradient_3 = Instance.new("UIGradient")
G.UIGradient_3.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_3.Rotation = 90
G.UIGradient_3.Parent = G.Header

-- HubAccentLine (Frame)
G.HubAccentLine = Instance.new("Frame")
G.HubAccentLine.Name = "HubAccentLine"
G.HubAccentLine.AnchorPoint = Vector2.new(0, 1)
G.HubAccentLine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.HubAccentLine.BorderSizePixel = 0
G.HubAccentLine.Position = UDim2.new(0, 0, 1, 0)
G.HubAccentLine.Size = UDim2.new(1, 0, 0, 2)
G.HubAccentLine.ZIndex = 4
G.HubAccentLine:SetAttribute("OrvynSolid", true)
G.HubAccentLine.Parent = G.Header

-- UIGradient_4 (UIGradient)
G.UIGradient_4 = Instance.new("UIGradient")
G.UIGradient_4.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(38, 38, 42)), ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))})
G.UIGradient_4.Offset = Vector2.new(0.39349299669265747, 0)
G.UIGradient_4.Parent = G.HubAccentLine

-- HubScan (Frame)
G.HubScan = Instance.new("Frame")
G.HubScan.Name = "HubScan"
G.HubScan.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.HubScan.BackgroundTransparency = 0.89999997615814209
G.HubScan.BorderSizePixel = 0
G.HubScan.Position = UDim2.new(0.92909330129623413, 0, 0, 0)
G.HubScan.Size = UDim2.new(0.2199999988079071, 0, 1, 0)
G.HubScan:SetAttribute("OrvynSolid", true)
G.HubScan.Parent = G.Header

-- UIGradient_5 (UIGradient)
G.UIGradient_5 = Instance.new("UIGradient")
G.UIGradient_5.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 1, 0)})
G.UIGradient_5.Parent = G.HubScan

-- HubLogo (ImageLabel)
G.HubLogo = Instance.new("ImageLabel")
G.HubLogo.Name = "HubLogo"
G.HubLogo.AnchorPoint = Vector2.new(0, 0.5)
G.HubLogo.BackgroundTransparency = 1
G.HubLogo.Position = UDim2.new(0, 8, 0.5, 0)
G.HubLogo.Size = UDim2.new(0, 22, 0, 22)
G.HubLogo.ZIndex = 3
G.HubLogo.Image = "rbxassetid://110254663918616"
G.HubLogo.ScaleType = Enum.ScaleType.Fit
G.HubLogo.Visible = false
G.HubLogo.Parent = G.Header

-- HeaderDot (Frame)
G.HeaderDot = Instance.new("Frame")
G.HeaderDot.Name = "HeaderDot"
G.HeaderDot.AnchorPoint = Vector2.new(0, 0.5)
G.HeaderDot.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HeaderDot.BorderSizePixel = 0
G.HeaderDot.Position = UDim2.new(0, 11, 0.5, 0)
G.HeaderDot.Size = UDim2.new(0, 8, 0, 8)
G.HeaderDot.Visible = false
G.HeaderDot.Parent = G.Header

-- UICorner_3 (UICorner)
G.UICorner_3 = Instance.new("UICorner")
G.UICorner_3.CornerRadius = UDim.new(0, 12)
G.UICorner_3.Parent = G.HeaderDot

-- UIStroke_2 (UIStroke)
G.UIStroke_2 = Instance.new("UIStroke")
G.UIStroke_2.Color = Color3.fromRGB(85, 85, 90)
G.UIStroke_2.Transparency = 0.34999999403953552
G.UIStroke_2.Parent = G.HeaderDot

-- TextLabel (TextLabel)
G.TextLabel = Instance.new("TextLabel")
G.TextLabel.BackgroundTransparency = 1
G.TextLabel.Position = UDim2.new(0, 10, 0, 0)
G.TextLabel.Size = UDim2.new(1, -30, 1, 0)
G.TextLabel.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel.Text = "Orvyn PvP Hub"
G.TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel.TextSize = 15
G.TextLabel.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel.Parent = G.Header

-- UIGradient_6 (UIGradient)
G.UIGradient_6 = Instance.new("UIGradient")
G.UIGradient_6.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(38, 38, 42)), ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))})
G.UIGradient_6.Rotation = 203.05722045898438
G.UIGradient_6.Parent = G.TextLabel

-- MinimizeBtn (TextButton)
G.MinimizeBtn = Instance.new("TextButton")
G.MinimizeBtn.Name = "MinimizeBtn"
G.MinimizeBtn.AnchorPoint = Vector2.new(1, 0.5)
G.MinimizeBtn.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.MinimizeBtn.BackgroundTransparency = 1
G.MinimizeBtn.BorderSizePixel = 0
G.MinimizeBtn.Position = UDim2.new(1, -6, 0.5, 0)
G.MinimizeBtn.Size = UDim2.new(0, 20, 0, 20)
G.MinimizeBtn.ZIndex = 5
G.MinimizeBtn.AutoButtonColor = false
G.MinimizeBtn.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.MinimizeBtn.Text = "-"
G.MinimizeBtn.TextColor3 = Color3.fromRGB(122, 160, 164)
G.MinimizeBtn.TextSize = 14
G.MinimizeBtn.TextStrokeTransparency = 0.74000000953674316
G.MinimizeBtn.Parent = G.Header

-- UICorner_4 (UICorner)
G.UICorner_4 = Instance.new("UICorner")
G.UICorner_4.CornerRadius = UDim.new(0, 6)
G.UICorner_4.Parent = G.MinimizeBtn

-- StatusMessageLabel (TextLabel)
G.StatusMessageLabel = Instance.new("TextLabel")
G.StatusMessageLabel.Name = "StatusMessageLabel"
G.StatusMessageLabel.BackgroundTransparency = 1
G.StatusMessageLabel.Position = UDim2.new(0, 10, 0, 70)
G.StatusMessageLabel.Size = UDim2.new(1, -20, 1, -180)
G.StatusMessageLabel.ZIndex = 5
G.StatusMessageLabel.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.StatusMessageLabel.Text = "There are no animals"
G.StatusMessageLabel.TextColor3 = Color3.fromRGB(245, 245, 245)
G.StatusMessageLabel.TextSize = 12
G.StatusMessageLabel.TextStrokeTransparency = 0.74000000953674316
G.StatusMessageLabel.TextWrapped = true
G.StatusMessageLabel.Parent = G.MainFrame

-- ScrollingFrame (ScrollingFrame)
G.ScrollingFrame = Instance.new("ScrollingFrame")
G.ScrollingFrame.BackgroundTransparency = 1
G.ScrollingFrame.BorderSizePixel = 0
G.ScrollingFrame.Position = UDim2.new(0, 14, 0, 72)
G.ScrollingFrame.Size = UDim2.new(1, -28, 1, -186)
G.ScrollingFrame.Visible = false
G.ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
G.ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
G.ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
G.ScrollingFrame.ScrollBarThickness = 3
G.ScrollingFrame.Parent = G.MainFrame

-- UIListLayout (UIListLayout)
G.UIListLayout = Instance.new("UIListLayout")
G.UIListLayout.Padding = UDim.new(0, 4)
G.UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
G.UIListLayout.Parent = G.ScrollingFrame

-- TabBar (Frame)
G.TabBar = Instance.new("Frame")
G.TabBar.Name = "TabBar"
G.TabBar.BackgroundTransparency = 1
G.TabBar.BorderSizePixel = 0
G.TabBar.Position = UDim2.new(0, 8, 0, 38)
G.TabBar.Size = UDim2.new(1, -16, 0, 28)
G.TabBar.Parent = G.MainFrame

-- UIListLayout_2 (UIListLayout)
G.UIListLayout_2 = Instance.new("UIListLayout")
G.UIListLayout_2.FillDirection = Enum.FillDirection.Horizontal
G.UIListLayout_2.Padding = UDim.new(0, 5)
G.UIListLayout_2.SortOrder = Enum.SortOrder.LayoutOrder
G.UIListLayout_2.Parent = G.TabBar

-- AnimalsTab (TextButton)
G.AnimalsTab = Instance.new("TextButton")
G.AnimalsTab.Name = "AnimalsTab"
G.AnimalsTab.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.AnimalsTab.BackgroundTransparency = 0.30000001192092896
G.AnimalsTab.BorderSizePixel = 0
G.AnimalsTab.LayoutOrder = 1
G.AnimalsTab.Size = UDim2.new(0.5, -3, 1, 0)
G.AnimalsTab.AutoButtonColor = false
G.AnimalsTab.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.AnimalsTab.Text = "Animals"
G.AnimalsTab.TextColor3 = Color3.fromRGB(245, 245, 245)
G.AnimalsTab.TextSize = 12
G.AnimalsTab.TextStrokeTransparency = 0.74000000953674316
G.AnimalsTab:SetAttribute("HubTabOn", true)
G.AnimalsTab:SetAttribute("OrvynSolid", true)
G.AnimalsTab.Parent = G.TabBar

-- UICorner_5 (UICorner)
G.UICorner_5 = Instance.new("UICorner")
G.UICorner_5.Parent = G.AnimalsTab

-- UIStroke_3 (UIStroke)
G.UIStroke_3 = Instance.new("UIStroke")
G.UIStroke_3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_3.Color = Color3.fromRGB(255, 255, 255)
G.UIStroke_3.Transparency = 0.20000000298023224
G.UIStroke_3.Parent = G.AnimalsTab

-- UIGradient_7 (UIGradient)
G.UIGradient_7 = Instance.new("UIGradient")
G.UIGradient_7.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_7.Rotation = 35
G.UIGradient_7.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.55000001192092896, 0), NumberSequenceKeypoint.new(1, 0, 0)})
G.UIGradient_7.Parent = G.UIStroke_3

-- SettingsTab (TextButton)
G.SettingsTab = Instance.new("TextButton")
G.SettingsTab.Name = "SettingsTab"
G.SettingsTab.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.SettingsTab.BackgroundTransparency = 1
G.SettingsTab.BorderSizePixel = 0
G.SettingsTab.LayoutOrder = 2
G.SettingsTab.Size = UDim2.new(0.5, -3, 1, 0)
G.SettingsTab.AutoButtonColor = false
G.SettingsTab.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.SettingsTab.Text = "Settings"
G.SettingsTab.TextColor3 = Color3.fromRGB(122, 160, 164)
G.SettingsTab.TextSize = 12
G.SettingsTab.TextStrokeTransparency = 0.74000000953674316
G.SettingsTab:SetAttribute("HubTabOn", false)
G.SettingsTab:SetAttribute("OrvynSolid", true)
G.SettingsTab.Parent = G.TabBar

-- UICorner_6 (UICorner)
G.UICorner_6 = Instance.new("UICorner")
G.UICorner_6.Parent = G.SettingsTab

-- UIStroke_4 (UIStroke)
G.UIStroke_4 = Instance.new("UIStroke")
G.UIStroke_4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_4.Color = Color3.fromRGB(255, 255, 255)
G.UIStroke_4.Transparency = 1
G.UIStroke_4.Parent = G.SettingsTab

-- UIGradient_8 (UIGradient)
G.UIGradient_8 = Instance.new("UIGradient")
G.UIGradient_8.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_8.Rotation = 35
G.UIGradient_8.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.55000001192092896, 0), NumberSequenceKeypoint.new(1, 0, 0)})
G.UIGradient_8.Parent = G.UIStroke_4

-- SettingsFrame (ScrollingFrame)
G.SettingsFrame = Instance.new("ScrollingFrame")
G.SettingsFrame.Name = "SettingsFrame"
G.SettingsFrame.BackgroundTransparency = 1
G.SettingsFrame.BorderSizePixel = 0
G.SettingsFrame.Position = UDim2.new(0, 14, 0, 72)
G.SettingsFrame.Size = UDim2.new(1, -28, 1, -186)
G.SettingsFrame.Visible = false
G.SettingsFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
G.SettingsFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
G.SettingsFrame.ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
G.SettingsFrame.ScrollBarThickness = 3
G.SettingsFrame.Parent = G.MainFrame

-- UIListLayout_3 (UIListLayout)
G.UIListLayout_3 = Instance.new("UIListLayout")
G.UIListLayout_3.Padding = UDim.new(0, 6)
G.UIListLayout_3.SortOrder = Enum.SortOrder.LayoutOrder
G.UIListLayout_3.Parent = G.SettingsFrame

-- UIPadding (UIPadding)
G.UIPadding = Instance.new("UIPadding")
G.UIPadding.PaddingBottom = UDim.new(0, 6)
G.UIPadding.PaddingLeft = UDim.new(0, 2)
G.UIPadding.PaddingRight = UDim.new(0, 4)
G.UIPadding.PaddingTop = UDim.new(0, 3)
G.UIPadding.Parent = G.SettingsFrame

-- FlashControlSection (TextLabel)
G.FlashControlSection = Instance.new("TextLabel")
G.FlashControlSection.Name = "FlashControlSection"
G.FlashControlSection.BackgroundTransparency = 1
G.FlashControlSection.LayoutOrder = 1
G.FlashControlSection.Size = UDim2.new(1, -4, 0, 18)
G.FlashControlSection.Visible = false
G.FlashControlSection.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.FlashControlSection.Text = "FLASH CONTROL"
G.FlashControlSection.TextColor3 = Color3.fromRGB(255, 255, 255)
G.FlashControlSection.TextSize = 10
G.FlashControlSection.TextXAlignment = Enum.TextXAlignment.Left
G.FlashControlSection.Parent = G.SettingsFrame

-- UIGradient_9 (UIGradient)
G.UIGradient_9 = Instance.new("UIGradient")
G.UIGradient_9.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(38, 38, 42)), ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))})
G.UIGradient_9.Rotation = 203.05722045898438
G.UIGradient_9.Parent = G.FlashControlSection

-- UIPadding_2 (UIPadding)
G.UIPadding_2 = Instance.new("UIPadding")
G.UIPadding_2.PaddingLeft = UDim.new(0, 11)
G.UIPadding_2.Parent = G.FlashControlSection

-- HubPip (Frame)
G.HubPip = Instance.new("Frame")
G.HubPip.Name = "HubPip"
G.HubPip.AnchorPoint = Vector2.new(0, 0.5)
G.HubPip.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.HubPip.BorderSizePixel = 0
G.HubPip.Position = UDim2.new(0, -9, 0.5, -2)
G.HubPip.Size = UDim2.new(0, 3, 0, 10)
G.HubPip:SetAttribute("OrvynSolid", true)
G.HubPip.Parent = G.FlashControlSection

-- UICorner_7 (UICorner)
G.UICorner_7 = Instance.new("UICorner")
G.UICorner_7.CornerRadius = UDim.new(0, 2)
G.UICorner_7.Parent = G.HubPip

-- UIGradient_10 (UIGradient)
G.UIGradient_10 = Instance.new("UIGradient")
G.UIGradient_10.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_10.Rotation = 90
G.UIGradient_10.Parent = G.HubPip

-- Divider (Frame)
G.Divider = Instance.new("Frame")
G.Divider.Name = "Divider"
G.Divider.AnchorPoint = Vector2.new(0, 1)
G.Divider.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.Divider.BackgroundTransparency = 0.55000001192092896
G.Divider.BorderSizePixel = 0
G.Divider.Position = UDim2.new(0, 2, 1, -2)
G.Divider.Size = UDim2.new(1, -4, 0, 1)
G.Divider.Parent = G.FlashControlSection

-- UIGradient_11 (UIGradient)
G.UIGradient_11 = Instance.new("UIGradient")
G.UIGradient_11.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(1, 1, 0)})
G.UIGradient_11.Parent = G.Divider

-- DefenseSection (TextLabel)
G.DefenseSection = Instance.new("TextLabel")
G.DefenseSection.Name = "DefenseSection"
G.DefenseSection.BackgroundTransparency = 1
G.DefenseSection.LayoutOrder = 91
G.DefenseSection.Size = UDim2.new(1, -4, 0, 18)
G.DefenseSection.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.DefenseSection.Text = "DEFENSE"
G.DefenseSection.TextColor3 = Color3.fromRGB(255, 255, 255)
G.DefenseSection.TextSize = 10
G.DefenseSection.TextXAlignment = Enum.TextXAlignment.Left
G.DefenseSection.Parent = G.SettingsFrame

-- UIGradient_12 (UIGradient)
G.UIGradient_12 = Instance.new("UIGradient")
G.UIGradient_12.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(38, 38, 42)), ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))})
G.UIGradient_12.Rotation = 203.05722045898438
G.UIGradient_12.Parent = G.DefenseSection

-- UIPadding_3 (UIPadding)
G.UIPadding_3 = Instance.new("UIPadding")
G.UIPadding_3.PaddingLeft = UDim.new(0, 11)
G.UIPadding_3.Parent = G.DefenseSection

-- HubPip_2 (Frame)
G.HubPip_2 = Instance.new("Frame")
G.HubPip_2.Name = "HubPip"
G.HubPip_2.AnchorPoint = Vector2.new(0, 0.5)
G.HubPip_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.HubPip_2.BorderSizePixel = 0
G.HubPip_2.Position = UDim2.new(0, -9, 0.5, -2)
G.HubPip_2.Size = UDim2.new(0, 3, 0, 10)
G.HubPip_2:SetAttribute("OrvynSolid", true)
G.HubPip_2.Parent = G.DefenseSection

-- UICorner_8 (UICorner)
G.UICorner_8 = Instance.new("UICorner")
G.UICorner_8.CornerRadius = UDim.new(0, 2)
G.UICorner_8.Parent = G.HubPip_2

-- UIGradient_13 (UIGradient)
G.UIGradient_13 = Instance.new("UIGradient")
G.UIGradient_13.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_13.Rotation = 90
G.UIGradient_13.Parent = G.HubPip_2

-- Divider_2 (Frame)
G.Divider_2 = Instance.new("Frame")
G.Divider_2.Name = "Divider"
G.Divider_2.AnchorPoint = Vector2.new(0, 1)
G.Divider_2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.Divider_2.BackgroundTransparency = 0.55000001192092896
G.Divider_2.BorderSizePixel = 0
G.Divider_2.Position = UDim2.new(0, 2, 1, -2)
G.Divider_2.Size = UDim2.new(1, -4, 0, 1)
G.Divider_2.Parent = G.DefenseSection

-- UIGradient_14 (UIGradient)
G.UIGradient_14 = Instance.new("UIGradient")
G.UIGradient_14.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(1, 1, 0)})
G.UIGradient_14.Parent = G.Divider_2

-- UtilitiesSection (TextLabel)
G.UtilitiesSection = Instance.new("TextLabel")
G.UtilitiesSection.Name = "UtilitiesSection"
G.UtilitiesSection.BackgroundTransparency = 1
G.UtilitiesSection.LayoutOrder = 131
G.UtilitiesSection.Size = UDim2.new(1, -4, 0, 18)
G.UtilitiesSection.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.UtilitiesSection.Text = "UTILITIES"
G.UtilitiesSection.TextColor3 = Color3.fromRGB(255, 255, 255)
G.UtilitiesSection.TextSize = 10
G.UtilitiesSection.TextXAlignment = Enum.TextXAlignment.Left
G.UtilitiesSection.Parent = G.SettingsFrame

-- UIGradient_15 (UIGradient)
G.UIGradient_15 = Instance.new("UIGradient")
G.UIGradient_15.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(38, 38, 42)), ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))})
G.UIGradient_15.Rotation = 203.05722045898438
G.UIGradient_15.Parent = G.UtilitiesSection

-- UIPadding_4 (UIPadding)
G.UIPadding_4 = Instance.new("UIPadding")
G.UIPadding_4.PaddingLeft = UDim.new(0, 11)
G.UIPadding_4.Parent = G.UtilitiesSection

-- HubPip_3 (Frame)
G.HubPip_3 = Instance.new("Frame")
G.HubPip_3.Name = "HubPip"
G.HubPip_3.AnchorPoint = Vector2.new(0, 0.5)
G.HubPip_3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.HubPip_3.BorderSizePixel = 0
G.HubPip_3.Position = UDim2.new(0, -9, 0.5, -2)
G.HubPip_3.Size = UDim2.new(0, 3, 0, 10)
G.HubPip_3:SetAttribute("OrvynSolid", true)
G.HubPip_3.Parent = G.UtilitiesSection

-- UICorner_9 (UICorner)
G.UICorner_9 = Instance.new("UICorner")
G.UICorner_9.CornerRadius = UDim.new(0, 2)
G.UICorner_9.Parent = G.HubPip_3

-- UIGradient_16 (UIGradient)
G.UIGradient_16 = Instance.new("UIGradient")
G.UIGradient_16.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_16.Rotation = 90
G.UIGradient_16.Parent = G.HubPip_3

-- Divider_3 (Frame)
G.Divider_3 = Instance.new("Frame")
G.Divider_3.Name = "Divider"
G.Divider_3.AnchorPoint = Vector2.new(0, 1)
G.Divider_3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.Divider_3.BackgroundTransparency = 0.55000001192092896
G.Divider_3.BorderSizePixel = 0
G.Divider_3.Position = UDim2.new(0, 2, 1, -2)
G.Divider_3.Size = UDim2.new(1, -4, 0, 1)
G.Divider_3.Parent = G.UtilitiesSection

-- UIGradient_17 (UIGradient)
G.UIGradient_17 = Instance.new("UIGradient")
G.UIGradient_17.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(1, 1, 0)})
G.UIGradient_17.Parent = G.Divider_3

-- BYPASS_RAGDOLLRow (Frame)
G.BYPASS_RAGDOLLRow = Instance.new("Frame")
G.BYPASS_RAGDOLLRow.Name = "BYPASS_RAGDOLLRow"
G.BYPASS_RAGDOLLRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.BYPASS_RAGDOLLRow.BackgroundTransparency = 0.68500000238418579
G.BYPASS_RAGDOLLRow.BorderSizePixel = 0
G.BYPASS_RAGDOLLRow.LayoutOrder = 10
G.BYPASS_RAGDOLLRow.Size = UDim2.new(1, 0, 0, 36)
G.BYPASS_RAGDOLLRow.Parent = G.SettingsFrame

-- UICorner_17 (UICorner)
G.UICorner_17 = Instance.new("UICorner")
G.UICorner_17.CornerRadius = UDim.new(0, 9)
G.UICorner_17.Parent = G.BYPASS_RAGDOLLRow

-- UIGradient_27 (UIGradient)
G.UIGradient_27 = Instance.new("UIGradient")
G.UIGradient_27.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_27.Rotation = 90
G.UIGradient_27.Parent = G.BYPASS_RAGDOLLRow

-- UIStroke_10 (UIStroke)
G.UIStroke_10 = Instance.new("UIStroke")
G.UIStroke_10.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_10.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_10.Thickness = 0.80000001192092896
G.UIStroke_10.Transparency = 0.34999999403953552
G.UIStroke_10.Parent = G.BYPASS_RAGDOLLRow

-- TextLabel_3 (TextLabel)
G.TextLabel_3 = Instance.new("TextLabel")
G.TextLabel_3.BackgroundTransparency = 1
G.TextLabel_3.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_3.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_3.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_3.Text = "Bypass Ragdoll"
G.TextLabel_3.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_3.TextSize = 13
G.TextLabel_3.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_3.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_3.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_3.Parent = G.BYPASS_RAGDOLLRow

-- TextButton (TextButton)
G.TextButton = Instance.new("TextButton")
G.TextButton.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton.BorderSizePixel = 0
G.TextButton.ClipsDescendants = true
G.TextButton.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton.Size = UDim2.new(0, 34, 0, 18)
G.TextButton.AutoButtonColor = false
G.TextButton.Text = ""
G.TextButton.Parent = G.BYPASS_RAGDOLLRow

-- UICorner_18 (UICorner)
G.UICorner_18 = Instance.new("UICorner")
G.UICorner_18.CornerRadius = UDim.new(0, 12)
G.UICorner_18.Parent = G.TextButton

-- UIGradient_28 (UIGradient)
G.UIGradient_28 = Instance.new("UIGradient")
G.UIGradient_28.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_28.Parent = G.TextButton

-- Frame_2 (Frame)
G.Frame_2 = Instance.new("Frame")
G.Frame_2.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_2.BorderSizePixel = 0
G.Frame_2.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_2.Size = UDim2.new(0, 12, 0, 12)
G.Frame_2.Parent = G.TextButton

-- UICorner_19 (UICorner)
G.UICorner_19 = Instance.new("UICorner")
G.UICorner_19.CornerRadius = UDim.new(0, 12)
G.UICorner_19.Parent = G.Frame_2

-- HubHoverBar (Frame)
G.HubHoverBar = Instance.new("Frame")
G.HubHoverBar.Name = "HubHoverBar"
G.HubHoverBar.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar.BorderSizePixel = 0
G.HubHoverBar.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar.ZIndex = 4
G.HubHoverBar:SetAttribute("OrvynSolid", true)
G.HubHoverBar.Parent = G.BYPASS_RAGDOLLRow

-- UICorner_20 (UICorner)
G.UICorner_20 = Instance.new("UICorner")
G.UICorner_20.CornerRadius = UDim.new(0, 2)
G.UICorner_20.Parent = G.HubHoverBar

-- KeyLabel (TextLabel)
G.KeyLabel = Instance.new("TextLabel")
G.KeyLabel.Name = "KeyLabel"
G.KeyLabel.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel.BackgroundTransparency = 1
G.KeyLabel.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel.Text = ""
G.KeyLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel.TextSize = 10
G.KeyLabel.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel.Parent = G.BYPASS_RAGDOLLRow

-- ANTI_SWAPRow (Frame)
G.ANTI_SWAPRow = Instance.new("Frame")
G.ANTI_SWAPRow.Name = "ANTI_SWAPRow"
G.ANTI_SWAPRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.ANTI_SWAPRow.BackgroundTransparency = 0.68500000238418579
G.ANTI_SWAPRow.BorderSizePixel = 0
G.ANTI_SWAPRow.LayoutOrder = 150
G.ANTI_SWAPRow.Size = UDim2.new(1, 0, 0, 36)
G.ANTI_SWAPRow.Parent = G.SettingsFrame

-- UICorner_21 (UICorner)
G.UICorner_21 = Instance.new("UICorner")
G.UICorner_21.CornerRadius = UDim.new(0, 9)
G.UICorner_21.Parent = G.ANTI_SWAPRow

-- UIGradient_29 (UIGradient)
G.UIGradient_29 = Instance.new("UIGradient")
G.UIGradient_29.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_29.Rotation = 90
G.UIGradient_29.Parent = G.ANTI_SWAPRow

-- UIStroke_11 (UIStroke)
G.UIStroke_11 = Instance.new("UIStroke")
G.UIStroke_11.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_11.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_11.Thickness = 0.80000001192092896
G.UIStroke_11.Transparency = 0.34999999403953552
G.UIStroke_11.Parent = G.ANTI_SWAPRow

-- TextLabel_4 (TextLabel)
G.TextLabel_4 = Instance.new("TextLabel")
G.TextLabel_4.BackgroundTransparency = 1
G.TextLabel_4.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_4.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_4.Text = "Anti Swap"
G.TextLabel_4.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_4.TextSize = 13
G.TextLabel_4.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_4.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_4.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_4.Parent = G.ANTI_SWAPRow

-- TextButton_2 (TextButton)
G.TextButton_2 = Instance.new("TextButton")
G.TextButton_2.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_2.BorderSizePixel = 0
G.TextButton_2.ClipsDescendants = true
G.TextButton_2.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_2.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_2.AutoButtonColor = false
G.TextButton_2.Text = ""
G.TextButton_2.Parent = G.ANTI_SWAPRow

-- UICorner_22 (UICorner)
G.UICorner_22 = Instance.new("UICorner")
G.UICorner_22.CornerRadius = UDim.new(0, 12)
G.UICorner_22.Parent = G.TextButton_2

-- UIGradient_30 (UIGradient)
G.UIGradient_30 = Instance.new("UIGradient")
G.UIGradient_30.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_30.Parent = G.TextButton_2

-- Frame_3 (Frame)
G.Frame_3 = Instance.new("Frame")
G.Frame_3.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_3.BorderSizePixel = 0
G.Frame_3.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_3.Size = UDim2.new(0, 12, 0, 12)
G.Frame_3.Parent = G.TextButton_2

-- UICorner_23 (UICorner)
G.UICorner_23 = Instance.new("UICorner")
G.UICorner_23.CornerRadius = UDim.new(0, 12)
G.UICorner_23.Parent = G.Frame_3

-- HubHoverBar_2 (Frame)
G.HubHoverBar_2 = Instance.new("Frame")
G.HubHoverBar_2.Name = "HubHoverBar"
G.HubHoverBar_2.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_2.BorderSizePixel = 0
G.HubHoverBar_2.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_2.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_2.ZIndex = 4
G.HubHoverBar_2:SetAttribute("OrvynSolid", true)
G.HubHoverBar_2.Parent = G.ANTI_SWAPRow

-- UICorner_24 (UICorner)
G.UICorner_24 = Instance.new("UICorner")
G.UICorner_24.CornerRadius = UDim.new(0, 2)
G.UICorner_24.Parent = G.HubHoverBar_2

-- KeyLabel_2 (TextLabel)
G.KeyLabel_2 = Instance.new("TextLabel")
G.KeyLabel_2.Name = "KeyLabel"
G.KeyLabel_2.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_2.BackgroundTransparency = 1
G.KeyLabel_2.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_2.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_2.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_2.Text = ""
G.KeyLabel_2.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_2.TextSize = 10
G.KeyLabel_2.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_2.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_2.Parent = G.ANTI_SWAPRow

-- ANTI_RAGDOLLRow (Frame)
G.ANTI_RAGDOLLRow = Instance.new("Frame")
G.ANTI_RAGDOLLRow.Name = "ANTI_RAGDOLLRow"
G.ANTI_RAGDOLLRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.ANTI_RAGDOLLRow.BackgroundTransparency = 0.68500000238418579
G.ANTI_RAGDOLLRow.BorderSizePixel = 0
G.ANTI_RAGDOLLRow.LayoutOrder = 145
G.ANTI_RAGDOLLRow.Size = UDim2.new(1, 0, 0, 36)
G.ANTI_RAGDOLLRow.Parent = G.SettingsFrame

-- UICorner_25 (UICorner)
G.UICorner_25 = Instance.new("UICorner")
G.UICorner_25.CornerRadius = UDim.new(0, 9)
G.UICorner_25.Parent = G.ANTI_RAGDOLLRow

-- UIGradient_31 (UIGradient)
G.UIGradient_31 = Instance.new("UIGradient")
G.UIGradient_31.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_31.Rotation = 90
G.UIGradient_31.Parent = G.ANTI_RAGDOLLRow

-- UIStroke_12 (UIStroke)
G.UIStroke_12 = Instance.new("UIStroke")
G.UIStroke_12.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_12.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_12.Thickness = 0.80000001192092896
G.UIStroke_12.Transparency = 0.34999999403953552
G.UIStroke_12.Parent = G.ANTI_RAGDOLLRow

-- TextLabel_5 (TextLabel)
G.TextLabel_5 = Instance.new("TextLabel")
G.TextLabel_5.BackgroundTransparency = 1
G.TextLabel_5.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_5.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_5.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_5.Text = "Anti Ragdoll"
G.TextLabel_5.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_5.TextSize = 13
G.TextLabel_5.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_5.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_5.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_5.Parent = G.ANTI_RAGDOLLRow

-- TextButton_3 (TextButton)
G.TextButton_3 = Instance.new("TextButton")
G.TextButton_3.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_3.BorderSizePixel = 0
G.TextButton_3.ClipsDescendants = true
G.TextButton_3.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_3.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_3.AutoButtonColor = false
G.TextButton_3.Text = ""
G.TextButton_3.Parent = G.ANTI_RAGDOLLRow

-- UICorner_26 (UICorner)
G.UICorner_26 = Instance.new("UICorner")
G.UICorner_26.CornerRadius = UDim.new(0, 12)
G.UICorner_26.Parent = G.TextButton_3

-- UIGradient_32 (UIGradient)
G.UIGradient_32 = Instance.new("UIGradient")
G.UIGradient_32.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_32.Parent = G.TextButton_3

-- Frame_4 (Frame)
G.Frame_4 = Instance.new("Frame")
G.Frame_4.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_4.BorderSizePixel = 0
G.Frame_4.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_4.Size = UDim2.new(0, 12, 0, 12)
G.Frame_4.Parent = G.TextButton_3

-- UICorner_27 (UICorner)
G.UICorner_27 = Instance.new("UICorner")
G.UICorner_27.CornerRadius = UDim.new(0, 12)
G.UICorner_27.Parent = G.Frame_4

-- HubHoverBar_3 (Frame)
G.HubHoverBar_3 = Instance.new("Frame")
G.HubHoverBar_3.Name = "HubHoverBar"
G.HubHoverBar_3.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_3.BorderSizePixel = 0
G.HubHoverBar_3.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_3.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_3.ZIndex = 4
G.HubHoverBar_3:SetAttribute("OrvynSolid", true)
G.HubHoverBar_3.Parent = G.ANTI_RAGDOLLRow

-- UICorner_28 (UICorner)
G.UICorner_28 = Instance.new("UICorner")
G.UICorner_28.CornerRadius = UDim.new(0, 2)
G.UICorner_28.Parent = G.HubHoverBar_3

-- KeyLabel_3 (TextLabel)
G.KeyLabel_3 = Instance.new("TextLabel")
G.KeyLabel_3.Name = "KeyLabel"
G.KeyLabel_3.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_3.BackgroundTransparency = 1
G.KeyLabel_3.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_3.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_3.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_3.Text = ""
G.KeyLabel_3.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_3.TextSize = 10
G.KeyLabel_3.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_3.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_3.Parent = G.ANTI_RAGDOLLRow

-- AUTO_BLOCKRow (Frame)
G.AUTO_BLOCKRow = Instance.new("Frame")
G.AUTO_BLOCKRow.Name = "AUTO_BLOCKRow"
G.AUTO_BLOCKRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.AUTO_BLOCKRow.BackgroundTransparency = 0.68500000238418579
G.AUTO_BLOCKRow.BorderSizePixel = 0
G.AUTO_BLOCKRow.LayoutOrder = 20
G.AUTO_BLOCKRow.Size = UDim2.new(1, 0, 0, 36)
G.AUTO_BLOCKRow.Visible = false
G.AUTO_BLOCKRow.Parent = G.SettingsFrame

-- UICorner_29 (UICorner)
G.UICorner_29 = Instance.new("UICorner")
G.UICorner_29.CornerRadius = UDim.new(0, 9)
G.UICorner_29.Parent = G.AUTO_BLOCKRow

-- UIGradient_33 (UIGradient)
G.UIGradient_33 = Instance.new("UIGradient")
G.UIGradient_33.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_33.Rotation = 90
G.UIGradient_33.Parent = G.AUTO_BLOCKRow

-- UIStroke_13 (UIStroke)
G.UIStroke_13 = Instance.new("UIStroke")
G.UIStroke_13.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_13.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_13.Thickness = 0.80000001192092896
G.UIStroke_13.Transparency = 1
G.UIStroke_13.Parent = G.AUTO_BLOCKRow

-- TextLabel_6 (TextLabel)
G.TextLabel_6 = Instance.new("TextLabel")
G.TextLabel_6.BackgroundTransparency = 1
G.TextLabel_6.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_6.Size = UDim2.new(1, -90, 1, 0)
G.TextLabel_6.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_6.Text = "Auto Block"
G.TextLabel_6.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_6.TextSize = 13
G.TextLabel_6.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_6.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_6.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_6.Parent = G.AUTO_BLOCKRow

-- TextButton_4 (TextButton)
G.TextButton_4 = Instance.new("TextButton")
G.TextButton_4.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_4.BackgroundColor3 = Color3.fromRGB(50, 66, 76)
G.TextButton_4.BorderSizePixel = 0
G.TextButton_4.ClipsDescendants = true
G.TextButton_4.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_4.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_4.AutoButtonColor = false
G.TextButton_4.Text = ""
G.TextButton_4.Parent = G.AUTO_BLOCKRow

-- UICorner_30 (UICorner)
G.UICorner_30 = Instance.new("UICorner")
G.UICorner_30.CornerRadius = UDim.new(0, 12)
G.UICorner_30.Parent = G.TextButton_4

-- UIGradient_34 (UIGradient)
G.UIGradient_34 = Instance.new("UIGradient")
G.UIGradient_34.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_34.Enabled = false
G.UIGradient_34.Parent = G.TextButton_4

-- Frame_5 (Frame)
G.Frame_5 = Instance.new("Frame")
G.Frame_5.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_5.BackgroundColor3 = Color3.fromRGB(205, 228, 232)
G.Frame_5.BorderSizePixel = 0
G.Frame_5.Position = UDim2.new(0, 3, 0.5, 0)
G.Frame_5.Size = UDim2.new(0, 12, 0, 12)
G.Frame_5.Parent = G.TextButton_4

-- UICorner_31 (UICorner)
G.UICorner_31 = Instance.new("UICorner")
G.UICorner_31.CornerRadius = UDim.new(0, 12)
G.UICorner_31.Parent = G.Frame_5

-- HubHoverBar_4 (Frame)
G.HubHoverBar_4 = Instance.new("Frame")
G.HubHoverBar_4.Name = "HubHoverBar"
G.HubHoverBar_4.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_4.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_4.BorderSizePixel = 0
G.HubHoverBar_4.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_4.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_4.ZIndex = 4
G.HubHoverBar_4:SetAttribute("OrvynSolid", true)
G.HubHoverBar_4.Parent = G.AUTO_BLOCKRow

-- UICorner_32 (UICorner)
G.UICorner_32 = Instance.new("UICorner")
G.UICorner_32.CornerRadius = UDim.new(0, 2)
G.UICorner_32.Parent = G.HubHoverBar_4

-- KeyLabel_4 (TextLabel)
G.KeyLabel_4 = Instance.new("TextLabel")
G.KeyLabel_4.Name = "KeyLabel"
G.KeyLabel_4.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_4.BackgroundTransparency = 1
G.KeyLabel_4.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_4.Size = UDim2.new(1, -90, 1, 0)
G.KeyLabel_4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_4.Text = ""
G.KeyLabel_4.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_4.TextSize = 10
G.KeyLabel_4.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_4.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_4.Parent = G.AUTO_BLOCKRow

-- BlockSpeedArrow (TextButton)
G.BlockSpeedArrow = Instance.new("TextButton")
G.BlockSpeedArrow.Name = "BlockSpeedArrow"
G.BlockSpeedArrow.AnchorPoint = Vector2.new(1, 0.5)
G.BlockSpeedArrow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.BlockSpeedArrow.BackgroundTransparency = 0.25
G.BlockSpeedArrow.BorderSizePixel = 0
G.BlockSpeedArrow.Position = UDim2.new(1, -48, 0.5, 0)
G.BlockSpeedArrow.Size = UDim2.new(0, 20, 0, 20)
G.BlockSpeedArrow.AutoButtonColor = false
G.BlockSpeedArrow.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.BlockSpeedArrow.Text = ">"
G.BlockSpeedArrow.TextColor3 = Color3.fromRGB(160, 196, 200)
G.BlockSpeedArrow.TextSize = 12
G.BlockSpeedArrow.TextStrokeTransparency = 0.74000000953674316
G.BlockSpeedArrow.Parent = G.AUTO_BLOCKRow

-- UICorner_33 (UICorner)
G.UICorner_33 = Instance.new("UICorner")
G.UICorner_33.CornerRadius = UDim.new(0, 7)
G.UICorner_33.Parent = G.BlockSpeedArrow

-- BlockSpeedPanel (Frame)
G.BlockSpeedPanel = Instance.new("Frame")
G.BlockSpeedPanel.Name = "BlockSpeedPanel"
G.BlockSpeedPanel.BackgroundColor3 = Color3.fromRGB(19, 29, 36)
G.BlockSpeedPanel.BackgroundTransparency = 0.20000000298023224
G.BlockSpeedPanel.BorderSizePixel = 0
G.BlockSpeedPanel.ClipsDescendants = true
G.BlockSpeedPanel.LayoutOrder = 25
G.BlockSpeedPanel.Size = UDim2.new(1, -4, 0, 0)
G.BlockSpeedPanel.Visible = false
G.BlockSpeedPanel.Parent = G.SettingsFrame

-- UICorner_34 (UICorner)
G.UICorner_34 = Instance.new("UICorner")
G.UICorner_34.CornerRadius = UDim.new(0, 9)
G.UICorner_34.Parent = G.BlockSpeedPanel

-- Holder (Frame)
G.Holder = Instance.new("Frame")
G.Holder.Name = "Holder"
G.Holder.BackgroundTransparency = 1
G.Holder.Position = UDim2.new(0, 6, 0, 5)
G.Holder.Size = UDim2.new(1, -12, 0, 26)
G.Holder.Parent = G.BlockSpeedPanel

-- UIListLayout_5 (UIListLayout)
G.UIListLayout_5 = Instance.new("UIListLayout")
G.UIListLayout_5.FillDirection = Enum.FillDirection.Horizontal
G.UIListLayout_5.HorizontalAlignment = Enum.HorizontalAlignment.Center
G.UIListLayout_5.Padding = UDim.new(0, 5)
G.UIListLayout_5.SortOrder = Enum.SortOrder.LayoutOrder
G.UIListLayout_5.VerticalAlignment = Enum.VerticalAlignment.Center
G.UIListLayout_5.Parent = G.Holder

-- FastSpeedButton (TextButton)
G.FastSpeedButton = Instance.new("TextButton")
G.FastSpeedButton.Name = "FastSpeedButton"
G.FastSpeedButton.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.FastSpeedButton.BackgroundTransparency = 0.55000001192092896
G.FastSpeedButton.BorderSizePixel = 0
G.FastSpeedButton.LayoutOrder = 1
G.FastSpeedButton.Size = UDim2.new(0.3333333432674408, -4, 1, 0)
G.FastSpeedButton.AutoButtonColor = false
G.FastSpeedButton.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.FastSpeedButton.Text = "Fast"
G.FastSpeedButton.TextColor3 = Color3.fromRGB(160, 196, 200)
G.FastSpeedButton.TextSize = 11
G.FastSpeedButton.Parent = G.Holder

-- UICorner_35 (UICorner)
G.UICorner_35 = Instance.new("UICorner")
G.UICorner_35.CornerRadius = UDim.new(0, 9)
G.UICorner_35.Parent = G.FastSpeedButton

-- UIGradient_35 (UIGradient)
G.UIGradient_35 = Instance.new("UIGradient")
G.UIGradient_35.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_35.Rotation = 90
G.UIGradient_35.Parent = G.FastSpeedButton

-- NormalSpeedButton (TextButton)
G.NormalSpeedButton = Instance.new("TextButton")
G.NormalSpeedButton.Name = "NormalSpeedButton"
G.NormalSpeedButton.BackgroundColor3 = Color3.fromRGB(40, 62, 74)
G.NormalSpeedButton.BackgroundTransparency = 0.55000001192092896
G.NormalSpeedButton.BorderSizePixel = 0
G.NormalSpeedButton.LayoutOrder = 2
G.NormalSpeedButton.Size = UDim2.new(0.3333333432674408, -4, 1, 0)
G.NormalSpeedButton.AutoButtonColor = false
G.NormalSpeedButton.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.NormalSpeedButton.Text = "Normal"
G.NormalSpeedButton.TextColor3 = Color3.fromRGB(245, 245, 245)
G.NormalSpeedButton.TextSize = 11
G.NormalSpeedButton.Parent = G.Holder

-- UICorner_36 (UICorner)
G.UICorner_36 = Instance.new("UICorner")
G.UICorner_36.CornerRadius = UDim.new(0, 9)
G.UICorner_36.Parent = G.NormalSpeedButton

-- UIGradient_36 (UIGradient)
G.UIGradient_36 = Instance.new("UIGradient")
G.UIGradient_36.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_36.Rotation = 90
G.UIGradient_36.Parent = G.NormalSpeedButton

-- SlowSpeedButton (TextButton)
G.SlowSpeedButton = Instance.new("TextButton")
G.SlowSpeedButton.Name = "SlowSpeedButton"
G.SlowSpeedButton.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.SlowSpeedButton.BackgroundTransparency = 0.55000001192092896
G.SlowSpeedButton.BorderSizePixel = 0
G.SlowSpeedButton.LayoutOrder = 3
G.SlowSpeedButton.Size = UDim2.new(0.3333333432674408, -4, 1, 0)
G.SlowSpeedButton.AutoButtonColor = false
G.SlowSpeedButton.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.SlowSpeedButton.Text = "Slow"
G.SlowSpeedButton.TextColor3 = Color3.fromRGB(160, 196, 200)
G.SlowSpeedButton.TextSize = 11
G.SlowSpeedButton.Parent = G.Holder

-- UICorner_37 (UICorner)
G.UICorner_37 = Instance.new("UICorner")
G.UICorner_37.CornerRadius = UDim.new(0, 9)
G.UICorner_37.Parent = G.SlowSpeedButton

-- UIGradient_37 (UIGradient)
G.UIGradient_37 = Instance.new("UIGradient")
G.UIGradient_37.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_37.Rotation = 90
G.UIGradient_37.Parent = G.SlowSpeedButton

-- RESET_ON_BALLOONRow (Frame)
G.RESET_ON_BALLOONRow = Instance.new("Frame")
G.RESET_ON_BALLOONRow.Name = "RESET_ON_BALLOONRow"
G.RESET_ON_BALLOONRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.RESET_ON_BALLOONRow.BackgroundTransparency = 0.68500000238418579
G.RESET_ON_BALLOONRow.BorderSizePixel = 0
G.RESET_ON_BALLOONRow.LayoutOrder = 30
G.RESET_ON_BALLOONRow.Size = UDim2.new(1, 0, 0, 36)
G.RESET_ON_BALLOONRow.Parent = G.SettingsFrame

-- UICorner_38 (UICorner)
G.UICorner_38 = Instance.new("UICorner")
G.UICorner_38.CornerRadius = UDim.new(0, 9)
G.UICorner_38.Parent = G.RESET_ON_BALLOONRow

-- UIGradient_38 (UIGradient)
G.UIGradient_38 = Instance.new("UIGradient")
G.UIGradient_38.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_38.Rotation = 90
G.UIGradient_38.Parent = G.RESET_ON_BALLOONRow

-- UIStroke_14 (UIStroke)
G.UIStroke_14 = Instance.new("UIStroke")
G.UIStroke_14.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_14.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_14.Thickness = 0.80000001192092896
G.UIStroke_14.Transparency = 0.34999999403953552
G.UIStroke_14.Parent = G.RESET_ON_BALLOONRow

-- TextLabel_7 (TextLabel)
G.TextLabel_7 = Instance.new("TextLabel")
G.TextLabel_7.BackgroundTransparency = 1
G.TextLabel_7.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_7.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_7.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_7.Text = "Reset On Balloon"
G.TextLabel_7.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_7.TextSize = 13
G.TextLabel_7.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_7.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_7.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_7.Parent = G.RESET_ON_BALLOONRow

-- TextButton_5 (TextButton)
G.TextButton_5 = Instance.new("TextButton")
G.TextButton_5.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_5.BorderSizePixel = 0
G.TextButton_5.ClipsDescendants = true
G.TextButton_5.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_5.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_5.AutoButtonColor = false
G.TextButton_5.Text = ""
G.TextButton_5.Parent = G.RESET_ON_BALLOONRow

-- UICorner_39 (UICorner)
G.UICorner_39 = Instance.new("UICorner")
G.UICorner_39.CornerRadius = UDim.new(0, 12)
G.UICorner_39.Parent = G.TextButton_5

-- UIGradient_39 (UIGradient)
G.UIGradient_39 = Instance.new("UIGradient")
G.UIGradient_39.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_39.Parent = G.TextButton_5

-- Frame_6 (Frame)
G.Frame_6 = Instance.new("Frame")
G.Frame_6.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_6.BorderSizePixel = 0
G.Frame_6.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_6.Size = UDim2.new(0, 12, 0, 12)
G.Frame_6.Parent = G.TextButton_5

-- UICorner_40 (UICorner)
G.UICorner_40 = Instance.new("UICorner")
G.UICorner_40.CornerRadius = UDim.new(0, 12)
G.UICorner_40.Parent = G.Frame_6

-- HubHoverBar_5 (Frame)
G.HubHoverBar_5 = Instance.new("Frame")
G.HubHoverBar_5.Name = "HubHoverBar"
G.HubHoverBar_5.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_5.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_5.BorderSizePixel = 0
G.HubHoverBar_5.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_5.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_5.ZIndex = 4
G.HubHoverBar_5:SetAttribute("OrvynSolid", true)
G.HubHoverBar_5.Parent = G.RESET_ON_BALLOONRow

-- UICorner_41 (UICorner)
G.UICorner_41 = Instance.new("UICorner")
G.UICorner_41.CornerRadius = UDim.new(0, 2)
G.UICorner_41.Parent = G.HubHoverBar_5

-- KeyLabel_5 (TextLabel)
G.KeyLabel_5 = Instance.new("TextLabel")
G.KeyLabel_5.Name = "KeyLabel"
G.KeyLabel_5.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_5.BackgroundTransparency = 1
G.KeyLabel_5.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_5.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_5.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_5.Text = ""
G.KeyLabel_5.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_5.TextSize = 10
G.KeyLabel_5.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_5.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_5.Parent = G.RESET_ON_BALLOONRow

-- REMOVE_BALLOONRow (Frame)
G.REMOVE_BALLOONRow = Instance.new("Frame")
G.REMOVE_BALLOONRow.Name = "REMOVE_BALLOONRow"
G.REMOVE_BALLOONRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.REMOVE_BALLOONRow.BackgroundTransparency = 0.68500000238418579
G.REMOVE_BALLOONRow.BorderSizePixel = 0
G.REMOVE_BALLOONRow.LayoutOrder = 35
G.REMOVE_BALLOONRow.Size = UDim2.new(1, -8, 0, 48)
G.REMOVE_BALLOONRow.Visible = false
G.REMOVE_BALLOONRow.Parent = G.SettingsFrame

-- UICorner_42 (UICorner)
G.UICorner_42 = Instance.new("UICorner")
G.UICorner_42.CornerRadius = UDim.new(0, 9)
G.UICorner_42.Parent = G.REMOVE_BALLOONRow

-- UIGradient_40 (UIGradient)
G.UIGradient_40 = Instance.new("UIGradient")
G.UIGradient_40.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_40.Rotation = 90
G.UIGradient_40.Parent = G.REMOVE_BALLOONRow

-- UIStroke_15 (UIStroke)
G.UIStroke_15 = Instance.new("UIStroke")
G.UIStroke_15.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_15.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_15.Thickness = 0.80000001192092896
G.UIStroke_15.Transparency = 1
G.UIStroke_15.Parent = G.REMOVE_BALLOONRow

-- TextLabel_8 (TextLabel)
G.TextLabel_8 = Instance.new("TextLabel")
G.TextLabel_8.BackgroundTransparency = 1
G.TextLabel_8.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_8.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_8.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_8.Text = "Remover Balloon (locked: owner has no AdminCommands)"
G.TextLabel_8.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_8.TextSize = 12
G.TextLabel_8.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_8.TextTransparency = 0.44999998807907104
G.TextLabel_8.TextWrapped = true
G.TextLabel_8.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_8.Parent = G.REMOVE_BALLOONRow

-- TextButton_6 (TextButton)
G.TextButton_6 = Instance.new("TextButton")
G.TextButton_6.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_6.BackgroundColor3 = Color3.fromRGB(50, 66, 76)
G.TextButton_6.BorderSizePixel = 0
G.TextButton_6.ClipsDescendants = true
G.TextButton_6.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_6.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_6.AutoButtonColor = false
G.TextButton_6.Text = ""
G.TextButton_6.Parent = G.REMOVE_BALLOONRow

-- UICorner_43 (UICorner)
G.UICorner_43 = Instance.new("UICorner")
G.UICorner_43.CornerRadius = UDim.new(0, 12)
G.UICorner_43.Parent = G.TextButton_6

-- UIGradient_41 (UIGradient)
G.UIGradient_41 = Instance.new("UIGradient")
G.UIGradient_41.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_41.Enabled = false
G.UIGradient_41.Parent = G.TextButton_6

-- Frame_7 (Frame)
G.Frame_7 = Instance.new("Frame")
G.Frame_7.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_7.BackgroundColor3 = Color3.fromRGB(205, 228, 232)
G.Frame_7.BorderSizePixel = 0
G.Frame_7.Position = UDim2.new(0, 3, 0.5, 0)
G.Frame_7.Size = UDim2.new(0, 12, 0, 12)
G.Frame_7.Parent = G.TextButton_6

-- UICorner_44 (UICorner)
G.UICorner_44 = Instance.new("UICorner")
G.UICorner_44.CornerRadius = UDim.new(0, 12)
G.UICorner_44.Parent = G.Frame_7

-- HubHoverBar_6 (Frame)
G.HubHoverBar_6 = Instance.new("Frame")
G.HubHoverBar_6.Name = "HubHoverBar"
G.HubHoverBar_6.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_6.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_6.BorderSizePixel = 0
G.HubHoverBar_6.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_6.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_6.ZIndex = 4
G.HubHoverBar_6:SetAttribute("OrvynSolid", true)
G.HubHoverBar_6.Parent = G.REMOVE_BALLOONRow

-- UICorner_45 (UICorner)
G.UICorner_45 = Instance.new("UICorner")
G.UICorner_45.CornerRadius = UDim.new(0, 2)
G.UICorner_45.Parent = G.HubHoverBar_6

-- KeyLabel_6 (TextLabel)
G.KeyLabel_6 = Instance.new("TextLabel")
G.KeyLabel_6.Name = "KeyLabel"
G.KeyLabel_6.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_6.BackgroundTransparency = 1
G.KeyLabel_6.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_6.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_6.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_6.Text = ""
G.KeyLabel_6.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_6.TextSize = 10
G.KeyLabel_6.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_6.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_6.Parent = G.REMOVE_BALLOONRow

-- AUTO_FLASHRow (Frame)
G.AUTO_FLASHRow = Instance.new("Frame")
G.AUTO_FLASHRow.Name = "AUTO_FLASHRow"
G.AUTO_FLASHRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.AUTO_FLASHRow.BackgroundTransparency = 0.68500000238418579
G.AUTO_FLASHRow.BorderSizePixel = 0
G.AUTO_FLASHRow.LayoutOrder = 40
G.AUTO_FLASHRow.Size = UDim2.new(1, 0, 0, 36)
G.AUTO_FLASHRow.Visible = false
G.AUTO_FLASHRow.Parent = G.SettingsFrame

-- UICorner_46 (UICorner)
G.UICorner_46 = Instance.new("UICorner")
G.UICorner_46.CornerRadius = UDim.new(0, 9)
G.UICorner_46.Parent = G.AUTO_FLASHRow

-- UIGradient_42 (UIGradient)
G.UIGradient_42 = Instance.new("UIGradient")
G.UIGradient_42.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_42.Rotation = 90
G.UIGradient_42.Parent = G.AUTO_FLASHRow

-- UIStroke_16 (UIStroke)
G.UIStroke_16 = Instance.new("UIStroke")
G.UIStroke_16.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_16.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_16.Thickness = 0.80000001192092896
G.UIStroke_16.Transparency = 1
G.UIStroke_16.Parent = G.AUTO_FLASHRow

-- TextLabel_9 (TextLabel)
G.TextLabel_9 = Instance.new("TextLabel")
G.TextLabel_9.BackgroundTransparency = 1
G.TextLabel_9.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_9.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_9.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_9.Text = "Auto Flash"
G.TextLabel_9.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_9.TextSize = 13
G.TextLabel_9.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_9.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_9.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_9.Parent = G.AUTO_FLASHRow

-- TextButton_7 (TextButton)
G.TextButton_7 = Instance.new("TextButton")
G.TextButton_7.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_7.BackgroundColor3 = Color3.fromRGB(50, 66, 76)
G.TextButton_7.BorderSizePixel = 0
G.TextButton_7.ClipsDescendants = true
G.TextButton_7.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_7.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_7.AutoButtonColor = false
G.TextButton_7.Text = ""
G.TextButton_7.Parent = G.AUTO_FLASHRow

-- UICorner_47 (UICorner)
G.UICorner_47 = Instance.new("UICorner")
G.UICorner_47.CornerRadius = UDim.new(0, 12)
G.UICorner_47.Parent = G.TextButton_7

-- UIGradient_43 (UIGradient)
G.UIGradient_43 = Instance.new("UIGradient")
G.UIGradient_43.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_43.Enabled = false
G.UIGradient_43.Parent = G.TextButton_7

-- Frame_8 (Frame)
G.Frame_8 = Instance.new("Frame")
G.Frame_8.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_8.BackgroundColor3 = Color3.fromRGB(205, 228, 232)
G.Frame_8.BorderSizePixel = 0
G.Frame_8.Position = UDim2.new(0, 3, 0.5, 0)
G.Frame_8.Size = UDim2.new(0, 12, 0, 12)
G.Frame_8.Parent = G.TextButton_7

-- UICorner_48 (UICorner)
G.UICorner_48 = Instance.new("UICorner")
G.UICorner_48.CornerRadius = UDim.new(0, 12)
G.UICorner_48.Parent = G.Frame_8

-- HubHoverBar_7 (Frame)
G.HubHoverBar_7 = Instance.new("Frame")
G.HubHoverBar_7.Name = "HubHoverBar"
G.HubHoverBar_7.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_7.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_7.BorderSizePixel = 0
G.HubHoverBar_7.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_7.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_7.ZIndex = 4
G.HubHoverBar_7:SetAttribute("OrvynSolid", true)
G.HubHoverBar_7.Parent = G.AUTO_FLASHRow

-- UICorner_49 (UICorner)
G.UICorner_49 = Instance.new("UICorner")
G.UICorner_49.CornerRadius = UDim.new(0, 2)
G.UICorner_49.Parent = G.HubHoverBar_7

-- KeyLabel_7 (TextLabel)
G.KeyLabel_7 = Instance.new("TextLabel")
G.KeyLabel_7.Name = "KeyLabel"
G.KeyLabel_7.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_7.BackgroundTransparency = 1
G.KeyLabel_7.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_7.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_7.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_7.Text = ""
G.KeyLabel_7.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_7.TextSize = 10
G.KeyLabel_7.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_7.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_7.Parent = G.AUTO_FLASHRow

-- GRAB_ON_LEAVE_FLASHRow (Frame)
G.GRAB_ON_LEAVE_FLASHRow = Instance.new("Frame")
G.GRAB_ON_LEAVE_FLASHRow.Name = "GRAB_ON_LEAVE_FLASHRow"
G.GRAB_ON_LEAVE_FLASHRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.GRAB_ON_LEAVE_FLASHRow.BackgroundTransparency = 0.68500000238418579
G.GRAB_ON_LEAVE_FLASHRow.BorderSizePixel = 0
G.GRAB_ON_LEAVE_FLASHRow.LayoutOrder = 41
G.GRAB_ON_LEAVE_FLASHRow.Size = UDim2.new(1, 0, 0, 36)
G.GRAB_ON_LEAVE_FLASHRow.Visible = false
G.GRAB_ON_LEAVE_FLASHRow.Parent = G.SettingsFrame

-- UICorner_50 (UICorner)
G.UICorner_50 = Instance.new("UICorner")
G.UICorner_50.CornerRadius = UDim.new(0, 9)
G.UICorner_50.Parent = G.GRAB_ON_LEAVE_FLASHRow

-- UIGradient_44 (UIGradient)
G.UIGradient_44 = Instance.new("UIGradient")
G.UIGradient_44.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_44.Rotation = 90
G.UIGradient_44.Parent = G.GRAB_ON_LEAVE_FLASHRow

-- UIStroke_17 (UIStroke)
G.UIStroke_17 = Instance.new("UIStroke")
G.UIStroke_17.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_17.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_17.Thickness = 0.80000001192092896
G.UIStroke_17.Transparency = 1
G.UIStroke_17.Parent = G.GRAB_ON_LEAVE_FLASHRow

-- TextLabel_10 (TextLabel)
G.TextLabel_10 = Instance.new("TextLabel")
G.TextLabel_10.BackgroundTransparency = 1
G.TextLabel_10.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_10.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_10.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_10.Text = "Grab On Leave"
G.TextLabel_10.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_10.TextSize = 13
G.TextLabel_10.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_10.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_10.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_10.Parent = G.GRAB_ON_LEAVE_FLASHRow

-- TextButton_8 (TextButton)
G.TextButton_8 = Instance.new("TextButton")
G.TextButton_8.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_8.BackgroundColor3 = Color3.fromRGB(50, 66, 76)
G.TextButton_8.BorderSizePixel = 0
G.TextButton_8.ClipsDescendants = true
G.TextButton_8.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_8.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_8.AutoButtonColor = false
G.TextButton_8.Text = ""
G.TextButton_8.Parent = G.GRAB_ON_LEAVE_FLASHRow

-- UICorner_51 (UICorner)
G.UICorner_51 = Instance.new("UICorner")
G.UICorner_51.CornerRadius = UDim.new(0, 12)
G.UICorner_51.Parent = G.TextButton_8

-- UIGradient_45 (UIGradient)
G.UIGradient_45 = Instance.new("UIGradient")
G.UIGradient_45.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_45.Enabled = false
G.UIGradient_45.Parent = G.TextButton_8

-- Frame_9 (Frame)
G.Frame_9 = Instance.new("Frame")
G.Frame_9.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_9.BackgroundColor3 = Color3.fromRGB(205, 228, 232)
G.Frame_9.BorderSizePixel = 0
G.Frame_9.Position = UDim2.new(0, 3, 0.5, 0)
G.Frame_9.Size = UDim2.new(0, 12, 0, 12)
G.Frame_9.Parent = G.TextButton_8

-- UICorner_52 (UICorner)
G.UICorner_52 = Instance.new("UICorner")
G.UICorner_52.CornerRadius = UDim.new(0, 12)
G.UICorner_52.Parent = G.Frame_9

-- HubHoverBar_8 (Frame)
G.HubHoverBar_8 = Instance.new("Frame")
G.HubHoverBar_8.Name = "HubHoverBar"
G.HubHoverBar_8.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_8.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_8.BorderSizePixel = 0
G.HubHoverBar_8.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_8.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_8.ZIndex = 4
G.HubHoverBar_8:SetAttribute("OrvynSolid", true)
G.HubHoverBar_8.Parent = G.GRAB_ON_LEAVE_FLASHRow

-- UICorner_53 (UICorner)
G.UICorner_53 = Instance.new("UICorner")
G.UICorner_53.CornerRadius = UDim.new(0, 2)
G.UICorner_53.Parent = G.HubHoverBar_8

-- KeyLabel_8 (TextLabel)
G.KeyLabel_8 = Instance.new("TextLabel")
G.KeyLabel_8.Name = "KeyLabel"
G.KeyLabel_8.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_8.BackgroundTransparency = 1
G.KeyLabel_8.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_8.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_8.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_8.Text = ""
G.KeyLabel_8.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_8.TextSize = 10
G.KeyLabel_8.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_8.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_8.Parent = G.GRAB_ON_LEAVE_FLASHRow

-- FlashSpeedRow (Frame)
G.FlashSpeedRow = Instance.new("Frame")
G.FlashSpeedRow.Name = "FlashSpeedRow"
G.FlashSpeedRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.FlashSpeedRow.BackgroundTransparency = 0.68500000238418579
G.FlashSpeedRow.BorderSizePixel = 0
G.FlashSpeedRow.LayoutOrder = 50
G.FlashSpeedRow.Size = UDim2.new(1, -4, 0, 31)
G.FlashSpeedRow.Visible = false
G.FlashSpeedRow.Parent = G.SettingsFrame

-- UICorner_54 (UICorner)
G.UICorner_54 = Instance.new("UICorner")
G.UICorner_54.CornerRadius = UDim.new(0, 9)
G.UICorner_54.Parent = G.FlashSpeedRow

-- UIGradient_46 (UIGradient)
G.UIGradient_46 = Instance.new("UIGradient")
G.UIGradient_46.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_46.Rotation = 90
G.UIGradient_46.Parent = G.FlashSpeedRow

-- TextLabel_11 (TextLabel)
G.TextLabel_11 = Instance.new("TextLabel")
G.TextLabel_11.BackgroundTransparency = 1
G.TextLabel_11.Position = UDim2.new(0, 9, 0, 0)
G.TextLabel_11.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_11.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_11.Text = "Speed"
G.TextLabel_11.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_11.TextSize = 12
G.TextLabel_11.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_11.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_11.Parent = G.FlashSpeedRow

-- TextLabel_12 (TextLabel)
G.TextLabel_12 = Instance.new("TextLabel")
G.TextLabel_12.AnchorPoint = Vector2.new(1, 0.5)
G.TextLabel_12.BackgroundTransparency = 1
G.TextLabel_12.Position = UDim2.new(1, -9, 0.5, 0)
G.TextLabel_12.Size = UDim2.new(0, 34, 0, 18)
G.TextLabel_12.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_12.Text = "300"
G.TextLabel_12.TextColor3 = Color3.fromRGB(85, 85, 90)
G.TextLabel_12.TextSize = 11
G.TextLabel_12.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_12.Parent = G.FlashSpeedRow

-- FlashSpeedSlider (Frame)
G.FlashSpeedSlider = Instance.new("Frame")
G.FlashSpeedSlider.Name = "FlashSpeedSlider"
G.FlashSpeedSlider.BackgroundTransparency = 1
G.FlashSpeedSlider.LayoutOrder = 51
G.FlashSpeedSlider.Size = UDim2.new(1, -4, 0, 28)
G.FlashSpeedSlider.Visible = false
G.FlashSpeedSlider.Parent = G.SettingsFrame

-- Frame_10 (Frame)
G.Frame_10 = Instance.new("Frame")
G.Frame_10.Active = true
G.Frame_10.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_10.BackgroundColor3 = Color3.fromRGB(50, 66, 76)
G.Frame_10.BorderSizePixel = 0
G.Frame_10.Position = UDim2.new(0, 9, 0.5, 0)
G.Frame_10.Size = UDim2.new(1, -18, 0, 6)
G.Frame_10.Parent = G.FlashSpeedSlider

-- UICorner_55 (UICorner)
G.UICorner_55 = Instance.new("UICorner")
G.UICorner_55.CornerRadius = UDim.new(0, 12)
G.UICorner_55.Parent = G.Frame_10

-- Frame_11 (Frame)
G.Frame_11 = Instance.new("Frame")
G.Frame_11.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.Frame_11.BackgroundTransparency = 0.2199999988079071
G.Frame_11.BorderSizePixel = 0
G.Frame_11.Size = UDim2.new(0.4285714328289032, 0, 1, 0)
G.Frame_11.Parent = G.Frame_10

-- UICorner_56 (UICorner)
G.UICorner_56 = Instance.new("UICorner")
G.UICorner_56.CornerRadius = UDim.new(0, 12)
G.UICorner_56.Parent = G.Frame_11

-- Frame_12 (Frame)
G.Frame_12 = Instance.new("Frame")
G.Frame_12.AnchorPoint = Vector2.new(0.5, 0.5)
G.Frame_12.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_12.BorderSizePixel = 0
G.Frame_12.Position = UDim2.new(0.4285714328289032, 0, 0.5, 0)
G.Frame_12.Size = UDim2.new(0, 14, 0, 14)
G.Frame_12.Parent = G.Frame_10

-- UICorner_57 (UICorner)
G.UICorner_57 = Instance.new("UICorner")
G.UICorner_57.CornerRadius = UDim.new(0, 12)
G.UICorner_57.Parent = G.Frame_12

-- CloneControlSection (TextLabel)
G.CloneControlSection = Instance.new("TextLabel")
G.CloneControlSection.Name = "CloneControlSection"
G.CloneControlSection.BackgroundTransparency = 1
G.CloneControlSection.LayoutOrder = 1
G.CloneControlSection.Size = UDim2.new(1, -4, 0, 18)
G.CloneControlSection.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.CloneControlSection.Text = "CLONE CONTROL"
G.CloneControlSection.TextColor3 = Color3.fromRGB(255, 255, 255)
G.CloneControlSection.TextSize = 10
G.CloneControlSection.TextXAlignment = Enum.TextXAlignment.Left
G.CloneControlSection.Parent = G.SettingsFrame

-- UIGradient_47 (UIGradient)
G.UIGradient_47 = Instance.new("UIGradient")
G.UIGradient_47.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(38, 38, 42)), ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))})
G.UIGradient_47.Rotation = 203.05722045898438
G.UIGradient_47.Parent = G.CloneControlSection

-- UIPadding_6 (UIPadding)
G.UIPadding_6 = Instance.new("UIPadding")
G.UIPadding_6.PaddingLeft = UDim.new(0, 11)
G.UIPadding_6.Parent = G.CloneControlSection

-- HubPip_5 (Frame)
G.HubPip_5 = Instance.new("Frame")
G.HubPip_5.Name = "HubPip"
G.HubPip_5.AnchorPoint = Vector2.new(0, 0.5)
G.HubPip_5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.HubPip_5.BorderSizePixel = 0
G.HubPip_5.Position = UDim2.new(0, -9, 0.5, -2)
G.HubPip_5.Size = UDim2.new(0, 3, 0, 10)
G.HubPip_5:SetAttribute("OrvynSolid", true)
G.HubPip_5.Parent = G.CloneControlSection

-- UICorner_58 (UICorner)
G.UICorner_58 = Instance.new("UICorner")
G.UICorner_58.CornerRadius = UDim.new(0, 2)
G.UICorner_58.Parent = G.HubPip_5

-- UIGradient_48 (UIGradient)
G.UIGradient_48 = Instance.new("UIGradient")
G.UIGradient_48.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_48.Rotation = 90
G.UIGradient_48.Parent = G.HubPip_5

-- Divider_5 (Frame)
G.Divider_5 = Instance.new("Frame")
G.Divider_5.Name = "Divider"
G.Divider_5.AnchorPoint = Vector2.new(0, 1)
G.Divider_5.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.Divider_5.BackgroundTransparency = 0.55000001192092896
G.Divider_5.BorderSizePixel = 0
G.Divider_5.Position = UDim2.new(0, 2, 1, -2)
G.Divider_5.Size = UDim2.new(1, -4, 0, 1)
G.Divider_5.Parent = G.CloneControlSection

-- UIGradient_49 (UIGradient)
G.UIGradient_49 = Instance.new("UIGradient")
G.UIGradient_49.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(1, 1, 0)})
G.UIGradient_49.Parent = G.Divider_5

-- AUTO_PUT_CLONERow (Frame)
G.AUTO_PUT_CLONERow = Instance.new("Frame")
G.AUTO_PUT_CLONERow.Name = "AUTO_PUT_CLONERow"
G.AUTO_PUT_CLONERow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.AUTO_PUT_CLONERow.BackgroundTransparency = 0.68500000238418579
G.AUTO_PUT_CLONERow.BorderSizePixel = 0
G.AUTO_PUT_CLONERow.LayoutOrder = 1000
G.AUTO_PUT_CLONERow.Size = UDim2.new(1, 0, 0, 36)
G.AUTO_PUT_CLONERow.Parent = G.SettingsFrame

-- UICorner_59 (UICorner)
G.UICorner_59 = Instance.new("UICorner")
G.UICorner_59.CornerRadius = UDim.new(0, 9)
G.UICorner_59.Parent = G.AUTO_PUT_CLONERow

-- UIGradient_50 (UIGradient)
G.UIGradient_50 = Instance.new("UIGradient")
G.UIGradient_50.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_50.Rotation = 90
G.UIGradient_50.Parent = G.AUTO_PUT_CLONERow

-- UIStroke_18 (UIStroke)
G.UIStroke_18 = Instance.new("UIStroke")
G.UIStroke_18.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_18.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_18.Thickness = 0.80000001192092896
G.UIStroke_18.Transparency = 1
G.UIStroke_18.Parent = G.AUTO_PUT_CLONERow

-- TextLabel_13 (TextLabel)
G.TextLabel_13 = Instance.new("TextLabel")
G.TextLabel_13.BackgroundTransparency = 1
G.TextLabel_13.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_13.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_13.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_13.Text = "Auto Giant Potion"
G.TextLabel_13.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_13.TextSize = 13
G.TextLabel_13.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_13.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_13.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_13.Parent = G.AUTO_PUT_CLONERow

-- TextButton_9 (TextButton)
G.TextButton_9 = Instance.new("TextButton")
G.TextButton_9.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_9.BackgroundColor3 = Color3.fromRGB(50, 66, 76)
G.TextButton_9.BorderSizePixel = 0
G.TextButton_9.ClipsDescendants = true
G.TextButton_9.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_9.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_9.AutoButtonColor = false
G.TextButton_9.Text = ""
G.TextButton_9.Parent = G.AUTO_PUT_CLONERow

-- UICorner_60 (UICorner)
G.UICorner_60 = Instance.new("UICorner")
G.UICorner_60.CornerRadius = UDim.new(0, 12)
G.UICorner_60.Parent = G.TextButton_9

-- UIGradient_51 (UIGradient)
G.UIGradient_51 = Instance.new("UIGradient")
G.UIGradient_51.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_51.Enabled = false
G.UIGradient_51.Parent = G.TextButton_9

-- Frame_13 (Frame)
G.Frame_13 = Instance.new("Frame")
G.Frame_13.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_13.BackgroundColor3 = Color3.fromRGB(205, 228, 232)
G.Frame_13.BorderSizePixel = 0
G.Frame_13.Position = UDim2.new(0, 3, 0.5, 0)
G.Frame_13.Size = UDim2.new(0, 12, 0, 12)
G.Frame_13.Parent = G.TextButton_9

-- UICorner_61 (UICorner)
G.UICorner_61 = Instance.new("UICorner")
G.UICorner_61.CornerRadius = UDim.new(0, 12)
G.UICorner_61.Parent = G.Frame_13

-- HubHoverBar_9 (Frame)
G.HubHoverBar_9 = Instance.new("Frame")
G.HubHoverBar_9.Name = "HubHoverBar"
G.HubHoverBar_9.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_9.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_9.BorderSizePixel = 0
G.HubHoverBar_9.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_9.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_9.ZIndex = 4
G.HubHoverBar_9:SetAttribute("OrvynSolid", true)
G.HubHoverBar_9.Parent = G.AUTO_PUT_CLONERow

-- UICorner_62 (UICorner)
G.UICorner_62 = Instance.new("UICorner")
G.UICorner_62.CornerRadius = UDim.new(0, 2)
G.UICorner_62.Parent = G.HubHoverBar_9

-- KeyLabel_9 (TextLabel)
G.KeyLabel_9 = Instance.new("TextLabel")
G.KeyLabel_9.Name = "KeyLabel"
G.KeyLabel_9.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_9.BackgroundTransparency = 1
G.KeyLabel_9.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_9.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_9.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_9.Text = ""
G.KeyLabel_9.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_9.TextSize = 10
G.KeyLabel_9.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_9.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_9.Parent = G.AUTO_PUT_CLONERow

-- AUTO_CLONERow (Frame)
G.AUTO_CLONERow = Instance.new("Frame")
G.AUTO_CLONERow.Name = "AUTO_CLONERow"
G.AUTO_CLONERow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.AUTO_CLONERow.BackgroundTransparency = 0.68500000238418579
G.AUTO_CLONERow.BorderSizePixel = 0
G.AUTO_CLONERow.LayoutOrder = 12
G.AUTO_CLONERow.Size = UDim2.new(1, 0, 0, 36)
G.AUTO_CLONERow.Parent = G.SettingsFrame

-- UICorner_63 (UICorner)
G.UICorner_63 = Instance.new("UICorner")
G.UICorner_63.CornerRadius = UDim.new(0, 9)
G.UICorner_63.Parent = G.AUTO_CLONERow

-- UIGradient_52 (UIGradient)
G.UIGradient_52 = Instance.new("UIGradient")
G.UIGradient_52.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_52.Rotation = 90
G.UIGradient_52.Parent = G.AUTO_CLONERow

-- UIStroke_19 (UIStroke)
G.UIStroke_19 = Instance.new("UIStroke")
G.UIStroke_19.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_19.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_19.Thickness = 0.80000001192092896
G.UIStroke_19.Transparency = 0.34999999403953552
G.UIStroke_19.Parent = G.AUTO_CLONERow

-- TextLabel_14 (TextLabel)
G.TextLabel_14 = Instance.new("TextLabel")
G.TextLabel_14.BackgroundTransparency = 1
G.TextLabel_14.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_14.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_14.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_14.Text = "Auto Clone"
G.TextLabel_14.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_14.TextSize = 13
G.TextLabel_14.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_14.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_14.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_14.Parent = G.AUTO_CLONERow

-- TextButton_10 (TextButton)
G.TextButton_10 = Instance.new("TextButton")
G.TextButton_10.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_10.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_10.BorderSizePixel = 0
G.TextButton_10.ClipsDescendants = true
G.TextButton_10.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_10.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_10.AutoButtonColor = false
G.TextButton_10.Text = ""
G.TextButton_10.Parent = G.AUTO_CLONERow

-- UICorner_64 (UICorner)
G.UICorner_64 = Instance.new("UICorner")
G.UICorner_64.CornerRadius = UDim.new(0, 12)
G.UICorner_64.Parent = G.TextButton_10

-- UIGradient_53 (UIGradient)
G.UIGradient_53 = Instance.new("UIGradient")
G.UIGradient_53.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_53.Parent = G.TextButton_10

-- Frame_14 (Frame)
G.Frame_14 = Instance.new("Frame")
G.Frame_14.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_14.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_14.BorderSizePixel = 0
G.Frame_14.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_14.Size = UDim2.new(0, 12, 0, 12)
G.Frame_14.Parent = G.TextButton_10

-- UICorner_65 (UICorner)
G.UICorner_65 = Instance.new("UICorner")
G.UICorner_65.CornerRadius = UDim.new(0, 12)
G.UICorner_65.Parent = G.Frame_14

-- HubHoverBar_10 (Frame)
G.HubHoverBar_10 = Instance.new("Frame")
G.HubHoverBar_10.Name = "HubHoverBar"
G.HubHoverBar_10.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_10.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_10.BorderSizePixel = 0
G.HubHoverBar_10.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_10.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_10.ZIndex = 4
G.HubHoverBar_10:SetAttribute("OrvynSolid", true)
G.HubHoverBar_10.Parent = G.AUTO_CLONERow

-- UICorner_66 (UICorner)
G.UICorner_66 = Instance.new("UICorner")
G.UICorner_66.CornerRadius = UDim.new(0, 2)
G.UICorner_66.Parent = G.HubHoverBar_10

-- KeyLabel_10 (TextLabel)
G.KeyLabel_10 = Instance.new("TextLabel")
G.KeyLabel_10.Name = "KeyLabel"
G.KeyLabel_10.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_10.BackgroundTransparency = 1
G.KeyLabel_10.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_10.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_10.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_10.Text = ""
G.KeyLabel_10.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_10.TextSize = 10
G.KeyLabel_10.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_10.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_10.Parent = G.AUTO_CLONERow

-- AUTO_BLOCK_CLONERow (Frame)
G.AUTO_BLOCK_CLONERow = Instance.new("Frame")
G.AUTO_BLOCK_CLONERow.Name = "AUTO_BLOCK_CLONERow"
G.AUTO_BLOCK_CLONERow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.AUTO_BLOCK_CLONERow.BackgroundTransparency = 0.68500000238418579
G.AUTO_BLOCK_CLONERow.BorderSizePixel = 0
G.AUTO_BLOCK_CLONERow.LayoutOrder = 13
G.AUTO_BLOCK_CLONERow.Size = UDim2.new(1, 0, 0, 36)
G.AUTO_BLOCK_CLONERow.Parent = G.SettingsFrame

-- UICorner_67 (UICorner)
G.UICorner_67 = Instance.new("UICorner")
G.UICorner_67.CornerRadius = UDim.new(0, 9)
G.UICorner_67.Parent = G.AUTO_BLOCK_CLONERow

-- UIGradient_54 (UIGradient)
G.UIGradient_54 = Instance.new("UIGradient")
G.UIGradient_54.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_54.Rotation = 90
G.UIGradient_54.Parent = G.AUTO_BLOCK_CLONERow

-- UIStroke_20 (UIStroke)
G.UIStroke_20 = Instance.new("UIStroke")
G.UIStroke_20.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_20.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_20.Thickness = 0.80000001192092896
G.UIStroke_20.Transparency = 0.34999999403953552
G.UIStroke_20.Parent = G.AUTO_BLOCK_CLONERow

-- TextLabel_15 (TextLabel)
G.TextLabel_15 = Instance.new("TextLabel")
G.TextLabel_15.BackgroundTransparency = 1
G.TextLabel_15.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_15.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_15.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_15.Text = "Auto Block"
G.TextLabel_15.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_15.TextSize = 13
G.TextLabel_15.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_15.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_15.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_15.Parent = G.AUTO_BLOCK_CLONERow

-- TextButton_11 (TextButton)
G.TextButton_11 = Instance.new("TextButton")
G.TextButton_11.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_11.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_11.BorderSizePixel = 0
G.TextButton_11.ClipsDescendants = true
G.TextButton_11.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_11.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_11.AutoButtonColor = false
G.TextButton_11.Text = ""
G.TextButton_11.Parent = G.AUTO_BLOCK_CLONERow

-- UICorner_68 (UICorner)
G.UICorner_68 = Instance.new("UICorner")
G.UICorner_68.CornerRadius = UDim.new(0, 12)
G.UICorner_68.Parent = G.TextButton_11

-- UIGradient_55 (UIGradient)
G.UIGradient_55 = Instance.new("UIGradient")
G.UIGradient_55.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_55.Parent = G.TextButton_11

-- Frame_15 (Frame)
G.Frame_15 = Instance.new("Frame")
G.Frame_15.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_15.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_15.BorderSizePixel = 0
G.Frame_15.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_15.Size = UDim2.new(0, 12, 0, 12)
G.Frame_15.Parent = G.TextButton_11

-- UICorner_69 (UICorner)
G.UICorner_69 = Instance.new("UICorner")
G.UICorner_69.CornerRadius = UDim.new(0, 12)
G.UICorner_69.Parent = G.Frame_15

-- HubHoverBar_11 (Frame)
G.HubHoverBar_11 = Instance.new("Frame")
G.HubHoverBar_11.Name = "HubHoverBar"
G.HubHoverBar_11.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_11.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_11.BorderSizePixel = 0
G.HubHoverBar_11.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_11.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_11.ZIndex = 4
G.HubHoverBar_11:SetAttribute("OrvynSolid", true)
G.HubHoverBar_11.Parent = G.AUTO_BLOCK_CLONERow

-- UICorner_70 (UICorner)
G.UICorner_70 = Instance.new("UICorner")
G.UICorner_70.CornerRadius = UDim.new(0, 2)
G.UICorner_70.Parent = G.HubHoverBar_11

-- KeyLabel_11 (TextLabel)
G.KeyLabel_11 = Instance.new("TextLabel")
G.KeyLabel_11.Name = "KeyLabel"
G.KeyLabel_11.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_11.BackgroundTransparency = 1
G.KeyLabel_11.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_11.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_11.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_11.Text = ""
G.KeyLabel_11.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_11.TextSize = 10
G.KeyLabel_11.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_11.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_11.Parent = G.AUTO_BLOCK_CLONERow

-- GRAB_ON_LEAVE_CLONERow (Frame)
G.GRAB_ON_LEAVE_CLONERow = Instance.new("Frame")
G.GRAB_ON_LEAVE_CLONERow.Name = "GRAB_ON_LEAVE_CLONERow"
G.GRAB_ON_LEAVE_CLONERow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.GRAB_ON_LEAVE_CLONERow.BackgroundTransparency = 0.68500000238418579
G.GRAB_ON_LEAVE_CLONERow.BorderSizePixel = 0
G.GRAB_ON_LEAVE_CLONERow.LayoutOrder = 14
G.GRAB_ON_LEAVE_CLONERow.Size = UDim2.new(1, 0, 0, 36)
G.GRAB_ON_LEAVE_CLONERow.Parent = G.SettingsFrame

-- UICorner_71 (UICorner)
G.UICorner_71 = Instance.new("UICorner")
G.UICorner_71.CornerRadius = UDim.new(0, 9)
G.UICorner_71.Parent = G.GRAB_ON_LEAVE_CLONERow

-- UIGradient_56 (UIGradient)
G.UIGradient_56 = Instance.new("UIGradient")
G.UIGradient_56.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_56.Rotation = 90
G.UIGradient_56.Parent = G.GRAB_ON_LEAVE_CLONERow

-- UIStroke_21 (UIStroke)
G.UIStroke_21 = Instance.new("UIStroke")
G.UIStroke_21.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_21.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_21.Thickness = 0.80000001192092896
G.UIStroke_21.Transparency = 0.34999999403953552
G.UIStroke_21.Parent = G.GRAB_ON_LEAVE_CLONERow

-- TextLabel_16 (TextLabel)
G.TextLabel_16 = Instance.new("TextLabel")
G.TextLabel_16.BackgroundTransparency = 1
G.TextLabel_16.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_16.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_16.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_16.Text = "Grab On Leave"
G.TextLabel_16.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_16.TextSize = 13
G.TextLabel_16.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_16.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_16.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_16.Parent = G.GRAB_ON_LEAVE_CLONERow

-- TextButton_12 (TextButton)
G.TextButton_12 = Instance.new("TextButton")
G.TextButton_12.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_12.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_12.BorderSizePixel = 0
G.TextButton_12.ClipsDescendants = true
G.TextButton_12.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_12.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_12.AutoButtonColor = false
G.TextButton_12.Text = ""
G.TextButton_12.Parent = G.GRAB_ON_LEAVE_CLONERow

-- UICorner_72 (UICorner)
G.UICorner_72 = Instance.new("UICorner")
G.UICorner_72.CornerRadius = UDim.new(0, 12)
G.UICorner_72.Parent = G.TextButton_12

-- UIGradient_57 (UIGradient)
G.UIGradient_57 = Instance.new("UIGradient")
G.UIGradient_57.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_57.Parent = G.TextButton_12

-- Frame_16 (Frame)
G.Frame_16 = Instance.new("Frame")
G.Frame_16.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_16.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_16.BorderSizePixel = 0
G.Frame_16.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_16.Size = UDim2.new(0, 12, 0, 12)
G.Frame_16.Parent = G.TextButton_12

-- UICorner_73 (UICorner)
G.UICorner_73 = Instance.new("UICorner")
G.UICorner_73.CornerRadius = UDim.new(0, 12)
G.UICorner_73.Parent = G.Frame_16

-- HubHoverBar_12 (Frame)
G.HubHoverBar_12 = Instance.new("Frame")
G.HubHoverBar_12.Name = "HubHoverBar"
G.HubHoverBar_12.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_12.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_12.BorderSizePixel = 0
G.HubHoverBar_12.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_12.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_12.ZIndex = 4
G.HubHoverBar_12:SetAttribute("OrvynSolid", true)
G.HubHoverBar_12.Parent = G.GRAB_ON_LEAVE_CLONERow

-- UICorner_74 (UICorner)
G.UICorner_74 = Instance.new("UICorner")
G.UICorner_74.CornerRadius = UDim.new(0, 2)
G.UICorner_74.Parent = G.HubHoverBar_12

-- KeyLabel_12 (TextLabel)
G.KeyLabel_12 = Instance.new("TextLabel")
G.KeyLabel_12.Name = "KeyLabel"
G.KeyLabel_12.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_12.BackgroundTransparency = 1
G.KeyLabel_12.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_12.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_12.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_12.Text = ""
G.KeyLabel_12.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_12.TextSize = 10
G.KeyLabel_12.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_12.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_12.Parent = G.GRAB_ON_LEAVE_CLONERow

-- ESP_APRow (Frame)
G.ESP_APRow = Instance.new("Frame")
G.ESP_APRow.Name = "ESP_APRow"
G.ESP_APRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.ESP_APRow.BackgroundTransparency = 0.68500000238418579
G.ESP_APRow.BorderSizePixel = 0
G.ESP_APRow.LayoutOrder = 170
G.ESP_APRow.Size = UDim2.new(1, 0, 0, 36)
G.ESP_APRow.Parent = G.SettingsFrame

-- UICorner_75 (UICorner)
G.UICorner_75 = Instance.new("UICorner")
G.UICorner_75.CornerRadius = UDim.new(0, 9)
G.UICorner_75.Parent = G.ESP_APRow

-- UIGradient_58 (UIGradient)
G.UIGradient_58 = Instance.new("UIGradient")
G.UIGradient_58.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_58.Rotation = 90
G.UIGradient_58.Parent = G.ESP_APRow

-- UIStroke_22 (UIStroke)
G.UIStroke_22 = Instance.new("UIStroke")
G.UIStroke_22.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_22.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_22.Thickness = 0.80000001192092896
G.UIStroke_22.Transparency = 0.34999999403953552
G.UIStroke_22.Parent = G.ESP_APRow

-- TextLabel_17 (TextLabel)
G.TextLabel_17 = Instance.new("TextLabel")
G.TextLabel_17.BackgroundTransparency = 1
G.TextLabel_17.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_17.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_17.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_17.Text = "ESP AP"
G.TextLabel_17.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_17.TextSize = 13
G.TextLabel_17.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_17.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_17.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_17.Parent = G.ESP_APRow

-- TextButton_13 (TextButton)
G.TextButton_13 = Instance.new("TextButton")
G.TextButton_13.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_13.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_13.BorderSizePixel = 0
G.TextButton_13.ClipsDescendants = true
G.TextButton_13.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_13.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_13.AutoButtonColor = false
G.TextButton_13.Text = ""
G.TextButton_13.Parent = G.ESP_APRow

-- UICorner_76 (UICorner)
G.UICorner_76 = Instance.new("UICorner")
G.UICorner_76.CornerRadius = UDim.new(0, 12)
G.UICorner_76.Parent = G.TextButton_13

-- UIGradient_59 (UIGradient)
G.UIGradient_59 = Instance.new("UIGradient")
G.UIGradient_59.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_59.Parent = G.TextButton_13

-- Frame_17 (Frame)
G.Frame_17 = Instance.new("Frame")
G.Frame_17.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_17.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_17.BorderSizePixel = 0
G.Frame_17.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_17.Size = UDim2.new(0, 12, 0, 12)
G.Frame_17.Parent = G.TextButton_13

-- UICorner_77 (UICorner)
G.UICorner_77 = Instance.new("UICorner")
G.UICorner_77.CornerRadius = UDim.new(0, 12)
G.UICorner_77.Parent = G.Frame_17

-- HubHoverBar_13 (Frame)
G.HubHoverBar_13 = Instance.new("Frame")
G.HubHoverBar_13.Name = "HubHoverBar"
G.HubHoverBar_13.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_13.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_13.BorderSizePixel = 0
G.HubHoverBar_13.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_13.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_13.ZIndex = 4
G.HubHoverBar_13:SetAttribute("OrvynSolid", true)
G.HubHoverBar_13.Parent = G.ESP_APRow

-- UICorner_78 (UICorner)
G.UICorner_78 = Instance.new("UICorner")
G.UICorner_78.CornerRadius = UDim.new(0, 2)
G.UICorner_78.Parent = G.HubHoverBar_13

-- KeyLabel_13 (TextLabel)
G.KeyLabel_13 = Instance.new("TextLabel")
G.KeyLabel_13.Name = "KeyLabel"
G.KeyLabel_13.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_13.BackgroundTransparency = 1
G.KeyLabel_13.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_13.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_13.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_13.Text = ""
G.KeyLabel_13.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_13.TextSize = 10
G.KeyLabel_13.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_13.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_13.Parent = G.ESP_APRow

-- ESP_CLONERow (Frame)
G.ESP_CLONERow = Instance.new("Frame")
G.ESP_CLONERow.Name = "ESP_CLONERow"
G.ESP_CLONERow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.ESP_CLONERow.BackgroundTransparency = 0.68500000238418579
G.ESP_CLONERow.BorderSizePixel = 0
G.ESP_CLONERow.LayoutOrder = 171
G.ESP_CLONERow.Size = UDim2.new(1, 0, 0, 36)
G.ESP_CLONERow.Parent = G.SettingsFrame

-- UICorner_79 (UICorner)
G.UICorner_79 = Instance.new("UICorner")
G.UICorner_79.CornerRadius = UDim.new(0, 9)
G.UICorner_79.Parent = G.ESP_CLONERow

-- UIGradient_60 (UIGradient)
G.UIGradient_60 = Instance.new("UIGradient")
G.UIGradient_60.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_60.Rotation = 90
G.UIGradient_60.Parent = G.ESP_CLONERow

-- UIStroke_23 (UIStroke)
G.UIStroke_23 = Instance.new("UIStroke")
G.UIStroke_23.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_23.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_23.Thickness = 0.80000001192092896
G.UIStroke_23.Transparency = 0.34999999403953552
G.UIStroke_23.Parent = G.ESP_CLONERow

-- TextLabel_18 (TextLabel)
G.TextLabel_18 = Instance.new("TextLabel")
G.TextLabel_18.BackgroundTransparency = 1
G.TextLabel_18.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_18.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_18.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_18.Text = "Clone ESP"
G.TextLabel_18.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_18.TextSize = 13
G.TextLabel_18.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_18.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_18.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_18.Parent = G.ESP_CLONERow

-- TextButton_14 (TextButton)
G.TextButton_14 = Instance.new("TextButton")
G.TextButton_14.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_14.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_14.BorderSizePixel = 0
G.TextButton_14.ClipsDescendants = true
G.TextButton_14.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_14.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_14.AutoButtonColor = false
G.TextButton_14.Text = ""
G.TextButton_14.Parent = G.ESP_CLONERow

-- UICorner_80 (UICorner)
G.UICorner_80 = Instance.new("UICorner")
G.UICorner_80.CornerRadius = UDim.new(0, 12)
G.UICorner_80.Parent = G.TextButton_14

-- UIGradient_61 (UIGradient)
G.UIGradient_61 = Instance.new("UIGradient")
G.UIGradient_61.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_61.Parent = G.TextButton_14

-- Frame_18 (Frame)
G.Frame_18 = Instance.new("Frame")
G.Frame_18.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_18.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_18.BorderSizePixel = 0
G.Frame_18.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_18.Size = UDim2.new(0, 12, 0, 12)
G.Frame_18.Parent = G.TextButton_14

-- UICorner_81 (UICorner)
G.UICorner_81 = Instance.new("UICorner")
G.UICorner_81.CornerRadius = UDim.new(0, 12)
G.UICorner_81.Parent = G.Frame_18

-- HubHoverBar_14 (Frame)
G.HubHoverBar_14 = Instance.new("Frame")
G.HubHoverBar_14.Name = "HubHoverBar"
G.HubHoverBar_14.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_14.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_14.BorderSizePixel = 0
G.HubHoverBar_14.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_14.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_14.ZIndex = 4
G.HubHoverBar_14:SetAttribute("OrvynSolid", true)
G.HubHoverBar_14.Parent = G.ESP_CLONERow

-- UICorner_82 (UICorner)
G.UICorner_82 = Instance.new("UICorner")
G.UICorner_82.CornerRadius = UDim.new(0, 2)
G.UICorner_82.Parent = G.HubHoverBar_14

-- KeyLabel_14 (TextLabel)
G.KeyLabel_14 = Instance.new("TextLabel")
G.KeyLabel_14.Name = "KeyLabel"
G.KeyLabel_14.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_14.BackgroundTransparency = 1
G.KeyLabel_14.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_14.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_14.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_14.Text = ""
G.KeyLabel_14.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_14.TextSize = 10
G.KeyLabel_14.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_14.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_14.Parent = G.ESP_CLONERow

-- INSTANT_PPRow (Frame)
G.INSTANT_PPRow = Instance.new("Frame")
G.INSTANT_PPRow.Name = "INSTANT_PPRow"
G.INSTANT_PPRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.INSTANT_PPRow.BackgroundTransparency = 0.68500000238418579
G.INSTANT_PPRow.BorderSizePixel = 0
G.INSTANT_PPRow.LayoutOrder = 198
G.INSTANT_PPRow.Size = UDim2.new(1, 0, 0, 36)
G.INSTANT_PPRow.Parent = G.SettingsFrame

-- UICorner_83 (UICorner)
G.UICorner_83 = Instance.new("UICorner")
G.UICorner_83.CornerRadius = UDim.new(0, 9)
G.UICorner_83.Parent = G.INSTANT_PPRow

-- UIGradient_62 (UIGradient)
G.UIGradient_62 = Instance.new("UIGradient")
G.UIGradient_62.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_62.Rotation = 90
G.UIGradient_62.Parent = G.INSTANT_PPRow

-- UIStroke_24 (UIStroke)
G.UIStroke_24 = Instance.new("UIStroke")
G.UIStroke_24.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_24.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_24.Thickness = 0.80000001192092896
G.UIStroke_24.Transparency = 0.34999999403953552
G.UIStroke_24.Parent = G.INSTANT_PPRow

-- TextLabel_19 (TextLabel)
G.TextLabel_19 = Instance.new("TextLabel")
G.TextLabel_19.BackgroundTransparency = 1
G.TextLabel_19.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_19.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_19.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_19.Text = "Instant ProximityPrompt"
G.TextLabel_19.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_19.TextSize = 13
G.TextLabel_19.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_19.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_19.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_19.Parent = G.INSTANT_PPRow

-- TextButton_15 (TextButton)
G.TextButton_15 = Instance.new("TextButton")
G.TextButton_15.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_15.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_15.BorderSizePixel = 0
G.TextButton_15.ClipsDescendants = true
G.TextButton_15.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_15.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_15.AutoButtonColor = false
G.TextButton_15.Text = ""
G.TextButton_15.Parent = G.INSTANT_PPRow

-- UICorner_84 (UICorner)
G.UICorner_84 = Instance.new("UICorner")
G.UICorner_84.CornerRadius = UDim.new(0, 12)
G.UICorner_84.Parent = G.TextButton_15

-- UIGradient_63 (UIGradient)
G.UIGradient_63 = Instance.new("UIGradient")
G.UIGradient_63.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_63.Parent = G.TextButton_15

-- Frame_19 (Frame)
G.Frame_19 = Instance.new("Frame")
G.Frame_19.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_19.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_19.BorderSizePixel = 0
G.Frame_19.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_19.Size = UDim2.new(0, 12, 0, 12)
G.Frame_19.Parent = G.TextButton_15

-- UICorner_85 (UICorner)
G.UICorner_85 = Instance.new("UICorner")
G.UICorner_85.CornerRadius = UDim.new(0, 12)
G.UICorner_85.Parent = G.Frame_19

-- HubHoverBar_15 (Frame)
G.HubHoverBar_15 = Instance.new("Frame")
G.HubHoverBar_15.Name = "HubHoverBar"
G.HubHoverBar_15.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_15.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_15.BorderSizePixel = 0
G.HubHoverBar_15.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_15.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_15.ZIndex = 4
G.HubHoverBar_15:SetAttribute("OrvynSolid", true)
G.HubHoverBar_15.Parent = G.INSTANT_PPRow

-- UICorner_86 (UICorner)
G.UICorner_86 = Instance.new("UICorner")
G.UICorner_86.CornerRadius = UDim.new(0, 2)
G.UICorner_86.Parent = G.HubHoverBar_15

-- KeyLabel_15 (TextLabel)
G.KeyLabel_15 = Instance.new("TextLabel")
G.KeyLabel_15.Name = "KeyLabel"
G.KeyLabel_15.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_15.BackgroundTransparency = 1
G.KeyLabel_15.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_15.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_15.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_15.Text = ""
G.KeyLabel_15.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_15.TextSize = 10
G.KeyLabel_15.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_15.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_15.Parent = G.INSTANT_PPRow

-- FPS_BOOSTRow (Frame)
G.FPS_BOOSTRow = Instance.new("Frame")
G.FPS_BOOSTRow.Name = "FPS_BOOSTRow"
G.FPS_BOOSTRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.FPS_BOOSTRow.BackgroundTransparency = 0.68500000238418579
G.FPS_BOOSTRow.BorderSizePixel = 0
G.FPS_BOOSTRow.LayoutOrder = 199
G.FPS_BOOSTRow.Size = UDim2.new(1, 0, 0, 36)
G.FPS_BOOSTRow.Parent = G.SettingsFrame

-- UICorner_87 (UICorner)
G.UICorner_87 = Instance.new("UICorner")
G.UICorner_87.CornerRadius = UDim.new(0, 9)
G.UICorner_87.Parent = G.FPS_BOOSTRow

-- UIGradient_64 (UIGradient)
G.UIGradient_64 = Instance.new("UIGradient")
G.UIGradient_64.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_64.Rotation = 90
G.UIGradient_64.Parent = G.FPS_BOOSTRow

-- UIStroke_25 (UIStroke)
G.UIStroke_25 = Instance.new("UIStroke")
G.UIStroke_25.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_25.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_25.Thickness = 0.80000001192092896
G.UIStroke_25.Transparency = 0.34999999403953552
G.UIStroke_25.Parent = G.FPS_BOOSTRow

-- TextLabel_20 (TextLabel)
G.TextLabel_20 = Instance.new("TextLabel")
G.TextLabel_20.BackgroundTransparency = 1
G.TextLabel_20.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_20.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_20.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_20.Text = "FPS Boost"
G.TextLabel_20.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_20.TextSize = 13
G.TextLabel_20.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_20.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_20.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_20.Parent = G.FPS_BOOSTRow

-- TextButton_16 (TextButton)
G.TextButton_16 = Instance.new("TextButton")
G.TextButton_16.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_16.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_16.BorderSizePixel = 0
G.TextButton_16.ClipsDescendants = true
G.TextButton_16.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_16.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_16.AutoButtonColor = false
G.TextButton_16.Text = ""
G.TextButton_16.Parent = G.FPS_BOOSTRow

-- UICorner_88 (UICorner)
G.UICorner_88 = Instance.new("UICorner")
G.UICorner_88.CornerRadius = UDim.new(0, 12)
G.UICorner_88.Parent = G.TextButton_16

-- UIGradient_65 (UIGradient)
G.UIGradient_65 = Instance.new("UIGradient")
G.UIGradient_65.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_65.Parent = G.TextButton_16

-- Frame_20 (Frame)
G.Frame_20 = Instance.new("Frame")
G.Frame_20.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_20.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_20.BorderSizePixel = 0
G.Frame_20.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_20.Size = UDim2.new(0, 12, 0, 12)
G.Frame_20.Parent = G.TextButton_16

-- UICorner_89 (UICorner)
G.UICorner_89 = Instance.new("UICorner")
G.UICorner_89.CornerRadius = UDim.new(0, 12)
G.UICorner_89.Parent = G.Frame_20

-- HubHoverBar_16 (Frame)
G.HubHoverBar_16 = Instance.new("Frame")
G.HubHoverBar_16.Name = "HubHoverBar"
G.HubHoverBar_16.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_16.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_16.BorderSizePixel = 0
G.HubHoverBar_16.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_16.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_16.ZIndex = 4
G.HubHoverBar_16:SetAttribute("OrvynSolid", true)
G.HubHoverBar_16.Parent = G.FPS_BOOSTRow

-- UICorner_90 (UICorner)
G.UICorner_90 = Instance.new("UICorner")
G.UICorner_90.CornerRadius = UDim.new(0, 2)
G.UICorner_90.Parent = G.HubHoverBar_16

-- KeyLabel_16 (TextLabel)
G.KeyLabel_16 = Instance.new("TextLabel")
G.KeyLabel_16.Name = "KeyLabel"
G.KeyLabel_16.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_16.BackgroundTransparency = 1
G.KeyLabel_16.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_16.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_16.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_16.Text = ""
G.KeyLabel_16.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_16.TextSize = 10
G.KeyLabel_16.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_16.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_16.Parent = G.FPS_BOOSTRow

-- LOOK_BACKPACKRow (Frame)
G.LOOK_BACKPACKRow = Instance.new("Frame")
G.LOOK_BACKPACKRow.Name = "LOOK_BACKPACKRow"
G.LOOK_BACKPACKRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.LOOK_BACKPACKRow.BackgroundTransparency = 0.68500000238418579
G.LOOK_BACKPACKRow.BorderSizePixel = 0
G.LOOK_BACKPACKRow.LayoutOrder = 174
G.LOOK_BACKPACKRow.Size = UDim2.new(1, 0, 0, 36)
G.LOOK_BACKPACKRow.Parent = G.SettingsFrame

-- UICorner_91 (UICorner)
G.UICorner_91 = Instance.new("UICorner")
G.UICorner_91.CornerRadius = UDim.new(0, 9)
G.UICorner_91.Parent = G.LOOK_BACKPACKRow

-- UIGradient_66 (UIGradient)
G.UIGradient_66 = Instance.new("UIGradient")
G.UIGradient_66.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_66.Rotation = 90
G.UIGradient_66.Parent = G.LOOK_BACKPACKRow

-- UIStroke_26 (UIStroke)
G.UIStroke_26 = Instance.new("UIStroke")
G.UIStroke_26.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_26.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_26.Thickness = 0.80000001192092896
G.UIStroke_26.Transparency = 0.34999999403953552
G.UIStroke_26.Parent = G.LOOK_BACKPACKRow

-- TextLabel_21 (TextLabel)
G.TextLabel_21 = Instance.new("TextLabel")
G.TextLabel_21.BackgroundTransparency = 1
G.TextLabel_21.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_21.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_21.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_21.Text = "ESP Backpack"
G.TextLabel_21.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_21.TextSize = 13
G.TextLabel_21.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_21.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_21.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_21.Parent = G.LOOK_BACKPACKRow

-- TextButton_17 (TextButton)
G.TextButton_17 = Instance.new("TextButton")
G.TextButton_17.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_17.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_17.BorderSizePixel = 0
G.TextButton_17.ClipsDescendants = true
G.TextButton_17.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_17.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_17.AutoButtonColor = false
G.TextButton_17.Text = ""
G.TextButton_17.Parent = G.LOOK_BACKPACKRow

-- UICorner_92 (UICorner)
G.UICorner_92 = Instance.new("UICorner")
G.UICorner_92.CornerRadius = UDim.new(0, 12)
G.UICorner_92.Parent = G.TextButton_17

-- UIGradient_67 (UIGradient)
G.UIGradient_67 = Instance.new("UIGradient")
G.UIGradient_67.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_67.Parent = G.TextButton_17

-- Frame_21 (Frame)
G.Frame_21 = Instance.new("Frame")
G.Frame_21.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_21.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_21.BorderSizePixel = 0
G.Frame_21.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_21.Size = UDim2.new(0, 12, 0, 12)
G.Frame_21.Parent = G.TextButton_17

-- UICorner_93 (UICorner)
G.UICorner_93 = Instance.new("UICorner")
G.UICorner_93.CornerRadius = UDim.new(0, 12)
G.UICorner_93.Parent = G.Frame_21

-- HubHoverBar_17 (Frame)
G.HubHoverBar_17 = Instance.new("Frame")
G.HubHoverBar_17.Name = "HubHoverBar"
G.HubHoverBar_17.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_17.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_17.BorderSizePixel = 0
G.HubHoverBar_17.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_17.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_17.ZIndex = 4
G.HubHoverBar_17:SetAttribute("OrvynSolid", true)
G.HubHoverBar_17.Parent = G.LOOK_BACKPACKRow

-- UICorner_94 (UICorner)
G.UICorner_94 = Instance.new("UICorner")
G.UICorner_94.CornerRadius = UDim.new(0, 2)
G.UICorner_94.Parent = G.HubHoverBar_17

-- KeyLabel_17 (TextLabel)
G.KeyLabel_17 = Instance.new("TextLabel")
G.KeyLabel_17.Name = "KeyLabel"
G.KeyLabel_17.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_17.BackgroundTransparency = 1
G.KeyLabel_17.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_17.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_17.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_17.Text = ""
G.KeyLabel_17.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_17.TextSize = 10
G.KeyLabel_17.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_17.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_17.Parent = G.LOOK_BACKPACKRow

-- ESP_TIMERRow (Frame)
G.ESP_TIMERRow = Instance.new("Frame")
G.ESP_TIMERRow.Name = "ESP_TIMERRow"
G.ESP_TIMERRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.ESP_TIMERRow.BackgroundTransparency = 0.68500000238418579
G.ESP_TIMERRow.BorderSizePixel = 0
G.ESP_TIMERRow.LayoutOrder = 171
G.ESP_TIMERRow.Size = UDim2.new(1, 0, 0, 36)
G.ESP_TIMERRow.Parent = G.SettingsFrame

-- UICorner_95 (UICorner)
G.UICorner_95 = Instance.new("UICorner")
G.UICorner_95.CornerRadius = UDim.new(0, 9)
G.UICorner_95.Parent = G.ESP_TIMERRow

-- UIGradient_68 (UIGradient)
G.UIGradient_68 = Instance.new("UIGradient")
G.UIGradient_68.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_68.Rotation = 90
G.UIGradient_68.Parent = G.ESP_TIMERRow

-- UIStroke_27 (UIStroke)
G.UIStroke_27 = Instance.new("UIStroke")
G.UIStroke_27.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_27.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_27.Thickness = 0.80000001192092896
G.UIStroke_27.Transparency = 0.34999999403953552
G.UIStroke_27.Parent = G.ESP_TIMERRow

-- TextLabel_22 (TextLabel)
G.TextLabel_22 = Instance.new("TextLabel")
G.TextLabel_22.BackgroundTransparency = 1
G.TextLabel_22.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_22.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_22.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_22.Text = "ESP Timer"
G.TextLabel_22.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_22.TextSize = 13
G.TextLabel_22.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_22.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_22.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_22.Parent = G.ESP_TIMERRow

-- TextButton_18 (TextButton)
G.TextButton_18 = Instance.new("TextButton")
G.TextButton_18.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_18.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_18.BorderSizePixel = 0
G.TextButton_18.ClipsDescendants = true
G.TextButton_18.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_18.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_18.AutoButtonColor = false
G.TextButton_18.Text = ""
G.TextButton_18.Parent = G.ESP_TIMERRow

-- UICorner_96 (UICorner)
G.UICorner_96 = Instance.new("UICorner")
G.UICorner_96.CornerRadius = UDim.new(0, 12)
G.UICorner_96.Parent = G.TextButton_18

-- UIGradient_69 (UIGradient)
G.UIGradient_69 = Instance.new("UIGradient")
G.UIGradient_69.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_69.Parent = G.TextButton_18

-- Frame_22 (Frame)
G.Frame_22 = Instance.new("Frame")
G.Frame_22.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_22.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_22.BorderSizePixel = 0
G.Frame_22.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_22.Size = UDim2.new(0, 12, 0, 12)
G.Frame_22.Parent = G.TextButton_18

-- UICorner_97 (UICorner)
G.UICorner_97 = Instance.new("UICorner")
G.UICorner_97.CornerRadius = UDim.new(0, 12)
G.UICorner_97.Parent = G.Frame_22

-- HubHoverBar_18 (Frame)
G.HubHoverBar_18 = Instance.new("Frame")
G.HubHoverBar_18.Name = "HubHoverBar"
G.HubHoverBar_18.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_18.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_18.BorderSizePixel = 0
G.HubHoverBar_18.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_18.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_18.ZIndex = 4
G.HubHoverBar_18:SetAttribute("OrvynSolid", true)
G.HubHoverBar_18.Parent = G.ESP_TIMERRow

-- UICorner_98 (UICorner)
G.UICorner_98 = Instance.new("UICorner")
G.UICorner_98.CornerRadius = UDim.new(0, 2)
G.UICorner_98.Parent = G.HubHoverBar_18

-- KeyLabel_18 (TextLabel)
G.KeyLabel_18 = Instance.new("TextLabel")
G.KeyLabel_18.Name = "KeyLabel"
G.KeyLabel_18.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_18.BackgroundTransparency = 1
G.KeyLabel_18.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_18.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_18.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_18.Text = ""
G.KeyLabel_18.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_18.TextSize = 10
G.KeyLabel_18.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_18.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_18.Parent = G.ESP_TIMERRow

-- AIMBOTRow (Frame)
G.AIMBOTRow = Instance.new("Frame")
G.AIMBOTRow.Name = "AIMBOTRow"
G.AIMBOTRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.AIMBOTRow.BackgroundTransparency = 0.68500000238418579
G.AIMBOTRow.BorderSizePixel = 0
G.AIMBOTRow.LayoutOrder = 140
G.AIMBOTRow.Size = UDim2.new(1, 0, 0, 36)
G.AIMBOTRow.Parent = G.SettingsFrame

-- UICorner_99 (UICorner)
G.UICorner_99 = Instance.new("UICorner")
G.UICorner_99.CornerRadius = UDim.new(0, 9)
G.UICorner_99.Parent = G.AIMBOTRow

-- UIGradient_70 (UIGradient)
G.UIGradient_70 = Instance.new("UIGradient")
G.UIGradient_70.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_70.Rotation = 90
G.UIGradient_70.Parent = G.AIMBOTRow

-- UIStroke_28 (UIStroke)
G.UIStroke_28 = Instance.new("UIStroke")
G.UIStroke_28.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_28.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_28.Thickness = 0.80000001192092896
G.UIStroke_28.Transparency = 0.34999999403953552
G.UIStroke_28.Parent = G.AIMBOTRow

-- TextLabel_23 (TextLabel)
G.TextLabel_23 = Instance.new("TextLabel")
G.TextLabel_23.BackgroundTransparency = 1
G.TextLabel_23.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_23.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_23.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_23.Text = "Aimbot"
G.TextLabel_23.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_23.TextSize = 13
G.TextLabel_23.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_23.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_23.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_23.Parent = G.AIMBOTRow

-- TextButton_19 (TextButton)
G.TextButton_19 = Instance.new("TextButton")
G.TextButton_19.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_19.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_19.BorderSizePixel = 0
G.TextButton_19.ClipsDescendants = true
G.TextButton_19.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_19.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_19.AutoButtonColor = false
G.TextButton_19.Text = ""
G.TextButton_19.Parent = G.AIMBOTRow

-- UICorner_100 (UICorner)
G.UICorner_100 = Instance.new("UICorner")
G.UICorner_100.CornerRadius = UDim.new(0, 12)
G.UICorner_100.Parent = G.TextButton_19

-- UIGradient_71 (UIGradient)
G.UIGradient_71 = Instance.new("UIGradient")
G.UIGradient_71.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_71.Parent = G.TextButton_19

-- Frame_23 (Frame)
G.Frame_23 = Instance.new("Frame")
G.Frame_23.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_23.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_23.BorderSizePixel = 0
G.Frame_23.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_23.Size = UDim2.new(0, 12, 0, 12)
G.Frame_23.Parent = G.TextButton_19

-- UICorner_101 (UICorner)
G.UICorner_101 = Instance.new("UICorner")
G.UICorner_101.CornerRadius = UDim.new(0, 12)
G.UICorner_101.Parent = G.Frame_23

-- HubHoverBar_19 (Frame)
G.HubHoverBar_19 = Instance.new("Frame")
G.HubHoverBar_19.Name = "HubHoverBar"
G.HubHoverBar_19.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_19.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_19.BorderSizePixel = 0
G.HubHoverBar_19.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_19.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_19.ZIndex = 4
G.HubHoverBar_19:SetAttribute("OrvynSolid", true)
G.HubHoverBar_19.Parent = G.AIMBOTRow

-- UICorner_102 (UICorner)
G.UICorner_102 = Instance.new("UICorner")
G.UICorner_102.CornerRadius = UDim.new(0, 2)
G.UICorner_102.Parent = G.HubHoverBar_19

-- KeyLabel_19 (TextLabel)
G.KeyLabel_19 = Instance.new("TextLabel")
G.KeyLabel_19.Name = "KeyLabel"
G.KeyLabel_19.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_19.BackgroundTransparency = 1
G.KeyLabel_19.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_19.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_19.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_19.Text = ""
G.KeyLabel_19.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_19.TextSize = 10
G.KeyLabel_19.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_19.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_19.Parent = G.AIMBOTRow

-- SERVER_POSRow (Frame)
G.SERVER_POSRow = Instance.new("Frame")
G.SERVER_POSRow.Name = "SERVER_POSRow"
G.SERVER_POSRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.SERVER_POSRow.BackgroundTransparency = 0.68500000238418579
G.SERVER_POSRow.BorderSizePixel = 0
G.SERVER_POSRow.LayoutOrder = 160
G.SERVER_POSRow.Size = UDim2.new(1, 0, 0, 36)
G.SERVER_POSRow.Parent = G.SettingsFrame

-- UICorner_103 (UICorner)
G.UICorner_103 = Instance.new("UICorner")
G.UICorner_103.CornerRadius = UDim.new(0, 9)
G.UICorner_103.Parent = G.SERVER_POSRow

-- UIGradient_72 (UIGradient)
G.UIGradient_72 = Instance.new("UIGradient")
G.UIGradient_72.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_72.Rotation = 90
G.UIGradient_72.Parent = G.SERVER_POSRow

-- UIStroke_29 (UIStroke)
G.UIStroke_29 = Instance.new("UIStroke")
G.UIStroke_29.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_29.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_29.Thickness = 0.80000001192092896
G.UIStroke_29.Transparency = 0.34999999403953552
G.UIStroke_29.Parent = G.SERVER_POSRow

-- TextLabel_24 (TextLabel)
G.TextLabel_24 = Instance.new("TextLabel")
G.TextLabel_24.BackgroundTransparency = 1
G.TextLabel_24.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_24.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_24.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_24.Text = "Server Pos"
G.TextLabel_24.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_24.TextSize = 13
G.TextLabel_24.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_24.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_24.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_24.Parent = G.SERVER_POSRow

-- TextButton_20 (TextButton)
G.TextButton_20 = Instance.new("TextButton")
G.TextButton_20.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_20.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_20.BorderSizePixel = 0
G.TextButton_20.ClipsDescendants = true
G.TextButton_20.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_20.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_20.AutoButtonColor = false
G.TextButton_20.Text = ""
G.TextButton_20.Parent = G.SERVER_POSRow

-- UICorner_104 (UICorner)
G.UICorner_104 = Instance.new("UICorner")
G.UICorner_104.CornerRadius = UDim.new(0, 12)
G.UICorner_104.Parent = G.TextButton_20

-- UIGradient_73 (UIGradient)
G.UIGradient_73 = Instance.new("UIGradient")
G.UIGradient_73.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_73.Parent = G.TextButton_20

-- Frame_24 (Frame)
G.Frame_24 = Instance.new("Frame")
G.Frame_24.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_24.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_24.BorderSizePixel = 0
G.Frame_24.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_24.Size = UDim2.new(0, 12, 0, 12)
G.Frame_24.Parent = G.TextButton_20

-- UICorner_105 (UICorner)
G.UICorner_105 = Instance.new("UICorner")
G.UICorner_105.CornerRadius = UDim.new(0, 12)
G.UICorner_105.Parent = G.Frame_24

-- HubHoverBar_20 (Frame)
G.HubHoverBar_20 = Instance.new("Frame")
G.HubHoverBar_20.Name = "HubHoverBar"
G.HubHoverBar_20.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_20.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_20.BorderSizePixel = 0
G.HubHoverBar_20.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_20.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_20.ZIndex = 4
G.HubHoverBar_20:SetAttribute("OrvynSolid", true)
G.HubHoverBar_20.Parent = G.SERVER_POSRow

-- UICorner_106 (UICorner)
G.UICorner_106 = Instance.new("UICorner")
G.UICorner_106.CornerRadius = UDim.new(0, 2)
G.UICorner_106.Parent = G.HubHoverBar_20

-- KeyLabel_20 (TextLabel)
G.KeyLabel_20 = Instance.new("TextLabel")
G.KeyLabel_20.Name = "KeyLabel"
G.KeyLabel_20.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_20.BackgroundTransparency = 1
G.KeyLabel_20.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_20.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_20.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_20.Text = ""
G.KeyLabel_20.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_20.TextSize = 10
G.KeyLabel_20.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_20.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_20.Parent = G.SERVER_POSRow

-- AUTO_LASERRow (Frame)
G.AUTO_LASERRow = Instance.new("Frame")
G.AUTO_LASERRow.Name = "AUTO_LASERRow"
G.AUTO_LASERRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.AUTO_LASERRow.BackgroundTransparency = 0.68500000238418579
G.AUTO_LASERRow.BorderSizePixel = 0
G.AUTO_LASERRow.LayoutOrder = 110
G.AUTO_LASERRow.Size = UDim2.new(1, 0, 0, 36)
G.AUTO_LASERRow.Parent = G.SettingsFrame

-- UICorner_107 (UICorner)
G.UICorner_107 = Instance.new("UICorner")
G.UICorner_107.CornerRadius = UDim.new(0, 9)
G.UICorner_107.Parent = G.AUTO_LASERRow

-- UIGradient_74 (UIGradient)
G.UIGradient_74 = Instance.new("UIGradient")
G.UIGradient_74.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_74.Rotation = 90
G.UIGradient_74.Parent = G.AUTO_LASERRow

-- UIStroke_30 (UIStroke)
G.UIStroke_30 = Instance.new("UIStroke")
G.UIStroke_30.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_30.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_30.Thickness = 0.80000001192092896
G.UIStroke_30.Transparency = 0.34999999403953552
G.UIStroke_30.Parent = G.AUTO_LASERRow

-- TextLabel_25 (TextLabel)
G.TextLabel_25 = Instance.new("TextLabel")
G.TextLabel_25.BackgroundTransparency = 1
G.TextLabel_25.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_25.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_25.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_25.Text = "Auto Laser"
G.TextLabel_25.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_25.TextSize = 13
G.TextLabel_25.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_25.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_25.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_25.Parent = G.AUTO_LASERRow

-- TextButton_21 (TextButton)
G.TextButton_21 = Instance.new("TextButton")
G.TextButton_21.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_21.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_21.BorderSizePixel = 0
G.TextButton_21.ClipsDescendants = true
G.TextButton_21.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_21.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_21.AutoButtonColor = false
G.TextButton_21.Text = ""
G.TextButton_21.Parent = G.AUTO_LASERRow

-- UICorner_108 (UICorner)
G.UICorner_108 = Instance.new("UICorner")
G.UICorner_108.CornerRadius = UDim.new(0, 12)
G.UICorner_108.Parent = G.TextButton_21

-- UIGradient_75 (UIGradient)
G.UIGradient_75 = Instance.new("UIGradient")
G.UIGradient_75.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_75.Parent = G.TextButton_21

-- Frame_25 (Frame)
G.Frame_25 = Instance.new("Frame")
G.Frame_25.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_25.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_25.BorderSizePixel = 0
G.Frame_25.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_25.Size = UDim2.new(0, 12, 0, 12)
G.Frame_25.Parent = G.TextButton_21

-- UICorner_109 (UICorner)
G.UICorner_109 = Instance.new("UICorner")
G.UICorner_109.CornerRadius = UDim.new(0, 12)
G.UICorner_109.Parent = G.Frame_25

-- HubHoverBar_21 (Frame)
G.HubHoverBar_21 = Instance.new("Frame")
G.HubHoverBar_21.Name = "HubHoverBar"
G.HubHoverBar_21.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_21.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_21.BorderSizePixel = 0
G.HubHoverBar_21.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_21.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_21.ZIndex = 4
G.HubHoverBar_21:SetAttribute("OrvynSolid", true)
G.HubHoverBar_21.Parent = G.AUTO_LASERRow

-- UICorner_110 (UICorner)
G.UICorner_110 = Instance.new("UICorner")
G.UICorner_110.CornerRadius = UDim.new(0, 2)
G.UICorner_110.Parent = G.HubHoverBar_21

-- KeyLabel_21 (TextLabel)
G.KeyLabel_21 = Instance.new("TextLabel")
G.KeyLabel_21.Name = "KeyLabel"
G.KeyLabel_21.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_21.BackgroundTransparency = 1
G.KeyLabel_21.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_21.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_21.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_21.Text = ""
G.KeyLabel_21.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_21.TextSize = 10
G.KeyLabel_21.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_21.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_21.Parent = G.AUTO_LASERRow

-- AUTO_BALLOONRow (Frame)
G.AUTO_BALLOONRow = Instance.new("Frame")
G.AUTO_BALLOONRow.Name = "AUTO_BALLOONRow"
G.AUTO_BALLOONRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.AUTO_BALLOONRow.BackgroundTransparency = 0.68500000238418579
G.AUTO_BALLOONRow.BorderSizePixel = 0
G.AUTO_BALLOONRow.LayoutOrder = 100
G.AUTO_BALLOONRow.Size = UDim2.new(1, 0, 0, 36)
G.AUTO_BALLOONRow.Parent = G.SettingsFrame

-- UICorner_111 (UICorner)
G.UICorner_111 = Instance.new("UICorner")
G.UICorner_111.CornerRadius = UDim.new(0, 9)
G.UICorner_111.Parent = G.AUTO_BALLOONRow

-- UIGradient_76 (UIGradient)
G.UIGradient_76 = Instance.new("UIGradient")
G.UIGradient_76.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_76.Rotation = 90
G.UIGradient_76.Parent = G.AUTO_BALLOONRow

-- UIStroke_31 (UIStroke)
G.UIStroke_31 = Instance.new("UIStroke")
G.UIStroke_31.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_31.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_31.Thickness = 0.80000001192092896
G.UIStroke_31.Transparency = 1
G.UIStroke_31.Parent = G.AUTO_BALLOONRow

-- TextLabel_26 (TextLabel)
G.TextLabel_26 = Instance.new("TextLabel")
G.TextLabel_26.BackgroundTransparency = 1
G.TextLabel_26.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_26.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_26.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_26.Text = "Auto Balloon"
G.TextLabel_26.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_26.TextSize = 13
G.TextLabel_26.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_26.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_26.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_26.Parent = G.AUTO_BALLOONRow

-- TextButton_22 (TextButton)
G.TextButton_22 = Instance.new("TextButton")
G.TextButton_22.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_22.BackgroundColor3 = Color3.fromRGB(50, 66, 76)
G.TextButton_22.BorderSizePixel = 0
G.TextButton_22.ClipsDescendants = true
G.TextButton_22.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_22.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_22.AutoButtonColor = false
G.TextButton_22.Text = ""
G.TextButton_22.Parent = G.AUTO_BALLOONRow

-- UICorner_112 (UICorner)
G.UICorner_112 = Instance.new("UICorner")
G.UICorner_112.CornerRadius = UDim.new(0, 12)
G.UICorner_112.Parent = G.TextButton_22

-- UIGradient_77 (UIGradient)
G.UIGradient_77 = Instance.new("UIGradient")
G.UIGradient_77.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_77.Enabled = false
G.UIGradient_77.Parent = G.TextButton_22

-- Frame_26 (Frame)
G.Frame_26 = Instance.new("Frame")
G.Frame_26.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_26.BackgroundColor3 = Color3.fromRGB(205, 228, 232)
G.Frame_26.BorderSizePixel = 0
G.Frame_26.Position = UDim2.new(0, 3, 0.5, 0)
G.Frame_26.Size = UDim2.new(0, 12, 0, 12)
G.Frame_26.Parent = G.TextButton_22

-- UICorner_113 (UICorner)
G.UICorner_113 = Instance.new("UICorner")
G.UICorner_113.CornerRadius = UDim.new(0, 12)
G.UICorner_113.Parent = G.Frame_26

-- HubHoverBar_22 (Frame)
G.HubHoverBar_22 = Instance.new("Frame")
G.HubHoverBar_22.Name = "HubHoverBar"
G.HubHoverBar_22.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_22.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_22.BorderSizePixel = 0
G.HubHoverBar_22.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_22.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_22.ZIndex = 4
G.HubHoverBar_22:SetAttribute("OrvynSolid", true)
G.HubHoverBar_22.Parent = G.AUTO_BALLOONRow

-- UICorner_114 (UICorner)
G.UICorner_114 = Instance.new("UICorner")
G.UICorner_114.CornerRadius = UDim.new(0, 2)
G.UICorner_114.Parent = G.HubHoverBar_22

-- KeyLabel_22 (TextLabel)
G.KeyLabel_22 = Instance.new("TextLabel")
G.KeyLabel_22.Name = "KeyLabel"
G.KeyLabel_22.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_22.BackgroundTransparency = 1
G.KeyLabel_22.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_22.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_22.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_22.Text = ""
G.KeyLabel_22.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_22.TextSize = 10
G.KeyLabel_22.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_22.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_22.Parent = G.AUTO_BALLOONRow

-- ANTI_ALL_EFFECTSRow (Frame)
G.ANTI_ALL_EFFECTSRow = Instance.new("Frame")
G.ANTI_ALL_EFFECTSRow.Name = "ANTI_ALL_EFFECTSRow"
G.ANTI_ALL_EFFECTSRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.ANTI_ALL_EFFECTSRow.BackgroundTransparency = 0.68500000238418579
G.ANTI_ALL_EFFECTSRow.BorderSizePixel = 0
G.ANTI_ALL_EFFECTSRow.LayoutOrder = 135
G.ANTI_ALL_EFFECTSRow.Size = UDim2.new(1, 0, 0, 36)
G.ANTI_ALL_EFFECTSRow.Parent = G.SettingsFrame

-- UICorner_115 (UICorner)
G.UICorner_115 = Instance.new("UICorner")
G.UICorner_115.CornerRadius = UDim.new(0, 9)
G.UICorner_115.Parent = G.ANTI_ALL_EFFECTSRow

-- UIGradient_78 (UIGradient)
G.UIGradient_78 = Instance.new("UIGradient")
G.UIGradient_78.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_78.Rotation = 90
G.UIGradient_78.Parent = G.ANTI_ALL_EFFECTSRow

-- UIStroke_32 (UIStroke)
G.UIStroke_32 = Instance.new("UIStroke")
G.UIStroke_32.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_32.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_32.Thickness = 0.80000001192092896
G.UIStroke_32.Transparency = 0.34999999403953552
G.UIStroke_32.Parent = G.ANTI_ALL_EFFECTSRow

-- TextLabel_27 (TextLabel)
G.TextLabel_27 = Instance.new("TextLabel")
G.TextLabel_27.BackgroundTransparency = 1
G.TextLabel_27.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_27.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_27.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_27.Text = "Anti All Effects"
G.TextLabel_27.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_27.TextSize = 13
G.TextLabel_27.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_27.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_27.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_27.Parent = G.ANTI_ALL_EFFECTSRow

-- TextButton_23 (TextButton)
G.TextButton_23 = Instance.new("TextButton")
G.TextButton_23.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_23.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_23.BorderSizePixel = 0
G.TextButton_23.ClipsDescendants = true
G.TextButton_23.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_23.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_23.AutoButtonColor = false
G.TextButton_23.Text = ""
G.TextButton_23.Parent = G.ANTI_ALL_EFFECTSRow

-- UICorner_116 (UICorner)
G.UICorner_116 = Instance.new("UICorner")
G.UICorner_116.CornerRadius = UDim.new(0, 12)
G.UICorner_116.Parent = G.TextButton_23

-- UIGradient_79 (UIGradient)
G.UIGradient_79 = Instance.new("UIGradient")
G.UIGradient_79.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_79.Parent = G.TextButton_23

-- Frame_27 (Frame)
G.Frame_27 = Instance.new("Frame")
G.Frame_27.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_27.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_27.BorderSizePixel = 0
G.Frame_27.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_27.Size = UDim2.new(0, 12, 0, 12)
G.Frame_27.Parent = G.TextButton_23

-- UICorner_117 (UICorner)
G.UICorner_117 = Instance.new("UICorner")
G.UICorner_117.CornerRadius = UDim.new(0, 12)
G.UICorner_117.Parent = G.Frame_27

-- HubHoverBar_23 (Frame)
G.HubHoverBar_23 = Instance.new("Frame")
G.HubHoverBar_23.Name = "HubHoverBar"
G.HubHoverBar_23.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_23.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_23.BorderSizePixel = 0
G.HubHoverBar_23.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_23.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_23.ZIndex = 4
G.HubHoverBar_23:SetAttribute("OrvynSolid", true)
G.HubHoverBar_23.Parent = G.ANTI_ALL_EFFECTSRow

-- UICorner_118 (UICorner)
G.UICorner_118 = Instance.new("UICorner")
G.UICorner_118.CornerRadius = UDim.new(0, 2)
G.UICorner_118.Parent = G.HubHoverBar_23

-- KeyLabel_23 (TextLabel)
G.KeyLabel_23 = Instance.new("TextLabel")
G.KeyLabel_23.Name = "KeyLabel"
G.KeyLabel_23.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_23.BackgroundTransparency = 1
G.KeyLabel_23.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_23.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_23.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_23.Text = ""
G.KeyLabel_23.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_23.TextSize = 10
G.KeyLabel_23.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_23.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_23.Parent = G.ANTI_ALL_EFFECTSRow

-- FLASH_AFTER_DEFENDERRow (Frame)
G.FLASH_AFTER_DEFENDERRow = Instance.new("Frame")
G.FLASH_AFTER_DEFENDERRow.Name = "FLASH_AFTER_DEFENDERRow"
G.FLASH_AFTER_DEFENDERRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.FLASH_AFTER_DEFENDERRow.BackgroundTransparency = 0.68500000238418579
G.FLASH_AFTER_DEFENDERRow.BorderSizePixel = 0
G.FLASH_AFTER_DEFENDERRow.LayoutOrder = 120
G.FLASH_AFTER_DEFENDERRow.Size = UDim2.new(1, 0, 0, 36)
G.FLASH_AFTER_DEFENDERRow.Parent = G.SettingsFrame

-- UICorner_119 (UICorner)
G.UICorner_119 = Instance.new("UICorner")
G.UICorner_119.CornerRadius = UDim.new(0, 9)
G.UICorner_119.Parent = G.FLASH_AFTER_DEFENDERRow

-- UIGradient_80 (UIGradient)
G.UIGradient_80 = Instance.new("UIGradient")
G.UIGradient_80.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_80.Rotation = 90
G.UIGradient_80.Parent = G.FLASH_AFTER_DEFENDERRow

-- UIStroke_33 (UIStroke)
G.UIStroke_33 = Instance.new("UIStroke")
G.UIStroke_33.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_33.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_33.Thickness = 0.80000001192092896
G.UIStroke_33.Transparency = 0.34999999403953552
G.UIStroke_33.Parent = G.FLASH_AFTER_DEFENDERRow

-- TextLabel_28 (TextLabel)
G.TextLabel_28 = Instance.new("TextLabel")
G.TextLabel_28.BackgroundTransparency = 1
G.TextLabel_28.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_28.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_28.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_28.Text = "Flash after defender"
G.TextLabel_28.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_28.TextSize = 13
G.TextLabel_28.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_28.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_28.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_28.Parent = G.FLASH_AFTER_DEFENDERRow

-- TextButton_24 (TextButton)
G.TextButton_24 = Instance.new("TextButton")
G.TextButton_24.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_24.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_24.BorderSizePixel = 0
G.TextButton_24.ClipsDescendants = true
G.TextButton_24.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_24.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_24.AutoButtonColor = false
G.TextButton_24.Text = ""
G.TextButton_24.Parent = G.FLASH_AFTER_DEFENDERRow

-- UICorner_120 (UICorner)
G.UICorner_120 = Instance.new("UICorner")
G.UICorner_120.CornerRadius = UDim.new(0, 12)
G.UICorner_120.Parent = G.TextButton_24

-- UIGradient_81 (UIGradient)
G.UIGradient_81 = Instance.new("UIGradient")
G.UIGradient_81.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_81.Parent = G.TextButton_24

-- Frame_28 (Frame)
G.Frame_28 = Instance.new("Frame")
G.Frame_28.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_28.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_28.BorderSizePixel = 0
G.Frame_28.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_28.Size = UDim2.new(0, 12, 0, 12)
G.Frame_28.Parent = G.TextButton_24

-- UICorner_121 (UICorner)
G.UICorner_121 = Instance.new("UICorner")
G.UICorner_121.CornerRadius = UDim.new(0, 12)
G.UICorner_121.Parent = G.Frame_28

-- HubHoverBar_24 (Frame)
G.HubHoverBar_24 = Instance.new("Frame")
G.HubHoverBar_24.Name = "HubHoverBar"
G.HubHoverBar_24.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_24.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_24.BorderSizePixel = 0
G.HubHoverBar_24.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_24.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_24.ZIndex = 4
G.HubHoverBar_24:SetAttribute("OrvynSolid", true)
G.HubHoverBar_24.Parent = G.FLASH_AFTER_DEFENDERRow

-- UICorner_122 (UICorner)
G.UICorner_122 = Instance.new("UICorner")
G.UICorner_122.CornerRadius = UDim.new(0, 2)
G.UICorner_122.Parent = G.HubHoverBar_24

-- KeyLabel_24 (TextLabel)
G.KeyLabel_24 = Instance.new("TextLabel")
G.KeyLabel_24.Name = "KeyLabel"
G.KeyLabel_24.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_24.BackgroundTransparency = 1
G.KeyLabel_24.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_24.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_24.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_24.Text = ""
G.KeyLabel_24.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_24.TextSize = 10
G.KeyLabel_24.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_24.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_24.Parent = G.FLASH_AFTER_DEFENDERRow

-- PROLONG_RESETRow (Frame)
G.PROLONG_RESETRow = Instance.new("Frame")
G.PROLONG_RESETRow.Name = "PROLONG_RESETRow"
G.PROLONG_RESETRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.PROLONG_RESETRow.BackgroundTransparency = 0.68500000238418579
G.PROLONG_RESETRow.BorderSizePixel = 0
G.PROLONG_RESETRow.LayoutOrder = 121
G.PROLONG_RESETRow.Size = UDim2.new(1, 0, 0, 36)
G.PROLONG_RESETRow.Parent = G.SettingsFrame

-- UICorner_123 (UICorner)
G.UICorner_123 = Instance.new("UICorner")
G.UICorner_123.CornerRadius = UDim.new(0, 9)
G.UICorner_123.Parent = G.PROLONG_RESETRow

-- UIGradient_82 (UIGradient)
G.UIGradient_82 = Instance.new("UIGradient")
G.UIGradient_82.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_82.Rotation = 90
G.UIGradient_82.Parent = G.PROLONG_RESETRow

-- UIStroke_34 (UIStroke)
G.UIStroke_34 = Instance.new("UIStroke")
G.UIStroke_34.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_34.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_34.Thickness = 0.80000001192092896
G.UIStroke_34.Transparency = 1
G.UIStroke_34.Parent = G.PROLONG_RESETRow

-- TextLabel_29 (TextLabel)
G.TextLabel_29 = Instance.new("TextLabel")
G.TextLabel_29.BackgroundTransparency = 1
G.TextLabel_29.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_29.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_29.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_29.Text = "Prolong Reset In Defense"
G.TextLabel_29.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_29.TextSize = 13
G.TextLabel_29.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_29.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_29.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_29.Parent = G.PROLONG_RESETRow

-- TextButton_25 (TextButton)
G.TextButton_25 = Instance.new("TextButton")
G.TextButton_25.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_25.BackgroundColor3 = Color3.fromRGB(50, 66, 76)
G.TextButton_25.BorderSizePixel = 0
G.TextButton_25.ClipsDescendants = true
G.TextButton_25.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_25.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_25.AutoButtonColor = false
G.TextButton_25.Text = ""
G.TextButton_25.Parent = G.PROLONG_RESETRow

-- UICorner_124 (UICorner)
G.UICorner_124 = Instance.new("UICorner")
G.UICorner_124.CornerRadius = UDim.new(0, 12)
G.UICorner_124.Parent = G.TextButton_25

-- UIGradient_83 (UIGradient)
G.UIGradient_83 = Instance.new("UIGradient")
G.UIGradient_83.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_83.Enabled = false
G.UIGradient_83.Parent = G.TextButton_25

-- Frame_29 (Frame)
G.Frame_29 = Instance.new("Frame")
G.Frame_29.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_29.BackgroundColor3 = Color3.fromRGB(205, 228, 232)
G.Frame_29.BorderSizePixel = 0
G.Frame_29.Position = UDim2.new(0, 3, 0.5, 0)
G.Frame_29.Size = UDim2.new(0, 12, 0, 12)
G.Frame_29.Parent = G.TextButton_25

-- UICorner_125 (UICorner)
G.UICorner_125 = Instance.new("UICorner")
G.UICorner_125.CornerRadius = UDim.new(0, 12)
G.UICorner_125.Parent = G.Frame_29

-- HubHoverBar_25 (Frame)
G.HubHoverBar_25 = Instance.new("Frame")
G.HubHoverBar_25.Name = "HubHoverBar"
G.HubHoverBar_25.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_25.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_25.BorderSizePixel = 0
G.HubHoverBar_25.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_25.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_25.ZIndex = 4
G.HubHoverBar_25:SetAttribute("OrvynSolid", true)
G.HubHoverBar_25.Parent = G.PROLONG_RESETRow

-- UICorner_126 (UICorner)
G.UICorner_126 = Instance.new("UICorner")
G.UICorner_126.CornerRadius = UDim.new(0, 2)
G.UICorner_126.Parent = G.HubHoverBar_25

-- KeyLabel_25 (TextLabel)
G.KeyLabel_25 = Instance.new("TextLabel")
G.KeyLabel_25.Name = "KeyLabel"
G.KeyLabel_25.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_25.BackgroundTransparency = 1
G.KeyLabel_25.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_25.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_25.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_25.Text = ""
G.KeyLabel_25.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_25.TextSize = 10
G.KeyLabel_25.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_25.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_25.Parent = G.PROLONG_RESETRow

-- DELIVERY_HITBOX_ESPRow (Frame)
G.DELIVERY_HITBOX_ESPRow = Instance.new("Frame")
G.DELIVERY_HITBOX_ESPRow.Name = "DELIVERY_HITBOX_ESPRow"
G.DELIVERY_HITBOX_ESPRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.DELIVERY_HITBOX_ESPRow.BackgroundTransparency = 0.68500000238418579
G.DELIVERY_HITBOX_ESPRow.BorderSizePixel = 0
G.DELIVERY_HITBOX_ESPRow.LayoutOrder = 172
G.DELIVERY_HITBOX_ESPRow.Size = UDim2.new(1, 0, 0, 36)
G.DELIVERY_HITBOX_ESPRow.Parent = G.SettingsFrame

-- UICorner_127 (UICorner)
G.UICorner_127 = Instance.new("UICorner")
G.UICorner_127.CornerRadius = UDim.new(0, 9)
G.UICorner_127.Parent = G.DELIVERY_HITBOX_ESPRow

-- UIGradient_84 (UIGradient)
G.UIGradient_84 = Instance.new("UIGradient")
G.UIGradient_84.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_84.Rotation = 90
G.UIGradient_84.Parent = G.DELIVERY_HITBOX_ESPRow

-- UIStroke_35 (UIStroke)
G.UIStroke_35 = Instance.new("UIStroke")
G.UIStroke_35.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_35.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_35.Thickness = 0.80000001192092896
G.UIStroke_35.Transparency = 0.34999999403953552
G.UIStroke_35.Parent = G.DELIVERY_HITBOX_ESPRow

-- TextLabel_30 (TextLabel)
G.TextLabel_30 = Instance.new("TextLabel")
G.TextLabel_30.BackgroundTransparency = 1
G.TextLabel_30.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_30.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_30.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_30.Text = "My Base Timer"
G.TextLabel_30.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_30.TextSize = 13
G.TextLabel_30.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_30.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_30.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_30.Parent = G.DELIVERY_HITBOX_ESPRow

-- TextButton_26 (TextButton)
G.TextButton_26 = Instance.new("TextButton")
G.TextButton_26.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_26.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_26.BorderSizePixel = 0
G.TextButton_26.ClipsDescendants = true
G.TextButton_26.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_26.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_26.AutoButtonColor = false
G.TextButton_26.Text = ""
G.TextButton_26.Parent = G.DELIVERY_HITBOX_ESPRow

-- UICorner_128 (UICorner)
G.UICorner_128 = Instance.new("UICorner")
G.UICorner_128.CornerRadius = UDim.new(0, 12)
G.UICorner_128.Parent = G.TextButton_26

-- UIGradient_85 (UIGradient)
G.UIGradient_85 = Instance.new("UIGradient")
G.UIGradient_85.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_85.Parent = G.TextButton_26

-- Frame_30 (Frame)
G.Frame_30 = Instance.new("Frame")
G.Frame_30.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_30.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_30.BorderSizePixel = 0
G.Frame_30.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_30.Size = UDim2.new(0, 12, 0, 12)
G.Frame_30.Parent = G.TextButton_26

-- UICorner_129 (UICorner)
G.UICorner_129 = Instance.new("UICorner")
G.UICorner_129.CornerRadius = UDim.new(0, 12)
G.UICorner_129.Parent = G.Frame_30

-- HubHoverBar_26 (Frame)
G.HubHoverBar_26 = Instance.new("Frame")
G.HubHoverBar_26.Name = "HubHoverBar"
G.HubHoverBar_26.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_26.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_26.BorderSizePixel = 0
G.HubHoverBar_26.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_26.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_26.ZIndex = 4
G.HubHoverBar_26:SetAttribute("OrvynSolid", true)
G.HubHoverBar_26.Parent = G.DELIVERY_HITBOX_ESPRow

-- UICorner_130 (UICorner)
G.UICorner_130 = Instance.new("UICorner")
G.UICorner_130.CornerRadius = UDim.new(0, 2)
G.UICorner_130.Parent = G.HubHoverBar_26

-- KeyLabel_26 (TextLabel)
G.KeyLabel_26 = Instance.new("TextLabel")
G.KeyLabel_26.Name = "KeyLabel"
G.KeyLabel_26.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_26.BackgroundTransparency = 1
G.KeyLabel_26.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_26.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_26.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_26.Text = ""
G.KeyLabel_26.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_26.TextSize = 10
G.KeyLabel_26.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_26.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_26.Parent = G.DELIVERY_HITBOX_ESPRow

-- DELIVERY_DEFENSE_ESPRow (Frame)
G.DELIVERY_DEFENSE_ESPRow = Instance.new("Frame")
G.DELIVERY_DEFENSE_ESPRow.Name = "DELIVERY_DEFENSE_ESPRow"
G.DELIVERY_DEFENSE_ESPRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.DELIVERY_DEFENSE_ESPRow.BackgroundTransparency = 0.68500000238418579
G.DELIVERY_DEFENSE_ESPRow.BorderSizePixel = 0
G.DELIVERY_DEFENSE_ESPRow.LayoutOrder = 173
G.DELIVERY_DEFENSE_ESPRow.Size = UDim2.new(1, 0, 0, 36)
G.DELIVERY_DEFENSE_ESPRow.Parent = G.SettingsFrame

-- UICorner_131 (UICorner)
G.UICorner_131 = Instance.new("UICorner")
G.UICorner_131.CornerRadius = UDim.new(0, 9)
G.UICorner_131.Parent = G.DELIVERY_DEFENSE_ESPRow

-- UIGradient_86 (UIGradient)
G.UIGradient_86 = Instance.new("UIGradient")
G.UIGradient_86.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_86.Rotation = 90
G.UIGradient_86.Parent = G.DELIVERY_DEFENSE_ESPRow

-- UIStroke_36 (UIStroke)
G.UIStroke_36 = Instance.new("UIStroke")
G.UIStroke_36.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_36.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_36.Thickness = 0.80000001192092896
G.UIStroke_36.Transparency = 0.34999999403953552
G.UIStroke_36.Parent = G.DELIVERY_DEFENSE_ESPRow

-- TextLabel_31 (TextLabel)
G.TextLabel_31 = Instance.new("TextLabel")
G.TextLabel_31.BackgroundTransparency = 1
G.TextLabel_31.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_31.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_31.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_31.Text = "DeliveryDefense ESP"
G.TextLabel_31.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_31.TextSize = 13
G.TextLabel_31.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_31.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_31.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_31.Parent = G.DELIVERY_DEFENSE_ESPRow

-- TextButton_27 (TextButton)
G.TextButton_27 = Instance.new("TextButton")
G.TextButton_27.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_27.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_27.BorderSizePixel = 0
G.TextButton_27.ClipsDescendants = true
G.TextButton_27.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_27.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_27.AutoButtonColor = false
G.TextButton_27.Text = ""
G.TextButton_27.Parent = G.DELIVERY_DEFENSE_ESPRow

-- UICorner_132 (UICorner)
G.UICorner_132 = Instance.new("UICorner")
G.UICorner_132.CornerRadius = UDim.new(0, 12)
G.UICorner_132.Parent = G.TextButton_27

-- UIGradient_87 (UIGradient)
G.UIGradient_87 = Instance.new("UIGradient")
G.UIGradient_87.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_87.Parent = G.TextButton_27

-- Frame_31 (Frame)
G.Frame_31 = Instance.new("Frame")
G.Frame_31.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_31.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_31.BorderSizePixel = 0
G.Frame_31.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_31.Size = UDim2.new(0, 12, 0, 12)
G.Frame_31.Parent = G.TextButton_27

-- UICorner_133 (UICorner)
G.UICorner_133 = Instance.new("UICorner")
G.UICorner_133.CornerRadius = UDim.new(0, 12)
G.UICorner_133.Parent = G.Frame_31

-- HubHoverBar_27 (Frame)
G.HubHoverBar_27 = Instance.new("Frame")
G.HubHoverBar_27.Name = "HubHoverBar"
G.HubHoverBar_27.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_27.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_27.BorderSizePixel = 0
G.HubHoverBar_27.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_27.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_27.ZIndex = 4
G.HubHoverBar_27:SetAttribute("OrvynSolid", true)
G.HubHoverBar_27.Parent = G.DELIVERY_DEFENSE_ESPRow

-- UICorner_134 (UICorner)
G.UICorner_134 = Instance.new("UICorner")
G.UICorner_134.CornerRadius = UDim.new(0, 2)
G.UICorner_134.Parent = G.HubHoverBar_27

-- KeyLabel_27 (TextLabel)
G.KeyLabel_27 = Instance.new("TextLabel")
G.KeyLabel_27.Name = "KeyLabel"
G.KeyLabel_27.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_27.BackgroundTransparency = 1
G.KeyLabel_27.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_27.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_27.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_27.Text = ""
G.KeyLabel_27.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_27.TextSize = 10
G.KeyLabel_27.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_27.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_27.Parent = G.DELIVERY_DEFENSE_ESPRow

-- DefenseRadiusRow (Frame)
G.DefenseRadiusRow = Instance.new("Frame")
G.DefenseRadiusRow.Name = "DefenseRadiusRow"
G.DefenseRadiusRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.DefenseRadiusRow.BackgroundTransparency = 0.68500000238418579
G.DefenseRadiusRow.BorderSizePixel = 0
G.DefenseRadiusRow.LayoutOrder = 174
G.DefenseRadiusRow.Size = UDim2.new(1, -4, 0, 31)
G.DefenseRadiusRow.Parent = G.SettingsFrame

-- UICorner_135 (UICorner)
G.UICorner_135 = Instance.new("UICorner")
G.UICorner_135.CornerRadius = UDim.new(0, 9)
G.UICorner_135.Parent = G.DefenseRadiusRow

-- UIGradient_88 (UIGradient)
G.UIGradient_88 = Instance.new("UIGradient")
G.UIGradient_88.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_88.Rotation = 90
G.UIGradient_88.Parent = G.DefenseRadiusRow

-- TextLabel_32 (TextLabel)
G.TextLabel_32 = Instance.new("TextLabel")
G.TextLabel_32.BackgroundTransparency = 1
G.TextLabel_32.Position = UDim2.new(0, 9, 0, 0)
G.TextLabel_32.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_32.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_32.Text = "Defense Radius"
G.TextLabel_32.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_32.TextSize = 12
G.TextLabel_32.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_32.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_32.Parent = G.DefenseRadiusRow

-- TextLabel_33 (TextLabel)
G.TextLabel_33 = Instance.new("TextLabel")
G.TextLabel_33.AnchorPoint = Vector2.new(1, 0.5)
G.TextLabel_33.BackgroundTransparency = 1
G.TextLabel_33.Position = UDim2.new(1, -9, 0.5, 0)
G.TextLabel_33.Size = UDim2.new(0, 34, 0, 18)
G.TextLabel_33.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_33.Text = "15"
G.TextLabel_33.TextColor3 = Color3.fromRGB(85, 85, 90)
G.TextLabel_33.TextSize = 11
G.TextLabel_33.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_33.Parent = G.DefenseRadiusRow

-- DefenseRadiusSlider (Frame)
G.DefenseRadiusSlider = Instance.new("Frame")
G.DefenseRadiusSlider.Name = "DefenseRadiusSlider"
G.DefenseRadiusSlider.BackgroundTransparency = 1
G.DefenseRadiusSlider.LayoutOrder = 175
G.DefenseRadiusSlider.Size = UDim2.new(1, -4, 0, 28)
G.DefenseRadiusSlider.Parent = G.SettingsFrame

-- Frame_32 (Frame)
G.Frame_32 = Instance.new("Frame")
G.Frame_32.Active = true
G.Frame_32.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_32.BackgroundColor3 = Color3.fromRGB(50, 66, 76)
G.Frame_32.BorderSizePixel = 0
G.Frame_32.Position = UDim2.new(0, 9, 0.5, 0)
G.Frame_32.Size = UDim2.new(1, -18, 0, 6)
G.Frame_32.Parent = G.DefenseRadiusSlider

-- UICorner_136 (UICorner)
G.UICorner_136 = Instance.new("UICorner")
G.UICorner_136.CornerRadius = UDim.new(0, 12)
G.UICorner_136.Parent = G.Frame_32

-- Frame_33 (Frame)
G.Frame_33 = Instance.new("Frame")
G.Frame_33.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.Frame_33.BackgroundTransparency = 0.2199999988079071
G.Frame_33.BorderSizePixel = 0
G.Frame_33.Size = UDim2.new(0.125, 0, 1, 0)
G.Frame_33.Parent = G.Frame_32

-- UICorner_137 (UICorner)
G.UICorner_137 = Instance.new("UICorner")
G.UICorner_137.CornerRadius = UDim.new(0, 12)
G.UICorner_137.Parent = G.Frame_33

-- Frame_34 (Frame)
G.Frame_34 = Instance.new("Frame")
G.Frame_34.AnchorPoint = Vector2.new(0.5, 0.5)
G.Frame_34.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_34.BorderSizePixel = 0
G.Frame_34.Position = UDim2.new(0.125, 0, 0.5, 0)
G.Frame_34.Size = UDim2.new(0, 14, 0, 14)
G.Frame_34.Parent = G.Frame_32

-- UICorner_138 (UICorner)
G.UICorner_138 = Instance.new("UICorner")
G.UICorner_138.CornerRadius = UDim.new(0, 12)
G.UICorner_138.Parent = G.Frame_34

-- InterfaceSection (TextLabel)
G.InterfaceSection = Instance.new("TextLabel")
G.InterfaceSection.Name = "InterfaceSection"
G.InterfaceSection.BackgroundTransparency = 1
G.InterfaceSection.LayoutOrder = 190
G.InterfaceSection.Size = UDim2.new(1, -4, 0, 18)
G.InterfaceSection.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.InterfaceSection.Text = "INTERFACE"
G.InterfaceSection.TextColor3 = Color3.fromRGB(255, 255, 255)
G.InterfaceSection.TextSize = 10
G.InterfaceSection.TextXAlignment = Enum.TextXAlignment.Left
G.InterfaceSection.Parent = G.SettingsFrame

-- UIGradient_89 (UIGradient)
G.UIGradient_89 = Instance.new("UIGradient")
G.UIGradient_89.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(38, 38, 42)), ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))})
G.UIGradient_89.Rotation = 203.05722045898438
G.UIGradient_89.Parent = G.InterfaceSection

-- UIPadding_7 (UIPadding)
G.UIPadding_7 = Instance.new("UIPadding")
G.UIPadding_7.PaddingLeft = UDim.new(0, 11)
G.UIPadding_7.Parent = G.InterfaceSection

-- HubPip_6 (Frame)
G.HubPip_6 = Instance.new("Frame")
G.HubPip_6.Name = "HubPip"
G.HubPip_6.AnchorPoint = Vector2.new(0, 0.5)
G.HubPip_6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.HubPip_6.BorderSizePixel = 0
G.HubPip_6.Position = UDim2.new(0, -9, 0.5, -2)
G.HubPip_6.Size = UDim2.new(0, 3, 0, 10)
G.HubPip_6:SetAttribute("OrvynSolid", true)
G.HubPip_6.Parent = G.InterfaceSection

-- UICorner_139 (UICorner)
G.UICorner_139 = Instance.new("UICorner")
G.UICorner_139.CornerRadius = UDim.new(0, 2)
G.UICorner_139.Parent = G.HubPip_6

-- UIGradient_90 (UIGradient)
G.UIGradient_90 = Instance.new("UIGradient")
G.UIGradient_90.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_90.Rotation = 90
G.UIGradient_90.Parent = G.HubPip_6

-- Divider_6 (Frame)
G.Divider_6 = Instance.new("Frame")
G.Divider_6.Name = "Divider"
G.Divider_6.AnchorPoint = Vector2.new(0, 1)
G.Divider_6.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.Divider_6.BackgroundTransparency = 0.55000001192092896
G.Divider_6.BorderSizePixel = 0
G.Divider_6.Position = UDim2.new(0, 2, 1, -2)
G.Divider_6.Size = UDim2.new(1, -4, 0, 1)
G.Divider_6.Parent = G.InterfaceSection

-- UIGradient_91 (UIGradient)
G.UIGradient_91 = Instance.new("UIGradient")
G.UIGradient_91.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(1, 1, 0)})
G.UIGradient_91.Parent = G.Divider_6

-- OpenKeyRow (Frame)
G.OpenKeyRow = Instance.new("Frame")
G.OpenKeyRow.Name = "OpenKeyRow"
G.OpenKeyRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.OpenKeyRow.BackgroundTransparency = 0.68500000238418579
G.OpenKeyRow.BorderSizePixel = 0
G.OpenKeyRow.LayoutOrder = 192
G.OpenKeyRow.Size = UDim2.new(1, 0, 0, 36)
G.OpenKeyRow.Parent = G.SettingsFrame

-- UICorner_140 (UICorner)
G.UICorner_140 = Instance.new("UICorner")
G.UICorner_140.CornerRadius = UDim.new(0, 9)
G.UICorner_140.Parent = G.OpenKeyRow

-- UIGradient_92 (UIGradient)
G.UIGradient_92 = Instance.new("UIGradient")
G.UIGradient_92.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_92.Rotation = 90
G.UIGradient_92.Parent = G.OpenKeyRow

-- TextLabel_34 (TextLabel)
G.TextLabel_34 = Instance.new("TextLabel")
G.TextLabel_34.BackgroundTransparency = 1
G.TextLabel_34.Position = UDim2.new(0, 9, 0, 0)
G.TextLabel_34.Size = UDim2.new(1, -110, 1, 0)
G.TextLabel_34.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_34.Text = "Open Key"
G.TextLabel_34.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_34.TextSize = 13
G.TextLabel_34.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_34.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_34.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_34.Parent = G.OpenKeyRow

-- OpenKeyBtn (TextButton)
G.OpenKeyBtn = Instance.new("TextButton")
G.OpenKeyBtn.Name = "OpenKeyBtn"
G.OpenKeyBtn.AnchorPoint = Vector2.new(1, 0.5)
G.OpenKeyBtn.BackgroundColor3 = Color3.fromRGB(50, 66, 76)
G.OpenKeyBtn.BackgroundTransparency = 0.55000001192092896
G.OpenKeyBtn.BorderSizePixel = 0
G.OpenKeyBtn.Position = UDim2.new(1, -9, 0.5, 0)
G.OpenKeyBtn.Size = UDim2.new(0, 84, 0, 26)
G.OpenKeyBtn.AutoButtonColor = false
G.OpenKeyBtn.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.OpenKeyBtn.Text = "K"
G.OpenKeyBtn.TextColor3 = Color3.fromRGB(235, 235, 238)
G.OpenKeyBtn.TextSize = 11
G.OpenKeyBtn.TextStrokeTransparency = 0.74000000953674316
G.OpenKeyBtn.Parent = G.OpenKeyRow

-- UICorner_141 (UICorner)
G.UICorner_141 = Instance.new("UICorner")
G.UICorner_141.CornerRadius = UDim.new(0, 7)
G.UICorner_141.Parent = G.OpenKeyBtn

-- UIStroke_37 (UIStroke)
G.UIStroke_37 = Instance.new("UIStroke")
G.UIStroke_37.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_37.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_37.Transparency = 0.40000000596046448
G.UIStroke_37.Parent = G.OpenKeyBtn

-- AUTO_GRABRow (Frame)
G.AUTO_GRABRow = Instance.new("Frame")
G.AUTO_GRABRow.Name = "AUTO_GRABRow"
G.AUTO_GRABRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.AUTO_GRABRow.BackgroundTransparency = 0.68500000238418579
G.AUTO_GRABRow.BorderSizePixel = 0
G.AUTO_GRABRow.LayoutOrder = 132
G.AUTO_GRABRow.Size = UDim2.new(1, 0, 0, 36)
G.AUTO_GRABRow.Parent = G.SettingsFrame

-- UICorner_142 (UICorner)
G.UICorner_142 = Instance.new("UICorner")
G.UICorner_142.CornerRadius = UDim.new(0, 9)
G.UICorner_142.Parent = G.AUTO_GRABRow

-- UIGradient_93 (UIGradient)
G.UIGradient_93 = Instance.new("UIGradient")
G.UIGradient_93.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_93.Rotation = 90
G.UIGradient_93.Parent = G.AUTO_GRABRow

-- UIStroke_38 (UIStroke)
G.UIStroke_38 = Instance.new("UIStroke")
G.UIStroke_38.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_38.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_38.Thickness = 0.80000001192092896
G.UIStroke_38.Transparency = 0.34999999403953552
G.UIStroke_38.Parent = G.AUTO_GRABRow

-- TextLabel_35 (TextLabel)
G.TextLabel_35 = Instance.new("TextLabel")
G.TextLabel_35.BackgroundTransparency = 1
G.TextLabel_35.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_35.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_35.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_35.Text = "Auto Grab"
G.TextLabel_35.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_35.TextSize = 13
G.TextLabel_35.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_35.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_35.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_35.Parent = G.AUTO_GRABRow

-- TextButton_28 (TextButton)
G.TextButton_28 = Instance.new("TextButton")
G.TextButton_28.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_28.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_28.BorderSizePixel = 0
G.TextButton_28.ClipsDescendants = true
G.TextButton_28.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_28.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_28.AutoButtonColor = false
G.TextButton_28.Text = ""
G.TextButton_28.Parent = G.AUTO_GRABRow

-- UICorner_143 (UICorner)
G.UICorner_143 = Instance.new("UICorner")
G.UICorner_143.CornerRadius = UDim.new(0, 12)
G.UICorner_143.Parent = G.TextButton_28

-- UIGradient_94 (UIGradient)
G.UIGradient_94 = Instance.new("UIGradient")
G.UIGradient_94.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_94.Parent = G.TextButton_28

-- Frame_35 (Frame)
G.Frame_35 = Instance.new("Frame")
G.Frame_35.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_35.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_35.BorderSizePixel = 0
G.Frame_35.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_35.Size = UDim2.new(0, 12, 0, 12)
G.Frame_35.Parent = G.TextButton_28

-- UICorner_144 (UICorner)
G.UICorner_144 = Instance.new("UICorner")
G.UICorner_144.CornerRadius = UDim.new(0, 12)
G.UICorner_144.Parent = G.Frame_35

-- HubHoverBar_28 (Frame)
G.HubHoverBar_28 = Instance.new("Frame")
G.HubHoverBar_28.Name = "HubHoverBar"
G.HubHoverBar_28.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_28.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_28.BorderSizePixel = 0
G.HubHoverBar_28.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_28.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_28.ZIndex = 4
G.HubHoverBar_28:SetAttribute("OrvynSolid", true)
G.HubHoverBar_28.Parent = G.AUTO_GRABRow

-- UICorner_145 (UICorner)
G.UICorner_145 = Instance.new("UICorner")
G.UICorner_145.CornerRadius = UDim.new(0, 2)
G.UICorner_145.Parent = G.HubHoverBar_28

-- KeyLabel_28 (TextLabel)
G.KeyLabel_28 = Instance.new("TextLabel")
G.KeyLabel_28.Name = "KeyLabel"
G.KeyLabel_28.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_28.BackgroundTransparency = 1
G.KeyLabel_28.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_28.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_28.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_28.Text = ""
G.KeyLabel_28.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_28.TextSize = 10
G.KeyLabel_28.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_28.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_28.Parent = G.AUTO_GRABRow

-- QUICK_ADMINRow (Frame)
G.QUICK_ADMINRow = Instance.new("Frame")
G.QUICK_ADMINRow.Name = "QUICK_ADMINRow"
G.QUICK_ADMINRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.QUICK_ADMINRow.BackgroundTransparency = 0.68500000238418579
G.QUICK_ADMINRow.BorderSizePixel = 0
G.QUICK_ADMINRow.LayoutOrder = 133
G.QUICK_ADMINRow.Size = UDim2.new(1, 0, 0, 36)
G.QUICK_ADMINRow.Parent = G.SettingsFrame

-- UICorner_146 (UICorner)
G.UICorner_146 = Instance.new("UICorner")
G.UICorner_146.CornerRadius = UDim.new(0, 9)
G.UICorner_146.Parent = G.QUICK_ADMINRow

-- UIGradient_95 (UIGradient)
G.UIGradient_95 = Instance.new("UIGradient")
G.UIGradient_95.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_95.Rotation = 90
G.UIGradient_95.Parent = G.QUICK_ADMINRow

-- UIStroke_39 (UIStroke)
G.UIStroke_39 = Instance.new("UIStroke")
G.UIStroke_39.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_39.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_39.Thickness = 0.80000001192092896
G.UIStroke_39.Transparency = 1
G.UIStroke_39.Parent = G.QUICK_ADMINRow

-- TextLabel_36 (TextLabel)
G.TextLabel_36 = Instance.new("TextLabel")
G.TextLabel_36.BackgroundTransparency = 1
G.TextLabel_36.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_36.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_36.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_36.Text = "Quick Admin"
G.TextLabel_36.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_36.TextSize = 13
G.TextLabel_36.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_36.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_36.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_36.Parent = G.QUICK_ADMINRow

-- TextButton_29 (TextButton)
G.TextButton_29 = Instance.new("TextButton")
G.TextButton_29.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_29.BackgroundColor3 = Color3.fromRGB(50, 66, 76)
G.TextButton_29.BorderSizePixel = 0
G.TextButton_29.ClipsDescendants = true
G.TextButton_29.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_29.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_29.AutoButtonColor = false
G.TextButton_29.Text = ""
G.TextButton_29.Parent = G.QUICK_ADMINRow

-- UICorner_147 (UICorner)
G.UICorner_147 = Instance.new("UICorner")
G.UICorner_147.CornerRadius = UDim.new(0, 12)
G.UICorner_147.Parent = G.TextButton_29

-- UIGradient_96 (UIGradient)
G.UIGradient_96 = Instance.new("UIGradient")
G.UIGradient_96.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_96.Enabled = false
G.UIGradient_96.Parent = G.TextButton_29

-- Frame_36 (Frame)
G.Frame_36 = Instance.new("Frame")
G.Frame_36.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_36.BackgroundColor3 = Color3.fromRGB(205, 228, 232)
G.Frame_36.BorderSizePixel = 0
G.Frame_36.Position = UDim2.new(0, 3, 0.5, 0)
G.Frame_36.Size = UDim2.new(0, 12, 0, 12)
G.Frame_36.Parent = G.TextButton_29

-- UICorner_148 (UICorner)
G.UICorner_148 = Instance.new("UICorner")
G.UICorner_148.CornerRadius = UDim.new(0, 12)
G.UICorner_148.Parent = G.Frame_36

-- HubHoverBar_29 (Frame)
G.HubHoverBar_29 = Instance.new("Frame")
G.HubHoverBar_29.Name = "HubHoverBar"
G.HubHoverBar_29.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_29.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_29.BorderSizePixel = 0
G.HubHoverBar_29.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_29.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_29.ZIndex = 4
G.HubHoverBar_29:SetAttribute("OrvynSolid", true)
G.HubHoverBar_29.Parent = G.QUICK_ADMINRow

-- UICorner_149 (UICorner)
G.UICorner_149 = Instance.new("UICorner")
G.UICorner_149.CornerRadius = UDim.new(0, 2)
G.UICorner_149.Parent = G.HubHoverBar_29

-- KeyLabel_29 (TextLabel)
G.KeyLabel_29 = Instance.new("TextLabel")
G.KeyLabel_29.Name = "KeyLabel"
G.KeyLabel_29.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_29.BackgroundTransparency = 1
G.KeyLabel_29.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_29.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_29.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_29.Text = ""
G.KeyLabel_29.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_29.TextSize = 10
G.KeyLabel_29.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_29.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_29.Parent = G.QUICK_ADMINRow

-- RESET_SIZERow (Frame)
G.RESET_SIZERow = Instance.new("Frame")
G.RESET_SIZERow.Name = "RESET_SIZERow"
G.RESET_SIZERow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.RESET_SIZERow.BackgroundTransparency = 0.68500000238418579
G.RESET_SIZERow.BorderSizePixel = 0
G.RESET_SIZERow.LayoutOrder = 200
G.RESET_SIZERow.Size = UDim2.new(1, 0, 0, 36)
G.RESET_SIZERow.Parent = G.SettingsFrame

-- UICorner_150 (UICorner)
G.UICorner_150 = Instance.new("UICorner")
G.UICorner_150.CornerRadius = UDim.new(0, 9)
G.UICorner_150.Parent = G.RESET_SIZERow

-- UIGradient_97 (UIGradient)
G.UIGradient_97 = Instance.new("UIGradient")
G.UIGradient_97.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_97.Rotation = 90
G.UIGradient_97.Parent = G.RESET_SIZERow

-- UIStroke_40 (UIStroke)
G.UIStroke_40 = Instance.new("UIStroke")
G.UIStroke_40.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_40.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_40.Thickness = 0.80000001192092896
G.UIStroke_40.Transparency = 1
G.UIStroke_40.Parent = G.RESET_SIZERow

-- TextLabel_37 (TextLabel)
G.TextLabel_37 = Instance.new("TextLabel")
G.TextLabel_37.BackgroundTransparency = 1
G.TextLabel_37.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_37.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_37.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_37.Text = "Reset Size"
G.TextLabel_37.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_37.TextSize = 13
G.TextLabel_37.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_37.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_37.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_37.Parent = G.RESET_SIZERow

-- TextButton_30 (TextButton)
G.TextButton_30 = Instance.new("TextButton")
G.TextButton_30.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_30.BackgroundColor3 = Color3.fromRGB(50, 66, 76)
G.TextButton_30.BorderSizePixel = 0
G.TextButton_30.ClipsDescendants = true
G.TextButton_30.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_30.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_30.AutoButtonColor = false
G.TextButton_30.Text = ""
G.TextButton_30.Parent = G.RESET_SIZERow

-- UICorner_151 (UICorner)
G.UICorner_151 = Instance.new("UICorner")
G.UICorner_151.CornerRadius = UDim.new(0, 12)
G.UICorner_151.Parent = G.TextButton_30

-- UIGradient_98 (UIGradient)
G.UIGradient_98 = Instance.new("UIGradient")
G.UIGradient_98.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_98.Enabled = false
G.UIGradient_98.Parent = G.TextButton_30

-- Frame_37 (Frame)
G.Frame_37 = Instance.new("Frame")
G.Frame_37.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_37.BackgroundColor3 = Color3.fromRGB(205, 228, 232)
G.Frame_37.BorderSizePixel = 0
G.Frame_37.Position = UDim2.new(0, 3, 0.5, 0)
G.Frame_37.Size = UDim2.new(0, 12, 0, 12)
G.Frame_37.Parent = G.TextButton_30

-- UICorner_152 (UICorner)
G.UICorner_152 = Instance.new("UICorner")
G.UICorner_152.CornerRadius = UDim.new(0, 12)
G.UICorner_152.Parent = G.Frame_37

-- HubHoverBar_30 (Frame)
G.HubHoverBar_30 = Instance.new("Frame")
G.HubHoverBar_30.Name = "HubHoverBar"
G.HubHoverBar_30.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_30.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_30.BorderSizePixel = 0
G.HubHoverBar_30.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_30.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_30.ZIndex = 4
G.HubHoverBar_30:SetAttribute("OrvynSolid", true)
G.HubHoverBar_30.Parent = G.RESET_SIZERow

-- UICorner_153 (UICorner)
G.UICorner_153 = Instance.new("UICorner")
G.UICorner_153.CornerRadius = UDim.new(0, 2)
G.UICorner_153.Parent = G.HubHoverBar_30

-- KeyLabel_30 (TextLabel)
G.KeyLabel_30 = Instance.new("TextLabel")
G.KeyLabel_30.Name = "KeyLabel"
G.KeyLabel_30.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_30.BackgroundTransparency = 1
G.KeyLabel_30.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_30.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_30.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_30.Text = ""
G.KeyLabel_30.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_30.TextSize = 10
G.KeyLabel_30.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_30.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_30.Parent = G.RESET_SIZERow

-- GuiTransparencyRow (Frame)
G.GuiTransparencyRow = Instance.new("Frame")
G.GuiTransparencyRow.Name = "GuiTransparencyRow"
G.GuiTransparencyRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.GuiTransparencyRow.BackgroundTransparency = 0.66250002384185791
G.GuiTransparencyRow.BorderSizePixel = 0
G.GuiTransparencyRow.LayoutOrder = 191
G.GuiTransparencyRow.Size = UDim2.new(1, 0, 0, 52)
G.GuiTransparencyRow.Parent = G.SettingsFrame

-- UICorner_154 (UICorner)
G.UICorner_154 = Instance.new("UICorner")
G.UICorner_154.CornerRadius = UDim.new(0, 10)
G.UICorner_154.Parent = G.GuiTransparencyRow

-- UIStroke_41 (UIStroke)
G.UIStroke_41 = Instance.new("UIStroke")
G.UIStroke_41.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_41.Color = Color3.fromRGB(38, 58, 68)
G.UIStroke_41.Transparency = 0.60000002384185791
G.UIStroke_41.Parent = G.GuiTransparencyRow

-- TextLabel_38 (TextLabel)
G.TextLabel_38 = Instance.new("TextLabel")
G.TextLabel_38.BackgroundTransparency = 1
G.TextLabel_38.Position = UDim2.new(0, 9, 0, 4)
G.TextLabel_38.Size = UDim2.new(1, -52, 0, 22)
G.TextLabel_38.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_38.Text = "GUI Transparency"
G.TextLabel_38.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_38.TextSize = 12
G.TextLabel_38.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_38.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_38.Parent = G.GuiTransparencyRow

-- TextBox (TextBox)
G.TextBox = Instance.new("TextBox")
G.TextBox.AnchorPoint = Vector2.new(1, 0)
G.TextBox.BackgroundColor3 = Color3.fromRGB(14, 20, 25)
G.TextBox.BorderSizePixel = 0
G.TextBox.Position = UDim2.new(1, -8, 0, 5)
G.TextBox.Size = UDim2.new(0, 40, 0, 18)
G.TextBox.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextBox.Text = "55"
G.TextBox.TextColor3 = Color3.fromRGB(0, 0, 0)
G.TextBox.TextSize = 11
G.TextBox.TextStrokeTransparency = 0.74000000953674316
G.TextBox.ClearTextOnFocus = false
G.TextBox.Parent = G.GuiTransparencyRow

-- UICorner_155 (UICorner)
G.UICorner_155 = Instance.new("UICorner")
G.UICorner_155.CornerRadius = UDim.new(0, 5)
G.UICorner_155.Parent = G.TextBox

-- UIStroke_42 (UIStroke)
G.UIStroke_42 = Instance.new("UIStroke")
G.UIStroke_42.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_42.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_42.Transparency = 0.44999998807907104
G.UIStroke_42.Parent = G.TextBox

-- SliderHitArea (TextButton)
G.SliderHitArea = Instance.new("TextButton")
G.SliderHitArea.Name = "SliderHitArea"
G.SliderHitArea.BackgroundTransparency = 1
G.SliderHitArea.Position = UDim2.new(0, 9, 0, 26)
G.SliderHitArea.Size = UDim2.new(1, -18, 0, 24)
G.SliderHitArea.AutoButtonColor = false
G.SliderHitArea.Text = ""
G.SliderHitArea.Parent = G.GuiTransparencyRow

-- Track (Frame)
G.Track = Instance.new("Frame")
G.Track.Name = "Track"
G.Track.BackgroundColor3 = Color3.fromRGB(50, 66, 76)
G.Track.BorderSizePixel = 0
G.Track.Position = UDim2.new(0, 0, 0.5, -3)
G.Track.Size = UDim2.new(1, 0, 0, 6)
G.Track.Parent = G.SliderHitArea

-- UICorner_156 (UICorner)
G.UICorner_156 = Instance.new("UICorner")
G.UICorner_156.CornerRadius = UDim.new(0, 12)
G.UICorner_156.Parent = G.Track

-- Fill (Frame)
G.Fill = Instance.new("Frame")
G.Fill.Name = "Fill"
G.Fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Fill.BorderSizePixel = 0
G.Fill.Size = UDim2.new(0.55000001192092896, 0, 1, 0)
G.Fill.Parent = G.Track

-- UICorner_157 (UICorner)
G.UICorner_157 = Instance.new("UICorner")
G.UICorner_157.CornerRadius = UDim.new(0, 12)
G.UICorner_157.Parent = G.Fill

-- UIGradient_99 (UIGradient)
G.UIGradient_99 = Instance.new("UIGradient")
G.UIGradient_99.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_99.Parent = G.Fill

-- Knob (Frame)
G.Knob = Instance.new("Frame")
G.Knob.Name = "Knob"
G.Knob.AnchorPoint = Vector2.new(0.5, 0.5)
G.Knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Knob.BorderSizePixel = 0
G.Knob.Position = UDim2.new(0.55000001192092896, 0, 0.5, 0)
G.Knob.Size = UDim2.new(0, 13, 0, 13)
G.Knob.Parent = G.Track

-- UICorner_158 (UICorner)
G.UICorner_158 = Instance.new("UICorner")
G.UICorner_158.CornerRadius = UDim.new(0, 12)
G.UICorner_158.Parent = G.Knob

-- UIStroke_43 (UIStroke)
G.UIStroke_43 = Instance.new("UIStroke")
G.UIStroke_43.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_43.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_43.Thickness = 1.5
G.UIStroke_43.Transparency = 0.10000000149011612
G.UIStroke_43.Parent = G.Knob

-- PvPModeRow (Frame)
G.PvPModeRow = Instance.new("Frame")
G.PvPModeRow.Name = "PvPModeRow"
G.PvPModeRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.PvPModeRow.BackgroundTransparency = 0.68500000238418579
G.PvPModeRow.BorderSizePixel = 0
G.PvPModeRow.Size = UDim2.new(1, 0, 0, 36)
G.PvPModeRow.Parent = G.SettingsFrame

-- UICorner_159 (UICorner)
G.UICorner_159 = Instance.new("UICorner")
G.UICorner_159.CornerRadius = UDim.new(0, 9)
G.UICorner_159.Parent = G.PvPModeRow

-- UIGradient_100 (UIGradient)
G.UIGradient_100 = Instance.new("UIGradient")
G.UIGradient_100.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_100.Rotation = 90
G.UIGradient_100.Parent = G.PvPModeRow

-- TextLabel_39 (TextLabel)
G.TextLabel_39 = Instance.new("TextLabel")
G.TextLabel_39.BackgroundTransparency = 1
G.TextLabel_39.Position = UDim2.new(0, 9, 0, 0)
G.TextLabel_39.Size = UDim2.new(1, -140, 1, 0)
G.TextLabel_39.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_39.Text = "PvP Mode"
G.TextLabel_39.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_39.TextSize = 13
G.TextLabel_39.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_39.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_39.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_39.Parent = G.PvPModeRow

-- Frame_38 (Frame)
G.Frame_38 = Instance.new("Frame")
G.Frame_38.AnchorPoint = Vector2.new(1, 0.5)
G.Frame_38.BackgroundTransparency = 1
G.Frame_38.Position = UDim2.new(1, -6, 0.5, 0)
G.Frame_38.Size = UDim2.new(0, 124, 1, -8)
G.Frame_38.Parent = G.PvPModeRow

-- UIListLayout_6 (UIListLayout)
G.UIListLayout_6 = Instance.new("UIListLayout")
G.UIListLayout_6.FillDirection = Enum.FillDirection.Horizontal
G.UIListLayout_6.Padding = UDim.new(0, 4)
G.UIListLayout_6.SortOrder = Enum.SortOrder.LayoutOrder
G.UIListLayout_6.Parent = G.Frame_38

-- FlashModeButton (TextButton)
G.FlashModeButton = Instance.new("TextButton")
G.FlashModeButton.Name = "FlashModeButton"
G.FlashModeButton.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.FlashModeButton.BackgroundTransparency = 0.55000001192092896
G.FlashModeButton.BorderSizePixel = 0
G.FlashModeButton.LayoutOrder = 1
G.FlashModeButton.Size = UDim2.new(0.5, -2, 1, 0)
G.FlashModeButton.AutoButtonColor = false
G.FlashModeButton.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.FlashModeButton.Text = "Flash"
G.FlashModeButton.TextColor3 = Color3.fromRGB(160, 196, 200)
G.FlashModeButton.TextSize = 11
G.FlashModeButton.TextStrokeTransparency = 0.74000000953674316
G.FlashModeButton.Parent = G.Frame_38

-- UICorner_160 (UICorner)
G.UICorner_160 = Instance.new("UICorner")
G.UICorner_160.CornerRadius = UDim.new(0, 9)
G.UICorner_160.Parent = G.FlashModeButton

-- CloneModeButton (TextButton)
G.CloneModeButton = Instance.new("TextButton")
G.CloneModeButton.Name = "CloneModeButton"
G.CloneModeButton.BackgroundColor3 = Color3.fromRGB(40, 62, 74)
G.CloneModeButton.BackgroundTransparency = 0.55000001192092896
G.CloneModeButton.BorderSizePixel = 0
G.CloneModeButton.LayoutOrder = 2
G.CloneModeButton.Size = UDim2.new(0.5, -2, 1, 0)
G.CloneModeButton.AutoButtonColor = false
G.CloneModeButton.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.CloneModeButton.Text = "Clone"
G.CloneModeButton.TextColor3 = Color3.fromRGB(245, 245, 245)
G.CloneModeButton.TextSize = 11
G.CloneModeButton.TextStrokeTransparency = 0.74000000953674316
G.CloneModeButton.Parent = G.Frame_38

-- UICorner_161 (UICorner)
G.UICorner_161 = Instance.new("UICorner")
G.UICorner_161.CornerRadius = UDim.new(0, 9)
G.UICorner_161.Parent = G.CloneModeButton

-- INF_JUMPRow (Frame)
G.INF_JUMPRow = Instance.new("Frame")
G.INF_JUMPRow.Name = "INF_JUMPRow"
G.INF_JUMPRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.INF_JUMPRow.BackgroundTransparency = 0.68500000238418579
G.INF_JUMPRow.BorderSizePixel = 0
G.INF_JUMPRow.LayoutOrder = 179
G.INF_JUMPRow.Size = UDim2.new(1, 0, 0, 36)
G.INF_JUMPRow.Parent = G.SettingsFrame

-- UICorner_162 (UICorner)
G.UICorner_162 = Instance.new("UICorner")
G.UICorner_162.CornerRadius = UDim.new(0, 9)
G.UICorner_162.Parent = G.INF_JUMPRow

-- UIGradient_101 (UIGradient)
G.UIGradient_101 = Instance.new("UIGradient")
G.UIGradient_101.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_101.Rotation = 90
G.UIGradient_101.Parent = G.INF_JUMPRow

-- UIStroke_44 (UIStroke)
G.UIStroke_44 = Instance.new("UIStroke")
G.UIStroke_44.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_44.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_44.Thickness = 0.80000001192092896
G.UIStroke_44.Transparency = 1
G.UIStroke_44.Parent = G.INF_JUMPRow

-- TextLabel_40 (TextLabel)
G.TextLabel_40 = Instance.new("TextLabel")
G.TextLabel_40.BackgroundTransparency = 1
G.TextLabel_40.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_40.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_40.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_40.Text = "Infinity Jump"
G.TextLabel_40.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_40.TextSize = 13
G.TextLabel_40.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_40.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_40.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_40.Parent = G.INF_JUMPRow

-- TextButton_31 (TextButton)
G.TextButton_31 = Instance.new("TextButton")
G.TextButton_31.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_31.BackgroundColor3 = Color3.fromRGB(50, 66, 76)
G.TextButton_31.BorderSizePixel = 0
G.TextButton_31.ClipsDescendants = true
G.TextButton_31.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_31.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_31.AutoButtonColor = false
G.TextButton_31.Text = ""
G.TextButton_31.Parent = G.INF_JUMPRow

-- UICorner_163 (UICorner)
G.UICorner_163 = Instance.new("UICorner")
G.UICorner_163.CornerRadius = UDim.new(0, 12)
G.UICorner_163.Parent = G.TextButton_31

-- UIGradient_102 (UIGradient)
G.UIGradient_102 = Instance.new("UIGradient")
G.UIGradient_102.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_102.Enabled = false
G.UIGradient_102.Parent = G.TextButton_31

-- Frame_39 (Frame)
G.Frame_39 = Instance.new("Frame")
G.Frame_39.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_39.BackgroundColor3 = Color3.fromRGB(205, 228, 232)
G.Frame_39.BorderSizePixel = 0
G.Frame_39.Position = UDim2.new(0, 3, 0.5, 0)
G.Frame_39.Size = UDim2.new(0, 12, 0, 12)
G.Frame_39.Parent = G.TextButton_31

-- UICorner_164 (UICorner)
G.UICorner_164 = Instance.new("UICorner")
G.UICorner_164.CornerRadius = UDim.new(0, 12)
G.UICorner_164.Parent = G.Frame_39

-- HubHoverBar_31 (Frame)
G.HubHoverBar_31 = Instance.new("Frame")
G.HubHoverBar_31.Name = "HubHoverBar"
G.HubHoverBar_31.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_31.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_31.BorderSizePixel = 0
G.HubHoverBar_31.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_31.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_31.ZIndex = 4
G.HubHoverBar_31:SetAttribute("OrvynSolid", true)
G.HubHoverBar_31.Parent = G.INF_JUMPRow

-- UICorner_165 (UICorner)
G.UICorner_165 = Instance.new("UICorner")
G.UICorner_165.CornerRadius = UDim.new(0, 2)
G.UICorner_165.Parent = G.HubHoverBar_31

-- KeyLabel_31 (TextLabel)
G.KeyLabel_31 = Instance.new("TextLabel")
G.KeyLabel_31.Name = "KeyLabel"
G.KeyLabel_31.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_31.BackgroundTransparency = 1
G.KeyLabel_31.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_31.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_31.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_31.Text = ""
G.KeyLabel_31.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_31.TextSize = 10
G.KeyLabel_31.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_31.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_31.Parent = G.INF_JUMPRow

-- FloatButtonsSection (TextLabel)
G.FloatButtonsSection = Instance.new("TextLabel")
G.FloatButtonsSection.Name = "FloatButtonsSection"
G.FloatButtonsSection.BackgroundTransparency = 1
G.FloatButtonsSection.LayoutOrder = 180
G.FloatButtonsSection.Size = UDim2.new(1, -4, 0, 18)
G.FloatButtonsSection.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.FloatButtonsSection.Text = "FLOAT BUTTONS"
G.FloatButtonsSection.TextColor3 = Color3.fromRGB(255, 255, 255)
G.FloatButtonsSection.TextSize = 10
G.FloatButtonsSection.TextXAlignment = Enum.TextXAlignment.Left
G.FloatButtonsSection.Parent = G.SettingsFrame

-- UIGradient_103 (UIGradient)
G.UIGradient_103 = Instance.new("UIGradient")
G.UIGradient_103.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(38, 38, 42)), ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))})
G.UIGradient_103.Rotation = 203.05722045898438
G.UIGradient_103.Parent = G.FloatButtonsSection

-- UIPadding_8 (UIPadding)
G.UIPadding_8 = Instance.new("UIPadding")
G.UIPadding_8.PaddingLeft = UDim.new(0, 11)
G.UIPadding_8.Parent = G.FloatButtonsSection

-- HubPip_7 (Frame)
G.HubPip_7 = Instance.new("Frame")
G.HubPip_7.Name = "HubPip"
G.HubPip_7.AnchorPoint = Vector2.new(0, 0.5)
G.HubPip_7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.HubPip_7.BorderSizePixel = 0
G.HubPip_7.Position = UDim2.new(0, -9, 0.5, -2)
G.HubPip_7.Size = UDim2.new(0, 3, 0, 10)
G.HubPip_7:SetAttribute("OrvynSolid", true)
G.HubPip_7.Parent = G.FloatButtonsSection

-- UICorner_166 (UICorner)
G.UICorner_166 = Instance.new("UICorner")
G.UICorner_166.CornerRadius = UDim.new(0, 2)
G.UICorner_166.Parent = G.HubPip_7

-- UIGradient_104 (UIGradient)
G.UIGradient_104 = Instance.new("UIGradient")
G.UIGradient_104.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_104.Rotation = 90
G.UIGradient_104.Parent = G.HubPip_7

-- Divider_7 (Frame)
G.Divider_7 = Instance.new("Frame")
G.Divider_7.Name = "Divider"
G.Divider_7.AnchorPoint = Vector2.new(0, 1)
G.Divider_7.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.Divider_7.BackgroundTransparency = 0.55000001192092896
G.Divider_7.BorderSizePixel = 0
G.Divider_7.Position = UDim2.new(0, 2, 1, -2)
G.Divider_7.Size = UDim2.new(1, -4, 0, 1)
G.Divider_7.Parent = G.FloatButtonsSection

-- UIGradient_105 (UIGradient)
G.UIGradient_105 = Instance.new("UIGradient")
G.UIGradient_105.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(1, 1, 0)})
G.UIGradient_105.Parent = G.Divider_7

-- SHOW_ALLOWRow (Frame)
G.SHOW_ALLOWRow = Instance.new("Frame")
G.SHOW_ALLOWRow.Name = "SHOW_ALLOWRow"
G.SHOW_ALLOWRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.SHOW_ALLOWRow.BackgroundTransparency = 0.68500000238418579
G.SHOW_ALLOWRow.BorderSizePixel = 0
G.SHOW_ALLOWRow.LayoutOrder = 181
G.SHOW_ALLOWRow.Size = UDim2.new(1, 0, 0, 36)
G.SHOW_ALLOWRow.Parent = G.SettingsFrame

-- UICorner_167 (UICorner)
G.UICorner_167 = Instance.new("UICorner")
G.UICorner_167.CornerRadius = UDim.new(0, 9)
G.UICorner_167.Parent = G.SHOW_ALLOWRow

-- UIGradient_106 (UIGradient)
G.UIGradient_106 = Instance.new("UIGradient")
G.UIGradient_106.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_106.Rotation = 90
G.UIGradient_106.Parent = G.SHOW_ALLOWRow

-- UIStroke_45 (UIStroke)
G.UIStroke_45 = Instance.new("UIStroke")
G.UIStroke_45.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_45.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_45.Thickness = 0.80000001192092896
G.UIStroke_45.Transparency = 0.34999999403953552
G.UIStroke_45.Parent = G.SHOW_ALLOWRow

-- TextLabel_41 (TextLabel)
G.TextLabel_41 = Instance.new("TextLabel")
G.TextLabel_41.BackgroundTransparency = 1
G.TextLabel_41.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_41.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_41.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_41.Text = "Show Allow"
G.TextLabel_41.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_41.TextSize = 13
G.TextLabel_41.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_41.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_41.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_41.Parent = G.SHOW_ALLOWRow

-- TextButton_32 (TextButton)
G.TextButton_32 = Instance.new("TextButton")
G.TextButton_32.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_32.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_32.BorderSizePixel = 0
G.TextButton_32.ClipsDescendants = true
G.TextButton_32.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_32.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_32.AutoButtonColor = false
G.TextButton_32.Text = ""
G.TextButton_32.Parent = G.SHOW_ALLOWRow

-- UICorner_168 (UICorner)
G.UICorner_168 = Instance.new("UICorner")
G.UICorner_168.CornerRadius = UDim.new(0, 12)
G.UICorner_168.Parent = G.TextButton_32

-- UIGradient_107 (UIGradient)
G.UIGradient_107 = Instance.new("UIGradient")
G.UIGradient_107.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_107.Parent = G.TextButton_32

-- Frame_40 (Frame)
G.Frame_40 = Instance.new("Frame")
G.Frame_40.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_40.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_40.BorderSizePixel = 0
G.Frame_40.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_40.Size = UDim2.new(0, 12, 0, 12)
G.Frame_40.Parent = G.TextButton_32

-- UICorner_169 (UICorner)
G.UICorner_169 = Instance.new("UICorner")
G.UICorner_169.CornerRadius = UDim.new(0, 12)
G.UICorner_169.Parent = G.Frame_40

-- HubHoverBar_32 (Frame)
G.HubHoverBar_32 = Instance.new("Frame")
G.HubHoverBar_32.Name = "HubHoverBar"
G.HubHoverBar_32.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_32.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_32.BorderSizePixel = 0
G.HubHoverBar_32.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_32.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_32.ZIndex = 4
G.HubHoverBar_32:SetAttribute("OrvynSolid", true)
G.HubHoverBar_32.Parent = G.SHOW_ALLOWRow

-- UICorner_170 (UICorner)
G.UICorner_170 = Instance.new("UICorner")
G.UICorner_170.CornerRadius = UDim.new(0, 2)
G.UICorner_170.Parent = G.HubHoverBar_32

-- KeyLabel_32 (TextLabel)
G.KeyLabel_32 = Instance.new("TextLabel")
G.KeyLabel_32.Name = "KeyLabel"
G.KeyLabel_32.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_32.BackgroundTransparency = 1
G.KeyLabel_32.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_32.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_32.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_32.Text = ""
G.KeyLabel_32.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_32.TextSize = 10
G.KeyLabel_32.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_32.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_32.Parent = G.SHOW_ALLOWRow

-- SHOW_DROPRow (Frame)
G.SHOW_DROPRow = Instance.new("Frame")
G.SHOW_DROPRow.Name = "SHOW_DROPRow"
G.SHOW_DROPRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.SHOW_DROPRow.BackgroundTransparency = 0.68500000238418579
G.SHOW_DROPRow.BorderSizePixel = 0
G.SHOW_DROPRow.LayoutOrder = 182
G.SHOW_DROPRow.Size = UDim2.new(1, 0, 0, 36)
G.SHOW_DROPRow.Parent = G.SettingsFrame

-- UICorner_171 (UICorner)
G.UICorner_171 = Instance.new("UICorner")
G.UICorner_171.CornerRadius = UDim.new(0, 9)
G.UICorner_171.Parent = G.SHOW_DROPRow

-- UIGradient_108 (UIGradient)
G.UIGradient_108 = Instance.new("UIGradient")
G.UIGradient_108.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_108.Rotation = 90
G.UIGradient_108.Parent = G.SHOW_DROPRow

-- UIStroke_46 (UIStroke)
G.UIStroke_46 = Instance.new("UIStroke")
G.UIStroke_46.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_46.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_46.Thickness = 0.80000001192092896
G.UIStroke_46.Transparency = 1
G.UIStroke_46.Parent = G.SHOW_DROPRow

-- TextLabel_42 (TextLabel)
G.TextLabel_42 = Instance.new("TextLabel")
G.TextLabel_42.BackgroundTransparency = 1
G.TextLabel_42.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_42.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_42.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_42.Text = "Show Drop"
G.TextLabel_42.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_42.TextSize = 13
G.TextLabel_42.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_42.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_42.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_42.Parent = G.SHOW_DROPRow

-- TextButton_33 (TextButton)
G.TextButton_33 = Instance.new("TextButton")
G.TextButton_33.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_33.BackgroundColor3 = Color3.fromRGB(50, 66, 76)
G.TextButton_33.BorderSizePixel = 0
G.TextButton_33.ClipsDescendants = true
G.TextButton_33.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_33.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_33.AutoButtonColor = false
G.TextButton_33.Text = ""
G.TextButton_33.Parent = G.SHOW_DROPRow

-- UICorner_172 (UICorner)
G.UICorner_172 = Instance.new("UICorner")
G.UICorner_172.CornerRadius = UDim.new(0, 12)
G.UICorner_172.Parent = G.TextButton_33

-- UIGradient_109 (UIGradient)
G.UIGradient_109 = Instance.new("UIGradient")
G.UIGradient_109.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_109.Enabled = false
G.UIGradient_109.Parent = G.TextButton_33

-- Frame_41 (Frame)
G.Frame_41 = Instance.new("Frame")
G.Frame_41.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_41.BackgroundColor3 = Color3.fromRGB(205, 228, 232)
G.Frame_41.BorderSizePixel = 0
G.Frame_41.Position = UDim2.new(0, 3, 0.5, 0)
G.Frame_41.Size = UDim2.new(0, 12, 0, 12)
G.Frame_41.Parent = G.TextButton_33

-- UICorner_173 (UICorner)
G.UICorner_173 = Instance.new("UICorner")
G.UICorner_173.CornerRadius = UDim.new(0, 12)
G.UICorner_173.Parent = G.Frame_41

-- HubHoverBar_33 (Frame)
G.HubHoverBar_33 = Instance.new("Frame")
G.HubHoverBar_33.Name = "HubHoverBar"
G.HubHoverBar_33.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_33.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_33.BorderSizePixel = 0
G.HubHoverBar_33.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_33.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_33.ZIndex = 4
G.HubHoverBar_33:SetAttribute("OrvynSolid", true)
G.HubHoverBar_33.Parent = G.SHOW_DROPRow

-- UICorner_174 (UICorner)
G.UICorner_174 = Instance.new("UICorner")
G.UICorner_174.CornerRadius = UDim.new(0, 2)
G.UICorner_174.Parent = G.HubHoverBar_33

-- KeyLabel_33 (TextLabel)
G.KeyLabel_33 = Instance.new("TextLabel")
G.KeyLabel_33.Name = "KeyLabel"
G.KeyLabel_33.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_33.BackgroundTransparency = 1
G.KeyLabel_33.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_33.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_33.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_33.Text = ""
G.KeyLabel_33.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_33.TextSize = 10
G.KeyLabel_33.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_33.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_33.Parent = G.SHOW_DROPRow

-- SHOW_SWAPRow (Frame)
G.SHOW_SWAPRow = Instance.new("Frame")
G.SHOW_SWAPRow.Name = "SHOW_SWAPRow"
G.SHOW_SWAPRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.SHOW_SWAPRow.BackgroundTransparency = 0.68500000238418579
G.SHOW_SWAPRow.BorderSizePixel = 0
G.SHOW_SWAPRow.LayoutOrder = 184
G.SHOW_SWAPRow.Size = UDim2.new(1, 0, 0, 36)
G.SHOW_SWAPRow.Parent = G.SettingsFrame

-- UICorner_175 (UICorner)
G.UICorner_175 = Instance.new("UICorner")
G.UICorner_175.CornerRadius = UDim.new(0, 9)
G.UICorner_175.Parent = G.SHOW_SWAPRow

-- UIGradient_110 (UIGradient)
G.UIGradient_110 = Instance.new("UIGradient")
G.UIGradient_110.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_110.Rotation = 90
G.UIGradient_110.Parent = G.SHOW_SWAPRow

-- UIStroke_47 (UIStroke)
G.UIStroke_47 = Instance.new("UIStroke")
G.UIStroke_47.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_47.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_47.Thickness = 0.80000001192092896
G.UIStroke_47.Transparency = 0.34999999403953552
G.UIStroke_47.Parent = G.SHOW_SWAPRow

-- TextLabel_43 (TextLabel)
G.TextLabel_43 = Instance.new("TextLabel")
G.TextLabel_43.BackgroundTransparency = 1
G.TextLabel_43.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_43.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_43.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_43.Text = "Show Swap Clone"
G.TextLabel_43.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_43.TextSize = 13
G.TextLabel_43.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_43.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_43.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_43.Parent = G.SHOW_SWAPRow

-- TextButton_34 (TextButton)
G.TextButton_34 = Instance.new("TextButton")
G.TextButton_34.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_34.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_34.BorderSizePixel = 0
G.TextButton_34.ClipsDescendants = true
G.TextButton_34.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_34.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_34.AutoButtonColor = false
G.TextButton_34.Text = ""
G.TextButton_34.Parent = G.SHOW_SWAPRow

-- UICorner_176 (UICorner)
G.UICorner_176 = Instance.new("UICorner")
G.UICorner_176.CornerRadius = UDim.new(0, 12)
G.UICorner_176.Parent = G.TextButton_34

-- UIGradient_111 (UIGradient)
G.UIGradient_111 = Instance.new("UIGradient")
G.UIGradient_111.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_111.Parent = G.TextButton_34

-- Frame_42 (Frame)
G.Frame_42 = Instance.new("Frame")
G.Frame_42.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_42.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_42.BorderSizePixel = 0
G.Frame_42.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_42.Size = UDim2.new(0, 12, 0, 12)
G.Frame_42.Parent = G.TextButton_34

-- UICorner_177 (UICorner)
G.UICorner_177 = Instance.new("UICorner")
G.UICorner_177.CornerRadius = UDim.new(0, 12)
G.UICorner_177.Parent = G.Frame_42

-- HubHoverBar_34 (Frame)
G.HubHoverBar_34 = Instance.new("Frame")
G.HubHoverBar_34.Name = "HubHoverBar"
G.HubHoverBar_34.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_34.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_34.BorderSizePixel = 0
G.HubHoverBar_34.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_34.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_34.ZIndex = 4
G.HubHoverBar_34:SetAttribute("OrvynSolid", true)
G.HubHoverBar_34.Parent = G.SHOW_SWAPRow

-- UICorner_178 (UICorner)
G.UICorner_178 = Instance.new("UICorner")
G.UICorner_178.CornerRadius = UDim.new(0, 2)
G.UICorner_178.Parent = G.HubHoverBar_34

-- KeyLabel_34 (TextLabel)
G.KeyLabel_34 = Instance.new("TextLabel")
G.KeyLabel_34.Name = "KeyLabel"
G.KeyLabel_34.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_34.BackgroundTransparency = 1
G.KeyLabel_34.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_34.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_34.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_34.Text = ""
G.KeyLabel_34.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_34.TextSize = 10
G.KeyLabel_34.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_34.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_34.Parent = G.SHOW_SWAPRow

-- SHOW_INF_JUMPRow (Frame)
G.SHOW_INF_JUMPRow = Instance.new("Frame")
G.SHOW_INF_JUMPRow.Name = "SHOW_INF_JUMPRow"
G.SHOW_INF_JUMPRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.SHOW_INF_JUMPRow.BackgroundTransparency = 0.68500000238418579
G.SHOW_INF_JUMPRow.BorderSizePixel = 0
G.SHOW_INF_JUMPRow.LayoutOrder = 185
G.SHOW_INF_JUMPRow.Size = UDim2.new(1, 0, 0, 36)
G.SHOW_INF_JUMPRow.Parent = G.SettingsFrame

-- UICorner_179 (UICorner)
G.UICorner_179 = Instance.new("UICorner")
G.UICorner_179.CornerRadius = UDim.new(0, 9)
G.UICorner_179.Parent = G.SHOW_INF_JUMPRow

-- UIGradient_112 (UIGradient)
G.UIGradient_112 = Instance.new("UIGradient")
G.UIGradient_112.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_112.Rotation = 90
G.UIGradient_112.Parent = G.SHOW_INF_JUMPRow

-- UIStroke_48 (UIStroke)
G.UIStroke_48 = Instance.new("UIStroke")
G.UIStroke_48.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_48.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_48.Thickness = 0.80000001192092896
G.UIStroke_48.Transparency = 0.34999999403953552
G.UIStroke_48.Parent = G.SHOW_INF_JUMPRow

-- TextLabel_44 (TextLabel)
G.TextLabel_44 = Instance.new("TextLabel")
G.TextLabel_44.BackgroundTransparency = 1
G.TextLabel_44.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_44.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_44.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_44.Text = "Show Infinity Jump"
G.TextLabel_44.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_44.TextSize = 13
G.TextLabel_44.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_44.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_44.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_44.Parent = G.SHOW_INF_JUMPRow

-- TextButton_35 (TextButton)
G.TextButton_35 = Instance.new("TextButton")
G.TextButton_35.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_35.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_35.BorderSizePixel = 0
G.TextButton_35.ClipsDescendants = true
G.TextButton_35.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_35.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_35.AutoButtonColor = false
G.TextButton_35.Text = ""
G.TextButton_35.Parent = G.SHOW_INF_JUMPRow

-- UICorner_180 (UICorner)
G.UICorner_180 = Instance.new("UICorner")
G.UICorner_180.CornerRadius = UDim.new(0, 12)
G.UICorner_180.Parent = G.TextButton_35

-- UIGradient_113 (UIGradient)
G.UIGradient_113 = Instance.new("UIGradient")
G.UIGradient_113.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_113.Parent = G.TextButton_35

-- Frame_43 (Frame)
G.Frame_43 = Instance.new("Frame")
G.Frame_43.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_43.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_43.BorderSizePixel = 0
G.Frame_43.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_43.Size = UDim2.new(0, 12, 0, 12)
G.Frame_43.Parent = G.TextButton_35

-- UICorner_181 (UICorner)
G.UICorner_181 = Instance.new("UICorner")
G.UICorner_181.CornerRadius = UDim.new(0, 12)
G.UICorner_181.Parent = G.Frame_43

-- HubHoverBar_35 (Frame)
G.HubHoverBar_35 = Instance.new("Frame")
G.HubHoverBar_35.Name = "HubHoverBar"
G.HubHoverBar_35.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_35.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_35.BorderSizePixel = 0
G.HubHoverBar_35.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_35.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_35.ZIndex = 4
G.HubHoverBar_35:SetAttribute("OrvynSolid", true)
G.HubHoverBar_35.Parent = G.SHOW_INF_JUMPRow

-- UICorner_182 (UICorner)
G.UICorner_182 = Instance.new("UICorner")
G.UICorner_182.CornerRadius = UDim.new(0, 2)
G.UICorner_182.Parent = G.HubHoverBar_35

-- KeyLabel_35 (TextLabel)
G.KeyLabel_35 = Instance.new("TextLabel")
G.KeyLabel_35.Name = "KeyLabel"
G.KeyLabel_35.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_35.BackgroundTransparency = 1
G.KeyLabel_35.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_35.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_35.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_35.Text = ""
G.KeyLabel_35.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_35.TextSize = 10
G.KeyLabel_35.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_35.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_35.Parent = G.SHOW_INF_JUMPRow

-- SHOW_CARPET_BTNRow (Frame)
G.SHOW_CARPET_BTNRow = Instance.new("Frame")
G.SHOW_CARPET_BTNRow.Name = "SHOW_CARPET_BTNRow"
G.SHOW_CARPET_BTNRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.SHOW_CARPET_BTNRow.BackgroundTransparency = 0.68500000238418579
G.SHOW_CARPET_BTNRow.BorderSizePixel = 0
G.SHOW_CARPET_BTNRow.LayoutOrder = 186
G.SHOW_CARPET_BTNRow.Size = UDim2.new(1, 0, 0, 36)
G.SHOW_CARPET_BTNRow.Parent = G.SettingsFrame

-- UICorner_183 (UICorner)
G.UICorner_183 = Instance.new("UICorner")
G.UICorner_183.CornerRadius = UDim.new(0, 9)
G.UICorner_183.Parent = G.SHOW_CARPET_BTNRow

-- UIGradient_114 (UIGradient)
G.UIGradient_114 = Instance.new("UIGradient")
G.UIGradient_114.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_114.Rotation = 90
G.UIGradient_114.Parent = G.SHOW_CARPET_BTNRow

-- UIStroke_49 (UIStroke)
G.UIStroke_49 = Instance.new("UIStroke")
G.UIStroke_49.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_49.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_49.Thickness = 0.80000001192092896
G.UIStroke_49.Transparency = 0.34999999403953552
G.UIStroke_49.Parent = G.SHOW_CARPET_BTNRow

-- TextLabel_45 (TextLabel)
G.TextLabel_45 = Instance.new("TextLabel")
G.TextLabel_45.BackgroundTransparency = 1
G.TextLabel_45.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_45.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_45.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_45.Text = "Show Carpet Speed"
G.TextLabel_45.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_45.TextSize = 13
G.TextLabel_45.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_45.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_45.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_45.Parent = G.SHOW_CARPET_BTNRow

-- TextButton_36 (TextButton)
G.TextButton_36 = Instance.new("TextButton")
G.TextButton_36.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_36.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_36.BorderSizePixel = 0
G.TextButton_36.ClipsDescendants = true
G.TextButton_36.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_36.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_36.AutoButtonColor = false
G.TextButton_36.Text = ""
G.TextButton_36.Parent = G.SHOW_CARPET_BTNRow

-- UICorner_184 (UICorner)
G.UICorner_184 = Instance.new("UICorner")
G.UICorner_184.CornerRadius = UDim.new(0, 12)
G.UICorner_184.Parent = G.TextButton_36

-- UIGradient_115 (UIGradient)
G.UIGradient_115 = Instance.new("UIGradient")
G.UIGradient_115.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_115.Parent = G.TextButton_36

-- Frame_44 (Frame)
G.Frame_44 = Instance.new("Frame")
G.Frame_44.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_44.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_44.BorderSizePixel = 0
G.Frame_44.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_44.Size = UDim2.new(0, 12, 0, 12)
G.Frame_44.Parent = G.TextButton_36

-- UICorner_185 (UICorner)
G.UICorner_185 = Instance.new("UICorner")
G.UICorner_185.CornerRadius = UDim.new(0, 12)
G.UICorner_185.Parent = G.Frame_44

-- HubHoverBar_36 (Frame)
G.HubHoverBar_36 = Instance.new("Frame")
G.HubHoverBar_36.Name = "HubHoverBar"
G.HubHoverBar_36.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_36.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_36.BorderSizePixel = 0
G.HubHoverBar_36.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_36.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_36.ZIndex = 4
G.HubHoverBar_36:SetAttribute("OrvynSolid", true)
G.HubHoverBar_36.Parent = G.SHOW_CARPET_BTNRow

-- UICorner_186 (UICorner)
G.UICorner_186 = Instance.new("UICorner")
G.UICorner_186.CornerRadius = UDim.new(0, 2)
G.UICorner_186.Parent = G.HubHoverBar_36

-- KeyLabel_36 (TextLabel)
G.KeyLabel_36 = Instance.new("TextLabel")
G.KeyLabel_36.Name = "KeyLabel"
G.KeyLabel_36.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_36.BackgroundTransparency = 1
G.KeyLabel_36.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_36.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_36.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_36.Text = ""
G.KeyLabel_36.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_36.TextSize = 10
G.KeyLabel_36.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_36.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_36.Parent = G.SHOW_CARPET_BTNRow

-- SHOW_RAGDOLL_TECHRow (Frame)
G.SHOW_RAGDOLL_TECHRow = Instance.new("Frame")
G.SHOW_RAGDOLL_TECHRow.Name = "SHOW_RAGDOLL_TECHRow"
G.SHOW_RAGDOLL_TECHRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.SHOW_RAGDOLL_TECHRow.BackgroundTransparency = 0.68500000238418579
G.SHOW_RAGDOLL_TECHRow.BorderSizePixel = 0
G.SHOW_RAGDOLL_TECHRow.LayoutOrder = 187
G.SHOW_RAGDOLL_TECHRow.Size = UDim2.new(1, 0, 0, 36)
G.SHOW_RAGDOLL_TECHRow.Parent = G.SettingsFrame

-- UICorner_187 (UICorner)
G.UICorner_187 = Instance.new("UICorner")
G.UICorner_187.CornerRadius = UDim.new(0, 9)
G.UICorner_187.Parent = G.SHOW_RAGDOLL_TECHRow

-- UIGradient_116 (UIGradient)
G.UIGradient_116 = Instance.new("UIGradient")
G.UIGradient_116.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_116.Rotation = 90
G.UIGradient_116.Parent = G.SHOW_RAGDOLL_TECHRow

-- UIStroke_50 (UIStroke)
G.UIStroke_50 = Instance.new("UIStroke")
G.UIStroke_50.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_50.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_50.Thickness = 0.80000001192092896
G.UIStroke_50.Transparency = 1
G.UIStroke_50.Parent = G.SHOW_RAGDOLL_TECHRow

-- TextLabel_46 (TextLabel)
G.TextLabel_46 = Instance.new("TextLabel")
G.TextLabel_46.BackgroundTransparency = 1
G.TextLabel_46.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_46.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_46.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_46.Text = "Show Ragdoll Tech"
G.TextLabel_46.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_46.TextSize = 13
G.TextLabel_46.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_46.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_46.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_46.Parent = G.SHOW_RAGDOLL_TECHRow

-- TextButton_37 (TextButton)
G.TextButton_37 = Instance.new("TextButton")
G.TextButton_37.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_37.BackgroundColor3 = Color3.fromRGB(50, 66, 76)
G.TextButton_37.BorderSizePixel = 0
G.TextButton_37.ClipsDescendants = true
G.TextButton_37.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_37.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_37.AutoButtonColor = false
G.TextButton_37.Text = ""
G.TextButton_37.Parent = G.SHOW_RAGDOLL_TECHRow

-- UICorner_188 (UICorner)
G.UICorner_188 = Instance.new("UICorner")
G.UICorner_188.CornerRadius = UDim.new(0, 12)
G.UICorner_188.Parent = G.TextButton_37

-- UIGradient_117 (UIGradient)
G.UIGradient_117 = Instance.new("UIGradient")
G.UIGradient_117.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_117.Enabled = false
G.UIGradient_117.Parent = G.TextButton_37

-- Frame_45 (Frame)
G.Frame_45 = Instance.new("Frame")
G.Frame_45.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_45.BackgroundColor3 = Color3.fromRGB(205, 228, 232)
G.Frame_45.BorderSizePixel = 0
G.Frame_45.Position = UDim2.new(0, 3, 0.5, 0)
G.Frame_45.Size = UDim2.new(0, 12, 0, 12)
G.Frame_45.Parent = G.TextButton_37

-- UICorner_189 (UICorner)
G.UICorner_189 = Instance.new("UICorner")
G.UICorner_189.CornerRadius = UDim.new(0, 12)
G.UICorner_189.Parent = G.Frame_45

-- HubHoverBar_37 (Frame)
G.HubHoverBar_37 = Instance.new("Frame")
G.HubHoverBar_37.Name = "HubHoverBar"
G.HubHoverBar_37.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_37.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_37.BorderSizePixel = 0
G.HubHoverBar_37.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_37.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_37.ZIndex = 4
G.HubHoverBar_37:SetAttribute("OrvynSolid", true)
G.HubHoverBar_37.Parent = G.SHOW_RAGDOLL_TECHRow

-- UICorner_190 (UICorner)
G.UICorner_190 = Instance.new("UICorner")
G.UICorner_190.CornerRadius = UDim.new(0, 2)
G.UICorner_190.Parent = G.HubHoverBar_37

-- KeyLabel_37 (TextLabel)
G.KeyLabel_37 = Instance.new("TextLabel")
G.KeyLabel_37.Name = "KeyLabel"
G.KeyLabel_37.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_37.BackgroundTransparency = 1
G.KeyLabel_37.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_37.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_37.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_37.Text = ""
G.KeyLabel_37.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_37.TextSize = 10
G.KeyLabel_37.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_37.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_37.Parent = G.SHOW_RAGDOLL_TECHRow

-- SHOW_LEAVE_KICKRow (Frame)
G.SHOW_LEAVE_KICKRow = Instance.new("Frame")
G.SHOW_LEAVE_KICKRow.Name = "SHOW_LEAVE_KICKRow"
G.SHOW_LEAVE_KICKRow.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.SHOW_LEAVE_KICKRow.BackgroundTransparency = 0.68500000238418579
G.SHOW_LEAVE_KICKRow.BorderSizePixel = 0
G.SHOW_LEAVE_KICKRow.LayoutOrder = 183
G.SHOW_LEAVE_KICKRow.Size = UDim2.new(1, 0, 0, 36)
G.SHOW_LEAVE_KICKRow.Parent = G.SettingsFrame

-- UICorner_191 (UICorner)
G.UICorner_191 = Instance.new("UICorner")
G.UICorner_191.CornerRadius = UDim.new(0, 9)
G.UICorner_191.Parent = G.SHOW_LEAVE_KICKRow

-- UIGradient_118 (UIGradient)
G.UIGradient_118 = Instance.new("UIGradient")
G.UIGradient_118.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 217, 226))})
G.UIGradient_118.Rotation = 90
G.UIGradient_118.Parent = G.SHOW_LEAVE_KICKRow

-- UIStroke_51 (UIStroke)
G.UIStroke_51 = Instance.new("UIStroke")
G.UIStroke_51.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_51.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_51.Thickness = 0.80000001192092896
G.UIStroke_51.Transparency = 0.34999999403953552
G.UIStroke_51.Parent = G.SHOW_LEAVE_KICKRow

-- TextLabel_47 (TextLabel)
G.TextLabel_47 = Instance.new("TextLabel")
G.TextLabel_47.BackgroundTransparency = 1
G.TextLabel_47.Position = UDim2.new(0, 7, 0, 0)
G.TextLabel_47.Size = UDim2.new(1, -58, 1, 0)
G.TextLabel_47.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_47.Text = "Show Leave/Kick"
G.TextLabel_47.TextColor3 = Color3.fromRGB(235, 235, 238)
G.TextLabel_47.TextSize = 13
G.TextLabel_47.TextStrokeTransparency = 0.74000000953674316
G.TextLabel_47.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_47.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_47.Parent = G.SHOW_LEAVE_KICKRow

-- TextButton_38 (TextButton)
G.TextButton_38 = Instance.new("TextButton")
G.TextButton_38.AnchorPoint = Vector2.new(1, 0.5)
G.TextButton_38.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_38.BorderSizePixel = 0
G.TextButton_38.ClipsDescendants = true
G.TextButton_38.Position = UDim2.new(1, -6, 0.5, 0)
G.TextButton_38.Size = UDim2.new(0, 34, 0, 18)
G.TextButton_38.AutoButtonColor = false
G.TextButton_38.Text = ""
G.TextButton_38.Parent = G.SHOW_LEAVE_KICKRow

-- UICorner_192 (UICorner)
G.UICorner_192 = Instance.new("UICorner")
G.UICorner_192.CornerRadius = UDim.new(0, 12)
G.UICorner_192.Parent = G.TextButton_38

-- UIGradient_119 (UIGradient)
G.UIGradient_119 = Instance.new("UIGradient")
G.UIGradient_119.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_119.Parent = G.TextButton_38

-- Frame_46 (Frame)
G.Frame_46 = Instance.new("Frame")
G.Frame_46.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_46.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.Frame_46.BorderSizePixel = 0
G.Frame_46.Position = UDim2.new(1, -15, 0.5, 0)
G.Frame_46.Size = UDim2.new(0, 12, 0, 12)
G.Frame_46.Parent = G.TextButton_38

-- UICorner_193 (UICorner)
G.UICorner_193 = Instance.new("UICorner")
G.UICorner_193.CornerRadius = UDim.new(0, 12)
G.UICorner_193.Parent = G.Frame_46

-- HubHoverBar_38 (Frame)
G.HubHoverBar_38 = Instance.new("Frame")
G.HubHoverBar_38.Name = "HubHoverBar"
G.HubHoverBar_38.AnchorPoint = Vector2.new(0, 0.5)
G.HubHoverBar_38.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.HubHoverBar_38.BorderSizePixel = 0
G.HubHoverBar_38.Position = UDim2.new(0, 2, 0.5, 0)
G.HubHoverBar_38.Size = UDim2.new(0, 2, 0, 0)
G.HubHoverBar_38.ZIndex = 4
G.HubHoverBar_38:SetAttribute("OrvynSolid", true)
G.HubHoverBar_38.Parent = G.SHOW_LEAVE_KICKRow

-- UICorner_194 (UICorner)
G.UICorner_194 = Instance.new("UICorner")
G.UICorner_194.CornerRadius = UDim.new(0, 2)
G.UICorner_194.Parent = G.HubHoverBar_38

-- KeyLabel_38 (TextLabel)
G.KeyLabel_38 = Instance.new("TextLabel")
G.KeyLabel_38.Name = "KeyLabel"
G.KeyLabel_38.AnchorPoint = Vector2.new(1, 0.5)
G.KeyLabel_38.BackgroundTransparency = 1
G.KeyLabel_38.Position = UDim2.new(1, -46, 0.5, 0)
G.KeyLabel_38.Size = UDim2.new(0, 48, 1, 0)
G.KeyLabel_38.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.KeyLabel_38.Text = ""
G.KeyLabel_38.TextColor3 = Color3.fromRGB(0, 0, 0)
G.KeyLabel_38.TextSize = 10
G.KeyLabel_38.TextTruncate = Enum.TextTruncate.AtEnd
G.KeyLabel_38.TextXAlignment = Enum.TextXAlignment.Right
G.KeyLabel_38.Parent = G.SHOW_LEAVE_KICKRow

-- ActionDock (Frame)
G.ActionDock = Instance.new("Frame")
G.ActionDock.Name = "ActionDock"
G.ActionDock.BackgroundColor3 = Color3.fromRGB(19, 29, 36)
G.ActionDock.BackgroundTransparency = 0.55000001192092896
G.ActionDock.BorderSizePixel = 0
G.ActionDock.ClipsDescendants = true
G.ActionDock.Position = UDim2.new(0, 8, 1, -112)
G.ActionDock.Size = UDim2.new(1, -16, 0, 96)
G.ActionDock.Parent = G.MainFrame

-- UICorner_195 (UICorner)
G.UICorner_195 = Instance.new("UICorner")
G.UICorner_195.CornerRadius = UDim.new(0, 10)
G.UICorner_195.Parent = G.ActionDock

-- UIGradient_120 (UIGradient)
G.UIGradient_120 = Instance.new("UIGradient")
G.UIGradient_120.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(184, 194, 200))})
G.UIGradient_120.Rotation = 90
G.UIGradient_120.Parent = G.ActionDock

-- Divider_8 (Frame)
G.Divider_8 = Instance.new("Frame")
G.Divider_8.Name = "Divider"
G.Divider_8.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.Divider_8.BackgroundTransparency = 0.44999998807907104
G.Divider_8.BorderSizePixel = 0
G.Divider_8.Position = UDim2.new(0, 8, 0, 0)
G.Divider_8.Size = UDim2.new(1, -16, 0, 1)
G.Divider_8.Parent = G.ActionDock

-- Actions (Frame)
G.Actions = Instance.new("Frame")
G.Actions.Name = "Actions"
G.Actions.BackgroundTransparency = 1
G.Actions.Position = UDim2.new(0, 6, 0, 8)
G.Actions.Size = UDim2.new(1, -12, 0, 38)
G.Actions.Parent = G.ActionDock

-- UIListLayout_7 (UIListLayout)
G.UIListLayout_7 = Instance.new("UIListLayout")
G.UIListLayout_7.FillDirection = Enum.FillDirection.Horizontal
G.UIListLayout_7.Padding = UDim.new(0, 6)
G.UIListLayout_7.SortOrder = Enum.SortOrder.LayoutOrder
G.UIListLayout_7.Parent = G.Actions

-- FlashBtn (TextButton)
G.FlashBtn = Instance.new("TextButton")
G.FlashBtn.Name = "FlashBtn"
G.FlashBtn.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.FlashBtn.BackgroundTransparency = 0.55000001192092896
G.FlashBtn.BorderSizePixel = 0
G.FlashBtn.LayoutOrder = 1
G.FlashBtn.Size = UDim2.new(0.3333333432674408, -4, 1, 0)
G.FlashBtn.AutoButtonColor = false
G.FlashBtn.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.FlashBtn.Text = "Clone"
G.FlashBtn.TextColor3 = Color3.fromRGB(245, 245, 245)
G.FlashBtn.TextSize = 11
G.FlashBtn.TextStrokeTransparency = 0.74000000953674316
G.FlashBtn.Parent = G.Actions

-- UICorner_196 (UICorner)
G.UICorner_196 = Instance.new("UICorner")
G.UICorner_196.Parent = G.FlashBtn

-- UIStroke_52 (UIStroke)
G.UIStroke_52 = Instance.new("UIStroke")
G.UIStroke_52.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_52.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_52.Thickness = 1.2000000476837158
G.UIStroke_52.Transparency = 0.40000000596046448
G.UIStroke_52.Parent = G.FlashBtn

-- AccentBar (Frame)
G.AccentBar = Instance.new("Frame")
G.AccentBar.Name = "AccentBar"
G.AccentBar.AnchorPoint = Vector2.new(0, 0.5)
G.AccentBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.AccentBar.BorderSizePixel = 0
G.AccentBar.Position = UDim2.new(0, 3, 0.5, 0)
G.AccentBar.Size = UDim2.new(0, 2, 0.5, 0)
G.AccentBar.Parent = G.FlashBtn

-- UIGradient_121 (UIGradient)
G.UIGradient_121 = Instance.new("UIGradient")
G.UIGradient_121.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_121.Rotation = 90
G.UIGradient_121.Parent = G.AccentBar

-- UICorner_197 (UICorner)
G.UICorner_197 = Instance.new("UICorner")
G.UICorner_197.CornerRadius = UDim.new(0, 12)
G.UICorner_197.Parent = G.AccentBar

-- BlockBtn (TextButton)
G.BlockBtn = Instance.new("TextButton")
G.BlockBtn.Name = "BlockBtn"
G.BlockBtn.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.BlockBtn.BackgroundTransparency = 0.55000001192092896
G.BlockBtn.BorderSizePixel = 0
G.BlockBtn.LayoutOrder = 2
G.BlockBtn.Size = UDim2.new(0.3333333432674408, -4, 1, 0)
G.BlockBtn.AutoButtonColor = false
G.BlockBtn.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.BlockBtn.Text = "Put Clone"
G.BlockBtn.TextColor3 = Color3.fromRGB(245, 245, 245)
G.BlockBtn.TextSize = 11
G.BlockBtn.TextStrokeTransparency = 0.74000000953674316
G.BlockBtn.Parent = G.Actions

-- UICorner_198 (UICorner)
G.UICorner_198 = Instance.new("UICorner")
G.UICorner_198.Parent = G.BlockBtn

-- UIStroke_53 (UIStroke)
G.UIStroke_53 = Instance.new("UIStroke")
G.UIStroke_53.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_53.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_53.Thickness = 1.2000000476837158
G.UIStroke_53.Transparency = 0.40000000596046448
G.UIStroke_53.Parent = G.BlockBtn

-- AccentBar_2 (Frame)
G.AccentBar_2 = Instance.new("Frame")
G.AccentBar_2.Name = "AccentBar"
G.AccentBar_2.AnchorPoint = Vector2.new(0, 0.5)
G.AccentBar_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.AccentBar_2.BorderSizePixel = 0
G.AccentBar_2.Position = UDim2.new(0, 3, 0.5, 0)
G.AccentBar_2.Size = UDim2.new(0, 2, 0.5, 0)
G.AccentBar_2.Parent = G.BlockBtn

-- UIGradient_122 (UIGradient)
G.UIGradient_122 = Instance.new("UIGradient")
G.UIGradient_122.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_122.Rotation = 90
G.UIGradient_122.Parent = G.AccentBar_2

-- UICorner_199 (UICorner)
G.UICorner_199 = Instance.new("UICorner")
G.UICorner_199.CornerRadius = UDim.new(0, 12)
G.UICorner_199.Parent = G.AccentBar_2

-- ResetBtn (TextButton)
G.ResetBtn = Instance.new("TextButton")
G.ResetBtn.Name = "ResetBtn"
G.ResetBtn.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.ResetBtn.BackgroundTransparency = 0.55000001192092896
G.ResetBtn.BorderSizePixel = 0
G.ResetBtn.LayoutOrder = 3
G.ResetBtn.Size = UDim2.new(0.3333333432674408, -4, 1, 0)
G.ResetBtn.AutoButtonColor = false
G.ResetBtn.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.ResetBtn.Text = "Reset"
G.ResetBtn.TextColor3 = Color3.fromRGB(245, 245, 245)
G.ResetBtn.TextSize = 11
G.ResetBtn.TextStrokeTransparency = 0.74000000953674316
G.ResetBtn.Parent = G.Actions

-- UICorner_200 (UICorner)
G.UICorner_200 = Instance.new("UICorner")
G.UICorner_200.Parent = G.ResetBtn

-- UIStroke_54 (UIStroke)
G.UIStroke_54 = Instance.new("UIStroke")
G.UIStroke_54.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_54.Color = Color3.fromRGB(0, 0, 0)
G.UIStroke_54.Thickness = 1.2000000476837158
G.UIStroke_54.Transparency = 0.40000000596046448
G.UIStroke_54.Parent = G.ResetBtn

-- AccentBar_3 (Frame)
G.AccentBar_3 = Instance.new("Frame")
G.AccentBar_3.Name = "AccentBar"
G.AccentBar_3.AnchorPoint = Vector2.new(0, 0.5)
G.AccentBar_3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.AccentBar_3.BorderSizePixel = 0
G.AccentBar_3.Position = UDim2.new(0, 3, 0.5, 0)
G.AccentBar_3.Size = UDim2.new(0, 2, 0.5, 0)
G.AccentBar_3.Parent = G.ResetBtn

-- UIGradient_123 (UIGradient)
G.UIGradient_123 = Instance.new("UIGradient")
G.UIGradient_123.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_123.Rotation = 90
G.UIGradient_123.Parent = G.AccentBar_3

-- UICorner_201 (UICorner)
G.UICorner_201 = Instance.new("UICorner")
G.UICorner_201.CornerRadius = UDim.new(0, 12)
G.UICorner_201.Parent = G.AccentBar_3

-- Metrics (Frame)
G.Metrics = Instance.new("Frame")
G.Metrics.Name = "Metrics"
G.Metrics.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.Metrics.BackgroundTransparency = 0.63099998235702515
G.Metrics.BorderSizePixel = 0
G.Metrics.Position = UDim2.new(0, 6, 0, 54)
G.Metrics.Size = UDim2.new(1, -12, 0, 34)
G.Metrics.Parent = G.ActionDock

-- UICorner_202 (UICorner)
G.UICorner_202 = Instance.new("UICorner")
G.UICorner_202.Parent = G.Metrics

-- Frame_47 (Frame)
G.Frame_47 = Instance.new("Frame")
G.Frame_47.BackgroundColor3 = Color3.fromRGB(38, 58, 68)
G.Frame_47.BackgroundTransparency = 0.55000001192092896
G.Frame_47.BorderSizePixel = 0
G.Frame_47.Position = UDim2.new(0.5, 0, 0, 6)
G.Frame_47.Size = UDim2.new(0, 1, 1, -12)
G.Frame_47.Parent = G.Metrics

-- FlashCoolLabel (TextLabel)
G.FlashCoolLabel = Instance.new("TextLabel")
G.FlashCoolLabel.Name = "FlashCoolLabel"
G.FlashCoolLabel.BackgroundTransparency = 1
G.FlashCoolLabel.Position = UDim2.new(0, 6, 0, 0)
G.FlashCoolLabel.Size = UDim2.new(0.5, -7, 1, 0)
G.FlashCoolLabel.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.FlashCoolLabel.Text = "FLASH READY"
G.FlashCoolLabel.TextColor3 = Color3.fromRGB(245, 245, 245)
G.FlashCoolLabel.TextSize = 10
G.FlashCoolLabel.TextStrokeTransparency = 0.74000000953674316
G.FlashCoolLabel.Parent = G.Metrics

-- PingLabel (TextLabel)
G.PingLabel = Instance.new("TextLabel")
G.PingLabel.Name = "PingLabel"
G.PingLabel.BackgroundTransparency = 1
G.PingLabel.Position = UDim2.new(0.5, 1, 0, 0)
G.PingLabel.Size = UDim2.new(0.5, -7, 1, 0)
G.PingLabel.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.PingLabel.Text = "PING • 46ms"
G.PingLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
G.PingLabel.TextSize = 10
G.PingLabel.TextStrokeTransparency = 0.74000000953674316
G.PingLabel.Parent = G.Metrics

-- SelectedAnimalLabel (TextLabel)
G.SelectedAnimalLabel = Instance.new("TextLabel")
G.SelectedAnimalLabel.Name = "SelectedAnimalLabel"
G.SelectedAnimalLabel.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.SelectedAnimalLabel.BackgroundTransparency = 0.18000000715255737
G.SelectedAnimalLabel.BorderSizePixel = 0
G.SelectedAnimalLabel.Position = UDim2.new(0, 6, 0, 94)
G.SelectedAnimalLabel.Size = UDim2.new(1, -12, 0, 22)
G.SelectedAnimalLabel.Visible = false
G.SelectedAnimalLabel.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.SelectedAnimalLabel.Text = "ANIMAL • NONE"
G.SelectedAnimalLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
G.SelectedAnimalLabel.TextSize = 10
G.SelectedAnimalLabel.TextStrokeTransparency = 0.74000000953674316
G.SelectedAnimalLabel.TextTruncate = Enum.TextTruncate.AtEnd
G.SelectedAnimalLabel.Parent = G.ActionDock

-- UICorner_203 (UICorner)
G.UICorner_203 = Instance.new("UICorner")
G.UICorner_203.Parent = G.SelectedAnimalLabel

-- UIScale (UIScale)
G.UIScale = Instance.new("UIScale")
G.UIScale.Scale = 0.93351227045059204
G.UIScale.Parent = G.MainFrame

-- ResizeGrip (TextButton)
G.ResizeGrip = Instance.new("TextButton")
G.ResizeGrip.Name = "ResizeGrip"
G.ResizeGrip.AnchorPoint = Vector2.new(0, 1)
G.ResizeGrip.BackgroundColor3 = Color3.fromRGB(28, 42, 52)
G.ResizeGrip.BackgroundTransparency = 0.25
G.ResizeGrip.BorderSizePixel = 0
G.ResizeGrip.Position = UDim2.new(0, 3, 1, -3)
G.ResizeGrip.Size = UDim2.new(0, 20, 0, 20)
G.ResizeGrip.ZIndex = 50
G.ResizeGrip.AutoButtonColor = false
G.ResizeGrip.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.ResizeGrip.Text = "↙"
G.ResizeGrip.TextColor3 = Color3.fromRGB(0, 0, 0)
G.ResizeGrip.TextSize = 13
G.ResizeGrip.TextStrokeTransparency = 0.74000000953674316
G.ResizeGrip.Parent = G.MainFrame

-- UICorner_204 (UICorner)
G.UICorner_204 = Instance.new("UICorner")
G.UICorner_204.CornerRadius = UDim.new(0, 12)
G.UICorner_204.Parent = G.ResizeGrip

-- UIStroke_55 (UIStroke)
G.UIStroke_55 = Instance.new("UIStroke")
G.UIStroke_55.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_55.Color = Color3.fromRGB(255, 255, 255)
G.UIStroke_55.Transparency = 0.34999999403953552
G.UIStroke_55.Parent = G.ResizeGrip

-- UIGradient_124 (UIGradient)
G.UIGradient_124 = Instance.new("UIGradient")
G.UIGradient_124.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 42))})
G.UIGradient_124.Rotation = 35
G.UIGradient_124.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.55000001192092896, 0), NumberSequenceKeypoint.new(1, 0, 0)})
G.UIGradient_124.Parent = G.UIStroke_55

-- mount
parentIntentGui(G.ClosestPlotAnimals_GUI)

--==============================================================
-- ORVYN AUTO GRAB UI PATCH
-- Automatically runs for the manually selected brainrot; no Start/Stop.
--==============================================================
do
    local Players = game:GetService("Players")
    local UserInputService = game:GetService("UserInputService")
    local RunService = game:GetService("RunService")
    local player = Players.LocalPlayer
    local playerGui = player:WaitForChild("PlayerGui")

    if G.AUTO_GRABRow then
        G.AUTO_GRABRow.Visible = false
        G.AUTO_GRABRow.Size = UDim2.fromOffset(0, 0)
    end
    if G.TextButton_28 then
        G.TextButton_28.Visible = false
        G.TextButton_28:SetAttribute("Enabled", false)
    end

    local old = playerGui:FindFirstChild("OrvynAutoGrabPanel")
    if old then old:Destroy() end

    local screen = Instance.new("ScreenGui")
    screen.Name = "OrvynAutoGrabPanel"
    screen.ResetOnSpawn = false
    screen.IgnoreGuiInset = true
    screen.DisplayOrder = 1000010
    screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    screen.Parent = playerGui

    -- Pill-style bar: status dot, label, mono percentage, progress sweeps across the whole pill.
    local panel = Instance.new("Frame")
    panel.Name = "AutoGrabWindow"
    panel.AnchorPoint = Vector2.new(0.5, 1)
    panel.Position = UDim2.new(0.5, 0, 1, -92)
    panel.Size = UDim2.fromOffset(244, 32)
    panel.BackgroundColor3 = Color3.fromRGB(8, 8, 10)
    panel.BackgroundTransparency = 0.06
    panel.BorderSizePixel = 0
    panel.Active = true
    panel.ClipsDescendants = true
    panel.Visible = false
    panel.ZIndex = 180
    panel.Parent = screen
    Instance.new("UICorner", panel).CornerRadius = UDim.new(1, 0)
    local outline = Instance.new("UIStroke")
    outline.Color = Color3.fromRGB(235, 235, 240)
    outline.Transparency = 0.7
    outline.Thickness = 1
    outline.Parent = panel

    local track = Instance.new("Frame")
    track.Name = "HoldTrack"
    track.Size = UDim2.fromScale(1, 1)
    track.BackgroundTransparency = 1
    track.BorderSizePixel = 0
    track.ClipsDescendants = true
    track.ZIndex = 181
    track.Parent = panel

    local fill = Instance.new("Frame")
    fill.Name = "HoldProgress"
    fill.Size = UDim2.fromScale(0, 1)
    fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    fill.BackgroundTransparency = 0.84
    fill.BorderSizePixel = 0
    fill.ZIndex = 182
    fill.Parent = track
    local fillGrad = Instance.new("UIGradient")
    fillGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.55),
        NumberSequenceKeypoint.new(1, 0),
    })
    fillGrad.Parent = fill
    local edge = Instance.new("Frame")
    edge.AnchorPoint = Vector2.new(1, 0)
    edge.Position = UDim2.fromScale(1, 0)
    edge.Size = UDim2.new(0, 2, 1, 0)
    edge.BackgroundColor3 = Color3.new(1, 1, 1)
    edge.BackgroundTransparency = 0.35
    edge.BorderSizePixel = 0
    edge.ZIndex = 183
    edge.Parent = fill

    local dot = Instance.new("Frame")
    dot.Name = "StatusDot"
    dot.AnchorPoint = Vector2.new(0, 0.5)
    dot.Position = UDim2.new(0, 14, 0.5, 0)
    dot.Size = UDim2.fromOffset(6, 6)
    dot.BackgroundColor3 = _G.OrvynTheme.accent
    dot.BorderSizePixel = 0
    dot.ZIndex = 184
    dot.Parent = panel
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

    local selectedLabel = Instance.new("TextLabel")
    selectedLabel.Name = "SelectedBrainrot"
    selectedLabel.AnchorPoint = Vector2.new(0, 0.5)
    selectedLabel.BackgroundTransparency = 1
    selectedLabel.Position = UDim2.new(0, 28, 0.5, 0)
    selectedLabel.Size = UDim2.new(1, -86, 0, 14)
    selectedLabel.Font = Enum.Font.GothamMedium
    selectedLabel.Text = "Auto grab"
    selectedLabel.TextColor3 = _G.OrvynTheme.text
    selectedLabel.TextSize = 11
    selectedLabel.TextXAlignment = Enum.TextXAlignment.Left
    selectedLabel.TextTruncate = Enum.TextTruncate.AtEnd
    selectedLabel.ZIndex = 184
    selectedLabel.Parent = panel

    local pctLabel = Instance.new("TextLabel")
    pctLabel.Name = "Percent"
    pctLabel.AnchorPoint = Vector2.new(1, 0.5)
    pctLabel.BackgroundTransparency = 1
    pctLabel.Position = UDim2.new(1, -14, 0.5, 0)
    pctLabel.Size = UDim2.fromOffset(40, 14)
    pctLabel.Font = Enum.Font.Code
    pctLabel.Text = "0%"
    pctLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    pctLabel.TextSize = 11
    pctLabel.TextXAlignment = Enum.TextXAlignment.Right
    pctLabel.ZIndex = 184
    pctLabel.Parent = panel


    local function selectedName()
        if prompt and prompt.Parent then
            local name = tostring(prompt.ObjectText or "Brainrot")
            name = name:gsub("%s*%[.-%]%s*", ""):gsub("^%s+", ""):gsub("%s+$", "")
            return name
        end
        return nil
    end

    screen:SetAttribute("AutoGrabArmed", false)

    -- Settings toggle ("Auto Grab"): arms/disarms the bar and the grab loop.
    do
        local ctl = _G.OrvynOrbitControls or {}
        _G.OrvynOrbitControls = ctl
        ctl["Auto Grab"] = {
            Get = function() return screen:GetAttribute("AutoGrabArmed") == true end,
            Set = function(on)
                screen:SetAttribute("AutoGrabArmed", on == true)
                return true
            end,
        }
    end
    local busy = false
    local runningPrompt = nil
    local function updateSelected()
        local name = selectedName()
        local armed = screen:GetAttribute("AutoGrabArmed") == true
        if busy then
            selectedLabel.Text = name and ("Stealing  " .. name) or "Stealing"
        elseif armed then
            selectedLabel.Text = name and ("Auto grab  ·  " .. name) or "Auto grab"
        else
            selectedLabel.Text = name or "Auto grab"
        end
        panel.Visible = armed or busy
        if not armed and not busy then
            fill.Size = UDim2.fromScale(0, 1)
        end
        pctLabel.Text = string.format("%d%%", math.floor(fill.Size.X.Scale * 100 + 0.5))
    end

    -- Keep text / percentage live while a hold is in progress.
    do
        local acc = 0
        RunService.RenderStepped:Connect(function(dt)
            if not screen.Parent then return end
            acc += dt
            if acc < 0.033 then return end
            acc = 0
            updateSelected()
        end)
    end

    -- Runs only the prompt the user selected in the list. It never searches
    -- for or switches to the nearest brainrot.
    task.spawn(function()
        while screen.Parent do
            updateSelected()
            local chosenPrompt = prompt
            local chosenSlot = slot

            if screen:GetAttribute("AutoGrabArmed") == true
                and chosenPrompt and chosenPrompt.Parent and chosenPrompt.Enabled ~= false
                and chosenSlot ~= nil and not busy and not flag10 and not flag9 then
                busy = true
                runningPrompt = chosenPrompt
                local holdTime = 0.3
                pcall(function()
                    holdTime = math.clamp(tonumber(chosenPrompt.HoldDuration) or 0.3, 0.05, 1.5)
                end)
                fill.Size = UDim2.fromScale(0, 1)

                local finished = false
                task.spawn(function()
                    pcall(fn41, chosenPrompt)
                    finished = true
                end)

                local started = os.clock()
                while screen.Parent and runningPrompt == chosenPrompt
                    and os.clock() - started < holdTime do
                    local alpha = math.clamp((os.clock() - started) / holdTime, 0, 1)
                    fill.Size = UDim2.fromScale(alpha, 1)

                    RunService.RenderStepped:Wait()
                end

                -- Wait for the existing prompt routine to finish before
                -- allowing another attempt, preventing overlapping triggers.
                while screen.Parent and not finished do
                    RunService.Heartbeat:Wait()
                end

                if screen.Parent and runningPrompt == chosenPrompt then
                    fill.Size = UDim2.fromScale(1, 1)
                end
                runningPrompt = nil
                busy = false
                task.wait(0.12)
            else
                RunService.Heartbeat:Wait()
            end
        end
    end)

    -- Drag the bar from anywhere on it (mouse and touch).
    local dragging = false
    local dragInput, dragStart, dragPosition
    panel.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragInput = input
            dragStart = input.Position
            dragPosition = panel.Position
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            panel.Position = UDim2.new(dragPosition.X.Scale, dragPosition.X.Offset + delta.X,
                dragPosition.Y.Scale, dragPosition.Y.Offset + delta.Y)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input == dragInput then dragging = false end
    end)
end



--========================================================
-- INTERACTIONS: DRAG, TABS, MINIMIZE, RESIZE AND CONTROLS
--========================================================
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local main = G.MainFrame
local gui = G.ClosestPlotAnimals_GUI

-- Make sure the GUI is mounted before interaction starts.
parentIntentGui(gui)

-- Drag with mouse or touch using the header.
do
    local dragging = false
    local dragInput
    local dragStart
    local startPosition

    G.Header.Active = true
    G.Header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = main.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    G.Header.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input == dragInput or input.UserInputType == Enum.UserInputType.MouseMovement) then
            local delta = input.Position - dragStart
            main.Position = UDim2.new(
                startPosition.X.Scale, startPosition.X.Offset + delta.X,
                startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
            )
        end
    end)
end

-- Tabs: preserve each page's original layout and only animate its position.
local activeTab = nil
local tabTransitionToken = 0
local tabBasePositions = {}
local function slideTabFrame(frame, show, direction)
    if not frame then return end
    local base = tabBasePositions[frame]
    if not base then
        base = frame.Position
        tabBasePositions[frame] = base
    end
    local target = base
    local shifted = UDim2.new(base.X.Scale, base.X.Offset + direction * 16, base.Y.Scale, base.Y.Offset)
    if show then
        frame.Visible = true
        frame.Position = shifted
        TweenService:Create(frame, TweenInfo.new(0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            Position = target
        }):Play()
    else
        local tween = TweenService:Create(frame, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
            Position = shifted
        })
        tween:Play()
    end
end

local function showTab(tabName, force)
    if activeTab == tabName and not force then return end
    local previousTab = activeTab
    activeTab = tabName
    tabTransitionToken += 1
    local token = tabTransitionToken
    local animals = tabName == "Animals"
    local embeddedCards = main:FindFirstChild("OrvynAnimalsBrainrotCards")

    G.ScrollingFrame.Visible = false
    G.StatusMessageLabel.Visible = false

    if previousTab == "Animals" and not animals then
        slideTabFrame(embeddedCards, false, -1)
    elseif previousTab == "Settings" and animals then
        slideTabFrame(G.SettingsFrame, false, 1)
    end

    local targetFrame = animals and embeddedCards or G.SettingsFrame
    if not animals and G.SettingsFrame then
        G.SettingsFrame.CanvasPosition = Vector2.new(0, 0)
    end
    slideTabFrame(targetFrame, true, animals and 1 or -1)

    -- Keep the Animals and Settings page containers visually consistent.
    local function unifyPanelOutline(panel)
        if not panel then return end
        if panel:IsA("GuiObject") then
            local corner = panel:FindFirstChild("OrvynUnifiedPanelCorner")
            if not corner then
                corner = Instance.new("UICorner")
                corner.Name = "OrvynUnifiedPanelCorner"
                corner.Parent = panel
            end
            corner.CornerRadius = UDim.new(0, 10)
            local stroke = panel:FindFirstChild("OrvynUnifiedPanelOutline")
            if not stroke then
                stroke = Instance.new("UIStroke")
                stroke.Name = "OrvynUnifiedPanelOutline"
                stroke.Parent = panel
            end
            stroke.Color = Color3.fromRGB(145, 145, 153)
            stroke.Thickness = 1
            stroke.Transparency = 0.48
        end
    end
    unifyPanelOutline(embeddedCards)
    unifyPanelOutline(G.SettingsFrame)

    -- Both tabs use the exact same selected outline, fill and text treatment.
    local function styleTabButton(button, selected)
        if not button then return end
        button.AutoButtonColor = false
        button.BackgroundColor3 = selected and Color3.fromRGB(31, 31, 34) or Color3.fromRGB(13, 13, 15)
        button.BackgroundTransparency = selected and 0.08 or 0.48
        button.TextColor3 = selected and Color3.fromRGB(248, 248, 250) or Color3.fromRGB(150, 150, 158)
        local stroke = button:FindFirstChildOfClass("UIStroke")
        if not stroke then
            stroke = Instance.new("UIStroke")
            stroke.Thickness = 1
            stroke.Parent = button
        end
        stroke.Color = Color3.fromRGB(205, 205, 212)
        stroke.Thickness = 1
        stroke.Transparency = selected and 0.18 or 0.72
        local corner = button:FindFirstChildOfClass("UICorner")
        if not corner then
            corner = Instance.new("UICorner")
            corner.CornerRadius = UDim.new(0, 7)
            corner.Parent = button
        end
    end
    styleTabButton(G.AnimalsTab, animals)
    styleTabButton(G.SettingsTab, not animals)
    if G.UIStroke_3 then G.UIStroke_3.Transparency = 1 end
    if G.UIStroke_4 then G.UIStroke_4.Transparency = 1 end

    task.delay(0.2, function()
        if token ~= tabTransitionToken then return end
        if embeddedCards then
            embeddedCards.Visible = animals
            if animals and tabBasePositions[embeddedCards] then embeddedCards.Position = tabBasePositions[embeddedCards] end
        end
        if G.SettingsFrame then
            G.SettingsFrame.Visible = not animals
            if not animals and tabBasePositions[G.SettingsFrame] then G.SettingsFrame.Position = tabBasePositions[G.SettingsFrame] end
        end
    end)
end

G.AnimalsTab.Activated:Connect(function()
    showTab("Animals")
end)
G.SettingsTab.Activated:Connect(function()
    showTab("Settings")
end)
showTab("Animals")

-- Put the live Brainrots card/search/selection interface directly inside Orvyn's Animals tab.
-- The original Brainrots ScreenGui remains disabled; its live card builder keeps running.
local brainrotActions = _G.OrvynBrainrotActions
local brainrotCardsFrame = brainrotActions and brainrotActions.Frame
if brainrotCardsFrame and brainrotCardsFrame.Parent then
    brainrotCardsFrame.Parent = main
    brainrotCardsFrame.Name = "OrvynAnimalsBrainrotCards"
    brainrotCardsFrame.Position = G.ScrollingFrame.Position
    brainrotCardsFrame.Size = G.ScrollingFrame.Size
    brainrotCardsFrame.BackgroundTransparency = 1
    brainrotCardsFrame.Visible = true
    for _, item in ipairs(brainrotCardsFrame:GetDescendants()) do
        if item:IsA("TextBox") then
            item.BackgroundColor3 = Color3.fromRGB(30, 30, 33)
            item.TextColor3 = Color3.fromRGB(245, 245, 248)
            item.PlaceholderColor3 = Color3.fromRGB(145, 145, 152)
        elseif item:IsA("UIStroke") then
            item.Color = Color3.fromRGB(105, 105, 112)
        elseif item:IsA("TextLabel") then
            item.TextColor3 = Color3.fromRGB(205, 205, 212)
        end
    end
    G.ScrollingFrame.Visible = false
    G.StatusMessageLabel.Visible = false
    if brainrotActions.BrainrotsGui then
        brainrotActions.BrainrotsGui.Enabled = false
    end
    showTab(activeTab or "Animals", true)
end

if brainrotActions then
    brainrotActions.OnSelectionChanged = function(selection)
        local label = brainrotActions.SelectionLabel
        if label and label.Parent then
            if selection then
                label.Text = "Selected: " .. tostring(selection.Name) .. "  •  Slot " .. tostring(selection.Slot)
            else
                label.Text = "Choose a brainrot"
            end
        end
        if G.SelectedAnimalLabel then
            G.SelectedAnimalLabel.Visible = false
        end
    end
    local currentSelection = brainrotActions.GetSelection and brainrotActions.GetSelection()
    if currentSelection then
        brainrotActions.OnSelectionChanged(currentSelection)
    end
end

-- The three Orvyn action buttons now call the actual Flash / Block / Reset routines.
G.FlashBtn.Text = "Flash"
G.BlockBtn.Text = "Block"
G.ResetBtn.Text = "Reset"
if brainrotActions then
    -- ===== Flash gate =====
    -- The Flash button only fires when the Flash tool is READY. If it is still
    -- on cooldown the click is queued and fires once, the moment it is ready.
    -- Tap again while queued to cancel.
    _G.OrvynFlashQueued = false
    _G.OrvynFlashToken = 0

    _G.OrvynFlashIsReady = function()
        local lp = game:GetService("Players").LocalPlayer
        local cloneMode = gui:GetAttribute("PvPMode") ~= "Flash"
        local grappleMode = _G.OrbitTravelMode == "Grapple"
        local onCooldown = false
        local function scan(container)
            if not container then return end
            for _, tool in ipairs(container:GetChildren()) do
                if tool:IsA("Tool") then
                    local lower = string.lower(tool.Name)
                    local relevant = string.find(lower, "flash", 1, true)
                        or (cloneMode and string.find(lower, "clone", 1, true))
                        or (grappleMode and string.find(lower, "grapple", 1, true))
                    if relevant then
                        local remaining = tonumber(tool:GetAttribute("CooldownTime")) or tonumber(tool:GetAttribute("Cooldown")) or 0
                        if remaining > 0
                            or tool:GetAttribute("OnCooldown") == true
                            or tool:GetAttribute("IsOnCooldown") == true
                            or tool:GetAttribute("Ready") == false then
                            onCooldown = true
                        end
                    end
                end
            end
        end
        scan(lp.Character)
        scan(lp:FindFirstChildOfClass("Backpack"))
        return not onCooldown
    end

    _G.OrvynFlashRun = function()
        if type(brainrotActions.Flash) ~= "function" then return end
        local ok, result = pcall(brainrotActions.Flash)
        if not ok then
            warn("[Orvyn] Flash failed: " .. tostring(result))
        elseif result ~= false then
            if gui:GetAttribute("PvPMode") == "Flash" then
                local autoGrabPanel = playerGui:FindFirstChild("OrvynAutoGrabPanel")
                if autoGrabPanel then
                    autoGrabPanel:SetAttribute("AutoGrabArmed", true)
                end
            end
            if G.Notify then
                G.Notify((gui:GetAttribute("PvPMode") == "Flash") and "cooking him" or "swapping with clone", 1.8)
            end
        end
    end

    G.FlashBtn.Activated:Connect(function()
        if _G.OrvynFlashQueued then
            _G.OrvynFlashQueued = false
            _G.OrvynFlashToken = _G.OrvynFlashToken + 1
            if G.Notify then G.Notify("cancelled", 1.2) end
            return
        end
        if _G.OrvynFlashIsReady() then
            _G.OrvynFlashRun()
            return
        end
        _G.OrvynFlashQueued = true
        _G.OrvynFlashToken = _G.OrvynFlashToken + 1
        local token = _G.OrvynFlashToken
        if G.Notify then G.Notify("queued - tap again to cancel", 1.6) end
        task.spawn(function()
            local deadline = os.clock() + 30
            while _G.OrvynFlashQueued and _G.OrvynFlashToken == token and os.clock() < deadline do
                if _G.OrvynFlashIsReady() then
                    _G.OrvynFlashQueued = false
                    _G.OrvynFlashRun()
                    return
                end
                task.wait(0.03)
            end
            if _G.OrvynFlashToken == token then
                _G.OrvynFlashQueued = false
            end
        end)
    end)
    local putCloneRoutes = {
    [2] = { CFrame.new(-323.73, -3.37, -17.50) },
    [1] = {
            CFrame.new(-356.3603, -5.9193, -28.2601, 0.1308, 0.4169, -0.8995, -0.0000, 0.9073, 0.4205, 0.9914, -0.0550, 0.1187),
            CFrame.new(-332.9073, -3.6011, -17.4422, -1.0000, -0.0000, 0.0082, -0.0000, 1.0000, 0.0000, -0.0082, 0.0000, -1.0000),
    },
    [3] = {
            CFrame.new(-347.8063, -7.0000, -33.1089, 0.9422, 0.0000, -0.3350, -0.0000, 1.0000, 0.0000, 0.3350, -0.0000, 0.9422),
            CFrame.new(-315.9529, -3.6011, -17.3971, -1.0000, -0.0000, 0.0061, -0.0000, 1.0000, 0.0000, -0.0061, 0.0000, -1.0000),
    },
    [4] = {
            CFrame.new(-352.2304, -8.9100, -33.5035, -0.0783, 0.2629, -0.9616, 0.0026, 0.9647, 0.2635, 0.9969, 0.0182, -0.0762),
            CFrame.new(-309.0985, -3.6011, -17.4463, -0.9997, -0.0000, 0.0259, -0.0000, 1.0000, 0.0000, -0.0259, 0.0000, -0.9997),
    },
    [5] = {
            CFrame.new(-350.4820, -7.0000, -25.8599, 0.9987, 0.0000, -0.0500, -0.0000, 1.0000, -0.0000, 0.0500, 0.0000, 0.9987),
            CFrame.new(-301.3320, -3.4344, -17.5037, -0.9980, -0.0000, 0.0637, -0.0000, 1.0000, -0.0000, -0.0637, -0.0000, -0.9980),
    },
    [6] = {
            CFrame.new(-300.8093, -3.6011, 30.6704, 0.9998, -0.0000, -0.0176, 0.0000, 1.0000, -0.0000, 0.0176, 0.0000, 0.9998),
    },
    [7] = {
            CFrame.new(-309.2646, -3.6011, 30.7071, 0.9984, -0.0000, -0.0572, 0.0000, 1.0000, 0.0000, 0.0572, -0.0000, 0.9984),
    },
    [8] = {
            CFrame.new(-308.9980, -7.0000, 65.8220, 0.1754, 0.0000, -0.9845, 0.0000, 1.0000, 0.0000, 0.9845, -0.0000, 0.1754),
            CFrame.new(-314.7210, -3.6011, 30.6742, 0.9994, 0.0000, -0.0343, -0.0000, 1.0000, -0.0000, 0.0343, 0.0000, 0.9994),
    },
    [9] = {
            CFrame.new(-336.2893, -3.4344, 30.7352, 1.0000, 0.0000, -0.0032, -0.0000, 1.0000, -0.0000, 0.0032, 0.0000, 1.0000),
            CFrame.new(-323.7253, -3.6011, 30.6050, 1.0000, 0.0000, -0.0021, -0.0000, 1.0000, -0.0000, 0.0021, 0.0000, 1.0000),
    },
    [10] = {
            CFrame.new(-332.9348, -3.6011, 30.6590, 0.9997, -0.0000, -0.0249, 0.0000, 1.0000, 0.0000, 0.0249, -0.0000, 0.9997),
    },
    [11] = {
            CFrame.new(-349.7398, 14.8152, -31.0638, 0.9980, -0.0077, -0.0632, -0.0000, 0.9926, -0.1212, 0.0636, 0.1210, 0.9906),
            CFrame.new(-332.0182, 11.0253, -17.7328, -0.9996, 0.0115, -0.0271, 0.0000, 0.9206, 0.3905, 0.0294, 0.3903, -0.9202),
    },
    [12] = {
            CFrame.new(-350.0392, 16.9825, -38.7220, 0.9914, -0.0161, -0.1300, 0.0000, 0.9924, -0.1231, 0.1310, 0.1220, 0.9838),
            CFrame.new(-323.8161, 13.2989, -17.4293, -1.0000, -0.0000, 0.0002, -0.0000, 1.0000, 0.0000, -0.0002, 0.0000, -1.0000),
    },
    [13] = {
            CFrame.new(-348.4389, 17.3384, -27.8193, 0.9996, -0.0001, -0.0267, 0.0000, 1.0000, -0.0044, 0.0267, 0.0044, 0.9996),
            CFrame.new(-316.0184, 13.2989, -17.4740, -0.9996, 0.0000, 0.0292, 0.0000, 1.0000, -0.0000, -0.0292, -0.0000, -0.9996),
    },
    [14] = {
            CFrame.new(-352.3901, 14.9279, -27.7563, 0.9999, 0.0012, 0.0105, -0.0000, 0.9941, -0.1087, -0.0106, 0.1087, 0.9940),
            CFrame.new(-309.0998, 13.2989, -17.4129, -0.9999, 0.0000, 0.0165, 0.0000, 1.0000, -0.0000, -0.0165, -0.0000, -0.9999),
    },
    [15] = {
            CFrame.new(-347.9206, 22.5324, -45.9099, 0.9996, -0.0022, -0.0293, -0.0000, 0.9973, -0.0733, 0.0293, 0.0733, 0.9969),
            CFrame.new(-300.6798, 13.2989, -17.4928, -0.9989, -0.0000, 0.0473, -0.0000, 1.0000, 0.0000, -0.0473, 0.0000, -0.9989),
    },
    [16] = {
            CFrame.new(-331.3727, 13.2989, 30.6550, 0.9999, -0.0000, -0.0104, 0.0000, 1.0000, 0.0000, 0.0104, -0.0000, 0.9999),
    },
    [17] = {
            CFrame.new(-323.2076, 13.2989, 30.6104, 1.0000, 0.0000, 0.0007, -0.0000, 1.0000, -0.0000, -0.0007, 0.0000, 1.0000),
    },
    [18] = {
            CFrame.new(-315.8428, 13.2989, 30.6076, 1.0000, -0.0000, -0.0002, 0.0000, 1.0000, 0.0000, 0.0002, -0.0000, 1.0000),
    },
    [19] = {
            CFrame.new(-352.7562, 29.9631, -21.4608, 0.9868, -0.0132, -0.1615, 0.0000, 0.9967, -0.0816, 0.1620, 0.0805, 0.9835),
            CFrame.new(-329.9308, 30.2989, -17.4167, -1.0000, 0.0000, -0.0000, 0.0000, 1.0000, -0.0000, 0.0000, -0.0000, -1.0000),
    },
    [20] = {
            CFrame.new(-356.2628, 31.6369, -43.2795, -0.9931, 0.0206, -0.1155, 0.0000, 0.9845, 0.1757, 0.1173, 0.1744, -0.9777),
            CFrame.new(-321.9095, 30.2989, -17.3929, -1.0000, -0.0000, -0.0025, -0.0000, 1.0000, 0.0000, 0.0025, 0.0000, -1.0000),
    },
    [21] = {
            CFrame.new(-353.3632, 31.9247, -35.6777, 0.9993, 0.0013, 0.0379, -0.0000, 0.9994, -0.0342, -0.0379, 0.0341, 0.9987),
            CFrame.new(-314.6744, 30.2989, -17.4172, -0.9998, 0.0000, 0.0175, 0.0000, 1.0000, -0.0000, -0.0175, -0.0000, -0.9998),
    },
    [22] = {
            CFrame.new(-351.1841, 33.6133, -42.3008, -0.9942, 0.0078, -0.1072, -0.0000, 0.9974, 0.0727, 0.1075, 0.0722, -0.9916),
            CFrame.new(-306.6550, 30.2989, -17.3932, -1.0000, -0.0000, -0.0026, -0.0000, 1.0000, -0.0000, 0.0026, -0.0000, -1.0000),
    },
    [23] = {
            CFrame.new(-349.5294, 34.5082, -34.1575, -0.9971, 0.0117, -0.0754, -0.0000, 0.9883, 0.1528, 0.0763, 0.1523, -0.9854),
            CFrame.new(-299.2162, 30.2989, -17.4036, -0.9999, 0.0000, 0.0110, 0.0000, 1.0000, -0.0000, -0.0110, -0.0000, -0.9999),
    },
    [24] = {
            CFrame.new(-336.3528, 8.9657, 64.1602, 0.8701, -0.2036, -0.4489, 0.0000, 0.9107, -0.4131, 0.4929, 0.3595, 0.7924),
            CFrame.new(-324.7290, 37.1799, 55.8035, 0.9864, -0.0450, 0.1582, 0.0000, 0.9618, 0.2737, -0.1645, -0.2699, 0.9487),
            CFrame.new(-329.1182, 29.8533, 30.9327, 1.0000, -0.0008, 0.0013, 0.0003, 0.9235, 0.3837, -0.0015, -0.3837, 0.9235),
    },
    [25] = {
            CFrame.new(-328.3835, 13.9957, 60.9676, 0.7282, -0.3196, -0.6063, -0.0000, 0.8846, -0.4663, 0.6854, 0.3395, 0.6442),
            CFrame.new(-317.3595, 30.9408, 54.8476, 0.9187, -0.2492, -0.3064, -0.0000, 0.7758, -0.6310, 0.3950, 0.5797, 0.7127),
            CFrame.new(-321.5137, 30.2989, 30.5979, 0.9999, 0.0000, -0.0110, -0.0000, 1.0000, 0.0000, 0.0110, -0.0000, 0.9999),
    },
    [26] = {
            CFrame.new(-336.9264, 15.5923, 63.4945, 0.7949, -0.3216, -0.5145, 0.0000, 0.8480, -0.5300, 0.6068, 0.4213, 0.6740),
            CFrame.new(-313.8358, 35.1340, 53.0974, 0.9994, -0.0107, 0.0327, -0.0000, 0.9500, 0.3124, -0.0344, -0.3122, 0.9494),
            CFrame.new(-313.6342, 30.2989, 30.6569, 1.0000, -0.0000, 0.0005, 0.0000, 1.0000, -0.0000, -0.0005, 0.0000, 1.0000),
    },
    [27] = {
            CFrame.new(-330.4920, 20.0508, 64.5358, 0.6679, -0.4551, -0.5889, 0.0000, 0.7913, -0.6114, 0.7443, 0.4084, 0.5285),
            CFrame.new(-307.5261, 38.0727, 59.3215, 1.0000, -0.0013, 0.0039, 0.0000, 0.9455, 0.3255, -0.0041, -0.3255, 0.9455),
            CFrame.new(-306.8547, 30.2989, 30.6181, 0.9999, -0.0000, -0.0111, 0.0000, 1.0000, 0.0000, 0.0111, -0.0000, 0.9999),
    },
    [28] = {
            CFrame.new(-329.6679, 11.9445, 69.3907, 0.7188, -0.3957, -0.5717, -0.0000, 0.8222, -0.5691, 0.6953, 0.4091, 0.5910),
            CFrame.new(-299.8610, 32.6022, 65.4296, 0.9996, -0.0031, 0.0281, -0.0000, 0.9939, 0.1107, -0.0283, -0.1106, 0.9935),
            CFrame.new(-299.0056, 30.2989, 30.6138, 0.9999, -0.0000, -0.0138, 0.0000, 1.0000, -0.0000, 0.0138, 0.0000, 0.9999),
    },
}

    local putCloneRunning = false
    local function runPutCloneRoute()
        if putCloneRunning then return false end
        local selected = brainrotActions.GetSelection and brainrotActions.GetSelection()
        local selectedSlot = selected and tonumber(selected.Slot)
        local route = selectedSlot and putCloneRoutes[selectedSlot]
        if not route or #route == 0 then
            if G.Notify then
                G.Notify("No recorded Put Clone route for this slot.", 3)
            end
            return false
        end
        local player = game:GetService("Players").LocalPlayer
        local character = player and player.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if not root or not humanoid or humanoid.Health <= 0 then
            if G.Notify then G.Notify("Character is not ready.", 2.5) end
            return false
        end
        local routeSteps = {}
        local waypointSlots = {
            [1] = true, [2] = false, [3] = true, [4] = true, [5] = true,
            [11] = true, [12] = true, [13] = true, [14] = true, [15] = true,
            [19] = true, [20] = true, [21] = true, [22] = true, [23] = true,
        }
        if waypointSlots[selectedSlot] then
            routeSteps[#routeSteps + 1] = CFrame.new(-337.77, -7.00, 67.82)
        end
        for _, destination in ipairs(route) do
            routeSteps[#routeSteps + 1] = destination
        end

        -- Equip the actual carpet tool before moving; fn43 equips the selected
        -- transport from the Backpack into the character's hand.
        local carpetEquipped = false
        local equipOk, equipResult = pcall(fn43)
        carpetEquipped = equipOk and equipResult == true
        local equipDeadline = os.clock() + 0.9
        while not carpetEquipped and os.clock() < equipDeadline do
            task.wait(0.05)
            local currentCharacter = player.Character
            if currentCharacter then
                for _, child in ipairs(currentCharacter:GetChildren()) do
                    if child:IsA("Tool") and (child.Name:lower():find("carpet") or child.Name:lower():find("broom") or child.Name:lower():find("wing") or child.Name:lower():find("waverider") or child.Name:lower():find("sleigh")) then
                        carpetEquipped = true
                        break
                    end
                end
            end
        end
        if not carpetEquipped then
            if G.Notify then G.Notify("Flying Carpet could not be equipped.", 3) end
            return false
        end

        putCloneRunning = true
        gui:SetAttribute("PutCloneRunning", true)
        task.spawn(function()
            local collisionState = {}
            local function restoreCollision()
                for part, wasCollidable in pairs(collisionState) do
                    if part and part.Parent then
                        pcall(function() part.CanCollide = wasCollidable end)
                    end
                end
                table.clear(collisionState)
            end
            -- Same as Carpet Speed: remove the carpet's flight movers and stop
            -- the sit animation so nothing fights the direct velocity.
            local function isFlightMover(child)
                return child.Name == "FlightHold" or child.Name == "FlightPower" or child.Name == "FlightSpin"
            end
            local function stripCarpetMovers()
                if not root or not root.Parent then return end
                for _, child in ipairs(root:GetChildren()) do
                    if isFlightMover(child) then
                        pcall(function() child:Destroy() end)
                    end
                end
                for _, track in ipairs(humanoid:GetPlayingAnimationTracks()) do
                    if track.Name:lower():find("sit") then
                        pcall(function() track:Stop() end)
                    end
                end
            end
            local moverWatcher = root.ChildAdded:Connect(function(child)
                if isFlightMover(child) then
                    task.defer(function()
                        if child and child.Parent then
                            pcall(function() child:Destroy() end)
                        end
                    end)
                end
            end)
            local ok, err = pcall(function()
                -- Avoid the avatar hitting walls/floors at the route's high speed.
                for _, descendant in ipairs(character:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        collisionState[descendant] = descendant.CanCollide
                        descendant.CanCollide = false
                    end
                end
                for _, destination in ipairs(routeSteps) do
                    if not putCloneRunning or not root.Parent then break end
                    -- Match Flash/Carpet Speed: direct, constant linear
                    -- AssemblyLinearVelocity toward each route point.
                    local moveSpeed = math.clamp(tonumber(_G.FlashSpeed) or 200, 100, 1000)
                    local reached = false
                    local started = os.clock()
                    while putCloneRunning and root.Parent and os.clock() - started < 20 do
                        local offset = Vector3.new(
                            destination.Position.X - root.Position.X,
                            0,
                            destination.Position.Z - root.Position.Z
                        )
                        local distance = offset.Magnitude
                        if distance <= 2.5 then
                            reached = true
                            break
                        end
                        local direction = offset.Unit
                        local deltaTime = RunService.Heartbeat:Wait()
                        stripCarpetMovers()
                        local currentVelocity = root.AssemblyLinearVelocity
                        local frameSpeed = math.min(moveSpeed, distance / math.max(deltaTime, 1 / 240))
                        root.AssemblyLinearVelocity = Vector3.new(
                            direction.X * frameSpeed,
                            currentVelocity.Y,
                            direction.Z * frameSpeed
                        )
                    end
                    local finalVelocity = root.AssemblyLinearVelocity
                    root.AssemblyLinearVelocity = Vector3.new(0, finalVelocity.Y, 0)
                    if not reached and putCloneRunning and root.Parent then
                        -- Stop safely if a waypoint cannot be reached in time.
                        error("Put Clone waypoint timed out")
                    end
                    if not putCloneRunning then break end
                end
            end)
            if moverWatcher then
                moverWatcher:Disconnect()
                moverWatcher = nil
            end
            if root and root.Parent then
                pcall(function()
                    local endingVelocity = root.AssemblyLinearVelocity
                    root.AssemblyLinearVelocity = Vector3.new(0, endingVelocity.Y, 0)
                    root.AssemblyAngularVelocity = Vector3.zero
                end)
            end
            restoreCollision()
            putCloneRunning = false
            gui:SetAttribute("PutCloneRunning", false)
            if not ok then
                warn("[Orvyn] Put Clone route failed: " .. tostring(err))
                if G.Notify then G.Notify("Put Clone route failed.", 2.2) end
            elseif G.Notify then
                G.Notify("Put Clone route finished.", 1.8)
            end
        end)
        return true
    end

    G.BlockBtn.Activated:Connect(function()
        if gui:GetAttribute("PvPMode") == "Clone" then
            runPutCloneRoute()
        elseif type(brainrotActions.Block) == "function" then
            local ok, result = pcall(brainrotActions.Block)
            if not ok then
                warn("[Orvyn] Block failed: " .. tostring(result))
            elseif G.Notify then
                G.Notify("blocked nearest", 1.8)
            end
        end
    end)
    G.ResetBtn.Activated:Connect(function()
        if type(brainrotActions.Reset) == "function" then
            local ok, result = pcall(brainrotActions.Reset)
            if not ok then
                warn("[Orvyn] Reset failed: " .. tostring(result))
            elseif G.Notify then
                G.Notify("reseted", 1.8)
            end
        end
    end)
end

-- Minimize and restore the content area without destroying the GUI.
local minimized = false
local fullSize = main.Size
G.MinimizeBtn.Activated:Connect(function()
    minimized = not minimized
    if minimized then
        fullSize = main.Size
        G.MinimizeBtn.Text = "+"
        G.TabBar.Visible = false
        G.ScrollingFrame.Visible = false
        local embeddedCards = main:FindFirstChild("OrvynAnimalsBrainrotCards")
        if embeddedCards then embeddedCards.Visible = false end
        G.SettingsFrame.Visible = false
        G.StatusMessageLabel.Visible = false
        for _, child in ipairs(main:GetChildren()) do
            if child ~= G.Header and child ~= G.UICorner and child ~= G.UIStroke
            and child ~= G.UIGradient then
                if child:IsA("GuiObject") then child.Visible = false end
            end
        end
        G.Header.Visible = true
        main.Size = UDim2.new(fullSize.X.Scale, fullSize.X.Offset, 0, 34)
    else
        G.MinimizeBtn.Text = "-"
        main.Size = fullSize
        for _, child in ipairs(main:GetChildren()) do
            if child:IsA("GuiObject") then child.Visible = true end
        end
        showTab("Animals", true)
    end
end)

-- FPS Boost (Smvll-style engine) + Anti Bee / Anti Effect / Intruder Alert /
-- Command Cooldown panel / top banner. All Orvyn controls are registered in
-- _G.OrvynOrbitControls so the Settings rows can drive them.
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local fpsBoostEnabled = false
local setFPSBoost

-- Wrapped in a function so its many locals do not count against the
-- 200-locals-per-scope limit of the main chunk.
;(function()
    local LP = Players.LocalPlayer
    local controls = _G.OrvynOrbitControls or {}
    _G.OrvynOrbitControls = controls

    local function getCam()
        return Workspace.CurrentCamera
    end

    -- Simple drag helper (mouse + touch).
    local function makeDraggable(frame, handle)
        handle = handle or frame
        local dragging, dragInput, dragStart, startPos = false, nil, nil, nil
        handle.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                dragInput = input
                dragStart = input.Position
                startPos = frame.Position
            end
        end)
        UserInputService.InputChanged:Connect(function(input)
            if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
                or input.UserInputType == Enum.UserInputType.Touch) then
                local d = input.Position - dragStart
                frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X,
                    startPos.Y.Scale, startPos.Y.Offset + d.Y)
            end
        end)
        UserInputService.InputEnded:Connect(function(input)
            if input == dragInput then dragging = false end
        end)
    end

    local function newScreenGui(name, order)
        pcall(function()
            for _, host in ipairs({ CoreGui, playerGui }) do
                local old = host:FindFirstChild(name)
                if old then old:Destroy() end
            end
        end)
        local sg = Instance.new("ScreenGui")
        sg.Name = name
        sg.ResetOnSpawn = false
        sg.IgnoreGuiInset = true
        sg.DisplayOrder = order or 1000020
        sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        parentIntentGui(sg)
        return sg
    end

    local function pill(parent, radius)
        local f = Instance.new("Frame")
        f.BackgroundColor3 = Color3.fromRGB(12, 12, 14)
        f.BackgroundTransparency = 0.12
        f.BorderSizePixel = 0
        f.Parent = parent
        Instance.new("UICorner", f).CornerRadius = UDim.new(0, radius or 10)
        local st = Instance.new("UIStroke")
        st.Color = Color3.fromRGB(150, 150, 158)
        st.Thickness = 1
        st.Transparency = 0.45
        st.Parent = f
        local sheen = Instance.new("Frame")
        sheen.Name = "Sheen"
        sheen.Size = UDim2.fromScale(1, 1)
        sheen.BackgroundColor3 = Color3.new(1, 1, 1)
        sheen.BorderSizePixel = 0
        sheen.ZIndex = 2
        sheen.Parent = f
        Instance.new("UICorner", sheen).CornerRadius = UDim.new(0, radius or 10)
        local sg = Instance.new("UIGradient")
        sg.Rotation = 90
        sg.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.92),
            NumberSequenceKeypoint.new(0.5, 1),
            NumberSequenceKeypoint.new(1, 1),
        })
        sg.Parent = sheen
        return f
    end

    ----------------------------------------------------------------------
    -- FPS BOOST (port of the Smvll boost: low quality, no shadows/fog,
    -- strips textures/particles/post effects; Highlights are left alone so
    -- Orvyn ESP keeps working).
    ----------------------------------------------------------------------
    local fpsConns = {}
    local fpsSavedState = nil

    local function isPlayerCharacter(model)
        return Players:GetPlayerFromCharacter(model) ~= nil
    end

    local function stripVisuals(obj)
        local model = obj:FindFirstAncestorOfClass("Model")
        if model and isPlayerCharacter(model) then return end

        if obj:IsA("Accessory") or obj:IsA("Clothing") then
            if obj:FindFirstAncestorOfClass("Model") then
                pcall(function() obj:Destroy() end)
            end
            return
        end
        if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam")
            or obj:IsA("Smoke") or obj:IsA("Fire") or obj:IsA("Sparkles") then
            pcall(function() obj.Enabled = false end)
        end
        if obj:IsA("Explosion") then
            pcall(function() obj:Destroy() end)
            return
        end
        if obj:IsA("MeshPart") then
            pcall(function()
                obj.TextureID = ""
                obj.RenderFidelity = Enum.RenderFidelity.Performance
            end)
        end
        if obj:IsA("SpecialMesh") then
            pcall(function() obj.TextureId = "" end)
        end
        if obj:IsA("BasePart") then
            pcall(function()
                obj.Material = Enum.Material.Plastic
                obj.Reflectance = 0
                obj.CastShadow = false
            end)
            pcall(function() obj.MaterialVariant = "" end)
        end
        if obj:IsA("SurfaceAppearance") or obj:IsA("Texture") or obj:IsA("Decal") then
            pcall(function() obj:Destroy() end)
        end
    end

    local function removeToolMeshes(tool)
        if not tool:IsA("Tool") then return end
        local handle = tool:FindFirstChild("Handle")
        if not handle then return end
        for _, d in ipairs(handle:GetDescendants()) do
            if d:IsA("SpecialMesh") or d:IsA("Mesh") or d:IsA("FileMesh") then
                pcall(function() d:Destroy() end)
            end
        end
    end

    local function fpsOnCharacter(character)
        table.insert(fpsConns, character.ChildAdded:Connect(function(child)
            if child:IsA("Tool") and fpsBoostEnabled then removeToolMeshes(child) end
        end))
        for _, child in ipairs(character:GetChildren()) do
            if child:IsA("Tool") then removeToolMeshes(child) end
        end
    end

    local function fpsOnPlayer(plr)
        table.insert(fpsConns, plr.CharacterAdded:Connect(fpsOnCharacter))
        if plr.Character then fpsOnCharacter(plr.Character) end
    end

    local function fpsApplyGlobal()
        pcall(function()
            local st = settings()
            if not fpsSavedState then
                fpsSavedState = {
                    quality = st.Rendering.QualityLevel,
                    shadows = Lighting.GlobalShadows,
                    fogEnd = Lighting.FogEnd,
                    fogStart = Lighting.FogStart,
                    diffuse = Lighting.EnvironmentDiffuseScale,
                    specular = Lighting.EnvironmentSpecularScale,
                    brightness = Lighting.Brightness,
                }
            end
            st.Rendering.QualityLevel = Enum.QualityLevel.Level01
        end)
        pcall(function()
            Lighting.GlobalShadows = false
            Lighting.FogEnd = 1000000
            Lighting.FogStart = 0
            Lighting.EnvironmentDiffuseScale = 0
            Lighting.EnvironmentSpecularScale = 0
        end)
        pcall(function()
            local t = Workspace:FindFirstChildOfClass("Terrain")
            if not t then return end
            t.WaterWaveSize = 0
            t.WaterWaveSpeed = 0
            t.WaterReflectance = 0
            t.WaterTransparency = 0
            t.Decoration = false
        end)
        pcall(function()
            if typeof(setfpscap) == "function" then setfpscap(240) end
        end)
    end

    local function startFpsBoost()
        -- Make sure the old Orbit optimiser is not running on top of this one.
        pcall(function()
            if _G.FPSBoostEnabled and _G.AceFPSBoost and _G.AceFPSBoost.DisableAll then
                _G.AceFPSBoost.DisableAll()
                _G.FPSBoostEnabled = false
            end
        end)
        fpsApplyGlobal()
        for _, v in ipairs(Lighting:GetChildren()) do
            if v:IsA("BloomEffect") or v:IsA("BlurEffect") or v:IsA("ColorCorrectionEffect")
                or v:IsA("SunRaysEffect") or v:IsA("DepthOfFieldEffect") or v:IsA("Atmosphere") then
                pcall(function() v:Destroy() end)
            end
        end
        task.spawn(function()
            local n = 0
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if not fpsBoostEnabled then return end
                stripVisuals(obj)
                n += 1
                if n % 400 == 0 then task.wait() end
            end
        end)
        fpsConns.descAdded = Workspace.DescendantAdded:Connect(function(obj)
            if fpsBoostEnabled then stripVisuals(obj) end
        end)
        for _, plr in ipairs(Players:GetPlayers()) do fpsOnPlayer(plr) end
        fpsConns.playerAdded = Players.PlayerAdded:Connect(fpsOnPlayer)
    end

    local function stopFpsBoost()
        if fpsSavedState then
            local s = fpsSavedState
            pcall(function() settings().Rendering.QualityLevel = s.quality end)
            pcall(function()
                Lighting.GlobalShadows = s.shadows
                Lighting.FogEnd = s.fogEnd
                Lighting.FogStart = s.fogStart
                Lighting.EnvironmentDiffuseScale = s.diffuse
                Lighting.EnvironmentSpecularScale = s.specular
                Lighting.Brightness = s.brightness
            end)
            fpsSavedState = nil
        end
        for _, c in pairs(fpsConns) do pcall(function() c:Disconnect() end) end
        fpsConns = {}
    end

    setFPSBoost = function(enabled)
        enabled = enabled == true
        if fpsBoostEnabled == enabled then return end
        fpsBoostEnabled = enabled
        if enabled then startFpsBoost() else stopFpsBoost() end
        gui:SetAttribute("FPSBoostEnabled", enabled)
    end

    ----------------------------------------------------------------------
    -- ANTI BEE + ANTI EFFECT (port of the Smvll anti-bee engine).
    -- Anti Bee  : bee / boogie / paintball effects.
    -- Anti Effect: everything Anti Bee does + any new Lighting post effect,
    --              inverted/forced controls and camera FOV tampering.
    ----------------------------------------------------------------------
    local antiBeeOn, antiEffectOn = false, false
    local antiConns = {}
    local antiLoopConn = nil
    local origMoveFunc = nil
    local beeUntil, boogieUntil = 0, 0
    local realUseItem = nil
    local baselineFx = setmetatable({}, { __mode = "k" })

    local EFFECT_NAMES = {
        DiscoEffect = true, BeeBlur = true, Flashbang = true,
        BeeEffect = true, Disco = true, BeeColorCorrection = true,
    }

    local function antiActive() return antiBeeOn or antiEffectOn end

    local function findUseItem()
        if realUseItem and realUseItem.Parent then return realUseItem end
        pcall(function()
            local net = ReplicatedStorage:FindFirstChild("Packages")
            net = net and net:FindFirstChild("Net")
            if net then
                local children = net:GetChildren()
                for i, obj in ipairs(children) do
                    if obj.Name == "RE/UseItem" then
                        realUseItem = children[i + 1]
                        break
                    end
                end
            end
        end)
        return realUseItem
    end

    local function getMainHud()
        local pg = LP:FindFirstChild("PlayerGui")
        return pg and pg:FindFirstChild("Main")
    end

    local function paintballSweep()
        task.spawn(function()
            for _ = 1, 8 do
                local main = getMainHud()
                if not main then break end
                for _, child in ipairs(main:GetChildren()) do
                    if (child:IsA("ImageLabel") or child:IsA("ImageButton"))
                        and not child:GetAttribute("OrvynPaintballShrunk")
                        and math.abs(child.Rotation) > 0.01 then
                        child:SetAttribute("OrvynPaintballShrunk", true)
                        child.Size = UDim2.fromOffset(6, 6)
                    end
                end
                task.wait(0.05)
            end
        end)
    end

    local function restoreMove()
        pcall(function()
            local ps = LP:FindFirstChild("PlayerScripts")
            local pm = ps and ps:FindFirstChild("PlayerModule")
            if not pm then return end
            local Controls = require(pm):GetControls()
            if not Controls then return end
            if not origMoveFunc then
                origMoveFunc = Controls.moveFunction
            elseif Controls.moveFunction ~= origMoveFunc then
                Controls.moveFunction = origMoveFunc
            end
        end)
    end

    local function clearLighting(names)
        for _, child in ipairs(Lighting:GetChildren()) do
            if names[child.Name] and (child:IsA("ColorCorrectionEffect") or child:IsA("BlurEffect")) then
                pcall(function() child:Destroy() end)
            end
        end
    end

    local function stopSound(controllerName, soundName)
        local ctrls = ReplicatedStorage:FindFirstChild("Controllers")
        local ic = ctrls and ctrls:FindFirstChild("ItemController")
        local ctrl = ic and ic:FindFirstChild(controllerName)
        local snd = ctrl and ctrl:FindFirstChild(soundName)
        if snd and snd:IsA("Sound") then snd:Stop() end
    end

    local function clearTimedEffects()
        if antiActive() and tick() <= beeUntil then
            restoreMove()
            clearLighting({ BeeBlur = true, Flashbang = true })
            stopSound("BeeLauncherController", "Buzzing")
        end
        if antiActive() and tick() <= boogieUntil then
            clearLighting({ DiscoEffect = true })
            stopSound("BoogieBombController", "BOOM")
        end
    end

    local function isPostEffect(inst)
        return inst:IsA("ColorCorrectionEffect") or inst:IsA("BlurEffect")
            or inst:IsA("BloomEffect") or inst:IsA("SunRaysEffect")
            or inst:IsA("DepthOfFieldEffect")
    end

    local function looksHarmful(child)
        if child:IsA("ColorCorrectionEffect") then
            local t = child.TintColor
            return (t.R > 0.6 and t.G > 0.5 and t.B < 0.5)
                or child.Saturation < -0.3 or child.Saturation > 0.3
                or math.abs(child.Brightness) > 0.15
        end
        return false
    end

    local function antiStep()
        if not antiActive() then return end
        clearTimedEffects()
        restoreMove()
        for _, child in ipairs(Lighting:GetChildren()) do
            if EFFECT_NAMES[child.Name] then
                pcall(function() child:Destroy() end)
            elseif child:IsA("ColorCorrectionEffect") and child.Enabled and looksHarmful(child) then
                pcall(function() child:Destroy() end)
            elseif child:IsA("BlurEffect") and child.Enabled and child.Size > 2 and not baselineFx[child] then
                pcall(function() child.Enabled = false end)
            elseif antiEffectOn and isPostEffect(child) and baselineFx[child] == nil then
                -- Anti Effect: anything that was not there when it was switched on.
                pcall(function() child:Destroy() end)
            end
        end
        pcall(function()
            local ps = LP:FindFirstChild("PlayerScripts")
            local bee = ps and ps:FindFirstChild("Bee", true)
            local buzz = bee and bee:FindFirstChild("Buzzing")
            if buzz and buzz:IsA("Sound") then buzz.Volume = 0 end
        end)
        if antiEffectOn then
            local cam = getCam()
            if cam and cam.FieldOfView ~= 70 and cam.CameraType ~= Enum.CameraType.Scriptable
                and tick() <= math.max(beeUntil, boogieUntil) then
                cam.FieldOfView = 70
            end
        end
    end

    local function startAnti()
        if antiLoopConn then return end
        for _, child in ipairs(Lighting:GetChildren()) do
            if isPostEffect(child) then baselineFx[child] = true end
        end
        local function hookUseItem(re)
            table.insert(antiConns, re.OnClientEvent:Connect(function(effectName)
                if not antiActive() then return end
                if effectName == "PaintballHitted" then
                    paintballSweep()
                elseif effectName == "Bee Attack" then
                    beeUntil = tick() + 6
                    clearTimedEffects()
                elseif effectName == "Boogie" then
                    boogieUntil = tick() + 11
                    clearTimedEffects()
                end
            end))
        end
        local re = findUseItem()
        if re then
            hookUseItem(re)
        else
            task.spawn(function()
                for _ = 1, 15 do
                    task.wait(2)
                    if not antiActive() then return end
                    local r2 = findUseItem()
                    if r2 then
                        if antiActive() and antiLoopConn then hookUseItem(r2) end
                        return
                    end
                end
            end)
        end
        local acc = 0
        antiLoopConn = RunService.RenderStepped:Connect(function(dt)
            acc += dt
            if acc < 0.05 then return end
            acc = 0
            antiStep()
        end)
        table.insert(antiConns, Lighting.DescendantAdded:Connect(function(obj)
            if not antiActive() then return end
            if EFFECT_NAMES[obj.Name] then
                task.defer(function() pcall(function() obj:Destroy() end) end)
            elseif obj:IsA("ColorCorrectionEffect") then
                task.defer(function()
                    if obj.Parent and looksHarmful(obj) then
                        pcall(function() obj:Destroy() end)
                    end
                end)
            elseif antiEffectOn and isPostEffect(obj) and baselineFx[obj] == nil then
                task.defer(function() pcall(function() obj:Destroy() end) end)
            end
        end))
    end

    local function stopAnti()
        if antiLoopConn then antiLoopConn:Disconnect(); antiLoopConn = nil end
        for _, c in ipairs(antiConns) do pcall(function() c:Disconnect() end) end
        antiConns = {}
        pcall(function()
            local ps = LP:FindFirstChild("PlayerScripts")
            local pm = ps and ps:FindFirstChild("PlayerModule")
            if origMoveFunc and pm then
                local Controls = require(pm):GetControls()
                if Controls then Controls.moveFunction = origMoveFunc end
            end
        end)
    end

    local function refreshAnti()
        if antiActive() then startAnti() else stopAnti() end
    end

    controls["Anti Bee"] = {
        Get = function() return antiBeeOn end,
        Set = function(on)
            antiBeeOn = on == true
            refreshAnti()
            return true
        end,
    }
    controls["Anti Effect"] = {
        Get = function() return antiEffectOn end,
        Set = function(on)
            antiEffectOn = on == true
            if antiEffectOn then
                for _, child in ipairs(Lighting:GetChildren()) do
                    if isPostEffect(child) then baselineFx[child] = true end
                end
            end
            refreshAnti()
            return true
        end,
    }

    ----------------------------------------------------------------------
    -- INTRUDER ALERT (players standing inside your own base's steal hitbox)
    ----------------------------------------------------------------------
    local intruderOn = false
    local intruderConn = nil
    local intruderGui, intruderBox, intruderLabel
    local myPlot, myHitbox = nil, nil

    local function findMyPlot()
        local plots = Workspace:FindFirstChild("Plots")
        if not plots then return nil end
        local myName = LP.DisplayName
        for _, plot in ipairs(plots:GetChildren()) do
            if plot:IsA("Model") then
                local sign = plot:FindFirstChild("PlotSign")
                local sg = sign and sign:FindFirstChild("SurfaceGui")
                local fr = sg and sg:FindFirstChild("Frame")
                local tl = fr and fr:FindFirstChild("TextLabel")
                if tl and tl.Text == (myName .. "'s Base") then return plot end
            end
        end
        for _, plot in ipairs(plots:GetChildren()) do
            if plot:IsA("Model") then
                local sign = plot:FindFirstChild("PlotSign")
                local yb = sign and sign:FindFirstChild("YourBase")
                if yb and yb:IsA("BillboardGui") and yb.Enabled then return plot end
            end
        end
        return nil
    end

    local function getMyHitbox()
        if not myPlot or not myPlot.Parent then
            myPlot = findMyPlot()
            myHitbox = nil
        end
        if myPlot and (not myHitbox or not myHitbox.Parent) then
            myHitbox = myPlot:FindFirstChild("StealHitbox", true)
        end
        return myHitbox
    end

    local function buildIntruderGui()
        if intruderGui and intruderGui.Parent then return end
        intruderGui = newScreenGui("OrvynIntruderAlert", 1000030)
        intruderBox = pill(intruderGui, 10)
        intruderBox.Name = "IntruderBanner"
        intruderBox.AnchorPoint = Vector2.new(0.5, 0)
        intruderBox.Position = UDim2.new(0.5, 0, 0, 46)
        intruderBox.Size = UDim2.fromOffset(300, 40)
        intruderBox.BackgroundTransparency = 0.08
        intruderBox.Visible = false
        local st = intruderBox:FindFirstChildOfClass("UIStroke")
        if st then st.Color = Color3.fromRGB(255, 80, 80); st.Transparency = 0.2 end
        intruderLabel = Instance.new("TextLabel")
        intruderLabel.BackgroundTransparency = 1
        intruderLabel.Size = UDim2.new(1, -16, 1, 0)
        intruderLabel.Position = UDim2.fromOffset(8, 0)
        intruderLabel.Font = Enum.Font.GothamBold
        intruderLabel.TextSize = 12
        intruderLabel.TextColor3 = Color3.fromRGB(255, 96, 96)
        intruderLabel.TextWrapped = true
        intruderLabel.ZIndex = 5
        intruderLabel.Text = ""
        intruderLabel.Parent = intruderBox
    end

    local function startIntruder()
        if intruderConn then return end
        buildIntruderGui()
        local acc = 0
        intruderConn = RunService.Heartbeat:Connect(function(dt)
            acc += dt
            if acc < 0.1 then return end
            acc = 0
            if not intruderOn then
                intruderBox.Visible = false
                return
            end
            local hitbox = getMyHitbox()
            if not hitbox or not hitbox.Parent then
                intruderBox.Visible = false
                return
            end
            local cf, size = hitbox.CFrame, hitbox.Size
            local hx, hz = size.X * 0.5, size.Z * 0.5
            local names = {}
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LP and p.Character then
                    local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        local rel = cf:PointToObjectSpace(hrp.Position)
                        if math.abs(rel.X) <= hx and math.abs(rel.Z) <= hz then
                            table.insert(names, p.Name)
                        end
                    end
                end
            end
            if #names > 0 then
                intruderLabel.Text = #names .. (#names > 1 and " players" or " player")
                    .. " in your base\n" .. table.concat(names, ", ")
                intruderBox.Size = UDim2.fromOffset(math.clamp(160 + #table.concat(names, ", ") * 6, 220, 420), 40)
                intruderBox.Visible = true
            else
                intruderBox.Visible = false
            end
        end)
    end

    local function stopIntruder()
        if intruderConn then intruderConn:Disconnect(); intruderConn = nil end
        if intruderBox then intruderBox.Visible = false end
    end

    controls["Intruder Alert"] = {
        Get = function() return intruderOn end,
        Set = function(on)
            intruderOn = on == true
            if intruderOn then startIntruder() else stopIntruder() end
            return true
        end,
    }

    ----------------------------------------------------------------------
    -- COMMAND COOLDOWN PANEL (reads the game's own AdminPanel timers)
    ----------------------------------------------------------------------
    local cdOn = false
    local cdGui, cdFrame
    local cdLabels = {}
    local CMDS = { "tiny", "balloon", "control", "inverse", "jail", "jumpscare", "morph", "nightvision", "ragdoll", "rocket" }
    local READY_C, CD_C = Color3.fromRGB(110, 230, 120), Color3.fromRGB(255, 92, 92)

    local function buildCooldownPanel()
        if cdGui and cdGui.Parent then return end
        cdGui = newScreenGui("OrvynCooldownPanel", 1000025)
        local ROW, GAP, HEADER, PAD = 24, 5, 34, 8
        local height = HEADER + PAD + #CMDS * ROW + (#CMDS - 1) * GAP + PAD

        -- Same look as the main Orvyn window: near-black body, grey stroke, header bar.
        cdFrame = Instance.new("Frame")
        cdFrame.Name = "CommandCooldowns"
        cdFrame.Position = UDim2.fromOffset(24, 330)
        cdFrame.Size = UDim2.fromOffset(220, height)
        cdFrame.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
        cdFrame.BackgroundTransparency = 0.12
        cdFrame.BorderSizePixel = 0
        cdFrame.ClipsDescendants = true
        cdFrame.Active = true
        cdFrame.Visible = false
        cdFrame.Parent = cdGui
        Instance.new("UICorner", cdFrame).CornerRadius = UDim.new(0, 14)
        local frameStroke = Instance.new("UIStroke")
        frameStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        frameStroke.Color = Color3.fromRGB(65, 65, 65)
        frameStroke.Thickness = 1.6
        frameStroke.Transparency = 0.3
        frameStroke.Parent = cdFrame

        local header = Instance.new("Frame")
        header.Name = "Header"
        header.Size = UDim2.new(1, 0, 0, HEADER)
        header.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
        header.BackgroundTransparency = 0.1
        header.BorderSizePixel = 0
        header.Active = true
        header.Parent = cdFrame

        local title = Instance.new("TextLabel")
        title.BackgroundTransparency = 1
        title.Position = UDim2.fromOffset(10, 0)
        title.Size = UDim2.new(1, -20, 1, 0)
        title.Font = Enum.Font.GothamBold
        title.Text = "Command Cooldowns"
        title.TextColor3 = Color3.fromRGB(255, 255, 255)
        title.TextSize = 15
        title.TextXAlignment = Enum.TextXAlignment.Left
        title.Parent = header

        local body = Instance.new("Frame")
        body.BackgroundTransparency = 1
        body.Position = UDim2.fromOffset(PAD, HEADER + PAD)
        body.Size = UDim2.new(1, -PAD * 2, 1, -(HEADER + PAD * 2))
        body.Parent = cdFrame
        local list = Instance.new("UIListLayout")
        list.Padding = UDim.new(0, GAP)
        list.SortOrder = Enum.SortOrder.LayoutOrder
        list.Parent = body

        for i, cmd in ipairs(CMDS) do
            local row = Instance.new("Frame")
            row.Name = cmd .. "Row"
            row.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
            row.BackgroundTransparency = 0.08
            row.BorderSizePixel = 0
            row.Size = UDim2.new(1, 0, 0, ROW)
            row.LayoutOrder = i
            row.Parent = body
            Instance.new("UICorner", row).CornerRadius = UDim.new(0, 9)
            local rowStroke = Instance.new("UIStroke")
            rowStroke.Color = Color3.fromRGB(65, 65, 65)
            rowStroke.Thickness = 1
            rowStroke.Transparency = 0.35
            rowStroke.Parent = row

            local name = Instance.new("TextLabel")
            name.BackgroundTransparency = 1
            name.Position = UDim2.fromOffset(9, 0)
            name.Size = UDim2.new(1, -90, 1, 0)
            name.Font = Enum.Font.GothamBold
            name.Text = cmd:sub(1, 1):upper() .. cmd:sub(2)
            name.TextColor3 = Color3.fromRGB(235, 235, 238)
            name.TextSize = 12
            name.TextXAlignment = Enum.TextXAlignment.Left
            name.Parent = row
            local status = Instance.new("TextLabel")
            status.AnchorPoint = Vector2.new(1, 0)
            status.BackgroundTransparency = 1
            status.Position = UDim2.new(1, -9, 0, 0)
            status.Size = UDim2.new(0, 70, 1, 0)
            status.Font = Enum.Font.GothamBold
            status.Text = "READY"
            status.TextColor3 = READY_C
            status.TextSize = 11
            status.TextXAlignment = Enum.TextXAlignment.Right
            status.Parent = row
            cdLabels[cmd] = status
        end

        makeDraggable(cdFrame, header)

        task.spawn(function()
            while cdGui and cdGui.Parent do
                if cdFrame.Visible then
                    local sf
                    pcall(function()
                        sf = LP.PlayerGui.AdminPanel.AdminPanel.Content.ScrollingFrame
                    end)
                    for _, cmd in ipairs(CMDS) do
                        local s = cdLabels[cmd]
                        local b = sf and sf:FindFirstChild(cmd)
                        local t = b and b:FindFirstChild("Timer")
                        if t and t:IsA("TextLabel") and t.Visible and t.Text ~= "" then
                            s.Text = t.Text
                            s.TextColor3 = CD_C
                        else
                            s.Text = "READY"
                            s.TextColor3 = READY_C
                        end
                    end
                end
                task.wait(0.3)
            end
        end)
    end

    controls["Command Cooldown"] = {
        Get = function() return cdOn end,
        Set = function(on)
            cdOn = on == true
            buildCooldownPanel()
            cdFrame.Visible = cdOn
            return true
        end,
    }

    ----------------------------------------------------------------------
    -- TOP BANNER (Smvll watermark style: logo, divider, name + FPS/ping)
    ----------------------------------------------------------------------
    local origBannerControl = controls["Show Banner"]
    local bannerOn = true
    if origBannerControl and type(origBannerControl.Get) == "function" then
        local ok, v = pcall(origBannerControl.Get)
        if ok then bannerOn = v ~= false end
    end

    local bannerGui = newScreenGui("OrvynBanner", 1000020)
    local wm = pill(bannerGui, 10)
    wm.Name = "Watermark"
    wm.Position = UDim2.fromOffset(12, 6)
    wm.Size = UDim2.new(0, 0, 0, 30)
    wm.AutomaticSize = Enum.AutomaticSize.X
    wm.Active = true

    local edge = Instance.new("Frame")
    edge.Name = "TopEdge"
    edge.Size = UDim2.new(1, -20, 0, 1)
    edge.Position = UDim2.fromOffset(10, 0)
    edge.BackgroundColor3 = Color3.new(1, 1, 1)
    edge.BackgroundTransparency = 0.7
    edge.BorderSizePixel = 0
    edge.ZIndex = 3
    edge.Parent = wm
    local edgeGrad = Instance.new("UIGradient")
    edgeGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5, 0),
        NumberSequenceKeypoint.new(1, 1),
    })
    edgeGrad.Parent = edge

    local wmRow = Instance.new("Frame")
    wmRow.Name = "Row"
    wmRow.Size = UDim2.new(0, 0, 1, 0)
    wmRow.AutomaticSize = Enum.AutomaticSize.X
    wmRow.BackgroundTransparency = 1
    wmRow.ZIndex = 5
    wmRow.Parent = wm
    local wmPad = Instance.new("UIPadding")
    wmPad.PaddingLeft = UDim.new(0, 12)
    wmPad.PaddingRight = UDim.new(0, 14)
    wmPad.Parent = wmRow
    local wmList = Instance.new("UIListLayout")
    wmList.FillDirection = Enum.FillDirection.Horizontal
    wmList.VerticalAlignment = Enum.VerticalAlignment.Center
    wmList.SortOrder = Enum.SortOrder.LayoutOrder
    wmList.Padding = UDim.new(0, 5)
    wmList.Parent = wmRow

    local logo = Instance.new("ImageLabel")
    logo.Name = "Logo"
    logo.LayoutOrder = 1
    logo.Size = UDim2.fromOffset(22, 22)
    logo.BackgroundTransparency = 1
    logo.Image = "rbxassetid://125818768248369"
    logo.ScaleType = Enum.ScaleType.Fit
    logo.ZIndex = 6
    logo.Parent = wmRow
    Instance.new("UICorner", logo).CornerRadius = UDim.new(0, 5)

    local div = Instance.new("Frame")
    div.Name = "Divider"
    div.LayoutOrder = 2
    div.Size = UDim2.fromOffset(1, 22)
    div.BackgroundColor3 = Color3.new(1, 1, 1)
    div.BackgroundTransparency = 0.6
    div.BorderSizePixel = 0
    div.ZIndex = 6
    div.Parent = wmRow

    local col = Instance.new("Frame")
    col.Name = "Col"
    col.LayoutOrder = 3
    col.Size = UDim2.new(0, 0, 0, 26)
    col.AutomaticSize = Enum.AutomaticSize.X
    col.BackgroundTransparency = 1
    col.ZIndex = 5
    col.Parent = wmRow
    local colList = Instance.new("UIListLayout")
    colList.FillDirection = Enum.FillDirection.Vertical
    colList.SortOrder = Enum.SortOrder.LayoutOrder
    colList.Parent = col

    local wmTop = Instance.new("TextLabel")
    wmTop.Name = "Top"
    wmTop.LayoutOrder = 1
    wmTop.Size = UDim2.new(0, 0, 0, 15)
    wmTop.AutomaticSize = Enum.AutomaticSize.X
    wmTop.BackgroundTransparency = 1
    wmTop.Font = Enum.Font.GothamBold
    wmTop.RichText = true
    wmTop.TextColor3 = Color3.new(1, 1, 1)
    wmTop.TextSize = 13
    wmTop.TextXAlignment = Enum.TextXAlignment.Left
    wmTop.ZIndex = 6
    wmTop.Parent = col

    local wmHandle = Instance.new("TextLabel")
    wmHandle.Name = "Handle"
    wmHandle.LayoutOrder = 2
    wmHandle.Size = UDim2.new(0, 0, 0, 11)
    wmHandle.AutomaticSize = Enum.AutomaticSize.X
    wmHandle.BackgroundTransparency = 1
    wmHandle.Font = Enum.Font.GothamBold
    wmHandle.Text = "@orvyn"
    wmHandle.TextColor3 = Color3.fromRGB(172, 172, 182)
    wmHandle.TextSize = 10
    wmHandle.TextXAlignment = Enum.TextXAlignment.Left
    wmHandle.ZIndex = 6
    wmHandle.Parent = col

    local function setBannerText(fps, ping)
        wmTop.Text = string.format(
            'Orvyn <font color="#B9B9C2">Hub</font>    <font color="#E2E2E8">%d</font> <font color="#9C9CA4">FPS</font><font color="#6E6E76">  ·  </font><font color="#E2E2E8">%d</font> <font color="#9C9CA4">ms</font>',
            fps, ping)
    end
    setBannerText(0, 0)
    makeDraggable(wm, wm)

    task.spawn(function()
        local frames, t0 = 0, os.clock()
        local conn = RunService.RenderStepped:Connect(function() frames += 1 end)
        while wmTop.Parent do
            task.wait(0.5)
            local now = os.clock()
            local fps = math.floor(frames / math.max(now - t0, 0.001) + 0.5)
            frames, t0 = 0, now
            local ping = 0
            pcall(function()
                ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
            end)
            setBannerText(fps, ping)
        end
        conn:Disconnect()
    end)

    bannerGui.Enabled = bannerOn
    controls["Show Banner"] = {
        Get = function() return bannerOn end,
        Set = function(on)
            bannerOn = on == true
            bannerGui.Enabled = bannerOn
            if origBannerControl and type(origBannerControl.Set) == "function" then
                pcall(origBannerControl.Set, bannerOn)
            end
            return true
        end,
    }
end)()

-- Wire Orvyn rows to Orbit's actual feature callbacks.
-- Only exact or clearly equivalent controls are mapped; unrelated controls stay local.
local orbitFeatureByLabel = {
    ["Bypass Ragdoll"] = "Bypass Ragdoll",
    ["Anti Ragdoll"] = "Anti Ragdoll",
    ["Auto Block"] = "Auto Block",
    ["Reset On Balloon"] = "Reset On Balloon",
    ["Auto Giant Potion"] = "Auto Giant",
    ["Auto Return Base"] = "Auto Return Base",
    ["ESP AP"] = "AP ESP",
    ["Anti All Effects"] = "Anti Effect",
    ["Anti Bee"] = "Anti Bee",
    ["Auto Grab"] = "Auto Grab",
    ["Intruder Alert"] = "Intruder Alert",
    ["Command Cooldown"] = "Command Cooldown",
    ["ESP Backpack"] = "Backpack ESP",
    ["Brainrot Highlight"] = "Brainrot Highlight",
    ["Auto Select Brainrot"] = "Auto Select Brainrot",
    ["Quick Admin"] = "Quick AP",
    ["Aimbot"] = "Aimbot",
    ["Show Drop"] = "DROP BRAINROT",
    ["ESP Timer"] = "ESP Base",
    ["Anti Gummy"] = "Anti Gummy",
    ["Anti Steal"] = "Anti Steal",
    ["Auto Destroy Turrets"] = "Auto Destroy Turrets",
    ["ESP Best"] = "ESP Best",
    ["Show Banner"] = "Show Banner",
    ["Floating Buttons"] = "Floating Buttons",
}

local function getRowTitle(row)
    if not row then return nil end
    for _, child in ipairs(row:GetChildren()) do
        if child:IsA("TextLabel") then
            return child.Text
        end
    end
    return nil
end

local function getOrbitBridgeForSwitch(button)
    local row = button and button.Parent
    local title = getRowTitle(row)
    local backendName = title and orbitFeatureByLabel[title]
    local controls = _G.OrvynOrbitControls
    if backendName and type(controls) == "table" then
        return controls[backendName], backendName
    end
    return nil, nil
end

local connectedCount = 0
for _, backendName in pairs(orbitFeatureByLabel) do
    if _G.OrvynOrbitControls and _G.OrvynOrbitControls[backendName] then
        connectedCount += 1
    end
end
gui:SetAttribute("OrbitFeaturesConnected", connectedCount)

local switchTweens = {}
local function tweenSwitch(instance, duration, properties)
    if not instance then return end
    local previous = switchTweens[instance]
    if previous then pcall(function() previous:Cancel() end) end
    local tween = TweenService:Create(
        instance,
        TweenInfo.new(duration, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
        properties
    )
    switchTweens[instance] = tween
    tween:Play()
end

local function setSwitch(button, enabled, instant)
    button:SetAttribute("Enabled", enabled)
    local knob = button:FindFirstChildWhichIsA("Frame")
    local duration = instant and 0 or 0.22
    if knob then
        knob.AnchorPoint = Vector2.new(0, 0.5)
        tweenSwitch(knob, duration, {
            Position = enabled and UDim2.new(1, -15, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
            BackgroundColor3 = enabled and Color3.fromRGB(14, 14, 16) or Color3.fromRGB(150, 150, 158)
        })
    end

    -- A crisp monochrome track with a subtle animated border replaces the old neon gradient.
    local gradient = button:FindFirstChildOfClass("UIGradient")
    if gradient then gradient.Enabled = false end
    button.BackgroundColor3 = enabled and _G.OrvynTheme.accent or Color3.fromRGB(34, 34, 38)

    local stroke = button:FindFirstChild("OrvynToggleStroke")
    if not stroke then
        stroke = Instance.new("UIStroke")
        stroke.Name = "OrvynToggleStroke"
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        stroke.Thickness = 1
        stroke.Color = Color3.fromRGB(150, 150, 155)
        stroke.Transparency = 0.45
        stroke.Parent = button
    end
    tweenSwitch(stroke, duration, {
        Color = enabled and _G.OrvynTheme.accentHi or Color3.fromRGB(84, 84, 92),
        Transparency = enabled and 0.1 or 0.45,
        Thickness = enabled and 1.35 or 1
    })
end

for _, obj in ipairs(gui:GetDescendants()) do
    if obj:IsA("TextButton") and obj ~= G.MinimizeBtn
    and obj ~= G.AnimalsTab and obj ~= G.SettingsTab
    and not obj.Name:match("^Chip") and obj ~= G.ResizeGrip then
        local parent = obj.Parent
        local isSwitch = parent and parent:IsA("Frame")
            and (parent.Name:match("Row$") or parent.Name:match("ROW$"))
        if isSwitch and obj.Size.X.Offset <= 40 then
            local orbitBridge, orbitFeatureName = getOrbitBridgeForSwitch(obj)
            local initialEnabled = false
            if orbitBridge and type(orbitBridge.Get) == "function" then
                local ok, value = pcall(orbitBridge.Get)
                if ok then initialEnabled = value == true end
            end
            setSwitch(obj, initialEnabled, true)
            obj.Activated:Connect(function()
                local enabled = not obj:GetAttribute("Enabled")
                setSwitch(obj, enabled)

                if obj == G.TextButton_16 then
                    setFPSBoost(enabled)
                end

                if orbitBridge and type(orbitBridge.Set) == "function" then
                    local ok, result = pcall(orbitBridge.Set, enabled)
                    if not ok or result == false then
                        setSwitch(obj, not enabled)
                    else
                        -- Keep duplicate Orvyn rows (for example Auto Block) in sync.
                        for _, other in ipairs(gui:GetDescendants()) do
                            if other:IsA("TextButton") and other ~= obj
                            and other.Parent and other.Parent:IsA("Frame") then
                                local otherBridge, otherName = getOrbitBridgeForSwitch(other)
                                if otherName == orbitFeatureName then
                                    setSwitch(other, enabled)
                                end
                            end
                        end
                    end
                end
            end)
        end
    end
end

-- Make remaining buttons respond visually and publish a click event.
-- Feature actions can connect to gui:GetAttributeChangedSignal("LastClickedControl").
for _, obj in ipairs(gui:GetDescendants()) do
    if obj:IsA("TextButton") and obj ~= G.MinimizeBtn
    and obj ~= G.AnimalsTab and obj ~= G.SettingsTab
    and not obj.Name:match("^Chip") and obj ~= G.ResizeGrip then
        if not obj:GetAttribute("InteractionBound") then
            obj:SetAttribute("InteractionBound", true)
            if not obj:GetAttribute("Enabled") then
                obj.Activated:Connect(function()
                    gui:SetAttribute("LastClickedControl", obj.Name)
                end)
            end
        end
    end
end

-- Resize from the bottom-left grip.
do
    local resizing = false
    local resizeStart
    local originalSize
    G.ResizeGrip.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            resizing = true
            resizeStart = input.Position
            originalSize = main.Size
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if resizing and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - resizeStart
            local newWidth = math.clamp(originalSize.X.Offset - delta.X, 210, 420)
            local newHeight = math.clamp(originalSize.Y.Offset + delta.Y, 220, 600)
            main.Size = UDim2.new(originalSize.X.Scale, newWidth, originalSize.Y.Scale, newHeight)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            resizing = false
        end
    end)
end


-- Fixed black Orvyn appearance: no selectable themes or colored gradients.
for _, obj in ipairs(G.ClosestPlotAnimals_GUI:GetDescendants()) do
    if obj:IsA("UIGradient") then
        obj.Enabled = false
    elseif obj:IsA("Frame") or obj:IsA("ScrollingFrame") then
        if obj.Name == "MainFrame" or obj.Name == "Header" then
            obj.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
            obj.BackgroundTransparency = 0.05
        elseif obj.Name:find("Row") or obj.Name:find("Section") then
            obj.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
            obj.BackgroundTransparency = 0.08
        elseif obj.Name:find("Accent") or obj.Name:find("Pip") or obj.Name:find("Hover") then
            obj.BackgroundColor3 = Color3.fromRGB(105, 105, 105)
        end
    elseif obj:IsA("UIStroke") then
        obj.Color = Color3.fromRGB(65, 65, 65)
    elseif obj:IsA("TextButton") then
        if obj ~= G.MinimizeBtn and obj ~= G.AnimalsTab and obj ~= G.SettingsTab then
            obj.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
        end
    end
end
G.MainFrame.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
G.MainFrame.BackgroundTransparency = 0.05
G.Header.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
G.TextLabel.Text = "Orvyn PvP Hub"


--========================================================
-- ORVYN: BLACK ACCENTS, GUI TRANSPARENCY SLIDER AND PVP MODE
--========================================================

-- Remove remaining green/cyan accents and convert them to neutral grays.
local function neutralizeColor(color, role)
    if typeof(color) ~= "Color3" then return color end
    local r, g, b = color.R, color.G, color.B
    local isGreenish = g > r * 1.18 and g > b * 1.08 and g > 0.28
    if not isGreenish then return color end

    if role == "text" then
        return Color3.fromRGB(205, 205, 205)
    elseif role == "stroke" then
        return Color3.fromRGB(55, 55, 55)
    elseif role == "background" then
        return Color3.fromRGB(18, 18, 18)
    else
        return Color3.fromRGB(90, 90, 90)
    end
end

for _, obj in ipairs(gui:GetDescendants()) do
    if obj:IsA("GuiObject") then
        pcall(function()
            obj.BackgroundColor3 = neutralizeColor(obj.BackgroundColor3, "background")
        end)
        if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
            obj.TextColor3 = neutralizeColor(obj.TextColor3, "text")
        end
        if obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
            obj.ImageColor3 = neutralizeColor(obj.ImageColor3, "image")
        end
        pcall(function()
            obj.BorderColor3 = neutralizeColor(obj.BorderColor3, "stroke")
        end)
    elseif obj:IsA("UIStroke") then
        obj.Color = neutralizeColor(obj.Color, "stroke")
    end
end

-- GUI Transparency: apply the same opacity value to the main GUI AND the
-- animal cards, including cards that are parented into the window later.
local currentGuiTransparency = 55
local function applyTransparencyToObject(obj, alpha)
    if not obj or not obj:IsA("GuiObject") then return end
    local base = obj:GetAttribute("OrvynBaseBackgroundTransparency")
    if type(base) ~= "number" then
        base = obj.BackgroundTransparency
        obj:SetAttribute("OrvynBaseBackgroundTransparency", base)
    end
    obj.BackgroundTransparency = base + (1 - base) * alpha
end

local function applyGuiTransparency(percent)
    percent = math.clamp(tonumber(percent) or 55, 0, 100)
    currentGuiTransparency = percent
    local alpha = percent / 100
    for _, obj in ipairs(gui:GetDescendants()) do
        applyTransparencyToObject(obj, alpha)
    end
    G.TextBox.Text = tostring(math.floor(percent + 0.5))
    G.Fill.Size = UDim2.new(alpha, 0, 1, 0)
    G.Knob.Position = UDim2.new(alpha, 0, 0.5, 0)
    gui:SetAttribute("GuiTransparency", percent)
end

-- Brainrot cards are built in a separate ScreenGui first, then moved under
-- Orvyn. DescendantAdded keeps their backgrounds synchronized after that move.
gui.DescendantAdded:Connect(function(obj)
    if obj:IsA("GuiObject") then
        task.defer(function()
            if obj.Parent then
                applyTransparencyToObject(obj, currentGuiTransparency / 100)
            end
        end)
    end
end)

local function setTransparencyFromX(screenX)
    local left = G.Track.AbsolutePosition.X
    local width = math.max(G.Track.AbsoluteSize.X, 1)
    local percent = math.clamp((screenX - left) / width, 0, 1) * 100
    applyGuiTransparency(percent)
end

local transparencyDragging = false
G.SliderHitArea.Active = true
G.SliderHitArea.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        transparencyDragging = true
        setTransparencyFromX(input.Position.X)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if transparencyDragging and
    (input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch) then
        setTransparencyFromX(input.Position.X)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        transparencyDragging = false
    end
end)

G.TextBox.FocusLost:Connect(function()
    local value = tonumber(G.TextBox.Text)
    if value then
        applyGuiTransparency(value)
    else
        applyGuiTransparency(gui:GetAttribute("GuiTransparency") or 55)
    end
end)

applyGuiTransparency(55)

-- PvP Mode swaps the two bottom action labels:
-- Flash mode = Flash / Block; Clone mode = Clone / Put Clone.
local currentPvPMode = "Clone"

local function setPvPMode(mode)
    currentPvPMode = mode
    local flashMode = mode == "Flash"

    G.FlashBtn.Text = flashMode and "Flash" or "Clone"
    G.BlockBtn.Text = flashMode and "Block" or "Put Clone"

    G.FlashModeButton.BackgroundColor3 =
        flashMode and Color3.fromRGB(65, 65, 65) or Color3.fromRGB(28, 28, 28)
    G.CloneModeButton.BackgroundColor3 =
        flashMode and Color3.fromRGB(28, 28, 28) or Color3.fromRGB(65, 65, 65)

    G.FlashModeButton.TextColor3 =
        flashMode and Color3.fromRGB(245, 245, 245) or Color3.fromRGB(145, 145, 145)
    G.CloneModeButton.TextColor3 =
        flashMode and Color3.fromRGB(145, 145, 145) or Color3.fromRGB(245, 245, 245)

    gui:SetAttribute("PvPMode", mode)
end

G.FlashModeButton.Activated:Connect(function()
    setPvPMode("Flash")
end)

G.CloneModeButton.Activated:Connect(function()
    setPvPMode("Clone")
end)

setPvPMode("Clone")

-- Add every remaining Orbit feature as a native Orvyn Settings row.
-- The Orbit settings window itself stays disabled; only these Orvyn controls are visible.
do
    local extraOrbitFeatures = {
        {"Auto Return Base", "Return to your base after a steal"},
        {"Brainrot Highlight", "Highlight brainrots in the world"},
        {"Auto Select Brainrot", "Restore your previous brainrot selection"},
        {"Anti Gummy", "Remove the gummy movement effect"},
        {"Anti Steal", "React when a player attempts to steal"},
        {"Auto Destroy Turrets", "Automatically handle enemy turrets"},
        {"ESP Best", "Highlight the best brainrot in this server"},
    }

    local nextOrder = 1000
    for _, child in ipairs(G.SettingsFrame:GetChildren()) do
        if child:IsA("GuiObject") then
            nextOrder = math.max(nextOrder, (child.LayoutOrder or 0) + 1)
        end
    end

    local function createNativeOrbitRow(title, description, order)
        local row = Instance.new("Frame")
        row.Name = "ORVYN_" .. title:gsub("[^%w]", "_") .. "Row"
        row.Size = UDim2.new(1, 0, 0, 36)
        row.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
        row.BackgroundTransparency = 0.04
        row.BorderSizePixel = 0
        row.LayoutOrder = order
        row.Parent = G.SettingsFrame

        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 8)
        corner.Parent = row

        local stroke = Instance.new("UIStroke")
        stroke.Color = Color3.fromRGB(65, 65, 65)
        stroke.Thickness = 1
        stroke.Transparency = 0.35
        stroke.Parent = row

        local titleLabel = Instance.new("TextLabel")
        titleLabel.Name = "FeatureTitle"
        titleLabel.BackgroundTransparency = 1
        titleLabel.Position = UDim2.new(0, 10, 0, 0)
        titleLabel.Size = UDim2.new(1, -64, 1, 0)
        titleLabel.Font = Enum.Font.GothamBold
        titleLabel.Text = title
        titleLabel.TextColor3 = Color3.fromRGB(235, 235, 238)
        titleLabel.TextSize = 13
        titleLabel.TextXAlignment = Enum.TextXAlignment.Left
        titleLabel.Parent = row


        local switch = Instance.new("TextButton")
        switch.Name = "FeatureSwitch"
        switch.AnchorPoint = Vector2.new(1, 0.5)
        switch.Position = UDim2.new(1, -9, 0.5, 0)
        switch.Size = UDim2.fromOffset(34, 18)
        switch.BackgroundColor3 = Color3.fromRGB(55, 55, 60)
        switch.BorderSizePixel = 0
        switch.Text = ""
        switch.AutoButtonColor = false
        switch.Parent = row
        local switchCorner = Instance.new("UICorner")
        switchCorner.CornerRadius = UDim.new(1, 0)
        switchCorner.Parent = switch

        local knob = Instance.new("Frame")
        knob.Name = "Knob"
        knob.AnchorPoint = Vector2.new(0, 0.5)
        knob.Position = UDim2.new(0, 3, 0.5, 0)
        knob.Size = UDim2.fromOffset(12, 12)
        knob.BackgroundColor3 = Color3.fromRGB(205, 205, 210)
        knob.BorderSizePixel = 0
        knob.Parent = switch
        local knobCorner = Instance.new("UICorner")
        knobCorner.CornerRadius = UDim.new(1, 0)
        knobCorner.Parent = knob

        local bridge = _G.OrvynOrbitControls and _G.OrvynOrbitControls[orbitFeatureByLabel[title]]
        local initial = false
        if bridge and type(bridge.Get) == "function" then
            local ok, value = pcall(bridge.Get)
            if ok then initial = value == true end
        end
        setSwitch(switch, initial, true)

        switch.Activated:Connect(function()
            local enabled = not (switch:GetAttribute("Enabled") == true)
            setSwitch(switch, enabled)
            if bridge and type(bridge.Set) == "function" then
                local ok, result = pcall(bridge.Set, enabled)
                if not ok or result == false then
                    setSwitch(switch, not enabled)
                    warn("[Orvyn] Could not update " .. title)
                end
            else
                setSwitch(switch, not enabled)
                warn("[Orvyn] Missing feature callback: " .. title)
            end
        end)
    end

    for index, feature in ipairs(extraOrbitFeatures) do
        createNativeOrbitRow(feature[1], feature[2], nextOrder + index)
    end

    -- Rows that sit next to their neighbours: cloned from the Quick Admin row so
    -- they look identical to the original Orvyn rows.
    local function createClonedRow(title, order)
        local template = G.QUICK_ADMINRow
        if not template then return end
        local row = template:Clone()
        row.Name = "ORVYN_" .. title:gsub("[^%w]", "_") .. "Row"
        row.LayoutOrder = order
        local label = row:FindFirstChildOfClass("TextLabel")
        if label then label.Text = title end
        local switch
        for _, child in ipairs(row:GetChildren()) do
            if child:IsA("TextButton") then switch = child break end
        end
        row.Parent = G.SettingsFrame
        if not switch then return end

        local bridge = _G.OrvynOrbitControls and _G.OrvynOrbitControls[orbitFeatureByLabel[title]]
        local initial = false
        if bridge and type(bridge.Get) == "function" then
            local ok, value = pcall(bridge.Get)
            if ok then initial = value == true end
        end
        setSwitch(switch, initial, true)
        switch.Activated:Connect(function()
            local enabled = not (switch:GetAttribute("Enabled") == true)
            setSwitch(switch, enabled)
            if bridge and type(bridge.Set) == "function" then
                local ok, result = pcall(bridge.Set, enabled)
                if not ok or result == false then
                    setSwitch(switch, not enabled)
                    warn("[Orvyn] Could not update " .. title)
                end
            else
                setSwitch(switch, not enabled)
                warn("[Orvyn] Missing feature callback: " .. title)
            end
        end)
    end

    createClonedRow("Auto Grab", 132)          -- visible toggle for the Auto Grab bar
    createClonedRow("Intruder Alert", 111)     -- right below Auto Laser (110)
    createClonedRow("Command Cooldown", 134)   -- right below Quick Admin (133)
    createClonedRow("Anti Bee", 136)           -- right below Anti All Effects (135)
    createClonedRow("Show Banner", 188)        -- with the other "Show ..." rows
end



--========================================================
-- ORVYN FLOATING CONTROLS: SHOW ALLOW / LEAVE-KICK / SWAP CLONE /
-- INFINITY JUMP / CARPET SPEED / RAGDOLL TECH
-- Each Settings switch controls the visibility of its matching
-- compact floating control. Buttons publish a click attribute for
-- the owning game logic to handle; no unverified game action is run.
--========================================================
do
    local Players = game:GetService("Players")
    local UserInputService = game:GetService("UserInputService")
    local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

    local floatingGui = Instance.new("ScreenGui")
    floatingGui.Name = "OrvynFloatingControls"
    floatingGui.ResetOnSpawn = false
    floatingGui.DisplayOrder = 2147483641
    floatingGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    parentIntentGui(floatingGui)

    local controlSpecs = {
        {label = "Allow", setting = "Show Allow", order = 1},
        {label = "Leave/Kick", setting = "Show Leave/Kick", order = 2},
        {label = "Swap Clone", setting = "Show Swap Clone", order = 3},
        {label = "Infinity Jump", setting = "Show Infinity Jump", order = 4},
        {label = "Carpet Speed", setting = "Show Carpet Speed", order = 5},
        {label = "Ragdoll Tech", setting = "Show Ragdoll Tech", order = 6},
    }

    local function findSettingSwitch(settingName)
        for _, row in ipairs(G.SettingsFrame:GetChildren()) do
            if row:IsA("Frame") and row.Name:match("Row$") then
                local title
                for _, child in ipairs(row:GetChildren()) do
                    if child:IsA("TextLabel") then
                        title = child.Text
                        break
                    end
                end
                if title == settingName then
                    for _, child in ipairs(row:GetChildren()) do
                        if child:IsA("TextButton") and child.Size.X.Offset <= 40 then
                            return child
                        end
                    end
                end
            end
        end
        return nil
    end

    local function makeFloatingControl(spec)
        -- Match the actual Orvyn Drop button (SertyDropButton proportions/style).
        local frame = Instance.new("Frame")
        frame.Name = "Orvyn" .. spec.label:gsub("[^%w]", "") .. "Control"
        -- Keep the whole stack inside the screen on phones and desktops.
        -- Right-aligned and vertically centered instead of using an off-screen offset.
        frame.AnchorPoint = Vector2.new(1, 0.5)
        frame.BackgroundTransparency = 1
        frame.BorderSizePixel = 0
        frame.Position = UDim2.new(1, -10, 0.5, ((spec.order - 3.5) * 24))
        frame.Size = UDim2.fromOffset(156, 28)
        frame.Active = true
        frame.Visible = false
        frame.Parent = floatingGui

        local scale = Instance.new("UIScale")
        scale.Scale = 0.6277333498
        scale:SetAttribute("ScaleKey", spec.label:gsub("%W", ""))
        scale.Parent = frame

        local action = Instance.new("TextButton")
        action.Name = "ActionButton"
        action.BackgroundColor3 = _G.OrvynTheme.bg1
        action.BackgroundTransparency = 0.06
        action.BorderSizePixel = 0
        action.Position = UDim2.fromOffset(26, 0)
        action.Size = UDim2.new(1, -26, 1, 0)
        action.Active = true
        action.AutoButtonColor = false
        action.Font = Enum.Font.GothamBold
        action.Text = spec.label
        action.TextColor3 = _G.OrvynTheme.text
        action.TextSize = 11
        action.TextStrokeTransparency = 0.7
        action.TextTruncate = Enum.TextTruncate.AtEnd
        action.Parent = frame
        local actionCorner = Instance.new("UICorner")
        actionCorner.CornerRadius = UDim.new(0, 8)
        actionCorner.Parent = action
        local actionStroke = Instance.new("UIStroke")
        actionStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        actionStroke.Color = _G.OrvynTheme.accent
        actionStroke.Transparency = 0.4
        actionStroke.Thickness = 1
        actionStroke.Parent = action

        -- ON / OFF indicator
        action.TextXAlignment = Enum.TextXAlignment.Left
        local actionPadding = Instance.new("UIPadding")
        actionPadding.PaddingLeft = UDim.new(0, 9)
        actionPadding.PaddingRight = UDim.new(0, 40)
        actionPadding.Parent = action
        local pill = Instance.new("TextLabel")
        pill.Name = "StatePill"
        pill.AnchorPoint = Vector2.new(1, 0.5)
        pill.Position = UDim2.new(1, -5, 0.5, 0)
        pill.Size = UDim2.fromOffset(30, 16)
        pill.BorderSizePixel = 0
        pill.Font = Enum.Font.GothamBold
        pill.TextSize = 9
        pill.ZIndex = 3
        pill.Parent = action
        local pillCorner = Instance.new("UICorner")
        pillCorner.CornerRadius = UDim.new(1, 0)
        pillCorner.Parent = pill
        local function paintState(on)
            pill.Text = on and "ON" or "OFF"
            pill.BackgroundColor3 = on and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(34, 34, 38)
            pill.TextColor3 = on and Color3.fromRGB(8, 8, 10) or Color3.fromRGB(140, 140, 150)
            actionStroke.Color = on and Color3.fromRGB(255, 255, 255) or _G.OrvynTheme.stroke
            actionStroke.Transparency = on and 0.05 or 0.45
        end
        frame:SetAttribute("StateOn", false)
        paintState(false)
        frame:GetAttributeChangedSignal("StateOn"):Connect(function()
            paintState(frame:GetAttribute("StateOn") == true)
        end)

        local lock = Instance.new("TextButton")
        lock.Name = "LockBtn"
        lock.AnchorPoint = Vector2.new(0, 0.5)
        lock.BackgroundColor3 = _G.OrvynTheme.bg3
        lock.BackgroundTransparency = 0.45
        lock.BorderSizePixel = 0
        lock.Position = UDim2.new(0, 2, 0.5, 0)
        lock.Size = UDim2.fromOffset(20, 20)
        lock.AutoButtonColor = false
        lock.Font = Enum.Font.GothamBold
        lock.Text = "🔓"
        lock.TextColor3 = Color3.fromRGB(225, 225, 230)
        lock.TextSize = 11
        lock.Parent = frame
        local lockCorner = Instance.new("UICorner")
        lockCorner.CornerRadius = UDim.new(0, 6)
        lockCorner.Parent = lock

        local grip = Instance.new("TextButton")
        grip.Name = "SertyResizeGrip"
        grip.AnchorPoint = Vector2.new(1, 1)
        grip.BackgroundTransparency = 1
        grip.BorderSizePixel = 0
        grip.Position = UDim2.new(1, 0, 1, 0)
        grip.Size = UDim2.fromOffset(14, 14)
        grip.ZIndex = 50
        grip.AutoButtonColor = false
        grip.Text = ""
        grip.Parent = frame
        for index, lineSpec in ipairs({
            {Position = UDim2.new(1, -4, 1, -4), Width = 2},
            {Position = UDim2.new(1, -7, 1, -7), Width = 5},
            {Position = UDim2.new(1, -9, 1, -9), Width = 7},
        }) do
            local line = Instance.new("Frame")
            line.Name = "GripLine" .. index
            line.AnchorPoint = Vector2.new(0.5, 0.5)
            line.BackgroundColor3 = Color3.fromRGB(135, 135, 140)
            line.BackgroundTransparency = 0.25
            line.BorderSizePixel = 0
            line.Position = lineSpec.Position
            line.Rotation = -45
            line.Size = UDim2.fromOffset(lineSpec.Width, 1)
            line.ZIndex = 51
            line.Parent = grip
            local lineCorner = Instance.new("UICorner")
            lineCorner.CornerRadius = UDim.new(0, 2)
            lineCorner.Parent = line
        end

        local locked = false
        lock.Activated:Connect(function()
            locked = not locked
            lock.Text = locked and "🔒" or "🔓"
            lock.TextColor3 = locked and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(225, 225, 230)
            frame:SetAttribute("Locked", locked)
        end)

        local dragging, resizing = false, false
        local inputStart, startPosition, originalSize
        action.InputBegan:Connect(function(input)
            if locked then return end
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                inputStart = input.Position
                startPosition = frame.Position
            end
        end)
        grip.InputBegan:Connect(function(input)
            if locked then return end
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                resizing = true
                inputStart = input.Position
                originalSize = frame.Size
            end
        end)
        UserInputService.InputChanged:Connect(function(input)
            if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
            if dragging then
                local delta = input.Position - inputStart
                frame.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X, startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
            elseif resizing then
                local delta = input.Position - inputStart
                frame.Size = UDim2.fromOffset(math.clamp(originalSize.X.Offset + delta.X, 120, 280), math.clamp(originalSize.Y.Offset + delta.Y, 24, 60))
            end
        end)
        UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging, resizing = false, false
            end
        end)

        action.Activated:Connect(function()
            floatingGui:SetAttribute("LastClickedControl", spec.label)
            gui:SetAttribute("LastClickedFloatingControl", spec.label)
            -- One-shot actions light up ON while they are running.
            if spec.label ~= "Infinity Jump" and spec.label ~= "Carpet Speed" then
                frame:SetAttribute("StateOn", true)
                local token = (frame:GetAttribute("PulseToken") or 0) + 1
                frame:SetAttribute("PulseToken", token)
                task.delay(1.4, function()
                    if frame.Parent and frame:GetAttribute("PulseToken") == token then
                        frame:SetAttribute("StateOn", false)
                    end
                end)
            end
        end)
        return frame
    end

    for _, spec in ipairs(controlSpecs) do
        local floating = makeFloatingControl(spec)
        -- Real toggles mirror their feature state.
        local stateAttribute = (spec.label == "Infinity Jump" and "InfinityJumpEnabled")
            or (spec.label == "Carpet Speed" and "CarpetSpeedEnabled") or nil
        if stateAttribute then
            floating:SetAttribute("StateOn", gui:GetAttribute(stateAttribute) == true)
            gui:GetAttributeChangedSignal(stateAttribute):Connect(function()
                floating:SetAttribute("StateOn", gui:GetAttribute(stateAttribute) == true)
            end)
        end
        local switch = findSettingSwitch(spec.setting)
        if switch then
            local function syncVisibility()
                floating.Visible = switch:GetAttribute("Enabled") == true
            end
            syncVisibility()
            switch:GetAttributeChangedSignal("Enabled"):Connect(syncVisibility)
        else
            warn("[Orvyn] Could not find Settings switch: " .. spec.setting)
        end
    end
end


--==============================================================
-- ORVYN BLACK & WHITE THEME + SAFE TOAST NOTIFICATIONS
-- Added to the known-working original without changing its controls.
--==============================================================
pcall(function()
    local Players = game:GetService("Players")
    local TweenService = game:GetService("TweenService")
    local player = Players.LocalPlayer
    local playerGui = player:WaitForChild("PlayerGui")

    -- Screenshot-inspired monochrome layout styling.
    if G.MainFrame then
        G.MainFrame.Size = UDim2.new(0, 318, 0, 305)
        G.MainFrame.BackgroundColor3 = Color3.fromRGB(5, 5, 6)
        G.MainFrame.BackgroundTransparency = 0.04
    end
    if G.ActionDock then
        G.ActionDock.BackgroundColor3 = Color3.fromRGB(13, 13, 15)
        G.ActionDock.BackgroundTransparency = 0.08
        G.ActionDock.Position = UDim2.new(0, 8, 1, -112)
        G.ActionDock.Size = UDim2.new(1, -16, 0, 96)
    end
    if G.Actions then
        G.Actions.Position = UDim2.new(0, 6, 0, 7)
        G.Actions.Size = UDim2.new(1, -12, 0, 39)
    end
    for _, actionButton in ipairs({G.FlashBtn, G.BlockBtn, G.ResetBtn}) do
        if actionButton then
            actionButton.BackgroundColor3 = Color3.fromRGB(18, 18, 20)
            actionButton.BackgroundTransparency = 0.04
            actionButton.TextColor3 = Color3.fromRGB(250, 250, 252)
            actionButton.TextSize = 13
            actionButton.Size = UDim2.new(1/3, -5, 1, 0)
            local stroke = actionButton:FindFirstChildOfClass("UIStroke")
            if stroke then
                stroke.Color = Color3.fromRGB(220, 220, 225)
                stroke.Transparency = 0.22
                stroke.Thickness = 1
            end
        end
    end
    if G.Metrics then
        G.Metrics.BackgroundColor3 = Color3.fromRGB(17, 17, 19)
        G.Metrics.BackgroundTransparency = 0.04
        G.Metrics.Position = UDim2.new(0, 6, 0, 54)
        G.Metrics.Size = UDim2.new(1, -12, 0, 34)
    end
    for _, statusLabel in ipairs({G.FlashCoolLabel, G.PingLabel}) do
        if statusLabel then
            statusLabel.TextColor3 = Color3.fromRGB(240, 240, 244)
            statusLabel.TextSize = 11
        end
    end
    if G.FlashCoolLabel then
        G.FlashCoolLabel.Position = UDim2.new(0, 22, 0, 0)
        G.FlashCoolLabel.Size = UDim2.new(0.5, -27, 1, 0)
    end
    if G.PingLabel then
        G.PingLabel.Position = UDim2.new(0.5, 22, 0, 0)
        G.PingLabel.Size = UDim2.new(0.5, -29, 1, 0)
    end
    local statusDots = {}
    if G.Metrics then
        for index in ipairs({1, 2}) do
            local dot = Instance.new("Frame")
            dot.Name = index == 1 and "FlashStatusDot" or "PingStatusDot"
            dot.AnchorPoint = Vector2.new(0, 0.5)
            dot.Position = index == 1 and UDim2.new(0, 8, 0.5, 0) or UDim2.new(0.5, 8, 0.5, 0)
            dot.Size = UDim2.fromOffset(8, 8)
            dot.BackgroundColor3 = Color3.fromRGB(55, 220, 125)
            dot.BorderSizePixel = 0
            dot.ZIndex = 4
            dot.Parent = G.Metrics
            local dotCorner = Instance.new("UICorner")
            dotCorner.CornerRadius = UDim.new(1, 0)
            dotCorner.Parent = dot
            local glow = Instance.new("UIStroke")
            glow.Name = "PulseGlow"
            glow.Color = Color3.fromRGB(55, 220, 125)
            glow.Thickness = 1.5
            glow.Transparency = 0.35
            glow.Parent = dot
            statusDots[index] = {Dot = dot, Glow = glow}
        end
    end

    -- Both status lights pulse together. They turn red while a Flash/Clone
    -- tool reports an active cooldown, then return to green when ready.
    task.spawn(function()
        local pulseUp = true
        while G.Metrics and G.Metrics.Parent do
            local onCooldown = false
            local containers = {player.Character, player:FindFirstChildOfClass("Backpack")}
            for _, container in ipairs(containers) do
                if container then
                    for _, tool in ipairs(container:GetChildren()) do
                        if tool:IsA("Tool") then
                            local lowerName = string.lower(tool.Name)
                            local relevant = string.find(lowerName, "flash", 1, true) or string.find(lowerName, "clone", 1, true)
                            if relevant then
                                local remaining = tonumber(tool:GetAttribute("CooldownTime")) or tonumber(tool:GetAttribute("Cooldown")) or 0
                                if remaining > 0 or tool:GetAttribute("OnCooldown") == true or tool:GetAttribute("IsOnCooldown") == true or tool:GetAttribute("Ready") == false then
                                    onCooldown = true
                                    break
                                end
                            end
                        end
                    end
                end
                if onCooldown then break end
            end
            local color = onCooldown and Color3.fromRGB(242, 65, 72) or Color3.fromRGB(55, 220, 125)
            local glowColor = onCooldown and Color3.fromRGB(242, 65, 72) or Color3.fromRGB(55, 220, 125)
            for _, item in ipairs(statusDots) do
                if item.Dot and item.Dot.Parent then
                    item.Dot.BackgroundColor3 = color
                    item.Glow.Color = glowColor
                    local scale = pulseUp and 1.22 or 1
                    TweenService:Create(item.Dot, TweenInfo.new(0.48, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                        Size = UDim2.fromOffset(8 * scale, 8 * scale)
                    }):Play()
                    TweenService:Create(item.Glow, TweenInfo.new(0.48, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                        Transparency = pulseUp and 0.12 or 0.62,
                        Thickness = pulseUp and 2 or 1
                    }):Play()
                end
            end
            pulseUp = not pulseUp
            task.wait(0.5)
        end
    end)
    if G.Header then
        G.Header.BackgroundColor3 = Color3.fromRGB(16, 16, 18)
        G.Header.BackgroundTransparency = 0.02
    end

    -- Premium monochrome finish: rounded cards, crisp outlines and subtle hover feedback.
    if G.MainFrame then
        local shellCorner = G.MainFrame:FindFirstChildOfClass("UICorner")
        if shellCorner then shellCorner.CornerRadius = UDim.new(0, 13) end
    end
    for _, object in ipairs(G.MainFrame:GetDescendants()) do
        if object:IsA("Frame") and object.Visible and object.Name ~= "TimerTrack" then
            if object.BackgroundTransparency < 1 and object.Size.Y.Offset >= 24 then
                local c = object:FindFirstChildOfClass("UICorner")
                if c then c.CornerRadius = UDim.new(0, 8) end
                local s = object:FindFirstChildOfClass("UIStroke")
                if s then
                    s.Color = Color3.fromRGB(190, 190, 196)
                    s.Transparency = math.min(s.Transparency, 0.55)
                    s.Thickness = 1
                end
            end
        elseif object:IsA("TextButton") then
            object.AutoButtonColor = false
            if object.BackgroundTransparency < 1 then
                object.BackgroundColor3 = Color3.fromRGB(20, 20, 22)
                local c = object:FindFirstChildOfClass("UICorner")
                if c then c.CornerRadius = UDim.new(0, 8) end
                local s = object:FindFirstChildOfClass("UIStroke")
                if s then
                    s.Color = Color3.fromRGB(220, 220, 225)
                    s.Transparency = 0.35
                end
            end
        end
    end

    -- Minimal monochrome recolor: preserve the original layout and controls.
    if G.MainFrame then
        G.MainFrame.BackgroundColor3 = Color3.fromRGB(7, 7, 9)
        G.MainFrame.BackgroundTransparency = 0.035
        G.MainFrame.BorderSizePixel = 0
        local mainCorner = G.MainFrame:FindFirstChildOfClass("UICorner")
        if mainCorner then mainCorner.CornerRadius = UDim.new(0, 14) end
        local mainStroke = G.MainFrame:FindFirstChild("OrvynBWOutline")
        if mainStroke then
            mainStroke.Color = Color3.fromRGB(205, 205, 214)
            mainStroke.Thickness = 1.15
            mainStroke.Transparency = 0.22
        end
    end
    if G.Header then
        G.Header.BackgroundColor3 = Color3.fromRGB(17, 17, 20)
        G.Header.BackgroundTransparency = 0.025
        G.Header.BorderSizePixel = 0
        local headerCorner = G.Header:FindFirstChildOfClass("UICorner")
        if headerCorner then headerCorner.CornerRadius = UDim.new(0, 11) end
    end
    if G.TextLabel then
        G.TextLabel.Font = Enum.Font.GothamBold
        G.TextLabel.TextColor3 = Color3.fromRGB(248, 248, 252)
        G.TextLabel.TextSize = 15
    end
    for _, tabButton in ipairs({G.AnimalsTab, G.SettingsTab}) do
        if tabButton then
            tabButton.AutoButtonColor = false
            tabButton.Font = Enum.Font.GothamSemibold
            tabButton.TextColor3 = Color3.fromRGB(230, 230, 236)
            local tabCorner = tabButton:FindFirstChildOfClass("UICorner")
            if tabCorner then tabCorner.CornerRadius = UDim.new(0, 8) end
        end
    end

    local mainStroke = G.MainFrame and G.MainFrame:FindFirstChild("OrvynBWOutline")
    if G.MainFrame and not mainStroke then
        mainStroke = Instance.new("UIStroke")
        mainStroke.Name = "OrvynBWOutline"
        mainStroke.Color = Color3.fromRGB(235, 235, 238)
        mainStroke.Thickness = 1
        mainStroke.Transparency = 0.35
        mainStroke.Parent = G.MainFrame
    end

    local notifyGui = playerGui:FindFirstChild("OrvynToastNotifications")
    if not notifyGui then
        notifyGui = Instance.new("ScreenGui")
        notifyGui.Name = "OrvynToastNotifications"
        notifyGui.ResetOnSpawn = false
        notifyGui.IgnoreGuiInset = true
        notifyGui.DisplayOrder = 10000
        notifyGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        notifyGui.Parent = playerGui
    end

    -- small one-line toast
    local TextService = game:GetService("TextService")
    local TOAST_H, TOAST_GAP, TOAST_MARGIN, TOAST_MAX = 24, 5, 12, 4
    local activeToasts = {}
    local function toastY(index)
        return -TOAST_MARGIN - (index - 1) * (TOAST_H + TOAST_GAP)
    end
    local function reflowToasts()
        for index, toast in ipairs(activeToasts) do
            if toast and toast.Parent then
                TweenService:Create(toast, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    Position = UDim2.new(1, -TOAST_MARGIN, 1, toastY(index))
                }):Play()
            end
        end
    end

    local function removeToast(toast)
        for index, item in ipairs(activeToasts) do
            if item == toast then table.remove(activeToasts, index) break end
        end
        if toast and toast.Parent then toast:Destroy() end
        reflowToasts()
    end

    local function showOrvynNotification(message, duration)
        duration = math.clamp(tonumber(duration) or 1.8, 0.4, 2.2)
        local text = tostring(message or "Done")
        local okSize, textSize = pcall(function()
            return TextService:GetTextSize(text, 11, Enum.Font.GothamMedium, Vector2.new(240, 20))
        end)
        local width = math.clamp((okSize and textSize.X or #text * 6) + 34, 70, 280)

        while #activeToasts >= TOAST_MAX do
            removeToast(activeToasts[1])
        end

        local toast = Instance.new("Frame")
        toast.Name = "OrvynToast"
        toast.AnchorPoint = Vector2.new(1, 1)
        toast.Size = UDim2.fromOffset(width, TOAST_H)
        toast.BackgroundColor3 = _G.OrvynTheme.bg1
        toast.BackgroundTransparency = 0.06
        toast.BorderSizePixel = 0
        toast.ZIndex = 20
        toast.Parent = notifyGui
        table.insert(activeToasts, toast)
        local index = #activeToasts
        toast.Position = UDim2.new(1, width + 30, 1, toastY(index))

        Instance.new("UICorner", toast).CornerRadius = UDim.new(0, 8)
        local outline = Instance.new("UIStroke")
        outline.Color = _G.OrvynTheme.accent2
        outline.Thickness = 1
        outline.Transparency = 0.55
        outline.Parent = toast

        local dot = Instance.new("Frame")
        dot.Name = "Dot"
        dot.AnchorPoint = Vector2.new(0, 0.5)
        dot.Position = UDim2.new(0, 10, 0.5, 0)
        dot.Size = UDim2.fromOffset(5, 5)
        dot.BackgroundColor3 = _G.OrvynTheme.accent
        dot.BorderSizePixel = 0
        dot.ZIndex = 22
        dot.Parent = toast
        Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

        local label = Instance.new("TextLabel")
        label.Name = "Message"
        label.BackgroundTransparency = 1
        label.Position = UDim2.fromOffset(22, 0)
        label.Size = UDim2.new(1, -30, 1, 0)
        label.Font = Enum.Font.GothamMedium
        label.Text = text
        label.TextColor3 = _G.OrvynTheme.text
        label.TextSize = 11
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.TextTruncate = Enum.TextTruncate.AtEnd
        label.ZIndex = 22
        label.Parent = toast

        TweenService:Create(toast, TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            Position = UDim2.new(1, -TOAST_MARGIN, 1, toastY(index))
        }):Play()

        task.delay(duration, function()
            if not toast.Parent then return end
            local fadeInfo = TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            TweenService:Create(toast, fadeInfo, { BackgroundTransparency = 1, Position = toast.Position + UDim2.fromOffset(width + 30, 0) }):Play()
            TweenService:Create(outline, fadeInfo, { Transparency = 1 }):Play()
            TweenService:Create(dot, fadeInfo, { BackgroundTransparency = 1 }):Play()
            TweenService:Create(label, fadeInfo, { TextTransparency = 1 }):Play()
            task.delay(0.25, function() removeToast(toast) end)
        end)
    end

    G.Notify = showOrvynNotification
    showOrvynNotification("Orvyn ready", 1.6)

    -- Consistent tactile press animation for tabs, toggles and action buttons.
    local function addPressFeedback(button)
        if not button or not button:IsA("GuiButton") or button:GetAttribute("OrvynPressFX") then return end
        button:SetAttribute("OrvynPressFX", true)
        button.AutoButtonColor = false
        local scale = button:FindFirstChild("OrvynPressScale")
        if not scale then
            scale = Instance.new("UIScale")
            scale.Name = "OrvynPressScale"
            scale.Scale = 1
            scale.Parent = button
        end
        local pressInfo = TweenInfo.new(0.075, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local releaseInfo = TweenInfo.new(0.19, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        button.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                TweenService:Create(scale, pressInfo, {Scale = 0.94}):Play()
            end
        end)
        button.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                TweenService:Create(scale, releaseInfo, {Scale = 1}):Play()
            end
        end)
        button.Activated:Connect(function()
            TweenService:Create(scale, TweenInfo.new(0.1, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1.035}):Play()
            task.delay(0.1, function()
                if scale.Parent then TweenService:Create(scale, releaseInfo, {Scale = 1}):Play() end
            end)
        end)
    end

    if G.MainFrame then
        for _, object in ipairs(G.MainFrame:GetDescendants()) do
            if object:IsA("GuiButton") then addPressFeedback(object) end
        end
    end
    for _, button in ipairs({G.AnimalsTab, G.SettingsTab, G.FlashBtn, G.BlockBtn, G.ResetBtn}) do
        addPressFeedback(button)
    end

    -- Final pass: catch green text/accent colors that were created after the
    -- earlier theme conversion (including the embedded Animals cards).
    local function removeLeftoverGreen(root)
        if not root then return end
        for _, obj in ipairs(root:GetDescendants()) do
            if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
                local c = obj.TextColor3
                if c.G > c.R * 1.12 and c.G > c.B * 1.10 and c.G > 0.28 then
                    obj.TextColor3 = Color3.fromRGB(220, 220, 225)
                end
            elseif obj:IsA("UIStroke") then
                local c = obj.Color
                if c.G > c.R * 1.12 and c.G > c.B * 1.10 and c.G > 0.28 then
                    obj.Color = Color3.fromRGB(105, 105, 112)
                end
            elseif obj:IsA("GuiObject") and obj.Name ~= "FlashStatusDot" and obj.Name ~= "PingStatusDot" then
                local c = obj.BackgroundColor3
                if c.G > c.R * 1.12 and c.G > c.B * 1.10 and c.G > 0.28 then
                    obj.BackgroundColor3 = Color3.fromRGB(38, 38, 42)
                end
            end
        end
    end
    removeLeftoverGreen(G.ClosestPlotAnimals_GUI)
    local embedded = G.MainFrame and G.MainFrame:FindFirstChild("OrvynAnimalsBrainrotCards")
    removeLeftoverGreen(embedded)
    if G.ClosestPlotAnimals_GUI then
        G.ClosestPlotAnimals_GUI.DescendantAdded:Connect(function(obj)
            task.defer(function()
                if not obj.Parent then return end
                if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
                    local c = obj.TextColor3
                    if c.G > c.R * 1.12 and c.G > c.B * 1.10 and c.G > 0.28 then
                        obj.TextColor3 = Color3.fromRGB(220, 220, 225)
                    end
                end
            end)
        end)
    end

    -- ORVYN visual polish: consistent acrylic-purple surfaces, cleaner spacing,
    -- softer outlines and subtle hover feedback without changing control logic.
    do
        local palette = {
            base = Color3.fromRGB(15, 13, 21),
            panel = Color3.fromRGB(23, 19, 32),
            card = Color3.fromRGB(31, 25, 43),
            hover = Color3.fromRGB(48, 36, 65),
            accent = Color3.fromRGB(177, 119, 245),
            accentSoft = Color3.fromRGB(116, 79, 157),
            text = Color3.fromRGB(242, 239, 248),
            muted = Color3.fromRGB(166, 158, 180),
        }

        local function addRound(obj, radius)
            if not obj:FindFirstChildOfClass("UICorner") then
                local corner = Instance.new("UICorner")
                corner.CornerRadius = UDim.new(0, radius or 10)
                corner.Parent = obj
            end
        end

        local function addOutline(obj, color, transparency, thickness)
            local stroke = obj:FindFirstChildOfClass("UIStroke")
            if not stroke then
                stroke = Instance.new("UIStroke")
                stroke.Parent = obj
            end
            stroke.Color = color or palette.accentSoft
            stroke.Transparency = transparency or 0.48
            stroke.Thickness = thickness or 1
            stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        end

        if Frame2 and Frame2.Parent then
            addRound(Frame2, 20)
            addOutline(Frame2, palette.accent, 0.12, 1.5)
            for _, obj in ipairs(Frame2:GetDescendants()) do
                if obj:IsA("GuiButton") then
                    obj.AutoButtonColor = false
                    addRound(obj, 9)
                    local stroke = obj:FindFirstChildOfClass("UIStroke")
                    if stroke then
                        stroke.Color = palette.accentSoft
                        stroke.Transparency = 0.52
                        stroke.Thickness = 1
                    end
                    if not obj:GetAttribute("OrvynHoverFX") then
                        obj:SetAttribute("OrvynHoverFX", true)
                        local original = obj.BackgroundColor3
                        obj.MouseEnter:Connect(function()
                            if obj.Parent then
                                TweenService:Create(obj, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    BackgroundColor3 = palette.hover,
                                }):Play()
                            end
                        end)
                        obj.MouseLeave:Connect(function()
                            if obj.Parent then
                                TweenService:Create(obj, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    BackgroundColor3 = original,
                                }):Play()
                            end
                        end)
                    end
                elseif obj:IsA("TextLabel") then
                    if obj.TextSize >= 13 and obj.TextSize <= 18 then
                        obj.Font = Enum.Font.GothamMedium
                    end
                    if obj.TextColor3.G > obj.TextColor3.R * 1.12 and obj.TextColor3.G > obj.TextColor3.B * 1.10 then
                        obj.TextColor3 = palette.text
                    end
                elseif obj:IsA("Frame") then
                    local name = string.lower(obj.Name)
                    local isCard = string.find(name, "card", 1, true)
                        or string.find(name, "setting", 1, true)
                        or string.find(name, "panel", 1, true)
                        or string.find(name, "container", 1, true)
                    if isCard and obj.BackgroundTransparency < 1 then
                        addRound(obj, 11)
                        addOutline(obj, palette.accentSoft, 0.66, 1)
                    end
                end
            end
        end

        -- Keep the two status indicators visually identical; their existing
        -- ready/cooldown logic continues to control green/red and pulse state.
        for _, dotName in ipairs({"FlashStatusDot", "PingStatusDot"}) do
            local dot = Frame2 and Frame2:FindFirstChild(dotName, true)
            if dot and dot:IsA("GuiObject") then
                addRound(dot, 99)
                addOutline(dot, Color3.fromRGB(235, 235, 245), 0.68, 1)
            end
        end
    end

end)


--==============================================================
-- ORVYN FEATURE PATCH: NEAREST AUTO GRAB / CARPET SPEED / INFINITY JUMP
-- Uses the supplied Aurora reference behavior and the supplied route slots.
--==============================================================
do
    local Players = game:GetService("Players")
    local UserInputService = game:GetService("UserInputService")
    local RunService = game:GetService("RunService")
    local TweenService = game:GetService("TweenService")
    local player = Players.LocalPlayer

    -- Remove the three Settings entries requested earlier.
    for _, row in ipairs(G.SettingsFrame:GetChildren()) do
        if row:IsA("Frame") then
            local title
            for _, child in ipairs(row:GetChildren()) do
                if child:IsA("TextLabel") then
                    title = child.Text
                    break
                end
            end
            if title == "Defense Radius"
            or title == "DeliveryDefense ESP"
            or title == "Instant ProximityPrompt" then
                row:Destroy()
            end
        end
    end

    -- Auto Grab uses ONLY the prompt manually selected in the Animals page.
    -- It never calls SelectNearest and never changes the selected card.
    local autoGrabGeneration = 0
    local autoGrabBusy = false
    local function syncAutoGrab(enabled)
        autoGrabGeneration += 1
        local generation = autoGrabGeneration
        if not enabled then
            gui:SetAttribute("AutoGrabRunning", false)
            return
        end
        gui:SetAttribute("AutoGrabRunning", true)
        task.spawn(function()
            while generation == autoGrabGeneration and G.TextButton_28
                and G.TextButton_28:GetAttribute("Enabled") == true do
                local selectedPrompt = prompt
                local selectedSlot = slot
                if selectedPrompt and selectedPrompt.Parent and selectedPrompt.Enabled ~= false
                    and selectedSlot ~= nil and not autoGrabBusy and not flag10 and not flag9 then
                    autoGrabBusy = true
                    -- fn41 is the same proximity-prompt grab routine used by Flash.
                    pcall(fn41, selectedPrompt)
                    autoGrabBusy = false
                    task.wait(0.12)
                else
                    task.wait(0.18)
                end
            end
            if generation == autoGrabGeneration then
                gui:SetAttribute("AutoGrabRunning", false)
            end
        end)
    end
    if G.AUTO_GRABRow then
        G.AUTO_GRABRow.Visible = false
        G.AUTO_GRABRow.Size = UDim2.fromOffset(0, 0)
    end
    if G.TextButton_28 then
        G.TextButton_28.Visible = false
        G.TextButton_28:SetAttribute("Enabled", false)
    end
    -- Legacy Settings toggle is intentionally disabled; the floating panel
    -- below owns Auto Grab and starts automatically after manual selection.
    if G.TextButton_28 then
        G.TextButton_28:SetAttribute("Enabled", false)
        G.TextButton_28.Visible = false
        syncAutoGrab(false)
    end

    -- Shared switch renderer for the native Settings toggles and floating buttons.
    local function setNativeSwitch(button, enabled)
        if not button then return end
        button:SetAttribute("Enabled", enabled == true)
        local knob = button:FindFirstChildWhichIsA("Frame")
        if knob then
            TweenService:Create(knob, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Position = enabled and UDim2.new(1, -15, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
            }):Play()
        end
        button.BackgroundColor3 = enabled and _G.OrvynTheme.accent or Color3.fromRGB(34, 34, 38)
    end

    -- Infinity Jump: same mobile/keyboard JumpRequest behavior as Aurora.
    local infinityJumpEnabled = false
    local function setInfinityJump(enabled)
        infinityJumpEnabled = enabled == true
        setNativeSwitch(G.TextButton_31, infinityJumpEnabled)
        if G.TextButton_31 then
            G.TextButton_31:SetAttribute("Enabled", infinityJumpEnabled)
        end
        gui:SetAttribute("InfinityJumpEnabled", infinityJumpEnabled)
    end
    if G.TextButton_31 then
        setInfinityJump(G.TextButton_31:GetAttribute("Enabled") == true)
        G.TextButton_31:GetAttributeChangedSignal("Enabled"):Connect(function()
            setInfinityJump(G.TextButton_31:GetAttribute("Enabled") == true)
        end)
        G.TextButton_31.Activated:Connect(function()
            task.defer(function()
                setInfinityJump(G.TextButton_31:GetAttribute("Enabled") == true)
            end)
        end)
    end
    UserInputService.JumpRequest:Connect(function()
        if not infinityJumpEnabled then return end
        local character = player.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if root and humanoid and humanoid.Health > 0 then
            local velocity = root.AssemblyLinearVelocity
            root.AssemblyLinearVelocity = Vector3.new(velocity.X, 40, velocity.Z)
        end
    end)

    -- Carpet Speed: match Aurora's behavior and automatically hold the carpet.
    local carpetTools = {
        ["Flying Carpet"] = true,
        ["Magic Carpet"] = true,
        ["Cupid's Wings"] = true,
        ["Witch's Broom"] = true,
        ["Waverider"] = true,
        ["Santa's Sleigh"] = true,
        ["Carpet"] = true,
    }
    local carpetSpeed = math.clamp(tonumber(_G.FlashSpeed) or 200, 0, 500)
    local carpetSpeedEnabled = false
    local lastCarpetTool
    local watchedCarpetRoot
    local carpetChildAddedConnection
    local equipInProgress = false

    local function clearCarpetWatcher()
        if carpetChildAddedConnection then
            carpetChildAddedConnection:Disconnect()
            carpetChildAddedConnection = nil
        end
        watchedCarpetRoot = nil
    end

    local function findCarpetTool(character)
        if character then
            for _, child in ipairs(character:GetChildren()) do
                if child:IsA("Tool") and carpetTools[child.Name] then
                    return child
                end
            end
        end
        local backpack = player:FindFirstChildOfClass("Backpack")
        if backpack then
            for _, child in ipairs(backpack:GetChildren()) do
                if child:IsA("Tool") and carpetTools[child.Name] then
                    return child
                end
            end
        end
        return nil
    end

    local function setCarpetSpeed(enabled)
        carpetSpeedEnabled = enabled == true
        gui:SetAttribute("CarpetSpeedEnabled", carpetSpeedEnabled)
        if G.CarpetSpeedToggle then
            setNativeSwitch(G.CarpetSpeedToggle, carpetSpeedEnabled)
        end
        if not carpetSpeedEnabled then
            lastCarpetTool = nil
            clearCarpetWatcher()
            equipInProgress = false
        end
    end

    -- Settings row with enable switch and editable speed value (0-500).
    local carpetRow = Instance.new("Frame")
    carpetRow.Name = "ORVYN_CARPET_SPEEDRow"
    carpetRow.LayoutOrder = 187
    carpetRow.Size = UDim2.new(1, 0, 0, 38)
    carpetRow.BackgroundColor3 = Color3.fromRGB(18, 18, 20)
    carpetRow.BackgroundTransparency = 0.08
    carpetRow.BorderSizePixel = 0
    carpetRow.Parent = G.SettingsFrame
    local carpetCorner = Instance.new("UICorner")
    carpetCorner.CornerRadius = UDim.new(0, 8)
    carpetCorner.Parent = carpetRow
    local carpetStroke = Instance.new("UIStroke")
    carpetStroke.Color = Color3.fromRGB(65, 65, 70)
    carpetStroke.Transparency = 0.35
    carpetStroke.Parent = carpetRow
    local carpetTitle = Instance.new("TextLabel")
    carpetTitle.BackgroundTransparency = 1
    carpetTitle.Position = UDim2.fromOffset(7, 0)
    carpetTitle.Size = UDim2.new(1, -110, 1, 0)
    carpetTitle.Font = Enum.Font.GothamBold
    carpetTitle.Text = "Carpet Speed"
    carpetTitle.TextColor3 = Color3.fromRGB(235, 235, 240)
    carpetTitle.TextSize = 12
    carpetTitle.TextXAlignment = Enum.TextXAlignment.Left
    carpetTitle.Parent = carpetRow
    local speedBox = Instance.new("TextBox")
    speedBox.Name = "CarpetSpeedValue"
    speedBox.AnchorPoint = Vector2.new(1, 0.5)
    speedBox.Position = UDim2.new(1, -48, 0.5, 0)
    speedBox.Size = UDim2.fromOffset(38, 22)
    speedBox.BackgroundColor3 = Color3.fromRGB(38, 38, 42)
    speedBox.BorderSizePixel = 0
    speedBox.Font = Enum.Font.GothamMedium
    speedBox.Text = tostring(carpetSpeed)
    speedBox.TextColor3 = Color3.fromRGB(245, 245, 248)
    speedBox.TextSize = 10
    speedBox.ClearTextOnFocus = false
    speedBox.Parent = carpetRow
    local speedBoxCorner = Instance.new("UICorner")
    speedBoxCorner.CornerRadius = UDim.new(0, 5)
    speedBoxCorner.Parent = speedBox
    local carpetToggle = Instance.new("TextButton")
    carpetToggle.Name = "CarpetSpeedToggle"
    carpetToggle.AnchorPoint = Vector2.new(1, 0.5)
    carpetToggle.Position = UDim2.new(1, -6, 0.5, 0)
    carpetToggle.Size = UDim2.fromOffset(34, 18)
    carpetToggle.BackgroundColor3 = Color3.fromRGB(55, 55, 60)
    carpetToggle.BorderSizePixel = 0
    carpetToggle.Text = ""
    carpetToggle.AutoButtonColor = false
    carpetToggle.Parent = carpetRow
    local carpetToggleCorner = Instance.new("UICorner")
    carpetToggleCorner.CornerRadius = UDim.new(1, 0)
    carpetToggleCorner.Parent = carpetToggle
    local carpetKnob = Instance.new("Frame")
    carpetKnob.Name = "Knob"
    carpetKnob.AnchorPoint = Vector2.new(0, 0.5)
    carpetKnob.Position = UDim2.new(0, 3, 0.5, 0)
    carpetKnob.Size = UDim2.fromOffset(12, 12)
    carpetKnob.BackgroundColor3 = Color3.fromRGB(235, 235, 240)
    carpetKnob.BorderSizePixel = 0
    carpetKnob.Parent = carpetToggle
    local carpetKnobCorner = Instance.new("UICorner")
    carpetKnobCorner.CornerRadius = UDim.new(1, 0)
    carpetKnobCorner.Parent = carpetKnob
    G.CarpetSpeedToggle = carpetToggle
    carpetToggle.Activated:Connect(function()
        setCarpetSpeed(not carpetSpeedEnabled)
    end)
    speedBox.FocusLost:Connect(function()
        carpetSpeed = math.clamp(tonumber(speedBox.Text) or carpetSpeed, 0, 500)
        carpetSpeed = math.floor(carpetSpeed + 0.5)
        speedBox.Text = tostring(carpetSpeed)
        _G.FlashSpeed = math.clamp(carpetSpeed, 100, 1000)
    end)

    -- Floating Carpet Speed button and Infinity Jump button share their Settings state.
    local floatingGui = player:WaitForChild("PlayerGui"):FindFirstChild("OrvynFloatingControls")
    if not floatingGui then
        local coreGui = game:GetService("CoreGui")
        local robloxGui = coreGui:FindFirstChild("RobloxGui")
        floatingGui = (robloxGui and robloxGui:FindFirstChild("OrvynFloatingControls"))
            or coreGui:FindFirstChild("OrvynFloatingControls")
    end
    if floatingGui then
        local infinityFrame = floatingGui:FindFirstChild("OrvynInfinityJumpControl")
        local infinityButton = infinityFrame and infinityFrame:FindFirstChild("ActionButton")
        if infinityButton then
            infinityButton.Activated:Connect(function()
                setInfinityJump(not infinityJumpEnabled)
            end)
        end
        local carpetFrame = floatingGui:FindFirstChild("OrvynCarpetSpeedControl")
        local carpetButton = carpetFrame and carpetFrame:FindFirstChild("ActionButton")
        if carpetButton then
            carpetButton.Activated:Connect(function()
                setCarpetSpeed(not carpetSpeedEnabled)
            end)
        end
    end

    RunService.Heartbeat:Connect(function()
        if not carpetSpeedEnabled then
            if watchedCarpetRoot then clearCarpetWatcher() end
            return
        end
        -- Put Clone owns root velocity during its route; avoid competing
        -- movement controllers while its linear carpet-style motion is active.
        if gui:GetAttribute("PutCloneRunning") == true then return end
        local character = player.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if not root or not humanoid or humanoid.Health <= 0 then return end

        local tool = findCarpetTool(character)
        if not tool then return end
        if tool.Parent ~= character then
            if not equipInProgress then
                equipInProgress = true
                task.spawn(function()
                    pcall(function() humanoid:EquipTool(tool) end)
                    task.wait(0.12)
                    equipInProgress = false
                end)
            end
            return
        end
        equipInProgress = false

        if watchedCarpetRoot ~= root then
            clearCarpetWatcher()
            watchedCarpetRoot = root
            carpetChildAddedConnection = root.ChildAdded:Connect(function(child)
                if carpetSpeedEnabled and (child.Name == "FlightHold" or child.Name == "FlightPower" or child.Name == "FlightSpin") then
                    task.defer(function()
                        if child and child.Parent then pcall(function() child:Destroy() end) end
                    end)
                end
            end)
        end
        if tool ~= lastCarpetTool then
            lastCarpetTool = tool
            pcall(function() tool:Activate() end) -- activate once after it is in the hand
        end

        -- Aurora: remove flight movers, stop sit animation, then apply horizontal speed.
        for _, child in ipairs(root:GetChildren()) do
            if child.Name == "FlightHold" or child.Name == "FlightPower" or child.Name == "FlightSpin" then
                pcall(function() child:Destroy() end)
            end
        end
        for _, track in ipairs(humanoid:GetPlayingAnimationTracks()) do
            if track.Name:lower():find("sit") then pcall(function() track:Stop() end) end
        end
        local direction = humanoid.MoveDirection
        local velocity = root.AssemblyLinearVelocity
        carpetSpeed = math.clamp(tonumber(_G.FlashSpeed) or carpetSpeed, 0, 500)
        if direction.Magnitude > 0.1 then
            root.AssemblyLinearVelocity = Vector3.new(direction.X * carpetSpeed, velocity.Y, direction.Z * carpetSpeed)
        else
            root.AssemblyLinearVelocity = Vector3.new(0, velocity.Y, 0)
        end
    end)

    -- Keep the Show toggles as visibility controls, but initialize their
    -- floating buttons consistently with the original settings.
    if G.TextButton_35 then
        local frame = floatingGui and floatingGui:FindFirstChild("OrvynInfinityJumpControl")
        if frame then
            frame.Visible = G.TextButton_35:GetAttribute("Enabled") == true
            G.TextButton_35:GetAttributeChangedSignal("Enabled"):Connect(function()
                frame.Visible = G.TextButton_35:GetAttribute("Enabled") == true
            end)
        end
    end
    if G.SHOW_CARPET_BTNRow then
        local showSwitch
        for _, child in ipairs(G.SHOW_CARPET_BTNRow:GetChildren()) do
            if child:IsA("TextButton") and child.Size.X.Offset <= 40 then showSwitch = child break end
        end
        local frame = floatingGui and floatingGui:FindFirstChild("OrvynCarpetSpeedControl")
        if showSwitch and frame then
            frame.Visible = showSwitch:GetAttribute("Enabled") == true
            showSwitch:GetAttributeChangedSignal("Enabled"):Connect(function()
                frame.Visible = showSwitch:GetAttribute("Enabled") == true
            end)
        end
    end
end




--==============================================================
-- ORVYN UI v2 - unified premium finish (main hub, tabs, cards,
-- action dock, settings). Colors come from _G.OrvynTheme.
--==============================================================
task.spawn(function()
	task.wait(0.6)
	local ok, err = pcall(function()
		local T = _G.OrvynTheme
		local TweenService = game:GetService("TweenService")
		local RunService = game:GetService("RunService")
		local main = G.MainFrame
		local screen = G.ClosestPlotAnimals_GUI
		if not main or not screen then return end

		local function safe(label, fn)
			local okInner, errInner = pcall(fn)
			if not okInner then warn("[Orvyn UI v2] " .. label .. ": " .. tostring(errInner)) end
		end
		local function tween(obj, duration, props)
			if obj and obj.Parent then
				TweenService:Create(obj, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
			end
		end
		local function round(obj, radius)
			local corner = obj:FindFirstChildOfClass("UICorner") or Instance.new("UICorner")
			corner.CornerRadius = UDim.new(0, radius)
			corner.Parent = obj
		end
		local function outline(obj, color, transparency, thickness)
			local stroke = obj:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke")
			stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			stroke.Color = color
			stroke.Transparency = transparency
			stroke.Thickness = thickness or 1
			stroke.Parent = obj
			return stroke
		end
		local function hoverable(button, base, hover)
			if button:GetAttribute("OrvynV2Hover") then return end
			button:SetAttribute("OrvynV2Hover", true)
			button.MouseEnter:Connect(function() tween(button, 0.14, { BackgroundColor3 = hover }) end)
			button.MouseLeave:Connect(function() tween(button, 0.18, { BackgroundColor3 = base }) end)
		end
		local function loop(callback)
			local connection
			connection = RunService.Heartbeat:Connect(function(dt)
				if not main.Parent then
					connection:Disconnect()
					return
				end
				callback(dt)
			end)
		end

		-- ---------- shell: glass body, animated accent border, soft shadow ----------
		safe("shell", function()
			main.BackgroundColor3 = T.bg1
			main.BackgroundTransparency = 0.02
			round(main, 16)
			if G.UIGradient then
				G.UIGradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(224, 224, 228))
			end
			if G.UIStroke then
				G.UIStroke.Color = Color3.new(1, 1, 1)
				G.UIStroke.Thickness = 1.5
				G.UIStroke.Transparency = 0.1
			end
			local borderGradient = G.UIGradient_2
			if borderGradient then
				borderGradient.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, T.accent),
					ColorSequenceKeypoint.new(0.5, T.accent2),
					ColorSequenceKeypoint.new(1, T.accent),
				})
				borderGradient.Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0.05),
					NumberSequenceKeypoint.new(0.5, 0.6),
					NumberSequenceKeypoint.new(1, 0.05),
				})
				local rotation = 0
				loop(function(dt)
					rotation = (rotation + dt * 45) % 360
					borderGradient.Rotation = rotation
				end)
			end
			local legacyOutline = main:FindFirstChild("OrvynBWOutline")
			if legacyOutline then legacyOutline.Transparency = 1 end
		end)

		safe("shadow", function()
			-- no black shadow / halo behind the hub
			local oldShadow = screen:FindFirstChild("OrvynShadow")
			if oldShadow then oldShadow:Destroy() end
		end)

		-- ---------- header ----------
		safe("header", function()
			local header = G.Header
			header.BackgroundColor3 = T.bg2
			header.BackgroundTransparency = 0
			round(header, 14)
			if G.UIGradient_3 then
				G.UIGradient_3.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(206, 206, 210))
			end
			if G.HubAccentLine then G.HubAccentLine.BackgroundColor3 = Color3.new(1, 1, 1) end
			if G.UIGradient_4 then
				G.UIGradient_4.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, T.accent),
					ColorSequenceKeypoint.new(0.5, T.accent2),
					ColorSequenceKeypoint.new(1, T.accent),
				})
				local offset = -1
				loop(function(dt)
					offset = offset + dt * 0.5
					if offset > 1 then offset = -1 end
					G.UIGradient_4.Offset = Vector2.new(offset, 0)
				end)
			end
			if G.HubScan then
				G.HubScan.BackgroundColor3 = T.accentHi
				G.HubScan.BackgroundTransparency = 0.88
				local clock = 0
				loop(function(dt)
					clock = (clock + dt) % 4
					G.HubScan.Position = UDim2.new(-0.25 + (clock / 4) * 1.5, 0, 0, 0)
				end)
			end
			if G.TextLabel then
				G.TextLabel.Font = Enum.Font.GothamBold
				G.TextLabel.TextColor3 = Color3.new(1, 1, 1)
				if G.UIGradient_6 then
					G.UIGradient_6.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), T.accentHi)
				end
			end
			if G.HeaderDot then
				G.HeaderDot.BackgroundColor3 = T.accent2
				if G.UIStroke_2 then
					G.UIStroke_2.Color = T.accent
					G.UIStroke_2.Transparency = 0.45
				end
			end
			local minimize = G.MinimizeBtn
			if minimize then
				minimize.BackgroundColor3 = T.bg3
				minimize.BackgroundTransparency = 0
				minimize.TextColor3 = T.muted
				minimize.Font = Enum.Font.GothamBold
				round(minimize, 8)
				outline(minimize, T.stroke, 0.5, 1)
				hoverable(minimize, T.bg3, T.stroke)
			end
			if G.StatusMessageLabel then G.StatusMessageLabel.TextColor3 = T.muted end
		end)

		-- ---------- tabs: segmented pill, accent fill on the selected tab ----------
		local fixPanels
		safe("tabs", function()
			local bar = G.TabBar
			bar.BackgroundColor3 = T.bg0
			bar.BackgroundTransparency = 0
			bar.BorderSizePixel = 0
			round(bar, 10)
			outline(bar, T.stroke, 0.55, 1)
			local padding = bar:FindFirstChildOfClass("UIPadding") or Instance.new("UIPadding")
			padding.PaddingTop = UDim.new(0, 3)
			padding.PaddingBottom = UDim.new(0, 3)
			padding.PaddingLeft = UDim.new(0, 3)
			padding.PaddingRight = UDim.new(0, 3)
			padding.Parent = bar

			local current = "Animals"
			local buttons = { Animals = G.AnimalsTab, Settings = G.SettingsTab }
			local function styleTabs(animate)
				for name, button in pairs(buttons) do
					local selected = name == current
					button.AutoButtonColor = false
					button.Font = Enum.Font.GothamBold
					button.TextSize = 12
					local stroke = button:FindFirstChildOfClass("UIStroke")
					if stroke then stroke.Transparency = 1 end
					round(button, 8)
					local props = {
						BackgroundColor3 = selected and T.accent or T.bg0,
						BackgroundTransparency = selected and 0 or 1,
						TextColor3 = selected and Color3.fromRGB(8, 8, 10) or T.muted,
					}
					if animate then
						tween(button, 0.18, props)
					else
						for key, value in pairs(props) do button[key] = value end
					end
				end
			end
			fixPanels = function()
				for _, panel in ipairs({ main:FindFirstChild("OrvynAnimalsBrainrotCards"), G.SettingsFrame }) do
					if panel then
						local panelOutline = panel:FindFirstChild("OrvynUnifiedPanelOutline")
						if panelOutline then panelOutline.Transparency = 1 end
					end
				end
			end
			G.AnimalsTab.Activated:Connect(function()
				current = "Animals"
				task.defer(function() styleTabs(true) fixPanels() end)
			end)
			G.SettingsTab.Activated:Connect(function()
				current = "Settings"
				task.defer(function() styleTabs(true) fixPanels() end)
			end)
			styleTabs(false)
			fixPanels()
		end)

		-- ---------- action dock: Flash (accent), Block (neutral), Reset (danger) ----------
		safe("dock", function()
			local dock = G.ActionDock
			dock.BackgroundColor3 = T.bg2
			dock.BackgroundTransparency = 0
			round(dock, 14)
			outline(dock, T.stroke, 0.5, 1)
			local function styleAction(button, fill, textColor, strokeColor, hoverFill)
				if not button then return end
				button.AutoButtonColor = false
				button.BackgroundColor3 = fill
				button.BackgroundTransparency = 0
				button.TextColor3 = textColor
				button.Font = Enum.Font.GothamBold
				button.TextSize = 13
				round(button, 10)
				outline(button, strokeColor, 0.35, 1)
				hoverable(button, fill, hoverFill)
			end
			styleAction(G.FlashBtn, T.accent, Color3.fromRGB(8, 8, 10), T.accent, Color3.fromRGB(222, 222, 226))
			styleAction(G.BlockBtn, T.bg3, T.text, T.stroke, Color3.fromRGB(40, 40, 46))
			styleAction(G.ResetBtn, T.bg2, T.text, Color3.fromRGB(110, 110, 120), Color3.fromRGB(32, 32, 37))
			if G.Metrics then
				G.Metrics.BackgroundColor3 = T.bg0
				G.Metrics.BackgroundTransparency = 0
				round(G.Metrics, 10)
				outline(G.Metrics, T.stroke, 0.6, 1)
			end
			for _, label in ipairs({ G.FlashCoolLabel, G.PingLabel }) do
				if label then
					label.Font = Enum.Font.GothamMedium
					label.TextColor3 = T.text
				end
			end
			if G.Divider_8 then G.Divider_8.BackgroundColor3 = T.stroke end
		end)

		-- ---------- settings: cards, section headers, accent scrollbar ----------
		safe("settings", function()
			local frame = G.SettingsFrame
			frame.BackgroundTransparency = 1
			frame.ScrollBarThickness = 3
			frame.ScrollBarImageColor3 = T.accent
			frame.ScrollBarImageTransparency = 0.25
			for _, child in ipairs(frame:GetChildren()) do
				if child:IsA("Frame") and (child.Name:match("Row$") or child.Name:match("ROW$")) then
					child.BackgroundColor3 = T.card
					child.BackgroundTransparency = 0.04
					round(child, 10)
					local stroke = child:FindFirstChildOfClass("UIStroke")
					if stroke then
						stroke.Color = T.stroke
						stroke.Transparency = 0.55
						stroke.Thickness = 1
					end
					local gradient = child:FindFirstChildOfClass("UIGradient")
					if gradient then
						gradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(200, 200, 204))
					end
					local first = true
					for _, item in ipairs(child:GetChildren()) do
						if item:IsA("TextLabel") and item.Name ~= "KeyLabel" then
							item.TextColor3 = first and T.text or T.accentHi
							first = false
						elseif item.Name == "HubHoverBar" and item:IsA("Frame") then
							item.BackgroundColor3 = T.accent
						end
					end
					child.MouseEnter:Connect(function() tween(child, 0.14, { BackgroundColor3 = T.cardHover }) end)
					child.MouseLeave:Connect(function() tween(child, 0.18, { BackgroundColor3 = T.card }) end)
				elseif child:IsA("TextLabel") then
					child.TextColor3 = Color3.new(1, 1, 1)
					local gradient = child:FindFirstChildOfClass("UIGradient")
					if gradient then
						gradient.Rotation = 0
						gradient.Color = ColorSequence.new(T.accentHi, T.accent2)
					end
					local pip = child:FindFirstChild("HubPip")
					if pip and pip:IsA("GuiObject") then pip.BackgroundColor3 = T.accent end
					local divider = child:FindFirstChild("Divider")
					if divider and divider:IsA("GuiObject") then
						divider.BackgroundColor3 = T.stroke
						divider.BackgroundTransparency = 0.3
					end
				end
			end
		end)

		-- ---------- animals tab: selection pill + scrollbar ----------
		safe("animals", function()
			local actions = _G.OrvynBrainrotActions
			local label = actions and actions.SelectionLabel
			if label and label.Parent then
				label.Font = Enum.Font.GothamMedium
				label.TextSize = 11
				label.TextColor3 = T.muted
				local previous = actions.OnSelectionChanged
				actions.OnSelectionChanged = function(selection)
					if previous then previous(selection) end
					if label.Parent then label.TextColor3 = selection and T.accentHi or T.muted end
				end
				local current = actions.GetSelection and actions.GetSelection()
				if current then label.TextColor3 = T.accentHi end
			end
			local cards = main:FindFirstChild("OrvynAnimalsBrainrotCards")
			if cards then
				for _, item in ipairs(cards:GetDescendants()) do
					if item:IsA("ScrollingFrame") then
						item.ScrollBarThickness = 3
						item.ScrollBarImageColor3 = T.accent
						item.ScrollBarImageTransparency = 0.25
					elseif item:IsA("TextLabel") and tostring(item.Text):match("^No ") then
						item.Font = Enum.Font.GothamMedium
						item.TextColor3 = T.muted
						item.TextSize = 12
					end
				end
			end
		end)

		print("[Orvyn] UI v2 applied")
	end)
	if not ok then warn("[Orvyn UI v2] failed: " .. tostring(err)) end
end)


--==============================================================
-- ORVYN UI v3 - black & white sweep + polish
-- Any leftover colored UI (blue, purple, green...) is converted
-- to its black/white equivalent. Status dots keep their color.
--==============================================================
task.spawn(function()
	task.wait(1.0)
	local ok, err = pcall(function()
		local T = _G.OrvynTheme
		local TweenService = game:GetService("TweenService")
		local Players = game:GetService("Players")
		local screen = G.ClosestPlotAnimals_GUI
		if not screen then return end

		local function saturated(c)
			local hi = math.max(c.R, c.G, c.B)
			local lo = math.min(c.R, c.G, c.B)
			return hi > 0.05 and (hi - lo) / hi > 0.12
		end
		-- brightness is kept (bright blue -> white, dark navy -> black)
		local function mono(c)
			local v = math.max(c.R, c.G, c.B)
			return Color3.new(v, v, v)
		end
		local function isStatusDot(obj)
			local node = obj
			for _ = 1, 3 do
				if not node then break end
				local n = node.Name
				if n == "FlashStatusDot" or n == "PingStatusDot" or n == "HeaderDot" then return true end
				node = node.Parent
			end
			return false
		end
		local function convert(obj)
			pcall(function()
				if isStatusDot(obj) then return end
				if obj:IsA("GuiObject") then
					if saturated(obj.BackgroundColor3) then obj.BackgroundColor3 = mono(obj.BackgroundColor3) end
					if (obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox")) and saturated(obj.TextColor3) then
						obj.TextColor3 = mono(obj.TextColor3)
					end
					if obj:IsA("ScrollingFrame") and saturated(obj.ScrollBarImageColor3) then
						obj.ScrollBarImageColor3 = mono(obj.ScrollBarImageColor3)
					end
				elseif obj:IsA("UIStroke") then
					if saturated(obj.Color) then obj.Color = mono(obj.Color) end
				elseif obj:IsA("UIGradient") then
					local needs = false
					for _, key in ipairs(obj.Color.Keypoints) do
						if saturated(key.Value) then needs = true break end
					end
					if needs then
						local keys = {}
						for _, key in ipairs(obj.Color.Keypoints) do
							table.insert(keys, ColorSequenceKeypoint.new(key.Time, mono(key.Value)))
						end
						obj.Color = ColorSequence.new(keys)
					end
				end
			end)
		end
		local function sweep(root)
			convert(root)
			for _, item in ipairs(root:GetDescendants()) do convert(item) end
		end

		sweep(screen)
		screen.DescendantAdded:Connect(function(item)
			task.defer(convert, item)
		end)

		-- the other Orvyn windows (toasts, floating buttons, auto-grab panel, banner)
		local function isOrvynGui(gui)
			local name = gui.Name:lower()
			return gui:IsA("ScreenGui") and gui ~= screen
				and (name:find("orvyn", 1, true) or name:find("intent", 1, true) or name:find("orbit", 1, true))
		end
		local function sweepGui(gui)
			if isOrvynGui(gui) then
				sweep(gui)
				gui.DescendantAdded:Connect(function(item) task.defer(convert, item) end)
			end
		end
		local containers = {}
		local player = Players.LocalPlayer
		if player and player:FindFirstChildOfClass("PlayerGui") then
			table.insert(containers, player:FindFirstChildOfClass("PlayerGui"))
		end
		if screen.Parent and screen.Parent ~= containers[1] then table.insert(containers, screen.Parent) end
		for _, container in ipairs(containers) do
			for _, gui in ipairs(container:GetChildren()) do sweepGui(gui) end
			container.ChildAdded:Connect(function(gui) task.wait(0.2) sweepGui(gui) end)
		end

		-- polish: cards pop in when they are created
		screen.DescendantAdded:Connect(function(item)
			if item:IsA("Frame") and item:GetAttribute("PetName") ~= nil and not item:GetAttribute("OrvynPopped") then
				item:SetAttribute("OrvynPopped", true)
				local pop = Instance.new("UIScale")
				pop.Name = "OrvynPopScale"
				pop.Scale = 0.94
				pop.Parent = item
				local tw = TweenService:Create(pop, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 })
				tw.Completed:Connect(function() pop:Destroy() end)
				tw:Play()
			end
		end)

		print("[Orvyn] UI v3 black & white applied")
	end)
	if not ok then warn("[Orvyn UI v3] failed: " .. tostring(err)) end
end)


--==============================================================
-- ORVYN v4
--  * My Base Timer  (Aurora base-timer logic, white)
--  * Server Position (Aurora ghost, white)
--  * Settings search + enabled counter
--==============================================================
task.spawn(function()
	task.wait(0.4)
	local ok, err = pcall(function()
		local Players = game:GetService("Players")
		local RunService = game:GetService("RunService")
		local TweenService = game:GetService("TweenService")
		local UserInputService = game:GetService("UserInputService")
		local Workspace = game:GetService("Workspace")
		local localPlayer = Players.LocalPlayer
		local T = _G.OrvynTheme
		local WHITE = Color3.fromRGB(255, 255, 255)

		local function notify(text)
			if G.Notify then pcall(G.Notify, text, 2) end
		end
		local function safe(label, fn)
			local okInner, errInner = pcall(fn)
			if not okInner then warn("[Orvyn v4] " .. label .. ": " .. tostring(errInner)) end
		end
		local function round(obj, radius)
			local corner = Instance.new("UICorner")
			corner.CornerRadius = UDim.new(0, radius)
			corner.Parent = obj
			return corner
		end
		local function outline(obj, color, transparency, thickness)
			local stroke = Instance.new("UIStroke")
			stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			stroke.Color = color
			stroke.Transparency = transparency
			stroke.Thickness = thickness or 1
			stroke.Parent = obj
			return stroke
		end

		-- ================= My Base Timer (Aurora logic) =================
		safe("my base timer", function()
			local switch = G.TextButton_26
			if not switch then return end

			local timerGui = Instance.new("ScreenGui")
			timerGui.Name = "OrvynMyBaseTimer"
			timerGui.ResetOnSpawn = false
			timerGui.DisplayOrder = 2147483640
			timerGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			parentIntentGui(timerGui)

			local hud = Instance.new("Frame")
			hud.Name = "Panel"
			hud.Position = UDim2.new(0, 14, 0.5, 40)
			hud.Size = UDim2.fromOffset(196, 56)
			hud.BackgroundColor3 = T.bg1
			hud.BackgroundTransparency = 0.04
			hud.BorderSizePixel = 0
			hud.Visible = false
			hud.Active = true
			hud.Parent = timerGui
			round(hud, 12)
			outline(hud, WHITE, 0.6, 1.2)

			local title = Instance.new("TextLabel")
			title.BackgroundTransparency = 1
			title.Position = UDim2.fromOffset(12, 6)
			title.Size = UDim2.new(1, -24, 0, 14)
			title.Font = Enum.Font.GothamBold
			title.Text = "MY BASE"
			title.TextColor3 = T.muted
			title.TextSize = 10
			title.TextXAlignment = Enum.TextXAlignment.Left
			title.Parent = hud

			local body = Instance.new("TextLabel")
			body.BackgroundTransparency = 1
			body.Position = UDim2.fromOffset(12, 22)
			body.Size = UDim2.new(1, -24, 0, 26)
			body.Font = Enum.Font.GothamBold
			body.Text = ""
			body.TextColor3 = WHITE
			body.TextSize = 20
			body.TextXAlignment = Enum.TextXAlignment.Left
			body.TextYAlignment = Enum.TextYAlignment.Top
			body.Parent = hud

			-- drag
			do
				local dragging, startInput, startPosition
				hud.InputBegan:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						dragging = true
						startInput = input.Position
						startPosition = hud.Position
					end
				end)
				UserInputService.InputChanged:Connect(function(input)
					if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
						local delta = input.Position - startInput
						hud.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X, startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
					end
				end)
				UserInputService.InputEnded:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						dragging = false
					end
				end)
			end

			local function formatSeconds(value)
				if value >= 60 then
					return string.format("%d:%02d", value // 60, value % 60)
				end
				return value .. "s"
			end

			local function plotIsMine(plot)
				local sign = plot:FindFirstChild("PlotSign")
				if not sign then return false end
				local yourBase = sign:FindFirstChild("YourBase")
				if yourBase and (yourBase:IsA("BillboardGui") or yourBase:IsA("LayerCollector")) and yourBase.Enabled then
					return true
				end
				local surface = sign:FindFirstChild("SurfaceGui")
				local frame = surface and surface:FindFirstChild("Frame")
				local label = frame and frame:FindFirstChild("TextLabel")
				if label and label:IsA("TextLabel") then
					local text = tostring(label.Text)
					if text:lower():find("your base", 1, true) then return true end
					local owner = text:gsub("'s [Bb]ase$", ""):gsub("%s+$", "")
					return owner == localPlayer.Name or owner == localPlayer.DisplayName
				end
				return false
			end

			local ownPlot, ownScan = nil, 0
			local function findOwnPlot()
				if ownPlot and ownPlot.Parent and plotIsMine(ownPlot) then return ownPlot end
				ownPlot = nil
				if os.clock() - ownScan < 1 then return nil end
				ownScan = os.clock()
				local plots = Workspace:FindFirstChild("Plots")
				if not plots then return nil end
				for _, plot in ipairs(plots:GetChildren()) do
					if plotIsMine(plot) then
						ownPlot = plot
						return plot
					end
				end
				return nil
			end

			local function collect(plot)
				local entries, floors = {}, {}
				local unlock = plot:FindFirstChild("Unlock")
				if unlock then
					for _, item in ipairs(unlock:GetChildren()) do
						local base = item:FindFirstChild("UnlockBase")
						local floor = base and tonumber(base:GetAttribute("Floor"))
						if floor and item:IsA("BasePart") then
							floors[#floors + 1] = { y = item.Position.Y, f = floor }
						end
					end
				end
				local purchases = plot:FindFirstChild("Purchases")
				if purchases then
					for _, model in ipairs(purchases:GetChildren()) do
						if model:IsA("Model") then
							local main = model:FindFirstChild("Main")
							local board = main and main:FindFirstChild("BillboardGui")
							local remaining = board and board:FindFirstChild("RemainingTime")
							if remaining and main:IsA("BasePart") then
								local floor, best = nil, math.huge
								for _, entry in ipairs(floors) do
									local distance = math.abs(entry.y - main.Position.Y)
									if distance < best then
										best = distance
										floor = entry.f
									end
								end
								local seconds = tonumber(tostring(remaining.Text):match("(%d+)")) or 0
								local text
								if not remaining.Visible then
									text = "UNLOCKED"
								else
									local delay = board:FindFirstChild("Delay")
									if delay and delay.Visible then
										text = "RELOCK IN  " .. formatSeconds(seconds)
									else
										text = "LOCKED  " .. formatSeconds(seconds)
									end
								end
								entries[#entries + 1] = { part = main, text = text, floor = floor }
							end
						end
					end
				end
				table.sort(entries, function(a, b) return a.part.Position.Y < b.part.Position.Y end)
				return entries
			end

			local boards = {}
			local function clearBoards()
				for part, board in pairs(boards) do
					pcall(function() board.gui:Destroy() end)
					boards[part] = nil
				end
			end
			local function ensureBoard(part)
				local board = boards[part]
				if board and board.gui.Parent then return board end
				local billboard = Instance.new("BillboardGui")
				billboard.Name = "OrvynTimerBoard"
				billboard.Size = UDim2.fromOffset(170, 26)
				billboard.StudsOffsetWorldSpace = Vector3.new(0, 5, 0)
				billboard.AlwaysOnTop = true
				billboard.MaxDistance = 1e9
				billboard.Adornee = part
				billboard.Parent = timerGui
				local label = Instance.new("TextLabel")
				label.BackgroundTransparency = 1
				label.Size = UDim2.fromScale(1, 1)
				label.Font = Enum.Font.GothamBold
				label.TextSize = 18
				label.TextColor3 = WHITE
				label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
				label.TextStrokeTransparency = 0.25
				label.Parent = billboard
				board = { gui = billboard, label = label }
				boards[part] = board
				return board
			end

			local function refresh()
				local plot = findOwnPlot()
				if not plot then
					body.TextSize = 16
					body.Text = "no base"
					hud.Size = UDim2.fromOffset(196, 52)
					clearBoards()
					return
				end
				local entries = collect(plot)
				local used = {}
				local same = #entries > 0
				for index, entry in ipairs(entries) do
					if entry.text ~= entries[1].text then same = false end
				end
				for _, entry in ipairs(entries) do
					local board = ensureBoard(entry.part)
					used[entry.part] = true
					local text = (not same and entry.floor) and ("F" .. entry.floor .. "  " .. entry.text) or entry.text
					if board.label.Text ~= text then board.label.Text = text end
				end
				for part, board in pairs(boards) do
					if not used[part] then
						pcall(function() board.gui:Destroy() end)
						boards[part] = nil
					end
				end
				if #entries == 0 then
					body.TextSize = 16
					body.Text = "no timer"
					hud.Size = UDim2.fromOffset(196, 52)
				elseif same then
					body.TextSize = 20
					body.Text = entries[1].text
					body.Size = UDim2.new(1, -24, 0, 26)
					hud.Size = UDim2.fromOffset(196, 56)
				else
					local lines = {}
					for index, entry in ipairs(entries) do
						lines[#lines + 1] = "F" .. tostring(entry.floor or index) .. "   " .. entry.text
					end
					body.TextSize = 13
					body.Text = table.concat(lines, "\n")
					body.Size = UDim2.new(1, -24, 0, #lines * 16)
					hud.Size = UDim2.fromOffset(196, 30 + #lines * 16)
				end
			end

			local connection
			local accumulator = 0
			local function setEnabled(on)
				if on then
					hud.Visible = true
					if connection then return end
					accumulator = 1
					connection = RunService.Heartbeat:Connect(function(dt)
						accumulator += dt
						if accumulator < 0.25 then return end
						accumulator = 0
						pcall(refresh)
					end)
				else
					if connection then connection:Disconnect() connection = nil end
					hud.Visible = false
					clearBoards()
				end
			end
			setEnabled(switch:GetAttribute("Enabled") == true)
			switch:GetAttributeChangedSignal("Enabled"):Connect(function()
				local on = switch:GetAttribute("Enabled") == true
				setEnabled(on)
				notify("My Base Timer: " .. (on and "ON" or "OFF"))
			end)
		end)

		-- ================= Settings row helper =================
		local function addSettingRow(title, description, order, callback)
			local row = Instance.new("Frame")
			row.Name = "ORVYN_" .. title:gsub("[^%w]", "_") .. "Row"
			row.Size = UDim2.new(1, 0, 0, 36)
			row.BackgroundColor3 = T.card
			row.BorderSizePixel = 0
			row.LayoutOrder = order
			row.Parent = G.SettingsFrame
			round(row, 10)
			outline(row, T.stroke, 0.55, 1)

			local titleLabel = Instance.new("TextLabel")
			titleLabel.Name = "FeatureTitle"
			titleLabel.BackgroundTransparency = 1
			titleLabel.Position = UDim2.new(0, 10, 0, 0)
			titleLabel.Size = UDim2.new(1, -64, 1, 0)
			titleLabel.Font = Enum.Font.GothamBold
			titleLabel.Text = title
			titleLabel.TextColor3 = T.text
			titleLabel.TextSize = 13
			titleLabel.TextXAlignment = Enum.TextXAlignment.Left
			titleLabel.Parent = row


			local switch = Instance.new("TextButton")
			switch.Name = "FeatureSwitch"
			switch.AnchorPoint = Vector2.new(1, 0.5)
			switch.Position = UDim2.new(1, -10, 0.5, 0)
			switch.Size = UDim2.fromOffset(34, 18)
			switch.BorderSizePixel = 0
			switch.Text = ""
			switch.AutoButtonColor = false
			switch.Parent = row
			round(switch, 9)
			local switchStroke = outline(switch, Color3.fromRGB(84, 84, 92), 0.45, 1)
			local knob = Instance.new("Frame")
			knob.Name = "Knob"
			knob.AnchorPoint = Vector2.new(0, 0.5)
			knob.Size = UDim2.fromOffset(12, 12)
			knob.BorderSizePixel = 0
			knob.Parent = switch
			round(knob, 6)

			local function draw(on, instant)
				switch:SetAttribute("Enabled", on)
				local info = TweenInfo.new(instant and 0 or 0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
				TweenService:Create(knob, info, {
					Position = on and UDim2.new(1, -15, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
					BackgroundColor3 = on and Color3.fromRGB(14, 14, 16) or Color3.fromRGB(150, 150, 158),
				}):Play()
				TweenService:Create(switch, info, {
					BackgroundColor3 = on and WHITE or Color3.fromRGB(34, 34, 38),
				}):Play()
				switchStroke.Color = on and WHITE or Color3.fromRGB(84, 84, 92)
			end
			draw(false, true)
			switch.Activated:Connect(function()
				local on = not (switch:GetAttribute("Enabled") == true)
				draw(on, false)
				local success = pcall(callback, on)
				if not success then draw(not on, false) end
			end)
			return switch
		end

		-- ================= Server Position (Aurora ghost, white) =================
		safe("server position", function()
			local history = {}
			local ghost, mapped, ghostCharacter, highlight
			local ghostVisible = nil
			local expectedParts = -1
			local mismatch = false
			local lastCheck = 0
			local connection
			local characterSeenAt = 0

			local function destroyGhost()
				if ghost then pcall(function() ghost:Destroy() end) end
				ghost, mapped, ghostCharacter, highlight = nil, nil, nil, nil
				ghostVisible = nil
			end

			local function pathOf(instance, root)
				local names = {}
				while instance and instance ~= root do
					table.insert(names, 1, instance.Name)
					instance = instance.Parent
				end
				return table.concat(names, "/")
			end

			local function buildGhost()
				destroyGhost()
				local camera = Workspace.CurrentCamera
				local character = localPlayer.Character
				if not (camera and character and character:FindFirstChild("HumanoidRootPart")) then return end

				local archivable = character.Archivable
				character.Archivable = true
				local okClone, clone = pcall(function() return character:Clone() end)
				character.Archivable = archivable
				if not okClone or not clone or not clone:IsA("Model") then return end

				local originals, count = {}, 0
				for _, descendant in ipairs(character:GetDescendants()) do
					if descendant:IsA("BasePart") then
						originals[pathOf(descendant, character)] = descendant
						count += 1
					end
				end

				local parts, removal = {}, {}
				for _, descendant in ipairs(clone:GetDescendants()) do
					if descendant:IsA("BasePart") then
						parts[#parts + 1] = { part = descendant, path = pathOf(descendant, clone) }
					elseif descendant:IsA("Humanoid") or descendant:IsA("LuaSourceContainer") or descendant:IsA("Sound")
						or descendant:IsA("ParticleEmitter") or descendant:IsA("Decal") or descendant:IsA("Texture")
						or descendant:IsA("SurfaceAppearance") or descendant:IsA("Beam") or descendant:IsA("Trail")
						or descendant:IsA("Fire") or descendant:IsA("Smoke") or descendant:IsA("Sparkles")
						or descendant:IsA("Light") or descendant:IsA("BillboardGui") or descendant:IsA("SurfaceGui")
						or descendant:IsA("Constraint") or descendant:IsA("JointInstance") or descendant:IsA("Tool") then
						removal[#removal + 1] = descendant
					end
				end
				for _, item in ipairs(removal) do pcall(function() item:Destroy() end) end

				local list = {}
				for _, entry in ipairs(parts) do
					local original = originals[entry.path]
					if not original or entry.part.Transparency >= 0.95 then
						pcall(function() entry.part:Destroy() end)
					else
						pcall(function()
							entry.part.Anchored = true
							entry.part.CanCollide = false
							entry.part.CanQuery = false
							entry.part.CanTouch = false
							entry.part.Massless = true
							entry.part.CastShadow = false
							entry.part.Material = Enum.Material.ForceField
							entry.part.Color = WHITE
							entry.part.Reflectance = 0
							entry.part.Transparency = 1
						end)
						list[#list + 1] = { g = entry.part, l = original }
					end
				end
				if #list == 0 then
					pcall(function() clone:Destroy() end)
					return
				end

				clone.Name = "OrvynServerPosition"
				clone:SetAttribute("__ORVYN", true)
				clone.Parent = camera
				highlight = Instance.new("Highlight")
				highlight.Adornee = clone
				highlight.FillTransparency = 1
				highlight.OutlineColor = WHITE
				highlight.OutlineTransparency = 0.15
				highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				highlight.Enabled = false
				highlight.Parent = clone

				ghost, mapped, ghostCharacter = clone, list, character
				expectedParts = count
				ghostVisible = false
			end

			local function stop()
				if connection then connection:Disconnect() connection = nil end
				destroyGhost()
				table.clear(history)
			end

			local function start()
				if connection then return end
				connection = RunService.Heartbeat:Connect(function()
					local character = localPlayer.Character
					local root = character and character:FindFirstChild("HumanoidRootPart")
					if not root then
						characterSeenAt = 0
						return
					end
					if characterSeenAt == 0 then characterSeenAt = os.clock() end
					local now = os.clock()
					history[#history + 1] = { t = now, cf = root.CFrame }
					while #history > 2 and now - history[1].t > 1.1 do
						table.remove(history, 1)
					end

					if (not ghost or not ghost.Parent or ghostCharacter ~= character) and now - characterSeenAt > 1 then
						buildGhost()
					end
					if not (ghost and mapped) then return end

					if now - lastCheck > 1 then
						lastCheck = now
						local count = 0
						for _, descendant in ipairs(character:GetDescendants()) do
							if descendant:IsA("BasePart") then count += 1 end
						end
						if count ~= expectedParts then
							if mismatch then
								mismatch = false
								buildGhost()
								return
							end
							mismatch = true
						else
							mismatch = false
						end
					end

					local target = history[1].cf
					for index = #history, 1, -1 do
						if now - history[index].t >= 0.1 then
							target = history[index].cf
							break
						end
					end
					local inverse = root.CFrame:Inverse()
					for _, entry in ipairs(mapped) do
						if entry.l.Parent and entry.g.Parent then
							entry.g.CFrame = target * inverse * entry.l.CFrame
						end
					end
					local far = (target.Position - root.Position).Magnitude >= 2
					if far ~= ghostVisible then
						ghostVisible = far
						for _, entry in ipairs(mapped) do
							if entry.g.Parent then entry.g.Transparency = far and 0 or 1 end
						end
						if highlight then highlight.Enabled = far end
					end
				end)
			end

			addSettingRow("Server Position", "White ghost of where the server sees you", 173, function(on)
				if on then start() else stop() end
				notify("Server Position: " .. (on and "ON" or "OFF"))
			end)
			localPlayer.CharacterRemoving:Connect(function()
				destroyGhost()
				table.clear(history)
				characterSeenAt = 0
			end)
		end)

		-- ================= Settings search + enabled counter =================
		safe("settings search", function()
			local frame = G.SettingsFrame
			local layout = frame:FindFirstChildOfClass("UIListLayout")
			if not layout or layout.SortOrder ~= Enum.SortOrder.LayoutOrder then return end

			local holder = Instance.new("Frame")
			holder.Name = "OrvynSearchBar"
			holder.LayoutOrder = -1000
			holder.Size = UDim2.new(1, 0, 0, 34)
			holder.BackgroundColor3 = T.bg2
			holder.BorderSizePixel = 0
			holder.Parent = frame
			round(holder, 10)
			local holderStroke = outline(holder, T.stroke, 0.45, 1)

			local icon = Instance.new("TextLabel")
			icon.BackgroundTransparency = 1
			icon.Position = UDim2.fromOffset(10, 0)
			icon.Size = UDim2.fromOffset(16, 34)
			icon.Font = Enum.Font.GothamBold
			icon.Text = "🔍"
			icon.TextColor3 = T.muted
			icon.TextSize = 12
			icon.Parent = holder

			local box = Instance.new("TextBox")
			box.Name = "SearchBox"
			box.BackgroundTransparency = 1
			box.Position = UDim2.fromOffset(30, 0)
			box.Size = UDim2.new(1, -62, 1, 0)
			box.Font = Enum.Font.GothamMedium
			box.PlaceholderText = "Search settings..."
			box.PlaceholderColor3 = T.muted
			box.Text = ""
			box.TextColor3 = T.text
			box.TextSize = 12
			box.TextXAlignment = Enum.TextXAlignment.Left
			box.ClearTextOnFocus = false
			box.Parent = holder

			local clear = Instance.new("TextButton")
			clear.AnchorPoint = Vector2.new(1, 0.5)
			clear.BackgroundTransparency = 1
			clear.Position = UDim2.new(1, -8, 0.5, 0)
			clear.Size = UDim2.fromOffset(22, 22)
			clear.Font = Enum.Font.GothamBold
			clear.Text = "✕"
			clear.TextColor3 = T.muted
			clear.TextSize = 12
			clear.Visible = false
			clear.Parent = holder

			local function titleOf(row)
				for _, child in ipairs(row:GetChildren()) do
					if child:IsA("TextLabel") then return tostring(child.Text) end
				end
				return ""
			end

			local function applyFilter()
				local query = box.Text:lower():gsub("^%s+", ""):gsub("%s+$", "")
				clear.Visible = query ~= ""
				for _, child in ipairs(frame:GetChildren()) do
					if child:IsA("GuiObject") and child ~= holder then
						local isRow = child:IsA("Frame") and child.Name:match("Row$") ~= nil
						local hide = false
						if query ~= "" then
							if isRow then
								hide = not titleOf(child):lower():find(query, 1, true)
							else
								hide = true -- section headers while searching
							end
						end
						if hide then
							if child:GetAttribute("OrvynSearchHidden") ~= true then
								child:SetAttribute("OrvynSearchHidden", true)
								child:SetAttribute("OrvynSearchPrev", child.Visible)
							end
							child.Visible = false
						elseif child:GetAttribute("OrvynSearchHidden") == true then
							child:SetAttribute("OrvynSearchHidden", nil)
							child.Visible = child:GetAttribute("OrvynSearchPrev") ~= false
							child:SetAttribute("OrvynSearchPrev", nil)
						end
					end
				end
			end
			box:GetPropertyChangedSignal("Text"):Connect(applyFilter)
			clear.Activated:Connect(function() box.Text = "" end)
			box.Focused:Connect(function() holderStroke.Color = WHITE holderStroke.Transparency = 0.2 end)
			box.FocusLost:Connect(function() holderStroke.Color = T.stroke holderStroke.Transparency = 0.45 end)

			-- enabled counter badge on the Settings tab
			local tab = G.SettingsTab
			if tab then
				local badge = Instance.new("TextLabel")
				badge.Name = "OrvynCountBadge"
				badge.AnchorPoint = Vector2.new(1, 0.5)
				badge.Position = UDim2.new(1, -8, 0.5, 0)
				badge.Size = UDim2.fromOffset(22, 14)
				badge.BackgroundColor3 = WHITE
				badge.BorderSizePixel = 0
				badge.Font = Enum.Font.GothamBold
				badge.Text = "0"
				badge.TextColor3 = Color3.fromRGB(8, 8, 10)
				badge.TextSize = 10
				badge.Visible = false
				badge.ZIndex = 5
				badge.Parent = tab
				round(badge, 7)
				task.spawn(function()
					while badge.Parent do
						local count = 0
						for _, row in ipairs(frame:GetChildren()) do
							if row:IsA("Frame") and row.Name:match("Row$") then
								local title = titleOf(row)
								if not title:match("^Show ") then
									for _, child in ipairs(row:GetChildren()) do
										if child:IsA("TextButton") and child.Size.X.Offset <= 40 and child:GetAttribute("Enabled") == true then
											count += 1
											break
										end
									end
								end
							end
						end
						local text = tostring(count)
						if badge.Text ~= text then badge.Text = text end
						badge.Visible = count > 0
						G.ClosestPlotAnimals_GUI:SetAttribute("OrvynEnabledCount", count)
						task.wait(0.4)
					end
				end)
			end
		end)
	end)
	if not ok then warn("[Orvyn v4] failed: " .. tostring(err)) end
end)


--==============================================================
-- ORVYN LAYOUTS  (v6)
--   Layout 1 = the hub (one window with tabs)
--   Layout 2 = Animals window (cards + Flash/Block/Reset)
--              + a separate Settings window
-- The same live objects are moved between the two layouts, so every
-- feature keeps working.
--
-- v6 changes:
--   * no black shadow / halo behind any window
--   * the "Layout 2" toggle row in Settings is gone; the only switch is
--     the small button in the window header
--   * Animals and Settings are built by the SAME window code: drag from
--     the header, resize from the right edge, bottom edge or corner,
--     lock, minimize, stay on screen, remember position + size
--   * Flash button shows a ready light (green = ready, red = cooldown,
--     amber = queued)
--==============================================================
task.spawn(function()
	task.wait(1.3)
	local ok, err = pcall(function()
		local Players = game:GetService("Players")
		local RunService = game:GetService("RunService")
		local TweenService = game:GetService("TweenService")
		local UserInputService = game:GetService("UserInputService")
		local HttpService = game:GetService("HttpService")
		local localPlayer = Players.LocalPlayer
		local T = _G.OrvynTheme
		local WHITE = Color3.fromRGB(255, 255, 255)
		local main = G.MainFrame
		local hubGui = G.ClosestPlotAnimals_GUI
		if not main or not hubGui then return end

		-- kill any leftover hub shadow (the black halo)
		for _, obj in ipairs(hubGui:GetChildren()) do
			if obj.Name == "OrvynShadow" then obj:Destroy() end
		end

		local function notify(text)
			if G.Notify then pcall(G.Notify, text, 2) end
		end
		local function round(obj, radius)
			local corner = Instance.new("UICorner")
			corner.CornerRadius = UDim.new(0, radius)
			corner.Parent = obj
			return corner
		end
		local function outline(obj, color, transparency, thickness)
			local stroke = Instance.new("UIStroke")
			stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			stroke.Color = color
			stroke.Transparency = transparency
			stroke.Thickness = thickness or 1
			stroke.Parent = obj
			return stroke
		end
		local function tween(obj, duration, props)
			if obj and obj.Parent then
				TweenService:Create(obj, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
			end
		end
		local function viewport()
			local camera = workspace.CurrentCamera
			return camera and camera.ViewportSize or Vector2.new(1280, 720)
		end
		local function isPointerStart(input)
			return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
		end

		local lastTab = "Animals"
		if G.AnimalsTab then G.AnimalsTab.Activated:Connect(function() lastTab = "Animals" end) end
		if G.SettingsTab then G.SettingsTab.Activated:Connect(function() lastTab = "Settings" end) end

		local pointerDown = false
		UserInputService.InputBegan:Connect(function(input)
			if isPointerStart(input) then pointerDown = true end
		end)
		UserInputService.InputEnded:Connect(function(input)
			if isPointerStart(input) then pointerDown = false end
		end)

		-- ================= remembered window positions / sizes =================
		local STATE_FILE = "orvyn_windows.json"
		local state = type(_G.OrvynWindowState) == "table" and _G.OrvynWindowState or {}
		if next(state) == nil and type(isfile) == "function" and type(readfile) == "function" then
			pcall(function()
				if isfile(STATE_FILE) then
					local decoded = HttpService:JSONDecode(readfile(STATE_FILE))
					if type(decoded) == "table" then state = decoded end
				end
			end)
		end
		_G.OrvynWindowState = state
		local saveQueued = false
		local function saveState()
			if saveQueued then return end
			saveQueued = true
			task.delay(0.6, function()
				saveQueued = false
				if type(writefile) == "function" then
					pcall(function() writefile(STATE_FILE, HttpService:JSONEncode(state)) end)
				end
			end)
		end

		-- ================= window builder (shared by Animals and Settings) =================
		local windows = {}
		local borderGradients = {}
		local HEADER_H = 30
		local BTN = 22

		local function makeWindow(cfg)
			local screen = Instance.new("ScreenGui")
			screen.Name = cfg.name
			screen.ResetOnSpawn = false
			screen.IgnoreGuiInset = true
			screen.DisplayOrder = cfg.order
			screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			screen.Enabled = false
			parentIntentGui(screen)

			local minW, minH = cfg.minSize.X, cfg.minSize.Y
			local maxW, maxH = cfg.maxSize.X, cfg.maxSize.Y
			local startPosition, startSize = cfg.position, cfg.size
			local saved = state[cfg.scaleKey]
			if type(saved) == "table" and tonumber(saved.x) and tonumber(saved.y) and tonumber(saved.w) and tonumber(saved.h) then
				startPosition = UDim2.fromOffset(saved.x, saved.y)
				startSize = UDim2.fromOffset(math.clamp(saved.w, minW, maxW), math.clamp(saved.h, minH, maxH))
			end

			-- body (no shadow, no black halo)
			local frame = Instance.new("Frame")
			frame.Name = cfg.frameName
			frame.BackgroundColor3 = T.bg1
			frame.BackgroundTransparency = 0.04
			frame.BorderSizePixel = 0
			frame.ClipsDescendants = true
			frame.Active = true
			frame.Position = startPosition
			frame.Size = startSize
			frame.Parent = screen
			round(frame, 12)

			local stroke = outline(frame, WHITE, 0.15, 1.2)
			local strokeGradient = Instance.new("UIGradient")
			strokeGradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, WHITE),
				ColorSequenceKeypoint.new(0.5, T.accent2),
				ColorSequenceKeypoint.new(1, WHITE),
			})
			strokeGradient.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.05),
				NumberSequenceKeypoint.new(0.5, 0.6),
				NumberSequenceKeypoint.new(1, 0.05),
			})
			strokeGradient.Rotation = 35
			strokeGradient.Parent = stroke
			table.insert(borderGradients, strokeGradient)

			local scale = Instance.new("UIScale")
			scale.Scale = cfg.scale
			scale:SetAttribute("ScaleKey", cfg.scaleKey)
			scale.Parent = frame

			-- header
			local header = Instance.new("Frame")
			header.Name = "Header"
			header.BackgroundColor3 = T.bg2
			header.BackgroundTransparency = 0
			header.BorderSizePixel = 0
			header.Active = true
			header.Size = UDim2.new(1, 0, 0, HEADER_H)
			header.Parent = frame
			round(header, 12)
			local headerFill = Instance.new("Frame") -- squares off the header's bottom corners
			headerFill.Name = "HeaderFill"
			headerFill.BackgroundColor3 = T.bg2
			headerFill.BorderSizePixel = 0
			headerFill.AnchorPoint = Vector2.new(0, 1)
			headerFill.Position = UDim2.new(0, 0, 1, 0)
			headerFill.Size = UDim2.new(1, 0, 0, 12)
			headerFill.Parent = header
			local headerLine = Instance.new("Frame")
			headerLine.Name = "HeaderLine"
			headerLine.BackgroundColor3 = T.stroke
			headerLine.BackgroundTransparency = 0.5
			headerLine.BorderSizePixel = 0
			headerLine.AnchorPoint = Vector2.new(0, 1)
			headerLine.Position = UDim2.new(0, 0, 1, 0)
			headerLine.Size = UDim2.new(1, 0, 0, 1)
			headerLine.ZIndex = 2
			headerLine.Parent = header

			local title = Instance.new("TextLabel")
			title.Name = "Title"
			title.BackgroundTransparency = 1
			title.Position = UDim2.fromOffset(12, 0)
			title.Size = UDim2.new(1, -60, 1, 0)
			title.Font = Enum.Font.GothamBold
			title.Text = cfg.title
			title.TextColor3 = WHITE
			title.TextSize = 12
			title.TextXAlignment = Enum.TextXAlignment.Left
			title.ZIndex = 2
			title.Parent = header

			local body = Instance.new("Frame")
			body.Name = "Body"
			body.BackgroundTransparency = 1
			body.BorderSizePixel = 0
			body.ClipsDescendants = true
			body.Position = UDim2.fromOffset(0, HEADER_H)
			body.Size = UDim2.new(1, 0, 1, -HEADER_H)
			body.Parent = frame

			local window = {
				screen = screen, frame = frame, header = header, body = body, title = title,
				locked = false, buttons = {}, scale = scale, cfg = cfg, shown = false,
			}
			local minimized, fullHeight = false, startSize.Y.Offset
			local buttonCount = 0
			local pill

			local function bringToFront()
				for _, other in ipairs(windows) do
					other.screen.DisplayOrder = (other == window) and 2147483643 or 2147483642
				end
			end
			window.bringToFront = bringToFront

			local function persist()
				state[cfg.scaleKey] = {
					x = frame.Position.X.Offset,
					y = frame.Position.Y.Offset,
					w = frame.Size.X.Offset,
					h = minimized and fullHeight or frame.Size.Y.Offset,
				}
				saveState()
			end

			-- keep the header reachable no matter where it is dragged
			local function clampToScreen()
				local s = math.max(scale.Scale, 0.1)
				local vp = viewport()
				local w = frame.Size.X.Offset * s
				local x = frame.Position.X.Offset * s
				local y = frame.Position.Y.Offset * s
				x = math.clamp(x, 64 - w, vp.X - 64)
				y = math.clamp(y, 0, vp.Y - HEADER_H * s)
				frame.Position = UDim2.fromOffset(x / s, y / s)
			end
			window.clampToScreen = clampToScreen

			local function relayoutHeader()
				title.Size = UDim2.new(1, -(buttonCount * BTN + 52), 1, 0)
				if pill then
					pill.Position = UDim2.new(1, -(6 + buttonCount * BTN + 4), 0.5, 0)
				end
			end

			function window.addButton(name, text, onClick)
				local index = buttonCount
				buttonCount += 1
				local button = Instance.new("TextButton")
				button.Name = name
				button.AnchorPoint = Vector2.new(1, 0.5)
				button.BackgroundColor3 = WHITE
				button.BackgroundTransparency = 1
				button.Position = UDim2.new(1, -(6 + index * BTN), 0.5, 0)
				button.Size = UDim2.fromOffset(BTN - 2, BTN - 2)
				button.AutoButtonColor = false
				button.Font = Enum.Font.GothamBold
				button.Text = text
				button.TextColor3 = T.muted
				button.TextSize = 13
				button.ZIndex = 3
				button.Parent = header
				round(button, 6)
				button.MouseEnter:Connect(function()
					tween(button, 0.12, { TextColor3 = WHITE, BackgroundTransparency = 0.86 })
				end)
				button.MouseLeave:Connect(function()
					tween(button, 0.15, { TextColor3 = T.muted, BackgroundTransparency = 1 })
				end)
				button.Activated:Connect(onClick)
				window.buttons[name] = button
				relayoutHeader()
				return button
			end

			function window.setShown(on)
				window.shown = on and true or false
				if on then
					scale.Scale = cfg.scale * 0.94
					frame.BackgroundTransparency = 0.5
					screen.Enabled = true
					tween(scale, 0.16, { Scale = cfg.scale })
					tween(frame, 0.22, { BackgroundTransparency = 0.04 })
				else
					screen.Enabled = false
				end
			end

			-- ----- resize handles (right edge, bottom edge, corner) -----
			local active = nil
			local function beginAction(kind, input, mode)
				if window.locked then return end
				active = {
					kind = kind,
					mode = mode,
					pointer = Vector2.new(input.Position.X, input.Position.Y),
					position = frame.Position,
					size = frame.Size,
				}
			end

			local handles = {}
			local function makeHandle(name, anchor, position, size, mode, zindex)
				local handle = Instance.new("TextButton")
				handle.Name = name
				handle.AnchorPoint = anchor
				handle.BackgroundTransparency = 1
				handle.BorderSizePixel = 0
				handle.Position = position
				handle.Size = size
				handle.ZIndex = zindex
				handle.AutoButtonColor = false
				handle.Text = ""
				handle.Parent = frame
				table.insert(handles, handle)
				handle.InputBegan:Connect(function(input)
					if not isPointerStart(input) then return end
					bringToFront()
					beginAction("resize", input, mode)
				end)
				return handle
			end

			makeHandle("ResizeRight", Vector2.new(1, 0), UDim2.new(1, 0, 0, HEADER_H), UDim2.new(0, 7, 1, -(HEADER_H + 22)), { x = true, y = false }, 48)
			makeHandle("ResizeBottom", Vector2.new(0, 1), UDim2.new(0, 0, 1, 0), UDim2.new(1, -22, 0, 7), { x = false, y = true }, 48)
			local grip = makeHandle("SertyResizeGrip", Vector2.new(1, 1), UDim2.new(1, 0, 1, 0), UDim2.fromOffset(22, 22), { x = true, y = true }, 50)
			for index, lineSpec in ipairs({ { -6, 4 }, { -11, 8 }, { -15, 11 } }) do
				local line = Instance.new("Frame")
				line.Name = "GripLine" .. index
				line.AnchorPoint = Vector2.new(0.5, 0.5)
				line.BackgroundColor3 = WHITE
				line.BackgroundTransparency = 0.45
				line.BorderSizePixel = 0
				line.Position = UDim2.new(1, lineSpec[1], 1, lineSpec[1])
				line.Rotation = -45
				line.Size = UDim2.fromOffset(lineSpec[2], 1)
				line.ZIndex = 51
				line.Parent = grip
				round(line, 2)
			end
			window.grip = grip

			-- ----- header buttons (right to left) -----
			if cfg.closable then
				window.addButton("Close", "✕", function()
					window.setShown(false)
					if cfg.onClose then cfg.onClose() end
				end)
			end

			local function toggleMinimize()
				minimized = not minimized
				local height = frame.Size.Y.Offset
				if minimized then
					fullHeight = height
					body.Visible = false
					for _, h in ipairs(handles) do h.Visible = false end
					tween(frame, 0.18, { Size = UDim2.fromOffset(frame.Size.X.Offset, HEADER_H) })
				else
					tween(frame, 0.18, { Size = UDim2.fromOffset(frame.Size.X.Offset, fullHeight) })
					task.delay(0.12, function()
						body.Visible = true
						for _, h in ipairs(handles) do h.Visible = true end
					end)
				end
				window.buttons.Minimize.Text = minimized and "+" or "-"
				persist()
			end
			window.addButton("Minimize", "-", toggleMinimize)

			window.addButton("LockBtn", "🔓", function()
				window.locked = not window.locked
				window.buttons.LockBtn.Text = window.locked and "🔒" or "🔓"
			end).TextSize = 11

			-- count pill (animals / enabled features)
			pill = Instance.new("TextLabel")
			pill.Name = "CountPill"
			pill.AnchorPoint = Vector2.new(1, 0.5)
			pill.Size = UDim2.fromOffset(24, 14)
			pill.BackgroundColor3 = WHITE
			pill.BorderSizePixel = 0
			pill.Font = Enum.Font.GothamBold
			pill.Text = "0"
			pill.TextColor3 = Color3.fromRGB(8, 8, 10)
			pill.TextSize = 10
			pill.Visible = false
			pill.ZIndex = 3
			pill.Parent = header
			round(pill, 7)
			window.pill = pill
			relayoutHeader()

			-- ----- drag from the header -----
			local lastClick = 0
			header.InputBegan:Connect(function(input)
				bringToFront()
				if isPointerStart(input) then
					local now = os.clock()
					if now - lastClick < 0.3 then -- double-click the header to collapse / expand
						lastClick = 0
						toggleMinimize()
						return
					end
					lastClick = now
					beginAction("drag", input)
				end
			end)
			frame.InputBegan:Connect(function(input)
				if isPointerStart(input) then bringToFront() end
			end)

			UserInputService.InputChanged:Connect(function(input)
				if not active then return end
				if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
				local s = math.max(scale.Scale, 0.1)
				local delta = (Vector2.new(input.Position.X, input.Position.Y) - active.pointer) / s
				if active.kind == "drag" then
					local vp = viewport()
					local w, h = frame.Size.X.Offset * s, frame.Size.Y.Offset * s
					local ax = (active.position.X.Offset + delta.X) * s
					local ay = (active.position.Y.Offset + delta.Y) * s
					local SNAP, PAD = 14, 8 -- magnetic screen edges
					if math.abs(ax - PAD) < SNAP then ax = PAD
					elseif math.abs(ax + w - (vp.X - PAD)) < SNAP then ax = vp.X - PAD - w end
					if math.abs(ay - PAD) < SNAP then ay = PAD
					elseif math.abs(ay + h - (vp.Y - PAD)) < SNAP then ay = vp.Y - PAD - h end
					frame.Position = UDim2.fromOffset(ax / s, ay / s)
					clampToScreen()
				else
					local width, height = active.size.X.Offset, active.size.Y.Offset
					if active.mode.x then width = math.clamp(width + delta.X, minW, maxW) end
					if active.mode.y then height = math.clamp(height + delta.Y, minH, maxH) end
					frame.Size = UDim2.fromOffset(width, height)
					if not minimized then fullHeight = height end
				end
			end)
			UserInputService.InputEnded:Connect(function(input)
				if active and isPointerStart(input) then
					active = nil
					persist()
				end
			end)

			table.insert(windows, window)
			return window
		end

		local animals = makeWindow({
			name = "SertyAnimalsPanel", frameName = "SertyAnimalsPanelFrame", title = "Animals",
			position = UDim2.new(0, 27, 0, 56), size = UDim2.fromOffset(252, 336),
			minSize = Vector2.new(214, 230), maxSize = Vector2.new(640, 900),
			scale = 0.88, scaleKey = "ANIMALS", order = 2147483643,
		})
		local settingsWindow = makeWindow({
			name = "SertySettingsPanel", frameName = "SertySettingsPanelFrame", title = "Settings",
			position = UDim2.new(0, 292, 0, 56), size = UDim2.fromOffset(272, 336),
			minSize = Vector2.new(214, 180), maxSize = Vector2.new(640, 900),
			scale = 0.88, scaleKey = "SETTINGS", order = 2147483642, closable = true,
			onClose = function() end,
		})

		-- ----- animals window body -----
		local cardsHolder = Instance.new("Frame")
		cardsHolder.Name = "CardsHolder"
		cardsHolder.BackgroundTransparency = 1
		cardsHolder.BorderSizePixel = 0
		cardsHolder.ClipsDescendants = true
		cardsHolder.Position = UDim2.fromOffset(6, 4)
		cardsHolder.Size = UDim2.new(1, -12, 1, -90)
		cardsHolder.Parent = animals.body

		local statusLabel = Instance.new("TextLabel")
		statusLabel.Name = "StatusMessageLabel"
		statusLabel.BackgroundTransparency = 1
		statusLabel.Position = UDim2.fromOffset(8, 40)
		statusLabel.Size = UDim2.new(1, -16, 1, -130)
		statusLabel.ZIndex = 0
		statusLabel.Font = Enum.Font.GothamBold
		statusLabel.Text = "There are no animals"
		statusLabel.TextColor3 = T.muted
		statusLabel.TextSize = 11
		statusLabel.TextWrapped = true
		statusLabel.Visible = false
		statusLabel.Parent = animals.body

		local divider = Instance.new("Frame")
		divider.Name = "Divider"
		divider.BackgroundColor3 = T.stroke
		divider.BackgroundTransparency = 0.55
		divider.BorderSizePixel = 0
		divider.AnchorPoint = Vector2.new(0, 1)
		divider.Position = UDim2.new(0, 8, 1, -80)
		divider.Size = UDim2.new(1, -16, 0, 1)
		divider.Parent = animals.body

		local metricsHolder = Instance.new("Frame")
		metricsHolder.Name = "MetricsHolder"
		metricsHolder.BackgroundTransparency = 1
		metricsHolder.BorderSizePixel = 0
		metricsHolder.Position = UDim2.new(0, 6, 1, -76)
		metricsHolder.Size = UDim2.new(1, -12, 0, 28)
		metricsHolder.Parent = animals.body

		local actionsFrame = Instance.new("Frame")
		actionsFrame.Name = "Actions"
		actionsFrame.AnchorPoint = Vector2.new(0, 1)
		actionsFrame.BackgroundTransparency = 1
		actionsFrame.BorderSizePixel = 0
		actionsFrame.Position = UDim2.new(0, 6, 1, -8)
		actionsFrame.Size = UDim2.new(1, -12, 0, 38)
		actionsFrame.Parent = animals.body
		local actionsList = Instance.new("UIListLayout")
		actionsList.FillDirection = Enum.FillDirection.Horizontal
		actionsList.Padding = UDim.new(0, 4)
		actionsList.SortOrder = Enum.SortOrder.LayoutOrder
		actionsList.VerticalAlignment = Enum.VerticalAlignment.Center
		actionsList.Parent = actionsFrame

		-- ----- settings window body -----
		local settingsHolder = Instance.new("Frame")
		settingsHolder.Name = "SettingsHolder"
		settingsHolder.BackgroundTransparency = 1
		settingsHolder.BorderSizePixel = 0
		settingsHolder.ClipsDescendants = true
		settingsHolder.Position = UDim2.fromOffset(6, 4)
		settingsHolder.Size = UDim2.new(1, -12, 1, -10)
		settingsHolder.Parent = settingsWindow.body

		-- ================= layout switching =================
		local savedProps = {}
		local function stash(obj)
			if obj and not savedProps[obj] then
				savedProps[obj] = {
					Parent = obj.Parent, Position = obj.Position, Size = obj.Size,
					AnchorPoint = obj.AnchorPoint, Visible = obj.Visible, LayoutOrder = obj.LayoutOrder,
				}
			end
		end
		local function restore(obj)
			local props = savedProps[obj]
			if not props then return end
			savedProps[obj] = nil
			if props.Parent and props.Parent.Parent then obj.Parent = props.Parent end
			obj.AnchorPoint = props.AnchorPoint
			obj.Position = props.Position
			obj.Size = props.Size
			obj.LayoutOrder = props.LayoutOrder
			obj.Visible = props.Visible
		end

		local currentLayout = 1
		local settingsShown = true

		local function cardsFrame()
			return _G.OrvynBrainrotActions and _G.OrvynBrainrotActions.Frame
		end

		local function applyLayout2()
			local cards = cardsFrame()
			stash(cards) stash(G.SettingsFrame) stash(G.Metrics)
			stash(G.FlashBtn) stash(G.BlockBtn) stash(G.ResetBtn)
			if cards then
				cards.Parent = cardsHolder
				cards.AnchorPoint = Vector2.new(0, 0)
				cards.Position = UDim2.fromScale(0, 0)
				cards.Size = UDim2.fromScale(1, 1)
				cards.Visible = true
			end
			G.SettingsFrame.Parent = settingsHolder
			G.SettingsFrame.AnchorPoint = Vector2.new(0, 0)
			G.SettingsFrame.Position = UDim2.fromScale(0, 0)
			G.SettingsFrame.Size = UDim2.fromScale(1, 1)
			G.SettingsFrame.Visible = true
			if G.Metrics then
				G.Metrics.Parent = metricsHolder
				G.Metrics.AnchorPoint = Vector2.new(0, 0)
				G.Metrics.Position = UDim2.fromScale(0, 0)
				G.Metrics.Size = UDim2.fromScale(1, 1)
				G.Metrics.Visible = true
			end
			for index, button in ipairs({ G.FlashBtn, G.BlockBtn, G.ResetBtn }) do
				button.Parent = actionsFrame
				button.LayoutOrder = index
				button.Size = UDim2.new(1 / 3, -3, 0, 38)
				button.Visible = true
			end
			main.Visible = false
			if not animals.shown then animals.setShown(true) end
			if settingsShown and not settingsWindow.shown then settingsWindow.setShown(true) end
			animals.clampToScreen()
			settingsWindow.clampToScreen()
			animals.bringToFront()
		end

		local function applyLayout1()
			animals.setShown(false)
			settingsWindow.setShown(false)
			restore(G.ResetBtn) restore(G.BlockBtn) restore(G.FlashBtn)
			restore(G.Metrics) restore(G.SettingsFrame) restore(cardsFrame())
			main.Visible = true
			local cards = cardsFrame()
			if cards then cards.Visible = lastTab == "Animals" end
			G.SettingsFrame.Visible = lastTab == "Settings"
			if type(showTab) == "function" then pcall(showTab, lastTab, true) end
		end

		local function setLayout(layout, silent)
			layout = (layout == 2) and 2 or 1
			if layout == currentLayout and silent ~= "force" then return end
			currentLayout = layout
			if layout == 2 then applyLayout2() else applyLayout1() end
			_G.OrvynLayout = layout
			hubGui:SetAttribute("OrvynLayout", layout)
			pcall(function() fn10() end)
			if not silent then notify("Layout " .. layout) end
		end

		-- Animals window header: gear (settings window) + swap (back to layout 1)
		animals.addButton("Gear", "⚙", function()
			settingsShown = not settingsShown
			settingsWindow.setShown(settingsShown and currentLayout == 2)
			if settingsShown then settingsWindow.bringToFront() end
		end)
		animals.addButton("SwapLayout", "⇄", function() setLayout(1) end)
		settingsWindow.cfg.onClose = function() settingsShown = false end

		-- Hub header: the ONLY layout switch (a small button on top of the GUI)
		if G.Header then
			local swap = G.Header:FindFirstChild("LayoutBtn") or Instance.new("TextButton")
			swap.Name = "LayoutBtn"
			swap.AnchorPoint = Vector2.new(1, 0.5)
			swap.BackgroundColor3 = T.bg3
			swap.Position = UDim2.new(1, -30, 0.5, 0)
			swap.Size = UDim2.fromOffset(20, 20)
			swap.AutoButtonColor = false
			swap.Font = Enum.Font.GothamBold
			swap.Text = "⇄"
			swap.TextColor3 = T.muted
			swap.TextSize = 12
			swap.ZIndex = 5
			swap.Parent = G.Header
			if not swap:FindFirstChildOfClass("UICorner") then
				round(swap, 8)
				outline(swap, T.stroke, 0.5, 1)
			end
			swap.MouseEnter:Connect(function() tween(swap, 0.12, { BackgroundColor3 = T.stroke, TextColor3 = WHITE }) end)
			swap.MouseLeave:Connect(function() tween(swap, 0.15, { BackgroundColor3 = T.bg3, TextColor3 = T.muted }) end)
			swap.Activated:Connect(function() setLayout(2) end)
		end

		-- make sure the old "Layout 2 (Split GUI)" settings row is gone
		local oldRow = G.SettingsFrame and G.SettingsFrame:FindFirstChild("ORVYN_LayoutRow")
		if oldRow then oldRow:Destroy() end

		-- ================= Flash ready light =================
		-- green = ready, red = cooldown, amber = queued (will fire the moment it is ready)
		local flashDot
		if G.FlashBtn then
			flashDot = Instance.new("Frame")
			flashDot.Name = "ReadyDot"
			flashDot.AnchorPoint = Vector2.new(1, 0)
			flashDot.Position = UDim2.new(1, -6, 0, 6)
			flashDot.Size = UDim2.fromOffset(7, 7)
			flashDot.BackgroundColor3 = Color3.fromRGB(55, 220, 125)
			flashDot.BorderSizePixel = 0
			flashDot.ZIndex = 20
			flashDot.Parent = G.FlashBtn
			round(flashDot, 4)
			task.spawn(function()
				while hubGui.Parent do
					local ready = true
					if type(_G.OrvynFlashIsReady) == "function" then
						local okReady, value = pcall(_G.OrvynFlashIsReady)
						ready = okReady and value or false
					end
					local queued = _G.OrvynFlashQueued == true
					local color = queued and Color3.fromRGB(255, 190, 60)
						or (ready and Color3.fromRGB(55, 220, 125) or Color3.fromRGB(242, 65, 72))
					if flashDot.Parent then
						tween(flashDot, 0.15, { BackgroundColor3 = color })
						G.FlashBtn.TextTransparency = (ready or queued) and 0 or 0.45
					end
					task.wait(0.1)
				end
			end)
		end

		-- ================= helpers for rows =================
		local function rowSwitch(row)
			for _, child in ipairs(row:GetChildren()) do
				if child:IsA("TextButton") and child.Size.X.Offset <= 40 then return child end
			end
			return nil
		end
		local function fireSignal(signal, ...)
			if type(firesignal) == "function" then
				pcall(firesignal, signal, ...)
			elseif type(getconnections) == "function" then
				local args = { ... }
				pcall(function()
					for _, connection in ipairs(getconnections(signal)) do
						connection:Fire(table.unpack(args))
					end
				end)
			end
		end

		-- ================= removed features =================
		-- Defense Radius slider, Flash After Defender, Prolong Reset In Defense,
		-- Auto Clone and both Grab On Leave rows. If one was still ON from an old
		-- save it is switched off first, then the row is deleted.
		if G.SettingsFrame then
			for _, name in ipairs({
				"DefenseRadiusRow", "DefenseRadiusSlider", "FLASH_AFTER_DEFENDERRow", "PROLONG_RESETRow",
				"AUTO_CLONERow", "GRAB_ON_LEAVE_CLONERow", "GRAB_ON_LEAVE_FLASHRow",
			}) do
				local row = G.SettingsFrame:FindFirstChild(name)
				if row then
					local sw = rowSwitch(row)
					if sw and sw:GetAttribute("Enabled") == true then fireSignal(sw.Activated) end
					row:Destroy()
				end
			end
		end

		-- ================= row hover effect (subtle) =================
		local function polishRow(row)
			if not row:IsA("Frame") or not row.Name:match("Row$") or row:GetAttribute("OrvynPolished") then return end
			row:SetAttribute("OrvynPolished", true)
			local stroke = row:FindFirstChildOfClass("UIStroke")
			if not stroke then return end
			local before
			row.MouseEnter:Connect(function()
				before = stroke.Transparency
				tween(stroke, 0.14, { Transparency = math.max(before - 0.3, 0) })
			end)
			row.MouseLeave:Connect(function()
				if before then
					tween(stroke, 0.18, { Transparency = before })
					before = nil
				end
			end)
		end
		if G.SettingsFrame then
			for _, row in ipairs(G.SettingsFrame:GetChildren()) do polishRow(row) end
			G.SettingsFrame.ChildAdded:Connect(polishRow)
		end

		-- ================= saved configs =================
		-- Every on/off switch in Settings, PvP mode and GUI transparency are saved
		-- to orvyn_config.json and restored the next time the script runs.
		local CONFIG_FILE = "orvyn_config.json"
		local config = { toggles = {} }
		pcall(function()
			if type(isfile) == "function" and type(readfile) == "function" and isfile(CONFIG_FILE) then
				local decoded = HttpService:JSONDecode(readfile(CONFIG_FILE))
				if type(decoded) == "table" then
					config = decoded
					if type(config.toggles) ~= "table" then config.toggles = {} end
				end
			end
		end)

		local function collectConfig()
			local data = { toggles = {} }
			if G.SettingsFrame then
				for _, row in ipairs(G.SettingsFrame:GetChildren()) do
					if row:IsA("Frame") and row.Name:match("Row$") then
						local sw = rowSwitch(row)
						if sw and sw:GetAttribute("Enabled") ~= nil then
							data.toggles[row.Name] = sw:GetAttribute("Enabled") == true
						end
					end
				end
			end
			data.pvpMode = hubGui:GetAttribute("PvPMode")
			data.guiTransparency = hubGui:GetAttribute("GuiTransparency")
			local speedBox = hubGui:FindFirstChild("CarpetSpeedValue", true)
			local speedNum = speedBox and tonumber(speedBox.Text)
			data.carpetSpeed = speedNum or config.carpetSpeed
			return data
		end

		task.spawn(function()
			task.wait(1.2)
			-- restore
			if G.SettingsFrame then
				for _, row in ipairs(G.SettingsFrame:GetChildren()) do
					local saved = nil
					if row:IsA("Frame") then saved = config.toggles[row.Name] end
					if saved ~= nil then
						local sw = rowSwitch(row)
						if sw and (sw:GetAttribute("Enabled") == true) ~= (saved == true) then
							fireSignal(sw.Activated)
							task.wait(0.08)
						end
					end
				end
			end
			if config.pvpMode == "Flash" and G.FlashModeButton and hubGui:GetAttribute("PvPMode") ~= "Flash" then
				fireSignal(G.FlashModeButton.Activated)
			elseif config.pvpMode == "Clone" and G.CloneModeButton and hubGui:GetAttribute("PvPMode") ~= "Clone" then
				fireSignal(G.CloneModeButton.Activated)
			end
			-- restore Carpet Speed value
			do
				local savedSpeed = tonumber(config.carpetSpeed)
				local speedBox
				for _ = 1, 20 do
					speedBox = hubGui:FindFirstChild("CarpetSpeedValue", true)
					if speedBox then break end
					task.wait(0.25)
				end
				if savedSpeed and speedBox then
					speedBox.Text = tostring(math.clamp(math.floor(savedSpeed + 0.5), 0, 500))
					fireSignal(speedBox.FocusLost, true)
				end
			end
			local transparency = tonumber(config.guiTransparency)
			if transparency and G.TextBox then
				G.TextBox.Text = tostring(transparency)
				fireSignal(G.TextBox.FocusLost, true)
			end

			-- save whenever something changes
			local last = ""
			while hubGui.Parent do
				task.wait(1)
				local okEncode, encoded = pcall(function() return HttpService:JSONEncode(collectConfig()) end)
				if okEncode and encoded ~= last then
					last = encoded
					if type(writefile) == "function" then pcall(writefile, CONFIG_FILE, encoded) end
				end
			end
		end)

		-- ================= live loops =================
		-- animated borders
		RunService.Heartbeat:Connect(function(dt)
			for _, gradient in ipairs(borderGradients) do
				if gradient.Parent then gradient.Rotation = (gradient.Rotation + dt * 45) % 360 end
			end
		end)

		-- keep layout-2 pieces visible even if tab code tries to hide them, and update counters
		task.spawn(function()
			while hubGui.Parent do
				if currentLayout == 2 then
					local cards = cardsFrame()
					if cards and not cards.Visible then cards.Visible = true end
					if not G.SettingsFrame.Visible then G.SettingsFrame.Visible = true end
					if G.Metrics and not G.Metrics.Visible then G.Metrics.Visible = true end
					if main.Visible then main.Visible = false end
					local count = 0
					if cards then
						for _, item in ipairs(cards:GetDescendants()) do
							if item:IsA("Frame") and item:GetAttribute("PetName") ~= nil then count += 1 end
						end
					end
					statusLabel.Visible = count == 0
					animals.pill.Text = tostring(count)
					animals.pill.Visible = count > 0
					local enabledCount = tonumber(hubGui:GetAttribute("OrvynEnabledCount")) or 0
					settingsWindow.pill.Text = tostring(enabledCount)
					settingsWindow.pill.Visible = enabledCount > 0
				end
				task.wait(0.3)
			end
		end)

		-- ================= keep every window on screen =================
		local function keepOnScreen(obj)
			if not (obj and obj.Parent and obj.Visible) then return end
			local camera = workspace.CurrentCamera
			if not camera then return end
			local vp = camera.ViewportSize
			local position, size = obj.AbsolutePosition, obj.AbsoluteSize
			if size.X <= 0 or size.Y <= 0 then return end
			local margin = 44
			local dx, dy = 0, 0
			if position.X + size.X < margin then dx = margin - (position.X + size.X)
			elseif position.X > vp.X - margin then dx = (vp.X - margin) - position.X end
			if position.Y < 0 then dy = -position.Y
			elseif position.Y > vp.Y - margin then dy = (vp.Y - margin) - position.Y end
			if dx ~= 0 or dy ~= 0 then
				local p = obj.Position
				obj.Position = UDim2.new(p.X.Scale, p.X.Offset + dx, p.Y.Scale, p.Y.Offset + dy)
			end
		end

		local function findFloatingGui()
			local containers = { localPlayer:FindFirstChild("PlayerGui"), game:GetService("CoreGui") }
			if type(gethui) == "function" then pcall(function() table.insert(containers, gethui()) end) end
			for _, container in ipairs(containers) do
				if container then
					local found = container:FindFirstChild("OrvynFloatingControls")
					if found then return found end
				end
			end
			return nil
		end

		task.spawn(function()
			local floatingGui = findFloatingGui()
			while hubGui.Parent do
				task.wait(0.7)
				if not pointerDown then
					keepOnScreen(main)
					keepOnScreen(animals.frame)
					keepOnScreen(settingsWindow.frame)
					if not (floatingGui and floatingGui.Parent) then floatingGui = findFloatingGui() end
					if floatingGui then
						for _, child in ipairs(floatingGui:GetChildren()) do
							if child:IsA("Frame") then keepOnScreen(child) end
						end
					end
				end
			end
		end)

		-- start in the saved layout
		if tonumber(_G.OrvynLayout) == 2 then
			setLayout(2, "force")
		else
			hubGui:SetAttribute("OrvynLayout", 1)
		end
	end)
	if not ok then warn("[Orvyn Layouts] failed: " .. tostring(err)) end
end)

--==============================================================
-- ORVYN UI v5 - main GUI upgrade (visual only, no logic touched)
-- glass surfaces, light-sweep header line, hover/press feedback on every
-- button, animated open, tab underline glow, softer scrollbars, crisp strokes.
--==============================================================
task.spawn(function()
	task.wait(1.6)
	local ok, err = pcall(function()
		local T = _G.OrvynTheme
		local TweenService = game:GetService("TweenService")
		local RunService = game:GetService("RunService")
		local screen = G.ClosestPlotAnimals_GUI
		if not screen then return end
		local main = G.MainFrame
		if not main then return end
		local fast = TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		local pop = TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

		-- 1) glass surface: deeper, more opaque, with a vertical sheen and a crisp edge
		pcall(function()
			main.BackgroundColor3 = T.bg1
			main.BackgroundTransparency = 0.12
			local corner = main:FindFirstChildOfClass("UICorner") or Instance.new("UICorner", main)
			corner.CornerRadius = UDim.new(0, 14)
			local stroke = main:FindFirstChild("OrvynV5Stroke") or Instance.new("UIStroke")
			stroke.Name = "OrvynV5Stroke"
			stroke.Color = Color3.fromRGB(255, 255, 255)
			stroke.Transparency = 0.82
			stroke.Thickness = 1
			stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			stroke.Parent = main
			local sheen = Instance.new("Frame")
			sheen.Name = "OrvynV5Sheen"
			sheen.Size = UDim2.fromScale(1, 1)
			sheen.BackgroundColor3 = Color3.new(1, 1, 1)
			sheen.BorderSizePixel = 0
			sheen.Active = false
			sheen.ZIndex = 1
			sheen.Parent = main
			Instance.new("UICorner", sheen).CornerRadius = UDim.new(0, 14)
			local g = Instance.new("UIGradient")
			g.Rotation = 90
			g.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.93),
				NumberSequenceKeypoint.new(0.35, 1),
				NumberSequenceKeypoint.new(1, 0.97),
			})
			g.Parent = sheen
		end)

		-- 2) header: darker bar + a slow light sweep along its bottom edge
		pcall(function()
			local header = G.Header
			if not header then return end
			header.BackgroundColor3 = T.bg0
			header.BackgroundTransparency = 0.25
			local line = Instance.new("Frame")
			line.Name = "OrvynV5HeaderLine"
			line.AnchorPoint = Vector2.new(0, 1)
			line.Position = UDim2.fromScale(0, 1)
			line.Size = UDim2.new(1, 0, 0, 1)
			line.BackgroundColor3 = Color3.new(1, 1, 1)
			line.BorderSizePixel = 0
			line.ZIndex = (header.ZIndex or 1) + 3
			line.Parent = header
			local g = Instance.new("UIGradient")
			g.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.4, 0.75),
				NumberSequenceKeypoint.new(0.5, 0.15),
				NumberSequenceKeypoint.new(0.6, 0.75),
				NumberSequenceKeypoint.new(1, 1),
			})
			g.Parent = line
			task.spawn(function()
				local t = 0
				local conn
				conn = RunService.RenderStepped:Connect(function(dt)
					if not line.Parent then conn:Disconnect() return end
					t = (t + dt * 0.35) % 2
					g.Offset = Vector2.new(-1 + t, 0)
				end)
			end)
		end)

		-- 3) open animation: scale + fade the whole window in
		pcall(function()
			local scale = main:FindFirstChild("OrvynV5Open") or Instance.new("UIScale")
			scale.Name = "OrvynV5Open"
			scale.Scale = 0.93
			scale.Parent = main
			TweenService:Create(scale, pop, { Scale = 1 }):Play()
		end)

		-- 4) buttons: hover brighten + press squish
		local hooked = {}
		local function hook(btn)
			if hooked[btn] then return end
			if not (btn:IsA("TextButton") or btn:IsA("ImageButton")) then return end
			if btn.Name == "OrvynDragHandle" then return end
			hooked[btn] = true
			local base = btn.BackgroundTransparency
			local scale = Instance.new("UIScale")
			scale.Name = "OrvynV5Press"
			scale.Parent = btn
			btn.MouseEnter:Connect(function()
				pcall(function()
					base = btn.BackgroundTransparency
					if base < 1 then
						TweenService:Create(btn, fast, { BackgroundTransparency = math.max(base - 0.12, 0) }):Play()
					end
				end)
			end)
			btn.MouseLeave:Connect(function()
				pcall(function()
					TweenService:Create(btn, fast, { BackgroundTransparency = base }):Play()
					TweenService:Create(scale, fast, { Scale = 1 }):Play()
				end)
			end)
			btn.MouseButton1Down:Connect(function()
				TweenService:Create(scale, TweenInfo.new(0.08), { Scale = 0.95 }):Play()
			end)
			btn.MouseButton1Up:Connect(function()
				TweenService:Create(scale, TweenInfo.new(0.22, Enum.EasingStyle.Back), { Scale = 1 }):Play()
			end)
		end
		for _, d in ipairs(screen:GetDescendants()) do pcall(hook, d) end
		screen.DescendantAdded:Connect(function(d) task.defer(function() pcall(hook, d) end) end)

		-- 5) scrollbars: thin, soft, no arrows
		local function slim(d)
			if d:IsA("ScrollingFrame") then
				pcall(function()
					d.ScrollBarThickness = 3
					d.ScrollBarImageColor3 = T.accent2
					d.ScrollBarImageTransparency = 0.55
					d.TopImage = d.MidImage
					d.BottomImage = d.MidImage
				end)
			end
		end
		for _, d in ipairs(screen:GetDescendants()) do slim(d) end
		screen.DescendantAdded:Connect(function(d) task.defer(slim, d) end)

		-- 6) action dock: rounder, with a subtle top divider
		pcall(function()
			local dock = G.ActionDock
			if not dock then return end
			dock.BackgroundColor3 = T.bg0
			dock.BackgroundTransparency = math.min(dock.BackgroundTransparency, 0.3)
			local div = Instance.new("Frame")
			div.Name = "OrvynV5DockLine"
			div.Size = UDim2.new(1, 0, 0, 1)
			div.BackgroundColor3 = Color3.new(1, 1, 1)
			div.BackgroundTransparency = 0.9
			div.BorderSizePixel = 0
			div.ZIndex = (dock.ZIndex or 1) + 2
			div.Parent = dock
			for _, b in ipairs(dock:GetChildren()) do
				if b:IsA("GuiButton") then
					local c = b:FindFirstChildOfClass("UICorner") or Instance.new("UICorner", b)
					c.CornerRadius = UDim.new(0, 10)
					local st = b:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke", b)
					st.Color = Color3.new(1, 1, 1)
					st.Transparency = 0.8
					st.Thickness = 1
				end
			end
		end)

		-- 7) tab bar: tab buttons get pill corners
		pcall(function()
			if not G.TabBar then return end
			for _, b in ipairs(G.TabBar:GetDescendants()) do
				if b:IsA("GuiButton") then
					local c = b:FindFirstChildOfClass("UICorner") or Instance.new("UICorner", b)
					c.CornerRadius = UDim.new(0, 8)
				end
			end
		end)

		print("[Orvyn] UI v5 applied")
	end)
	if not ok then warn("[Orvyn UI v5] failed: " .. tostring(err)) end
end)

return G.ClosestPlotAnimals_GUI