-- Optimiseur Ultra FPS 4 — Remplacé par l'optimiseur d'ELS Hub Modified (Tous les brainrots visibles, y compris en main)
if not game:IsLoaded() then
	game.Loaded:Wait()
end

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()

-- Utilisation d'une table locale isolée au lieu de polluer _G pour permettre l'exécution d'autres scripts
local State = {
	KillQ = {},
	OptiOn = true,
	OptiSrc = false,
	StripDone = false,
	VelFlying = false,
	TPStarted = false,
	MyPlot = nil,
	KeepPlot = nil,
	StrippedPlots = {},
	PrioHooks = {},
}

local a = {
	PriorityList = {
		"Headless Horseman", "Strawberry Elephant", "Hydra Bunny Egg", "Polaroidini", "Signore Carapace",
		"Meowl", "Orchidox", "Plant Bros", "John Pork", "Skibidi Toilet", "Los Dragons", "Arcadragon",
		"Elefanto Frigo", "Phoenix", "Griffin", "Dragon Skeletonini", "Love Love Bear", "Antonio",
		"Dragon Gingerini", "Dragon Aquanini", "Kalika Bros", "La Supreme Combinasion", "Digi Narwhal",
		"Kraken", "Fishino Clownino", "Tirilikalika Tirilikalako", "Ginger Gerat", "Moby Bros", "Hydra Bunny",
		"Jelly Moby", "Hydra Dragon Cannelloni", "Pancake and Syrup", "Grabatron", "Draculino", "Bunny and Eggy",
		"Cola Cat", "Dragon Cannelloni", "Hydra Serpent", "Venuspino", "Ketupat Bros", "Popcuru and Fizzuru",
		"La Casa Boo", "Sammyni Cakini", "Foxini Lanternini", "Pizza and Ranch", "Rico Dinero", "Globa Steppa",
		"Bumbatron", "Guest 666", "Rubiko and Kubiko", "Rubrikiko", "Cooki and Milki", "Fragrama and Chocrama",
		"Spooky and Pumpky", "Lazy Ducky", "Capitano Moby", "Burguro and Fryuro", "Reinito Sleighito",
		"Examen Bros", "Gym Bros", "Los Tictacs", "Garama and Madundung", "La Secret Combinasion",
		"Cash or Card", "Celestial Pegasus", "Fragola La La La",
	},
}

local function b(a)
	local b, c = {}, {}
	if type(a) ~= "table" then return b end
	for _, item in ipairs(a) do
		if type(item) == "string" and item ~= "" and not c[item] then
			c[item] = true
			b[#b + 1] = item
		end
	end
	return b
end

do
	local c = b(rawget(_G, "SHARED_PRIORITY_ITEMS"))
	if #c > 0 then
		a.PriorityList = c
	else
		pcall(function()
			if type(readfile) == "function" and (type(isfile) ~= "function" or isfile("zhub_priority.json")) then
				local c = game:GetService("HttpService"):JSONDecode(readfile("zhub_priority.json"))
				local b = type(c) == "table" and b(c.brainrot) or {}
				if #b > 0 then a.PriorityList = b end
			end
		end)
	end
end

local function PrioNorm(val)
	return (tostring(val):lower():gsub("[%s%-_'%.]", ""))
end

local PrioSet = {}
for _, item in ipairs(a.PriorityList) do
	PrioSet[PrioNorm(item)] = true
end

-- Vérifie si une instance appartient à un Brainrot ou un objet tenu par un joueur (Tool / Model / Accessory)
local function isProtectedHeldOrBrainrot(inst)
	local cur = inst
	while cur and cur ~= workspace do
		local cls = cur.ClassName
		if cls == "Tool" or cls == "Accessory" then
			return true
		end
		if cls == "Model" then
			if cur:FindFirstChild("FakeRootPart") ~= nil or cur:FindFirstChild("RootPart") ~= nil then
				return true
			end
			local parent = cur.Parent
			if parent and parent:IsA("Model") and parent:FindFirstChildOfClass("Humanoid") then
				return true
			end
		end
		cur = cur.Parent
	end
	return false
end

local function d(inst)
	if isProtectedHeldOrBrainrot(inst) then return true end
	local cur = inst
	while cur and cur ~= workspace do
		local name = cur.Name
		local parent = cur.Parent
		if name == "Sounds" or string.sub(name, 1, 14) == "DO_NOT_REMOVE_" then return true end
		if parent == workspace and (name == "MainHighlight" or cur.ClassName == "Highlight") then return true end
		if name == "GenerationBoard" and parent and parent.Name == "Map" and parent.Parent == workspace then return true end
		cur = parent
	end
	return false
end

-- [RÉPARATION 1] Définition de State.Kill et State.FlushKills avant le lancement de e()
local function isVelFlying() return State.VelFlying == true end

function State.Kill(inst)
	if not inst or d(inst) then return end
	local char = LocalPlayer and LocalPlayer.Character
	if char and inst:IsDescendantOf(char) then return end

	if isVelFlying() then
		local q = State.KillQ
		q[#q + 1] = inst
		return
	end
	pcall(function() inst:Destroy() end)
end

function State.FlushKills()
	local q = State.KillQ
	State.KillQ = {}
	local char = LocalPlayer and LocalPlayer.Character
	for i = 1, #q do
		local inst = q[i]
		if inst and inst.Parent and not d(inst) and not (char and inst:IsDescendantOf(char)) then
			pcall(function() inst:Destroy() end)
		end
	end
end

local function e()
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local RunService = game:GetService("RunService")
	local LocalPlr = game:GetService("Players").LocalPlayer

	local XenSyncAll, XenSyncGet, SXE_IsPlotChanKey, sProp
	do
		local channels
		local syncMod, syncReq
		local function getSyncMod()
			if syncMod and syncMod.Parent then return syncMod end
			local pkg = ReplicatedStorage:FindFirstChild("Packages")
			syncMod = pkg and pkg:FindFirstChild("Synchronizer")
			return syncMod
		end
		local function initSync()
			if channels then return true end
			local mod = getSyncMod()
			if not mod then return false end
			if type(syncReq) ~= "table" then
				local req = (getrenv and getrenv().require) or require
				local ok, res = pcall(req, mod)
				if ok and type(res) == "table" then syncReq = res end
			end
			local getFn = type(syncReq) == "table" and rawget(syncReq, "Get")
			local fenvFn = getfenv or (debug and debug.getfenv)
			if type(getFn) ~= "function" or type(fenvFn) ~= "function" then return false end
			local ok, env = pcall(fenvFn, getFn)
			if not ok or type(env) ~= "table" then return false end
			local ch = rawget(env, "Channels")
			if type(ch) ~= "table" then return false end
			channels = ch
			return true
		end
		local function getChannels()
			if channels then return channels end
			initSync()
			return channels
		end
		XenSyncAll = function() return getChannels() end
		XenSyncGet = function(key)
			local ch = getChannels()
			if not ch or key == nil then return nil end
			local ok, val = pcall(rawget, ch, key)
			if ok and type(val) == "table" then return val end
			local ok2, val2 = pcall(function() return ch[key] end)
			if ok2 and type(val2) == "table" then return val2 end
			return nil
		end
		SXE_IsPlotChanKey = function(key)
			return type(key) == "string" and #key >= 32 and string.find(key, "-", 1, true) ~= nil
		end
		sProp = function(tbl, prop)
			if type(tbl) ~= "table" or prop == nil then return nil end
			local cache = rawget(tbl, "CacheTable")
			if type(cache) ~= "table" then
				local ok, res = pcall(function() return tbl.CacheTable end)
				if ok and type(res) == "table" then cache = res end
			end
			if type(cache) ~= "table" then return nil end
			local val = rawget(cache, prop)
			if val ~= nil then return val end
			local ok, res = pcall(function() return cache[prop] end)
			if ok then return res end
			return nil
		end
	end

	local myPlotCache = setmetatable({}, { __mode = "k" })
	local function IsMyPlot(plotData)
		if not plotData then return false end
		if myPlotCache[plotData] then return true end
		local owner = sProp(plotData, "Owner")
		if not owner then return false end
		local isMine = false
		pcall(function()
			if typeof(owner) == "Instance" and owner:IsA("Player") then
				isMine = owner.UserId == LocalPlr.UserId
			elseif type(owner) == "table" and owner.UserId then
				isMine = owner.UserId == LocalPlr.UserId
			elseif typeof(owner) == "Instance" then
				isMine = owner == LocalPlr
			end
		end)
		if isMine then myPlotCache[plotData] = true end
		return isMine
	end
	State.IsMyPlot = IsMyPlot

	local machineTypes = { Fuse = true, Duel = true, Trade = true, Crafting = true }
	local function isInMachine(item)
		if type(item) ~= "table" then return false end
		local m = item.Machine
		if type(m) ~= "table" then return false end
		return machineTypes[m.Type] == true and m.Active == true
	end

	local prioMap = {}
	do
		local list = a.PriorityList
		if type(list) == "table" then
			for idx, name in ipairs(list) do
				if type(name) == "string" then
					local norm = PrioNorm(name)
					if norm ~= "" and not prioMap[norm] then
						prioMap[norm] = idx
					end
				end
			end
		end
	end

	local mutMap = {
		bloodrot = 1, crystal = 2, phantom = 3, candy = 4, lava = 5,
		yinyang = 6, yingyang = 6, radioactive = 7, galaxy = 9, divine = 10,
		divin = 10, rainbow = 11,
	}
	local function getMutation(item)
		if type(item) ~= "table" then return "" end
		local m = item.Mutation or item.mutation or item.Mut
		if type(m) == "table" then m = m.Name or m.Index or m.Type or m[1] end
		if type(m) ~= "string" then return "" end
		return m
	end
	local function getMutRank(mut)
		local norm = tostring(mut or ""):lower():gsub("[%s%-_]", "")
		return mutMap[norm] or 99
	end

	local function isBetterCandidate(cand, currentBest)
		if not cand then return false end
		if not currentBest then return true end
		if cand._pRank < currentBest._pRank then return true end
		if cand._pRank > currentBest._pRank then return false end
		if PrioNorm(cand.index) == PrioNorm(currentBest.index) then
			return cand._mRank < currentBest._mRank
		end
		return false
	end

	local function findBestInPlot(plotId, animalList)
		local best = nil
		if type(animalList) ~= "table" then return nil end
		for slot, item in pairs(animalList) do
			if type(item) ~= "table" then continue end
			local idx = item.Index
			if not idx then continue end
			if isInMachine(item) then continue end
			local pRank = prioMap[PrioNorm(idx)] or math.huge
			local mut = getMutation(item)
			local mRank = getMutRank(mut)
			local cand = {
				name = idx,
				index = idx,
				position = nil,
				plotHint = nil,
				mutation = mut,
				plot = tostring(plotId),
				slot = tostring(slot),
				_pRank = pRank,
				_mRank = mRank,
			}
			if isBetterCandidate(cand, best) then
				best = cand
			end
		end
		return best
	end

	local lastSync, staleCount = {}, {}

	local function nukePlotPodiums(plotInst)
		return
	end

	local function stripNonPrioPodiums(plotInst)
		if not (plotInst and plotInst.Parent) then return end
		if State.MyPlot and plotInst.Name == State.MyPlot then nukePlotPodiums(plotInst) return end
		local syncData
		pcall(function() syncData = XenSyncGet(plotInst.Name) end)
		if syncData and IsMyPlot(syncData) then State.MyPlot = plotInst.Name nukePlotPodiums(plotInst) return end
	end

	State.NukePlotPodiums = nukePlotPodiums
	State.StripNonPrioPodiums = stripNonPrioPodiums

	local function prunePlots()
		local plotsFolder = workspace:FindFirstChild("Plots")
		if not plotsFolder then return end
		for _, plotInst in ipairs(plotsFolder:GetChildren()) do
			if plotInst.Name == State.MyPlot then pcall(nukePlotPodiums, plotInst) continue end
			local syncData
			pcall(function() syncData = XenSyncGet(plotInst.Name) end)
			if syncData and IsMyPlot(syncData) then State.MyPlot = plotInst.Name pcall(nukePlotPodiums, plotInst) continue end
			local name = plotInst.Name
			if syncData == (lastSync[name] or -1) then staleCount[name] = (staleCount[name] or 0) + 1 else lastSync[name] = syncData staleCount[name] = 0 end
		end
	end

	local function scanPets()
		local res = {}
		local bestItem, bestPlot
		local allCh = XenSyncAll and XenSyncAll()
		if type(allCh) == "table" then
			for k, v in next, allCh do
				if not (SXE_IsPlotChanKey and SXE_IsPlotChanKey(k)) then continue end
				if not v then continue end
				if IsMyPlot(v) then
					State.MyPlot = tostring(k)
					local pf = workspace:FindFirstChild("Plots")
					local myP = pf and pf:FindFirstChild(tostring(k))
					if myP then pcall(nukePlotPodiums, myP) end
					continue
				end
				local found = findBestInPlot(k, sProp(v, "AnimalList"))
				if isBetterCandidate(found, bestItem) then
					bestItem = found
					bestPlot = tostring(k)
				end
			end
		end
		if State.StripDone and not State.VelFlying then pcall(prunePlots) end
		if bestItem then
			bestItem._pRank = nil
			bestItem._mRank = nil
			res[1] = bestItem
			if State.LockPrioPlot then pcall(State.LockPrioPlot, bestPlot) end
		end
		return res
	end

	task.spawn(function()
		local start = os.clock()
		while os.clock() - start < 20 do
			local pf = workspace:FindFirstChild("Plots")
			if pf then
				for _, plotInst in ipairs(pf:GetChildren()) do
					local syncData
					pcall(function() syncData = XenSyncGet(plotInst.Name) end)
					if syncData and IsMyPlot(syncData) then
						State.MyPlot = plotInst.Name
						pcall(nukePlotPodiums, plotInst)
						if State.KeepPlot and State.LockPrioPlot then pcall(State.LockPrioPlot, State.KeepPlot) end
						return
					end
				end
			end
			task.wait()
		end
	end)

	task.spawn(function()
		local start = os.clock()
		while os.clock() - start < 12 do
			if State.TPStarted or State.VelFlying then return end
			local ok, list = pcall(scanPets)
			if ok and type(list) == "table" and #list > 0 then return end
			RunService.Heartbeat:Wait()
		end
	end)

	RunService.Heartbeat:Connect(function()
		if not (State.VelFlying or State.TPStarted) and #State.KillQ > 0 then
			pcall(State.FlushKills)
		end
	end)
end

(function()
	local function runOptimizer()
		local PlayersSvc = game:GetService("Players")
		local Lighting = game:GetService("Lighting")
		local lp = PlayersSvc.LocalPlayer
		local function kill(inst) State.Kill(inst) end

		pcall(function() workspace.Terrain.Decoration = false end)

		local mapTargets = {
			FriendPanel = true, Cash = true, Unlock = true, Purchases = true, PlotSign = true,
			CashPad = true, InvisibleWalls = true, Multiplier = true, Slope = true, IncubatorMachine = true,
			FuseMachine = true, RobuxShop = true, AdminBoard = true, SoccerScoreBoard = true,
			CrystalSpinWheel = true, Beehive = true, CraftingMachine = true, Shop = true, Road = true,
			EventBoard = true, TradePlazaPortal = true, LosTraders = true, RNGMachine = true,
			Present = true, StPatricksPot = true, ShopNPCRobuxIdle = true, RoadPanel = true, Honey = true,
			Trap = true, Events = true, Sounds = true, rods = true, Dev = true, ToolsAdds = true,
			__PROJECTILES = true, CrystalMap = true, SpawnLocation = true, UFO = true, Interacts = true,
		}
		local keepPlotItems = {
			Skin = true, Laser = true, AnimalPodiums = true, DeliveryHitbox = true, StealHitbox = true,
			AnimalTarget = true, MainRoot = true, Floor = true, Spawn = true, Door = true, Hitbox = true,
			Base = true, Wall = true, Roof = true, SecondFloor = true, ThirdFloor = true,
			["structure base home"] = true, Unlock = true,
		}
		local removePlotItems = {
			FriendPanel = true, Cash = true, Purchases = true, PlotSign = true, CashPad = true,
			InvisibleWalls = true, Multiplier = true, Events = true, Sounds = true, Slope = true,
		}
		local bodyParts = {
			HumanoidRootPart = true, Head = true, Torso = true, UpperTorso = true, LowerTorso = true,
			LeftUpperArm = true, LeftLowerArm = true, LeftHand = true, RightUpperArm = true,
			RightLowerArm = true, RightHand = true, LeftUpperLeg = true, LeftLowerLeg = true,
			LeftFoot = true, RightUpperLeg = true, RightLowerLeg = true, RightFoot = true,
			["Left Arm"] = true, ["Right Arm"] = true, ["Left Leg"] = true, ["Right Leg"] = true,
		}
		local rigJoints = {
			Humanoid = true, Animator = true, Attachment = true, Motor6D = true,
			AnimationConstraint = true, BallSocketConstraint = true, Weld = true, WeldConstraint = true,
		}
		local groundNames = { Ground = true, Ground_Left = true, Ground_Right = true }
		local partClasses = {
			Part = true, MeshPart = true, UnionOperation = true, WedgePart = true,
			CornerWedgePart = true, TrussPart = true, SpawnLocation = true, Seat = true, VehicleSeat = true,
		}

		local function isUnlockDescendant(inst)
			local cur = inst
			for _ = 1, 12 do
				if not cur then return false end
				if cur.Name == "Unlock" then return true end
				if cur == workspace then return false end
				cur = cur.Parent
			end
			return false
		end

		local function isLocalChar(inst)
			if not (lp and inst) then return false end
			if inst == lp.Character or inst.Name == lp.Name then return true end
			return false
		end

		local function isVfxOrGui(inst)
			local cls = inst.ClassName
			return cls == "Beam" or cls == "Trail" or cls == "ParticleEmitter" or cls == "PointLight"
				or cls == "SpotLight" or cls == "SurfaceLight" or cls == "Fire" or cls == "Smoke"
				or cls == "Sparkles" or cls == "BillboardGui" or cls == "SurfaceGui" or cls == "Highlight"
				or cls == "Decal" or cls == "Texture"
		end

		local function isSkinJunk(inst)
			if not inst then return false end
			if isVfxOrGui(inst) then return true end
			return partClasses[inst.ClassName] == true and not inst.CanCollide
		end

		local function isBrainrotModel(inst)
			if not inst or inst.ClassName ~= "Model" then return false end
			return inst:FindFirstChild("FakeRootPart") ~= nil or inst:FindFirstChild("RootPart") ~= nil
		end

		local function cleanSkin(inst)
			if not (inst and inst.Parent) then return end
			local desc = inst:GetDescendants()
			local toKill = {}
			for i = 1, #desc do
				if isSkinJunk(desc[i]) then toKill[#toKill + 1] = desc[i] end
			end
			for i = 1, #toKill do kill(toKill[i]) end
		end

		local function isKeepPlot(inst)
			local kp = State.KeepPlot
			if not kp then return true end
			return inst and tostring(inst.Name) == tostring(kp)
		end

		local function getPlotAncestor(inst)
			local cur = inst
			for _ = 1, 16 do
				if not cur then return nil end
				local p = cur.Parent
				if p and p.Name == "Plots" then return cur end
				cur = p
			end
			return nil
		end

		local function isRemainingTimeGui(inst)
			if not inst then return false end
			local cur = inst
			for _ = 1, 16 do
				if not cur then break end
				if cur.Name == "RemainingTime" then return true end
				cur = cur.Parent
			end
			local cls = inst.ClassName
			if cls == "BillboardGui" or cls == "SurfaceGui" then
				local found
				pcall(function() found = inst:FindFirstChild("RemainingTime", true) end)
				if found then return true end
			end
			return false
		end

		local function cleanPurchases(inst)
			if not (inst and inst.Parent) then return end
			local children = inst:GetChildren()
			for i = 1, #children do
				local child = children[i]
				if child.Name ~= "PlotBlock" then
					kill(child)
				else
					local desc = child:GetDescendants()
					for j = 1, #desc do
						local dInst = desc[j]
						local cls = dInst.ClassName
						if (cls == "BillboardGui" or cls == "SurfaceGui") and not isRemainingTimeGui(dInst) then
							kill(dInst)
						end
					end
				end
			end
		end

		-- Retire uniquement les particules/lumières mais conserve 100% du modèle, de ses pièces et de son positionnement/weld dans la main
		local function stripPetVfxOnly(model)
			if not model then return end
			local desc = model:GetDescendants()
			for i = 1, #desc do
				local item = desc[i]
				local name = item.Name
				local cls = item.ClassName
				if name == "VfxInstance" or name == "_VfxInstance"
					or cls == "ParticleEmitter" or cls == "Beam" or cls == "Trail" or cls == "Fire"
					or cls == "Smoke" or cls == "Sparkles" then
					pcall(function() item:Destroy() end)
				end
			end
		end
		State.StripPetVfx = stripPetVfxOnly

		-- Surveille les objets tenus dans la main (joueur local ou autres joueurs) : on retire uniquement les particules sans toucher aux pièces ni aux soudures
		local function setupHandWatcher(char)
			if not char then return end
			local function handleHeldItem(child)
				if not child then return end
				if child:IsA("Tool") or child:IsA("Model") or child:IsA("Accessory") then
					task.defer(function()
						if child and child.Parent then
							stripPetVfxOnly(child)
						end
					end)
					child.DescendantAdded:Connect(function(desc)
						local cls = desc.ClassName
						if cls == "ParticleEmitter" or cls == "Beam" or cls == "Trail" or cls == "Fire" or cls == "Smoke" or cls == "Sparkles" then
							pcall(function() desc:Destroy() end)
						end
					end)
				end
			end
			for _, child in ipairs(char:GetChildren()) do
				handleHeldItem(child)
			end
			char.ChildAdded:Connect(handleHeldItem)
		end

		if lp.Character then setupHandWatcher(lp.Character) end
		lp.CharacterAdded:Connect(setupHandWatcher)

		local function isOtherCharJunk(inst, char)
			if not inst then return false end
			if isProtectedHeldOrBrainrot(inst) then return false end
			local cls = inst.ClassName
			if cls == "Tool" or cls == "Model" or cls == "Accessory" then return false end
			if cls == "PathfindingModifier" then return false end
			if cls == "WrapTarget" or cls == "WrapLayer" then return true end
			if cls == "Shirt" or cls == "ShirtGraphic" then return true end
			if cls == "NoCollisionConstraint" then return true end
			local name = inst.Name
			if name == "__HITBOX" or name == "OriginalPosition" or name == "OriginalSize" then return true end
			if rigJoints[cls] then return false end
			if bodyParts[name] then return false end
			return true
		end

		local function isGuidName(str)
			return type(str) == "string" and #str == 36
				and string.match(str, "^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$") ~= nil
		end

		local function isOtherPlayerModel(inst)
			if not (inst and inst.ClassName == "Model") then return false end
			if isLocalChar(inst) then return false end
			if isBrainrotModel(inst) then return false end
			local name = inst.Name
			if type(name) == "string" and string.sub(name, -6) == "_Clone" then return false end
			if PlayersSvc:GetPlayerFromCharacter(inst) then return true end
			if PlayersSvc:FindFirstChild(name) then return true end
			return inst:FindFirstChildOfClass("Humanoid") ~= nil
		end

		local cleanedChars = {}
		local function cleanOtherPlayer(char)
			if State.VelFlying then return end
			if not (char and char.Parent) or isLocalChar(char) or not isOtherPlayerModel(char) then return end
			setupHandWatcher(char)
			local function sweep()
				local desc = char:GetDescendants()
				local toKill = {}
				for i = 1, #desc do
					if isOtherCharJunk(desc[i], char) then toKill[#toKill + 1] = desc[i] end
				end
				for i = 1, #toKill do kill(toKill[i]) end
			end
			sweep()
			if cleanedChars[char] then return end
			cleanedChars[char] = true
			char.DescendantAdded:Connect(function(desc)
				if State.VelFlying then return end
				if desc and desc.Parent and not isLocalChar(char) and isOtherCharJunk(desc, char) then kill(desc) end
			end)
		end

		local function approx(a, b) return math.abs(a - b) < 0.2 end

		local function isDecoTile(inst)
			if not inst or partClasses[inst.ClassName] ~= true then return false end
			if inst.Name == "structure base home" or inst.Name == "Spawn" then return false end
			local sz = inst.Size
			if approx(sz.X, 4) and approx(sz.Y, 1) and approx(sz.Z, 4) then return true end
			if approx(sz.X, 2) and approx(sz.Y, 0.5) and approx(sz.Z, 2) then return true end
			return false
		end

		local function isPodiumTile(inst)
			if not inst or partClasses[inst.ClassName] ~= true then return false end
			if inst.Name == "Spawn" then return false end
			local sz = inst.Size
			if approx(sz.X, 6) and approx(sz.Y, 0.2) and approx(sz.Z, 6) then return true end
			if approx(sz.X, 4) and approx(sz.Y, 0.2) and approx(sz.Z, 4) then return true end
			return false
		end

		local function cleanDecorations(decoFolder)
			if not (decoFolder and decoFolder.Parent) then return end
			local toKill = {}
			local function walk(parent)
				local children = parent:GetChildren()
				for i = 1, #children do
					local child = children[i]
					local cls = child.ClassName
					local name = child.Name
					if name == "Spawn" or name == "PromptAttachment" or cls == "ProximityPrompt" then
					elseif cls == "Model" and isBrainrotModel(child) then
					elseif cls == "Beam" or cls == "PointLight" then toKill[#toKill + 1] = child
					elseif isDecoTile(child) then toKill[#toKill + 1] = child
					else walk(child) end
				end
			end
			walk(decoFolder)
			for i = 1, #toKill do kill(toKill[i]) end
		end

		local function cleanPodiumDecos(podiumsFolder)
			if not (podiumsFolder and podiumsFolder.Parent) then return end
			local toKill = {}
			local function walk(folder)
				if not folder then return end
				local desc = folder:GetDescendants()
				for i = 1, #desc do
					local item = desc[i]
					if item.Name ~= "Spawn" and item.Name ~= "PromptAttachment" and item.ClassName ~= "ProximityPrompt" and isPodiumTile(item) then
						toKill[#toKill + 1] = item
					end
				end
			end
			local children = podiumsFolder:GetChildren()
			for i = 1, #children do
				local child = children[i]
				local base = child:FindFirstChild("Base")
				if base then walk(base:FindFirstChild("Decorations")) end
				walk(child:FindFirstChild("Decorations"))
			end
			for i = 1, #toKill do kill(toKill[i]) end
		end

		local function onPlotChildAdded(plotInst, child)
			if not (child and child.Parent) then return end
			local name = child.Name
			if name == "Skin" then cleanSkin(child); return end
			if name == "Laser" then return end
			if name == "AnimalPodiums" then cleanPodiumDecos(child); return end
			if name == "Decorations" then cleanDecorations(child); return end
			if name == "Purchases" then if isKeepPlot(plotInst) then cleanPurchases(child) else kill(child) end return end
			if keepPlotItems[name] then return end
			if removePlotItems[name] then kill(child); return end
			if isBrainrotModel(child) then stripPetVfxOnly(child); return end
		end

		-- [RÉPARATION 2] Suppression du 'return' qui interrompait la boucle dès le premier élément supprimé
		local function cleanPlotInitial(plotInst)
			if not (plotInst and plotInst.Parent) then return end
			if State.MyPlot and plotInst.Name == State.MyPlot then return end
			State.StrippedPlots[plotInst.Name] = true
			local children = plotInst:GetChildren()
			for i = 1, #children do
				local child = children[i]
				if child and child.Parent then
					local name = child.Name
					if name == "Skin" or name == "Laser" or name == "AnimalPodiums" or name == "Decorations" then
					elseif name == "Purchases" and isKeepPlot(plotInst) then cleanPurchases(child)
					elseif keepPlotItems[name] then
					elseif removePlotItems[name] then kill(child) end
					if child and child.Parent and isBrainrotModel(child) then stripPetVfxOnly(child) end
				end
			end
		end

		local function cleanPlotDetails(plotInst)
			if not (plotInst and plotInst.Parent) then return end
			if State.MyPlot and plotInst.Name == State.MyPlot then return end
			local skin = plotInst:FindFirstChild("Skin")
			if skin then cleanSkin(skin) end
			local podiums = plotInst:FindFirstChild("AnimalPodiums")
			if podiums then cleanPodiumDecos(podiums) end
			local decos = plotInst:FindFirstChild("Decorations")
			if decos then cleanDecorations(decos) end
			local children = plotInst:GetChildren()
			for i = 1, #children do
				local child = children[i]
				if isBrainrotModel(child) then stripPetVfxOnly(child) end
			end
		end

		local function processPlot(plotInst) cleanPlotInitial(plotInst); cleanPlotDetails(plotInst) end

		local function watchPlot(plotInst)
			if not (plotInst and plotInst.Parent) then return end
			plotInst.ChildAdded:Connect(function(child)
				if State.VelFlying then return end
				onPlotChildAdded(plotInst, child)
			end)
			plotInst.DescendantAdded:Connect(function(desc)
				if State.VelFlying then return end
				if not desc then return end
				if isProtectedHeldOrBrainrot(desc) then return end
				if isUnlockDescendant(desc) then return end
				local cls = desc.ClassName
				if cls == "BillboardGui" or cls == "SurfaceGui" then
					if isKeepPlot(plotInst) and isRemainingTimeGui(desc) then return end
					kill(desc)
					return
				end
				if desc.Name == "Spawn" or desc.Name == "PromptAttachment" or cls == "ProximityPrompt" then return end
				if desc.Name == "Decorations" and desc.Parent == plotInst then cleanDecorations(desc); return end
				local parent = desc.Parent
				if not parent then return end
				if partClasses[desc.ClassName] then
					if isDecoTile(desc) then
						local cur = parent
						local inDeco, protected = false, false
						while cur and cur ~= plotInst do
							if isBrainrotModel(cur) or cur.Name == "Spawn" or cur.Name == "AnimalPodiums" then protected = true; break end
							if cur.Name == "Decorations" and cur.Parent == plotInst then inDeco = true end
							cur = cur.Parent
						end
						if inDeco and not protected then kill(desc); return end
					elseif isPodiumTile(desc) then
						local cur = parent
						local inDeco, isSpawn = false, false
						while cur and cur ~= plotInst do
							if cur.Name == "Spawn" then isSpawn = true; break end
							if cur.Name == "Decorations" then inDeco = true end
							if cur.Name == "AnimalPodiums" then
								if inDeco and not isSpawn then kill(desc) end
								return
							end
							cur = cur.Parent
						end
					end
				end
				local cur = parent
				while cur and cur ~= plotInst do
					if cur.Name == "Skin" then
						if isSkinJunk(desc) then kill(desc) end
						return
					end
					cur = cur.Parent
				end
			end)
		end

		local function isOwnedPlot(plotInst)
			if not plotInst then return false end
			if State.MyPlot and plotInst.Name == State.MyPlot then return true end
			return false
		end

		local plotsWatched
		local function handlePlot(plotInst)
			if isOwnedPlot(plotInst) then return end
			processPlot(plotInst)
			watchPlot(plotInst)
		end

		local function watchPlotsFolder(folder)
			if not folder or plotsWatched == folder then return end
			plotsWatched = folder
			local children = folder:GetChildren()
			for i = 1, #children do
				if not isOwnedPlot(children[i]) then processPlot(children[i]); watchPlot(children[i]) end
			end
			folder.ChildAdded:Connect(function(child) handlePlot(child) end)
		end

		State.LockPrioPlot = function(plotId)
			if not plotId then return end
			State.KeepPlot = tostring(plotId)
			local pf = workspace:FindFirstChild("Plots")
			if not pf then return end
			local myP = State.MyPlot and pf:FindFirstChild(State.MyPlot)
			if myP and State.NukePlotPodiums then pcall(State.NukePlotPodiums, myP) end
			local keepP = State.KeepPlot and pf:FindFirstChild(State.KeepPlot)
			if keepP and State.StripNonPrioPodiums then pcall(State.StripNonPrioPodiums, keepP) end
		end

		local function cleanMap(mapFolder)
			local function handleMapChild(child)
				if State.VelFlying then return end
				if child and not groundNames[child.Name] then kill(child) end
			end
			local children = mapFolder:GetChildren()
			for i = 1, #children do handleMapChild(children[i]) end
			mapFolder.ChildAdded:Connect(handleMapChild)
		end

		local movingWatched
		local function watchMovingAnimals(folder)
			if not folder or movingWatched == folder then return end
			movingWatched = folder
			for _, child in ipairs(folder:GetChildren()) do stripPetVfxOnly(child) end
			folder.ChildAdded:Connect(function(child) stripPetVfxOnly(child) end)
		end

		local function onWorkspaceChild(child)
			if not child then return end
			if State.VelFlying then return end
			local name = child.Name
			if child.ClassName == "Camera" or child.ClassName == "Terrain" then return end
			if name == "Plots" then watchPlotsFolder(child); return end
			if name == "RenderedMovingAnimals" then watchMovingAnimals(child); return end
			if name == "Map" then cleanMap(child); return end
			if isLocalChar(child) then return end
			if isBrainrotModel(child) or child:IsA("Tool") then stripPetVfxOnly(child); return end
			if isGuidName(name) then return end
			if isOtherPlayerModel(child) then cleanOtherPlayer(child); return end
			if child.ClassName == "Model" then
				child.ChildAdded:Connect(function() if isOtherPlayerModel(child) then cleanOtherPlayer(child) end end)
			end
			if string.sub(name, 1, 7) == "BeeHive" or string.sub(name, 1, 7) == "Sentry_" then kill(child); return end
			if mapTargets[name] or child.ClassName == "Highlight" then kill(child); return end
			if child.ClassName == "Model" and string.find(name, "'s Rainbow", 1, true) then kill(child) end
		end

		local wsChildren = workspace:GetChildren()
		local plotsObj, mapObj, movingObj
		local others = {}
		for i = 1, #wsChildren do
			local child = wsChildren[i]
			local name = child.Name
			if name == "Plots" then plotsObj = child
			elseif name == "Map" then mapObj = child
			elseif name == "RenderedMovingAnimals" then movingObj = child
			else others[#others + 1] = child end
		end
		if mapObj then cleanMap(mapObj) end
		if movingObj then watchMovingAnimals(movingObj) end
		for i = 1, #others do onWorkspaceChild(others[i]) end
		if plotsObj then watchPlotsFolder(plotsObj) end
		workspace.ChildAdded:Connect(onWorkspaceChild)

		local function watchPlayer(plr)
			if not plr or plr == lp then return end
			if plr.Character then cleanOtherPlayer(plr.Character) end
			plr.CharacterAdded:Connect(cleanOtherPlayer)
		end
		local allPlrs = PlayersSvc:GetPlayers()
		for i = 1, #allPlrs do watchPlayer(allPlrs[i]) end
		PlayersSvc.PlayerAdded:Connect(watchPlayer)

		local function cleanLightingItem(item)
			if State.VelFlying then return end
			if not item then return end
			local cls = item.ClassName
			if cls == "Sky" or cls == "Atmosphere" or cls == "Clouds" or cls == "SunRaysEffect" or cls == "ColorCorrectionEffect" then
				kill(item)
			end
		end
		local lightChildren = Lighting:GetChildren()
		for i = 1, #lightChildren do cleanLightingItem(lightChildren[i]) end
		Lighting.ChildAdded:Connect(cleanLightingItem)

		local function cleanCamEffect(item)
			if not item then return end
			local cls = item.ClassName
			if cls == "ColorCorrectionEffect" or cls == "BlurEffect" then kill(item) end
		end
		local watchedCam
		local function watchCamera(cam)
			if not cam or watchedCam == cam then return end
			watchedCam = cam
			local children = cam:GetChildren()
			for i = 1, #children do cleanCamEffect(children[i]) end
			cam.ChildAdded:Connect(cleanCamEffect)
		end
		watchCamera(workspace.CurrentCamera)
		workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function() watchCamera(workspace.CurrentCamera) end)

		workspace.DescendantAdded:Connect(function(desc)
			if not desc then return end
			if State.VelFlying then return end
			if isProtectedHeldOrBrainrot(desc) then return end
			if lp.Character and desc:IsDescendantOf(lp.Character) then return end

			local cls = desc.ClassName
			if cls == "BillboardGui" or cls == "SurfaceGui" or cls == "Decal" or cls == "Texture" then
				if isUnlockDescendant(desc) then return end
				do local p = getPlotAncestor(desc); if p and isOwnedPlot(p) then return end end
				if (cls == "BillboardGui" or cls == "SurfaceGui") and isKeepPlot(getPlotAncestor(desc)) and isRemainingTimeGui(desc) then return end
				kill(desc)
			end
		end)

		if mapObj and mapObj.Parent then
			local desc = mapObj:GetDescendants()
			for i = 1, #desc do
				local cls = desc[i].ClassName
				if cls == "Decal" or cls == "Texture" then kill(desc[i]) end
			end
		end

		do
			local terrain = workspace.Terrain
			pcall(function() terrain.Decoration = false end)
			pcall(function() terrain:Clear() end)
			local children = terrain:GetChildren()
			for i = 1, #children do kill(children[i]) end
			terrain.ChildAdded:Connect(function(c) if State.VelFlying then return end kill(c) end)
			terrain.DescendantAdded:Connect(function(c) if State.VelFlying then return end if c then kill(c) end end)
		end

		State.StripDone = true
	end

	task.spawn(function()
		if not game:IsLoaded() then game.Loaded:Wait() end
		do
			local plr = Players.LocalPlayer or Players.PlayerAdded:Wait()
			if not plr.Character then plr.CharacterAdded:Wait() end
			if not workspace:FindFirstChild("Plots") then workspace:WaitForChild("Plots", 10) end
		end
		task.spawn(function()
			local ok, err = pcall(e)
			if not ok then warn("[SXE Optimizer] Plot support: " .. tostring(err)) end
			-- [RÉPARATION 3] Affichage de l'erreur si runOptimizer échoue
			local ok2, err2 = pcall(runOptimizer)
			if not ok2 then warn("[SXE Optimizer] Run error: " .. tostring(err2)) end
		end)
	end)
end)();

(function()
	if not State.OptiOn or State.OptiSrc then return end
	State.OptiSrc = true
	task.spawn(function()
		local start = os.clock()
		while not State.StripDone and os.clock() - start < 60 do task.wait(0.05) end
		if type(State.StripPetVfx) ~= "function" then return end
		task.defer(function()
			local pf = workspace:FindFirstChild("Plots")
			if not pf then return end
			for _, plotInst in ipairs(pf:GetChildren()) do
				if State.MyPlot and plotInst.Name == State.MyPlot then continue end
				for _, child in ipairs(plotInst:GetChildren()) do
					if not child:IsA("Model") then continue end
					if not (child:FindFirstChild("RootPart") or child:FindFirstChild("FakeRootPart") or child:FindFirstChildWhichIsA("AnimationController", true)) then
						continue
					end
					pcall(State.StripPetVfx, child)
				end
			end
		end)
	end)
end)();

do
	local fpsCap = (type(setfpscap) == "function" and setfpscap) or (type(set_fps_cap) == "function" and set_fps_cap) or nil
	if fpsCap then pcall(fpsCap, 9999) end
end