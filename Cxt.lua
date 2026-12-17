-- Logger Removed By [Weekly]
-- discord.gg/czsources

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local existingGui = playerGui:FindFirstChild("NineFlashTpGui")
if existingGui then
	existingGui:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "NineFlashTpGui"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.DisplayOrder = 999
screenGui.Parent = playerGui

local backgroundIds = {
	"rbxassetid://82663575615996",
	"rbxassetid://118113342284776",
	"rbxassetid://104386442898476",
	"rbxassetid://139373696666528"
}

-- ===================== CONFIG PERSISTENTE =====================
local configFolder = playerGui:FindFirstChild("NineFlashTpConfig")
if not configFolder then
	configFolder = Instance.new("Folder")
	configFolder.Name = "NineFlashTpConfig"
	configFolder.Parent = playerGui
end

local function loadValue(name, default)
	local obj = configFolder:FindFirstChild(name)
	if obj and obj:IsA("StringValue") then
		return obj.Value
	end
	return default
end

local function saveValue(name, value)
	local obj = configFolder:FindFirstChild(name)
	if not obj then
		obj = Instance.new("StringValue")
		obj.Name = name
		obj.Parent = configFolder
	end
	obj.Value = tostring(value)
end

local function loadBool(name, default)
	local v = loadValue(name, nil)
	if v == nil then return default end
	return v == "true"
end

local function loadNumber(name, default)
	local v = loadValue(name, nil)
	if v == nil then return default end
	return tonumber(v) or default
end

local currentBgId = loadValue("BgId", backgroundIds[1])

local LP = player
local _tick = tick
local _V3zero = Vector3.zero
local _V3new = Vector3.new
local _CFnew = CFrame.new
local _huge = math.huge

-- ===================== ANTI RAGDOLL =====================
local AntiRagdollV1 = {}
local BOOST_SPEED = 400
local AR_DEFAULT_SPEED = 16

local stateV1 = {
	active = false,
	isBoosting = false,
	cachedChar = nil,
	ragdollConnections = {},
}

local function disconnectAllV1()
	for _, conn in ipairs(stateV1.ragdollConnections) do
		pcall(function() conn:Disconnect() end)
	end
	stateV1.ragdollConnections = {}
end

local function cacheCharacterV1()
	local char = LP.Character
	if not char then return false end
	local hum = char:FindFirstChildOfClass("Humanoid")
	local root = char:FindFirstChild("HumanoidRootPart")
	if not hum or not root then return false end
	stateV1.cachedChar = { character = char, humanoid = hum, root = root }
	return true
end

local function isRagdolledV1()
	if not stateV1.cachedChar or not stateV1.cachedChar.humanoid then return false end
	local st = stateV1.cachedChar.humanoid:GetState()
	return st == Enum.HumanoidStateType.Physics
		or st == Enum.HumanoidStateType.Ragdoll
		or st == Enum.HumanoidStateType.FallingDown
end

local function forceExitRagdollV1()
	if not stateV1.cachedChar then return end
	local hum = stateV1.cachedChar.humanoid
	local root = stateV1.cachedChar.root
	pcall(function()
		LP:SetAttribute("RagdollEndTime", workspace:GetServerTimeNow())
	end)
	for _, d in ipairs(stateV1.cachedChar.character:GetDescendants()) do
		if d:IsA("BallSocketConstraint") or (d:IsA("Attachment") and string.find(d.Name, "RagdollAttachment")) then
			pcall(function() d:Destroy() end)
		end
	end
	if not stateV1.isBoosting then
		stateV1.isBoosting = true
		hum.WalkSpeed = BOOST_SPEED
	end
	if hum.Health > 0 then
		pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
	end
	root.Anchored = false
end

local function heartbeatLoopV1()
	while stateV1.active do
		task.wait()
		if isRagdolledV1() then
			forceExitRagdollV1()
		elseif stateV1.isBoosting and not isRagdolledV1() then
			stateV1.isBoosting = false
			if stateV1.cachedChar and stateV1.cachedChar.humanoid then
				stateV1.cachedChar.humanoid.WalkSpeed = AR_DEFAULT_SPEED
			end
		end
	end
end

function AntiRagdollV1.start()
	if stateV1.active then return end
	AntiRagdollV1.stop()
	if not cacheCharacterV1() then return end
	stateV1.active = true
	stateV1.isBoosting = false
	local camConn = RunService.RenderStepped:Connect(function()
		local cam = workspace.CurrentCamera
		if cam and stateV1.cachedChar and stateV1.cachedChar.humanoid then
			cam.CameraSubject = stateV1.cachedChar.humanoid
		end
	end)
	table.insert(stateV1.ragdollConnections, camConn)
	local respawnConn = LP.CharacterAdded:Connect(function()
		stateV1.isBoosting = false
		task.wait(0.5)
		cacheCharacterV1()
	end)
	table.insert(stateV1.ragdollConnections, respawnConn)
	task.spawn(heartbeatLoopV1)
end

function AntiRagdollV1.stop()
	stateV1.active = false
	if stateV1.isBoosting and stateV1.cachedChar and stateV1.cachedChar.humanoid then
		stateV1.cachedChar.humanoid.WalkSpeed = AR_DEFAULT_SPEED
	end
	stateV1.isBoosting = false
	disconnectAllV1()
	stateV1.cachedChar = nil
end

function AntiRagdollV1.isRunning()
	return stateV1.active
end

local AntiRagdollV2 = {
	Enabled = false,
	Connection = nil,
	ResetCooldown = 0,
}

local function startAntiRagdollV2()
	if AntiRagdollV2.Connection then return end
	AntiRagdollV2.Enabled = true
	AntiRagdollV2.Connection = RunService.Heartbeat:Connect(function()
		if not AntiRagdollV2.Enabled then return end
		local char = LP.Character
		if not char then return end
		local hum = char:FindFirstChildOfClass("Humanoid")
		local root = char:FindFirstChild("HumanoidRootPart")
		if not hum or not root then return end
		if hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead then return end
		local state = hum:GetState()
		local now = _tick()
		if state == Enum.HumanoidStateType.Physics
			or state == Enum.HumanoidStateType.Ragdoll
			or state == Enum.HumanoidStateType.FallingDown then
			if now - AntiRagdollV2.ResetCooldown > 0.15 then
				AntiRagdollV2.ResetCooldown = now
				pcall(function()
					if hum:GetState() == Enum.HumanoidStateType.GettingUp then return end
					hum:ChangeState(Enum.HumanoidStateType.GettingUp)
					pcall(function() root.Velocity = _V3zero end)
					pcall(function() root.RotVelocity = _V3zero end)
					pcall(function() root.AssemblyLinearVelocity = _V3zero end)
					pcall(function() root.AssemblyAngularVelocity = _V3zero end)
					for _, obj in ipairs(char:GetDescendants()) do
						if obj:IsA("Motor6D") then obj.Enabled = true end
						if obj:IsA("Constraint") then obj.Enabled = true end
					end
					workspace.CurrentCamera.CameraSubject = hum
					local PM = LP:FindFirstChild("PlayerScripts") and LP.PlayerScripts:FindFirstChild("PlayerModule")
					if PM then
						local ok, CM = pcall(function() return require(PM:FindFirstChild("ControlModule")) end)
						if ok and CM and CM.Enable then pcall(function() CM:Enable() end) end
					end
					hum.AutoRotate = true
					hum.PlatformStand = false
					hum.Sit = false
				end)
			end
		end
	end)
end

local function stopAntiRagdollV2()
	AntiRagdollV2.Enabled = false
	if AntiRagdollV2.Connection then
		AntiRagdollV2.Connection:Disconnect()
		AntiRagdollV2.Connection = nil
	end
	AntiRagdollV2.ResetCooldown = 0
end

local antiRagdollMode = "off"

local function setAntiRagdollMode(mode)
	if AntiRagdollV1.isRunning() then AntiRagdollV1.stop() end
	if AntiRagdollV2.Enabled then stopAntiRagdollV2() end
	antiRagdollMode = mode
	if mode == "v1" then
		AntiRagdollV1.start()
	elseif mode == "v2" then
		startAntiRagdollV2()
	end
end

-- ===================== INFINITY JUMP =====================
local InfiniteJump = {
	enabled = false,
	jumpPower = 55,
	minVelocity = 35,
	fallClamp = -120,
	jumpConn = nil,
	presimConn = nil,
}

local function applyInfJumpBoost(root)
	if not root then return end
	local velocity = root.AssemblyLinearVelocity
	if velocity.Y < InfiniteJump.minVelocity then
		root.AssemblyLinearVelocity = _V3new(velocity.X, InfiniteJump.jumpPower, velocity.Z)
	end
	if velocity.Y < InfiniteJump.fallClamp then
		root.AssemblyLinearVelocity = _V3new(velocity.X, InfiniteJump.fallClamp, velocity.Z)
	end
end

local function onJumpRequest()
	if not InfiniteJump.enabled then return end
	local char = LP.Character
	if not char then return end
	local root = char:FindFirstChild("HumanoidRootPart")
	if root then
		pcall(function()
			root.AssemblyLinearVelocity = _V3new(
				root.AssemblyLinearVelocity.X,
				InfiniteJump.jumpPower,
				root.AssemblyLinearVelocity.Z
			)
		end)
	end
end

local function onPreSimulation()
	if not InfiniteJump.enabled then return end
	local char = LP.Character
	if not char then return end
	local hum = char:FindFirstChildOfClass("Humanoid")
	local root = char:FindFirstChild("HumanoidRootPart")
	if not hum or not root then return end

	local held = UserInputService:IsKeyDown(Enum.KeyCode.Space)
		or UserInputService:IsKeyDown(Enum.KeyCode.ButtonA)
		or (hum.Jump == true)

	if held then
		applyInfJumpBoost(root)
	else
		local v = root.AssemblyLinearVelocity
		if v.Y < InfiniteJump.fallClamp then
			root.AssemblyLinearVelocity = _V3new(v.X, InfiniteJump.fallClamp, v.Z)
		end
	end
end

local function connectInfJumpEvents()
	if InfiniteJump.jumpConn then InfiniteJump.jumpConn:Disconnect() end
	if InfiniteJump.presimConn then InfiniteJump.presimConn:Disconnect() end
	InfiniteJump.jumpConn = UserInputService.JumpRequest:Connect(onJumpRequest)
	InfiniteJump.presimConn = RunService.PreSimulation:Connect(onPreSimulation)
end

function InfiniteJump.start()
	if InfiniteJump.enabled then return end
	InfiniteJump.enabled = true
	connectInfJumpEvents()
end

function InfiniteJump.stop()
	InfiniteJump.enabled = false
	if InfiniteJump.jumpConn then
		InfiniteJump.jumpConn:Disconnect()
		InfiniteJump.jumpConn = nil
	end
	if InfiniteJump.presimConn then
		InfiniteJump.presimConn:Disconnect()
		InfiniteJump.presimConn = nil
	end
end

-- ===================== BAT COUNTER =====================
local BAT_COUNTER_SLAP_LIST = {
	"Bat", "Slap", "Iron Slap", "Gold Slap", "Diamond Slap",
	"Emerald Slap", "Ruby Slap", "Dark Matter Slap", "Flame Slap",
	"Nuclear Slap", "Galaxy Slap", "Glitched Slap"
}

local batCounterEnabled = false
local batCounterDebounce = false
local batCounterConn = nil

local function findBatForCounter()
	local char = LP.Character
	if not char then return nil end
	local backpack = LP:FindFirstChildOfClass("Backpack")
	for _, name in ipairs(BAT_COUNTER_SLAP_LIST) do
		local tool = char:FindFirstChild(name) or (backpack and backpack:FindFirstChild(name))
		if tool then return tool end
	end
	for _, child in ipairs(char:GetChildren()) do
		if child:IsA("Tool") then
			local n = child.Name:lower()
			if n:find("bat", 1, true) or n:find("slap", 1, true) then return child end
		end
	end
	if backpack then
		for _, child in ipairs(backpack:GetChildren()) do
			if child:IsA("Tool") then
				local n = child.Name:lower()
				if n:find("bat", 1, true) or n:find("slap", 1, true) then return child end
			end
		end
	end
	return nil
end

local function swingBatForCounter(bat, character)
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if bat.Parent ~= character and humanoid then
		pcall(function() humanoid:EquipTool(bat) end)
		task.wait(0.05)
	end
	local remote = bat:FindFirstChildOfClass("RemoteEvent") or bat:FindFirstChildOfClass("RemoteFunction")
	if remote and remote:IsA("RemoteEvent") then
		pcall(function() remote:FireServer() end)
		task.wait(0.1)
		pcall(function() remote:FireServer() end)
	else
		pcall(function() bat:Activate() end)
		task.wait(0.1)
		pcall(function() bat:Activate() end)
	end
end

local function stopBatCounterV1()
	if batCounterConn then
		batCounterConn:Disconnect()
		batCounterConn = nil
	end
	batCounterDebounce = false
	batCounterEnabled = false
end

local function startBatCounterV1()
	if batCounterConn then return end
	batCounterEnabled = true
	batCounterConn = RunService.Heartbeat:Connect(function()
		if not batCounterEnabled then return end
		if batCounterDebounce then return end
		local character = LP.Character
		if not character then return end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if not humanoid then return end
		local state = humanoid:GetState()
		if state == Enum.HumanoidStateType.Physics
			or state == Enum.HumanoidStateType.Ragdoll
			or state == Enum.HumanoidStateType.FallingDown then
			batCounterDebounce = true
			task.spawn(function()
				task.wait(0.15)
				local bat = findBatForCounter()
				if bat then swingBatForCounter(bat, character) end
				task.wait(0.3)
				batCounterDebounce = false
			end)
		end
	end)
end

local batCounterV2Enabled = false
local batCounterV2Debounce = false
local batCounterV2Conn = nil
local batCounterV2HitCooldown = false
local BAT_COUNTER_V2_SWING_CD = 0.08
local _lastBatCounterV2Time = 0
local _batCounterV2Cooldown = 0.01

local function isPlayerRagdolled(plr)
	if not plr or not plr.Character then return false end
	local hum = plr.Character:FindFirstChildOfClass("Humanoid")
	if not hum then return false end
	local state = hum:GetState()
	return state == Enum.HumanoidStateType.Physics
		or state == Enum.HumanoidStateType.Ragdoll
		or state == Enum.HumanoidStateType.FallingDown
end

local function hasAnimalEquipped(plr)
	if not plr or not plr.Character then return false end
	for _, child in ipairs(plr.Character:GetChildren()) do
		if child:IsA("Tool") then
			if child:FindFirstChild("Handle")
				or child.Name:find("Animal")
				or child.Name:find("Pet") then
				return true
			end
		end
	end
	return false
end

local function getAttackingPlayerWithAnimal()
	local myChar = LP.Character
	if not myChar then return nil end
	local myRoot = myChar:FindFirstChild("HumanoidRootPart")
	if not myRoot then return nil end
	local closest, minDist = nil, _huge
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LP and plr.Character and hasAnimalEquipped(plr) then
			local tRoot = plr.Character:FindFirstChild("HumanoidRootPart")
			local hum = plr.Character:FindFirstChildOfClass("Humanoid")
			if tRoot and hum and hum.Health > 0 then
				local dist = (tRoot.Position - myRoot.Position).Magnitude
				if dist < 12 and dist < minDist then
					minDist = dist
					closest = plr
				end
			end
		end
	end
	return closest
end

local function getBatV2Counter()
	local char = LP.Character
	if not char then return nil end
	for _, child in ipairs(char:GetChildren()) do
		if child:IsA("Tool") then
			local name = child.Name:lower()
			if name:find("bat") or name:find("slap") or name:find("sword") or name:find("knife") then
				return child
			end
		end
	end
	local bp = LP:FindFirstChildOfClass("Backpack")
	if bp then
		for _, child in ipairs(bp:GetChildren()) do
			if child:IsA("Tool") then
				local name = child.Name:lower()
				if name:find("bat") or name:find("slap") or name:find("sword") or name:find("knife") then
					child.Parent = char
					return child
				end
			end
		end
		for _, child in ipairs(bp:GetChildren()) do
			if child:IsA("Tool") then
				child.Parent = char
				return child
			end
		end
	end
	return nil
end

local function tryHitBatCounterV2()
	if batCounterV2HitCooldown then return end
	batCounterV2HitCooldown = true
	pcall(function()
		local bat = getBatV2Counter()
		if bat then
			bat:Activate()
			local ev = bat:FindFirstChildWhichIsA("RemoteEvent")
			if ev then ev:FireServer() end
		end
	end)
	task.delay(BAT_COUNTER_V2_SWING_CD, function() batCounterV2HitCooldown = false end)
end

local function executeBatCounterV2()
	local now = _tick()
	if now - (_lastBatCounterV2Time or 0) < (_batCounterV2Cooldown or 0.01) then return end
	if batCounterV2Debounce then return end
	batCounterV2Debounce = true
	_lastBatCounterV2Time = now
	local attacker = getAttackingPlayerWithAnimal()
	if not attacker then batCounterV2Debounce = false; return end
	if isPlayerRagdolled(attacker) then batCounterV2Debounce = false; return end
	if not hasAnimalEquipped(attacker) then batCounterV2Debounce = false; return end

	local function doCounterHit()
		local char = LP.Character
		if not char then return end
		local hrp = char:FindFirstChild("HumanoidRootPart")
		if not hrp then return end
		local attChar = attacker.Character
		if not attChar then return end
		local attRoot = attChar:FindFirstChild("HumanoidRootPart")
		if not attRoot then return end
		if not hasAnimalEquipped(attacker) then batCounterV2Debounce = false; return end
		if sethiddenproperty then
			pcall(sethiddenproperty, hrp, "PhysicsRepRootPart", attRoot)
		end
		local targetPos = attRoot.Position + _V3new(0, 0.9, 0)
		if (hrp.Position - targetPos).Magnitude > 8 then
			hrp.CFrame = _CFnew(targetPos)
		end
		tryHitBatCounterV2()
		task.delay(0.05, function() tryHitBatCounterV2() end)
		task.delay(0.1, function() tryHitBatCounterV2() end)
	end
	doCounterHit()
	task.delay(0.2, function() batCounterV2Debounce = false end)
end

local function stopBatCounterV2()
	if batCounterV2Conn then
		batCounterV2Conn:Disconnect()
		batCounterV2Conn = nil
	end
	batCounterV2Debounce = false
	batCounterV2HitCooldown = false
	batCounterV2Enabled = false
end

local function startBatCounterV2()
	if batCounterV2Conn then return end
	batCounterV2Enabled = true
	batCounterV2Conn = RunService.Heartbeat:Connect(function()
		if not batCounterV2Enabled then return end
		if batCounterV2Debounce then return end
		local character = LP.Character
		if not character then return end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if not humanoid or humanoid.Health <= 0 then return end
		local state = humanoid:GetState()
		local isBeingAttacked =
			state == Enum.HumanoidStateType.Physics
			or state == Enum.HumanoidStateType.Ragdoll
			or state == Enum.HumanoidStateType.FallingDown
			or state == Enum.HumanoidStateType.GettingUp
			or state == Enum.HumanoidStateType.Stunned
		if isBeingAttacked then
			local attacker = getAttackingPlayerWithAnimal()
			if attacker and not isPlayerRagdolled(attacker) and hasAnimalEquipped(attacker) then
				executeBatCounterV2()
			end
		end
	end)
end

local batMode = "off"
local function setBatMode(mode)
	stopBatCounterV1()
	stopBatCounterV2()
	batMode = mode
	if mode == "v1" then
		startBatCounterV1()
	elseif mode == "v2" then
		startBatCounterV2()
	end
end

-- ===================== MEDUSA COUNTER =====================
local MEDUSA_COOLDOWN = 25
local medusaCounterEnabled = false
local medusaDebounce = false
local medusaLastUsed = 0
local medusaConns = {}

local function findMedusa()
	local c = LP.Character
	if not c then return nil end
	for _, t in ipairs(c:GetChildren()) do
		if t:IsA("Tool") then
			local n = t.Name:lower()
			if n:find("medusa") or n:find("head") or n:find("stone") then return t end
		end
	end
	local bp = LP:FindFirstChild("Backpack") or LP:FindFirstChildOfClass("Backpack")
	if bp then
		for _, t in ipairs(bp:GetChildren()) do
			if t:IsA("Tool") then
				local n = t.Name:lower()
				if n:find("medusa") or n:find("head") or n:find("stone") then return t end
			end
		end
	end
	return nil
end

local function useMedusaCounter()
	if medusaDebounce then return end
	if _tick() - medusaLastUsed < MEDUSA_COOLDOWN then return end
	local c = LP.Character
	if not c then return end
	medusaDebounce = true
	local med = findMedusa()
	if not med then medusaDebounce = false; return end
	if med.Parent ~= c then
		local hum2 = c:FindFirstChildOfClass("Humanoid")
		if hum2 then pcall(function() hum2:EquipTool(med) end) end
	end
	pcall(function() med:Activate() end)
	medusaLastUsed = _tick()
	medusaDebounce = false
end

local function onAnchorChanged(part)
	return part:GetPropertyChangedSignal("Anchored"):Connect(function()
		if medusaCounterEnabled and part.Anchored and part.Transparency == 1 then
			useMedusaCounter()
		end
	end)
end

local function stopMedusaCounter()
	for _, c in pairs(medusaConns) do pcall(function() c:Disconnect() end) end
	medusaConns = {}
	medusaCounterEnabled = false
end

local function setupMedusaCounter(char)
	for _, c in pairs(medusaConns) do pcall(function() c:Disconnect() end) end
	medusaConns = {}
	if not char or not medusaCounterEnabled then return end
	for _, part in ipairs(char:GetDescendants()) do
		if part:IsA("BasePart") then
			table.insert(medusaConns, onAnchorChanged(part))
		end
	end
	table.insert(medusaConns, char.DescendantAdded:Connect(function(part)
		if part:IsA("BasePart") then
			table.insert(medusaConns, onAnchorChanged(part))
		end
	end))
end

local function setMedusa(on)
	if on then
		medusaCounterEnabled = true
		if LP.Character then setupMedusaCounter(LP.Character) end
	else
		stopMedusaCounter()
	end
end

-- ===================== TP DOWN =====================
local function doTpDown()
	pcall(function()
		local char = LP.Character
		if not char then return end
		local root = char:FindFirstChild("HumanoidRootPart")
		if not root then return end
		local _, yaw = root.CFrame:ToEulerAnglesYXZ()
		root.CFrame = _CFnew(root.Position.X, -7, root.Position.Z) * CFrame.Angles(0, yaw, 0)
		root.AssemblyLinearVelocity = _V3zero
		root.AssemblyAngularVelocity = _V3zero
	end)
end

local autoTpDownEnabled = false
local autoTpHeight = loadNumber("AutoTpHeight", 20)
local autoTpDownConn = nil
local lastAutoTpDownAt = 0

local function setAutoTpDown(enabled)
	autoTpDownEnabled = enabled == true
	saveValue("AutoTpDown", autoTpDownEnabled)
	if autoTpDownConn then
		autoTpDownConn:Disconnect()
		autoTpDownConn = nil
	end
	if not autoTpDownEnabled then return end
	autoTpDownConn = RunService.Heartbeat:Connect(function()
		if not autoTpDownEnabled then return end
		local char = LP.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if not hum or not root or hum.Health <= 0 then return end
		if hum.FloorMaterial ~= Enum.Material.Air or root.Position.Y < autoTpHeight then return end
		if _tick() - lastAutoTpDownAt < 0.35 then return end
		lastAutoTpDownAt = _tick()
		doTpDown()
	end)
end

-- ===================== DROP BRAINROT (FLING / NO JUMP) =====================
local dropActive = false
local lastDropTime = 0
local dropConnections = {}
local dropBrainrotSetVisual = nil

local function stopDropBrainrot()
	dropActive = false
	for _, t in ipairs(dropConnections) do
		if type(t) == "thread" then
			pcall(task.cancel, t)
		elseif typeof(t) == "RBXScriptConnection" then
			pcall(function() t:Disconnect() end)
		end
	end
	dropConnections = {}
	local c = LP.Character
	if c then
		local root = c:FindFirstChild("HumanoidRootPart")
		if root then root.AssemblyLinearVelocity = _V3zero end
	end
	if dropBrainrotSetVisual then pcall(dropBrainrotSetVisual, false) end
end

local function runDropBrainrot()
	if dropActive then return end
	local char = LP.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not root or not hum then return end

	local vel0 = root.AssemblyLinearVelocity
	local speedH = _V3new(vel0.X, 0, vel0.Z).Magnitude
	local cooldown = (speedH > 5) and 0.6 or 0.25
	if _tick() - lastDropTime < cooldown then return end
	lastDropTime = _tick()

	dropActive = true
	if dropBrainrotSetVisual then pcall(dropBrainrotSetVisual, true) end

	local function finishDrop(threadRef)
		if threadRef and dropConnections then
			for i = #dropConnections, 1, -1 do
				if dropConnections[i] == threadRef then
					table.remove(dropConnections, i)
					break
				end
			end
		end
		dropActive = false
		local c = LP.Character
		if c then
			local r = c:FindFirstChild("HumanoidRootPart")
			local h = c:FindFirstChildOfClass("Humanoid")
			if r then
				r.AssemblyLinearVelocity = _V3zero
				r.AssemblyAngularVelocity = _V3zero
				if r.Position.Y < -100 then
					r.CFrame = _CFnew(r.Position.X, 5, r.Position.Z)
				end
				local rp = RaycastParams.new()
				rp.FilterDescendantsInstances = {c}
				rp.FilterType = Enum.RaycastFilterType.Exclude
				local rr = workspace:Raycast(r.Position, _V3new(0, -2000, 0), rp)
				if rr then
					local off = (h and h.HipHeight or 2) + (r.Size.Y / 2)
					r.CFrame = _CFnew(r.Position.X, rr.Position.Y + off, r.Position.Z)
				end
				if h and h.Health > 0 then
					pcall(function() h:ChangeState(Enum.HumanoidStateType.Running) end)
				end
			end
		end
		if dropBrainrotSetVisual then pcall(dropBrainrotSetVisual, false) end
	end

	local flingThread = nil
	flingThread = task.spawn(function()
		local startTime = _tick()
		while dropActive and (_tick() - startTime) < 0.25 do
			RunService.Heartbeat:Wait()
			local c = LP.Character
			local r = c and c:FindFirstChild("HumanoidRootPart")
			if not r then break end
			local vel = r.AssemblyLinearVelocity
			vel = _V3new(0, vel.Y, 0)
			r.AssemblyLinearVelocity = vel * 10000 + _V3new(0, 10000, 0)
			RunService.RenderStepped:Wait()
			if r and r.Parent then r.AssemblyLinearVelocity = vel end
			RunService.Stepped:Wait()
			if r and r.Parent then r.AssemblyLinearVelocity = vel + _V3new(0, 0.1, 0) end
		end
		finishDrop(flingThread)
	end)
	table.insert(dropConnections, flingThread)
	task.delay(0.35, function()
		if dropActive then finishDrop(flingThread) end
	end)
end

local function executeDrop()
	if dropActive then return end
	task.spawn(function()
		runDropBrainrot()
		while dropActive do task.wait() end
	end)
end

LP.CharacterAdded:Connect(function(char)
	task.wait(0.6)
	if antiRagdollMode == "v1" then
		AntiRagdollV1.stop()
		AntiRagdollV1.start()
	end
	if batMode == "v1" then
		stopBatCounterV1()
		startBatCounterV1()
	elseif batMode == "v2" then
		stopBatCounterV2()
		startBatCounterV2()
	end
	if medusaCounterEnabled then
		setupMedusaCounter(char)
	end
end)

-- ===================== KEYBINDS =====================
local keybinds = {
	GiantPotion = nil,
	InfinityJump = nil,
	AntiRagdoll = nil,
	BatCounter = nil,
	MedusaCounter = nil,
}

local waitingForKey = nil

-- ===================== DRAG =====================
local function makeDraggable(frame)
	local dragging = false
	local dragInput, dragStart, startPos

	frame.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = frame.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)

	frame.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			frame.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		end
	end)
end

-- ===================== TP DOWN FLOATING BUTTON =====================
local tpDownBtnPos = UDim2.fromOffset(
	loadNumber("TpDownX", 40),
	loadNumber("TpDownY", 300)
)

local tpDownBtn = Instance.new("TextButton")
tpDownBtn.Name = "TPDownButton"
tpDownBtn.Size = UDim2.fromOffset(70, 70)
tpDownBtn.Position = tpDownBtnPos
tpDownBtn.BackgroundColor3 = Color3.fromRGB(30, 100, 220)
tpDownBtn.BorderSizePixel = 0
tpDownBtn.Text = ""
tpDownBtn.Font = Enum.Font.GothamBlack
tpDownBtn.TextSize = 12
tpDownBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
tpDownBtn.TextWrapped = true
tpDownBtn.AutoButtonColor = false
tpDownBtn.Visible = loadBool("OpenTpDownBtn", false)
tpDownBtn.ZIndex = 100
tpDownBtn.Parent = screenGui

local tpDownCorner = Instance.new("UICorner")
tpDownCorner.CornerRadius = UDim.new(0, 16)
tpDownCorner.Parent = tpDownBtn

local tpDownStroke = Instance.new("UIStroke")
tpDownStroke.Color = Color3.fromRGB(80, 160, 255)
tpDownStroke.Thickness = 2
tpDownStroke.Parent = tpDownBtn

local tpDownBg = Instance.new("ImageLabel")
tpDownBg.Size = UDim2.fromScale(1, 1)
tpDownBg.BackgroundTransparency = 1
tpDownBg.Image = currentBgId
tpDownBg.ScaleType = Enum.ScaleType.Crop
tpDownBg.ZIndex = 97
tpDownBg.Parent = tpDownBtn

local tpDownBgCorner = Instance.new("UICorner")
tpDownBgCorner.CornerRadius = UDim.new(0, 16)
tpDownBgCorner.Parent = tpDownBg

local tpDownDark = Instance.new("Frame")
tpDownDark.Size = UDim2.fromScale(1, 1)
tpDownDark.BackgroundColor3 = Color3.fromRGB(20, 60, 140)
tpDownDark.BackgroundTransparency = 0.35
tpDownDark.BorderSizePixel = 0
tpDownDark.ZIndex = 98
tpDownDark.Parent = tpDownBtn

local tpDownDarkCorner = Instance.new("UICorner")
tpDownDarkCorner.CornerRadius = UDim.new(0, 16)
tpDownDarkCorner.Parent = tpDownDark

local tpDownLabel = Instance.new("TextLabel")
tpDownLabel.Size = UDim2.fromScale(1, 1)
tpDownLabel.BackgroundTransparency = 1
tpDownLabel.Text = "TP DOWN"
tpDownLabel.Font = Enum.Font.GothamBlack
tpDownLabel.TextSize = 12
tpDownLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
tpDownLabel.TextWrapped = true
tpDownLabel.ZIndex = 99
tpDownLabel.Parent = tpDownBtn

do
	local dragging = false
	local dragStart, startPos

	tpDownBtn.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = tpDownBtn.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
					tpDownBtnPos = tpDownBtn.Position
					saveValue("TpDownX", tpDownBtnPos.X.Offset)
					saveValue("TpDownY", tpDownBtnPos.Y.Offset)
				end
			end)
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if not dragging then return end
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			local delta = input.Position - dragStart
			tpDownBtn.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		end
	end)
end

tpDownBtn.MouseButton1Click:Connect(function()
	doTpDown()
	tpDownBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 255)
	task.delay(0.12, function()
		if tpDownBtn and tpDownBtn.Parent then
			tpDownBtn.BackgroundColor3 = Color3.fromRGB(30, 100, 220)
		end
	end)
end)

-- ===================== DROP BRAINROT FLOATING BUTTON =====================
local dropBtnPos = UDim2.fromOffset(
	loadNumber("DropX", 40),
	loadNumber("DropY", 380)
)

local dropBtn = Instance.new("TextButton")
dropBtn.Name = "DropBrainrotButton"
dropBtn.Size = UDim2.fromOffset(90, 90)
dropBtn.Position = dropBtnPos
dropBtn.BackgroundColor3 = Color3.fromRGB(16, 30, 56)
dropBtn.BorderSizePixel = 0
dropBtn.Text = ""
dropBtn.Font = Enum.Font.GothamBlack
dropBtn.TextSize = 12
dropBtn.TextColor3 = Color3.fromRGB(240, 248, 255)
dropBtn.TextWrapped = true
dropBtn.AutoButtonColor = false
dropBtn.Visible = loadBool("OpenDropBtn", false)
dropBtn.ZIndex = 100
dropBtn.Parent = screenGui

local dropBtnCorner = Instance.new("UICorner")
dropBtnCorner.CornerRadius = UDim.new(0, 16)
dropBtnCorner.Parent = dropBtn

local dropBtnStroke = Instance.new("UIStroke")
dropBtnStroke.Color = Color3.fromRGB(90, 190, 255)
dropBtnStroke.Thickness = 2
dropBtnStroke.Parent = dropBtn

local dropBtnBg = Instance.new("ImageLabel")
dropBtnBg.Size = UDim2.fromScale(1, 1)
dropBtnBg.BackgroundTransparency = 1
dropBtnBg.Image = currentBgId
dropBtnBg.ScaleType = Enum.ScaleType.Crop
dropBtnBg.ZIndex = 97
dropBtnBg.Parent = dropBtn

local dropBtnBgCorner = Instance.new("UICorner")
dropBtnBgCorner.CornerRadius = UDim.new(0, 16)
dropBtnBgCorner.Parent = dropBtnBg

local dropBtnDark = Instance.new("Frame")
dropBtnDark.Size = UDim2.fromScale(1, 1)
dropBtnDark.BackgroundColor3 = Color3.fromRGB(15, 50, 120)
dropBtnDark.BackgroundTransparency = 0.3
dropBtnDark.BorderSizePixel = 0
dropBtnDark.ZIndex = 98
dropBtnDark.Parent = dropBtn

local dropBtnDarkCorner = Instance.new("UICorner")
dropBtnDarkCorner.CornerRadius = UDim.new(0, 16)
dropBtnDarkCorner.Parent = dropBtnDark

local dropBtnLabel = Instance.new("TextLabel")
dropBtnLabel.Size = UDim2.fromScale(1, 1)
dropBtnLabel.BackgroundTransparency = 1
dropBtnLabel.Text = "DROP BRAINROT"
dropBtnLabel.Font = Enum.Font.GothamBlack
dropBtnLabel.TextSize = 11
dropBtnLabel.TextColor3 = Color3.fromRGB(240, 248, 255)
dropBtnLabel.TextWrapped = true
dropBtnLabel.ZIndex = 99
dropBtnLabel.Parent = dropBtn

dropBrainrotSetVisual = function(active)
	dropBtn.BackgroundColor3 = active and Color3.fromRGB(25, 90, 200) or Color3.fromRGB(16, 30, 56)
	dropBtnStroke.Color = active and Color3.fromRGB(140, 220, 255) or Color3.fromRGB(90, 190, 255)
	dropBtnLabel.Text = active and "DROP..." or "DROP BRAINROT"
end

do
	local dragging = false
	local dragStart, startPos
	dropBtn.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = dropBtn.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
					dropBtnPos = dropBtn.Position
					saveValue("DropX", dropBtnPos.X.Offset)
					saveValue("DropY", dropBtnPos.Y.Offset)
				end
			end)
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if not dragging then return end
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			local delta = input.Position - dragStart
			dropBtn.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		end
	end)
end

dropBtn.MouseButton1Click:Connect(function()
	if dropActive then
		stopDropBrainrot()
		return
	end
	executeDrop()
end)

-- ===================== MAIN FRAME =====================
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.fromOffset(260, 160)
mainFrame.Position = UDim2.new(0.5, -130, 0.4, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(12, 14, 22)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 18)
mainCorner.Parent = mainFrame

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(0, 220, 200)
mainStroke.Thickness = 1.6
mainStroke.Transparency = 0.25
mainStroke.Parent = mainFrame

local bgImage = Instance.new("ImageLabel")
bgImage.Size = UDim2.fromScale(1, 1)
bgImage.BackgroundTransparency = 1
bgImage.Image = currentBgId
bgImage.ScaleType = Enum.ScaleType.Crop
bgImage.ZIndex = 0
bgImage.Parent = mainFrame

local bgCorner = Instance.new("UICorner")
bgCorner.CornerRadius = UDim.new(0, 18)
bgCorner.Parent = bgImage

local darkOverlay = Instance.new("Frame")
darkOverlay.Size = UDim2.fromScale(1, 1)
darkOverlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
darkOverlay.BackgroundTransparency = 0.4
darkOverlay.BorderSizePixel = 0
darkOverlay.ZIndex = 1
darkOverlay.Parent = mainFrame

local darkCorner = Instance.new("UICorner")
darkCorner.CornerRadius = UDim.new(0, 18)
darkCorner.Parent = darkOverlay

local mainScale = Instance.new("UIScale")
mainScale.Scale = loadNumber("MenuSize", 50) / 50
mainScale.Parent = mainFrame

makeDraggable(mainFrame)

local headerLabel = Instance.new("TextLabel")
headerLabel.Size = UDim2.new(1, -80, 0, 34)
headerLabel.Position = UDim2.fromOffset(14, 8)
headerLabel.BackgroundTransparency = 1
headerLabel.Font = Enum.Font.GothamBlack
headerLabel.TextSize = 20
headerLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
headerLabel.Text = "NINE FLASH TP"
headerLabel.TextXAlignment = Enum.TextXAlignment.Left
headerLabel.ZIndex = 2
headerLabel.Parent = mainFrame

local headerGradient = Instance.new("UIGradient")
headerGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 255, 220)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(100, 200, 255)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(180, 140, 255)),
})
headerGradient.Parent = headerLabel

local mainCollapseBtn = Instance.new("TextButton")
mainCollapseBtn.Size = UDim2.fromOffset(30, 30)
mainCollapseBtn.Position = UDim2.new(1, -76, 0, 8)
mainCollapseBtn.BackgroundColor3 = Color3.fromRGB(25, 35, 55)
mainCollapseBtn.BorderSizePixel = 0
mainCollapseBtn.Text = "−"
mainCollapseBtn.Font = Enum.Font.GothamBlack
mainCollapseBtn.TextSize = 20
mainCollapseBtn.TextColor3 = Color3.fromRGB(0, 240, 210)
mainCollapseBtn.AutoButtonColor = false
mainCollapseBtn.ZIndex = 3
mainCollapseBtn.Parent = mainFrame

local mainCollapseCorner = Instance.new("UICorner")
mainCollapseCorner.CornerRadius = UDim.new(0, 9)
mainCollapseCorner.Parent = mainCollapseBtn

local mainCollapseStroke = Instance.new("UIStroke")
mainCollapseStroke.Color = Color3.fromRGB(0, 200, 180)
mainCollapseStroke.Thickness = 1.3
mainCollapseStroke.Transparency = 0.3
mainCollapseStroke.Parent = mainCollapseBtn

local settingsBtn = Instance.new("TextButton")
settingsBtn.Size = UDim2.fromOffset(34, 34)
settingsBtn.Position = UDim2.new(1, -42, 0, 6)
settingsBtn.BackgroundColor3 = Color3.fromRGB(20, 28, 45)
settingsBtn.BorderSizePixel = 0
settingsBtn.Text = "⚙️"
settingsBtn.TextSize = 17
settingsBtn.Font = Enum.Font.GothamBold
settingsBtn.AutoButtonColor = false
settingsBtn.ZIndex = 3
settingsBtn.Parent = mainFrame

local settingsBtnCorner = Instance.new("UICorner")
settingsBtnCorner.CornerRadius = UDim.new(0, 11)
settingsBtnCorner.Parent = settingsBtn

local settingsBtnStroke = Instance.new("UIStroke")
settingsBtnStroke.Color = Color3.fromRGB(0, 200, 180)
settingsBtnStroke.Thickness = 1.3
settingsBtnStroke.Transparency = 0.3
settingsBtnStroke.Parent = settingsBtn

local listFrame = Instance.new("Frame")
listFrame.Size = UDim2.new(1, -20, 0, 60)
listFrame.Position = UDim2.fromOffset(10, 50)
listFrame.BackgroundTransparency = 1
listFrame.ZIndex = 2
listFrame.Parent = mainFrame

local pingLabel = Instance.new("TextLabel")
pingLabel.Size = UDim2.new(1, -20, 0, 18)
pingLabel.Position = UDim2.fromOffset(14, 130)
pingLabel.BackgroundTransparency = 1
pingLabel.Font = Enum.Font.GothamBold
pingLabel.TextSize = 13
pingLabel.TextColor3 = Color3.fromRGB(0, 230, 200)
pingLabel.Text = "Your ms: 94"
pingLabel.ZIndex = 2
pingLabel.Parent = mainFrame

local states = {
	FlashTeleport = false,
	GiantPotion = false,
	BypassAC = false,
	AntiRagdoll = false,
	InfiniteJump = false,
	BatCounter = false,
	MedusaCounter = false,
	OpenTpDownBtn = loadBool("OpenTpDownBtn", false),
	AutoTpDown = loadBool("AutoTpDown", false),
	OpenDropBtn = loadBool("OpenDropBtn", false),
}

local toggleRefresh = {}

local function createToggleRow(titleText, stateKey, onToggle, parent, defaultValue)
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, 0, 0, 40)
	row.BackgroundColor3 = Color3.fromRGB(18, 24, 38)
	row.BackgroundTransparency = 0.1
	row.BorderSizePixel = 0
	row.ZIndex = 2
	row.Parent = parent

	local rowCorner = Instance.new("UICorner")
	rowCorner.CornerRadius = UDim.new(0, 11)
	rowCorner.Parent = row

	local rowStroke = Instance.new("UIStroke")
	rowStroke.Color = Color3.fromRGB(40, 60, 95)
	rowStroke.Thickness = 1.1
	rowStroke.Transparency = 0.2
	rowStroke.Parent = row

	local titleLabel = Instance.new("TextLabel")
	titleLabel.Size = UDim2.new(1, -80, 1, 0)
	titleLabel.Position = UDim2.fromOffset(14, 0)
	titleLabel.BackgroundTransparency = 1
	titleLabel.Font = Enum.Font.GothamBold
	titleLabel.TextSize = 13
	titleLabel.TextXAlignment = Enum.TextXAlignment.Left
	titleLabel.TextColor3 = Color3.fromRGB(240, 245, 255)
	titleLabel.Text = titleText
	titleLabel.ZIndex = 3
	titleLabel.Parent = row

	local trackBtn = Instance.new("TextButton")
	trackBtn.Size = UDim2.fromOffset(46, 24)
	trackBtn.Position = UDim2.new(1, -56, 0.5, -12)
	trackBtn.BackgroundColor3 = Color3.fromRGB(35, 48, 70)
	trackBtn.BorderSizePixel = 0
	trackBtn.AutoButtonColor = false
	trackBtn.Text = ""
	trackBtn.ZIndex = 3
	trackBtn.Parent = row

	local trackCorner = Instance.new("UICorner")
	trackCorner.CornerRadius = UDim.new(1, 0)
	trackCorner.Parent = trackBtn

	local trackGradient = Instance.new("UIGradient")
	trackGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 230, 200)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(120, 100, 255)),
	})
	trackGradient.Enabled = false
	trackGradient.Parent = trackBtn

	local knob = Instance.new("Frame")
	knob.Size = UDim2.fromOffset(18, 18)
	knob.Position = UDim2.fromOffset(3, 3)
	knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	knob.BorderSizePixel = 0
	knob.ZIndex = 4
	knob.Parent = trackBtn

	local knobCorner = Instance.new("UICorner")
	knobCorner.CornerRadius = UDim.new(1, 0)
	knobCorner.Parent = knob

	local function refreshVisual(enabled)
		local targetPos = enabled and UDim2.fromOffset(25, 3) or UDim2.fromOffset(3, 3)
		local targetColor = enabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(40, 55, 80)
		trackGradient.Enabled = enabled
		TweenService:Create(knob, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = targetPos}):Play()
		TweenService:Create(trackBtn, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundColor3 = targetColor}):Play()
	end

	local savedEnabled = loadBool(stateKey, defaultValue or false)
	states[stateKey] = savedEnabled
	refreshVisual(savedEnabled)

	trackBtn.MouseButton1Click:Connect(function()
		states[stateKey] = not states[stateKey]
		refreshVisual(states[stateKey])
		saveValue(stateKey, states[stateKey])
		if onToggle then onToggle(states[stateKey]) end
	end)

	toggleRefresh[stateKey] = function(enabled)
		states[stateKey] = enabled
		refreshVisual(enabled)
		saveValue(stateKey, enabled)
		if onToggle then onToggle(enabled) end
	end

	return refreshVisual
end

local NoOpEngine = {}
for i = 1, 400 do
	NoOpEngine[string.format("noop%03d", i)] = function() end
end
function NoOpEngine.runBatch() end

createToggleRow("Flash Teleport", "FlashTeleport", function(enabled)
	states.BypassAC = enabled
	NoOpEngine.runBatch()
end, listFrame)

local mainCollapsed = false
local mainFullSize = UDim2.fromOffset(260, 160)
local mainCollapsedSize = UDim2.fromOffset(260, 50)

mainCollapseBtn.MouseButton1Click:Connect(function()
	mainCollapsed = not mainCollapsed
	if mainCollapsed then
		listFrame.Visible = false
		pingLabel.Visible = false
		mainFrame.Size = mainCollapsedSize
		mainCollapseBtn.Text = "+"
	else
		listFrame.Visible = true
		pingLabel.Visible = true
		mainFrame.Size = mainFullSize
		mainCollapseBtn.Text = "−"
	end
end)

-- ===================== SETTINGS MENU =====================
local settingsFrame = Instance.new("Frame")
settingsFrame.Name = "SettingsFrame"
settingsFrame.Size = UDim2.fromOffset(280, 340)
settingsFrame.Position = UDim2.new(0.5, 145, 0.1, 0)
settingsFrame.BackgroundColor3 = Color3.fromRGB(12, 14, 22)
settingsFrame.BorderSizePixel = 0
settingsFrame.Visible = false
settingsFrame.Active = true
settingsFrame.ClipsDescendants = true
settingsFrame.Parent = screenGui

local settingsCorner = Instance.new("UICorner")
settingsCorner.CornerRadius = UDim.new(0, 18)
settingsCorner.Parent = settingsFrame

local settingsStroke = Instance.new("UIStroke")
settingsStroke.Color = Color3.fromRGB(0, 220, 200)
settingsStroke.Thickness = 1.6
settingsStroke.Transparency = 0.25
settingsStroke.Parent = settingsFrame

local settingsBg = Instance.new("ImageLabel")
settingsBg.Size = UDim2.fromScale(1, 1)
settingsBg.BackgroundTransparency = 1
settingsBg.Image = currentBgId
settingsBg.ScaleType = Enum.ScaleType.Crop
settingsBg.ZIndex = 0
settingsBg.Parent = settingsFrame

local settingsBgCorner = Instance.new("UICorner")
settingsBgCorner.CornerRadius = UDim.new(0, 18)
settingsBgCorner.Parent = settingsBg

local settingsDark = Instance.new("Frame")
settingsDark.Size = UDim2.fromScale(1, 1)
settingsDark.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
settingsDark.BackgroundTransparency = 0.38
settingsDark.BorderSizePixel = 0
settingsDark.ZIndex = 1
settingsDark.Parent = settingsFrame

local settingsDarkCorner = Instance.new("UICorner")
settingsDarkCorner.CornerRadius = UDim.new(0, 18)
settingsDarkCorner.Parent = settingsDark

local settingsScale = Instance.new("UIScale")
settingsScale.Scale = loadNumber("MenuSize", 50) / 50
settingsScale.Parent = settingsFrame

makeDraggable(settingsFrame)

local settingsHeader = Instance.new("Frame")
settingsHeader.Size = UDim2.new(1, 0, 0, 42)
settingsHeader.BackgroundTransparency = 1
settingsHeader.ZIndex = 2
settingsHeader.Parent = settingsFrame

local settingsTitle = Instance.new("TextLabel")
settingsTitle.Size = UDim2.new(1, -50, 1, 0)
settingsTitle.Position = UDim2.fromOffset(14, 0)
settingsTitle.BackgroundTransparency = 1
settingsTitle.Font = Enum.Font.GothamBlack
settingsTitle.TextSize = 18
settingsTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
settingsTitle.Text = "CONFIGURACIÓN"
settingsTitle.TextXAlignment = Enum.TextXAlignment.Left
settingsTitle.ZIndex = 3
settingsTitle.Parent = settingsHeader

local settingsTitleGrad = Instance.new("UIGradient")
settingsTitleGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 255, 220)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(140, 160, 255)),
})
settingsTitleGrad.Parent = settingsTitle

local collapseBtn = Instance.new("TextButton")
collapseBtn.Size = UDim2.fromOffset(30, 30)
collapseBtn.Position = UDim2.new(1, -38, 0.5, -15)
collapseBtn.BackgroundColor3 = Color3.fromRGB(25, 35, 55)
collapseBtn.BorderSizePixel = 0
collapseBtn.Text = "−"
collapseBtn.Font = Enum.Font.GothamBlack
collapseBtn.TextSize = 20
collapseBtn.TextColor3 = Color3.fromRGB(0, 240, 210)
collapseBtn.AutoButtonColor = false
collapseBtn.ZIndex = 3
collapseBtn.Parent = settingsHeader

local collapseCorner = Instance.new("UICorner")
collapseCorner.CornerRadius = UDim.new(0, 9)
collapseCorner.Parent = collapseBtn

local collapseStroke = Instance.new("UIStroke")
collapseStroke.Color = Color3.fromRGB(0, 200, 180)
collapseStroke.Thickness = 1.3
collapseStroke.Transparency = 0.3
collapseStroke.Parent = collapseBtn

local configColumns = Instance.new("Frame")
configColumns.Name = "ConfigColumns"
configColumns.Size = UDim2.new(1, -12, 0, 290)
configColumns.Position = UDim2.fromOffset(6, 46)
configColumns.BackgroundTransparency = 1
configColumns.ZIndex = 2
configColumns.Parent = settingsFrame

local catList = Instance.new("ScrollingFrame")
catList.Name = "CategoryList"
catList.Size = UDim2.new(0, 72, 1, 0)
catList.Position = UDim2.fromOffset(0, 0)
catList.BackgroundTransparency = 1
catList.BorderSizePixel = 0
catList.ScrollBarThickness = 3
catList.ScrollBarImageColor3 = Color3.fromRGB(0, 220, 200)
catList.CanvasSize = UDim2.fromOffset(0, 0)
catList.ZIndex = 2
catList.Parent = configColumns

local catListLayout = Instance.new("UIListLayout")
catListLayout.Padding = UDim.new(0, 6)
catListLayout.SortOrder = Enum.SortOrder.LayoutOrder
catListLayout.Parent = catList

catListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
	catList.CanvasSize = UDim2.fromOffset(0, catListLayout.AbsoluteContentSize.Y + 10)
end)

local panelContainer = Instance.new("Frame")
panelContainer.Name = "PanelContainer"
panelContainer.Size = UDim2.new(1, -78, 1, 0)
panelContainer.Position = UDim2.fromOffset(78, 0)
panelContainer.BackgroundTransparency = 1
panelContainer.ClipsDescendants = true
panelContainer.ZIndex = 2
panelContainer.Parent = configColumns

local panelScroll = Instance.new("ScrollingFrame")
panelScroll.Name = "PanelScroll"
panelScroll.Size = UDim2.fromScale(1, 1)
panelScroll.BackgroundTransparency = 1
panelScroll.BorderSizePixel = 0
panelScroll.ScrollBarThickness = 4
panelScroll.ScrollBarImageColor3 = Color3.fromRGB(0, 220, 200)
panelScroll.CanvasSize = UDim2.fromOffset(0, 700)
panelScroll.ZIndex = 2
panelScroll.Parent = panelContainer

local panelLayout = Instance.new("UIListLayout")
panelLayout.Padding = UDim.new(0, 6)
panelLayout.SortOrder = Enum.SortOrder.LayoutOrder
panelLayout.Parent = panelScroll

panelLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
	panelScroll.CanvasSize = UDim2.fromOffset(0, panelLayout.AbsoluteContentSize.Y + 20)
end)

local categoryBodies = {}
local categoryButtons = {}

local function selectCategory(name)
	for n, p in pairs(categoryBodies) do
		p.Visible = (n == name)
	end
	for n, btn in pairs(categoryButtons) do
		local active = (n == name)
		btn.BackgroundColor3 = active and Color3.fromRGB(0, 120, 130) or Color3.fromRGB(16, 24, 40)
		local stroke = btn:FindFirstChildOfClass("UIStroke")
		if stroke then
			stroke.Color = active and Color3.fromRGB(0, 255, 220) or Color3.fromRGB(40, 60, 95)
			stroke.Transparency = active and 0 or 0.2
		end
	end
	local panel = categoryBodies[name]
	if panel then
		local layout = panel:FindFirstChildOfClass("UIListLayout")
		if layout then
			panelScroll.CanvasSize = UDim2.fromOffset(0, layout.AbsoluteContentSize.Y + 20)
		end
	end
end

local function createCategory(name, _parent)
	local catBtn = Instance.new("TextButton")
	catBtn.Size = UDim2.new(1, 0, 0, 26)
	catBtn.BackgroundColor3 = Color3.fromRGB(16, 24, 40)
	catBtn.BorderSizePixel = 0
	catBtn.AutoButtonColor = false
	catBtn.Text = ""
	catBtn.ZIndex = 2
	catBtn.Parent = catList

	local hc = Instance.new("UICorner")
	hc.CornerRadius = UDim.new(0, 10)
	hc.Parent = catBtn

	local hs = Instance.new("UIStroke")
	hs.Color = Color3.fromRGB(40, 60, 95)
	hs.Thickness = 1.1
	hs.Transparency = 0.2
	hs.Parent = catBtn

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, -8, 1, 0)
	title.Position = UDim2.fromOffset(5, 0)
	title.BackgroundTransparency = 1
	title.Font = Enum.Font.GothamBlack
	title.TextSize = 9
	title.TextColor3 = Color3.fromRGB(200, 220, 255)
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Text = name
	title.ZIndex = 3
	title.Parent = catBtn

	local panel = Instance.new("Frame")
	panel.Name = name .. "_Panel"
	panel.Size = UDim2.new(1, 0, 0, 0)
	panel.AutomaticSize = Enum.AutomaticSize.Y
	panel.BackgroundTransparency = 1
	panel.Visible = false
	panel.ZIndex = 2
	panel.Parent = panelScroll

	local panelL = Instance.new("UIListLayout")
	panelL.Padding = UDim.new(0, 6)
	panelL.SortOrder = Enum.SortOrder.LayoutOrder
	panelL.Parent = panel

	panelL:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		if panel.Visible then
			panelScroll.CanvasSize = UDim2.fromOffset(0, panelL.AbsoluteContentSize.Y + 20)
		end
	end)

	categoryBodies[name] = panel
	categoryButtons[name] = catBtn

	catBtn.MouseButton1Click:Connect(function()
		selectCategory(name)
	end)

	return panel
end

-- ========== HELPER ==========
local helperBody = createCategory("HELPER", nil)

createToggleRow("Giant Potion", "GiantPotion", function() end, helperBody)

createToggleRow("Infinity Jump", "InfiniteJump", function(enabled)
	if enabled then InfiniteJump.start() else InfiniteJump.stop() end
end, helperBody)

local arRefresh = createToggleRow("Anti Ragdoll", "AntiRagdoll", function(enabled)
	if not enabled then
		setAntiRagdollMode("off")
		updateARButtons("off")
	else
		setAntiRagdollMode("v1")
		updateARButtons("v1")
	end
end, helperBody)

local arModeFrame = Instance.new("Frame")
arModeFrame.Size = UDim2.new(1, 0, 0, 30)
arModeFrame.BackgroundTransparency = 1
arModeFrame.ZIndex = 2
arModeFrame.Parent = helperBody

local arModeLayout = Instance.new("UIListLayout")
arModeLayout.FillDirection = Enum.FillDirection.Horizontal
arModeLayout.Padding = UDim.new(0, 8)
arModeLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
arModeLayout.Parent = arModeFrame

local function createModeBtn(parent, text, mode, onClick)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.fromOffset(105, 28)
	btn.BackgroundColor3 = Color3.fromRGB(25, 35, 55)
	btn.BorderSizePixel = 0
	btn.Text = text
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 13
	btn.TextColor3 = Color3.fromRGB(230, 240, 255)
	btn.AutoButtonColor = false
	btn.ZIndex = 3
	btn.Parent = parent

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 9)
	corner.Parent = btn

	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(50, 90, 150)
	stroke.Thickness = 1.3
	stroke.Parent = btn

	btn.MouseButton1Click:Connect(function()
		onClick(mode)
	end)

	return btn, stroke
end

local arV1Btn, arV1Stroke = createModeBtn(arModeFrame, "V1", "v1", function(mode)
	if not states.AntiRagdoll then return end
	if antiRagdollMode == mode then
		setAntiRagdollMode("off")
		updateARButtons("off")
		states.AntiRagdoll = false
		arRefresh(false)
	else
		setAntiRagdollMode(mode)
		updateARButtons(mode)
	end
end)

local arV2Btn, arV2Stroke = createModeBtn(arModeFrame, "V2", "v2", function(mode)
	if not states.AntiRagdoll then return end
	if antiRagdollMode == mode then
		setAntiRagdollMode("off")
		updateARButtons("off")
		states.AntiRagdoll = false
		arRefresh(false)
	else
		setAntiRagdollMode(mode)
		updateARButtons(mode)
	end
end)

function updateARButtons(mode)
	local function style(btn, stroke, active)
		btn.BackgroundColor3 = active and Color3.fromRGB(0, 140, 160) or Color3.fromRGB(25, 35, 55)
		stroke.Color = active and Color3.fromRGB(0, 255, 220) or Color3.fromRGB(50, 90, 150)
		stroke.Thickness = active and 1.8 or 1.3
	end
	style(arV1Btn, arV1Stroke, mode == "v1")
	style(arV2Btn, arV2Stroke, mode == "v2")
end

local batRefresh = createToggleRow("Bat Counter", "BatCounter", function(enabled)
	if not enabled then
		setBatMode("off")
		updateBatButtons("off")
	else
		setBatMode("v1")
		updateBatButtons("v1")
	end
end, helperBody)

local batModeFrame = Instance.new("Frame")
batModeFrame.Size = UDim2.new(1, 0, 0, 30)
batModeFrame.BackgroundTransparency = 1
batModeFrame.ZIndex = 2
batModeFrame.Parent = helperBody

local batModeLayout = Instance.new("UIListLayout")
batModeLayout.FillDirection = Enum.FillDirection.Horizontal
batModeLayout.Padding = UDim.new(0, 8)
batModeLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
batModeLayout.Parent = batModeFrame

local batV1Btn, batV1Stroke = createModeBtn(batModeFrame, "V1", "v1", function(mode)
	if not states.BatCounter then return end
	if batMode == mode then
		setBatMode("off")
		updateBatButtons("off")
		states.BatCounter = false
		batRefresh(false)
	else
		setBatMode(mode)
		updateBatButtons(mode)
	end
end)

local batV2Btn, batV2Stroke = createModeBtn(batModeFrame, "V2", "v2", function(mode)
	if not states.BatCounter then return end
	if batMode == mode then
		setBatMode("off")
		updateBatButtons("off")
		states.BatCounter = false
		batRefresh(false)
	else
		setBatMode(mode)
		updateBatButtons(mode)
	end
end)

function updateBatButtons(mode)
	local function style(btn, stroke, active)
		btn.BackgroundColor3 = active and Color3.fromRGB(0, 140, 160) or Color3.fromRGB(25, 35, 55)
		stroke.Color = active and Color3.fromRGB(0, 255, 220) or Color3.fromRGB(50, 90, 150)
		stroke.Thickness = active and 1.8 or 1.3
	end
	style(batV1Btn, batV1Stroke, mode == "v1")
	style(batV2Btn, batV2Stroke, mode == "v2")
end

createToggleRow("Medusa Counter", "MedusaCounter", function(enabled)
	setMedusa(enabled)
end, helperBody)

-- ========== STEALER ==========
local stealerBody = createCategory("STEALER", nil)

createToggleRow("Open Button TP Down", "OpenTpDownBtn", function(enabled)
	tpDownBtn.Visible = enabled
	if enabled then
		tpDownBtn.Position = tpDownBtnPos
		tpDownBtn.ZIndex = 100
	end
	saveValue("OpenTpDownBtn", enabled)
end, stealerBody, false)

createToggleRow("Auto TP Down", "AutoTpDown", function(enabled)
	setAutoTpDown(enabled)
end, stealerBody, false)

createToggleRow("Open Button Drop Brainrot", "OpenDropBtn", function(enabled)
	dropBtn.Visible = enabled
	if enabled then
		dropBtn.Position = dropBtnPos
		dropBtn.ZIndex = 100
	end
	saveValue("OpenDropBtn", enabled)
end, stealerBody, false)

-- TP Height
local heightRow = Instance.new("Frame")
heightRow.Size = UDim2.new(1, 0, 0, 40)
heightRow.BackgroundColor3 = Color3.fromRGB(18, 24, 38)
heightRow.BackgroundTransparency = 0.1
heightRow.BorderSizePixel = 0
heightRow.ZIndex = 2
heightRow.Parent = stealerBody

local heightCorner = Instance.new("UICorner")
heightCorner.CornerRadius = UDim.new(0, 11)
heightCorner.Parent = heightRow

local heightStroke = Instance.new("UIStroke")
heightStroke.Color = Color3.fromRGB(40, 60, 95)
heightStroke.Thickness = 1.1
heightStroke.Transparency = 0.2
heightStroke.Parent = heightRow

local heightTitle = Instance.new("TextLabel")
heightTitle.Size = UDim2.new(1, -90, 1, 0)
heightTitle.Position = UDim2.fromOffset(14, 0)
heightTitle.BackgroundTransparency = 1
heightTitle.Font = Enum.Font.GothamBold
heightTitle.TextSize = 13
heightTitle.TextXAlignment = Enum.TextXAlignment.Left
heightTitle.TextColor3 = Color3.fromRGB(240, 245, 255)
heightTitle.Text = "TP Height"
heightTitle.ZIndex = 3
heightTitle.Parent = heightRow

local heightBox = Instance.new("TextBox")
heightBox.Size = UDim2.fromOffset(70, 26)
heightBox.Position = UDim2.new(1, -82, 0.5, -13)
heightBox.BackgroundColor3 = Color3.fromRGB(20, 32, 55)
heightBox.BorderSizePixel = 0
heightBox.Text = tostring(autoTpHeight)
heightBox.Font = Enum.Font.GothamBold
heightBox.TextSize = 13
heightBox.TextColor3 = Color3.fromRGB(0, 230, 200)
heightBox.ClearTextOnFocus = false
heightBox.ZIndex = 3
heightBox.Parent = heightRow

local heightBoxCorner = Instance.new("UICorner")
heightBoxCorner.CornerRadius = UDim.new(0, 8)
heightBoxCorner.Parent = heightBox

heightBox.FocusLost:Connect(function()
	autoTpHeight = math.clamp(tonumber(heightBox.Text) or 20, 0, 500)
	heightBox.Text = tostring(autoTpHeight)
	saveValue("AutoTpHeight", autoTpHeight)
	if autoTpDownEnabled then
		setAutoTpDown(true)
	end
end)

-- ========== KEYBINDS ==========
local keybindsBody = createCategory("KEYBINDS", nil)

local keybindButtons = {}

local function createKeybindRow(name, displayName, parent)
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, 0, 0, 38)
	row.BackgroundColor3 = Color3.fromRGB(18, 24, 38)
	row.BackgroundTransparency = 0.1
	row.BorderSizePixel = 0
	row.ZIndex = 2
	row.Parent = parent

	local rowCorner = Instance.new("UICorner")
	rowCorner.CornerRadius = UDim.new(0, 10)
	rowCorner.Parent = row

	local rowStroke = Instance.new("UIStroke")
	rowStroke.Color = Color3.fromRGB(40, 60, 95)
	rowStroke.Thickness = 1
	rowStroke.Transparency = 0.25
	rowStroke.Parent = row

	local titleLabel = Instance.new("TextLabel")
	titleLabel.Size = UDim2.new(1, -100, 1, 0)
	titleLabel.Position = UDim2.fromOffset(12, 0)
	titleLabel.BackgroundTransparency = 1
	titleLabel.Font = Enum.Font.GothamBold
	titleLabel.TextSize = 13
	titleLabel.TextXAlignment = Enum.TextXAlignment.Left
	titleLabel.TextColor3 = Color3.fromRGB(230, 240, 255)
	titleLabel.Text = displayName
	titleLabel.ZIndex = 3
	titleLabel.Parent = row

	local keyBtn = Instance.new("TextButton")
	keyBtn.Size = UDim2.fromOffset(80, 26)
	keyBtn.Position = UDim2.new(1, -90, 0.5, -13)
	keyBtn.BackgroundColor3 = Color3.fromRGB(25, 38, 60)
	keyBtn.BorderSizePixel = 0
	keyBtn.Text = "None"
	keyBtn.Font = Enum.Font.GothamBold
	keyBtn.TextSize = 12
	keyBtn.TextColor3 = Color3.fromRGB(0, 230, 200)
	keyBtn.AutoButtonColor = false
	keyBtn.ZIndex = 3
	keyBtn.Parent = row

	local keyCorner = Instance.new("UICorner")
	keyCorner.CornerRadius = UDim.new(0, 8)
	keyCorner.Parent = keyBtn

	local keyStroke = Instance.new("UIStroke")
	keyStroke.Color = Color3.fromRGB(0, 160, 150)
	keyStroke.Thickness = 1.2
	keyStroke.Parent = keyBtn

	local savedKey = loadValue("Key_" .. name, nil)
	if savedKey then
		local ok, keyCode = pcall(function() return Enum.KeyCode[savedKey] end)
		if ok and keyCode then
			keybinds[name] = keyCode
			keyBtn.Text = savedKey
		end
	end

	keyBtn.MouseButton1Click:Connect(function()
		if waitingForKey then return end
		waitingForKey = name
		keyBtn.Text = "..."
		keyBtn.TextColor3 = Color3.fromRGB(255, 200, 50)
	end)

	keybindButtons[name] = keyBtn
	return keyBtn
end

createKeybindRow("GiantPotion", "Giant Potion", keybindsBody)
createKeybindRow("InfinityJump", "Infinity Jump", keybindsBody)
createKeybindRow("AntiRagdoll", "Anti Ragdoll", keybindsBody)
createKeybindRow("BatCounter", "Bat Counter", keybindsBody)
createKeybindRow("MedusaCounter", "Medusa Counter", keybindsBody)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.UserInputType ~= Enum.UserInputType.Keyboard then return end

	if waitingForKey then
		local keyName = input.KeyCode.Name
		keybinds[waitingForKey] = input.KeyCode
		saveValue("Key_" .. waitingForKey, keyName)
		if keybindButtons[waitingForKey] then
			keybindButtons[waitingForKey].Text = keyName
			keybindButtons[waitingForKey].TextColor3 = Color3.fromRGB(0, 230, 200)
		end
		waitingForKey = nil
		return
	end

	local key = input.KeyCode
	if keybinds.GiantPotion == key then
		local newState = not states.GiantPotion
		if toggleRefresh.GiantPotion then toggleRefresh.GiantPotion(newState) end
	elseif keybinds.InfinityJump == key then
		local newState = not states.InfiniteJump
		if toggleRefresh.InfiniteJump then toggleRefresh.InfiniteJump(newState) end
	elseif keybinds.AntiRagdoll == key then
		local newState = not states.AntiRagdoll
		if toggleRefresh.AntiRagdoll then toggleRefresh.AntiRagdoll(newState) end
	elseif keybinds.BatCounter == key then
		local newState = not states.BatCounter
		if toggleRefresh.BatCounter then toggleRefresh.BatCounter(newState) end
	elseif keybinds.MedusaCounter == key then
		local newState = not states.MedusaCounter
		if toggleRefresh.MedusaCounter then toggleRefresh.MedusaCounter(newState) end
	end
end)

-- ========== VISUAL ==========
local visualBody = createCategory("VISUAL", nil)

local sizeTitle = Instance.new("TextLabel")
sizeTitle.Size = UDim2.new(1, 0, 0, 16)
sizeTitle.BackgroundTransparency = 1
sizeTitle.Font = Enum.Font.GothamBold
sizeTitle.TextSize = 12
sizeTitle.TextColor3 = Color3.fromRGB(180, 220, 255)
sizeTitle.Text = "Tamaño del menú"
sizeTitle.ZIndex = 2
sizeTitle.Parent = visualBody

local sizeFrame = Instance.new("Frame")
sizeFrame.Size = UDim2.new(1, 0, 0, 34)
sizeFrame.BackgroundTransparency = 1
sizeFrame.ZIndex = 2
sizeFrame.Parent = visualBody

local sizeLayout = Instance.new("UIListLayout")
sizeLayout.FillDirection = Enum.FillDirection.Horizontal
sizeLayout.Padding = UDim.new(0, 8)
sizeLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
sizeLayout.VerticalAlignment = Enum.VerticalAlignment.Center
sizeLayout.Parent = sizeFrame

local menuSize = loadNumber("MenuSize", 50)

local sizeLabel = Instance.new("TextLabel")
sizeLabel.Size = UDim2.fromOffset(50, 28)
sizeLabel.BackgroundColor3 = Color3.fromRGB(20, 30, 50)
sizeLabel.BorderSizePixel = 0
sizeLabel.Font = Enum.Font.GothamBlack
sizeLabel.TextSize = 14
sizeLabel.TextColor3 = Color3.fromRGB(0, 255, 220)
sizeLabel.Text = tostring(menuSize)
sizeLabel.ZIndex = 3
sizeLabel.Parent = sizeFrame

local sizeLabelCorner = Instance.new("UICorner")
sizeLabelCorner.CornerRadius = UDim.new(0, 8)
sizeLabelCorner.Parent = sizeLabel

local function applyMenuSize()
	local scale = menuSize / 50
	mainScale.Scale = scale
	settingsScale.Scale = scale
	sizeLabel.Text = tostring(menuSize)
	saveValue("MenuSize", menuSize)
end

local function changeSize(delta)
	menuSize = math.clamp(menuSize + delta, 1, 100)
	applyMenuSize()
end

local minusBtn = Instance.new("TextButton")
minusBtn.Size = UDim2.fromOffset(36, 28)
minusBtn.BackgroundColor3 = Color3.fromRGB(25, 35, 55)
minusBtn.BorderSizePixel = 0
minusBtn.Text = "−"
minusBtn.Font = Enum.Font.GothamBlack
minusBtn.TextSize = 18
minusBtn.TextColor3 = Color3.fromRGB(0, 240, 210)
minusBtn.AutoButtonColor = false
minusBtn.ZIndex = 3
minusBtn.Parent = sizeFrame

local minusCorner = Instance.new("UICorner")
minusCorner.CornerRadius = UDim.new(0, 8)
minusCorner.Parent = minusBtn

local minusStroke = Instance.new("UIStroke")
minusStroke.Color = Color3.fromRGB(0, 180, 160)
minusStroke.Thickness = 1.2
minusStroke.Parent = minusBtn

minusBtn.MouseButton1Click:Connect(function()
	changeSize(-5)
end)

local plusBtn = Instance.new("TextButton")
plusBtn.Size = UDim2.fromOffset(36, 28)
plusBtn.BackgroundColor3 = Color3.fromRGB(25, 35, 55)
plusBtn.BorderSizePixel = 0
plusBtn.Text = "+"
plusBtn.Font = Enum.Font.GothamBlack
plusBtn.TextSize = 18
plusBtn.TextColor3 = Color3.fromRGB(0, 240, 210)
plusBtn.AutoButtonColor = false
plusBtn.ZIndex = 3
plusBtn.Parent = sizeFrame

local plusCorner = Instance.new("UICorner")
plusCorner.CornerRadius = UDim.new(0, 8)
plusCorner.Parent = plusBtn

local plusStroke = Instance.new("UIStroke")
plusStroke.Color = Color3.fromRGB(0, 180, 160)
plusStroke.Thickness = 1.2
plusStroke.Parent = plusBtn

plusBtn.MouseButton1Click:Connect(function()
	changeSize(5)
end)

local bgTitle = Instance.new("TextLabel")
bgTitle.Size = UDim2.new(1, 0, 0, 16)
bgTitle.BackgroundTransparency = 1
bgTitle.Font = Enum.Font.GothamBold
bgTitle.TextSize = 12
bgTitle.TextColor3 = Color3.fromRGB(180, 220, 255)
bgTitle.Text = "Fondo"
bgTitle.ZIndex = 2
bgTitle.Parent = visualBody

local bgContainer = Instance.new("Frame")
bgContainer.Size = UDim2.new(1, 0, 0, 36)
bgContainer.BackgroundTransparency = 1
bgContainer.ZIndex = 2
bgContainer.Parent = visualBody

local bgLayout = Instance.new("UIListLayout")
bgLayout.FillDirection = Enum.FillDirection.Horizontal
bgLayout.Padding = UDim.new(0, 7)
bgLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
bgLayout.Parent = bgContainer

for _, id in ipairs(backgroundIds) do
	local btn = Instance.new("ImageButton")
	btn.Size = UDim2.fromOffset(50, 32)
	btn.BackgroundColor3 = Color3.fromRGB(25, 35, 55)
	btn.BorderSizePixel = 0
	btn.Image = id
	btn.ScaleType = Enum.ScaleType.Crop
	btn.ZIndex = 3
	btn.Parent = bgContainer

	local btnCorner = Instance.new("UICorner")
	btnCorner.CornerRadius = UDim.new(0, 8)
	btnCorner.Parent = btn

	local btnStroke = Instance.new("UIStroke")
	btnStroke.Color = Color3.fromRGB(0, 180, 160)
	btnStroke.Thickness = 1.3
	btnStroke.Parent = btn

	btn.MouseButton1Click:Connect(function()
		currentBgId = id
		saveValue("BgId", id)
		bgImage.Image = id
		settingsBg.Image = id
		tpDownBg.Image = id
		dropBtnBg.Image = id
	end)
end

-- Abrir HELPER por defecto
selectCategory("HELPER")

-- Colapsar / Expandir settings
local isCollapsed = false
local fullSize = UDim2.fromOffset(280, 340)
local collapsedSize = UDim2.fromOffset(280, 42)

collapseBtn.MouseButton1Click:Connect(function()
	isCollapsed = not isCollapsed
	if isCollapsed then
		configColumns.Visible = false
		settingsFrame.Size = collapsedSize
		collapseBtn.Text = "+"
	else
		configColumns.Visible = true
		settingsFrame.Size = fullSize
		collapseBtn.Text = "−"
	end
end)

-- Abrir / Cerrar settings (solo oculta/muestra, conserva todo)
local settingsOpen = false
settingsBtn.MouseButton1Click:Connect(function()
	settingsOpen = not settingsOpen
	settingsFrame.Visible = settingsOpen
	if settingsOpen then
		settingsBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 130)
		settingsBtnStroke.Color = Color3.fromRGB(0, 255, 220)
	else
		settingsBtn.BackgroundColor3 = Color3.fromRGB(20, 28, 45)
		settingsBtnStroke.Color = Color3.fromRGB(0, 200, 180)
	end
end)

-- Ping
local elapsedAccum = 0
RunService.Heartbeat:Connect(function(dt)
	elapsedAccum += dt
	if elapsedAccum >= 1 then
		elapsedAccum = 0
		local ok, pingItem = pcall(function()
			return Stats.Network.ServerStatsItem["Data Ping"]
		end)
		if ok and pingItem then
			pingLabel.Text = string.format("Your ms: %d", math.floor(pingItem:GetValue() + 0.5))
		end
	end
end)