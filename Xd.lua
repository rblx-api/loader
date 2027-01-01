-- GARAMA COMBINED LAGGER — 3D CARTOON GLOW EDITION
-- DNS + PACKET | Diseño 3D + Animaciones + Sonido

local Players           = game:GetService("Players")
local RunService        = game:GetService("RunService")
local UserInputService  = game:GetService("UserInputService")
local TweenService      = game:GetService("TweenService")
local HttpService       = game:GetService("HttpService")
local SoundService      = game:GetService("SoundService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GuiService        = game:GetService("GuiService")

local LocalPlayer = Players.LocalPlayer
local playerGui   = LocalPlayer:WaitForChild("PlayerGui")

-- ============================================================
-- CONFIG
-- ============================================================
local CONFIG_FILE = "garama_combined_lagger_config.json"
local config = {
	DnsPowerGo       = 8000,
	DnsPowerSteal    = 8000,
	PacketPowerGo    = 8000,
	PacketPowerSteal = 8000,
	Keybind          = "V",
	CFrameStuds      = 2,
	CFrameDelay      = 0.18,
	CFrameEnabled    = true,
	MainLocked       = false,
	MainX            = nil,
	MainY            = nil,
	Minimized        = false,
	GuiScale         = 0.95,
}

local savePending = false
local function saveConfig()
	if savePending then return end
	savePending = true
	task.defer(function()
		savePending = false
		if writefile then
			pcall(function()
				writefile(CONFIG_FILE, HttpService:JSONEncode(config))
			end)
		end
	end)
end

local function loadConfig()
	if isfile and isfile(CONFIG_FILE) then
		local ok, data = pcall(function()
			return HttpService:JSONDecode(readfile(CONFIG_FILE))
		end)
		if ok and type(data) == "table" then
			if data.Intensity and not data.DnsPowerGo then
				data.DnsPowerGo = data.Intensity
				data.DnsPowerSteal = data.Intensity
				data.PacketPowerGo = data.Intensity
				data.PacketPowerSteal = data.Intensity
			end
			for k, v in pairs(data) do
				if config[k] ~= nil and type(v) == type(config[k]) then
					config[k] = v
				end
			end
		end
	end
end
loadConfig()

if type(config.GuiScale) ~= "number" or config.GuiScale < 0.5 or config.GuiScale > 2 then
	config.GuiScale = 0.95
end

-- ============================================================
-- STATE
-- ============================================================
local dnsActive, packetActive = false, false
local dnsThread, packetThread = nil, nil
local cframeConn = nil
local lastWalkTime, lastBrainrot, lastRoundCheck = 0, nil, 0
local isAnimating = false
local holdingBrainrot = false

-- ============================================================
-- ANTI-KICK
-- ============================================================
local function setupAntiKick()
	pcall(function()
		LocalPlayer.Kick = function()
			warn("[Garama] Anti-Kick: Kick interceptado")
		end
	end)
end
setupAntiKick()
task.spawn(function()
	while true do
		task.wait(2)
		setupAntiKick()
		for _, k in ipairs(ReplicatedStorage:GetDescendants()) do
			if k:IsA("RemoteEvent") then
				local n = k.Name:lower()
				if n:find("kick") or n:find("ban") or n:find("disconnect") then
					pcall(function()
						if not k:GetAttribute("AntiKickBlocked") then
							k:SetAttribute("AntiKickBlocked", true)
							k.FireServer = function() end
						end
					end)
				end
			end
		end
	end
end)

-- ============================================================
-- REMOTE
-- ============================================================
local Event
do
	local pkgs = ReplicatedStorage:WaitForChild("Packages", 5)
	local net = pkgs and pkgs:WaitForChild("Net", 5)
	if net then
		local kids = net:GetChildren()
		Event = kids[808]
		if not Event then
			for _, k in ipairs(kids) do
				if k:IsA("RemoteEvent") then Event = k break end
			end
		end
	end
end

-- ============================================================
-- SONIDO DE CLICK
-- ============================================================
local function makeClickSound()
	local holder = Instance.new("Folder")
	holder.Name = "GaramaClicks"
	holder.Parent = SoundService
	local candidates = {}
	local ids = {
		{ "rbxassetid://9118823103", 0.55, 1.15 },
		{ "rbxassetid://6895079853", 0.45, 1.25 },
		{ "rbxassetid://876939830",  0.40, 1.30 },
	}
	for _, d in ipairs(ids) do
		local s = Instance.new("Sound")
		s.SoundId = d[1]
		s.Volume = d[2]
		s.PlaybackSpeed = d[3]
		s.Parent = holder
		table.insert(candidates, s)
	end
	return function(pitch)
		for _, s in ipairs(candidates) do
			pcall(function()
				s.TimePosition = 0
				s.PlaybackSpeed = (pitch or 1.15) * (0.95 + math.random() * 0.1)
				s:Play()
			end)
		end
	end
end
local clickPlay = makeClickSound()

-- ============================================================
-- PALETA + DISEÑO 3D
-- ============================================================
local L = {
	card       = Color3.fromRGB(15, 15, 19),
	cardTop    = Color3.fromRGB(38, 38, 48),
	bg         = Color3.fromRGB(8, 8, 10),
	bg2        = Color3.fromRGB(20, 20, 25),
	ctrl       = Color3.fromRGB(40, 40, 48),
	ctrlHi     = Color3.fromRGB(70, 70, 82),
	field      = Color3.fromRGB(7, 7, 9),
	fieldStroke= Color3.fromRGB(100, 100, 115),
	hair       = Color3.fromRGB(72, 72, 84),
	accent     = Color3.fromRGB(238, 38, 50),
	accentHi   = Color3.fromRGB(255, 100, 108),
	accentDeep = Color3.fromRGB(118, 10, 18),
	text       = Color3.fromRGB(250, 250, 255),
	textDim    = Color3.fromRGB(188, 188, 200),
	textMuted  = Color3.fromRGB(132, 132, 148),
	white      = Color3.fromRGB(255, 255, 255),
	black      = Color3.fromRGB(0, 0, 0),
	green      = Color3.fromRGB(50, 210, 120),
}

local R_CARD, R_CTRL, R_FIELD = 28, 16, 12

-- Spring engine
local spring, cancelSpring
do
	local PRE = {
		snappy  = {34, 0.80},
		gentle  = {18, 1.0},
		bouncy  = {26, 0.32},
		balloon = {24, 0.26},
		fast    = {44, 0.72},
		smooth  = {26, 1.0},
	}
	local live = setmetatable({}, {__mode = "k"})
	local function pack(v)
		local t = typeof(v)
		if t == "number" then return {v}, t end
		if t == "UDim2" then return {v.X.Scale, v.X.Offset, v.Y.Scale, v.Y.Offset}, t end
		if t == "Color3" then return {v.R, v.G, v.B}, t end
		return nil, t
	end
	local function build(x, t)
		if t == "number" then return x[1] end
		if t == "UDim2" then return UDim2.new(x[1], x[2], x[3], x[4]) end
		if t == "Color3" then return Color3.new(math.clamp(x[1],0,1), math.clamp(x[2],0,1), math.clamp(x[3],0,1)) end
	end
	RunService.Heartbeat:Connect(function(dt)
		if next(live) == nil then return end
		dt = math.min(dt, 0.05)
		local n = math.max(1, math.ceil(dt * 240))
		local h = dt / n
		for inst, props in pairs(live) do
			if not inst.Parent then live[inst] = nil continue end
			for prop, st in pairs(props) do
				local x, v, g, w, z = st.x, st.v, st.g, st.w, st.z
				for _ = 1, n do
					for k = 1, #x do
						v[k] += (-w*w*(x[k]-g[k]) - 2*z*w*v[k]) * h
						x[k] += v[k] * h
					end
				end
				local done = true
				for k = 1, #x do
					if math.abs(x[k]-g[k]) > 0.0006 or math.abs(v[k]) > 0.008 then done = false break end
				end
				if done then for k=1,#x do x[k]=g[k] end props[prop]=nil end
				pcall(function() inst[prop] = build(x, st.t) end)
			end
			if next(props) == nil then live[inst] = nil end
		end
	end)
	function spring(inst, preset, goals)
		if not inst then return end
		local pr = PRE[preset] or PRE.snappy
		local props = live[inst] or {}
		live[inst] = props
		for prop, goal in pairs(goals) do
			local g, t = pack(goal)
			if g then
				local st = props[prop]
				if not st or st.t ~= t then
					local cur = pack(inst[prop]) or table.clone(g)
					st = {x = cur, v = table.create(#g, 0), t = t}
					props[prop] = st
				end
				st.g, st.w, st.z = g, pr[1], pr[2]
			end
		end
	end
	function cancelSpring(inst) live[inst] = nil end
end

local function corner(parent, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = typeof(r) == "UDim" and r or UDim.new(0, r or R_CTRL)
	c.Parent = parent
	return c
end

local function stroke(parent, col, tr, th)
	local s = Instance.new("UIStroke")
	s.Color = col
	s.Transparency = tr or 0
	s.Thickness = th or 1.6
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.LineJoinMode = Enum.LineJoinMode.Round
	s.Parent = parent
	return s
end

local function balloonSurface(host, radius, cTop, cMid, cBot, borderCol, borderTr, borderTh)
	corner(host, radius)
	local g = Instance.new("UIGradient")
	g.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, cTop),
		ColorSequenceKeypoint.new(0.22, cTop:Lerp(cMid, 0.4)),
		ColorSequenceKeypoint.new(0.50, cMid),
		ColorSequenceKeypoint.new(0.78, cMid:Lerp(cBot, 0.6)),
		ColorSequenceKeypoint.new(1.00, cBot),
	})
	g.Rotation = 90
	g.Parent = host
	host.BackgroundColor3 = L.white
	local st = stroke(host, borderCol or L.hair, borderTr or 0.18, borderTh or 1.8)
	return g, st
end

local function addBalloonGloss(host, radius, strength)
	local gloss = Instance.new("Frame")
	gloss.Size = UDim2.new(1, -10, 0.42, 0)
	gloss.Position = UDim2.fromOffset(5, 3)
	gloss.BackgroundColor3 = L.white
	gloss.BackgroundTransparency = 1
	gloss.ZIndex = (host.ZIndex or 1) + 1
	gloss.Parent = host
	corner(gloss, radius or R_CTRL)
	local grad = Instance.new("UIGradient")
	grad.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0.00, math.clamp((strength or 0.5) - 0.25, 0, 1)),
		NumberSequenceKeypoint.new(0.35, math.clamp(strength or 0.5, 0, 1)),
		NumberSequenceKeypoint.new(0.70, 1),
		NumberSequenceKeypoint.new(1.00, 1),
	})
	grad.Rotation = 90
	grad.Parent = gloss
	return gloss
end

local function addBottomBounce(host, radius)
	local b = Instance.new("Frame")
	b.Size = UDim2.new(1, -14, 0.18, 0)
	b.Position = UDim2.new(0, 7, 1, -3)
	b.AnchorPoint = Vector2.new(0, 1)
	b.BackgroundColor3 = L.white
	b.BackgroundTransparency = 1
	b.ZIndex = (host.ZIndex or 1) + 1
	b.Parent = host
	corner(b, radius or R_CTRL)
	local grad = Instance.new("UIGradient")
	grad.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.55, 0.92),
		NumberSequenceKeypoint.new(1, 0.82),
	})
	grad.Rotation = 90
	grad.Parent = b
	return b
end

local function addGlowParticles(host)
	for i = 1, 7 do
		local p = Instance.new("Frame")
		p.AnchorPoint = Vector2.new(0.5, 0.5)
		p.Position = UDim2.fromScale(math.random(), math.random())
		p.Size = UDim2.fromOffset(2 + math.random(0, 2), 2 + math.random(0, 2))
		p.BackgroundColor3 = L.white
		p.BackgroundTransparency = 0.5 + math.random() * 0.3
		p.ZIndex = (host.ZIndex or 1) + 2
		p.Parent = host
		corner(p, UDim.new(1, 0))
		task.spawn(function()
			local baseX, baseY = math.random(), math.random()
			local spd = 0.22 + math.random() * 0.45
			local ph = math.random() * 6
			while p and p.Parent do
				local t = os.clock() * spd + ph
				p.Position = UDim2.fromScale(baseX + math.sin(t) * 0.045, baseY + math.cos(t * 0.85) * 0.035)
				p.BackgroundTransparency = 0.5 + math.sin(t * 1.8) * 0.28
				RunService.Heartbeat:Wait()
			end
		end)
	end
end

local function pressFeedback(btn, sc)
	local hovered, held = false, false
	btn.MouseEnter:Connect(function()
		hovered = true
		if not held then spring(sc, "snappy", {Scale = 1.05}) end
	end)
	btn.MouseLeave:Connect(function()
		hovered, held = false, false
		spring(sc, "snappy", {Scale = 1})
	end)
	btn.InputBegan:Connect(function(io)
		if io.UserInputType == Enum.UserInputType.MouseButton1 or io.UserInputType == Enum.UserInputType.Touch then
			held = true
			spring(sc, "snappy", {Scale = 0.92})
		end
	end)
	btn.InputEnded:Connect(function(io)
		if io.UserInputType == Enum.UserInputType.MouseButton1 or io.UserInputType == Enum.UserInputType.Touch then
			held = false
			spring(sc, "balloon", {Scale = hovered and 1.05 or 1})
		end
	end)
end

-- ============================================================
-- GUI
-- ============================================================
local function hostGui()
	local ok, h = pcall(function() return gethui() end)
	if ok and typeof(h) == "Instance" then return h end
	return playerGui
end

-- Cleanup
pcall(function()
	for _, name in ipairs({"GARAMA COMBINED LAGGER", "ELITE DNS LAGGER", "GaramaCombined3D"}) do
		local old = hostGui():FindFirstChild(name)
		if old then old:Destroy() end
	end
end)

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "GaramaCombined3D"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.DisplayOrder = 9999
screenGui.Parent = hostGui()

local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
local GUI_W = isMobile and 210 or 240
local GUI_H = isMobile and 480 or 500
local MINI_H = 98

local root = Instance.new("Frame")
root.Name = "Root"
root.Size = UDim2.fromOffset(GUI_W, config.Minimized and MINI_H or GUI_H)
if config.MainX and config.MainY then
	root.Position = UDim2.fromOffset(config.MainX, config.MainY)
else
	root.Position = UDim2.new(0.5, -GUI_W/2, 0.5, -(config.Minimized and MINI_H or GUI_H)/2)
end
root.BackgroundColor3 = L.card
root.ClipsDescendants = true
root.Active = true
root.Parent = screenGui

local rootGrad, rootSt = balloonSurface(root, R_CARD, L.cardTop, L.card, L.bg, L.hair, 0.08, 2.2)
addBalloonGloss(root, R_CARD, 0.48)
addBottomBounce(root, R_CARD)
addGlowParticles(root)

local uiScale = Instance.new("UIScale", root)
uiScale.Scale = config.GuiScale

-- ============================================================
-- HEADER
-- ============================================================
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 58)
header.BackgroundTransparency = 1
header.ZIndex = 10
header.Parent = root

local titleImg = Instance.new("ImageLabel")
titleImg.Position = UDim2.fromOffset(14, 8)
titleImg.Size = UDim2.fromOffset(128, 40)
titleImg.BackgroundTransparency = 1
titleImg.Image = "rbxassetid://131386636379095"
titleImg.ScaleType = Enum.ScaleType.Fit
titleImg.ZIndex = 12
titleImg.Parent = header

local headerLine = Instance.new("Frame")
headerLine.Position = UDim2.fromOffset(14, 52)
headerLine.Size = UDim2.new(1, -28, 0, 1)
headerLine.BackgroundColor3 = L.hair
headerLine.BackgroundTransparency = 0.35
headerLine.ZIndex = 11
headerLine.Parent = header
local lineGrad = Instance.new("UIGradient")
lineGrad.Color = ColorSequence.new(L.hair, L.accent, L.hair)
lineGrad.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0.5),
	NumberSequenceKeypoint.new(0.5, 0),
	NumberSequenceKeypoint.new(1, 0.5),
})
lineGrad.Parent = headerLine

-- Lock button
local lockBtn = Instance.new("TextButton")
lockBtn.AnchorPoint = Vector2.new(1, 0)
lockBtn.Position = UDim2.new(1, -48, 0, 12)
lockBtn.Size = UDim2.fromOffset(42, 32)
lockBtn.BackgroundColor3 = L.ctrl
lockBtn.Text = ""
lockBtn.AutoButtonColor = false
lockBtn.ZIndex = 14
lockBtn.Parent = header
local lockGrad, lockSt = balloonSurface(lockBtn, R_CTRL, L.ctrlHi, L.ctrl, L.bg2, L.hair, 0.22, 1.5)
addBalloonGloss(lockBtn, R_CTRL, 0.4)
local lockLbl = Instance.new("TextLabel")
lockLbl.Size = UDim2.fromScale(1, 1)
lockLbl.BackgroundTransparency = 1
lockLbl.Text = "LOCK"
lockLbl.TextColor3 = L.text
lockLbl.TextSize = 9
lockLbl.Font = Enum.Font.GothamBlack
lockLbl.ZIndex = 16
lockLbl.Parent = lockBtn
local lockSc = Instance.new("UIScale", lockBtn)
pressFeedback(lockBtn, lockSc)

-- Minimize button
local minBtn = Instance.new("TextButton")
minBtn.AnchorPoint = Vector2.new(1, 0)
minBtn.Position = UDim2.new(1, -8, 0, 12)
minBtn.Size = UDim2.fromOffset(36, 32)
minBtn.BackgroundColor3 = L.ctrl
minBtn.Text = ""
minBtn.AutoButtonColor = false
minBtn.ZIndex = 14
minBtn.Parent = header
local minGrad, minSt = balloonSurface(minBtn, R_CTRL, L.ctrlHi, L.ctrl, L.bg2, L.hair, 0.22, 1.5)
addBalloonGloss(minBtn, R_CTRL, 0.4)
local minLbl = Instance.new("TextLabel")
minLbl.Size = UDim2.fromScale(1, 1)
minLbl.BackgroundTransparency = 1
minLbl.Text = config.Minimized and "+" or "—"
minLbl.TextColor3 = L.text
minLbl.TextSize = 16
minLbl.Font = Enum.Font.GothamBlack
minLbl.ZIndex = 16
minLbl.Parent = minBtn
local minSc = Instance.new("UIScale", minBtn)
pressFeedback(minBtn, minSc)

-- ============================================================
-- CONTENT
-- ============================================================
local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(0, 62)
content.Size = UDim2.new(1, 0, 1, -62)
content.BackgroundTransparency = 1
content.ClipsDescendants = true
content.ZIndex = 5
content.Parent = root

-- Mini bar (cuando está minimizado)
local miniBar = Instance.new("Frame")
miniBar.Position = UDim2.fromOffset(12, 4)
miniBar.Size = UDim2.new(1, -24, 0, 36)
miniBar.BackgroundTransparency = 1
miniBar.Visible = config.Minimized
miniBar.ZIndex = 6
miniBar.Parent = content

local function makeMainBtn(parent, text, pos, size)
	local b = Instance.new("TextButton")
	b.Position = pos
	b.Size = size
	b.BackgroundColor3 = L.accent
	b.Text = text
	b.TextColor3 = L.white
	b.TextSize = 13
	b.Font = Enum.Font.GothamBlack
	b.AutoButtonColor = false
	b.ZIndex = 8
	b.Parent = parent
	local g, st = balloonSurface(b, 14, L.accentHi, L.accent, L.accentDeep, L.accentDeep, 0.2, 1.6)
	addBalloonGloss(b, 14, 0.35)
	local sc = Instance.new("UIScale", b)
	pressFeedback(b, sc)
	return b, g, st, sc
end

local miniDnsBtn = makeMainBtn(miniBar, "DNS", UDim2.new(0, 0, 0, 0), UDim2.new(0.5, -4, 1, 0))
local miniPktBtn = makeMainBtn(miniBar, "PACKET", UDim2.new(0.5, 4, 0, 0), UDim2.new(0.5, -4, 1, 0))

-- Expanded content
local expanded = Instance.new("Frame")
expanded.Size = UDim2.fromScale(1, 1)
expanded.BackgroundTransparency = 1
expanded.Visible = not config.Minimized
expanded.ZIndex = 6
expanded.Parent = content

local dnsBtn, dnsGrad, dnsSt = makeMainBtn(expanded, "DNS", UDim2.fromOffset(12, 4), UDim2.new(0.5, -16, 0, 40))
local pktBtn, pktGrad, pktSt = makeMainBtn(expanded, "PACKET", UDim2.new(0.5, 4, 0, 4), UDim2.new(0.5, -16, 0, 40))

-- Power card
local function makeSection(y, h, title)
	local panel = Instance.new("Frame")
	panel.Position = UDim2.fromOffset(12, y)
	panel.Size = UDim2.new(1, -24, 0, h)
	panel.BackgroundColor3 = L.bg2
	panel.ZIndex = 7
	panel.Parent = expanded
	balloonSurface(panel, 18, L.ctrlHi:Lerp(L.bg2, 0.5), L.bg2, L.bg, L.hair, 0.45, 1.5)
	addBalloonGloss(panel, 18, 0.5)

	local bar = Instance.new("Frame")
	bar.Position = UDim2.fromOffset(12, 12)
	bar.Size = UDim2.fromOffset(3, 12)
	bar.BackgroundColor3 = L.accent
	bar.ZIndex = 9
	bar.Parent = panel
	corner(bar, UDim.new(1, 0))

	local lbl = Instance.new("TextLabel")
	lbl.Position = UDim2.fromOffset(22, 8)
	lbl.Size = UDim2.new(1, -30, 0, 18)
	lbl.BackgroundTransparency = 1
	lbl.Text = title
	lbl.TextColor3 = L.text
	lbl.TextSize = 11
	lbl.Font = Enum.Font.GothamBlack
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 9
	lbl.Parent = panel
	return panel
end

local powerPanel = makeSection(52, 168, "POWER")

local function makePowerRow(parent, label, y, getV, setV)
	local lbl = Instance.new("TextLabel")
	lbl.Position = UDim2.fromOffset(12, y)
	lbl.Size = UDim2.fromOffset(90, 16)
	lbl.BackgroundTransparency = 1
	lbl.Text = label
	lbl.TextColor3 = L.textDim
	lbl.TextSize = 10
	lbl.Font = Enum.Font.GothamBold
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 10
	lbl.Parent = parent

	local function makeSmallBtn(txt, x)
		local b = Instance.new("TextButton")
		b.Position = UDim2.fromOffset(x, y - 2)
		b.Size = UDim2.fromOffset(24, 22)
		b.BackgroundColor3 = L.ctrl
		b.Text = txt
		b.TextColor3 = L.text
		b.TextSize = 14
		b.Font = Enum.Font.GothamBlack
		b.AutoButtonColor = false
		b.ZIndex = 11
		b.Parent = parent
		balloonSurface(b, 8, L.ctrlHi, L.ctrl, L.bg2, L.hair, 0.3, 1.2)
		local sc = Instance.new("UIScale", b)
		pressFeedback(b, sc)
		return b
	end

	local minus = makeSmallBtn("−", 105)
	local plus  = makeSmallBtn("+", 195)

	local box = Instance.new("TextBox")
	box.Position = UDim2.fromOffset(133, y - 2)
	box.Size = UDim2.fromOffset(58, 22)
	box.BackgroundColor3 = L.field
	box.Text = tostring(getV())
	box.TextColor3 = L.accentHi
	box.TextSize = 12
	box.Font = Enum.Font.GothamBlack
	box.ClearTextOnFocus = false
	box.ZIndex = 11
	box.Parent = parent
	balloonSurface(box, 8, L.ctrl:Lerp(L.field, 0.5), L.field, L.black, L.fieldStroke, 0.15, 1.3)

	local function refresh() box.Text = tostring(getV()) end
	minus.MouseButton1Click:Connect(function()
		clickPlay()
		setV(math.max(1, getV() - 1000))
		refresh()
		saveConfig()
	end)
	plus.MouseButton1Click:Connect(function()
		clickPlay()
		setV(math.min(1000000, getV() + 1000))
		refresh()
		saveConfig()
	end)
	box.FocusLost:Connect(function()
		local v = tonumber(box.Text)
		if v then setV(math.clamp(math.floor(v), 1, 1000000)) end
		refresh()
		saveConfig()
	end)
	return refresh
end

local refDnsGo    = makePowerRow(powerPanel, "DNS Go",    32, function() return config.DnsPowerGo end,    function(v) config.DnsPowerGo = v end)
local refDnsSteal = makePowerRow(powerPanel, "DNS Steal", 58, function() return config.DnsPowerSteal end, function(v) config.DnsPowerSteal = v end)
local refPktGo    = makePowerRow(powerPanel, "PKT Go",    92, function() return config.PacketPowerGo end, function(v) config.PacketPowerGo = v end)
local refPktSteal = makePowerRow(powerPanel, "PKT Steal", 118, function() return config.PacketPowerSteal end, function(v) config.PacketPowerSteal = v end)

local modeHint = Instance.new("TextLabel")
modeHint.Position = UDim2.fromOffset(12, 146)
modeHint.Size = UDim2.new(1, -24, 0, 16)
modeHint.BackgroundTransparency = 1
modeHint.Text = "MODE: GO"
modeHint.TextColor3 = L.accentHi
modeHint.TextSize = 10
modeHint.Font = Enum.Font.GothamBold
modeHint.TextXAlignment = Enum.TextXAlignment.Left
modeHint.ZIndex = 10
modeHint.Parent = powerPanel

-- Keybind
local keyPanel = makeSection(230, 42, "KEYBIND")
local keyBtn = Instance.new("TextButton")
keyBtn.AnchorPoint = Vector2.new(1, 0.5)
keyBtn.Position = UDim2.new(1, -12, 0.5, 4)
keyBtn.Size = UDim2.fromOffset(70, 26)
keyBtn.BackgroundColor3 = L.field
keyBtn.Text = config.Keybind
keyBtn.TextColor3 = L.text
keyBtn.TextSize = 13
keyBtn.Font = Enum.Font.GothamBlack
keyBtn.AutoButtonColor = false
keyBtn.ZIndex = 10
keyBtn.Parent = keyPanel
balloonSurface(keyBtn, 10, L.ctrl:Lerp(L.field, 0.5), L.field, L.black, L.fieldStroke, 0.15, 1.4)
local keySc = Instance.new("UIScale", keyBtn)
pressFeedback(keyBtn, keySc)

-- CFrame
local walkPanel = makeSection(282, 70, "CFRAME WALK")
local studsBox = Instance.new("TextBox")
studsBox.Position = UDim2.fromOffset(12, 34)
studsBox.Size = UDim2.fromOffset(50, 24)
studsBox.BackgroundColor3 = L.field
studsBox.Text = tostring(config.CFrameStuds)
studsBox.TextColor3 = L.text
studsBox.TextSize = 12
studsBox.Font = Enum.Font.GothamBold
studsBox.ClearTextOnFocus = false
studsBox.ZIndex = 10
studsBox.Parent = walkPanel
balloonSurface(studsBox, 8, L.ctrl:Lerp(L.field, 0.5), L.field, L.black, L.fieldStroke, 0.15, 1.3)

local delayBox = Instance.new("TextBox")
delayBox.Position = UDim2.fromOffset(70, 34)
delayBox.Size = UDim2.fromOffset(50, 24)
delayBox.BackgroundColor3 = L.field
delayBox.Text = tostring(config.CFrameDelay)
delayBox.TextColor3 = L.text
delayBox.TextSize = 12
delayBox.Font = Enum.Font.GothamBold
delayBox.ClearTextOnFocus = false
delayBox.ZIndex = 10
delayBox.Parent = walkPanel
balloonSurface(delayBox, 8, L.ctrl:Lerp(L.field, 0.5), L.field, L.black, L.fieldStroke, 0.15, 1.3)

local walkToggle = Instance.new("TextButton")
walkToggle.AnchorPoint = Vector2.new(1, 0)
walkToggle.Position = UDim2.new(1, -12, 0, 32)
walkToggle.Size = UDim2.fromOffset(64, 26)
walkToggle.BackgroundColor3 = L.ctrl
walkToggle.Text = "WALK"
walkToggle.TextColor3 = L.textDim
walkToggle.TextSize = 11
walkToggle.Font = Enum.Font.GothamBlack
walkToggle.AutoButtonColor = false
walkToggle.ZIndex = 10
walkToggle.Parent = walkPanel
local walkGrad, walkSt = balloonSurface(walkToggle, 10, L.ctrlHi, L.ctrl, L.bg2, L.hair, 0.25, 1.4)
local walkSc = Instance.new("UIScale", walkToggle)
pressFeedback(walkToggle, walkSc)

-- Size
local sizePanel = makeSection(362, 48, "MENU SIZE")
local sizeMinus = Instance.new("TextButton")
sizeMinus.Position = UDim2.fromOffset(12, 28)
sizeMinus.Size = UDim2.fromOffset(28, 24)
sizeMinus.BackgroundColor3 = L.ctrl
sizeMinus.Text = "−"
sizeMinus.TextColor3 = L.text
sizeMinus.TextSize = 16
sizeMinus.Font = Enum.Font.GothamBlack
sizeMinus.AutoButtonColor = false
sizeMinus.ZIndex = 10
sizeMinus.Parent = sizePanel
balloonSurface(sizeMinus, 8, L.ctrlHi, L.ctrl, L.bg2, L.hair, 0.3, 1.2)
local sizeMinusSc = Instance.new("UIScale", sizeMinus)
pressFeedback(sizeMinus, sizeMinusSc)

local sizeBox = Instance.new("TextBox")
sizeBox.Position = UDim2.fromOffset(46, 28)
sizeBox.Size = UDim2.fromOffset(56, 24)
sizeBox.BackgroundColor3 = L.field
sizeBox.Text = tostring(config.GuiScale)
sizeBox.TextColor3 = L.accentHi
sizeBox.TextSize = 13
sizeBox.Font = Enum.Font.GothamBlack
sizeBox.ClearTextOnFocus = false
sizeBox.ZIndex = 10
sizeBox.Parent = sizePanel
balloonSurface(sizeBox, 8, L.ctrl:Lerp(L.field, 0.5), L.field, L.black, L.fieldStroke, 0.15, 1.3)

local sizePlus = Instance.new("TextButton")
sizePlus.Position = UDim2.fromOffset(108, 28)
sizePlus.Size = UDim2.fromOffset(28, 24)
sizePlus.BackgroundColor3 = L.ctrl
sizePlus.Text = "+"
sizePlus.TextColor3 = L.text
sizePlus.TextSize = 16
sizePlus.Font = Enum.Font.GothamBlack
sizePlus.AutoButtonColor = false
sizePlus.ZIndex = 10
sizePlus.Parent = sizePanel
balloonSurface(sizePlus, 8, L.ctrlHi, L.ctrl, L.bg2, L.hair, 0.3, 1.2)
local sizePlusSc = Instance.new("UIScale", sizePlus)
pressFeedback(sizePlus, sizePlusSc)

-- ============================================================
-- LOGIC
-- ============================================================
local payloadCache = {}
local function getPayload(n)
	local p = payloadCache[n]
	if not p then
		p = table.create(n, function() end)
		payloadCache[n] = p
	end
	return p
end

task.spawn(function()
	while true do
		local ok, holding = pcall(function()
			local char = LocalPlayer.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			if not hrp then return false end
			for _, obj in ipairs(workspace:GetDescendants()) do
				if obj:IsA("BasePart") and not obj.Anchored then
					local name = obj.Name:lower()
					local parentName = obj.Parent and obj.Parent.Name:lower() or ""
					if (name:find("brainrot") or parentName:find("brainrot") or name:find("toilet") or parentName:find("toilet")) then
						if (obj.Position - hrp.Position).Magnitude < 30 then return true end
					end
				end
			end
			return false
		end)
		holdingBrainrot = ok and holding or false
		task.wait(0.25)
	end
end)

local function startDnsLoop()
	if dnsActive or not Event then return end
	dnsActive = true
	dnsThread = task.spawn(function()
		local lastInt, payload = -1, nil
		local nextTick = os.clock()
		while dnsActive do
			local raw = holdingBrainrot and config.DnsPowerSteal or config.DnsPowerGo
			local intensity = math.clamp(math.floor(tonumber(raw) or 1), 1, 1000000)
			if intensity ~= lastInt then
				lastInt = intensity
				payload = getPayload(lastInt)
			end
			if payload then pcall(function() Event:FireServer(payload) end) end
			nextTick = nextTick + 0.02
			local sleep = nextTick - os.clock()
			if sleep > 0 then task.wait(sleep) else nextTick = os.clock() end
		end
		dnsThread = nil
	end)
end

local function stopDnsLoop()
	dnsActive = false
	if dnsThread then pcall(task.cancel, dnsThread) dnsThread = nil end
end

local function startPacketLoop()
	if packetActive or not Event then return end
	packetActive = true
	packetThread = task.spawn(function()
		local lastInt, payload = -1, nil
		while packetActive do
			local raw = holdingBrainrot and config.PacketPowerSteal or config.PacketPowerGo
			local intensity = math.clamp(math.floor(tonumber(raw) or 1000), 1000, 200000)
			if intensity ~= lastInt then
				lastInt = intensity
				payload = getPayload(intensity)
			end
			for _ = 1, 3 do
				pcall(function() Event:FireServer(payload) end)
			end
			task.wait(0.01)
		end
		packetThread = nil
	end)
end

local function stopPacketLoop()
	packetActive = false
	if packetThread then pcall(task.cancel, packetThread) packetThread = nil end
end

-- CFrame Walk
local function isBrainrotPart(obj)
	if not obj:IsA("BasePart") then return false end
	local name = obj.Name:lower()
	local parentName = obj.Parent and obj.Parent.Name:lower() or ""
	return name:find("brainrot") or parentName:find("brainrot") or name:find("toilet") or parentName:find("toilet")
end

local function getCarriedBrainrot(hrp)
	local best, bestDist = nil, 30
	for _, obj in ipairs(workspace:GetDescendants()) do
		if isBrainrotPart(obj) and obj ~= hrp and not obj.Anchored then
			local d = (obj.Position - hrp.Position).Magnitude
			if d < bestDist then best, bestDist = obj, d end
		end
	end
	return best
end

local function startCFrameWalk()
	if cframeConn then return end
	cframeConn = RunService.RenderStepped:Connect(function()
		local char = LocalPlayer.Character
		if not char then return end
		local hum = char:FindFirstChildOfClass("Humanoid")
		local hrp = char:FindFirstChild("HumanoidRootPart")
		if not hum or not hrp then return end
		local mv = hum.MoveDirection
		if mv.Magnitude <= 0.05 then return end
		local now = os.clock()
		if now - lastWalkTime < config.CFrameDelay then return end
		lastWalkTime = now
		local flat = Vector3.new(mv.X, 0, mv.Z)
		if flat.Magnitude > 0.01 then flat = flat.Unit else flat = mv end
		local brain = getCarriedBrainrot(hrp)
		if brain then
			pcall(function()
				if brain.CanSetNetworkOwnership and brain:CanSetNetworkOwnership() then
					brain:SetNetworkOwner(LocalPlayer)
				end
				local targetPos = brain.Position + flat * config.CFrameStuds
				brain.CFrame = CFrame.new(targetPos, targetPos + brain.CFrame.LookVector)
			end)
		end
		local newPos = hrp.Position + flat * config.CFrameStuds
		pcall(function() hrp.CFrame = CFrame.new(newPos, newPos + hrp.CFrame.LookVector) end)
	end)
end

local function stopCFrameWalk()
	if cframeConn then cframeConn:Disconnect() cframeConn = nil end
end

local function applyWalkState()
	if config.CFrameEnabled and (dnsActive or packetActive) then
		startCFrameWalk()
	else
		stopCFrameWalk()
	end
end

-- Paint
local function paintDns()
	if dnsActive then
		dnsBtn.Text = "DNS ON"
		miniDnsBtn.Text = "DNS ON"
		spring(dnsBtn, "snappy", {BackgroundColor3 = L.green})
		dnsGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(80, 255, 150)),
			ColorSequenceKeypoint.new(0.5, L.green),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 120, 60)),
		})
	else
		dnsBtn.Text = "DNS"
		miniDnsBtn.Text = "DNS"
		spring(dnsBtn, "snappy", {BackgroundColor3 = L.accent})
		dnsGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, L.accentHi),
			ColorSequenceKeypoint.new(0.5, L.accent),
			ColorSequenceKeypoint.new(1, L.accentDeep),
		})
	end
end

local function paintPacket()
	if packetActive then
		pktBtn.Text = "PACKET ON"
		miniPktBtn.Text = "PACKET ON"
		spring(pktBtn, "snappy", {BackgroundColor3 = L.green})
		pktGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(80, 255, 150)),
			ColorSequenceKeypoint.new(0.5, L.green),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 120, 60)),
		})
	else
		pktBtn.Text = "PACKET"
		miniPktBtn.Text = "PACKET"
		spring(pktBtn, "snappy", {BackgroundColor3 = L.accent})
		pktGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, L.accentHi),
			ColorSequenceKeypoint.new(0.5, L.accent),
			ColorSequenceKeypoint.new(1, L.accentDeep),
		})
	end
end

local function paintWalk()
	if config.CFrameEnabled then
		walkToggle.Text = "ON"
		walkToggle.TextColor3 = L.white
		walkGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, L.accentHi),
			ColorSequenceKeypoint.new(0.5, L.accent),
			ColorSequenceKeypoint.new(1, L.accentDeep),
		})
	else
		walkToggle.Text = "WALK"
		walkToggle.TextColor3 = L.textDim
		walkGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, L.ctrlHi),
			ColorSequenceKeypoint.new(0.5, L.ctrl),
			ColorSequenceKeypoint.new(1, L.bg2),
		})
	end
end

local function paintLock()
	if config.MainLocked then
		lockLbl.Text = "LOCKED"
		lockLbl.TextColor3 = L.white
		lockGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, L.accentHi),
			ColorSequenceKeypoint.new(0.5, L.accent),
			ColorSequenceKeypoint.new(1, L.accentDeep),
		})
		stroke(lockSt, L.accentHi, 0)
	else
		lockLbl.Text = "LOCK"
		lockLbl.TextColor3 = L.text
		lockGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, L.ctrlHi),
			ColorSequenceKeypoint.new(0.5, L.ctrl),
			ColorSequenceKeypoint.new(1, L.bg2),
		})
		stroke(lockSt, L.hair, 0.22)
	end
end

-- Connections
dnsBtn.MouseButton1Click:Connect(function()
	clickPlay()
	if dnsActive then stopDnsLoop() else startDnsLoop() end
	paintDns()
	applyWalkState()
end)
miniDnsBtn.MouseButton1Click:Connect(function()
	clickPlay()
	if dnsActive then stopDnsLoop() else startDnsLoop() end
	paintDns()
	applyWalkState()
end)
pktBtn.MouseButton1Click:Connect(function()
	clickPlay()
	if packetActive then stopPacketLoop() else startPacketLoop() end
	paintPacket()
	applyWalkState()
end)
miniPktBtn.MouseButton1Click:Connect(function()
	clickPlay()
	if packetActive then stopPacketLoop() else startPacketLoop() end
	paintPacket()
	applyWalkState()
end)

walkToggle.MouseButton1Click:Connect(function()
	clickPlay()
	config.CFrameEnabled = not config.CFrameEnabled
	paintWalk()
	applyWalkState()
	saveConfig()
end)

lockBtn.MouseButton1Click:Connect(function()
	clickPlay()
	config.MainLocked = not config.MainLocked
	paintLock()
	saveConfig()
end)

local function applyMinimized()
	if isAnimating then return end
	isAnimating = true
	local targetH = config.Minimized and MINI_H or GUI_H
	spring(root, "smooth", {Size = UDim2.fromOffset(GUI_W, targetH)})
	if config.Minimized then
		expanded.Visible = false
		miniBar.Visible = true
		minLbl.Text = "+"
	else
		miniBar.Visible = false
		expanded.Visible = true
		minLbl.Text = "—"
	end
	task.delay(0.35, function() isAnimating = false end)
end

minBtn.MouseButton1Click:Connect(function()
	clickPlay()
	config.Minimized = not config.Minimized
	applyMinimized()
	saveConfig()
end)

-- Keybind
local listening = false
keyBtn.MouseButton1Click:Connect(function()
	clickPlay()
	if listening then
		listening = false
		keyBtn.Text = config.Keybind
		return
	end
	listening = true
	keyBtn.Text = "..."
	local conn
	conn = UserInputService.InputBegan:Connect(function(input)
		if not listening then return end
		if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode ~= Enum.KeyCode.Escape then
			config.Keybind = input.KeyCode.Name
			keyBtn.Text = config.Keybind
			listening = false
			saveConfig()
			conn:Disconnect()
		end
	end)
end)

UserInputService.InputBegan:Connect(function(input, gp)
	if listening or gp then return end
	if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode.Name == config.Keybind then
		if dnsActive then stopDnsLoop() else startDnsLoop() end
		paintDns()
		applyWalkState()
	end
end)

-- Size
sizeMinus.MouseButton1Click:Connect(function()
	clickPlay()
	config.GuiScale = math.clamp(config.GuiScale - 0.05, 0.5, 1.5)
	uiScale.Scale = config.GuiScale
	sizeBox.Text = tostring(config.GuiScale)
	saveConfig()
end)
sizePlus.MouseButton1Click:Connect(function()
	clickPlay()
	config.GuiScale = math.clamp(config.GuiScale + 0.05, 0.5, 1.5)
	uiScale.Scale = config.GuiScale
	sizeBox.Text = tostring(config.GuiScale)
	saveConfig()
end)
sizeBox.FocusLost:Connect(function()
	local v = tonumber(sizeBox.Text)
	if v then
		config.GuiScale = math.clamp(v, 0.5, 1.5)
		uiScale.Scale = config.GuiScale
	end
	sizeBox.Text = tostring(config.GuiScale)
	saveConfig()
end)

studsBox.FocusLost:Connect(function()
	config.CFrameStuds = math.max(1, tonumber(studsBox.Text) or config.CFrameStuds)
	studsBox.Text = tostring(config.CFrameStuds)
	saveConfig()
end)
delayBox.FocusLost:Connect(function()
	config.CFrameDelay = math.max(0, tonumber(delayBox.Text) or config.CFrameDelay)
	delayBox.Text = tostring(config.CFrameDelay)
	saveConfig()
end)

-- Drag
do
	local dragging, dragStart, startPos = false, nil, nil
	header.InputBegan:Connect(function(i)
		if config.MainLocked then return end
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = i.Position
			startPos = root.Position
		end
	end)
	UserInputService.InputChanged:Connect(function(i)
		if not dragging then return end
		if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
			local d = i.Position - dragStart
			root.Position = UDim2.fromOffset(startPos.X.Offset + d.X, startPos.Y.Offset + d.Y)
		end
	end)
	UserInputService.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			if dragging then
				dragging = false
				config.MainX = root.Position.X.Offset
				config.MainY = root.Position.Y.Offset
				saveConfig()
			end
		end
	end)
end

-- Mode indicator
task.spawn(function()
	while root and root.Parent do
		if holdingBrainrot then
			modeHint.Text = "MODE: STEAL"
			modeHint.TextColor3 = L.green
		else
			modeHint.Text = "MODE: GO"
			modeHint.TextColor3 = L.accentHi
		end
		task.wait(0.2)
	end
end)

-- Init
paintDns()
paintPacket()
paintWalk()
paintLock()
if config.Minimized then
	expanded.Visible = false
	miniBar.Visible = true
	minLbl.Text = "+"
end

print("[Garama Combined 3D] Listo")