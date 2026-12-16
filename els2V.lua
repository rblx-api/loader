task.spawn(function()
	if not game:IsLoaded() then
		game.Loaded:Wait()
	end
	local a = game:GetService("Players")
	local b = a.LocalPlayer
	while not b do
		task.wait()
		b = a.LocalPlayer
	end
	local a = Color3.fromRGB(70, 230, 120)
	local function c()
		if b:GetAttribute("Stealing") then
			return true
		end
		local a = b.Character
		return a ~= nil and a:GetAttribute("Stealing") and true or false
	end
	local function d(a)
		local a = string.lower(tostring(a.ActionText or "") .. " " .. a.Name)
		return string.find(a, "steal", 1, true) ~= nil or string.find(a, "grab", 1, true) ~= nil
	end
	local function e(a)
		local b = a.ObjectText
		if type(b) == "string" and b ~= "" then
			return b
		end
		local a = a:FindFirstAncestorWhichIsA("Model")
		return a and a.Name or nil
	end
	local function f(a, c)
		if c and c ~= b then
			return
		end
		if not d(a) then
			return
		end
		local a = e(a)
		if a then
			_G.Els_LastPet = { name = a, t = os.clock() }
		end
	end
	pcall(function()
		local a = game:GetService("ProximityPromptService")
		a.PromptButtonHoldBegan:Connect(f)
		a.PromptTriggered:Connect(f)
	end)
	local function d(a)
		return a
			and a:IsA("Model")
			and (a:FindFirstChild("RootPart") or a:FindFirstChild("FakeRootPart") or a:FindFirstChildWhichIsA(
				"AnimationController",
				true
			)) ~= nil
	end
	local function e(a)
		while a and a ~= workspace and a ~= game do
			if a:IsA("Model") and (a:FindFirstChild("RootPart") or a:FindFirstChild("FakeRootPart")) then
				return a
			end
			a = a.Parent
		end
	end
	local function f(a)
		for b, b in ipairs({ "DisplayName", "AnimalName", "Name", "Index" }) do
			local a = a:GetAttribute(b)
			if type(a) == "string" and a ~= "" then
				return a
			end
		end
		return a.Name
	end
	local function g()
		if not c() then
			return nil
		end
		local a = _G.Els_LastPet
		if type(a) == "table" and a.name and os.clock() - (a.t or 0) < 120 then
			return tostring(a.name)
		end
		local a = b.Character
		if not a then
			return "Brainrot"
		end
		for a, a in ipairs(a:GetChildren()) do
			if d(a) then
				return f(a)
			end
		end
		local b = a:FindFirstChild("HumanoidRootPart")
		if b then
			local c, g = pcall(function()
				return b:GetConnectedParts(true)
			end)
			if c and type(g) == "table" then
				for b, b in ipairs(g) do
					if not b:IsDescendantOf(a) then
						local a = e(b)
						if a then
							return f(a)
						end
					end
				end
			end
			local c = workspace:FindFirstChild("Plots")
			for e, e in ipairs(workspace:GetChildren()) do
				if e ~= c and e ~= a and d(e) and not e:FindFirstChildOfClass("Humanoid") then
					local a, c = pcall(e.GetPivot, e)
					if a and (c.Position - b.Position).Magnitude < 12 then
						return f(e)
					end
				end
			end
		end
		return "Brainrot"
	end
	local d, e = pcall(function()
		return gethui and gethui()
	end)
	local d = (d and e) or b:WaitForChild("PlayerGui")
	local e = d:FindFirstChild("ElsHoldingTag")
	if e then
		e:Destroy()
	end
	local e = Instance.new("BillboardGui")
	e.Name = "ElsHoldingTag"
	e.Size = UDim2.fromOffset(240, 46)
	e.StudsOffset = Vector3.new(0, 2.8, 0)
	e.AlwaysOnTop = true
	e.LightInfluence = 0
	e.MaxDistance = 1000
	e.Enabled = false
	pcall(function()
		e.ResetOnSpawn = false
	end)
	e:SetAttribute("ElsVisual", true)
	local f = Instance.new("TextLabel")
	f.BackgroundTransparency = 1
	f.Size = UDim2.new(1, 0, 0, 26)
	f.Font = Enum.Font.GothamBlack
	f.TextSize = 22
	f.TextColor3 = a
	f.TextStrokeColor3 = Color3.new(0, 0, 0)
	f.TextStrokeTransparency = 0.2
	f.Text = "HOLDING"
	f.Parent = e
	local f = Instance.new("TextLabel")
	f.BackgroundTransparency = 1
	f.Position = UDim2.fromOffset(0, 26)
	f.Size = UDim2.new(1, 0, 0, 18)
	f.Font = Enum.Font.GothamBold
	f.TextSize = 14
	f.TextColor3 = a
	f.TextStrokeColor3 = Color3.new(0, 0, 0)
	f.TextStrokeTransparency = 0.3
	f.TextTruncate = Enum.TextTruncate.AtEnd
	f.Text = ""
	f.Parent = e
	e.Parent = d
	local a = false
	while e.Parent do
		local c = c()
		if a and not c then
			_G.Els_LastPet = nil
		end
		a = c
		local a = b.Character
		local a = a and (a:FindFirstChild("Head") or a:FindFirstChild("HumanoidRootPart"))
		local b, c = pcall(g)
		if not b then
			c = nil
		end
		if _G.Els_HoldTag ~= false and a and c then
			if e.Adornee ~= a then
				e.Adornee = a
			end
			if f.Text ~= c then
				f.Text = c
			end
			e.Enabled = true
		else
			e.Enabled = false
		end
		task.wait(0.15)
	end
end)
task.spawn(function()
	if not game:IsLoaded() then
		game.Loaded:Wait()
	end
	local a = game:GetService("Players")
	local b = game:GetService("RunService")
	local c = a.LocalPlayer
	while not c do
		task.wait()
		c = a.LocalPlayer
	end
	local a = {}
	local d, e
	local f = setmetatable({}, { __mode = "k" })
	local g = "none"
	local function h()
		if _G.Els_CarpetNormalAnim == false then
			return false
		end
		local a = _G.Els_CarpetRiding
		if type(a) ~= "function" then
			return false
		end
		local a, b = pcall(a)
		return a and b == true
	end
	local function i()
		for a, a in ipairs(a) do
			pcall(function()
				a:Disconnect()
			end)
		end
		table.clear(a)
		d, e = nil, nil
	end
	local function j(a)
		local a = a and a:FindFirstChildOfClass("Humanoid")
		local b = a and a:FindFirstChildOfClass("Animator")
		return b, a
	end
	local function k(a)
		if f[a] then
			return
		end
		pcall(function()
			a:Stop(0)
		end)
		pcall(function()
			a:AdjustWeight(0, 0)
		end)
	end
	local function l(a)
		local a, b = j(a)
		local a = a or b
		if not a then
			return
		end
		local a, b = pcall(function()
			return a:GetPlayingAnimationTracks()
		end)
		if a and b then
			for a, a in ipairs(b) do
				k(a)
			end
		end
	end
	local function m(a, b)
		local a = a and a:FindFirstChild("Animate")
		if a and a:IsA("BaseScript") then
			pcall(function()
				a.Enabled = b
			end)
		end
	end
	local function n(b)
		local c = j(b)
		if d == b and e == c then
			return
		end
		i()
		d, e = b, c
		if c then
			a[#a + 1] = c.AnimationPlayed:Connect(function(a)
				if g == "none" or f[a] then
					return
				end
				k(a)
				task.defer(k, a)
			end)
		end
	end
	local a = {
		["Waverider"] = true,
		["Flying Bee"] = true,
		["Witch's Broom"] = true,
		["Flying Carpet"] = true,
		["Santa's Sleigh"] = true,
		["Cupid's Wings"] = true,
	}
	local function d(b)
		return a[b.Name] == true or string.find(string.lower(b.Name), "carpet", 1, true) ~= nil
	end
	local a = {}
	local e = setmetatable({}, { __mode = "k" })
	local f = setmetatable({}, { __mode = "k" })
	local function j(a)
		local b = a:FindFirstChildWhichIsA("Tool")
		local c = b and b:FindFirstChild("Handle")
		if not c or not d(b) then
			return nil
		end
		for d, d in ipairs({ "RightHand", "Right Arm" }) do
			local a = a:FindFirstChild(d)
			local a = a and a:FindFirstChild("RightGrip")
			if a and a:IsA("JointInstance") and a.Part1 == c then
				return a, b
			end
		end
		return nil
	end
	task.spawn(function()
		while true do
			local b = c:FindFirstChildOfClass("Backpack")
			if b then
				for b, b in ipairs(b:GetChildren()) do
					if b:IsA("Tool") and d(b) then
						a[b.Name] = b.Grip
					end
				end
			end
			task.wait(0.5)
		end
	end)
	b.Stepped:Connect(function()
		local b = c.Character
		if not b then
			return
		end
		local b, c = j(b)
		if not b then
			return
		end
		local d = e[b]
		if not d then
			d = { b.C0, b.C1 }
			e[b] = d
		end
		local e = a[c.Name] or d[2]
		if b.C0 ~= d[1] then
			b.C0 = d[1]
		end
		if b.C1 ~= e then
			b.C1 = e
		end
		if not f[b] then
			f[b] = true
			print(
				"[ELS] carpet grip lock: "
					.. c.Name
					.. (a[c.Name] and " (grip from backpack)" or " (grip seen at equip)")
			)
		end
	end)
	local a = { "RightShoulder", "RightElbow", "RightWrist", "Right Shoulder" }
	b.Stepped:Connect(function()
		if g ~= "carpet" then
			return
		end
		local b = c.Character
		if not b then
			return
		end
		for c, c in ipairs({ "RightUpperArm", "RightLowerArm", "RightHand", "Torso" }) do
			local b = b:FindFirstChild(c)
			if b then
				for a, a in ipairs(a) do
					local a = b:FindFirstChild(a)
					if a and a:IsA("Motor6D") then
						a.Transform = CFrame.identity
					end
				end
			end
		end
	end)
	while true do
		local a = c.Character
		local b = "none"
		if a then
			if h() then
				b = "carpet"
			elseif _G.Els_Unwalk == true then
				b = "unwalk"
			end
		end
		local c = g
		g = b
		if b ~= "none" then
			n(a)
			m(a, false)
			l(a)
		elseif c ~= "none" then
			i()
			if a then
				m(a, true)
			end
		end
		if b ~= c then
			print("[ELS] anim mode: " .. b)
		end
		task.wait(0.1)
	end
end)
print("[ELS MiniTP] starting")
if not game:IsLoaded() then
	game.Loaded:Wait()
end
local a = game:GetService("Players")
while not a.LocalPlayer do
	task.wait()
end
local b = game:GetService("RunService")
local c = game:GetService("ReplicatedStorage")
local d = game:GetService("UserInputService")
local e = game:GetService("HttpService")
local f = a.LocalPlayer
local g = {
	Speed = 400,
	DashMult = 3,
	Key = "F",
	JumpFarDist = 170,
	CloneDelay = 0.27,
	GtbSpeed = 50,
	GrabTime = 1.2,
	AutoTPLoad = false,
	AntiDie = true,
	AutoGrab = true,
	GrabRadius = 60,
	InfJump = true,
	AntiRagdoll = true,
	XRay = true,
	AutoKick = false,
	BaseTimer = true,
	CarpetOn = false,
	CarpetSpeed = 50,
	Unwalk = true,
	CarpetAnim = true,
	SAMult = 1.7,
	SAGov = false,
	Binds = { ToggleUI = "RightAlt" },
}
for a, a in ipairs({ "Els_MiniTP.json" }) do
	local a = pcall(function()
		local a = e:JSONDecode(readfile(a))
		for a, b in pairs(a) do
			if g[a] ~= nil and type(b) == type(g[a]) then
				g[a] = b
			end
		end
	end)
	if a then
		break
	end
end
g.AntiDie = true
g.AntiRagdoll = true
g.InfJump = true
g.AutoTPLoad = true
g.AutoGrab = true
g.GrabRadius = 10
g.DashMult = 1
g.Unwalk = true
g.CarpetAnim = true
_G.Els_Unwalk = true
_G.Els_CarpetNormalAnim = true
local function h()
	pcall(writefile, "Els_MiniTP.json", e:JSONEncode(g))
end
local i = 700
local j = { "Waverider", "Flying Bee", "Witch's Broom", "Flying Carpet", "Santa's Sleigh", "Cupid's Wings" }
local k = {}
pcall(writefile, "Els_MiniTP_Log.txt", "Els Mini TP log  " .. os.date("%H:%M:%S") .. "\n")
local function l(a, ...)
	local b, c = pcall(string.format, a, ...)
	c = b and c or tostring(a)
	if #k > 4000 then
		table.remove(k, 1)
	end
	k[#k + 1] = string.format("[%.2f] %s", os.clock(), c)
end
task.spawn(function()
	while true do
		task.wait(1)
		if #k > 0 then
			local a = table.concat(k, "\n") .. "\n"
			table.clear(k)
			if appendfile then
				pcall(appendfile, "Els_MiniTP_Log.txt", a)
			elseif readfile and writefile then
				pcall(function()
					writefile("Els_MiniTP_Log.txt", readfile("Els_MiniTP_Log.txt") .. a)
				end)
			end
		end
	end
end)
local k = {
	"Headless Horseman",
	"Signore Carapace",
	"Strawberry Elephant",
	"Elefanto Frigo",
	"John Pork",
	"Plant Bros",
	"Meowl",
	"Arca Bros",
	"Orchidox",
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
	"Dragon Skeletonini",
	"Kalika Bros",
	"Fishino Clownino",
	"Kraken",
	"Hydra Bunny",
	"Bunny and Eggy",
	"Pancake and Syrup",
	"Hydra Dragon Cannelloni",
	"Cola Cat",
	"Dragon Cannelloni",
	"Sammyni Cakini",
	"Tirilikalika Tirilikalako",
	"Draculino",
	"Draculino Egg",
	"Ketupat Bros",
	"Cobra Gelato",
	"Bumbatron",
	"La Casa Boo",
	"Venuspino",
	"Los Secret Combinasionas",
	"Dug dug dug",
	"Duggy Bros",
	"Sammyni Truckini",
	"Rosey and Teddy",
	"Foxini Lanternini",
	"Sammyni Spookyni",
	"Skelly and Coffy",
	"La Breakfast Combinasion",
	"Gold and Diamond",
	"Rico Dinero",
	"Capitano Americano",
	"Fortunu and Cashuru",
	"Los Sekolahs",
	"Los Hackers",
	"Flying Dutchman",
	"Slushki Huski",
	"Los Admins",
	"Los Chillis",
	"Gorillo Subwoofero",
	"Rubrikiko",
	"Los Amigos",
	"Cooki and Milki",
	"Spooky and Pumpky",
	"Fragrama and Chocrama",
	"Guest 666",
	"Reinito Sleighito",
	"Popcuru and Fizzuru",
	"La Fuse Machine",
	"La Craft Machine",
	"Celestial Pegasus",
	"Rubiko and Kubiko",
	"Gym Bros",
	"Celularcini Viciosini",
	"Globa Steppa",
	"Quackini Snackini",
	"Examen Bros",
	"Pretzo Robo",
	"Fragola La La La",
	"Cloverat Clapat",
	"La Food Combinasion",
	"Tralaledon",
	"Bearito Cabinito",
	"Cerberus",
	"Capitano Moby",
	"Burguro And Fryuro",
	"Garama and Madundung",
	"Jolly Jolly Sahur",
	"Abyssaloco",
	"Pizza and Ranch",
	"Cash or Card",
	"La Secret Combinasion",
}
_G.SHARED_PRIORITY_ITEMS = k
local m = {
	B = {
		{ coord = Vector3.new(-487.921448, 16.850713, -75.768013), facing = "NORTH" },
		{ coord = Vector3.new(-332.379730, 16.850722, -75.762100), facing = "NORTH" },
		{ coord = Vector3.new(-487.134918, 16.850713, -18.094154), facing = "SOUTH" },
		{ coord = Vector3.new(-316.300171, 16.850713, -17.845898), facing = "SOUTH" },
	},
	C = {
		{ coord = Vector3.new(-330.765381, 16.850713, 31.424425), facing = "NORTH" },
		{ coord = Vector3.new(-502.989349, 16.850713, 31.172430), facing = "NORTH" },
		{ coord = Vector3.new(-489.077087, 16.850713, 89.010147), facing = "SOUTH" },
		{ coord = Vector3.new(-330.908936, 16.850713, 88.930145), facing = "SOUTH" },
	},
	D = {
		{ coord = Vector3.new(-331.264893, 16.850713, 138.209167), facing = "NORTH" },
		{ coord = Vector3.new(-487.935181, 16.850713, 138.026321), facing = "NORTH" },
		{ coord = Vector3.new(-487.774933, 16.850713, 195.882538), facing = "SOUTH" },
		{ coord = Vector3.new(-330.799133, 16.850575, 196.022354), facing = "SOUTH" },
	},
}
local n = {
	B = {
		{ coord = Vector3.new(-335.725586, -3.048217, -74.984589), facing = "NORTH" },
		{ coord = Vector3.new(-503.214233, -3.048217, -75.043137), facing = "NORTH" },
		{ coord = Vector3.new(-483.619385, -3.718430, -18.844337), facing = "SOUTH" },
		{ coord = Vector3.new(-316.147095, -3.048218, -18.818844), facing = "SOUTH" },
	},
	C = {
		{ coord = Vector3.new(-335.985413, -3.048218, 32.051426), facing = "NORTH" },
		{ coord = Vector3.new(-503.277008, -3.048217, 31.956175), facing = "NORTH" },
		{ coord = Vector3.new(-483.749390, -3.048218, 88.147003), facing = "SOUTH" },
		{ coord = Vector3.new(-315.793823, -3.048217, 88.163979), facing = "SOUTH" },
	},
	D = {
		{ coord = Vector3.new(-335.476654, -3.048218, 139.001083), facing = "NORTH" },
		{ coord = Vector3.new(-503.710083, -3.048218, 138.989883), facing = "NORTH" },
		{ coord = Vector3.new(-315.654938, -3.048218, 195.302444), facing = "SOUTH" },
		{ coord = Vector3.new(-483.859253, -3.048218, 195.269043), facing = "SOUTH" },
	},
}
local o = 7
local p = { ["La Secret Combinasion"] = true, ["La Jolly Grande"] = true }
local q = 3
local r = {
	[1] = Vector3.new(-476.52, -2, 220.94),
	[2] = Vector3.new(-476.52, -2, 113.77),
	[3] = Vector3.new(-476.52, -2, 6.18),
	[4] = Vector3.new(-476.52, -2, -101.07),
	[5] = Vector3.new(-342.66, -2, 221.45),
	[6] = Vector3.new(-342.66, -2, 113.41),
	[7] = Vector3.new(-342.66, -2, 6.25),
	[8] = Vector3.new(-342.66, -2, -99.73),
}
local s = {
	[1] = Vector3.new(-479.51, 18, 220.94),
	[2] = Vector3.new(-479.51, 18, 113.77),
	[3] = Vector3.new(-479.51, 18, 6.18),
	[4] = Vector3.new(-479.51, 18, -101.07),
	[5] = Vector3.new(-339.48, 18, 221.45),
	[6] = Vector3.new(-339.48, 18, 113.41),
	[7] = Vector3.new(-339.48, 18, 6.25),
	[8] = Vector3.new(-339.48, 18, -99.73),
}
local t = {
	[1] = { minX = -525.25, maxX = -479.75, minY = -10.10, maxY = 43.90, minZ = 196.61, maxZ = 242.11 },
	[2] = { minX = -525.25, maxX = -479.75, minY = -10.10, maxY = 43.90, minZ = 89.61, maxZ = 135.11 },
	[3] = { minX = -525.25, maxX = -479.75, minY = -10.10, maxY = 43.90, minZ = -17.39, maxZ = 28.11 },
	[4] = { minX = -525.25, maxX = -479.75, minY = -10.10, maxY = 43.90, minZ = -124.39, maxZ = -78.89 },
	[5] = { minX = -339.44, maxX = -293.94, minY = -10.10, maxY = 43.90, minZ = 199.11, maxZ = 244.61 },
	[6] = { minX = -339.44, maxX = -293.94, minY = -10.10, maxY = 43.90, minZ = 92.11, maxZ = 137.61 },
	[7] = { minX = -339.44, maxX = -293.94, minY = -10.10, maxY = 43.90, minZ = -14.89, maxZ = 30.61 },
	[8] = { minX = -339.44, maxX = -293.94, minY = -10.10, maxY = 43.90, minZ = -121.89, maxZ = -76.39 },
}
local u = 8
local v = 4
local function w(a, b, c)
	local c = t[c]
	local d, e = c.minX - u, c.maxX + u
	local c, f = c.minZ - u, c.maxZ + u
	local b, g = b.X - a.X, b.Z - a.Z
	local h, i = 0, 1
	local function j(a, b)
		if a > -1e-12 and a < 1e-12 then
			return b >= 0
		end
		local b = b / a
		if a < 0 then
			if b > i then
				return false
			end
			if b > h then
				h = b
			end
		else
			if b < h then
				return false
			end
			if b < i then
				i = b
			end
		end
		return true
	end
	if not j(-b, a.X - d) then
		return false
	end
	if not j(b, e - a.X) then
		return false
	end
	if not j(-g, a.Z - c) then
		return false
	end
	if not j(g, f - a.Z) then
		return false
	end
	return true
end
local x = -3.048217
local y = 16.850713
local z = -410
local A = 8
local B = 45
local function C(a)
	local b, c = 1, math.huge
	for d = 1, 8 do
		local e = r[d]
		local a = (a.X - e.X) ^ 2 + (a.Z - e.Z) ^ 2
		if a < c then
			c = a
			b = d
		end
	end
	return b
end
local D = {
	{ minX = -450.30, maxX = -435.20, minY = -11.40, maxY = 2.70, minZ = 29.05, maxZ = 51.30 },
	{ minX = -445.66, maxX = -434.56, minY = -10.12, maxY = 3.80, minZ = 54.67, maxZ = 67.69 },
	{ minX = -385.76, maxX = -367.76, minY = -10.00, maxY = 5.84, minZ = 56.26, maxZ = 81.26 },
	{ minX = -443.55, maxX = -434.52, minY = -11.40, maxY = 6.42, minZ = 70.83, maxZ = 87.11 },
	{ minX = -440.83, maxX = -438.98, minY = -9.50, maxY = -1.98, minZ = 36.37, maxZ = 43.65 },
	{ minX = -386.35, maxX = -371.25, minY = -11.40, maxY = 2.70, minZ = 29.10, maxZ = 51.35 },
}
local function E(a, b)
	local function c(a)
		for b = 1, #D do
			local b = D[b]
			if
				a.X >= b.minX - v
				and a.X <= b.maxX + v
				and a.Y >= b.minY
				and a.Y <= b.maxY
				and a.Z >= b.minZ - v
				and a.Z <= b.maxZ + v
			then
				return true
			end
		end
		return false
	end
	local d = (b - a).Magnitude
	if d < 0.05 then
		return c(a)
	end
	local d = math.max(6, math.floor(d / 3))
	for e = 0, d do
		if c(a + (b - a) * (e / d)) then
			return true
		end
	end
	return false
end
local function F(a, b, c, d)
	if E(a, b) then
		return false
	end
	for e = 1, 8 do
		if e ~= c and e ~= d and w(a, b, e) then
			return false
		end
	end
	return true
end
local function G(a)
	local b, c = 0, a[1]
	for d = 2, #a do
		b = b + (a[d] - c).Magnitude
		c = a[d]
	end
	return b
end
local function H(a)
	for b = 1, 8 do
		local c = t[b]
		if a.X >= c.minX and a.X <= c.maxX and a.Z >= c.minZ and a.Z <= c.maxZ then
			return b
		end
	end
	local b, c = nil, math.huge
	for d = 1, 8 do
		local e = r[d]
		local a = (a.X - e.X) ^ 2 + (a.Z - e.Z) ^ 2
		if a < c then
			c = a
			b = d
		end
	end
	if c > 90 * 90 then
		return nil
	end
	return b
end
local function I(a, b, c, d)
	if c == d then
		return false
	end
	local c = t[c]
	return a >= (c.minX - u) and a <= (c.maxX + u) and b >= (c.minZ - u) and b <= (c.maxZ + u)
end
local function J(a, b, c, d)
	for e = 1, 8 do
		if e ~= c and e ~= d and w(a, b, e) then
			return true
		end
	end
	return false
end
local function w(a, b, c)
	if not c then
		c = C(b)
	end
	if (b - a).Magnitude < 6 then
		return true
	end
	if c and I(a.X, a.Z, c, nil) then
		return false
	end
	if J(a, b, nil, c) then
		return false
	end
	if (b - a).Magnitude >= 6 and E(a, b) then
		return false
	end
	return true
end
local I = 4
local J, K = -540, -150
local L = 67
local M = 105
local N = table.create(L * M, false)
local O = {}
for a = 1, 8 do
	O[a] = table.create(L * M, false)
end
do
	local a = v
	for b = 0, M - 1 do
		local c = K + b * I
		local d = c + I
		for e = 0, L - 1 do
			local f = J + e * I
			local g = f + I
			local b = b * L + e + 1
			for e = 1, #D do
				local e = D[e]
				if g > (e.minX - a) and f < (e.maxX + a) and d > (e.minZ - a) and c < (e.maxZ + a) then
					N[b] = true
					break
				end
			end
			for a = 1, 8 do
				local e = t[a]
				local h = u
				if g > (e.minX - h) and f < (e.maxX + h) and d > (e.minZ - h) and c < (e.maxZ + h) then
					O[a][b] = true
				end
			end
		end
	end
end
local function P(a, b, c, d)
	if a < 0 or b < 0 or a >= L or b >= M then
		return false
	end
	local a = b * L + a + 1
	if N[a] then
		return false
	end
	for b = 1, 8 do
		if b ~= c and b ~= d and O[b][a] then
			return false
		end
	end
	return true
end
local function O(a, b, c, d)
	if P(a, b, c, d) then
		return a, b
	end
	for e = 1, 12 do
		for f = -e, e do
			for g = -e, e do
				if math.abs(g) == e or math.abs(f) == e then
					local a, b = a + g, b + f
					if P(a, b, c, d) then
						return a, b
					end
				end
			end
		end
	end
	return nil
end
local function Q(a)
	if not a or #a < 2 then
		return math.huge
	end
	return G(a)
end
local function G(a, b, c, d)
	if not a or #a < 3 then
		return a
	end
	local e = { a[1] }
	local f = 1
	while f < #a do
		local g = f + 1
		for e = f + 2, #a do
			local f = Vector3.new(a[f].X, b, a[f].Z)
			local a = Vector3.new(a[e].X, b, a[e].Z)
			if F(f, a, c, d) then
				g = e
			end
		end
		e[#e + 1] = a[g]
		f = g
	end
	if #e >= 3 then
		local a = { e[1] }
		for b = 2, #e - 1 do
			local b, c, d = e[b - 1], e[b], e[b + 1]
			local b, d = c - b, d - c
			if not (b.Magnitude > 0.5 and d.Magnitude > 0.5 and b.Unit:Dot(d.Unit) >= 0.995) then
				if (c - a[#a]).Magnitude > 0.5 then
					a[#a + 1] = c
				end
			end
		end
		local b = e[#e]
		if (b - a[#a]).Magnitude > 0.5 then
			a[#a + 1] = b
		end
		e = a
	end
	return e
end
local function R(a, b, c, d, e)
	local f = math.floor((a.X - J) / I)
	local g = math.floor((a.Z - K) / I)
	local h = math.floor((b.X - J) / I)
	local i = math.floor((b.Z - K) / I)
	f, g = O(f, g, d, e)
	h, i = O(h, i, d, e)
	if not f or not h then
		return nil
	end
	local j = g * L + f + 1
	local k = i * L + h + 1
	local function l(a, b)
		local a, b = math.abs(a - h), math.abs(b - i)
		local c = a < b and a or b
		return (a + b - c) + c * 1.41421356
	end
	local h = {}
	local i = {}
	local m = {}
	local n, o = {}, {}
	local function p(a, b)
		local c = #n + 1
		n[c], o[c] = a, b
		while c > 1 do
			local a = math.floor(c * 0.5)
			if n[a] <= n[c] then
				break
			end
			n[a], n[c] = n[c], n[a]
			o[a], o[c] = o[c], o[a]
			c = a
		end
	end
	local function q()
		local a = #n
		if a == 0 then
			return nil
		end
		local b = o[1]
		n[1], o[1] = n[a], o[a]
		n[a], o[a] = nil, nil
		local c = 1
		a = a - 1
		while true do
			local b, d, e = c * 2, c * 2 + 1, c
			if b <= a and n[b] < n[e] then
				e = b
			end
			if d <= a and n[d] < n[e] then
				e = d
			end
			if e == c then
				break
			end
			n[c], n[e] = n[e], n[c]
			o[c], o[e] = o[e], o[c]
			c = e
		end
		return b
	end
	h[j] = 0
	p(l(f, g), j)
	local f = false
	local g = 0
	while #n > 0 do
		local a = q()
		if m[a] then
			continue
		end
		m[a] = true
		if a == k then
			f = true
			break
		end
		g += 1
		if g > 8000 then
			break
		end
		local b = a - 1
		local b, c = b % L, math.floor(b / L)
		for f = -1, 1 do
			for g = -1, 1 do
				if g == 0 and f == 0 then
					continue
				end
				local j, k = b + g, c + f
				if not P(j, k, d, e) then
					continue
				end
				if g ~= 0 and f ~= 0 then
					if not P(b + g, c, d, e) then
						continue
					end
					if not P(b, c + f, d, e) then
						continue
					end
				end
				local b = k * L + j + 1
				if m[b] then
					continue
				end
				local c = (g ~= 0 and f ~= 0) and 1.41421356 or 1
				local c = (h[a] or 1e9) + c
				if c < (h[b] or 1e9) then
					h[b] = c
					i[b] = a
					p(c + l(j, k), b)
				end
			end
		end
	end
	if not f then
		return nil
	end
	local f = {}
	local g = k
	while g do
		f[#f + 1] = g
		g = i[g]
	end
	local g = {}
	for a = #f, 1, -1 do
		local a = f[a] - 1
		local a, b = a % L, math.floor(a / L)
		g[#g + 1] = Vector3.new(J + (a + 0.5) * I, c, K + (b + 0.5) * I)
	end
	if #g == 0 then
		return nil
	end
	g[1] = Vector3.new(a.X, c, a.Z)
	g[#g] = Vector3.new(b.X, c, b.Z)
	return G(g, c, d, e)
end
local function O(a, b, c, d, e)
	local f = Vector3.new(a.X, c, a.Z)
	local g = Vector3.new(b.X, c, b.Z)
	if (f - g).Magnitude < 0.5 then
		return { f, g }
	end
	if F(f, g, d, e) then
		return { f, g }
	end
	local h = {}
	local i = u
	for a = 1, 8 do
		if a ~= d and a ~= e then
			local a = t[a]
			h[#h + 1] = { minX = a.minX - i, maxX = a.maxX + i, minZ = a.minZ - i, maxZ = a.maxZ + i }
		end
	end
	local i = v
	for a = 1, #D do
		local a = D[a]
		h[#h + 1] = { minX = a.minX - i, maxX = a.maxX + i, minZ = a.minZ - i, maxZ = a.maxZ + i }
	end
	local function i(a, b)
		for c = 1, #h do
			local c = h[c]
			if a >= c.minX and a <= c.maxX and b >= c.minZ and b <= c.maxZ then
				return true
			end
		end
		return false
	end
	local j = { a.X, b.X }
	local a = { a.Z, b.Z }
	local b = 0.45
	for c = 1, #h do
		local c = h[c]
		local d = { c.minX - b, c.maxX + b, c.maxX + b, c.minX - b }
		local b = { c.minZ - b, c.minZ - b, c.maxZ + b, c.maxZ + b }
		for c = 1, 4 do
			if not i(d[c], b[c]) then
				j[#j + 1] = d[c]
				a[#a + 1] = b[c]
			end
		end
	end
	local b = #j
	if b < 2 then
		return nil
	end
	local h = 1e18
	local i = table.create(b, h)
	local k = table.create(b, 0)
	local l = table.create(b, false)
	i[1] = 0
	for f = 1, b do
		local f, g = 0, h
		for a = 1, b do
			if not l[a] and i[a] < g then
				g = i[a]
				f = a
			end
		end
		if f == 0 then
			break
		end
		l[f] = true
		if f == 2 then
			break
		end
		local g = Vector3.new(j[f], c, a[f])
		for b = 1, b do
			if l[b] or b == f then
				continue
			end
			local h, l = j[b] - j[f], a[b] - a[f]
			local h = math.sqrt(h * h + l * l)
			if h < 0.05 or i[f] + h >= i[b] then
				continue
			end
			local a = Vector3.new(j[b], c, a[b])
			if F(g, a, d, e) then
				i[b] = i[f] + h
				k[b] = f
			end
		end
	end
	if i[2] >= h * 0.5 or k[2] == 0 then
		return nil
	end
	local h = { 2 }
	local i = 2
	local l = 0
	while i ~= 1 do
		i = k[i]
		if i == 0 then
			return nil
		end
		h[#h + 1] = i
		l += 1
		if l > b then
			return nil
		end
	end
	local b = {}
	for d = #h, 1, -1 do
		local d = h[d]
		b[#b + 1] = Vector3.new(j[d], c, a[d])
	end
	b[1] = f
	b[#b] = g
	return G(b, c, d, e)
end
local function t(a, b, c)
	local c = a.Y
	local d, e = H(a), H(b)
	if not e then
		e = C(b)
	end
	local f
	local g = E(a, b)
	if w(a, b, e) and not g then
		f = { b }
	else
		local g, h = nil, math.huge
		local function i(a, c)
			if not a or #a < 1 then
				return
			end
			local c = {}
			for b = 1, #a do
				c[b] = a[b]
			end
			if (c[#c] - b).Magnitude > 0.5 then
				c[#c + 1] = b
			end
			local a = Q(c)
			if a < h then
				g, h = c, a
			end
		end
		i(O(a, b, c, d, e), "short")
		if not g then
			i(R(a, b, c, d, e), "astar")
		end
		if g then
			f = g
		else
			f = { b }
		end
	end
	return f
end
local t = (function()
	local b = game:GetService("PathfindingService")
	local c = { Vector3.new(1, 0, 0), Vector3.new(-1, 0, 0), Vector3.new(0, 0, 1), Vector3.new(0, 0, -1) }
	local d = { ["structure base home"] = true, Wall = true, Floor = true, Roof = true }
	local e = {
		DeliveryHitbox = true,
		StealHitbox = true,
		LaserHitbox = true,
		AnimalTarget = true,
		Multiplier = true,
		Laser = true,
		Hitbox = true,
		Spawn = true,
		MainRoot = true,
		SecondFloor = true,
		ThirdFloor = true,
		Slope = true,
	}
	local f, g, h = 16, 4, 6
	local i = {}
	local function j()
		local b = {}
		for a, a in ipairs(a:GetPlayers()) do
			if a.Character then
				b[#b + 1] = a.Character
			end
		end
		for a, a in ipairs(workspace:GetChildren()) do
			local c = a.Name
			if string.sub(c, -6) == "_Clone" or c == "ElsLandPlatform" or c == "ElsPickupPlatform" then
				b[#b + 1] = a
			end
		end
		i = b
	end
	local function a(a)
		if not a then
			return false
		end
		if e[a.Name] then
			return false
		end
		if a.CanCollide then
			return true
		end
		local b = a.Parent
		if b and (b.Name == "ObstacleVolumes" or b.Name == "ObstacleVolume") then
			return false
		end
		if d[a.Name] then
			return true
		end
		local a = a.Size
		return a ~= nil and math.max(a.X * a.Y, a.X * a.Z, a.Y * a.Z) > 150
	end
	local function k(a)
		if not a then
			return false
		end
		if e[a.Name] then
			return false
		end
		if a.CanCollide then
			return true
		end
		local b = a.Parent
		if b and (b.Name == "ObstacleVolumes" or b.Name == "ObstacleVolume") then
			return false
		end
		if d[a.Name] then
			return true
		end
		local a = a.Size
		return a ~= nil and math.max(a.X * a.Y, a.X * a.Z, a.Y * a.Z) > 30
	end
	local function d(b, c, d)
		d = d or a
		local a = RaycastParams.new()
		a.FilterType = Enum.RaycastFilterType.Exclude
		a.IgnoreWater = true
		local e = table.clone(i)
		local b = b
		for f = 1, 16 do
			a.FilterDescendantsInstances = e
			local c = c - b
			if c.Magnitude < 0.05 then
				return nil
			end
			local a = workspace:Raycast(b, c, a)
			if not a then
				return nil
			end
			if d(a.Instance) then
				return a
			end
			e[#e + 1] = a.Instance
			b = a.Position + c.Unit * 0.3
		end
		return nil
	end
	local function e(a, b)
		return d(a, b) == nil
	end
	local function l(a, b, c)
		local b = d(a, a + b.Unit * c)
		if not b then
			return c
		end
		return (b.Position - a).Magnitude
	end
	local function l(a)
		local b, c = 0, a[1]
		for d = 2, #a do
			b += (a[d] - c).Magnitude
			c = a[d]
		end
		return b
	end
	local function m(a, b)
		return d(a, b, k) == nil
	end
	local n
	local function o(a, b)
		local c = RaycastParams.new()
		c.FilterType = Enum.RaycastFilterType.Exclude
		c.IgnoreWater = true
		local d = table.clone(i)
		local a = a
		for e = 1, 24 do
			c.FilterDescendantsInstances = d
			local b = b - a
			if b.Magnitude < 0.05 then
				return false
			end
			local e
			local c = pcall(function()
				e = workspace:Spherecast(a, g, b, c)
			end)
			if not c then
				n = false
				return nil
			end
			if not e then
				return false
			end
			if k(e.Instance) then
				return true
			end
			d[#d + 1] = e.Instance
			local c = (e.Distance or 0) - 0.05
			if c > 0 then
				a = a + b.Unit * math.min(c, b.Magnitude)
			end
		end
		return true
	end
	local function g(a, b, c, d)
		if n == nil then
			n = pcall(function()
				workspace:Spherecast(Vector3.new(0, 10000, 0), 1, Vector3.new(0, -1, 0), RaycastParams.new())
			end)
		end
		if not n then
			return nil
		end
		local e = b - a
		local f = e.Magnitude
		if f < 0.1 then
			return false
		end
		local e = e / f
		local a = a + e * math.min(c or h, f * 0.4)
		local b = b - e * math.min(d or h, f * 0.4)
		local c = o(a, b)
		if c == nil then
			return nil
		end
		if c then
			return true
		end
		return o(b, a)
	end
	local function n(a, b, c, d)
		if not e(a, b) then
			return false
		end
		local c = g(a, b, c, d)
		if c ~= nil then
			return not c
		end
		local c = Vector3.new(b.X - a.X, 0, b.Z - a.Z)
		if c.Magnitude < 0.1 then
			local c, d = Vector3.new(f, 0, 0), Vector3.new(0, 0, f)
			return m(a + c, b + c) and m(a - c, b - c) and m(a + d, b + d) and m(a - d, b - d)
		end
		local c = Vector3.new(-c.Z, 0, c.X).Unit * f
		local d = Vector3.new(0, f, 0)
		return m(a + c, b + c) and m(a - c, b - c) and m(a + d, b + d) and m(a - d, b - d)
	end
	local function f(a)
		if #a <= 2 then
			return a
		end
		local b = { a[1] }
		local c, d = 1, #a
		while c < d do
			local e = d
			while e > c + 1 do
				if n(b[#b], a[e], c == 1 and h or 0, e == d and h or 0) then
					break
				end
				e -= 1
			end
			b[#b + 1] = a[e]
			c = e
		end
		return b
	end
	local function g(b)
		if #b <= 2 then
			return b
		end
		local f, g = 8, 12
		local h = { b[1] }
		for i = 2, #b - 1 do
			local b = b[i]
			local i = Vector3.zero
			for c, c in ipairs(c) do
				local a = d(b, b + c * f, a)
				if a then
					local a = (a.Position - b).Magnitude
					if a < f then
						i = i - c * (f - a)
					end
				end
			end
			local a = d(b, b + Vector3.new(0, f, 0), a)
			if a then
				local a = (a.Position - b).Magnitude
				if a < 4 then
					i = i + Vector3.new(0, -(4 - a), 0)
				end
			end
			if i.Magnitude > 0.1 then
				if i.Magnitude > g then
					i = i.Unit * g
				end
				local a = b + i
				h[#h + 1] = e(h[#h], a) and a or b
			else
				h[#h + 1] = b
			end
		end
		h[#h + 1] = b[#b]
		return h
	end
	local a
	do
		local b, c = math.floor, math.sqrt
		local d = OverlapParams.new()
		d.FilterType = Enum.RaycastFilterType.Exclude
		d.RespectCanCollide = true
		local e = RaycastParams.new()
		e.FilterType = Enum.RaycastFilterType.Exclude
		e.RespectCanCollide = true
		e.IgnoreWater = true
		local f
		local g, h, j = 0, 0, 0
		local k, l, m = 4, 2.5, 5
		local n, o, p = {}, "", 0
		local q, r, s = 0, 0, 0
		local function t(a, b, c)
			local d = k * 0.5
			return Vector3.new(f.X + a * k + d, f.Y + b * k + d, f.Z + c * k + d)
		end
		local function u(a, b, c)
			return a + b * 1024 + c * 1048576
		end
		local function v(a, b, c)
			return (a + q + 8192) + (b + r + 8192) * 16384 + (c + s + 8192) * 268435456
		end
		local function w(a, b, c)
			if a < 0 or b < 0 or c < 0 or a >= g or b >= h or c >= j then
				return true
			end
			local e = v(a, b, c)
			local g = n[e]
			if g ~= nil then
				return g
			end
			local g = k * 0.5
			local a, b, c = f.X + a * k + g, f.Y + b * k + g, f.Z + c * k + g
			local f = k + l
			local h = m > k and m or k
			local b = b - g + h * 0.5
			local a = #workspace:GetPartBoundsInBox(CFrame.new(a, b, c), Vector3.new(f, h, f), d) > 0
			n[e] = a
			return a
		end
		local function v(a, c, f, g, h)
			local c = c - a
			local i = c.Magnitude
			if i < 0.05 then
				return true
			end
			if workspace:Raycast(a, c, e) then
				return false
			end
			local f = f > 1 and f or 1
			if workspace:Blockcast(CFrame.new(a), Vector3.new(f * 2, g, f * 2), c, e) ~= nil then
				return false
			end
			local b = b(i)
			if h ~= false and b >= 2 then
				local c = c / b
				local e = Vector3.new(f * 2, 3, f * 2)
				for b = 1, b - 1 do
					if #workspace:GetPartBoundsInBox(CFrame.new(a + c * b), e, d) > 0 then
						return false
					end
				end
			end
			return true
		end
		local x = {}
		for a = -1, 1 do
			for b = -1, 1 do
				for d = -1, 1 do
					if a ~= 0 or b ~= 0 or d ~= 0 then
						local e = (a ~= 0 and 1 or 0) + (b ~= 0 and 1 or 0) + (d ~= 0 and 1 or 0)
						x[#x + 1] = { a, b, d, c(a * a + b * b + d * d), e, a + b * 1024 + d * 1048576 }
					end
				end
			end
		end
		local function y(a, b, c, d)
			if d[5] < 2 then
				return true
			end
			if d[1] ~= 0 and w(a + d[1], b, c) then
				return false
			end
			if d[2] ~= 0 and w(a, b + d[2], c) then
				return false
			end
			if d[3] ~= 0 and w(a, b, c + d[3]) then
				return false
			end
			return true
		end
		local function z(a, b, c, d)
			if not w(b, c, d) then
				return b, c, d
			end
			for e = 1, 16 do
				for f = -e, e do
					for g = -e, e do
						for h = -e, e do
							if math.max(math.abs(f), math.abs(g), math.abs(h)) == e then
								local b, c, d = b + f, c + g, d + h
								if not w(b, c, d) and (t(b, c, d) - a).Magnitude <= 8 then
									return b, c, d
								end
							end
						end
					end
				end
			end
			return b, c, d
		end
		local function A(a, b, c, d)
			if not w(b, c, d) then
				return b, c, d
			end
			for f = 1, 16 do
				for g = -f, f do
					for h = -f, f do
						for i = -f, f do
							if math.max(math.abs(g), math.abs(h), math.abs(i)) == f then
								local b, c, d = b + g, c + h, d + i
								if not w(b, c, d) and not workspace:Raycast(a, t(b, c, d) - a, e) then
									return b, c, d
								end
							end
						end
					end
				end
			end
			return b, c, d
		end
		local function B(a, c, d)
			local e = #a + 1
			a[e] = { c, d }
			while e > 1 do
				local b = b(e * 0.5)
				if a[b][1] <= a[e][1] then
					break
				end
				a[b], a[e] = a[e], a[b]
				e = b
			end
		end
		local function C(a)
			local b = #a
			if b == 0 then
				return nil
			end
			local c = a[1]
			a[1] = a[b]
			a[b] = nil
			b -= 1
			local d = 1
			while true do
				local c, e, f = d + d, d + d + 1, d
				if c <= b and a[c][1] < a[f][1] then
					f = c
				end
				if e <= b and a[e][1] < a[f][1] then
					f = e
				end
				if f == d then
					break
				end
				a[d], a[f] = a[f], a[d]
				d = f
			end
			return c[2]
		end
		local D = 2.5
		local function E(a, b, d, e)
			local a, d, f = A(d, a.x, a.y, a.z)
			local b, e, g = z(e, b.x, b.y, b.z)
			local h = u(b, e, g)
			local i = u(a, d, f)
			local a = { [i] = { x = a, y = d, z = f, g = 0, parent = nil } }
			local d = {}
			local f = {}
			B(f, 0, i)
			local function i(a, d, f)
				local a, b, d = a - b, d - e, f - g
				return c(a * a + b * b + d * d)
			end
			local b = 0
			while #f > 0 do
				local c = C(f)
				if d[c] then
					continue
				end
				d[c] = true
				b += 1
				if b > 300000 then
					break
				end
				local b = a[c]
				if c == h then
					local c = {}
					local b = b
					while b do
						c[#c + 1] = t(b.x, b.y, b.z)
						b = b.parent and a[b.parent]
					end
					local a = {}
					for b = #c, 1, -1 do
						a[#a + 1] = c[b]
					end
					return a
				end
				local b, e, g, h = b.x, b.y, b.z, b.g
				for j, j in ipairs(x) do
					local k = c + j[6]
					if d[k] then
						continue
					end
					local d, l, m = b + j[1], e + j[2], g + j[3]
					if w(d, l, m) then
						continue
					end
					if not y(b, e, g, j) then
						continue
					end
					local b = h + j[4]
					local e = a[k]
					if not e or b < e.g then
						if e then
							e.g, e.parent, e.x, e.y, e.z = b, c, d, l, m
						else
							a[k] = { x = d, y = l, z = m, g = b, parent = c }
						end
						B(f, b + D * i(d, l, m), k)
					end
				end
			end
			return nil
		end
		local function c(a, b, c)
			if not a or #a < 3 then
				return a
			end
			local d = { a[1] }
			local e = 1
			local f = 2
			while f <= #a do
				if not v(a[e], a[f + 1] or a[f], b, c, false) then
					d[#d + 1] = a[f]
					e = f
				end
				f += 1
			end
			d[#d + 1] = a[#a]
			return d
		end
		a = function(a, t)
			d.FilterDescendantsInstances = i
			e.FilterDescendantsInstances = i
			local d = 40
			local e = k .. "|" .. l .. "|" .. m
			local i = os.clock()
			if e ~= o or i - p > 3 then
				table.clear(n)
				o = e
			end
			p = i
			local e = Vector3.new(math.min(a.X, t.X), math.min(a.Y, t.Y), math.min(a.Z, t.Z)) - Vector3.new(d, d, d)
			local d = Vector3.new(math.max(a.X, t.X), math.max(a.Y, t.Y), math.max(a.Z, t.Z)) + Vector3.new(d, d, d)
			e = Vector3.new(b(e.X / k) * k, b(e.Y / k) * k, b(e.Z / k) * k)
			f = e
			q, r, s = b(e.X / k), b(e.Y / k), b(e.Z / k)
			local d = d - e
			g, h, j = b(d.X / k) + 1, b(d.Y / k) + 1, b(d.Z / k) + 1
			if g * h * j > 200000 then
				return nil
			end
			local d = { x = b((a.X - e.X) / k), y = b((a.Y - e.Y) / k), z = b((a.Z - e.Z) / k) }
			local b = { x = b((t.X - e.X) / k), y = b((t.Y - e.Y) / k), z = b((t.Z - e.Z) / k) }
			local a = E(d, b, a, t)
			if not a then
				return nil
			end
			a = c(a, l, m)
			if not a or #a == 0 then
				return nil
			end
			local b = {}
			for c = 2, #a do
				b[#b + 1] = a[c]
			end
			if #b == 0 or (b[#b] - t).Magnitude > 0.5 then
				b[#b + 1] = t
			end
			return b
		end
	end
	local c = { minX = -458, maxX = -362, minZ = -40, maxZ = 185 }
	local function d(a, b)
		return a >= c.minX and a <= c.maxX and b >= c.minZ and b <= c.maxZ
	end
	local function c(a, b)
		if d(a.X, a.Z) or d(b.X, b.Z) then
			return true
		end
		for c = 1, 10 do
			local c = c / 11
			if d(a.X + (b.X - a.X) * c, a.Z + (b.Z - a.Z) * c) then
				return true
			end
		end
		return false
	end
	local function m(a)
		local b, c = math.huge, nil
		for d = 1, 8 do
			local e = r[d]
			local a = (a.X - e.X) ^ 2 + (a.Z - e.Z) ^ 2
			if a < b then
				b = a
				c = d
			end
		end
		if b > 4900 then
			return nil
		end
		return c
	end
	local o, p, q = 26, 30, 30
	local function s(a, b, c, d)
		for e = 0, 24 do
			local e = e / 24
			local f = a.X + (b.X - a.X) * e
			local a = a.Z + (b.Z - a.Z) * e
			for b = 1, 8 do
				if b ~= c and b ~= d then
					local b = r[b]
					if math.abs(f - b.X) <= o and math.abs(a - b.Z) <= p then
						return true
					end
				end
			end
		end
		return false
	end
	local function o(a, b, c)
		local e, f = m(a), m(b)
		if not s(a, b, e, f) then
			return nil
		end
		local g = r[f or 1].X
		local h = { (g < z) and (g - q) or (g + q) }
		local g = (g < z) and (g + q) or (g - q)
		if not d(g, (a.Z + b.Z) * 0.5) then
			h[#h + 1] = g
		end
		local d, g = math.huge, nil
		for h, h in ipairs(h) do
			local i = Vector3.new(h, c, a.Z)
			local c = Vector3.new(h, c, b.Z)
			if n(a, i) and n(i, c) and n(c, b) and not s(i, c, e, f) then
				local a = (a - i).Magnitude + (i - c).Magnitude + (c - b).Magnitude
				if a < d then
					d = a
					g = { i, c }
				end
			end
		end
		return g
	end
	local function m(a, b)
		local c, e
		for f = 0, 40 do
			local f = f / 40
			if d(a.X + (b.X - a.X) * f, a.Z + (b.Z - a.Z) * f) then
				if not c then
					c = f
				end
				e = f
			end
		end
		return c, e
	end
	local function d(a, b)
		local c = RaycastParams.new()
		c.FilterType = Enum.RaycastFilterType.Exclude
		c.IgnoreWater = true
		c.FilterDescendantsInstances = i
		local d, e
		local f, g = 28, 0.1
		for h = 0, f - 1 do
			local f, h = h / f, (h + 1) / f
			if h > g and f < (1 - g) then
				local a, b = a:Lerp(b, f), a:Lerp(b, h)
				local b = b - a
				if b.Magnitude > 0.05 then
					local a = workspace:Raycast(a, b, c)
					if a and k(a.Instance) then
						if not d then
							d = math.max(f, g)
						end
						e = math.min(h, 1 - g)
					end
				end
			end
		end
		return d, e
	end
	local function i(a, b, c, d)
		local e, f = 10, 0.12
		local c = math.clamp(c or 0.35, 0.08, 0.85)
		local d = math.clamp(d or 0.65, c + 0.04, 0.92)
		local g = math.max(0.04, c - f)
		local f = math.min(0.94, d + f)
		local function h(c, d)
			local e = a:Lerp(b, c)
			return Vector3.new(e.X, a.Y + (b.Y - a.Y) * c + (d or 0), e.Z)
		end
		local a = { a }
		local function i(b)
			if (a[#a] - b).Magnitude > 0.6 then
				a[#a + 1] = b
			end
		end
		i(h(g, 0))
		i(h((g + c) * 0.5, e * 0.5))
		i(h(c, e))
		i(h((c + d) * 0.5, e))
		i(h(d, e))
		i(h((d + f) * 0.5, e * 0.5))
		i(h(f, 0))
		i(b)
		return a
	end
	return function(k, p, q)
		j()
		if n(k, p) then
			return { p }
		end
		if c(k, p) then
			local a, b = m(k, p)
			local c, d = d(k, p)
			if a and c and d and d >= a and c <= (b or 1) then
				local a = math.max(c, a)
				local b = math.min(d, b or d)
				if b - a > 0.02 then
					return i(k, p, a, b)
				end
			end
		end
		local c = k
		local d = o(k, p, k.Y)
		if d and #d > 0 then
			c = d[#d]
		end
		local function i(a)
			if not d or #d == 0 then
				return a
			end
			local b = {}
			for a, a in ipairs(d) do
				b[#b + 1] = a
			end
			for a, a in ipairs(a) do
				b[#b + 1] = a
			end
			return b
		end
		if n(c, p) then
			return i({ p })
		end
		local a, d = pcall(a, c, p)
		if a and d and #d > 0 then
			return i(d)
		end
		local a = q and (p - q * 14) or p
		local d, j = math.huge, nil
		local function k(a)
			if not a or #a < 2 then
				return
			end
			local b = #a
			for c = 1, b - 1 do
				local a, d = a[c], a[c + 1]
				if (a - d).Magnitude > 0.5 then
					if not n(a, d, c == 1 and h or 0, c == b - 1 and h or 0) then
						return
					end
				end
			end
			local a = f(a)
			local b = l(a)
			if b < d then
				j, d = a, b
			end
		end
		local d = Vector3.new(a.X - c.X, 0, a.Z - c.Z)
		if d.Magnitude > 0.1 then
			d = d.Unit
			local b = Vector3.new(-d.Z, 0, d.X)
			local d = (c + a) * 0.5
			for e, e in ipairs({ 14, -14, 24, -24, 38, -38, 56, -56, 76, -76 }) do
				k({ c, d + b * e, a })
				k({ c, c + b * e, a + b * e, a })
			end
		end
		local d
		if not j then
			local e = Vector3.new(a.X, c.Y, a.Z)
			local b = b:CreatePath({
				AgentRadius = 16,
				AgentHeight = 5,
				AgentCanJump = true,
				AgentJumpHeight = 10,
				AgentMaxSlope = 89,
			})
			local f = 5
			local h = { c }
			local e = pcall(function()
				b:ComputeAsync(c, e)
			end)
			if e and b.Status == Enum.PathStatus.Success then
				local a = c
				for b, b in ipairs(b:GetWaypoints()) do
					if (b.Position - a).Magnitude >= 8 then
						h[#h + 1] = b.Position + Vector3.new(0, f, 0)
						a = b.Position
					end
				end
			end
			h[#h + 1] = a + Vector3.new(0, f, 0)
			h = g(h)
			d = h
			k(h)
		end
		local a = j
		if not a and e(c, p) then
			a = { p }
		end
		if not a and d then
			a = f(d)
		end
		if not a then
			a = t(c, p, q)
		end
		if (a[#a] - p).Magnitude > 0.5 then
			a[#a + 1] = p
		end
		return i(a)
	end
end)()
local u = OverlapParams.new()
u.FilterType = Enum.RaycastFilterType.Exclude
local w, E, F = "idle", 0, {}
local function G(a)
	u.FilterDescendantsInstances = { a.Parent }
	local a, b = pcall(function()
		return workspace:GetPartBoundsInRadius(a.Position, 3.5, u)
	end)
	if not a then
		return "?"
	end
	local a, c = {}, {}
	for b, b in ipairs(b) do
		local d = b.Name
		local e = b.Parent and b.Parent.Name or ""
		local d = e .. "/" .. d
		if not a[d] and #c < 6 then
			a[d] = true
			c[#c + 1] = d .. (b.CanCollide and "" or "(nc)")
		end
	end
	return #c > 0 and table.concat(c, ", ") or "-"
end
local function u(a, b)
	local c, d = a.Position, a.AssemblyLinearVelocity
	return string.format(
		"pos(%.1f,%.1f,%.1f) vel %.0f hp %.0f %s anch=%s | near: %s",
		c.X,
		c.Y,
		c.Z,
		d.Magnitude,
		b and b.Health or -1,
		b and b:GetState().Name or "?",
		tostring(a.Anchored),
		G(a)
	)
end
local function G(a, b)
	w = a
	E = math.max(E, os.clock() + (b or 3))
	local b = f.Character
	local c = b and b:FindFirstChild("HumanoidRootPart")
	local b = b and b:FindFirstChildOfClass("Humanoid")
	if c then
		l("== %s  %s", a, u(c, b))
	end
end
local function H()
	for a, a in ipairs(F) do
		pcall(function()
			a:Disconnect()
		end)
	end
	F = {}
	local a = f.Character
	local b = a and a:FindFirstChild("HumanoidRootPart")
	local c = a and a:FindFirstChildOfClass("Humanoid")
	if not (b and c) then
		return
	end
	local d = c.Health
	F[#F + 1] = c.HealthChanged:Connect(function(a)
		if a < d then
			l("!! HP %.0f -> %.0f [%s]  %s", d, a, w, u(b, c))
		end
		d = a
	end)
	F[#F + 1] = c.Died:Connect(function()
		l("XX DIED during [%s]  %s", w, u(b, c))
	end)
	F[#F + 1] = a:GetAttributeChangedSignal("SpeedAllowance"):Connect(function()
		l("$$ SpeedAllowance -> %s [%s]  %s", tostring(a:GetAttribute("SpeedAllowance")), w, u(b, c))
	end)
	F[#F + 1] = c.StateChanged:Connect(function(a, a)
		if os.clock() < E then
			l("   state -> %s [%s]", a.Name, w)
		end
	end)
	task.spawn(function()
		while b.Parent and os.clock() < E do
			l("   %s  %s", w, u(b, c))
			task.wait(0.1)
		end
	end)
end
local function u(a)
	local b, c = f.Character, f:FindFirstChild("Backpack")
	local a = (b and b:FindFirstChild(a)) or (c and c:FindFirstChild(a))
	return (a and a:IsA("Tool")) and a or nil
end
local function w(a)
	local b = f.Character
	local c = b and b:FindFirstChildOfClass("Humanoid")
	if a and c and a.Parent ~= b then
		pcall(function()
			c:EquipTool(a)
		end)
	end
end
local function F()
	for a, a in ipairs(j) do
		local a = u(a)
		if a then
			return a
		end
	end
end
local function O()
	local a = f.Character
	if not a then
		return false
	end
	for b, b in ipairs(j) do
		if a:FindFirstChild(b) then
			return true
		end
	end
	return false
end
local P, Q
pcall(function()
	b.PreSimulation:Connect(function(a)
		if P then
			P(a)
		end
	end)
end)
b.Heartbeat:Connect(function(a)
	if Q then
		Q(a)
	end
end)
local function R(a)
	a.AssemblyLinearVelocity = Vector3.zero
	a.AssemblyAngularVelocity = Vector3.zero
end
local function S(a, c, d)
	if not a or not a.Parent or #c == 0 then
		return
	end
	local e = 8
	local h = c[#c]
	local d = math.min(d, i)
	do
		local a, b = pcall(f.GetNetworkPing, f)
		local a = (a and type(b) == "number") and b * 1000 or 0
		local a = a <= 120 and 1
			or a <= 200 and 1 - 0.1 * (a - 120) / 80
			or a < 500 and 0.9 - 0.4 * (a - 200) / 300
			or 0.5
		d = d * a
	end
	a.Anchored = false
	w(F())
	local i = a.Parent
	local j = i and i:FindFirstChildOfClass("Humanoid")
	if j then
		pcall(function()
			j.PlatformStand = false
			j.Sit = false
			j:SetStateEnabled(Enum.HumanoidStateType.Landed, false)
			j:ChangeState(Enum.HumanoidStateType.Jumping)
		end)
	end
	local k = { a.Position }
	for a = 1, #c do
		if (c[a] - k[#k]).Magnitude > 0.25 then
			k[#k + 1] = c[a]
		end
	end
	local c = #k
	local m = c < 2
	local n = 2
	local o = Vector3.zero
	local p = math.max(16, (j and j.WalkSpeed or 16)) * 0.9
	local q, r = nil, 0
	local s, t = nil, 0
	local function u()
		local a = i and i:GetAttribute("SpeedAllowance")
		if type(a) == "number" and a > 0 then
			s, t = a, os.clock()
		elseif s and os.clock() - t < math.min(0.25, f:GetNetworkPing() * 2 + 0.06) then
			a = s
		end
		local b = p
		if type(a) == "number" and a > 0 then
			b = g.SAGov and a * (tonumber(g.SAMult) or 1.7) or d
		end
		b = math.min(d, b)
		if b ~= q and r < 6 then
			r += 1
			l("fly: speed %.0f (SpeedAllowance %s)", b, tostring(a))
		end
		q = b
		return b
	end
	local function f()
		if m then
			return
		end
		m = true
		P, Q = nil, nil
	end
	pcall(function()
		a.CanCollide = false
	end)
	local function g()
		if n > c then
			f()
			return
		end
		local b = h - a.Position
		if b.Magnitude < e then
			f()
			return
		end
		if n >= c and o.Magnitude > 10 and o.Unit:Dot(b) <= 0 then
			f()
			return
		end
		local b, d = k[n - 1], k[n]
		local g = d - b
		if g.Magnitude < 0.05 then
			n += 1
			return
		end
		local h = g.Unit
		local b = (a.Position - b):Dot(h)
		local d = d - a.Position
		if n >= c then
			if d.Magnitude < e or h:Dot(d) <= 0 then
				f()
				return
			end
			h = d.Unit
		elseif b >= g.Magnitude or h:Dot(d) <= 0 then
			n += 1
			if n > c then
				f()
				return
			end
			local a = k[n] - a.Position
			if a.Magnitude > 0.05 then
				h = a.Unit
			end
		end
		o = h * u()
		a.AssemblyLinearVelocity = o
		a.AssemblyAngularVelocity = Vector3.zero
	end
	if not m then
		P = function()
			if m or not a.Parent then
				f()
				return
			end
			if not pcall(g) then
				f()
			end
		end
		Q = function()
			if m or not a.Parent then
				return
			end
			if not O() then
				w(F())
			end
		end
	end
	local e = 0
	for a = 2, c do
		e += (k[a] - k[a - 1]).Magnitude
	end
	local c = e / math.max(math.min(d, p), 1) + 3
	local d = os.clock()
	while not m and os.clock() - d < c do
		b.Heartbeat:Wait()
	end
	f()
	if a.Parent then
		pcall(function()
			a.CanCollide = true
		end)
		if (a.Position - h).Magnitude <= 12 then
			a.CFrame = CFrame.new(h)
		end
		R(a)
	end
	if j and j.Parent then
		pcall(function()
			j:SetStateEnabled(Enum.HumanoidStateType.Landed, true)
		end)
	end
end
local function P(a, b, c)
	local d = b and s[a] or r[a]
	local b = b and y or x
	local c = math.clamp(c - d.Z, -A, A) + d.Z
	local b = Vector3.new(d.X, b, c)
	local a = (a <= 4) and Vector3.new(-1, 0, 0) or Vector3.new(1, 0, 0)
	return b, a
end
local function s(a, b)
	local c = r[b]
	local b = b <= 4
	local d = {}
	for a, a in pairs(a) do
		for a, a in ipairs(a) do
			if ((a.coord.X < z) == b) and math.abs(a.coord.Z - c.Z) < B then
				d[#d + 1] = a
			end
		end
	end
	return d
end
local function r(a, b, c)
	local d = b.Y
	if p[c] then
		d = b.Y - q
	end
	local c = d > o and m or n
	local d = (c == m)
	local b = C(b)
	local a, d = P(b, d, a.Z)
	local a = { { coord = a, face = d } }
	for b, b in ipairs(s(c, b)) do
		local c = b.facing == "NORTH" and Vector3.new(0, 0, -1) or Vector3.new(0, 0, 1)
		a[#a + 1] = { coord = b.coord, face = c }
	end
	return a
end
local function m(a, b, c)
	local b = r(a, b, c)
	local c, d = b[1].coord, b[1].face
	local e = (a - c).Magnitude
	for f = 2, #b do
		local a = (a - b[f].coord).Magnitude
		if a < e then
			e = a
			c = b[f].coord
			d = b[f].face
		end
	end
	return c, d
end
local n = {
	Floor = true,
	Spawn = true,
	MainRoot = true,
	AnimalTarget = true,
	Multiplier = true,
	DeliveryHitbox = true,
	StealHitbox = true,
	SecondFloor = true,
	ThirdFloor = true,
	Slope = true,
	Roof = true,
	ElsLandPlatform = true,
	__HITBOX = true,
}
local o = { 0, 5, -5, 14, -14 }
local p = RaycastParams.new()
p.IgnoreWater = true
p.FilterType = Enum.RaycastFilterType.Exclude
local function q(a, b)
	if not a or not b or b.Magnitude < 0.1 then
		return a, "dest"
	end
	local b = b.Unit
	local c = Vector3.new(-b.Z, 0, b.X)
	p.FilterDescendantsInstances = { f.Character }
	local d, e = nil, "dest"
	local function f(a, b, c, f)
		if b > (f or 16) or a < -2 or a > 28 then
			return
		end
		if d == nil or a < d then
			d = a
			e = c
		end
	end
	local function g(c)
		if not c then
			return
		end
		local d = c.Instance and c.Instance.Name or ""
		if n[d] then
			return
		end
		if math.abs(c.Normal.Y) >= 0.5 then
			return
		end
		local e = (c.Position - a):Dot(b)
		local a = (c.Position - a - b * e).Magnitude
		f(e, a, d, 14)
	end
	for d, d in ipairs(o) do
		local a = a - b * 12 + c * d + Vector3.new(0, 2, 0)
		g(workspace:Raycast(a, b * 40, p))
	end
	if d == nil then
		return a, "dest"
	end
	local b = a + b * d
	b = Vector3.new(b.X, a.Y, b.Z)
	return b, e
end
local function n(a, c)
	local d = a and a.Parent
	local d = d and d:FindFirstChildOfClass("Humanoid")
	local e
	local f = false
	local g
	e = Instance.new("Part")
	e.Name = "ElsLandPlatform"
	e.Size = Vector3.new(14, 1, 14)
	e.Position = Vector3.new(c.X, c.Y - 3.15, c.Z)
	e.Anchored = true
	e.CanCollide = true
	e.Transparency = 1
	e.Parent = workspace
	if d then
		pcall(function()
			d.Sit = false
			d.PlatformStand = false
			d:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
			d:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
			d:SetStateEnabled(Enum.HumanoidStateType.Freefall, false)
			d:ChangeState(Enum.HumanoidStateType.Running)
		end)
	end
	local c = os.clock() + 1.1
	local function h(a)
		if f then
			return
		end
		f = true
		if g then
			g:Disconnect()
			g = nil
		end
		if d and d.Parent then
			pcall(function()
				d:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
				d:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
				d:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			end)
		end
		if a then
			if e and e.Parent then
				e:Destroy()
			end
		else
			task.delay(5, function()
				if e and e.Parent then
					e:Destroy()
				end
			end)
		end
	end
	g = b.Heartbeat:Connect(function()
		if f then
			return
		end
		if os.clock() > c then
			h(false)
			return
		end
		local a = (a and a.Parent) and a or nil
		if a then
			local b = a.AssemblyLinearVelocity
			if b.Y < -2 then
				a.AssemblyLinearVelocity = Vector3.new(b.X, 0, b.Z)
			end
			a.AssemblyAngularVelocity = Vector3.zero
		end
		if d and d.Parent then
			pcall(function()
				d.Sit = false
				local a = d:GetState()
				if
					a == Enum.HumanoidStateType.FallingDown
					or a == Enum.HumanoidStateType.Ragdoll
					or a == Enum.HumanoidStateType.GettingUp
				then
					d:ChangeState(Enum.HumanoidStateType.Running)
				end
			end)
		end
	end)
	return h
end
local function o()
	local a, b = pcall(f.GetNetworkPing, f)
	return (a and type(b) == "number") and b or 0.1
end
local function p()
	return tostring(f.UserId) .. "_Clone"
end
local function r(a, b)
	local a = a and a:FindFirstChild("AnimalPodiums")
	if not a then
		return nil
	end
	local c, d, e = nil, nil, 15
	for a, a in ipairs(a:GetChildren()) do
		local f = a:FindFirstChild("Base")
		local f = f and (f:FindFirstChild("Spawn") or f:FindFirstChildWhichIsA("BasePart"))
		if f and f:IsA("BasePart") and math.abs(f.Position.Y - b.Y) < 8 then
			local b = Vector2.new(f.Position.X - b.X, f.Position.Z - b.Z).Magnitude
			if b < e then
				c, d, e = a, f.Position, b
			end
		end
	end
	return c, d
end
local s
do
	local a = { FlightHold = true, FlightPower = true, FlightSpin = true }
	local function c()
		local a = f:GetAttribute("Stealing")
		if a == nil or a == false then
			local b = f.Character
			a = b and b:GetAttribute("Stealing")
		end
		return a ~= nil and a ~= false
	end
	local function d(a, b)
		local c = RaycastParams.new()
		c.FilterType = Enum.RaycastFilterType.Exclude
		local a = { a }
		for b, b in ipairs(workspace:GetChildren()) do
			if b.Name == "ElsPickupPlatform" or b.Name == "ElsLandPlatform" or b.Name == p() then
				a[#a + 1] = b
			end
		end
		if b then
			a[#a + 1] = b
		end
		c.FilterDescendantsInstances = a
		c.RespectCanCollide = true
		c.IgnoreWater = true
		return c
	end
	local function e(a)
		local b = OverlapParams.new()
		b.FilterType = Enum.RaycastFilterType.Exclude
		b.FilterDescendantsInstances = a.FilterDescendantsInstances
		b.RespectCanCollide = true
		return b
	end
	local function h(a, b, c)
		local d = a and a:FindFirstChild("AnimalPodiums")
		local b = d and b and d:FindFirstChild(tostring(b))
		if not b and a then
			b = r(a, c)
		end
		return b
	end
	local function i(a)
		local a = a and a:FindFirstChild("Base")
		local a = a and a:FindFirstChild("Spawn")
		local b = a and a:FindFirstChild("PromptAttachment")
		if b then
			local a
			for b, b in ipairs(b:GetChildren()) do
				if b:IsA("ProximityPrompt") then
					a = math.max(a or 0, tonumber(b.MaxActivationDistance) or 0)
				end
			end
			if a and a <= 0 then
				a = nil
			end
			return b.WorldPosition, a
		end
		if a and a:IsA("BasePart") then
			return a.Position, nil
		end
		return nil
	end
	local function k(a, b)
		local c
		pcall(function()
			for a, a in ipairs(a:GetChildren()) do
				if a:IsA("BasePart") then
					local a, d = a.CFrame, a.Size
					local d = (
						math.abs(a.RightVector.Y) * d.X
						+ math.abs(a.UpVector.Y) * d.Y
						+ math.abs(a.LookVector.Y) * d.Z
					) * 0.5
					c = math.max(c or -math.huge, a.Position.Y - b.Position.Y + d)
				end
			end
		end)
		if not c or c < 0.5 or c > 8 then
			c = 2.4
		end
		return c
	end
	local function m(a, b, c, f, g)
		local a = d(a, g)
		local d
		local g = workspace:Raycast(b + Vector3.new(0, 1, 0), Vector3.new(0, -24, 0), a)
		if g then
			d = g.Position.Y
		end
		local g
		if f then
			local a = f:FindFirstChild("Base")
			pcall(function()
				if a and a:IsA("BasePart") then
					g = a.Position.Y - a.Size.Y * 0.5
				else
					local a, b = (a or f):GetBoundingBox()
					g = a.Position.Y - b.Y * 0.5
				end
			end)
		end
		if g and (not d or math.abs(d - g) > 4) then
			d = g
		end
		d = d or (b.Y - 2.5)
		local g = b
		local f = i(f)
		if f and math.abs(f.Y - b.Y) < 12 then
			g = f
		end
		local b = Vector3.new(c.X - g.X, 0, c.Z - g.Z)
		b = b.Magnitude < 0.5 and Vector3.new(0, 0, 1) or b.Unit
		local b = { b, Vector3.new(-b.Z, 0, b.X), Vector3.new(b.Z, 0, -b.X), -b }
		local c = e(a)
		for e, e in ipairs({ 1.5, 2.5, 3.5, 5 }) do
			for b, b in ipairs(b) do
				local b = Vector3.new(g.X, d + 4, g.Z) + b * e
				local a = workspace:Raycast(b, Vector3.new(0, -8, 0), a)
				if a and math.abs(a.Position.Y - d) <= 2 then
					local a = Vector3.new(b.X, a.Position.Y, b.Z)
					if
						#workspace:GetPartBoundsInBox(
							CFrame.new(a + Vector3.new(0, 3, 0)),
							Vector3.new(1.8, 4.6, 1.8),
							c
						) == 0
					then
						return a, d
					end
				end
			end
		end
		return Vector3.new(g.X, d, g.Z), d
	end
	local function n(a)
		local c, d, e = {}, {}, false
		local function g(b)
			if e or f.Character ~= a or not b:IsA("BasePart") then
				return
			end
			if c[b] == nil then
				c[b] = b.CanCollide
			end
			if b.CanCollide then
				b.CanCollide = false
			end
		end
		local function h()
			if e or f.Character ~= a then
				return
			end
			for a, a in ipairs(a:GetDescendants()) do
				g(a)
			end
		end
		h()
		d[1] = a.DescendantAdded:Connect(g)
		d[2] = b.Stepped:Connect(h)
		return function()
			if e then
				return
			end
			e = true
			for a, a in ipairs(d) do
				a:Disconnect()
			end
			for a, b in pairs(c) do
				pcall(function()
					a.CanCollide = b
				end)
			end
		end
	end
	local function p(d, e, h, i, j, k)
		local g = math.clamp(tonumber(g.GtbSpeed) or 120, 30, 400)
		local function l()
			return math.min(k or g, g)
		end
		local function g()
			local a = h:FindFirstChildOfClass("Animator")
			local a, b = pcall(function()
				return (a or h):GetPlayingAnimationTracks()
			end)
			if not a then
				return
			end
			for a, a in ipairs(b) do
				if string.find(string.lower(a.Name), "sit", 1, true) then
					pcall(function()
						a:Stop()
					end)
				end
			end
		end
		local k, m = 0, e.Position
		for a, a in ipairs(i) do
			k += (a - m).Magnitude
			m = a
		end
		local k = k / l() + 2
		local m = os.clock()
		local n, o, p = 1, math.huge, os.clock()
		while n <= #i do
			if f.Character ~= d or e.Parent ~= d or h.Health <= 0 then
				return false, "character gone"
			end
			if c() then
				return true, "stealing"
			end
			if os.clock() - m > k then
				R(e)
				return false, "timeout"
			end
			local b = b.Heartbeat:Wait()
			if e.Anchored then
				return false, "anchored"
			end
			for b, b in ipairs(e:GetChildren()) do
				if a[b.Name] then
					pcall(function()
						b:Destroy()
					end)
				end
			end
			g()
			local a = i[n]
			local a = a - e.Position
			local c = a.Magnitude
			if c <= (n == #i and j or math.max(j, 3)) then
				n += 1
				o, p = math.huge, os.clock()
			else
				if c < o - 0.3 then
					o, p = c, os.clock()
				elseif os.clock() - p > 1 then
					R(e)
					return false, "stalled"
				end
				e.AssemblyLinearVelocity = a.Unit * math.min(l(), c * 0.65 / math.max(b, 1 / 240))
				e.AssemblyAngularVelocity = Vector3.zero
			end
		end
		R(e)
		return true, "arrived"
	end
	local function q(b, c, d)
		if d then
			for b, b in ipairs(d:GetChildren()) do
				if a[b.Name] then
					pcall(function()
						b:Destroy()
					end)
				end
			end
			d.AssemblyLinearVelocity = Vector3.new(0, math.min(d.AssemblyLinearVelocity.Y, 0), 0)
			d.AssemblyAngularVelocity = Vector3.zero
		end
		local a = f:FindFirstChild("Backpack")
		for c, c in ipairs(j) do
			local b = b:FindFirstChild(c)
			if b and b:IsA("Tool") and a then
				pcall(function()
					b.Parent = a
				end)
			end
		end
		pcall(function()
			c.PlatformStand = false
			c.Sit = false
			local a = c.SeatPart
			local a = a and a:FindFirstChild("SeatWeld")
			if a then
				a:Destroy()
			end
			local a = c:GetState()
			if
				c.SeatPart
				or a == Enum.HumanoidStateType.Seated
				or a == Enum.HumanoidStateType.PlatformStanding
				or a == Enum.HumanoidStateType.Physics
			then
				c:ChangeState(Enum.HumanoidStateType.GettingUp)
			end
		end)
	end
	local function r(a, e, g, h)
		local i = g.HipHeight + e.Size.Y * 0.5
		local j = os.clock() + 0.5
		local k, m = 0, e.Position
		while os.clock() < j do
			R(e)
			b.Heartbeat:Wait()
			if f.Character ~= a or e.Parent ~= a then
				return false
			end
			if c() then
				break
			end
			local a = e.Position
			k = (a - m).Magnitude < 0.05 and k + 1 or 0
			m = a
			if k >= 3 then
				break
			end
		end
		local j = e.Position
		local d = d(a)
		pcall(function()
			d.CollisionGroup = e.CollisionGroup
		end)
		local d = workspace:Raycast(j, Vector3.new(0, -60, 0), d)
		local k = d and (j.Y - d.Position.Y) or math.huge
		local h = d ~= nil and k <= i + 8 and not h
		R(e)
		local k
		do
			local a = workspace:FindFirstChild("ElsPickupPlatform")
			if a then
				a:Destroy()
			end
			k = Instance.new("Part")
			k.Name = "ElsPickupPlatform"
			k.Anchored = true
			k.CanCollide = true
			k.CanTouch = false
			k.CanQuery = false
			k.CastShadow = false
			k.Transparency = 1
			k.Size = Vector3.new(8, 1, 8)
			local a = (h and d) and d.Position.Y or (j.Y - i)
			k.Position = Vector3.new(j.X, a - 0.5, j.Z)
			k.Parent = workspace
		end
		q(a, g)
		for c = 1, 4 do
			R(e)
			b.Heartbeat:Wait()
			if f.Character ~= a or e.Parent ~= a then
				if k then
					k:Destroy()
				end
				return false
			end
		end
		R(e)
		l(
			"gtb: holding on a platform (%s) at (%.1f, %.1f, %.1f) for the pickup",
			h and "on the ground" or "in the air",
			j.X,
			j.Y,
			j.Z
		)
		local d = false
		while f.Character == a and e.Parent == a and g.Health > 0 do
			if c() then
				d = true
				break
			end
			if (tonumber(f:GetAttribute("RagdollEndTime")) or 0) > workspace:GetServerTimeNow() then
				l("gtb: ragdolled, hold ended")
				break
			end
			b.Heartbeat:Wait()
			local a = e.Position - j
			if Vector3.new(a.X, 0, a.Z).Magnitude > 25 then
				l("gtb: left the pickup spot")
				break
			end
		end
		if k then
			k:Destroy()
		end
		if e.Parent == a then
			R(e)
		end
		return d
	end
	local function v(a, b, c)
		if type(c) ~= "number" or typeof(b) ~= "Vector3" then
			return nil
		end
		local a = d(a)
		local b = Vector3.new(b.X, c - 9, b.Z)
		local d = Vector3.new(0, 9.5, 0)
		local a = workspace:Blockcast(CFrame.new(b), Vector3.new(2.4, 0.2, 2.4), d, a) or workspace:Raycast(b, d, a)
		if not a or a.Position.Y > c - 0.3 then
			return nil
		end
		return a.Position.Y
	end
	local a, o, u = (function()
		local d, e = nil, nil
		local g, h, i = 0, false, false
		local k, m, n, p, q = 0, 0, 0, 0, nil
		local r = setmetatable({}, { __mode = "k" })
		local function s(b, c)
			for b, b in ipairs(b:GetChildren()) do
				if a[b.Name] then
					pcall(function()
						b:Destroy()
					end)
				end
			end
			local a, b = pcall(function()
				return c:GetPlayingAnimationTracks()
			end)
			if a then
				for a, a in ipairs(b) do
					if string.find(string.lower(a.Name), "sit", 1, true) then
						pcall(function()
							a:Stop()
						end)
					end
				end
			end
		end
		local function t(a)
			for b, b in ipairs(j) do
				local a = a:FindFirstChild(b)
				if a and a:IsA("Tool") then
					return a
				end
			end
			if q then
				local a = u(q)
				if a then
					return a
				end
			end
			return F()
		end
		local function j(a)
			if not a or r[a] then
				return
			end
			r[a] = true
			local b
			a:GetPropertyChangedSignal("Enabled"):Connect(function()
				local c = os.clock()
				local d = a.Parent == f.Character
				if d and not a.Enabled then
					b = c
					k = c
				elseif d and b then
					b = nil
					m = c
				end
				if not a.Enabled and not d then
					b = nil
					m = 0
					n = c + 2.05
				end
			end)
		end
		local function r(c, r)
			local u = f.Character
			local v = u and u:FindFirstChildOfClass("Humanoid")
			local w = u and u:FindFirstChild("HumanoidRootPart")
			if not (v and w) or v.Health <= 0 then
				return nil
			end
			local t = t(u)
			if not t then
				l("gtb: no fly item for the carpet")
				return nil
			end
			j(t)
			if t.Parent ~= u then
				pcall(function()
					v:EquipTool(t)
				end)
				local a = os.clock() + 1.5
				while t.Parent ~= u and os.clock() < a do
					if f.Character ~= u then
						return nil
					end
					b.Heartbeat:Wait()
				end
				p = os.clock()
			end
			if t.Parent ~= u or f.Character ~= u then
				return nil
			end
			s(w, v)
			local function j()
				return f.Character ~= u or t.Parent ~= u or v.Health <= 0
			end
			local function f()
				w.AssemblyLinearVelocity = Vector3.new(0, math.min(w.AssemblyLinearVelocity.Y, 0), 0)
				b.Heartbeat:Wait()
			end
			local function s()
				if v.PlatformStand or v:GetState() == Enum.HumanoidStateType.PlatformStanding then
					return true
				end
				for a in pairs(a) do
					if w:FindFirstChild(a) then
						return true
					end
				end
				return false
			end
			if r and m > 0 and t.Enabled and not s() and os.clock() - m < 8 then
				q = t.Name
				return t
			end
			if not c and (d ~= t or h) and (not t.Enabled or n > os.clock()) and not (d == t and s()) then
				local a = os.clock()
				local b = a + 2.5
				local c = math.min(b, n)
				while (not t.Enabled or os.clock() < c) and os.clock() < b do
					if j() then
						return nil
					end
					f()
				end
				l("gtb: carpet cooldown waited %.2fs", os.clock() - a)
			end
			if d == t and h and t.Enabled then
				d = nil
			end
			local a = o()
			local function n()
				local a = p + math.clamp(a + 0.05, 0.05, 0.4)
				while os.clock() < a do
					if j() then
						return false
					end
					f()
				end
				i = t.Enabled
				if not pcall(function()
					t:Activate()
				end) then
					return false
				end
				g = os.clock()
				return true
			end
			if d ~= t then
				if e then
					e:Disconnect()
				end
				d = t
				e = t.AncestryChanged:Connect(function()
					if t.Parent ~= u then
						if d == t then
							d = nil
						end
						if e then
							e:Disconnect()
							e = nil
						end
					end
				end)
				if not n() then
					d = nil
					return nil
				end
				h = not i
			end
			if c then
				return t
			end
			local function c()
				if i and not t.Enabled then
					return true
				end
				if k >= g or m >= g then
					return true
				end
				return s() and os.clock() >= g + math.clamp(a + 0.05, 0.08, 0.4)
			end
			local function e()
				if not c() then
					return false
				end
				if w.Anchored then
					return os.clock() >= g + 1.5
				end
				return true
			end
			local a = math.clamp(2 * a + 0.15, 0.25, 0.9)
			local h, i = 1, os.clock()
			while true do
				if j() then
					return nil
				end
				if e() then
					break
				end
				if not c() and os.clock() >= g + a then
					if h >= 3 then
						break
					end
					h += 1
					if not n() then
						d = nil
						return nil
					end
				end
				f()
			end
			if w.Anchored then
				local a = os.clock() + 1.5
				while w.Anchored and os.clock() < a do
					if j() then
						return nil
					end
					b.Heartbeat:Wait()
				end
			end
			l(
				"gtb: carpet %s ready (mounted %s) after %.2fs, %d activation(s)",
				t.Name,
				tostring(s()),
				os.clock() - i,
				h
			)
			q = t.Name
			return t
		end
		local function a(a, c)
			if not a or not c then
				return nil
			end
			local d = t(a)
			if not d then
				return nil
			end
			j(d)
			local e = f:FindFirstChild("Backpack")
			if d.Parent == a then
				local a = a:FindFirstChild("Quantum Cloner")
				if a and a:IsA("Tool") and e then
					pcall(function()
						a.Parent = e
					end)
				end
			end
			local e, g = os.clock() + 1.2, 0
			local h = d.Parent ~= a
			while d.Parent ~= a and os.clock() < e do
				if f.Character ~= a then
					return nil
				end
				if os.clock() >= g then
					g = os.clock() + 0.15
					pcall(function()
						c:EquipTool(d)
					end)
				end
				b.Heartbeat:Wait()
			end
			if h and d.Parent == a then
				p = os.clock()
			end
			return d.Parent == a and d or nil
		end
		local function d(d, e, g, h, i, j, k)
			if not e or not g or type(h) ~= "table" or #h == 0 then
				return false, "no_route"
			end
			local l, m = 1, os.clock()
			local n = e.Position
			local o, p = math.huge, os.clock()
			local q = 0
			pcall(function()
				g.PlatformStand = false
				g.Sit = false
			end)
			local a = a(d, g)
			local r = 0
			while l <= #h do
				if f.Character ~= d or e.Parent ~= d or g.Health <= 0 then
					return false, "interrupted"
				end
				if c() then
					return true
				end
				if type(k) == "function" and k() then
					e.AssemblyLinearVelocity = Vector3.new(0, e.AssemblyLinearVelocity.Y, 0)
					return false, "stopped"
				end
				local b = b.Heartbeat:Wait()
				if e.Anchored then
					return false, "anchored"
				end
				local c = e.Position
				local f = os.clock()
				local k = (c - n).Magnitude
				if k > math.max(8, i * b * 3) then
					q += 1
					i = math.max(30, i * 0.5)
					m = f
					o, p = math.huge, f
					if q > 3 then
						return false, "lagback"
					end
				end
				n = c
				local k = h[l]
				local n = Vector3.new(k.X - c.X, 0, k.Z - c.Z)
				local q = n.Magnitude
				local h = l == #h and j or math.max(j, 3)
				if q <= h then
					l += 1
					o, p = math.huge, f
				else
					if q < o - 0.3 then
						o, p = q, f
					elseif f - p > 1 then
						e.AssemblyLinearVelocity = Vector3.new(0, e.AssemblyLinearVelocity.Y, 0)
						return false, "stalled"
					end
					s(e, g)
					if g.Sit then
						g.Sit = false
					end
					if a and a.Parent ~= d and f >= r then
						r = f + 0.2
						if a.Parent then
							pcall(function()
								g:EquipTool(a)
							end)
						end
					end
					if k.Y - c.Y > 2 and g.FloorMaterial ~= Enum.Material.Air then
						g.Jump = true
					end
					local a = math.min(i, 24 + (f - m) * 400)
					local a = n.Unit * math.min(a, q * 0.65 / math.max(b, 1 / 240))
					e.AssemblyLinearVelocity = Vector3.new(a.X, e.AssemblyLinearVelocity.Y, a.Z)
				end
			end
			e.AssemblyLinearVelocity = Vector3.new(0, e.AssemblyLinearVelocity.Y, 0)
			return true
		end
		_G.Els_CarpetPrep = r
		return r, a, d
	end)()
	s = function(s, w, x)
		local y = f.Character
		local z = y and y:FindFirstChild("HumanoidRootPart")
		local A = y and y:FindFirstChildOfClass("Humanoid")
		if not (z and A) then
			return false
		end
		if x and w then
			local a, b = w.X - x.X, w.Z - x.Z
			local c, d = z.Position.X - x.X, z.Position.Z - x.Z
			if (c * c + d * d) * 9 < (a * a + b * b) then
				l("gtb: swap reverted, skipped")
				return false
			end
		end
		local w = os.clock() + 2
		while z.Anchored and os.clock() < w do
			if f.Character ~= y or z.Parent ~= y then
				return false
			end
			b.Heartbeat:Wait()
		end
		if z.Anchored then
			l("gtb: root still anchored, stopped")
			return false
		end
		local w = s.pos
		local x = workspace:FindFirstChild("Plots")
		local x = x and x:FindFirstChild(tostring(s.plot))
		local h = h(x, s.slot, w)
		local s = (s.model and s.model.Parent) and s.model or nil
		o(y, A)
		local o = A.HipHeight + z.Size.Y * 0.5
		local m, s = m(y, w, z.Position, h, s)
		local m = m + Vector3.new(0, o + 0.5, 0)
		local x = math.abs(m.Y - z.Position.Y) > 6
		local B = x
		local C = x and m.Y > z.Position.Y
		if not C then
			pcall(a, true)
		end
		local d = d(y)
		local function D(a, b)
			local b = b - a
			if b.Magnitude < 0.05 then
				return true
			end
			return workspace:Blockcast(CFrame.new(a), Vector3.new(2.2, 2, 2.2), b, d) == nil
		end
		local E = false
		if x and m.Y > z.Position.Y then
			local a = k(y, z)
			local b, c = i(h)
			b = b or w
			local f = Vector3.new(z.Position.X - b.X, 0, z.Position.Z - b.Z)
			f = f.Magnitude > 0.5 and f.Unit or Vector3.zero
			local d = e(d)
			local e = Vector3.new(2.2, math.max(2, a + o - 0.4), 2.2)
			local g
			for h, h in ipairs({ 0, 1.5, 3, 4.5 }) do
				local f = Vector3.new(b.X, 0, b.Z) + f * h
				local h = v(y, f, s)
				local h = h and (h - a - 0.6)
				if h and h > z.Position.Y - 40 then
					local f = Vector3.new(f.X, h, f.Z)
					local a = f + Vector3.new(0, (a - o) * 0.5, 0)
					local a = #workspace:GetPartBoundsInBox(CFrame.new(a), e, d) == 0
					local b = not c or (f - b).Magnitude <= c - 0.3
					if a and b then
						g = f
						break
					end
					if a and not g then
						g = f
					end
				end
			end
			if g then
				m = g
				E = true
			end
		end
		local d
		if E then
			local a = Vector3.new(0, math.max(0, k(y, z) - 1.2), 0)
			local b = Vector3.new(z.Position.X, m.Y, z.Position.Z)
			if D(z.Position, m + a) then
				d = { m }
			else
				local b = Vector3.new(m.X - z.Position.X, 0, m.Z - z.Position.Z)
				for c, c in ipairs({ 0.6, 0.4, 0.25 }) do
					local b = z.Position + b * c + Vector3.new(0, m.Y - z.Position.Y, 0)
					if D(z.Position, b + a) and D(b, m + a) then
						d = { b, m }
						break
					end
				end
			end
			if d then
				B = false
			elseif D(z.Position, b + a) then
				d = { b, m }
				B = false
			else
				local b = Vector3.new(m.X, z.Position.Y, m.Z)
				d = t(z.Position, b, nil)
				if not d or #d == 0 then
					d = { b }
				end
				if (d[#d] - b).Magnitude > 0.5 then
					d[#d + 1] = b
				end
				d[#d + 1] = m
				B = not D(b, m + a)
			end
		elseif x and B then
			local a = Vector3.new(m.X, z.Position.Y, m.Z)
			d = t(z.Position, a, nil)
			if not d or #d == 0 then
				d = { a }
			end
			if (d[#d] - a).Magnitude > 0.5 then
				d[#d + 1] = a
			end
			d[#d + 1] = m
		elseif D(z.Position, m) then
			d = { m }
		else
			d = t(z.Position, m, nil)
			if not d or #d == 0 then
				d = { m }
			end
		end
		local e = 1.2
		local g = math.clamp(tonumber(g.GtbSpeed) or 120, 30, 400)
		if not B then
			local a
			for b, b in ipairs(j) do
				local b = y:FindFirstChild(b)
				if b and b:IsA("Tool") then
					a = b
					break
				end
			end
			local b = a
				and a.Parent == y
				and not a.Enabled
				and not A.PlatformStand
				and A:GetState() ~= Enum.HumanoidStateType.PlatformStanding
			local b = b and math.abs(m.Y - z.Position.Y) <= 4
			if b then
				for a, a in ipairs(d) do
					if math.abs(a.Y - z.Position.Y) > 4 then
						b = false
						break
					end
				end
			end
			if b then
				l("gtb: carpet on cooldown, carpet speed %d on foot until it is ready", g)
				local a, b = u(y, z, A, d, g, e, function()
					return a.Enabled or a.Parent ~= y
				end)
				if f.Character ~= y or z.Parent ~= y then
					return false
				end
				if a then
					if c() then
						q(y, A, z)
						return true
					end
					return r(y, z, A, E)
				end
				if b == "interrupted" or b == "lagback" or b == "anchored" then
					l("gtb: on foot %s, stopped", tostring(b))
					return false
				end
				d = t(z.Position, m, nil)
				if not d or #d == 0 then
					d = { m }
				end
			end
		end
		l(
			"gtb: carpet speed %d, from (%.1f,%.1f,%.1f) to (%.1f,%.1f,%.1f), %s, %d waypoint(s)%s, %s",
			g,
			z.Position.X,
			z.Position.Y,
			z.Position.Z,
			m.X,
			m.Y,
			m.Z,
			E and "under the slab" or (x and "other floor" or "same floor"),
			#d,
			B and ", noclip" or "",
			C and "carpet NOT activated (going up)" or "carpet activated"
		)
		if not C then
			pcall(a, false)
		end
		local g = B and n(y) or nil
		local h, i, j = pcall(p, y, z, A, d, e)
		if h and not i and j == "anchored" and f.Character == y and not c() then
			local c = os.clock()
			while z.Anchored and os.clock() - c < 2 and f.Character == y do
				b.Heartbeat:Wait()
			end
			if not z.Anchored and f.Character == y then
				l("gtb: anchored by the server, unanchored after %.2fs, flying again", os.clock() - c)
				d = t(z.Position, m, nil)
				if not d or #d == 0 then
					d = { m }
				end
				if not C then
					pcall(a, false)
				end
				h, i, j = pcall(p, y, z, A, d, e)
			end
		end
		if g then
			g()
		end
		if not h then
			l("gtb: error %s", tostring(i))
			R(z)
			return false
		end
		if c() then
			q(y, A, z)
			return true
		end
		if f.Character ~= y or z.Parent ~= y then
			return false
		end
		if not i then
			local a = m - z.Position
			if Vector3.new(a.X, 0, a.Z).Magnitude > 6 or math.abs(a.Y) > 4 then
				l("gtb: %s, %.1f studs from the spot, stopped", tostring(j), a.Magnitude)
				return false
			end
			if a.Magnitude > e + 0.3 then
				l("gtb: %s %.1f studs short, final nudge", tostring(j), a.Magnitude)
				local a = n(y)
				pcall(p, y, z, A, { m }, e, 40)
				a()
				if f.Character ~= y or z.Parent ~= y then
					return false
				end
				if c() then
					q(y, A, z)
					return true
				end
			end
		end
		return r(y, z, A, E)
	end
end
local y = game:GetService("VirtualInputManager")
local z = game:GetService("GuiService")
local function A()
	local a = f:FindFirstChild("PlayerGui")
	local a = a and a:FindFirstChild("ToolsFrames")
	local a = a and a:FindFirstChild("QuantumCloner")
	return a and a:FindFirstChild("TeleportToClone", true)
end
local function B(a)
	local b = a.AbsoluteSize
	if b.X < 1 or b.Y < 1 then
		return false
	end
	local b = a.AbsolutePosition + b / 2
	local a = a:FindFirstAncestorOfClass("ScreenGui")
	if not (a and a.IgnoreGuiInset) then
		local a, c = pcall(z.GetGuiInset, z)
		if a and c then
			b += c
		end
	end
	return pcall(function()
		y:SendMouseMoveEvent(b.X, b.Y, game)
		y:SendMouseButtonEvent(b.X, b.Y, 0, true, game, 0)
		task.wait()
		y:SendMouseButtonEvent(b.X, b.Y, 0, false, game, 0)
	end)
end
local function C(a)
	local b = {}
	local c = { "MouseButton1Up", "MouseButton1Click", "Activated", "MouseButton1Down" }
	if typeof(firesignal) == "function" then
		for c, c in ipairs(c) do
			b[#b + 1] = {
				"firesignal " .. c,
				function()
					return pcall(firesignal, a[c])
				end,
			}
		end
	end
	if getconnections then
		for c, c in ipairs(c) do
			b[#b + 1] = {
				"connections " .. c,
				function()
					local a, b = pcall(getconnections, a[c])
					if not (a and b and #b > 0) then
						return false
					end
					local a = {}
					for b, b in ipairs(b) do
						if b.Enabled ~= false then
							a[#a + 1] = b
						end
					end
					if #a == 0 then
						return false
					end
					local b = false
					for a, a in ipairs(a) do
						if a.Function then
							if pcall(a.Function) then
								b = true
							end
						elseif pcall(function()
							a:Fire()
						end) then
							b = true
						end
					end
					return b
				end,
			}
		end
	end
	b[#b + 1] = {
		"VIM click",
		function()
			return B(a)
		end,
	}
	return b
end
local function B(a)
	if not a or not a:IsA("GuiButton") or not a.Visible or not a.Active then
		return false
	end
	local a = a.Parent
	while a and a ~= game do
		if a:IsA("GuiObject") and not a.Visible then
			return false
		end
		if a:IsA("LayerCollector") and not a.Enabled then
			return false
		end
		a = a.Parent
	end
	return true
end
local function P(a, c)
	local d = os.clock()
	while not B(a) and os.clock() - d < 1 do
		b.Heartbeat:Wait()
	end
	l("clone: button %s after %.2fs", B(a) and "shown" or "NOT shown (forcing)", os.clock() - d)
	local c = c.Position
	local d = math.clamp(0.35 + o() * 2, 0.35, 0.9)
	local e = 0
	for a, a in ipairs(C(a)) do
		if a[2]() then
			e += 1
			local e = os.clock()
			while os.clock() - e < d do
				b.Heartbeat:Wait()
				local b = f.Character and f.Character:FindFirstChild("HumanoidRootPart")
				if b and (b.Position - c).Magnitude > 2.5 then
					l("clone: moved %.1f after %.2fs via %s", (b.Position - c).Magnitude, os.clock() - e, a[1])
					return a[1]
				end
			end
			l("clone: %s fired, no move", a[1])
		else
			l("clone: %s unavailable/failed", a[1])
		end
	end
	l("clone: %d methods fired, none moved you", e)
	return nil
end
local function C(a)
	local c = f.Character
	local d = c and c:FindFirstChildOfClass("Humanoid")
	local e = c and c:FindFirstChild("HumanoidRootPart")
	local g = f:FindFirstChild("Backpack")
	local g = (g and g:FindFirstChild("Quantum Cloner")) or (c and c:FindFirstChild("Quantum Cloner"))
	if not (d and e and g) then
		l("clone: no Quantum Cloner")
		return false
	end
	local h = p()
	local i = workspace:FindFirstChild(h)
	local j = i and i:IsA("PVInstance") and i:GetPivot().Position
	if g.Parent ~= c then
		pcall(function()
			d:EquipTool(g)
		end)
	end
	local k = os.clock()
	while g.Parent ~= c and os.clock() - k < 1 do
		b.Heartbeat:Wait()
	end
	if g.Parent ~= c then
		l("clone: failed to equip cloner")
		return false
	end
	if (tonumber(g:GetAttribute("CooldownTime")) or 0) > 0 then
		l("clone: cloner on cooldown")
		return false
	end
	pcall(function()
		d:Move(Vector3.zero, false)
	end)
	R(e)
	local k = "FAILED"
	local m = pcall(function()
		g:Activate()
	end)
	if m then
		k = "Activate"
	end
	if getconnections and not m then
		pcall(function()
			local a = getconnections(g.Activated)
			if a and a[1] then
				a[1].Function()
				k = "closure(direct)"
			end
		end)
	end
	local g = math.clamp(o() * 3 + 0.2, 0.5, 2)
	local m = os.clock()
	local n = false
	repeat
		b.Heartbeat:Wait()
		if f.Character ~= c then
			return false
		end
		local a = workspace:FindFirstChild(h)
		local b = a and a:IsA("PVInstance") and a:GetPivot().Position
		n = b ~= nil and (a ~= i or not j or (b - j).Magnitude > 0.5)
	until n or os.clock() - m >= g
	l("clone: placed via %s, model %s after %.2fs", k, n and "found" or "MISSING", os.clock() - m)
	if not n then
		l("clone: clone not placed")
		return false
	end
	local g
	local i = os.clock()
	repeat
		b.Heartbeat:Wait()
		if f.Character ~= c or d.Health <= 0 then
			return false
		end
		g = A()
		if not B(g) then
			g = nil
		end
	until g or os.clock() - i >= 2
	if not g then
		l("clone: TeleportToClone button not ready after 2s")
		return false
	end
	l("clone: button ready %.2fs after placing", os.clock() - i)
	local c = os.clock()
	local d = workspace:FindFirstChild(h)
	while not d and os.clock() - c < 2 do
		b.Heartbeat:Wait()
		d = workspace:FindFirstChild(h)
	end
	if not d then
		l("clone: no clone model")
		return false
	end
	local c = d:GetPivot().Position
	if (e.Position - c).Magnitude > 25 then
		l("clone: clone too far (%.1f)", (e.Position - c).Magnitude)
		return false
	end
	if a then
		local a = Vector2.new(a.X, a.Z)
		local b = (Vector2.new(c.X, c.Z) - a).Magnitude
		local a = (Vector2.new(e.Position.X, e.Position.Z) - a).Magnitude
		if b > a + 10 then
			l("clone: clone is behind you, stopped")
			return false
		end
	end
	local a = e.Position
	local e = P(g, e)
	if not e then
		l("clone: teleport button did nothing")
		return false
	end
	local e = o()
	local g = math.clamp(1.5 + e * 3, 1.5, 4)
	local a = a
	local h, i = c.X - a.X, c.Z - a.Z
	local j = math.sqrt(h * h + i * i)
	if j < 1.25 then
		l("clone: gap too small (%.2f)", j)
		return false
	end
	local h, i = h / j, i / j
	local k = j * 0.5
	local m, n = os.clock(), false
	while os.clock() - m < g do
		local e = 0
		local f = f.Character and f.Character:FindFirstChild("HumanoidRootPart")
		if f then
			e = (f.Position.X - a.X) * h + (f.Position.Z - a.Z) * i
		end
		local a = j
		if d.Parent then
			local b = d:GetPivot().Position
			a = Vector2.new(b.X - c.X, b.Z - c.Z).Magnitude
		end
		if e >= k and a >= k then
			n = true
			break
		end
		b.Heartbeat:Wait()
	end
	if not n then
		l("clone: no swap within %.2fs", g)
		return false
	end
	local b = f.Character and f.Character:FindFirstChild("HumanoidRootPart")
	if b then
		local a = math.clamp(4 + e * 3, 4, 8)
		if Vector2.new(b.Position.X - c.X, b.Position.Z - c.Z).Magnitude > a then
			l("clone: swap reverted")
			return false
		end
	end
	l("clone: SWAP ok after %.2fs", os.clock() - m)
	return true, c, a
end
local function p()
	local a, b = pcall(f.GetNetworkPing, f)
	local a = (a and type(b) == "number") and b or 0.1
	return math.clamp((a - 0.12) * 0.5, 0, 0.15)
end
local A = {}
for a, b in ipairs(k) do
	A[string.lower(b)] = a
end
local k = {}
local function B(a, b, d)
	if type(_G.Els_Gen) == "function" then
		local a, b = pcall(_G.Els_Gen, a, b, d)
		if a and tonumber(b) and b > 0 then
			return b
		end
	end
	if not k.AD then
		pcall(function()
			local a = c:FindFirstChild("Datas")
			local function b(a)
				if not a then
					return nil
				end
				local b, c = pcall(require, a)
				if b and type(c) == "table" then
					return c
				end
				if getrenv then
					local a, b = pcall(getrenv().require, a)
					if a and type(b) == "table" then
						return b
					end
				end
				return nil
			end
			k.AD = b(a:FindFirstChild("Animals"))
			k.MD = b(a:FindFirstChild("Mutations"))
			k.TD = b(a:FindFirstChild("Traits"))
		end)
	end
	local a = type(k.AD) == "table" and k.AD[a]
	if type(a) ~= "table" or not tonumber(a.Generation) then
		return 0
	end
	local c = 1
	if b and b ~= "" and b ~= "None" and type(k.MD) == "table" then
		local a = k.MD[b]
		if type(a) == "table" and tonumber(a.Modifier) then
			c += a.Modifier
		end
	end
	if type(d) == "table" and type(k.TD) == "table" then
		for a, a in ipairs(d) do
			local a = k.TD[a]
			if type(a) == "table" and tonumber(a.MultiplierModifier) then
				c += a.MultiplierModifier
			end
		end
	end
	return a.Generation * c
end
local function P(a)
	local b = k.myPlot
	if not b then
		b = setmetatable({}, { __mode = "k" })
		k.myPlot = b
	end
	local c = b[a]
	if c and os.clock() - c.t < 5 then
		return c.v
	end
	local c = false
	pcall(function()
		local a = a:FindFirstChild("PlotSign")
		local b = a and a:FindFirstChild("YourBase", true)
		if b and b:IsA("BillboardGui") and b.Enabled then
			c = true
			return
		end
		if a then
			for a, a in ipairs(a:GetDescendants()) do
				if a:IsA("TextLabel") then
					local a = string.lower(a.Text or "")
					if
						a ~= ""
						and (a:find(string.lower(f.DisplayName), 1, true) or a:find(string.lower(f.Name), 1, true))
					then
						c = true
						return
					end
				end
			end
		end
	end)
	b[a] = { v = c, t = os.clock() }
	return c
end
local function Q(a)
	return a:IsA("Model")
		and (a:FindFirstChild("RootPart") or a:FindFirstChild("FakeRootPart") or a:FindFirstChildWhichIsA(
			"AnimationController",
			true
		)) ~= nil
end
local function T(a)
	return tostring(a.plot) .. "|" .. tostring(a.slot or a.name)
end
local U, V
local function W()
	if not U then
		local a = c:FindFirstChild("Packages")
		local a = a and a:FindFirstChild("Synchronizer")
		if a and a:IsA("ModuleScript") then
			if type(V) ~= "table" then
				local b = (getrenv and getrenv().require) or require
				local a, b = pcall(b, a)
				if a and type(b) == "table" then
					V = b
				end
			end
			local a = type(V) == "table" and rawget(V, "Get")
			local b = getfenv or (debug and debug.getfenv)
			if type(a) == "function" and type(b) == "function" then
				local a, b = pcall(b, a)
				if a and type(b) == "table" and type(rawget(b, "Channels")) == "table" then
					U = rawget(b, "Channels")
					l("steal target: Synchronizer channels found")
				end
			end
		end
	end
	if U then
		for a in pairs(U) do
			if type(a) == "string" and #a >= 32 and string.find(a, "-", 1, true) then
				return U
			end
		end
	end
	local a, b = pcall(function()
		return getgenv and getgenv().Lobby
	end)
	if a and type(b) == "table" and next(b) ~= nil then
		if not _G.__Els_LobbyLogged then
			_G.__Els_LobbyLogged = true
			l("steal target: using the fast loader's Lobby data")
		end
		return b
	end
	return U
end
local function U(a, b)
	local c = rawget(a, "CacheTable")
	if type(c) ~= "table" then
		local a, b = pcall(function()
			return a.CacheTable
		end)
		if a and type(b) == "table" then
			c = b
		end
	end
	if type(c) ~= "table" then
		c = a
	end
	local a = rawget(c, b)
	if a ~= nil then
		return a
	end
	local a, b = pcall(function()
		return c[b]
	end)
	return a and b or nil
end
local function V(a)
	local a = U(a, "Owner")
	local b = false
	pcall(function()
		if typeof(a) == "Instance" then
			b = a == f or (a:IsA("Player") and a.UserId == f.UserId)
		elseif type(a) == "table" and a.UserId then
			b = a.UserId == f.UserId
		end
	end)
	return b
end
local function X(a)
	local a = a.Mutation or a.mutation or a.Mut
	if type(a) == "table" then
		a = a.Name or a.Index or a.Type or a[1]
	end
	if type(a) ~= "string" or a == "" or a == "None" then
		return nil
	end
	return a
end
local Y
do
	local a = setmetatable({}, { __mode = "k" })
	Y = function(b, c)
		local d = a[b]
		if not d then
			d = {}
			a[b] = d
		end
		local a = tostring(c)
		local c = d[a]
		if c and c.Parent then
			return c.Position
		end
		local b = b:FindFirstChild("AnimalPodiums")
		local b = b and b:FindFirstChild(a)
		local b = b and b:FindFirstChild("Base")
		c = b and (b:FindFirstChild("Spawn") or b:FindFirstChildWhichIsA("BasePart"))
		if c and c:IsA("BasePart") then
			d[a] = c
			return c.Position
		end
		return nil
	end
end
local function Z(a, b, c)
	local d = k.genMemo
	if not d then
		d = {}
		k.genMemo = d
	end
	local e = a .. "|" .. (b or "") .. "|" .. table.concat(c or {}, ",")
	local f = d[e]
	if f then
		return f
	end
	f = B(a, b, c)
	if f > 0 then
		d[e] = f
	end
	return f
end
local function _(a)
	local b = W()
	if type(b) ~= "table" then
		return nil
	end
	local c = {}
	for b, d in pairs(b) do
		if type(b) == "string" and #b >= 32 and string.find(b, "-", 1, true) and type(d) == "table" and not V(d) then
			local a = a:FindFirstChild(b)
			local d = U(d, "AnimalList")
			if a and type(d) == "table" then
				local e = {}
				for a, a in ipairs(a:GetChildren()) do
					if a.ClassName == "Model" then
						local b = e[a.Name]
						if b then
							b[#b + 1] = a
						else
							e[a.Name] = { a }
						end
					end
				end
				for d, f in pairs(d) do
					if
						type(f) == "table"
						and type(f.Index) == "string"
						and not (type(f.Machine) == "table" and f.Machine.Active == true)
					then
						local a = Y(a, d)
						if a then
							local g, h = a, nil
							for b, b in ipairs(e[f.Index] or {}) do
								local c, d = pcall(b.GetPivot, b)
								if
									c
									and (Vector3.new(d.Position.X, 0, d.Position.Z) - Vector3.new(a.X, 0, a.Z)).Magnitude
										< 8
								then
									g, h = d.Position, b
									break
								end
							end
							local a = X(f)
							local e = {}
							local i = f.Traits or f.traits or f.TraitList or f.traitList
							if type(i) == "table" then
								for a, b in pairs(i) do
									local a = (type(b) == "string" and b)
										or (type(b) == "table" and (b.Name or b.name or b.Trait or b.Id))
										or (type(a) == "string" and b and a)
										or nil
									if type(a) == "string" then
										e[#e + 1] = a
									end
								end
							end
							c[#c + 1] = {
								name = f.Index,
								model = h,
								pos = g,
								plot = b,
								slot = tostring(d),
								mutation = a,
								traits = e,
								gen = Z(f.Index, a, e),
								rank = A[string.lower(f.Index)] or math.huge,
							}
						end
					end
				end
			end
		end
	end
	return c
end
local function Y()
	local a = {}
	local b = workspace:FindFirstChild("Plots")
	if not b then
		return a, "no Plots folder"
	end
	local c, d = pcall(_, b)
	if c and type(d) == "table" and #d > 0 then
		a = d
	else
		for b, b in ipairs(b:GetChildren()) do
			if not P(b) then
				for c, c in ipairs(b:GetChildren()) do
					if Q(c) then
						local d, e = pcall(c.GetPivot, c)
						if d then
							local d = c:GetAttribute("Mutation")
							d = (type(d) == "string" and d ~= "" and d ~= "None") and d or nil
							local f = r(b, e.Position)
							a[#a + 1] = {
								name = c.Name,
								model = c,
								pos = e.Position,
								plot = b.Name,
								slot = f and f.Name or nil,
								mutation = d,
								gen = Z(c.Name, d),
								rank = A[string.lower(c.Name)] or math.huge,
							}
						end
					end
				end
			end
		end
	end
	table.sort(a, function(a, b)
		if a.rank ~= b.rank then
			return a.rank < b.rank
		end
		return a.gen > b.gen
	end)
	return a, #a .. " brainrots seen"
end
local r, A, Q = {}, -math.huge, ""
local function Z(a)
	if os.clock() - A > (a or 0.5) then
		local a, b, c = pcall(Y)
		if a then
			r, Q = b, c
		end
		A = os.clock()
	end
	return r, Q
end
local r = nil
local A = nil
local Q = 0
local function Y(a)
	if not r then
		return nil
	end
	for a, a in ipairs(a) do
		if T(a) == r.key and a.name == r.name then
			r.miss = nil
			return a
		end
	end
	local b = string.match(r.key, "^(.-)|")
	for a, a in ipairs(a) do
		if tostring(a.plot) == b and a.name == r.name then
			r.miss = nil
			return a
		end
	end
	r.miss = r.miss or os.clock()
	if os.clock() - r.miss < 5 then
		return nil
	end
	l("steal target: %s is gone, back to auto", r.name)
	r = nil
	Q += 1
	return nil
end
local function _(a)
	local b = Y(a)
	if b then
		return b, "locked"
	end
	if r then
		return nil, "locked target not seen"
	end
	return a[1], "auto"
end
local function Y()
	local a, b = Z(0)
	local a = _(a)
	return a, b
end
local aa
local function ab(a)
	if aa then
		aa.Text = a
	end
end
local ac
local function ad(a, b)
	if ac then
		pcall(ac, a, b)
	end
end
local function ae(a, c, d)
	local e = os.clock()
	while os.clock() - e < c do
		if d and d() then
			ad("", 0)
			return false
		end
		ad(a, (os.clock() - e) / c)
		b.Heartbeat:Wait()
	end
	ad(a, 1)
	return true
end
local function af(a)
	local a = a.Parent
	if not a then
		return nil
	end
	if a:IsA("Attachment") then
		return a.WorldPosition
	end
	if a:IsA("BasePart") then
		return a.Position
	end
	if a:IsA("Model") then
		local a, b = pcall(a.GetPivot, a)
		return a and b.Position or nil
	end
	return nil
end
local function ag(a)
	local b = workspace:FindFirstChild("Plots")
	local b = b and b:FindFirstChild(tostring(a.plot))
	if not b then
		return nil
	end
	local function c(b)
		local b = af(b)
		return b and (Vector3.new(b.X, 0, b.Z) - Vector3.new(a.pos.X, 0, a.pos.Z)).Magnitude or 0
	end
	if a.slot then
		local b = b:FindFirstChild("AnimalPodiums")
		local a = b and b:FindFirstChild(tostring(a.slot))
		if a then
			local b = a:FindFirstChild("Base")
			local b = b and b:FindFirstChild("Spawn")
			local b = b and b:FindFirstChild("PromptAttachment")
			local a = (b and b:FindFirstChildOfClass("ProximityPrompt"))
				or a:FindFirstChildWhichIsA("ProximityPrompt", true)
			if a and c(a) <= 15 then
				return a, c(a)
			end
		end
	end
	local a, d
	for b, b in ipairs(b:GetDescendants()) do
		if b:IsA("ProximityPrompt") and string.find(string.lower(b.ActionText or ""), "steal", 1, true) then
			local c = c(b)
			if not d or c < d then
				a, d = b, c
			end
		end
	end
	return a, d
end
local function ah()
	local a = f:GetAttribute("Stealing")
	if a == nil or a == false then
		local b = f.Character
		a = b and b:GetAttribute("Stealing")
	end
	return a ~= nil and a ~= false
end
local function ai()
	if ah() or f:GetAttribute("IsTrading") or f:GetAttribute("IsDuelSelecting") or f:GetAttribute("Web") then
		return -1
	end
	local a = tonumber(f:GetAttribute("RagdollEndTime"))
	if a then
		local a = a - workspace:GetServerTimeNow()
		if a > 0 then
			return a
		end
	end
	return 0
end
local function aj(a, c)
	local d, e = ag(a)
	if not d then
		l("grab: no Steal prompt in plot %s", tostring(a.plot))
		return
	end
	l("grab: prompt found (%.1f studs from brainrot), hold %.2fs", e, g.GrabTime)
	local e = os.clock()
	while os.clock() - e < 5 do
		if c and c() then
			l("grab: target changed, stopped")
			return
		end
		local e = f.Character
		local e = e and e:FindFirstChild("HumanoidRootPart")
		local f = af(d)
		if not (e and f and d.Parent) then
			return
		end
		if (e.Position - f).Magnitude <= d.MaxActivationDistance + 1 and d.Enabled then
			local b = os.clock()
			local e = pcall(function()
				d:InputHoldBegin()
			end)
			if e then
				local a = ae(a.name, g.GrabTime, c)
				pcall(function()
					d:InputHoldEnd()
				end)
				if not a then
					l("grab: target changed, hold cancelled")
					return
				end
			elseif fireproximityprompt then
				if not ae(a.name, g.GrabTime, c) then
					l("grab: target changed, hold cancelled")
					return
				end
				pcall(fireproximityprompt, d)
			else
				l("grab: can't hold the prompt in this executor")
				return
			end
			task.wait(0.15)
			ad("", 0)
			l("grab: held %.2fs -> %s", os.clock() - b, ah() and "STEALING" or "no steal")
			return
		end
		b.Heartbeat:Wait()
	end
	l("grab: never got in range of the prompt")
end
local ae, ak, al, am = 12, 0.22, 8, 2.5
local an = false
local ao = setmetatable({}, { __mode = "k" })
local ap = setmetatable({}, { __mode = "k" })
local function aq(a)
	local b = ao[a]
	if b then
		return b
	end
	b = { hold = {}, trig = {}, holdEnd = {} }
	if getconnections then
		local function c(a, b)
			local a, c = pcall(getconnections, a)
			if a and type(c) == "table" then
				for a, a in ipairs(c) do
					if type(a.Function) == "function" then
						b[#b + 1] = a.Function
					end
				end
			end
		end
		c(a.PromptButtonHoldBegan, b.hold)
		c(a.Triggered, b.trig)
		c(a.PromptButtonHoldEnded, b.holdEnd)
	end
	if #b.hold > 0 then
		ao[a] = b
	end
	return b
end
local function ao(a, b)
	local c = ap[a]
	if c ~= nil then
		return c or nil
	end
	if debug and debug.getupvalues then
		for b, b in ipairs(b.hold) do
			local b, c = pcall(debug.getupvalues, b)
			if b and type(c) == "table" then
				for b, b in pairs(c) do
					if type(b) == "table" and rawget(b, "State") ~= nil and rawget(b, "ProximityPrompt") ~= nil then
						ap[a] = b
						return b
					end
				end
			end
		end
	end
	ap[a] = false
	return nil
end
local function ap(a, b)
	local a = ao(a, b)
	if a and a.State ~= "Steal" then
		local c = a.State
		a.State = "Steal"
		for a, a in ipairs(b.hold) do
			pcall(a)
		end
		a.State = c
		return
	end
	for a, a in ipairs(b.hold) do
		task.spawn(a)
	end
end
local function ao(a, c)
	if an or not a then
		return false
	end
	local d = ag(a)
	if not d then
		l("auto grab: no Steal prompt for %s", a.name)
		return false
	end
	local e = aq(d)
	local h = Q
	local function i()
		return c ~= "tp" and Q ~= h
	end
	if #e.hold == 0 then
		an = true
		l("auto grab [%s]: %s via input hold", c, a.name)
		pcall(aj, a, i)
		an = false
		return ah()
	end
	an = true
	local h = d.MaxActivationDistance
	pcall(function()
		d.MaxActivationDistance = math.huge
	end)
	local g = g.GrabTime
	pcall(function()
		if d.HoldDuration > 0 then
			g = math.max(g, d.HoldDuration + 0.08)
		end
	end)
	_G.Els_LastPet = { name = a.name, t = os.clock() }
	l("auto grab [%s]: %s, hold %.2fs", c, a.name, g)
	ab("grabbing " .. a.name)
	local c = os.clock()
	local j, k = os.clock(), os.clock()
	ad(a.name, 0)
	ap(d, e)
	local m, n = nil, "timeout"
	while true do
		b.Heartbeat:Wait()
		if ah() then
			n = "stealing"
			break
		end
		if i() then
			n = "target changed"
			break
		end
		if not (d.Parent and d:IsDescendantOf(workspace)) then
			n = "prompt gone"
			break
		end
		if os.clock() - c > al then
			break
		end
		local b = ai()
		if b == -1 then
			n = "blocked"
			break
		end
		local c = os.clock() - j
		if os.clock() - k > math.max(am, g + 0.6) and d.Enabled ~= false then
			ap(d, e)
			k = os.clock()
			j = os.clock()
			m = nil
			c = 0
		end
		local e = f.Character
		local e = e and e:FindFirstChild("HumanoidRootPart")
		local d = af(d)
		local d = e and d and (e.Position - d).Magnitude <= ae
		ad(b > 0 and ("RAGDOLL: " .. a.name) or a.name, math.clamp(c / g, 0, 1))
		if d and b == 0 then
			m = m or os.clock()
			if c >= g and os.clock() - m >= ak then
				n = "fired"
				break
			end
		else
			m = nil
		end
	end
	if n == "fired" then
		for a, a in ipairs(e.trig) do
			task.spawn(a)
		end
		local a = math.clamp(o() * 1.2 + 0.05, 0.15, 0.4)
		for c = 1, 2 do
			local c = os.clock()
			while os.clock() - c < a and not ah() do
				b.Heartbeat:Wait()
			end
			if ah() or not d.Parent or d.Enabled == false then
				break
			end
			for a, a in ipairs(e.trig) do
				task.spawn(a)
			end
		end
	end
	for a, a in ipairs(e.holdEnd) do
		task.spawn(a)
	end
	task.wait(0.05)
	ad("", 0)
	pcall(function()
		if d.Parent then
			d.MaxActivationDistance = h
		end
	end)
	l("auto grab: %s after %.2fs -> %s", n, os.clock() - c, ah() and "STEALING" or "no steal")
	an = false
	return ah()
end
local ad = -math.huge
local ae = false
local af = false
local function ag()
	local a = f.Character
	return a ~= nil and a:GetAttribute("SpeedAllowance") ~= nil
end
local ak = {}
do
	local a = 0
	function ak.ready()
		return u("Grapple Hook") ~= nil
	end
	local function e(a, b, c, d)
		local e = RaycastParams.new()
		e.FilterType = Enum.RaycastFilterType.Exclude
		e.FilterDescendantsInstances = { a }
		local a = typeof(c) == "Vector3" and c or nil
		local c
		if a then
			local a = a - b.Position
			c = Vector3.new(a.X, 0, a.Z)
		end
		if not c or c.Magnitude < 1 then
			local a = b.CFrame.LookVector
			c = Vector3.new(a.X, 0, a.Z)
		end
		if c.Magnitude < 0.01 then
			return nil
		end
		c = c.Unit
		local f, g = {}, {}
		local function h(c)
			if not c then
				return
			end
			local b = (c.Position - b.Position).Magnitude
			if b < 10 or b > 50 then
				return
			end
			if d then
				for a, a in ipairs(d) do
					if math.abs(b - a) < 2 then
						return
					end
				end
			end
			if b <= 22 then
				local a = a and (c.Position - a).Magnitude or b
				if not f.s or a < f.s then
					f.p, f.m, f.i, f.s = c.Position, b, c.Instance, a
				end
			elseif not g.s or b < g.s then
				g.p, g.m, g.i, g.s = c.Position, b, c.Instance, b
			end
		end
		for a, a in ipairs({ 9, 10, 11, 12, 13, 14, 16, 18, 21, 24, 28, 32, 36, 40, 45 }) do
			h(workspace:Raycast(b.Position + c * a + Vector3.new(0, 3, 0), Vector3.new(0, -60, 0), e))
		end
		if not (f.p or g.p) then
			for a, a in ipairs({ 11, 14, 18, 24, 32, 42, 48 }) do
				h(workspace:Raycast(b.Position, c * a, e))
			end
		end
		if f.p then
			return f.p, f.m, f.i
		end
		return g.p, g.m, g.i
	end
	ak.findUseItem = (function()
		local a
		local function b(a)
			return type(a) == "string" and (a:match("^RE/%x%x%x%x%x%x%x%x") or a:match("^RF/%x%x%x%x%x%x%x%x")) ~= nil
		end
		local function d(a)
			return a and (a:IsA("RemoteEvent") or a:IsA("RemoteFunction")) and b(a.Name)
		end
		local function b(b)
			if typeof(b) == "Instance" then
				if b.Parent == a and d(b) then
					return b
				end
				return nil
			end
			if type(b) == "string" and #b >= 8 and #b < 200 then
				local a = a:FindFirstChild(b) or a:FindFirstChild("RE/" .. b) or a:FindFirstChild("RF/" .. b)
				if d(a) then
					return a
				end
			end
			return nil
		end
		local d
		local function e()
			if d and d.Parent then
				return d
			end
			local b, c = {}, {}
			for a, a in ipairs(a:GetChildren()) do
				local d, e = tostring(a.Name):match("^(R[EF])/(.+)$")
				if d and #e >= 32 and e:match("^%x%x%x%x%x%x%x%x") then
					if d == "RE" then
						b[e] = a
					else
						c[e] = a
					end
				end
			end
			local a, e = nil, 0
			for b, d in pairs(b) do
				if c[b] then
					e += 1
					a = d
				end
			end
			if e == 1 then
				d = a
				return a
			end
			return nil
		end
		local d = (debug and debug.getupvalues) or getupvalues
		local f = (debug and debug.getconstants) or getconstants
		local function g(a, c, e, h, i)
			if h.n <= 0 then
				return
			end
			h.n -= 1
			local b = b(a)
			if b then
				c[b] = true
				return
			end
			local b = type(a)
			if i <= 0 or (b ~= "table" and b ~= "function") or e[a] then
				return
			end
			e[a] = true
			if b == "table" then
				pcall(function()
					for a, a in next, a do
						g(a, c, e, h, i - 1)
						if h.n <= 0 then
							break
						end
					end
				end)
			else
				if d then
					local a, b = pcall(d, a)
					if a and type(b) == "table" then
						for a, a in next, b do
							g(a, c, e, h, i - 1)
						end
					end
				end
				if f then
					local a, b = pcall(f, a)
					if a and type(b) == "table" then
						for a, a in next, b do
							if type(a) == "string" then
								g(a, c, e, h, 0)
							end
						end
					end
				end
			end
		end
		local b, d = nil, 0
		local function f()
			if b and b.Parent then
				return b
			end
			b = nil
			if os.clock() - d < 1 then
				return nil
			end
			d = os.clock()
			local a = u("Grapple Hook")
			local c = a and a:FindFirstChild("HookScript")
			if not c then
				return nil
			end
			local d, f, h = {}, { [_G] = true, [shared] = true }, { n = 3000 }
			if type(getsenv) == "function" then
				local a, b = pcall(getsenv, c)
				if a and type(b) == "table" then
					g(b, d, f, h, 3)
				end
			end
			if type(getconnections) == "function" then
				for b, b in ipairs({ "Activated", "Equipped", "Unequipped" }) do
					local a, b = pcall(function()
						return getconnections(a[b])
					end)
					if a and type(b) == "table" then
						for a, a in ipairs(b) do
							local a, b = pcall(function()
								return a.Function
							end)
							if a and type(b) == "function" then
								local a, e = pcall(getfenv, b)
								local a, e = pcall(function()
									return a and type(e) == "table" and e.script
								end)
								if not (a and typeof(e) == "Instance" and e ~= c) then
									g(b, d, f, h, 3)
								end
							end
						end
					end
				end
			end
			if type(getscriptclosure) == "function" then
				local a, b = pcall(getscriptclosure, c)
				if a and type(b) == "function" then
					g(b, d, f, h, 3)
				end
			end
			local a = {}
			for b in pairs(d) do
				a[#a + 1] = b
			end
			if #a == 1 then
				b = a[1]
				return a[1]
			end
			if #a > 1 then
				local a = e()
				if a and d[a] then
					b = a
					return a
				end
			end
			return nil
		end
		return function()
			if not (a and a.Parent) then
				local b = c:FindFirstChild("Packages")
				a = b and b:FindFirstChild("Net")
			end
			if not a then
				return nil
			end
			local a = a:FindFirstChild("RF/UseItem")
			if a and a:IsA("RemoteFunction") then
				return a
			end
			local a, b = pcall(f)
			if a and b then
				return b
			end
			return e()
		end
	end)()
	local g = 0
	function ak.remoteShot(c, c)
		local c = f.Character
		local d = c and c:FindFirstChild("HumanoidRootPart")
		local e = c and c:FindFirstChildOfClass("Humanoid")
		if not (d and e) then
			return nil, "no character"
		end
		local f = u("Grapple Hook")
		if not f then
			return nil, "no Grapple Hook"
		end
		local h, i = pcall(ak.findUseItem)
		i = h and i or nil
		if not i then
			return nil, "UseItem remote not found"
		end
		local h = 1.1 - (os.clock() - g)
		if h > 0 then
			task.wait(h)
		end
		if f.Parent ~= c then
			pcall(function()
				e:EquipTool(f)
			end)
			local a = os.clock()
			while f.Parent ~= c and os.clock() - a < 0.5 do
				b.Heartbeat:Wait()
			end
			if f.Parent ~= c then
				return nil, "could not equip the grapple"
			end
		end
		local b = 0.33
		local c
		if i:IsA("RemoteFunction") then
			c = true
			task.spawn(function()
				pcall(function()
					i:InvokeServer(b)
				end)
			end)
		else
			c = pcall(function()
				i:FireServer(b)
			end)
		end
		if not c then
			return nil, "FireServer error"
		end
		g = os.clock()
		a = g
		return "Els remote shot (" .. i.Name .. ")", d.Position, 0
	end
	function ak.pmRefs(a)
		local b = ak.pm or {}
		local d = {}
		for a, a in ipairs(b) do
			d[a] = true
		end
		local function e(a)
			if type(a) == "table" and not d[a] then
				d[a] = true
				b[#b + 1] = a
			end
		end
		pcall(function()
			e(require(c.Packages.PlayerMouse))
		end)
		if a and not ak.pmDeep and type(getgc) == "function" then
			ak.pmDeep = true
			pcall(function()
				for a, a in ipairs(getgc(true)) do
					if type(a) == "table" and typeof(rawget(a, "Hit")) == "CFrame" then
						local b = 0
						for a in pairs(a) do
							b += 1
							if b > 3 then
								break
							end
						end
						if b <= 3 then
							e(a)
						end
					end
				end
			end)
		end
		ak.pm = b
		return b
	end
	task.spawn(function()
		task.wait(4)
		local a = ak.pmRefs(true)
		l("grapple: %d PlayerMouse ref(s) for the Els tool shot", #a)
	end)
	function ak.tool(c, h)
		local i = f.Character
		local j = i and i:FindFirstChild("HumanoidRootPart")
		local k = i and i:FindFirstChildOfClass("Humanoid")
		if not (j and k) then
			return nil, "no character"
		end
		if f:GetAttribute("Stealing") then
			return nil, "stealing"
		end
		local l = i:FindFirstChild("Grapple Hook")
		if not l then
			local a = u("Grapple Hook")
			if not a then
				return nil, "no Grapple Hook"
			end
			pcall(function()
				k:EquipTool(a)
			end)
			local a = os.clock()
			repeat
				b.Heartbeat:Wait()
				i = f.Character
				l = i and i:FindFirstChild("Grapple Hook")
			until l or os.clock() - a > 0.5
			if not l then
				return nil, "could not equip the grapple"
			end
			j = i:FindFirstChild("HumanoidRootPart")
			if not j then
				return nil, "no character"
			end
			local a, c = os.clock() + 0.06, 0
			while os.clock() < a or c < 2 do
				b.Heartbeat:Wait()
				c += 1
			end
		end
		local k = os.clock()
		while j.Anchored and j.Parent and os.clock() - k < 1.5 do
			b.Heartbeat:Wait()
		end
		local k = os.clock()
		while l.Parent == i and l.Enabled == false and os.clock() - k < 1.2 do
			b.Heartbeat:Wait()
		end
		if l.Parent ~= i then
			return nil, "grapple left the hand"
		end
		if l.Enabled == false then
			return nil, "hook on cooldown"
		end
		local c, e, h = e(i, j, c, h)
		if not (c and h) then
			return nil, "no hook point 10-50 studs around"
		end
		local k = ak.pm
		if not k or #k == 0 then
			k = ak.pmRefs(false)
		end
		local m = workspace.CurrentCamera
		local n = m and m.CFrame
		local o
		if m then
			pcall(function()
				local a = d:GetMouseLocation()
				local a = m:ViewportPointToRay(a.X, a.Y)
				local a = m.CFrame:VectorToObjectSpace(a.Direction).Unit
				local b = c - m.CFrame.Position
				if b.Magnitude > 0.01 then
					o = CFrame.lookAt(Vector3.zero, b.Unit) * CFrame.lookAt(Vector3.zero, a):Inverse()
				end
			end)
		end
		local p = CFrame.new(c)
		local q = {}
		for a, b in ipairs(k) do
			q[a] = { rawget(b, "Hit"), rawget(b, "Target") }
		end
		local function r()
			for a, a in ipairs(k) do
				pcall(function()
					a.Hit = p
					a.Target = h
				end)
			end
			if o and m then
				m.CFrame = CFrame.new(m.CFrame.Position) * o
			end
		end
		local function h()
			pcall(function()
				for a, a in ipairs(l:GetDescendants()) do
					if a:IsA("Sound") then
						a.Volume = 0
						a:Stop()
					elseif a:IsA("Beam") then
						a.Enabled = false
						a.Attachment0 = nil
					end
				end
				local a = j:FindFirstChild("FlightPower")
				if a then
					a:Destroy()
				end
			end)
		end
		local p = false
		local s = {}
		local function t()
			p = true
		end
		pcall(function()
			s[#s + 1] = j.ChildAdded:Connect(function(a)
				if a:IsA("BodyMover") or a:IsA("Constraint") or a.Name:find("Flight", 1, true) then
					t()
				end
			end)
			for a, a in ipairs(l:GetDescendants()) do
				if a:IsA("Beam") then
					s[#s + 1] = a:GetPropertyChangedSignal("Enabled"):Connect(function()
						if a.Enabled then
							t()
						end
					end)
				elseif a:IsA("Sound") then
					s[#s + 1] = a.Played:Connect(t)
				end
			end
			s[#s + 1] = l.DescendantAdded:Connect(function(a)
				if a:IsA("Beam") or a:IsA("RopeConstraint") or a:IsA("Sound") then
					t()
				end
			end)
			s[#s + 1] = l:GetPropertyChangedSignal("Enabled"):Connect(function()
				if l.Enabled == false then
					t()
				end
			end)
		end)
		local d = {
			function()
				l:Activate()
			end,
			function()
				if type(firesignal) == "function" then
					firesignal(l.Activated)
				else
					l:Activate()
				end
			end,
			function()
				local a = d:GetMouseLocation()
				local b = z:GetGuiInset()
				local b, c = a.X - b.X, a.Y - b.Y
				for a, a in ipairs({ f:FindFirstChildOfClass("PlayerGui"), game:GetService("CoreGui") }) do
					local a, b = pcall(function()
						return a:GetGuiObjectsAtPosition(b, c)
					end)
					if a and b and #b > 0 then
						error("gui under the mouse")
					end
				end
				if type(gethui) == "function" then
					local a, d = pcall(gethui)
					if a and typeof(d) == "Instance" and d.ClassName ~= "CoreGui" then
						for a, a in ipairs(d:GetDescendants()) do
							if a:IsA("GuiObject") and a.Visible and a.AbsoluteSize.X > 0 then
								local a, d = a.AbsolutePosition, a.AbsoluteSize
								if b >= a.X and b <= a.X + d.X and c >= a.Y and c <= a.Y + d.Y then
									error("gui under the mouse")
								end
							end
						end
					end
				end
				y:SendMouseButtonEvent(a.X, a.Y, 0, true, game, 0)
				task.wait()
				y:SendMouseButtonEvent(a.X, a.Y, 0, false, game, 0)
			end,
		}
		local f, t = 0, false
		while not p and f < 6 and l.Parent == i and j.Parent do
			f += 1
			r()
			h()
			if pcall(d[(f - 1) % #d + 1]) then
				t = true
			end
			local a, c = os.clock(), 0
			while not p and (os.clock() - a < 0.15 or c < 3) do
				b.Heartbeat:Wait()
				c += 1
				r()
			end
			h()
		end
		for a, a in ipairs(s) do
			pcall(function()
				a:Disconnect()
			end)
		end
		task.spawn(function()
			local a = os.clock()
			for a = 1, 4 do
				r()
				h()
				b.Heartbeat:Wait()
			end
			local c
			c = b.Heartbeat:Connect(function()
				h()
				if os.clock() - a > 0.6 then
					c:Disconnect()
				end
			end)
			if o and m and n then
				m.CFrame = CFrame.new(m.CFrame.Position) * (n - n.Position)
			end
			for a, b in ipairs(k) do
				local a = q[a]
				pcall(function()
					b.Hit = a[1]
					b.Target = a[2]
				end)
			end
		end)
		if not t then
			return nil, "tool click failed"
		end
		g = os.clock()
		a = g
		if p then
			return string.format("Els tool shot (confirmed, click %d)", f), c, e
		end
		return string.format("Els tool shot (NOT confirmed after %d clicks)", f), c, e
	end
	function ak.shot(a, c)
		local d, e, g = ak.tool(a, c)
		if not d then
			if e ~= "no Grapple Hook" and e ~= "stealing" and e ~= "hook on cooldown" then
				l("grapple: Els tool shot failed (%s), Els remote fallback", tostring(e))
				d, e, g = ak.remoteShot(a, c)
			end
			if not d then
				return nil, e
			end
		end
		local a = f.Character
		local c = math.clamp(0.6 + o() * 2, 0.6, 1)
		local f = os.clock()
		while a and os.clock() - f < c and a:GetAttribute("SpeedAllowance") == nil do
			b.Heartbeat:Wait()
		end
		return d, e, g
	end
	function ak.sinceFire()
		return os.clock() - a
	end
	_G.Els_GrappleRemote = ak
end
local function y()
	if not O() then
		w(F())
	end
	return O()
end
local function z(a, b)
	local c = f.Character
	local d = c and c:FindFirstChildOfClass("Humanoid")
	if not (c and d and u("Grapple Hook")) then
		return false
	end
	if f:GetAttribute("Stealing") or d.Health <= 0 then
		l("grapple: skipped (stealing/dead)")
		return false
	end
	local d = c:GetAttribute("SpeedAllowance")
	if d ~= nil then
		l("grapple: SpeedAllowance was ALREADY %s before the shot (old one, may not be valid)", tostring(d))
	end
	local d = os.clock()
	local a, b, e = ak.shot(a, b)
	local f = a ~= nil and ag()
	local g = y()
	if a then
		l(
			"grapple: %s, hook point (%.1f, %.1f, %.1f) %.0f studs -> SpeedAllowance %s after %.2fs, carpet %s",
			a,
			b.X,
			b.Y,
			b.Z,
			e,
			f and tostring(c:GetAttribute("SpeedAllowance")) or "NOT given",
			os.clock() - d,
			g and "on" or "NOT equipped"
		)
	else
		l("grapple: remote shot not sent (%s)", tostring(b))
	end
	return f, e
end
_G.__ElsRefire = function(a)
	return (z(a)) == true
end
local function y(a)
	local b = f.Character
	local b = b and b:FindFirstChild("HumanoidRootPart")
	if not b then
		return
	end
	local c = b.Position
	if ag() and ak.sinceFire() < 0.4 then
		l("dash: SpeedAllowance already active from a shot %.2fs ago, no new grapple", ak.sinceFire())
		w(F())
		return true
	end
	if u("Grapple Hook") then
		local d = false
		local e = {}
		for c = 1, 3 do
			local f = Vector3.new(a.X - b.Position.X, 0, a.Z - b.Position.Z)
			if f.Magnitude > 1 then
				b.CFrame = CFrame.lookAt(b.Position, b.Position + f)
			end
			ad = os.clock()
			local a, b = z(a, e)
			d = a == true
			if d then
				break
			end
			if b then
				e[#e + 1] = b
			end
			l("dash: grapple did not fire (try %d%s)", c, b and string.format(", hook at %.0f studs", b) or "")
			task.wait(0.15)
		end
		l(
			"dash: grapple %s, moved %.1f studs",
			d and "FIRED" or "NOT fired",
			(Vector3.new(b.Position.X, 0, b.Position.Z) - Vector3.new(c.X, 0, c.Z)).Magnitude
		)
		return d
	end
	l("dash: no Grapple Hook -> TP cancelled")
	return false
end
local w = false
local z, O
local function ad(a)
	if w then
		return
	end
	w = true
	l("anti die: real death (%s), respawning", a)
	task.spawn(function()
		local a = f.Character
		for b = 1, 12 do
			pcall(function()
				f:LoadCharacter()
			end)
			task.wait(0.1)
			if f.Character and f.Character ~= a then
				break
			end
		end
		w = false
	end)
end
local function ak(a)
	if z then
		pcall(function()
			z:Disconnect()
		end)
		z = nil
	end
	if O then
		pcall(function()
			O:Disconnect()
		end)
		O = nil
	end
	local a = a and (a:FindFirstChildOfClass("Humanoid") or a:WaitForChild("Humanoid", 8))
	if not a then
		return
	end
	local c, d = false, nil
	local e = a:GetPropertyChangedSignal("Health"):Connect(function()
		if not g.AntiDie or c then
			return
		end
		if a.Health <= 0 then
			d = d or os.clock()
			a.Health = a.MaxHealth
		else
			d = nil
		end
	end)
	z = e
	task.spawn(function()
		while z == e and not c do
			if a.Parent == nil then
				break
			end
			if g.AntiDie then
				local b = false
				pcall(function()
					b = a:GetState() == Enum.HumanoidStateType.Dead
				end)
				if b or (d and os.clock() - d >= 0.5) then
					c = true
					ad(b and "dead state" or "hp stuck at 0")
				end
			end
			b.Heartbeat:Wait()
		end
	end)
	O = a.Died:Connect(function()
		if not g.AntiDie then
			return
		end
		c = true
		ad("died")
	end)
end
if f.Character then
	task.spawn(ak, f.Character)
end
f.CharacterAdded:Connect(function(a)
	task.wait(0.3)
	ak(a)
end)
local z = {
	Enum.HumanoidStateType.Dead,
	Enum.HumanoidStateType.Ragdoll,
	Enum.HumanoidStateType.Physics,
	Enum.HumanoidStateType.FallingDown,
}
local O = { active = false, hum = nil, hpConn = nil }
local function ad()
	local a = f.Character and f.Character:FindFirstChildOfClass("Humanoid")
	if not a then
		return
	end
	O.hum = a
	local b = (a.MaxHealth > 0 and a.MaxHealth < 1e5) and a.MaxHealth or 100
	pcall(function()
		if a.Health < b then
			a.Health = b
		end
	end)
	pcall(function()
		a.BreakJointsOnDeath = false
	end)
	pcall(function()
		if a.PlatformStand then
			a.PlatformStand = false
		end
	end)
	O.hpConn = a.HealthChanged:Connect(function(b)
		local c = (a.MaxHealth > 0 and a.MaxHealth < 1e5) and a.MaxHealth or 100
		if b < c then
			pcall(function()
				a.Health = c
			end)
		end
	end)
	O.active = true
end
local function ak()
	O.active = false
	if O.hpConn then
		pcall(function()
			O.hpConn:Disconnect()
		end)
		O.hpConn = nil
	end
	local a = O.hum
	if a and a.Parent then
		for b, b in ipairs(z) do
			pcall(function()
				a:SetStateEnabled(b, true)
			end)
		end
	end
	O.hum = nil
end
b.Heartbeat:Connect(function()
	local a = g.AntiDie and ae and not w
	if a and not O.active then
		ad()
	elseif not a and O.active then
		ak()
	end
	local a = f.Character and f.Character:FindFirstChildOfClass("Humanoid")
	if O.active then
		if a ~= O.hum then
			ak()
			return
		end
		for b, b in ipairs(z) do
			local c, d = pcall(a.GetStateEnabled, a, b)
			if c and d then
				pcall(function()
					a:SetStateEnabled(b, false)
				end)
			end
		end
	end
	if g.AntiDie and not w and a and a.Parent then
		local b = a.MaxHealth
		if b > 0 and a.Health > 0 and a.Health < b then
			pcall(function()
				a.Health = b
			end)
		end
	end
end)
local function z()
	if ae then
		return
	end
	ae = true
	k.tpCancelled = true
	local a, b = pcall(function()
		local a = f.Character
		local c = a and a:FindFirstChild("HumanoidRootPart")
		if not c then
			ab("no character")
			return
		end
		local d, e = Y()
		if not d then
			ab("no brainrot (" .. tostring(e) .. ")")
			l("no target: %s", tostring(e))
			return
		end
		A = d
		l(
			"target %s (gen %.0f) plot %s slot %s [%s], %s",
			d.name,
			d.gen,
			d.plot,
			tostring(d.slot),
			r and "locked" or "auto",
			e
		)
		l("target pos (%.1f,%.1f,%.1f)", d.pos.X, d.pos.Y, d.pos.Z)
		E = os.clock() + 12
		H()
		G("DASH")
		ab(d.name)
		local e = os.clock()
		if not ag() and _G.Els_CarpetPulse then
			local a, b = pcall(_G.Els_CarpetPulse, 0.03)
			l("step 1 carpet speed: %s, %.2fs", (a and b) and "done" or "SKIPPED (no carpet)", os.clock() - e)
		end
		local h = os.clock()
		if not y(d.pos) then
			ab("grapple didn't fire: TP cancelled")
			l("TP cancelled: grapple didn't fire")
			return
		end
		l(
			"step 2 grapple: SpeedAllowance %s after %.2fs -> step 3 TP now (%.2fs since step 1)",
			tostring(a:GetAttribute("SpeedAllowance")),
			os.clock() - h,
			os.clock() - e
		)
		k.tpCancelled = false
		local e = d.pos
		local function h(a)
			local b = t(c.Position, a, nil)
			if not b or #b == 0 then
				b = { a }
			end
			l("%d studs : route", math.floor(Vector3.new(a.X - c.Position.X, 0, a.Z - c.Position.Z).Magnitude + 0.5))
			S(c, b, g.Speed)
		end
		local i = e
		if e.Y >= 11 and e.Y <= 23.15 then
			i = Vector3.new(e.X, x - 1, e.Z)
		end
		local i, j = m(c.Position, i, d.name)
		if j and j.Magnitude > 0.1 then
			i = q(i, j)
		end
		l("clone point %.1f, %.1f, %.1f", i.X, i.Y, i.Z)
		G("FLY")
		h(i)
		G("LANDED")
		if c.Parent and (c.Position - i).Magnitude > 15 then
			l("off by %.1f, flying again", (c.Position - i).Magnitude)
			h(i)
		end
		local k = Vector3.new(0, 0, -1)
		if j and j.Magnitude > 0.1 then
			k = Vector3.new(j.X, 0, j.Z)
			k = k.Magnitude < 0.1 and Vector3.new(0, 0, -1) or k.Unit
		end
		local j, m = q(i, j)
		if not string.find(string.lower(m or ""), "laser", 1, true) then
			j = j + k * 0.45
		end
		local function m()
			c.Anchored = false
			c.CFrame = CFrame.new(c.Position, c.Position + k)
			R(c)
		end
		m()
		local o = n(c, j)
		local a = a:FindFirstChildOfClass("Humanoid")
		if a then
			pcall(function()
				a.AutoRotate = false
			end)
		end
		local function q()
			local b = f:FindFirstChild("Backpack")
			local b = b and b:FindFirstChild("Quantum Cloner")
			if b and a then
				pcall(function()
					a:EquipTool(b)
				end)
			end
		end
		q()
		G("CLONE DELAY")
		local a = g.CloneDelay + p()
		for d = 1, 2 do
			local e = os.clock()
			local f = false
			local g = false
			repeat
				b.Heartbeat:Wait()
				f = not c.Parent or (c.Position - i).Magnitude > 6
				if not f then
					local a = j - c.Position
					if not g and a.Magnitude > 0.65 and a.Magnitude <= 6 then
						c.AssemblyLinearVelocity = a.Unit * math.min(60, a.Magnitude * 8)
					else
						g = true
						c.AssemblyLinearVelocity = Vector3.zero
					end
					c.AssemblyAngularVelocity = Vector3.zero
					c.CFrame = CFrame.new(c.Position, c.Position + k)
				end
			until f or os.clock() - e >= a
			if not f then
				break
			end
			if o then
				pcall(o, true)
			end
			if d == 2 then
				l("pushed back before clone")
				ab("pushed back")
				return
			end
			l("pushback, re-fly")
			h(i)
			m()
			o = n(c, j)
			q()
		end
		G("CLONE")
		local b, h, i = C(e)
		if o then
			pcall(o, false)
		end
		pcall(function()
			local a = f.Character and f.Character:FindFirstChildOfClass("Humanoid")
			if a then
				a.AutoRotate = true
			end
		end)
		if not b then
			ab("no clone swap: stopped (no GTB into lasers)")
			l("stopped: no swap, GTB skipped")
			return
		end
		l("cloned after %.2fs delay", a)
		af = true
		if not g.AutoGrab then
			task.spawn(aj, d)
		end
		G("GTB")
		local a = s(d, h, i)
		G("AFTER GTB", 3)
		l(
			"gtb: %s, %.1f studs from the brainrot",
			a and "PICKED UP" or "no pickup",
			(c.Position - e).Magnitude
		)
		ab((a and "picked up: " or "landed: ") .. d.name)
	end)
	if not a then
		l("error: %s", tostring(b))
		ab("error, see log")
	end
	pcall(function()
		local a = f.Character and f.Character:FindFirstChildOfClass("Humanoid")
		if a then
			a.AutoRotate = true
		end
	end)
	task.delay(3, function()
		E = 0
	end)
	af = false
	A = nil
	ae = false
end
task.spawn(function()
	while true do
		task.wait(0.1)
		if not (g.AutoGrab and not an and not w) then
			continue
		end
		if ae and not af then
			continue
		end
		if ai() == -1 then
			continue
		end
		local a = f.Character
		local b = a and a:FindFirstChildOfClass("Humanoid")
		local a = a and a:FindFirstChild("HumanoidRootPart")
		if not (b and a and b.Health > 0) then
			continue
		end
		local b = Z(0.5)
		local b = A or (_(b))
		if b and (not b.model or b.model.Parent) and (b.pos - a.Position).Magnitude <= g.GrabRadius then
			local a, b = pcall(ao, b, A and "tp" or (r and "locked" or "target #1"))
			if not a then
				an = false
				l("auto grab error: %s", tostring(b))
			end
		end
	end
end)
task.spawn(function()
	local a = game:GetService("ContentProvider")
	local b = setmetatable({}, { __mode = "k" })
	local function c()
		local c = {}
		local d = { f:FindFirstChild("Backpack"), f.Character }
		for a, a in ipairs(d) do
			if a then
				for a, a in ipairs(a:GetChildren()) do
					if
						a:IsA("Tool")
						and not b[a]
						and (table.find(j, a.Name) or a.Name == "Grapple Hook" or a.Name == "Quantum Cloner")
					then
						b[a] = true
						c[#c + 1] = a
					end
				end
			end
		end
		if #c == 0 then
			return
		end
		local b = os.clock()
		pcall(function()
			a:PreloadAsync(c)
		end)
		local a = {}
		for b, b in ipairs(c) do
			a[#a + 1] = b.Name
		end
		l("preload: %s in %.2fs", table.concat(a, ", "), os.clock() - b)
	end
	for a = 1, 20 do
		c()
		task.wait(0.5)
	end
	f.CharacterAdded:Connect(function()
		task.wait(1)
		c()
	end)
end)
task.spawn(function()
	if not g.AutoTPLoad then
		return
	end
	l("auto TP on load: ON, waiting for character, tools and a target")
	local a, c, d, e = os.clock(), "", 0, 0
	local h, i, j, m
	while os.clock() - a < 90 and e < 3 do
		b.Heartbeat:Wait()
		if not g.AutoTPLoad then
			l("auto TP on load: turned off, stopped")
			return
		end
		local b = f.Character
		local f = b and b:FindFirstChildOfClass("Humanoid")
		local b = b and b:FindFirstChild("HumanoidRootPart")
		if not m and f and b and f.Health > 0 and not ae and F() and type(_G.Els_CarpetPrep) == "function" then
			m = true
			task.spawn(function()
				local b = os.clock()
				local c, d = pcall(_G.Els_CarpetPrep, true)
				l(
					"auto TP on load: carpet pre-activated on load (%s) %.2fs after load, in %.2fs",
					(c and d) and d.Name or "FAILED",
					b - a,
					os.clock() - b
				)
			end)
		end
		local g = Z(0.1)
		local m = _(g)
		local n
		if not (f and b and f.Health > 0) then
			n = "character"
		elseif ae then
			n = "a TP is already running"
		elseif ah() then
			n = "you're carrying a brainrot"
		elseif not u("Grapple Hook") then
			n = "Grapple Hook not in backpack"
		elseif not F() then
			n = "no fly item (carpet...)"
		elseif not m then
			n = "no target in the list"
		end
		if not n and e == 0 and not r then
			local a = os.clock()
			local b = #g .. "|" .. tostring(m.name) .. "|" .. tostring(m.gen)
			h = h or a
			if b ~= i then
				i, j = b, a
			end
			if a - j < 0.5 and a - h < 3 then
				n = "brainrot list still loading"
			end
		end
		if n then
			if n ~= c or os.clock() - d > 5 then
				l("auto TP on load: waiting (%s)", n)
				c, d = n, os.clock()
			end
		else
			e += 1
			l("auto TP on load: run %d (%.1f s after load)", e, os.clock() - a)
			pcall(z)
			if not k.tpCancelled then
				l("auto TP on load: done")
				return
			end
			l("auto TP on load: run %d cancelled, retrying", e)
			task.wait(0.4)
		end
	end
	l("auto TP on load: gave up (%s)", e >= 3 and "3 runs cancelled" or ("still waiting: " .. c))
end)
local function k()
	local a = 0
	b.Heartbeat:Connect(function()
		if not g.InfJump or ae then
			return
		end
		local b = os.clock()
		if b - a < 0.1 then
			return
		end
		local c = f.Character
		local e = c and c:FindFirstChild("HumanoidRootPart")
		local c = c and c:FindFirstChildOfClass("Humanoid")
		if not (e and c) or c.Health <= 0 then
			return
		end
		if d:GetFocusedTextBox() then
			return
		end
		if not (d:IsKeyDown(Enum.KeyCode.Space) or c.Jump) then
			return
		end
		a = b
		local a = e.AssemblyLinearVelocity
		e.AssemblyLinearVelocity = Vector3.new(a.X, 55, a.Z)
	end)
	local a, c, d, e
	local h, i, j = 0, 0, Vector3.zero
	local function k()
		local a = tonumber(f:GetAttribute("RagdollEndTime"))
		return a ~= nil and a - workspace:GetServerTimeNow() > 0
	end
	local function l()
		local b = a and a:FindFirstChild("HumanoidRootPart")
		if not (a and a:FindFirstChildWhichIsA("Tool") and b) then
			return false
		end
		for a, a in ipairs(b:GetChildren()) do
			if a:IsA("BodyVelocity") or a:IsA("BodyPosition") or a:IsA("BodyGyro") then
				return true
			end
		end
		return false
	end
	local function m()
		if not c then
			return false
		end
		local a = c:GetState()
		return a == Enum.HumanoidStateType.Physics
			or a == Enum.HumanoidStateType.Ragdoll
			or a == Enum.HumanoidStateType.FallingDown
			or a == Enum.HumanoidStateType.GettingUp
			or k()
	end
	local function n()
		if not c then
			return
		end
		pcall(function()
			c:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
		end)
		pcall(function()
			c:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
		end)
	end
	local function o()
		pcall(function()
			local a = f:FindFirstChild("PlayerScripts") and f.PlayerScripts:FindFirstChild("PlayerModule")
			if a then
				require(a):GetControls():Enable()
			end
		end)
	end
	local function p()
		if not a then
			return
		end
		local b = l()
		for a, a in ipairs(a:GetDescendants()) do
			if
				a:IsA("BallSocketConstraint")
				or a:IsA("NoCollisionConstraint")
				or a:IsA("HingeConstraint")
				or (
					a:IsA("Attachment")
					and (a.Name == "A" or a.Name == "B" or string.find(string.lower(a.Name), "ragdoll", 1, true))
				)
			then
				pcall(function()
					a:Destroy()
				end)
			elseif a:IsA("Motor6D") then
				a.Enabled = true
			elseif (a:IsA("BodyVelocity") or a:IsA("BodyPosition") or a:IsA("BodyGyro")) and not b and not ae then
				pcall(function()
					a:Destroy()
				end)
			end
		end
		if e then
			for a, a in ipairs(e:GetPlayingAnimationTracks()) do
				local b = a.Animation and string.lower(a.Animation.Name) or ""
				if b:find("rag") or b:find("fall") or b:find("hurt") or b:find("down") then
					a:Stop(0)
				end
			end
		end
	end
	local function q()
		if not (c and d and a and c.Parent) then
			return
		end
		if k() then
			pcall(function()
				f:SetAttribute("RagdollEndTime", workspace:GetServerTimeNow())
			end)
		end
		local a = os.clock()
		if a - h >= 0.15 then
			h = a
			p()
		end
		if c.PlatformStand then
			c.PlatformStand = false
		end
		if ae then
			return
		end
		if c.Health > 0 and not l() then
			pcall(function()
				c:ChangeState(Enum.HumanoidStateType.Running)
			end)
		end
		pcall(function()
			workspace.CurrentCamera.CameraSubject = c
		end)
	end
	local function h(b)
		a = b
		c = b:WaitForChild("Humanoid", 10)
		d = b:WaitForChild("HumanoidRootPart", 10)
		e = c and c:FindFirstChildOfClass("Animator")
		j = Vector3.zero
		if not c then
			return
		end
		if g.AntiRagdoll then
			n()
		end
		c.StateChanged:Connect(function()
			if g.AntiRagdoll and c == (a and a:FindFirstChildOfClass("Humanoid")) and m() then
				q()
				o()
			end
		end)
	end
	if f.Character then
		task.spawn(h, f.Character)
	end
	f.CharacterAdded:Connect(function(a)
		task.spawn(h, a)
	end)
	f:GetAttributeChangedSignal("RagdollEndTime"):Connect(function()
		if g.AntiRagdoll and k() then
			q()
			o()
		end
	end)
	b.Heartbeat:Connect(function()
		if not g.AntiRagdoll or not (c and c.Parent and d) then
			return
		end
		local a = os.clock()
		if a - i >= 1 then
			i = a
			n()
		end
		if not m() then
			j = d.AssemblyLinearVelocity
			return
		end
		q()
		if ae or an then
			return
		end
		local a = d.AssemblyLinearVelocity
		if a.Magnitude > 60 then
			j = a
			return
		end
		if (a - j).Magnitude > 40 and a.Magnitude > 25 then
			d.AssemblyLinearVelocity = a.Unit * math.min(a.Magnitude, 15)
		end
		j = a
	end)
end
k()
local function k()
	local a = { FlightHold = true, FlightPower = true, FlightSpin = true }
	local c = {}
	for a, a in ipairs(j) do
		c[a] = true
	end
	local function d(a)
		if not (a and a:IsA("Tool")) then
			return false
		end
		if c[a.Name] then
			return true
		end
		local b = string.lower(a.Name)
		if string.find(b, "grapple", 1, true) then
			return false
		end
		return a:GetAttribute("IgnoreAntiCheat") ~= nil
	end
	local function c(a)
		if not a then
			return nil
		end
		for a, a in ipairs(a:GetChildren()) do
			if d(a) then
				return a
			end
		end
		return nil
	end
	local e, h = false, nil
	local i = {}
	local function k()
		local a = f.Character
		return a, a and a:FindFirstChildOfClass("Humanoid"), a and a:FindFirstChild("HumanoidRootPart")
	end
	local function m(b)
		for b, b in ipairs(b:GetChildren()) do
			if a[b.Name] then
				pcall(function()
					b:Destroy()
				end)
			end
		end
	end
	local function n(a)
		local b = a:FindFirstChildOfClass("Animator")
		local a, b = pcall(function()
			return (b or a):GetPlayingAnimationTracks()
		end)
		if not a then
			return
		end
		for a, a in ipairs(b) do
			if string.find(string.lower(a.Name), "sit", 1, true) then
				pcall(function()
					a:Stop()
				end)
			end
		end
	end
	local o = a
	local p = setmetatable({}, { __mode = "k" })
	local function q(a)
		if not a or p[a] ~= nil then
			return
		end
		p[a] = false
		pcall(function()
			a.Activated:Connect(function()
				p[a] = not p[a]
			end)
			a.Unequipped:Connect(function()
				p[a] = false
			end)
		end)
	end
	local function r(a)
		local b, c, d = k()
		if not (a and b and a.Parent == b) then
			return false
		end
		if p[a] then
			return true
		end
		if c and (c.PlatformStand or c:GetState() == Enum.HumanoidStateType.PlatformStanding) then
			return true
		end
		if d then
			for a in pairs(o) do
				if d:FindFirstChild(a) then
					return true
				end
			end
		end
		return false
	end
	_G.Els_CarpetRiding = function()
		local a = k()
		local a = a and c(a)
		return a ~= nil and r(a)
	end
	local p, s, t = nil, 0, 0
	local function u(a, b, c)
		if p == a then
			return os.clock() >= s
		end
		local d = c.Parent
		local b = (d ~= nil and d:GetAttribute("SpeedAllowance") ~= nil)
			or b.PlatformStand
			or b:GetState() == Enum.HumanoidStateType.PlatformStanding
		if not b then
			for a in pairs(o) do
				if c:FindFirstChild(a) then
					b = true
					break
				end
			end
		end
		if not b and os.clock() - t > 2 then
			b = true
			l("carpet speed: mount not confirmed after 2s, starting anyway")
		end
		if b then
			p = a
			s = os.clock() + 0.2
			l("carpet speed: mounted on %s, speed in 0.2s", a.Name)
		end
		return false
	end
	local function o(a)
		q(a)
		if r(a) then
			e, h = true, a
			p, s = a, 0
			l("carpet speed: already riding %s, no click", a.Name)
			return
		end
		p = nil
		t = os.clock()
		local b, b, c = k()
		e, h = true, a
		if c then
			m(c)
		end
		if b then
			n(b)
		end
		pcall(function()
			a:Activate()
		end)
	end
	local function p(b)
		for a, a in ipairs(i) do
			pcall(function()
				a:Disconnect()
			end)
		end
		i = {}
		e, h = false, nil
		if not b then
			return
		end
		i[#i + 1] = b.ChildAdded:Connect(function(a)
			if d(a) then
				q(a)
			end
			if g.CarpetOn and not ae and d(a) then
				o(a)
			end
		end)
		i[#i + 1] = b.ChildRemoved:Connect(function(a)
			if a == h then
				e, h = false, nil
			end
		end)
		local d = b:WaitForChild("HumanoidRootPart", 10)
		if d then
			i[#i + 1] = d.ChildAdded:Connect(function(b)
				if g.CarpetOn and e and a[b.Name] then
					task.defer(function()
						pcall(function()
							b:Destroy()
						end)
					end)
				end
			end)
		end
		local a = c(b)
		if g.CarpetOn and a then
			o(a)
		end
	end
	if f.Character then
		task.spawn(p, f.Character)
	end
	f.CharacterAdded:Connect(function(a)
		task.wait(0.5)
		p(a)
	end)
	local a, i = 0, -99
	local function p()
		local a, g = k()
		if not (a and g) or g.Health <= 0 then
			return
		end
		local c = c(a)
		if not c then
			local e = f:FindFirstChild("Backpack")
			if e then
				local a = e:FindFirstChild("Flying Carpet")
				if a and d(a) then
					c = a
				end
				if not c then
					for a, a in ipairs(j) do
						local a = e:FindFirstChild(a)
						if a and d(a) then
							c = a
							break
						end
					end
				end
				if not c then
					for a, a in ipairs(e:GetChildren()) do
						if d(a) then
							c = a
							break
						end
					end
				end
			end
			if not c then
				l("carpet speed: no carpet in your backpack")
				return
			end
			pcall(function()
				g:EquipTool(c)
			end)
			local d = os.clock()
			while c.Parent ~= a and os.clock() - d < 0.5 do
				b.Heartbeat:Wait()
			end
			if c.Parent ~= a then
				l("carpet speed: could not equip %s", c.Name)
				return
			end
		end
		if not (e and h == c) then
			o(c)
		end
		return c
	end
	_G.Els_CarpetSet = function(a)
		e, h = false, nil
		if not a then
			return
		end
		task.spawn(function()
			local a = p()
			if a then
				l("carpet speed: %s in hand, activated", a.Name)
			end
		end)
	end
	_G.Els_CarpetPulse = function(c)
		i = os.clock()
		local d = os.clock()
		local g, i
		if type(_G.Els_CarpetPrep) == "function" then
			local a, b = pcall(_G.Els_CarpetPrep, false, false)
			local c = f.Character
			if a and b and c and b.Parent == c then
				g, i = b, "activation confirmed"
				e, h = true, b
			end
		end
		if not g then
			g = p()
			i = "activation NOT confirmed"
		end
		if not g then
			return false
		end
		local e = os.clock()
		local f = 0
		a = math.huge
		repeat
			b.Heartbeat:Wait()
			f += 1
		until os.clock() - e >= (c or 0.03) and f >= 2
		a = 0
		l(
			"carpet speed pulse: %s, %s in %.2fs, carpet speed %.2fs / %d frames",
			g.Name,
			i,
			e - d,
			os.clock() - e,
			f
		)
		return true
	end
	b.Heartbeat:Connect(function()
		if not e then
			return
		end
		local a = os.clock() >= a
		if a and (not g.CarpetOn or ae) then
			return
		end
		local b, d, f = k()
		if not (b and d and f) or d.Health <= 0 then
			return
		end
		local b = c(b)
		if not b then
			e = false
			return
		end
		h = b
		if a and not u(b, d, f) then
			return
		end
		m(f)
		n(d)
		local a = d.MoveDirection
		local b = f.AssemblyLinearVelocity
		local c = tonumber(g.CarpetSpeed) or 50
		if a.Magnitude > 0.1 then
			f.AssemblyLinearVelocity = Vector3.new(a.X * c, b.Y, a.Z * c)
		else
			f.AssemblyLinearVelocity = Vector3.new(0, b.Y, 0)
		end
	end)
end
k()
local function j()
	local a = 0.5
	local b = { "Base", "PlotSign", "FriendPanel", "Cash", "Decorations", "Skin", "Unlock", "Purchases" }
	local c = setmetatable({}, { __mode = "k" })
	local d = {}
	local e = setmetatable({}, { __mode = "k" })
	local function f(a)
		local b = e[a]
		if b ~= nil then
			return b
		end
		local b, c = a, false
		for a = 1, 12 do
			if not b or b.Name == "Plots" then
				break
			end
			if string.find(string.lower(b.Name), "laser", 1, true) then
				c = true
				break
			end
			b = b.Parent
		end
		e[a] = c
		return c
	end
	local e = 0
	local function h(b)
		if f(b) then
			return
		end
		if b:IsA("BasePart") then
			if c[b] == nil then
				c[b] = (b.Transparency == a) and 0 or b.Transparency
			end
			local c = c[b]
			if c < 1 then
				local a = c + (1 - c) * a
				if math.abs(b.Transparency - a) > 0.01 then
					b.Transparency = a
				end
			end
		elseif b:IsA("TextLabel") or b:IsA("TextButton") then
			if c[b] == nil then
				local d, e = b.TextTransparency, b.BackgroundTransparency
				c[b] = { text = (d == a) and 0 or d, bg = (e == a) and 0 or e }
			end
			local c = c[b]
			if c.text < 1 then
				b.TextTransparency = c.text + (1 - c.text) * a
			end
			if c.bg < 1 then
				b.BackgroundTransparency = c.bg + (1 - c.bg) * a
			end
		elseif b:IsA("Frame") or b:IsA("ScrollingFrame") then
			if c[b] == nil then
				c[b] = (b.BackgroundTransparency == a) and 0 or b.BackgroundTransparency
			end
			local c = c[b]
			if c < 1 then
				b.BackgroundTransparency = c + (1 - c) * a
			end
		elseif b:IsA("ImageLabel") or b:IsA("ImageButton") then
			if c[b] == nil then
				local d, e = b.ImageTransparency, b.BackgroundTransparency
				c[b] = { img = (d == a) and 0 or d, bg = (e == a) and 0 or e }
			end
			local c = c[b]
			if c.img < 1 then
				b.ImageTransparency = c.img + (1 - c.img) * a
			end
			if c.bg < 1 then
				b.BackgroundTransparency = c.bg + (1 - c.bg) * a
			end
		end
	end
	local function a(a, b)
		if not a or b ~= e then
			return
		end
		pcall(h, a)
		for a, c in ipairs(a:GetDescendants()) do
			pcall(h, c)
			if a % 300 == 0 then
				task.wait()
				if b ~= e then
					return
				end
			end
		end
	end
	local function f(b, c)
		if not b or c ~= e then
			return
		end
		a(b, c)
		if c ~= e then
			return
		end
		d[#d + 1] = b.DescendantAdded:Connect(function(a)
			if c == e then
				pcall(h, a)
			end
		end)
	end
	local function h(a)
		local c = {}
		for b, b in ipairs(b) do
			local a = a:FindFirstChild(b)
			if a then
				c[#c + 1] = a
			end
		end
		local a = a:FindFirstChild("AnimalPodiums")
		if a then
			for a, a in ipairs(a:GetChildren()) do
				for a, a in ipairs(a:GetChildren()) do
					if a.Name == "Claim" then
						c[#c + 1] = a
					elseif a.Name == "Base" then
						local a = a:FindFirstChild("Decorations")
						if a then
							c[#c + 1] = a
						end
					elseif a:IsA("Model") and a.Name ~= "Decorations" then
						c[#c + 1] = a
					end
				end
			end
		end
		return c
	end
	local function i(c, g)
		for a, a in ipairs(h(c)) do
			if g ~= e then
				return
			end
			f(a, g)
		end
		d[#d + 1] = c.ChildAdded:Connect(function(a)
			if g ~= e then
				return
			end
			if table.find(b, a.Name) then
				f(a, g)
			end
		end)
		local b = c:FindFirstChild("AnimalPodiums")
		if b then
			d[#d + 1] = b.ChildAdded:Connect(function()
				if g ~= e then
					return
				end
				task.wait(0.1)
				if g == e then
					for b, b in ipairs(h(c)) do
						a(b, g)
					end
				end
			end)
		end
	end
	local function b(b)
		for a, a in ipairs(d) do
			pcall(function()
				a:Disconnect()
			end)
		end
		d = {}
		e += 1
		local f = e
		if b then
			task.spawn(function()
				while f == e and not workspace:FindFirstChild("Plots") do
					task.wait(0.5)
				end
				local b = workspace:FindFirstChild("Plots")
				if not b or f ~= e then
					return
				end
				for a, a in ipairs(b:GetChildren()) do
					if f ~= e then
						return
					end
					pcall(i, a, f)
					task.wait()
				end
				d[#d + 1] = b.ChildAdded:Connect(function(a)
					if f ~= e then
						return
					end
					task.wait(0.2)
					pcall(i, a, f)
				end)
				while f == e do
					task.wait(4)
					if f ~= e then
						return
					end
					for b, b in ipairs(b:GetChildren()) do
						for b, b in ipairs(h(b)) do
							if f ~= e then
								return
							end
							a(b, f)
						end
						task.wait()
					end
				end
			end)
			l("x-ray ON")
		else
			local a = c
			c = setmetatable({}, { __mode = "k" })
			for a, b in pairs(a) do
				pcall(function()
					if a:IsA("BasePart") then
						a.Transparency = b
					elseif a:IsA("TextLabel") or a:IsA("TextButton") then
						a.TextTransparency = b.text
						a.BackgroundTransparency = b.bg
					elseif a:IsA("Frame") or a:IsA("ScrollingFrame") then
						a.BackgroundTransparency = b
					elseif a:IsA("ImageLabel") or a:IsA("ImageButton") then
						a.ImageTransparency = b.img
						a.BackgroundTransparency = b.bg
					end
				end)
			end
			l("x-ray OFF")
		end
	end
	_G.Els_SetXRay = b
	if g.XRay then
		b(true)
	end
end
j()
local function j()
	if _G.Els_MidClean == false then
		return
	end
	local a = game:GetService("Players")
	local b, c, d, e, f = -472, -347, -115, 235, 150
	local g = {
		IncubatorMachine = true,
		FuseMachine = true,
		XzFusionMECircuit6zX = true,
		HalloweenFuseMachine = true,
		JumpLTMMachine = true,
		SoccerScoreBoard = true,
		CrystalSpinWheel = true,
		EclipseSpinWheel = true,
		EclipseWheel = true,
		RoueEclipse = true,
		Beehive = true,
		CraftingMachine = true,
		EventBoard = true,
		TradePlazaPortal = true,
		LosTraders = true,
		RNGMachine = true,
		Present = true,
		StPatricksPot = true,
		Honey = true,
		rods = true,
		Dev = true,
		CrystalMap = true,
		UFO = true,
		DiggingMachine = true,
		AdminMachine = true,
		TradePlaza = true,
		BrosMachine = true,
	}
	local h = { BrosMachine = true }
	local i = { AdminBoard = true }
	local j = {
		Plots = true,
		Map = true,
		Terrain = true,
		Camera = true,
		RenderedMovingAnimals = true,
		SpawnLocation = true,
		Ground = true,
		Ground_Left = true,
		Ground_Right = true,
		Road = true,
		RoadPanel = true,
		Interacts = true,
		Collisions = true,
	}
	local k = {
		"tunnel",
		"hole",
		"trou",
		"entrance",
		"exit",
		"conveyor",
		"belt",
		"spawner",
		"despawn",
		"gate",
		"pipe",
		"cave",
		"portal",
		"path",
		"walk",
		"animal",
		"brainrot",
		"lane",
		"track",
	}
	local m = type(_G.Els_MidKeep) == "table" and _G.Els_MidKeep or {}
	_G.Els_MidKeep = m
	for a in pairs(i) do
		if not table.find(m, a) then
			m[#m + 1] = a
		end
	end
	local function n(b)
		local c = b.Name
		if j[c] or table.find(m, c) then
			return true
		end
		if string.sub(c, 1, 3) == "Els" or string.sub(c, -6) == "_Clone" then
			return true
		end
		if b:IsA("Camera") or b:IsA("Terrain") or b:GetAttribute("ElsVisual") == true then
			return true
		end
		if b:IsA("Model") and (b:FindFirstChildOfClass("Humanoid") or a:GetPlayerFromCharacter(b)) then
			return true
		end
		local a = string.lower(c)
		for b = 1, #k do
			if string.find(a, k[b], 1, true) then
				return true
			end
		end
		return false
	end
	local function a(a)
		local b = string.lower(a.Name)
		if
			b:find("shop", 1, true)
			or b:find("leaderboard", 1, true)
			or b:find("topearn", 1, true)
			or b:find("topsteal", 1, true)
		then
			return true
		end
		local a, b = pcall(function()
			for a, a in ipairs(a:GetDescendants()) do
				local b = string.lower(a.Name)
				if b:find("leaderboard", 1, true) then
					return true
				end
				if (a:IsA("Model") or a:IsA("Folder")) and b:find("shop", 1, true) then
					return true
				end
				if a:IsA("TextLabel") or a:IsA("TextButton") then
					local a = string.lower(tostring(a.Text))
					if a:find("%f[%a]top ") and not a:find("guaranteed", 1, true) then
						return true
					end
				end
			end
			return false
		end)
		return a and b
	end
	local function j(a)
		local a, b, c = pcall(function()
			if a:IsA("Model") then
				return a:GetBoundingBox()
			end
			if a:IsA("BasePart") then
				return a.CFrame, a.Size
			end
		end)
		if a and b and c then
			return b, c
		end
	end
	local function k(a)
		local a, g = j(a)
		if not a or math.max(g.X, g.Z) > f then
			return false
		end
		local a = a.Position
		return a.X > b and a.X < c and a.Z > d and a.Z < e
	end
	local b
	local function c(a)
		if not (a:IsA("BasePart") and a.CanCollide) or a.Name == "Part" then
			return false
		end
		local b = a.Size
		return math.min(b.X, b.Z) >= 30 and a.Position.Y < 30
	end
	local function d(a)
		if not a.Parent then
			return
		end
		if a:IsA("BasePart") then
			if not c(a) then
				a:Destroy()
			end
			return
		end
		local d = {}
		for a, a in ipairs(a:GetDescendants()) do
			if c(a) then
				d[#d + 1] = a
			end
		end
		if #d > 0 then
			if not (b and b.Parent) then
				b = Instance.new("Folder")
				b.Name = "ElsFloorKeep"
				b:SetAttribute("ElsVisual", true)
				b.Parent = workspace
			end
			for a = 1, #d do
				pcall(function()
					d[a].Parent = b
				end)
			end
		end
		a:Destroy()
	end
	local b = setmetatable({}, { __mode = "k" })
	local c, e = {}, false
	local function f(a, f)
		if b[a] then
			return
		end
		b[a] = true
		l("mid clean: %s (%s)", a:GetFullName(), f)
		if not ae then
			pcall(d, a)
			return
		end
		c[#c + 1] = a
		if e then
			return
		end
		e = true
		task.spawn(function()
			while ae do
				task.wait(0.1)
			end
			local a = c
			c, e = {}, false
			for b = 1, #a do
				pcall(d, a[b])
			end
		end)
	end
	local b = {}
	local function c()
		local a = v
		for a = 1, L * M do
			N[a] = false
		end
		for b = 0, M - 1 do
			local c = K + b * I
			local d = c + I
			for e = 0, L - 1 do
				local f = J + e * I
				local g = f + I
				for h = 1, #D do
					local h = D[h]
					if g > h.minX - a and f < h.maxX + a and d > h.minZ - a and c < h.maxZ + a then
						N[b * L + e + 1] = true
						break
					end
				end
			end
		end
	end
	local function d(a)
		local a, b = j(a)
		if not a then
			return nil
		end
		local b = b * 0.5
		local c, d, e = a.RightVector, a.UpVector, a.LookVector
		local f = math.abs(c.X) * b.X + math.abs(d.X) * b.Y + math.abs(e.X) * b.Z
		local g = math.abs(c.Y) * b.X + math.abs(d.Y) * b.Y + math.abs(e.Y) * b.Z
		local b = math.abs(c.Z) * b.X + math.abs(d.Z) * b.Y + math.abs(e.Z) * b.Z
		local a = a.Position
		return {
			minX = a.X - f,
			maxX = a.X + f,
			minY = a.Y - g - 2.5,
			maxY = a.Y + g + 3,
			minZ = a.Z - b,
			maxZ = a.Z + b,
			clear = a.Y + g + 4,
		}
	end
	local function e(a)
		local d = b[a]
		if not d then
			return
		end
		b[a] = nil
		local b = table.find(D, d)
		if b then
			table.remove(D, b)
		end
		c()
		l("pathfind: %s gone, box removed", a.Name)
	end
	local function j(a)
		if not (a and a.Parent) then
			return
		end
		local d = d(a)
		if not d then
			return
		end
		local f = b[a]
		if f then
			for a, b in pairs(d) do
				f[a] = b
			end
		else
			f = d
			b[a] = f
			D[#D + 1] = f
			a.AncestryChanged:Connect(function()
				if not a:IsDescendantOf(workspace) then
					e(a)
				end
			end)
			task.delay(3, j, a)
		end
		c()
		l("pathfind: avoiding %s  X %.0f..%.0f  Z %.0f..%.0f  top %.0f", a.Name, f.minX, f.maxX, f.minZ, f.maxZ, f.maxY - 3)
	end
	local function b(b, c)
		if _G.Els_MidClean == false or not (b and b.Parent) then
			return
		end
		local d = b.Name
		if i[d] then
			j(b)
			return
		end
		if h[d] then
			f(b, "name")
			return
		end
		if n(b) then
			return
		end
		if g[d] then
			if not a(b) then
				f(b, "name")
			end
			return
		end
		if c or not (b:IsA("Model") or b:IsA("BasePart")) then
			return
		end
		if k(b) and not a(b) then
			f(b, "middle")
		end
	end
	local a = {}
	local function c(c, d)
		if a[c] then
			return
		end
		a[c] = true
		c.ChildAdded:Connect(function(a)
			if g[a.Name] then
				task.defer(b, a, d)
			else
				task.delay(0.5, b, a, d)
			end
		end)
		for a, a in ipairs(c:GetChildren()) do
			b(a, d)
		end
	end
	task.spawn(function()
		c(workspace)
		local a = workspace:FindFirstChild("Map")
		if a then
			c(a)
		else
			local a
			a = workspace.ChildAdded:Connect(function(b)
				if b.Name == "Map" then
					a:Disconnect()
					task.defer(c, b)
				end
			end)
		end
		if not game:IsLoaded() then
			game.Loaded:Wait()
		end
		task.wait(1)
		for a, a in ipairs(workspace:GetChildren()) do
			b(a)
		end
		a = workspace:FindFirstChild("Map")
		if a then
			for a, a in ipairs(a:GetChildren()) do
				b(a)
			end
		end
		local a = workspace:FindFirstChild("Plots")
		for b in pairs(h) do
			local b = workspace:FindFirstChild(b, true)
			if b and b.Parent and not (a and b:IsDescendantOf(a)) then
				c(b.Parent, true)
			end
		end
		for b in pairs(i) do
			local b = workspace:FindFirstChild(b, true)
			if b and b.Parent and not (a and b:IsDescendantOf(a)) then
				c(b.Parent, true)
			end
		end
	end)
end
j()
local function c()
	local a = false
	local function c(b)
		if not g.AutoKick or a then
			return
		end
		a = true
		l("auto kick: %s -> kick", b)
		task.spawn(function()
			pcall(function()
				f:Kick("")
			end)
		end)
	end
	local d, e = nil, -math.huge
	local function h()
		if d and os.clock() - e < 5 then
			return d
		end
		e = os.clock()
		local a = W()
		if type(a) == "table" then
			for a, b in pairs(a) do
				if type(a) == "string" and #a >= 32 and type(b) == "table" and V(b) then
					d = a
					return a
				end
			end
		end
		local a = workspace:FindFirstChild("Plots")
		if a then
			for a, a in ipairs(a:GetChildren()) do
				if P(a) then
					d = a.Name
					return a.Name
				end
			end
		end
		return d
	end
	local function d()
		local a = h()
		local b = W()
		local a = a and type(b) == "table" and b[a]
		local a = type(a) == "table" and U(a, "AnimalList")
		if type(a) ~= "table" then
			return nil
		end
		local b = 0
		for a, a in pairs(a) do
			if type(a) == "table" then
				b += 1
			end
		end
		return b
	end
	local function e()
		local a = h()
		local b = workspace:FindFirstChild("Plots")
		local a = b and a and b:FindFirstChild(a)
		local b = f.Character and f.Character:FindFirstChild("HumanoidRootPart")
		if not (a and b) then
			return false
		end
		local c = {}
		for b, b in ipairs(game:GetService("CollectionService"):GetTagged("PlotDeliveryHitbox")) do
			if b:IsA("BasePart") and b:IsDescendantOf(a) then
				c[#c + 1] = b
			end
		end
		if #c == 0 then
			local a = a:FindFirstChild("DeliveryHitbox", true)
			if a and a:IsA("BasePart") then
				c[1] = a
			end
		end
		for a, a in ipairs(c) do
			local b = a.CFrame:PointToObjectSpace(b.Position)
			local a = a.Size / 2 + Vector3.new(4, 6, 4)
			if math.abs(b.X) <= a.X and math.abs(b.Y) <= a.Y and math.abs(b.Z) <= a.Z then
				return true
			end
		end
		return false
	end
	local function h(a)
		if type(a) ~= "string" or a == "" then
			return false
		end
		local a = string.lower(a)
		return string.find(a, "you stole", 1, true) ~= nil or string.find(a, "vous avez vol", 1, true) ~= nil
	end
	local function i(b)
		if a or not g.AutoKick or not b.Parent then
			return
		end
		if (b:IsA("TextLabel") or b:IsA("TextButton")) and h(b.Text) then
			c("steal message")
		end
	end
	local h = f:WaitForChild("PlayerGui")
	h.DescendantAdded:Connect(function(b)
		if a or not g.AutoKick then
			return
		end
		i(b)
		task.defer(i, b)
	end)
	local h, i = nil, 0
	local function j()
		if ah() then
			local a, b = pcall(d)
			h = a and b or nil
			i = math.huge
		elseif i == math.huge then
			i = os.clock() + 2
			local b = f.Character and f.Character:FindFirstChildOfClass("Humanoid")
			if g.AutoKick and not a and b and b.Health > 0 then
				local a, b = pcall(e)
				if a and b then
					c("delivered")
				end
			end
		end
	end
	f:GetAttributeChangedSignal("Stealing"):Connect(j)
	local function e(a)
		if a then
			a:GetAttributeChangedSignal("Stealing"):Connect(j)
		end
	end
	f.CharacterAdded:Connect(e)
	e(f.Character)
	j()
	b.Heartbeat:Connect(function()
		if a or not g.AutoKick or h == nil then
			return
		end
		if os.clock() > i then
			h = nil
			return
		end
		local a, b = pcall(d)
		if a and type(b) == "number" and b > h then
			h = nil
			c("animal added to your plot")
		end
	end)
end
c()
local function c()
	local a = {}
	local c = setmetatable({}, { __mode = "k" })
	local function d(a)
		local b = a:FindFirstChild("Base", true)
		if b and b:IsA("BasePart") then
			return b
		end
		local b = a:FindFirstChild("MainRoot", true)
		if b and b:IsA("BasePart") then
			return b
		end
		if a:IsA("Model") then
			return a.PrimaryPart or a:FindFirstChildWhichIsA("BasePart")
		end
		return a:IsA("BasePart") and a or nil
	end
	local function e(a)
		local b = a:FindFirstChild("RemainingTime", true)
		if b and b:IsA("TextLabel") then
			return b
		end
		for a, a in ipairs(a:GetDescendants()) do
			if a:IsA("TextLabel") and a.Name ~= "ElsBaseTimerText" then
				local b = a.Text or ""
				if string.find(b, "%d+s") or string.find(b, "%d+:%d%d") or string.find(b, "Unlocked", 1, true) then
					return a
				end
			end
		end
		return nil
	end
	local function f(a)
		if c[a] then
			return c[a]
		end
		local b = Instance.new("BillboardGui")
		b.Name = "ElsBaseTimer"
		b.Size = UDim2.fromOffset(180, 42)
		b.StudsOffset = Vector3.new(0, 7, 0)
		b.AlwaysOnTop = true
		b.LightInfluence = 0
		b.MaxDistance = 1500
		b.ResetOnSpawn = false
		local d = Instance.new("TextLabel")
		d.Name = "ElsBaseTimerText"
		d.BackgroundTransparency = 1
		d.Size = UDim2.fromScale(1, 1)
		d.Font = Enum.Font.GothamBlack
		d.TextSize = 26
		d.TextColor3 = Color3.fromRGB(255, 255, 255)
		d.TextStrokeColor3 = Color3.new(0, 0, 0)
		d.TextStrokeTransparency = 0.25
		d.Text = ""
		d.Parent = b
		b.Parent = a
		local a = { gui = b, label = d, src = nil, nextScan = 0, part = nil }
		c[b] = a
		return a
	end
	local function h()
		local b = workspace:FindFirstChild("Plots")
		if not b then
			return
		end
		local c = {}
		for b, b in ipairs(b:GetChildren()) do
			c[b] = true
			local h = a[b]
			if not h then
				h = f(b)
				a[b] = h
			end
			h.gui.Enabled = g.BaseTimer
			if g.BaseTimer then
				if not (h.part and h.part.Parent) then
					h.part = d(b)
					h.gui.Adornee = h.part
				end
				if not (h.src and h.src.Parent) and os.clock() >= h.nextScan then
					h.src = e(b)
					h.nextScan = os.clock() + 1
				end
				local a = h.src and h.src.Text or ""
				local b = P(b)
				if a == "" or a == "0s" or string.find(string.lower(a), "unlock", 1, true) then
					h.label.Text = b and "YOUR BASE" or "OPEN"
					h.label.TextColor3 = b and Color3.fromRGB(130, 195, 255) or Color3.fromRGB(115, 240, 155)
				else
					h.label.Text = a
					h.label.TextColor3 = b and Color3.fromRGB(130, 195, 255) or Color3.fromRGB(255, 215, 95)
				end
			end
		end
		for b, d in pairs(a) do
			if not c[b] then
				if d.gui then
					pcall(function()
						d.gui:Destroy()
					end)
				end
				a[b] = nil
			end
		end
	end
	local a = 0
	b.Heartbeat:Connect(function()
		local b = os.clock()
		if b - a < 0.2 then
			return
		end
		a = b
		pcall(h)
	end)
end
c()
local function c(a)
	if a >= 1e12 then
		return string.format("$%.1fT/s", a / 1e12)
	end
	if a >= 1e9 then
		return string.format("$%.1fB/s", a / 1e9)
	end
	if a >= 1e6 then
		return string.format("$%.1fM/s", a / 1e6)
	end
	if a >= 1e3 then
		return string.format("$%.1fK/s", a / 1e3)
	end
	if a > 0 then
		return string.format("$%.0f/s", a)
	end
	return ""
end
local function e()
	local a = f:FindFirstChild("PlayerGui")
	if not a then
		return nil
	end
	local a = a:FindFirstChild("ElsMiniTP")
	if a then
		a:Destroy()
	end
	local a = Instance.new("ScreenGui")
	a.Name = "ElsMiniTP"
	a.ResetOnSpawn = false
	a.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	local b = pcall(function()
		a.Parent = gethui and gethui() or game:GetService("CoreGui")
	end)
	if not b or not a.Parent then
		a.Parent = f:FindFirstChild("PlayerGui")
	end
	return a
end
local f = e()
if not f then
	l("GUI failed to create")
	return
end
local e = {
	bg = Color3.fromRGB(15, 17, 23),
	surface = Color3.fromRGB(22, 26, 35),
	surface2 = Color3.fromRGB(30, 35, 47),
	border = Color3.fromRGB(48, 55, 74),
	accent = Color3.fromRGB(88, 150, 255),
	accentSoft = Color3.fromRGB(36, 56, 94),
	green = Color3.fromRGB(72, 204, 130),
	amber = Color3.fromRGB(245, 182, 66),
	red = Color3.fromRGB(235, 92, 92),
	text = Color3.fromRGB(238, 241, 248),
	muted = Color3.fromRGB(132, 141, 162),
	dim = Color3.fromRGB(82, 90, 108),
}
local function i(a, b, c, d)
	local a = Instance.new(a)
	for b, c in pairs(b or {}) do
		a[b] = c
	end
	for b, c in ipairs(d or {}) do
		c.Parent = a
	end
	if c then
		a.Parent = c
	end
	return a
end
local function j(a, b)
	local b = Instance.new("UICorner", a)
	b.CornerRadius = UDim.new(0, 6)
	return b
end
local function k(a, b, c)
	local c = Instance.new("UIStroke", a)
	c.Color = b or e.border
	c.Thickness = 1
	c.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	return c
end
local function m(a, b, c)
	local c = Instance.new("UIPadding", a)
	c.PaddingLeft = UDim.new(0, b)
	c.PaddingRight = UDim.new(0, b)
	c.PaddingTop = UDim.new(0, 0)
	c.PaddingBottom = UDim.new(0, 0)
	return c
end
local function n(a, b)
	local c = false
	local d, e
	a.InputBegan:Connect(function(a)
		if a.UserInputType == Enum.UserInputType.MouseButton1 or a.UserInputType == Enum.UserInputType.Touch then
			c = true
			d = a.Position
			e = b.Position
			a.Changed:Connect(function()
				if a.UserInputState == Enum.UserInputState.End then
					c = false
				end
			end)
		end
	end)
	d.InputChanged:Connect(function(a)
		if
			c
			and (a.UserInputType == Enum.UserInputType.MouseMovement or a.UserInputType == Enum.UserInputType.Touch)
		then
			local a = a.Position - d
			b.Position = UDim2.new(e.X.Scale, e.X.Offset + a.X, e.Y.Scale, e.Y.Offset + a.Y)
		end
	end)
end
local o = {}
local function p()
	for a, a in ipairs(o) do
		pcall(a)
	end
end
local q = {}
local s = i("Frame", {
	Name = "Window",
	Size = UDim2.fromOffset(330, 560),
	Position = UDim2.new(0, 22, 0.5, -280),
	BackgroundColor3 = e.bg,
	BorderSizePixel = 0,
	ClipsDescendants = true,
}, f)
j(s, 10)
k(s, e.border, 1)
local u = i("Frame", {
	Size = UDim2.new(1, 0, 0, 38),
	BackgroundColor3 = e.surface,
	BorderSizePixel = 0,
}, s)
i("Frame", {
	Size = UDim2.new(1, 0, 0, 1),
	Position = UDim2.new(0, 0, 1, -1),
	BackgroundColor3 = e.border,
	BorderSizePixel = 0,
}, u)
i("Frame", {
	Size = UDim2.fromOffset(8, 8),
	Position = UDim2.new(0, 12, 0.5, -4),
	BackgroundColor3 = e.accent,
	BorderSizePixel = 0,
}, u)
j(u:FindFirstChildOfClass("Frame"), 4)
i("TextLabel", {
	Size = UDim2.new(1, -120, 1, 0),
	Position = UDim2.fromOffset(26, 0),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	TextSize = 14,
	TextColor3 = e.text,
	TextXAlignment = Enum.TextXAlignment.Left,
	Text = "ELS HUB",
}, u)
local v = i("TextButton", {
	Size = UDim2.fromOffset(24, 24),
	Position = UDim2.new(1, -58, 0.5, -12),
	BackgroundColor3 = e.surface2,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	TextSize = 14,
	TextColor3 = e.muted,
	Text = "-",
	AutoButtonColor = false,
}, u)
j(v, 5)
local w = i("TextButton", {
	Size = UDim2.fromOffset(24, 24),
	Position = UDim2.new(1, -30, 0.5, -12),
	BackgroundColor3 = e.surface2,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	TextSize = 12,
	TextColor3 = e.muted,
	Text = "x",
	AutoButtonColor = false,
}, u)
j(w, 5)
n(u, s)
local u = true
local function y()
	u = not u
	s.Visible = u
end
v.MouseButton1Click:Connect(y)
w.MouseButton1Click:Connect(function()
	s.Visible = false
	u = false
end)
local v = i("Frame", {
	Size = UDim2.new(1, -16, 0, 26),
	Position = UDim2.fromOffset(8, 44),
	BackgroundColor3 = e.surface,
	BorderSizePixel = 0,
}, s)
j(v, 6)
k(v, e.border, 1)
local w = i("Frame", {
	Size = UDim2.new(1, 0, 1, -78),
	Position = UDim2.fromOffset(0, 76),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
}, s)
local s, A, B = {}, {}, 0
local function C(a)
	for b, c in ipairs(s) do
		local b = b == a
		c.BackgroundColor3 = b and e.accent or e.surface
		c.TextColor3 = b and Color3.new(1, 1, 1) or e.muted
		A[b].Visible = b
	end
end
local function D(a)
	B += 1
	local b = B
	local c = i("TextButton", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = e.surface,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		TextSize = 11,
		TextColor3 = e.muted,
		Text = string.upper(a),
		AutoButtonColor = false,
	}, v)
	j(c, 5)
	s[b] = c
	local a = i("ScrollingFrame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = e.border,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		Visible = false,
	}, w)
	m(a, 10, 6)
	i("UIListLayout", {
		Padding = UDim.new(0, 6),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, a)
	A[b] = a
	for a, c in ipairs(s) do
		c.Size = UDim2.new(1 / B, -4, 1, -4)
		c.Position = UDim2.new((a - 1) / B, 2, 0, 2)
	end
	c.MouseButton1Click:Connect(function()
		C(b)
	end)
	if b == 1 then
		C(1)
	end
	return a
end
local function s(a, b)
	return i("TextLabel", {
		Size = UDim2.new(1, 0, 0, 16),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 10,
		TextColor3 = e.muted,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = string.upper(b),
	}, a)
end
local function v(a, b)
	local b = i("Frame", {
		Size = UDim2.new(1, 0, 0, b or 0),
		AutomaticSize = b and Enum.AutomaticSize.None or Enum.AutomaticSize.Y,
		BackgroundColor3 = e.surface,
		BorderSizePixel = 0,
	}, a)
	j(b, 7)
	k(b, e.border, 1)
	m(b, 10, 8)
	i("UIListLayout", {
		Padding = UDim.new(0, 6),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, b)
	return b
end
local function w(a, b, c)
	local a = i("Frame", {
		Size = UDim2.new(1, 0, 0, c or 28),
		BackgroundTransparency = 1,
	}, a)
	i("TextLabel", {
		Size = UDim2.new(1, -110, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		TextSize = 12,
		TextColor3 = e.text,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = b,
	}, a)
	return a
end
local function A(a, b, c, d)
	local a = w(a, b, 28)
	local b = i("TextButton", {
		Size = UDim2.fromOffset(42, 22),
		Position = UDim2.new(1, -42, 0.5, -11),
		BackgroundColor3 = e.surface2,
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
	}, a)
	j(b, 11)
	k(b, e.border, 1)
	local f = i("Frame", {
		Size = UDim2.fromOffset(16, 16),
		Position = UDim2.fromOffset(3, 3),
		BackgroundColor3 = e.muted,
		BorderSizePixel = 0,
	}, b)
	j(f, 8)
	local function a()
		local a = g[c] == true
		b.BackgroundColor3 = a and e.accent or e.surface2
		f.Position = a and UDim2.fromOffset(23, 3) or UDim2.fromOffset(3, 3)
		f.BackgroundColor3 = a and Color3.new(1, 1, 1) or e.muted
	end
	o[#o + 1] = a
	a()
	b.MouseButton1Click:Connect(function()
		g[c] = not (g[c] == true)
		a()
		h()
		if d then
			d(g[c])
		end
	end)
end
local function B(a, b, c, f, j, k, l)
	local a = i("Frame", {
		Size = UDim2.new(1, 0, 0, 42),
		BackgroundTransparency = 1,
	}, a)
	i("TextLabel", {
		Size = UDim2.new(1, -60, 0, 18),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		TextSize = 12,
		TextColor3 = e.text,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = b,
	}, a)
	local b = i("TextLabel", {
		Size = UDim2.new(0, 60, 0, 18),
		Position = UDim2.new(1, -60, 0, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		TextColor3 = e.accent,
		TextXAlignment = Enum.TextXAlignment.Right,
		Text = "",
	}, a)
	local m = i("Frame", {
		Size = UDim2.new(1, 0, 0, 6),
		Position = UDim2.fromOffset(0, 26),
		BackgroundColor3 = e.surface2,
		BorderSizePixel = 0,
	}, a)
	j(m, 3)
	local n = i("Frame", {
		Size = UDim2.fromScale(0, 1),
		BackgroundColor3 = e.accent,
		BorderSizePixel = 0,
	}, m)
	j(n, 3)
	local a = i("Frame", {
		Size = UDim2.fromOffset(14, 14),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0, 0, 0.5, 0),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
	}, m)
	j(a, 7)
	local function p(c)
		local c = math.clamp((c - f) / (j - f), 0, 1)
		n.Size = UDim2.fromScale(c, 1)
		a.Position = UDim2.new(c, 0, 0.5, 0)
		b.Text = string.format(k or "%g", g[c])
	end
	local function q()
		p(tonumber(g[c]) or f)
	end
	o[#o + 1] = q
	q()
	local b = false
	local function a(a)
		local b = m.AbsoluteSize.X
		if b <= 0 then
			return
		end
		local a = math.clamp((a - m.AbsolutePosition.X) / b, 0, 1)
		local a = f + a * (j - f)
		local b = 1 / (10 ^ 2)
		a = math.floor(a / b + 0.5) * b
		g[c] = a
		p(a)
	end
	m.InputBegan:Connect(function(c)
		if c.UserInputType == Enum.UserInputType.MouseButton1 or c.UserInputType == Enum.UserInputType.Touch then
			b = true
			a(c.Position.X)
			c.Changed:Connect(function()
				if c.UserInputState == Enum.UserInputState.End then
					b = false
					h()
					if l then
						l(g[c])
					end
				end
			end)
		end
	end)
	d.InputChanged:Connect(function(c)
		if b and (c.UserInputType == Enum.UserInputType.MouseMovement or c.UserInputType == Enum.UserInputType.Touch) then
			a(c.Position.X)
		end
	end)
end
local function E(a, b, c)
	local a = w(a, b, 28)
	local b = i("TextButton", {
		Size = UDim2.fromOffset(96, 22),
		Position = UDim2.new(1, -96, 0.5, -11),
		BackgroundColor3 = e.surface2,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		TextSize = 11,
		TextColor3 = e.text,
		Text = "",
		AutoButtonColor = false,
	}, a)
	j(b, 5)
	k(b, e.border, 1)
	local d = false
	local function a()
		if d then
			b.Text = "..."
			b.TextColor3 = e.amber
		else
			local a = c()
			b.Text = (a and a ~= "") and a or "None"
			b.TextColor3 = (a and a ~= "") and e.text or e.dim
		end
	end
	o[#o + 1] = a
	a()
	b.MouseButton1Click:Connect(function()
		if d then
			return
		end
		d = true
		a()
		q[#q + 1] = function(b)
			d = false
			c(b)
			a()
		end
	end)
end
local F = D("TP")
local G = D("Grab")
local H = D("Move")
local I = D("Misc")
s(F, "Teleport")
local J = v(F)
local K = i("TextButton", {
	Size = UDim2.new(1, 0, 0, 36),
	BackgroundColor3 = e.accent,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	TextSize = 13,
	TextColor3 = Color3.new(1, 1, 1),
	Text = "TP TO TARGET",
	AutoButtonColor = false,
}, J)
j(K, 6)
K.MouseButton1Click:Connect(function()
	task.spawn(z)
end)
aa = i("TextLabel", {
	Size = UDim2.new(1, 0, 0, 16),
	BackgroundTransparency = 1,
	Font = Enum.Font.Gotham,
	TextSize = 11,
	TextColor3 = e.muted,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextTruncate = Enum.TextTruncate.AtEnd,
	Text = "idle",
}, J)
s(F, "Target")
local J = v(F)
local L = i("Frame", {
	Size = UDim2.new(1, 0, 0, 26),
	BackgroundTransparency = 1,
}, J)
local M = i("TextLabel", {
	Size = UDim2.new(1, -64, 1, 0),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	TextSize = 12,
	TextColor3 = e.text,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextTruncate = Enum.TextTruncate.AtEnd,
	Text = "Auto (highest)",
}, L)
local N = i("TextButton", {
	Size = UDim2.fromOffset(58, 22),
	Position = UDim2.new(1, -58, 0.5, -11),
	BackgroundColor3 = e.surface2,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	TextSize = 11,
	TextColor3 = e.muted,
	Text = "Auto",
	AutoButtonColor = false,
}, L)
j(N, 5)
k(N, e.border, 1)
N.MouseButton1Click:Connect(function()
	r = nil
	Q += 1
end)
local L = i("Frame", {
	Size = UDim2.new(1, 0, 0, 180),
	BackgroundTransparency = 1,
}, J)
i("UIListLayout", {
	Padding = UDim.new(0, 4),
	SortOrder = Enum.SortOrder.LayoutOrder,
}, L)
local J = {}
for a = 1, 6 do
	local b = i("TextButton", {
		Size = UDim2.new(1, 0, 0, 26),
		BackgroundColor3 = e.surface2,
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
		Visible = false,
	}, L)
	j(b, 5)
	local c = k(b, e.border, 1)
	local d = i("TextLabel", {
		Size = UDim2.new(1, -86, 1, 0),
		Position = UDim2.fromOffset(8, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		TextSize = 12,
		TextColor3 = e.text,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Text = "",
	}, b)
	local f = i("TextLabel", {
		Size = UDim2.fromOffset(74, 26),
		Position = UDim2.new(1, -80, 0, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 11,
		TextColor3 = e.green,
		TextXAlignment = Enum.TextXAlignment.Right,
		Text = "",
	}, b)
	J[a] = { btn = b, stroke = c, name = d, gen = f, item = nil }
	b.MouseButton1Click:Connect(function()
		local a = J[a].item
		if not a then
			return
		end
		local b = T(a)
		if r and r.key == b then
			r = nil
		else
			r = { key = b, name = a.name }
		end
		Q += 1
	end)
end
s(F, "TP Tuning")
local F = v(F)
B(F, "Fly speed", "Speed", 100, 700, "%.0f")
B(F, "GTB speed", "GtbSpeed", 30, 400, "%.0f")
B(F, "Clone delay", "CloneDelay", 0.05, 1.5, "%.2fs")
A(F, "Auto TP on load", "AutoTPLoad")
A(F, "SpeedAllowance cap", "SAGov")
B(F, "SA multiplier", "SAMult", 1.0, 2.5, "%.2fx")
s(G, "Auto Grab")
local F = v(G)
A(F, "Auto grab", "AutoGrab")
B(F, "Grab radius", "GrabRadius", 5, 80, "%.0f")
B(F, "Hold time", "GrabTime", 0.2, 3.0, "%.2fs")
local G = i("Frame", {
	Size = UDim2.new(1, 0, 0, 24),
	BackgroundColor3 = e.surface2,
	BorderSizePixel = 0,
}, F)
j(G, 5)
local L = i("Frame", {
	Size = UDim2.fromScale(0, 1),
	BackgroundColor3 = e.green,
	BorderSizePixel = 0,
}, G)
j(L, 5)
local O = i("TextLabel", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	TextSize = 11,
	TextColor3 = e.text,
	Text = "No grab active",
}, G)
ac = function(a, b)
	b = math.clamp(tonumber(b) or 0, 0, 1)
	L.Size = UDim2.fromScale(b, 1)
	if a and a ~= "" then
		O.Text = string.format("%s  (%d%%)", a, math.floor(b * 100 + 0.5))
	else
		O.Text = "No grab active"
	end
end
s(H, "Carpet Speed")
local F = v(H)
A(F, "Carpet speed", "CarpetOn", function(a)
	if _G.Els_CarpetSet then
		_G.Els_CarpetSet(a)
	end
end)
B(F, "Carpet speed value", "CarpetSpeed", 16, 400, "%.0f")
s(H, "Movement & Defense")
local F = v(H)
A(F, "Infinite jump", "InfJump")
A(F, "Anti ragdoll", "AntiRagdoll")
A(F, "Anti die", "AntiDie")
A(F, "Unwalk (no walk anim)", "Unwalk", function(a)
	_G.Els_Unwalk = a
end)
A(F, "Carpet normal pose", "CarpetAnim", function(a)
	_G.Els_CarpetNormalAnim = a
end)
s(I, "Visuals & Automation")
local F = v(I)
A(F, "X-Ray plots", "XRay", function(a)
	if _G.Els_SetXRay then
		_G.Els_SetXRay(a)
	end
end)
A(F, "Base timers", "BaseTimer")
A(F, "Auto kick on steal", "AutoKick")
s(I, "Keybinds")
local F = v(I)
E(F, "TP key", function(a)
	if a ~= nil then
		g.Key = a
		h()
	end
	return g.Key
end)
E(F, "Toggle menu", function(a)
	if a ~= nil then
		g.Binds.ToggleUI = a
		h()
	end
	return g.Binds.ToggleUI
end)
local function D(a)
	if not a or a == "" then
		return nil
	end
	local b, c = pcall(function()
		return Enum.KeyCode[a]
	end)
	return b and c or nil
end
d.InputBegan:Connect(function(a, b)
	if a.UserInputType ~= Enum.UserInputType.Keyboard then
		return
	end
	local c = a.KeyCode.Name
	if #q > 0 then
		local a = table.remove(q, 1)
		if c == "Escape" then
			a("")
		else
			a(c)
		end
		return
	end
	if b or d:GetFocusedTextBox() then
		return
	end
	local a = D(g.Binds and g.Binds.ToggleUI)
	if a and c == a.Name then
		y()
		return
	end
	local a = D(g.Key)
	if a and c == a.Name then
		task.spawn(z)
	end
end)
task.spawn(function()
	while f.Parent do
		local a = Z(0.5)
		local b = _(a)
		if r then
			M.Text = "Locked: " .. r.name
			M.TextColor3 = e.amber
			N.BackgroundColor3 = e.accentSoft
			N.TextColor3 = e.text
		elseif b then
			M.Text = "Auto: " .. b.name
			M.TextColor3 = e.text
			N.BackgroundColor3 = e.surface2
			N.TextColor3 = e.muted
		else
			M.Text = "Auto: none"
			M.TextColor3 = e.dim
			N.BackgroundColor3 = e.surface2
			N.TextColor3 = e.muted
		end
		for b = 1, #J do
			local d = J[b]
			local a = a[b]
			d.item = a
			if a then
				local b = r and r.key == T(a)
				d.btn.Visible = true
				d.btn.BackgroundColor3 = b and e.accentSoft or e.surface2
				d.stroke.Color = b and e.accent or e.border
				d.name.Text = a.mutation and (a.name .. " [" .. a.mutation .. "]") or a.name
				d.gen.Text = c(a.gen)
			else
				d.btn.Visible = false
			end
		end
		K.BackgroundColor3 = ae and e.amber or e.accent
		K.Text = ae and "TP RUNNING..." or ("TP TO TARGET [" .. tostring(g.Key or "-") .. "]")
		task.wait(0.25)
	end
end)
l("loaded (menu ready)")