-- GARAMA COMBINED LAGGER — 3D CARTOON GLOW PRO
-- DNS + PACKET | Color / Font / Size | Stream | Animaciones

local Players           = game:GetService("Players")
local RunService        = game:GetService("RunService")
local UserInputService  = game:GetService("UserInputService")
local HttpService       = game:GetService("HttpService")
local SoundService      = game:GetService("SoundService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GuiService        = game:GetService("GuiService")

local LocalPlayer = Players.LocalPlayer
local playerGui   = LocalPlayer:WaitForChild("PlayerGui")

-- ============================================================
-- CONFIG
-- ============================================================
local CONFIG_FILE = "garama_combined_pro_config.json"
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
	Streamer         = false,
	AccentR          = 238,
	AccentG          = 38,
	AccentB          = 50,
	FontFamily       = "Gotham",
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
			for k, v in pairs(data) do
				if config[k] ~= nil and type(v) == type(config[k]) then
					config[k] = v
				end
			end
		end
	end
end
loadConfig()

if type(config.GuiScale) ~= "number" or config.GuiScale < 0.55 or config.GuiScale > 1.6 then
	config.GuiScale = 0.95
end

-- ============================================================
-- STATE
-- ============================================================
local dnsActive, packetActive = false, false
local dnsThread, packetThread = nil, nil
local cframeConn = nil
local lastWalkTime = 0
local isAnimating = false
local holdingBrainrot = false
local themeOpen = false
local activeTab = "Color"

-- ============================================================
-- ANTI-KICK
-- ============================================================
local function setupAntiKick()
	pcall(function()
		LocalPlayer.Kick = function()
			warn("[Garama] Anti-Kick")
		end
	end)
end
setupAntiKick()
task.spawn(function()
	while true do
		task.wait(2.5)
		setupAntiKick()
		for _, k in ipairs(ReplicatedStorage:GetDescendants()) do
			if k:IsA("RemoteEvent") then
				local n = k.Name:lower()
				if n:find("kick") or n:find("ban") or n:find("disconnect") then
					pcall(function()
						if not k:GetAttribute("AK") then
							k:SetAttribute("AK", true)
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
-- CLICK SOUND
-- ============================================================
local function makeClickSound()
	local holder = Instance.new("Folder")
	holder.Name = "GaramaClicks"
	holder.Parent = SoundService
	local candidates = {}
	for _, d in ipairs({
		{"rbxassetid://9118823103", 0.55, 1.15},
		{"rbxassetid://6895079853", 0.45, 1.25},
		{"rbxassetid://876939830",  0.40, 1.30},
	}) do
		local s = Instance.new("Sound")
		s.SoundId = d[1]
		s.Volume = d[2]
		s.PlaybackSpeed = d[3]
		s.Parent = holder
		table.insert(candidates, s)
	end
	return function()
		for _, s in ipairs(candidates) do
			pcall(function()
				s.TimePosition = 0
				s.PlaybackSpeed = 1.1 + math.random() * 0.2
				s:Play()
			end)
		end
	end
end
local clickPlay = makeClickSound()

-- ============================================================
-- COLORS + THEMES
-- ============================================================
local Base = {
	card = Color3.fromRGB(15, 15, 19),
	cardTop = Color3.fromRGB(38, 38, 48),
	bg = Color3.fromRGB(8, 8, 10),
	bg2 = Color3.fromRGB(20, 20, 25),
	ctrl = Color3.fromRGB(40, 40, 48),
	ctrlHi = Color3.fromRGB(70, 70, 82),
	field = Color3.fromRGB(7, 7, 9),
	fieldStroke = Color3.fromRGB(100, 100, 115),
	hair = Color3.fromRGB(72, 72, 84),
	text = Color3.fromRGB(250, 250, 255),
	textDim = Color3.fromRGB(188, 188, 200),
	textMuted = Color3.fromRGB(132, 132, 148),
	white = Color3.fromRGB(255, 255, 255),
	black = Color3.fromRGB(0, 0, 0),
	green = Color3.fromRGB(50, 210, 120),
}

local L = table.clone(Base)
L.accent = Color3.fromRGB(config.AccentR, config.AccentG, config.AccentB)
L.accentHi = L.accent:Lerp(Color3.new(1,1,1), 0.35)
L.accentDeep = L.accent:Lerp(Color3.new(0,0,0), 0.55)

local THEMES = {
	{name="Rojo",    c=Color3.fromRGB(238,38,50)},
	{name="Naranja", c=Color3.fromRGB(255,132,32)},
	{name="Amarillo",c=Color3.fromRGB(248,208,42)},
	{name="Verde",   c=Color3.fromRGB(42,200,92)},
	{name="Azul",    c=Color3.fromRGB(46,108,250)},
	{name="Cyan",    c=Color3.fromRGB(38,208,232)},
	{name="Morado",  c=Color3.fromRGB(150,62,240)},
	{name="Rosa",    c=Color3.fromRGB(255,80,140)},
	{name="Blanco",  c=Color3.fromRGB(235,235,245)},
}

local FONTS_LIST = {
	{label="Gotham",   fam=Enum.Font.Gotham},
	{label="Black",    fam=Enum.Font.GothamBlack},
	{label="Bold",     fam=Enum.Font.GothamBold},
	{label="Code",     fam=Enum.Font.Code},
	{label="Arcade",   fam=Enum.Font.Arcade},
	{label="SciFi",    fam=Enum.Font.SciFi},
	{label="Fantasy",  fam=Enum.Font.Fantasy},
	{label="Source",   fam=Enum.Font.SourceSansBold},
	{label="Highway",  fam=Enum.Font.Highway},
	{label="Cartoon",  fam=Enum.Font.Cartoon},
	{label="Luckiest", fam=Enum.Font.LuckiestGuy},
	{label="Bangers",  fam=Enum.Font.Bangers},
	{label="Oswald",   fam=Enum.Font.Oswald},
	{label="Roboto",   fam=Enum.Font.Roboto},
}

local currentFont = Enum.Font.GothamBlack
for _, f in ipairs(FONTS_LIST) do
	if f.label == config.FontFamily then
		currentFont = f.fam
		break
	end
end

-- ============================================================
-- SPRING + DESIGN HELPERS
-- ============================================================
local spring
do
	local PRE = {
		snappy={34,0.8}, gentle={18,1}, bouncy={26,0.32},
		balloon={24,0.26}, fast={44,0.72}, smooth={26,1},
	}
	local live = setmetatable({}, {__mode="k"})
	local function pack(v)
		local t = typeof(v)
		if t=="number" then return {v},t end
		if t=="UDim2" then return {v.X.Scale,v.X.Offset,v.Y.Scale,v.Y.Offset},t end
		if t=="Color3" then return {v.R,v.G,v.B},t end
		return nil,t
	end
	local function build(x,t)
		if t=="number" then return x[1] end
		if t=="UDim2" then return UDim2.new(x[1],x[2],x[3],x[4]) end
		if t=="Color3" then return Color3.new(math.clamp(x[1],0,1),math.clamp(x[2],0,1),math.clamp(x[3],0,1)) end
	end
	RunService.Heartbeat:Connect(function(dt)
		if next(live)==nil then return end
		dt = math.min(dt,0.05)
		local n = math.max(1, math.ceil(dt*240))
		local h = dt/n
		for inst, props in pairs(live) do
			if not inst.Parent then live[inst]=nil continue end
			for prop, st in pairs(props) do
				local x,v,g,w,z = st.x,st.v,st.g,st.w,st.z
				for _=1,n do
					for k=1,#x do
						v[k] += (-w*w*(x[k]-g[k]) - 2*z*w*v[k])*h
						x[k] += v[k]*h
					end
				end
				local done=true
				for k=1,#x do
					if math.abs(x[k]-g[k])>0.0006 or math.abs(v[k])>0.008 then done=false break end
				end
				if done then for k=1,#x do x[k]=g[k] end props[prop]=nil end
				pcall(function() inst[prop]=build(x,st.t) end)
			end
			if next(props)==nil then live[inst]=nil end
		end
	end)
	function spring(inst, preset, goals)
		if not inst then return end
		local pr = PRE[preset] or PRE.snappy
		local props = live[inst] or {}
		live[inst] = props
		for prop, goal in pairs(goals) do
			local g,t = pack(goal)
			if g then
				local st = props[prop]
				if not st or st.t~=t then
					local cur = pack(inst[prop]) or table.clone(g)
					st = {x=cur, v=table.create(#g,0), t=t}
					props[prop]=st
				end
				st.g, st.w, st.z = g, pr[1], pr[2]
			end
		end
	end
end

local function corner(p, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = typeof(r)=="UDim" and r or UDim.new(0, r or 16)
	c.Parent = p
	return c
end

local function stroke(p, col, tr, th)
	local s = Instance.new("UIStroke")
	s.Color = col
	s.Transparency = tr or 0
	s.Thickness = th or 1.6
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.LineJoinMode = Enum.LineJoinMode.Round
	s.Parent = p
	return s
end

local function balloon(host, radius, cTop, cMid, cBot, borderCol, borderTr, borderTh)
	corner(host, radius)
	local g = Instance.new("UIGradient")
	g.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, cTop),
		ColorSequenceKeypoint.new(0.22, cTop:Lerp(cMid,0.4)),
		ColorSequenceKeypoint.new(0.50, cMid),
		ColorSequenceKeypoint.new(0.78, cMid:Lerp(cBot,0.6)),
		ColorSequenceKeypoint.new(1.00, cBot),
	})
	g.Rotation = 90
	g.Parent = host
	host.BackgroundColor3 = L.white
	local st = stroke(host, borderCol or L.hair, borderTr or 0.18, borderTh or 1.8)
	return g, st
end

local function gloss(host, radius, strength)
	local f = Instance.new("Frame")
	f.Size = UDim2.new(1,-10,0.42,0)
	f.Position = UDim2.fromOffset(5,3)
	f.BackgroundColor3 = L.white
	f.BackgroundTransparency = 1
	f.ZIndex = (host.ZIndex or 1)+1
	f.Parent = host
	corner(f, radius or 16)
	local g = Instance.new("UIGradient")
	g.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, math.clamp((strength or 0.5)-0.25,0,1)),
		NumberSequenceKeypoint.new(0.35, math.clamp(strength or 0.5,0,1)),
		NumberSequenceKeypoint.new(0.7,1),
		NumberSequenceKeypoint.new(1,1),
	})
	g.Rotation = 90
	g.Parent = f
	return f
end

local function bottomBounce(host, radius)
	local f = Instance.new("Frame")
	f.Size = UDim2.new(1,-14,0.18,0)
	f.Position = UDim2.new(0,7,1,-3)
	f.AnchorPoint = Vector2.new(0,1)
	f.BackgroundColor3 = L.white
	f.BackgroundTransparency = 1
	f.ZIndex = (host.ZIndex or 1)+1
	f.Parent = host
	corner(f, radius or 16)
	local g = Instance.new("UIGradient")
	g.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0,1),
		NumberSequenceKeypoint.new(0.55,0.92),
		NumberSequenceKeypoint.new(1,0.82),
	})
	g.Rotation = 90
	g.Parent = f
	return f
end

local function particles(host)
	for i=1,8 do
		local p = Instance.new("Frame")
		p.AnchorPoint = Vector2.new(0.5,0.5)
		p.Position = UDim2.fromScale(math.random(), math.random())
		p.Size = UDim2.fromOffset(2+math.random(0,2), 2+math.random(0,2))
		p.BackgroundColor3 = L.white
		p.BackgroundTransparency = 0.5 + math.random()*0.3
		p.ZIndex = (host.ZIndex or 1)+2
		p.Parent = host
		corner(p, UDim.new(1,0))
		task.spawn(function()
			local bx,by = math.random(), math.random()
			local spd = 0.2 + math.random()*0.4
			local ph = math.random()*6
			while p and p.Parent do
				local t = os.clock()*spd + ph
				p.Position = UDim2.fromScale(bx+math.sin(t)*0.04, by+math.cos(t*0.8)*0.03)
				p.BackgroundTransparency = 0.5 + math.sin(t*1.8)*0.28
				RunService.Heartbeat:Wait()
			end
		end)
	end
end

local function press(btn, sc)
	local hov, held = false, false
	btn.MouseEnter:Connect(function()
		hov=true
		if not held then spring(sc,"snappy",{Scale=1.06}) end
	end)
	btn.MouseLeave:Connect(function()
		hov,held=false,false
		spring(sc,"snappy",{Scale=1})
	end)
	btn.InputBegan:Connect(function(io)
		if io.UserInputType==Enum.UserInputType.MouseButton1 or io.UserInputType==Enum.UserInputType.Touch then
			held=true
			spring(sc,"snappy",{Scale=0.90})
		end
	end)
	btn.InputEnded:Connect(function(io)
		if io.UserInputType==Enum.UserInputType.MouseButton1 or io.UserInputType==Enum.UserInputType.Touch then
			held=false
			spring(sc,"balloon",{Scale=hov and 1.06 or 1})
		end
	end)
end

-- ============================================================
-- HOST + CLEANUP
-- ============================================================
local function hostGui()
	local ok,h = pcall(function() return gethui() end)
	if ok and typeof(h)=="Instance" then return h end
	return playerGui
end

pcall(function()
	for _,n in ipairs({"GaramaCombined3D","GaramaCombined3DPro","GARAMA COMBINED LAGGER"}) do
		local o = hostGui():FindFirstChild(n)
		if o then o:Destroy() end
	end
end)

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "GaramaCombined3DPro"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.DisplayOrder = 9999
screenGui.Parent = hostGui()

-- ============================================================
-- SIZES
-- ============================================================
local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
local GUI_W = isMobile and 220 or 248
local GUI_H = isMobile and 520 or 540
local MINI_H = 104
local PANEL_W = 300
local PANEL_H = 320

-- ============================================================
-- ROOT
-- ============================================================
local root = Instance.new("Frame")
root.Name = "Root"
root.Size = UDim2.fromOffset(GUI_W, config.Minimized and MINI_H or GUI_H)
root.BackgroundColor3 = L.card
root.ClipsDescendants = true
root.Active = true
root.Parent = screenGui

local rootGrad, rootSt = balloon(root, 28, L.cardTop, L.card, L.bg, L.hair, 0.08, 2.2)
gloss(root, 28, 0.48)
bottomBounce(root, 28)
particles(root)

local uiScale = Instance.new("UIScale", root)
uiScale.Scale = config.GuiScale

local function viewportSize()
	local cam = workspace.CurrentCamera
	return (cam and cam.ViewportSize) or Vector2.new(1920,1080)
end

local function clampRoot()
	local vs = viewportSize()
	local inset = GuiService:GetGuiInset()
	local s = uiScale.Scale
	local w = GUI_W * s
	local h = (config.Minimized and MINI_H or GUI_H) * s
	local maxX = math.max(0, vs.X - w - 8)
	local maxY = math.max(0, vs.Y - inset.Y - h - 8)
	local x = math.clamp(root.Position.X.Offset, 4, maxX)
	local y = math.clamp(root.Position.Y.Offset, 4, maxY)
	root.Position = UDim2.fromOffset(x, y)
end

if config.MainX and config.MainY then
	root.Position = UDim2.fromOffset(config.MainX, config.MainY)
else
	root.Position = UDim2.new(0.5, -GUI_W/2, 0.5, -GUI_H/2)
end
clampRoot()

-- ============================================================
-- HEADER
-- ============================================================
local header = Instance.new("Frame")
header.Size = UDim2.new(1,0,0,60)
header.BackgroundTransparency = 1
header.ZIndex = 12
header.Parent = root

local titleImg = Instance.new("ImageLabel")
titleImg.Position = UDim2.fromOffset(12, 8)
titleImg.Size = UDim2.fromOffset(130, 42)
titleImg.BackgroundTransparency = 1
titleImg.Image = "rbxassetid://131386636379095"
titleImg.ScaleType = Enum.ScaleType.Fit
titleImg.ZIndex = 14
titleImg.Parent = header

local headerLine = Instance.new("Frame")
headerLine.Position = UDim2.fromOffset(12, 54)
headerLine.Size = UDim2.new(1,-24,0,1)
headerLine.BackgroundColor3 = L.hair
headerLine.BackgroundTransparency = 0.3
headerLine.ZIndex = 13
headerLine.Parent = header
local lineG = Instance.new("UIGradient")
lineG.Color = ColorSequence.new(L.hair, L.accent, L.hair)
lineG.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0,0.5),
	NumberSequenceKeypoint.new(0.5,0),
	NumberSequenceKeypoint.new(1,0.5),
})
lineG.Parent = headerLine

local function makeHeadBtn(text, xOff, w)
	local b = Instance.new("TextButton")
	b.AnchorPoint = Vector2.new(1,0)
	b.Position = UDim2.new(1, xOff, 0, 12)
	b.Size = UDim2.fromOffset(w, 32)
	b.BackgroundColor3 = L.ctrl
	b.Text = ""
	b.AutoButtonColor = false
	b.ZIndex = 15
	b.Parent = header
	local g, st = balloon(b, 14, L.ctrlHi, L.ctrl, L.bg2, L.hair, 0.22, 1.5)
	gloss(b, 14, 0.4)
	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.fromScale(1,1)
	lbl.BackgroundTransparency = 1
	lbl.Text = text
	lbl.TextColor3 = L.text
	lbl.TextSize = 10
	lbl.Font = currentFont
	lbl.ZIndex = 17
	lbl.Parent = b
	local sc = Instance.new("UIScale", b)
	press(b, sc)
	return b, g, st, lbl, sc
end

local minBtn, minGrad, minSt, minLbl = makeHeadBtn(config.Minimized and "+" or "—", -8, 34)
local lockBtn, lockGrad, lockSt, lockLbl = makeHeadBtn("LOCK", -46, 44)
local guiBtn, guiGrad, guiSt, guiLbl = makeHeadBtn("GUI", -94, 42)

-- ============================================================
-- CONTENT
-- ============================================================
local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(0, 64)
content.Size = UDim2.new(1,0,1,-64)
content.BackgroundTransparency = 1
content.ClipsDescendants = true
content.ZIndex = 6
content.Parent = root

local miniBar = Instance.new("Frame")
miniBar.Position = UDim2.fromOffset(12, 6)
miniBar.Size = UDim2.new(1,-24,0,38)
miniBar.BackgroundTransparency = 1
miniBar.Visible = config.Minimized
miniBar.ZIndex = 7
miniBar.Parent = content

local function makeMainBtn(parent, text, pos, size)
	local b = Instance.new("TextButton")
	b.Position = pos
	b.Size = size
	b.BackgroundColor3 = L.accent
	b.Text = text
	b.TextColor3 = L.white
	b.TextSize = 14
	b.Font = currentFont
	b.AutoButtonColor = false
	b.ZIndex = 9
	b.Parent = parent
	local g, st = balloon(b, 14, L.accentHi, L.accent, L.accentDeep, L.accentDeep, 0.18, 1.6)
	gloss(b, 14, 0.35)
	local sc = Instance.new("UIScale", b)
	press(b, sc)
	return b, g, st
end

local miniDns, miniDnsG = makeMainBtn(miniBar, "DNS", UDim2.new(0,0,0,0), UDim2.new(0.5,-5,1,0))
local miniPkt, miniPktG = makeMainBtn(miniBar, "PACKET", UDim2.new(0.5,5,0,0), UDim2.new(0.5,-5,1,0))

local expanded = Instance.new("Frame")
expanded.Size = UDim2.fromScale(1,1)
expanded.BackgroundTransparency = 1
expanded.Visible = not config.Minimized
expanded.ZIndex = 7
expanded.Parent = content

local dnsBtn, dnsGrad = makeMainBtn(expanded, "DNS", UDim2.fromOffset(12,6), UDim2.new(0.5,-16,0,42))
local pktBtn, pktGrad = makeMainBtn(expanded, "PACKET", UDim2.new(0.5,4,0,6), UDim2.new(0.5,-16,0,42))

-- Sections
local function makeSection(y, h, title)
	local p = Instance.new("Frame")
	p.Position = UDim2.fromOffset(12, y)
	p.Size = UDim2.new(1,-24,0,h)
	p.BackgroundColor3 = L.bg2
	p.ZIndex = 8
	p.Parent = expanded
	balloon(p, 16, L.ctrlHi:Lerp(L.bg2,0.45), L.bg2, L.bg, L.hair, 0.4, 1.5)
	gloss(p, 16, 0.48)

	local bar = Instance.new("Frame")
	bar.Position = UDim2.fromOffset(12, 13)
	bar.Size = UDim2.fromOffset(3, 13)
	bar.BackgroundColor3 = L.accent
	bar.ZIndex = 10
	bar.Parent = p
	corner(bar, UDim.new(1,0))

	local lbl = Instance.new("TextLabel")
	lbl.Position = UDim2.fromOffset(22, 9)
	lbl.Size = UDim2.new(1,-30,0,18)
	lbl.BackgroundTransparency = 1
	lbl.Text = title
	lbl.TextColor3 = L.text
	lbl.TextSize = 12
	lbl.Font = currentFont
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 10
	lbl.Parent = p
	return p, bar, lbl
end

local powerPanel, powerBar, powerTitle = makeSection(58, 178, "POWER")

local powerBoxes = {} -- for streamer hide
local function makePowerRow(parent, label, y, getV, setV)
	local lbl = Instance.new("TextLabel")
	lbl.Position = UDim2.fromOffset(14, y)
	lbl.Size = UDim2.fromOffset(88, 16)
	lbl.BackgroundTransparency = 1
	lbl.Text = label
	lbl.TextColor3 = L.textDim
	lbl.TextSize = 11
	lbl.Font = Enum.Font.GothamBold
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 11
	lbl.Parent = parent

	local function smallBtn(txt, x)
		local b = Instance.new("TextButton")
		b.Position = UDim2.fromOffset(x, y-3)
		b.Size = UDim2.fromOffset(26, 24)
		b.BackgroundColor3 = L.ctrl
		b.Text = txt
		b.TextColor3 = L.text
		b.TextSize = 15
		b.Font = currentFont
		b.AutoButtonColor = false
		b.ZIndex = 12
		b.Parent = parent
		balloon(b, 8, L.ctrlHi, L.ctrl, L.bg2, L.hair, 0.28, 1.2)
		local sc = Instance.new("UIScale", b)
		press(b, sc)
		return b
	end

	local minus = smallBtn("−", 108)
	local plus  = smallBtn("+", 198)

	local box = Instance.new("TextBox")
	box.Position = UDim2.fromOffset(138, y-3)
	box.Size = UDim2.fromOffset(56, 24)
	box.BackgroundColor3 = L.field
	box.Text = tostring(getV())
	box.TextColor3 = L.accentHi
	box.TextSize = 13
	box.Font = currentFont
	box.ClearTextOnFocus = false
	box.ZIndex = 12
	box.Parent = parent
	balloon(box, 8, L.ctrl:Lerp(L.field,0.5), L.field, L.black, L.fieldStroke, 0.12, 1.3)
	table.insert(powerBoxes, box)

	local function refresh() box.Text = tostring(getV()) end
	minus.MouseButton1Click:Connect(function()
		clickPlay()
		setV(math.max(1, getV()-1000))
		refresh()
		saveConfig()
	end)
	plus.MouseButton1Click:Connect(function()
		clickPlay()
		setV(math.min(1000000, getV()+1000))
		refresh()
		saveConfig()
	end)
	box.FocusLost:Connect(function()
		local v = tonumber(box.Text)
		if v then setV(math.clamp(math.floor(v),1,1000000)) end
		refresh()
		saveConfig()
	end)
	return refresh
end

makePowerRow(powerPanel, "DNS Go",    36, function() return config.DnsPowerGo end,    function(v) config.DnsPowerGo=v end)
makePowerRow(powerPanel, "DNS Steal", 64, function() return config.DnsPowerSteal end, function(v) config.DnsPowerSteal=v end)
makePowerRow(powerPanel, "PKT Go",    100, function() return config.PacketPowerGo end, function(v) config.PacketPowerGo=v end)
makePowerRow(powerPanel, "PKT Steal", 128, function() return config.PacketPowerSteal end, function(v) config.PacketPowerSteal=v end)

local modeHint = Instance.new("TextLabel")
modeHint.Position = UDim2.fromOffset(14, 156)
modeHint.Size = UDim2.new(1,-28,0,16)
modeHint.BackgroundTransparency = 1
modeHint.Text = "MODE: GO"
modeHint.TextColor3 = L.accentHi
modeHint.TextSize = 11
modeHint.Font = Enum.Font.GothamBold
modeHint.TextXAlignment = Enum.TextXAlignment.Left
modeHint.ZIndex = 11
modeHint.Parent = powerPanel

-- Streamer overlay
local streamOverlay = Instance.new("Frame")
streamOverlay.Position = UDim2.fromOffset(10, 32)
streamOverlay.Size = UDim2.new(1,-20,0,120)
streamOverlay.BackgroundColor3 = L.field
streamOverlay.BackgroundTransparency = 0.05
streamOverlay.Visible = config.Streamer
streamOverlay.ZIndex = 20
streamOverlay.Parent = powerPanel
balloon(streamOverlay, 12, L.ctrl, L.field, L.black, L.accent, 0, 2)
local streamTxt = Instance.new("TextLabel")
streamTxt.Size = UDim2.fromScale(1,1)
streamTxt.BackgroundTransparency = 1
streamTxt.Text = "••••  ••••"
streamTxt.TextColor3 = L.accent
streamTxt.TextSize = 18
streamTxt.Font = currentFont
streamTxt.ZIndex = 22
streamTxt.Parent = streamOverlay

-- Keybind
local keyPanel = makeSection(246, 48, "KEYBIND")
local keyBtn = Instance.new("TextButton")
keyBtn.AnchorPoint = Vector2.new(1,0.5)
keyBtn.Position = UDim2.new(1,-12,0.5,6)
keyBtn.Size = UDim2.fromOffset(78, 28)
keyBtn.BackgroundColor3 = L.field
keyBtn.Text = config.Keybind
keyBtn.TextColor3 = L.text
keyBtn.TextSize = 14
keyBtn.Font = currentFont
keyBtn.AutoButtonColor = false
keyBtn.ZIndex = 11
keyBtn.Parent = keyPanel
balloon(keyBtn, 10, L.ctrl:Lerp(L.field,0.5), L.field, L.black, L.fieldStroke, 0.12, 1.4)
local keySc = Instance.new("UIScale", keyBtn)
press(keyBtn, keySc)

-- CFrame
local walkPanel = makeSection(304, 78, "CFRAME WALK")
local studsBox = Instance.new("TextBox")
studsBox.Position = UDim2.fromOffset(14, 36)
studsBox.Size = UDim2.fromOffset(54, 26)
studsBox.BackgroundColor3 = L.field
studsBox.Text = tostring(config.CFrameStuds)
studsBox.TextColor3 = L.text
studsBox.TextSize = 13
studsBox.Font = currentFont
studsBox.ClearTextOnFocus = false
studsBox.ZIndex = 11
studsBox.Parent = walkPanel
balloon(studsBox, 8, L.ctrl:Lerp(L.field,0.5), L.field, L.black, L.fieldStroke, 0.12, 1.3)

local delayBox = Instance.new("TextBox")
delayBox.Position = UDim2.fromOffset(76, 36)
delayBox.Size = UDim2.fromOffset(54, 26)
delayBox.BackgroundColor3 = L.field
delayBox.Text = tostring(config.CFrameDelay)
delayBox.TextColor3 = L.text
delayBox.TextSize = 13
delayBox.Font = currentFont
delayBox.ClearTextOnFocus = false
delayBox.ZIndex = 11
delayBox.Parent = walkPanel
balloon(delayBox, 8, L.ctrl:Lerp(L.field,0.5), L.field, L.black, L.fieldStroke, 0.12, 1.3)

local walkToggle = Instance.new("TextButton")
walkToggle.AnchorPoint = Vector2.new(1,0)
walkToggle.Position = UDim2.new(1,-12,0,34)
walkToggle.Size = UDim2.fromOffset(70, 28)
walkToggle.BackgroundColor3 = L.ctrl
walkToggle.Text = "WALK"
walkToggle.TextColor3 = L.textDim
walkToggle.TextSize = 12
walkToggle.Font = currentFont
walkToggle.AutoButtonColor = false
walkToggle.ZIndex = 11
walkToggle.Parent = walkPanel
local walkGrad = balloon(walkToggle, 10, L.ctrlHi, L.ctrl, L.bg2, L.hair, 0.25, 1.4)
local walkSc = Instance.new("UIScale", walkToggle)
press(walkToggle, walkSc)

-- Stream toggle
local streamPanel = makeSection(392, 52, "STREAM")
local streamSwitch = Instance.new("TextButton")
streamSwitch.AnchorPoint = Vector2.new(1,0.5)
streamSwitch.Position = UDim2.new(1,-12,0.5,6)
streamSwitch.Size = UDim2.fromOffset(70, 28)
streamSwitch.BackgroundColor3 = L.ctrl
streamSwitch.Text = config.Streamer and "ON" or "OFF"
streamSwitch.TextColor3 = config.Streamer and L.white or L.textDim
streamSwitch.TextSize = 12
streamSwitch.Font = currentFont
streamSwitch.AutoButtonColor = false
streamSwitch.ZIndex = 11
streamSwitch.Parent = streamPanel
local streamGrad = balloon(streamSwitch, 10, L.ctrlHi, L.ctrl, L.bg2, L.hair, 0.25, 1.4)
local streamSc = Instance.new("UIScale", streamSwitch)
press(streamSwitch, streamSc)

-- Size (kept simple in main for quick access)
local sizePanel = makeSection(454, 56, "MENU SIZE")
local sizeMinus = Instance.new("TextButton")
sizeMinus.Position = UDim2.fromOffset(14, 28)
sizeMinus.Size = UDim2.fromOffset(30, 26)
sizeMinus.BackgroundColor3 = L.ctrl
sizeMinus.Text = "−"
sizeMinus.TextColor3 = L.text
sizeMinus.TextSize = 16
sizeMinus.Font = currentFont
sizeMinus.AutoButtonColor = false
sizeMinus.ZIndex = 11
sizeMinus.Parent = sizePanel
balloon(sizeMinus, 8, L.ctrlHi, L.ctrl, L.bg2, L.hair, 0.28, 1.2)
local sizeMinusSc = Instance.new("UIScale", sizeMinus)
press(sizeMinus, sizeMinusSc)

local sizeBox = Instance.new("TextBox")
sizeBox.Position = UDim2.fromOffset(50, 28)
sizeBox.Size = UDim2.fromOffset(60, 26)
sizeBox.BackgroundColor3 = L.field
sizeBox.Text = string.format("%.2f", config.GuiScale)
sizeBox.TextColor3 = L.accentHi
sizeBox.TextSize = 13
sizeBox.Font = currentFont
sizeBox.ClearTextOnFocus = false
sizeBox.ZIndex = 11
sizeBox.Parent = sizePanel
balloon(sizeBox, 8, L.ctrl:Lerp(L.field,0.5), L.field, L.black, L.fieldStroke, 0.12, 1.3)

local sizePlus = Instance.new("TextButton")
sizePlus.Position = UDim2.fromOffset(116, 28)
sizePlus.Size = UDim2.fromOffset(30, 26)
sizePlus.BackgroundColor3 = L.ctrl
sizePlus.Text = "+"
sizePlus.TextColor3 = L.text
sizePlus.TextSize = 16
sizePlus.Font = currentFont
sizePlus.AutoButtonColor = false
sizePlus.ZIndex = 11
sizePlus.Parent = sizePanel
balloon(sizePlus, 8, L.ctrlHi, L.ctrl, L.bg2, L.hair, 0.28, 1.2)
local sizePlusSc = Instance.new("UIScale", sizePlus)
press(sizePlus, sizePlusSc)

-- ============================================================
-- THEME PANEL (GUI button)
-- ============================================================
local themePanel = Instance.new("Frame")
themePanel.Name = "ThemePanel"
themePanel.AnchorPoint = Vector2.new(0, 0.5)
themePanel.Position = UDim2.new(0.5, GUI_W*0.5 + 16, 0.5, 0)
themePanel.Size = UDim2.fromOffset(0, PANEL_H)
themePanel.BackgroundColor3 = L.card
themePanel.ClipsDescendants = true
themePanel.Visible = false
themePanel.ZIndex = 30
themePanel.Parent = screenGui
local themeGrad, themeSt = balloon(themePanel, 26, L.cardTop, L.card, L.bg, L.hair, 0.08, 2.2)
gloss(themePanel, 26, 0.46)
bottomBounce(themePanel, 26)
particles(themePanel)

local themeTitle = Instance.new("TextLabel")
themeTitle.Position = UDim2.fromOffset(16, 12)
themeTitle.Size = UDim2.new(1,-32,0,22)
themeTitle.BackgroundTransparency = 1
themeTitle.Text = "Color"
themeTitle.TextColor3 = L.text
themeTitle.TextSize = 16
themeTitle.Font = currentFont
themeTitle.TextXAlignment = Enum.TextXAlignment.Left
themeTitle.ZIndex = 33
themeTitle.Parent = themePanel

-- Tabs
local tabBar = Instance.new("Frame")
tabBar.Position = UDim2.fromOffset(12, 42)
tabBar.Size = UDim2.new(1,-24,0,32)
tabBar.BackgroundColor3 = L.bg
tabBar.BackgroundTransparency = 0.15
tabBar.ZIndex = 32
tabBar.Parent = themePanel
corner(tabBar, 12)
stroke(tabBar, L.hair, 0.4, 1.3)

local tabs = {}
local function makeTab(key, label, order)
	local b = Instance.new("TextButton")
	b.Position = UDim2.new((order-1)/3, 0, 0, 0)
	b.Size = UDim2.new(1/3, 0, 1, 0)
	b.BackgroundColor3 = L.ctrl
	b.BackgroundTransparency = 0.15
	b.Text = ""
	b.AutoButtonColor = false
	b.ZIndex = 34
	b.Parent = tabBar
	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.fromScale(1,1)
	lbl.BackgroundTransparency = 1
	lbl.Text = label
	lbl.TextColor3 = L.textDim
	lbl.TextSize = 12
	lbl.Font = currentFont
	lbl.ZIndex = 35
	lbl.Parent = b
	local g, st = balloon(b, 12, L.ctrlHi, L.ctrl, L.bg2, L.hair, 0.3, 1.3)
	local sc = Instance.new("UIScale", b)
	press(b, sc)
	b.MouseButton1Click:Connect(function()
		clickPlay()
		activeTab = key
		themeTitle.Text = label
		updateTabs()
	end)
	return {key=key, btn=b, lbl=lbl, grad=g, st=st}
end

tabs.Color = makeTab("Color", "Color", 1)
tabs.Font  = makeTab("Font",  "Font",  2)
tabs.Size  = makeTab("Size",  "Size",  3)

local tabContent = Instance.new("Frame")
tabContent.Position = UDim2.fromOffset(12, 82)
tabContent.Size = UDim2.new(1,-24,1,-96)
tabContent.BackgroundColor3 = L.bg2
tabContent.BackgroundTransparency = 0.12
tabContent.ZIndex = 32
tabContent.Parent = themePanel
corner(tabContent, 14)
stroke(tabContent, L.hair, 0.35, 1.3)

-- Color page
local colorPage = Instance.new("Frame")
colorPage.Size = UDim2.fromScale(1,1)
colorPage.BackgroundTransparency = 1
colorPage.Visible = true
colorPage.ZIndex = 34
colorPage.Parent = tabContent

local palette = Instance.new("Frame")
palette.Position = UDim2.fromOffset(10, 14)
palette.Size = UDim2.new(1,-20,0,48)
palette.BackgroundTransparency = 1
palette.ZIndex = 35
palette.Parent = colorPage
local list = Instance.new("UIListLayout")
list.FillDirection = Enum.FillDirection.Horizontal
list.Padding = UDim.new(0,6)
list.HorizontalAlignment = Enum.HorizontalAlignment.Center
list.Parent = palette

local function applyAccent(col)
	L.accent = col
	L.accentHi = col:Lerp(Color3.new(1,1,1), 0.35)
	L.accentDeep = col:Lerp(Color3.new(0,0,0), 0.55)
	config.AccentR = math.floor(col.R*255+0.5)
	config.AccentG = math.floor(col.G*255+0.5)
	config.AccentB = math.floor(col.B*255+0.5)

	-- Update main buttons
	dnsGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, L.accentHi),
		ColorSequenceKeypoint.new(0.5, L.accent),
		ColorSequenceKeypoint.new(1, L.accentDeep),
	})
	pktGrad.Color = dnsGrad.Color
	miniDnsG.Color = dnsGrad.Color
	miniPktG.Color = dnsGrad.Color

	powerBar.BackgroundColor3 = L.accent
	modeHint.TextColor3 = L.accentHi
	lineG.Color = ColorSequence.new(L.hair, L.accent, L.hair)
	streamTxt.TextColor3 = L.accent
	for _, box in ipairs(powerBoxes) do
		box.TextColor3 = L.accentHi
	end
	sizeBox.TextColor3 = L.accentHi
	titleImg.ImageColor3 = Color3.new(1,1,1):Lerp(L.accent, 0.25)

	if config.Streamer then
		streamGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, L.accentHi),
			ColorSequenceKeypoint.new(0.5, L.accent),
			ColorSequenceKeypoint.new(1, L.accentDeep),
		})
	end
	saveConfig()
end

for i, th in ipairs(THEMES) do
	local sw = Instance.new("TextButton")
	sw.Size = UDim2.fromOffset(26, 26)
	sw.BackgroundColor3 = th.c
	sw.Text = ""
	sw.LayoutOrder = i
	sw.ZIndex = 36
	sw.Parent = palette
	corner(sw, UDim.new(1,0))
	stroke(sw, L.white, 0.35, 1.4)
	local sc = Instance.new("UIScale", sw)
	press(sw, sc)
	sw.MouseButton1Click:Connect(function()
		clickPlay()
		applyAccent(th.c)
	end)
end

local colorHint = Instance.new("TextLabel")
colorHint.Position = UDim2.fromOffset(12, 78)
colorHint.Size = UDim2.new(1,-24,0,40)
colorHint.BackgroundTransparency = 1
colorHint.Text = "Elige un color.\nSe aplica a botones, contornos e imagen."
colorHint.TextColor3 = L.textDim
colorHint.TextSize = 12
colorHint.Font = Enum.Font.Gotham
colorHint.TextWrapped = true
colorHint.ZIndex = 35
colorHint.Parent = colorPage

-- Font page
local fontPage = Instance.new("Frame")
fontPage.Size = UDim2.fromScale(1,1)
fontPage.BackgroundTransparency = 1
fontPage.Visible = false
fontPage.ZIndex = 34
fontPage.Parent = tabContent

local fontGrid = Instance.new("ScrollingFrame")
fontGrid.Position = UDim2.fromOffset(8, 8)
fontGrid.Size = UDim2.new(1,-16,1,-16)
fontGrid.BackgroundTransparency = 1
fontGrid.ScrollBarThickness = 3
fontGrid.ScrollBarImageColor3 = L.accent
fontGrid.CanvasSize = UDim2.fromOffset(0, #FONTS_LIST * 34)
fontGrid.ZIndex = 35
fontGrid.Parent = fontPage
local gridLayout = Instance.new("UIGridLayout")
gridLayout.CellSize = UDim2.new(0.5,-6,0,30)
gridLayout.CellPadding = UDim2.fromOffset(8,6)
gridLayout.Parent = fontGrid

local fontTargets = {dnsBtn, pktBtn, miniDns, miniPkt, lockLbl, guiLbl, minLbl, powerTitle, keyBtn, walkToggle, streamSwitch, themeTitle}

for i, f in ipairs(FONTS_LIST) do
	local fb = Instance.new("TextButton")
	fb.BackgroundColor3 = L.ctrl
	fb.Text = f.label
	fb.TextColor3 = L.text
	fb.TextSize = 12
	fb.Font = f.fam
	fb.LayoutOrder = i
	fb.ZIndex = 36
	fb.Parent = fontGrid
	corner(fb, 10)
	balloon(fb, 10, L.ctrlHi, L.ctrl, L.bg2, L.hair, 0.28, 1.3)
	local sc = Instance.new("UIScale", fb)
	press(fb, sc)
	fb.MouseButton1Click:Connect(function()
		clickPlay()
		currentFont = f.fam
		config.FontFamily = f.label
		for _, obj in ipairs(fontTargets) do
			pcall(function() obj.Font = currentFont end)
		end
		for _, child in ipairs(fontGrid:GetChildren()) do
			if child:IsA("TextButton") then
				child.BackgroundColor3 = L.ctrl
			end
		end
		fb.BackgroundColor3 = L.accent
		saveConfig()
	end)
end

-- Size page
local sizePage = Instance.new("Frame")
sizePage.Size = UDim2.fromScale(1,1)
sizePage.BackgroundTransparency = 1
sizePage.Visible = false
sizePage.ZIndex = 34
sizePage.Parent = tabContent

local sizeLabel = Instance.new("TextLabel")
sizeLabel.Position = UDim2.fromOffset(14, 16)
sizeLabel.Size = UDim2.new(1,-28,0,18)
sizeLabel.BackgroundTransparency = 1
sizeLabel.Text = "UI SIZE"
sizeLabel.TextColor3 = L.textDim
sizeLabel.TextSize = 12
sizeLabel.Font = Enum.Font.GothamBold
sizeLabel.ZIndex = 35
sizeLabel.Parent = sizePage

local sizeVal = Instance.new("TextLabel")
sizeVal.Position = UDim2.fromOffset(14, 40)
sizeVal.Size = UDim2.new(1,-28,0,32)
sizeVal.BackgroundTransparency = 1
sizeVal.Text = string.format("%d%%", math.floor(config.GuiScale*100+0.5))
sizeVal.TextColor3 = L.text
sizeVal.TextSize = 26
sizeVal.Font = currentFont
sizeVal.ZIndex = 35
sizeVal.Parent = sizePage

local sizeTrack = Instance.new("Frame")
sizeTrack.Position = UDim2.fromOffset(16, 90)
sizeTrack.Size = UDim2.new(1,-32,0,18)
sizeTrack.BackgroundColor3 = L.ctrl
sizeTrack.ZIndex = 35
sizeTrack.Parent = sizePage
corner(sizeTrack, UDim.new(1,0))

local sizeFill = Instance.new("Frame")
sizeFill.Size = UDim2.new((config.GuiScale-0.55)/1.05, 0, 1, 0)
sizeFill.BackgroundColor3 = L.accent
sizeFill.ZIndex = 36
sizeFill.Parent = sizeTrack
corner(sizeFill, UDim.new(1,0))

local sizeThumb = Instance.new("Frame")
sizeThumb.AnchorPoint = Vector2.new(0.5,0.5)
sizeThumb.Position = UDim2.new((config.GuiScale-0.55)/1.05, 0, 0.5, 0)
sizeThumb.Size = UDim2.fromOffset(22,22)
sizeThumb.BackgroundColor3 = L.white
sizeThumb.ZIndex = 37
sizeThumb.Parent = sizeTrack
corner(sizeThumb, UDim.new(1,0))
stroke(sizeThumb, L.black, 0.4, 1.4)

local function setScale(s)
	s = math.clamp(math.floor(s*100+0.5)/100, 0.55, 1.6)
	config.GuiScale = s
	spring(uiScale, "balloon", {Scale = s})
	sizeVal.Text = string.format("%d%%", math.floor(s*100+0.5))
	sizeBox.Text = string.format("%.2f", s)
	local rel = (s-0.55)/1.05
	spring(sizeFill, "snappy", {Size = UDim2.new(rel,0,1,0)})
	spring(sizeThumb, "snappy", {Position = UDim2.new(rel,0,0.5,0)})
	task.defer(clampRoot)
	saveConfig()
end

local sizeDragging = false
sizeTrack.InputBegan:Connect(function(i)
	if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
		sizeDragging = true
		local abs = sizeTrack.AbsolutePosition
		local asz = sizeTrack.AbsoluteSize
		local rel = math.clamp((i.Position.X-abs.X)/math.max(1,asz.X),0,1)
		setScale(0.55 + rel*1.05)
	end
end)
UserInputService.InputChanged:Connect(function(i)
	if not sizeDragging then return end
	if i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch then
		local abs = sizeTrack.AbsolutePosition
		local asz = sizeTrack.AbsoluteSize
		local rel = math.clamp((i.Position.X-abs.X)/math.max(1,asz.X),0,1)
		setScale(0.55 + rel*1.05)
	end
end)
UserInputService.InputEnded:Connect(function(i)
	if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
		sizeDragging = false
	end
end)

function updateTabs()
	for k,t in pairs(tabs) do
		if k == activeTab then
			t.lbl.TextColor3 = L.white
			t.grad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, L.accentHi),
				ColorSequenceKeypoint.new(0.5, L.accent),
				ColorSequenceKeypoint.new(1, L.accentDeep),
			})
		else
			t.lbl.TextColor3 = L.textDim
			t.grad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, L.ctrlHi),
				ColorSequenceKeypoint.new(0.5, L.ctrl),
				ColorSequenceKeypoint.new(1, L.bg2),
			})
		end
	end
	colorPage.Visible = activeTab=="Color"
	fontPage.Visible  = activeTab=="Font"
	sizePage.Visible  = activeTab=="Size"
end
updateTabs()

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
					local pn = obj.Parent and obj.Parent.Name:lower() or ""
					if name:find("brainrot") or pn:find("brainrot") or name:find("toilet") or pn:find("toilet") then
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
			if intensity ~= lastInt then lastInt=intensity payload=getPayload(lastInt) end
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
	if dnsThread then pcall(task.cancel, dnsThread) dnsThread=nil end
end

local function startPacketLoop()
	if packetActive or not Event then return end
	packetActive = true
	packetThread = task.spawn(function()
		local lastInt, payload = -1, nil
		while packetActive do
			local raw = holdingBrainrot and config.PacketPowerSteal or config.PacketPowerGo
			local intensity = math.clamp(math.floor(tonumber(raw) or 1000), 1000, 200000)
			if intensity ~= lastInt then lastInt=intensity payload=getPayload(intensity) end
			for _=1,3 do pcall(function() Event:FireServer(payload) end) end
			task.wait(0.01)
		end
		packetThread = nil
	end)
end
local function stopPacketLoop()
	packetActive = false
	if packetThread then pcall(task.cancel, packetThread) packetThread=nil end
end

local function isBrainrotPart(obj)
	if not obj:IsA("BasePart") then return false end
	local name = obj.Name:lower()
	local pn = obj.Parent and obj.Parent.Name:lower() or ""
	return name:find("brainrot") or pn:find("brainrot") or name:find("toilet") or pn:find("toilet")
end
local function getCarriedBrainrot(hrp)
	local best, bestD = nil, 30
	for _, obj in ipairs(workspace:GetDescendants()) do
		if isBrainrotPart(obj) and obj ~= hrp and not obj.Anchored then
			local d = (obj.Position - hrp.Position).Magnitude
			if d < bestD then best,bestD = obj,d end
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
				local tp = brain.Position + flat * config.CFrameStuds
				brain.CFrame = CFrame.new(tp, tp + brain.CFrame.LookVector)
			end)
		end
		local np = hrp.Position + flat * config.CFrameStuds
		pcall(function() hrp.CFrame = CFrame.new(np, np + hrp.CFrame.LookVector) end)
	end)
end
local function stopCFrameWalk()
	if cframeConn then cframeConn:Disconnect() cframeConn=nil end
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
		miniDns.Text = "DNS ON"
		dnsGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(80,255,150)),
			ColorSequenceKeypoint.new(0.5, L.green),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(20,120,60)),
		})
		miniDnsG.Color = dnsGrad.Color
	else
		dnsBtn.Text = "DNS"
		miniDns.Text = "DNS"
		dnsGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, L.accentHi),
			ColorSequenceKeypoint.new(0.5, L.accent),
			ColorSequenceKeypoint.new(1, L.accentDeep),
		})
		miniDnsG.Color = dnsGrad.Color
	end
end
local function paintPacket()
	if packetActive then
		pktBtn.Text = "PACKET ON"
		miniPkt.Text = "PACKET ON"
		pktGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(80,255,150)),
			ColorSequenceKeypoint.new(0.5, L.green),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(20,120,60)),
		})
		miniPktG.Color = pktGrad.Color
	else
		pktBtn.Text = "PACKET"
		miniPkt.Text = "PACKET"
		pktGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, L.accentHi),
			ColorSequenceKeypoint.new(0.5, L.accent),
			ColorSequenceKeypoint.new(1, L.accentDeep),
		})
		miniPktG.Color = pktGrad.Color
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
	else
		lockLbl.Text = "LOCK"
		lockLbl.TextColor3 = L.text
		lockGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, L.ctrlHi),
			ColorSequenceKeypoint.new(0.5, L.ctrl),
			ColorSequenceKeypoint.new(1, L.bg2),
		})
	end
end
local function paintStream()
	if config.Streamer then
		streamSwitch.Text = "ON"
		streamSwitch.TextColor3 = L.white
		streamGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, L.accentHi),
			ColorSequenceKeypoint.new(0.5, L.accent),
			ColorSequenceKeypoint.new(1, L.accentDeep),
		})
		streamOverlay.Visible = true
	else
		streamSwitch.Text = "OFF"
		streamSwitch.TextColor3 = L.textDim
		streamGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, L.ctrlHi),
			ColorSequenceKeypoint.new(0.5, L.ctrl),
			ColorSequenceKeypoint.new(1, L.bg2),
		})
		streamOverlay.Visible = false
	end
end
local function paintGuiBtn()
	if themeOpen then
		guiGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, L.accentHi),
			ColorSequenceKeypoint.new(0.5, L.accent),
			ColorSequenceKeypoint.new(1, L.accentDeep),
		})
		guiLbl.TextColor3 = L.white
	else
		guiGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, L.ctrlHi),
			ColorSequenceKeypoint.new(0.5, L.ctrl),
			ColorSequenceKeypoint.new(1, L.bg2),
		})
		guiLbl.TextColor3 = L.text
	end
end

-- Connections
dnsBtn.MouseButton1Click:Connect(function()
	clickPlay()
	if dnsActive then stopDnsLoop() else startDnsLoop() end
	paintDns()
	applyWalkState()
end)
miniDns.MouseButton1Click:Connect(function()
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
miniPkt.MouseButton1Click:Connect(function()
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

streamSwitch.MouseButton1Click:Connect(function()
	clickPlay()
	config.Streamer = not config.Streamer
	paintStream()
	saveConfig()
end)

lockBtn.MouseButton1Click:Connect(function()
	clickPlay()
	config.MainLocked = not config.MainLocked
	paintLock()
	saveConfig()
end)

local function setThemeOpen(state)
	if state == themeOpen then return end
	themeOpen = state
	if state then
		themePanel.Visible = true
		themePanel.Size = UDim2.fromOffset(0, PANEL_H)
		spring(themePanel, "smooth", {Size = UDim2.fromOffset(PANEL_W, PANEL_H)})
	else
		spring(themePanel, "smooth", {Size = UDim2.fromOffset(0, PANEL_H)})
		task.delay(0.28, function()
			if not themeOpen then themePanel.Visible = false end
		end)
	end
	paintGuiBtn()
end

guiBtn.MouseButton1Click:Connect(function()
	clickPlay()
	setThemeOpen(not themeOpen)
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
	task.delay(0.35, function()
		isAnimating = false
		clampRoot()
	end)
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

-- Size controls
sizeMinus.MouseButton1Click:Connect(function()
	clickPlay()
	setScale(config.GuiScale - 0.05)
end)
sizePlus.MouseButton1Click:Connect(function()
	clickPlay()
	setScale(config.GuiScale + 0.05)
end)
sizeBox.FocusLost:Connect(function()
	local v = tonumber(sizeBox.Text)
	if v then setScale(v) end
	sizeBox.Text = string.format("%.2f", config.GuiScale)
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

-- Drag + clamp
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
			clampRoot()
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

-- Keep theme panel next to root
RunService.Heartbeat:Connect(function()
	if not themePanel then return end
	local s = uiScale.Scale
	local offX = root.Position.X.Offset + (GUI_W * s) + 14
	local offY = root.Position.Y.Offset + (root.AbsoluteSize.Y * 0.5) - (PANEL_H * 0.5)
	themePanel.Position = UDim2.fromOffset(offX, offY)
end)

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

-- Viewport resize clamp
RunService.Heartbeat:Connect(function()
	clampRoot()
end)

-- Init
applyAccent(L.accent)
paintDns()
paintPacket()
paintWalk()
paintLock()
paintStream()
paintGuiBtn()
if config.Minimized then
	expanded.Visible = false
	miniBar.Visible = true
	minLbl.Text = "+"
end

print("[Garama Combined 3D Pro] Listo")