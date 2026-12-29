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
			-- C'est un modèle de Brainrot
			if cur:FindFirstChild("FakeRootPart") ~= nil or cur:FindFirstChild("RootPart") ~= nil then
				return true
			end
			-- C'est un modèle attaché à un personnage joueur (ex: brainrot porté en main ou sur le dos)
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
	-- Ne jamais détruire un objet attaché au personnage du joueur local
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
				if type(name) == "string" then prioMap[string.lower(name)] = idx end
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

	local function findBestInPlot(plotId, animalList)
		local best, bestPrio, bestMut = nil, math.huge, 99
		if type(animalList) ~= "table" then return nil end
		for slot, item in pairs(animalList) do
			if type(item) ~= "table" then continue end
			local idx = item.Index
			if not idx then continue end
			if isInMachine(item) then continue end
			local pRank = prioMap[string.lower(idx)] or math.huge
			local mut = getMutation(item)
			local mRank = getMutRank(mut)
			local sameName = best and string.lower(idx) == string.lower(best.index)
			local better = false
			if not best then better = true elseif pRank < bestPrio then better = true elseif sameName and mRank < bestMut then better = true end
			if better then
				bestPrio = pRank
				bestMut = mRank
				best = { name = idx, index = idx, position = nil, plotHint = nil, mutation = mut, plot = tostring(plotId), slot = tostring(slot) }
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
				if found then bestItem, bestPlot = found, tostring(k) break end
			end
		end
		if State.StripDone and not State.VelFlying then pcall(prunePlots) end
		if bestItem then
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
			-- Ne JAMAIS supprimer un objet tenu en main (Tool, Model d'un brainrot, Accessory, etc.) ni ses pièces/soudures !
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
			-- Ne jamais toucher aux brainrots ou outils qui apparaissent temporairement dans le workspace avant d'être attachés à la main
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
			-- Ne pas toucher aux objets attachés aux personnages ni aux brainrots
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
task.spawn(function()
	local Players = game:GetService("Players")
	local Workspace = game:GetService("Workspace")
	local RunService = game:GetService("RunService")

	local LIFT_HEIGHT = 0.5

	if _G.__BrainrotAntiAnimLoaded then return end
	_G.__BrainrotAntiAnimLoaded = true

	local liftedModels = setmetatable({}, { __mode = "k" })
	local hookedAnimators = setmetatable({}, { __mode = "k" })
	local processedModels = setmetatable({}, { __mode = "k" })

	local queue = {}
	local qHead, qTail = 1, 0
	local function enqueue(fn)
		qTail += 1
		queue[qTail] = fn
	end

	RunService.Heartbeat:Connect(function()
		if qHead > qTail then
			if qHead > 1 then
				table.clear(queue)
				qHead, qTail = 1, 0
			end
			return
		end
		local start = os.clock()
		while qHead <= qTail and (os.clock() - start) < 0.0015 do
			local fn = queue[qHead]
			queue[qHead] = nil
			qHead += 1
			if fn then pcall(fn) end
		end
	end)

	local function isPlayerCharacter(model)
		return model and model:IsA("Model") and Players:GetPlayerFromCharacter(model) ~= nil
	end

	local function isBrainrotModel(model)
		if not (model and model:IsA("Model")) then return false end
		if isPlayerCharacter(model) then return false end

		local p = model.Parent
		if p and (p.Name == "RenderedMovingAnimals" or (p.Parent and p.Parent.Name == "Plots")) then
			if model:FindFirstChild("FakeRootPart")
				or model:FindFirstChild("RootPart")
				or model:FindFirstChildWhichIsA("AnimationController", true)
				or model:FindFirstChildOfClass("Humanoid") then
				return true
			end
		end

		if model:FindFirstChild("FakeRootPart") or model:FindFirstChild("RootPart") then
			return true
		end

		return false
	end

	local function stopAnimator(animator)
		if not (animator and animator:IsA("Animator")) then return end
		if hookedAnimators[animator] then return end
		hookedAnimators[animator] = true

		pcall(function()
			for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
				track:Stop(0)
			end
		end)

		local conn
		conn = animator.AnimationPlayed:Connect(function(track)
			pcall(function() track:Stop(0) end)
		end)

		animator.Destroying:Once(function()
			if conn then conn:Disconnect() end
		end)
	end

	local function stripEffect(inst)
		if inst:IsA("ParticleEmitter")
			or inst:IsA("Trail")
			or inst:IsA("Smoke")
			or inst:IsA("Fire")
			or inst:IsA("Sparkles")
			or inst:IsA("Beam")
			or inst:IsA("PointLight")
			or inst:IsA("SpotLight")
			or inst:IsA("SurfaceLight") then
			pcall(function() inst.Enabled = false end)
		elseif inst:IsA("Explosion") then
			pcall(function() inst.Visible = false end)
		end
	end

	local function processBrainrot(model)
		if not (model and model.Parent) then return end
		if processedModels[model] then return end
		if not isBrainrotModel(model) then return end
		processedModels[model] = true

		for _, d in ipairs(model:GetDescendants()) do
			stripEffect(d)
			if d:IsA("Animator") then
				stopAnimator(d)
			elseif d:IsA("AnimationController") then
				local a = d:FindFirstChildOfClass("Animator")
				if a then stopAnimator(a) end
			elseif (d:IsA("LocalScript") or d:IsA("Script")) and string.lower(d.Name) == "animate" then
				pcall(function() d.Disabled = true end)
			end
		end

		model.DescendantAdded:Connect(function(d)
			stripEffect(d)
			if d:IsA("Animator") then
				stopAnimator(d)
			end
		end)

		if not liftedModels[model] then
			liftedModels[model] = true
			pcall(function()
				model:PivotTo(model:GetPivot() + Vector3.new(0, LIFT_HEIGHT, 0))
			end)
		end
	end

	local function scanFolder(folder)
		if not folder then return end
		for _, child in ipairs(folder:GetChildren()) do
			enqueue(function()
				processBrainrot(child)
			end)
		end
		folder.ChildAdded:Connect(function(child)
			enqueue(function()
				processBrainrot(child)
			end)
		end)
	end

	local moving = Workspace:FindFirstChild("RenderedMovingAnimals")
	if moving then
		scanFolder(moving)
	end

	local plots = Workspace:FindFirstChild("Plots")
	if plots then
		for _, plot in ipairs(plots:GetChildren()) do
			enqueue(function()
				scanFolder(plot)
			end)
		end
		plots.ChildAdded:Connect(function(plot)
			enqueue(function()
				scanFolder(plot)
			end)
		end)
	end
end)
do local __pok,__perr=pcall(function()
_G.__SXE_T0=_G.__SXE_T0 or os.clock()
if _G.__SXE_Prelude then return end
_G.__SXE_Prelude=true
pcall(function() local UGS=UserSettings():GetService("UserGameSettings") UGS.SavedQualityLevel=Enum.SavedQualitySetting.QualityLevel1 end)
pcall(function() settings().Rendering.QualityLevel=Enum.QualityLevel.Level01 end)
if type(setfflag)=="function" then
local F={DebugRenderMeshPauseContentRequests="true",DebugContentProviderSkipPreloadFromTextureManager="true",DebugPauseVoxelizer="true",DebugFRMQualityLevelOverride="1",RenderLocalLightUpdatesMax="1",RenderLocalLightUpdatesMin="1",FastGPULightCulling3="True",DebugDisableExpensiveDedupNetAssetCompare="true",TM2SkipMipsForUnstreamable2="True",FixTextureCompositorFramebufferManagement2="True"}
for k,v in pairs(F) do pcall(setfflag,k,v) end
end
local NAMES={RobloxLoadingGUI=true,DevGUIBlackoutCurtain=true}
local function Hide(o) if o:IsA("LayerCollector") then pcall(function() o.Enabled=false end) end end
local function Lift(o) if not NAMES[o.Name] then return end Hide(o) for _,d in ipairs(o:GetDescendants()) do Hide(d) end o.DescendantAdded:Connect(Hide) end
local cg=game:FindFirstChildOfClass("CoreGui")
if cg then cg.ChildAdded:Connect(Lift) for _,c in ipairs(cg:GetChildren()) do Lift(c) end end
task.spawn(function() local RF=game:GetService("ReplicatedFirst") pcall(RF.RemoveDefaultLoadingScreen,RF) end)
end)
if not __pok then warn("[SXE] prelude: "..tostring(__perr)) end
end

local __sxeLoaderOk=(function()
local a={cache={}}
do
  do local function __modImpl()
    local sc={}
    return function(b)
      local c=sc[b]
      if c then return c end
      local ok,s=pcall(game.GetService,game,b)
      if ok and typeof(s)=="Instance" then sc[b]=s return s end
      c=game:FindFirstChildOfClass(b)
      while not c do task.wait() c=game:FindFirstChildOfClass(b) end
      sc[b]=c
      return c
    end
  end
  function a.a() local b=a.cache.a if not b then b={c=__modImpl()} a.cache.a=b end return b.c end end

  do local function __modImpl()
    local b={AMPVerifiedTelemetryHundredthsPercentage='0',AdIntegrationEventsThrottlePointsHundredthsPercent='0',AdIntegrationImpressionEventThrottleEventIngestHundredthsPercent='0',AdIntegrationViewableTimeEventThrottleEventIngestHundredthsPercent='0',AdditionalPrePauseStatsHundredthsPercentage='0',AnalyticsCDNProbeInfluxPermyriad='0',AnalyticsForXBoxCrash_JoinInfluxHundredthsPercentage='0',AnalyticsNS1CDNProbeChancePercent='0',AppConfigurationTelemetryNewEventsThrottleHundredthsPercent='0',AppConfigurationTelemetryThrottleHundredthsPercent='0',AssetRequestPointsHundredthsPercent='0',AssetRequestStatsHundredthsPercent='0',AssetResolutionWorkflowStatsHundredthsPercent='0',AssetResolutionWorkflowTelemetryFailureEventThrottleHundredthsPercent='0',AssetServiceComposeDecalAsyncLoggingHundredthsPercentage='0',AssetWorkflowTelemetryEventThrottleDeferredAssetsPerMillionth='0',AssetWorkflowTelemetryEventThrottlePerMillionth='0',AtlasOverflowReportHundredthsPercent2='0',AvatarChatSubsessionStatsEventThrottleHundrethsPercentV2='0',AvatarFacechatLODCameraDisableTelemetryThrottleHundrethsPercent='0',AvatarFacechatPipelinePerformanceTelemetryThrottleHundrethsPercent='0',AvatarFacechatReplicationOverRCCTelemetryThrottleHundrethsPercent='0',BadgesApiUsageTelemetryHundredthsPercent='0',BatchAssetAPIWorkflowStatsHundredthsPercent='0',BatchLogMessageIngestHundredthsPercent='0',BgUpdateRedirectsHttpErrInfluxHundredthsPercentage='0',BrandProjectDecisionTelemetryThrottleHundredths='0',BrowserTrackerIdTelemetryThrottleHundredthsPercent='0',CEVLowMemoryWarningIgnoredTelemetryThrottleHundredthsPercent='0',CEVLowMemoryWarningTelemetryThrottleHundredthsPercent='0',CLI179323ReportHundredthsPercent='0',CLI193954AddCsgDictionaryServiceTelemetrySessionEventHundredths='0',CLI202494ReportThrottleHundredthsPercent='0',CLI46794SendInputTelemetryHundredthsPercentage='0',CLI52064InfluxHundredthsPercentage='0',CLI61964InfluxThresholdHundredths='0',CaaTelemetryThrottleHundredthsPercent='0',CafTelemetryIntegrationAppLaunchTelemetryThrottleHundredthsPercent='0',CanvasGroupRenderPath_ReportHundredthsPercent='0',CapabilityErrorDetailedEventIngestHundredthsPercentage='0',CapabilityErrorDetailedPointsHundredthsPercentage='0',CapabilityRegularUseEventIngestHundredthsPercentage='0',CapabilityRegularUsePointsHundredthsPercentage='0',CapabilityTelemetryThrottleHundredthsPercent='0',CapabilityUnassignedUseEventIngestHundredthsPercentage='0',CapabilityUnassignedUsePointsHundredthsPercent='0',CharacterLoadingEventConnectionTelemetryThrottleHundredthsPercent='0',ClientConnectionAttemptResultPointsThrottleHundredthsPercent='0',ClientLightingTechnologyChangedTelemetryThrottleHundredthsPercent='0',ClientNetworkInfluxHundredthsPercentage='0',ClientReplicatorStatsEventsThrottleHP='0',ClientReportInitExpJobStatsHundredthPercent='0',ClientReportLuaConnectionSignalsInfluxHundrethsPercentage='0',ClientSideUserHashingTelemetryThrottleHundredthsPercent='0',ClientStatsWithFacsBWPerHundPercent='0',CollectAnalyticsForSystemMenu='false',CollectSessionBatteryTelemetry='false',CollectionServicePerformanceTelemetryThrottleHP='0',CollectionsQueryUsageTelemetryEnabled='false',ComponentManagerTelemetryThrottleHundrethsPercent='0',ComponentMapLiveStatsThrottleHundredthsPercent='0',ConfigModuleRequireAttemptReportHundredthsPercentage='0',ConnectionClosedPointsThrottleHundredthsPercent='0',ContentProviderPreloadHangTelemetryHundredthsPercentage='0',CookieProtocolAnalyticsHundredthsPercentage='0',CookieProtocolAnalyticsPriorityHundredthsPercentage='0',CoreGuiRenderOverflowKicksReportHundredthsPercent='0',CoreScriptTelemetryDownSamplingThousandthsPercent='0',CoreScriptsAnalyticsHundredthsPercentage='0',CrashUploadForceFullPercentagePlaceId='0',CrashUploadToBacktracePercentage='0',CrashUploadToSentryWindowsPercentage='0',CsgOperationMetricsHundredthsPercentage='0',DPJProgressHaltReportThrottleHP='0',DataModelPatcherErrorInfluxHundredthsPercentage='0',DataModelPatcherFunnelInfluxHundredthsPercentage='0',DataPingTracerFpsInfoThrottleHundredthsPercent='0',DataStoreInfluxReportNonParsableDataPerMyriad='0',DataStoreInfluxReportNonParsableDataPerMyriadWithKey='0',DestroyedModuleRequireReportHundredthsPercentage='0',DetailedBandwidthStatsInfluxHundrethsPercentage='0',DisconnectReasonDiagThrottlePercent='0',DownloadBandwidthNetworkIdFailInfluxHundredthsPercentage='0',DragDetectorDragAnalyticsThrottleHundredthsPercent='0',DynamicReloaderFailureInfluxHundrethsPercentage='0',DynamicReloaderFileFailureInfluxHundredthsPercentage='0',DynamicTextureManagerReportingHundredthsPercent='0',EditableImageEventStreamReportPercent='0',EditableImageInitLoggingHundredthsPercentage='0',EditableMemoryTelemetryHundredthsPercentage='0',EditableMeshAPIUsageLoggingHundredthsPercentage='0',EditableMeshInitLoggingHundredthsPercentage='0',EditableMeshRuntimeErrorLoggingHundredthsPercentage='0',EditableMeshSessionLoggingHundredthsPercentage='0',EditableMeshUnpublishLoggingHundredthsPercentage='0',EditableSessionTelemetryHundredthsPercentage='0',EmitFSSizeTelemetry='false',EmitFSUploadTelemetry='false',EmitOpTypeInRCCTelemetry='false',EmitSSSnapSizeTelemetry='false',EnableAdRewardNotificationTelemetry='false',EnableAnimatorApiTelemetryToGrafana='false',EnableAudioPlayerTelemetry2='false',EnableAvatarChangeTelemetryJoinDelay='false',EnableAvatarFacechatReplOverRCCTelemetry='false',EnableCCLAbilityUsageTelemetry='false',EnableCCLCustomAbilityPointsSampling='false',EnableCCLLibraryLoadTelemetry='false',EnableCanvasGroupRenderPathTelemetry2='false',EnableCppSoundTelemetry7='false',EnableCrossExperienceVoiceIgnoreLowMemoryWarningTelemetry='false',EnableDLICAdoptionTelemetry='false',EnableDeprecatedPerformPurchaseTelemetry='false',EnableDesktopWebViewTelemetry='false',EnableDesktopWebViewTelemetryUrlField='false',EnableForceOTAAnalytics='false',EnableInExperienceAvatarChangeTelemetry='false',EnableLogCullingTelemetryForControl='false',EnableModifiedAudioTelemetry='false',EnablePartyVoiceMemoryPhaseTelemetry='false',EnablePaymentsProtocolPerformSubscriptionPurchaseTelemetry='false',EnablePerfDataGatherTelemetry2='false',EnablePerfStatsAPI='false',EnablePlayersGetFriendsAsyncTelemetry='false',EnablePreloadingTelemetry='false',EnableRobloxSubscriptionPurchaseEngineTelemetry='false',EnableUploadTelemetry='false',EnableWebGameJoinBtidTelemetry='false',EnableWebLoginTokenTelemetry='false',EngineStabilityRandomDeferReportingPercentage='0',EngineStabilityReportThrottleHundredthsPercent='0',EphemeralStatsInfluxReportingPriorityHundredthsPercent='0',EphemeralStatsInfluxReportingThrottleHundredthsPercent='0',EventIngestInstrumentThrottleHundrethsPercent='0',ExtractPackageDefinition_DehydrationGameRccPointsHundredthsPercent='0',ExtractPackageDefinition_DehydrationTelemetryHundredthsPercent='0',ExtractPackageDefinition_HydrationGameRccPointsHundredthsPercent='0',ExtractPackageDefinition_HydrationTelemetryHundredthsPercent='0',FrustumPerfTelemetryThrottleHP='0',GamePassPurchaseAnalyticsThrottleHundredthsPercent='0',GamePhysicsMetricsReportingHundredthsPercentage='0',GetDiskUsageSamplingPercent='0',GpuHDRSupportReportThrottleHundredthsPercent='0',GraphicsVulkanAnalyticsHundredthPercent='0',GroupsApiUsageTelemetryHundredthsPercent='0',GuiClassUsageAnalytics_ReportHundredthsPercent='0',GuiServiceChromeSignalAPIAnalytics_ReportHundredthsPercent='0',GuiServiceMenuConnectionTelemetry_ReportHundredthsPercent='0',GuiServiceSetMenuOpenTelemetry_ReportHundredthsPercent='0',HSRMismatchTelemetryHundredthsPercentage='0',Http2StatsHundredthsPercent='0',HttpBatchApiShutdownInfluxHundrethsPercentage='0',HttpCacheCleanupMetricsHundredthsPercent='0',HttpConnTrackPointsHundredthsPercent='0',HttpConnXferPointsHundredthsPercent='0',HttpDownloadBandwidthInfluxHundredthsPercentage='0',HttpDownloadBandwidthInfluxHundredthsPercentageV2='0',HttpGAFailureReportPercent='0',HttpInfluxHundredthsPercentage='0',HttpInfluxReportsPerMillion='0',HttpReportCLI111800HundredthsPercent='0',HttpServiceAggregateBandwidthReportThrottleHundredthsPercentage='0',HttpServiceBandwidthReportThrottleHundredthsPercentage='0',HttpServiceEventReportThrottleHundredthPercent='0',HttpServiceOpenCloudReportUrlHundredthsPercentage='0',HttpServicePluginRequestReportThrottleHundredthPercent='0',HttpServiceRequestTimeReportThrottleHundredthsPercentage='0',HttpServiceTlsProbeInfluxHundredthsPercentage='0',HttpServiceTransportFailureInfluxHundredthsPercentage='0',HttpStatsDnsErrorInfluxReportsPerMillion='0',HttpStatsErrorInfluxReportsPerMillion='0',HttpWrapperTelemetryHundredthsPercent='0',HumanoidAssetSwapperOnApplyNewMakeupAssetsLoggingHundredthsPercentage='0',HumanoidSimWorldReportPercentageHundredths='0',HumanoidStateChangeEventIngestThrottleHundrethsPercent='0',IASReportPlaceStatUsageHundrethsPercent='0',ISRInputPingStatsTelemetryThrottleHundredthsPercent='0',IdempotentDevProductPurchaseAnalyticsThrottleHundredthsPercent='0',IkControlTelemetryEventsThrottleHundrethsPercent='0',ImmersiveAdImpressionEventPointsThrottleHundrethsPercent='0',ImmersiveAdLoadPointsThrottleHundrethsPercent='0',ImmersiveAdPerfDataPointsThrottleHundrethsPercent='0',ImmersiveAdProgressPointsThrottleHundrethsPercent='0',ImmersiveAdTeleportEventPointsThrottleHundrethsPercent='0',ImmersiveAdUnloadPointsThrottleHundrethsPercent='0',ImmersiveAdVideoCompletionEventPointsThrottleHundrethsPercent='0',ImmersiveAdViewableImpressionPointsThrottleHundrethsPercent='0',InferredCrashReportToBacktraceThrottleHundredthsPercentage='0',InfluxReportRCCStatsHundredthsPercentage='0',InfluxReportingPackageAnalyticsHundrethsPercent='0',IntegrityCheckedProcessorReportHttpFailureMessageHundredthsPercentage='0',IntegrityCheckedProcessorReportPlayerIntegrityAnalyticsHundredthsPercent='0',InvalidNumPropertyAssignReportHundredthsPercentage='0',InvalidStringAtomReportHundredthsPercentage='0',InvalidTelemetryInputEventThrottleHundredthsPercentage='0',JoinAllInfluxHundredthsPercentage='0',JoinGameFailureInfluxHundredthsPercentage='0',JoinInfluxHundredthsPercentage='0',JoinInfoLengthReportHundredthsPercentage='0',KeyboardLayoutUsage_ReportHundredthsPercent='0',LDLPGSStatsRatePercent='0',LargePropertiesAnalyticsHundredthsPercentage='0',LcDeformerPropertySetEventHundredthsPercentageSentEventIngest='0',LegacyStyleUsed_ReportPercentHundredths='0',LegacyTelemetryStatsActionThrottleHundredthsPercent='0',LibMpTelemetrySamplePermyriad='0',LinkingProtocolInfluxEventIngestsHundredthsPercentage='0',LinkingProtocolInfluxHundredthsPercentage='0',LinkingProtocolInfluxPointsHundredthsPercentage='0',LinkingProtocolInfluxPriorityHundredthsPercentage='0',LmsDisableReportingHundredthPercent='0',LmsInfluxDbHundredthsPercentage='0',LoadAssetAsyncTelemetryThrottleHundredthsPercent='0',LoadAssetTelemetryThrottleHundredthsPercent='0',LoadAssetVersionTelemetryThrottleHundredthsPercent='0',LoadStreamAnimationFailureTelemetryHundredthsPercentage='0',LocServicePerformanceAnalyticsHundredthsPercentage='0',LocalizationAnalyticsSamplesPerMillion='0',LocalizationTableAnalyticsSenderClientToServerSampleRateHundrethsPercent='0',LocalizationTableAnalyticsSenderServerToHttpSampleRateHundrethsPercent='0',LogLineReportingHundredthsPercent='0',LogReportingStatsHundredthsPercent='0',LongAvatarAssetTelemetryThrottleHundredthsPercent='0',LuaGcStatsCycleEphemeralHundrethsPercentage='0',LuaGcStatsEphemeralHundrethsPercentage='0',LuaGcStatsInfluxHundrethsPercentage='0',LuaGcStatsNonDefaultInfluxHundrethsPercentage='0',LuauCodegenAggregateStatsEventHundredthsPercent='0',LuauCodegenStatsEventHundredthsPercent='0',LuauHeapProfilerTelemetryHundredthsPercentage='0',LuauRefinementTelemetryInfluxPriorityHundredthsPercentage='0',LuobuDevPublishAnalyticsHundredthsPercentage='0',MarketplaceApiUsageTelemetryHundredthsPercent='0',MemoryPageFaultsTelemetryEnabledHundredthPercent='0',MeshCompressionSampleRateHundredthsPercent='0',MeshSimplificationLoggingHundredthPercentage='0',MissingDataPingReportThrottleHundredthsPercent='0',NavigationServiceInfluxDbPercentStatsReported='0',NetPermEventReportPerMyriadEventIngest='0',NetworkDataSenderHaltReportThrottleHP='0',NetworkEmulationConfigPointsThrottleHundredthsPercent='0',NetworkFilterReportSizingRemovalCharacterHundrethsPercentage='0',NetworkObjectsStatsHundredthsPercentage='0',NetworkPhysicsSenderHaltReportThrottleHP='0',NetworkReportJDIProcessingKibanaPerHunPercent='0',NewCSGAPISessionStatsHundredthsPercentage='0',NewSettingsEndpointExceptionInfluxPermyriad='0',OpenTelemetrySampleRateHundredthPercent='0',PPJProgressHaltReportThrottleHP='0',PackageAnalyticsHundredthsPercentage='0',PacketErrorInfluxHundredthsPercentage='0',ParallelLuaStatsEventHundredthsPercent='0',ParallelLuaStatsInfluxHundrethsPercentage='0',PathfindingHFBHighMemoryThrottleHundrethsPercentPoints='0',PathfindingHighComputeImplTimeReportThrottleHundrethsPercentPoints='0',PathfindingLargeTileThrottleHundrethsPercentPoints='0',PathfindingPartPositionExceedTileCapacityThrottleHundrethsPercentPoints='0',PathfindingRaycastLoopCapThrottleHundrethsPercentPoints='0',PathfindingStatsPerRequestThrottleHundrethsPercentEIPerRequest='0',PathfindingStatsPerRequestThrottleHundrethsPercentEIPerSession='0',PathfindingStatsPerRequestThrottleHundrethsPercentPoints='0',PerPauseStatsInfluxHundredthsPercentage='0',PercentApiRequestsRecordGoogleAnalytics='0',PercentReportingLeaveGameAnalytics='0',PercentileTelemetryHundredPercent='0',PerfDataAdaptiveTelemetryV2ThrottleHundredthsPercent='0',PerfDataOnTelemetryV2ThrottleHundredthsPercent='0',PerformanceControlComputeTelemetryHundredthPercentageSentEventIngest='0',PerformanceControlComputeTelemetryHundredthPercentageSentPoint='0',PerformanceControlEventIngestHundredthPercentageSent='0',PerformanceControlPointsHundredthPercentageSent='0',PerformanceControlTelemetryHundredthPercentageSentEventIngest='0',PerformanceControlTelemetryHundredthPercentageSentPoint='0',PerformanceTelemetryGlobalThrottleHundredthsPercent='0',PhysicsMemoryTelemetryHundredthsPercentage='0',PlayerApiUsageTelemetryHundredthsPercent='0',PlayerHumanoidTypeAnalyticsReportPercent='0',PlayersApiUsageTelemetryHundredthsPercent='0',PostJoinSetsStatsHundredths='0',PredictedSpawnPrewarmStatsThrottleHP='0',ProductInfoCacheInvalidatedTelemetryHundredthsPercent='0',PurchasePayloadOutcomeTelemetryThrottleHundredthsPercent='0',RCCPhysicsSimulationLoadStatsReportingThresholdPercentHundredths='0',RCCSimulatingInterpolationCorrectionDistanceReportingThresholdPercentHundredths='0',RCCThumbnailReportHundredthsPercent='0',RM3T0CadenceExperimentTelemetryHundredthsPercent='0',RUCalculation_ReportHundredthsPercent='0',RUDryRunTelemetryHundredthsPercent='0',RakNetDecryptionFailureReportHundredthsPercent='0',RakNetMissingPingPongReportThrottleHundredthsPercent='0',RakNetPingTracePointsEventThrottlePerMillion='0',RakNetStoppedProductionReportHundredthsPercentage='0',RaknetBandwidthInfluxHundredthsPercentageV2='0',RaknetDownloadBandwidthInfluxHundredthsPercentage='0',RbxStorageCategoryStatsThrottleHP='0',RbxStorageRollingStatsHundredthsPercent='0',RbxTelemetryForTelemetryBindingsEventThrottleHundredthsPercentage='0',RbxTransportDummyClientPingStatsThrottleHP='0',RbxmFileManagerOperationalEventLoggingThrottleHundredthsPercent='0',RccTemporaryAutosaveLoggingPercentage='0',RealtimeMediaRtcStatsThrottleHundredthsPercent='0',ReceiptHandlingTelemetryEventHundredthsPercent='0',RenderReportShadowMapUpdateTimeHundredthPercent='0',RenderShaderLoadAnalyticsHundredthPercent='0',ReplicatorDataPingReportHundredthPercentage='0',ReplicatorJdiReportThrottlePercent='0',ReplicatorJoinDataItemStatsInfluxHundrethsPercentage='0',ReplicatorJoinDataItemV2StatsInfluxHundrethsPercentage='0',ReplicatorJoinSnapInfluxHundrethsPercentage='0',ReplicatorVariantSpeedReportPerHundredthPercentage='0',ReportAUMPAnalyticsPercentageHundredths='0',ReportAnimationReplicationTelemetry='false',ReportBadGlyphProviderIdHundredthsPercent='0',ReportBaseNetworkMetricsStatsHundredths='0',ReportBasePlayerGuiClassUsageTelemetryHundredthsPercent='0',ReportBatchedRaycastTelemetry='false',ReportCharHashDescriptionLCEventsThrottleHundrethsPercent='0',ReportClientJoinRxStatsHundrethsPercentage='0',ReportClientProcessPacketMetricsStatsHundredths='0',ReportContextActionServiceBindEventsHundrethsPercent2='0',ReportControllerManagerPercent='0',ReportDeadKickCodeUsageDetailedHundredthsPercentage='0',ReportDeadKickCodeUsageHundredthsPercentage='0',ReportDebugCallstackThrottleHundredthPercent='0',ReportDropPktStatsToInflux_HundredthsPercentage='0',ReportGamepadUsageEventThrottleHundrethsPercent='0',ReportHangStatusThrottleHundredthPercent='0',ReportHumanoidRigPercentageHundredths='0',ReportInteractivitySelectionModeSummaryEventThrottleHundrethsPercent='0',ReportJoinDataItemCacheEfficiencyHundrethsPercentage2='0',ReportJoinDataItemV2CacheEfficiencyHundrethsPercentage2='0',ReportJoinInstaceStatsToEventIngestHundredthsPercent='0',ReportLatencyStatsHundredthsPercentage='0',ReportLightTypeTelemetry='false',ReportLodDataStatsHundredthsPercentage='0',ReportManifestParseLoadingErrorHundrethsPercentage='0',ReportMeshLodTelemetry='false',ReportMeshManagerUsedUnusedTelemetry='false',ReportMeshManagerVersionTelemetry='false',ReportMeshStreamingTelemetry3='false',ReportNetworkSyncMemoryUsage2HundredthsPercentage='0',ReportOutputDeviceInfoEventRateHundredthsPercentage='0',ReportOutputDeviceInfoRateHundredthsPercentage='0',ReportParameterContentHundredthsPercent='0',ReportPath2DAnalyticsEnabled_Perf='false',ReportPath2DInstanceAPICallsHundrethsPercent='0',ReportPath2DRecomputeTimeHundrethsPercent='0',ReportPhysicsFPSStatsForInfluxHundredthsPercentage='0',ReportRTLSupportValueThrottleHundrethsPercent='0',ReportRaknetDeferredTimeMsHundredthsPercentage='0',ReportRbxTransportTimeDifferenceTelemetry='false',ReportRbxTransportTimeInitializationTelemetry='false',ReportRecordingDeviceInfoEventRateHundredthsPercentage='0',ReportRecordingDeviceInfoRateHundredthsPercentage='0',ReportReplicateDestroySettingInfluxHundredthsPercentage='0',ReportReplicatorSessionSummaryStatsToInfluxHundredthsPercent='0',ReportReplicatorStatsToInfluxHundredthsPercent='0',ReportRigDescriptionCountTelemetry='false',ReportSimulationToFBLatencyInfluxHundredthsPercentage='0',ReportTextScraperHttpFailureMessageHundredthsPercentage='0',ReportTextureStreamingTelemetry7='false',ReportTimeBetweenTTClientHundredthsPercentage='0',ReportTimeBetweenTTServerHundredthsPercentage='0',ReportTopReplicationContainerAndAvatarStatsHundredths='0',ReportUserInputServiceGestureEventsHundrethsPercent='0',ReportVREnabledEventThrottleHundrethsPercent3='0',ReportVRRefreshRateChangeBelowLowerBoundThrottleHundrethsPercent='0',ReportVirtualCursorEventThrottleHundrethsPercent3='0',ReportollectionServiceEventThrottleHundrethsPercent='0',RestrictedReadStatsHundredthsPercent='0',RobloxTelemetryAvatarEditorServiceItemDetailsBatchingAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryAvatarMetricsTrackSingularAssetRequestThrottleHundredthsPercent='0',RobloxTelemetryClientDisconnectEventsThrottleHundredthsPercent='0',RobloxTelemetryClientDisconnectPointsThrottleHundredthsPercent='0',RobloxTelemetryDeveloperSubscriptionProductInfoAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryGamePassOwnershipBatchingAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryGamePassesProductInfoBatchingAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryGetBundleDetailsBatchingAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryLoadTestEndThrottleHundredthsPercent='0',RobloxTelemetryLoadTestEndV2ThrottleHundredthsPercent='0',RobloxTelemetryLoadTestStartThrottleHundredthsPercent='0',RobloxTelemetryLogDeleteFailureEventThrottleHundredthsPercent='0',RobloxTelemetryMarketplaceDeprecatedSubscriptionFuncUseThrottleHundredthsPercent='0',RobloxTelemetryPacketMissFrameWindowMetricsThrottleHundredthsPercent='0',RobloxTelemetryProductInfoBatchingAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryProductInfoBatchingValidationAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryRankProductsBatchingAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryRccDisconnectEventsThrottleHundredthsPercent='0',RobloxTelemetryRccDisconnectPointsThrottleHundredthsPercent='0',RobloxTelemetryRealtimeConnectionEventsThrottleHundredthsPercent='0',RobloxTelemetryRealtimeEventsThrottleHundredthsPercent='0',RobloxTelemetrySharedStringReplicationPointsThrottleHundredthsPercent='0',RobloxTelemetryStatThresholdHundredthsPercent='0',RobloxTelemetryTopRecommendedProductsBatchingAnalyticsThrottleHundredthsPercent='0',RuntimeContentTelemetryHundredthsPercentage='0',RuntimeInjectorTelemetryThrottleHundredthsPercent='0',RuppDeserializationErrorReportHundredthsPercent='0',ScreenGuiSafeAreaPropertiesAnalyticsEventIngest_ReportHundredthsPercent='0',ScreenGuiTopbarSafeInsetsAnalyticsEventIngest_ReportHundredthsPercent='0',ScreenTimeStatReporterToInfluxHundredthsPercentage='0',ScriptContextTelemetryThrottleHundredthsPercent='0',SendJoinTimeDeltasToDiagLuobu_HundredthsPercentage='0',SendJoinTimeDeltasToDiag_HundredthsPercentage='0',SendLegacyChatTelemetry='false',SendLowMemoryTelemetry2='false',SendRenderFidelityTelemetry2='false',SendScreenOrientationToEventIngestHundredthsPercentage='0',ServerReportRakNetBandwidthTelemetryHundredthsPercentage='0',ServerStatsReportingPerHundPercent='0',SessionPauseStatsInfluxHundredthsPercentage='0',SessionReportAppSuccessEventIngestThrottleHundredthsPercent='0',SessionReportAppSuccessPointsThrottleHundredthsPercent='0',SessionReportCrashErrorEventIngestThrottleHundredthsPercent='0',SessionReportCrashErrorPointsThrottleHundredthsPercent='0',SessionReportSuccessEventIngestThrottleHundredthsPercent='0',SessionReportSuccessPointsThrottleHundredthsPercent='0',SessionStreamTotalStatsThrottleHP='0',SimAeroDedupCollisionTelemetryHundredthsPercentage='0',SimFluidSaveOrPublishStatsHundredthsPercentage='0',SimFluidSessionStatsHundredthsPercentage='0',SimPhysicsSteppingMethodStatsHundredthsPercentage='0',SimReportAveWorldstepTimeEventIngestPercent='0',SimReportAveWorldstepTimePercent='0',SlimControllerACRRequestEventEventIngestThrottleHundredthsPercent='0',SlimControllerACRRequestEventPointsThrottleHundredthsPercent='0',StrictStringConvertReportHundredthsPercentage='0',StyleQueryUsageAnalytics_ReportHundredthsPercent='0',StylingAnalyticsHundredthsPercentage='0',StylingAnalyticsPostGameSessionEventHundredthsPercentage='0',SurfaceControllerErrorTelemetryThrottleHundredthsPercent='0',TaskLibExclusiveReportHundredthsPercentage='0',TaskLibReportBadDesynchronizeCallHundrethsPercentage='0',TaskLibReportBadSynchronizeCallHundrethsPercentage='0',TcClientReplicatorStatsEventsThrottleHP='0',TcServerReplicatorStatsEventsThrottleHP='0',TeamCreateSaveCompressionFailureTelemetryThrottleHundredthsPercent='0',TelemetryContextInfoMismatchThrottleHundredthPercent='0',TelemetryProfilerHundredthsPercentage='0',TelemetryStressTestPerMyriad='0',TelemetryStressTestPerMyriad2='0',TeleportClientNetworkErrorInfluxHundredthsPercentage='0',TeleportErrorDebugInfluxHundredthsPercentage='0',TeleportExceptionInfluxHundredthsPercentage='0',TeleportV2InvocationsAnalyticsInfluxHundredthsPercentage='0',TeleportV2InvocationsInfluxHundredthsPercentage='0',TeleportV2TeleportSuccessInfluxHundredthsPercentage='0',TeleportValidationErrorInfluxHundredthsPercentage='0',TextChatServiceRoundtripLatencySampleRateHundrethsPercent='0',TextChatTelemetrySendAsyncFailureThrottlePermyriad='0',TextSafetyAnalyticsSenderClientToServerSampleRateHundrethsPercent='0',TextScraperReportMatchedExpiredSourceHundredthsPercent='0',TextUsageData_ReportHundredthsPercent='0',TouchQueueMetricsInfluxHundredthsPercentage2='0',TraceRouteTelemetryRealThrottleHundredthsPercent='0',TraceRouteTelemetryThrottleHundredthsPercent='0',TrackingGcStatsHundredths='0',UICornerStats_ReportHundredthsPercent='0',UIDragDetectorDragAnalyticsThrottleHundredthsPercent='0',UIListLayoutStats_ReportHundredthsPercent2='0',UIPerfSplitCoreDev_ReportHundredthsPercent2='0',UISYS1483_ReportRatePercentHundredths='0',UIScrollingTime_ReportHundredthsPercent2='0',UIShadowStats_ReportHundredthsPercent='0',UIStylingUpdateTime_ReportHundredthsPercent='0',UITimeOnGameLoaded_ReportHundredthsPercent='0',Vector3CurveTelemetryEventsThrottleHundrethsPercent='0',VideoFrameErrorMetricsReportHundredthsPercent='0',VideoMetricsABRReportPlaySessionHundredthsPercent='0',VideoMetricsClientHundredthsPercent='0',VideoMetricsClientHundredthsPercentMomentsOverride='0',VideoMetricsServiceHundredthsPercent='0',VideoOldEncryptedVideoFormatMetricsReportHundredthsPercent='0',VideoRCCMetricsReportHundredthsPercent='0',VideoSamplerCreatedHundredthsPercent='0',VideoSamplerGetSamplesAtTimesAsyncHundredthsPercent='0',VideoServiceMetricsEventstreamReportHundredthsPercent='0',VideoStatsInfluxReportHundredthsPercent='0',VideoStatsInfluxReportHundredthsPercentMomentsOverride='0',VideoTTFFMetricsReportHundredthsPercent='0',VideoTTFFMetricsReportHundredthsPercentMomentsOverride='0',VideoThumbnailMetricsReportHundredthsPercent='0',VoiceChatCallEndTelemetryHundredthsPercentage='0',VoiceChatNoIceCandidatesTelemetryHundredthsPercentage='0',VoiceChatPeerConnectionFailedTelemetryThrottleHundredthsPercent='0',VoiceRtcStatsEventIngestThrottleHundredthsPercent='0',VoiceRtcStatsSplitEventIngestThrottleHundredthsPercent='0',VoiceVolumeControlsChangePerUserEventIngestThrottleHundredthsPercent='0',VoiceVolumeControlsJoinEventIngestThrottleHundredthsPercent='0',VoiceVolumeControlsLeaveEventIngestThrottleHundredthsPercent='0',VoiceVolumeControlsPointsThrottleHundredthsPercent='0',WHAM1707UploadFailureTelemetryPercent='0',WeakExpiredRequireReportHundredthsPercent='0',WebSocketConnectResultPointsHundredthsPercent='0',WebSocketDisconnectPointsHundredthsPercent='0',WebStreamClientEventReportThrottleHundredthPercent='0',WinLinkingProtocolInfluxHundredthsPercentage='0',WinLinkingProtocolInfluxPriorityHundredthsPercentage='0',WindowsNewWebBrowserTelemetryThrottleHundredthsPercent='0',WindowsWebViewTelemetryThrottleHundredthsPercent='0',WiringApiEventIngestHundredthsPercent='0',WiringApiReportingHundredthsPercent='0',WrapDeformerCreationLoggingHundredthsPercentage='0',kAssetsUploadApiFlowTelemetryEventLoggingPerMyriad='0',WrapLayeredDeformerTextureTransferLoggingHundredthsPercentage='0',WrapTextureTransferOnPerformTransferLoggingHundredthsPercentage='0'}
    return b
  end
  function a.b() local b=a.cache.b if not b then b={c=__modImpl()} a.cache.b=b end return b.c end end
end

local ac=a.a()
local ad=a.b()

-- Roue de l'événement conservée (HackerSpinWheel et EventBoard exclus)
local u={Sounds='ReplicatedStorage',PlayWaveEvents='ReplicatedStorage'}
local ws={AdventCalendar=true,BrosMachine=true,StPatricksPot=true,LosTraders=true,Baolidget=true,FuseMachine=true,RNGMachine=true,Shop=true,RobuxShop=true,Beehive=true,JumpLTMMachine=true,Sounds=true,TradePlazaPortal=true}
local w={Folder=true,ModuleScript=true}
local x={StarterScript=true}

-- Nettoyage des taches floues (BillboardGui des podiums/animaux, particules, halos, lumières)
local function CleanVisualTaches(obj)
  if obj:IsA("ParticleEmitter") or obj:IsA("Beam") or obj:IsA("Trail") or obj:IsA("Light") or obj:IsA("Sparkles") or obj:IsA("Fire") or obj:IsA("Smoke") then
    if not obj:FindFirstAncestorOfClass("Tool") then
      pcall(function() obj.Enabled=false end)
    end
  elseif obj:IsA("BillboardGui") then
    -- Les taches rouges/bleues/jaunes/vertes sont les BillboardGui des Brainrots sur les podiums ou le tapis
    if obj:FindFirstAncestor("AnimalPodiums") or obj:FindFirstAncestor("RenderedMovingAnimals") or obj:FindFirstAncestor("Plots") then
      if obj.Name ~= "Hint" then
        pcall(function() obj.Enabled=false end)
      end
    end
  elseif obj:IsA("SurfaceGui") then
    if obj:FindFirstAncestor("AnimalPodiums") or obj:FindFirstAncestor("RenderedMovingAnimals") then
      pcall(function() obj.Enabled=false end)
    end
  end
end

local function t(y)
  CleanVisualTaches(y)
  if ws[y.Name] and y.Parent==workspace then y:Destroy() return end
  local z=y.ClassName
  if 'CoreScript'==z then
    if not x[y.Name] then pcall(function() y.Enabled=false end) end
    return
  end
  -- Note : On ne désactive plus les LocalScript/Script/Synchronizer du jeu afin que le vol manuel (touche E),
  -- le port des Brainrots et les outils (Quantum Cloner, etc.) fonctionnent normalement.
  if not w[z] then return end
  local A=u[y.Name]
  local B=A and y.Parent
  if B and (B.Name==A or B.ClassName==A) then
    task.defer(y.Destroy,y)
    return
  end
end

game.DescendantAdded:Connect(t)
local y={RobloxReplicatedStorage=true,CoreGui=true,CorePackages=true}
for A,B in game:GetChildren() do
  local C,D=pcall(function() return B.ClassName end)
  if C and not y[D] then
    local E,F=pcall(B.GetDescendants,B)
    local H=if E then F else {}
    for I,J in H do t(J) end
  end
end

local A=game:FindFirstChildOfClass'CoreGui'
local C=A and A:FindFirstChild"RobloxGui"
local D=if C then C:GetChildren() else {}
for E,F in D do
  if F.ClassName=='CoreScript' then t(F) end
end

local E={
  ClientPacketHealthyAllocationPercent='100',
  ClientPacketMinMicroseconds='0',
  MaxProcessPacketsStepsPerCyclic='50',
  MaxProcessPacketsJobScaling='100',
  MaxProcessPacketsStepsAccumulated='150',
  ClientPacketMaxFrameMicroseconds='200000',
  ClientPacketHealthyMsPerSecondLimit='1000',
  ClientPacketUnhealthyContEscMsPerSecond='1000',
  AssetProviderWorkflowExecutorSleepMicroSeconds='1000',
  RakNetLoopMs='1',
  MaxStreamPacketsPerStep='128',
  MaxConsecutiveStreamJobWorkLoad='8',
  NetAssetInlineBytesPerStep='65536',
  ContentProviderJobDutyCycleMicroseconds='8000',
  MaxContentProviderRunsPerStep='40',
  MaxContentProviderRunsAccumulated='80',
  HttpBatchApi_minWaitMs='0',
  HttpBatchApi_maxWaitMs='5',
  NumConcurrentBatchWorkflowsPerAssetProviderInstance='8',
  TaskSchedulerTasksDefaultMaxTimeMsPerCycle='30',
  GCReducesQuotaPercent='0',
  DynamicTextureManagerPrepareBudgetMicroSeconds='8000',
  DebugDisableExpensiveDedupNetAssetCompare='true',
  DebugFRMQualityLevelOverride='1',
  RenderLocalLightUpdatesMax='1',
  RenderLocalLightUpdatesMin='1',
  DebugGraphicsPreferD3D11='True',
  DebugGraphicsPreferD3D11FL10='True',
  GraphicsEnableD3D10Compute='True',
  DebugGraphicsDisableDirect3D11='False',
  FastGPULightCulling3='True',
  TM2SkipMipsForUnstreamable2='True',
  FixTextureCompositorFramebufferManagement2='True'
}
local F={
  DebugRenderMeshPauseContentRequests={'true','false'},
  DebugContentProviderSkipPreloadFromTextureManager={'true','false'},
  DebugPauseVoxelizer={'true','false'}
}
local H=type(setfflag)=='function'
if H then
  for I,J in F do pcall(setfflag,I,J[1]) end
  for I,J in E do pcall(setfflag,I,J) end
  task.spawn(function() for I,J in ad do pcall(setfflag,I,J) end end)
end

task.spawn(function()
  local I=ac'RunService'
  local J=ac'Players'
  local K
  K=I.Heartbeat:Connect(function()
    local L=J.LocalPlayer
    local M=L and L.Character
    if not (M and M:FindFirstChild'HumanoidRootPart') then return end
    K:Disconnect()
    if H then
      for N,O in F do pcall(setfflag,N,O[2]) end
    end
  end)
end)

task.spawn(function()
  local I=ac'Workspace':WaitForChild'RenderedMovingAnimals'
  local function Unrender(J) task.defer(J.Destroy,J) end
  I.ChildAdded:Connect(Unrender)
  for J,K in I:GetChildren() do Unrender(K) end
end)

return true
end)()

-- Optimisations physiques et réseau
do
  pcall(function()
    settings().Physics.AllowSleep=false
    settings().Physics.PhysicsEnvironmentalThrottle=Enum.EnviromentalPhysicsThrottle.Disabled
    settings().Physics.ThrottleAdjustTime=0
  end)
  pcall(function()
    game:GetService("NetworkClient"):SetOutgoingKBPSLimit(100000)
  end)
end

-- Semi-transparence des plots + suppression continue des taches floues (BillboardGui/particules)
task.delay(5,function()
  local XWorkspace=game:GetService("Workspace")
  local orig=setmetatable({},{__mode="k"})
  local conns={}
  local loopId=0
  local ALPHA=0.5
  local FOLDERS={"Base","PlotSign","FriendPanel","Cash","Laser","Decorations","Skin","Unlock","Purchases"}

  local function scrubObj(obj)
    if obj:IsA("ParticleEmitter") or obj:IsA("Beam") or obj:IsA("Trail") or obj:IsA("Light") then
      pcall(function() obj.Enabled=false end)
    elseif obj:IsA("BillboardGui") then
      if obj.Name ~= "Hint" then
        pcall(function() obj.Enabled=false end)
      end
    end
  end

  local function setTransparency(instance,alpha,id)
    if not instance or id~=loopId then return end
    local function apply(obj)
      scrubObj(obj)
      if obj:IsA("BasePart") then
        if orig[obj]==nil then
          orig[obj]=(obj.Transparency==alpha) and 0 or obj.Transparency
        end
        local o=orig[obj]
        if o<1 then
          local target=o+(1-o)*alpha
          if math.abs(obj.Transparency-target)>0.01 then obj.Transparency=target end
        end
      end
    end
    apply(instance)
    for i,child in ipairs(instance:GetDescendants()) do
      apply(child)
      if i%20==0 then task.wait() if id~=loopId then return end end
    end
  end

  local function trackSubtree(root,alpha,id)
    if not root or id~=loopId then return end
    setTransparency(root,alpha,id)
    if id~=loopId then return end
    conns[#conns+1]=root.DescendantAdded:Connect(function(obj)
      if id~=loopId then return end
      setTransparency(obj,alpha,id)
    end)
  end

  local function processPlot(plot,alpha,id)
    if not plot or id~=loopId then return end
    for _,fname in ipairs(FOLDERS) do
      if id~=loopId then return end
      trackSubtree(plot:FindFirstChild(fname),alpha,id)
    end
    if id~=loopId then return end
    conns[#conns+1]=plot.ChildAdded:Connect(function(child)
      if id~=loopId then return end
      for _,fname in ipairs(FOLDERS) do
        if child.Name==fname then trackSubtree(child,alpha,id) break end
      end
    end)
    local podiums=plot:FindFirstChild("AnimalPodiums")
    if podiums then
      local function processPodium(podium)
        for _,child in ipairs(podium:GetChildren()) do
          if child.Name=="Claim" then trackSubtree(child,alpha,id)
          elseif child.Name=="Base" then trackSubtree(child:FindFirstChild("Decorations"),alpha,id)
          elseif child:IsA("Model") and child.Name~="Decorations" then trackSubtree(child,alpha,id) end
        end
        for _,d in ipairs(podium:GetDescendants()) do
          scrubObj(d)
        end
      end
      for _,podium in ipairs(podiums:GetChildren()) do processPodium(podium) end
      conns[#conns+1]=podiums.ChildAdded:Connect(function(podium)
        if id~=loopId then return end
        task.wait(0.1)
        if id~=loopId then return end
        processPodium(podium)
      end)
      conns[#conns+1]=podiums.DescendantAdded:Connect(function(d)
        if id~=loopId then return end
        scrubObj(d)
      end)
    end
  end

  local function applyAllPlots(alpha,id)
    local plotsFolder=XWorkspace:FindFirstChild("Plots")
    if not plotsFolder then return end
    for _,plot in ipairs(plotsFolder:GetChildren()) do
      if id~=loopId then return end
      processPlot(plot,alpha,id)
      task.wait()
    end
    conns[#conns+1]=plotsFolder.ChildAdded:Connect(function(plot)
      if id~=loopId then return end
      task.wait(0.2)
      processPlot(plot,alpha,id)
    end)
  end

  for _,c in ipairs(conns) do if typeof(c)=="RBXScriptConnection" then c:Disconnect() end end
  conns={}
  loopId=loopId+1
  local id=loopId
  task.spawn(function()
    while id==loopId and not XWorkspace:FindFirstChild("Plots") do task.wait(0.2) end
    if id~=loopId then return end
    pcall(applyAllPlots,ALPHA,id)
  end)
end)

-- Suppression automatique des erreurs UI/Téléportation
task.spawn(function()
  local Players=game:GetService("Players")
  local LP=Players.LocalPlayer or Players.PlayerAdded:Wait()
  local TeleportService=game:GetService("TeleportService")
  if _G.SXE_ClearErrStop then pcall(_G.SXE_ClearErrStop) end
  if _G.MeerkoCleanErrStop then pcall(_G.MeerkoCleanErrStop) end
  local _ref=cloneref or function(x) return x end
  local GS=_ref(game:GetService("GuiService"))
  local running,conns=true,{}
  task.spawn(function()
    while running do
      if _G.SXE_ClearErr~=false and _G.MeerkoClearErr~=false then
        pcall(function() GS:ClearError() end)
      end
      task.wait(tonumber(_G.SXE_ClearErrGap) or 0.35)
    end
  end)
  conns[#conns+1]=TeleportService.TeleportInitFailed:Connect(function(plr,result,message,placeId)
    if plr~=LP then return end
    local name="Unknown"
    pcall(function() name=result and result.Name or tostring(result) end)
    _G.SXE_ClearErrLast={result=name,message=tostring(message or ""),placeId=placeId,at=os.clock()}
  end)
  _G.SXE_ClearErrStop=function()
    running=false
    for _,c in ipairs(conns) do pcall(function() c:Disconnect() end) end
    conns={}
    _G.SXE_ClearErrStop=nil
  end
end)

-- HUD FPS et Ping
task.spawn(function()
  local Players=game:GetService("Players")
  local RunService=game:GetService("RunService")
  local LP=Players.LocalPlayer or Players.PlayerAdded:Wait()
  if _G.SXE_HudStop then pcall(_G.SXE_HudStop) end
  local parent=nil
  if type(gethui)=="function" then
    local ok,h=pcall(gethui)
    if ok then parent=h end
  end
  if not parent then parent=LP:FindFirstChildOfClass("PlayerGui") or LP:WaitForChild("PlayerGui",10) end
  if not parent then return end
  local old=parent:FindFirstChild("SXEHud")
  if old then old:Destroy() end
  local gui=Instance.new("ScreenGui")
  gui.Name="SXEHud"
  gui.ResetOnSpawn=false
  gui.IgnoreGuiInset=true
  gui.DisplayOrder=9999
  gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
  gui.Parent=parent
  local box=Instance.new("Frame")
  box.AnchorPoint=Vector2.new(0.5,0)
  box.Position=UDim2.new(0.5,0,0,6)
  box.Size=UDim2.fromOffset(152,24)
  box.BackgroundColor3=Color3.fromRGB(18,18,22)
  box.BackgroundTransparency=0.25
  box.BorderSizePixel=0
  box.Parent=gui
  local lbl=Instance.new("TextLabel")
  lbl.BackgroundTransparency=1
  lbl.Size=UDim2.fromScale(1,1)
  lbl.Font=Enum.Font.GothamBold
  lbl.TextSize=13
  lbl.TextColor3=Color3.fromRGB(235,235,240)
  lbl.Text="-- FPS   -- ms"
  lbl.Parent=box
  local frames,acc=0,0
  local conn=RunService.RenderStepped:Connect(function(dt)
    frames=frames+1
    acc=acc+dt
    if acc<0.5 then return end
    local fps=math.floor(frames/acc+0.5)
    local ok,p=pcall(LP.GetNetworkPing,LP)
    local ms=0
    if ok and type(p)=="number" then ms=math.floor(p*1000+0.5) end
    lbl.Text=string.format("%d FPS   %d ms",fps,ms)
    if fps>=50 then
      lbl.TextColor3=Color3.fromRGB(120,230,140)
    elseif fps>=30 then
      lbl.TextColor3=Color3.fromRGB(240,210,120)
    else
      lbl.TextColor3=Color3.fromRGB(240,120,120)
    end
    frames=0
    acc=0
  end)
  _G.SXE_HudStop=function()
    if conn then conn:Disconnect() conn=nil end
    if gui then gui:Destroy() end
    _G.SXE_HudStop=nil
  end
end)

-- FastBoot (Qualité minimale & masquage écrans de chargement)
task.spawn(function()
  local okFB,errFB=pcall(function()
    _G.SXE_FastBoot=true
    pcall(function()
      local UGS=UserSettings():GetService("UserGameSettings")
      UGS.SavedQualityLevel=Enum.SavedQualitySetting.QualityLevel1
    end)
    pcall(function()
      settings().Rendering.QualityLevel=Enum.QualityLevel.Level01
    end)
    if type(setfflag)=="function" then
      local F={
        DebugFRMQualityLevelOverride="1",
        RenderLocalLightUpdatesMax="1",
        RenderLocalLightUpdatesMin="1",
        FastGPULightCulling3="True",
        DebugDisableExpensiveDedupNetAssetCompare="true",
        TM2SkipMipsForUnstreamable2="True",
        FixTextureCompositorFramebufferManagement2="True",
      }
      for k,v in pairs(F) do pcall(setfflag,k,v) end
    end
    local cg=game:FindFirstChildOfClass("CoreGui")
    local NAMES={RobloxLoadingGUI=true,DevGUIBlackoutCurtain=true}
    local function Hide(o)
      if o:IsA("LayerCollector") then pcall(function() o.Enabled=false end) end
    end
    local function Lift(o)
      if not NAMES[o.Name] then return end
      Hide(o)
      for _,d in ipairs(o:GetDescendants()) do Hide(d) end
      o.DescendantAdded:Connect(Hide)
    end
    if cg then
      cg.ChildAdded:Connect(Lift)
      for _,c in ipairs(cg:GetChildren()) do Lift(c) end
    end
    task.spawn(function()
      local RF=game:GetService("ReplicatedFirst")
      pcall(RF.RemoveDefaultLoadingScreen,RF)
    end)
  end)
  if not okFB then warn("[SXE] FastBoot: "..tostring(errFB)) end
end)

-- NoTextures (Suppression des textures/accessoires du skin uniquement, animations conservées)
task.spawn(function()
  local okNT,errNT=pcall(function()
    if _G.SXE_NoTextures==nil then _G.SXE_NoTextures=true end
    local Players=game:GetService("Players")
    local LPnt=Players.LocalPlayer
    while not LPnt do Players:GetPropertyChangedSignal("LocalPlayer"):Wait() LPnt=Players.LocalPlayer end
    local KILL={Accessory=true,Hat=true,Shirt=true,Pants=true,ShirtGraphic=true,CharacterMesh=true,Decal=true,Texture=true}
    local function bare(o)
      if _G.SXE_NoTextures~=true then return end
      if o:FindFirstAncestorOfClass("Tool") then return end
      for cls in pairs(KILL) do
        if o:IsA(cls) then pcall(function() o:Destroy() end) return end
      end
      if o:IsA("MeshPart") then
        pcall(function() o.TextureID="" end)
      elseif o:IsA("SpecialMesh") then
        pcall(function() o.TextureId="" end)
      end
    end
    local function strip(char)
      if not char then return end
      local anim=char:FindFirstChild("Animate")
      if anim and anim:IsA("LocalScript") then anim.Enabled=true end
      for _,d in ipairs(char:GetDescendants()) do bare(d) end
      char.DescendantAdded:Connect(bare)
    end
    LPnt.CharacterAdded:Connect(strip)
    if LPnt.Character then strip(LPnt.Character) end
    _G.SXE_StripNow=function() strip(LPnt.Character) end
  end)
  if not okNT then warn("[SXE] NoTextures: "..tostring(errNT)) end
end)
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")

local player = Players.LocalPlayer

local flyingUp = false
local speed = 76

local connection
local animateScript

local function setupCharacter(character)
    local root = character:WaitForChild("HumanoidRootPart")
    character:WaitForChild("Humanoid")

    animateScript = character:WaitForChild("Animate")

    if connection then
        connection:Disconnect()
    end

    flyingUp = false
    animateScript.Disabled = false

    connection = RunService.Heartbeat:Connect(function()
        if flyingUp and root.Parent then
            root.AssemblyLinearVelocity = Vector3.new(
                root.AssemblyLinearVelocity.X,
                speed,
                root.AssemblyLinearVelocity.Z
            )
        end
    end)
end

player.CharacterAdded:Connect(setupCharacter)

if player.Character then
    setupCharacter(player.Character)
end

UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.R then
        flyingUp = true

        if animateScript then
            animateScript.Disabled = true
        end
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.R then
        flyingUp = false

        if animateScript then
            animateScript.Disabled = false
        end
    end
end)
-- BJK Hub - Alarme Brainrots (Seuil 45M+ & UI Ultra-Compacte Auto-Fermée • Orange Foncé & Noir)
-- Paramètres sonores : Sound ID modifiable & sauvegardé | Volume Max 10 verrouillé

local cframe = CFrame.new(0, -4, 0)
local vector, vector2, tbl, Players, localPlayer, v, bjkHubGen, mainConfig
vector = Vector3.new(40, 1, 40)
vector2 = Vector3.new(0, 3.35, 0)
tbl = {}
Players = game:GetService("Players")
localPlayer = Players.LocalPlayer
v = nil
local humanoidRootPart = nil
local humanoid = nil

local DEFAULT_SOUND_ID = "4813454669"
local LOCKED_SOUND_VOLUME = 10
local SOUND_SAVE_FILE = "BJK_AlarmSoundID.txt"

-- Fonctions de sauvegarde et de chargement persistant du Sound ID
local function loadSavedSoundID()
	local saved = nil
	if type(isfile) == "function" and type(readfile) == "function" then
		pcall(function()
			if isfile(SOUND_SAVE_FILE) then
				local content = readfile(SOUND_SAVE_FILE)
				if type(content) == "string" then
					local clean = content:match("%d+")
					if clean and #clean > 0 then
						saved = clean
					end
				end
			end
		end)
	end
	if not saved and type(_G.BJK_CustomSoundID) == "string" then
		local clean = _G.BJK_CustomSoundID:match("%d+")
		if clean and #clean > 0 then
			saved = clean
		end
	end
	return saved or DEFAULT_SOUND_ID
end

local function saveSoundID(newId)
	local clean = tostring(newId or ""):match("%d+")
	if not clean or #clean == 0 then
		return nil
	end
	_G.BJK_CustomSoundID = clean
	if type(writefile) == "function" then
		pcall(function()
			writefile(SOUND_SAVE_FILE, clean)
		end)
	end
	return clean
end

local currentSoundID = loadSavedSoundID()
_G.BJK_CustomSoundID = currentSoundID

_G.BJK_IsA = function(arg, arg2)
	local className = arg.ClassName
	local tbl4 = tbl[arg2]
	if not tbl4 then
		tbl4 = {}
		tbl[arg2] = tbl4
	end
	local isA = tbl4[className]
	if isA == nil then
		isA = arg:IsA(arg2)
		tbl4[className] = isA
	end
	return isA
end

-- Protection environnement identique à la version originale
local tbl4 = {
	writefile = 1, readfile = 1, appendfile = 1, isfile = 1, delfile = 1,
	listfiles = 1, makefolder = 1, isfolder = 1, delfolder = 1, loadstring = 1,
	hookfunction = 1, hookmetamethod = 1, newcclosure = 1, getgenv = 1, getrenv = 1,
	getreg = 1, getgc = 1, getrawmetatable = 1, setrawmetatable = 1, setreadonly = 1,
	getconnections = 1, firesignal = 1, gethui = 1, get_hidden_gui = 1,
	getcustomasset = 1, setclipboard = 1, queue_on_teleport = 1,
	getscriptclosure = 1, getscriptbytecode = 1, decompile = 1,
	identifyexecutor = 1, getexecutorname = 1, request = 1, http_request = 1,
	syn = 1, protect_gui = 1, checkcaller = 1, islclosure = 1, iscclosure = 1,
	clonefunction = 1, getcallingscript = 1, getnilinstances = 1,
	setthreadidentity = 1, getthreadidentity = 1, set_thread_identity = 1, get_thread_identity = 1,
}

local env = getfenv(0)
local obj = setmetatable({}, {
	__index = function(_, arg2)
		if tbl4[arg2] then
			return nil
		end
		return env[arg2]
	end,
	__newindex = function(_, arg2, arg3)
		env[arg2] = arg3
	end,
})

_G.BJK_SafeCall = function(arg, ...)
	if type(setfenv) ~= "function" then
		return pcall(arg, ...)
	end
	local v2 = table.pack(...)
	local fn2, thread, v3, v4
	fn2 = function()
		setfenv(0, obj)
		return table.pack(pcall(arg, table.unpack(v2, 1, v2.n)))
	end
	setfenv(fn2, obj)
	thread = coroutine.create(fn2)
	v3, v4 = coroutine.resume(thread)
	if not v3 then
		return false, v4
	end
	if type(v4) ~= "table" then
		return false, v4
	end
	return table.unpack(v4, 1, v4.n)
end

_G.BJK_HubGen = (_G.BJK_HubGen or 0) + 1
bjkHubGen = _G.BJK_HubGen

local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")
local SoundService = game:GetService("SoundService")
local Debris = game:GetService("Debris")
local Players2 = Players
local localPlayer2 = localPlayer

_G.BJK_IS_MOBILE = UIS.TouchEnabled or UIS.KeyboardEnabled == false

_G.BJKBuscaGui = function(name)
	local hui = gethui and gethui()
	if hui and hui:FindFirstChild(name) then
		return hui:FindFirstChild(name)
	end
	if CoreGui:FindFirstChild(name) then
		return CoreGui:FindFirstChild(name)
	end
	local pg = localPlayer2 and localPlayer2:FindFirstChild("PlayerGui")
	if pg and pg:FindFirstChild(name) then
		return pg:FindFirstChild(name)
	end
	return nil
end

-- Configuration : Sound ID modifiable & persistant | Volume 10 verrouillé
local rawConfig = {
	BrainrotAlert = true,
	PrioritySoundAlert = true,
	MinAlarmGen = 45000000, -- 45 Millions/s
}

mainConfig = setmetatable({}, {
	__index = function(_, key)
		if key == "PrioritySoundID" then
			return currentSoundID
		elseif key == "PrioritySoundVolume" then
			return LOCKED_SOUND_VOLUME
		end
		return rawConfig[key]
	end,
	__newindex = function(_, key, value)
		if key == "PrioritySoundVolume" then
			return -- Bloque toute tentative de modification du volume
		elseif key == "PrioritySoundID" then
			local saved = saveSoundID(value)
			if saved then
				currentSoundID = saved
			end
			return
		end
		rawConfig[key] = value
	end,
})
_G.MainConfig = mainConfig

-- Critères de déclenchement : strictement >= 45M/s
local function matchesAlarmCriteria(petName, rawName, genValue)
	return (tonumber(genValue) or 0) >= (tonumber(mainConfig.MinAlarmGen) or 45000000)
end

-- Synchronizer passif
do
	local tbl6 = {}
	local v2, v3

	local function fn5()
		if v2 then
			return v2
		end
		local ok, result = pcall(function()
			return require(ReplicatedStorage:WaitForChild("Packages", 4):WaitForChild("Synchronizer", 4))
		end)
		if ok then
			v2 = result
		end
		return v2
	end

	local function fn6(arg)
		return setmetatable({ _xenCT = arg }, {
			__index = function(arg2, arg3)
				if arg3 == "Get" then
					return function(_, arg5)
						local value = rawget(arg2, "_xenCT")
						return value and value[arg5]
					end
				end
				if arg3 == "GetTable" then
					return function()
						return rawget(arg2, "_xenCT")
					end
				end
				local value = rawget(arg2, "_xenCT")
				return value and value[arg3]
			end,
		})
	end

	local function fn7()
		local v4 = fn5()
		if not v4 or type(v4.GetAllChannels) ~= "function" then
			return
		end
		local getAllChannels = v4.GetAllChannels
		v4.GetAllChannels = function(...)
			local v5 = getAllChannels(...)
			if not v3 and type(v5) == "table" then
				v3 = v5
			end
			return v5
		end
	end

	fn7()

	_G.__getSync = fn5

	_G.XenSyncGet = function(arg)
		if arg == nil then
			return nil
		end
		if v3 then
			local value = rawget(v3, arg)
			if value and type(value) == "table" and type(value.Get) == "function" then
				return value
			end
			for k, v4 in pairs(v3) do
				if tostring(k) == arg and type(v4) == "table" and type(v4.Get) == "function" then
					return v4
				end
			end
		end
		if tbl6[arg] then
			return tbl6[arg]
		end
		local v4 = fn5()
		if not v4 or type(v4.GetTableFromChannel) ~= "function" then
			return nil
		end
		local ok, result = pcall(v4.GetTableFromChannel, v4, arg)
		if ok and type(result) == "table" then
			local v5 = fn6(result)
			tbl6[arg] = v5
			return v5
		end
		return nil
	end

	_G._xenRefresh = function(arg)
		local v4 = fn5()
		if not v4 or type(v4.GetTableFromChannel) ~= "function" then
			return tbl6[arg]
		end
		local ok, result = pcall(v4.GetTableFromChannel, v4, arg)
		if ok and type(result) == "table" then
			local v5 = tbl6[arg]
			if v5 then
				rawset(v5, "_xenCT", result)
				return v5
			end
			v5 = fn6(result)
			tbl6[arg] = v5
			return v5
		end
		tbl6[arg] = nil
		return nil
	end

	local Animals, Mutations, Traits
	local function fn8()
		if Animals then
			return true
		end
		local ok = pcall(function()
			local datas = ReplicatedStorage:WaitForChild("Datas", 10)
			Animals = require(datas:WaitForChild("Animals"))
			Mutations = require(datas:WaitForChild("Mutations"))
			Traits = require(datas:WaitForChild("Traits"))
		end)
		return ok and Animals ~= nil
	end

	_G._xenGen = function(arg, arg2, arg3)
		if not fn8() then
			return 0
		end
		local v4 = Animals[arg]
		if not v4 or not v4.Generation then
			return 0
		end
		local n = 1
		if arg2 and arg2 ~= "None" and arg2 ~= "" then
			local v5 = Mutations[arg2]
			if v5 and v5.Modifier then
				n = n + v5.Modifier
			end
		end
		if arg3 then
			if type(arg3) == "string" and arg3 ~= "None" then
				for match in arg3:gmatch("[^, ]+") do
					local v5 = Traits[match]
					if v5 and v5.MultiplierModifier then
						n = n + v5.MultiplierModifier
					end
				end
			elseif type(arg3) == "table" then
				for _, v5 in ipairs(arg3) do
					local v6 = Traits[v5]
					if v6 and v6.MultiplierModifier then
						n = n + v6.MultiplierModifier
					end
				end
			end
		end
		return v4.Generation * n
	end

	_G._xenAnimShim = setmetatable({
		GetGeneration = function(_, arg2, arg3, arg4)
			return _G._xenGen(arg2, arg3, arg4)
		end,
	}, {
		__index = function(_, arg2)
			local ok, result = pcall(function()
				return require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Animals"))
			end)
			if ok and type(result) == "table" then
				return rawget(result, arg2)
			end
			return nil
		end,
	})
end

local function getPlotOwner(arg)
	if not arg then
		return nil
	end
	local v2 = _G.__getSync and _G.__getSync()
	if v2 then
		local v3 = _G.XenSyncGet(arg.Name)
		if v3 then
			local Owner = v3:Get("Owner")
			if Owner then
				if typeof(Owner) == "Instance" and Owner:IsA("Player") then
					return Owner
				elseif type(Owner) == "table" and Owner.Name then
					return Players2:FindFirstChild(Owner.Name)
				elseif type(Owner) == "number" then
					return Players2:GetPlayerByUserId(Owner)
				end
			end
		end
	end
	local plotSign = arg:FindFirstChild("PlotSign")
	local textLabel = plotSign and plotSign:FindFirstChild("SurfaceGui") and plotSign.SurfaceGui:FindFirstChild("Frame") and plotSign.SurfaceGui.Frame:FindFirstChild("TextLabel")
	if textLabel then
		local text = textLabel.Text
		local match = text and text:match("^(.-)'") or text
		if match then
			for _, player_ in ipairs(Players2:GetPlayers()) do
				if player_.DisplayName == match or player_.Name == match then
					return player_
				end
			end
		end
	end
	return nil
end

local SharedState = {
	AllAnimalsCache = {},
	CacheVersion = 0,
	InitialScanComplete = false,
	ListNeedsRedraw = false,
}

-- =========================================================================
-- SYSTÈME D'ALARME (SON + BANNIÈRE)
-- =========================================================================
local _prioritySoundCooldown = 0

local function playPrioritySound(arg)
	if not arg and tick() - _prioritySoundCooldown < 2 then
		return
	end
	if not arg and not (mainConfig and mainConfig.PrioritySoundAlert) then
		return
	end

	local flag3 = false
	if arg then
		flag3 = true
	else
		pcall(function()
			local allAnimalsCache = SharedState and SharedState.AllAnimalsCache
			if allAnimalsCache then
				for _, v9 in ipairs(allAnimalsCache) do
					if matchesAlarmCriteria(v9.name, v9.rawName, v9.genValue) then
						local plot = v9.plot
						if plot then
							local plotsFolder = _G.PlotsFolder or Workspace:FindFirstChild("Plots")
							local v10 = plotsFolder and plotsFolder:FindFirstChild(plot)
							if v10 and getPlotOwner(v10) == localPlayer2 then
								continue
							end
						end
						flag3 = true
						break
					end
				end
			end
		end)
	end

	if not flag3 then
		return
	end

	_prioritySoundCooldown = tick()

	pcall(function()
		local sound = Instance.new("Sound")
		sound.SoundId = "rbxassetid://" .. currentSoundID
		sound.Volume = LOCKED_SOUND_VOLUME
		sound.Parent = SoundService
		sound:Play()
		Debris:AddItem(sound, 5)
	end)
end

local function ShowPriorityAlertImpl(text, text2, arg, arg2, text3)
	if mainConfig and mainConfig.BrainrotAlert == false then
		return
	end

	local str = arg and arg:gsub("%s+", ""):lower() or ""
	local tbl9 = {
		gold = Color3.fromRGB(255, 222, 89),
		diamond = Color3.fromRGB(37, 196, 254),
		bloodrot = Color3.fromRGB(145, 0, 27),
		rainbow = Color3.fromRGB(255, 0, 251),
		candy = Color3.fromRGB(255, 70, 246),
		lava = Color3.fromRGB(255, 149, 0),
		galaxy = Color3.fromRGB(170, 60, 255),
		yinyang = Color3.fromRGB(255, 255, 255),
		radioactive = Color3.fromRGB(104, 245, 0),
		cursed = Color3.fromRGB(245, 56, 56),
		divine = Color3.fromRGB(255, 209, 59),
		cyber = Color3.fromRGB(121, 219, 255),
		normal = Color3.fromRGB(220, 95, 20),
		none = Color3.fromRGB(220, 95, 20),
	}

	local v9 = (gethui and gethui()) or CoreGui
	local v10 = tbl9[str] or Color3.fromRGB(220, 95, 20)
	local str2 = (str ~= "" and str ~= "none") and arg:upper() or "NORMAL"

	local bjkPriorityAlert = v9:FindFirstChild("BJK_PriorityAlert")
	if bjkPriorityAlert then
		bjkPriorityAlert:Destroy()
	end

	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "BJK_PriorityAlert"
	screenGui.ResetOnSpawn = false
	screenGui.DisplayOrder = 999
	screenGui.Parent = v9

	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(0, 230, 0, 60)
	frame.Position = UDim2.new(0.5, 0, 0, -80)
	frame.AnchorPoint = Vector2.new(0.5, 0)
	frame.BackgroundColor3 = Color3.fromRGB(12, 10, 8)
	frame.BackgroundTransparency = 0.04
	frame.BorderSizePixel = 0
	frame.Parent = screenGui

	local uICorner = Instance.new("UICorner")
	uICorner.CornerRadius = UDim.new(0, 8)
	uICorner.Parent = frame

	local uIStroke = Instance.new("UIStroke")
	uIStroke.Color = v10
	uIStroke.Thickness = 1.4
	uIStroke.Transparency = 0.15
	uIStroke.Parent = frame

	local topLbl = Instance.new("TextLabel", frame)
	topLbl.Size = UDim2.new(1, -14, 0, 13)
	topLbl.Position = UDim2.new(0, 8, 0, 4)
	topLbl.BackgroundTransparency = 1
	topLbl.Text = (text3 or "BRAINROT 45M+") .. "  •  " .. str2
	topLbl.TextColor3 = v10
	topLbl.Font = Enum.Font.GothamBold
	topLbl.TextSize = 8
	topLbl.TextXAlignment = Enum.TextXAlignment.Left

	local nameLbl = Instance.new("TextLabel", frame)
	nameLbl.Size = UDim2.new(1, -14, 0, 18)
	nameLbl.Position = UDim2.new(0, 8, 0, 17)
	nameLbl.BackgroundTransparency = 1
	nameLbl.Text = tostring(text or "Unknown")
	nameLbl.TextColor3 = Color3.fromRGB(255, 245, 235)
	nameLbl.Font = Enum.Font.GothamBlack
	nameLbl.TextSize = 12
	nameLbl.TextXAlignment = Enum.TextXAlignment.Left
	nameLbl.TextTruncate = Enum.TextTruncate.AtEnd

	local subLbl = Instance.new("TextLabel", frame)
	subLbl.Size = UDim2.new(1, -14, 0, 14)
	subLbl.Position = UDim2.new(0, 8, 0, 37)
	subLbl.BackgroundTransparency = 1
	subLbl.Text = tostring(text2 or "$0/s") .. "  |  " .. tostring(arg2 or "Unknown")
	subLbl.TextColor3 = Color3.fromRGB(235, 175, 130)
	subLbl.Font = Enum.Font.GothamSemibold
	subLbl.TextSize = 9
	subLbl.TextXAlignment = Enum.TextXAlignment.Left

	TweenService:Create(frame, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Position = UDim2.new(0.5, 0, 0, 12),
	}):Play()

	task.delay(4.5, function()
		if frame and frame.Parent then
			local out = TweenService:Create(frame, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
				Position = UDim2.new(0.5, 0, 0, -80),
			})
			out:Play()
			out.Completed:Wait()
			if screenGui and screenGui.Parent then
				screenGui:Destroy()
			end
		end
	end)
end

-- Boucle principale de détection sonore & visuelle (plots + convoyeur)
task.spawn(function()
	local tbl9 = {}
	while true do
		if _G.BJK_HubGen ~= bjkHubGen then
			break
		end
		task.wait(0.4)

		pcall(function()
			local allAnimalsCache = SharedState and SharedState.AllAnimalsCache
			local flag4 = false
			local detectedPet = nil

			if allAnimalsCache then
				for _, v9 in ipairs(allAnimalsCache) do
					if matchesAlarmCriteria(v9.name, v9.rawName, v9.genValue) then
						local plot = v9.plot
						if plot then
							local plotsFolder = _G.PlotsFolder or Workspace:FindFirstChild("Plots")
							local v10 = plotsFolder and plotsFolder:FindFirstChild(plot)
							if v10 and getPlotOwner(v10) == localPlayer2 then
								continue
							end
						end
						local uid = v9.uid
						if uid and not tbl9[uid .. "|" .. (v9.name or "")] then
							tbl9[uid .. "|" .. (v9.name or "")] = true
							flag4 = true
							detectedPet = v9
						end
					end
				end
			end

			pcall(function()
				local renderedMovingAnimals = Workspace:FindFirstChild("RenderedMovingAnimals")
				if renderedMovingAnimals then
					local datas = ReplicatedStorage:FindFirstChild("Datas")
					local utils = ReplicatedStorage:FindFirstChild("Utils")
					local Animals = datas and require(datas:WaitForChild("Animals", 2))
					local NumberUtils = utils and require(utils:WaitForChild("NumberUtils", 2))

					for _, child in ipairs(renderedMovingAnimals:GetChildren()) do
						pcall(function()
							if not child:IsA("Model") then
								return
							end
							local v9 = Animals and Animals[child.Name]
							local displayName = (v9 and v9.DisplayName) or child.Name
							local mut = child:GetAttribute("Mutation") or "None"
							local genVal = _G._xenAnimShim.GetGeneration(_G._xenAnimShim, child.Name, mut, nil) or 0

							if matchesAlarmCriteria(displayName, child.Name, genVal) then
								local str = "conveyor_" .. child.Name .. "_" .. tostring(mut)
								if not tbl9[str] then
									tbl9[str] = true
									flag4 = true
									detectedPet = {
										name = displayName,
										genText = NumberUtils and ("$" .. NumberUtils:ToString(genVal) .. "/s") or ("$" .. tostring(genVal) .. "/s"),
										mutation = mut,
										owner = "Conveyor",
									}
								end
							end
						end)
					end
				end
			end)

			if flag4 then
				playPrioritySound(true)
				if detectedPet then
					ShowPriorityAlertImpl(detectedPet.name, detectedPet.genText, detectedPet.mutation, detectedPet.owner, "BRAINROT 45M+ DETECTED")
				end
			end
		end)
	end
end)

-- Scanner Synchronizer (détecte les brainrots déjà présents et ceux des joueurs qui rejoignent)
task.spawn(function()
	local datas = ReplicatedStorage:WaitForChild("Datas", 5)
	local utils = ReplicatedStorage:WaitForChild("Utils", 5)
	local Animals = datas and require(datas:WaitForChild("Animals", 5))
	local NumberUtils = utils and require(utils:WaitForChild("NumberUtils", 5))
	local allAnimalsCache = {}

	local function fn19(arg)
		pcall(function()
			local v9 = _G.XenSyncGet(arg.Name)
			for i = #allAnimalsCache, 1, -1 do
				if allAnimalsCache[i].plot == arg.Name then
					table.remove(allAnimalsCache, i)
				end
			end
			if v9 and type(v9.Get) == "function" then
				local animalList = v9:Get("AnimalList")
				if type(animalList) == "table" then
					local owner = getPlotOwner(arg)
					local ownerName = owner and (owner.DisplayName or owner.Name) or "Unknown"
					for slot, item in pairs(animalList) do
						if type(item) == "table" and item.Index and item.Index ~= "Empty" then
							local info = Animals and Animals[item.Index]
							local dName = (info and info.DisplayName) or tostring(item.Index)
							local mut = item.Mutation or "None"
							local genVal = _G._xenAnimShim.GetGeneration(_G._xenAnimShim, item.Index, mut ~= "None" and mut or nil, item.Traits) or 0
							local genText = NumberUtils and ("$" .. NumberUtils:ToString(genVal) .. "/s") or ("$" .. tostring(genVal) .. "/s")
							table.insert(allAnimalsCache, {
								uid = arg.Name .. "_" .. tostring(slot) .. "_" .. tostring(item.UUID or item.Index),
								name = dName,
								rawName = tostring(item.Index),
								plot = arg.Name,
								owner = ownerName,
								mutation = mut,
								genValue = genVal,
								genText = genText,
							})
						end
					end
				end
			end
			SharedState.AllAnimalsCache = allAnimalsCache
		end)
	end

	local function fn20(arg)
		task.spawn(function()
			while arg.Parent and _G.BJK_HubGen == bjkHubGen do
				fn19(arg)
				task.wait(0.85)
			end
		end)
	end

	local plots = Workspace:WaitForChild("Plots", 5)
	if plots then
		for _, child in ipairs(plots:GetChildren()) do
			fn20(child)
		end
		plots.ChildAdded:Connect(fn20)
		plots.ChildRemoved:Connect(function(child)
			for i = #allAnimalsCache, 1, -1 do
				if allAnimalsCache[i].plot == child.Name then
					table.remove(allAnimalsCache, i)
				end
			end
		end)
	end
end)

-- =========================================================================
-- INTERFACE UTILISATEUR ORANGE FONCÉ & NOIR (ULTRA-COMPACTE & AUTO-FERMÉE)
-- =========================================================================
local oldGui = _G.BJKBuscaGui("BJKHub_V3")
if oldGui then
	oldGui:Destroy()
end

local gui_sg = Instance.new("ScreenGui")
gui_sg.Name = "BJKHub_V3"
gui_sg.ResetOnSpawn = false
gui_sg.IgnoreGuiInset = true
gui_sg.DisplayOrder = 9999999
gui_sg.Parent = (gethui and gethui()) or CoreGui

-- Palette Orange Foncé & Noir
local Theme = {
	Bg = Color3.fromRGB(10, 8, 7),
	Header = Color3.fromRGB(18, 12, 8),
	Row = Color3.fromRGB(16, 12, 9),
	InputBg = Color3.fromRGB(7, 5, 4),
	Accent = Color3.fromRGB(215, 85, 12),
	Text = Color3.fromRGB(255, 245, 236),
	Dim = Color3.fromRGB(215, 145, 95),
	Stroke = Color3.fromRGB(185, 70, 10),
	SoftButton = Color3.fromRGB(28, 16, 9),
	SoftButtonHover = Color3.fromRGB(48, 25, 12),
	ToggleOff = Color3.fromRGB(12, 9, 7),
}

local function corner(parent, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r or 6)
	c.Parent = parent
	return c
end

local function stroke(parent, col, thick, trans)
	local s = Instance.new("UIStroke")
	s.Color = col or Theme.Stroke
	s.Thickness = thick or 1
	s.Transparency = trans or 0.25
	s.Parent = parent
	return s
end

local function tw(obj, props, dur)
	TweenService:Create(obj, TweenInfo.new(dur or 0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
end

-- Menu ultra-compact (235 x 202) et fermé automatiquement au lancement (Visible = false)
local main = Instance.new("Frame")
main.Name = "MainPanel"
main.Size = UDim2.new(0, 235, 0, 202)
main.Position = UDim2.new(0.5, -117, 0.5, -101)
main.BackgroundColor3 = Theme.Bg
main.BackgroundTransparency = 0.03
main.BorderSizePixel = 0
main.Visible = false -- Se ferme tout seul au lancement
main.Parent = gui_sg
corner(main, 8)
stroke(main, Theme.Stroke, 1.2, 0.2)

local header = Instance.new("Frame", main)
header.Size = UDim2.new(1, 0, 0, 24)
header.BackgroundColor3 = Theme.Header
header.BorderSizePixel = 0
corner(header, 8)

-- Déplacement du menu
do
	local dragging, dragStart, startPos = false, nil, nil
	header.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = main.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)
	UIS.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = input.Position - dragStart
			main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)
end

local titleLbl = Instance.new("TextLabel", header)
titleLbl.Size = UDim2.new(1, -32, 1, 0)
titleLbl.Position = UDim2.new(0, 8, 0, 0)
titleLbl.BackgroundTransparency = 1
titleLbl.Text = "BJK Alarm • 45M+ [PERSO]"
titleLbl.TextColor3 = Theme.Text
titleLbl.Font = Enum.Font.GothamBold
titleLbl.TextSize = 10
titleLbl.TextXAlignment = Enum.TextXAlignment.Left

local closeBtn = Instance.new("TextButton", header)
closeBtn.Size = UDim2.new(0, 16, 0, 16)
closeBtn.Position = UDim2.new(1, -20, 0.5, -8)
closeBtn.BackgroundColor3 = Theme.SoftButton
closeBtn.Text = "×"
closeBtn.TextColor3 = Theme.Text
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 12
corner(closeBtn, 4)
closeBtn.MouseButton1Click:Connect(function()
	main.Visible = false
end)

local body = Instance.new("Frame", main)
body.Size = UDim2.new(1, -12, 1, -30)
body.Position = UDim2.new(0, 6, 0, 27)
body.BackgroundTransparency = 1

local layout = Instance.new("UIListLayout", body)
layout.Padding = UDim.new(0, 4)
layout.SortOrder = Enum.SortOrder.LayoutOrder

local function makeToggle(text, defaultVal, callback)
	local row = Instance.new("Frame", body)
	row.Size = UDim2.new(1, 0, 0, 23)
	row.BackgroundColor3 = Theme.Row
	corner(row, 5)
	stroke(row, Theme.Stroke, 1, 0.5)

	local lbl = Instance.new("TextLabel", row)
	lbl.Size = UDim2.new(1, -44, 1, 0)
	lbl.Position = UDim2.new(0, 7, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = text
	lbl.TextColor3 = Theme.Text
	lbl.Font = Enum.Font.GothamSemibold
	lbl.TextSize = 9
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.TextTruncate = Enum.TextTruncate.AtEnd

	local state = defaultVal == true
	local pill = Instance.new("TextButton", row)
	pill.Size = UDim2.new(0, 28, 0, 14)
	pill.Position = UDim2.new(1, -34, 0.5, -7)
	pill.BackgroundColor3 = state and Theme.Accent or Theme.ToggleOff
	pill.Text = ""
	pill.AutoButtonColor = false
	corner(pill, 7)
	stroke(pill, Theme.Stroke, 1, 0.3)

	local knob = Instance.new("Frame", pill)
	knob.Size = UDim2.new(0, 10, 0, 10)
	knob.Position = state and UDim2.new(1, -12, 0.5, -5) or UDim2.new(0, 2, 0.5, -5)
	knob.BackgroundColor3 = Color3.fromRGB(255, 245, 236)
	corner(knob, 5)

	pill.MouseButton1Click:Connect(function()
		state = not state
		tw(pill, { BackgroundColor3 = state and Theme.Accent or Theme.ToggleOff }, 0.15)
		tw(knob, { Position = state and UDim2.new(1, -12, 0.5, -5) or UDim2.new(0, 2, 0.5, -5) }, 0.15)
		if callback then
			callback(state)
		end
	end)
end

-- Champ modifiable et sauvegardé automatiquement pour l'ID du son
local function makeEditableSoundIDBox(text, initialVal, onSave)
	local row = Instance.new("Frame", body)
	row.Size = UDim2.new(1, 0, 0, 24)
	row.BackgroundColor3 = Theme.Row
	corner(row, 5)
	stroke(row, Theme.Stroke, 1, 0.5)

	local lbl = Instance.new("TextLabel", row)
	lbl.Size = UDim2.new(0.42, 0, 1, 0)
	lbl.Position = UDim2.new(0, 7, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = text
	lbl.TextColor3 = Theme.Text
	lbl.Font = Enum.Font.GothamSemibold
	lbl.TextSize = 9
	lbl.TextXAlignment = Enum.TextXAlignment.Left

	local box = Instance.new("TextBox", row)
	box.Size = UDim2.new(0.54, -4, 0, 17)
	box.Position = UDim2.new(0.45, 0, 0.5, -8)
	box.BackgroundColor3 = Theme.InputBg
	box.Text = tostring(initialVal)
	box.PlaceholderText = "ID Roblox..."
	box.PlaceholderColor3 = Color3.fromRGB(130, 90, 65)
	box.TextColor3 = Theme.Text
	box.Font = Enum.Font.GothamBold
	box.TextSize = 9
	box.ClearTextOnFocus = false
	corner(box, 4)
	stroke(box, Theme.Stroke, 1, 0.35)

	box.FocusLost:Connect(function()
		local clean = box.Text:match("%d+")
		if clean and #clean > 0 then
			box.Text = clean
			if onSave then
				onSave(clean)
			end
		else
			box.Text = tostring(currentSoundID)
		end
	end)
end

-- Affichage verrouillé pour le Volume à 10 (non modifiable)
local function makeLockedVolumeSlider(text, minVal, maxVal, lockedVal)
	local row = Instance.new("Frame", body)
	row.Size = UDim2.new(1, 0, 0, 32)
	row.BackgroundColor3 = Theme.Row
	corner(row, 5)
	stroke(row, Theme.Stroke, 1, 0.5)

	local lbl = Instance.new("TextLabel", row)
	lbl.Size = UDim2.new(0.68, 0, 0, 14)
	lbl.Position = UDim2.new(0, 7, 0, 2)
	lbl.BackgroundTransparency = 1
	lbl.Text = text
	lbl.TextColor3 = Theme.Text
	lbl.Font = Enum.Font.GothamSemibold
	lbl.TextSize = 9
	lbl.TextXAlignment = Enum.TextXAlignment.Left

	local valBox = Instance.new("TextLabel", row)
	valBox.Size = UDim2.new(0, 32, 0, 14)
	valBox.Position = UDim2.new(1, -38, 0, 2)
	valBox.BackgroundColor3 = Theme.InputBg
	valBox.Text = tostring(lockedVal)
	valBox.TextColor3 = Theme.Dim
	valBox.Font = Enum.Font.GothamBold
	valBox.TextSize = 9
	corner(valBox, 4)
	stroke(valBox, Theme.Stroke, 1, 0.35)

	local track = Instance.new("Frame", row)
	track.Size = UDim2.new(1, -14, 0, 4)
	track.Position = UDim2.new(0, 7, 0, 22)
	track.BackgroundColor3 = Theme.InputBg
	corner(track, 2)

	local pct0 = math.clamp((lockedVal - minVal) / (maxVal - minVal), 0, 1)
	local fill = Instance.new("Frame", track)
	fill.Size = UDim2.new(pct0, 0, 1, 0)
	fill.BackgroundColor3 = Theme.Accent
	corner(fill, 2)
end

-- Contrôles de l'alarme
makeToggle("Notification Bannière", true, function(val)
	mainConfig.BrainrotAlert = val
end)

makeToggle("Alarme Sonore", true, function(val)
	mainConfig.PrioritySoundAlert = val
end)

makeEditableSoundIDBox("Sound ID (Sauvé)", currentSoundID, function(newId)
	local saved = saveSoundID(newId)
	if saved then
		currentSoundID = saved
	end
end)

makeLockedVolumeSlider("Volume Max (Fixé)", 0, 10, LOCKED_SOUND_VOLUME)

local testBtn = Instance.new("TextButton", body)
testBtn.Size = UDim2.new(1, 0, 0, 22)
testBtn.BackgroundColor3 = Theme.SoftButton
testBtn.Text = "TESTER LE SON"
testBtn.TextColor3 = Theme.Text
testBtn.Font = Enum.Font.GothamBold
testBtn.TextSize = 9
testBtn.AutoButtonColor = false
corner(testBtn, 5)
stroke(testBtn, Theme.Stroke, 1, 0.25)

testBtn.MouseEnter:Connect(function()
	tw(testBtn, { BackgroundColor3 = Theme.SoftButtonHover }, 0.12)
end)
testBtn.MouseLeave:Connect(function()
	tw(testBtn, { BackgroundColor3 = Theme.SoftButton }, 0.12)
end)
testBtn.MouseButton1Click:Connect(function()
	playPrioritySound(true)
end)

local infoLbl = Instance.new("TextLabel", body)
infoLbl.Size = UDim2.new(1, 0, 0, 13)
infoLbl.BackgroundTransparency = 1
infoLbl.Text = "[Ctrl Gauche] Ouvrir / Fermer"
infoLbl.TextColor3 = Theme.Dim
infoLbl.Font = Enum.Font.GothamMedium
infoLbl.TextSize = 8

-- Ouverture / Fermeture sur Contrôle (LeftControl)
UIS.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then
		return
	end
	if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == Enum.KeyCode.LeftControl then
		main.Visible = not main.Visible
	end
end)
-- Standalone client-side loader. Keeps an ENTIRE plot only when a brainrot
-- in that plot generates more than $20M/s; removes all other plot models.
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local SoundService = game:GetService("SoundService")
local CollectionService = game:GetService("CollectionService")
local THRESHOLD = 10_000_000
local SCAN_TIMEOUT = 90
if _G.Rose20MLoaderStop then _G.Rose20MLoaderStop() end

local running, connections = true, {}
local retained = {}
local floorNames = {
    Ground = true, Ground_Left = true, Ground_Right = true,
    Carpet = true, Floor = true, Baseplate = true,
}

-- grapple and clone flow even when their surrounding map is removed.
local gameplayRoots = {
    Interacts = true, ToolsAdds = true, __PROJECTILES = true,
    Events = true, Debris = true,
}

local protectedKeywords = {
    "turret", "tourelle", "sentry",
    "mine", "landmine",
}

local function matchesProtectedKeyword(name)
    if type(name) ~= "string" then return false end
    local lower = name:lower()
    for _, keyword in ipairs(protectedKeywords) do
        if lower:find(keyword, 1, true) then
            return true
        end
    end
    return false
end

local function isProtectedObject(object)
    if not object then return false end
    local current = object
    while current and current ~= Workspace do
        if matchesProtectedKeyword(current.Name) then
            return true
        end
        for _, tag in ipairs(CollectionService:GetTags(current)) do
            if matchesProtectedKeyword(tag) then
                return true
            end
        end
        current = current.Parent
    end
    return false
end

local function isBrainrotVisual(object)
    return CollectionService:HasTag(object, "ClientRenderBrainrot")
        or CollectionService:HasTag(object, "RenderedMovingAnimal")
        or CollectionService:HasTag(object, "Animal")
end

local function delete(object)
    if not (object and object.Parent) then return end
    if isBrainrotVisual(object) or isProtectedObject(object) then return end
    -- Sounds often live under map parts. Move them before removing the part
    -- so the optimizer cannot silence game audio along with the visuals.
    if object:IsA("Sound") then
        pcall(function() object.Parent = SoundService end)
        return
    end
    for _, descendant in ipairs(object:GetDescendants()) do
        if isBrainrotVisual(descendant) and not object:IsDescendantOf(Workspace:FindFirstChild("Plots") or object) then
            pcall(function() descendant.Parent = Workspace end)
        elseif isProtectedObject(descendant) then
            pcall(function() descendant.Parent = Workspace end)
        elseif descendant:IsA("Sound") then
            pcall(function() descendant.Parent = SoundService end)
        end
    end
    if isProtectedObject(object) then return end
    pcall(function() object:Destroy() end)
end

local function cleanMapChild(child)
    if floorNames[child.Name] or gameplayRoots[child.Name]
        or child.Name == "RenderedMovingAnimals"
        or child:IsA("Sound") or isBrainrotVisual(child) or isProtectedObject(child) then return end
    if child:IsA("Model") and
        (child.Name:match("_Clone$") or child:FindFirstChildOfClass("Humanoid")) then return end
    delete(child)
end

local function lightenVisualEffect(object)
    if isProtectedObject(object) then return end
    pcall(function()
        if object:IsA("ParticleEmitter") or object:IsA("Trail") or object:IsA("Beam")
            or object:IsA("Fire") or object:IsA("Smoke") or object:IsA("Sparkles") then
            object.Enabled = false
        elseif object:IsA("PointLight") or object:IsA("SpotLight") or object:IsA("SurfaceLight") then
            object.Enabled = false
        elseif object:IsA("BasePart") then
            object.CastShadow = false
            if object:IsA("MeshPart") then
                object.RenderFidelity = Enum.RenderFidelity.Performance
            end
        end
    end)
end

local function smoothVisiblePart(object)
    if not object:IsA("BasePart") or isProtectedObject(object) then return end
    pcall(function()
        object.TopSurface = Enum.SurfaceType.Smooth
        object.BottomSurface = Enum.SurfaceType.Smooth
        object.LeftSurface = Enum.SurfaceType.Smooth
        object.RightSurface = Enum.SurfaceType.Smooth
        object.FrontSurface = Enum.SurfaceType.Smooth
        object.BackSurface = Enum.SurfaceType.Smooth
        object.Material = Enum.Material.SmoothPlastic
        object.MaterialVariant = ""
        object.CastShadow = false
    end)
end

local function smoothFloorQuick(root)
    if isProtectedObject(root) then return end
    smoothVisiblePart(root)
    lightenVisualEffect(root)
    for _, object in ipairs(root:GetDescendants()) do
        if not isProtectedObject(object) then
            smoothVisiblePart(object)
            lightenVisualEffect(object)
        end
    end
end

local watchedMaps = setmetatable({}, {__mode = "k"})
local function watchMap(map)
    if watchedMaps[map] then return end
    watchedMaps[map] = true
    for _, child in ipairs(map:GetChildren()) do
        if floorNames[child.Name] then task.defer(smoothFloorQuick, child)
        else cleanMapChild(child) end
    end
    connections[#connections + 1] = map.ChildAdded:Connect(function(child)
        if running then
            if floorNames[child.Name] then task.defer(smoothFloorQuick, child)
            else cleanMapChild(child) end
        end
    end)
end

local function keepRoot(object)
    if object.Name == "Plots" or object.Name == "Map" or gameplayRoots[object.Name]
        or object:IsA("Camera")
        or object.Name == "RenderedMovingAnimals"
        or object:IsA("Terrain") or object:IsA("Sound")
        or isBrainrotVisual(object)
        or isProtectedObject(object)
        or floorNames[object.Name] then return true end
    for _, player in ipairs(Players:GetPlayers()) do
        if player.Character == object then return true end
    end
    -- Quantum Cloner creates e.g. Workspace["123456_Clone"]. Its model is
    -- separate from Player.Character and must survive the cleanup.
    if object:IsA("Model") and
        (object.Name:match("_Clone$") or object:FindFirstChildOfClass("Humanoid")) then
        return true
    end
    return false
end

-- Immediate cleanup; the scanner runs afterward without blocking this pass.
for _, object in ipairs(Workspace:GetChildren()) do
    if object.Name == "Map" then watchMap(object)
    elseif floorNames[object.Name] then task.defer(smoothFloorQuick, object)
    elseif not keepRoot(object) then delete(object) end
end
connections[#connections + 1] = Workspace.ChildAdded:Connect(function(object)
    if not running then return end
    task.defer(function()
        if not running or not object.Parent then return end
        if object.Name == "Map" then watchMap(object)
        elseif floorNames[object.Name] then task.defer(smoothFloorQuick, object)
        elseif not keepRoot(object) then delete(object) end
    end)
end)

local plots = Workspace:WaitForChild("Plots", 90)
if not plots then warn("[20M Loader] No aparecieron Plots."); return end
task.defer(function()
    for _, plot in ipairs(plots:GetChildren()) do
        local podiums = plot:FindFirstChild("AnimalPodiums")
        for i, part in ipairs(plot:GetDescendants()) do
            if not isProtectedObject(part) then
                if not (podiums and part:IsDescendantOf(podiums)) then
                    smoothVisiblePart(part)
                end
                lightenVisualEffect(part)
            end
            if i % 300 == 0 then task.wait() end
        end
    end
end)

local datas = ReplicatedStorage:WaitForChild("Datas", 90)
assert(datas, "[20M Loader] No se encontraron los datos de brainrots.")
local okAnimals, animalsData = pcall(require, datas:WaitForChild("Animals", 90))
local okMutations, mutations = pcall(require, datas:WaitForChild("Mutations", 90))
local okTraits, traitsData = pcall(require, datas:WaitForChild("Traits", 90))
local okGame, gameData = pcall(require, datas:WaitForChild("Game", 90))
assert(okAnimals and type(animalsData) == "table" and okMutations and okTraits and okGame,
    "[20M Loader] No se pudieron cargar los datos de generación.")

local function generation(index, mutation, traits)
    local animal = animalsData[index]
    if not animal then return nil end
    local base = animal.Generation
    if not base then
        local modifier = gameData.Game and gameData.Game.AnimalGanerationModifier
        if type(modifier) ~= "number" then return nil end
        base = (animal.Price or 0) * modifier
    end
    local mult = 1
    local mutationData = mutation and mutations[mutation]
    if mutationData then mult = mult + (mutationData.Modifier or 0) end
    local sleepy = false
    for _, trait in pairs(traits or {}) do
        if trait == "Sleepy" then sleepy = true
        else
            local traitData = traitsData[trait]
            if traitData then mult = mult + (traitData.MultiplierModifier or 0) end
        end
    end
    local result = base * mult
    if sleepy then result = result * 0.5 end
    return math.round(result)
end

local packages = ReplicatedStorage:WaitForChild("Packages", 90)
local syncFolder = packages and packages:WaitForChild("Synchronizer", 90)
local requestData = syncFolder and syncFolder:WaitForChild("RequestData", 90)
assert(requestData and requestData:IsA("RemoteFunction"),
    "[20M Loader] No se encontró RequestData del synchronizer.")

-- Same PlotSign check Rose uses for Line To Base, plus its YourBase marker.
-- This only identifies the plot; this loader never creates a Beam or a line.
local function findMyPlot()
    for _, plot in ipairs(plots:GetChildren()) do
        local sign = plot:FindFirstChild("PlotSign")
        if sign then
            local marker = sign:FindFirstChild("YourBase")
            if marker and marker:IsA("BillboardGui") and marker.Enabled then
                return plot
            end
            local surfaceGui = sign:FindFirstChildWhichIsA("SurfaceGui", true)
            local label = surfaceGui and surfaceGui:FindFirstChildWhichIsA("TextLabel", true)
            if label then
                local text = label.Text:lower()
                if text:find(LocalPlayer.Name:lower(), 1, true)
                    or text:find(LocalPlayer.DisplayName:lower(), 1, true) then
                    return plot
                end
            end
        end
    end
end

_G.Rose20MLoaderStop = function()
    running = false
    for _, connection in ipairs(connections) do connection:Disconnect() end
end

local function readPlot(plot)
    local instanceCache
    if type(_G.JAF_InstanceChans) == "function" then
        local ok, channels = pcall(_G.JAF_InstanceChans)
        local channel = ok and type(channels) == "table" and channels[plot.Name]
        if channel then instanceCache = rawget(channel, "CacheTable") end
    end
    local ok, result = pcall(function() return requestData:InvokeServer(plot.Name) end)
    local cache = ok and type(result) == "table" and result or instanceCache
    if type(cache) ~= "table" then return nil end
    local animals = cache.AnimalList or cache.Animals
    if type(animals) ~= "table" then
        -- Unowned plots have no AnimalList. An owned plot without a readable
        -- list is unresolved, so it must never be deleted.
        if cache.Owner == nil and next(cache) ~= nil then animals = {} else return nil end
    end
    local keepSlots = {}
    local function checkAnimals(list)
        if type(list) ~= "table" then return true end
        for slot, animal in pairs(list) do
            if type(animal) == "table" and animal.Index then
                local amount = generation(animal.Index, animal.Mutation, animal.Traits)
                if type(amount) ~= "number" then return false end
                if amount > THRESHOLD then keepSlots[tostring(slot)] = true end
            end
        end
        return true
    end
    -- Merge live client channels with the server response. If either sees a
    -- valuable slot, its entire plot survives a stale/empty scan result.
    if not checkAnimals(animals) or not checkAnimals(type(instanceCache) == "table"
        and (instanceCache.AnimalList or instanceCache.Animals)) then return nil end
    return keepSlots, cache.Owner or (instanceCache and instanceCache.Owner)
end

-- Do not delete anything until every plot has a valid synchronizer result.
local deadline = os.clock() + SCAN_TIMEOUT
local snapshot, previousSignature, myPlotName = nil, nil, nil
repeat
    local current, complete = {}, true
    myPlotName = (findMyPlot() or {}).Name
    local list = plots:GetChildren()
    if #list == 0 then complete = false end
    local remaining = #list
    for _, plot in ipairs(list) do
        task.spawn(function()
            local slots, owner = readPlot(plot)
            if not slots then
                complete = false
            else
                current[plot.Name] = slots
                if not myPlotName and owner ~= nil then
                    if owner == LocalPlayer or owner == LocalPlayer.Name
                        or owner == LocalPlayer.UserId
                        or type(owner) == "table" and
                            (owner.UserId == LocalPlayer.UserId or owner.Name == LocalPlayer.Name) then
                        myPlotName = plot.Name
                    end
                end
            end
            remaining -= 1
        end)
    end
    while remaining > 0 and running and os.clock() < deadline do task.wait(0.03) end
    if remaining > 0 then complete = false end
    if complete and myPlotName then
        local signatureParts = {}
        for plotName, slots in pairs(current) do
            local names = {}
            for slot in pairs(slots) do names[#names + 1] = slot end
            table.sort(names)
            signatureParts[#signatureParts + 1] = plotName .. ":" .. table.concat(names, ",")
        end
        table.sort(signatureParts)
        local signature = table.concat(signatureParts, "|")
        if signature == previousSignature then
            snapshot = current; break
        end
        previousSignature = signature
    else
        previousSignature = nil
    end
    if previousSignature then task.wait(0.06) else task.wait(0.2) end
until not running or os.clock() > deadline
if not snapshot or not running then
    warn("[20M Loader] Scan o detección de tu base incompletos: no se borró nada.")
    return
end
retained = snapshot
print("[20M Loader] Scanner completo; comenzando limpieza de plots.")

local keptCount, removedCount = 0, 0
for _, plot in ipairs(plots:GetChildren()) do
    if not running then return end
    if plot.Name == myPlotName or next(retained[plot.Name] or {}) then
        keptCount += 1 -- preserve the base AND every podium/brainrot in it
    else
        delete(plot)
        removedCount += 1
    end
end

-- Studs/inlets on the floor and bases are BasePart surfaces, not textures.
-- Smooth them and remove decals/mesh textures without touching brainrots.
local function smooth(object)
    if isProtectedObject(object) then return end
    lightenVisualEffect(object)
    if object:IsA("BasePart") then
        smoothVisiblePart(object)
        pcall(function()
            if object:IsA("MeshPart") then object.TextureID = "" end
        end)
    elseif object:IsA("Decal") or object:IsA("Texture") or object:IsA("SurfaceAppearance") then
        delete(object)
    elseif object:IsA("SpecialMesh") then
        pcall(function() object.TextureId = "" end)
    end
end

local function smoothTree(root, plot)
    if not root or isProtectedObject(root) then return end
    local podiums = plot and plot:FindFirstChild("AnimalPodiums")
    smooth(root)
    for i, object in ipairs(root:GetDescendants()) do
        if not isProtectedObject(object) then
            local visual = object
            local protectedVisual = false
            while visual and visual ~= plot and visual ~= root do
                if isBrainrotVisual(visual) then protectedVisual = true; break end
                visual = visual.Parent
            end
            if not protectedVisual and not (podiums and object:IsDescendantOf(podiums)) then
                smooth(object)
            else
                lightenVisualEffect(object)
            end
        end
        if i % 250 == 0 then RunService.Heartbeat:Wait() end
    end
end

local map = Workspace:FindFirstChild("Map")
if map then
    for _, child in ipairs(map:GetChildren()) do
        if floorNames[child.Name] then smoothTree(child) end
    end
end
for _, child in ipairs(Workspace:GetChildren()) do
    if floorNames[child.Name] then smoothTree(child) end
end
for _, plot in ipairs(plots:GetChildren()) do smoothTree(plot, plot) end
connections[#connections + 1] = Workspace.DescendantAdded:Connect(function(object)
    if not running or isProtectedObject(object) then return end
    local plotAncestor = object
    while plotAncestor and plotAncestor.Parent ~= plots do
        plotAncestor = plotAncestor.Parent
    end
    local isPlotBase = plotAncestor and plotAncestor.Parent == plots
        and not object:FindFirstAncestor("AnimalPodiums")
    local insideFloor = false
    local ancestor = object
    while ancestor and ancestor ~= Workspace do
        if floorNames[ancestor.Name] then insideFloor = true; break end
        ancestor = ancestor.Parent
    end
    if isPlotBase or insideFloor then
        smooth(object)
    else
        lightenVisualEffect(object)
    end
end)

-- Remove heavy lighting effects after keeping the walkable floor and chosen plots.
for _, effect in ipairs(Lighting:GetChildren()) do
    if effect:IsA("PostEffect") or effect:IsA("Atmosphere") or effect:IsA("Sky")
        or effect:IsA("Clouds") then delete(effect) end
end
pcall(function()
    Lighting.GlobalShadows = false
    Lighting.FogEnd = 1e9
    Lighting.EnvironmentDiffuseScale = 0
    Lighting.EnvironmentSpecularScale = 0
    settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
end)
print("[10M Loader] Mapa limpiado con piso conservado. Plots conservados:", keptCount,
    "| Plots borrados:", removedCount)
local CoreGui = game:GetService("CoreGui")
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local OPT_ON = true
local HARSH_ON = true
local TARGET_FPS = 2000

local function findGlobalFunction(name)
    local fn
    pcall(function() fn = getgenv and getgenv()[name] end)
    if type(fn) == "function" then return fn end
    pcall(function() fn = _G[name] end)
    if type(fn) == "function" then return fn end
    pcall(function() fn = getfenv(0)[name] end)
    if type(fn) == "function" then return fn end
    pcall(function() fn = rawget(getfenv(2), name) end)
    if type(fn) == "function" then return fn end
    return nil
end

local FFlags = {
    ["FFlagTaskSchedulerLimitTargetFpsToDevice"] = "False",
    ["FFlagTaskSchedulerLimitTargetFpsTo2402"] = "False",
    ["FFlagGameBasicSettingsFramerateCap5"] = "False",
    ["DFIntTaskSchedulerTargetFps"] = tostring(TARGET_FPS),
    ["FFlagHandleAltEnterFullscreenManually"] = "False",
    ["FFlagEnableTextureStreaming"] = "True",
    ["FFlagPreloadAllFonts"] = "True",
    ["DFFlagEnableSoundPreloading"] = "True",
    ["DFFlagEnableMeshPreloading"] = "True",
    ["DFFlagEnableMeshPreloading2"] = "True",
    ["DFFlagEnableTexturePreloading"] = "True",
    ["FFlagAssetPreloadingIXP"] = "True",
    ["DFFlagEnablePreloadAvatarAssets"] = "True",
    ["DFFlagTeleportClientAssetPreloadingEnabledIXP"] = "True",
    ["DFFlagTeleportClientAssetPreloadingEnabledIXP2"] = "True",
    ["DFFlagTeleportClientAssetPreloadingEnabled9"] = "True",
    ["DFFlagTeleportClientAssetPreloadingDoingExperiment"] = "True",
    ["DFFlagTeleportClientAssetPreloadingDoingExperiment2"] = "True",
    ["DFFlagTeleportPreloadingMetrics5"] = "True",
    ["DFFlagPreloadAsyncSupportTexturePack"] = "True",
    ["FFlagPreloadTextureItemsOption4"] = "True",
    ["FFlagUseNewLuaPreloadAssets"] = "True",
    ["DFFlagEnableScriptPreloadOnJoin"] = "True",
    ["FFlagLuaAppsScriptPreload"] = "True",
    ["DFFlagRemoveUnusedKtxMetadata"] = "True",
    ["DFIntContentProviderMaximumRequestsPerStep"] = "10000",
    ["DFIntContentProviderMaximumRequestsPerSecond"] = "10000",
    ["DFIntSolidModelStreamDebounceSecs"] = "0",
    ["FIntRenderGrassDetailStrands"] = "0",
    ["FIntRenderGrassHeightScaler"] = "0",
    ["FIntTerrainOctreeMaxCells"] = "0",
    ["FIntDebugForceMSAASamples"] = "0",
    ["FIntRenderShadowIntensity"] = "0",
    ["DFIntSignalRCoreTimerMs"] = "50",
    ["FIntActivatedCountTimerMSMouse"] = "0",
    ["FIntActivatedCountTimerMSKeyboard"] = "0",
}

pcall(function()
    local setFF = findGlobalFunction("setfflag")
    if not setFF then return end
    for flag, value in pairs(FFlags) do pcall(setFF, flag, value) end
end)

pcall(function()
    local setCap = findGlobalFunction("setfpscap")
    if setCap then setCap(2000) end
end)

-- Loading screen: left intact (not removed)

local restoreList = {}
local remembered = setmetatable({}, { __mode = "k" })
local RESTORE_CAP = 25000

local function remember(inst, property, value)
    if not inst or #restoreList >= RESTORE_CAP then return end
    local props = remembered[inst]
    if not props then props = {}; remembered[inst] = props end
    if props[property] then return end
    props[property] = true
    restoreList[#restoreList+1] = {Instance=inst, Property=property, Value=value}
end

local function restoreAll()
    if #restoreList == 0 then return end
    task.spawn(function()
        local idx = 1
        local count = #restoreList
        while idx <= count do
            local fs = os.clock()
            while idx <= count and os.clock()-fs < 0.0015 do
                local e = restoreList[idx]
                pcall(function() if e.Instance and e.Instance.Parent then e.Instance[e.Property] = e.Value end end)
                idx += 1
            end
            RunService.Heartbeat:Wait()
        end
        table.clear(restoreList); table.clear(remembered)
    end)
end

local function budgetedSweep(roots, callback)
    task.spawn(function()
        for _, root in ipairs(roots) do
            local ok, desc = pcall(function() return root:GetDescendants() end)
            if ok then
                local idx, count = 1, #desc
                while idx <= count do
                    local fs = os.clock()
                    while idx <= count and os.clock()-fs < 0.0015 do
                        pcall(callback, desc[idx]); idx += 1
                    end
                    RunService.Heartbeat:Wait()
                end
            end
        end
    end)
end

local function permanentStrip(inst)
    if inst:IsA("ParticleEmitter") or inst:IsA("Trail") or inst:IsA("Smoke")
        or inst:IsA("Fire") or inst:IsA("Sparkles") or inst:IsA("Beam") then
        inst.Enabled = false
    elseif inst:IsA("PostEffect") then inst.Enabled = false
    elseif inst:IsA("Explosion") then inst.Visible = false
    elseif inst:IsA("MeshPart") then
        pcall(function() inst.RenderFidelity = Enum.RenderFidelity.Performance; inst.CastShadow = false; inst.Reflectance = 0 end)
    elseif inst:IsA("BasePart") then
        pcall(function() inst.CastShadow = false; inst.Reflectance = 0 end)
    end
end

local loadPhase = true

local function isUnderPlots(inst)
    -- Check if inst lives anywhere inside workspace.Plots
    -- Brainrots always live under Plots - skip harshStrip entirely for anything here
    -- because restoreAll only fires once and late-streaming brainrots never get restored
    local x = inst.Parent
    for _ = 1, 20 do
        if not x then break end
        if x.Name == "Plots" and x.Parent == workspace then return true end
        if x == workspace then break end
        x = x.Parent
    end
    return false
end

local function harshStrip(inst)
    if not loadPhase then return end
    if inst:IsA("Decal") or inst:IsA("Texture") then
        -- Never touch Decal/Texture under Plots - brainrot mesh skin lives here
        if isUnderPlots(inst) then return end
        if inst.Transparency ~= 1 then remember(inst,"Transparency",inst.Transparency); inst.Transparency = 1 end
    elseif inst:IsA("BillboardGui") or inst:IsA("SurfaceGui") then
        -- Never touch GUIs under Plots - brainrot name labels live here
        if isUnderPlots(inst) then return end
        if inst.Enabled then remember(inst,"Enabled",inst.Enabled); inst.Enabled = false end
    elseif inst:IsA("Sound") then
        if inst.Volume ~= 0 then remember(inst,"Volume",inst.Volume); inst.Volume = 0 end
    end
end

local animationConnections = {}
local function stopAnimator(animator)
    if not animator or not animator:IsA("Animator") then return end
    pcall(function() for _, t in ipairs(animator:GetPlayingAnimationTracks()) do t:Stop(0); pcall(function() t:Destroy() end) end end)
    animationConnections[#animationConnections+1] = animator.AnimationPlayed:Connect(function(t)
        task.defer(function() pcall(function() t:Stop(0); t:Destroy() end) end)
    end)
end

local function disableAnimations(inst)
    if inst:IsA("Animator") then stopAnimator(inst)
    elseif inst:IsA("AnimationController") then pcall(function() local a=inst:FindFirstChildOfClass("Animator"); if a then stopAnimator(a) end end)
    elseif inst:IsA("Animation") then pcall(function() inst.AnimationId = "" end)
    elseif (inst:IsA("LocalScript") or inst:IsA("Script")) and string.lower(inst.Name) == "animate" then pcall(function() inst.Disabled = true end)
    end
end

budgetedSweep({Workspace, Players}, disableAnimations)
animationConnections[#animationConnections+1] = Workspace.DescendantAdded:Connect(function(i) pcall(disableAnimations,i) end)
animationConnections[#animationConnections+1] = Players.DescendantAdded:Connect(function(i) pcall(disableAnimations,i) end)

pcall(function()
    Lighting.GlobalShadows = false
    Lighting.EnvironmentDiffuseScale = 0
    Lighting.EnvironmentSpecularScale = 0
    Lighting.ShadowSoftness = 0
end)

pcall(function()
    local terrain = Workspace:FindFirstChildOfClass("Terrain")
    if terrain then
        terrain.Decoration = false
        terrain.WaterWaveSize = 0; terrain.WaterWaveSpeed = 0
        terrain.WaterReflectance = 0; terrain.WaterTransparency = 1
        local clouds = terrain:FindFirstChildOfClass("Clouds")
        if clouds then clouds.Enabled = false end
    end
end)

pcall(function()
    local gs = UserSettings():GetService("UserGameSettings")
    remember(gs, "MasterVolume", gs.MasterVolume)
    gs.MasterVolume = 0
end)

budgetedSweep({Workspace, Lighting}, function(inst)
    permanentStrip(inst)
    if loadPhase then harshStrip(inst) end
end)

local permanentConnections = {}
permanentConnections[#permanentConnections+1] = Workspace.DescendantAdded:Connect(function(inst)
    pcall(permanentStrip, inst)
    if loadPhase then pcall(harshStrip, inst) end
end)
permanentConnections[#permanentConnections+1] = Lighting.DescendantAdded:Connect(function(inst) pcall(permanentStrip, inst) end)

local finished = false
local function finishLoadPhase()
    if finished then return end
    finished = true; loadPhase = false
    restoreAll()
end

local function waitForPlayableCharacter()
    local lp = Players.LocalPlayer
    if not lp then Players:GetPropertyChangedSignal("LocalPlayer"):Wait(); lp = Players.LocalPlayer end
    local char = lp.Character or lp.CharacterAdded:Wait()
    char:WaitForChild("Humanoid", 15)
    char:WaitForChild("HumanoidRootPart", 15)
    RunService.RenderStepped:Wait()
    finishLoadPhase()
end

        do
            local RS = game:GetService("ReplicatedStorage")
            local KEEP = {
                CustomProximityPromptController = true,
                InteractController = true,
                PlotController = true,
                AnimalController = true,
                PetController = true,
                WorldBrainrotController = true,
                EquipBrainrotsController = true,
                EquipBrainrotsRenderController = true,
                SelectBrainrotsController = true,
                BrainrotPreloadingController = true,
                AssetStreamController = true,
                AdminPanelController = true,
                NotificationController = true,
            }
            local function wrap(fn)
                if newcclosure then
                    return newcclosure(fn)
                end
                return fn
            end
            local function isCtrlFolder(x)
                return typeof(x) == "Instance" and x.Name == "Controllers" and x.Parent == RS
            end
            local function callerName()
                if not getcallingscript then
                    return "?"
                end
                local ok, s = pcall(getcallingscript)
                if not ok or s == nil then
                    return "nil"
                end
                return tostring(s.Name)
            end
            local function fromLoader()
                return callerName() == "ClientLoader"
            end
            local function filt(kids)
                if type(kids) ~= "table" then
                    return kids
                end
                local out = {}
                for i = 1, #kids do
                    local k = kids[i]
                    if k and KEEP[k.Name] then
                        out[#out + 1] = k
                    end
                end
                return out
            end
            local oldNc
            local undone = false
            local function unhook()
                if undone then return end
                undone = true
                pcall(function()
                    if oldNc then
                        hookmetamethod(game, "__namecall", oldNc)
                    end
                end)
            end
            pcall(function()
                oldNc = hookmetamethod(game, "__namecall", wrap(function(self, ...)
                    local method = getnamecallmethod()
                    if type(method) ~= "string" then
                        return oldNc(self, ...)
                    end
                    local ml = string.lower(method)
                    if ml ~= "getchildren" then
                        return oldNc(self, ...)
                    end
                    if not isCtrlFolder(self) then
                        return oldNc(self, ...)
                    end
                    if not fromLoader() then
                        return oldNc(self, ...)
                    end
                    return filt(oldNc(self, ...))
                end))
            end)
            task.delay(6, unhook)
        end
        task.spawn(function()
            local RS = game:GetService("ReplicatedStorage")
            local KILL = {
                RNGMachineVFX = true,
                LuckIcons = true,
                GlossaryBackground = true,
                AnimationGraphEditor = true,
                ML = true,
                PlayWaveEvents = true,
            }
            local function yeet(ch)
                if not ch then return end
                pcall(function()
                    ch:Destroy()
                end)
            end
            local function dropKill(ch)
                if ch and KILL[ch.Name] then yeet(ch) end
            end
            local kids = RS:GetChildren()
            for i = 1, #kids do dropKill(kids[i]) end
            RS.ChildAdded:Connect(dropKill)
        end)
        task.wait()
        local function _sxeBusy()
            return _G.__SXE_VelFlying == true
        end
        function _G.SXE_Kill(inst)
            if not inst then return end
            if _sxeBusy() then
                local q = _G.__SXE_KillQ
                q[#q + 1] = inst
                return
            end
            pcall(function() inst:Destroy() end)
        end
        function _G.SXE_FlushKills()
            local q = _G.__SXE_KillQ
            _G.__SXE_KillQ = {}
            for i = 1, #q do
                local x = q[i]
                if x and x.Parent then pcall(function() x:Destroy() end) end
            end
        end
        local function __sxeStrip()
            local Players = game:GetService("Players")
            local Lighting = game:GetService("Lighting")
            local LP = Players.LocalPlayer
            local function kill(inst)
                _G.SXE_Kill(inst)
            end
            pcall(function() workspace.Terrain.Decoration = false end)

            local WS_KILL = {
                FriendPanel = true, Cash = true, Unlock = true, Purchases = true,
                PlotSign = true, CashPad = true, InvisibleWalls = true, Multiplier = true,
                Slope = true, IncubatorMachine = true, FuseMachine = true, RobuxShop = true,
                AdminBoard = true, SoccerScoreBoard = true, CrystalSpinWheel = true,
                Beehive = true, CraftingMachine = true, Shop = true, Road = true,
                EventBoard = true, TradePlazaPortal = true, LosTraders = true,
                RNGMachine = true, Present = true, StPatricksPot = true,
                ShopNPCRobuxIdle = true, RoadPanel = true, Honey = true,
                Trap = true, Events = true, Sounds = true, rods = true,
                Dev = true, ToolsAdds = true, __PROJECTILES = true, CrystalMap = true,
                SpawnLocation = true, UFO = true, Interacts = true,
            }
            local PLOT_KEEP = {
                Skin = true, Laser = true, AnimalPodiums = true,
                DeliveryHitbox = true, StealHitbox = true, AnimalTarget = true,
                MainRoot = true, Floor = true, Spawn = true, Door = true, Hitbox = true,
                Base = true, Wall = true, Roof = true, SecondFloor = true, ThirdFloor = true,
                ["structure base home"] = true, Unlock = true,
            }
            local PLOT_NUKE = {
                FriendPanel = true, Cash = true, Purchases = true,
                PlotSign = true, CashPad = true, InvisibleWalls = true, Multiplier = true,
                Events = true, Sounds = true,
                Slope = true,
            }
            local BODY_PART = {
                HumanoidRootPart = true, Head = true, Torso = true,
                UpperTorso = true, LowerTorso = true,
                LeftUpperArm = true, LeftLowerArm = true, LeftHand = true,
                RightUpperArm = true, RightLowerArm = true, RightHand = true,
                LeftUpperLeg = true, LeftLowerLeg = true, LeftFoot = true,
                RightUpperLeg = true, RightLowerLeg = true, RightFoot = true,
                ["Left Arm"] = true, ["Right Arm"] = true,
                ["Left Leg"] = true, ["Right Leg"] = true,
            }
            local CHAR_KEEP_CLASS = {
                Humanoid = true, Animator = true, Attachment = true,
                Motor6D = true, AnimationConstraint = true,
                BallSocketConstraint = true, Weld = true, WeldConstraint = true,
            }
            local MAP_KEEP = { Ground = true, Ground_Left = true, Ground_Right = true }
            local PART_CLASS = {
                Part = true, MeshPart = true, UnionOperation = true,
                WedgePart = true, CornerWedgePart = true, TrussPart = true,
                SpawnLocation = true, Seat = true, VehicleSeat = true,
            }

            local function underUnlock(d)
                local x = d
                for _ = 1, 12 do
                    if not x then return false end
                    if x.Name == "Unlock" then return true end
                    if x == workspace then return false end
                    x = x.Parent
                end
                return false
            end
            local function isMine(inst)
                if not (LP and inst) then return false end
                if inst == LP.Character or inst.Name == LP.Name then return true end
                return false
            end
            local function isVisualJunk(d)
                local cn = d.ClassName
                return cn == "Beam" or cn == "Trail" or cn == "ParticleEmitter"
                    or cn == "PointLight" or cn == "SpotLight" or cn == "SurfaceLight"
                    or cn == "Fire" or cn == "Smoke" or cn == "Sparkles"
                    or cn == "BillboardGui" or cn == "SurfaceGui" or cn == "Highlight"
                    or cn == "Decal" or cn == "Texture"
            end
            local function isSkinJunk(d)
                if not d then return false end
                if isVisualJunk(d) then return true end
                return PART_CLASS[d.ClassName] == true and not d.CanCollide
            end
            local function isPet(inst)
                if not inst or inst.ClassName ~= "Model" then return false end
                return inst:FindFirstChild("FakeRootPart") ~= nil
                    or inst:FindFirstChild("RootPart") ~= nil
            end
            local function stripSkin(skin)
                if not (skin and skin.Parent) then return end
                local dd = skin:GetDescendants()
                local dump = {}
                for i = 1, #dd do
                    if isSkinJunk(dd[i]) then dump[#dump + 1] = dd[i] end
                end
                for i = 1, #dump do kill(dump[i]) end
            end
            local function skipLaserStrip(plot)
                local keep = _G.__SXE_KeepPlot
                if not keep then
                    return true
                end
                return plot and tostring(plot.Name) == tostring(keep)
            end
            local function skipTimerStrip(plot)
                return skipLaserStrip(plot)
            end
            local function plotOf(d)
                local x = d
                for _ = 1, 16 do
                    if not x then return nil end
                    local p = x.Parent
                    if p and p.Name == "Plots" then return x end
                    x = p
                end
                return nil
            end
            local function isRemainingTimeGui(d)
                if not d then return false end
                local x = d
                for _ = 1, 16 do
                    if not x then break end
                    if x.Name == "RemainingTime" then return true end
                    x = x.Parent
                end
                local cn = d.ClassName
                if cn == "BillboardGui" or cn == "SurfaceGui" then
                    local hit
                    pcall(function()
                        hit = d:FindFirstChild("RemainingTime", true)
                    end)
                    if hit then return true end
                end
                return false
            end
            local function stripPurchasesKeepTimer(purch)
                if not (purch and purch.Parent) then return end
                local kids = purch:GetChildren()
                for i = 1, #kids do
                    local ch = kids[i]
                    if ch.Name ~= "PlotBlock" then
                        kill(ch)
                    else
                        local dd = ch:GetDescendants()
                        for j = 1, #dd do
                            local d = dd[j]
                            local cn = d.ClassName
                            if (cn == "BillboardGui" or cn == "SurfaceGui") and not isRemainingTimeGui(d) then
                                kill(d)
                            end
                        end
                    end
                end
            end
            local laserPend = {}
            local function stripLaser(laser)
                -- DISABLED: never touch lasers (no kill bars, no CanCollide off)
                return
            end
            local function queueStripLaser(laser)
                -- DISABLED: never queue laser strip
                return
            end
            local function stripPetVfx(pet)
                if not pet then return end
                local dd = pet:GetDescendants()
                local dump = {}
                for i = 1, #dd do
                    local d = dd[i]
                    local n = d.Name
                    local cn = d.ClassName
                    -- Only strip actual VFX effects - NOT Animator/Bone/AnimationController.
                    -- Brainrot models are mesh-rigged: killing Bone collapses the mesh invisible,
                    -- and killing Animator stops the idle pose so they T-pose or disappear.
                    -- BillboardGui/SurfaceGui are kept so brainrot name labels and visuals remain visible.
                    if n == "VfxInstance" or n == "_VfxInstance"
                        or cn == "ParticleEmitter" or cn == "Beam" or cn == "Trail"
                        or cn == "Fire" or cn == "Smoke" or cn == "Sparkles" then
                        dump[#dump + 1] = d
                    end
                end
                for i = 1, #dump do kill(dump[i]) end
            end
            _G.SXE_StripPetVfx = stripPetVfx

            local function isCharJunk(d)
                if not d then return false end
                local cn = d.ClassName
                if cn == "PathfindingModifier" then return false end
                if cn == "WrapTarget" or cn == "WrapLayer" then return true end
                if cn == "Shirt" or cn == "ShirtGraphic" then return true end
                if cn == "NoCollisionConstraint" then return true end
                local nm = d.Name
                if nm == "__HITBOX" or nm == "OriginalPosition" or nm == "OriginalSize" then return true end
                if CHAR_KEEP_CLASS[cn] then return false end
                if BODY_PART[nm] then return false end
                -- Keep Accessory and its children so brainrot visuals on other players remain visible
                if cn == "Accessory" or cn == "Hat" then return false end
                local p = d.Parent
                if p and (p.ClassName == "Accessory" or p.ClassName == "Hat") then return false end
                return true
            end
            local function isUuidName(n)
                return type(n) == "string" and #n == 36
                    and string.match(n, "^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$") ~= nil
            end
            local function isOtherAvatar(char)
                if not (char and char.ClassName == "Model") then return false end
                if isMine(char) then return false end
                if isPet(char) then return false end
                local n = char.Name
                if type(n) == "string" and string.sub(n, -6) == "_Clone" then return false end
                if Players:GetPlayerFromCharacter(char) then return true end
                if Players:FindFirstChild(n) then return true end
                return char:FindFirstChildOfClass("Humanoid") ~= nil
            end
            local hookedChars = {}
            local function stripOtherChar(char)
                if _G.__SXE_VelFlying then return end
                if not (char and char.Parent) or isMine(char) or not isOtherAvatar(char) then return end
                local function sweep()
                    local dd = char:GetDescendants()
                    local dump = {}
                    for i = 1, #dd do
                        if isCharJunk(dd[i]) then dump[#dump + 1] = dd[i] end
                    end
                    for i = 1, #dump do kill(dump[i]) end
                end
                sweep()
                if hookedChars[char] then return end
                hookedChars[char] = true
                char.DescendantAdded:Connect(function(d)
                    if _G.__SXE_VelFlying then return end
                    if d and d.Parent and not isMine(char) and isCharJunk(d) then kill(d) end
                end)
            end

            local strippedPlots = {}
            _G.__SXE_StrippedPlots = strippedPlots
            local function near(a, b)
                return math.abs(a - b) < 0.2
            end
            local function isPlotPadPart(d)
                if not d or PART_CLASS[d.ClassName] ~= true then return false end
                if d.Name == "structure base home" or d.Name == "Spawn" then return false end
                local s = d.Size
                if near(s.X, 4) and near(s.Y, 1) and near(s.Z, 4) then return true end
                if near(s.X, 2) and near(s.Y, 0.5) and near(s.Z, 2) then return true end
                return false
            end
            local function isPodiumPlate(d)
                if not d or PART_CLASS[d.ClassName] ~= true then return false end
                if d.Name == "Spawn" then return false end
                local s = d.Size
                if near(s.X, 6) and near(s.Y, 0.2) and near(s.Z, 6) then return true end
                if near(s.X, 4) and near(s.Y, 0.2) and near(s.Z, 4) then return true end
                return false
            end
            local function stripPlotDecor(dec)
                if not (dec and dec.Parent) then return end
                local dump = {}
                local function walk(x)
                    local kids = x:GetChildren()
                    for i = 1, #kids do
                        local d = kids[i]
                        local cn = d.ClassName
                        local nm = d.Name
                        if nm == "Spawn" or nm == "PromptAttachment" or cn == "ProximityPrompt" then
                        elseif cn == "Model" and isPet(d) then
                        elseif cn == "Beam" or cn == "PointLight" then
                            dump[#dump + 1] = d
                        elseif isPlotPadPart(d) then
                            dump[#dump + 1] = d
                        else
                            walk(d)
                        end
                    end
                end
                walk(dec)
                for i = 1, #dump do kill(dump[i]) end
            end
            local function stripPodiumPlates(pods)
                if not (pods and pods.Parent) then return end
                local dump = {}
                local function scan(folder)
                    if not folder then return end
                    local dd = folder:GetDescendants()
                    for i = 1, #dd do
                        local d = dd[i]
                        if d.Name ~= "Spawn" and d.Name ~= "PromptAttachment"
                            and d.ClassName ~= "ProximityPrompt" and isPodiumPlate(d) then
                            dump[#dump + 1] = d
                        end
                    end
                end
                local slots = pods:GetChildren()
                for i = 1, #slots do
                    local slot = slots[i]
                    local base = slot:FindFirstChild("Base")
                    if base then scan(base:FindFirstChild("Decorations")) end
                    scan(slot:FindFirstChild("Decorations"))
                end
                for i = 1, #dump do kill(dump[i]) end
            end
            local function handlePlotChild(plot, ch)
                if not (ch and ch.Parent) then return end
                local n = ch.Name
                if n == "Skin" then stripSkin(ch); return end
                if n == "Laser" then
                    -- leave laser fully intact
                    return
                end
                if n == "AnimalPodiums" then stripPodiumPlates(ch); return end
                if n == "Decorations" then stripPlotDecor(ch); return end
                if n == "Purchases" then
                    if skipTimerStrip(plot) then
                        stripPurchasesKeepTimer(ch)
                    else
                        kill(ch)
                    end
                    return
                end
                if PLOT_KEEP[n] then return end
                if PLOT_NUKE[n] then kill(ch); return end
                if isPet(ch) then
                    -- Keep all brainrots visible; only strip VFX effects
                    stripPetVfx(ch)
                    return
                end
            end
            local function stripPlotInteriorFast(plot)
                if not (plot and plot.Parent) then return end
                if _G.__SXE_MyPlot and plot.Name == _G.__SXE_MyPlot then return end
                strippedPlots[plot.Name] = true
                local kids = plot:GetChildren()
                for i = 1, #kids do
                    local ch = kids[i]
                    if ch and ch.Parent then
                        local n = ch.Name
                        if n == "Skin" or n == "Laser" or n == "AnimalPodiums" or n == "Decorations" then
                        elseif n == "Purchases" and skipTimerStrip(plot) then
                            stripPurchasesKeepTimer(ch)
                        elseif PLOT_KEEP[n] then
                        elseif PLOT_NUKE[n] then
                            kill(ch)
                        elseif isPet(ch) then
                            -- Keep all brainrots visible; only strip VFX effects
                            pcall(stripPetVfx, ch)
                        end
                    end
                end
            end
            local function stripPlotVisual(plot)
                if not (plot and plot.Parent) then return end
                if _G.__SXE_MyPlot and plot.Name == _G.__SXE_MyPlot then return end
                local skin = plot:FindFirstChild("Skin")
                if skin then stripSkin(skin) end
                -- laser left fully intact (no strip)
                local pods = plot:FindFirstChild("AnimalPodiums")
                if pods then stripPodiumPlates(pods) end
                local dec = plot:FindFirstChild("Decorations")
                if dec then stripPlotDecor(dec) end
                local kids = plot:GetChildren()
                for i = 1, #kids do
                    local ch = kids[i]
                    if isPet(ch) then stripPetVfx(ch) end
                end
            end
            local function stripPlotInterior(plot)
                stripPlotInteriorFast(plot)
                stripPlotVisual(plot)
            end
            local function connectPlot(plot)
                if not (plot and plot.Parent) then return end
                plot.ChildAdded:Connect(function(ch)
                    if _G.__SXE_VelFlying then return end
                    handlePlotChild(plot, ch)
                end)
                plot.DescendantAdded:Connect(function(d)
                    if _G.__SXE_VelFlying then return end
                    if not d then return end
                    if underUnlock(d) then return end
                    local cn = d.ClassName
                    if cn == "BillboardGui" or cn == "SurfaceGui" then
                        if skipTimerStrip(plot) and isRemainingTimeGui(d) then return end
                        -- Preserve UI belonging to a priority brainrot model
                        do
                            local x = d.Parent
                            while x and x ~= plot do
                                if isPet(x) then
                                    local set = _G.SXE_PrioSet
                                    if type(set) == "table" and set[string.lower(x.Name)] then
                                        return
                                    end
                                end
                                x = x.Parent
                            end
                        end
                        kill(d)
                        return
                    end
                    if d.Name == "Spawn" or d.Name == "PromptAttachment" or cn == "ProximityPrompt" then
                        return
                    end
                    if d.Name == "Decorations" and d.Parent == plot then
                        stripPlotDecor(d)
                        return
                    end
                    local p = d.Parent
                    if not p then return end
                    -- LaserHitbox left alone (collision)
                    if false and p.Name == "LaserHitbox" then kill(d); return end
                    if PART_CLASS[d.ClassName] then
                        if isPlotPadPart(d) then
                            local x = p
                            local inPlotDec, skip = false, false
                            while x and x ~= plot do
                                if isPet(x) or x.Name == "Spawn" or x.Name == "AnimalPodiums" then
                                    skip = true; break
                                end
                                if x.Name == "Decorations" and x.Parent == plot then inPlotDec = true end
                                x = x.Parent
                            end
                            if inPlotDec and not skip then kill(d); return end
                        elseif isPodiumPlate(d) then
                            local x = p
                            local inDec, skip = false, false
                            while x and x ~= plot do
                                if x.Name == "Spawn" then skip = true; break end
                                if x.Name == "Decorations" then inDec = true end
                                if x.Name == "AnimalPodiums" then
                                    if inDec and not skip then kill(d) end
                                    return
                                end
                                x = x.Parent
                            end
                        end
                    end
                    local sk = p
                    while sk and sk ~= plot do
                        if sk.Name == "Skin" then
                            if isSkinJunk(d) then kill(d) end
                            return
                        end
                        sk = sk.Parent
                    end
                    local las = p
                    while las and las ~= plot do
                        if las.Name == "Laser" then
                            -- leave laser fully intact
                            return
                        end
                        las = las.Parent
                    end
                end)
            end
            local function plotIsMine(plot)
                if not plot then return false end
                if _G.__SXE_MyPlot and plot.Name == _G.__SXE_MyPlot then return true end
                local ch
                pcall(function()
                    if _G.XenSyncGet then ch = _G.XenSyncGet(plot.Name) end
                end)
                if ch and _G.SXE_IsMyPlot and _G.SXE_IsMyPlot(ch) then
                    _G.__SXE_MyPlot = plot.Name
                    return true
                end
                return false
            end
            local function canDestroyPlot(plot)
                if not plot then return false end
                if plotIsMine(plot) then return false end
                local keep = _G.__SXE_KeepPlot
                if keep and plot.Name == keep then return false end
                if not _G.__SXE_MyPlot then return false end
                return plot.Name ~= _G.__SXE_MyPlot
            end
            local hookedPlots
            local function hookPlot(plot)
                if plotIsMine(plot) then return end
                stripPlotInterior(plot)
                connectPlot(plot)
            end
            local function hookPlots(folder)
                if not folder or hookedPlots == folder then return end
                hookedPlots = folder
                local kids = folder:GetChildren()
                for i = 1, #kids do
                    if not plotIsMine(kids[i]) then
                        stripPlotInterior(kids[i])
                        connectPlot(kids[i])
                    end
                end
                folder.ChildAdded:Connect(function(plot)
                    hookPlot(plot)
                    if canDestroyPlot(plot) then
                        kill(plot)
                    end
                end)
            end
            _G.SXE_LockPrioPlot = function(plotName)
                if not plotName then return end
                _G.__SXE_KeepPlot = tostring(plotName)
                local plots = workspace:FindFirstChild("Plots")
                if not plots then return end
                local kids = plots:GetChildren()
                for i = 1, #kids do
                    local plot = kids[i]
                    if canDestroyPlot(plot) then
                        kill(plot)
                    end
                end
                local mine = _G.__SXE_MyPlot and plots:FindFirstChild(_G.__SXE_MyPlot)
                if mine and _G.SXE_NukePlotPodiums then
                    pcall(_G.SXE_NukePlotPodiums, mine)
                end
                local keepPlot = _G.__SXE_KeepPlot and plots:FindFirstChild(_G.__SXE_KeepPlot)
                if keepPlot and _G.SXE_StripNonPrioPodiums then
                    pcall(_G.SXE_StripNonPrioPodiums, keepPlot)
                end
            end

            local function stripMap(map)
                local function handle(x)
                    if _G.__SXE_VelFlying then return end
                    if x and not MAP_KEEP[x.Name] then kill(x) end
                end
                local kids = map:GetChildren()
                for i = 1, #kids do handle(kids[i]) end
                map.ChildAdded:Connect(handle)
            end
            local hookedRma
            local rmaBoxDone = false
            local function hookRma(rma)
                if not rma then return end
                if rmaBoxDone then
                    kill(rma)
                    return
                end
                if hookedRma == rma then return end
                hookedRma = rma
                local function nuke()
                    if _G.__SXE_VelFlying then return end
                    if rmaBoxDone then return end
                    rmaBoxDone = true
                    kill(rma)
                end
                if #rma:GetChildren() > 0 then
                    nuke()
                else
                    rma.ChildAdded:Connect(nuke)
                end
            end
            local function onWsChild(ch)
                if not ch then return end
                if _G.__SXE_VelFlying then return end
                local n = ch.Name
                if ch.ClassName == "Camera" or ch.ClassName == "Terrain" then return end
                if n == "Plots" then hookPlots(ch); return end
                if n == "RenderedMovingAnimals" then hookRma(ch); return end
                if n == "Map" then stripMap(ch); return end
                if isMine(ch) then return end
                if isUuidName(n) then kill(ch); return end
                if isOtherAvatar(ch) then stripOtherChar(ch); return end
                if ch.ClassName == "Model" then
                    ch.ChildAdded:Connect(function()
                        if isOtherAvatar(ch) then stripOtherChar(ch) end
                    end)
                end
                if string.sub(n, 1, 7) == "BeeHive" or string.sub(n, 1, 7) == "Sentry_" then
                    kill(ch)
                    return
                end
                if WS_KILL[n] or ch.ClassName == "Highlight" then kill(ch); return end
                if ch.ClassName == "Model" and string.find(n, "'s Rainbow", 1, true) then
                    kill(ch)
                end
            end
            local wsch = workspace:GetChildren()
            local plotsFolder, mapFolder, rmaFolder
            local rest = {}
            for i = 1, #wsch do
                local ch = wsch[i]
                local n = ch.Name
                if n == "Plots" then plotsFolder = ch
                elseif n == "Map" then mapFolder = ch
                elseif n == "RenderedMovingAnimals" then rmaFolder = ch
                else rest[#rest + 1] = ch end
            end
            if mapFolder then stripMap(mapFolder) end
            if rmaFolder then hookRma(rmaFolder) end
            for i = 1, #rest do onWsChild(rest[i]) end
            if plotsFolder then hookPlots(plotsFolder) end
            workspace.ChildAdded:Connect(onWsChild)

            local function hookPlrChar(plr)
                if not plr or plr == LP then return end
                if plr.Character then stripOtherChar(plr.Character) end
                plr.CharacterAdded:Connect(stripOtherChar)
            end
            local plrs = Players:GetPlayers()
            for i = 1, #plrs do hookPlrChar(plrs[i]) end
            Players.PlayerAdded:Connect(hookPlrChar)

            local function onLit(x)
                if _G.__SXE_VelFlying then return end
                if not x then return end
                local cn = x.ClassName
                -- keep Sky/Atmosphere/Clouds (no dark map)
                if cn == "SunRaysEffect" or cn == "ColorCorrectionEffect" then
                    kill(x)
                end
            end
            local lit = Lighting:GetChildren()
            for i = 1, #lit do onLit(lit[i]) end
            Lighting.ChildAdded:Connect(onLit)

            task.defer(function()
                task.wait(0.5)
                -- graphics QualityLevel left alone (do not raise/change Roblox graphics settings)
            end)
            local function stripCamFx(x)
                if not x then return end
                local cn = x.ClassName
                if cn == "ColorCorrectionEffect" or cn == "BlurEffect" then kill(x) end
            end
            local hookedCam
            local function hookCam(cam)
                if not cam or hookedCam == cam then return end
                hookedCam = cam
                local ck = cam:GetChildren()
                for i = 1, #ck do stripCamFx(ck[i]) end
                cam.ChildAdded:Connect(stripCamFx)
            end
            hookCam(workspace.CurrentCamera)
            workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
                hookCam(workspace.CurrentCamera)
            end)
            workspace.DescendantAdded:Connect(function(d)
                if not d then return end
                if _G.__SXE_VelFlying then return end
                local cn = d.ClassName
                if cn == "BillboardGui" or cn == "SurfaceGui" or cn == "Decal" or cn == "Texture" then
                    if underUnlock(d) then return end
                    if (cn == "BillboardGui" or cn == "SurfaceGui")
                        and skipTimerStrip(plotOf(d)) and isRemainingTimeGui(d) then
                        return
                    end
                    -- Decal/Texture are mesh skin - never kill them anywhere under Plots
                    if (cn == "Decal" or cn == "Texture") and isUnderPlots(d) then return end
                    -- BillboardGui/SurfaceGui: keep if under a priority brainrot or on own plot
                    do
                        local x = d.Parent
                        while x and x ~= workspace do
                            if isPet(x) then
                                local set = _G.SXE_PrioSet
                                if type(set) == "table" and set[string.lower(x.Name)] then
                                    return
                                end
                                break
                            end
                            x = x.Parent
                        end
                    end
                    -- Don't strip visuals on your own plot at all - your brainrots live here
                    do
                        local plot = plotOf(d)
                        if plot and _G.__SXE_MyPlot and plot.Name == _G.__SXE_MyPlot then
                            return
                        end
                    end
                    kill(d)
                end
            end)
            if mapFolder and mapFolder.Parent then
                local md = mapFolder:GetDescendants()
                for i = 1, #md do
                    local cn = md[i].ClassName
                    if cn == "Decal" or cn == "Texture" then kill(md[i]) end
                end
            end
            do
                local ter = workspace.Terrain
                pcall(function() ter.Decoration = false end)
                pcall(function() ter:Clear() end)
                local kids = ter:GetChildren()
                for i = 1, #kids do kill(kids[i]) end
                ter.ChildAdded:Connect(function(ch)
                    if _G.__SXE_VelFlying then return end
                    kill(ch)
                end)
                ter.DescendantAdded:Connect(function(d)
                    if _G.__SXE_VelFlying then return end
                    if d then kill(d) end
                end)
            end
            _G.__SXE_StripDone = true
        end

        if not game:IsLoaded() then
            game.Loaded:Wait()
        end
        do
            local Players = game:GetService("Players")
            local lp = Players.LocalPlayer or Players.PlayerAdded:Wait()
            if not lp.Character then
                lp.CharacterAdded:Wait()
            end
            if not workspace:FindFirstChild("Plots") then
                workspace:WaitForChild("Plots", 10)
            end
        end
        task.spawn(function()
            pcall(__sxeStrip)
        end)

        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        if not _G.__SXE_SyncBoot then
        do
        local _xchan
        local _synInst, _syncMod
        local function _synNow()
            if _synInst and _synInst.Parent then return _synInst end
            local p = ReplicatedStorage:FindFirstChild("Packages")
            _synInst = p and p:FindFirstChild("Synchronizer")
            return _synInst
        end
        local function _trySenv()
            if _xchan then return true end
            local syn = _synNow()
            if not syn then return false end
            if type(_syncMod) ~= "table" then
                local req = (getrenv and getrenv().require) or require
                local ok, mod = pcall(req, syn)
                if ok and type(mod) == "table" then _syncMod = mod end
            end
            local getFn = type(_syncMod) == "table" and rawget(_syncMod, "Get")
            local gf = getfenv or (debug and debug.getfenv)
            if type(getFn) ~= "function" or type(gf) ~= "function" then return false end
            local ok, env = pcall(gf, getFn)
            if not ok or type(env) ~= "table" then return false end
            local ch = rawget(env, "Channels")
            if type(ch) ~= "table" then return false end
            _xchan = ch
            return true
        end
        local function _chans()
            if _xchan then return _xchan end
            _trySenv()
            return _xchan
        end

        _G.XenSyncAll = function() return _chans() end
        _G.XenSyncGet = _G.XenSyncGet or function(idx)
            local t = _chans()
            if not t or idx == nil then return nil end
            local ok, cd = pcall(rawget, t, idx)
            if ok and type(cd) == "table" then return cd end
            local ok2, cd2 = pcall(function() return t[idx] end)
            if ok2 and type(cd2) == "table" then return cd2 end
            return nil
        end
        _G.SXE_IsPlotChanKey = function(k)
            return type(k) == "string" and #k >= 32 and string.find(k, "-", 1, true) ~= nil
        end

        _G.sProp = _G.sProp or function(ch, key)
            if type(ch) ~= "table" or key == nil then return nil end
            local ct = rawget(ch, "CacheTable")
            if type(ct) ~= "table" then
                local okC, c2 = pcall(function() return ch.CacheTable end)
                if okC and type(c2) == "table" then ct = c2 end
            end
            if type(ct) ~= "table" then return nil end
            local v = rawget(ct, key)
            if v ~= nil then return v end
            local okV, v2 = pcall(function() return ct[key] end)
            if okV then return v2 end
            return nil
        end

        end
        end

        priorityList = {
            "Headless Horseman",
            "Signore Carapace",
            "Strawberry Elephant",
            "Elefanto Frigo",
            "John Pork",
            "Meowl",
            "Skibidi Toilet",
            "Arcadragon",
            "Griffin",
            "Dragon Gingerini",
            "Dragon Aquanini",
            "Love Love Bear",
            "Grabatron",
            "Antonio",
            "Moby Bros",
            "Jelly Moby",
            "La Supreme Combinasion",
            "Ginger Gerat",
            "Digi Narwhal",
            "Kalika Bros",
            "Fishino Clownino",
            "Kraken",
            "Hydra Bunny",
            "Bunny and Eggy",
            "Pancake and Syrup",
            "Hydra Dragon Cannelloni",
            "Dragon Cannelloni",
            "Sammyni Cakini",
            "Tirilikalika Tirilikalako",
            "Ketupat Bros",
            "Bumbatron",
            "La Casa Boo",
            "Venuspino",
            "Los Admins",
            "Cash or Card",
            "Dug dug dug",
            "Burguro And Fryuro",
            "Rico Dinero",
            "Duggy Bros",
            "Foxini Lanternini",
            "La Secret Combinasion",
            "Rosey and Teddy",
            "Cooki and Milki",
            "Popcuru and Fizzuru",
            "Fragrama and Chocrama",
            "Spooky and Pumpky",
            "Reinito Sleighito",
            "Garama and Madundung",
            "Capitano Moby",

        }
        _G.SXE_PrioSet = {}
        for _, n in ipairs(priorityList) do
            if type(n) == "string" and n ~= "" then
                _G.SXE_PrioSet[string.lower(n)] = true
            end
        end
        task.defer(function()
            local plots = workspace:FindFirstChild("Plots")
            if not plots then return end
            local set = _G.SXE_PrioSet
            if type(set) ~= "table" then return end
            for _, plot in ipairs(plots:GetChildren()) do
                for _, ch in ipairs(plot:GetChildren()) do
                    if not ch:IsA("Model") then continue end
                    if not (ch:FindFirstChild("RootPart") or ch:FindFirstChild("FakeRootPart")
                        or ch:FindFirstChildWhichIsA("AnimationController", true)) then
                        continue
                    end
                    -- Keep all brainrots visible on all plots; only strip VFX effects
                    pcall(_G.SXE_StripPetVfx, ch)
                end
            end
        end)
        do
            local Players = game:GetService("Players")
            local LP = Players.LocalPlayer
            local function getPlotChannel(plotName)
                local channel
                pcall(function() channel = _G.XenSyncGet(plotName) end)
                return channel
            end
            local function channelGet(channel, key)
                return _G.sProp(channel, key)
            end
            local _myPlotYes = setmetatable({}, { __mode = "k" })
            local function isMyPlot(channel)
                if not channel then return false end
                if _myPlotYes[channel] then return true end
                local owner = channelGet(channel, "Owner")
                if not owner then return false end
                local result = false
                pcall(function()
                    if typeof(owner) == "Instance" and owner:IsA("Player") then
                        result = owner.UserId == LP.UserId
                    elseif type(owner) == "table" and owner.UserId then
                        result = owner.UserId == LP.UserId
                    elseif typeof(owner) == "Instance" then
                        result = owner == LP
                    end
                end)
                if result then _myPlotYes[channel] = true end
                return result
            end
            local _noPrioN, _noPrioSt = {}, {}
            local _prioSlots, _podHook, _myPodNuke = {}, {}, {}
            -- Grace-period tracking: when a plot first qualifies for removal, record the tick.
            -- Only actually kill it after it has been flagged for 2 consecutive ticks (~4 s).
            -- This prevents the 1-tick lag spike that fires when an owner leaves and their
            -- channel Owner field briefly resolves to a destroyed Player (UserId == 0).
            local _killGrace = {}
            local function nukePlotPodiums(plot)
                if not (plot and plot.Parent) then return end
                -- Only run once per plot - the ChildAdded hook below handles future additions.
                -- The old re-entry branch was killing AnimalPodiums children on every poll tick
                -- (every 2 s), wiping your own animals in a loop and causing the base to bug out.
                if _myPodNuke[plot] then return end
                _myPodNuke[plot] = true
                local function wipe(folder)
                    if not folder then return end
                    local kids = folder:GetChildren()
                    for i = 1, #kids do _G.SXE_Kill(kids[i]) end
                    folder.ChildAdded:Connect(function(ch)
                        _G.SXE_Kill(ch)
                    end)
                end
                wipe(plot:FindFirstChild("AnimalPodiums"))
                plot.ChildAdded:Connect(function(ch)
                    if ch and ch.Name == "AnimalPodiums" then wipe(ch) end
                end)
            end
            local function stripNonPrioPodiums(plot)
                if not (plot and plot.Parent) then return end
                if _G.__SXE_MyPlot and plot.Name == _G.__SXE_MyPlot then
                    nukePlotPodiums(plot)
                    return
                end
                local set = _G.SXE_PrioSet
                if type(set) ~= "table" then return end
                local ch
                pcall(function() ch = _G.XenSyncGet(plot.Name) end)
                if ch and isMyPlot(ch) then
                    _G.__SXE_MyPlot = plot.Name
                    nukePlotPodiums(plot)
                    return
                end
                local list = ch and channelGet(ch, "AnimalList")
                if type(list) ~= "table" then return end
                local keepSlots = {}
                for slot, ad in pairs(list) do
                    if type(ad) == "table" and type(ad.Index) == "string"
                        and set[string.lower(ad.Index)] then
                        keepSlots[tostring(slot)] = true
                    end
                end
                if not next(keepSlots) then return end
                _prioSlots[plot.Name] = keepSlots
                local pods = plot:FindFirstChild("AnimalPodiums")
                if not pods then return end
                local kids = pods:GetChildren()
                for i = 1, #kids do
                    local slotInst = kids[i]
                    if not keepSlots[tostring(slotInst.Name)] then
                        _G.SXE_Kill(slotInst)
                    end
                end
                if not _podHook[plot] then
                    _podHook[plot] = true
                    pods.ChildAdded:Connect(function(slotInst)
                        local ks = _prioSlots[plot.Name]
                        if slotInst and ks and not ks[tostring(slotInst.Name)] then
                            _G.SXE_Kill(slotInst)
                        end
                    end)
                end
            end
            _G.SXE_NukePlotPodiums = nukePlotPodiums
            _G.SXE_StripNonPrioPodiums = stripNonPrioPodiums
            local function stripNoPrioPlots()
                -- Disabled: all brainrots on all plots should remain visible
            end
            _G.SXE_StripNoPrioPlots = stripNoPrioPlots
            task.spawn(function()
                while true do
                    if _G.__SXE_StripDone and not _G.__SXE_VelFlying then
                        pcall(stripNoPrioPlots)
                    end
                    task.wait(4)
                end
            end)
        end

    end)
    if not _okOPT then warn("[OPTIMIZER] erreur: " .. tostring(_errOPT)) end
end)