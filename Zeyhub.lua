--- leaked by https://discord.gg/nN2v7GbjNu
if _G.RivalHubRunning then
	warn("[ZeyHubb.vs] Instancia previa detectada. Se recomienda rejoin si hay comportamiento errático.")
end
_G.RivalHubRunning = false
_G.__RivalHubMainOriginalPos = nil
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local HS = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local LP = Players.LocalPlayer
if not LP then
	local _lpConn
	_lpConn = Players.PlayerAdded:Connect(function(p)
		LP = p
	end)
	local _t0 = tick()
	while not LP and tick() - _t0 < 15 do
		task.wait(0.1)
	end
	if _lpConn then
		_lpConn:Disconnect()
	end
end
if not LP then
	warn("[ZeyHubb.vs] LocalPlayer no disponible en 15s. Abortando.")
	return
end
local pgui = LP:WaitForChild("PlayerGui", 20)
if not pgui then
	warn("[ZeyHubb.vs] PlayerGui no cargó en 20s. Abortando.")
	return
end
local camera = Workspace.CurrentCamera
_G.RivalHubRunning = true
_G.RivalHubSession = (_G.RivalHubSession or 0) + 1
local _mySession = _G.RivalHubSession
local RIVALHUB_LANGUAGE = "en"
local RIVALHUB_TRANSLATIONS = {
	es = {
		["RESET ALL SETTINGS"] = "RESTABLECER TODO",
		["SETTINGS RESET"] = "AJUSTES RESTABLECIDOS",
		["CONFIRM?"] = "¿CONFIRMAR?",
		["ERROR"] = "ERROR",
		["RESET"] = "RESTABLECER",
		["Keybinds"] = "TECLAS",
		["Carry Mode"] = "MODO CARGAR",
		["Lagger Mode"] = "MODO LAG",
		["Auto Left"] = "AUTO IZQUIERDA",
		["Auto Right"] = "AUTO DERECHA",
		["Auto Bat"] = "AUTO BATE",
		["TP Down"] = "TP ABAJO",
		["Drop Brainrot"] = "SOLTAR BRAINROT",
		["Hide GUI"] = "OCULTAR MENÚ",
		["Normal Speed"] = "VELOCIDAD NORMAL",
		["Carry Speed"] = "VELOCIDAD CARGAR",
		["Current Mode"] = "MODO ACTUAL",
		["ACTIVATE"] = "ACTIVAR",
	},
	pt = {
		["RESET ALL SETTINGS"] = "REDEFINIR TUDO",
		["SETTINGS RESET"] = "CONFIGURAÇÕES REDEFINIDAS",
		["CONFIRM?"] = "CONFIRMAR?",
		["ERROR"] = "ERRO",
		["RESET"] = "REDEFINIR",
		["Keybinds"] = "TECLAS",
		["Carry Mode"] = "MODO CARREGAR",
		["Auto Left"] = "AUTO ESQUERDA",
		["Auto Right"] = "AUTO DIREITA",
		["Hide GUI"] = "OCULTAR MENU",
		["Normal Speed"] = "VELOCIDADE NORMAL",
		["Carry Speed"] = "VELOCIDADE CARREGAR",
		["ACTIVATE"] = "ATIVAR",
	},
	fr = {
		["RESET ALL SETTINGS"] = "RÉINITIALISER",
		["SETTINGS RESET"] = "PARAMÈTRES RÉINITIALISÉS",
		["CONFIRM?"] = "CONFIRMER ?",
		["ERROR"] = "ERREUR",
		["RESET"] = "RÉINITIALISER",
		["Keybinds"] = "RACCOURCIS",
		["Carry Mode"] = "MODE PORTER",
		["Auto Left"] = "AUTO GAUCHE",
		["Auto Right"] = "AUTO DROITE",
		["Hide GUI"] = "MASQUER LE MENU",
		["Normal Speed"] = "VITESSE NORMALE",
		["Carry Speed"] = "VITESSE PORTER",
		["ACTIVATE"] = "ACTIVER",
	},
	de = {
		["RESET ALL SETTINGS"] = "ALLES ZURÜCKSETZEN",
		["SETTINGS RESET"] = "EINSTELLUNGEN ZURÜCKGESETZT",
		["CONFIRM?"] = "BESTÄTIGEN?",
		["ERROR"] = "FEHLER",
		["RESET"] = "ZURÜCKSETZEN",
		["Keybinds"] = "TASTEN",
		["Carry Mode"] = "TRAGEMODUS",
		["Auto Left"] = "AUTO LINKS",
		["Auto Right"] = "AUTO RECHTS",
		["Hide GUI"] = "MENÜ AUSBLENDEN",
		["Normal Speed"] = "NORMALE GESCHWINDIGKEIT",
		["Carry Speed"] = "TRAGEGESCHWINDIGKEIT",
		["ACTIVATE"] = "AKTIVIEREN",
	},
}
local function localizeRivalHubInterface(root)
	local dictionary = RIVALHUB_TRANSLATIONS[RIVALHUB_LANGUAGE]
	if not dictionary or not root then
		return
	end
	for _, object in ipairs(root:GetDescendants()) do
		if object:IsA("TextLabel") or object:IsA("TextButton") then
			local source = object:GetAttribute("RivalHubSourceText") or object.Text
			object:SetAttribute("RivalHubSourceText", source)
			local translated = dictionary[source]
			if translated then
				object.Text = translated
			end
		end
	end
end
local function rivalHubTranslate(source)
	local dictionary = RIVALHUB_TRANSLATIONS[RIVALHUB_LANGUAGE]
	return (dictionary and dictionary[source]) or source
end
local _tick = tick
local _clamp = math.clamp
local _floor = math.floor
local _abs = math.abs
local _huge = math.huge
local _sqrt = math.sqrt
local _V3new = Vector3.new
local _V3zero = Vector3.zero
local _CFnew = CFrame.new
local _CFlookAt = CFrame.lookAt
local _RayParams_new = RaycastParams.new
local _GetPlayersCached
do
	local cache, cacheTime = nil, 0
	_GetPlayersCached = function()
		local now = _tick()
		if cache and now - cacheTime < 0.03 then
			return cache
		end
		cache = Players:GetPlayers()
		cacheTime = now
		return cache
	end
end
local function isMedusaOrStoneTool(t)
	if not t or not t:IsA("Tool") then
		return false
	end
	local n = tostring(t.Name or ""):lower()
	return n:find("medusa", 1, true) ~= nil or n:find("stone", 1, true) ~= nil or n:find("head", 1, true) ~= nil
end
local function waitForCharReady(char, timeout)
	timeout = timeout or 5
	local deadline = _tick() + timeout
	while
		not char
		or not char.Parent
		or (not char:FindFirstChild("HumanoidRootPart"))
		or (not char:FindFirstChildOfClass("Humanoid"))
	do
		if _tick() > deadline then
			return false
		end
		task.wait(0.05)
	end
	return true
end
NS = 60
CS = 29
LAGGER_SPEED = 15
LAGGER_CARRY_SPEED = 24.5
MEDUSA_COOLDOWN = 25
BAT_AIMBOT_SPEED = 58
BYPASS_AIMBOT_SPEED = 60
local State = { bypassBatEnabled = false, bypassBatSpeed = BYPASS_AIMBOT_SPEED }
_G.__ZeyHubbAutoTPDownEnabled = _G.__ZeyHubbAutoTPDownEnabled == true
_G.__ZeyHubbBypassBatVersion = _G.__ZeyHubbBypassBatVersion or "v1"
_G.__ZeyHubbIntroSongVersion = "off"
CONFIG_FILE = "RivalHub_" .. tostring(LP.UserId) .. ".json"
BAT_V2_HIT_DIST = 4.5
_isDraggingButton = false
floatingButtonScale = 1
floatingButtonStyle = "V9"
floatingButtonShape = "V1"
stealBarScale = 1
_floatingUIScales = {}
TPBatState = TPBatState
	or { enabled = false, connection = nil, hitCooldown = false, antiDieConnections = {}, lockedTarget = nil, version = "v1" }
TPBatState.enabled = false
TPBatState.version = TPBatState.version or "v1"
_G.__ZeyHubbTPBatVersion = _G.__ZeyHubbTPBatVersion or "v1" -- ===== Theme Panel backgrounds (from Vynx Duels) =====
local THEME_BG_PACKS = {
	azure = {
		"rbxassetid://83397490448717",
		"rbxassetid://98695754338509",
		"rbxassetid://80332661340917",
		"rbxassetid://119471188520315",
		"rbxassetid://116710155694845",
		"rbxassetid://88893415916849",
	},
	purple = {
		"rbxassetid://130317930869540",
		"rbxassetid://98178129626313",
		"rbxassetid://112180017939463",
		"rbxassetid://106344835483006",
		"rbxassetid://124053948669794",
		"rbxassetid://134260766475623",
		"rbxassetid://111228868353029",
		"rbxassetid://114100567839601",
	},
	green = {
		"rbxassetid://111075252532269",
		"rbxassetid://125414142216061",
		"rbxassetid://110439777047146",
		"rbxassetid://135985878413680",
	},
}
local THEME_KEYS = { "azure", "purple", "green" }
local THEME_LABELS = { azure = "AZURE", purple = "PURPLE", green = "GREEN" }
local THEME_ACCENTS = {
	azure = Color3.fromRGB(80, 170, 255),
	purple = Color3.fromRGB(168, 85, 247),
	green = Color3.fromRGB(70, 210, 110),
}
currentThemeKey = "green"
backgroundIndex = 1
showMenuBackground = true
backgroundSelectorLabel = nil
themeKeySelectorLabel = nil
function getThemeBackgroundList()
	local list = THEME_BG_PACKS[currentThemeKey]
	if type(list) ~= "table" or #list == 0 then
		list = THEME_BG_PACKS.azure
	end
	return list
end
function applyBackgroundMode()
	local bg = nil
	if main then
		bg = main:FindFirstChild("BackgroundImage")
	end
	if not bg and gui then
		bg = gui:FindFirstChild("BackgroundImage", true)
	end
	if not bg then
		return
	end
	local list = getThemeBackgroundList()
	backgroundIndex = math.clamp(tonumber(backgroundIndex) or 1, 1, math.max(1, #list))
	local asset = list[backgroundIndex] or list[1] or ""
	if showMenuBackground == false or asset == "" then
		bg.Image = ""
		bg.ImageTransparency = 1
		bg.Visible = false
		if main then
			main.BackgroundTransparency = 0
		end
		local sh = main and main:FindFirstChild("ScriptHeader")
		if sh then
			sh.BackgroundTransparency = 1
		end
	else
		bg.Image = asset
		bg.ImageTransparency = 0
		bg.Visible = true
		bg.ScaleType = Enum.ScaleType.Crop
		bg.ZIndex = 0
		bg.Size = UDim2.new(1, 0, 1, 0)
		bg.Position = UDim2.new(0, 0, 0, 0)
		if main then
			main.BackgroundTransparency = 0.45
		end
		local sh = main and main:FindFirstChild("ScriptHeader")
		if sh then
			sh.BackgroundTransparency = 1
			sh.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		end
		local hl = sh and sh:FindFirstChild("ZeyLogoBanner")
		if hl then
			hl.BackgroundTransparency = 1
		end
	end
	if backgroundSelectorLabel then
		backgroundSelectorLabel.Text = (showMenuBackground and (#list > 0))
				and ("BG " .. tostring(backgroundIndex) .. "/" .. tostring(#list))
			or "OFF"
	end
	if themeKeySelectorLabel then
		themeKeySelectorLabel.Text = THEME_LABELS[currentThemeKey] or currentThemeKey
	end
	pcall(function()
		local mb = _G.__ZeyHubbMiniBg
		if mb and mb.Parent then
			local list = getThemeBackgroundList()
			local asset = list[backgroundIndex] or list[1]
			if showMenuBackground ~= false and asset and asset ~= "" then
				mb.Image = asset
				mb.Visible = true
				mb.ImageTransparency = 0.05
			else
				mb.Visible = false
			end
		end
	end)
end

local COLOR_THEMES = {
	["Blue"] = Color3.fromRGB(195, 200, 210),
	["Deep Blue"] = Color3.fromRGB(65, 70, 80),
	["Azure"] = Color3.fromRGB(80, 170, 255),
	["Purple"] = Color3.fromRGB(168, 85, 247),
	["Green"] = Color3.fromRGB(70, 210, 110),
}
currentColorTheme = "Green"
selectedColor = COLOR_THEMES["Green"] or Color3.fromRGB(70, 210, 110)
function getThemeColor()
	return selectedColor
end
ESP_BLUE = Color3.fromRGB(195, 200, 210)
function rivalHubGradient(c)
	return ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, c:Lerp(Color3.new(1, 1, 1), 0.55)),
		ColorSequenceKeypoint.new(0.45, c),
		ColorSequenceKeypoint.new(1.00, c:Lerp(Color3.new(0, 0, 0), 0.35)),
	})
end
function rivalHubGradientSoft(c)
	return ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, c:Lerp(Color3.new(1, 1, 1), 0.75)),
		ColorSequenceKeypoint.new(0.50, c:Lerp(Color3.new(1, 1, 1), 0.25)),
		ColorSequenceKeypoint.new(1.00, c:Lerp(Color3.new(0, 0, 0), 0.15)),
	})
end
function rivalHubGradientDark(c)
	return ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, c:Lerp(Color3.fromRGB(55, 145, 245), 0.35)),
		ColorSequenceKeypoint.new(0.55, c:Lerp(Color3.fromRGB(55, 145, 245), 0.65)),
		ColorSequenceKeypoint.new(1.00, c:Lerp(Color3.fromRGB(55, 145, 245), 0.80)),
	})
end
function applyRivalHubGradientToLabel(label, c)
	if not label then
		return
	end
	local grad = label:FindFirstChildOfClass("UIGradient")
	if not grad then
		grad = Instance.new("UIGradient", label)
	end
	grad.Rotation = 0
	grad.Color = rivalHubGradient(c)
end
local _lastThemeUpdate = 0
local _lastThemeColor = nil
function applyColorTheme(themeName)
	local color = COLOR_THEMES[themeName]
	if not color then
		return
	end
	currentColorTheme = themeName
	selectedColor = color
	updateAllUIThemeColors(color)
	saveAllSettings()
end
_uicStroke = nil
_uicAvatarStroke = nil
_uicHandle = nil
_uicLine = nil
function updateAllUIThemeColors(color)
	if not color then
		return
	end
	_lastThemeUpdate = _tick()
	_lastThemeColor = color
	selectedColor = color
	local dim = color:Lerp(Color3.new(0, 0, 0), 0.45)
	local bright = color:Lerp(Color3.new(1, 1, 1), 0.35)
	local soft = color:Lerp(Color3.new(1, 1, 1), 0.55)
	if pbFrame then
		local border = pbFrame:FindFirstChild("OuterStroke")
		if border then
			border.Color = bright
		end
		local fpsNeon = pbFrame:FindFirstChild("FPSNeon", true)
		if fpsNeon then
			fpsNeon.TextColor3 = color
		end
		local pingNeon = pbFrame:FindFirstChild("PingNeon", true)
		if pingNeon then
			pingNeon.TextColor3 = color
		end
		local divider = pbFrame:FindFirstChild("Divider", true)
		if divider and divider:IsA("Frame") then
			divider.BackgroundColor3 = color
		end
		pbFrame.BackgroundColor3 = dim
		pbFrame.BackgroundTransparency = 0.05
		for _, d in ipairs(pbFrame:GetDescendants()) do
			if d:IsA("UIStroke") then
				d.Color = color
			elseif
				d:IsA("TextLabel")
				and (
					d.Name == "Title"
					or d.Name == "AUTO"
					or tostring(d.Text):upper():find("AUTO")
					or tostring(d.Text):upper():find("GRAB")
					or tostring(d.Text):upper():find("STEAL")
				)
			then
				d.TextColor3 = bright
			end
		end
	end
	if progressFill then
		progressFill.BackgroundColor3 = color
		local fg = progressFill:FindFirstChild("FillGrad")
		if fg then
			fg.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0.00, bright),
				ColorSequenceKeypoint.new(0.35, color),
				ColorSequenceKeypoint.new(0.70, dim),
				ColorSequenceKeypoint.new(1.00, color:Lerp(Color3.new(1, 1, 1), 0.2)),
			})
		end
	end
	if _uicStroke then
		_uicStroke.Color = color
	end
	if _uicAvatarStroke then
		_uicAvatarStroke.Color = color
	end
	if _uicHandle then
		_uicHandle.TextColor3 = color
	end
	if _uicLine then
		_uicLine.BackgroundColor3 = color
	end
	local function searchAndUpdateText(parent)
		if not parent then
			return
		end
		for _, child in ipairs(parent:GetDescendants()) do
			if child:IsA("TextLabel") then
				if child.Name == "DiscordText" then
					child.TextColor3 = color
					local grad = child:FindFirstChildOfClass("UIGradient")
					if grad then
						grad.Color = ColorSequence.new({
							ColorSequenceKeypoint.new(0.00, soft),
							ColorSequenceKeypoint.new(0.25, color),
							ColorSequenceKeypoint.new(0.50, bright),
							ColorSequenceKeypoint.new(0.75, dim),
							ColorSequenceKeypoint.new(1.00, Color3.new(1, 1, 1)),
						})
					end
				end
			end
			if child:IsA("UIStroke") then
				local c = child.Color
				local r, g, b = c.R, c.G, c.B
				local isBlue = (b > r + 0.05 and b > g * 0.9 and b > 0.35) or (c == Color3.fromRGB(180, 180, 190))
				if isBlue then
					child.Color = color
				end
			end
			if child:IsA("Frame") or child:IsA("TextButton") then
				local c = child.BackgroundColor3
				local r, g, b = c.R, c.G, c.B
				if b > r + 0.08 and b > g * 0.95 and b > 0.4 and child.BackgroundTransparency < 0.5 then
					if child.Name == "ScriptHeader" or child.Name == "ZeyLogoBanner" then
						child.BackgroundTransparency = 1
					else
						child.BackgroundColor3 = color:Lerp(Color3.new(0, 0, 0), 0.25)
					end
				end
			end
		end
	end
	if gui then
		searchAndUpdateText(gui)
	end
	if main then
		searchAndUpdateText(main)
	end
	for _, tab in ipairs(tabButtons or {}) do
		local isActive = tab:FindFirstChild("Underline") and tab.Underline.Visible
		if isActive then
			tab.TextColor3 = Color3.fromRGB(20, 15, 0)
			tab.BackgroundColor3 = color
			tab.BackgroundTransparency = 0.15
			local tg = tab:FindFirstChild("TabBgGrad")
			if tg then
				tg.Color = rivalHubGradient(color)
			end
		else
			tab.TextColor3 = soft
			tab.BackgroundColor3 = dim
			tab.BackgroundTransparency = 1
		end
		local ul = tab:FindFirstChild("Underline")
		if ul then
			ul.BackgroundColor3 = color
		end
		local s = tab:FindFirstChild("TabStroke")
		if s then
			s.Color = color
		end
	end
	if _G.__RivalHubRefreshESPTheme then
		pcall(_G.__RivalHubRefreshESPTheme, color)
	end
	if main then
		local titleFrame = main:FindFirstChild("Frame")
		if titleFrame then
			for _, child in ipairs(titleFrame:GetDescendants()) do
				if child:IsA("UIStroke") then
					child.Color = color
				end
			end
		end
		for _, child in ipairs(main:GetDescendants()) do
			if child:IsA("UIStroke") and child.Thickness and child.Thickness <= 2 then
				local n = child.Name or ""
				if n == "OuterStroke" or n == "TabStroke" or n:find("Accent") or n:find("Theme") then
					child.Color = color
				end
			end
		end
	end
	if colorSelectorLabel then
		colorSelectorLabel.Text = currentColorTheme
		colorSelectorLabel.TextColor3 = color
	end
	if _G._rivalHubStealSlide then
		_G._rivalHubStealSlide.BackgroundColor3 = color
		local sg = _G._rivalHubStealSlide:FindFirstChildOfClass("UIGradient")
		if sg then
			sg.Color = rivalHubGradient(color)
		end
		local ss = _G._rivalHubStealSlide:FindFirstChildOfClass("UIStroke")
		if ss then
			ss.Color = color
		end
	end
	if miniBtn then
		local stroke = miniBtn:FindFirstChildOfClass("UIStroke")
		if stroke then
			stroke.Color = color
			stroke.Transparency = 0.05
		end
		local rim = miniBtn:FindFirstChild("Rim")
		if rim then
			local rimStroke = rim:FindFirstChildOfClass("UIStroke")
			if rimStroke then
				rimStroke.Color = color
				rimStroke.Transparency = 0.05
			end
		end
	end
	if MobilePanel then
		for _, btn in ipairs(MobilePanel:GetChildren()) do
			if btn:IsA("TextButton") and btn:FindFirstChild("BtnGrad") then
				paintFloatingBtn(btn, btn:GetAttribute("MobActive") == true)
			end
		end
	end
	if themeKeySelectorLabel then
		themeKeySelectorLabel.TextColor3 = color
	end
	if backgroundSelectorLabel then
		backgroundSelectorLabel.TextColor3 = bright
	end
	pcall(function()
		local sh = main and main:FindFirstChild("ScriptHeader")
		if sh then
			sh.BackgroundTransparency = 1
			sh.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
			local fade = sh:FindFirstChild("BannerFade")
			if fade then
				fade.Visible = false
				fade.BackgroundTransparency = 1
			end
			local hl = sh:FindFirstChild("ZeyLogoBanner")
			if hl then
				hl.Visible = true
				hl.BackgroundTransparency = 1
				hl.ImageTransparency = 0
				hl.ZIndex = 30
				if (not hl.Image or hl.Image == "") and type(ZEY_LOGO_ASSET) == "string" then
					hl.Image = ZEY_LOGO_ASSET
				end
			end
			sh.Size = UDim2.new(1, 0, 0, BANNER_H or 100)
			sh.BackgroundTransparency = 1
		end
	end)
	pcall(function()
		if main then
			for _, ch in ipairs(main:GetDescendants()) do
				if
					ch:IsA("TextButton")
					and (ch.Text == "−" or ch.Text == "-" or ch.Text == "×" or ch.Name:lower():find("close"))
				then
					ch.BackgroundColor3 = color:Lerp(Color3.new(0, 0, 0), 0.3)
				end
			end
		end
	end)
	_G.__ZeyHubbThemeColor = color
	ESP_BLUE = color
	selectedColor = color
	pcall(function()
		if type(INP) ~= "nil" then
			INP = color
		end
		if type(SILVER) == "table" then
			SILVER.border = color
			SILVER.accent = color
			SILVER.text = Color3.fromRGB(245, 248, 255)
			SILVER.muted = color:Lerp(Color3.new(1, 1, 1), 0.5)
		end
	end)
	_G.__ZeyHubbINP = color
	pcall(function()
		local sep = _G.__ZeyHubbSepBar
		if sep and sep.Parent then
			sep.BackgroundColor3 = color
			local g = sep:FindFirstChildOfClass("UIGradient")
			if g then
				g.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 255, 255)),
					ColorSequenceKeypoint.new(0.25, color),
					ColorSequenceKeypoint.new(0.50, Color3.fromRGB(255, 255, 255)),
					ColorSequenceKeypoint.new(0.75, color),
					ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 255, 255)),
				})
			end
		end
	end)

	pcall(function()
		if _G.__RivalHubRefreshESPTheme then
			_G.__RivalHubRefreshESPTheme(color)
		end
		if _G.__MVPHubRefreshESPTheme then
			_G.__MVPHubRefreshESPTheme(color)
		end
		if _G.__ZeyHubbRefreshESPTheme then
			_G.__ZeyHubbRefreshESPTheme(color)
		end
	end)
	local function deepRecolor(root)
		if not root then
			return
		end
		local bright = color:Lerp(Color3.new(1, 1, 1), 0.35)
		for _, child in ipairs(root:GetDescendants()) do
			if child:IsA("UIStroke") then
				local n = (child.Name or ""):lower()
				if n:find("sep") then
					child.Color = Color3.fromRGB(255, 255, 255)
				else
					child.Color = color
					if (child.Transparency or 0) > 0.4 then
						child.Transparency = 0.15
					end
					if (child.Thickness or 0) < 1.0 then
						child.Thickness = 1.4
					end
				end
			elseif child:IsA("Frame") or child:IsA("TextButton") or child:IsA("ImageButton") then
				local n = (child.Name or ""):lower()
				if n:find("header") or n:find("banner") or n:find("fade") then
					child.BackgroundTransparency = 1
				elseif n == "headerseparator" then
					child.BackgroundColor3 = color
				else
					local c = child.BackgroundColor3
					local r, g, b = c.R, c.G, c.B
					if r > 0.7 and g > 0.3 and g < 0.6 and b < 0.3 then
						child.BackgroundColor3 = color:Lerp(Color3.new(0, 0, 0), 0.2)
					elseif b > r + 0.08 and b > g * 0.85 and b > 0.4 and (child.BackgroundTransparency or 0) < 0.45 then
						if not (n:find("logo") or n:find("title") or n:find("zey")) then
							child.BackgroundColor3 = color:Lerp(Color3.new(0, 0, 0), 0.15)
						end
					end
				end
			elseif child:IsA("TextLabel") then
				local n = (child.Name or ""):lower()
				local t = tostring(child.Text or "")
				local c = child.TextColor3
				local r, g, b = c.R, c.G, c.B
				if r + g + b < 0.45 and child.TextSize and child.TextSize <= 16 then
					child.TextColor3 = Color3.fromRGB(245, 248, 255)
					child.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
					child.TextStrokeTransparency = 0.5
				elseif b > r + 0.08 and b > g * 0.85 and b > 0.35 then
					child.TextColor3 = color
				end
				if
					child.Font == Enum.Font.GothamBlack or (t == t.upper() and #t > 2 and #t < 28 and not t:find("%d"))
				then
					child.TextStrokeColor3 = color
					if child.TextStrokeTransparency > 0.5 then
						child.TextStrokeTransparency = 0.35
					end
				end
			elseif child:IsA("TextButton") then
				local c = child.TextColor3
				local r, g, b = c.R, c.G, c.B
				if b > r + 0.08 and b > g * 0.85 and b > 0.35 then
					child.TextColor3 = color
				end
			end
		end
	end

	pcall(deepRecolor, gui)
	pcall(deepRecolor, main)
	pcall(deepRecolor, MobilePanel)
	pcall(deepRecolor, pbFrame)
	pcall(function()
		local c = color
		local soft = color:Lerp(Color3.new(1, 1, 1), 0.35)
		local dim = color:Lerp(Color3.new(0, 0, 0), 0.25)
		local bl = _G.__ZeyHubbBestLabel
		if bl and bl.Parent then
			bl.TextColor3 = c
			local g = bl:FindFirstChildOfClass("UIGradient")
			if g then
				g.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, soft),
					ColorSequenceKeypoint.new(0.35, c),
					ColorSequenceKeypoint.new(0.65, soft),
					ColorSequenceKeypoint.new(1, dim),
				})
			end
		end
		local dl = _G.__ZeyHubbDiscordLabel
		if dl and dl.Parent then
			dl.TextColor3 = c
			local g = dl:FindFirstChildOfClass("UIGradient")
			if g then
				g.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
					ColorSequenceKeypoint.new(0.25, soft),
					ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
					ColorSequenceKeypoint.new(0.75, c),
					ColorSequenceKeypoint.new(1, soft),
				})
			end
		end
	end)
	pcall(function()
		if _espLineFrame then
			_espLineFrame.BackgroundColor3 = color
		end
		if _espLineOutline then
			_espLineOutline.Color = color
		end
	end)
	pcall(function()
		local sl = _G.__ZeyHubbSpeedLabel
		if sl and sl.Parent then
			sl.TextColor3 = color
		end
		local mt = _G.__ZeyHubbMiniTitle
		if mt and mt.Parent then
			if mt:IsA("ImageLabel") then
				mt.ImageTransparency = 0
				if (not mt.Image or mt.Image == "") and type(ZEY_LOGO_ASSET) == "string" then
					mt.Image = ZEY_LOGO_ASSET
				end
			else
				mt.TextStrokeColor3 = color
				mt.TextColor3 = Color3.fromRGB(245, 248, 255)
			end
		end
		local mb = _G.__ZeyHubbMiniBg
		if mb and mb.Parent then
			local list = getThemeBackgroundList and getThemeBackgroundList() or {}
			local asset = list[backgroundIndex or 1] or list[1]
			if showMenuBackground ~= false and asset and asset ~= "" then
				mb.Image = asset
				mb.Visible = true
				mb.ImageTransparency = 0.05
			else
				mb.Visible = false
			end
		end
		if miniBtn then
			for _, st in ipairs(miniBtn:GetChildren()) do
				if st:IsA("UIStroke") then
					st.Color = color
					st.Transparency = math.min(st.Transparency or 0.2, 0.2)
				end
			end
		end
	end)
	pcall(function()
		if not gui then
			return
		end
		local bright = color:Lerp(Color3.new(1, 1, 1), 0.4)
		local offTrack = Color3.fromRGB(65, 66, 70)
		local offDot = Color3.fromRGB(130, 132, 138)
		for _, ch in ipairs(gui:GetDescendants()) do
			if ch.Name == "Track" and ch:IsA("Frame") then
				local dot = ch:FindFirstChild("Knob") or ch:FindFirstChildWhichIsA("Frame")
				local trackStroke = ch:FindFirstChild("TrackStroke")
				local on = ch:GetAttribute("On") == true
				if on then
					ch.BackgroundColor3 = color
					if dot then
						dot.BackgroundColor3 = bright
						local ds = dot:FindFirstChild("KnobStroke")
						if ds then
							ds.Color = bright
							ds.Transparency = 0.15
						end
						local kg = dot:FindFirstChild("KnobGrad")
						if kg then
							kg.Color = ColorSequence.new({
								ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 255, 255)),
								ColorSequenceKeypoint.new(0.45, bright),
								ColorSequenceKeypoint.new(1.00, color),
							})
						end
					end
					if trackStroke then
						trackStroke.Color = bright
						trackStroke.Transparency = 0
						trackStroke.Thickness = 2.2
					end
					local glow = ch:FindFirstChild("Glow")
					if glow then
						local gs = glow:FindFirstChild("GlowStroke")
						if gs then
							gs.Color = color
							gs.Transparency = 0.35
						end
					end
				else
					ch.BackgroundColor3 = offTrack
					if dot then
						dot.BackgroundColor3 = offDot
						local ds = dot:FindFirstChild("KnobStroke")
						if ds then
							ds.Color = Color3.fromRGB(110, 112, 118)
							ds.Transparency = 0.4
						end
					end
					if trackStroke then
						trackStroke.Color = color
						trackStroke.Transparency = 0.45
						trackStroke.Thickness = 1.3
					end
					local glow = ch:FindFirstChild("Glow")
					if glow then
						local gs = glow:FindFirstChild("GlowStroke")
						if gs then
							gs.Color = color
							gs.Transparency = 0.75
						end
					end
				end
			end
			if ch.Name == "RowStroke" and ch:IsA("UIStroke") then
				local parent = ch.Parent
				local on = parent
					and parent:FindFirstChild("Track")
					and parent:FindFirstChild("Track"):GetAttribute("On")
				if on then
					ch.Color = color
					ch.Transparency = 0
					ch.Thickness = 2.2
				else
					ch.Color = color
					ch.Transparency = 0.25
					ch.Thickness = 1.5
				end
			end
		end
	end)
end
local HOMERO_CFG = {
	body = { 10725826963, 86500008, 86500054, 86500036, 86500064, 86500078 },
	aplicarCuerpo = true,
	items = {
		{ id = 103227700418, offset = _CFnew(0, 0, 0) },
		{ id = 84952305140948, offset = _CFnew(0, 0, 0) },
		{ id = 122465238537030, offset = _CFnew(0, 0, 0) },
	},
	shirt = nil,
	pants = "rbxassetid://78591690208112",
	skinColor = Color3.fromRGB(190, 195, 205),
	headColor = Color3.fromRGB(55, 145, 245),
}
local TAG = "LocalOutfit_"
local function loadObjects(id)
	local ok, res = pcall(function()
		return game:GetObjects("rbxassetid://" .. tostring(id))
	end)
	if ok and typeof(res) == "table" and #res > 0 then
		return res
	end
	ok, res = pcall(function()
		return game:GetService("InsertService"):LoadAsset(id)
	end)
	if ok and res then
		return { res }
	end
	return nil
end
local function collectParts(objs)
	local out = {}
	for _, o in ipairs(objs) do
		if o:IsA("BasePart") then
			out[#out + 1] = o
		end
		for _, d in ipairs(o:GetDescendants()) do
			if d:IsA("BasePart") then
				out[#out + 1] = d
			end
		end
	end
	return out
end
local function findAtt(char, name)
	for _, p in ipairs(char:GetDescendants()) do
		if p:IsA("Attachment") and p.Name == name and p.Parent:IsA("BasePart") then
			return p
		end
	end
end
local function applyBody(char)
	local total = 0
	for _, id in ipairs(HOMERO_CFG.body) do
		local objs = loadObjects(id)
		if objs then
			for _, mp in ipairs(collectParts(objs)) do
				local orig = char:FindFirstChild(mp.Name)
				if orig and orig:IsA("BasePart") then
					local c = mp:Clone()
					c.Name = TAG .. "body_" .. mp.Name
					c.CanCollide = false
					c.Anchored = false
					c.Massless = true
					c.Size = orig.Size
					c.CFrame = orig.CFrame
					c.Parent = char
					local w = Instance.new("WeldConstraint")
					w.Part0 = orig
					w.Part1 = c
					w.Parent = c
					if orig:GetAttribute("RivalHubOutfitOriginalTransparency") == nil then
						orig:SetAttribute("RivalHubOutfitOriginalTransparency", orig.Transparency)
					end
					orig.Transparency = 1
					total = total + 1
				end
			end
			for _, o in ipairs(objs) do
				pcall(function()
					o:Destroy()
				end)
			end
		end
	end
	return total
end
local function attachItem(char, entry)
	local objs = loadObjects(entry.id)
	if not objs then
		return false
	end
	local handle
	for _, p in ipairs(collectParts(objs)) do
		if p.Name == "Handle" then
			handle = p
			break
		end
		if not handle then
			handle = p
		end
	end
	if not handle then
		for _, o in ipairs(objs) do
			pcall(function()
				o:Destroy()
			end)
		end
		return false
	end
	local H = handle:Clone()
	for _, o in ipairs(objs) do
		pcall(function()
			o:Destroy()
		end)
	end
	H.Name = TAG .. "item_" .. tostring(entry.id)
	H.CanCollide = false
	H.Anchored = false
	H.Massless = true
	local wrap = H:FindFirstChildWhichIsA("WrapLayer")
	local target, c0, c1
	if wrap then
		target = char:FindFirstChild("UpperTorso")
			or char:FindFirstChild("Torso")
			or char:FindFirstChild("HumanoidRootPart")
		c0 = entry.offset or _CFnew()
		c1 = _CFnew()
	else
		local hAtt = H:FindFirstChildOfClass("Attachment")
		local bAtt = hAtt and findAtt(char, hAtt.Name)
		if bAtt then
			target = bAtt.Parent
			c0 = bAtt.CFrame * (entry.offset or _CFnew())
			c1 = hAtt.CFrame
		else
			target = char:FindFirstChild("Head")
			c0 = entry.offset or _CFnew(0, 1.4, 0)
			c1 = _CFnew()
		end
	end
	if not target then
		H:Destroy()
		return false
	end
	H.CFrame = target.CFrame * c0 * c1:Inverse()
	H.Parent = char
	local w = Instance.new("Weld")
	w.Part0 = target
	w.Part1 = H
	w.C0 = c0
	w.C1 = c1
	w.Parent = H
	return true
end
function applyHomeroOutfit(char)
	if not char then
		char = LP.Character
	end
	if not char then
		return
	end
	char:WaitForChild("Humanoid", 10)
	char:WaitForChild("Head", 10)
	task.wait(0.4)
	for _, d in ipairs(char:GetChildren()) do
		if d.Name:sub(1, #TAG) == TAG then
			pcall(function()
				d:Destroy()
			end)
		end
	end
	if HOMERO_CFG.skinColor then
		local bc = char:FindFirstChildWhichIsA("BodyColors") or Instance.new("BodyColors")
		bc.HeadColor3 = HOMERO_CFG.headColor or HOMERO_CFG.skinColor
		bc.TorsoColor3 = HOMERO_CFG.skinColor
		bc.LeftArmColor3, bc.RightArmColor3 = HOMERO_CFG.skinColor, HOMERO_CFG.skinColor
		bc.LeftLegColor3, bc.RightLegColor3 = HOMERO_CFG.skinColor, HOMERO_CFG.skinColor
		bc.Parent = char
	end
	for _, a in ipairs(char:GetChildren()) do
		if a:IsA("Accessory") then
			local h = a:FindFirstChild("Handle")
			if h then
				h.Transparency = 1
			end
		end
	end
	if HOMERO_CFG.shirt then
		local s = char:FindFirstChildWhichIsA("Shirt") or Instance.new("Shirt")
		s.Name = "Shirt"
		s.ShirtTemplate = HOMERO_CFG.shirt
		s.Parent = char
	end
	if HOMERO_CFG.pants then
		local p = char:FindFirstChildWhichIsA("Pants") or Instance.new("Pants")
		p.Name = "Pants"
		p.PantsTemplate = HOMERO_CFG.pants
		p.Parent = char
	end
	if HOMERO_CFG.aplicarCuerpo then
		applyBody(char)
	end
	for _, e in ipairs(HOMERO_CFG.items) do
		attachItem(char, e)
	end
end
local _originalAppearance = nil
local function captureOriginalAppearance(char)
	if not char or _originalAppearance then
		return
	end
	local data = { bodyColors = nil, shirt = nil, pants = nil, headMesh = nil, headTexture = nil }
	local bc = char:FindFirstChildWhichIsA("BodyColors")
	if bc then
		data.bodyColors = {
			head = bc.HeadColor3,
			torso = bc.TorsoColor3,
			leftArm = bc.LeftArmColor3,
			rightArm = bc.RightArmColor3,
			leftLeg = bc.LeftLegColor3,
			rightLeg = bc.RightLegColor3,
		}
	end
	local sh = char:FindFirstChildWhichIsA("Shirt")
	if sh then
		data.shirt = sh.ShirtTemplate
	end
	local pa = char:FindFirstChildWhichIsA("Pants")
	if pa then
		data.pants = pa.PantsTemplate
	end
	local head = char:FindFirstChild("Head")
	if head then
		local sm = head:FindFirstChildWhichIsA("SpecialMesh")
		if sm and sm.MeshType == Enum.MeshType.FileMesh then
			data.headMesh = sm.MeshId
			data.headTexture = sm.TextureId
		end
	end
	_originalAppearance = data
end
local function clearPreviousOutfitAssets(char)
	if not char then
		return
	end
	do
		local headForFace = char:FindFirstChild("Head")
		local f = headForFace and headForFace:FindFirstChild("face")
		if f then
			local otr = f:GetAttribute("RivalHubOriginalFaceTransparency")
			if otr ~= nil then
				pcall(function()
					f.Transparency = otr
				end)
				f:SetAttribute("RivalHubOriginalFaceTransparency", nil)
			end
		end
	end
	for _, child in ipairs(char:GetChildren()) do
		if
			child.Name:sub(1, #TAG) == TAG
			or child.Name == "AuFfitAccessory"
			or child.Name == "BubbleSkinChanger_Hair"
			or child.Name == "BubbleSkinChanger_Hat"
			or child.Name == "Korblox_RightLeg"
		then
			pcall(function()
				child:Destroy()
			end)
		elseif child:IsA("CharacterMesh") and child.BodyPart == Enum.BodyPart.Head then
			pcall(function()
				child:Destroy()
			end)
		end
	end
	for _, part in ipairs(char:GetDescendants()) do
		if part:IsA("BasePart") then
			local originalTransparency = part:GetAttribute("RivalHubOutfitOriginalTransparency")
			if originalTransparency ~= nil then
				part.Transparency = originalTransparency
				part:SetAttribute("RivalHubOutfitOriginalTransparency", nil)
			end
			local originalLocalTransparency = part:GetAttribute("RivalHubOutfitOriginalLocalTransparency")
			if originalLocalTransparency ~= nil then
				part.LocalTransparencyModifier = originalLocalTransparency
				part:SetAttribute("RivalHubOutfitOriginalLocalTransparency", nil)
			end
		end
	end
	if _originalAppearance and _originalAppearance.bodyColors then
		local bc = char:FindFirstChildWhichIsA("BodyColors") or Instance.new("BodyColors")
		local o = _originalAppearance.bodyColors
		bc.HeadColor3, bc.TorsoColor3 = o.head, o.torso
		bc.LeftArmColor3, bc.RightArmColor3 = o.leftArm, o.rightArm
		bc.LeftLegColor3, bc.RightLegColor3 = o.leftLeg, o.rightLeg
		bc.Parent = char
	end
	local head = char:FindFirstChild("Head")
	if head and head:IsA("MeshPart") and head:GetAttribute("RivalHubOutfitModifiedMeshPart") then
		pcall(function()
			head.MeshId = head:GetAttribute("RivalHubOutfitOriginalMeshId") or ""
			head.TextureID = head:GetAttribute("RivalHubOutfitOriginalTextureId") or ""
		end)
		head:SetAttribute("RivalHubOutfitModifiedMeshPart", nil)
		head:SetAttribute("RivalHubOutfitOriginalMeshId", nil)
		head:SetAttribute("RivalHubOutfitOriginalTextureId", nil)
	elseif head then
		local specialMesh = head:FindFirstChildWhichIsA("SpecialMesh")
		if specialMesh and specialMesh:GetAttribute("RivalHubOutfitCreatedMesh") then
			specialMesh:Destroy()
		elseif specialMesh and specialMesh:GetAttribute("RivalHubOutfitModifiedMesh") then
			specialMesh.MeshId = specialMesh:GetAttribute("RivalHubOutfitOriginalMeshId") or ""
			specialMesh.TextureId = specialMesh:GetAttribute("RivalHubOutfitOriginalTextureId") or ""
			specialMesh:SetAttribute("RivalHubOutfitModifiedMesh", nil)
			specialMesh:SetAttribute("RivalHubOutfitOriginalMeshId", nil)
			specialMesh:SetAttribute("RivalHubOutfitOriginalTextureId", nil)
		end
	end
end
local function applyNoOutfit(char)
	if not char then
		char = LP.Character
	end
	if not char then
		return
	end
	for _, d in ipairs(char:GetChildren()) do
		if d.Name:sub(1, #TAG) == TAG then
			pcall(function()
				d:Destroy()
			end)
		end
	end
	local oldAcc = char:FindFirstChild("AuFfitAccessory")
	if oldAcc then
		pcall(function()
			oldAcc:Destroy()
		end)
	end
	local oldKorblox = char:FindFirstChild("Korblox_RightLeg")
	if oldKorblox then
		pcall(function()
			oldKorblox:Destroy()
		end)
	end
	for _, d in ipairs(char:GetChildren()) do
		if d:IsA("CharacterMesh") and d.BodyPart == Enum.BodyPart.Head then
			pcall(function()
				d:Destroy()
			end)
		end
	end
	local head = char:FindFirstChild("Head")
	if head then
		head.Transparency = 0
		head.CanCollide = true
		head.LocalTransparencyModifier = 0
		local face = head:FindFirstChild("face")
		if face then
			face.Transparency = 0
		end
		local sm = head:FindFirstChildWhichIsA("SpecialMesh")
		if sm then
			if _originalAppearance and _originalAppearance.headMesh then
				sm.MeshId = _originalAppearance.headMesh
				sm.TextureId = _originalAppearance.headTexture or ""
			else
				pcall(function()
					sm:Destroy()
				end)
			end
		end
	end
	pcall(function()
		local neck = char:FindFirstChild("Neck")
		if neck then
			neck.Enabled = true
		end
	end)
	for _, partName in ipairs({ "RightUpperLeg", "RightLowerLeg", "RightFoot" }) do
		local limb = char:FindFirstChild(partName)
		if limb then
			limb.Transparency = 0
		end
	end
	if _originalAppearance and _originalAppearance.bodyColors then
		local bc = char:FindFirstChildWhichIsA("BodyColors") or Instance.new("BodyColors")
		local o = _originalAppearance.bodyColors
		bc.HeadColor3 = o.head
		bc.TorsoColor3 = o.torso
		bc.LeftArmColor3 = o.leftArm
		bc.RightArmColor3 = o.rightArm
		bc.LeftLegColor3 = o.leftLeg
		bc.RightLegColor3 = o.rightLeg
		bc.Parent = char
	end
	if _originalAppearance and _originalAppearance.shirt then
		local s = char:FindFirstChildWhichIsA("Shirt") or Instance.new("Shirt")
		s.ShirtTemplate = _originalAppearance.shirt
		s.Parent = char
	end
	if _originalAppearance and _originalAppearance.pants then
		local p = char:FindFirstChildWhichIsA("Pants") or Instance.new("Pants")
		p.PantsTemplate = _originalAppearance.pants
		p.Parent = char
	end
	for _, a in ipairs(char:GetChildren()) do
		if a:IsA("Accessory") then
			local h = a:FindFirstChild("Handle")
			if h then
				h.Transparency = 0
			end
		end
	end
	for _, item in ipairs(char:GetChildren()) do
		if item:IsA("Accessory") then
			for _, part in ipairs(item:GetDescendants()) do
				if part:IsA("BasePart") then
					local original = part:GetAttribute("RivalHubOriginalTransparency")
					if original ~= nil then
						part.Transparency = original
						part:SetAttribute("RivalHubOriginalTransparency", nil)
					end
					local originalLocal = part:GetAttribute("RivalHubOriginalLocalTransparency")
					if originalLocal ~= nil then
						part.LocalTransparencyModifier = originalLocal
						part:SetAttribute("RivalHubOriginalLocalTransparency", nil)
					end
				end
			end
		elseif item:IsA("Shirt") then
			local original = item:GetAttribute("RivalHubOriginalTemplate")
			if original ~= nil then
				item.ShirtTemplate = original
				item:SetAttribute("RivalHubOriginalTemplate", nil)
			end
		elseif item:IsA("Pants") then
			local original = item:GetAttribute("RivalHubOriginalTemplate")
			if original ~= nil then
				item.PantsTemplate = original
				item:SetAttribute("RivalHubOriginalTemplate", nil)
			end
		elseif item:IsA("ShirtGraphic") then
			local original = item:GetAttribute("RivalHubOriginalGraphic")
			if original ~= nil then
				item.Graphic = original
				item:SetAttribute("RivalHubOriginalGraphic", nil)
			end
		end
	end
end
local OUTFITS = {
	{ label = "OFF", customApply = applyNoOutfit },
	{
		accessory = 10159600649,
		offset = _V3new(0, 1, -0.2),
		shirt = "http://www.roblox.com/asset/?id=9683332638",
		pants = "http://www.roblox.com/asset/?id=93182020184041",
		headMesh = "http://www.roblox.com/asset/?id=134079402",
		headTexture = "http://www.roblox.com/asset/?id=133940918 ",
		korblox = "none",
		label = "Outfit 1",
		headlessKorblox = true,
	},
	{
		accessory = 1744060292,
		offset = _V3new(0, 1.3, -0.2),
		shirt = "http://www.roblox.com/asset/?id=9683332638",
		pants = "http://www.roblox.com/asset/?id=93182020184041",
		headMesh = "http://www.roblox.com/asset/?id=134079402",
		headTexture = "http://www.roblox.com/asset/?id=133940918 ",
		korblox = "none",
		label = "Outfit 2",
		headlessKorblox = true,
	},
	{
		accessory = 215718515,
		offset = _V3new(0, 1.2, -0.15),
		shirt = "http://www.roblox.com/asset/?id=15998365201",
		pants = "http://www.roblox.com/asset/?id=7689651773",
		headMesh = "http://www.roblox.com/asset/?id=134079402",
		headTexture = "http://www.roblox.com/asset/?id=133940918 ",
		korblox = "none",
		label = "Outfit 3",
		headlessKorblox = true,
	},
	{
		accessory = 553970961,
		offset = _V3new(0, 1.15, -0.2),
		shirt = "http://www.roblox.com/asset/?id=9478068776",
		pants = "http://www.roblox.com/asset/?id=6348682339",
		headMesh = "http://www.roblox.com/asset/?id=134079402",
		headTexture = "http://www.roblox.com/asset/?id=133940918 ",
		korblox = "none",
		label = "Outfit 4",
		headlessKorblox = true,
	},
	{ bubbleShirt = 18552805597, bubblePants = 5414143509, bubbleHair = 84008082880128, label = "Outfit 5", headlessKorblox = false },
	{
		bubbleShirt = 11416036966,
		bubblePants = 5842013905,
		bubbleHair = 86475919719501,
		bubbleHat = 121789170766733,
		korbloxHeadless = true,
		label = "Outfit 6",
		headlessKorblox = false,
	},
	{
		bubbleShirt = 9733132546,
		bubblePants = 101481154733615,
		bubbleHair = 111149505826763,
		label = "Outfit 7",
		headlessKorblox = false,
	},
	{
		bubbleShirt = 10796276786,
		bubblePants = 101481154733615,
		bubbleHair = 111149505826763,
		label = "Outfit 8",
		headlessKorblox = false,
	},
	{
		accessory = 451220849,
		offset = _V3new(0, 1.25, -0.15),
		shirt = "http://www.roblox.com/asset/?id=398663446",
		pants = "http://www.roblox.com/asset/?id=398663641",
		headMesh = "http://www.roblox.com/asset/?id=134079402",
		headTexture = "http://www.roblox.com/asset/?id=133940918 ",
		korblox = "none",
		label = "RENEGADE",
		headlessKorblox = true,
	},
	{ bubbleShirt = 144076438, bubblePants = 144076512, bubbleHair = 63690008, label = "STREET", headlessKorblox = false },
	{
		accessory = 63690008,
		offset = _V3new(0, 1.2, -0.2),
		shirt = "http://www.roblox.com/asset/?id=38254755",
		pants = "http://www.roblox.com/asset/?id=38254770",
		headMesh = "http://www.roblox.com/asset/?id=134079402",
		headTexture = "http://www.roblox.com/asset/?id=133940918 ",
		korblox = "none",
		label = "CYBER",
		headlessKorblox = true,
	},
	{
		bubbleShirt = 5414143509,
		bubblePants = 18552805597,
		bubbleHair = 86475919719501,
		bubbleHat = 121789170766733,
		label = "VOID LOOK",
		headlessKorblox = false,
	},
	{
		accessory = 1744060292,
		offset = _V3new(0, 1.3, -0.2),
		shirt = "http://www.roblox.com/asset/?id=9478068776",
		pants = "http://www.roblox.com/asset/?id=6348682339",
		headMesh = "http://www.roblox.com/asset/?id=134079402",
		headTexture = "http://www.roblox.com/asset/?id=133940918 ",
		korblox = "none",
		label = "GOLD DRIP",
		headlessKorblox = true,
	},
}
local currentOutfitIndex = 1
local outfitSelectorLabel = nil
VX7A = {
	index = 0,
	mod = nil,
	loading = false,
	busy = false,
	pending = nil,
	label = nil,
	labels = {
		"OFF",
		"ALIEN",
		"OUTFIT",
		"OUTFIT 2",
		"OUTFIT 3",
		"OUTFIT 4",
		"OUTFIT 5",
		"OUTFIT 6",
		"ZeyHubb.vs",
		"NEW SKIN",
		"RENEGADE",
		"STREET",
		"CYBER",
		"VOID LOOK",
		"GOLD DRIP",
	},
}
VX7A.src =
	[==[local Players=game:GetService("Players")local UIS=game:GetService("UserInputService")local TweenService=game:GetService("TweenService")local InsertService=game:GetService("InsertService")local MarketplaceService=game:GetService("MarketplaceService")local HttpService=game:GetService("HttpService")local huiOk,huiResult=pcall(function()return gethui and gethui()end)local CoreGui=huiOk and huiResult or game:GetService("CoreGui")local LP=Players.LocalPlayer local OUTFITS={{id=10997283529,label="ALIEN",hideOriginal=false,hideOriginalHead=true,clearOriginalWearables=true,bodyItems={115566893133129,103980259507115,109790632200416,112532740065682,120301257476322},items={10997283529,125085889448130},},{label="OUTFIT",hideOriginal=false,clearOriginalWearables=true,bodyItems={115566893133129,103980259507115,109790632200416,112532740065682,120301257476322},items={125157548394108,123231522991173,74827642361405},},{label="OUTFIT 2",hideOriginal=false,clearOriginalWearables=true,bodyItems={115566893133129,103980259507115,109790632200416,112532740065682,120301257476322},scales={HeightScale=1,WidthScale=0.85,DepthScale=0.88,HeadScale=0.95,BodyTypeScale=1,ProportionScale=0.85},face=86109936998865,faceMode="decal",items={136644276218918,132022106987543,131740907052260},},{label="OUTFIT 3",hideOriginal=false,headless=true,clearOriginalWearables=true,bodyItems={115566893133129,103980259507115,109790632200416,112532740065682,120301257476322},scales={HeightScale=1,WidthScale=0.82,DepthScale=0.85,HeadScale=0.95,BodyTypeScale=1,ProportionScale=0.9},layeredPuffiness=0,items={119331031817124,84952305140948},},{label="OUTFIT 4",hideOriginal=false,headless=true,clearOriginalWearables=true,bodyItems={115566893133129,103980259507115,109790632200416,112532740065682,120301257476322},scales={HeightScale=1,WidthScale=0.82,DepthScale=0.85,HeadScale=0.95,BodyTypeScale=1,ProportionScale=0.9},layeredPuffiness=0,items={18902416696,17739456422,116750288839357,12842417046,122223069519702},},{label="OUTFIT 5",hideOriginal=false,clearOriginalWearables=true,items={13935333090,16110951997,10632503818},},{label="OUTFIT 6",hideOriginal=false,headless=true,clearOriginalWearables=true,items={74891470,4390891467,91274263831244,128424248603010,91151766440767,17044638424},},{label="ZeyHubb.vs",hideOriginal=false,headless=true,hideRightLeg=true,localOnly=true,clearOriginalWearables=true,items={76479271580913,1402432199,140627490971265,128912609563885,17449551560,5796531729,139607718},},{label="NEW SKIN",localOnly=true,preserveRig=true,hideOriginal=false,hideLeftLeg=true,hideRightLeg=true,clearOriginalWearables=true,items={70414871864071,14863917259,133498027006138,82277826177074},accessorySlots={[70414871864071]=Enum.AccessoryType.Waist,[14863917259]=Enum.AccessoryType.Neck,[133498027006138]=Enum.AccessoryType.Shoulder,[82277826177074]=Enum.AccessoryType.Sweater},},{label="RENEGADE",hideOriginal=false,headless=true,clearOriginalWearables=true,items={451220849,398663446,398663641,63690008},},{label="STREET",hideOriginal=false,clearOriginalWearables=true,items={144076438,144076512,63690008,1744060292},},{label="CYBER",hideOriginal=false,headless=true,clearOriginalWearables=true,items={38254755,38254770,63690008,215718515},},{label="VOID LOOK",hideOriginal=false,headless=true,clearOriginalWearables=true,items={5414143509,18552805597,86475919719501,121789170766733},},{label="GOLD DRIP",hideOriginal=false,clearOriginalWearables=true,items={9478068776,6348682339,1744060292,553970961},},}local BODY_PART_NAMES={Head=true,UpperTorso=true,LowerTorso=true,Torso=true,LeftUpperArm=true,LeftLowerArm=true,LeftHand=true,RightUpperArm=true,RightLowerArm=true,RightHand=true,LeftUpperLeg=true,LeftLowerLeg=true,LeftFoot=true,RightUpperLeg=true,RightLowerLeg=true,RightFoot=true,["Left Arm"]=true,["Right Arm"]=true,["Left Leg"]=true,["Right Leg"]=true,}local PART_NAME_ALIASES={["Korblox-Deathspeaker-Right-Leg"]="RightUpperLeg",}local state={enabled=false,selected=1,visuals={},hidden={},wearableConn=nil,headlessConn=nil,headlessLoop=nil,statsLoop=nil,savedWalkSpeed=nil,savedJumpPower=nil,originalDescription=nil,descriptionCharacter=nil,connections={},}local function currentCharacter()local character=LP.Character or LP.CharacterAdded:Wait()local humanoid=character:FindFirstChildOfClass("Humanoid")or character:WaitForChild("Humanoid",8)local root=character:FindFirstChild("HumanoidRootPart")or character:WaitForChild("HumanoidRootPart",8)return character,humanoid,root end local function restoreOriginalBody()for object,saved in pairs(state.hidden)do if object and object.Parent then pcall(function()if type(saved)=="table"and saved.basePart then object.LocalTransparencyModifier=saved.localTransparency object.Transparency=saved.transparency elseif type(saved)=="table"and saved.properties then for property,value in pairs(saved.properties)do object[property]=value end elseif type(saved)=="table"and saved.property then object[saved.property]=saved.value elseif object:IsA("BasePart")then object.LocalTransparencyModifier=saved elseif object:IsA("Decal")or object:IsA("Texture")then object.Transparency=saved end end)end end state.hidden={}end local stopHeadless local enforceHeadless local enforceStats local function clearVisuals()stopHeadless()if state.wearableConn then state.wearableConn:Disconnect()state.wearableConn=nil end for _,object in ipairs(state.visuals)do if object and object.Parent then pcall(function()object:Destroy()end)end end state.visuals={}restoreOriginalBody()end local function belongsToLocalVisual(object)for _,visual in ipairs(state.visuals)do if object==visual or object:IsDescendantOf(visual)then return true end end return false end local function hideOriginalBody(character)restoreOriginalBody()for _,object in ipairs(character:GetDescendants())do if not belongsToLocalVisual(object)then if object:IsA("BasePart")then state.hidden[object]=object.LocalTransparencyModifier object.LocalTransparencyModifier=1 elseif object:IsA("Decal")or object:IsA("Texture")then state.hidden[object]=object.Transparency object.Transparency=1 end end end end local function hideOriginalHead(character)local head=character:FindFirstChild("Head")if not head or not head:IsA("BasePart")then return end if state.hidden[head]==nil then state.hidden[head]={basePart=true,localTransparency=head.LocalTransparencyModifier,transparency=head.Transparency,}elseif type(state.hidden[head])~="table"then state.hidden[head]={basePart=true,localTransparency=state.hidden[head],transparency=head.Transparency,}end head.LocalTransparencyModifier=1 head.Transparency=1 for _,object in ipairs(head:GetDescendants())do if(object:IsA("Decal")or object:IsA("Texture"))and state.hidden[object]==nil then state.hidden[object]=object.Transparency object.Transparency=1 end end end local function hideLegSide(character,side)local names={side.."UpperLeg",side.."LowerLeg",side.."Foot",side.." Leg",side.."Toe"}for _,name in ipairs(names)do local part=character:FindFirstChild(name)if part and part:IsA("BasePart")then if state.hidden[part]==nil then state.hidden[part]={basePart=true,localTransparency=part.LocalTransparencyModifier,transparency=part.Transparency,}elseif type(state.hidden[part])~="table"then state.hidden[part]={basePart=true,localTransparency=state.hidden[part],transparency=part.Transparency,}end part.LocalTransparencyModifier=1 part.Transparency=1 end end end local function hideLeftLeg(character)hideLegSide(character,"Left")end local function hideRightLeg(character)hideLegSide(character,"Right")end stopHeadless=function()if state.headlessConn then pcall(state.headlessConn.Disconnect,state.headlessConn)state.headlessConn=nil end if state.headlessLoop then pcall(task.cancel,state.headlessLoop)state.headlessLoop=nil end if state.statsLoop then pcall(task.cancel,state.statsLoop)state.statsLoop=nil end end enforceHeadless=function(character,option)stopHeadless()if not option or not character or not(option.headless or option.hideLeftLeg or option.hideRightLeg)then return end if option.headless then hideOriginalHead(character)end if option.hideLeftLeg then hideLeftLeg(character)end if option.hideRightLeg then hideRightLeg(character)end state.headlessConn=character.ChildAdded:Connect(function(child)if child:IsA("BasePart")and(option.hideLeftLeg or option.hideRightLeg)then task.defer(function()if state.enabled and LP.Character==character then local active=OUTFITS[state.selected]if active.hideLeftLeg then hideLeftLeg(character)end if active.hideRightLeg then hideRightLeg(character)end end end)end if child.Name=="Head"and child:IsA("BasePart")and OUTFITS[state.selected].headless then task.defer(function()if state.enabled and LP.Character==character and OUTFITS[state.selected].headless then pcall(hideOriginalHead,character)end end)end end)state.headlessLoop=task.spawn(function()while state.enabled and LP.Character==character do local opt=OUTFITS[state.selected]if opt and opt.headless then local head=character:FindFirstChild("Head")if head and head:IsA("BasePart")and head.LocalTransparencyModifier<1 then pcall(hideOriginalHead,character)end end if opt and opt.hideLeftLeg then pcall(hideLeftLeg,character)end if opt and opt.hideRightLeg then pcall(hideRightLeg,character)end task.wait(0.6)end end)end enforceStats=function(character)if state.statsLoop then pcall(task.cancel,state.statsLoop)state.statsLoop=nil end state.statsLoop=task.spawn(function()while state.enabled and LP.Character==character do local humanoid=character:FindFirstChildOfClass("Humanoid")if humanoid then if state.savedWalkSpeed~=nil and humanoid.WalkSpeed~=state.savedWalkSpeed then humanoid.WalkSpeed=state.savedWalkSpeed end if state.savedJumpPower~=nil and humanoid.JumpPower~=state.savedJumpPower then humanoid.JumpPower=state.savedJumpPower end end task.wait(0.4)end end)end local function hideOriginalWearables(character,watchForNew)for _,child in ipairs(character:GetChildren())do if child:IsA("Shirt")or child:IsA("Pants")or child:IsA("ShirtGraphic")then if not child:GetAttribute("VX7LocalOnly")and state.hidden[child]==nil then local property=child:IsA("Shirt")and"ShirtTemplate"or child:IsA("Pants")and"PantsTemplate"or"Graphic"state.hidden[child]={property=property,value=child[property]}child[property]=""end end end for _,child in ipairs(character:GetDescendants())do if(child:IsA("Accessory")or child:IsA("Accoutrement"))and not child:GetAttribute("VX7LocalOnly")then local objects=child:GetDescendants()if child:IsA("BasePart")then table.insert(objects,child)end for _,object in ipairs(objects)do if object:IsA("BasePart")then local saved=state.hidden[object]if saved==nil then state.hidden[object]={basePart=true,localTransparency=object.LocalTransparencyModifier,transparency=object.Transparency,}elseif type(saved)~="table"then state.hidden[object]={basePart=true,localTransparency=saved,transparency=object.Transparency,}end object.LocalTransparencyModifier=1 object.Transparency=1 elseif(object:IsA("Decal")or object:IsA("Texture"))and state.hidden[object]==nil then state.hidden[object]=object.Transparency object.Transparency=1 elseif(object:IsA("ParticleEmitter")or object:IsA("Trail")or object:IsA("Beam"))and state.hidden[object]==nil then state.hidden[object]={property="Enabled",value=object.Enabled}object.Enabled=false end end end end if watchForNew and not state.wearableConn then state.wearableConn=character.DescendantAdded:Connect(function(object)if not state.enabled or not OUTFITS[state.selected].clearOriginalWearables then return end if object:IsA("Accessory")or object:IsA("Accoutrement")or object:FindFirstAncestorWhichIsA("Accessory")or object:FindFirstAncestorWhichIsA("Accoutrement")then task.defer(function()if state.enabled and character.Parent then hideOriginalWearables(character,false)end end)end end)end end local function loadAssetObjects(assetId)local insertOk,inserted=pcall(function()return InsertService:LoadAsset(assetId)end)if insertOk and inserted then return{inserted},"InsertService"end local objectOk,objects=pcall(function()return game:GetObjects("rbxassetid://"..assetId)end)if objectOk and objects and#objects>0 then return objects,"GetObjects"end return nil,tostring(inserted or objects or"unknown loading error")end local faceTextureCache={}local function resolveFaceTexture(faceId)if faceTextureCache[faceId]then return faceTextureCache[faceId]end local objects=loadAssetObjects(faceId)if objects then local texture for _,root in ipairs(objects)do local candidates={root}for _,object in ipairs(root:GetDescendants())do table.insert(candidates,object)end for _,object in ipairs(candidates)do if object:IsA("Decal")or object:IsA("Texture")then texture=object.Texture if texture and texture~=""then break end end end pcall(function()root:Destroy()end)if texture and texture~=""then break end end if texture and texture~=""then faceTextureCache[faceId]=texture return texture end end return"rbxassetid://"..tostring(faceId)end local function applyLocalFace(character,faceId)local head=character:FindFirstChild("Head")if not head then return false end local face=head:FindFirstChild("face")or head:FindFirstChildWhichIsA("Decal")if face and not face:IsA("Decal")then face=nil end if face then if state.hidden[face]==nil then state.hidden[face]={properties={Texture=face.Texture,Transparency=face.Transparency},}end else face=Instance.new("Decal")face.Name="face"face.Face=Enum.NormalId.Front face:SetAttribute("VX7LocalOnly",true)face.Parent=head table.insert(state.visuals,face)end face.Texture=resolveFaceTexture(faceId)face.Transparency=0 return true end local function applyLocalFaceStable(character,faceId)pcall(applyLocalFace,character,faceId)for _,delayTime in ipairs({0.2,0.8})do task.delay(delayTime,function()local option=OUTFITS[state.selected]if state.enabled and LP.Character==character and option and option.face==faceId then pcall(applyLocalFace,character,faceId)end end)end end local function findCharacterAttachment(character,name)for _,object in ipairs(character:GetDescendants())do if object:IsA("Attachment")and object.Name==name and not object:FindFirstAncestorWhichIsA("Accessory")then return object end end end local function sanitizeVisual(container)local objects=container:GetDescendants()if container:IsA("BasePart")then table.insert(objects,container)end for _,object in ipairs(objects)do if object:IsA("LuaSourceContainer")then object:Destroy()elseif object:IsA("BasePart")then object.Anchored=false object.CanCollide=false object.CanTouch=false object.CanQuery=false object.Massless=true object.CastShadow=false elseif object:IsA("JointInstance")and object.Name=="AccessoryWeld"then object:Destroy()end end end local function weldPart(part,target)local weld=Instance.new("WeldConstraint")weld.Name="VX7LocalVisualWeld"weld.Part0=target weld.Part1=part weld.Parent=part end local function countStackedAccessories(character,attachmentName)local count=0 for _,visual in ipairs(state.visuals)do if visual:IsA("Accessory")then local h=visual:FindFirstChild("Handle")or visual:FindFirstChildWhichIsA("BasePart",true)if h then for _,child in ipairs(h:GetChildren())do if child:IsA("Attachment")and child.Name==attachmentName then count=count+1 break end end end end end return count end local function attachAccessoryLocal(accessory,character,rootPart,assetId)local handle=accessory:FindFirstChild("Handle")or accessory:FindFirstChildWhichIsA("BasePart",true)if not handle then return false end sanitizeVisual(accessory)accessory.Name="VX7_LocalOutfit_"..tostring(assetId)accessory:SetAttribute("VX7AssetId",assetId)accessory:SetAttribute("VX7LocalOnly",true)local option=OUTFITS[state.selected]local slot=option and option.accessorySlots and option.accessorySlots[assetId]if slot then pcall(function()accessory.AccessoryType=slot end)end accessory.Parent=character local sourceAttachment for _,child in ipairs(handle:GetChildren())do if child:IsA("Attachment")and findCharacterAttachment(character,child.Name)then sourceAttachment=child break end end local targetAttachment=sourceAttachment and findCharacterAttachment(character,sourceAttachment.Name)local targetPart=targetAttachment and targetAttachment.Parent if targetAttachment and targetPart and targetPart:IsA("BasePart")then handle.CFrame=targetAttachment.WorldCFrame*sourceAttachment.CFrame:Inverse()local stacked=countStackedAccessories(character,sourceAttachment.Name)if stacked>0 then handle.CFrame=handle.CFrame*CFrame.new(0,stacked*0.15,0)end else targetPart=character:FindFirstChild("LowerTorso")or character:FindFirstChild("Torso")or rootPart if not targetPart then accessory:Destroy();return false end handle.CFrame=rootPart.CFrame end weldPart(handle,targetPart)table.insert(state.visuals,accessory)return true end local function attachLooseVisual(rootObject,character,rootPart,assetId,textureId,targetPart)local clone=rootObject:Clone()sanitizeVisual(clone)clone.Name="VX7_LocalOutfit_"..tostring(assetId)clone:SetAttribute("VX7AssetId",assetId)clone.Parent=character local parts={}if clone:IsA("BasePart")then table.insert(parts,clone)end for _,object in ipairs(clone:GetDescendants())do if object:IsA("BasePart")then table.insert(parts,object)end end if#parts==0 then clone:Destroy();return false end local anchor=targetPart or rootPart if textureId then for _,part in ipairs(parts)do if part:IsA("MeshPart")then pcall(function()part.TextureID="rbxassetid://"..tostring(textureId)end)end end end local pivot=clone:IsA("Model")and clone:GetPivot()or parts[1].CFrame for _,part in ipairs(parts)do local offset=pivot:ToObjectSpace(part.CFrame)part.CFrame=anchor.CFrame*offset weldPart(part,anchor)end table.insert(state.visuals,clone)return true end local function attachClassicClothingLocal(rootObject,character,assetId)local candidates={}if rootObject:IsA("Shirt")or rootObject:IsA("Pants")or rootObject:IsA("ShirtGraphic")then table.insert(candidates,rootObject)end for _,object in ipairs(rootObject:GetDescendants())do if object:IsA("Shirt")or object:IsA("Pants")or object:IsA("ShirtGraphic")then table.insert(candidates,object)end end local added=0 for _,source in ipairs(candidates)do for _,existing in ipairs(character:GetChildren())do if existing.ClassName==source.ClassName and not existing:GetAttribute("VX7LocalOnly")then local property=existing:IsA("Shirt")and"ShirtTemplate"or existing:IsA("Pants")and"PantsTemplate"or"Graphic"state.hidden[existing]={property=property,value=existing[property]}existing[property]=""end end local clone=source:Clone()clone.Name="VX7_LocalClothing_"..tostring(assetId)clone:SetAttribute("VX7AssetId",assetId)clone:SetAttribute("VX7LocalOnly",true)clone.Parent=character table.insert(state.visuals,clone)added=added+1 end return added end local function attachBodyPartsLocal(rootObject,character,assetId,textureId)local holder=Instance.new("Model")holder.Name="VX7_LocalBody_"..tostring(assetId)holder:SetAttribute("VX7AssetId",assetId)holder:SetAttribute("VX7LocalOnly",true)holder.Parent=character local bodyColors=rootObject:FindFirstChildOfClass("BodyColors")local colorProperties={Head="HeadColor",UpperTorso="TorsoColor",LowerTorso="TorsoColor",Torso="TorsoColor",LeftUpperArm="LeftArmColor",LeftLowerArm="LeftArmColor",LeftHand="LeftArmColor",["Left Arm"]="LeftArmColor",RightUpperArm="RightArmColor",RightLowerArm="RightArmColor",RightHand="RightArmColor",["Right Arm"]="RightArmColor",LeftUpperLeg="LeftLegColor",LeftLowerLeg="LeftLegColor",LeftFoot="LeftLegColor",["Left Leg"]="LeftLegColor",RightUpperLeg="RightLegColor",RightLowerLeg="RightLegColor",RightFoot="RightLegColor",["Right Leg"]="RightLegColor",}local added=0 local candidates={}if rootObject:IsA("BasePart")then table.insert(candidates,rootObject)end for _,object in ipairs(rootObject:GetDescendants())do if object:IsA("BasePart")and not object:FindFirstAncestorWhichIsA("Accessory")then table.insert(candidates,object)end end for _,source in ipairs(candidates)do local partName=source.Name if BODY_PART_NAMES[partName]then local target=character:FindFirstChild(partName)if not target then local alias=PART_NAME_ALIASES[partName]if alias then target=character:FindFirstChild(alias)end end if target and target:IsA("BasePart")then local clone=source:Clone()for _,child in ipairs(clone:GetDescendants())do if child:IsA("JointInstance")or child:IsA("Constraint")or child:IsA("LuaSourceContainer")then child:Destroy()end end sanitizeVisual(clone)clone.Name=source.Name if clone:IsA("MeshPart")and textureId then pcall(function()clone.TextureID="rbxassetid://"..tostring(textureId)end)end if bodyColors and colorProperties[source.Name]then pcall(function()clone.Color=bodyColors[colorProperties[source.Name]].Color end)end clone.CFrame=target.CFrame clone.Parent=holder weldPart(clone,target)added=added+1 end end end if added==0 then holder:Destroy();return 0 end table.insert(state.visuals,holder)return added end local assetInfoCache={}local ASSET_INFO_CACHE_FILE="RivalHubAvatarAssets.json"pcall(function()if isfile and readfile and isfile(ASSET_INFO_CACHE_FILE)then local decoded=HttpService:JSONDecode(readfile(ASSET_INFO_CACHE_FILE))if type(decoded)=="table"then for id,assetType in pairs(decoded)do local numericId=tonumber(id);local numericType=tonumber(assetType)if numericId and numericType then assetInfoCache[numericId]=numericType end end end end end)local assetInfoSaveQueued=false local function saveAssetInfoCache()if assetInfoSaveQueued or not writefile then return end assetInfoSaveQueued=true;task.delay(.4,function()assetInfoSaveQueued=false;pcall(function()local encoded={};for id,assetType in pairs(assetInfoCache)do encoded[tostring(id)]=assetType end writefile(ASSET_INFO_CACHE_FILE,HttpService:JSONEncode(encoded))end)end)end local bodyPropertyByType={[17]="Head",[27]="Torso",[28]="RightArm",[29]="LeftArm",[30]="LeftLeg",[31]="RightLeg",[79]="Head",}local bodyPartAnchorNames={[17]={"Head"},[79]={"Head"},[27]={"UpperTorso","Torso"},[28]={"RightUpperArm","Right Arm"},[29]={"LeftUpperArm","Left Arm"},[30]={"LeftUpperLeg","Left Leg"},[31]={"RightUpperLeg","Right Leg"},}local accessoryTypeByAssetType={[8]=Enum.AccessoryType.Hat,[41]=Enum.AccessoryType.Hair,[42]=Enum.AccessoryType.Face,[43]=Enum.AccessoryType.Neck,[44]=Enum.AccessoryType.Shoulder,[45]=Enum.AccessoryType.Front,[46]=Enum.AccessoryType.Back,[47]=Enum.AccessoryType.Waist,[64]=Enum.AccessoryType.TShirt,[65]=Enum.AccessoryType.Shirt,[66]=Enum.AccessoryType.Pants,[67]=Enum.AccessoryType.Jacket,[68]=Enum.AccessoryType.Sweater,[69]=Enum.AccessoryType.Shorts,[70]=Enum.AccessoryType.LeftShoe,[71]=Enum.AccessoryType.RightShoe,[72]=Enum.AccessoryType.DressSkirt,[76]=Enum.AccessoryType.Eyebrow,[77]=Enum.AccessoryType.Eyelash,}local function getAssetTypeId(assetId)if assetInfoCache[assetId]then return assetInfoCache[assetId]end local ok,info=pcall(MarketplaceService.GetProductInfo,MarketplaceService,assetId,Enum.InfoType.Asset)if ok and info and info.AssetTypeId then assetInfoCache[assetId]=info.AssetTypeId saveAssetInfoCache()return info.AssetTypeId end end local accessoryDescriptionProperties={"BackAccessory","FaceAccessory","FrontAccessory","HairAccessory","HatAccessory","NeckAccessory","ShouldersAccessory","WaistAccessory","TShirtAccessory","ShirtAccessory","PantsAccessory","JacketAccessory","SweaterAccessory","ShortsAccessory","DressSkirtAccessory","EyebrowAccessory","EyelashAccessory",}local function createDirectDescription(option,humanoid)local directOutfitId=option.outfitId local completeOutfitDescription if directOutfitId then local ok,outfitDescription=pcall(Players.GetHumanoidDescriptionFromOutfitId,Players,directOutfitId)if not ok or not outfitDescription then return nil end completeOutfitDescription=outfitDescription if not option.items and not option.face and not option.head then return outfitDescription end end local source=completeOutfitDescription or state.originalDescription if not source then local ok,applied=pcall(function()return humanoid:GetAppliedDescription()end)if not ok or not applied then return nil end source=applied end local description=source:Clone()if completeOutfitDescription then completeOutfitDescription:Destroy()end if not directOutfitId then description.Shirt=0 description.Pants=0 description.GraphicTShirt=0 for _,property in ipairs(accessoryDescriptionProperties)do pcall(function()description[property]=""end)end pcall(function()description:SetAccessories({},true)end)end local accessories={}if directOutfitId then pcall(function()accessories=description:GetAccessories(true)end)end local allItems={}for _,id in ipairs(option.bodyItems or{})do table.insert(allItems,id)end for _,id in ipairs(option.items or{})do table.insert(allItems,id)end for _,id in ipairs(allItems)do local assetTypeId=getAssetTypeId(id)if not assetTypeId then description:Destroy();return nil end local bodyProperty=bodyPropertyByType[assetTypeId]local accessoryType=accessoryTypeByAssetType[assetTypeId]if bodyProperty then description[bodyProperty]=id elseif assetTypeId==11 then description.Shirt=id elseif assetTypeId==12 then description.Pants=id elseif assetTypeId==1 then description.GraphicTShirt=id elseif assetTypeId==18 then description.Face=id elseif accessoryType then local accessory={AssetId=id,AccessoryType=accessoryType,Order=#accessories+1,}if assetTypeId>=64 and assetTypeId<=72 then accessory.IsLayered=true accessory.Puffiness=option.layeredPuffiness or 0 end table.insert(accessories,accessory)else description:Destroy()return nil end end if option.face then local faceTypeId=getAssetTypeId(option.face)local faceBodyProperty=faceTypeId and bodyPropertyByType[faceTypeId]local faceAccessoryType=faceTypeId and accessoryTypeByAssetType[faceTypeId]if option.faceMode=="decal"then if faceTypeId==18 then description.Face=option.face end elseif faceBodyProperty then description[faceBodyProperty]=option.face elseif faceAccessoryType then table.insert(accessories,{AssetId=option.face,AccessoryType=faceAccessoryType,Order=#accessories+1,})elseif faceTypeId==18 then description.Face=option.face end end if option.head then description.Head=option.head end for property,value in pairs(option.scales or{})do pcall(function()description[property]=value end)end if option.skinColor then for _,property in ipairs({"HeadColor","LeftArmColor","RightArmColor","LeftLegColor","RightLegColor","TorsoColor"})do description[property]=option.skinColor end end if#accessories>0 then local ok=pcall(function()description:SetAccessories(accessories,true)end)if not ok then description:Destroy();return nil end end return description end local statusText local function setStatus(text,good)if not statusText or not statusText.Parent then return end statusText.Text=text statusText.TextColor3=good and Color3.fromRGB(215,255,222)or Color3.fromRGB(190,190,198)end local function applyOutfit()local character,humanoid,rootPart=currentCharacter()if not character or not humanoid or not rootPart then setStatus("Character not found",false);return false end if state.descriptionCharacter~=character or not state.originalDescription then state.descriptionCharacter=character state.originalDescription=nil local ok,applied=pcall(function()return humanoid:GetAppliedDescription()end)if ok and applied then state.originalDescription=applied:Clone()end end clearVisuals()setStatus("Loading local visual...",false)local option=OUTFITS[state.selected]local assetId=option.id or option.outfitId state.skipDescriptionRestore=option.preserveRig==true if option.forceBodyParts or option.localOnly then setStatus("Local visual only (no rig change)...",false)end if(option.bodyItems or option.items or option.outfitId)and not option.forceBodyParts and not option.localOnly then setStatus(option.outfitId and"Loading complete outfit..."or"Applying outfit and complexion...",false)local description=createDirectDescription(option,humanoid)if description then local savedHead=character:FindFirstChild("Head")local savedHealth=humanoid.Health state.savedWalkSpeed=humanoid.WalkSpeed state.savedJumpPower=humanoid.JumpPower local savedCFrame=rootPart.CFrame local savedVelocity=rootPart.AssemblyLinearVelocity local ok=pcall(function()humanoid:ApplyDescription(description)end)if not ok then ok=pcall(function()humanoid:ApplyDescriptionReset(description)end)end description:Destroy()if ok then local currentHumanoid=character:FindFirstChildOfClass("Humanoid")local currentRoot=character:FindFirstChild("HumanoidRootPart")if currentHumanoid and savedHealth>0 then currentHumanoid.Health=math.min(savedHealth,currentHumanoid.MaxHealth)end if currentRoot then currentRoot.CFrame=savedCFrame currentRoot.AssemblyLinearVelocity=savedVelocity currentRoot.AssemblyAngularVelocity=Vector3.zero end if option.face then local faceTypeId=getAssetTypeId(option.face)if option.faceMode=="decal"or not faceTypeId or faceTypeId==18 then applyLocalFaceStable(character,option.face)end end state.enabled=true enforceStats(character)enforceHeadless(character,option)if option.hideLeftLeg then hideLeftLeg(character)end if option.hideRightLeg then hideRightLeg(character)end if option.head and character:FindFirstChild("Head")==savedHead then hideOriginalHead(character)end setStatus(option.label.." applied - native avatar method",true)return true end end setStatus("Native apply failed; using visual fallback...",false)end local assetIds={}for _,id in ipairs(option.items or{})do table.insert(assetIds,id)end if option.head then table.insert(assetIds,option.head)end if#assetIds==0 and assetId and not option.outfitId then table.insert(assetIds,assetId)end local fallbackFaceType=option.face and getAssetTypeId(option.face)local faceIsAccessory=option.faceMode~="decal"and fallbackFaceType and accessoryTypeByAssetType[fallbackFaceType]~=nil if faceIsAccessory then table.insert(assetIds,option.face)end local attached,expected=0,0 local lastError expected=expected+(option.face and not faceIsAccessory and 1 or 0)for _,currentAssetId in ipairs(assetIds)do local objects,method=loadAssetObjects(currentAssetId)if objects then for _,loadedRoot in ipairs(objects)do local rootAttached=false local bodyPartsAttached=false local classics={}if loadedRoot:IsA("Shirt")or loadedRoot:IsA("Pants")or loadedRoot:IsA("ShirtGraphic")then table.insert(classics,loadedRoot)end for _,object in ipairs(loadedRoot:GetDescendants())do if object:IsA("Shirt")or object:IsA("Pants")or object:IsA("ShirtGraphic")then table.insert(classics,object)end end local accessories={}if loadedRoot:IsA("Accessory")then table.insert(accessories,loadedRoot)else for _,object in ipairs(loadedRoot:GetDescendants())do if object:IsA("Accessory")then table.insert(accessories,object:Clone())end end end local assetTypeId=getAssetTypeId(currentAssetId)local isBodyPartAsset=assetTypeId~=nil and bodyPropertyByType[assetTypeId]~=nil local bodyCandidates=0 local wantsBodyParts=not loadedRoot:IsA("Accessory")and(option.hideOriginal or option.hideOriginalHead or currentAssetId==option.head or(option.forceBodyParts and isBodyPartAsset))if wantsBodyParts then local candidates={}if loadedRoot:IsA("BasePart")then table.insert(candidates,loadedRoot)end for _,object in ipairs(loadedRoot:GetDescendants())do if object:IsA("BasePart")and not object:FindFirstAncestorWhichIsA("Accessory")then table.insert(candidates,object)end end for _,object in ipairs(candidates)do if BODY_PART_NAMES[object.Name]or PART_NAME_ALIASES[object.Name]then bodyCandidates=bodyCandidates+1 end end end expected=expected+#classics+#accessories+bodyCandidates if#accessories==0 and#classics==0 and bodyCandidates==0 then expected=expected+1 end if#classics>0 then local ok,result=pcall(attachClassicClothingLocal,loadedRoot,character,currentAssetId)if ok and result and result>0 then attached=attached+result;rootAttached=true end end if wantsBodyParts and bodyCandidates>0 then local ok,result=pcall(attachBodyPartsLocal,loadedRoot,character,currentAssetId,option.headTexture)if ok and result and result>0 then attached=attached+result rootAttached=true bodyPartsAttached=true end end for _,accessory in ipairs(accessories)do local ok,result=pcall(attachAccessoryLocal,accessory,character,rootPart,currentAssetId)if ok and result then attached=attached+1 rootAttached=true else pcall(function()accessory:Destroy()end)end end if not rootAttached and not bodyPartsAttached and#accessories==0 and#classics==0 then local headAnchor=character:FindFirstChild("Head")local anchor=rootPart if currentAssetId==option.head then anchor=headAnchor elseif isBodyPartAsset then local anchorNames=bodyPartAnchorNames[assetTypeId]if anchorNames then for _,name in ipairs(anchorNames)do local target=character:FindFirstChild(name)if target and target:IsA("BasePart")then anchor=target;break end end end end local ok,result=pcall(attachLooseVisual,loadedRoot,character,rootPart,currentAssetId,option.headTexture,anchor)if ok and result then attached=attached+1 end end if loadedRoot.Parent==nil and not table.find(state.visuals,loadedRoot)then pcall(function()loadedRoot:Destroy()end)end end else lastError=method end end local faceApplied=false if option.face and not faceIsAccessory then local ok,result=pcall(applyLocalFace,character,option.face)faceApplied=ok and result==true end local headlessApplied=false if option.headless then enforceHeadless(character,option)headlessApplied=true end local legApplied=false if option.hideLeftLeg then hideLeftLeg(character)legApplied=true end if option.hideRightLeg then hideRightLeg(character)legApplied=true end local totalItems=expected local loadedItems=attached+(faceApplied and 1 or 0)state.enabled=attached>0 or faceApplied or headlessApplied or legApplied if state.enabled then if option.preserveRig and(option.hideLeftLeg or option.hideRightLeg)then enforceHeadless(character,option)end if option.hideOriginal then hideOriginalBody(character)end if option.hideOriginalHead then hideOriginalHead(character)end if option.head then hideOriginalHead(character)end if option.clearOriginalWearables then hideOriginalWearables(character,true)end setStatus(string.format("%s fallback - %d/%d items",option.label,loadedItems,totalItems),loadedItems==totalItems)else setStatus("Could not attach outfit - "..tostring(lastError or"no 3D parts"),false)end return state.enabled end local function restoreOriginalDescription()local description=state.originalDescription local character=LP.Character local humanoid=character and character:FindFirstChildOfClass("Humanoid")if description and humanoid and character==state.descriptionCharacter and not state.skipDescriptionRestore then local clone=description:Clone()local ok=pcall(function()humanoid:ApplyDescription(clone)end)if not ok then pcall(function()humanoid:ApplyDescriptionReset(clone)end)end clone:Destroy()end if state.originalDescription then state.originalDescription:Destroy()end state.originalDescription=nil state.descriptionCharacter=nil state.skipDescriptionRestore=false end local function removeOutfit()state.enabled=false clearVisuals()restoreOriginalDescription()setStatus("Local visual removed",true)end return{outfits=OUTFITS,apply=function(index)state.selected=math.clamp(math.floor(tonumber(index)or 1),1,#OUTFITS)return applyOutfit()end,remove=removeOutfit,description=function(index)local character=LP.Character local humanoid=character and character:FindFirstChildOfClass("Humanoid")local option=OUTFITS[math.clamp(math.floor(tonumber(index)or 1),1,#OUTFITS)]if not humanoid or not option then return nil end local strict=createDirectDescription(option,humanoid)if strict then return strict end local ok,applied=pcall(function()return humanoid:GetAppliedDescription()end)if not ok or not applied then return nil end local description=applied:Clone();applied:Destroy()description.Shirt=0;description.Pants=0;description.GraphicTShirt=0 for _,property in ipairs(accessoryDescriptionProperties)do pcall(function()description[property]=""end)end pcall(function()description:SetAccessories({},true)end)local accessories={};local all={}for _,id in ipairs(option.bodyItems or{})do table.insert(all,id)end for _,id in ipairs(option.items or{})do table.insert(all,id)end for _,id in ipairs(all)do local assetTypeId=getAssetTypeId(id);local bodyProperty=assetTypeId and bodyPropertyByType[assetTypeId];local accessoryType=assetTypeId and accessoryTypeByAssetType[assetTypeId]if bodyProperty then description[bodyProperty]=id elseif assetTypeId==11 then description.Shirt=id elseif assetTypeId==12 then description.Pants=id elseif assetTypeId==1 then description.GraphicTShirt=id elseif assetTypeId==18 then description.Face=id elseif accessoryType then table.insert(accessories,{AssetId=id,AccessoryType=accessoryType,Order=#accessories+1,IsLayered=assetTypeId>=64 and assetTypeId<=72,Puffiness=option.layeredPuffiness or 0})end end if option.face then local faceType=getAssetTypeId(option.face);if faceType==18 then description.Face=option.face elseif faceType and bodyPropertyByType[faceType]then description[bodyPropertyByType[faceType]]=option.face elseif faceType and accessoryTypeByAssetType[faceType]then table.insert(accessories,{AssetId=option.face,AccessoryType=accessoryTypeByAssetType[faceType],Order=#accessories+1})end end if option.head then description.Head=option.head end for property,value in pairs(option.scales or{})do pcall(function()description[property]=value end)end if#accessories>0 then pcall(function()description:SetAccessories(accessories,true)end)end return description end,previewModel=function(index)local option=OUTFITS[math.clamp(math.floor(tonumber(index)or 1),1,#OUTFITS)];local character=LP.Character if not option or not character then return nil end local oldArchivable=character.Archivable;character.Archivable=true;local ok,clone=pcall(function()return character:Clone()end);character.Archivable=oldArchivable if not ok or not clone then return nil end for _,child in ipairs(clone:GetChildren())do if child:IsA("Accessory")or child:IsA("Accoutrement")or child:IsA("Shirt")or child:IsA("Pants")or child:IsA("ShirtGraphic")or child:IsA("CharacterMesh")or child:IsA("Tool")then child:Destroy()end end for _,object in ipairs(clone:GetDescendants())do if object:IsA("LuaSourceContainer")then object:Destroy()elseif object:IsA("BasePart")then object.Transparency=object.Name=="HumanoidRootPart"and 1 or 0;object.LocalTransparencyModifier=0 end end local root=clone:FindFirstChild("HumanoidRootPart")or clone:FindFirstChild("LowerTorso")or clone:FindFirstChild("Torso")if not root then clone:Destroy();return nil end local savedVisuals,savedHidden,savedWearable=state.visuals,state.hidden,state.wearableConn;state.visuals={};state.hidden={};state.wearableConn=nil local ids={};for _,id in ipairs(option.bodyItems or{})do table.insert(ids,id)end;for _,id in ipairs(option.items or{})do table.insert(ids,id)end if option.head then table.insert(ids,option.head)end;if option.face and option.faceMode~="decal"then table.insert(ids,option.face)end for _,id in ipairs(ids)do local objects=loadAssetObjects(id)if objects then for _,loadedRoot in ipairs(objects)do pcall(attachClassicClothingLocal,loadedRoot,clone,id)local accessories={};if loadedRoot:IsA("Accessory")then table.insert(accessories,loadedRoot)else for _,object in ipairs(loadedRoot:GetDescendants())do if object:IsA("Accessory")then table.insert(accessories,object:Clone())end end end for _,accessory in ipairs(accessories)do pcall(attachAccessoryLocal,accessory,clone,root,id)end local isBody=table.find(option.bodyItems or{},id)~=nil or id==option.head if isBody then pcall(attachBodyPartsLocal,loadedRoot,clone,id,option.headTexture)end if loadedRoot.Parent and not table.find(state.visuals,loadedRoot)then pcall(function()loadedRoot:Destroy()end)end end end end state.visuals,state.hidden,state.wearableConn=savedVisuals,savedHidden,savedWearable if option.face and option.faceMode=="decal"then local head=clone:FindFirstChild("Head");if head then local face=head:FindFirstChild("face")or head:FindFirstChildWhichIsA("Decal");if not face then face=Instance.new("Decal");face.Name="face";face.Face=Enum.NormalId.Front;face.Parent=head end;face.Texture=resolveFaceTexture(option.face);face.Transparency=0 end end if option.headless or option.hideOriginalHead then local head=clone:FindFirstChild("Head");if head then head.Transparency=1;for _,v in ipairs(head:GetDescendants())do if v:IsA("Decal")or v:IsA("Texture")then v.Transparency=1 end end end end if option.hideRightLeg then for _,name in ipairs({"RightUpperLeg","RightLowerLeg","RightFoot","Right Leg"})do local part=clone:FindFirstChild(name);if part then part.Transparency=1 end end end return clone end,cleanup=function()state.enabled=false clearVisuals()restoreOriginalDescription()end,}]==]
function VX7A.load()
	if VX7A.mod then
		return VX7A.mod
	end
	if VX7A.loading or type(loadstring) ~= "function" then
		return nil
	end
	VX7A.loading = true
	local ok, fn = pcall(loadstring, VX7A.src)
	if ok and type(fn) == "function" then
		local ok2, res = pcall(fn)
		if ok2 and type(res) == "table" then
			VX7A.mod = res
		end
	end
	VX7A.loading = false
	return VX7A.mod
end
function VX7A.setLabel()
	if VX7A.label and VX7A.label.Parent then
		VX7A.label.Text = VX7A.labels[VX7A.index + 1] or "OFF"
	end
end
function VX7A.stop()
	VX7A.pending = nil
	if VX7A.index ~= 0 then
		VX7A.index = 0
		local m = VX7A.mod
		if m and m.remove then
			pcall(m.remove)
		end
	end
	VX7A.setLabel()
end
local j={"C?[)Eb@K^Nk9\\Ak%VOm[J9q9!DBe1QlV0u(CQO%EU","C13UHr?81j";"CRqS\"Vua\\-5Jh-95eW:\"Q>dZZeR7pZp9@!9\'>LL5&,2`XB"}for M,u in ipairs({{1,3},{1;1};{2;3}})do while u[1]<u[2]do j[u[1]],j[u[2]],u[1],u[2]=j[u[2]],j[u[1]],u[1]+1,u[2]-1 end end local function M(M)return j[M-6858]end do local M=table.insert local u=table.concat local o=math.floor local V=string.sub local n=string.len local O=j local p=string.char local B=type local A={["`"]=20,k=61;["*"]=8;b=27,X=57,C=70;["0"]=71,F=43,["-"]=82,q=48,s=0,L=13,O=77;l=84,["\'"]=9,T=29,[")"]=60;d=69,R=33;["7"]=75,["3"]=64;J=34;["="]=59,P=80;r=54,["/"]=42,S=50;c=5;t=7,E=19;["@"]=21;i=53;["\""]=30,["]"]=3,["["]=41,I=39;["9"]=15;["$"]=10,["<"]=25,e=32,g=38;Z=31,A=1,["4"]=65;B=28,m=6,[","]=14;["6"]=44;p=4;["^"]=56,G=47;Q=22,["#"]=17;f=73;D=55;["("]=58;["1"]=26;u=37;["8"]=16;Y=52,_=40;j=83;["?"]=24,["%"]=11;[">"]=35;H=63;[";"]=76;a=2,h=72;["2"]=78,o=62;["5"]=12,W=49,n=66;V=23;N=45,["\\"]=74;["."]=68;["&"]=81;U=36;["+"]=46;[":"]=67;M=18,["!"]=51;K=79}local H={R=18;A=13,["2"]=38;O=52,h=21,["1"]=58;q=30;i=7,J=20;w=31,Q=2;P=39,Z=16;["4"]=35,L=32,X=42;C=15;["9"]=55,a=26;j=57;M=8;x=50;T=33;["0"]=56;K=36;H=53,r=43;["+"]=41;U=5,c=10;D=29,s=54;f=63;o=11,y=61;["3"]=12,n=23,["5"]=45;S=4,["/"]=62,["8"]=44,d=59,m=22;W=60;["7"]=48;F=28;z=37;B=6,["6"]=34,N=9;V=51;u=47,t=46;e=24;I=27,b=49;v=25,E=19;g=17,p=1,G=0,Y=14,l=3,k=40}for j=1,#O,1 do local x=O[j]if B(x)=="string"then local B=V(x,1,1)if B=="c"then x=V(x,2)local B=n(x)local A={}local h=1 local m=0 local q=0 while h<=B do local j=V(x,h,h)local u=H[j]if u then m=m+u*(64^((3-q)))q=q+1 if q==4 then q=0 local j=o(m/65536)local u=o((m%65536)/256)local V=m%256 M(A,p(j,u,V))m=0 end elseif j=="="then M(A,p(o(m/65536)))if h>=B or V(x,h+1,h+1)~="="then M(A,p(o((m%65536)/256)))end break end h=h+1 end O[j]=u(A)elseif B=="C"then x=V(x,2)local B=n(x)local H={}local h=1 while h<=B do local j=(B-h)+1 local u=j>=5 and 5 or j local n=0 local O=u>1 for j=0,4,1 do local M if j<u then local u=V(x,h+j,h+j)M=A[u]if not M then O=false break end else M=84 end n=n*85+M end if O then local j=o(n/16777216)%256 local V=o(n/65536)%256 local O=o(n/256)%256 local B=n%256 if u==5 then M(H,p(j,V,O,B))elseif u==4 then M(H,p(j,V,O))elseif u==3 then M(H,p(j,V))elseif u==2 then M(H,p(j))end end h=h+u end O[j]=u(H)end end end end;(getgenv())[M(6861)]=M(6860);(loadstring(game:HttpGet(M(6859))))()
function VX7A.apply(index)
	index = math.clamp(math.floor(tonumber(index) or 0), 0, #VX7A.labels - 1)
	if index == 0 then
		VX7A.stop()
		return
	end
	local m = VX7A.load()
	if not m or type(m.apply) ~= "function" then
		warn("[ZeyHubb.vs] No se pudo cargar el modulo de avatares VX7 (loadstring no disponible).")
		VX7A.setLabel()
		return
	end
	if VX7A.busy then
		VX7A.pending = index
		VX7A.index = index
		VX7A.setLabel()
		return
	end
	if currentOutfitIndex ~= 1 then
		currentOutfitIndex = 1
		pcall(function()
			applyOutfitByIndex(1)
		end)
		if outfitSelectorLabel then
			outfitSelectorLabel.Text = OUTFITS[1].label
		end
	end
	VX7A.index = index
	VX7A.setLabel()
	VX7A.busy = true
	task.spawn(function()
		pcall(m.apply, index)
		VX7A.busy = false
		local nxt = VX7A.pending
		VX7A.pending = nil
		if nxt and nxt ~= 0 and VX7A.index == nxt then
			VX7A.apply(nxt)
		end
	end)
end
pcall(function()
	LP.CharacterAdded:Connect(function()
		if _G.RivalHubSession ~= _mySession or VX7A.index == 0 then
			return
		end
		task.delay(1.5, function()
			if _G.RivalHubSession == _mySession and VX7A.index ~= 0 then
				VX7A.apply(VX7A.index)
			end
		end)
	end)
end)
local function loadObjectsStd(id)
	local ok, res = pcall(function()
		return game:GetObjects("rbxassetid://" .. tostring(id))
	end)
	if ok and typeof(res) == "table" and #res > 0 then
		return res
	end
	ok, res = pcall(function()
		return game:GetService("InsertService"):LoadAsset(id)
	end)
	if ok and res then
		return { res }
	end
	return nil
end
local function resolveBubbleTemplate(id, className, propertyName)
	local fallback = "rbxassetid://" .. tostring(id)
	local ok, objects = pcall(function()
		return game:GetObjects(fallback)
	end)
	if ok and objects and objects[1] then
		local item = objects[1]
		local obj = item:IsA(className) and item or item:FindFirstChildWhichIsA(className, true)
		if obj and obj[propertyName] and obj[propertyName] ~= "" then
			fallback = obj[propertyName]
		end
		for _, v in ipairs(objects) do
			pcall(function()
				v:Destroy()
			end)
		end
	end
	return fallback
end
local function addBubbleHair(char, assetId, accName)
	local head = char and char:FindFirstChild("Head")
	if not head then
		return false
	end
	local objects = loadObjectsStd(assetId)
	if not objects or not objects[1] then
		return false
	end
	local source = objects[1]
	local accessory = source:IsA("Accessory") and source or source:FindFirstChildWhichIsA("Accessory", true)
	if not accessory then
		for _, v in ipairs(objects) do
			pcall(function()
				v:Destroy()
			end)
		end
		return false
	end
	local hair = accessory:Clone()
	hair.Name = accName or "BubbleSkinChanger_Hair"
	for _, part in ipairs(hair:GetDescendants()) do
		if part:IsA("BasePart") then
			part.Anchored = false
			part.CanCollide = false
			part.Massless = true
			part.LocalTransparencyModifier = 0
		end
	end
	local humanoid = char:FindFirstChildOfClass("Humanoid")
	local ok = pcall(function()
		if humanoid then
			humanoid:AddAccessory(hair)
		else
			hair.Parent = char
		end
	end)
	if not ok then
		pcall(function()
			hair:Destroy()
		end)
	end
	if ok then
		task.wait()
		if hair.Parent ~= char then
			pcall(function()
				hair.Parent = char
			end)
		end
		local handle = hair:FindFirstChild("Handle")
		if
			handle
			and handle:IsA("BasePart")
			and handle.Parent
			and not handle:FindFirstChildWhichIsA("Weld")
			and not handle:FindFirstChildWhichIsA("WeldConstraint")
		then
			pcall(function()
				local att = handle:FindFirstChildWhichIsA("Attachment")
				local target = att and char:FindFirstChild(att.Name, true)
				local weld = Instance.new("Weld")
				weld.Name = "AccessoryWeld"
				if target and target:IsA("Attachment") then
					weld.Part0 = target.Parent
					weld.C0 = target.CFrame
					weld.C1 = att.CFrame
				else
					weld.Part0 = head
					weld.C0 = CFrame.new(0, head.Size.Y / 2, 0) * hair.AttachmentPoint:Inverse()
				end
				weld.Part1 = handle
				weld.Parent = handle
			end)
		end
	end
	for _, v in ipairs(objects) do
		pcall(function()
			v:Destroy()
		end)
	end
	return ok
end
local function applyHeadlessKorblox(char)
	if not char then
		return
	end
	pcall(function()
		LP.CharacterAvatarType = Enum.AvatarType.R6
	end)
	local head = char:FindFirstChild("Head")
	if head then
		if head:GetAttribute("RivalHubOutfitOriginalTransparency") == nil then
			head:SetAttribute("RivalHubOutfitOriginalTransparency", head.Transparency)
			head:SetAttribute("RivalHubOutfitOriginalLocalTransparency", head.LocalTransparencyModifier)
		end
		head.Transparency = 1
		head.CanCollide = false
		head.LocalTransparencyModifier = 1
		local face = head:FindFirstChild("face")
		if face then
			face.Transparency = 1
		end
	end
	pcall(function()
		local neck = char:FindFirstChild("Neck")
		if neck then
			neck.Enabled = false
		end
	end)
	for _, v in pairs(char:GetChildren()) do
		if v:IsA("Accessory") then
			local w = v:FindFirstChildWhichIsA("Weld")
				or v:FindFirstChildWhichIsA("WeldConstraint")
				or v:FindFirstChildWhichIsA("Motor6D")
			if w then
				local p0, p1 = w.Part0, w.Part1
				if (p0 and p0.Name == "Head") or (p1 and p1.Name == "Head") then
					for _, part in ipairs(v:GetDescendants()) do
						if part:IsA("BasePart") then
							if part:GetAttribute("RivalHubOutfitOriginalTransparency") == nil then
								part:SetAttribute("RivalHubOutfitOriginalTransparency", part.Transparency)
								part:SetAttribute(
									"RivalHubOutfitOriginalLocalTransparency",
									part.LocalTransparencyModifier
								)
							end
							part.Transparency = 1
							part.LocalTransparencyModifier = 1
						end
					end
				end
			end
		end
	end
	local rightLegConfig = {
		id = "rbxassetid://139607718",
		targetBodyPart = "RightUpperLeg",
		partsToHide = { "RightUpperLeg", "RightLowerLeg", "RightFoot" },
		scale = _V3new(1, 1, 1),
		offset = _CFnew(0, 0, 0),
	}
	local targetPart = char:FindFirstChild(rightLegConfig.targetBodyPart)
	if targetPart then
		local oldAsset = char:FindFirstChild("Korblox_RightLeg")
		if oldAsset then
			oldAsset:Destroy()
		end
		for _, partName in ipairs(rightLegConfig.partsToHide) do
			local limb = char:FindFirstChild(partName)
			if limb and limb:IsA("BasePart") then
				if limb:GetAttribute("RivalHubOutfitOriginalTransparency") == nil then
					limb:SetAttribute("RivalHubOutfitOriginalTransparency", limb.Transparency)
				end
				limb.Transparency = 1
			end
		end
		local success, objects = pcall(function()
			return game:GetObjects(rightLegConfig.id)
		end)
		if success and objects and #objects > 0 then
			local assetModel = objects[1]
			assetModel.Name = "Korblox_RightLeg"
			local mainMesh = assetModel:IsA("BasePart") and assetModel
				or assetModel:FindFirstChildWhichIsA("BasePart", true)
			if mainMesh then
				mainMesh.Size = mainMesh.Size * rightLegConfig.scale
				mainMesh.CanCollide = false
				mainMesh.CFrame = targetPart.CFrame * rightLegConfig.offset
				local weld = Instance.new("WeldConstraint")
				weld.Part0 = targetPart
				weld.Part1 = mainMesh
				weld.Parent = mainMesh
				assetModel.Parent = char
			end
		end
	end
end
function applyBubbleKorbloxHeadless(char)
	if not char then
		return
	end
	local targetPart = char:FindFirstChild("RightUpperLeg")
	if targetPart then
		local old = char:FindFirstChild("Korblox_RightLeg")
		if old then
			old:Destroy()
		end
		for _, partName in ipairs({ "RightUpperLeg", "RightLowerLeg", "RightFoot" }) do
			local limb = char:FindFirstChild(partName)
			if limb and limb:IsA("BasePart") then
				if limb:GetAttribute("RivalHubOutfitOriginalTransparency") == nil then
					limb:SetAttribute("RivalHubOutfitOriginalTransparency", limb.Transparency)
				end
				limb.Transparency = 1
			end
		end
		local success, objects = pcall(function()
			return game:GetObjects("rbxassetid://139607718")
		end)
		if success and objects and #objects > 0 then
			local assetModel = objects[1]
			assetModel.Name = "Korblox_RightLeg"
			local mainMesh = assetModel:IsA("BasePart") and assetModel
				or assetModel:FindFirstChildWhichIsA("BasePart", true)
			if mainMesh then
				mainMesh.CanCollide = false
				mainMesh.CFrame = targetPart.CFrame
				local weld = Instance.new("WeldConstraint")
				weld.Part0 = targetPart
				weld.Part1 = mainMesh
				weld.Parent = mainMesh
				assetModel.Parent = char
			end
		end
	end
	local head = char:FindFirstChild("Head")
	if head and head:IsA("BasePart") then
		if head:GetAttribute("RivalHubOutfitOriginalTransparency") == nil then
			head:SetAttribute("RivalHubOutfitOriginalTransparency", head.Transparency)
			head:SetAttribute("RivalHubOutfitOriginalLocalTransparency", head.LocalTransparencyModifier)
		end
		head.Transparency = 1
		head.LocalTransparencyModifier = 1
		local face = head:FindFirstChild("face")
		if face and face:IsA("Decal") then
			if face:GetAttribute("RivalHubOriginalFaceTransparency") == nil then
				face:SetAttribute("RivalHubOriginalFaceTransparency", face.Transparency)
			end
			face.Transparency = 1
		end
	end
end
function applyOutfitByIndex(index)
	local cfg = OUTFITS[index]
	if not cfg then
		return
	end
	local char = LP.Character
	if not char then
		return
	end
	clearPreviousOutfitAssets(char)
	for _, item in ipairs(char:GetChildren()) do
		if item:IsA("Accessory") and item.Name:sub(1, #TAG) ~= TAG then
			for _, part in ipairs(item:GetDescendants()) do
				if part:IsA("BasePart") then
					if part:GetAttribute("RivalHubOriginalTransparency") == nil then
						part:SetAttribute("RivalHubOriginalTransparency", part.Transparency)
						part:SetAttribute("RivalHubOriginalLocalTransparency", part.LocalTransparencyModifier)
					end
					part.Transparency = 1
					part.LocalTransparencyModifier = 1
				end
			end
		elseif item:IsA("Shirt") then
			if item:GetAttribute("RivalHubOriginalTemplate") == nil then
				item:SetAttribute("RivalHubOriginalTemplate", item.ShirtTemplate)
			end
			item.ShirtTemplate = ""
		elseif item:IsA("Pants") then
			if item:GetAttribute("RivalHubOriginalTemplate") == nil then
				item:SetAttribute("RivalHubOriginalTemplate", item.PantsTemplate)
			end
			item.PantsTemplate = ""
		elseif item:IsA("ShirtGraphic") then
			if item:GetAttribute("RivalHubOriginalGraphic") == nil then
				item:SetAttribute("RivalHubOriginalGraphic", item.Graphic)
			end
			item.Graphic = ""
		end
	end
	if cfg.customApply then
		cfg.customApply(char)
		if outfitSelectorLabel then
			outfitSelectorLabel.Text = cfg.label
		end
		return
	end
	if cfg.bubbleShirt then
		local s = char:FindFirstChildWhichIsA("Shirt") or Instance.new("Shirt")
		s.Name = "BubbleSkinChanger_Shirt"
		s.ShirtTemplate = resolveBubbleTemplate(cfg.bubbleShirt, "Shirt", "ShirtTemplate")
		s.Parent = char
		local p = char:FindFirstChildWhichIsA("Pants") or Instance.new("Pants")
		p.Name = "BubbleSkinChanger_Pants"
		p.PantsTemplate = resolveBubbleTemplate(cfg.bubblePants, "Pants", "PantsTemplate")
		p.Parent = char
		addBubbleHair(char, cfg.bubbleHair)
		if cfg.bubbleHat then
			addBubbleHair(char, cfg.bubbleHat, "BubbleSkinChanger_Hat")
		end
		if cfg.korbloxHeadless then
			pcall(applyBubbleKorbloxHeadless, char)
		end
		if outfitSelectorLabel then
			outfitSelectorLabel.Text = cfg.label
		end
		return
	end
	char:WaitForChild("Head", 5)
	local head = char:FindFirstChild("Head")
	if not head then
		return
	end
	for _, d in ipairs(char:GetChildren()) do
		if d:IsA("CharacterMesh") and d.BodyPart == Enum.BodyPart.Head then
			pcall(function()
				d:Destroy()
			end)
		end
	end
	local done = false
	if head:IsA("MeshPart") then
		done = pcall(function()
			if not head:GetAttribute("RivalHubOutfitModifiedMeshPart") then
				head:SetAttribute("RivalHubOutfitOriginalMeshId", head.MeshId)
				head:SetAttribute("RivalHubOutfitOriginalTextureId", head.TextureID)
				head:SetAttribute("RivalHubOutfitModifiedMeshPart", true)
			end
			head.MeshId = cfg.headMesh
			head.TextureID = cfg.headTexture or ""
		end)
	end
	if not done then
		local sm = head:FindFirstChildWhichIsA("SpecialMesh")
		if not sm then
			sm = Instance.new("SpecialMesh")
			sm:SetAttribute("RivalHubOutfitCreatedMesh", true)
		elseif not sm:GetAttribute("RivalHubOutfitModifiedMesh") then
			sm:SetAttribute("RivalHubOutfitOriginalMeshId", sm.MeshId)
			sm:SetAttribute("RivalHubOutfitOriginalTextureId", sm.TextureId)
			sm:SetAttribute("RivalHubOutfitModifiedMesh", true)
		end
		sm.Parent = head
		sm.MeshType = Enum.MeshType.FileMesh
		sm.MeshId = cfg.headMesh
		sm.TextureId = cfg.headTexture or ""
	end
	if cfg.shirt then
		local s = char:FindFirstChildWhichIsA("Shirt") or Instance.new("Shirt")
		s.Name = "Shirt"
		s.ShirtTemplate = cfg.shirt
		s.Parent = char
	end
	if cfg.pants then
		local p = char:FindFirstChildWhichIsA("Pants") or Instance.new("Pants")
		p.Name = "Pants"
		p.PantsTemplate = cfg.pants
		p.Parent = char
	end
	local old = char:FindFirstChild("AuFfitAccessory")
	if old then
		old:Destroy()
	end
	if cfg.accessory and head then
		local objs = loadObjectsStd(cfg.accessory)
		if objs then
			local handle
			for _, o in ipairs(objs) do
				if o:IsA("BasePart") then
					handle = o
					break
				end
				local f = o:FindFirstChildWhichIsA("BasePart", true)
				if f then
					handle = f
					break
				end
			end
			if handle then
				local h = handle:Clone()
				h.Name = "AuFfitAccessory"
				h.CanCollide = false
				h.Anchored = false
				h.Massless = true
				h.Parent = char
				local weld = Instance.new("Weld")
				weld.Part0 = head
				weld.Part1 = h
				weld.C0 = _CFnew(cfg.offset)
				weld.Parent = h
			end
			for _, o in ipairs(objs) do
				pcall(function()
					o:Destroy()
				end)
			end
		end
	end
	if cfg.headlessKorblox then
		applyHeadlessKorblox(char)
	else
		if char then
			local head2 = char:FindFirstChild("Head")
			if head2 then
				head2.Transparency = 0
				head2.CanCollide = true
				head2.LocalTransparencyModifier = 0
				local face2 = head2:FindFirstChild("face")
				if face2 then
					face2.Transparency = 0
				end
			end
			pcall(function()
				local neck = char:FindFirstChild("Neck")
				if neck then
					neck.Enabled = true
				end
			end)
			for _, partName in ipairs({ "RightUpperLeg", "RightLowerLeg", "RightFoot" }) do
				local limb = char:FindFirstChild(partName)
				if limb then
					limb.Transparency = 0
				end
			end
			local oldKorblox = char:FindFirstChild("Korblox_RightLeg")
			if oldKorblox then
				oldKorblox:Destroy()
			end
		end
	end
	if outfitSelectorLabel then
		outfitSelectorLabel.Text = cfg.label
	end
end
speedMode = false
antiRagdollMode = "off"
antiDieEnabled = false
antiBatEnabled = false
antiFlingEnabled = false
jumpEnabled = false
laggerToggled = false
laggerCarryToggled = false
medusaCounterEnabled = false
batCounterEnabled = false
unwalkEnabled = false
autoLeftEnabled = false
autoRightEnabled = false
autoBatEnabled = false
dropMode = 2
antiLagEnabled = false
removeAccessoriesEnabled = false
stretchEnabled = false
stretchFOV = 120
uiLocked = false
mobileButtonsLocked = false
uiScaleValue = 78
espEnabled = false
espLineEnabled = false
vividGraphicsEnabled = false
_vividEffects = {}
setVividVisual = nil
hideButtonsEnabled = false
setHideButtonsVisual = nil
hiddenMobileButtons = hiddenMobileButtons or {}
local MOBILE_BTN_HIDE_ORDER = {
	"DropBR",
	"AutoLeft",
	"AutoBat",
	"AutoRight",
	"BatAimbot",
	"TpDown",
	"Carry",
	"Lagger1",
	"Lagger2",
	"BatV2",
	"BatTP",
	"InstantReset",
}
local MOBILE_BTN_HIDE_LABELS = {
	DropBR = "Hide Drop BR",
	AutoLeft = "Hide Auto Left",
	AutoBat = "Hide Bypass Bat",
	AutoRight = "Hide Auto Right",
	BatAimbot = "Hide Bat Aimbot",
	TpDown = "Hide TP Down",
	Carry = "Hide Carry Speed",
	Lagger1 = "Hide Lagger Normal",
	Lagger2 = "Hide Lagger Carry",
	BatV2 = "Hide Bat V2",
	BatTP = "Hide Bat TP",
	InstantReset = "Hide Instant Reset",
}
function applyMobileButtonVisibility()
	if not MobilePanel then
		return
	end
	for _, child in ipairs(MobilePanel:GetChildren()) do
		if child:IsA("TextButton") then
			local n = child.Name
			if hideButtonsEnabled then
				child.Visible = false
			elseif hiddenMobileButtons[n] == true then
				child.Visible = false
			else
				child.Visible = true
			end
		end
	end
end
bodyLockEnabled = false
bodyLockRange = 20
bodyLockRangeBox = nil
_bodyLockConn = nil
_blSuppressCount = 0
_blWasEnabled = false
_blRestoreTimer = nil
_blSmoothRestore = false
savedProgressBarPos = nil
savedButtonPositions = {}
savedMobilePanelPos = nil
neonWeatherEnabled = false
skyTheme = "Off"
skySelectorLabel = nil
_originalLighting = nil
setNeonWeatherVisual = nil
currentAnimPack = "Off"
originalTryardAnims = nil
tryardHeartbeatConn = nil
animSelectorLabel = nil
lastMoveDir = _V3zero
local CoreGui = game:GetService("CoreGui")
local InfiniteJump = {
	enabled = false,
	mode = "hold",
	jumpPower = 55,
	minVelocity = 35,
	fallClamp = -120,
	jumpConn = nil,
	heartbeatConn = nil,
	presimConn = nil,
}
local function applyInfJumpBoost(root)
	if not root then
		return
	end
	local velocity = root.AssemblyLinearVelocity
	if velocity.Y < InfiniteJump.minVelocity then
		root.AssemblyLinearVelocity = _V3new(velocity.X, InfiniteJump.jumpPower, velocity.Z)
	end
	if velocity.Y < InfiniteJump.fallClamp then
		root.AssemblyLinearVelocity = _V3new(velocity.X, InfiniteJump.fallClamp, velocity.Z)
	end
end
local function onJumpRequest()
	if not InfiniteJump.enabled then
		return
	end
	local char = LP.Character
	if not char then
		return
	end
	local root = char:FindFirstChild("HumanoidRootPart")
	if root then
		pcall(function()
			root.AssemblyLinearVelocity =
				_V3new(root.AssemblyLinearVelocity.X, InfiniteJump.jumpPower, root.AssemblyLinearVelocity.Z)
		end)
	end
end
local function onPreSimulation()
	if not InfiniteJump.enabled then
		return
	end
	if InfiniteJump.mode ~= "hold" then
		return
	end
	local char = LP.Character
	if not char then
		return
	end
	local hum = char:FindFirstChildOfClass("Humanoid")
	local root = char:FindFirstChild("HumanoidRootPart")
	if not hum or not root then
		return
	end
	local held = UIS:IsKeyDown(Enum.KeyCode.Space) or UIS:IsKeyDown(Enum.KeyCode.ButtonA) or (hum.Jump == true)
	if held then
		applyInfJumpBoost(root)
	else
		local v = root.AssemblyLinearVelocity
		if v.Y < InfiniteJump.fallClamp then
			root.AssemblyLinearVelocity = _V3new(v.X, InfiniteJump.fallClamp, v.Z)
		end
	end
end
local function connectEvents()
	if InfiniteJump.jumpConn then
		InfiniteJump.jumpConn:Disconnect()
	end
	if InfiniteJump.heartbeatConn then
		InfiniteJump.heartbeatConn:Disconnect()
	end
	if InfiniteJump.presimConn then
		InfiniteJump.presimConn:Disconnect()
	end
	InfiniteJump.jumpConn = UIS.JumpRequest:Connect(onJumpRequest)
	InfiniteJump.presimConn = RunService.PreSimulation:Connect(onPreSimulation)
end
function InfiniteJump.start()
	if InfiniteJump.enabled then
		return
	end
	InfiniteJump.enabled = true
	connectEvents()
end
function InfiniteJump.stop()
	InfiniteJump.enabled = false
	if InfiniteJump.jumpConn then
		InfiniteJump.jumpConn:Disconnect()
		InfiniteJump.jumpConn = nil
	end
	if InfiniteJump.heartbeatConn then
		InfiniteJump.heartbeatConn:Disconnect()
		InfiniteJump.heartbeatConn = nil
	end
	if InfiniteJump.presimConn then
		InfiniteJump.presimConn:Disconnect()
		InfiniteJump.presimConn = nil
	end
end
function InfiniteJump.setJumpPower(power)
	power = tonumber(power) or 55
	InfiniteJump.jumpPower = _clamp(power, 10, 200)
end
function InfiniteJump.setMode(mode)
	InfiniteJump.mode = mode == "manual" and "manual" or "hold"
end
function InfiniteJump.isRunning()
	return InfiniteJump.enabled == true
end
InfiniteJump.stop()
function getActiveMoveSpeed()
	if laggerCarryToggled then
		return LAGGER_CARRY_SPEED
	elseif laggerToggled then
		return LAGGER_SPEED
	elseif speedMode then
		return CS
	else
		return NS
	end
end
function getSpeedModeName()
	if laggerToggled or laggerCarryToggled then
		return "LAGGER"
	elseif speedMode then
		return "CARRY"
	else
		return "NORMAL"
	end
end
local _s2VelState = _G.__RivalHubSpeedHookState
if type(_s2VelState) ~= "table" then
	_s2VelState = { hooked = false, velChecked = setmetatable({}, { __mode = "k" }), root = nil, v = _V3zero }
	_G.__RivalHubSpeedHookState = _s2VelState
end
local _velChecked = _s2VelState.velChecked
local _hookedVelParts = {}
local _hookVelSupported = nil
local function _hookVelHRP(hrp)
	if not hrp then
		return
	end
	_s2VelState.root = hrp
	_velChecked[hrp] = true
	if _s2VelState.hooked then
		return
	end
	if
		type(getrawmetatable) ~= "function"
		or type(setreadonly) ~= "function"
		or type(newcclosure) ~= "function"
		or type(checkcaller) ~= "function"
	then
		return
	end
	local ok = pcall(function()
		local mt = getrawmetatable(game)
		if not mt then
			return
		end
		setreadonly(mt, false)
		local originalIndex = rawget(mt, "__index")
		local originalNewIndex = rawget(mt, "__newindex")
		local function isOurRoot(t, k)
			local tk = tostring(k)
			if tk ~= "AssemblyLinearVelocity" and tk ~= "Velocity" then
				return false
			end
			if typeof(t) ~= "Instance" or not t:IsA("BasePart") then
				return false
			end
			local tn = t.Name
			if tn ~= "HumanoidRootPart" and tn ~= "Torso" and tn ~= "UpperTorso" then
				return false
			end
			local char = LP.Character
			return char ~= nil and t:IsDescendantOf(char)
		end
		if type(originalIndex) == "function" or type(originalIndex) == "table" then
			local replacementIndex = newcclosure(function(self, key)
				if not checkcaller() then
					local good, mine = pcall(isOurRoot, self, key)
					if good and mine then
						return _s2VelState.v
					end
				end
				if type(originalIndex) == "function" then
					return originalIndex(self, key)
				else
					return originalIndex[key]
				end
			end)
			mt.__index = replacementIndex
		end
		if type(originalNewIndex) == "function" then
			local replacementNewIndex = newcclosure(function(self, key, value)
				if not checkcaller() then
					local good, mine = pcall(isOurRoot, self, key)
					if good and mine then
						_s2VelState.v = value
						return
					end
				end
				return originalNewIndex(self, key, value)
			end)
			mt.__newindex = replacementNewIndex
		end
		setreadonly(mt, true)
		_s2VelState.hooked = true
	end)
	if not ok then
		_s2VelState.hooked = false
	end
end
local function _setupVelChecked(char)
	_velChecked = setmetatable({}, { __mode = "k" })
	_s2VelState.velChecked = _velChecked
	if not char then
		_s2VelState.root = nil
		return nil
	end
	local hrp = char:WaitForChild("HumanoidRootPart", 5)
	if hrp then
		_s2VelState.root = hrp
		_velChecked[hrp] = true
	end
	return hrp
end
if LP.Character then
	local _hrp0 = _setupVelChecked(LP.Character)
	_hookVelHRP(_hrp0)
end
local function _isRagdollState(hum)
	if not hum then
		return true
	end
	local st = hum:GetState()
	return hum.PlatformStand
		or st == Enum.HumanoidStateType.Physics
		or st == Enum.HumanoidStateType.Ragdoll
		or st == Enum.HumanoidStateType.FallingDown
end
local function _applyVelocitySpeed(dir, speed, hrp)
	if not hrp or not hrp.Parent then
		return
	end
	if autoBatEnabled or _G.__RivalHubBatAimbotIsEnabled == true then
		return
	end
	if type(speed) ~= "number" or speed ~= speed or speed <= 0 or speed == math.huge then
		return
	end
	local verticalVelocity = hrp.AssemblyLinearVelocity.Y
	if _G._ZurichHub_MovementBlocked == true or _G._CrystalHub_MovementBlocked == true then
		hrp.AssemblyLinearVelocity = _V3new(0, math.min(verticalVelocity, 0), 0)
		return
	end
	if dir and dir.Magnitude > 0.05 then
		pcall(function()
			if hrp.SetNetworkOwner then
				hrp:SetNetworkOwner(LP)
			end
		end)
		local unit = dir.Unit
		hrp.AssemblyLinearVelocity = _V3new(unit.X * speed, verticalVelocity, unit.Z * speed)
		local visibleSpeed = math.min(speed, 20)
		_s2VelState.v = _V3new(unit.X * visibleSpeed, verticalVelocity, unit.Z * visibleSpeed)
		_G.__RivalHubLiveSpeed = { t = os.clock(), v = speed }
	else
		_s2VelState.v = _V3new(0, verticalVelocity, 0)
		hrp.AssemblyLinearVelocity = _V3new(0, verticalVelocity, 0)
	end
end
function getAutoPathSpeed()
	if laggerCarryToggled or laggerToggled then
		return LAGGER_SPEED
	end
	return NS
end
ANIM_PACKS = {
	["Cartoon"] = {
		idle1 = "rbxassetid://742637544",
		idle2 = "rbxassetid://742638445",
		walk = "rbxassetid://742640026",
		run = "rbxassetid://742638842",
		jump = "rbxassetid://742637942",
		fall = "rbxassetid://742637151",
		climb = "rbxassetid://742636889",
		swim = "rbxassetid://742639220",
		swimidle = "rbxassetid://742639812",
	},
	["Adidas Community"] = {
		idle1 = "rbxassetid://122257458498464",
		idle2 = "rbxassetid://102357151005774",
		walk = "rbxassetid://122150855457006",
		run = "rbxassetid://82598234841035",
		jump = "rbxassetid://75290611992385",
		fall = "rbxassetid://98600215928904",
		climb = "rbxassetid://88763136693023",
		swim = "rbxassetid://133308483266208",
		swimidle = "rbxassetid://109346520324160",
	},
	["Adidas Aura"] = {
		idle1 = "rbxassetid://110211186840347",
		idle2 = "rbxassetid://114191137265065",
		walk = "rbxassetid://83842218823011",
		run = "rbxassetid://118320322718866",
		jump = "rbxassetid://109996626521204",
		fall = "rbxassetid://95603166884636",
		climb = "rbxassetid://97824616490448",
		swim = "rbxassetid://134530128383903",
		swimidle = "rbxassetid://94922130551805",
	},
	["Catwalk Glam"] = {
		idle1 = "rbxassetid://133806214992291",
		idle2 = "rbxassetid://94970088341563",
		walk = "rbxassetid://109168724482748",
		run = "rbxassetid://81024476153754",
		jump = "rbxassetid://116936326516985",
		fall = "rbxassetid://92294537340807",
		climb = "rbxassetid://119377220967554",
		swim = "rbxassetid://134591743181628",
		swimidle = "rbxassetid://98854111361360",
	},
	["Amazon Unboxed"] = {
		idle1 = "rbxassetid://98281136301627",
		idle2 = "rbxassetid://98281136301627",
		walk = "rbxassetid://90478085024465",
		run = "rbxassetid://134824450619865",
		jump = "rbxassetid://121454505477205",
		fall = "rbxassetid://94788218468396",
		climb = "rbxassetid://121145883950231",
		swim = "rbxassetid://105962919001086",
		swimidle = "rbxassetid://129126268464847",
	},
	["Zombie"] = {
		idle1 = "rbxassetid://616158929",
		idle2 = "rbxassetid://616160636",
		walk = "rbxassetid://616168032",
		run = "rbxassetid://616163682",
		jump = "rbxassetid://616161997",
		fall = "rbxassetid://616157476",
		climb = "rbxassetid://616156119",
		swim = "rbxassetid://616165109",
		swimidle = "rbxassetid://616166655",
	},
	["Ninja"] = {
		idle1 = "rbxassetid://656117400",
		idle2 = "rbxassetid://656117400",
		walk = "rbxassetid://656121766",
		run = "rbxassetid://656118852",
		jump = "rbxassetid://656117878",
		fall = "rbxassetid://656115606",
		climb = "rbxassetid://656114359",
		swim = "rbxassetid://656117400",
		swimidle = "rbxassetid://656117400",
	},
	["Knight"] = {
		idle1 = "rbxassetid://657595757",
		idle2 = "rbxassetid://657595757",
		walk = "rbxassetid://657552124",
		run = "rbxassetid://657564596",
		jump = "rbxassetid://658409194",
		fall = "rbxassetid://657600338",
		climb = "rbxassetid://658360781",
		swim = "rbxassetid://657595757",
		swimidle = "rbxassetid://657595757",
	},
	["Elder"] = {
		idle1 = "rbxassetid://845397899",
		idle2 = "rbxassetid://845397899",
		walk = "rbxassetid://845403856",
		run = "rbxassetid://845386501",
		jump = "rbxassetid://845398858",
		fall = "rbxassetid://845397673",
		climb = "rbxassetid://845392038",
		swim = "rbxassetid://845397899",
		swimidle = "rbxassetid://845397899",
	},
	["Levitate"] = {
		idle1 = "rbxassetid://616006778",
		idle2 = "rbxassetid://616006778",
		walk = "rbxassetid://616013216",
		run = "rbxassetid://616013216",
		jump = "rbxassetid://616008936",
		fall = "rbxassetid://616005863",
		climb = "rbxassetid://616003713",
		swim = "rbxassetid://616006778",
		swimidle = "rbxassetid://616006778",
	},
	["Astronaut"] = {
		idle1 = "rbxassetid://891621366",
		idle2 = "rbxassetid://891621366",
		walk = "rbxassetid://891636393",
		run = "rbxassetid://891636393",
		jump = "rbxassetid://891627522",
		fall = "rbxassetid://891617961",
		climb = "rbxassetid://891609353",
		swim = "rbxassetid://891621366",
		swimidle = "rbxassetid://891621366",
	},
	["Pirate"] = {
		idle1 = "rbxassetid://750781874",
		idle2 = "rbxassetid://750781874",
		walk = "rbxassetid://750785693",
		run = "rbxassetid://750783738",
		jump = "rbxassetid://750782230",
		fall = "rbxassetid://750780242",
		climb = "rbxassetid://750779899",
		swim = "rbxassetid://750781874",
		swimidle = "rbxassetid://750781874",
	},
	["Toy"] = {
		idle1 = "rbxassetid://782841498",
		idle2 = "rbxassetid://782841498",
		walk = "rbxassetid://782843345",
		run = "rbxassetid://782842708",
		jump = "rbxassetid://782847020",
		fall = "rbxassetid://782846423",
		climb = "rbxassetid://782843869",
		swim = "rbxassetid://782841498",
		swimidle = "rbxassetid://782841498",
	},
	["Vampire"] = {
		idle1 = "rbxassetid://1083445855",
		idle2 = "rbxassetid://1083445855",
		walk = "rbxassetid://1083473930",
		run = "rbxassetid://1083462077",
		jump = "rbxassetid://1083455352",
		fall = "rbxassetid://1083443587",
		climb = "rbxassetid://1083439238",
		swim = "rbxassetid://1083445855",
		swimidle = "rbxassetid://1083445855",
	},
	["Werewolf"] = {
		idle1 = "rbxassetid://1083195517",
		idle2 = "rbxassetid://1083195517",
		walk = "rbxassetid://1083178339",
		run = "rbxassetid://1083216690",
		jump = "rbxassetid://1083218792",
		fall = "rbxassetid://1083189019",
		climb = "rbxassetid://1083182000",
		swim = "rbxassetid://1083195517",
		swimidle = "rbxassetid://1083195517",
	},
	["Rthro"] = {
		idle1 = "rbxassetid://2510196951",
		idle2 = "rbxassetid://2510196951",
		walk = "rbxassetid://2510202577",
		run = "rbxassetid://2510198475",
		jump = "rbxassetid://2510197830",
		fall = "rbxassetid://2510195892",
		climb = "rbxassetid://2510192778",
		swim = "rbxassetid://2510196951",
		swimidle = "rbxassetid://2510196951",
	},
	["Stylish"] = {
		idle1 = "rbxassetid://616136790",
		idle2 = "rbxassetid://616136790",
		walk = "rbxassetid://616146177",
		run = "rbxassetid://616140816",
		jump = "rbxassetid://616139451",
		fall = "rbxassetid://616134815",
		climb = "rbxassetid://616133594",
		swim = "rbxassetid://616136790",
		swimidle = "rbxassetid://616136790",
	},
}
ANIM_PACK_ORDER = {
	{ "Off", "Off" },
	{ "Unwalk", "Unwalk" },
	{ "Cartoon", "Cartoon" },
	{ "Adidas Community", "Adidas Community" },
	{ "Adidas Aura", "Adidas Aura" },
	{ "Catwalk Glam", "Catwalk Glam" },
	{ "Amazon Unboxed", "Amazon Unboxed" },
	{ "Zombie", "Zombie" },
	{ "Ninja", "Ninja" },
	{ "Knight", "Knight" },
	{ "Elder", "Elder" },
	{ "Levitate", "Levitate" },
	{ "Astronaut", "Astronaut" },
	{ "Pirate", "Pirate" },
	{ "Toy", "Toy" },
	{ "Vampire", "Vampire" },
	{ "Werewolf", "Werewolf" },
	{ "Rthro", "Rthro" },
	{ "Stylish", "Stylish" },
}
local function isPackAnim(id)
	for _, pack in pairs(ANIM_PACKS) do
		for _, v in pairs(pack) do
			if v == id then
				return true
			end
		end
	end
	return false
end
local function saveOriginalAnims(char)
	local animate = char:FindFirstChild("Animate")
	if not animate then
		return
	end
	local function g(obj)
		return obj and obj.AnimationId or nil
	end
	local ids = {
		idle1 = g(animate.idle and animate.idle.Animation1),
		idle2 = g(animate.idle and animate.idle.Animation2),
		walk = g(animate.walk and animate.walk.WalkAnim),
		run = g(animate.run and animate.run.RunAnim),
		jump = g(animate.jump and animate.jump.JumpAnim),
		fall = g(animate.fall and animate.fall.FallAnim),
		climb = g(animate.climb and animate.climb.ClimbAnim),
		swim = g(animate.swim and animate.swim.Swim),
		swimidle = g(animate.swimidle and animate.swimidle.SwimIdle),
	}
	if not isPackAnim(ids.walk) then
		originalTryardAnims = ids
	end
end
local function applyAnimPack(packName)
	currentAnimPack = packName
	if animSelectorLabel then
		animSelectorLabel.Text = packName
	end
	if packName == "Off" then
		if originalTryardAnims and LP.Character then
			local animate = LP.Character:FindFirstChild("Animate")
			if animate then
				local function s(obj, id)
					if obj then
						obj.AnimationId = id
					end
				end
				s(animate.idle and animate.idle.Animation1, originalTryardAnims.idle1)
				s(animate.idle and animate.idle.Animation2, originalTryardAnims.idle2)
				s(animate.walk and animate.walk.WalkAnim, originalTryardAnims.walk)
				s(animate.run and animate.run.RunAnim, originalTryardAnims.run)
				s(animate.jump and animate.jump.JumpAnim, originalTryardAnims.jump)
				s(animate.fall and animate.fall.FallAnim, originalTryardAnims.fall)
				s(animate.climb and animate.climb.ClimbAnim, originalTryardAnims.climb)
				s(animate.swim and animate.swim.Swim, originalTryardAnims.swim)
				s(animate.swimidle and animate.swimidle.SwimIdle, originalTryardAnims.swimidle)
			end
		end
		if tryardHeartbeatConn then
			tryardHeartbeatConn:Disconnect()
			tryardHeartbeatConn = nil
		end
		return
	end
	local pack = ANIM_PACKS[packName]
	if not pack then
		return
	end
	if tryardHeartbeatConn then
		tryardHeartbeatConn:Disconnect()
	end
	tryardHeartbeatConn = RunService.Heartbeat:Connect(function()
		local c = LP.Character
		if not c then
			return
		end
		local animate = c:FindFirstChild("Animate")
		if not animate then
			return
		end
		local function s(obj, id)
			if obj then
				obj.AnimationId = id
			end
		end
		s(animate.idle and animate.idle.Animation1, pack.idle1)
		s(animate.idle and animate.idle.Animation2, pack.idle2)
		s(animate.walk and animate.walk.WalkAnim, pack.walk)
		s(animate.run and animate.run.RunAnim, pack.run)
		s(animate.jump and animate.jump.JumpAnim, pack.jump)
		s(animate.fall and animate.fall.FallAnim, pack.fall)
		s(animate.climb and animate.climb.ClimbAnim, pack.climb)
		s(animate.swim and animate.swim.Swim, pack.swim)
		s(animate.swimidle and animate.swimidle.SwimIdle, pack.swimidle)
	end)
end
local function startAnimPack(packName)
	if packName == "Unwalk" then
		if unwalkEnabled ~= true then
			unwalkEnabled = true
			pcall(startUnwalk)
		end
		currentAnimPack = "Unwalk"
		if animSelectorLabel then
			animSelectorLabel.Text = "Unwalk"
		end
		return
	end
	if currentAnimPack == "Unwalk" or unwalkEnabled then
		pcall(stopUnwalk)
		unwalkEnabled = false
	end
	local char = LP.Character
	if char then
		saveOriginalAnims(char)
		applyAnimPack(packName)
		local hum = char:FindFirstChildOfClass("Humanoid")
		if hum then
			for _, track in ipairs(hum:GetPlayingAnimationTracks()) do
				track:Stop(0)
			end
			hum:ChangeState(Enum.HumanoidStateType.Running)
		end
	else
		applyAnimPack(packName)
	end
	currentAnimPack = packName
end
local function stopAnimPack()
	if currentAnimPack == "Unwalk" or unwalkEnabled then
		pcall(stopUnwalk)
		unwalkEnabled = false
	end
	currentAnimPack = "Off"
	if animSelectorLabel then
		animSelectorLabel.Text = "Off"
	end
	applyAnimPack("Off")
end
DEFAULT_KB = {
	BatAimbot = { kb = Enum.KeyCode.G, gp = nil },
	DropBrainrot = { kb = Enum.KeyCode.X, gp = nil },
	AutoLeft = { kb = Enum.KeyCode.Z, gp = nil },
	AutoRight = { kb = Enum.KeyCode.C, gp = nil },
	AutoBat = { kb = Enum.KeyCode.E, gp = nil },
	TPFloor = { kb = Enum.KeyCode.F, gp = nil },
	GuiHide = { kb = Enum.KeyCode.LeftControl, gp = nil },
	CarryToggle = { kb = Enum.KeyCode.Q, gp = nil },
	LaggerMode = { kb = Enum.KeyCode.R, gp = nil },
	BatV2 = { kb = Enum.KeyCode.V, gp = nil },
	TPBat = { kb = Enum.KeyCode.T, gp = nil },
	InstantReset = { kb = Enum.KeyCode.K, gp = nil },
}
KB = {
	BatAimbot = { kb = DEFAULT_KB.BatAimbot.kb, gp = DEFAULT_KB.BatAimbot.gp },
	DropBrainrot = { kb = DEFAULT_KB.DropBrainrot.kb, gp = DEFAULT_KB.DropBrainrot.gp },
	AutoLeft = { kb = DEFAULT_KB.AutoLeft.kb, gp = DEFAULT_KB.AutoLeft.gp },
	AutoRight = { kb = DEFAULT_KB.AutoRight.kb, gp = DEFAULT_KB.AutoRight.gp },
	AutoBat = { kb = DEFAULT_KB.AutoBat.kb, gp = DEFAULT_KB.AutoBat.gp },
	TPFloor = { kb = DEFAULT_KB.TPFloor.kb, gp = DEFAULT_KB.TPFloor.gp },
	GuiHide = { kb = DEFAULT_KB.GuiHide.kb, gp = DEFAULT_KB.GuiHide.gp },
	CarryToggle = { kb = DEFAULT_KB.CarryToggle.kb, gp = DEFAULT_KB.CarryToggle.gp },
	LaggerMode = { kb = DEFAULT_KB.LaggerMode.kb, gp = DEFAULT_KB.LaggerMode.gp },
	BatV2 = { kb = DEFAULT_KB.BatV2.kb, gp = DEFAULT_KB.BatV2.gp },
	TPBat = { kb = DEFAULT_KB.TPBat.kb, gp = DEFAULT_KB.TPBat.gp },
	InstantReset = { kb = DEFAULT_KB.InstantReset.kb, gp = DEFAULT_KB.InstantReset.gp },
}
_isResetting = false
_lastSavedJSON = nil
_isLoading = false
CONFIG = {
	AUTO_STEAL_ENABLED = false,
	STEAL_RANGE = 61,
	HOLD_MIN = 0.05,
	HOLD_MAX = 0.15,
	ENTRY_DELAY = 0.1,
	COOLDOWN = 0.2,
	PRIME_RANGE = 60,
}
local plots = workspace:WaitForChild("Plots")
local stealConnection = nil
local Steal = {
	AutoStealEnabled = false,
	StealRadius = (tonumber(CONFIG.STEAL_RANGE) or 61),
	StealDuration = 1.3,
	StealDelay = 0.25,
	Data = {},
}
local isStealing = false
local autoStealMode = "73"
stealBarStyle = "PHOTO"
showAutoStealBar = truelocal
autoGrabSetDelayRadius = 9
local autoGrabStopTime = 0.949
local autoGrabStopEnabled = true
local function applyStealStopPercent(mode)
	local s = tostring(mode or "73"):gsub("%%", ""):gsub("%s", "")
	local pct = tonumber(s) or 73
	if pct < 50 then
		pct = 50
	end
	if pct > 99 then
		pct = 99
	end
	autoStealMode = tostring(math.floor(pct + 0.5))
	local dur = tonumber(Steal and Steal.StealDuration) or 1.3
	autoGrabStopTime = dur * (pct / 100)
	autoGrabStopEnabled = true
end
applyStealStopPercent(autoStealMode)
local _stealRunId = 0
local _stealLockUntil = 0
local function isMyPlotByName(plotName)
	local plots = workspace:FindFirstChild("Plots")
	if not plots then
		return false
	end
	local plot = plots:FindFirstChild(plotName)
	if not plot then
		return false
	end
	local sign = plot:FindFirstChild("PlotSign")
	if sign then
		local yb = sign:FindFirstChild("YourBase")
		if yb and yb:IsA("BillboardGui") then
			return yb.Enabled == true
		end
	end
	return false
end
local function findNearestPrompt()
	local char = LP.Character
	if not char then
		return nil, nil
	end
	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then
		return nil, nil
	end
	local plots = workspace:FindFirstChild("Plots")
	if not plots then
		return nil, nil
	end
	local nearestPrompt, nearestDist, nearestName = nil, math.huge, nil
	for _, plot in ipairs(plots:GetChildren()) do
		if not isMyPlotByName(plot.Name) then
			local pods = plot:FindFirstChild("AnimalPodiums")
			if pods then
				for _, pod in ipairs(pods:GetChildren()) do
					pcall(function()
						local base = pod:FindFirstChild("Base")
						local spawn = base and base:FindFirstChild("Spawn")
						if spawn then
							local dist = (spawn.Position - root.Position).Magnitude
							if dist < nearestDist and dist <= Steal.StealRadius then
								local att = spawn:FindFirstChild("PromptAttachment")
								if att then
									for _, child in ipairs(att:GetChildren()) do
										if
											child:IsA("ProximityPrompt")
											and child.ActionText
											and child.ActionText:find("Steal")
										then
											nearestPrompt = child
											nearestDist = dist
											nearestName = pod.Name
											break
										end
									end
								end
							end
						end
					end)
				end
			end
		end
	end
	return nearestPrompt, nearestName
end
local function executeSteal(prompt, podName)
	if isStealing then
		return
	end
	if not Steal.Data[prompt] then
		Steal.Data[prompt] = { hold = {}, trigger = {}, ready = true }
		pcall(function()
			if getconnections then
				for _, conn in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
					if conn.Function then
						table.insert(Steal.Data[prompt].hold, conn.Function)
					end
				end
				for _, conn in ipairs(getconnections(prompt.Triggered)) do
					if conn.Function then
						table.insert(Steal.Data[prompt].trigger, conn.Function)
					end
				end
			end
		end)
	end
	local data = Steal.Data[prompt]
	if not data.ready then
		return
	end
	data.ready = false
	isStealing = true
	if updateStealProgress then
		pcall(updateStealProgress, 0, "STEALING")
	end
	if progressFill then
		progressFill.Size = UDim2.new(0, 0, 1, 0)
	end
	if progressPct then
		progressPct.Text = "0%"
	end
	task.spawn(function()
		for _, f in ipairs(data.hold) do
			task.spawn(f)
		end
		local startTime = tick()
		local duration = Steal.StealDuration
		local promptFired = false
		if autoGrabStopEnabled then
			while isStealing and Steal.AutoStealEnabled do
				local elapsed = tick() - startTime
				if elapsed >= autoGrabStopTime then
					break
				end
				local prog = math.clamp(elapsed / duration, 0, 1)
				if updateStealProgress then
					pcall(updateStealProgress, prog, "STEALING")
				end
				if progressFill then
					progressFill.Size = UDim2.new(prog, 0, 1, 0)
				end
				if progressPct then
					progressPct.Text = math.floor(prog * 100) .. "%"
				end
				if not prompt.Parent or not prompt.Parent.Parent then
					break
				end
				local char = LP.Character
				local hrp = char and char:FindFirstChild("HumanoidRootPart")
				if hrp and (hrp.Position - prompt.Parent.Parent.Position).Magnitude > Steal.StealRadius then
					break
				end
				task.wait()
			end
			local stopProgress = math.clamp(autoGrabStopTime / duration, 0, 1)
			if updateStealProgress then
				pcall(updateStealProgress, stopProgress, "STEALING")
			end
			if progressFill then
				progressFill.Size = UDim2.new(stopProgress, 0, 1, 0)
			end
			if progressPct then
				progressPct.Text = math.floor(stopProgress * 100) .. "%"
			end
			local phase2Timeout = math.max(2.99 - autoGrabStopTime - math.max(duration - autoGrabStopTime, 0), 0.05)
			local phase2Start = tick()
			while isStealing and Steal.AutoStealEnabled do
				if tick() - phase2Start >= phase2Timeout then
					if progressFill then
						progressFill.Size = UDim2.new(0, 0, 1, 0)
					end
					if progressPct then
						progressPct.Text = "0%"
					end
					if updateStealProgress then
						pcall(updateStealProgress, 0, "READY")
					end
					data.ready = true
					isStealing = false
					task.wait()
					local newPrompt, newName = findNearestPrompt()
					if newPrompt then
						executeSteal(newPrompt, newName)
					end
					return
				end
				if not prompt.Parent or not prompt.Parent.Parent then
					isStealing = false
					if progressFill then
						progressFill.Size = UDim2.new(0, 0, 1, 0)
					end
					if progressPct then
						progressPct.Text = "0%"
					end
					if updateStealProgress then
						pcall(updateStealProgress, 0, "READY")
					end
					data.ready = true
					return
				end
				local char = LP.Character
				local hrp = char and char:FindFirstChild("HumanoidRootPart")
				if hrp then
					local dist = (hrp.Position - prompt.Parent.Parent.Position).Magnitude
					if dist <= autoGrabSetDelayRadius then
						break
					elseif dist > Steal.StealRadius then
						isStealing = false
						if progressFill then
							progressFill.Size = UDim2.new(0, 0, 1, 0)
						end
						if progressPct then
							progressPct.Text = "0%"
						end
						if updateStealProgress then
							pcall(updateStealProgress, 0, "READY")
						end
						data.ready = true
						return
					end
				end
				task.wait()
			end
			if isStealing and Steal.AutoStealEnabled then
				local fillStart = tick()
				local fillDuration = math.max(duration - autoGrabStopTime, 0.05)
				while true do
					local fp = math.clamp((tick() - fillStart) / fillDuration, 0, 1)
					local total = stopProgress + fp * (1 - stopProgress)
					if updateStealProgress then
						pcall(updateStealProgress, total, "STEALING")
					end
					if progressFill then
						progressFill.Size = UDim2.new(total, 0, 1, 0)
					end
					if progressPct then
						progressPct.Text = math.floor(total * 100) .. "%"
					end
					if fp >= 1 and not promptFired then
						promptFired = true
						pcall(function()
							for _, f in ipairs(data.trigger) do
								task.spawn(f)
							end
							local remote = ReplicatedStorage:FindFirstChild("StealAnimal")
							if remote and podName then
								remote:FireServer(podName)
							end
							if prompt then
								prompt:InputHoldEnd()
								pcall(function()
									prompt:Fire()
								end)
							end
						end)
						break
					end
					task.wait()
				end
			end
		else
			while isStealing and Steal.AutoStealEnabled do
				local elapsed = tick() - startTime
				local progress = math.clamp(elapsed / duration, 0, 1)
				if updateStealProgress then
					pcall(updateStealProgress, progress, "STEALING")
				end
				if progressFill then
					progressFill.Size = UDim2.new(progress, 0, 1, 0)
				end
				if progressPct then
					progressPct.Text = math.floor(progress * 100) .. "%"
				end
				if not prompt.Parent or not prompt.Parent.Parent then
					break
				end
				local char = LP.Character
				local hrp = char and char:FindFirstChild("HumanoidRootPart")
				if hrp and (hrp.Position - prompt.Parent.Parent.Position).Magnitude > Steal.StealRadius then
					break
				end
				if elapsed >= duration and not promptFired then
					promptFired = true
					pcall(function()
						for _, f in ipairs(data.trigger) do
							task.spawn(f)
						end
						local remote = ReplicatedStorage:FindFirstChild("StealAnimal")
						if remote and podName then
							remote:FireServer(podName)
						end
						if prompt then
							pcall(function()
								prompt:Fire()
							end)
						end
					end)
					break
				end
				task.wait()
			end
		end
		if progressFill then
			progressFill.Size = UDim2.new(0, 0, 1, 0)
		end
		if progressPct then
			progressPct.Text = "0%"
		end
		if updateStealProgress then
			pcall(updateStealProgress, 0, "READY")
		end
		data.ready = true
		isStealing = false
	end)
end
function startAutoSteal()
	if stealConnection then
		local connected = false
		pcall(function()
			connected = stealConnection.Connected == true
		end)
		if connected then
			Steal.StealRadius = CONFIG.STEAL_RANGE
			Steal.AutoStealEnabled = true
			CONFIG.AUTO_STEAL_ENABLED = true
			return true
		end
		pcall(function()
			stealConnection:Disconnect()
		end)
		stealConnection = nil
	end
	Steal.StealRadius = CONFIG.STEAL_RANGE
	Steal.AutoStealEnabled = true
	CONFIG.AUTO_STEAL_ENABLED = true
	isStealing = false
	stealConnection = RunService.Heartbeat:Connect(function()
		if not Steal.AutoStealEnabled or isStealing then
			return
		end
		local p, n = findNearestPrompt()
		if p then
			executeSteal(p, n)
		end
	end)
	return true
end
function stopAutoSteal()
	if stealConnection then
		pcall(function()
			stealConnection:Disconnect()
		end)
		stealConnection = nil
	end
	_stealRunId = (_stealRunId or 0) + 1
	isStealing = false
	_stealLockUntil = 0
	Steal.AutoStealEnabled = false
	isStealing = false
	CONFIG.AUTO_STEAL_ENABLED = false
	for _, data in pairs(Steal.Data) do
		if type(data) == "table" then
			data.ready = true
		end
	end
	if updateStealProgress then
		pcall(updateStealProgress, 0, "READY")
	end
	if progressFill then
		progressFill.Size = UDim2.new(0, 0, 1, 0)
	end
	if progressPct then
		progressPct.Text = "0%"
	end
end
medusaDebounce = false
medusaLastUsed = 0
dropActive = false
lastDropTime = 0
lastMoveDir = _V3new(0, 0, 0)
origFOV = nil
fovEnabled = false
fovValue = 70
customFovConn = nil
_anyKeyListening = false
_aimbotConn = nil
_prevAutoRotate = nil
tpBatConn = nil
tpBatPrevAutoRotate = nil
tpBatHitCD = false
TP_BAT_SWING_CD = 0.08
enemySpeedConn = nil
movementLoop = nil
steppedConn = nil
alConn = nil
arConn = nil
infJumpConn = nil
stretchConn = nil
stretchFovConn = nil
antiLagDescConn = nil
medusaResetConns = {}
dropConnections = {}
enemySpeedLabels = {}
Conns = { autoSteal = nil, batCounter = nil, anchor = {}, progress = nil, autoLeft = nil, autoRight = nil }
keyButtonRefs = {}
progressFill = nil
progressPct = nil
progressStatus = nil
progressTween = nil
pbFrame = nil
speedLabel = nil
modeValLbl = nil
normalBox, carryBox, laggerBox, lagger2Box, radInput, batSpeedBox, uiScaleBox, stealBarScaleBox =
	nil, nil, nil, nil, nil, nil, nil, nil
modeSelectBtn, dropModeBtnRef = nil, nil
autoBatSetVisual, autoLeftSetVisual, autoRightSetVisual, setBatCounterVisual, setMedusaVisual = nil, nil, nil, nil, nil
setAntiRagVisual, setUnwalkVisual, setAntiLagVisual, setLockUIVisual, setInstaGrab = nil, nil, nil, nil, nil
infJumpSetVisual = nil
infJumpModeBtn = nil
autoStealModeBtn = nil
setAntiDieVisual = nil
setAntiBatVisual = nil
setAntiFlingVisual = nil
setESPVIsual = nil
setESPLineVisual = nil
mobSetAutoBat, mobSetAutoLeft, mobSetAutoRight, mobSetDropBR, mobSetTpDown, mobSetCarry, mobSetLagger1, mobSetLagger2, mobSetBatV2, mobSetBatTP, mobSetBatAimbot =
	nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil
autoCarryEnabled = false
autoCarryMode = "On Pick Up"
miniBtn, main, gui = nil, nil, nil
MobilePanel = nil
showGui = nil
hideGui = nil
mainUIScale = nil
animSelectorLabel = nil
pbScale = nil
tabButtons = nil
colorSelectorLabel = nil
GAMEPAD_KEYS = {
	[Enum.KeyCode.ButtonA] = true,
	[Enum.KeyCode.ButtonB] = true,
	[Enum.KeyCode.ButtonX] = true,
	[Enum.KeyCode.ButtonY] = true,
	[Enum.KeyCode.ButtonL1] = true,
	[Enum.KeyCode.ButtonR1] = true,
	[Enum.KeyCode.ButtonL2] = true,
	[Enum.KeyCode.ButtonR2] = true,
	[Enum.KeyCode.ButtonL3] = true,
	[Enum.KeyCode.ButtonR3] = true,
	[Enum.KeyCode.ButtonStart] = true,
	[Enum.KeyCode.ButtonSelect] = true,
	[Enum.KeyCode.DPadUp] = true,
	[Enum.KeyCode.DPadDown] = true,
	[Enum.KeyCode.DPadLeft] = true,
	[Enum.KeyCode.DPadRight] = true,
}
MOVE_KEYS = {
	[Enum.KeyCode.W] = true,
	[Enum.KeyCode.A] = true,
	[Enum.KeyCode.S] = true,
	[Enum.KeyCode.D] = true,
	[Enum.KeyCode.Up] = true,
	[Enum.KeyCode.Left] = true,
	[Enum.KeyCode.Down] = true,
	[Enum.KeyCode.Right] = true,
}
BAT_COUNTER_SLAP_LIST = {
	"Bat",
	"Slap",
	"Iron Slap",
	"Gold Slap",
	"Diamond Slap",
	"Emerald Slap",
	"Ruby Slap",
	"Dark Matter Slap",
	"Flame Slap",
	"Nuclear Slap",
	"Galaxy Slap",
	"Glitched Slap",
}
AP = {
	L1 = _V3new(-476.48, -6.28, 92.73),
	L2 = _V3new(-483.12, -4.95, 94.80),
	L_FACE = _V3new(-482.25, -4.96, 92.09),
	R1 = _V3new(-476.16, -6.52, 25.62),
	R2 = _V3new(-483.06, -5.03, 25.48),
	R_FACE = _V3new(-482.06, -6.93, 35.47),
}
function isGamepadInput(inp)
	return inp and inp.UserInputType and inp.UserInputType.Name:match("^Gamepad") ~= nil
end
function isBindableInput(inp)
	if not inp or inp.KeyCode == Enum.KeyCode.Unknown then
		return false
	end
	if inp.UserInputType == Enum.UserInputType.Keyboard then
		return true
	end
	return isGamepadInput(inp) and GAMEPAD_KEYS[inp.KeyCode] == true
end
function kbMatch(entry, kc)
	return kc and (kc == entry.kb or (entry.gp and kc == entry.gp))
end
function updateStealProgress(value, state)
	value = _clamp(tonumber(value) or 0, 0, 1)
	state = state or (value > 0 and "STEALING" or "READY")
	if progressTween then
		pcall(function()
			progressTween:Cancel()
		end)
		progressTween = nil
	end
	if progressFill then
		progressFill.Position = UDim2.new(0, 0, 0, 0)
		progressTween = TS:Create(
			progressFill,
			TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
			{ Size = UDim2.new(value, 0, 1, 0) }
		)
		progressTween:Play()
		local grad = progressFill:FindFirstChild("FillGrad")
		if grad then
			if value > 0 then
				grad.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0.00, Color3.fromRGB(75, 78, 86)),
					ColorSequenceKeypoint.new(0.40, Color3.fromRGB(50, 53, 60)),
					ColorSequenceKeypoint.new(0.75, Color3.fromRGB(95, 100, 110)),
					ColorSequenceKeypoint.new(1.00, Color3.fromRGB(160, 165, 175)),
				})
			else
				grad.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0.00, Color3.fromRGB(70, 74, 82)),
					ColorSequenceKeypoint.new(1.00, Color3.fromRGB(70, 74, 82)),
				})
			end
		end
	end
	if progressPct then
		local pct = _floor(value * 100 + 0.5)
		progressPct.Text = "AUTO STEAL " .. tostring(pct) .. "%"
		if value > 0.28 then
			progressPct.TextColor3 = Color3.fromRGB(245, 245, 250)
		else
			progressPct.TextColor3 = Color3.fromRGB(25, 25, 30)
		end
	end
	if progressStatus then
		progressStatus.Text = state
	end
end
function resetProgressBar()
	updateStealProgress(0, "READY")
end
local function doTpDown()
	pcall(function()
		local char = LP.Character
		if not char then
			return
		end
		local root = char:FindFirstChild("HumanoidRootPart")
		if not root then
			return
		end
		local _, yaw = root.CFrame:ToEulerAnglesYXZ()
		if _G.__ZeyHubbMirrorTPEnabled ~= false then
			yaw = yaw + math.pi
		end
		root.CFrame = _CFnew(root.Position.X, -7, root.Position.Z) * CFrame.Angles(0, yaw, 0)
		root.AssemblyLinearVelocity = _V3zero
		root.AssemblyAngularVelocity = _V3zero
	end)
end
_G._VynxRunTPDown = doTpDown
_G._VynxTPDownIsAutoOn = function()
	return false
end
do
	local old = rawget(_G, "__RivalHubAutoCarryStop")
	if type(old) == "function" then
		pcall(old)
	end
	_G._VynxAutoSpeedRange = tonumber(_G._VynxAutoSpeedRange) or 12
	local state = { active = false, previous = nil, graceUntil = 0, conn = nil }
	local soft = { spots = {}, nextScan = 0, latched = false, held = false, armed = true }
	local function getFamily()
		if laggerToggled or laggerCarryToggled then
			return "lagger"
		end
		return "normal"
	end
	local function getCarry()
		return (speedMode == true) or (laggerCarryToggled == true)
	end
	local function setFamilyCarry(family, carry)
		carry = carry == true
		if family == "lagger" then
			laggerCarryToggled = carry
			laggerToggled = not carry
			speedMode = false
		else
			laggerToggled = false
			laggerCarryToggled = false
			speedMode = carry
		end
	end
	local function refresh()
		if refreshSpeedModeLabel then
			pcall(refreshSpeedModeLabel)
		end
		if mobSetCarry then
			pcall(mobSetCarry, speedMode == true)
		end
		if mobSetLagger1 then
			pcall(mobSetLagger1, laggerToggled == true)
		end
		if mobSetLagger2 then
			pcall(mobSetLagger2, laggerCarryToggled == true)
		end
		if _G.__RivalHubApplySpeedNow then
			pcall(_G.__RivalHubApplySpeedNow)
		end
	end
	local function isWeaponName(value)
		local n = tostring(value or ""):lower()
		return n:find("bat") or n:find("slap") or n:find("medusa") or n:find("head") or n:find("stone")
	end
	local function isCarrying(character)
		if not character then
			return false
		end
		if
			LP:GetAttribute("Stealing") == true
			or LP:GetAttribute("AntiKick") == true
			or character:GetAttribute("Stealing") == true
		then
			return true
		end
		for _, entry in ipairs({ "Carrying", "IsCarrying", "Grabbed", "Holding", "StealHold", "HasGrab" }) do
			local inst = character:FindFirstChild(entry, true)
			if
				inst
				and (
					(inst:IsA("BoolValue") and inst.Value)
					or (inst:IsA("ObjectValue") and inst.Value)
					or (inst:IsA("StringValue") and inst.Value ~= "")
				)
			then
				return true
			end
		end
		for _, child in ipairs(character:GetChildren()) do
			local n = child.Name:lower()
			if child:IsA("Tool") and not isWeaponName(n) then
				return true
			end
			local bp = child:IsA("Model") and child:FindFirstChildWhichIsA("BasePart", true)
			local hit
			if bp then
				hit = n:find("brainrot")
					or n:find("animal")
					or n:find("carry")
					or n:find("grab")
					or n:find("steal")
					or n:find("hold")
			else
				hit = bp
			end
			if hit then
				return true
			end
		end
		return false
	end
	local function enable()
		if state.active then
			state.graceUntil = tick() + 0.75
			return
		end
		state.previous = { family = getFamily(), carry = getCarry() }
		state.active = true
		state.graceUntil = tick() + 0.75
		setFamilyCarry(getFamily(), true)
		refresh()
	end
	local function restore()
		if not state.active then
			return
		end
		local previous = state.previous
		state.active = false
		state.previous = nil
		if previous then
			setFamilyCarry(previous.family, previous.carry)
		end
		refresh()
	end
	local function softEnable()
		if not state.active then
			state.previous = { family = getFamily(), carry = getCarry() }
			state.active = true
		end
		state.graceUntil = tick() + 0.75
		setFamilyCarry(getFamily(), true)
		refresh()
	end
	local function scanSpots()
		local spots = {}
		local plots = workspace:FindFirstChild("Plots")
		if not plots then
			soft.spots = spots
			return
		end
		for _, child in ipairs(plots:GetChildren()) do
			local sign = child:FindFirstChild("PlotSign")
			sign = sign and sign:FindFirstChild("YourBase")
			if not (sign and sign:IsA("BillboardGui") and sign.Enabled == true) then
				local pods = child:FindFirstChild("AnimalPodiums")
				if pods then
					for _, pod in ipairs(pods:GetChildren()) do
						local base = pod:FindFirstChild("Base")
						base = base and base:FindFirstChild("Spawn")
						if base then
							spots[#spots + 1] = base.Position
						end
					end
				end
			end
		end
		soft.spots = spots
	end
	local function nearStealSpot(character)
		local root = character and character:FindFirstChild("HumanoidRootPart")
		if not root then
			return false
		end
		local range = tonumber(_G._VynxAutoSpeedRange) or 15
		local target = _G._VantaStealTargetPos or _G._RaVeStealTargetPos
		if typeof(target) == "Vector3" and (root.Position - target).Magnitude <= range then
			return true
		end
		local now = tick()
		if soft.nextScan <= now then
			soft.nextScan = now + 0.5
			scanSpots()
		end
		for _, spot in ipairs(soft.spots) do
			if (root.Position - spot).Magnitude <= range then
				return true
			end
		end
		return false
	end
	local function startAutoCarry()
		if state.conn then
			state.conn:Disconnect()
		end
		state.conn = RunService.RenderStepped:Connect(function()
			if not autoCarryEnabled then
				restore()
				return
			end
			local character = LP.Character
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			if not character or not humanoid or humanoid.Health <= 0 then
				restore()
				return
			end
			if autoCarryMode == "Soft Steal" then
				local near = nearStealSpot(character)
				local carrying = isCarrying(character)
				local away = not near
				if away then
					soft.armed = true
				end
				if away or getCarry() ~= true then
					soft.latched = false
				end
				if near and soft.armed and not soft.latched then
					soft.latched = true
					soft.held = false
					softEnable()
				end
				if state.active then
					if carrying then
						soft.held = true
						state.graceUntil = tick() + 0.75
					elseif soft.held then
						soft.held = false
						soft.latched = false
						soft.armed = false
						restore()
					else
						local away2 = not near
						if away2 then
							away2 = tick() > state.graceUntil
						end
						if away2 then
							soft.latched = false
							restore()
						end
					end
				end
				return
			end
			if isCarrying(character) then
				enable()
			elseif state.active then
				restore()
			end
		end)
	end
	local function stopAutoCarry()
		if state.conn then
			state.conn:Disconnect()
			state.conn = nil
		end
		soft.latched = false
		soft.held = false
		soft.armed = true
		restore()
	end
	local charConn = LP.CharacterAdded:Connect(function()
		soft.latched = false
		soft.held = false
		soft.armed = true
	end)
	_G.__RivalHubAutoCarryStop = function()
		stopAutoCarry()
		pcall(function()
			charConn:Disconnect()
		end)
	end
	_G.__RivalHubAutoCarryRestore = restore
	startAutoCarry()
end
local AntiRagdollV1 = {}
AntiRagdollV1.__index = AntiRagdollV1
local BOOST_SPEED = 400
local AR_DEFAULT_SPEED = 16
local stateV1 = { active = false, isBoosting = false, cachedChar = nil, ragdollConnections = {} }
local function disconnectAllV1()
	for _, conn in ipairs(stateV1.ragdollConnections) do
		pcall(function()
			conn:Disconnect()
		end)
	end
	stateV1.ragdollConnections = {}
end
local function cacheCharacterV1()
	local char = LP.Character
	if not char then
		return false
	end
	local hum = char:FindFirstChildOfClass("Humanoid")
	local root = char:FindFirstChild("HumanoidRootPart")
	if not hum or not root then
		return false
	end
	stateV1.cachedChar = { character = char, humanoid = hum, root = root }
	return true
end
local function isRagdolledV1()
	if not stateV1.cachedChar or not stateV1.cachedChar.humanoid then
		return false
	end
	local hum = stateV1.cachedChar.humanoid
	local st = hum:GetState()
	local ragdollStates = {
		[Enum.HumanoidStateType.Physics] = true,
		[Enum.HumanoidStateType.Ragdoll] = true,
		[Enum.HumanoidStateType.FallingDown] = true,
	}
	return ragdollStates[st] or false
end
local function forceExitRagdollV1()
	if not stateV1.cachedChar or not stateV1.cachedChar.humanoid or not stateV1.cachedChar.root then
		return
	end
	local hum = stateV1.cachedChar.humanoid
	local root = stateV1.cachedChar.root
	pcall(function()
		LP:SetAttribute("RagdollEndTime", workspace:GetServerTimeNow())
	end)
	for _, descendant in ipairs(stateV1.cachedChar.character:GetDescendants()) do
		if
			descendant:IsA("BallSocketConstraint")
			or (descendant:IsA("Attachment") and descendant.Name:find("RagdollAttachment"))
		then
			descendant:Destroy()
		end
	end
	if not stateV1.isBoosting then
		stateV1.isBoosting = true
		hum.WalkSpeed = BOOST_SPEED
	end
	if hum.Health > 0 then
		hum:ChangeState(Enum.HumanoidStateType.Running)
	end
	root.Anchored = false
end
local function heartbeatLoopV1()
	while stateV1.active do
		task.wait(0.05)
		local ok, err = pcall(function()
			local current = LP.Character
			if not current then
				return
			end
			if
				not stateV1.cachedChar
				or stateV1.cachedChar.character ~= current
				or not stateV1.cachedChar.character.Parent
				or not stateV1.cachedChar.humanoid
				or not stateV1.cachedChar.humanoid.Parent
				or not stateV1.cachedChar.root
				or not stateV1.cachedChar.root.Parent
			then
				stateV1.isBoosting = false
				if not cacheCharacterV1() then
					return
				end
			end
			local hum = stateV1.cachedChar and stateV1.cachedChar.humanoid
			if not hum or hum.Health <= 0 then
				return
			end
			if isRagdolledV1() then
				forceExitRagdollV1()
			elseif stateV1.isBoosting then
				stateV1.isBoosting = false
				if hum and hum.Parent then
					pcall(function()
						hum.WalkSpeed = AR_DEFAULT_SPEED
					end)
				end
			end
		end)
		if not ok then
			warn("[AntiRagdollV1] boucle récupérée après erreur: " .. tostring(err))
		end
	end
end
function AntiRagdollV1.start()
	if stateV1.active then
		if
			not stateV1.cachedChar
			or stateV1.cachedChar.character ~= LP.Character
			or not stateV1.cachedChar.humanoid
			or not stateV1.cachedChar.humanoid.Parent
		then
			cacheCharacterV1()
		end
		return
	end
	AntiRagdollV1.stop()
	stateV1.active = true
	stateV1.isBoosting = false
	if not cacheCharacterV1() then
		task.spawn(function()
			local deadline = _tick() + 15
			while stateV1.active and _tick() < deadline do
				if cacheCharacterV1() then
					break
				end
				task.wait(0.1)
			end
		end)
	end
	local camConn = RunService.RenderStepped:Connect(function()
		local cam = workspace.CurrentCamera
		if cam and stateV1.cachedChar and stateV1.cachedChar.humanoid and stateV1.cachedChar.humanoid.Parent then
			cam.CameraSubject = stateV1.cachedChar.humanoid
		end
	end)
	table.insert(stateV1.ragdollConnections, camConn)
	local respawnConn = LP.CharacterAdded:Connect(function()
		stateV1.isBoosting = false
		task.spawn(function()
			local deadline = _tick() + 8
			while stateV1.active and _tick() < deadline do
				if cacheCharacterV1() then
					break
				end
				task.wait(0.1)
			end
		end)
	end)
	table.insert(stateV1.ragdollConnections, respawnConn)
	task.spawn(heartbeatLoopV1)
	print("[AntiRagdollV1] Activado")
end
function AntiRagdollV1.stop()
	stateV1.active = false
	stateV1.isBoosting = false
	pcall(disconnectAllV1)
	if stateV1.isBoosting and stateV1.cachedChar and stateV1.cachedChar.humanoid then
		stateV1.cachedChar.humanoid.WalkSpeed = AR_DEFAULT_SPEED
	end
	stateV1.isBoosting = false
	disconnectAllV1()
	stateV1.cachedChar = nil
	print("[AntiRagdollV1] Desactivado")
end
function AntiRagdollV1.isRunning()
	return stateV1.active
end
local AntiRagdollV2 = { Enabled = false, Connection = nil, ResetCooldown = 0 }
local function startAntiRagdollV2()
	if AntiRagdollV2.Connection and AntiRagdollV2.Enabled then
		return
	end
	if AntiRagdollV2.Connection then
		pcall(function()
			AntiRagdollV2.Connection:Disconnect()
		end)
		AntiRagdollV2.Connection = nil
	end
	AntiRagdollV2.Enabled = true
	AntiRagdollV2.Connection = RunService.Heartbeat:Connect(function()
		if not AntiRagdollV2.Enabled then
			return
		end
		local char = LP.Character
		if not char then
			return
		end
		local hum = char:FindFirstChildOfClass("Humanoid")
		local root = char:FindFirstChild("HumanoidRootPart")
		if not hum or not root then
			return
		end
		if hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead then
			return
		end
		local state = hum:GetState()
		local now = _tick()
		if
			state == Enum.HumanoidStateType.Physics
			or state == Enum.HumanoidStateType.Ragdoll
			or state == Enum.HumanoidStateType.FallingDown
		then
			if now - AntiRagdollV2.ResetCooldown > 0.15 then
				AntiRagdollV2.ResetCooldown = now
				pcall(function()
					if hum:GetState() == Enum.HumanoidStateType.GettingUp then
						return
					end
					if hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead then
						return
					end
					hum:ChangeState(Enum.HumanoidStateType.GettingUp)
					root.Velocity = _V3zero
					root.RotVelocity = _V3zero
					root.AssemblyLinearVelocity = _V3zero
					root.AssemblyAngularVelocity = _V3zero
					for _, obj in ipairs(char:GetDescendants()) do
						if obj:IsA("Motor6D") then
							obj.Enabled = true
						end
						if obj:IsA("Constraint") then
							obj.Enabled = true
						end
					end
					workspace.CurrentCamera.CameraSubject = hum
					local PM = LP.PlayerScripts:FindFirstChild("PlayerModule")
					if PM then
						local CM = require(PM:FindFirstChild("ControlModule"))
						if CM then
							CM:Enable()
						end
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
function setAntiRagdollMode(mode)
	if AntiRagdollV1.isRunning() then
		AntiRagdollV1.stop()
	end
	if AntiRagdollV2.Enabled then
		stopAntiRagdollV2()
	end
	antiRagdollMode = mode
	if mode == "v1" then
		AntiRagdollV1.start()
	elseif mode == "v2" then
		startAntiRagdollV2()
	end
	if _G.updateAntiRagdollUI then
		_G.updateAntiRagdollUI(mode)
	end
	saveAllSettings()
end
_antiDieEnabled = false
_antiDieStopped = false
_antiDieSources = { toggle = false, autobat = false, float = false }
_antiDie = {
	enabled = false,
	loop = nil,
	healthConn = nil,
	charConn = nil,
	lastHealTime = 0,
	invincibleUntil = 0,
	config = {
		healthThreshold = 50,
		invincibilityFrames = 0.75,
		fallDamageProtection = false,
		ragdollProtection = true,
		autoRevive = true,
	},
}
function _antiDie.SuperHeal(hum)
	if not hum or not hum.Parent then
		return
	end
	local maxHealth = hum.MaxHealth or 100
	if maxHealth <= 0 or maxHealth == math.huge then
		maxHealth = 100
	end
	pcall(function()
		hum.Health = maxHealth
		if hum.MaxHealth < maxHealth then
			hum.MaxHealth = maxHealth
		end
	end)
	_antiDie.invincibleUntil = _tick() + _antiDie.config.invincibilityFrames
	_antiDie.lastHealTime = _tick()
	pcall(function()
		local char = hum.Parent
		if not char then
			return
		end
		for _, child in ipairs(char:GetChildren()) do
			if child:IsA("NumberValue") then
				local name = child.Name:lower()
				if name:find("health") or name:find("hp") or name:find("life") then
					child.Value = maxHealth
				end
			end
			if child:IsA("BoolValue") and child.Name:lower():find("dead") then
				child.Value = false
			end
		end
	end)
end
function _antiDie.PreventDamage(root, hum)
	if not hum then
		return
	end
	if hum.Health < (hum.MaxHealth or 100) then
		_antiDie.SuperHeal(hum)
	end
	if _tick() < _antiDie.invincibleUntil then
		if hum.Health < (hum.MaxHealth or 100) then
			hum.Health = hum.MaxHealth or 100
		end
	end
	if _antiDie.config.ragdollProtection then
		local state = hum:GetState()
		if
			state == Enum.HumanoidStateType.Physics
			or state == Enum.HumanoidStateType.Ragdoll
			or state == Enum.HumanoidStateType.FallingDown
			or state == Enum.HumanoidStateType.Dead
		then
			pcall(function()
				hum:ChangeState(Enum.HumanoidStateType.GettingUp)
				hum:ChangeState(Enum.HumanoidStateType.Running)
			end)
			_antiDie.SuperHeal(hum)
			if root then
				pcall(function()
					root.AssemblyAngularVelocity = Vector3.zero
				end)
			end
		end
	end
	if hum.Health <= 0 then
		_antiDie.SuperHeal(hum)
		pcall(function()
			hum:ChangeState(Enum.HumanoidStateType.GettingUp)
			hum:ChangeState(Enum.HumanoidStateType.Running)
		end)
		if root then
			pcall(function()
				root.CFrame = CFrame.new(root.Position + Vector3.new(0, 2, 0))
				root.AssemblyLinearVelocity = Vector3.zero
			end)
		end
	end
end
function _antiDie.AutoRevive()
	if not _antiDie.config.autoRevive then
		return
	end
	local char = LP.Character
	if not char then
		return
	end
	local hum = char:FindFirstChildOfClass("Humanoid")
	local root = char:FindFirstChild("HumanoidRootPart")
	if not hum then
		return
	end
	if hum.Health <= 0 then
		_antiDie.SuperHeal(hum)
		pcall(function()
			hum:ChangeState(Enum.HumanoidStateType.GettingUp)
			hum:ChangeState(Enum.HumanoidStateType.Running)
		end)
		if root then
			pcall(function()
				root.CFrame = CFrame.new(root.Position + Vector3.new(0, 3, 0))
				root.AssemblyLinearVelocity = Vector3.zero
			end)
		end
	end
end
function _antiDie.AttachHealth(char)
	if _antiDie.healthConn then
		_antiDie.healthConn:Disconnect()
		_antiDie.healthConn = nil
	end
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not hum then
		hum = char and char:WaitForChild("Humanoid", 3)
	end
	if not hum then
		return
	end
	_antiDie.healthConn = hum:GetPropertyChangedSignal("Health"):Connect(function()
		if not _antiDie.enabled then
			return
		end
		if hum.Health < (hum.MaxHealth or 100) then
			_antiDie.SuperHeal(hum)
		end
		if hum.Health <= 0 then
			_antiDie.AutoRevive()
		end
	end)
	if hum.Health < (hum.MaxHealth or 100) then
		_antiDie.SuperHeal(hum)
	end
end
function _antiDie.StartEngine()
	if _antiDie.enabled and _antiDie.loop then
		return
	end
	_antiDie.enabled = true
	_antiDieEnabled = true
	antiDieEnabled = true
	if _antiDie.loop then
		_antiDie.loop:Disconnect()
		_antiDie.loop = nil
	end
	if _antiDie.healthConn then
		_antiDie.healthConn:Disconnect()
		_antiDie.healthConn = nil
	end
	_antiDie.loop = RunService.Heartbeat:Connect(function()
		if not _antiDie.enabled then
			return
		end
		local char = LP.Character
		if not char then
			return
		end
		local hum = char:FindFirstChildOfClass("Humanoid")
		local root = char:FindFirstChild("HumanoidRootPart")
		if not hum then
			return
		end
		if hum.Health <= 0 then
			_antiDie.AutoRevive()
		elseif hum.Health <= _antiDie.config.healthThreshold then
			_antiDie.SuperHeal(hum)
		elseif hum.Health < (hum.MaxHealth or 100) then
			_antiDie.SuperHeal(hum)
		end
		_antiDie.PreventDamage(root, hum)
	end)
	if LP.Character then
		_antiDie.AttachHealth(LP.Character)
	end
	if _antiDie.charConn then
		_antiDie.charConn:Disconnect()
		_antiDie.charConn = nil
	end
	_antiDie.charConn = LP.CharacterAdded:Connect(function(char)
		if not _antiDie.enabled then
			return
		end
		task.wait(0.05)
		_antiDie.AttachHealth(char)
		local hum = char:FindFirstChildOfClass("Humanoid")
		if hum then
			_antiDie.SuperHeal(hum)
		end
	end)
end
function _antiDie.StopEngine()
	_antiDie.enabled = false
	_antiDieEnabled = false
	antiDieEnabled = false
	if _antiDie.loop then
		_antiDie.loop:Disconnect()
		_antiDie.loop = nil
	end
	if _antiDie.healthConn then
		_antiDie.healthConn:Disconnect()
		_antiDie.healthConn = nil
	end
	if _antiDie.charConn then
		_antiDie.charConn:Disconnect()
		_antiDie.charConn = nil
	end
	pcall(function()
		local char = LP.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not hum then
			return
		end
		hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
		hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
		hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
		hum.BreakJointsOnDeath = true
		if hum.MaxHealth == math.huge or hum.MaxHealth <= 0 then
			hum.MaxHealth = 100
			hum.Health = math.min(hum.Health, 100)
		end
	end)
end
function _antiDieSetEnabled(enabled)
	enabled = enabled == true
	if enabled == _antiDieEnabled then
		return
	end
	if enabled then
		_antiDie.StartEngine()
	else
		_antiDie.StopEngine()
	end
end
function _antiDieRefresh()
	if _antiDieStopped then
		return
	end
	local manual = _antiDieSources.toggle
	_antiDieSetEnabled(manual or _antiDieSources.autobat or _antiDieSources.float)
end
_G.__CrystalAntiDieSource = function(source, enabled)
	if _antiDieStopped or _antiDieSources[source] == nil then
		return
	end
	_antiDieSources[source] = enabled == true
	_antiDieRefresh()
end
_G.__CrystalAntiDieSet = function(enabled)
	_G.__CrystalAntiDieSource("autobat", enabled)
end
_G.__CrystalAntiDieIsEnabled = function()
	return _antiDieEnabled
end
_G.__CrystalAntiDieStop = function()
	_antiDieStopped = true
	_antiDieSources.toggle = false
	_antiDieSources.autobat = false
	_antiDieSetEnabled(false)
end
function activateOnCharacter(char)
	if not _antiDieEnabled then
		return
	end
	_antiDie.AttachHealth(char)
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum then
		_antiDie.SuperHeal(hum)
	end
end
AntiDieModule = {
	enabled = false,
	start = function()
		AntiDieModule.enabled = true
		antiDieEnabled = true
		_antiDieStopped = false
		_G.__CrystalAntiDieSource("toggle", true)
	end,
	stop = function()
		AntiDieModule.enabled = false
		antiDieEnabled = false
		_G.__CrystalAntiDieSource("toggle", false)
	end,
}
_G.AntiDie = AntiDieModule
local AntiBat = { Connection = nil }
local ANTIBAT_RANGE = 4000
function stopAntiBat()
	antiBatEnabled = false
	if AntiBat.Connection then
		AntiBat.Connection:Disconnect()
		AntiBat.Connection = nil
	end
end
function startAntiBat()
	stopAntiBat()
	antiBatEnabled = true
	AntiBat.Connection = RunService.Heartbeat:Connect(function()
		if not antiBatEnabled then
			return
		end
		local character = LP.Character
		if not character then
			return
		end
		local hrp = character:FindFirstChild("HumanoidRootPart")
		if not hrp then
			return
		end
		local v = hrp.Velocity
		hrp.Velocity =
			Vector3.new(math.random(-ANTIBAT_RANGE, ANTIBAT_RANGE), v.Y, math.random(-ANTIBAT_RANGE, ANTIBAT_RANGE))
		RunService.RenderStepped:Wait()
		if hrp and hrp.Parent then
			hrp.Velocity = v
		end
	end)
end
LP.CharacterAdded:Connect(function()
	task.wait(0.3)
	if antiBatEnabled then
		startAntiBat()
	end
end)
setAntiFlingVisual = nil
local _antiFlingState = { connection = nil, threshold = 80, spinThreshold = 40 }
local _ANTI_FLING_DRIVE_GRACE = 0.3
local function _afHubSpeedLive()
	local live = _G.__RivalHubLiveSpeed
	if type(live) ~= "table" then
		return false
	end
	local stamp, speed = tonumber(live.t), tonumber(live.v)
	if not stamp or not speed or speed <= 0 then
		return false
	end
	return (os.clock() - stamp) <= _ANTI_FLING_DRIVE_GRACE
end
local function _afOwnMoverActive()
	if autoBatEnabled then
		return true
	end
	if autoLeftEnabled or autoRightEnabled then
		return true
	end
	return false
end
function startAntiFling()
	if _antiFlingState.connection then
		return
	end
	antiFlingEnabled = true
	_antiFlingState.connection = RunService.Heartbeat:Connect(function()
		if not antiFlingEnabled then
			return
		end
		local character = LP.Character
		if not character then
			return
		end
		local root = character:FindFirstChild("HumanoidRootPart")
		if not root then
			return
		end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if humanoid and (humanoid.Health <= 0 or humanoid.SeatPart) then
			return
		end
		if dropActive or _G.IsDropping then
			return
		end
		if _afOwnMoverActive() then
			return
		end
		if _afHubSpeedLive() then
			return
		end
		local velocity = root.AssemblyLinearVelocity
		local flat = Vector3.new(velocity.X, 0, velocity.Z)
		if flat.Magnitude > _antiFlingState.threshold then
			pcall(function()
				root.AssemblyLinearVelocity = Vector3.new(0, velocity.Y, 0)
				root.AssemblyAngularVelocity = Vector3.zero
			end)
			return
		end
		if root.AssemblyAngularVelocity.Magnitude > _antiFlingState.spinThreshold then
			pcall(function()
				root.AssemblyAngularVelocity = Vector3.zero
			end)
		end
	end)
end
function stopAntiFling()
	antiFlingEnabled = false
	if _antiFlingState.connection then
		_antiFlingState.connection:Disconnect()
		_antiFlingState.connection = nil
	end
end
LP.CharacterAdded:Connect(function()
	task.wait(0.3)
	if antiFlingEnabled then
		startAntiFling()
	end
end)
local espEnabled = espEnabled or false
local espActivePlayers = {}
local espLoopConn = nil
local Camera = workspace.CurrentCamera
local GUI2_ESP_COLOR = Color3.fromRGB(174, 176, 179)
local GUI2_ESP_TEXT_STROKE = Color3.fromRGB(48, 16, 92)
local function getESPThemeColors(accent)
	local c = ESP_BLUE
	return c, c
end
local function createESP()
	local currentFill, currentLine = getESPThemeColors()
	local esp = { Tracer = Drawing and Drawing.new("Line") or nil, Highlight = Instance.new("Highlight"), Lines = {} }
	if esp.Tracer then
		esp.Tracer.Color = currentLine
		esp.Tracer.Thickness = 3
		esp.Tracer.Transparency = 1
		esp.Tracer.ZIndex = 2
	end
	esp.Highlight.Name = "RivalHubESP_Highlight"
	esp.Highlight.FillColor = currentFill
	esp.Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
	esp.Highlight.FillTransparency = 0.55
	esp.Highlight.OutlineTransparency = 0
	esp.Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	local parentGui
	local ok, robGui = pcall(function()
		return game:GetService("CoreGui"):FindFirstChild("RobloxGui")
	end)
	if ok and robGui then
		parentGui = robGui
	else
		parentGui = LP:FindFirstChildOfClass("PlayerGui")
	end
	if not parentGui then
		parentGui = game:GetService("CoreGui")
	end
	pcall(function()
		esp.Highlight.Parent = parentGui
	end)
	local avatarBillboard = Instance.new("BillboardGui")
	avatarBillboard.Name = "RivalHubESP_Avatar"
	avatarBillboard.Size = UDim2.fromOffset(36, 36)
	avatarBillboard.StudsOffset = Vector3.new(0, 3.1, 0)
	avatarBillboard.AlwaysOnTop = true
	avatarBillboard.LightInfluence = 0
	avatarBillboard.MaxDistance = 500
	avatarBillboard.ResetOnSpawn = false
	local avatarPlayerGui = LP:FindFirstChildOfClass("PlayerGui") or LP:WaitForChild("PlayerGui", 5)
	avatarBillboard.Parent = avatarPlayerGui or parentGui
	local avatarImage = Instance.new("ImageLabel")
	avatarImage.Name = "Avatar"
	avatarImage.Size = UDim2.new(1, 0, 1, 0)
	avatarImage.BackgroundColor3 = Color3.fromRGB(12, 24, 48)
	avatarImage.BackgroundTransparency = 0.08
	avatarImage.BorderSizePixel = 0
	avatarImage.ScaleType = Enum.ScaleType.Crop
	avatarImage.Parent = avatarBillboard
	local avatarCorner = Instance.new("UICorner")
	avatarCorner.CornerRadius = UDim.new(1, 0)
	avatarCorner.Parent = avatarImage
	local avatarOutline = Instance.new("UIStroke")
	avatarOutline.Color = Color3.fromRGB(205, 210, 220)
	avatarOutline.Thickness = 2.5
	avatarOutline.Transparency = 0.05
	avatarOutline.Parent = avatarImage
	if Drawing then
		for i = 1, 14 do
			local line = Drawing.new("Line")
			line.Color = currentLine
			line.Thickness = 2
			line.Transparency = 1
			line.ZIndex = 3
			table.insert(esp.Lines, line)
		end
	end
	esp.NameTag = avatarBillboard
	esp.AvatarImage = avatarImage
	esp.NameOutline = avatarOutline
	return esp
end
_G.__RivalHubRefreshESPTheme = function(accent, outlineColor)
	local fillColor, lineColor = getESPThemeColors(accent)
	for _, data in pairs(espActivePlayers) do
		if type(data) == "table" and data.esp then
			local esp = data.esp
			if esp.Tracer then
				pcall(function()
					esp.Tracer.Color = lineColor
				end)
			end
			if esp.Highlight then
				esp.Highlight.FillColor = fillColor
				esp.Highlight.OutlineColor = lineColor
			end
			if esp.NameLabel then
				esp.NameLabel.TextColor3 = lineColor
				esp.NameLabel.TextStrokeColor3 = lineColor
			end
			if esp.NameOutline then
				esp.NameOutline.Color = lineColor
			end
			for _, line in ipairs(esp.Lines or {}) do
				pcall(function()
					line.Color = lineColor
				end)
			end
		end
	end
end
local function removeESP(plr)
	local data = espActivePlayers[plr]
	if data then
		if data.esp.Tracer then
			pcall(function()
				data.esp.Tracer:Remove()
			end)
		end
		if data.esp.Highlight then
			pcall(function()
				data.esp.Highlight:Destroy()
			end)
		end
		if data.esp.NameTag then
			pcall(function()
				data.esp.NameTag:Destroy()
			end)
		end
		for _, line in ipairs(data.esp.Lines) do
			pcall(function()
				line:Remove()
			end)
		end
		espActivePlayers[plr] = nil
	end
end
local function updateESP(plr, esp)
	if not espEnabled then
		if esp.Tracer then
			esp.Tracer.Visible = false
		end
		esp.Highlight.Enabled = false
		for _, line in ipairs(esp.Lines) do
			line.Visible = false
		end
		if esp.NameTag then
			esp.NameTag.Enabled = false
		end
		return
	end
	local character = plr.Character
	local hum = character and character:FindFirstChildOfClass("Humanoid")
	local trackPart = character
		and (
			character:FindFirstChild("HumanoidRootPart")
			or character.PrimaryPart
			or character:FindFirstChild("UpperTorso")
			or character:FindFirstChild("Torso")
			or character:FindFirstChild("Head")
		)
	if character and trackPart and (not hum or hum.Health > 0) then
		esp.Highlight.Adornee = character
		esp.Highlight.Enabled = espEnabled
		if esp.Tracer then
			esp.Tracer.Visible = false
		end
		for _, line in ipairs(esp.Lines) do
			line.Visible = false
		end
		if esp.NameTag and esp.AvatarImage then
			pcall(function()
				local head = character:FindFirstChild("Head")
				esp.NameTag.Adornee = head or trackPart
				esp.NameTag.Enabled = espEnabled and esp.NameTag.Adornee ~= nil
				if
					esp.AvatarImage
					and not esp.AvatarLoaded
					and not esp.AvatarLoading
					and os.clock() >= (esp.AvatarNextTry or 0)
				then
					esp.AvatarLoading = true
					task.spawn(function()
						local ok, thumb = pcall(function()
							return Players:GetUserThumbnailAsync(
								plr.UserId,
								Enum.ThumbnailType.HeadShot,
								Enum.ThumbnailSize.Size100x100
							)
						end)
						if ok and type(thumb) == "string" and esp.AvatarImage and esp.AvatarImage.Parent then
							esp.AvatarImage.Image = thumb
							esp.AvatarLoaded = true
						else
							esp.AvatarNextTry = os.clock() + 10
						end
						esp.AvatarLoading = false
					end)
				end
			end)
		end
	else
		if esp.Tracer then
			esp.Tracer.Visible = false
		end
		esp.Highlight.Enabled = false
		esp.Highlight.Adornee = nil
		for _, line in ipairs(esp.Lines) do
			line.Visible = false
		end
		if esp.NameTag then
			esp.NameTag.Enabled = false
			esp.NameTag.Adornee = nil
		end
	end
end
local function createESPForPlayer(plr)
	if plr == LP then
		return
	end
	if espActivePlayers[plr] and espActivePlayers[plr].esp then
		if espActivePlayers[plr].esp.NameTag then
			pcall(function()
				espActivePlayers[plr].esp.NameTag.Enabled = espEnabled
			end)
		end
		return
	end
	removeESP(plr)
	local esp = createESP()
	espActivePlayers[plr] = { esp = esp }
end
local espJoinConn, espLeaveConn
local function enableESP()
	espEnabled = true
	for plr in pairs(espActivePlayers) do
		if typeof(plr) == "Instance" and plr:IsA("Player") and plr ~= LP then
			removeESP(plr)
		end
	end
	for _, plr in pairs(Players:GetPlayers()) do
		if plr ~= LP then
			task.spawn(function()
				createESPForPlayer(plr)
			end)
		end
	end
	local espAccumulator = 0
	if espLoopConn then
		espLoopConn:Disconnect()
	end
	espLoopConn = RunService.Heartbeat:Connect(function(dt)
		espAccumulator = espAccumulator + (dt or 0)
		if espAccumulator < 0.15 then
			return
		end
		espAccumulator = 0
		for plr, data in pairs(espActivePlayers) do
			if typeof(plr) == "Instance" and plr:IsA("Player") and data and data.esp then
				pcall(function()
					updateESP(plr, data.esp)
				end)
			end
		end
	end)
	espJoinConn = Players.PlayerAdded:Connect(function(plr)
		if not espEnabled or plr == LP then
			return
		end
		task.wait(0.3)
		createESPForPlayer(plr)
	end)
	espLeaveConn = Players.PlayerRemoving:Connect(function(plr)
		removeESP(plr)
	end)
end
local function disableESP()
	espEnabled = false
	if espLoopConn then
		espLoopConn:Disconnect()
		espLoopConn = nil
	end
	if espJoinConn then
		pcall(function()
			espJoinConn:Disconnect()
		end)
		espJoinConn = nil
	end
	if espLeaveConn then
		pcall(function()
			espLeaveConn:Disconnect()
		end)
		espLeaveConn = nil
	end
	for plr in pairs(espActivePlayers) do
		if typeof(plr) == "Instance" and plr:IsA("Player") and plr ~= LP then
			removeESP(plr)
		end
	end
end
do
	local ragdollTimerEnabled = true
	local _ragdollTimerConn = nil
	local _ragdollTimerTag = nil
	local _ragdollTimerLabel = nil
	local _ragdollTimerRoot = nil
	local _ragdollTimerPhase = "idle"
	local _ragdollTimerStart = 0
	local _ragdollTimerLastActive = 0
	local _ragdollTimerReadyUntil = 0
	local _ragdollTimerUsedGameAttribute = false
	local _ragdollTimerDuration = 2.5
	local _ragdollTimerReadyDuration = 1.0
	local _ragdollTimerPosition = "Body"
	local _ragdollTimerMilk = Color3.fromRGB(255, 247, 232)
	local function removeRagdollTimerTag()
		if _ragdollTimerTag then
			pcall(function()
				_ragdollTimerTag:Destroy()
			end)
		end
		_ragdollTimerTag = nil
		_ragdollTimerLabel = nil
		_ragdollTimerRoot = nil
	end
	local function applyRagdollTimerLook()
		if not _ragdollTimerTag or not _ragdollTimerLabel then
			return
		end
		_ragdollTimerTag.Size = UDim2.fromOffset(200, 50)
		_ragdollTimerTag.StudsOffset = Vector3.new(0, 0.4, 0)
		_ragdollTimerLabel.TextSize = 30
	end
	local function makeRagdollTimerTag(root)
		removeRagdollTimerTag()
		local tag = Instance.new("BillboardGui")
		tag.Name = "ZeyHubbRagdollTimerTag"
		tag.Adornee = root
		tag.AlwaysOnTop = true
		tag.Enabled = false
		tag.Parent = root
		local label = Instance.new("TextLabel")
		label.Name = "TimerText"
		label.BackgroundTransparency = 1
		label.Size = UDim2.new(1, 0, 1, 0)
		label.Font = Enum.Font.FredokaOne
		label.TextColor3 = _ragdollTimerMilk
		label.TextStrokeTransparency = 1
		label.Text = ""
		label.Parent = tag
		local stroke = Instance.new("UIStroke")
		stroke.Color = Color3.fromRGB(65, 178, 251)
		stroke.Transparency = 0.35
		stroke.Thickness = 1.2
		stroke.Parent = label
		_ragdollTimerTag = tag
		_ragdollTimerLabel = label
		_ragdollTimerRoot = root
		applyRagdollTimerLook()
	end
	local function isZeyRagdolled(humanoid)
		if not humanoid then
			return false
		end
		local state = humanoid:GetState()
		return state == Enum.HumanoidStateType.Ragdoll
			or state == Enum.HumanoidStateType.FallingDown
			or state == Enum.HumanoidStateType.Physics
			or humanoid.PlatformStand
	end
	local function getZeyGameRagdollTimeLeft()
		local endTime = LP:GetAttribute("RagdollEndTime")
		if type(endTime) ~= "number" then
			return 0
		end
		local ok, left = pcall(function()
			return math.max(endTime - workspace:GetServerTimeNow(), 0)
		end)
		return ok and left or 0
	end
	local function stopRagdollTimer()
		ragdollTimerEnabled = false
		_ragdollTimerPhase = "idle"
		if _ragdollTimerConn then
			pcall(function()
				_ragdollTimerConn:Disconnect()
			end)
			_ragdollTimerConn = nil
		end
		if _ragdollTimerTag then
			_ragdollTimerTag.Enabled = false
		end
	end
	local function startRagdollTimer()
		ragdollTimerEnabled = true
		if _ragdollTimerConn then
			pcall(function()
				_ragdollTimerConn:Disconnect()
			end)
			_ragdollTimerConn = nil
		end
		_ragdollTimerPhase = "idle"
		_ragdollTimerLastActive = 0
		_ragdollTimerUsedGameAttribute = false
		_ragdollTimerConn = RunService.Heartbeat:Connect(function()
			if not ragdollTimerEnabled then
				return
			end
			local character = LP.Character
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			local root = character and character:FindFirstChild("HumanoidRootPart")
			if not humanoid or not root or humanoid.Health <= 0 then
				if _ragdollTimerTag then
					_ragdollTimerTag.Enabled = false
				end
				_ragdollTimerPhase = "idle"
				return
			end
			if not _ragdollTimerTag or not _ragdollTimerTag.Parent or _ragdollTimerRoot ~= root then
				makeRagdollTimerTag(root)
			end
			local now = tick()
			local gameLeft = getZeyGameRagdollTimeLeft()
			local rag = isZeyRagdolled(humanoid) or gameLeft > 0.05
			if rag then
				_ragdollTimerLastActive = now
			end
			local ragNow = rag or (now - _ragdollTimerLastActive) < 0.15
			if _ragdollTimerPhase == "idle" and rag then
				_ragdollTimerPhase = "count"
				_ragdollTimerStart = now
				_ragdollTimerUsedGameAttribute = false
			end
			if _ragdollTimerPhase == "count" then
				if gameLeft > 0.05 then
					_ragdollTimerUsedGameAttribute = true
				end
				local left, finished
				if _ragdollTimerUsedGameAttribute then
					left = gameLeft
					finished = gameLeft <= 0.05
				else
					left = _ragdollTimerDuration - (now - _ragdollTimerStart)
					finished = left <= 0 or not ragNow
				end
				if finished then
					_ragdollTimerPhase = "ready"
					_ragdollTimerReadyUntil = now + _ragdollTimerReadyDuration
				else
					_ragdollTimerLabel.Text = string.format("%.1f", math.max(left, 0))
					_ragdollTimerTag.Enabled = true
				end
			end
			if _ragdollTimerPhase == "ready" then
				if now < _ragdollTimerReadyUntil then
					_ragdollTimerLabel.Text = "READY!"
					_ragdollTimerTag.Enabled = true
				else
					_ragdollTimerTag.Enabled = false
					_ragdollTimerPhase = "cool"
				end
			end
			if _ragdollTimerPhase == "cool" then
				_ragdollTimerTag.Enabled = false
				if not ragNow then
					_ragdollTimerPhase = "idle"
				end
			end
		end)
	end
	LP.CharacterAdded:Connect(function()
		_ragdollTimerPhase = "idle"
		_ragdollTimerLastActive = 0
		removeRagdollTimerTag()
	end)
	_G.__ZeyHubbRagdollTimerSet = function(on)
		if on then
			startRagdollTimer()
		else
			stopRagdollTimer()
		end
	end
end
local tronTrailEnabled = true
local _tron = { objects = {}, trails = {}, moving = false }
local _tronHB = nil
local function clearTronTrail()
	_tron.root, _tron.humanoid, _tron.position, _tron.color = nil, nil, nil, nil
	_tron.moving = false
	for _, object in ipairs(_tron.objects) do
		pcall(function()
			object:Destroy()
		end)
	end
	_tron.objects, _tron.trails = {}, {}
end
local function buildTronTrail(root, humanoid)
	clearTronTrail()
	_tron.root, _tron.humanoid, _tron.position = root, humanoid, root.Position
	for _, object in ipairs(root:GetChildren()) do
		if object:GetAttribute("ZeyTronEffect") == true then
			object:Destroy()
		end
	end
	local layers = {
		{ name = "Aurora", top = 0.90, bottom = -1.10, alpha = 0.68, lifetime = 0.50 },
		{ name = "Blade", top = 0.12, bottom = -0.12, alpha = 0.05, lifetime = 0.44 },
		{ name = "Edge", top = 0.045, bottom = -0.045, alpha = 0, lifetime = 0.36 },
	}
	for index, layer in ipairs(layers) do
		local attachments = {}
		for i, height in ipairs({ layer.top, layer.bottom }) do
			local attachment = Instance.new("Attachment")
			attachment.Name = "ZeyTron" .. layer.name .. i
			attachment.Position = Vector3.new(0, height, root.Size.Z * 0.5 + 0.35)
			attachment:SetAttribute("ZeyTronEffect", true)
			attachment.Parent = root
			attachments[i] = attachment
			_tron.objects[#_tron.objects + 1] = attachment
		end
		local object = Instance.new("Trail")
		_tron.objects[#_tron.objects + 1] = object
		object.Name = "ZeyTron" .. layer.name
		object:SetAttribute("ZeyTronEffect", true)
		object.Attachment0, object.Attachment1 = attachments[1], attachments[2]
		object.Enabled = false
		object.FaceCamera = true
		object.Lifetime = layer.lifetime
		object.MinLength = 0.03
		object.MaxLength = 28
		object.LightEmission = 1
		object.LightInfluence = 0
		object.WidthScale = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.35, 0.9),
			NumberSequenceKeypoint.new(0.80, 0.32),
			NumberSequenceKeypoint.new(1, 0),
		})
		object.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, layer.alpha),
			NumberSequenceKeypoint.new(0.35, math.min(0.95, layer.alpha + 0.13)),
			NumberSequenceKeypoint.new(0.8, 0.83),
			NumberSequenceKeypoint.new(1, 1),
		})
		object.Parent = root
		_tron.trails[index] = object
	end
end
local function refreshTronColor()
	local accent = (selectedColor or Color3.fromRGB(245, 245, 250))
	if accent == _tron.color then
		return
	end
	_tron.color = accent
	for index, object in ipairs(_tron.trails) do
		local light = accent:Lerp(Color3.new(1, 1, 1), index == 3 and 0.68 or 0.24)
		object.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, light),
			ColorSequenceKeypoint.new(0.28, accent),
			ColorSequenceKeypoint.new(1, accent:Lerp(Color3.new(0, 0, 0), 0.22)),
		})
	end
end
local function stepTronTrail(dt)
	if not tronTrailEnabled then
		return
	end
	local character = LP.Character
	local root = character and character:FindFirstChild("HumanoidRootPart")
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if not root or not humanoid or humanoid.Health <= 0 then
		if _tron.root then
			clearTronTrail()
		end
		return
	end
	if _tron.root ~= root or not _tron.trails[1] or not _tron.trails[1].Parent then
		buildTronTrail(root, humanoid)
	end
	refreshTronColor()
	local position = root.Position
	local delta = position - (_tron.position or position)
	_tron.position = position
	local distance = Vector3.new(delta.X, 0, delta.Z).Magnitude
	local teleported = dt <= 0 or dt > 0.25 or delta.Magnitude > math.max(24, dt * 600)
	local moving = not teleported and distance / math.max(dt, 0.001) > 2.5 and not humanoid.Sit
	if teleported then
		for _, object in ipairs(_tron.trails) do
			object:Clear()
		end
	end
	if _tron.moving ~= moving then
		_tron.moving = moving
		for _, object in ipairs(_tron.trails) do
			if moving then
				object:Clear()
			end
			object.Enabled = moving
		end
	end
end
local function setTronTrail(on)
	tronTrailEnabled = on == true
	if tronTrailEnabled then
		if not _tronHB then
			_tronHB = RunService.Heartbeat:Connect(stepTronTrail)
		end
	else
		if _tronHB then
			_tronHB:Disconnect()
			_tronHB = nil
		end
		clearTronTrail()
	end
end
_G.__ZeyHubbSetTronTrail = setTronTrail
LP.CharacterRemoving:Connect(function()
	clearTronTrail()
end)
task.defer(function()
	if tronTrailEnabled and setTronTrail then
		pcall(setTronTrail, true)
	end
end)
function toggleESP(on)
	if on then
		enableESP()
	else
		disableESP()
	end
	if setESPVIsual then
		setESPVIsual(on)
	end
end
local _espLineGui = nil
local _espLineFrame = nil
local _espLineOutline = nil
local _espLineConn = nil
local _espLineState = { scanElapsed = math.huge, targetRoot = nil }
local function ensureESPLineGui()
	if _espLineGui and _espLineGui.Parent then
		return
	end
	_espLineGui = Instance.new("ScreenGui")
	_espLineGui.Name = "RivalHubESPLine"
	_espLineGui.IgnoreGuiInset = true
	_espLineGui.ResetOnSpawn = false
	_espLineGui.DisplayOrder = 1000
	_espLineGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	local okP = pcall(function()
		_espLineGui.Parent = game:GetService("CoreGui")
	end)
	if not okP then
		_espLineGui.Parent = LP:WaitForChild("PlayerGui")
	end
	_espLineFrame = Instance.new("Frame")
	_espLineFrame.Name = "ESPLine"
	_espLineFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	_espLineFrame.BorderSizePixel = 0
	_espLineFrame.Active = false
	_espLineFrame.Visible = false
	_espLineFrame.BackgroundColor3 = ESP_BLUE
	_espLineFrame.ZIndex = 1
	_espLineFrame.Parent = _espLineGui
	_espLineOutline = Instance.new("UIStroke", _espLineFrame)
	_espLineOutline.Color = Color3.fromRGB(255, 255, 255)
	_espLineOutline.Thickness = 0.7
	_espLineOutline.Transparency = 0.45
end
function stopESPLine()
	espLineEnabled = false
	if _espLineConn then
		_espLineConn:Disconnect()
		_espLineConn = nil
	end
	if _espLineFrame then
		_espLineFrame.Visible = false
	end
	_espLineState.targetRoot = nil
	_espLineState.scanElapsed = math.huge
	if _espLineGui and _espLineGui.Parent then
		pcall(function()
			_espLineGui:Destroy()
		end)
	end
	_espLineGui = nil
	_espLineFrame = nil
	_espLineOutline = nil
end
function startESPLine()
	espLineEnabled = true
	ensureESPLineGui()
	if _espLineConn then
		_espLineConn:Disconnect()
	end
	_espLineState.scanElapsed = math.huge
	_espLineState.targetRoot = nil
	_espLineConn = RunService.RenderStepped:Connect(function(dt)
		if not espLineEnabled then
			if _espLineFrame then
				_espLineFrame.Visible = false
			end
			return
		end
		local ok = pcall(function()
			local activeCamera = workspace.CurrentCamera
			local myChar = LP.Character
			local myRoot = myChar
				and (
					myChar:FindFirstChild("LowerTorso")
					or myChar:FindFirstChild("HumanoidRootPart")
					or myChar:FindFirstChild("Torso")
				)
			if not activeCamera or not myRoot then
				if _espLineFrame then
					_espLineFrame.Visible = false
				end
				return
			end
			local myPosition = myRoot.Position
			_espLineState.scanElapsed = _espLineState.scanElapsed + (dt or 0)
			local cachedRoot = _espLineState.targetRoot
			local cachedCharacter = cachedRoot and cachedRoot.Parent
			local cachedHumanoid = cachedCharacter and cachedCharacter:FindFirstChildOfClass("Humanoid")
			local cachedValid = cachedRoot and cachedRoot.Parent and (not cachedHumanoid or cachedHumanoid.Health > 0)
			if _espLineState.scanElapsed >= 0.12 or not cachedValid then
				_espLineState.scanElapsed = 0
				local closestRoot, closestDistanceSq = nil, math.huge
				for _, otherPlayer in ipairs(Players:GetPlayers()) do
					if otherPlayer ~= LP then
						local character = otherPlayer.Character
						local humanoid = character and character:FindFirstChildOfClass("Humanoid")
						local root = character
							and (
								character:FindFirstChild("HumanoidRootPart")
								or character:FindFirstChild("LowerTorso")
								or character:FindFirstChild("Torso")
							)
						if root and root:IsA("BasePart") and (not humanoid or humanoid.Health > 0) then
							local delta = root.Position - myPosition
							local distanceSq = delta:Dot(delta)
							if distanceSq < closestDistanceSq then
								closestRoot, closestDistanceSq = root, distanceSq
							end
						end
					end
				end
				_espLineState.targetRoot = closestRoot
			end
			local closestRoot = _espLineState.targetRoot
			if not closestRoot or not closestRoot.Parent then
				if _espLineFrame then
					_espLineFrame.Visible = false
				end
				return
			end
			local closestPosition = closestRoot.Position
			local from = activeCamera:WorldToViewportPoint(myPosition - Vector3.new(0, myRoot.Size.Y * 0.35, 0))
			local to, targetOnScreen = activeCamera:WorldToViewportPoint(closestPosition)
			local viewport = activeCamera.ViewportSize
			local fromPoint = Vector2.new(from.X, from.Y)
			local targetPoint = Vector2.new(to.X, to.Y)
			if not targetOnScreen or to.Z <= 0 then
				local center = viewport * 0.5
				local direction = targetPoint - center
				if to.Z <= 0 then
					direction = -direction
				end
				if direction.Magnitude < 0.001 then
					direction = Vector2.new(0, -1)
				end
				local limit = Vector2.new(math.max(8, center.X - 8), math.max(8, center.Y - 8))
				local scaleX = limit.X / math.max(math.abs(direction.X), 0.001)
				local scaleY = limit.Y / math.max(math.abs(direction.Y), 0.001)
				targetPoint = center + direction * math.min(scaleX, scaleY)
			end
			if
				from.Z <= 0
				or fromPoint.X < 0
				or fromPoint.X > viewport.X
				or fromPoint.Y < 0
				or fromPoint.Y > viewport.Y
			then
				fromPoint = Vector2.new(viewport.X * 0.5, viewport.Y - 8)
			end
			local delta = targetPoint - fromPoint
			local midpoint = (fromPoint + targetPoint) * 0.5
			_espLineFrame.Position = UDim2.fromOffset(midpoint.X, midpoint.Y)
			_espLineFrame.Size = UDim2.fromOffset(math.max(delta.Magnitude, 1), 2)
			_espLineFrame.Rotation = math.deg(math.atan2(delta.Y, delta.X))
			_espLineFrame.BackgroundColor3 = ESP_BLUE
			_espLineFrame.Visible = true
		end)
		if not ok and _espLineFrame then
			pcall(function()
				_espLineFrame.Visible = false
			end)
		end
	end)
end
function _enemySpeedDrop(player) end
function updateEnemySpeedLabels() end
function startEnemySpeed() end
function stopEnemySpeed() end
local function getClosestTargetBody()
	local char = LP.Character
	if not char then
		return nil
	end
	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then
		return nil
	end
	local rpos = root.Position
	local closest, minDist = nil, _huge
	local plist = _GetPlayersCached()
	for i = 1, #plist do
		local plr = plist[i]
		if plr ~= LP then
			local c = plr.Character
			if c then
				local tRoot = c:FindFirstChild("HumanoidRootPart")
				if tRoot then
					local hum = c:FindFirstChildOfClass("Humanoid")
					if hum and hum.Health > 0 then
						local dx = tRoot.Position.X - rpos.X
						local dy = tRoot.Position.Y - rpos.Y
						local dz = tRoot.Position.Z - rpos.Z
						local d = dx * dx + dy * dy + dz * dz
						if d < minDist then
							minDist = d
							closest = tRoot
						end
					end
				end
			end
		end
	end
	return closest
end
local function _bodyLockTick()
	local char = LP.Character
	if not char then
		return
	end
	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then
		return
	end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum then
		return
	end
	local target = getClosestTargetBody()
	if not target then
		if not hum.AutoRotate then
			hum.AutoRotate = true
		end
		return
	end
	local dist = (target.Position - root.Position).Magnitude
	if dist > bodyLockRange then
		if not hum.AutoRotate then
			hum.AutoRotate = true
		end
		return
	end
	if hum.AutoRotate then
		hum.AutoRotate = false
	end
	local targetVel = target.AssemblyLinearVelocity
	local speed3 = targetVel.Magnitude
	local predictTime = _clamp(speed3 / 80, 0.08, 0.35)
	local predictedPos = target.Position + targetVel * predictTime
	local targetHead = target.Parent and target.Parent:FindFirstChild("Head")
	local targetHeight = targetHead and targetHead.Position.Y or target.Position.Y
	local myHeight = root.Position.Y + (hum.HipHeight or 0)
	local heightDiff = targetHeight - myHeight
	local verticalCorrection = _clamp(heightDiff * 0.15, -1.5, 1.5)
	local flatTarget = _V3new(predictedPos.X, root.Position.Y + verticalCorrection, predictedPos.Z)
	local toPredict = flatTarget - root.Position
	if toPredict.Magnitude > 0.1 then
		local goalCF = _CFlookAt(root.Position, flatTarget)
		local diffCF = root.CFrame:Inverse() * goalCF
		local _, ry, _ = diffCF:ToEulerAnglesXYZ()
		ry = _clamp(ry, -2.5, 2.5)
		root.AssemblyAngularVelocity = root.CFrame:VectorToWorldSpace(_V3new(0, ry * 42, 0))
	end
end
function startBodyLock()
	if _bodyLockConn then
		_bodyLockConn:Disconnect()
	end
	local acc = 0
	_bodyLockConn = RunService.Heartbeat:Connect(function(dt)
		if not bodyLockEnabled then
			return
		end
		if _blSuppressCount > 0 then
			return
		end
		acc = acc + dt
		if acc < 0.033 then
			return
		end
		acc = 0
		_bodyLockTick()
	end)
end
function stopBodyLock()
	if _bodyLockConn then
		_bodyLockConn:Disconnect()
		_bodyLockConn = nil
	end
	local c = LP.Character
	local root = c and c:FindFirstChild("HumanoidRootPart")
	if root then
		root.AssemblyAngularVelocity = _V3zero
		root.AssemblyLinearVelocity = _V3new(root.AssemblyLinearVelocity.X, -0.1, root.AssemblyLinearVelocity.Z)
	end
	local hum2 = c and c:FindFirstChildOfClass("Humanoid")
	if hum2 then
		hum2.AutoRotate = true
	end
end
function _suppressBodyLock()
	_blSuppressCount = _blSuppressCount + 1
	if _blSuppressCount == 1 and bodyLockEnabled then
		_blWasEnabled = true
		stopBodyLock()
		if bodyLockSetVisual then
			bodyLockSetVisual(false)
		end
		if _blRestoreTimer then
			task.cancel(_blRestoreTimer)
			_blRestoreTimer = nil
		end
		_blSmoothRestore = false
	end
end
function _unsuppressBodyLock(delayed)
	if _blSuppressCount > 0 then
		_blSuppressCount = _blSuppressCount - 1
	end
	if _blSuppressCount == 0 and _blWasEnabled then
		_blWasEnabled = false
		if _blRestoreTimer then
			pcall(task.cancel, _blRestoreTimer)
			_blRestoreTimer = nil
		end
		local function restore()
			_blRestoreTimer = nil
			if bodyLockEnabled then
				_blSmoothRestore = true
				startBodyLock()
				if bodyLockSetVisual then
					bodyLockSetVisual(true)
				end
				task.delay(0.5, function()
					_blSmoothRestore = false
				end)
			end
		end
		if delayed then
			_blRestoreTimer = task.delay(1, restore)
		else
			restore()
		end
	end
end
function setupSpeedIndicator(char)
	local head = char:WaitForChild("Head", 5)
	if not head then
		return
	end
	local oldBB = head:FindFirstChild("RivalHubSpeedIndicator")
	if oldBB then
		oldBB:Destroy()
	end
	local oldDiscord = head:FindFirstChild("DiscordText")
	if oldDiscord then
		oldDiscord:Destroy()
	end
	local bb = Instance.new("BillboardGui", head)
	bb.Name = "RivalHubSpeedIndicator"
	bb.Size = UDim2.fromOffset(200, 30)
	bb.StudsOffset = Vector3.new(0, 3.2, 0)
	bb.AlwaysOnTop = true
	bb.LightInfluence = 0
	bb.MaxDistance = 0
	speedLabel = Instance.new("TextLabel", bb)
	speedLabel.Name = "SpeedLabel"
	speedLabel.Size = UDim2.new(1, 0, 1, 0)
	speedLabel.Position = UDim2.new(0, 0, 0, 0)
	speedLabel.BackgroundTransparency = 1
	speedLabel.Text = "0.0  -  " .. getSpeedModeName()
	speedLabel.TextColor3 = (selectedColor or Color3.fromRGB(95, 185, 255))
	_G.__ZeyHubbSpeedLabel = speedLabel
	speedLabel.Font = Enum.Font.GothamBlack
	speedLabel.TextSize = 18
	speedLabel.TextXAlignment = Enum.TextXAlignment.Center
	speedLabel.TextYAlignment = Enum.TextYAlignment.Center
	speedLabel.TextStrokeTransparency = 0.45
	speedLabel.TextStrokeColor3 = Color3.fromRGB(120, 80, 10)
	applyShimmerToText(speedLabel, 0.55, Color3.fromRGB(197, 199, 202))
	local sGrad = speedLabel:FindFirstChildOfClass("UIGradient")
	if sGrad then
		sGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(0.25, Color3.fromRGB(230, 235, 245)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(0.75, Color3.fromRGB(200, 205, 220)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
		})
	end
	local dbb = Instance.new("BillboardGui", head)
	dbb.Name = "DiscordText"
	dbb.Size = UDim2.fromOffset(260, 64)
	dbb.StudsOffset = Vector3.new(0, 5.55, 0)
	dbb.AlwaysOnTop = true
	dbb.LightInfluence = 0
	dbb.MaxDistance = 0
	local bestLabel = Instance.new("TextLabel", dbb)
	bestLabel.Name = "BestFreeDuel"
	_G.__ZeyHubbBestLabel = bestLabel
	bestLabel.Size = UDim2.new(1, 0, 0.42, 0)
	bestLabel.Position = UDim2.new(0, 0, 0.02, 0)
	bestLabel.BackgroundTransparency = 1
	bestLabel.Text = "BEST FREE DUEL"
	bestLabel.TextColor3 = (selectedColor or Color3.fromRGB(95, 185, 255))
	bestLabel.Font = Enum.Font.GothamBlack
	bestLabel.TextSize = 17
	bestLabel.TextScaled = false
	bestLabel.TextXAlignment = Enum.TextXAlignment.Center
	bestLabel.TextYAlignment = Enum.TextYAlignment.Center
	bestLabel.TextStrokeTransparency = 0.35
	bestLabel.TextStrokeColor3 = Color3.fromRGB(120, 80, 10)
	pcall(function()
		applyShimmerToText(bestLabel, 0.55, Color3.fromRGB(90, 198, 251))
	end)
	local bGrad = bestLabel:FindFirstChildOfClass("UIGradient")
	if bGrad then
		bGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(175, 220, 255)),
			ColorSequenceKeypoint.new(0.35, Color3.fromRGB(95, 185, 255)),
			ColorSequenceKeypoint.new(0.65, Color3.fromRGB(112, 211, 251)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(55, 145, 245)),
		})
	end
	task.spawn(function()
		local up = true
		while bestLabel and bestLabel.Parent do
			local g = up and 1.05 or 0.92
			local tw = TS:Create(
				bestLabel,
				TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
				{ TextTransparency = up and 0 or 0.12 }
			)
			tw:Play()
			tw.Completed:Wait()
			up = not up
		end
	end)
	local dLabel = Instance.new("TextLabel", dbb)
	dLabel.Name = "DiscordLabel"
	_G.__ZeyHubbDiscordLabel = dLabel
	dLabel.Size = UDim2.new(1, 0, 0.40, 0)
	dLabel.Position = UDim2.new(0, 0, 0.52, 0)
	dLabel.BackgroundTransparency = 1
	dLabel.Text = ""
	dLabel.TextColor3 = (selectedColor or Color3.fromRGB(95, 185, 255))
	dLabel.Font = Enum.Font.GothamBlack
	dLabel.TextSize = 15
	dLabel.TextScaled = false
	dLabel.TextXAlignment = Enum.TextXAlignment.Center
	dLabel.TextYAlignment = Enum.TextYAlignment.Center
	dLabel.TextStrokeTransparency = 0.45
	dLabel.TextStrokeColor3 = Color3.fromRGB(120, 80, 10)
	applyShimmerToText(dLabel, 0.55, Color3.fromRGB(197, 199, 202))
	local dGrad = dLabel:FindFirstChildOfClass("UIGradient")
	if dGrad then
		dGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(0.25, Color3.fromRGB(230, 235, 245)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(0.75, Color3.fromRGB(55, 145, 245)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(135, 205, 255)),
		})
	end
	task.spawn(function()
		local fullText = ".gg/ZeyHubb.vs"
		while dLabel.Parent and dbb.Parent do
			dLabel.Text = ""
			task.wait(0.12)
			for i = 1, #fullText do
				if not dLabel.Parent then
					return
				end
				dLabel.Text = string.sub(fullText, 1, i)
				task.wait(0.12)
			end
			task.wait(3)
		end
	end)
	local bounceTween = TS:Create(
		dbb,
		TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, -1, true),
		{ StudsOffset = Vector3.new(0, 5.35, 0) }
	)
	bounceTween:Play()
end
local unwalkSavedAnimate = nil
function startUnwalk()
	local c = LP.Character
	if not c then
		return
	end
	local hum = c:FindFirstChildOfClass("Humanoid")
	if hum then
		for _, t in ipairs(hum:GetPlayingAnimationTracks()) do
			pcall(function()
				t:Stop()
			end)
		end
	end
	local anim = c:FindFirstChild("Animate")
	if anim then
		unwalkSavedAnimate = anim:Clone()
		anim:Destroy()
	end
end
function stopUnwalk()
	local c = LP.Character
	if c then
		local existing = c:FindFirstChild("Animate")
		if not existing then
			local src = game:GetService("StarterPlayer"):FindFirstChildOfClass("StarterCharacterScripts")
			local starterAnim = src and src:FindFirstChild("Animate")
			if starterAnim then
				starterAnim:Clone().Parent = c
			elseif unwalkSavedAnimate then
				unwalkSavedAnimate:Clone().Parent = c
			end
		end
	end
	unwalkSavedAnimate = nil
end
function refreshSpeedModeLabel()
	if modeValLbl then
		if laggerCarryToggled then
			modeValLbl.Text = "Lagger Carry"
		elseif laggerToggled then
			modeValLbl.Text = "Lagger Normal"
		elseif speedMode then
			modeValLbl.Text = "Carry"
		else
			modeValLbl.Text = "Normal"
		end
	end
	if setCarryModeVisual then
		setCarryModeVisual(speedMode)
	end
	if setLaggerModeVisual then
		setLaggerModeVisual(laggerToggled)
	end
	if setLaggerCarryVisual then
		setLaggerCarryVisual(laggerCarryToggled)
	end
end
function resetMovementState()
	refreshSpeedModeLabel()
	if mobSetCarry then
		mobSetCarry(speedMode)
	end
	if setLaggerModeVisual then
		setLaggerModeVisual(laggerToggled)
	end
	if setLaggerCarryVisual then
		setLaggerCarryVisual(laggerCarryToggled)
	end
end
function toggleCarryMode()
	if laggerToggled or laggerCarryToggled then
		laggerToggled = false
		laggerCarryToggled = false
		speedMode = true
	else
		speedMode = not speedMode
	end
	resetMovementState()
	if _G.__RivalHubApplySpeedNow then
		pcall(_G.__RivalHubApplySpeedNow)
	end
end
function toggleLaggerMode()
	if laggerCarryToggled then
		laggerCarryToggled = false
	end
	speedMode = false
	laggerToggled = not laggerToggled
	resetMovementState()
	if _G.__RivalHubApplySpeedNow then
		pcall(_G.__RivalHubApplySpeedNow)
	end
end
function toggleLaggerCarryMode()
	if laggerToggled then
		laggerToggled = false
	end
	speedMode = false
	laggerCarryToggled = not laggerCarryToggled
	resetMovementState()
	if _G.__RivalHubApplySpeedNow then
		pcall(_G.__RivalHubApplySpeedNow)
	end
end
function toggleLaggerCycle()
	if speedMode then
		speedMode = false
		laggerToggled = true
		laggerCarryToggled = false
	elseif laggerToggled then
		speedMode = false
		laggerToggled = false
		laggerCarryToggled = true
	else
		speedMode = true
		laggerToggled = false
		laggerCarryToggled = false
	end
	resetMovementState()
	if _G.__RivalHubApplySpeedNow then
		pcall(_G.__RivalHubApplySpeedNow)
	end
end
function stopAutoLeft()
	if alConn then
		alConn:Disconnect()
		alConn = nil
	end
	alPhase = 1
	local char = LP.Character
	if char then
		local hum = char:FindFirstChildOfClass("Humanoid")
		if hum then
			hum:Move(_V3zero, false)
		end
	end
	if autoLeftSetVisual then
		autoLeftSetVisual(false)
	end
	if mobSetAutoLeft then
		mobSetAutoLeft(false)
	end
	_unsuppressBodyLock(true)
end
function startAutoLeft()
	if autoRightEnabled then
		autoRightEnabled = false
		stopAutoRight()
		if autoRightSetVisual then
			autoRightSetVisual(false)
		end
		if mobSetAutoRight then
			mobSetAutoRight(false)
		end
	end
	disableAllAimbots()
	_suppressBodyLock()
	if alConn then
		alConn:Disconnect()
	end
	alPhase = 1
	alConn = RunService.Heartbeat:Connect(function()
		if not autoLeftEnabled then
			return
		end
		local char = LP.Character
		if not char then
			return
		end
		local root = char:FindFirstChild("HumanoidRootPart")
		local hum = char:FindFirstChildOfClass("Humanoid")
		if not root or not hum then
			return
		end
		local spd = NS
		if alPhase == 1 then
			local tgt = _V3new(AP.L1.X, root.Position.Y, AP.L1.Z)
			if (tgt - root.Position).Magnitude < 1 then
				alPhase = 2
				local d = AP.L2 - root.Position
				local mv = _V3new(d.X, 0, d.Z).Unit
				hum:Move(mv, false)
				root.AssemblyLinearVelocity = _V3new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
				return
			end
			local d = AP.L1 - root.Position
			local mv = _V3new(d.X, 0, d.Z).Unit
			hum:Move(mv, false)
			root.AssemblyLinearVelocity = _V3new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
		elseif alPhase == 2 then
			local tgt = _V3new(AP.L2.X, root.Position.Y, AP.L2.Z)
			if (tgt - root.Position).Magnitude < 1 then
				hum:Move(_V3zero, false)
				root.AssemblyLinearVelocity = _V3zero
				autoLeftEnabled = false
				if alConn then
					alConn:Disconnect()
					alConn = nil
				end
				alPhase = 1
				if autoLeftSetVisual then
					autoLeftSetVisual(false)
				end
				if mobSetAutoLeft then
					mobSetAutoLeft(false)
				end
				_unsuppressBodyLock(true)
				local facePos = _V3new(AP.L_FACE.X, root.Position.Y, AP.L_FACE.Z)
				if (facePos - root.Position).Magnitude > 0.01 then
					root.CFrame = _CFnew(root.Position, facePos)
				end
				return
			end
			local d = AP.L2 - root.Position
			local mv = _V3new(d.X, 0, d.Z).Unit
			hum:Move(mv, false)
			root.AssemblyLinearVelocity = _V3new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
		end
	end)
end
function stopAutoRight()
	if arConn then
		arConn:Disconnect()
		arConn = nil
	end
	arPhase = 1
	local char = LP.Character
	if char then
		local hum = char:FindFirstChildOfClass("Humanoid")
		if hum then
			hum:Move(_V3zero, false)
		end
	end
	if autoRightSetVisual then
		autoRightSetVisual(false)
	end
	if mobSetAutoRight then
		mobSetAutoRight(false)
	end
	_unsuppressBodyLock(true)
end
function startAutoRight()
	if autoLeftEnabled then
		autoLeftEnabled = false
		stopAutoLeft()
		if autoLeftSetVisual then
			autoLeftSetVisual(false)
		end
		if mobSetAutoLeft then
			mobSetAutoLeft(false)
		end
	end
	disableAllAimbots()
	_suppressBodyLock()
	if arConn then
		arConn:Disconnect()
	end
	arPhase = 1
	arConn = RunService.Heartbeat:Connect(function()
		if not autoRightEnabled then
			return
		end
		local char = LP.Character
		if not char then
			return
		end
		local root = char:FindFirstChild("HumanoidRootPart")
		local hum = char:FindFirstChildOfClass("Humanoid")
		if not root or not hum then
			return
		end
		local spd = NS
		if arPhase == 1 then
			local tgt = _V3new(AP.R1.X, root.Position.Y, AP.R1.Z)
			if (tgt - root.Position).Magnitude < 1 then
				arPhase = 2
				local d = AP.R2 - root.Position
				local mv = _V3new(d.X, 0, d.Z).Unit
				hum:Move(mv, false)
				root.AssemblyLinearVelocity = _V3new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
				return
			end
			local d = AP.R1 - root.Position
			local mv = _V3new(d.X, 0, d.Z).Unit
			hum:Move(mv, false)
			root.AssemblyLinearVelocity = _V3new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
		elseif arPhase == 2 then
			local tgt = _V3new(AP.R2.X, root.Position.Y, AP.R2.Z)
			if (tgt - root.Position).Magnitude < 1 then
				hum:Move(_V3zero, false)
				root.AssemblyLinearVelocity = _V3zero
				autoRightEnabled = false
				if arConn then
					arConn:Disconnect()
					arConn = nil
				end
				arPhase = 1
				if autoRightSetVisual then
					autoRightSetVisual(false)
				end
				if mobSetAutoRight then
					mobSetAutoRight(false)
				end
				_unsuppressBodyLock(true)
				local facePos = _V3new(AP.R_FACE.X, root.Position.Y, AP.R_FACE.Z)
				if (facePos - root.Position).Magnitude > 0.01 then
					root.CFrame = _CFnew(root.Position, facePos)
				end
				return
			end
			local d = AP.R2 - root.Position
			local mv = _V3new(d.X, 0, d.Z).Unit
			hum:Move(mv, false)
			root.AssemblyLinearVelocity = _V3new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
		end
	end)
end
function getClosestTarget()
	local char = LP.Character
	if not char then
		return nil
	end
	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then
		return nil
	end
	local rpos = root.Position
	local closest, minDist = nil, _huge
	local plist = _GetPlayersCached()
	for i = 1, #plist do
		local plr = plist[i]
		if plr ~= LP then
			local c = plr.Character
			if c then
				local tRoot = c:FindFirstChild("HumanoidRootPart")
				if tRoot then
					local hum = c:FindFirstChildOfClass("Humanoid")
					if hum and hum.Health > 0 then
						local dx = tRoot.Position.X - rpos.X
						local dy = tRoot.Position.Y - rpos.Y
						local dz = tRoot.Position.Z - rpos.Z
						local d = dx * dx + dy * dy + dz * dz
						if d < minDist then
							minDist = d
							closest = tRoot
						end
					end
				end
			end
		end
	end
	return closest
end
function trySwing()
	pcall(function()
		local char = LP.Character
		if not char then
			return
		end
		local currentTool = char:FindFirstChildOfClass("Tool")
		if currentTool and not isBatTool(currentTool) then
			return
		end
		local bat = findBat()
		if bat then
			if bat.Parent ~= char then
				local hum = char:FindFirstChildOfClass("Humanoid")
				if hum then
					pcall(function()
						hum:EquipTool(bat)
					end)
				end
			end
			pcall(function()
				bat:Activate()
			end)
		end
	end)
end
do
	local ACTIVATE_DISTANCE = 13
	local MIN_FOLLOW_DISTANCE = 1
	local PREDICTION_TIME = 0.22
	local PREDICT_AHEAD = 3
	local JUMP_SPEED_BOOST = 1.5
	local JUMP_THRESHOLD = 8
	local ACTIVATION_DELAY = 0.2
	local AIRBORNE_THRESHOLD = 0.15
	local FLOAT_Y_THRESHOLD = 3
	local FALLING_THRESHOLD = -8
	local RISING_THRESHOLD = 8
	local VERTICAL_OFFSET_MULTIPLIER = 0.15
	local JUMPBOOST_Y_THRESHOLD = 35
	local EXTREME_JUMPBOOST_THRESHOLD = 50
	local JUMPBOOST_SUSTAINED_TIME = 0.15
	local MAX_VELOCITY_CHANGE = 150
	local VELOCITY_SMOOTHING = 0.2
	local MAX_HORIZONTAL_VELOCITY = 80
	local ERRATIC_MOVEMENT_THRESHOLD = 3
	local SERVER_TICKRATE = 1 / 60
	local PING_SAMPLE_SIZE = 10
	local MIN_PING_COMPENSATION = 0.03
	local MAX_PING_COMPENSATION = 0.25
	local ACCELERATION_PREDICTION_WEIGHT = 0.3
	local DIRECTION_CHANGE_DETECTION_TIME = 0.12
	local QUICK_DIRECTION_CHANGE_MULTIPLIER = 1.5
	local GRAVITY = 196.2
	local AIR_CONTROL_FACTOR = 0.8
	local AERIAL_VELOCITY_DECAY = 0.95
	local AERIAL_DIRECTION_CHANGE_WEIGHT = 0.6
	local MIN_AIRBORNE_TIME = 0.08
	local AERIAL_SMOOTHING = 0.15
	local STRAFE_DETECTION_THRESHOLD = 0.7
	local HIGH_JUMP_THRESHOLD = 20
	local FALLING_SPEED_THRESHOLD = -15
	local GRAVITY_PREDICTION_WEIGHT = 1.0
	local MULTI_JUMP_DETECTION_WINDOW = 0.2
	local UPWARD_VELOCITY_RESET_THRESHOLD = 10
	local VERTICAL_POSITION_LEAD = 2.5
	local FALLING_VERTICAL_LEAD = 3.5
	local predictionSphere = nil
	local targetPlayer = nil
	local lastTargetPos = nil
	local targetVelocity = Vector3.new(0, 0, 0)
	local smoothedVelocity = Vector3.new(0, 0, 0)
	local velocityHistory = {}
	local MAX_HISTORY = 8
	local airborneTime = 0
	local lastActivationTime = 0
	local highYVelocityTime = 0
	local pingHistory = {}
	local currentPing = 0.1
	local accelerationHistory = {}
	local MAX_ACCEL_HISTORY = 4
	local lastDirectionChangeTime = 0
	local previousDirection = nil
	local wasAirborne = false
	local aerialVelocityHistory = {}
	local MAX_AERIAL_HISTORY = 6
	local aerialSmoothVelocity = Vector3.new(0, 0, 0)
	local lastYVelocity = 0
	local peakHeight = 0
	local groundHeight = 0
	local lastJumpTime = 0
	local isMultiJumping = false
	local verticalVelocityHistory = {}
	local MAX_VERTICAL_HISTORY = 5
	local function getNearestPlayer()
		local char = LP.Character
		if not char then
			return nil
		end
		local root = char:FindFirstChild("HumanoidRootPart")
		if not root then
			return nil
		end
		local myPos = root.Position
		local nearestDist = math.huge
		local nearestPlayer = nil
		local MAX_TARGET_DISTANCE = 250
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= LP and p.Character then
				local otherRoot = p.Character:FindFirstChild("HumanoidRootPart")
				local otherHum = p.Character:FindFirstChildOfClass("Humanoid")
				if otherRoot and otherHum and otherHum.Health > 0 then
					local dist = (myPos - otherRoot.Position).Magnitude
					if dist <= MAX_TARGET_DISTANCE and dist < nearestDist then
						nearestDist = dist
						nearestPlayer = p
					end
				end
			end
		end
		return nearestPlayer
	end
	local function getAverageVelocity()
		if #velocityHistory == 0 then
			return Vector3.new(0, 0, 0)
		end
		local sum = Vector3.new(0, 0, 0)
		for _, vel in ipairs(velocityHistory) do
			sum = sum + vel
		end
		return sum / #velocityHistory
	end
	local function getAverageAcceleration()
		if #accelerationHistory == 0 then
			return Vector3.new(0, 0, 0)
		end
		local sum = Vector3.new(0, 0, 0)
		for _, a in ipairs(accelerationHistory) do
			sum = sum + a
		end
		return sum / #accelerationHistory
	end
	local function getAverageAerialVelocity()
		if #aerialVelocityHistory == 0 then
			return Vector3.new(0, 0, 0)
		end
		local sum = Vector3.new(0, 0, 0)
		for _, vel in ipairs(aerialVelocityHistory) do
			sum = sum + Vector3.new(vel.X, 0, vel.Z)
		end
		return sum / #aerialVelocityHistory
	end
	local function getAverageVerticalVelocity()
		if #verticalVelocityHistory == 0 then
			return 0
		end
		local sum = 0
		for _, y in ipairs(verticalVelocityHistory) do
			sum = sum + y
		end
		return sum / #verticalVelocityHistory
	end
	local function detectMultiJump(currentYVel, wasRising)
		local t = tick()
		if lastYVelocity < -5 and currentYVel > UPWARD_VELOCITY_RESET_THRESHOLD then
			if t - lastJumpTime < MULTI_JUMP_DETECTION_WINDOW then
				return true
			end
			lastJumpTime = t
			return true
		end
		return false
	end
	local function isFallingFromHeight(currentPos, yVel)
		return (currentPos.Y - groundHeight > HIGH_JUMP_THRESHOLD) and yVel < FALLING_SPEED_THRESHOLD
	end
	local function isAerialStrafing()
		if #aerialVelocityHistory < 3 then
			return false
		end
		local dc = 0
		for i = 2, #aerialVelocityHistory do
			local v1 = Vector3.new(aerialVelocityHistory[i - 1].X, 0, aerialVelocityHistory[i - 1].Z)
			local v2 = Vector3.new(aerialVelocityHistory[i].X, 0, aerialVelocityHistory[i].Z)
			if v1.Magnitude > 3 and v2.Magnitude > 3 then
				if v1.Unit:Dot(v2.Unit) < STRAFE_DETECTION_THRESHOLD then
					dc = dc + 1
				end
			end
		end
		return dc >= 2
	end
	local function detectDirectionChange(currentVel)
		local horizontal = Vector3.new(currentVel.X, 0, currentVel.Z)
		if horizontal.Magnitude < 5 then
			return false
		end
		if previousDirection then
			local dot = previousDirection:Dot(horizontal.Unit)
			if dot < 0.5 then
				local t = tick()
				if t - lastDirectionChangeTime < DIRECTION_CHANGE_DETECTION_TIME then
					previousDirection = horizontal.Unit
					lastDirectionChangeTime = t
					return true
				end
				lastDirectionChangeTime = t
			end
		end
		previousDirection = horizontal.Unit
		return false
	end
	local function isErraticMovement()
		if #velocityHistory < 3 then
			return false
		end
		local changes = 0
		for i = 2, #velocityHistory do
			local v1 = Vector3.new(velocityHistory[i - 1].X, 0, velocityHistory[i - 1].Z)
			local v2 = Vector3.new(velocityHistory[i].X, 0, velocityHistory[i].Z)
			if v1.Magnitude > 5 and v2.Magnitude > 5 then
				if v1.Unit:Dot(v2.Unit) < 0.3 then
					changes = changes + 1
				end
			end
		end
		return changes >= ERRATIC_MOVEMENT_THRESHOLD
	end
	local function isInfiniteJumping()
		if #velocityHistory < 3 then
			return false
		end
		local yc = 0
		for i = 2, #velocityHistory do
			if math.abs(velocityHistory[i].Y - velocityHistory[i - 1].Y) > 15 then
				yc = yc + 1
			end
		end
		return yc >= 2
	end
	local function isJumpBoostCheat()
		return math.abs(targetVelocity.Y) > JUMPBOOST_Y_THRESHOLD and highYVelocityTime > JUMPBOOST_SUSTAINED_TIME
	end
	local function isExtremeJumpBoost()
		return math.abs(targetVelocity.Y) > EXTREME_JUMPBOOST_THRESHOLD
	end
	local function isFloating()
		return airborneTime > AIRBORNE_THRESHOLD and math.abs(targetVelocity.Y) > FLOAT_Y_THRESHOLD
	end
	local function checkAirborne(targetRoot)
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances = { targetPlayer.Character, LP.Character }
		local rayResult = workspace:Raycast(targetRoot.Position, Vector3.new(0, -100, 0), params)
		if rayResult then
			groundHeight = rayResult.Position.Y
			return false
		end
		return true
	end
	local function clampVelocityChange(newVel, oldVel, maxChange)
		local delta = newVel - oldVel
		if delta.Magnitude > maxChange then
			return oldVel + (delta.Unit * maxChange)
		end
		return newVel
	end
	local function smoothVelocity(current, target, alpha)
		return current:Lerp(target, alpha)
	end
	local function predictAerialPosition(currentPos, velocity, dt, isStrafing, isFastFalling, isMultiJump)
		local horizVel = Vector3.new(velocity.X, 0, velocity.Z)
		local vertVel = velocity.Y
		if isStrafing then
			local avgAerial = getAverageAerialVelocity()
			horizVel = Vector3.new(avgAerial.X, 0, avgAerial.Z) * AIR_CONTROL_FACTOR
		else
			horizVel = horizVel * AIR_CONTROL_FACTOR
		end
		horizVel = horizVel * AERIAL_VELOCITY_DECAY
		local gravityEffect = GRAVITY * GRAVITY_PREDICTION_WEIGHT
		if isMultiJump then
			gravityEffect = gravityEffect * 0.3
			vertVel = vertVel * 0.9
		end
		local verticalDisplacement
		if isFastFalling then
			verticalDisplacement = (vertVel * dt) - (0.5 * gravityEffect * 1.2 * dt * dt) - (FALLING_VERTICAL_LEAD * dt)
		else
			verticalDisplacement = (vertVel * dt) - (0.5 * gravityEffect * dt * dt)
		end
		if vertVel > RISING_THRESHOLD and not isMultiJump then
			verticalDisplacement = verticalDisplacement + (VERTICAL_POSITION_LEAD * dt)
		end
		return currentPos + horizVel * dt + Vector3.new(0, verticalDisplacement, 0)
	end
	local function predictServerPosition(
		currentPos,
		velocity,
		acceleration,
		ping,
		isQuickTurn,
		isAerial,
		isStrafing,
		isFastFalling,
		isMultiJump
	)
		local serverDelay = ping + SERVER_TICKRATE
		if isQuickTurn then
			serverDelay = serverDelay * QUICK_DIRECTION_CHANGE_MULTIPLIER
		end
		if isAerial then
			return predictAerialPosition(currentPos, velocity, serverDelay, isStrafing, isFastFalling, isMultiJump)
		end
		local predictedPos = currentPos + velocity * serverDelay
		if acceleration.Magnitude > 1 then
			predictedPos = predictedPos
				+ (acceleration * ACCELERATION_PREDICTION_WEIGHT) * (serverDelay * serverDelay * 0.5)
		end
		return predictedPos
	end
	local SPHERE_SMOOTH_SPEED = 15
	local function createPredictionSphere()
		if predictionSphere then
			predictionSphere:Destroy()
		end
		predictionSphere = Instance.new("Part")
		predictionSphere.Name = "PredictionSphere"
		predictionSphere.Shape = Enum.PartType.Ball
		predictionSphere.Size = Vector3.new(2, 2, 2)
		predictionSphere.Anchored = true
		predictionSphere.CanCollide = false
		predictionSphere.Material = Enum.Material.Neon
		predictionSphere.Color = Color3.fromRGB(208, 210, 213)
		predictionSphere.Transparency = 0.4
		local light = Instance.new("PointLight")
		light.Color = Color3.fromRGB(208, 210, 213)
		light.Range = 8
		light.Brightness = 2
		light.Parent = predictionSphere
		predictionSphere.Parent = workspace
		return predictionSphere
	end
	local function updatePredictionSphere(targetPosition, dt)
		if not predictionSphere then
			return
		end
		local alpha = math.min(1, dt * SPHERE_SMOOTH_SPEED)
		predictionSphere.CFrame = predictionSphere.CFrame:Lerp(CFrame.new(targetPosition), alpha)
	end
	local function updateRotationAngular(lookDirection, rootPart)
		if not rootPart then
			return
		end
		if lookDirection.Magnitude < 0.01 then
			return
		end
		local currentLook = rootPart.CFrame.LookVector
		local targetDir = lookDirection.Unit
		local axis = currentLook:Cross(targetDir)
		local angle = math.asin(math.clamp(axis.Magnitude, -1, 1))
		if axis.Magnitude > 0.01 then
			local rotSpeed = 80
			rootPart.AssemblyAngularVelocity = axis.Unit * angle * rotSpeed
		else
			rootPart.AssemblyAngularVelocity = Vector3.zero
		end
	end
	local circleConnection = nil
	local circleSafetyConn = nil
	local function getRivalHubAimbotBat(char)
		local equipped = char and char:FindFirstChildOfClass("Tool")
		if equipped then
			local name = equipped.Name:lower()
			if name:find("bat", 1, true) or name:find("slap", 1, true) then
				return equipped
			end
		end
		local backpack = LP:FindFirstChildOfClass("Backpack")
		if backpack then
			for _, tool in ipairs(backpack:GetChildren()) do
				if tool:IsA("Tool") then
					local name = tool.Name:lower()
					if name:find("bat", 1, true) or name:find("slap", 1, true) then
						return tool
					end
				end
			end
		end
		return nil
	end
	local function getRivalHubRenderCFrame(root)
		if not root then
			return nil
		end
		local ok, rendered = pcall(root.GetRenderCFrame, root)
		return ok and rendered or root.CFrame
	end
	local ADAPT_BP_ANG = "_AdaptBP_AngV"
	local ADAPT_BP_ATT = "_AdaptBP_Att"
	local ADAPT_BP_CLEAN = {
		"LockBAV",
		"LockAngVel",
		"LockBodyAtt",
		"BatLock",
		"LockBAVAtt",
		"AutoBatAtt",
		"AutoBatAV",
		"AntiBatDet",
		"AntiAim",
		"VelocityLock",
	}
	local ADAPT_BP_SWING_RANGE = 12
	local adaptBP = {
		equipped = false,
		target = nil,
		intendedVelocity = Vector3.zero,
		angularVelocity = nil,
		attachment = nil,
		respawnConn = nil,
	}
	_G.__RivalHubBubbleAimbotState = adaptBP
	local function adaptBPClean(root)
		if not root then
			return
		end
		pcall(function()
			for _, n in ipairs(ADAPT_BP_CLEAN) do
				local c = root:FindFirstChild(n)
				if c then
					c:Destroy()
				end
			end
			for _, child in ipairs(root:GetChildren()) do
				if child.Name ~= ADAPT_BP_ANG and child.Name ~= ADAPT_BP_ATT then
					local ln = child.Name:lower()
					if
						ln:find("lockb")
						or ln:find("lockangv")
						or ln:find("batlock")
						or ln:find("antiaim")
						or ln:find("velocitylock")
					then
						child:Destroy()
					end
				end
			end
		end)
	end
	local function adaptBPEnsureAngular(parent)
		pcall(function()
			local a = parent:FindFirstChild(ADAPT_BP_ANG)
			if a then
				a:Destroy()
			end
			local b = parent:FindFirstChild(ADAPT_BP_ATT)
			if b then
				b:Destroy()
			end
		end)
		local att = Instance.new("Attachment")
		att.Name = ADAPT_BP_ATT
		att.Parent = parent
		local angV = Instance.new("AngularVelocity")
		angV.Name = ADAPT_BP_ANG
		angV.Attachment0 = att
		angV.RelativeTo = Enum.ActuatorRelativeTo.World
		angV.MaxTorque = math.huge
		angV.AngularVelocity = Vector3.zero
		angV.Parent = parent
		adaptBP.attachment = att
		adaptBP.angularVelocity = angV
	end
	local function adaptBPRemoveAngular()
		pcall(function()
			if adaptBP.angularVelocity and adaptBP.angularVelocity.Parent then
				adaptBP.angularVelocity:Destroy()
			end
		end)
		pcall(function()
			if adaptBP.attachment and adaptBP.attachment.Parent then
				adaptBP.attachment:Destroy()
			end
		end)
		adaptBP.angularVelocity = nil
		adaptBP.attachment = nil
	end
	local function adaptBPFindBat()
		local char = LP.Character
		if not char then
			return nil
		end
		for _, child in ipairs(char:GetChildren()) do
			if child:IsA("Tool") then
				local n = child.Name:lower()
				if n:find("bat") or n:find("slap") then
					return child
				end
			end
		end
		local backpack = LP:FindFirstChildOfClass("Backpack")
		if backpack then
			for _, child in ipairs(backpack:GetChildren()) do
				if child:IsA("Tool") then
					local n = child.Name:lower()
					if n:find("bat") or n:find("slap") then
						return child
					end
				end
			end
		end
		return nil
	end
	local function adaptBPNearest(fromRoot)
		local best, bestDist = nil, math.huge
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= LP and plr.Character then
				local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
				local hum = plr.Character:FindFirstChildOfClass("Humanoid")
				if hrp and hum and hum.Health > 0 then
					local d = (hrp.Position - fromRoot.Position).Magnitude
					if d < bestDist then
						bestDist = d
						best = hrp
					end
				end
			end
		end
		return best, bestDist
	end
	startCircleCombat = function()
		if circleConnection then
			return
		end
		adaptBP.equipped = false
		adaptBP.target = nil
		adaptBP.intendedVelocity = Vector3.zero
		local c0 = LP.Character
		local r0 = c0 and c0:FindFirstChild("HumanoidRootPart")
		if r0 then
			adaptBPClean(r0)
			adaptBPEnsureAngular(r0)
		end
		circleConnection = RunService.Heartbeat:Connect(function()
			if not State.bypassBatEnabled then
				return
			end
			local char = LP.Character
			local humanoid = char and char:FindFirstChildOfClass("Humanoid")
			local root = char and char:FindFirstChild("HumanoidRootPart")
			if not root or not humanoid or humanoid.Health <= 0 then
				return
			end
			adaptBPClean(root)
			if not adaptBP.angularVelocity or not adaptBP.angularVelocity.Parent then
				adaptBPEnsureAngular(root)
			end
			if not adaptBP.equipped then
				adaptBP.equipped = true
				if not char:FindFirstChildOfClass("Tool") then
					local b = adaptBPFindBat()
					if b then
						pcall(function()
							humanoid:EquipTool(b)
						end)
					end
				end
			end
			local target, dist = adaptBPNearest(root)
			if not target then
				adaptBP.target = nil
				humanoid.AutoRotate = true
				if adaptBP.angularVelocity then
					adaptBP.angularVelocity.AngularVelocity = Vector3.zero
				end
				return
			end
			adaptBP.target = target
			local aimPos = target.Position + target.CFrame.LookVector * (target.Velocity.Magnitude < 0.1 and 1.5 or 5)
			local delta = aimPos - root.Position
			local flat = Vector3.new(delta.X, 0, delta.Z)
			humanoid.AutoRotate = false
			if delta.Magnitude > 0.01 and flat.Magnitude > 0.01 then
				local curY = root.Orientation.Y
				local yawD = (math.deg(math.atan2(-flat.X, -flat.Z)) - curY + 180) % 360 - 180
				local curX = root.Orientation.X
				local pitchD = (math.deg(math.atan2(delta.Y, flat.Magnitude)) - curX + 180) % 360 - 180
				local rotY = math.clamp(math.rad(yawD) * 40, -28, 28)
				local rotX = math.clamp(math.rad(pitchD) * 40, -28, 28)
				local yawR = math.rad(root.Orientation.Y)
				local fwd = Vector3.new(math.cos(yawR), 0, -math.sin(yawR))
				adaptBP.angularVelocity.AngularVelocity = Vector3.new(0, rotY, 0) + fwd * rotX
			else
				adaptBP.angularVelocity.AngularVelocity = Vector3.zero
			end
			local spd = tonumber(State.bypassBatSpeed) or tonumber(BYPASS_AIMBOT_SPEED) or 58
			if spd ~= spd or spd <= 0 or spd == math.huge then
				spd = 58
			end
			adaptBP.intendedVelocity = (flat.Magnitude > 0.1 and flat.Unit * spd or Vector3.zero)
				+ (math.abs(delta.Y) > 0.8 and Vector3.new(0, math.sign(delta.Y) * spd, 0) or Vector3.new(0, -2, 0))
			root.Velocity = adaptBP.intendedVelocity
			if flat.Magnitude > 0.5 then
				pcall(function()
					humanoid:Move(flat.Unit, false)
				end)
			end
			if dist <= ADAPT_BP_SWING_RANGE then
				local bat = char:FindFirstChildOfClass("Tool")
				if bat and isBatTool and isBatTool(bat) then
					pcall(function()
						bat:Activate()
						local re = bat:FindFirstChildWhichIsA("RemoteEvent")
						if re then
							re:FireServer()
						end
					end)
				end
			end
		end)
		circleSafetyConn = RunService.RenderStepped:Connect(function()
			if not State.bypassBatEnabled then
				return
			end
			local char = LP.Character
			local root = char and char:FindFirstChild("HumanoidRootPart")
			if not root then
				return
			end
			local v = root.Velocity
			if math.abs(v.X) > 350 or math.abs(v.Z) > 350 then
				root.Velocity = adaptBP.intendedVelocity
			end
			adaptBPClean(root)
		end)
		if not adaptBP.respawnConn then
			adaptBP.respawnConn = LP.CharacterAdded:Connect(function(character)
				task.wait(0.5)
				adaptBP.equipped = false
				adaptBP.target = nil
				if State.bypassBatEnabled then
					local root = character:WaitForChild("HumanoidRootPart", 5)
					if root then
						adaptBPClean(root)
						adaptBPEnsureAngular(root)
					end
				end
			end)
		end
	end
	stopCircleCombat = function()
		if circleConnection then
			circleConnection:Disconnect()
			circleConnection = nil
		end
		if circleSafetyConn then
			circleSafetyConn:Disconnect()
			circleSafetyConn = nil
		end
		adaptBP.equipped = false
		adaptBP.target = nil
		local char = LP.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if root then
			pcall(function()
				root.Velocity = root.Velocity * 0.3
			end)
		end
		if hum then
			hum.AutoRotate = true
		end
		if adaptBP.angularVelocity then
			pcall(function()
				adaptBP.angularVelocity.AngularVelocity = Vector3.zero
			end)
		end
		adaptBPRemoveAngular()
		if root then
			local a = root:FindFirstChild(ADAPT_BP_ANG)
			if a then
				a:Destroy()
			end
			local at = root:FindFirstChild(ADAPT_BP_ATT)
			if at then
				at:Destroy()
			end
		end
	end
end
function stopAimbotAdapt()
	State.bypassBatEnabled = false
	if stopCircleCombat then
		pcall(stopCircleCombat)
	end
	_aimbotConn = nil
	local char = LP.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum then
		hum.AutoRotate = (_prevAutoRotate == nil) and true or _prevAutoRotate
		hum.PlatformStand = false
		pcall(function()
			hum:ChangeState(Enum.HumanoidStateType.Running)
		end)
	end
	if root then
		root.AssemblyLinearVelocity = _V3new(0, -0.1, 0)
		root.AssemblyAngularVelocity = _V3zero
	end
	_prevAutoRotate = nil
	lastMoveDir = _V3zero
	_unsuppressBodyLock(true)
end
function startAimbotAdapt()
	State.bypassBatSpeed = tonumber(State.bypassBatSpeed) or tonumber(BYPASS_AIMBOT_SPEED) or 60
	State.bypassBatEnabled = true
	_suppressBodyLock()
	local hum0 = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
	if hum0 and _prevAutoRotate == nil then
		_prevAutoRotate = hum0.AutoRotate
	end
	startCircleCombat()
end
function disableAutoBat()
	autoBatEnabled = false
	if autoBatSetVisual then
		autoBatSetVisual(false)
	end
	if mobSetAutoBat then
		mobSetAutoBat(false)
	end
	stopAimbotAdapt()
	if _G.__ZeyHubbStopBypassBatV2 then
		pcall(_G.__ZeyHubbStopBypassBatV2)
	end
	if _G.__ZeyHubbStopBypassBatV3 then
		pcall(_G.__ZeyHubbStopBypassBatV3)
	end
	if BatAura and BatAura.refresh then
		pcall(BatAura.refresh)
	elseif _G.__ZeyHubbBatAuraRefresh then
		pcall(_G.__ZeyHubbBatAuraRefresh)
	end
end
function enableAutoBat()
	if autoLeftEnabled then
		autoLeftEnabled = false
		if autoLeftSetVisual then
			autoLeftSetVisual(false)
		end
		stopAutoLeft()
	end
	if autoRightEnabled then
		autoRightEnabled = false
		if autoRightSetVisual then
			autoRightSetVisual(false)
		end
		stopAutoRight()
	end
	autoBatEnabled = true
	if autoBatSetVisual then
		autoBatSetVisual(true)
	end
	if mobSetAutoBat then
		mobSetAutoBat(true)
	end
	local ver = _G.__ZeyHubbBypassBatVersion or "v1"
	if ver == "v3" then
		pcall(function()
			if stopAimbotAdapt then
				stopAimbotAdapt()
			end
		end)
		pcall(function()
			if _G.__ZeyHubbStopBypassBatV2 then
				_G.__ZeyHubbStopBypassBatV2()
			end
		end)
		if _G.__ZeyHubbStartBypassBatV3 then
			pcall(_G.__ZeyHubbStartBypassBatV3)
		end
	elseif ver == "v2" then
		pcall(function()
			if stopAimbotAdapt then
				stopAimbotAdapt()
			end
		end)
		pcall(function()
			if _G.__ZeyHubbStopBypassBatV3 then
				_G.__ZeyHubbStopBypassBatV3()
			end
		end)
		if _G.__ZeyHubbStartBypassBatV2 then
			pcall(_G.__ZeyHubbStartBypassBatV2)
		end
	else
		pcall(function()
			if _G.__ZeyHubbStopBypassBatV2 then
				_G.__ZeyHubbStopBypassBatV2()
			end
		end)
		pcall(function()
			if _G.__ZeyHubbStopBypassBatV3 then
				_G.__ZeyHubbStopBypassBatV3()
			end
		end)
		startAimbotAdapt()
	end
	if BatAura and BatAura.refresh then
		pcall(BatAura.refresh)
	elseif _G.__ZeyHubbBatAuraRefresh then
		pcall(_G.__ZeyHubbBatAuraRefresh)
	end
end
function findBat()
	local char = LP.Character
	if not char then
		return nil
	end
	for _, name in ipairs(BAT_COUNTER_SLAP_LIST) do
		local t = char:FindFirstChild(name)
		if t and t:IsA("Tool") then
			return t
		end
	end
	local bp = LP:FindFirstChildOfClass("Backpack")
	if bp then
		for _, name in ipairs(BAT_COUNTER_SLAP_LIST) do
			local t = bp:FindFirstChild(name)
			if t and t:IsA("Tool") then
				local hum = char:FindFirstChildOfClass("Humanoid")
				if hum then
					pcall(function()
						hum:EquipTool(t)
					end)
				end
				return t
			end
		end
	end
	for _, ch in ipairs(char:GetChildren()) do
		if ch:IsA("Tool") and (ch.Name:lower():find("bat") or ch.Name:lower():find("slap")) then
			return ch
		end
	end
	return nil
end
function isBatTool(tool)
	if not tool then
		return false
	end
	for _, name in ipairs(BAT_COUNTER_SLAP_LIST) do
		if tool.Name == name then
			return true
		end
	end
	return tool.Name:lower():find("bat") or tool.Name:lower():find("slap")
end
function findBatForCounter()
	local char = LP.Character
	if not char then
		return nil
	end
	local backpack = LP:FindFirstChildOfClass("Backpack")
	for _, name in ipairs(BAT_COUNTER_SLAP_LIST) do
		local tool = char:FindFirstChild(name) or (backpack and backpack:FindFirstChild(name))
		if tool then
			return tool
		end
	end
	for _, child in ipairs(char:GetChildren()) do
		if child:IsA("Tool") and (child.Name:lower():find("bat") or child.Name:lower():find("slap")) then
			return child
		end
	end
	if backpack then
		for _, child in ipairs(backpack:GetChildren()) do
			if child:IsA("Tool") and (child.Name:lower():find("bat") or child.Name:lower():find("slap")) then
				return child
			end
		end
	end
	return nil
end
function swingBatForCounter(bat, character)
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if bat.Parent ~= character and humanoid then
		pcall(function()
			humanoid:EquipTool(bat)
		end)
		task.wait(0.05)
	end
	local remote = bat:FindFirstChildOfClass("RemoteEvent") or bat:FindFirstChildOfClass("RemoteFunction")
	if remote and remote:IsA("RemoteEvent") then
		pcall(function()
			remote:FireServer()
		end)
		task.wait(0.1)
		pcall(function()
			remote:FireServer()
		end)
	else
		pcall(function()
			bat:Activate()
		end)
		task.wait(0.1)
		pcall(function()
			bat:Activate()
		end)
	end
end
batCounterDebounce = false
function stopBatCounter()
	if Conns.batCounter then
		Conns.batCounter:Disconnect()
		Conns.batCounter = nil
	end
	batCounterDebounce = false
end
function startBatCounter()
	if Conns.batCounter then
		return
	end
	Conns.batCounter = RunService.Heartbeat:Connect(function()
		if not batCounterEnabled then
			return
		end
		if batCounterDebounce then
			return
		end
		local character = LP.Character
		if not character then
			return
		end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if not humanoid then
			return
		end
		local state = humanoid:GetState()
		if
			state == Enum.HumanoidStateType.Physics
			or state == Enum.HumanoidStateType.Ragdoll
			or state == Enum.HumanoidStateType.FallingDown
		then
			batCounterDebounce = true
			_suppressBodyLock()
			task.spawn(function()
				task.wait(0.15)
				local bat = findBatForCounter()
				if bat then
					swingBatForCounter(bat, character)
				end
				task.wait(0.3)
				batCounterDebounce = false
				_unsuppressBodyLock(true)
			end)
		end
	end)
end
function findMedusa()
	local c = LP.Character
	if not c then
		return nil
	end
	for _, t in ipairs(c:GetChildren()) do
		if t:IsA("Tool") then
			local n = t.Name:lower()
			if n:find("medusa") or n:find("head") or n:find("stone") then
				return t
			end
		end
	end
	local bp = LP:FindFirstChild("Backpack")
	if bp then
		for _, t in ipairs(bp:GetChildren()) do
			if t:IsA("Tool") then
				local n = t.Name:lower()
				if n:find("medusa") or n:find("head") or n:find("stone") then
					return t
				end
			end
		end
	end
	return nil
end
function useMedusaCounter()
	if medusaDebounce then
		return
	end
	if _tick() - medusaLastUsed < MEDUSA_COOLDOWN then
		return
	end
	local c = LP.Character
	if not c then
		return
	end
	medusaDebounce = true
	local med = findMedusa()
	if not med then
		medusaDebounce = false
		return
	end
	if med.Parent ~= c then
		local hum2 = c:FindFirstChildOfClass("Humanoid")
		if hum2 then
			hum2:EquipTool(med)
		end
	end
	pcall(function()
		med:Activate()
	end)
	medusaLastUsed = _tick()
	medusaDebounce = false
end
function onAnchorChanged(part)
	return part:GetPropertyChangedSignal("Anchored"):Connect(function()
		if medusaCounterEnabled and part.Anchored and part.Transparency == 1 then
			useMedusaCounter()
		end
	end)
end
function setupMedusaCounter(char)
	for _, c in pairs(Conns.anchor) do
		pcall(function()
			c:Disconnect()
		end)
	end
	Conns.anchor = {}
	if not char or not medusaCounterEnabled then
		return
	end
	for _, part in ipairs(char:GetDescendants()) do
		if part:IsA("BasePart") then
			table.insert(Conns.anchor, onAnchorChanged(part))
		end
	end
	table.insert(
		Conns.anchor,
		char.DescendantAdded:Connect(function(part)
			if part:IsA("BasePart") then
				table.insert(Conns.anchor, onAnchorChanged(part))
			end
		end)
	)
end
function stopMedusaCounter()
	for _, c in pairs(Conns.anchor) do
		pcall(function()
			c:Disconnect()
		end)
	end
	Conns.anchor = {}
end
do
	_G.RivalMedusaSkinAssets = {
		Skull = {
			mesh = "rbxassetid://2050312704",
			tex = "rbxassetid://2050313393",
			scale = Vector3.new(1, 1, 1),
			c0 = CFrame.new(0, 0.65, -0.4) * CFrame.Angles(math.rad(330), 0, 0),
		},
		GoldenDesertEagle = {
			mesh = "rbxassetid://430251413",
			tex = "rbxassetid://435840335",
			scale = Vector3.new(0.01, 0.01, 0.01),
			c0 = CFrame.new(0, 0, -0.8) * CFrame.Angles(math.rad(330), math.rad(180), 0),
		},
		NeonSkull = {
			mesh = "rbxassetid://2050312704",
			tex = "rbxassetid://2050313393",
			scale = Vector3.new(1.15, 1.15, 1.15),
			c0 = CFrame.new(0, 0.7, -0.35) * CFrame.Angles(math.rad(330), 0, 0),
		},
		Crystal = {
			mesh = "rbxassetid://430251413",
			tex = "rbxassetid://435840335",
			scale = Vector3.new(0.012, 0.012, 0.012),
			c0 = CFrame.new(0, 0.05, -0.75) * CFrame.Angles(math.rad(320), math.rad(180), 0),
		},
		Bomb = {
			mesh = "rbxassetid://2050312704",
			tex = "rbxassetid://2050313393",
			scale = Vector3.new(0.85, 0.85, 0.85),
			c0 = CFrame.new(0, 0.55, -0.35) * CFrame.Angles(math.rad(340), 0, 0),
		},
	}
	_G.RivalMedusaSkin = _G.RivalMedusaSkin or "Default"
	local function isMedusaTool(tool)
		if not tool or not tool:IsA("Tool") then
			return false
		end
		local n = tool.Name:lower()
		return (n:find("medusa") or n:find("stone") or n:find("head")) and true or false
	end
	local function clearReplica(tool)
		local handle = tool and tool:FindFirstChild("Handle")
		if not handle then
			return
		end
		local rep = handle:FindFirstChild("RivalMedusaReplica")
		if rep then
			pcall(function()
				rep:Destroy()
			end)
		end
		for _, d in ipairs(tool:GetDescendants()) do
			if d:GetAttribute("RivalMedusaHidden") ~= nil then
				local orig = d:GetAttribute("RivalMedusaHidden")
				pcall(function()
					d.Transparency = orig
				end)
				pcall(function()
					d:SetAttribute("RivalMedusaHidden", nil)
				end)
			end
		end
	end
	local function hideOriginal(tool)
		for _, d in ipairs(tool:GetDescendants()) do
			if
				(d:IsA("BasePart") or d:IsA("Decal") or d:IsA("Texture"))
				and not d:FindFirstAncestor("RivalMedusaReplica")
				and not d:FindFirstAncestor("ShelMedusaBombSkin")
			then
				pcall(function()
					if d:GetAttribute("RivalMedusaHidden") == nil then
						d:SetAttribute("RivalMedusaHidden", d.Transparency)
					end
					d.Transparency = 1
				end)
			end
		end
	end
	local function buildReplica(tool, key)
		local data = _G.RivalMedusaSkinAssets[key]
		local handle = tool:FindFirstChild("Handle")
		if not data or not handle then
			return
		end
		local cur = handle:FindFirstChild("RivalMedusaReplica")
		if cur and cur:GetAttribute("SkinKey") == key then
			hideOriginal(tool)
			for _, d in ipairs(cur:GetDescendants()) do
				if d:IsA("BasePart") then
					if d.Transparency ~= 0 then
						d.Transparency = 0
					end
					if d.LocalTransparencyModifier ~= 0 then
						d.LocalTransparencyModifier = 0
					end
				end
			end
			return
		end
		clearReplica(tool)
		hideOriginal(tool)
		local m = Instance.new("Model")
		m.Name = "RivalMedusaReplica"
		m:SetAttribute("SkinKey", key)
		local p = Instance.new("Part")
		p.Name = "MainPart"
		p.CanCollide = false
		p.CanQuery = false
		p.CanTouch = false
		p.Massless = true
		p.Anchored = false
		p.Size = Vector3.new(1, 1, 1)
		p.Transparency = 0
		p.Parent = m
		local mesh = Instance.new("SpecialMesh")
		mesh.MeshType = Enum.MeshType.FileMesh
		mesh.MeshId = data.mesh
		mesh.TextureId = data.tex
		mesh.Scale = data.scale
		mesh.Parent = p
		local w = Instance.new("Motor6D")
		w.Part0 = handle
		w.Part1 = p
		w.C0 = data.c0
		w.Parent = p
		m.Parent = handle
	end
	function _G.RivalApplyMedusaSkin()
		local sk = _G.RivalMedusaSkin or "Default"
		local containers = {}
		if LP.Character then
			table.insert(containers, LP.Character)
		end
		local bp = LP:FindFirstChildOfClass("Backpack")
		if bp then
			table.insert(containers, bp)
		end
		for _, container in ipairs(containers) do
			for _, tool in ipairs(container:GetChildren()) do
				if isMedusaTool(tool) then
					if sk == "Default" then
						clearReplica(tool)
					else
						buildReplica(tool, sk)
					end
				end
			end
		end
	end
	function _G.RivalSetMedusaSkin(choice)
		if choice ~= "Default" and not _G.RivalMedusaSkinAssets[choice] then
			choice = "Default"
		end
		_G.RivalMedusaSkin = choice
		pcall(_G.RivalApplyMedusaSkin)
		if _G.ShelMedusaSkin and _G.ShelMedusaSkin.apply then
			pcall(_G.ShelMedusaSkin.apply)
		end
		if choice ~= "Default" then
			pcall(_G.RivalApplyMedusaSkin)
		end
	end
	task.spawn(function()
		while true do
			if (_G.RivalMedusaSkin or "Default") ~= "Default" then
				pcall(_G.RivalApplyMedusaSkin)
			end
			task.wait(0.6)
		end
	end)
	LP.CharacterAdded:Connect(function()
		task.wait(0.8)
		pcall(_G.RivalApplyMedusaSkin)
	end)
end
local DROP_ASCEND_DURATION = 0.2
local DROP_ASCEND_SPEED = 150
local _dropConn = nil
function stopDropBrainrot()
	dropActive = false
	if _dropConn then
		_dropConn:Disconnect()
		_dropConn = nil
	end
	for _, t in ipairs(dropConnections) do
		if type(t) == "thread" then
			pcall(task.cancel, t)
		elseif type(t) == "RBXScriptConnection" then
			pcall(t.Disconnect, t)
		end
	end
	dropConnections = {}
	local c = LP.Character
	if c then
		local root = c:FindFirstChild("HumanoidRootPart")
		if root then
			root.AssemblyLinearVelocity = _V3zero
		end
	end
	if dropBrainrotSetVisual then
		dropBrainrotSetVisual(false)
	end
	if mobSetDropBR then
		mobSetDropBR(false)
	end
end
function runDropBrainrot()
	if dropActive then
		return
	end
	local char = LP.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not root or not hum then
		return
	end
	if dropMode == 1 then
		local speedH = 0
		if root then
			local vel = root.AssemblyLinearVelocity
			speedH = _V3new(vel.X, 0, vel.Z).Magnitude
		end
		local cooldown = (speedH > 5) and 0.6 or 0.25
		if _tick() - lastDropTime < cooldown then
			return
		end
		lastDropTime = _tick()
		dropActive = true
		if dropBrainrotSetVisual then
			dropBrainrotSetVisual(true)
		end
		if mobSetDropBR then
			mobSetDropBR(true)
		end
		local wasAutoBat = false
		if autoBatEnabled then
			wasAutoBat = true
			disableAutoBat()
			if autoBatSetVisual then
				autoBatSetVisual(false)
			end
			if mobSetAutoBat then
				mobSetAutoBat(false)
			end
		end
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
					rp.FilterDescendantsInstances = { c }
					rp.FilterType = Enum.RaycastFilterType.Exclude
					local rr = workspace:Raycast(r.Position, _V3new(0, -2000, 0), rp)
					if rr then
						local off = (h and h.HipHeight or 2) + (r.Size.Y / 2)
						r.CFrame = _CFnew(r.Position.X, rr.Position.Y + off, r.Position.Z)
					end
					if h and h.Health > 0 then
						h:ChangeState(Enum.HumanoidStateType.Running)
					end
				end
			end
			if wasAutoBat then
				enableAutoBat()
				if autoBatSetVisual then
					autoBatSetVisual(true)
				end
				if mobSetAutoBat then
					mobSetAutoBat(true)
				end
			end
			if dropBrainrotSetVisual then
				dropBrainrotSetVisual(false)
			end
			if mobSetDropBR then
				mobSetDropBR(false)
			end
		end
		local flingThread = nil
		flingThread = task.spawn(function()
			local startTime = _tick()
			while dropActive and (_tick() - startTime) < 0.25 do
				RunService.Heartbeat:Wait()
				local c = LP.Character
				local r = c and c:FindFirstChild("HumanoidRootPart")
				if not r then
					break
				end
				local vel = r.AssemblyLinearVelocity
				vel = _V3new(0, vel.Y, 0)
				r.AssemblyLinearVelocity = vel * 10000 + _V3new(0, 10000, 0)
				RunService.RenderStepped:Wait()
				if r and r.Parent then
					r.AssemblyLinearVelocity = vel
				end
				RunService.Stepped:Wait()
				if r and r.Parent then
					r.AssemblyLinearVelocity = vel + _V3new(0, 0.1, 0)
				end
			end
			finishDrop(flingThread)
		end)
		table.insert(dropConnections, flingThread)
		task.delay(0.35, function()
			if dropActive then
				finishDrop(flingThread)
			end
		end)
		return
	end
	if autoBatEnabled then
		autoBatEnabled = false
		if autoBatSetVisual then
			autoBatSetVisual(false)
		end
		if mobSetAutoBat then
			mobSetAutoBat(false)
		end
		if stopAimbotAdapt then
			stopAimbotAdapt()
		end
	end
	dropActive = true
	if dropBrainrotSetVisual then
		dropBrainrotSetVisual(true)
	end
	if mobSetDropBR then
		mobSetDropBR(false)
	end
	local t0 = _tick()
	if _dropConn then
		_dropConn:Disconnect()
	end
	_dropConn = RunService.Heartbeat:Connect(function()
		local r = char and char:FindFirstChild("HumanoidRootPart")
		if not r then
			if _dropConn then
				_dropConn:Disconnect()
				_dropConn = nil
			end
			dropActive = false
			if dropBrainrotSetVisual then
				dropBrainrotSetVisual(false)
			end
			if mobSetDropBR then
				mobSetDropBR(false)
			end
			return
		end
		if _tick() - t0 >= DROP_ASCEND_DURATION then
			if _dropConn then
				_dropConn:Disconnect()
				_dropConn = nil
			end
			local rp = _RayParams_new()
			rp.FilterDescendantsInstances = { char }
			rp.FilterType = Enum.RaycastFilterType.Exclude
			local rr = workspace:Raycast(r.Position, _V3new(0, -2000, 0), rp)
			if rr then
				local hum2 = char:FindFirstChildOfClass("Humanoid")
				local off = ((hum2 and hum2.HipHeight) or 2) + (r.Size.Y / 2)
				r.CFrame = _CFnew(r.Position.X, rr.Position.Y + off, r.Position.Z)
				r.AssemblyLinearVelocity = _V3zero
			end
			dropActive = false
			if dropBrainrotSetVisual then
				dropBrainrotSetVisual(false)
			end
			if mobSetDropBR then
				mobSetDropBR(false)
			end
			return
		end
		r.Velocity = _V3new(r.Velocity.X, DROP_ASCEND_SPEED, r.Velocity.Z)
	end)
end
function executeDropWithToggle(setVisual)
	if dropActive then
		return
	end
	task.spawn(function()
		if setVisual then
			setVisual(true)
		end
		runDropBrainrot()
		while dropActive do
			task.wait()
		end
		task.wait(0.1)
		if setVisual then
			setVisual(false)
		end
	end)
end
local _alSaved = setmetatable({}, { __mode = "k" })
local _alDetached = {}
local _alAnimators = setmetatable({}, { __mode = "k" })
local _alStoppedTracks = setmetatable({}, { __mode = "k" })
local _alGeneration = 0
local _alScanCancel = nil
local _alConns = {}
local _alLightOrig = nil
local _alRunning = false
local AL_LOW_FLAGS = {
	{ "DFIntClusterSenderMaxJoinBandwidthBps", "2100000000" },
	{ "DFIntClusterSenderMaxUpdateBandwidthBps", "2100000000" },
	{ "DFIntServerFramesBetweenJoins", "1" },
	{ "DFIntRaknetBandwidthInfluxHundredthsPercentageV2", "10000" },
	{ "DFIntConnectionMTUSize", "1400" },
	{ "FIntRakNetResendBufferArrayLength", "1024" },
	{ "DFIntRakNetNakResendDelayMsMax", "1" },
	{ "DFIntWaitOnUpdateNetworkLoopEndedMS", "100" },
	{ "DFIntWaitOnRecvFromLoopEndedMS", "100" },
	{ "DFIntLargePacketQueueSizeCutoffMB", "1000" },
	{ "DFIntSendRakNetStatsInterval", "2147483647" },
	{ "DFIntRakNetLoopMs", "1" },
	{ "DFIntRakNetSelectTimeoutMs", "1" },
	{ "DFIntNetworkClusterPacketCacheNumParallelTasks", "8" },
	{ "DFIntReplicationDataCacheNumParallelTasks", "8" },
	{ "DFIntMegaReplicatorNumParallelTasks", "16" },
	{ "DFIntMaxProcessPacketsStepsPerCyclic", "512" },
	{ "DFIntMaxProcessPacketsStepsAccumulated", "0" },
	{ "DFIntMaxProcessPacketsJobScaling", "1000" },
	{ "DFIntClientPacketMaxFrameMicroseconds", "200000" },
	{ "DFIntClientPacketExcessMicroseconds", "10000" },
	{ "DFIntClientPacketMinMicroseconds", "1" },
	{ "DFIntClientPacketMaxDelayMs", "1" },
	{ "DFIntMaxWaitTimeBeforeForcePacketProcessMS", "1" },
	{ "DFIntMaxFrameBufferSize", "4" },
	{ "DFIntBufferCompressionThreshold", "100" },
	{ "DFIntOverrideISRReplicatorStepBandwidthBytes", "131072" },
	{ "DFIntTaskSchedulerJobInitThreads", "8" },
	{ "DFIntTaskSchedulerJobInGameThreads", "8" },
	{ "FIntTaskSchedulerAutoThreadLimit", "16" },
	{ "FIntTaskSchedulerAsyncTasksMinimumThreadCount", "4" },
	{ "DFIntRuntimeConcurrency", "16" },
	{ "FIntSimWorldTaskQueueParallelTasks", "20" },
	{ "DFIntHttpBatchLimit", "256" },
	{ "FIntHttpBatchLimit", "256" },
	{ "DFIntHttpCurlConnectionCacheSize", "512" },
	{ "FIntDefaultMeshCacheSizeMB", "512" },
	{ "DFIntMemCacheMaxCapacityMB", "256" },
	{ "DFIntNumAssetsMaxToPreload", "1" },
	{ "DFFlagEnableSoundPreloading", "false" },
	{ "FFlagSlimContentProvider", "true" },
	{ "DFFlagDebugSkipMeshVoxelizer", "true" },
	{ "DFFlagTextureQualityOverrideEnabled", "true" },
	{ "DFIntTextureQualityOverride", "0" },
	{ "FIntDebugTextureManagerSkipMips", "7" },
	{ "DFIntDebugLimitMinTextureResolutionWhenSkipMips", "8" },
	{ "FFlagTM2SkipMipsForUnstreamable2", "true" },
	{ "DFFlagDoNotSkipMipsBasedOnSystemMemoryPS", "true" },
	{ "FFlagRenderUseTextureManager224", "false" },
	{ "DFIntDebugFRMQualityLevelOverride", "1" },
	{ "DFFlagDebugPauseVoxelizer", "true" },
	{ "FFlagFastGPULightCulling3", "true" },
	{ "FIntRenderLocalLightFadeInMs", "0" },
	{ "FIntRenderLocalLightUpdatesMax", "1" },
	{ "FIntRenderShadowmapBias", "0" },
	{ "FIntSSAOMipLevels", "0" },
	{ "FIntDebugForceMSAASamples", "1" },
	{ "FIntDebugFRMOptionalMSAALevelOverride", "0" },
	{ "FIntRobloxGuiBlurIntensity", "0" },
	{ "FIntFRMMinGrassDistance", "0" },
	{ "FIntFRMMaxGrassDistance", "0" },
	{ "DFFlagCoreScriptTelemetry2", "false" },
	{ "DFFlagBrowserTrackerIdTelemetryEnabled", "false" },
	{ "FFlagPerfDataOnTelemetryV2", "false" },
	{ "FFlagSendRenderFidelityTelemetry2", "false" },
	{ "FFlagEnableTelemetryServiceMemoryCPUInfo", "false" },
	{ "DFIntTelemetryProfilerHundredthsPercentage", "0" },
	{ "FIntTelemetryProfilerFrequency", "0" },
	{ "FIntPerformanceTelemetryQueueProcessLimit", "0" },
	{ "DFIntContentProviderPreloadHangTelemetryHundredthsPercentage", "0" },
}
local function _alApplyLowFlags()
	local env = (getgenv and getgenv()) or _G
	local setter = rawget(env, "setfflag") or rawget(_G, "set_fflag")
	local getter = rawget(env, "getfflag") or rawget(_G, "get_fflag")
	if type(setter) ~= "function" then
		return
	end
	for _, flag in ipairs(AL_LOW_FLAGS) do
		local canSet = true
		if type(getter) == "function" then
			local ok, current = pcall(getter, flag[1])
			canSet = ok and current ~= nil
		end
		if canSet then
			pcall(setter, flag[1], tostring(flag[2]))
		end
	end
end
local function _alSaveLighting()
	if _alLightOrig then
		return
	end
	_alLightOrig = {
		Brightness = Lighting.Brightness,
		ClockTime = Lighting.ClockTime,
		OutdoorAmbient = Lighting.OutdoorAmbient,
		Ambient = Lighting.Ambient,
		GlobalShadows = Lighting.GlobalShadows,
		EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
		EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
		FogStart = Lighting.FogStart,
		FogEnd = Lighting.FogEnd,
	}
end
local function _alApplyLowPermanentSettings()
	pcall(function()
		settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
	end)
	pcall(function()
		UserSettings():GetService("UserGameSettings").SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1
	end)
	pcall(function()
		Lighting.GlobalShadows = false
		Lighting.EnvironmentDiffuseScale = 0.35
		Lighting.EnvironmentSpecularScale = 0.35
		Lighting.FogStart = 0
		Lighting.FogEnd = 1e10
		Lighting.Brightness = math.max(tonumber(Lighting.Brightness) or 2, 2.5)
		local amb = Lighting.Ambient
		local out = Lighting.OutdoorAmbient
		Lighting.Ambient = Color3.fromRGB(
			math.clamp(amb.R * 255 * 0.9 + 35, 0, 255),
			math.clamp(amb.G * 255 * 0.9 + 35, 0, 255),
			math.clamp(amb.B * 255 * 0.9 + 35, 0, 255)
		)
		Lighting.OutdoorAmbient = Color3.fromRGB(
			math.clamp(out.R * 255 * 0.9 + 40, 0, 255),
			math.clamp(out.G * 255 * 0.9 + 40, 0, 255),
			math.clamp(out.B * 255 * 0.9 + 40, 0, 255)
		)
	end)
	pcall(function()
		local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
		if atmosphere then
			atmosphere.Density = 0
			atmosphere.Glare = 0
			atmosphere.Haze = 0
		end
	end)
	pcall(function()
		local terrain = workspace:FindFirstChildOfClass("Terrain")
		if terrain then
			terrain.Decoration = false
			terrain.WaterWaveSize = 0
			terrain.WaterWaveSpeed = 0
			terrain.WaterReflectance = 0
			local clouds = terrain:FindFirstChildOfClass("Clouds")
			if clouds then
				clouds.Enabled = false
			end
		end
	end)
end
local function _alChange(object, property, value)
	pcall(function()
		local original = object[property]
		if original == value then
			return
		end
		object[property] = value
		local bucket = _alSaved[object]
		if not bucket then
			bucket = {}
			_alSaved[object] = bucket
		end
		if not bucket[property] then
			bucket[property] = { value = original }
		end
	end)
end
local function _alIsProtectedVisual(object)
	local char = LP.Character
	if char and (object == char or object:IsDescendantOf(char)) then
		return true
	end
	if object:GetAttribute("_AdaptDuelsSky") == true then
		return true
	end
	local parent = object
	while parent and parent ~= workspace do
		if parent:IsA("LayerCollector") or parent:IsA("GuiObject") or parent:IsA("GuiBase2d") then
			return true
		end
		local name = parent.Name or ""
		if
			name:match("^Crystal")
			or name:match("^Eclipse")
			or name:match("^ESP_")
			or name:match("^BloodHounds")
			or name:match("^RivalHub")
		then
			return true
		end
		parent = parent.Parent
	end
	return false
end
function applyAntiLagDerender(obj)
	pcall(function()
		if not _alRunning then
			return
		end
		if _alIsProtectedVisual(obj) then
			return
		end
		if obj:IsA("Terrain") then
			_alChange(obj, "Decoration", false)
			_alChange(obj, "WaterWaveSize", 0)
			_alChange(obj, "WaterWaveSpeed", 0)
			_alChange(obj, "WaterReflectance", 0)
			_alChange(obj, "WaterTransparency", 1)
		end
		if obj:IsA("BasePart") then
			_alChange(obj, "Material", Enum.Material.Plastic)
			_alChange(obj, "MaterialVariant", "")
			_alChange(obj, "Reflectance", 0)
			_alChange(obj, "CastShadow", false)
			if obj:IsA("MeshPart") then
				_alChange(obj, "TextureID", "")
				_alChange(obj, "RenderFidelity", Enum.RenderFidelity.Performance)
				_alChange(obj, "DoubleSided", false)
			elseif obj:IsA("PartOperation") then
				_alChange(obj, "RenderFidelity", Enum.RenderFidelity.Performance)
			end
		elseif obj:IsA("SpecialMesh") then
			_alChange(obj, "TextureId", "")
		elseif obj:IsA("SurfaceAppearance") then
			_alDetached[obj] = true
			_alChange(obj, "Parent", nil)
		elseif obj:IsA("Decal") or obj:IsA("Texture") then
			_alChange(obj, "Transparency", 1)
			_alChange(obj, "Texture", "")
		elseif obj:IsA("ParticleEmitter") then
			_alChange(obj, "Enabled", false)
			_alChange(obj, "Rate", 0)
			pcall(function()
				obj:Clear()
			end)
		elseif obj:IsA("Trail") then
			_alChange(obj, "Enabled", false)
			pcall(function()
				obj:Clear()
			end)
		elseif
			obj:IsA("Beam")
			or obj:IsA("Fire")
			or obj:IsA("Smoke")
			or obj:IsA("Sparkles")
			or obj:IsA("Light")
			or obj:IsA("PostEffect")
			or obj:IsA("Clouds")
		then
			_alChange(obj, "Enabled", false)
		elseif obj:IsA("Atmosphere") then
			_alChange(obj, "Density", 0)
			_alChange(obj, "Haze", 0)
			_alChange(obj, "Glare", 0)
		elseif obj:IsA("Sky") then
			for _, face in ipairs({
				"SkyboxBk",
				"SkyboxDn",
				"SkyboxFt",
				"SkyboxLf",
				"SkyboxRt",
				"SkyboxUp",
				"SunTextureId",
				"MoonTextureId",
			}) do
				_alChange(obj, face, "")
			end
			_alChange(obj, "StarCount", 0)
			_alChange(obj, "CelestialBodiesShown", false)
		elseif obj:IsA("Shirt") then
			_alChange(obj, "ShirtTemplate", "")
		elseif obj:IsA("Pants") then
			_alChange(obj, "PantsTemplate", "")
		elseif obj:IsA("ShirtGraphic") then
			_alChange(obj, "Graphic", "")
		elseif obj:IsA("Animator") then
			if not _alAnimators[obj] then
				local char = LP.Character
				if not (char and obj:IsDescendantOf(char)) then
					_alAnimators[obj] = true
					local token = _alGeneration
					local ok, conn = pcall(function()
						return obj.AnimationPlayed:Connect(function(track)
							if not _alRunning or _alGeneration ~= token then
								return
							end
							task.defer(function()
								if _alRunning and _alGeneration == token then
									pcall(function()
										track:Stop(0)
									end)
								end
							end)
						end)
					end)
					if ok then
						table.insert(_alConns, conn)
					end
					pcall(function()
						for _, track in ipairs(obj:GetPlayingAnimationTracks()) do
							if track.IsPlaying then
								_alStoppedTracks[track] =
									{ animator = obj, time = track.TimePosition, speed = track.Speed }
								track:Stop(0)
							end
						end
					end)
				end
			end
		end
	end)
end
function enableAntiLag()
	if _alRunning then
		return
	end
	_alRunning = true
	antiLagEnabled = true
	_alGeneration = _alGeneration + 1
	local token = _alGeneration
	_alSaveLighting()
	_alApplyLowFlags()
	_alApplyLowPermanentSettings()
	for _, delaySeconds in ipairs({ 2, 6, 12, 20 }) do
		task.delay(delaySeconds, function()
			if _alRunning and _alGeneration == token then
				_alApplyLowFlags()
			end
		end)
	end
	pcall(function()
		game:GetService("ReplicatedFirst"):RemoveDefaultLoadingScreen()
	end)
	table.insert(
		_alConns,
		workspace.DescendantAdded:Connect(function(obj)
			task.defer(function()
				if _alRunning and _alGeneration == token then
					pcall(applyAntiLagDerender, obj)
				end
			end)
		end)
	)
	table.insert(
		_alConns,
		Lighting.DescendantAdded:Connect(function(obj)
			task.defer(function()
				if _alRunning and _alGeneration == token then
					pcall(applyAntiLagDerender, obj)
				end
			end)
		end)
	)
	local function walkBatched(roots, apply, shouldContinue)
		task.spawn(function()
			local pending = {}
			for _, root in ipairs(roots) do
				if root then
					local ok, children = pcall(function()
						return root:GetChildren()
					end)
					if ok then
						for _, c in ipairs(children) do
							table.insert(pending, c)
						end
					end
				end
			end
			while #pending > 0 and _alRunning and _alGeneration == token and shouldContinue() do
				local deadline = os.clock() + 0.0008
				while #pending > 0 and os.clock() < deadline do
					local obj = table.remove(pending)
					pcall(apply, obj)
					local ok, children = pcall(function()
						return obj:GetChildren()
					end)
					if ok then
						for _, c in ipairs(children) do
							table.insert(pending, c)
						end
					end
				end
				RunService.Heartbeat:Wait()
			end
		end)
	end
	walkBatched({ workspace, Lighting }, applyAntiLagDerender, function()
		return _alRunning and _alGeneration == token
	end)
end
function disableAntiLag()
	if not _alRunning then
		antiLagEnabled = false
		return
	end
	_alRunning = false
	antiLagEnabled = false
	_alGeneration = _alGeneration + 1
	if _alScanCancel then
		pcall(_alScanCancel)
		_alScanCancel = nil
	end
	for _, conn in ipairs(_alConns) do
		pcall(function()
			conn:Disconnect()
		end)
	end
	_alConns = {}
	for object, properties in pairs(_alSaved) do
		for property, original in pairs(properties) do
			pcall(function()
				object[property] = original.value
			end)
		end
	end
	_alSaved = setmetatable({}, { __mode = "k" })
	_alDetached = {}
	_alAnimators = setmetatable({}, { __mode = "k" })
	for track, state in pairs(_alStoppedTracks) do
		pcall(function()
			if state.animator.Parent and not track.IsPlaying then
				track:Play(0, 1, state.speed)
				track.TimePosition = state.time
			end
		end)
	end
	_alStoppedTracks = setmetatable({}, { __mode = "k" })
	if _alLightOrig then
		pcall(function()
			Lighting.Brightness = _alLightOrig.Brightness
			Lighting.ClockTime = _alLightOrig.ClockTime
			Lighting.OutdoorAmbient = _alLightOrig.OutdoorAmbient
			Lighting.Ambient = _alLightOrig.Ambient
			Lighting.GlobalShadows = _alLightOrig.GlobalShadows
			Lighting.EnvironmentDiffuseScale = _alLightOrig.EnvironmentDiffuseScale
			Lighting.EnvironmentSpecularScale = _alLightOrig.EnvironmentSpecularScale
			Lighting.FogStart = _alLightOrig.FogStart
			Lighting.FogEnd = _alLightOrig.FogEnd
		end)
		_alLightOrig = nil
	end
end
function applyStretchFOV(val)
	local cam = workspace.CurrentCamera
	if cam then
		pcall(function()
			cam.FieldOfView = val
		end)
	end
end
function enableStretch()
	if stretchConn then
		return
	end
	stretchEnabled = true
	local cam = workspace.CurrentCamera
	if not cam then
		return
	end
	origFOV = cam.FieldOfView or 70
	applyStretchFOV(stretchFOV)
	stretchConn = RunService.RenderStepped:Connect(function()
		if not stretchEnabled then
			stretchConn:Disconnect()
			stretchConn = nil
			return
		end
		local c = workspace.CurrentCamera
		if c then
			c.CFrame = c.CFrame * _CFnew(0, 0, 0, 1, 0, 0, 0, 0.7, 0, 0, 0, 1)
		end
	end)
	if stretchFovConn then
		stretchFovConn:Disconnect()
	end
	stretchFovConn = RunService.RenderStepped:Connect(function()
		if stretchEnabled then
			applyStretchFOV(stretchFOV)
		else
			stretchFovConn:Disconnect()
			stretchFovConn = nil
		end
	end)
end
function disableStretch()
	stretchEnabled = false
	if stretchConn then
		stretchConn:Disconnect()
		stretchConn = nil
	end
	if stretchFovConn then
		stretchFovConn:Disconnect()
		stretchFovConn = nil
	end
	local cam = workspace.CurrentCamera
	if cam then
		pcall(function()
			cam.FieldOfView = origFOV or 70
		end)
	end
end
local function saveLightingState()
	if _originalLighting then
		return
	end
	_originalLighting = {
		Brightness = Lighting.Brightness,
		ClockTime = Lighting.ClockTime,
		OutdoorAmbient = Lighting.OutdoorAmbient,
		GlobalShadows = Lighting.GlobalShadows,
		FogEnd = Lighting.FogEnd,
		FogStart = Lighting.FogStart,
		FogColor = Lighting.FogColor,
		Ambient = Lighting.Ambient,
		ColorCorrection = nil,
		Bloom = nil,
	}
	for _, e in ipairs(Lighting:GetChildren()) do
		if e:IsA("ColorCorrectionEffect") then
			_originalLighting.ColorCorrection = {
				Enabled = e.Enabled,
				Brightness = e.Brightness,
				Contrast = e.Contrast,
				Saturation = e.Saturation,
				TintColor = e.TintColor,
			}
		elseif e:IsA("BloomEffect") then
			_originalLighting.Bloom =
				{ Enabled = e.Enabled, Intensity = e.Intensity, Size = e.Size, Threshold = e.Threshold }
		end
	end
end
local function restoreLightingState()
	if not _originalLighting then
		return
	end
	local old = _originalLighting
	Lighting.Brightness = old.Brightness
	Lighting.ClockTime = old.ClockTime
	Lighting.OutdoorAmbient = old.OutdoorAmbient
	Lighting.GlobalShadows = old.GlobalShadows
	Lighting.FogEnd = old.FogEnd
	Lighting.FogStart = old.FogStart
	Lighting.FogColor = old.FogColor
	Lighting.Ambient = old.Ambient
	if old.ColorCorrection then
		local cc = Lighting:FindFirstChildOfClass("ColorCorrectionEffect")
		if cc then
			cc.Enabled = old.ColorCorrection.Enabled
			cc.Brightness = old.ColorCorrection.Brightness
			cc.Contrast = old.ColorCorrection.Contrast
			cc.Saturation = old.ColorCorrection.Saturation
			cc.TintColor = old.ColorCorrection.TintColor
		end
	end
	if old.Bloom then
		local bloom = Lighting:FindFirstChildOfClass("BloomEffect")
		if bloom then
			bloom.Enabled = old.Bloom.Enabled
			bloom.Intensity = old.Bloom.Intensity
			bloom.Size = old.Bloom.Size
			bloom.Threshold = old.Bloom.Threshold
		end
	end
end
SKY_PRESETS_LIST = {
	"Off",
	"Night",
	"Aurora",
	"Sunset",
	"Galaxy",
	"Cyber",
	"Sakura",
	"Pink Night",
	"Blood Moon",
	"Emerald Dawn",
	"Volcanic",
	"Arctic",
	"Midnight Ocean",
	"Vaporwave",
	"Toxic",
	"Solar Eclipse",
	"Hellscape",
	"Heaven",
	"Storm",
	"Sunrise",
	"Deep Space",
	"Lavender Dream",
	"Inferno",
	"Mint Sky",
}
SKY_PRESETS = {
	["Off"] = { kind = "off" },
	["Night"] = {
		clock = 22,
		brightness = 2,
		ambient = { 110, 100, 130 },
		outAmb = { 120, 110, 140 },
		sky = { stars = 4000, moon = 18, sun = 0, moonTex = true },
		atm = { dens = 0.45, color = { 120, 60, 180 }, decay = { 60, 20, 100 }, glare = 0.5, haze = 1.2 },
	},
	["Aurora"] = {
		clock = 14,
		brightness = 3,
		ambient = { 150, 120, 150 },
		outAmb = { 160, 130, 150 },
		atm = { dens = 0.55, color = { 255, 80, 200 }, decay = { 255, 20, 150 }, glare = 2.5, haze = 3 },
		clouds = { cover = 0.7, dens = 0.7, color = { 255, 240, 250 } },
	},
	["Sunset"] = {
		clock = 17.2,
		brightness = 2.5,
		ambient = { 170, 120, 100 },
		outAmb = { 180, 130, 110 },
		sky = { stars = 0, sun = 25, moon = 0 },
		atm = { dens = 0.5, color = { 255, 130, 60 }, decay = { 255, 80, 30 }, glare = 2, haze = 2.5 },
		clouds = { cover = 0.55, dens = 0.55, color = { 255, 200, 140 } },
	},
	["Galaxy"] = {
		clock = 0,
		brightness = 1.5,
		ambient = { 70, 60, 100 },
		outAmb = { 80, 70, 110 },
		sky = { stars = 10000, moon = 30, sun = 0 },
		atm = { dens = 0.15, color = { 40, 20, 80 }, decay = { 20, 10, 50 }, glare = 0.3, haze = 0.5 },
	},
	["Cyber"] = {
		clock = 21,
		brightness = 2.2,
		ambient = { 90, 130, 170 },
		outAmb = { 100, 140, 180 },
		sky = { stars = 2000, moon = 12 },
		atm = { dens = 0.4, color = { 0, 200, 255 }, decay = { 150, 0, 255 }, glare = 2, haze = 2 },
		clouds = { cover = 0.4, dens = 0.6, color = { 100, 200, 255 } },
	},
	["Sakura"] = {
		clock = 11,
		brightness = 3.5,
		ambient = { 170, 150, 160 },
		outAmb = { 180, 160, 170 },
		sky = { sun = 8 },
		atm = { dens = 0.3, color = { 255, 200, 220 }, decay = { 255, 170, 200 }, glare = 1, haze = 1.5 },
		clouds = { cover = 0.6, dens = 0.4, color = { 255, 250, 252 } },
	},
	["Pink Night"] = {
		clock = 23,
		brightness = 2.2,
		ambient = { 120, 60, 110 },
		outAmb = { 140, 70, 120 },
		sky = { stars = 5000, moon = 22, sun = 0, moonTex = true },
		atm = { dens = 0.5, color = { 255, 80, 180 }, decay = { 140, 30, 100 }, glare = 0.7, haze = 1.4 },
		clouds = { cover = 0.3, dens = 0.5, color = { 180, 90, 150 } },
	},
	["Blood Moon"] = {
		clock = 22.5,
		brightness = 1.6,
		ambient = { 130, 40, 40 },
		outAmb = { 150, 50, 50 },
		sky = { stars = 1500, moon = 28, sun = 0, moonTex = true },
		atm = { dens = 0.6, color = { 220, 30, 30 }, decay = { 120, 10, 10 }, glare = 1.4, haze = 2 },
		clouds = { cover = 0.5, dens = 0.7, color = { 120, 30, 30 } },
	},
	["Emerald Dawn"] = {
		clock = 6.5,
		brightness = 2.8,
		ambient = { 130, 170, 140 },
		outAmb = { 140, 180, 150 },
		sky = { sun = 18, moon = 0, stars = 0 },
		atm = { dens = 0.4, color = { 80, 200, 140 }, decay = { 40, 150, 90 }, glare = 1.8, haze = 2.2 },
		clouds = { cover = 0.5, dens = 0.5, color = { 200, 255, 220 } },
	},
	["Volcanic"] = {
		clock = 19,
		brightness = 2,
		ambient = { 180, 80, 40 },
		outAmb = { 200, 90, 50 },
		sky = { stars = 200, sun = 12, moon = 0 },
		atm = { dens = 0.75, color = { 255, 60, 0 }, decay = { 180, 20, 0 }, glare = 3, haze = 3.5 },
		clouds = { cover = 0.8, dens = 0.9, color = { 120, 40, 20 } },
	},
	["Arctic"] = {
		clock = 9,
		brightness = 3.2,
		ambient = { 200, 220, 235 },
		outAmb = { 210, 230, 245 },
		sky = { sun = 10, stars = 0, moon = 0 },
		atm = { dens = 0.3, color = { 180, 220, 255 }, decay = { 140, 200, 240 }, glare = 1.5, haze = 1.8 },
		clouds = { cover = 0.7, dens = 0.6, color = { 250, 253, 255 } },
	},
	["Midnight Ocean"] = {
		clock = 1.5,
		brightness = 1.7,
		ambient = { 60, 90, 130 },
		outAmb = { 70, 100, 140 },
		sky = { stars = 6000, moon = 24, sun = 0, moonTex = true },
		atm = { dens = 0.5, color = { 20, 60, 140 }, decay = { 10, 30, 90 }, glare = 0.6, haze = 1.5 },
	},
	["Vaporwave"] = {
		clock = 19.5,
		brightness = 2.4,
		ambient = { 180, 120, 200 },
		outAmb = { 190, 130, 210 },
		sky = { stars = 1000, moon = 14 },
		atm = { dens = 0.45, color = { 255, 100, 220 }, decay = { 120, 60, 255 }, glare = 2.2, haze = 2.4 },
		clouds = { cover = 0.55, dens = 0.55, color = { 200, 150, 255 } },
	},
	["Toxic"] = {
		clock = 13,
		brightness = 2.5,
		ambient = { 140, 180, 80 },
		outAmb = { 150, 190, 90 },
		atm = { dens = 0.55, color = { 100, 220, 40 }, decay = { 60, 150, 20 }, glare = 1.8, haze = 2.6 },
		clouds = { cover = 0.65, dens = 0.7, color = { 180, 255, 120 } },
	},
	["Solar Eclipse"] = {
		clock = 12,
		brightness = 0.9,
		ambient = { 50, 40, 60 },
		outAmb = { 60, 50, 70 },
		sky = { stars = 3500, sun = 22, moon = 0 },
		atm = { dens = 0.5, color = { 255, 140, 40 }, decay = { 30, 20, 40 }, glare = 2.8, haze = 1.8 },
	},
	["Hellscape"] = {
		clock = 18,
		brightness = 1.8,
		ambient = { 200, 60, 30 },
		outAmb = { 220, 70, 40 },
		sky = { stars = 100, sun = 30, moon = 0 },
		atm = { dens = 0.85, color = { 255, 30, 0 }, decay = { 120, 0, 0 }, glare = 3.5, haze = 4 },
		clouds = { cover = 0.95, dens = 0.95, color = { 80, 20, 10 } },
	},
	["Heaven"] = {
		clock = 12,
		brightness = 4,
		ambient = { 240, 235, 210 },
		outAmb = { 250, 245, 220 },
		sky = { sun = 16, moon = 0, stars = 0 },
		atm = { dens = 0.25, color = { 255, 250, 220 }, decay = { 255, 240, 200 }, glare = 3, haze = 1.5 },
		clouds = { cover = 0.85, dens = 0.5, color = { 255, 255, 255 } },
	},
	["Storm"] = {
		clock = 15,
		brightness = 1.4,
		ambient = { 90, 90, 110 },
		outAmb = { 100, 100, 120 },
		sky = { stars = 0, sun = 6, moon = 0 },
		atm = { dens = 0.65, color = { 80, 90, 120 }, decay = { 40, 50, 80 }, glare = 0.5, haze = 3 },
		clouds = { cover = 0.95, dens = 0.95, color = { 60, 65, 80 } },
	},
	["Sunrise"] = {
		clock = 6.2,
		brightness = 2.8,
		ambient = { 220, 180, 130 },
		outAmb = { 230, 190, 140 },
		sky = { sun = 22, stars = 0, moon = 0 },
		atm = { dens = 0.45, color = { 255, 180, 100 }, decay = { 255, 140, 80 }, glare = 2.4, haze = 2.2 },
		clouds = { cover = 0.4, dens = 0.4, color = { 255, 220, 180 } },
	},
	["Deep Space"] = {
		clock = 0,
		brightness = 1,
		ambient = { 30, 25, 50 },
		outAmb = { 40, 35, 60 },
		sky = { stars = 15000, moon = 0, sun = 0 },
		atm = { dens = 0.08, color = { 15, 5, 40 }, decay = { 5, 0, 20 }, glare = 0.2, haze = 0.3 },
	},
	["Lavender Dream"] = {
		clock = 18.5,
		brightness = 2.6,
		ambient = { 180, 160, 220 },
		outAmb = { 190, 170, 230 },
		sky = { stars = 800, moon = 16, sun = 0 },
		atm = { dens = 0.4, color = { 200, 160, 255 }, decay = { 160, 120, 220 }, glare = 1.4, haze = 1.8 },
		clouds = { cover = 0.55, dens = 0.5, color = { 220, 200, 255 } },
	},
	["Inferno"] = {
		clock = 17.5,
		brightness = 2.2,
		ambient = { 220, 100, 40 },
		outAmb = { 235, 110, 50 },
		sky = { sun = 26, moon = 0, stars = 0 },
		atm = { dens = 0.6, color = { 255, 90, 20 }, decay = { 200, 40, 0 }, glare = 3, haze = 3.2 },
		clouds = { cover = 0.7, dens = 0.7, color = { 200, 80, 40 } },
	},
	["Mint Sky"] = {
		clock = 10,
		brightness = 3.2,
		ambient = { 180, 230, 210 },
		outAmb = { 190, 240, 220 },
		sky = { sun = 10 },
		atm = { dens = 0.32, color = { 150, 255, 210 }, decay = { 100, 220, 180 }, glare = 1.6, haze = 1.6 },
		clouds = { cover = 0.55, dens = 0.45, color = { 240, 255, 250 } },
	},
}
local function _vC3(t)
	return Color3.fromRGB(t[1], t[2], t[3])
end
function _v4mpClearSky()
	for _, child in ipairs(Lighting:GetChildren()) do
		if child:GetAttribute("_AdaptDuelsSky") then
			pcall(function()
				child:Destroy()
			end)
		end
	end
	local terrain = workspace:FindFirstChildOfClass("Terrain")
	if terrain then
		for _, child in ipairs(terrain:GetChildren()) do
			if child:GetAttribute("_AdaptDuelsSky") then
				pcall(function()
					child:Destroy()
				end)
			end
		end
	end
end
function applyCustomSky(mode)
	_v4mpClearSky()
	local preset = SKY_PRESETS[mode]
	if not preset or preset.kind == "off" then
		Lighting.ClockTime = 14
		Lighting.Brightness = 2
		Lighting.OutdoorAmbient = Color3.fromRGB(127, 127, 127)
		Lighting.Ambient = Color3.fromRGB(127, 127, 127)
		Lighting.FogEnd = 100000
		Lighting.GlobalShadows = true
		skyTheme = "Off"
		return
	end
	Lighting.FogStart = 0
	Lighting.FogEnd = 100000
	Lighting.FogColor = Color3.fromRGB(200, 200, 200)
	Lighting.ColorShift_Top = Color3.fromRGB(55, 145, 245)
	Lighting.ColorShift_Bottom = Color3.fromRGB(55, 145, 245)
	Lighting.GlobalShadows = true
	Lighting.ClockTime = preset.clock or 14
	Lighting.Brightness = math.clamp(tonumber(preset.brightness) or 2, 1.2, 2.8)
	if preset.outAmb then
		Lighting.OutdoorAmbient = _vC3(preset.outAmb)
	end
	if preset.ambient then
		Lighting.Ambient = _vC3(preset.ambient)
	end
	local amb = Lighting.Ambient
	local out = Lighting.OutdoorAmbient
	local function softLift(c, floor)
		local r = math.clamp(c.R * 255 * 0.92 + floor * 0.15, 0, 255)
		local g = math.clamp(c.G * 255 * 0.92 + floor * 0.15, 0, 255)
		local b = math.clamp(c.B * 255 * 0.92 + floor * 0.15, 0, 255)
		return Color3.fromRGB(r, g, b)
	end
	Lighting.Ambient = softLift(amb, 40)
	Lighting.OutdoorAmbient = softLift(out, 45)
	if preset.sky then
		local skyInst = Instance.new("Sky")
		skyInst:SetAttribute("_AdaptDuelsSky", true)
		if preset.sky.stars then
			skyInst.StarCount = preset.sky.stars
		end
		if preset.sky.moon then
			skyInst.MoonAngularSize = preset.sky.moon
		end
		if preset.sky.sun then
			skyInst.SunAngularSize = preset.sky.sun
		end
		if preset.sky.moonTex then
			skyInst.MoonTextureId = "rbxasset://sky/moon.jpg"
		end
		skyInst.Parent = Lighting
	end
	if preset.atm then
		local atm = Instance.new("Atmosphere")
		atm:SetAttribute("_AdaptDuelsSky", true)
		atm.Density = math.clamp((preset.atm.dens or 0.3) * 0.55, 0.05, 0.45)
		atm.Color = _vC3(preset.atm.color)
		atm.Decay = _vC3(preset.atm.decay)
		atm.Glare = math.clamp((preset.atm.glare or 1) * 0.45, 0, 1.2)
		atm.Haze = math.clamp((preset.atm.haze or 1) * 0.5, 0, 2)
		atm.Parent = Lighting
	end
	local terrain = workspace:FindFirstChildOfClass("Terrain")
	if preset.clouds and terrain then
		local clouds = Instance.new("Clouds")
		clouds:SetAttribute("_AdaptDuelsSky", true)
		clouds.Cover = preset.clouds.cover or 0.5
		clouds.Density = preset.clouds.dens or 0.5
		clouds.Color = _vC3(preset.clouds.color)
		clouds.Parent = terrain
	end
	skyTheme = mode
end
function enableVividGraphics()
	if vividGraphicsEnabled and #_vividEffects > 0 then
		return
	end
	vividGraphicsEnabled = true
	for _, eff in ipairs(_vividEffects) do
		pcall(function()
			eff:Destroy()
		end)
	end
	_vividEffects = {}
	local color = Instance.new("ColorCorrectionEffect")
	color.Parent = Lighting
	color.Saturation = 0.6
	color.Contrast = 0.4
	color.Brightness = 0.05
	color.TintColor = Color3.fromRGB(255, 240, 220)
	table.insert(_vividEffects, color)
	local bloom = Instance.new("BloomEffect")
	bloom.Parent = Lighting
	bloom.Intensity = 0.8
	bloom.Size = 24
	bloom.Threshold = 1
	table.insert(_vividEffects, bloom)
	local atmosphere = Instance.new("Atmosphere")
	atmosphere.Parent = Lighting
	atmosphere.Density = 0.3
	atmosphere.Offset = 0.25
	atmosphere.Color = Color3.fromRGB(230, 232, 235)
	atmosphere.Decay = Color3.fromRGB(106, 112, 125)
	atmosphere.Glare = 0.2
	atmosphere.Haze = 1
	table.insert(_vividEffects, atmosphere)
	local sun = Instance.new("SunRaysEffect")
	sun.Parent = Lighting
	sun.Intensity = 0.2
	sun.Spread = 0.8
	table.insert(_vividEffects, sun)
	local dof = Instance.new("DepthOfFieldEffect")
	dof.Parent = Lighting
	dof.FocusDistance = 25
	dof.InFocusRadius = 10
	dof.NearIntensity = 0.2
	dof.FarIntensity = 0.4
	table.insert(_vividEffects, dof)
	task.spawn(function()
		while vividGraphicsEnabled and color and color.Parent do
			color.Contrast = 0.35 + math.sin(tick() * 2) * 0.05
			task.wait(0.03)
		end
	end)
end
function disableVividGraphics()
	vividGraphicsEnabled = false
	for _, eff in ipairs(_vividEffects) do
		pcall(function()
			eff:Destroy()
		end)
	end
	_vividEffects = {}
end
function toggleVividGraphics(on)
	if on then
		enableVividGraphics()
	else
		disableVividGraphics()
	end
	saveAllSettings(true)
end
function applyHideButtons(state)
	hideButtonsEnabled = state
	applyMobileButtonVisibility()
end
function toggleHideButtons(on)
	applyHideButtons(on)
	if setHideButtonsVisual then
		setHideButtonsVisual(on)
	end
	saveAllSettings(true)
end
function paintFloatingBtn(btnFrame, active)
	if not btnFrame then
		return
	end
	local c = selectedColor or (type(getThemeColor) == "function" and getThemeColor()) or Color3.fromRGB(80, 170, 255)
	local bright = c:Lerp(Color3.new(1, 1, 1), 0.35)
	local mid = c
	local dim = c:Lerp(Color3.new(0, 0, 0), 0.25)
	local bg = btnFrame:FindFirstChild("BtnGrad")
	local label = btnFrame:FindFirstChild("TextLabel")
	local stroke = btnFrame:FindFirstChild("NormalStroke") or btnFrame:FindFirstChildOfClass("UIStroke")
	local accent = btnFrame:FindFirstChild("AccentBar")
	if accent then
		accent:Destroy()
	end
	local shine = btnFrame:FindFirstChild("ActiveShine")
	if shine then
		shine:Destroy()
	end
	local ring = btnFrame:FindFirstChild("ActiveRing")
	if ring then
		ring:Destroy()
	end
	btnFrame.Size = UDim2.new(0, 62, 0, 62)
	btnFrame.BackgroundTransparency = 0
	btnFrame.BorderSizePixel = 0
	btnFrame.ClipsDescendants = true
	local corner = btnFrame:FindFirstChildOfClass("UICorner")
	if corner then
		corner.CornerRadius = UDim.new(0, 16)
	end
	if bg then
		bg.Enabled = true
		bg.Rotation = 90
		if active then
			btnFrame.BackgroundColor3 = mid
			bg.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0.00, bright),
				ColorSequenceKeypoint.new(0.40, mid),
				ColorSequenceKeypoint.new(1.00, dim),
			})
		else
			btnFrame.BackgroundColor3 = dim
			bg.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0.00, dim:Lerp(Color3.new(1, 1, 1), 0.15)),
				ColorSequenceKeypoint.new(0.50, dim),
				ColorSequenceKeypoint.new(1.00, dim:Lerp(Color3.new(0, 0, 0), 0.2)),
			})
		end
	end
	if stroke then
		if active then
			stroke.Color = bright
			stroke.Thickness = 2.4
			stroke.Transparency = 0.05
		else
			stroke.Color = c:Lerp(Color3.fromRGB(150, 115, 30), 0.3)
			stroke.Thickness = 1.3
			stroke.Transparency = 0.3
		end
	end
	if label then
		label.TextColor3 = active and Color3.fromRGB(25, 18, 0) or Color3.fromRGB(45, 32, 5)
		label.Font = Enum.Font.GothamBlack
		label.TextStrokeTransparency = 1
	end
	local us = btnFrame:FindFirstChild("BtnUIScale")
	if not us then
		us = Instance.new("UIScale")
		us.Name = "BtnUIScale"
		us.Parent = btnFrame
	end
	us.Scale = active and 1.06 or 1
end
function applyFloatingButtonScale()
	for _, uiScale in ipairs(_floatingUIScales) do
		if uiScale and uiScale.Parent then
			uiScale.Scale = floatingButtonScale
		end
	end
end
local function drag(f, dragZoneHeight)
	local dn, ds, sp, di = false, nil, nil, nil
	local endConn = nil
	local zone = dragZoneHeight or 99999
	local function stopDrag()
		local wasDragging = dn
		dn = false
		di = nil
		if endConn then
			endConn:Disconnect()
			endConn = nil
		end
		if wasDragging then
			task.defer(function()
				pcall(saveAllSettings)
			end)
		end
	end
	f.InputBegan:Connect(function(i)
		if uiLocked then
			return
		end
		if _isDraggingButton then
			return
		end
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			local framePos = f.AbsolutePosition
			if i.Position.Y > framePos.Y + zone then
				return
			end
			dn = true
			ds = i.Position
			sp = f.Position
			if endConn then
				endConn:Disconnect()
			end
			endConn = i.Changed:Connect(function()
				if i.UserInputState == Enum.UserInputState.End then
					stopDrag()
				end
			end)
		end
	end)
	f.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			stopDrag()
		end
	end)
	UIS.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			stopDrag()
		end
	end)
	f.InputChanged:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
			di = i
		end
	end)
	UIS.InputChanged:Connect(function(i)
		if i == di and dn then
			if uiLocked then
				stopDrag()
				return
			end
			if _isDraggingButton then
				return
			end
			if not ds or not sp then
				return
			end
			local nX = sp.X.Offset + (i.Position.X - ds.X)
			local nY = sp.Y.Offset + (i.Position.Y - ds.Y)
			f.Position = UDim2.new(sp.X.Scale, nX, sp.Y.Scale, nY)
		end
	end)
end
_G.__ZeyHubbDragFrame = drag
_G.__RivalHubSpeedEngine = _G.__RivalHubSpeedEngine or { started = false, conn = nil }
_G.__RivalHubSpeedEngine.signal = nil
do
	_G.__RivalHubSpeedEngine.signal = RunService.RenderStepped
end
local function _spd_isRagdollState(hum)
	if not hum then
		return true
	end
	local st = hum:GetState()
	return hum.PlatformStand
		or st == Enum.HumanoidStateType.Physics
		or st == Enum.HumanoidStateType.Ragdoll
		or st == Enum.HumanoidStateType.FallingDown
end
local function _spd_shouldUseStealSpeed(_isStealing)
	return speedMode == true
end
local function _spd_getSelectedBoostSpeed()
	if laggerToggled or laggerCarryToggled then
		return LAGGER_SPEED
	end
	return NS
end
local function _spd_getSelectedStealSpeed()
	if laggerCarryToggled then
		return LAGGER_CARRY_SPEED
	end
	if laggerToggled then
		return LAGGER_SPEED
	end
	return CS
end
local function _spd_getTargetSpeed(isStealing)
	if _spd_shouldUseStealSpeed(isStealing) then
		return _spd_getSelectedStealSpeed()
	end
	return _spd_getSelectedBoostSpeed()
end
local function _spd_resetMovement()
	lastMoveDir = _V3zero
	_s2VelState.v = _V3new(0, _s2VelState.v.Y or 0, 0)
end
local function _spd_stop()
	if _G.__RivalHubSpeedEngine.conn then
		_G.__RivalHubSpeedEngine.conn:Disconnect()
		_G.__RivalHubSpeedEngine.conn = nil
	end
	_spd_resetMovement()
end
local function _spd_start()
	_spd_stop()
	_G.__RivalHubSpeedEngine.started = true
	_G.__RivalHubSpeedEngine.acc = 0
	_G.__RivalHubSpeedEngine.conn = _G.__RivalHubSpeedEngine.signal:Connect(function(dt)
		_G.__RivalHubSpeedEngine.acc = (_G.__RivalHubSpeedEngine.acc or 0) + (dt or 0)
		if _G.__RivalHubSpeedEngine.acc < 0.016 then
			return
		end
		_G.__RivalHubSpeedEngine.acc = 0
		local character = LP.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		local root = character and character:FindFirstChild("HumanoidRootPart")
		if not humanoid or not root or humanoid.Health <= 0 then
			return
		end
		if
			autoBatEnabled
			or autoLeftEnabled
			or autoRightEnabled
			or dropActive
			or _G.IsDropping
			or (_G.__RivalHubIsBatV2 and _G.__RivalHubIsBatV2())
		then
			_spd_resetMovement()
			return
		end
		if _spd_isRagdollState(humanoid) then
			lastMoveDir = _V3zero
			return
		end
		if _s2VelState.root ~= root or not _velChecked[root] then
			lastMoveDir = _V3zero
			_setupVelChecked(character)
			_hookVelHRP(root)
		end
		local direction
		if humanoid.MoveDirection.Magnitude > 0 then
			lastMoveDir = humanoid.MoveDirection
			direction = humanoid.MoveDirection
		elseif lastMoveDir.Magnitude > 0 then
			for key in pairs(MOVE_KEYS) do
				if UIS:IsKeyDown(key) then
					direction = lastMoveDir
					break
				end
			end
		end
		local selectedSpeed = _spd_getTargetSpeed(LP:GetAttribute("Stealing") == true)
		_applyVelocitySpeed(direction, tonumber(selectedSpeed) or 16, root)
	end)
end
local function _spd_applyNow()
	local character = LP.Character
	local hum = character and character:FindFirstChildOfClass("Humanoid")
	local root = character and character:FindFirstChild("HumanoidRootPart")
	if not hum or not root or hum.Health <= 0 or _spd_isRagdollState(hum) then
		return
	end
	local direction = hum.MoveDirection.Magnitude > 0.05 and hum.MoveDirection or nil
	_applyVelocitySpeed(direction, _spd_getTargetSpeed(LP:GetAttribute("Stealing") == true), root)
end
local function _spd_refresh()
	_spd_start()
end
_G.__RivalHubRefreshSpeedEngine = _spd_refresh
_G.__RivalHubStopSpeedEngine = _spd_stop
_G.__RivalHubApplySpeedNow = _spd_applyNow
pcall(_spd_start)
LP.CharacterAdded:Connect(function(character)
	task.wait(0.5)
	_spd_resetMovement()
	local root = character:WaitForChild("HumanoidRootPart", 5)
	if root then
		_setupVelChecked(character)
		_hookVelHRP(root)
	end
	_spd_start()
end)
LP.CharacterRemoving:Connect(function()
	_spd_stop()
	_s2VelState.root = nil
end)
function setupMovementAndIndicators(char)
	if steppedConn then
		steppedConn:Disconnect()
		steppedConn = nil
	end
	if movementLoop then
		movementLoop:Disconnect()
		movementLoop = nil
	end
	local ccAcc = 0
	steppedConn = RunService.Heartbeat:Connect(function(dt)
		ccAcc = ccAcc + dt
		if ccAcc < 0.05 then
			return
		end
		ccAcc = 0
		local plist = _GetPlayersCached()
		for i = 1, #plist do
			local p = plist[i]
			if p ~= LP then
				local ch = p.Character
				if ch then
					local parts = ch:GetChildren()
					for j = 1, #parts do
						local part = parts[j]
						if part:IsA("BasePart") and part.CanCollide then
							part.CanCollide = false
						end
					end
				end
			end
		end
	end)
	movementLoop = RunService.RenderStepped:Connect(function()
		local char2 = LP.Character
		if not char2 then
			return
		end
		local hum = char2:FindFirstChildOfClass("Humanoid")
		local hrp = char2:FindFirstChild("HumanoidRootPart")
		if not hum or not hrp then
			return
		end
		if not autoBatEnabled and not autoLeftEnabled and not autoRightEnabled then
			if _isRagdollState(hum) then
				lastMoveDir = _V3zero
			else
				local md = hum.MoveDirection
				if md.Magnitude > 0 then
					lastMoveDir = md
				end
			end
		end
		if speedLabel then
			local displaySpeed = getActiveMoveSpeed()
			speedLabel.Text = string.format("%.1f  -  %s", displaySpeed, getSpeedModeName())
		end
	end)
	setupSpeedIndicator(char)
	startEnemySpeed()
end
function toggleLockUI(state)
	if state == nil then
		uiLocked = not uiLocked
	else
		uiLocked = state
	end
	uiLocked = uiLocked == true
	mobileButtonsLocked = uiLocked
	if setLockUIVisual then
		setLockUIVisual(uiLocked)
	end
	if not uiLocked then
		pcall(function()
			if main then
				main.Active = true
			end
			if scriptHeader then
				scriptHeader.Active = true
			end
		end)
	end
end
function disableAllAimbots()
	if autoBatEnabled then
		disableAutoBat()
		if autoBatSetVisual then
			autoBatSetVisual(false)
		end
		if mobSetAutoBat then
			mobSetAutoBat(false)
		end
	end
end
function stopAllBackgroundTasks()
	if movementLoop then
		movementLoop:Disconnect()
		movementLoop = nil
	end
	if steppedConn then
		steppedConn:Disconnect()
		steppedConn = nil
	end
	stopEnemySpeed()
	if stretchEnabled then
		disableStretch()
	end
	if stretchConn then
		stretchConn:Disconnect()
		stretchConn = nil
	end
	if stretchFovConn then
		stretchFovConn:Disconnect()
		stretchFovConn = nil
	end
	if AntiRagdollV1.isRunning() then
		AntiRagdollV1.stop()
	end
	if AntiRagdollV2.Enabled then
		stopAntiRagdollV2()
	end
	if _G.__RivalHubAutoCarryStop then
		pcall(_G.__RivalHubAutoCarryStop)
	end
	if antiDieEnabled then
		AntiDieModule.stop()
	end
	if antiBatEnabled then
		stopAntiBat()
	end
	if antiFlingEnabled then
		stopAntiFling()
	end
	stopBatCounter()
	stopMedusaCounter()
	stopAutoSteal()
	disableAutoBat()
	stopAutoLeft()
	stopAutoRight()
	if _G.__RivalHubStopBatV2 then
		pcall(_G.__RivalHubStopBatV2)
	end
	if TPBatState and TPBatState.enabled and tpBatSetEnabled then
		pcall(tpBatSetEnabled, false)
	end
	if unwalkEnabled then
		stopUnwalk()
	end
	if antiLagEnabled then
		disableAntiLag()
	end
	if espEnabled then
		toggleESP(false)
	end
	if espLineEnabled then
		stopESPLine()
	end
	if dropActive then
		stopDropBrainrot()
	end
	if bodyLockEnabled then
		stopBodyLock()
	end
	_blSuppressCount = 0
	_blWasEnabled = false
	if _blRestoreTimer then
		pcall(task.cancel, _blRestoreTimer)
		_blRestoreTimer = nil
	end
	if _bodyLockConn then
		_bodyLockConn:Disconnect()
		_bodyLockConn = nil
	end
	for _, t in ipairs(dropConnections) do
		if type(t) == "thread" then
			pcall(task.cancel, t)
		elseif type(t) == "RBXScriptConnection" then
			pcall(t.Disconnect, t)
		end
	end
	dropConnections = {}
	dropActive = false
	alPhase = 1
	arPhase = 1
	lastDropTime = 0
	medusaDebounce = false
	medusaLastUsed = 0
	if _G.__RivalHubStopSpeedEngine then
		pcall(_G.__RivalHubStopSpeedEngine)
	end
end
local _rivalHubSaveState = { lastAt = 0, queued = false, writing = false, dirty = false, revision = 0, retryCount = 0 }
local function resolveRivalHubFileApi()
	local env = (type(getgenv) == "function" and getgenv()) or _G
	local synApi = rawget(env, "syn") or rawget(_G, "syn")
	local readCandidates = { rawget(env, "readfile"), synApi and synApi.readfile, rawget(_G, "readfile") }
	local writeCandidates = { rawget(env, "writefile"), synApi and synApi.writefile, rawget(_G, "writefile") }
	local readFn, writeFn
	for _, fn in ipairs(readCandidates) do
		if type(fn) == "function" then
			readFn = fn
			break
		end
	end
	for _, fn in ipairs(writeCandidates) do
		if type(fn) == "function" then
			writeFn = fn
			break
		end
	end
	return readFn, writeFn
end
local function rivalHubFileExists(path)
	local readFn = resolveRivalHubFileApi()
	if not readFn then
		return false
	end
	local ok, data = pcall(readFn, path)
	return ok and type(data) == "string"
end
function buildConfigTable()
	local config = {
		normalSpeed = NS,
		carrySpeed = CS,
		laggerSpeed1 = LAGGER_SPEED,
		laggerSpeed2 = LAGGER_CARRY_SPEED,
		stealRadius = CONFIG.STEAL_RANGE,
		holdMin = CONFIG.HOLD_MIN,
		holdMax = CONFIG.HOLD_MAX,
		entryDelay = CONFIG.ENTRY_DELAY,
		cooldown = CONFIG.COOLDOWN,
		primeRange = CONFIG.PRIME_RANGE,
		antiRagdollMode = antiRagdollMode,
		antiDieEnabled = antiDieEnabled,
		antiBat = antiBatEnabled,
		antiFling = antiFlingEnabled,
		autoSteal = CONFIG.AUTO_STEAL_ENABLED,
		autoBat = autoBatEnabled,
		autoLeft = autoLeftEnabled,
		autoRight = autoRightEnabled,
		medusaCounter = medusaCounterEnabled,
		batCounter = batCounterEnabled,
		medusaSkin = _G.RivalMedusaSkin or "Default",
		cursedBatSkin = _G.CursedBatSkinName or "NONE",
		unwalkEnabled = unwalkEnabled,
		laggerToggled = laggerToggled,
		laggerCarryToggled = laggerCarryToggled,
		carryMode = speedMode,
		batAimbotSpeed = BAT_AIMBOT_SPEED,
		bypassAimbotSpeed = BYPASS_AIMBOT_SPEED,
		batAimbotKey = { kb = KB.BatAimbot.kb and KB.BatAimbot.kb.Name, gp = KB.BatAimbot.gp and KB.BatAimbot.gp.Name },
		dropMode = dropMode,
		stretchEnabled = stretchEnabled,
		stretchFOV = stretchFOV,
		uiScale = uiScaleValue,
		animPack = currentAnimPack,
		espEnabled = espEnabled,
		espLineEnabled = espLineEnabled,
		vividGraphics = vividGraphicsEnabled,
		hideButtons = hideButtonsEnabled,
		hiddenMobileButtons = hiddenMobileButtons,
		antiLag = antiLagEnabled,
		skyTheme = skyTheme,
		mobileButtonPositions = savedButtonPositions,
		dropBrainrotKey = {
			kb = KB.DropBrainrot.kb and KB.DropBrainrot.kb.Name,
			gp = KB.DropBrainrot.gp and KB.DropBrainrot.gp.Name,
		},
		autoLeftKey = { kb = KB.AutoLeft.kb and KB.AutoLeft.kb.Name, gp = KB.AutoLeft.gp and KB.AutoLeft.gp.Name },
		autoRightKey = { kb = KB.AutoRight.kb and KB.AutoRight.kb.Name, gp = KB.AutoRight.gp and KB.AutoRight.gp.Name },
		autoBatKey = { kb = KB.AutoBat.kb and KB.AutoBat.kb.Name, gp = KB.AutoBat.gp and KB.AutoBat.gp.Name },
		tpFloorKey = { kb = KB.TPFloor.kb and KB.TPFloor.kb.Name, gp = KB.TPFloor.gp and KB.TPFloor.gp.Name },
		guiHideKey = { kb = KB.GuiHide.kb and KB.GuiHide.kb.Name, gp = KB.GuiHide.gp and KB.GuiHide.gp.Name },
		carryToggleKey = {
			kb = KB.CarryToggle.kb and KB.CarryToggle.kb.Name,
			gp = KB.CarryToggle.gp and KB.CarryToggle.gp.Name,
		},
		laggerModeKey = { kb = KB.LaggerMode.kb and KB.LaggerMode.kb.Name, gp = KB.LaggerMode.gp
			and KB.LaggerMode.gp.Name },
		batV2Key = { kb = KB.BatV2.kb and KB.BatV2.kb.Name, gp = KB.BatV2.gp and KB.BatV2.gp.Name },
		tpBatKey = { kb = KB.TPBat.kb and KB.TPBat.kb.Name, gp = KB.TPBat.gp and KB.TPBat.gp.Name },
		instantResetKey = {
			kb = KB.InstantReset.kb and KB.InstantReset.kb.Name,
			gp = KB.InstantReset.gp and KB.InstantReset.gp.Name,
		},
		bodyLockEnabled = bodyLockEnabled,
		bodyLockRange = bodyLockRange,
		autoCarryEnabled = autoCarryEnabled == true,
		autoCarryMode = autoCarryMode,
		progressBarPos = savedProgressBarPos,
		lockUI = uiLocked,
		floatingButtonScale = floatingButtonScale,
		stealBarScale = stealBarScale,
		outfitIndex = currentOutfitIndex,
		vx7AvatarIndex = VX7A.index,
		themeColor = currentColorTheme,
		infiniteJumpEnabled = InfiniteJump.enabled == true,
		infiniteJumpMode = InfiniteJump.mode == "manual" and "manual" or "hold",
		autoStealMode = autoStealMode,
		stealBarStyle = "PHOTO",
		batV2 = _G.__RivalHubIsBatV2 and _G.__RivalHubIsBatV2() or false,
		batVersion = (_G.__RivalHubBatVersion == "v3") and "v3" or "v2",
		tpBatVersion = (_G.__ZeyHubbTPBatVersion == "v3" or _G.__ZeyHubbTPBatVersion == "v2") and _G.__ZeyHubbTPBatVersion
			or "v1",
		bypassBatVersion = (
			(_G.__ZeyHubbBypassBatVersion == "v2" or _G.__ZeyHubbBypassBatVersion == "v3")
			and _G.__ZeyHubbBypassBatVersion
		) or "v1",
		introSongVersion = "v1",
		noIntroEnabled = _G.__ZeyHubbNoIntroEnabled == true,
		noIntroSongEnabled = _G.__ZeyHubbNoIntroSongEnabled == true,
		spinBotEnabled = _G.__ZeyHubbSpinBotEnabled == true,
		spinBotSpeed = tonumber(_G.__ZeyHubbSpinBotSpeed) or 720,
		autoBrainrotEnabled = _G.__ZeyHubbAutoBrainrotEnabled == true,
		tpBatEnabled = TPBatState and TPBatState.enabled == true,
		mirrorTPEnabled = _G.__ZeyHubbMirrorTPEnabled ~= false,
		showAutoStealBar = showAutoStealBar ~= false,
		themeKey = currentThemeKey,
		backgroundIndex = backgroundIndex,
		showMenuBackground = showMenuBackground ~= false,
		autoTPDownWithBatAimbot = _G.__ZeyHubbAutoTPDownEnabled == true,
		headlessEnabled = _G.__ZeyHubbHeadlessEnabled == true,
		korbloxEnabled = _G.__ZeyHubbKorbloxEnabled == true,
		instantResetVersion = (_G.__ZeyHubbInstantResetVersion == "V2") and "V2" or "V1",
		tronTrailEnabled = tronTrailEnabled == true,
		ragdollTimerEnabled = ragdollTimerEnabled == true,
	}
	if main then
		local basePos = _G.__RivalHubMainOriginalPos or main.Position
		config.mainPosition = {
			XScale = basePos.X.Scale,
			XOffset = basePos.X.Offset,
			YScale = basePos.Y.Scale,
			YOffset = basePos.Y.Offset,
		}
	end
	if pbFrame then
		config.progressBarPos = {
			XScale = pbFrame.Position.X.Scale,
			XOffset = pbFrame.Position.X.Offset,
			YScale = pbFrame.Position.Y.Scale,
			YOffset = pbFrame.Position.Y.Offset,
		}
	end
	if MobilePanel then
		config.mobilePanelPos = { XScale = 0, XOffset = 10, YScale = 1, YOffset = -220 }
		for _, btn in ipairs(MobilePanel:GetChildren()) do
			if btn:IsA("TextButton") then
				savedButtonPositions[btn.Name] = { X = btn.Position.X.Offset, Y = btn.Position.Y.Offset }
			end
		end
		config.mobileButtonPositions = savedButtonPositions
	end
	return config
end
local function scheduleRivalHubSave(delaySeconds)
	if _rivalHubSaveState.queued then
		return
	end
	_rivalHubSaveState.queued = true
	task.delay(delaySeconds or 0.25, function()
		_rivalHubSaveState.queued = false
		if _G.RivalHubRunning and not _isResetting and not _isLoading then
			pcall(saveAllSettings, true)
		end
	end)
end
function saveAllSettings(force)
	if _isResetting or _isLoading then
		return true
	end
	local config = buildConfigTable()
	config.configVersion = 3
	config.userId = LP.UserId
	local encodedOk, canonicalJSON = pcall(function()
		return HS:JSONEncode(config)
	end)
	if not encodedOk then
		warn("[Rival Hub Save] Could not encode settings.")
		return false
	end
	if not force and canonicalJSON == _lastSavedJSON and not _rivalHubSaveState.dirty then
		return true
	end
	_rivalHubSaveState.dirty = true
	if _rivalHubSaveState.writing then
		scheduleRivalHubSave(0.25)
		return true
	end
	if not force and _tick() - _rivalHubSaveState.lastAt < 0.25 then
		scheduleRivalHubSave(0.25)
		return true
	end
	local readFn, writeFn = resolveRivalHubFileApi()
	if not readFn or not writeFn then
		warn("[Rival Hub Save] Executor file API is unavailable.")
		scheduleRivalHubSave(1)
		return false
	end
	_rivalHubSaveState.writing = true
	_rivalHubSaveState.revision = _rivalHubSaveState.revision + 1
	local writeConfig = config
	writeConfig.revision = _rivalHubSaveState.revision
	writeConfig.savedAt = os.time()
	local json = HS:JSONEncode(writeConfig)
	local ok = false
	for attempt = 1, 3 do
		local attemptOk = pcall(function()
			if rivalHubFileExists(CONFIG_FILE) then
				local previous = readFn(CONFIG_FILE)
				if type(previous) == "string" then
					writeFn(CONFIG_FILE .. ".backup", previous)
				end
			end
			writeFn(CONFIG_FILE, json)
			local readBack = readFn(CONFIG_FILE)
			if readBack ~= json then
				error("save verification failed")
			end
			HS:JSONDecode(readBack)
		end)
		if attemptOk then
			ok = true
			break
		end
		if attempt < 3 then
			task.wait(0.1 * attempt)
		end
	end
	_rivalHubSaveState.writing = false
	if ok then
		_rivalHubSaveState.lastAt = _tick()
		_rivalHubSaveState.retryCount = 0
		_lastSavedJSON = canonicalJSON
		_rivalHubSaveState.dirty = false
		local latestOk, latest = pcall(function()
			local latestConfig = buildConfigTable()
			latestConfig.configVersion = 3
			latestConfig.userId = LP.UserId
			return HS:JSONEncode(latestConfig)
		end)
		if not latestOk or latest ~= _lastSavedJSON then
			_rivalHubSaveState.dirty = true
			scheduleRivalHubSave(0.25)
		end
	else
		_rivalHubSaveState.retryCount = _rivalHubSaveState.retryCount + 1
		warn("[Rival Hub Save] Write or verification failed; will retry.")
		scheduleRivalHubSave(math.min(2, 0.5 * _rivalHubSaveState.retryCount))
	end
	return ok
end
task.spawn(function()
	task.wait(2)
	while _G.RivalHubRunning do
		task.wait(1)
		if gui and main and not _isLoading then
			pcall(saveAllSettings)
		end
	end
end)
pcall(function()
	game:BindToClose(function()
		pcall(saveAllSettings, true)
	end)
end)
do
	local readFn, writeFn = resolveRivalHubFileApi()
	if readFn and writeFn then
		local legacyPaths = {
			"Fresh_" .. tostring(LP.UserId) .. ".json",
			"Rival_" .. tostring(LP.UserId) .. ".json",
			"BloodHounds_" .. tostring(LP.UserId) .. ".json",
		}
		local okNew, _ = pcall(readFn, CONFIG_FILE)
		if not okNew then
			for _, oldPath in ipairs(legacyPaths) do
				local okOld, old = pcall(readFn, oldPath)
				if okOld and type(old) == "string" and #old > 0 then
					pcall(writeFn, CONFIG_FILE, old)
					warn("[ZeyHubb.vs] Config migrada de " .. oldPath .. " a " .. CONFIG_FILE)
					break
				end
			end
		end
	end
end
function loadAllSettings()
	local readFn = resolveRivalHubFileApi()
	if not readFn or not rivalHubFileExists(CONFIG_FILE) then
		return false
	end
	local success, data = pcall(function()
		return HS:JSONDecode(readFn(CONFIG_FILE))
	end)
	if not success or type(data) ~= "table" then
		return false
	end
	_isLoading = true
	local function num(v, fallback)
		local n = tonumber(v)
		if n == nil or n ~= n or n == math.huge or n == -math.huge then
			return fallback
		end
		return n
	end
	local function boolOr(v, fallback)
		if v == nil then
			return fallback
		end
		return v == true
	end
	_G.__ZeyHubbSpinBotEnabled = boolOr(data.spinBotEnabled, _G.__ZeyHubbSpinBotEnabled == true)
	_G.__ZeyHubbSpinBotSpeed = num(data.spinBotSpeed, _G.__ZeyHubbSpinBotSpeed or 720)
	_G.__ZeyHubbAutoBrainrotEnabled = boolOr(data.autoBrainrotEnabled, _G.__ZeyHubbAutoBrainrotEnabled == true)
	NS = num(data.normalSpeed, NS)
	CS = num(data.carrySpeed, CS)
	LAGGER_SPEED = num(data.laggerSpeed1, LAGGER_SPEED)
	LAGGER_CARRY_SPEED = num(data.laggerSpeed2, LAGGER_CARRY_SPEED)
	CONFIG.STEAL_RANGE = num(data.stealRadius, CONFIG.STEAL_RANGE)
	CONFIG.HOLD_MIN = num(data.holdMin, CONFIG.HOLD_MIN)
	CONFIG.HOLD_MAX = num(data.holdMax, CONFIG.HOLD_MAX)
	CONFIG.ENTRY_DELAY = num(data.entryDelay, CONFIG.ENTRY_DELAY)
	CONFIG.COOLDOWN = num(data.cooldown, CONFIG.COOLDOWN)
	CONFIG.PRIME_RANGE = num(data.primeRange, CONFIG.PRIME_RANGE)
	if radInput then
		radInput.Text = tostring(CONFIG.STEAL_RANGE)
	end
	if num(data.configVersion, 1) >= 2 and data.lockUI ~= nil then
		uiLocked = boolOr(data.lockUI, false)
	else
		uiLocked = false
	end
	mobileButtonsLocked = false
	if data.antiRagdollMode then
		antiRagdollMode = tostring(data.antiRagdollMode)
	else
		antiRagdollMode = data.antiRagdoll and "v2" or "off"
	end
	_G.__RivalHubBatVersion = (data.batVersion == "v3") and "v3" or "v2"
	_G.__ZeyHubbTPBatVersion = (data.tpBatVersion == "v3" or data.tpBatVersion == "v2") and data.tpBatVersion or "v1"
	_G.__ZeyHubbBypassBatVersion = (
		(data.bypassBatVersion == "v2" or data.bypassBatVersion == "v3") and data.bypassBatVersion
	) or "v1"
	_G.__ZeyHubbIntroSongVersion = "off"
	if introSongSelectorLabel then
		introSongSelectorLabel.Text = "V1"
	end
	TPBatState.version = _G.__ZeyHubbTPBatVersion
	antiDieEnabled = boolOr(data.antiDieEnabled, false)
	_G.__ZeyHubbNoIntroEnabled = boolOr(data.noIntroEnabled, false)
	_G.__ZeyHubbNoIntroSongEnabled = boolOr(data.noIntroSongEnabled, false)
	_G.__ZeyHubbHeadlessEnabled = boolOr(data.headlessEnabled, false)
	_G.__ZeyHubbKorbloxEnabled = boolOr(data.korbloxEnabled, false)
	_G.__ZeyHubbInstantResetVersion = data.instantResetVersion == "V2" and "V2" or "V1"
	if _G.__ZeyHubbInstantResetSetVersion then
		pcall(_G.__ZeyHubbInstantResetSetVersion, _G.__ZeyHubbInstantResetVersion)
	end
	antiBatEnabled = boolOr(data.antiBat, false)
	antiFlingEnabled = boolOr(data.antiFling, false)
	CONFIG.AUTO_STEAL_ENABLED = boolOr(data.autoSteal, false)
	autoBatEnabled = boolOr(data.autoBat, false)
	autoLeftEnabled = boolOr(data.autoLeft, false)
	autoRightEnabled = boolOr(data.autoRight, false)
	do
		local m = tostring(data.autoStealMode or "73")
		if m == "V2" then
			m = "85"
		elseif m == "V1" then
			m = "73"
		end
		if not tonumber(m) then
			m = "73"
		end
		autoStealMode = m
		if applyStealStopPercent then
			applyStealStopPercent(m)
		end
	end
	stealBarStyle = "PHOTO"
	if applyStealBarStyle then
		pcall(applyStealBarStyle, stealBarStyle)
	elseif _G.__ZeyHubbApplyStealBarStyle then
		pcall(_G.__ZeyHubbApplyStealBarStyle, stealBarStyle)
	end
	InfiniteJump.mode = data.infiniteJumpMode == "manual" and "manual" or "hold"
	InfiniteJump.enabled = boolOr(data.infiniteJumpEnabled, false)
	medusaCounterEnabled = boolOr(data.medusaCounter, false)
	if type(data.medusaSkin) == "string" and _G.RivalSetMedusaSkin then
		_G.RivalSetMedusaSkin(data.medusaSkin)
		if _G.RivalMedusaSkinRefreshUI then
			pcall(_G.RivalMedusaSkinRefreshUI)
		end
	end
	if type(data.cursedBatSkin) == "string" then
		local n = data.cursedBatSkin
		if n == "Off" or n == "OFF" or n == "Normal" then
			n = "NONE"
		elseif n == "Katana" then
			n = "KATANA"
		elseif n == "Scythe" then
			n = "SCYTHE"
		elseif n == "Ban Hammer" or n == "BanHammer" then
			n = "BAN HAMMER"
		end
		_G.CursedBatSkinName = n
		if _G.CursedBatKatana and _G.CursedBatKatana.State then
			_G.CursedBatKatana.State.Skin = n
			_G.CursedBatKatana.State.LastAppliedSkin = nil
		end
		if _G.CursedBatSkinRefreshUI then
			pcall(_G.CursedBatSkinRefreshUI)
		end
	end
	batCounterEnabled = boolOr(data.batCounter, false)
	unwalkEnabled = boolOr(data.unwalkEnabled, boolOr(data.unwalk, false))
	antiLagEnabled = boolOr(data.antiLag, false)
	laggerToggled = boolOr(data.laggerToggled, false)
	speedMode = boolOr(data.carryMode, false)
	laggerCarryToggled = boolOr(data.laggerCarryToggled, false)
	uiScaleValue = _clamp(num(data.uiScale, 78), 50, 150)
	if mainUIScale then
		mainUIScale.Scale = uiScaleValue / 100
	end
	espEnabled = boolOr(data.espEnabled, false)
	espLineEnabled = boolOr(data.espLineEnabled, false)
	if espEnabled then
		pcall(toggleESP, true)
	else
		pcall(toggleESP, false)
	end
	vividGraphicsEnabled = boolOr(data.vividGraphics, false)
	hideButtonsEnabled = boolOr(data.hideButtons, false)
	if type(data.hiddenMobileButtons) == "table" then
		hiddenMobileButtons = {}
		for k, v in pairs(data.hiddenMobileButtons) do
			if v == true then
				hiddenMobileButtons[tostring(k)] = true
			end
		end
	else
		hiddenMobileButtons = hiddenMobileButtons or {}
	end
	TPBatState.enabled = boolOr(data.tpBatEnabled, false)
	_G.__ZeyHubbAutoTPDownEnabled = boolOr(data.autoTPDownWithBatAimbot, _G.__ZeyHubbAutoTPDownEnabled == true)
	_G.__ZeyHubbMirrorTPEnabled = boolOr(data.mirrorTPEnabled, _G.__ZeyHubbMirrorTPEnabled ~= false)
	showAutoStealBar = boolOr(data.showAutoStealBar, true)
	if type(data.themeKey) == "string" and THEME_BG_PACKS[data.themeKey] then
		currentThemeKey = data.themeKey
	end
	_G.__ZeyHubbThemeLoaded = true
	backgroundIndex = math.clamp(tonumber(data.backgroundIndex) or backgroundIndex or 1, 1, 64)
	showMenuBackground = boolOr(data.showMenuBackground, true)
	do
		local map = { azure = "Azure", purple = "Purple", green = "Green" }
		local cn = map[currentThemeKey]
		if type(data.themeColor) == "string" and COLOR_THEMES[data.themeColor] then
			cn = data.themeColor
		elseif cn and COLOR_THEMES[cn] then
		else
			cn = "Green"
		end
		currentColorTheme = cn
		selectedColor = COLOR_THEMES[cn] or THEME_ACCENTS[currentThemeKey] or Color3.fromRGB(70, 210, 110)
		task.defer(function()
			_lastThemeColor = nil
			_lastThemeUpdate = 0
			updateAllUIThemeColors(selectedColor)
			pcall(applyBackgroundMode)
			if themeKeySelectorLabel then
				themeKeySelectorLabel.Text = THEME_LABELS[currentThemeKey] or currentThemeKey
			end
		end)
	end
	skyTheme = data.skyTheme or "Off"
	if skyTheme ~= "Off" then
		pcall(applyCustomSky, skyTheme)
	end
	if skySelectorLabel then
		skySelectorLabel.Text = skyTheme
	end
	if data.animPack and ANIM_PACKS[data.animPack] then
		pcall(startAnimPack, data.animPack)
	else
		currentAnimPack = "Off"
		stopAnimPack()
	end
	local function lk(e, d)
		if not d then
			return
		end
		if d.kb and Enum.KeyCode[d.kb] then
			e.kb = Enum.KeyCode[d.kb]
		end
		if d.gp and Enum.KeyCode[d.gp] then
			e.gp = Enum.KeyCode[d.gp]
		end
	end
	lk(KB.DropBrainrot, data.dropBrainrotKey)
	lk(KB.AutoLeft, data.autoLeftKey)
	lk(KB.AutoRight, data.autoRightKey)
	lk(KB.AutoBat, data.autoBatKey)
	lk(KB.TPFloor, data.tpFloorKey)
	lk(KB.GuiHide, data.guiHideKey)
	lk(KB.CarryToggle, data.carryToggleKey)
	lk(KB.LaggerMode, data.laggerModeKey)
	lk(KB.BatV2, data.batV2Key)
	lk(KB.TPBat, data.tpBatKey)
	lk(KB.InstantReset, data.instantResetKey)
	if data.mobileButtonPositions then
		savedButtonPositions = data.mobileButtonPositions
	end
	if data.mobilePanelPos then
		savedMobilePanelPos = data.mobilePanelPos
	end
	if data.mainPosition and main and type(data.mainPosition) == "table" then
		local mx = num(data.mainPosition.XOffset, 20)
		local my = num(data.mainPosition.YOffset, 2)
		if mx ~= mx or my ~= my then
			mx, my = 20, 2
		end
		main.Position = UDim2.fromOffset(mx, my)
		task.defer(function()
			if clampMainToScreen then
				pcall(clampMainToScreen)
			elseif _G.__ZeyHubbClampMainToScreen then
				pcall(_G.__ZeyHubbClampMainToScreen)
			end
		end)
	end
	if data.progressBarPos and type(data.progressBarPos) == "table" then
		savedProgressBarPos = data.progressBarPos
	end
	if data.bodyLockEnabled ~= nil then
		bodyLockEnabled = boolOr(data.bodyLockEnabled, false)
		if bodyLockEnabled then
			task.defer(function()
				if bodyLockSetVisual then
					bodyLockSetVisual(true)
				end
				startBodyLock()
			end)
		end
	end
	if data.autoCarryEnabled ~= nil then
		autoCarryEnabled = data.autoCarryEnabled == true
	end
	if data.autoCarryMode == "On Pick Up" or data.autoCarryMode == "Soft Steal" then
		autoCarryMode = data.autoCarryMode
	end
	if _G.__RivalHubAutoCarryRefresh then
		pcall(_G.__RivalHubAutoCarryRefresh)
	end
	if data.bodyLockRange ~= nil then
		bodyLockRange = _clamp(num(data.bodyLockRange, 20), 5, 200)
		if bodyLockRangeBox then
			bodyLockRangeBox.Text = tostring(bodyLockRange)
		end
	end
	dropMode = num(data.dropMode, 2)
	tronTrailEnabled = boolOr(data.tronTrailEnabled, true)
	ragdollTimerEnabled = true
	stretchEnabled = boolOr(data.stretchEnabled, false)
	stretchFOV = num(data.stretchFOV, 120)
	BAT_AIMBOT_SPEED = num(data.batAimbotSpeed, BAT_AIMBOT_SPEED)
	BYPASS_AIMBOT_SPEED = num(data.bypassAimbotSpeed, BYPASS_AIMBOT_SPEED)
	if State then
		State.bypassBatSpeed = BYPASS_AIMBOT_SPEED
	end
	if type(data.batAimbotKey) == "table" then
		local k = data.batAimbotKey
		local kc = k.kb and Enum.KeyCode[k.kb]
		local gp = k.gp and Enum.KeyCode[k.gp]
		if kc or gp then
			KB.BatAimbot = { kb = kc, gp = gp }
		end
	end
	floatingButtonScale = _clamp(num(data.floatingButtonScale, 1), 0.5, 2)
	if type(data.tpBatEnabled) == "boolean" and data.tpBatEnabled and tpBatSetEnabled then
		task.defer(function()
			pcall(tpBatSetEnabled, true)
			if _G.__ZeyHubbTPBatSetVisual then
				pcall(_G.__ZeyHubbTPBatSetVisual, true)
			end
			if _G.__ZeyHubbTPBatRefresh then
				pcall(_G.__ZeyHubbTPBatRefresh)
			end
		end)
	end
	stealBarScale = _clamp(num(data.stealBarScale, 1), 0.4, 2)
	if pbScale then
		pbScale.Scale = stealBarScale
	end
	if
		type(data.outfitIndex) == "number"
		and type(OUTFITS) == "table"
		and #OUTFITS > 0
		and data.outfitIndex >= 1
		and data.outfitIndex <= #OUTFITS
	then
		currentOutfitIndex = data.outfitIndex
		task.defer(function()
			pcall(function()
				applyOutfitByIndex(currentOutfitIndex)
			end)
			if outfitSelectorLabel and OUTFITS[currentOutfitIndex] then
				outfitSelectorLabel.Text = OUTFITS[currentOutfitIndex].label
			end
		end)
	end
	if
		type(data.vx7AvatarIndex) == "number"
		and data.vx7AvatarIndex >= 1
		and data.vx7AvatarIndex <= #VX7A.labels - 1
	then
		local _vx7Saved = data.vx7AvatarIndex
		task.defer(function()
			task.wait(1.5)
			pcall(VX7A.apply, _vx7Saved)
		end)
	end
	if vividGraphicsEnabled then
		task.defer(function()
			pcall(enableVividGraphics)
		end)
	else
		task.defer(function()
			pcall(disableVividGraphics)
		end)
	end
	if dropModeBtnRef then
		dropModeBtnRef.Text = dropMode == 1 and "Fling" or "Jump Drop"
	end
	refreshSpeedModeLabel()
	_lastSavedJSON = HS:JSONEncode(buildConfigTable())
	_isLoading = false
	if _G.__ZeyHubbSetAutoTPDownPreference then
		task.defer(function()
			pcall(_G.__ZeyHubbSetAutoTPDownPreference, _G.__ZeyHubbAutoTPDownEnabled == true, false)
		end)
	end
	return true
end
function forceResetUI()
	if normalBox then
		normalBox.Text = tostring(NS)
	end
	if carryBox then
		carryBox.Text = tostring(CS)
	end
	if radInput then
		radInput.Text = tostring(CONFIG.STEAL_RANGE)
	end
	if laggerBox then
		laggerBox.Text = tostring(LAGGER_SPEED)
	end
	if lagger2Box then
		lagger2Box.Text = tostring(LAGGER_CARRY_SPEED)
	end
	if batSpeedBox then
		batSpeedBox.Text = tostring(BYPASS_AIMBOT_SPEED)
	end
	if uiScaleBox then
		uiScaleBox.Text = tostring(uiScaleValue)
	end
	if stealBarScaleBox then
		stealBarScaleBox.Text = tostring(_floor((stealBarScale or 1) * 100 + 0.5))
	end
	if pbScale then
		pbScale.Scale = stealBarScale or 1
	end
	if dropModeBtnRef then
		dropModeBtnRef.Text = dropMode == 1 and "Fling" or "Jump Drop"
	end
	if bodyLockRangeBox then
		bodyLockRangeBox.Text = tostring(bodyLockRange)
	end
	local function safeSet(fn, val)
		if fn then
			fn(val)
		end
	end
	safeSet(autoBatSetVisual, false)
	safeSet(autoLeftSetVisual, false)
	safeSet(autoRightSetVisual, false)
	safeSet(setBatCounterVisual, false)
	safeSet(setMedusaVisual, false)
	safeSet(setUnwalkVisual, false)
	safeSet(setAntiLagVisual, false)
	safeSet(setLockUIVisual, false)
	safeSet(setInstaGrab, false)
	safeSet(setESPVIsual, false)
	safeSet(setESPLineVisual, false)
	safeSet(setVividVisual, false)
	safeSet(setHideButtonsVisual, false)
	safeSet(bodyLockSetVisual, false)
	safeSet(setAntiDieVisual, false)
	safeSet(setAntiBatVisual, false)
	safeSet(setAntiFlingVisual, false)
	safeSet(setAntiRagVisual, false)
	safeSet(infJumpSetVisual, false)
	safeSet(mobSetBatV2, false)
	if _G.__RivalHubStopBatV2 then
		pcall(_G.__RivalHubStopBatV2)
	end
	disableVividGraphics()
	applyHideButtons(false)
	if _G.stretchToggleSetter then
		_G.stretchToggleSetter(false)
	end
	safeSet(mobSetAutoBat, false)
	safeSet(mobSetAutoLeft, false)
	safeSet(mobSetAutoRight, false)
	safeSet(mobSetDropBR, false)
	safeSet(mobSetTpDown, false)
	safeSet(mobSetCarry, false)
	safeSet(mobSetLagger1, false)
	safeSet(mobSetLagger2, false)
	refreshSpeedModeLabel()
	updateProgressBarVisibility()
	disableAntiLag()
	if stopAntiBat then
		stopAntiBat()
	end
	if stopAntiFling then
		stopAntiFling()
	end
	if stopESPLine then
		stopESPLine()
	end
	skyTheme = "Off"
	pcall(applyCustomSky, "Off")
	if skySelectorLabel then
		skySelectorLabel.Text = "Off"
	end
	if antiDieEnabled then
		AntiDieModule.stop()
		antiDieEnabled = false
	end
	for _, ref in ipairs(keyButtonRefs) do
		local entry = ref.entry
		local label = (entry.gp and entry.gp.Name) or (entry.kb and entry.kb.Name) or "None"
		ref.btn.Text = label
	end
	currentColorTheme = "White"
	selectedColor = COLOR_THEMES["White"]
	updateAllUIThemeColors(selectedColor)
	if miniBtn then
		local stroke = miniBtn:FindFirstChildOfClass("UIStroke")
		if stroke then
			stroke.Color = Color3.fromRGB(65, 178, 251)
		end
	end
	if MobilePanel then
		for _, btn in ipairs(MobilePanel:GetChildren()) do
			if btn:IsA("TextButton") then
				local label = btn:FindFirstChildOfClass("TextLabel")
				if label then
					local isActive = btn.BackgroundColor3 == selectedColor
					if not isActive then
						label.TextColor3 = selectedColor
					end
				end
			end
		end
	end
	saveAllSettings()
end
function resetFloatingPositions()
	if MobilePanel then
		savedButtonPositions = {}
		for _, btn in ipairs(MobilePanel:GetChildren()) do
			if btn:IsA("TextButton") and btn.Name then
				local defX, defY = getDefaultButtonPosition(btn.Name)
				btn.Position = UDim2.new(0, defX, 0, defY)
			end
		end
	end
	if pbFrame then
		pbFrame.Position = UDim2.new(0.5, -150, 0.78, 0)
		savedProgressBarPos = nil
	end
	savedMobilePanelPos = nil
end
function resetToFactoryDefaults()
	_isResetting = true
	local ok, err = pcall(function()
		stopAutoSteal()
		stopBatCounter()
		stopMedusaCounter()
		if AntiRagdollV2.Enabled then
			stopAntiRagdollV2()
		end
		if antiDieEnabled then
			AntiDieModule.stop()
		end
		if antiBatEnabled and stopAntiBat then
			stopAntiBat()
		end
		if antiFlingEnabled and stopAntiFling then
			stopAntiFling()
		end
		if _G.__RivalHubStopBatV2 then
			pcall(_G.__RivalHubStopBatV2)
		end
		stopUnwalk()
		InfiniteJump.stop()
		InfiniteJump.setMode("hold")
		disableAutoBat()
		stopBodyLock()
		if espEnabled then
			toggleESP(false)
		end
		if espLineEnabled and stopESPLine then
			stopESPLine()
		end
		if stretchEnabled then
			disableStretch()
		end
		if antiLagEnabled then
			disableAntiLag()
		end
		if vividGraphicsEnabled then
			disableVividGraphics()
		end
		if hideButtonsEnabled then
			applyHideButtons(false)
		end
		if dropActive then
			stopDropBrainrot()
		end
		skyTheme = "Off"
		pcall(applyCustomSky, "Off")
		if skySelectorLabel then
			skySelectorLabel.Text = "Off"
		end
		if antiDieEnabled then
			AntiDieModule.stop()
			antiDieEnabled = false
		end
		NS = 60
		CS = 29
		LAGGER_SPEED = 15
		LAGGER_CARRY_SPEED = 24.5
		CONFIG.STEAL_RANGE = 65
		CONFIG.HOLD_MIN = 0.05
		CONFIG.HOLD_MAX = 0.15
		CONFIG.ENTRY_DELAY = 0.1
		CONFIG.COOLDOWN = 0.2
		CONFIG.PRIME_RANGE = 60
		speedMode = false
		laggerToggled = false
		laggerCarryToggled = false
		antiRagdollMode = "off"
		antiDieEnabled = false
		_G.__RivalHubBatVersion = "v2"
		antiBatEnabled = false
		antiFlingEnabled = false
		medusaCounterEnabled = false
		batCounterEnabled = false
		autoBatEnabled = false
		autoLeftEnabled = false
		autoRightEnabled = false
		unwalkEnabled = false
		antiLagEnabled = false
		uiLocked = false
		mobileButtonsLocked = false
		CONFIG.AUTO_STEAL_ENABLED = false
		autoStealMode = "73"
		if applyStealStopPercent then
			applyStealStopPercent("73")
		end
		if _G._rivalHubStealModeSetter then
			pcall(_G._rivalHubStealModeSetter)
		end
		BAT_AIMBOT_SPEED = 58
		BYPASS_AIMBOT_SPEED = BAT_AIMBOT_SPEED
		if State then
			State.bypassBatSpeed = BYPASS_AIMBOT_SPEED
		end
		dropMode = 1
		stretchEnabled = false
		stretchFOV = 120
		uiScaleValue = 78
		if mainUIScale then
			mainUIScale.Scale = 1
		end
		if pbScale then
			pbScale.Scale = 1
		end
		espEnabled = false
		espLineEnabled = false
		vividGraphicsEnabled = false
		hideButtonsEnabled = false
		bodyLockEnabled = false
		bodyLockRange = 20
		autoCarryEnabled = false
		autoCarryMode = "On Pick Up"
		if _G.__RivalHubAutoCarryRestore then
			pcall(_G.__RivalHubAutoCarryRestore)
		end
		if _G.__RivalHubAutoCarryRefresh then
			pcall(_G.__RivalHubAutoCarryRefresh)
		end
		floatingButtonScale = 1
		stealBarScale = 1
		if pbScale then
			pbScale.Scale = 1
		end
		currentAnimPack = "Off"
		stopAnimPack()
		currentOutfitIndex = 1
		pcall(VX7A.stop)
		currentColorTheme = "White"
		selectedColor = COLOR_THEMES["White"]
		if main then
			main.Position = UDim2.new(0, 20, 1, -590)
			_G.__RivalHubMainOriginalPos = UDim2.new(0, 20, 1, -580)
		end
		for key, val in pairs(DEFAULT_KB) do
			if KB[key] then
				KB[key].kb = val.kb
				KB[key].gp = val.gp
			end
		end
		resetFloatingPositions()
		forceResetUI()
		updateProgressBarVisibility()
		refreshSpeedModeLabel()
		_lastSavedJSON = nil
	end)
	_isResetting = false
	if not ok then
		warn("[resetToFactoryDefaults]", err)
	end
	if ok then
		saveAllSettings(true)
	end
	return ok
end
function updateProgressBarVisibility()
	if pbFrame then
		pbFrame.Visible = showAutoStealBar ~= false
	end
end
function applyShimmerToText(obj, speed, baseColor)
	speed = speed or 0.8
	local color = baseColor or Color3.fromRGB(215, 215, 225)
	local grad = Instance.new("UIGradient", obj)
	grad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, color),
		ColorSequenceKeypoint.new(0.3, color:Lerp(Color3.new(0.15, 0.15, 0.15), 0.25)),
		ColorSequenceKeypoint.new(0.5, color:Lerp(Color3.new(1, 1, 1), 0.55)),
		ColorSequenceKeypoint.new(0.7, color:Lerp(Color3.new(0.15, 0.15, 0.15), 0.25)),
		ColorSequenceKeypoint.new(1, color),
	})
	grad.Rotation = 45
	grad.Offset = Vector2.new(0, 0)
	task.spawn(function()
		local t = 0
		while grad and grad.Parent do
			t = t + 0.02
			grad.Offset = Vector2.new(math.sin(t * speed) * 0.4, 0)
			grad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0.00, color),
				ColorSequenceKeypoint.new(0.30, color:Lerp(Color3.new(0.15, 0.15, 0.15), 0.25)),
				ColorSequenceKeypoint.new(0.50, color:Lerp(Color3.new(1, 1, 1), 0.55)),
				ColorSequenceKeypoint.new(0.70, color:Lerp(Color3.new(0.15, 0.15, 0.15), 0.25)),
				ColorSequenceKeypoint.new(1.00, color),
			})
			task.wait(0.04)
		end
	end)
	return grad
end
function getDefaultButtonPosition(btnName)
	local cam = Workspace.CurrentCamera
	local view = cam and cam.ViewportSize or Vector2.new(1536, 710)
	local scale = tonumber(floatingButtonScale) or 1.8
	local w, h = 62 * scale, 62 * scale
	local margin = math.max(12, view.X * 0.012)
	local gap = math.max(6, view.X * 0.006)
	local positions = {
		InstantReset = { 0.625, 0.008 },
		DropBR = { 0.793, 0.077 },
		AutoRight = { 0.871, 0.077 },
		AutoBat = { 0.539, 0.194 },
		BatTP = { 0.617, 0.194 },
		BatV2 = { 0.710, 0.194 },
		BatAimbot = { 0.793, 0.245 },
		AutoLeft = { 0.871, 0.245 },
		TpDown = { 0.791, 0.416 },
		Carry = { 0.870, 0.416 },
		Lagger1 = { 0.791, 0.595 },
		Lagger2 = { 0.870, 0.587 },
	}
	local p = positions[btnName]
	if not p then
		return margin, margin
	end
	local x = math.floor(view.X * p[1])
	local y = math.floor(view.Y * p[2])
	x = math.clamp(x, margin, math.max(margin, view.X - w - margin))
	y = math.clamp(y, margin, math.max(margin, view.Y - h - margin))
	return x, y
end
local batDesyncTpEnabled = false
local batDesyncTpConn = nil
local hittingCooldownDesync = false
local function updateTpBatButtonWithAntiDie(state)
	if tpBatFloatingButton then
		local btnFrame = tpBatFloatingButton:FindFirstChild("Frame")
		if btnFrame then
			local label = btnFrame:FindFirstChild("TextLabel")
			if label then
				label.Text = "TP\nBAT"
				label.TextColor3 = state and Color3.fromRGB(55, 145, 245) or Color3.fromRGB(255, 255, 255)
			end
			paintFloatingBtn(btnFrame, state == true)
		end
	end
end
local function tpBatDisconnectAntiDie()
	for _, conn in ipairs(TPBatState.antiDieConnections) do
		pcall(function()
			conn:Disconnect()
		end)
	end
	TPBatState.antiDieConnections = {}
end
local function tpBatHookAntiDie(character)
	tpBatDisconnectAntiDie()
	if not TPBatState.enabled or not character then
		return
	end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if not humanoid then
		return
	end
	pcall(function()
		humanoid.BreakJointsOnDeath = false
		humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
		humanoid:SetStateEnabled(Enum.HumanoidStateType.Dying, false)
	end)
	local cooldown = false
	table.insert(
		TPBatState.antiDieConnections,
		humanoid:GetPropertyChangedSignal("Health"):Connect(function()
			if cooldown or not TPBatState.enabled or not humanoid.Parent or humanoid.Health > 0 then
				return
			end
			cooldown = true
			task.defer(function()
				pcall(function()
					if humanoid and humanoid.Parent then
						humanoid.Health = humanoid.MaxHealth
						humanoid:ChangeState(Enum.HumanoidStateType.Running)
					end
				end)
				task.wait(0.5)
				cooldown = false
			end)
		end)
	)
end
local function tpBatFindBat()
	local character = LP.Character
	if not character then
		return nil
	end
	local function isBat(tool)
		if not tool:IsA("Tool") then
			return false
		end
		local name = string.lower(tool.Name)
		return string.find(name, "bat", 1, true) ~= nil or string.find(name, "slap", 1, true) ~= nil
	end
	for _, child in ipairs(character:GetChildren()) do
		if isBat(child) then
			return child
		end
	end
	local backpack = LP:FindFirstChildOfClass("Backpack")
	if not backpack then
		return nil
	end
	for _, child in ipairs(backpack:GetChildren()) do
		if isBat(child) then
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if humanoid then
				pcall(function()
					humanoid:EquipTool(child)
				end)
			end
			return child
		end
	end
	return nil
end
local function tpBatSwing()
	if TPBatState.hitCooldown then
		return
	end
	TPBatState.hitCooldown = true
	pcall(function()
		local bat = tpBatFindBat()
		if not bat then
			return
		end
		bat:Activate()
		local remote = bat:FindFirstChildWhichIsA("RemoteEvent", true)
		if remote then
			pcall(function()
				remote:FireServer()
			end)
		end
	end)
	task.delay(0.05, function()
		TPBatState.hitCooldown = false
	end)
end
local function tpBatGetVersion()
	return _G.__ZeyHubbTPBatVersion or TPBatState.version or "v1"
end
local function tpBatTick()
	if not TPBatState.enabled then
		return
	end
	local character = LP.Character
	if not character then
		return
	end
	local root = character:FindFirstChild("HumanoidRootPart")
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if not root or not humanoid or humanoid.Health <= 0 then
		return
	end
	local version = tpBatGetVersion()
	local function isValidTarget(player)
		if not player or player == LP or not player.Character then
			return false
		end
		local tr = player.Character:FindFirstChild("HumanoidRootPart")
		local th = player.Character:FindFirstChildOfClass("Humanoid")
		return tr and th and th.Health > 0
	end
	if version == "v3" then
		local closestPlayer, closestDistance = nil, math.huge
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LP and player.Character then
				local targetRoot = player.Character:FindFirstChild("HumanoidRootPart")
				local targetHumanoid = player.Character:FindFirstChildOfClass("Humanoid")
				if targetRoot and targetHumanoid and targetHumanoid.Health > 0 then
					local distance = (root.Position - targetRoot.Position).Magnitude
					if distance < closestDistance then
						closestDistance, closestPlayer = distance, player
					end
				end
			end
		end
		if not closestPlayer or closestDistance > 100 then
			return
		end
		local targetCharacter = closestPlayer.Character
		local targetRoot = targetCharacter and targetCharacter:FindFirstChild("HumanoidRootPart")
		if not targetRoot then
			return
		end
		root.CFrame = CFrame.new(targetRoot.Position + Vector3.new(0, 0.9, 0))
		root.AssemblyLinearVelocity = targetRoot.AssemblyLinearVelocity
		local cam = Workspace.CurrentCamera
		if cam then
			cam.CFrame = CFrame.new(cam.CFrame.Position, targetRoot.Position)
		end
		tpBatSwing()
		for _, part in ipairs(character:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CanCollide = false
			end
		end
	elseif version == "v2" then
		local locked = TPBatState.lockedTarget
		if locked and not isValidTarget(locked) then
			TPBatState.lockedTarget = nil
			locked = nil
		end
		local closestPlayer, closestDistance = locked, math.huge
		if locked then
			local tr = locked.Character:FindFirstChild("HumanoidRootPart")
			closestDistance = (root.Position - tr.Position).Magnitude
			if closestDistance > 140 then
				TPBatState.lockedTarget = nil
				closestPlayer, closestDistance = nil, math.huge
			end
		end
		if not closestPlayer then
			for _, player in ipairs(Players:GetPlayers()) do
				if isValidTarget(player) then
					local tr = player.Character:FindFirstChild("HumanoidRootPart")
					local distance = (root.Position - tr.Position).Magnitude
					if distance < closestDistance and distance <= 140 then
						closestDistance, closestPlayer = distance, player
					end
				end
			end
			if closestPlayer then
				TPBatState.lockedTarget = closestPlayer
			end
		end
		if not closestPlayer then
			return
		end
		local targetRoot = closestPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not targetRoot then
			return
		end
		local look = targetRoot.CFrame.LookVector
		local behind = targetRoot.Position - look * 3.2 + Vector3.new(0, 0.5, 0)
		if closestDistance > 4 then
			root.CFrame = CFrame.new(behind, targetRoot.Position)
		elseif closestDistance > 1.5 then
			root.CFrame = CFrame.new(root.Position:Lerp(behind, 0.55), targetRoot.Position)
		else
			root.CFrame = CFrame.new(root.Position, targetRoot.Position)
		end
		pcall(function()
			root.AssemblyLinearVelocity = Vector3.zero
			root.AssemblyAngularVelocity = Vector3.zero
		end)
		local cam = Workspace.CurrentCamera
		if cam then
			cam.CFrame = CFrame.new(cam.CFrame.Position, targetRoot.Position + Vector3.new(0, 0.6, 0))
		end
		tpBatSwing()
	else
		local closestPlayer, closestDistance = nil, math.huge
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LP and player.Character then
				local targetRoot = player.Character:FindFirstChild("HumanoidRootPart")
				local targetHumanoid = player.Character:FindFirstChildOfClass("Humanoid")
				if targetRoot and targetHumanoid and targetHumanoid.Health > 0 then
					local distance = (root.Position - targetRoot.Position).Magnitude
					if distance < closestDistance then
						closestDistance, closestPlayer = distance, player
					end
				end
			end
		end
		if not closestPlayer or closestDistance > 100 then
			return
		end
		local targetRoot = closestPlayer.Character and closestPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not targetRoot then
			return
		end
		local targetPos = targetRoot.Position + Vector3.new(0, 0.9, 0)
		if closestDistance > 5 then
			root.CFrame = CFrame.new(targetPos, targetRoot.Position)
		elseif closestDistance > 2 then
			root.CFrame = CFrame.new(root.Position:Lerp(targetPos, 0.35), targetRoot.Position)
		end
		pcall(function()
			root.AssemblyLinearVelocity = Vector3.zero
			root.AssemblyAngularVelocity = Vector3.zero
		end)
		local cam = Workspace.CurrentCamera
		if cam then
			cam.CFrame = CFrame.new(cam.CFrame.Position, targetRoot.Position + Vector3.new(0, 0.5, 0))
		end
		tpBatSwing()
	end
end
function tpBatSetEnabled(value)
	TPBatState.enabled = value == true
	batDesyncTpEnabled = TPBatState.enabled
	if BatAura and BatAura.refresh then
		task.defer(BatAura.refresh)
	elseif _G.__ZeyHubbBatAuraRefresh then
		task.defer(_G.__ZeyHubbBatAuraRefresh)
	end
	if not TPBatState.enabled then
		TPBatState.lockedTarget = nil
	end
	if TPBatState.enabled then
		tpBatHookAntiDie(LP.Character)
		if TPBatState.connection then
			TPBatState.connection:Disconnect()
		end
		TPBatState.connection = RunService.Heartbeat:Connect(tpBatTick)
	else
		if TPBatState.connection then
			TPBatState.connection:Disconnect()
			TPBatState.connection = nil
		end
		tpBatDisconnectAntiDie()
		local character = LP.Character
		local root = character and character:FindFirstChild("HumanoidRootPart")
		if root then
			pcall(function()
				if root.SetNetworkOwner then
					root:SetNetworkOwner(LP)
				end
			end)
		end
	end
	updateTpBatButtonWithAntiDie(TPBatState.enabled)
	if mobSetBatTP then
		pcall(mobSetBatTP, TPBatState.enabled)
	end
	return TPBatState.enabled
end
function toggleBatTP()
	return tpBatSetEnabled(not TPBatState.enabled)
end
LP.CharacterAdded:Connect(function(character)
	if TPBatState.enabled then
		task.wait(0.1)
		tpBatHookAntiDie(character)
	end
end)
function buildGui()
	local PREMIUM = {
		bg = Color3.fromRGB(13, 14, 17),
		surface = Color3.fromRGB(25, 27, 31),
		surface2 = Color3.fromRGB(39, 42, 48),
		border = Color3.fromRGB(205, 210, 220),
		borderSoft = Color3.fromRGB(105, 110, 120),
		accent = Color3.fromRGB(225, 230, 238),
		text = Color3.fromRGB(248, 249, 252),
		textDim = Color3.fromRGB(175, 180, 190),
		danger = Color3.fromRGB(255, 80, 80),
		success = Color3.fromRGB(130, 210, 150),
	}
	local function makeCorner(parent, radius)
		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(0, radius or 12)
		c.Parent = parent
		return c
	end
	local function makeStroke(parent, color, thickness, transparency)
		local s = Instance.new("UIStroke")
		s.Color = color or PREMIUM.border
		s.Thickness = thickness or 1.2
		s.Transparency = transparency or 0.35
		s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		s.Parent = parent
		return s
	end
	local function makeSoftGradient(parent, rotation)
		local g = Instance.new("UIGradient")
		g.Rotation = rotation or 90
		g.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, Color3.fromRGB(101, 207, 251)),
			ColorSequenceKeypoint.new(0.45, Color3.fromRGB(73, 191, 251)),
			ColorSequenceKeypoint.new(1.00, Color3.fromRGB(62, 178, 243)),
		})
		g.Parent = parent
		return g
	end
	local function makeShineGradient(parent)
		local g = Instance.new("UIGradient")
		g.Rotation = 45
		g.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 250, 220)),
			ColorSequenceKeypoint.new(0.35, Color3.fromRGB(101, 198, 251)),
			ColorSequenceKeypoint.new(0.70, Color3.fromRGB(73, 178, 251)),
			ColorSequenceKeypoint.new(1.00, Color3.fromRGB(57, 152, 205)),
		})
		g.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0.00, 0.70),
			NumberSequenceKeypoint.new(0.50, 0.50),
			NumberSequenceKeypoint.new(1.00, 0.80),
		})
		g.Parent = parent
		return g
	end
	local function createPremiumButton(parent, text, size, position)
		local btn = Instance.new("TextButton")
		btn.Size = size or UDim2.new(1, -20, 0, 36)
		btn.Position = position or UDim2.new(0, 10, 0, 0)
		btn.BackgroundColor3 = PREMIUM.surface2
		btn.BackgroundTransparency = 0.15
		btn.BorderSizePixel = 0
		btn.Text = text or ""
		btn.TextColor3 = PREMIUM.text
		btn.Font = Enum.Font.GothamMedium
		btn.TextSize = 15
		btn.AutoButtonColor = false
		btn.Parent = parent
		makeCorner(btn, 10)
		local stroke = makeStroke(btn, PREMIUM.borderSoft, 1.1, 0.45)
		local shine = Instance.new("Frame")
		shine.Size = UDim2.new(1, 0, 1, 0)
		shine.BackgroundTransparency = 1
		shine.BorderSizePixel = 0
		shine.ZIndex = 2
		shine.Parent = btn
		makeCorner(shine, 10)
		makeShineGradient(shine)
		local hoverIn = TS:Create(
			btn,
			TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
			{ BackgroundTransparency = 0.05, BackgroundColor3 = Color3.fromRGB(60, 48, 16) }
		)
		local hoverOut = TS:Create(
			btn,
			TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
			{ BackgroundTransparency = 0.15, BackgroundColor3 = PREMIUM.surface2 }
		)
		local strokeIn = TS:Create(stroke, TweenInfo.new(0.18), { Transparency = 0.22, Thickness = 1.4 })
		local strokeOut = TS:Create(stroke, TweenInfo.new(0.22), { Transparency = 0.45, Thickness = 1.1 })
		btn.MouseEnter:Connect(function()
			hoverIn:Play()
			strokeIn:Play()
		end)
		btn.MouseLeave:Connect(function()
			hoverOut:Play()
			strokeOut:Play()
		end)
		return btn, stroke
	end
	local function createPremiumToggle(parent, labelText, defaultState, callback)
		local row = Instance.new("Frame")
		row.Size = UDim2.new(1, -20, 0, 40)
		row.BackgroundTransparency = 1
		row.Parent = parent
		local label = Instance.new("TextLabel")
		label.Size = UDim2.new(1, -70, 1, 0)
		label.Position = UDim2.new(0, 0, 0, 0)
		label.BackgroundTransparency = 1
		label.Text = labelText
		label.TextColor3 = PREMIUM.text
		label.Font = Enum.Font.Gotham
		label.TextSize = 13
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.Parent = row
		local track = Instance.new("Frame")
		track.Size = UDim2.new(0, 46, 0, 24)
		track.Position = UDim2.new(1, -50, 0.5, -12)
		track.BackgroundColor3 = defaultState and Color3.fromRGB(70, 90, 130) or Color3.fromRGB(35, 37, 45)
		track.BorderSizePixel = 0
		track.Parent = row
		makeCorner(track, 12)
		makeStroke(track, PREMIUM.borderSoft, 1, 0.5)
		local knob = Instance.new("Frame")
		knob.Size = UDim2.new(0, 18, 0, 18)
		knob.Position = defaultState and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)
		knob.BackgroundColor3 = Color3.fromRGB(245, 248, 255)
		knob.BorderSizePixel = 0
		knob.Parent = track
		makeCorner(knob, 9)
		makeStroke(knob, Color3.fromRGB(200, 210, 230), 1, 0.3)
		local state = defaultState
		local function setState(newState, animate)
			state = newState
			local goalPos = state and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)
			local goalColor = state and Color3.fromRGB(70, 90, 130) or Color3.fromRGB(35, 37, 45)
			if animate then
				TS:Create(
					knob,
					TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
					{ Position = goalPos }
				):Play()
				TS:Create(track, TweenInfo.new(0.2), { BackgroundColor3 = goalColor }):Play()
			else
				knob.Position = goalPos
				track.BackgroundColor3 = goalColor
			end
			if callback then
				callback(state)
			end
		end
		track.InputBegan:Connect(function(input)
			if
				input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.Touch
			then
				setState(not state, true)
			end
		end)
		return row, setState, function()
			return state
		end
	end
	local function createSectionHeader(parent, text)
		local header = Instance.new("Frame")
		header.Size = UDim2.new(1, -20, 0, 28)
		header.BackgroundTransparency = 1
		header.Parent = parent
		local line = Instance.new("Frame")
		line.Size = UDim2.new(0, 3, 0, 16)
		line.Position = UDim2.new(0, 0, 0.5, -8)
		line.BackgroundColor3 = PREMIUM.accent
		line.BorderSizePixel = 0
		line.Parent = header
		makeCorner(line, 2)
		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(1, -16, 1, 0)
		lbl.Position = UDim2.new(0, 12, 0, 0)
		lbl.BackgroundTransparency = 1
		lbl.Text = text
		lbl.TextColor3 = PREMIUM.accent
		lbl.Font = Enum.Font.GothamBold
		lbl.TextSize = 12
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.Parent = header
		return header
	end
	local ROW_BG = Color3.fromRGB(95, 185, 255)
	local ROW_BORDER = Color3.fromRGB(62, 178, 251)
	local WHITE = Color3.fromRGB(40, 28, 5)
	local INP = Color3.fromRGB(95, 204, 251)
	local GUI_W, GUI_H = 348, 560
	local BANNER_H = 100
	local ZEY_LOGO_FILE = "ZeyHubb_vs_logo.png"
	local ZEY_LOGO_ASSET = ""
	local _ZEY_LOGO_B64 =
		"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"
	local function _zeyB64Decode(data)
		if type(data) ~= "string" or data == "" then
			return nil
		end
		if crypt and crypt.base64 and type(crypt.base64.decode) == "function" then
			local ok, r = pcall(crypt.base64.decode, data)
			if ok and type(r) == "string" then
				return r
			end
		end
		if base64 and type(base64.decode) == "function" then
			local ok, r = pcall(base64.decode, data)
			if ok and type(r) == "string" then
				return r
			end
		end
		if syn and syn.crypt and syn.crypt.base64 and type(syn.crypt.base64.decode) == "function" then
			local ok, r = pcall(syn.crypt.base64.decode, data)
			if ok and type(r) == "string" then
				return r
			end
		end
		local b = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
		local t = {}
		for i = 1, #b do
			t[b:sub(i, i)] = i - 1
		end
		data = data:gsub("%s", ""):gsub("=", "")
		local out = {}
		local i = 1
		local n = #data
		while i <= n do
			local a = t[data:sub(i, i)] or 0
			local c2 = t[data:sub(i + 1, i + 1)] or 0
			local c3 = t[data:sub(i + 2, i + 2)] or 0
			local c4 = t[data:sub(i + 3, i + 3)] or 0
			local n1 = a * 4 + math.floor(c2 / 16)
			local n2 = (c2 % 16) * 16 + math.floor(c3 / 4)
			local n3 = (c3 % 4) * 64 + c4
			out[#out + 1] = string.char(n1 % 256)
			if i + 2 <= n then
				out[#out + 1] = string.char(n2 % 256)
			end
			if i + 3 <= n then
				out[#out + 1] = string.char(n3 % 256)
			end
			i = i + 4
		end
		return table.concat(out)
	end
	local function _zeyEnsureLogoFile()
		local getAsset = getcustomasset or getsynasset
		if type(writefile) ~= "function" then
			return nil
		end
		local decoded = _zeyB64Decode(_ZEY_LOGO_B64)
		if type(decoded) ~= "string" or #decoded < 100 then
			return nil
		end
		pcall(writefile, ZEY_LOGO_FILE, decoded)
		if type(getAsset) == "function" then
			local ok, asset = pcall(getAsset, ZEY_LOGO_FILE)
			if ok and type(asset) == "string" and asset ~= "" then
				return asset
			end
		end
		return nil
	end
	local _zeyLogoResolved = _zeyEnsureLogoFile()
	if type(_zeyLogoResolved) == "string" and _zeyLogoResolved ~= "" then
		ZEY_LOGO_ASSET = _zeyLogoResolved
	end
	local ACCENT = Color3.fromRGB(200, 205, 215)
	local ACCENT2 = Color3.fromRGB(205, 210, 220)
	local MUTED = Color3.fromRGB(112, 152, 171)
	local GUI_NAMES = { "RivalHub", "RivalHubMobilePanel", "RivalHubSpeedIndicator", "RivalHubBootErrors" }
	local _okCg, _coreGui = pcall(function()
		return game:GetService("CoreGui")
	end)
	local _pgOld = LP:FindFirstChild("PlayerGui")
	for _, n in ipairs(GUI_NAMES) do
		if _okCg and _coreGui then
			local okFind, oldCg = pcall(function()
				return _coreGui:FindFirstChild(n)
			end)
			if okFind and oldCg then
				pcall(function()
					oldCg:Destroy()
				end)
			end
		end
		if _pgOld then
			local okFind2, o = pcall(function()
				return _pgOld:FindFirstChild(n)
			end)
			if okFind2 and o then
				pcall(function()
					o:Destroy()
				end)
			end
		end
	end
	gui = Instance.new("ScreenGui")
	gui.Name = "RivalHub"
	gui.Enabled = false
	gui.ResetOnSpawn = false
	gui.DisplayOrder = 10
	gui.IgnoreGuiInset = true
	pcall(function()
		if syn and syn.protect_gui then
			syn.protect_gui(gui)
		end
	end)
	local guiOk = pcall(function()
		gui.Parent = game:GetService("CoreGui")
	end)
	if not guiOk then
		gui.Parent = LP:WaitForChild("PlayerGui")
	end
	local _zeyUiClickSound = Instance.new("Sound")
	_zeyUiClickSound.Name = "ZeyHubbUIClickSound"
	_zeyUiClickSound.SoundId = "rbxassetid://6895079853"
	_zeyUiClickSound.Volume = 0.68
	_zeyUiClickSound.Parent = gui
	local function _zeyBindClickSound(obj)
		if
			not obj
			or not (obj:IsA("TextButton") or obj:IsA("ImageButton"))
			or obj:GetAttribute("ZeyHubbClickSoundBound")
		then
			return
		end
		obj:SetAttribute("ZeyHubbClickSoundBound", true)
		obj.Activated:Connect(function()
			if not _zeyUiClickSound or not _zeyUiClickSound.Parent then
				return
			end
			_zeyUiClickSound:Stop()
			_zeyUiClickSound.TimePosition = 0
			_zeyUiClickSound:Play()
		end)
	end
	for _, obj in ipairs(gui:GetDescendants()) do
		_zeyBindClickSound(obj)
	end
	gui.DescendantAdded:Connect(function(obj)
		task.defer(_zeyBindClickSound, obj)
	end)
	main = Instance.new("Frame", gui)
	main.Size = UDim2.new(0, GUI_W, 0, GUI_H)
	main.Position = UDim2.new(0, 20, 1, -590)
	main.BackgroundColor3 = Color3.fromRGB(12, 13, 16)
	main.BackgroundTransparency = 0
	main.BorderSizePixel = 0
	local mainSurfaceGrad = Instance.new("UIGradient", main)
	mainSurfaceGrad.Name = "PremiumSilverSurface"
	mainSurfaceGrad.Rotation = 90
	mainSurfaceGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(55, 58, 65)),
		ColorSequenceKeypoint.new(0.38, Color3.fromRGB(22, 24, 28)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 9, 12)),
	})
	main.ClipsDescendants = true
	main.Active = true
	main.Selectable = true
	pcall(function()
		local d = _G.__ZeyHubbDragFrame or drag
		if type(d) == "function" then
			d(main, BANNER_H)
		end
	end)
	Instance.new("UICorner", main).CornerRadius = UDim.new(0, 18)
	local mainStroke = Instance.new("UIStroke", main)
	mainStroke.Name = "MainAura"
	mainStroke.Color = Color3.fromRGB(205, 210, 220)
	mainStroke.Thickness = 1.4
	mainStroke.Transparency = 0.32
	local mainInnerAura = Instance.new("Frame", main)
	mainInnerAura.Name = "PremiumInnerAura"
	mainInnerAura.Size = UDim2.new(1, -6, 1, -6)
	mainInnerAura.Position = UDim2.new(0, 3, 0, 3)
	mainInnerAura.BackgroundTransparency = 1
	mainInnerAura.BorderSizePixel = 0
	mainInnerAura.ZIndex = 0
	Instance.new("UICorner", mainInnerAura).CornerRadius = UDim.new(0, 15)
	local innerStroke = Instance.new("UIStroke", mainInnerAura)
	innerStroke.Color = Color3.fromRGB(145, 150, 160)
	innerStroke.Thickness = 1
	innerStroke.Transparency = 0.68
	local mainInnerGlow = Instance.new("Frame", main)
	mainInnerGlow.Name = "InnerGlow"
	mainInnerGlow.Size = UDim2.new(1, -4, 1, -4)
	mainInnerGlow.Position = UDim2.new(0, 2, 0, 2)
	mainInnerGlow.BackgroundTransparency = 1
	mainInnerGlow.BorderSizePixel = 0
	mainInnerGlow.ZIndex = 1
	Instance.new("UICorner", mainInnerGlow).CornerRadius = UDim.new(0, 16)
	local innerStroke = Instance.new("UIStroke", mainInnerGlow)
	innerStroke.Color = Color3.fromRGB(190, 196, 207)
	innerStroke.Thickness = 0.65
	innerStroke.Transparency = 0.78
	local scriptHeader = Instance.new("Frame", main)
	scriptHeader.Name = "ScriptHeader"
	scriptHeader.Size = UDim2.new(1, 0, 0, BANNER_H)
	scriptHeader.Position = UDim2.new(0, 0, 0, 0)
	scriptHeader.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	scriptHeader.BackgroundTransparency = 1
	scriptHeader.BorderSizePixel = 0
	scriptHeader.ClipsDescendants = true
	scriptHeader.ZIndex = 20
	scriptHeader.Active = true
	Instance.new("UICorner", scriptHeader).CornerRadius = UDim.new(0, 16)
	local headerLogo = Instance.new("ImageLabel", scriptHeader)
	headerLogo.Name = "ZeyLogoBanner"
	headerLogo.Size = UDim2.new(1, -4, 1, -2)
	headerLogo.Position = UDim2.new(0, 2, 0, 1)
	headerLogo.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	headerLogo.BackgroundTransparency = 1
	headerLogo.BorderSizePixel = 0
	headerLogo.ScaleType = Enum.ScaleType.Stretch
	headerLogo.ImageTransparency = 0
	headerLogo.ZIndex = 20
	headerLogo.ClipsDescendants = true
	headerLogo.Active = false
	headerLogo.Selectable = false
	Instance.new("UICorner", headerLogo).CornerRadius = UDim.new(0, 18)
	do
		local function resolveZeyLogo()
			if type(ZEY_LOGO_ASSET) == "string" and ZEY_LOGO_ASSET ~= "" then
				return ZEY_LOGO_ASSET
			end
			if type(_zeyLogoResolved) == "string" and _zeyLogoResolved ~= "" then
				return _zeyLogoResolved
			end
			local again = _zeyEnsureLogoFile and _zeyEnsureLogoFile()
			if type(again) == "string" and again ~= "" then
				ZEY_LOGO_ASSET = again
				return again
			end
			local getAsset = getcustomasset or getsynasset
			if type(getAsset) == "function" and type(isfile) == "function" and isfile(ZEY_LOGO_FILE) then
				local ok, asset = pcall(getAsset, ZEY_LOGO_FILE)
				if ok and type(asset) == "string" and asset ~= "" then
					return asset
				end
			end
			return ""
		end
		local logoImg = resolveZeyLogo()
		headerLogo.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		headerLogo.BackgroundTransparency = 1
		if logoImg ~= "" then
			headerLogo.Image = logoImg
			headerLogo.ImageTransparency = 0
		else
			headerLogo.Image = ""
		end
		task.defer(function()
			local img = resolveZeyLogo()
			if img ~= "" and headerLogo and headerLogo.Parent then
				headerLogo.Image = img
			end
		end)
		_G.__ZeyHubbSetLogo = function(assetOrPath)
			if type(assetOrPath) ~= "string" or assetOrPath == "" then
				return
			end
			if assetOrPath:find("rbxasset") or assetOrPath:find("http") then
				headerLogo.Image = assetOrPath
				ZEY_LOGO_ASSET = assetOrPath
				return
			end
			local getAsset = getcustomasset or getsynasset
			if type(getAsset) == "function" then
				local ok, a = pcall(getAsset, assetOrPath)
				if ok and a then
					headerLogo.Image = a
				end
			end
		end
	end
	headerLogo.Visible = true
	headerLogo.BackgroundTransparency = 1
	headerLogo.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	headerLogo.ImageTransparency = 0
	headerLogo.ScaleType = Enum.ScaleType.Fit
	headerLogo.BorderSizePixel = 0
	headerLogo.ZIndex = 30
	headerLogo.ImageColor3 = Color3.fromRGB(255, 255, 255)
	scriptHeader.BackgroundTransparency = 1
	scriptHeader.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	scriptHeader.Size = UDim2.new(1, 0, 0, BANNER_H)
	pcall(function()
		local img = nil
		if type(_zeyEnsureLogoFile) == "function" then
			img = _zeyEnsureLogoFile()
		end
		if (not img or img == "") and type(ZEY_LOGO_ASSET) == "string" then
			img = ZEY_LOGO_ASSET
		end
		if type(img) == "string" and img ~= "" then
			headerLogo.Image = img
			ZEY_LOGO_ASSET = img
		end
	end)
	local sepBar = Instance.new("Frame", main)
	sepBar.Name = "HeaderSeparator"
	sepBar.Size = UDim2.new(1, -24, 0, 3)
	sepBar.Position = UDim2.new(0, 12, 0, BANNER_H - 6)
	sepBar.BackgroundColor3 = (selectedColor or Color3.fromRGB(80, 170, 255))
	sepBar.BorderSizePixel = 0
	sepBar.ZIndex = 25
	Instance.new("UICorner", sepBar).CornerRadius = UDim.new(1, 0)
	local sepGrad = Instance.new("UIGradient", sepBar)
	sepGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 255, 255)),
		ColorSequenceKeypoint.new(0.25, (selectedColor or Color3.fromRGB(80, 170, 255))),
		ColorSequenceKeypoint.new(0.50, Color3.fromRGB(255, 255, 255)),
		ColorSequenceKeypoint.new(0.75, (selectedColor or Color3.fromRGB(80, 170, 255))),
		ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 255, 255)),
	})
	local sepStroke = Instance.new("UIStroke", sepBar)
	sepStroke.Color = Color3.fromRGB(255, 255, 255)
	sepStroke.Thickness = 1
	sepStroke.Transparency = 0.4
	_G.__ZeyHubbSepBar = sepBar
	local headerFade = Instance.new("Frame", scriptHeader)
	headerFade.Name = "BannerFade"
	headerFade.Size = UDim2.new(1, 0, 0, 48)
	headerFade.Position = UDim2.new(0, 0, 1, -48)
	headerFade.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	headerFade.BackgroundTransparency = 1
	headerFade.BorderSizePixel = 0
	headerFade.ZIndex = 21
	headerFade.Visible = false
	headerFade.Active = false
	local fadeGrad = Instance.new("UIGradient", headerFade)
	fadeGrad.Rotation = 90
	fadeGrad.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.35, 0.55),
		NumberSequenceKeypoint.new(1, 0),
	})
	local headerLine = Instance.new("Frame", scriptHeader)
	headerLine.Name = "HeaderShine"
	headerLine.Size = UDim2.new(1, -24, 0, 2)
	headerLine.Position = UDim2.new(0, 12, 1, -2)
	headerLine.BackgroundColor3 = Color3.fromRGB(190, 196, 207)
	headerLine.BorderSizePixel = 0
	headerLine.ZIndex = 22
	Instance.new("UICorner", headerLine).CornerRadius = UDim.new(1, 0)
	local hlGrad = Instance.new("UIGradient", headerLine)
	hlGrad.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0.00, 1),
		NumberSequenceKeypoint.new(0.2, 0.2),
		NumberSequenceKeypoint.new(0.5, 0),
		NumberSequenceKeypoint.new(0.8, 0.2),
		NumberSequenceKeypoint.new(1.00, 1),
	})
	local hubTitle = Instance.new("TextLabel", scriptHeader)
	hubTitle.Name = "HubTitle"
	hubTitle.Size = UDim2.new(1, -60, 0, 28)
	hubTitle.Position = UDim2.new(0, 12, 1, -36)
	hubTitle.BackgroundTransparency = 1
	hubTitle.Text = ""
	hubTitle.TextColor3 = Color3.fromRGB(20, 15, 0)
	hubTitle.Font = Enum.Font.GothamBlack
	hubTitle.TextSize = 18
	hubTitle.TextXAlignment = Enum.TextXAlignment.Left
	hubTitle.ZIndex = 22
	hubTitle.Visible = false
	local titleGrad = Instance.new("UIGradient", hubTitle)
	titleGrad.Name = "TitleShine"
	titleGrad.Rotation = 0
	titleGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromRGB(240, 250, 255)),
		ColorSequenceKeypoint.new(0.25, Color3.fromRGB(230, 232, 235)),
		ColorSequenceKeypoint.new(0.55, Color3.fromRGB(195, 200, 210)),
		ColorSequenceKeypoint.new(0.80, Color3.fromRGB(184, 186, 189)),
		ColorSequenceKeypoint.new(1.00, Color3.fromRGB(208, 211, 216)),
	})
	local titleStroke = Instance.new("UIStroke", hubTitle)
	titleStroke.Name = "TitleGlow"
	titleStroke.Color = Color3.fromRGB(190, 197, 208)
	titleStroke.Thickness = 0.9
	titleStroke.Transparency = 0.68
	do
		local dragHandle = scriptHeader
		local dragTarget = main
		local dragging = false
		local dragInput = nil
		local dragStart = nil
		local startAbs = nil
		local function getViewportSize()
			local cam = workspace.CurrentCamera
			if cam and cam.ViewportSize then
				return cam.ViewportSize
			end
			return Vector2.new(1280, 720)
		end
		function clampMainToScreen()
			if not main or not main.Parent then
				return
			end
			local vs = getViewportSize()
			local w = main.AbsoluteSize.X
			local h = main.AbsoluteSize.Y
			if w < 10 then
				w = GUI_W
			end
			if h < 10 then
				h = GUI_H
			end
			local margin = 6
			local maxX = math.max(margin, vs.X - w - margin)
			local maxY = math.max(margin, vs.Y - h - margin)
			local abs = main.AbsolutePosition
			local x = math.clamp(abs.X, margin, maxX)
			local y = math.clamp(abs.Y, margin, maxY)
			main.Position = UDim2.fromOffset(math.floor(x + 0.5), math.floor(y + 0.5))
		end
		_G.__ZeyHubbClampMainToScreen = clampMainToScreen
		local function update(input)
			if not dragging or uiLocked or not dragTarget or not dragTarget.Parent or not startAbs then
				return
			end
			local delta = input.Position - dragStart
			local vs = getViewportSize()
			local w = dragTarget.AbsoluteSize.X
			local h = dragTarget.AbsoluteSize.Y
			if w < 10 then
				w = GUI_W
			end
			if h < 10 then
				h = GUI_H
			end
			local margin = 6
			local maxX = math.max(margin, vs.X - w - margin)
			local maxY = math.max(margin, vs.Y - h - margin)
			local x = math.clamp(startAbs.X + delta.X, margin, maxX)
			local y = math.clamp(startAbs.Y + delta.Y, margin, maxY)
			dragTarget.Position = UDim2.fromOffset(math.floor(x + 0.5), math.floor(y + 0.5))
		end
		local function beginDrag(input)
			if uiLocked or _isDraggingButton then
				return
			end
			if
				input.UserInputType ~= Enum.UserInputType.MouseButton1
				and input.UserInputType ~= Enum.UserInputType.Touch
			then
				return
			end
			dragging = true
			dragInput = input
			dragStart = input.Position
			startAbs = dragTarget.AbsolutePosition
		end
		local function endDrag(input)
			if input and dragInput and input ~= dragInput then
				return
			end
			if dragging then
				dragging = false
				dragInput = nil
				startAbs = nil
				pcall(clampMainToScreen)
				task.defer(function()
					pcall(saveAllSettings)
				end)
			end
		end
		dragHandle.Active = true
		dragHandle.InputBegan:Connect(function(input)
			beginDrag(input)
		end)
		dragHandle.InputEnded:Connect(function(input)
			endDrag(input)
		end)
		UIS.InputChanged:Connect(function(input)
			if input == dragInput and dragging then
				update(input)
			end
		end)
		UIS.InputEnded:Connect(function(input)
			if
				input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.Touch
			then
				endDrag(input)
			end
		end)
		for _, child in ipairs(dragHandle:GetDescendants()) do
			if child:IsA("GuiObject") then
				child.Active = false
			end
		end
		dragHandle.Active = true
		pcall(function()
			local cam = workspace.CurrentCamera
			if cam then
				cam:GetPropertyChangedSignal("ViewportSize"):Connect(function()
					task.defer(function()
						pcall(clampMainToScreen)
					end)
				end)
			end
		end)
		task.defer(function()
			pcall(clampMainToScreen)
		end)
		_G.__ZeyHubbMainWindowDragBound = true
	end
	task.spawn(function()
		while hubTitle and hubTitle.Parent and titleGrad and titleGrad.Parent do
			titleGrad.Offset = Vector2.new(-1, 0)
			local tw = TS:Create(titleGrad, TweenInfo.new(1.8, Enum.EasingStyle.Linear), { Offset = Vector2.new(1, 0) })
			tw:Play()
			tw.Completed:Wait()
			task.wait(0.15)
		end
	end)
	task.spawn(function()
		local up = true
		while hubTitle and hubTitle.Parent and titleStroke and titleStroke.Parent do
			local goalT = up and 0.05 or 0.4
			local goalTh = up and 2.8 or 1.8
			local tw = TS:Create(
				titleStroke,
				TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
				{ Transparency = goalT, Thickness = goalTh }
			)
			tw:Play()
			tw.Completed:Wait()
			up = not up
		end
	end)
	local discordTop = Instance.new("Frame", scriptHeader)
	discordTop.Name = "DiscordTop"
	discordTop.Visible = false
	discordTop.Size = UDim2.new(0, 1, 0, 1)
	discordTop.Position = UDim2.new(0, 0, 0, 0)
	discordTop.BackgroundTransparency = 1
	discordTop.ZIndex = 1
	local byText = ""
	local byLetters = {}
	local letterW = 11
	for i = 1, #byText do
		local ch = byText:sub(i, i)
		local lbl = Instance.new("TextLabel", discordTop)
		lbl.Name = "L" .. i
		lbl.Size = UDim2.new(0, letterW, 1, 0)
		lbl.Position = UDim2.new(0, (i - 1) * letterW, 0, 0)
		lbl.BackgroundTransparency = 1
		lbl.Text = ch
		lbl.TextColor3 = Color3.fromRGB(145, 150, 160)
		lbl.Font = Enum.Font.GothamBold
		lbl.TextSize = 13
		lbl.TextXAlignment = Enum.TextXAlignment.Center
		lbl.ZIndex = 23
		local ls = Instance.new("UIStroke", lbl)
		ls.Color = Color3.fromRGB(195, 200, 210)
		ls.Thickness = 1.1
		ls.Transparency = 0.85
		byLetters[i] = { lbl = lbl, stroke = ls }
	end
	task.spawn(function()
		while discordTop and discordTop.Parent do
			for i, item in ipairs(byLetters) do
				if not (item.lbl and item.lbl.Parent) then
					return
				end
				item.lbl.TextColor3 = Color3.fromRGB(20, 15, 0)
				item.stroke.Transparency = 0.15
				item.stroke.Color = Color3.fromRGB(177, 180, 185)
				task.wait(0.07)
				item.lbl.TextColor3 = Color3.fromRGB(155, 160, 170)
				item.stroke.Transparency = 0.45
				task.wait(0.02)
			end
			for _, item in ipairs(byLetters) do
				if item.lbl and item.lbl.Parent then
					item.lbl.TextColor3 = Color3.fromRGB(145, 150, 160)
					item.stroke.Transparency = 0.75
				end
			end
			task.wait(0.35)
		end
	end)
	local avatarFrame = Instance.new("Frame", scriptHeader)
	avatarFrame.Visible = false
	avatarFrame.Size = UDim2.new(0, 1, 0, 1)
	avatarFrame.Position = UDim2.new(0, 0, 0, 0)
	avatarFrame.BackgroundTransparency = 1
	avatarFrame.BorderSizePixel = 0
	avatarFrame.ZIndex = 1
	Instance.new("UICorner", avatarFrame).CornerRadius = UDim.new(1, 0)
	local avStroke = Instance.new("UIStroke", avatarFrame)
	avStroke.Color = Color3.fromRGB(205, 210, 220)
	avStroke.Thickness = 1.8
	avStroke.Transparency = 0.1
	local avatarImg = Instance.new("ImageLabel", avatarFrame)
	avatarImg.Size = UDim2.new(1, 2, 1, 2)
	avatarImg.Position = UDim2.new(0, -1, 0, -1)
	avatarImg.BackgroundTransparency = 1
	avatarImg.Image = "rbxthumb://type=AvatarHeadShot&id=" .. LP.UserId .. "&w=150&h=150"
	avatarImg.ZIndex = 23
	Instance.new("UICorner", avatarImg).CornerRadius = UDim.new(1, 0)
	local displayNameLbl = Instance.new("TextLabel", scriptHeader)
	displayNameLbl.Visible = false
	displayNameLbl.Size = UDim2.new(0, 1, 0, 1)
	displayNameLbl.BackgroundTransparency = 1
	displayNameLbl.Text = LP.DisplayName
	local usernameLbl = Instance.new("TextLabel", scriptHeader)
	usernameLbl.Visible = false
	usernameLbl.Size = UDim2.new(0, 1, 0, 1)
	usernameLbl.BackgroundTransparency = 1
	usernameLbl.Text = "@" .. LP.Name
	local bgImage = Instance.new("ImageLabel", main)
	bgImage.Name = "BackgroundImage"
	bgImage.Size = UDim2.new(1, 0, 1, 0)
	bgImage.Position = UDim2.new(0, 0, 0, 0)
	bgImage.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	bgImage.BackgroundTransparency = 1
	bgImage.Image = ""
	bgImage.ImageTransparency = 1
	bgImage.ScaleType = Enum.ScaleType.Crop
	bgImage.ZIndex = 0
	bgImage.Visible = false
	bgImage.ClipsDescendants = true
	Instance.new("UICorner", bgImage).CornerRadius = UDim.new(0, 18)
	task.defer(function()
		local img = (type(ZEY_LOGO_ASSET) == "string" and ZEY_LOGO_ASSET ~= "" and ZEY_LOGO_ASSET)
			or (type(_zeyLogoResolved) == "string" and _zeyLogoResolved)
			or ""
		if img == "" and type(_zeyEnsureLogoFile) == "function" then
			img = _zeyEnsureLogoFile() or ""
		end
		if headerLogo and headerLogo.Parent and img ~= "" then
			headerLogo.Image = img
		end
	end)
	mainUIScale = Instance.new("UIScale", main)
	mainUIScale.Scale = uiScaleValue / 100
	local closeBtn = Instance.new("TextButton", main)
	closeBtn.Size = UDim2.new(0, 24, 0, 24)
	closeBtn.Position = UDim2.new(1, -32, 0, 10)
	closeBtn.BackgroundColor3 = Color3.fromRGB(30, 32, 38)
	closeBtn.BackgroundTransparency = 0.15
	closeBtn.BorderSizePixel = 0
	closeBtn.Text = "−"
	closeBtn.TextColor3 = Color3.fromRGB(168, 170, 173)
	closeBtn.Font = Enum.Font.GothamBold
	closeBtn.TextSize = 22
	Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)
	closeBtn.AutoButtonColor = false
	closeBtn.ZIndex = 250
	closeBtn.MouseEnter:Connect(function()
		TS:Create(closeBtn, TweenInfo.new(0.12), { TextColor3 = getThemeColor() }):Play()
	end)
	closeBtn.MouseLeave:Connect(function()
		TS:Create(closeBtn, TweenInfo.new(0.12), { TextColor3 = Color3.fromRGB(20, 15, 0) }):Play()
	end)
	miniBtn = Instance.new("TextButton", gui)
	miniBtn.Name = "MinimizedFrame"
	miniBtn.Size = UDim2.new(0, 360, 0, 96)
	miniBtn.Position = UDim2.new(0, 18, 0, 60)
	do
		local miniScale = Instance.new("UIScale", miniBtn)
		miniScale.Name = "MiniScale"
		miniScale.Scale = 130 / 360
	end
	miniBtn.BackgroundColor3 = Color3.fromRGB(18, 19, 23)
	miniBtn.BackgroundTransparency = 0
	miniBtn.BorderSizePixel = 0
	miniBtn.Text = ""
	miniBtn.AutoButtonColor = false
	miniBtn.ZIndex = 21
	miniBtn.Visible = false
	Instance.new("UICorner", miniBtn).CornerRadius = UDim.new(0, 28)
	local miniOuterStroke = Instance.new("UIStroke", miniBtn)
	miniOuterStroke.Name = "MiniOuterStroke"
	miniOuterStroke.Color = Color3.fromRGB(220, 224, 232)
	miniOuterStroke.Thickness = 2.8
	miniOuterStroke.Transparency = 0.05
	local miniInnerStroke = Instance.new("UIStroke", miniBtn)
	miniInnerStroke.Name = "MiniInnerStroke"
	miniInnerStroke.Color = Color3.fromRGB(95, 100, 110)
	miniInnerStroke.Thickness = 1.2
	miniInnerStroke.Transparency = 0.45
	miniInnerStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	local ZEY_BTN_LOGO_B64 = ""
	local function loadZeyBtnLogo()
		local getAsset = getcustomasset or getsynasset
		if type(writefile) ~= "function" or type(getAsset) ~= "function" then
			return ""
		end
		local path = "ZeyHubb_btn_logo.jpg"
		local function b64decode(data)
			if crypt and type(crypt.base64decode) == "function" then
				local ok, r = pcall(crypt.base64decode, data)
				if ok and r then
					return r
				end
			end
			if base64 and type(base64.decode) == "function" then
				local ok, r = pcall(base64.decode, data)
				if ok and r then
					return r
				end
			end
			local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
			local map = {}
			for i = 1, #chars do
				map[chars:sub(i, i)] = i - 1
			end
			local out, n = {}, 0
			local buf, bits = 0, 0
			for i = 1, #data do
				local v = map[data:sub(i, i)]
				if v then
					buf = buf * 64 + v
					bits = bits + 6
					if bits >= 8 then
						bits = bits - 8
						local byte = math.floor(buf / (2 ^ bits))
						buf = buf - byte * (2 ^ bits)
						n = n + 1
						out[n] = string.char(byte)
					end
				end
			end
			return table.concat(out)
		end
		local raw = b64decode(ZEY_BTN_LOGO_B64)
		if type(raw) == "string" and #raw > 100 then
			pcall(writefile, path, raw)
		end
		local ok, asset = pcall(getAsset, path)
		if ok and asset and asset ~= "" then
			return asset
		end
		return ""
	end -- background image synced with UI themes
	local miniBg = Instance.new("ImageLabel", miniBtn)
	miniBg.Name = "MiniBg"
	miniBg.Size = UDim2.new(1, 0, 1, 0)
	miniBg.Position = UDim2.new(0, 0, 0, 0)
	miniBg.BackgroundTransparency = 1
	miniBg.BorderSizePixel = 0
	miniBg.ScaleType = Enum.ScaleType.Crop
	miniBg.ZIndex = 21
	miniBg.ImageTransparency = 0.05
	Instance.new("UICorner", miniBg).CornerRadius = UDim.new(0, 28)
	_G.__ZeyHubbMiniBg = miniBg
	local miniLogo = Instance.new("ImageLabel", miniBtn)
	miniLogo.Name = "ZeyBtnLogo"
	miniLogo.Size = UDim2.new(0.92, 0, 0.78, 0)
	miniLogo.Position = UDim2.new(0.04, 0, 0.11, 0)
	miniLogo.BackgroundTransparency = 1
	miniLogo.BorderSizePixel = 0
	miniLogo.ScaleType = Enum.ScaleType.Fit
	miniLogo.ZIndex = 23
	miniLogo.ImageTransparency = 0
	Instance.new("UICorner", miniLogo).CornerRadius = UDim.new(0, 12)
	_G.__ZeyHubbMiniTitle = miniLogo
	task.spawn(function()
		local img = nil
		if type(_zeyEnsureLogoFile) == "function" then
			img = _zeyEnsureLogoFile()
		end
		if (not img or img == "") and type(ZEY_LOGO_ASSET) == "string" then
			img = ZEY_LOGO_ASSET
		end
		if type(img) == "string" and img ~= "" then
			miniLogo.Image = img
		end
		pcall(function()
			local list = getThemeBackgroundList and getThemeBackgroundList() or {}
			local asset = list[backgroundIndex or 1] or list[1]
			if asset and asset ~= "" and showMenuBackground ~= false then
				miniBg.Image = asset
				miniBg.Visible = true
			end
		end)
	end)
	if miniOuterStroke then
		miniOuterStroke.Color = (selectedColor or Color3.fromRGB(80, 170, 255))
		miniOuterStroke.Thickness = 2.6
		miniOuterStroke.Transparency = 0.05
	end
	if miniInnerStroke then
		miniInnerStroke.Color = (selectedColor or Color3.fromRGB(80, 170, 255)):Lerp(Color3.new(1, 1, 1), 0.4)
		miniInnerStroke.Transparency = 0.35
	end
	local VABEDO_B64 =
		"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"
	local function loadVabedoFont()
		local getAsset = getcustomasset or getsynasset
		if type(writefile) ~= "function" or type(getAsset) ~= "function" then
			return nil
		end
		local ttfName, jsonName = "RivalHub_Vabedo.ttf", "RivalHub_Vabedo.json"
		local okAll, result = pcall(function()
			local need = true
			if type(isfile) == "function" then
				local okF, has = pcall(isfile, ttfName)
				if okF and has then
					need = false
				end
			end
			if need then
				local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
				local map = {}
				for i = 1, #chars do
					map[chars:sub(i, i)] = i - 1
				end
				local out, n = {}, 0
				local buf, bits = 0, 0
				for i = 1, #VABEDO_B64 do
					local v = map[VABEDO_B64:sub(i, i)]
					if v then
						buf = buf * 64 + v
						bits = bits + 6
						if bits >= 8 then
							bits = bits - 8
							local byte = math.floor(buf / (2 ^ bits))
							buf = buf - byte * (2 ^ bits)
							n = n + 1
							out[n] = string.char(byte)
						end
					end
				end
				local raw = {}
				for i = 1, n, 4096 do
					raw[#raw + 1] = table.concat(out, "", i, math.min(i + 4095, n))
				end
				writefile(ttfName, table.concat(raw))
			end
			local fam = game:GetService("HttpService"):JSONEncode({
				name = "Vabedo",
				faces = { { name = "Regular", weight = 400, style = "normal", assetId = getAsset(ttfName) } },
			})
			writefile(jsonName, fam)
			return Font.new(getAsset(jsonName), Enum.FontWeight.Regular, Enum.FontStyle.Normal)
		end)
		if okAll then
			return result
		end
		return nil
	end
	local miniTitle = Instance.new("TextLabel", miniBtn)
	miniTitle.Name = "RivalHubTitle"
	miniTitle.Size = UDim2.new(0, 0, 0, 0)
	miniTitle.BackgroundTransparency = 1
	miniTitle.Text = ""
	miniTitle.Visible = false
	miniTitle.ZIndex = 1
	local _mainAnimating = false
	local mainOriginalPos = UDim2.new(0, 20, 1, -590)
	_G.__RivalHubMainOriginalPos = mainOriginalPos
	main.Position = mainOriginalPos
	main:GetPropertyChangedSignal("Position"):Connect(function()
		if not _mainAnimating then
			mainOriginalPos = main.Position
			_G.__RivalHubMainOriginalPos = mainOriginalPos
		end
	end)
	local animScale = Instance.new("UIScale", main)
	animScale.Scale = 1
	local _openTween, _closeTween = nil, nil
	showGui = function()
		if not main then
			return
		end
		if _openTween then
			_openTween:Cancel()
		end
		if _closeTween then
			_closeTween:Cancel()
		end
		_mainAnimating = true
		main.Visible = true
		miniBtn.Visible = false
		main.Position = UDim2.new(0, 20, 1, -590)
		animScale.Scale = 0.5
		local info = TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		_openTween = TS:Create(main, info, { Position = mainOriginalPos })
		TS:Create(animScale, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
		_openTween:Play()
		_openTween.Completed:Connect(function()
			_openTween = nil
			_mainAnimating = false
			pcall(function()
				if clampMainToScreen then
					clampMainToScreen()
				elseif _G.__ZeyHubbClampMainToScreen then
					_G.__ZeyHubbClampMainToScreen()
				end
			end)
		end)
	end
	hideGui = function()
		if not main or not main.Visible then
			return
		end
		if _openTween then
			_openTween:Cancel()
		end
		if _closeTween then
			_closeTween:Cancel()
		end
		_mainAnimating = true
		local targetPos = UDim2.new(
			mainOriginalPos.X.Scale,
			mainOriginalPos.X.Offset - 60,
			mainOriginalPos.Y.Scale,
			mainOriginalPos.Y.Offset
		)
		local info = TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		_closeTween = TS:Create(main, info, { Position = targetPos })
		TS:Create(animScale, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Scale = 0.5 })
			:Play()
		_closeTween:Play()
		_closeTween.Completed:Connect(function()
			main.Visible = false
			miniBtn.Visible = true
			_closeTween = nil
			_mainAnimating = false
		end)
	end
	closeBtn.Activated:Connect(hideGui)
	miniBtn.Activated:Connect(showGui)
	local TAB_H = 58
	local tabBar = Instance.new("Frame", main)
	tabBar.Name = "TopTabBar"
	tabBar.Visible = true
	tabBar.Size = UDim2.new(0.94, 0, 0, TAB_H)
	tabBar.Position = UDim2.new(0.03, 0, 0, BANNER_H)
	tabBar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	tabBar.BackgroundTransparency = 1
	tabBar.BorderSizePixel = 0
	tabBar.ClipsDescendants = true
	tabBar.ZIndex = 15
	Instance.new("UICorner", tabBar).CornerRadius = UDim.new(0, 12)
	local barStroke = Instance.new("UIStroke", tabBar)
	barStroke.Color = Color3.fromRGB(190, 190, 190)
	barStroke.Thickness = 1
	barStroke.Transparency = 1
	local tabLayout = Instance.new("UIListLayout", tabBar)
	tabLayout.FillDirection = Enum.FillDirection.Horizontal
	tabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	tabLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
	tabLayout.Padding = UDim.new(0, 8)
	local tabPad = Instance.new("UIPadding", tabBar)
	tabPad.PaddingLeft = UDim.new(0, 4)
	tabPad.PaddingRight = UDim.new(0, 4)
	tabPad.PaddingTop = UDim.new(0, 3)
	tabPad.PaddingBottom = UDim.new(0, 3)
	local tabContent = Instance.new("Frame", main)
	tabContent.Name = "TabContent"
	tabContent.Size = UDim2.new(1, -12, 1, -(BANNER_H + TAB_H + 5))
	tabContent.Position = UDim2.new(0, 6, 0, BANNER_H + TAB_H + 3)
	tabContent.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	tabContent.BackgroundTransparency = 1
	tabContent.BorderSizePixel = 0
	tabContent.ClipsDescendants = true
	tabContent.ZIndex = 5
	Instance.new("UICorner", tabContent).CornerRadius = UDim.new(0, 12)
	local contentStroke = Instance.new("UIStroke", tabContent)
	contentStroke.Color = Color3.fromRGB(190, 190, 190)
	contentStroke.Thickness = 1
	contentStroke.Transparency = 1
	tabButtons = {}
	local contentPages = {}
	tabBar.Visible = true
	tabContent.Position = UDim2.new(0, 6, 0, BANNER_H + TAB_H + 3)
	tabContent.Size = UDim2.new(1, -12, 1, -(BANNER_H + TAB_H + 5))
	tabContent.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	tabContent.BackgroundTransparency = 1
	tabContent.Visible = true
	tabContent.ClipsDescendants = true
	local TAB_NAMES = { "Speed", "Combat", "Visual", "Settings" }
	local TAB_LABELS = { Speed = "MOVE", Combat = "COMBAT", Visual = "MAIN", Settings = "BINDS" }
	local currentTabName = "Speed"
	local function makePage(name)
		local p = Instance.new("ScrollingFrame", tabContent)
		p.Name = "Page_" .. name
		p.Size = UDim2.new(1, -8, 1, -54)
		p.Position = UDim2.new(0, 4, 0, 50)
		p.BackgroundTransparency = 1
		p.BorderSizePixel = 0
		p.ClipsDescendants = true
		p.ScrollBarThickness = 3
		p.ScrollBarImageColor3 = Color3.fromRGB(79, 185, 251)
		p.ScrollBarImageTransparency = 0.25
		p.CanvasSize = UDim2.new(0, 0, 0, 0)
		p.AutomaticCanvasSize = Enum.AutomaticSize.Y
		p.ScrollingDirection = Enum.ScrollingDirection.Y
		p.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
		p.ZIndex = 6
		p.Visible = false
		local lay = Instance.new("UIListLayout", p)
		lay.SortOrder = Enum.SortOrder.LayoutOrder
		lay.Padding = UDim.new(0, 10)
		local pad = Instance.new("UIPadding", p)
		pad.PaddingTop = UDim.new(0, 8)
		pad.PaddingLeft = UDim.new(0, 8)
		pad.PaddingRight = UDim.new(0, 8)
		pad.PaddingBottom = UDim.new(0, 18)
		return p
	end
	for _, name in ipairs(TAB_NAMES) do
		contentPages[name] = makePage(name)
	end
	local page = contentPages.Speed
	local function switchTab(name)
		if not contentPages or not contentPages[name] then
			return
		end
		currentTabName = name
		for n, p in pairs(contentPages) do
			if typeof(p) == "Instance" and p.Parent then
				p.Visible = (n == name)
			end
		end
		if type(tabButtons) ~= "table" then
			tabButtons = {}
		end
		for _, btn in ipairs(tabButtons) do
			local isActive = (btn.Name == "Tab_" .. name)
			local underline = btn:FindFirstChild("Underline")
			local stroke = btn:FindFirstChild("TabStroke")
			if isActive then
				btn.TextColor3 = Color3.fromRGB(18, 18, 20)
				btn.BackgroundColor3 = Color3.fromRGB(205, 207, 212)
				btn.BackgroundTransparency = 0.05
				if underline then
					underline.Visible = false
				end
				if stroke then
					stroke.Transparency = 0.12
					stroke.Color = Color3.fromRGB(255, 255, 255)
				end
			else
				btn.TextColor3 = Color3.fromRGB(225, 225, 230)
				btn.BackgroundColor3 = Color3.fromRGB(24, 24, 26)
				btn.BackgroundTransparency = 0.12
				if underline then
					underline.Visible = false
				end
				if stroke then
					stroke.Transparency = 0.75
					stroke.Color = Color3.fromRGB(180, 180, 190)
				end
			end
		end
		pcall(function()
			if searchBox and searchBox.Parent and searchBox.Text ~= "" then
				searchBox.Text = ""
			end
		end)
	end
	for _, child in ipairs(tabBar:GetChildren()) do
		if child:IsA("TextButton") then
			child:Destroy()
		end
	end
	for i = #tabButtons, 1, -1 do
		tabButtons[i] = nil
	end
	for i, name in ipairs(TAB_NAMES) do
		local btn = Instance.new("TextButton", tabBar)
		btn.Name = "Tab_" .. name
		btn.Size = UDim2.new(1 / #TAB_NAMES, -5, 1, -4)
		btn.BackgroundColor3 = Color3.fromRGB(24, 24, 26)
		btn.BackgroundTransparency = 0.12
		btn.BorderSizePixel = 0
		btn.Text = TAB_LABELS[name] or name
		btn.TextColor3 = Color3.fromRGB(225, 225, 230)
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = 13
		btn.AutoButtonColor = false
		btn.LayoutOrder = i
		btn.ZIndex = 16
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 18)
		local stroke = Instance.new("UIStroke", btn)
		stroke.Name = "TabStroke"
		stroke.Color = Color3.fromRGB(180, 180, 190)
		stroke.Thickness = 1
		stroke.Transparency = 0.75
		local underline = Instance.new("Frame", btn)
		underline.Name = "Underline"
		underline.Size = UDim2.new(0.55, 0, 0, 2)
		underline.Position = UDim2.new(0.225, 0, 1, -2)
		underline.BackgroundColor3 = Color3.fromRGB(235, 235, 240)
		underline.BorderSizePixel = 0
		underline.Visible = false
		underline.ZIndex = 17
		Instance.new("UICorner", underline).CornerRadius = UDim.new(1, 0)
		btn.MouseButton1Click:Connect(function()
			switchTab(name)
		end)
		table.insert(tabButtons, btn)
	end
	tabBar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	tabBar.BackgroundTransparency = 1
	local barStroke = tabBar:FindFirstChildOfClass("UIStroke")
	if barStroke then
		barStroke.Color = Color3.fromRGB(190, 190, 200)
		barStroke.Thickness = 1
		barStroke.Transparency = 1
	end
	switchTab("Speed")
	if contentPages.Speed then
		contentPages.Speed.Visible = true
	end
	_G.__RivalHubSwitchTab = switchTab
	page = contentPages.Speed or page
	local dashboardCard = Instance.new("Frame", page)
	dashboardCard.Name = "PremiumOverview"
	dashboardCard.LayoutOrder = 0
	dashboardCard.Size = UDim2.new(1, -4, 0, 112)
	dashboardCard.BackgroundColor3 = Color3.fromRGB(24, 24, 27)
	dashboardCard.BorderSizePixel = 0
	dashboardCard.ClipsDescendants = true
	dashboardCard.ZIndex = 8
	Instance.new("UICorner", dashboardCard).CornerRadius = UDim.new(0, 12)
	local dashboardGradient = Instance.new("UIGradient", dashboardCard)
	dashboardGradient.Rotation = 90
	dashboardGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(52, 52, 57)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(18, 18, 20)),
	})
	local dashboardStroke = Instance.new("UIStroke", dashboardCard)
	dashboardStroke.Color = Color3.fromRGB(68, 168, 222)
	dashboardStroke.Thickness = 1
	dashboardStroke.Transparency = 0.48
	local dashboardAvatar = Instance.new("ImageLabel", dashboardCard)
	dashboardAvatar.Name = "ProfileAvatar"
	dashboardAvatar.Size = UDim2.new(0, 42, 0, 42)
	dashboardAvatar.Position = UDim2.new(0, 11, 0, 10)
	dashboardAvatar.BackgroundColor3 = Color3.fromRGB(50, 40, 15)
	dashboardAvatar.BorderSizePixel = 0
	dashboardAvatar.Image = ""
	dashboardAvatar.ScaleType = Enum.ScaleType.Crop
	dashboardAvatar.ZIndex = 9
	Instance.new("UICorner", dashboardAvatar).CornerRadius = UDim.new(1, 0)
	local avatarStroke = Instance.new("UIStroke", dashboardAvatar)
	avatarStroke.Color = Color3.fromRGB(84, 191, 251)
	avatarStroke.Thickness = 1
	avatarStroke.Transparency = 0.3
	local dashboardEyebrow = Instance.new("TextLabel", dashboardCard)
	dashboardEyebrow.Size = UDim2.new(1, -70, 0, 15)
	dashboardEyebrow.Position = UDim2.new(0, 62, 0, 9)
	dashboardEyebrow.BackgroundTransparency = 1
	dashboardEyebrow.Text = "PLAYER PROFILE"
	dashboardEyebrow.TextColor3 = Color3.fromRGB(100, 75, 20)
	dashboardEyebrow.Font = Enum.Font.GothamMedium
	dashboardEyebrow.TextSize = 9
	dashboardEyebrow.TextXAlignment = Enum.TextXAlignment.Left
	dashboardEyebrow.ZIndex = 9
	local dashboardName = Instance.new("TextLabel", dashboardCard)
	dashboardName.Name = "ProfileName"
	dashboardName.Size = UDim2.new(1, -72, 0, 22)
	dashboardName.Position = UDim2.new(0, 62, 0, 23)
	dashboardName.BackgroundTransparency = 1
	dashboardName.Text = LP.DisplayName or LP.Name
	dashboardName.TextColor3 = Color3.fromRGB(40, 28, 5)
	dashboardName.Font = Enum.Font.GothamSemibold
	dashboardName.TextSize = 14
	dashboardName.TextXAlignment = Enum.TextXAlignment.Left
	dashboardName.TextTruncate = Enum.TextTruncate.AtEnd
	dashboardName.ZIndex = 9
	local dashboardHandle = Instance.new("TextLabel", dashboardCard)
	dashboardHandle.Size = UDim2.new(1, -72, 0, 14)
	dashboardHandle.Position = UDim2.new(0, 62, 0, 44)
	dashboardHandle.BackgroundTransparency = 1
	dashboardHandle.Text = "@" .. LP.Name
	dashboardHandle.TextColor3 = Color3.fromRGB(110, 80, 25)
	dashboardHandle.Font = Enum.Font.Gotham
	dashboardHandle.TextSize = 10
	dashboardHandle.TextXAlignment = Enum.TextXAlignment.Left
	dashboardHandle.ZIndex = 9
	local dashboardStats = Instance.new("Frame", dashboardCard)
	dashboardStats.Name = "LiveStats"
	dashboardStats.Size = UDim2.new(1, -20, 0, 34)
	dashboardStats.Position = UDim2.new(0, 10, 1, -42)
	dashboardStats.BackgroundTransparency = 1
	dashboardStats.ZIndex = 9
	local statsLayout = Instance.new("UIListLayout", dashboardStats)
	statsLayout.FillDirection = Enum.FillDirection.Horizontal
	statsLayout.SortOrder = Enum.SortOrder.LayoutOrder
	statsLayout.Padding = UDim.new(0, 6)
	local function makeDashboardStat(order, title, initial)
		local chip = Instance.new("Frame", dashboardStats)
		chip.LayoutOrder = order
		chip.Size = UDim2.new(1 / 3, -4, 1, 0)
		chip.BackgroundColor3 = Color3.fromRGB(101, 207, 251)
		chip.BackgroundTransparency = 0.12
		chip.BorderSizePixel = 0
		chip.ZIndex = 9
		Instance.new("UICorner", chip).CornerRadius = UDim.new(0, 7)
		local chipStroke = Instance.new("UIStroke", chip)
		chipStroke.Color = Color3.fromRGB(62, 139, 171)
		chipStroke.Thickness = 1
		chipStroke.Transparency = 0.62
		local heading = Instance.new("TextLabel", chip)
		heading.Size = UDim2.new(1, -8, 0, 11)
		heading.Position = UDim2.new(0, 6, 0, 4)
		heading.BackgroundTransparency = 1
		heading.Text = title
		heading.TextColor3 = Color3.fromRGB(100, 75, 20)
		heading.Font = Enum.Font.GothamMedium
		heading.TextSize = 8
		heading.TextXAlignment = Enum.TextXAlignment.Left
		heading.ZIndex = 10
		local value = Instance.new("TextLabel", chip)
		value.Name = title .. "Value"
		value.Size = UDim2.new(1, -8, 0, 15)
		value.Position = UDim2.new(0, 6, 0, 16)
		value.BackgroundTransparency = 1
		value.Text = initial
		value.TextColor3 = Color3.fromRGB(40, 28, 5)
		value.Font = Enum.Font.GothamSemibold
		value.TextSize = 11
		value.TextXAlignment = Enum.TextXAlignment.Left
		value.ZIndex = 10
		return value
	end
	local dashboardFPS = makeDashboardStat(1, "FPS", "--")
	local dashboardPing = makeDashboardStat(2, "PING", "--")
	local dashboardSession = makeDashboardStat(3, "SESSION", "00:00")
	task.spawn(function()
		local ok, thumbnail = pcall(function()
			return Players:GetUserThumbnailAsync(LP.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
		end)
		if ok and dashboardAvatar.Parent then
			dashboardAvatar.Image = thumbnail
		end
	end)
	local dashboardFrameCount = 0
	local dashboardLastFPS = os.clock()
	local dashboardFPSConnection
	dashboardFPSConnection = RunService.RenderStepped:Connect(function()
		if not dashboardCard.Parent then
			if dashboardFPSConnection then
				dashboardFPSConnection:Disconnect()
			end
			return
		end
		dashboardFrameCount = dashboardFrameCount + 1
	end)
	task.spawn(function()
		local sessionStarted = os.clock()
		local statsService = game:GetService("Stats")
		while dashboardCard.Parent do
			task.wait(0.75)
			local now = os.clock()
			local elapsed = now - dashboardLastFPS
			if elapsed > 0 then
				dashboardFPS.Text = tostring(math.floor(dashboardFrameCount / elapsed + 0.5))
				dashboardFrameCount = 0
				dashboardLastFPS = now
			end
			local pingText = "--"
			local pingOK, pingValue = pcall(function()
				return statsService.Network.ServerStatsItem["Data Ping"]:GetValue()
			end)
			if pingOK and type(pingValue) == "number" then
				pingText = tostring(math.max(0, math.floor(pingValue + 0.5))) .. " ms"
			else
				local stringOK, stringValue = pcall(function()
					return statsService.Network.ServerStatsItem["Data Ping"]:GetValueString()
				end)
				if stringOK and type(stringValue) == "string" then
					local numericValue = tonumber(stringValue:match("[%d%.]+"))
					if numericValue then
						pingText = tostring(math.max(0, math.floor(numericValue + 0.5))) .. " ms"
					end
				end
			end
			dashboardPing.Text = pingText
			local total = math.max(0, math.floor(now - sessionStarted))
			local minutes = math.floor(total / 60)
			local hours = math.floor(minutes / 60)
			if hours > 0 then
				dashboardSession.Text = string.format("%dh %02dm", hours, minutes % 60)
			else
				dashboardSession.Text = string.format("%02d:%02d", minutes % 60, total % 60)
			end
		end
		if dashboardFPSConnection then
			dashboardFPSConnection:Disconnect()
		end
	end)
	page = contentPages.Speed
	local searchWrap = Instance.new("Frame", tabContent)
	searchWrap.Name = "SearchWrap"
	searchWrap.Size = UDim2.new(1, -16, 0, 38)
	searchWrap.Position = UDim2.new(0, 8, 0, 6)
	searchWrap.BackgroundColor3 = Color3.fromRGB(30, 30, 34)
	searchWrap.BackgroundTransparency = 0.08
	searchWrap.BorderSizePixel = 0
	searchWrap.ZIndex = 20
	Instance.new("UICorner", searchWrap).CornerRadius = UDim.new(0, 10)
	local searchStroke = Instance.new("UIStroke", searchWrap)
	searchStroke.Color = Color3.fromRGB(190, 193, 202)
	searchStroke.Thickness = 1.1
	searchStroke.Transparency = 0.38
	task.spawn(function()
		local bright = true
		while searchWrap and searchWrap.Parent and searchStroke and searchStroke.Parent do
			local tw = TS:Create(
				searchStroke,
				TweenInfo.new(1.35, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
				{
					Transparency = bright and 0.22 or 0.48,
					Color = bright and Color3.fromRGB(235, 236, 240) or Color3.fromRGB(115, 118, 126),
				}
			)
			tw:Play()
			tw.Completed:Wait()
			bright = not bright
		end
	end)
	local searchIcon = Instance.new("TextLabel", searchWrap)
	searchIcon.Size = UDim2.new(0, 34, 1, 0)
	searchIcon.Position = UDim2.new(0, 8, 0, 0)
	searchIcon.BackgroundTransparency = 1
	searchIcon.Text = "⌕"
	searchIcon.TextColor3 = Color3.fromRGB(220, 222, 228)
	searchIcon.Font = Enum.Font.GothamMedium
	searchIcon.TextSize = 24
	searchIcon.ZIndex = 21
	local searchBox = Instance.new("TextBox", searchWrap)
	searchBox.Name = "SearchOption"
	searchBox.Size = UDim2.new(1, -48, 1, 0)
	searchBox.Position = UDim2.new(0, 40, 0, 0)
	searchBox.BackgroundTransparency = 1
	searchBox.BorderSizePixel = 0
	searchBox.ClearTextOnFocus = false
	searchBox.PlaceholderText = "Search options..."
	searchBox.PlaceholderColor3 = Color3.fromRGB(165, 168, 176)
	searchBox.Text = ""
	searchBox.TextColor3 = Color3.fromRGB(245, 246, 248)
	searchBox.Font = Enum.Font.Gotham
	searchBox.TextSize = 14
	searchBox.TextXAlignment = Enum.TextXAlignment.Left
	searchBox.ZIndex = 21
	local function applyOptionSearch()
		local query = string.lower(string.gsub(searchBox.Text or "", "^%s*(.-)%s*$", "%1"))
		local targetPage = (contentPages and currentTabName and contentPages[currentTabName]) or page
		if not targetPage then
			return
		end
		for _, item in ipairs(targetPage:GetChildren()) do
			if item:IsA("GuiObject") and not item:IsA("UIListLayout") and not item:IsA("UIPadding") then
				if query == "" then
					item.Visible = true
				else
					local matched = false
					for _, node in ipairs(item:GetDescendants()) do
						if node:IsA("TextLabel") or node:IsA("TextButton") or node:IsA("TextBox") then
							if string.find(string.lower(node.Text or ""), query, 1, true) then
								matched = true
								break
							end
						end
					end
					item.Visible = matched
				end
			end
		end
		local tp = contentPages[currentTabName] or page
		if tp then
			tp.CanvasPosition = Vector2.new(0, 0)
		end
	end
	searchBox:GetPropertyChangedSignal("Text"):Connect(applyOptionSearch)
	local pageCounters = {}
	local function getNextOrder(page)
		if not pageCounters[page] then
			pageCounters[page] = 0
		end
		pageCounters[page] = pageCounters[page] + 1
		return pageCounters[page]
	end
	local SILVER = {
		bg = Color3.fromRGB(19, 19, 21),
		bgTop = Color3.fromRGB(38, 38, 42),
		border = Color3.fromRGB(150, 153, 160),
		text = Color3.fromRGB(242, 243, 246),
		muted = Color3.fromRGB(190, 192, 198),
		shine = Color3.fromRGB(255, 255, 255),
	}
	local function mkSect(page, txt)
		if not page then
			return nil
		end
		local f = Instance.new("Frame", page)
		f.Size = UDim2.new(1, -18, 0, 30)
		f.BackgroundTransparency = 1
		f.BorderSizePixel = 0
		f.ClipsDescendants = false
		f.LayoutOrder = getNextOrder(page)
		f.ZIndex = 7
		local l = Instance.new("TextLabel", f)
		l.Size = UDim2.new(1, -8, 1, 0)
		l.Position = UDim2.new(0, 8, 0, 0)
		l.BackgroundTransparency = 1
		l.Text = string.upper(txt)
		l.TextColor3 = Color3.fromRGB(255, 255, 255)
		l.TextStrokeColor3 = (selectedColor or Color3.fromRGB(80, 170, 255))
		l.TextStrokeTransparency = 0.35
		l.Font = Enum.Font.GothamBlack
		l.Font = Enum.Font.GothamBold
		l.TextSize = 12
		l.TextXAlignment = Enum.TextXAlignment.Left
		l.ZIndex = 8
		return f
	end
	local function mkRow(page, h)
		if not page then
			return Instance.new("Frame")
		end
		local f = Instance.new("Frame", page)
		f.Size = UDim2.new(1, -18, 0, h or 48)
		f.BackgroundColor3 = Color3.fromRGB(12, 14, 18)
		f.BackgroundTransparency = 0.28
		f.BorderSizePixel = 0
		f.ClipsDescendants = true
		f.LayoutOrder = getNextOrder(page)
		f.ZIndex = 7
		Instance.new("UICorner", f).CornerRadius = UDim.new(0, 15)
		local rowGrad = Instance.new("UIGradient", f)
		rowGrad.Name = "RowGrad"
		rowGrad.Rotation = 90
		rowGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, SILVER.bgTop),
			ColorSequenceKeypoint.new(0.45, SILVER.bg),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 12, 14)),
		})
		local stroke = Instance.new("UIStroke", f)
		stroke.Name = "RowStroke"
		stroke.Color = SILVER.border
		stroke.Thickness = 1.6
		stroke.Transparency = 0.15
		return f
	end
	local function mkLabel(row, txt)
		local l = Instance.new("TextLabel", row)
		l.Size = UDim2.new(1, -88, 1, 0)
		l.Position = UDim2.new(0, 15, 0, 0)
		l.BackgroundTransparency = 1
		l.Text = txt
		l.TextColor3 = Color3.fromRGB(245, 248, 255)
		l.Font = Enum.Font.GothamBold
		l.TextSize = 13
		l.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
		l.TextStrokeTransparency = 0.55
		l.TextXAlignment = Enum.TextXAlignment.Left
		l.TextTruncate = Enum.TextTruncate.AtEnd
		l.ZIndex = 8
		return l
	end
	local function mkPill(row, offset)
		local pill = Instance.new("Frame", row)
		pill.Name = "Track"
		pill.Size = UDim2.new(0, 26, 0, 26)
		pill.AnchorPoint = Vector2.new(1, 0.5)
		pill.Position = UDim2.new(1, -12, 0.5, 0)
		pill.BackgroundColor3 = Color3.fromRGB(65, 66, 70)
		pill.BorderSizePixel = 0
		pill.ZIndex = 8
		Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)
		local trackStroke = Instance.new("UIStroke", pill)
		trackStroke.Name = "TrackStroke"
		trackStroke.Color = Color3.fromRGB(145, 148, 155)
		trackStroke.Thickness = 1.5
		trackStroke.Transparency = 0.25
		local glow = Instance.new("Frame", pill)
		glow.Name = "Glow"
		glow.Size = UDim2.new(1, 12, 1, 12)
		glow.Position = UDim2.new(0.5, 0, 0.5, 0)
		glow.AnchorPoint = Vector2.new(0.5, 0.5)
		glow.BackgroundTransparency = 1
		glow.ZIndex = 7
		Instance.new("UICorner", glow).CornerRadius = UDim.new(1, 0)
		local glowStroke = Instance.new("UIStroke", glow)
		glowStroke.Name = "GlowStroke"
		glowStroke.Color = Color3.fromRGB(205, 208, 215)
		glowStroke.Thickness = 2.8
		glowStroke.Transparency = 1
		local dot = Instance.new("Frame", pill)
		dot.Name = "Knob"
		dot.Size = UDim2.new(1, -8, 1, -8)
		dot.AnchorPoint = Vector2.new(0.5, 0.5)
		dot.Position = UDim2.new(0.5, 0, 0.5, 0)
		dot.BackgroundColor3 = Color3.fromRGB(165, 168, 175)
		dot.BorderSizePixel = 0
		dot.ZIndex = 9
		Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
		local coreGrad = Instance.new("UIGradient", dot)
		coreGrad.Name = "KnobGrad"
		coreGrad.Rotation = 135
		coreGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, Color3.fromRGB(205, 208, 215)),
			ColorSequenceKeypoint.new(1.00, Color3.fromRGB(125, 128, 135)),
		})
		local dotStroke = Instance.new("UIStroke", dot)
		dotStroke.Name = "KnobStroke"
		dotStroke.Color = Color3.fromRGB(45, 45, 50)
		dotStroke.Thickness = 1
		dotStroke.Transparency = 0.5
		local shine = Instance.new("Frame", dot)
		shine.Name = "Spec"
		shine.Size = UDim2.new(0.55, 0, 0.35, 0)
		shine.Position = UDim2.new(0.2, 0, 0.12, 0)
		shine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		shine.BackgroundTransparency = 0.75
		shine.BorderSizePixel = 0
		shine.ZIndex = 10
		Instance.new("UICorner", shine).CornerRadius = UDim.new(1, 0)
		return pill, dot
	end
	local function animPill(pill, dot, on)
		local c = selectedColor or Color3.fromRGB(80, 170, 255)
		local bright = c:Lerp(Color3.new(1, 1, 1), 0.4)
		local dim = c:Lerp(Color3.new(0, 0, 0), 0.25)
		local dotStroke = dot:FindFirstChild("KnobStroke")
		local trackStroke = pill:FindFirstChild("TrackStroke")
		local glow = pill:FindFirstChild("Glow")
		local glowStroke = glow and glow:FindFirstChild("GlowStroke")
		local coreGrad = dot:FindFirstChild("KnobGrad")
		local shine = dot:FindFirstChild("Spec")
		local fadeInfo = TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
		if on then
			TS:Create(pill, fadeInfo, { BackgroundColor3 = c }):Play()
			TS:Create(dot, fadeInfo, { BackgroundColor3 = bright }):Play()
			if coreGrad then
				coreGrad.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 255, 255)),
					ColorSequenceKeypoint.new(0.45, bright),
					ColorSequenceKeypoint.new(1.00, c),
				})
			end
			if trackStroke then
				TS:Create(trackStroke, fadeInfo, { Color = bright, Transparency = 0, Thickness = 2.2 }):Play()
			end
			if glowStroke then
				TS:Create(glowStroke, fadeInfo, { Color = c, Transparency = 0.35, Thickness = 4 }):Play()
			end
			if dotStroke then
				TS:Create(dotStroke, fadeInfo, { Color = bright, Transparency = 0.15 }):Play()
			end
			if shine then
				TS:Create(shine, fadeInfo, { BackgroundTransparency = 0.35 }):Play()
			end
		else
			TS:Create(pill, fadeInfo, { BackgroundColor3 = Color3.fromRGB(65, 66, 70) }):Play()
			TS:Create(dot, fadeInfo, { BackgroundColor3 = Color3.fromRGB(130, 132, 138) }):Play()
			if coreGrad then
				coreGrad.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0.00, Color3.fromRGB(180, 182, 188)),
					ColorSequenceKeypoint.new(0.45, Color3.fromRGB(140, 142, 148)),
					ColorSequenceKeypoint.new(1.00, Color3.fromRGB(100, 102, 108)),
				})
			end
			if trackStroke then
				TS:Create(
					trackStroke,
					fadeInfo,
					{ Color = Color3.fromRGB(90, 92, 98), Transparency = 0.4, Thickness = 1.2 }
				):Play()
			end
			if glowStroke then
				TS
					:Create(
						glowStroke,
						fadeInfo,
						{ Color = Color3.fromRGB(70, 72, 78), Transparency = 0.7, Thickness = 2 }
					)
					:Play()
			end
			if dotStroke then
				TS:Create(dotStroke, fadeInfo, { Color = Color3.fromRGB(110, 112, 118), Transparency = 0.4 }):Play()
			end
			if shine then
				TS:Create(shine, fadeInfo, { BackgroundTransparency = 0.85 }):Play()
			end
		end
	end
	local function mkToggle(page, txt, cb)
		local row = mkRow(page, 42)
		mkLabel(row, txt)
		local pill, dot = mkPill(row, 62)
		local on = false
		local rowStroke = row:FindFirstChild("RowStroke")
		local function sv(s)
			on = s
			pcall(function()
				pill:SetAttribute("On", s)
			end)
			animPill(pill, dot, s)
			if rowStroke then
				local info = TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
				if s then
					local tc = selectedColor or Color3.fromRGB(80, 170, 255)
					TS:Create(rowStroke, info, { Color = tc, Transparency = 0, Thickness = 2.4 }):Play()
				else
					TS:Create(
						rowStroke,
						info,
						{ Color = Color3.fromRGB(200, 205, 215), Transparency = 0.2, Thickness = 1.5 }
					):Play()
				end
			end
		end
		local clk = Instance.new("TextButton", pill)
		clk.Size = UDim2.new(1, 0, 1, 0)
		clk.BackgroundTransparency = 1
		clk.Text = ""
		clk.AutoButtonColor = false
		clk.ZIndex = 10
		clk.Activated:Connect(function()
			on = not on
			sv(on)
			pcall(cb, on)
			task.defer(function()
				pcall(saveAllSettings)
			end)
		end)
		return sv, row
	end
	local function mkSelector(parent, default, options, cb)
		local container = Instance.new("Frame", parent)
		container.Size = UDim2.new(0, 148, 1, 0)
		container.Position = UDim2.new(1, -154, 0, 0)
		container.ClipsDescendants = true
		container.BackgroundTransparency = 1
		container.ZIndex = 8
		local leftBtn = Instance.new("TextButton", container)
		leftBtn.Size = UDim2.new(0, 28, 0, 26)
		leftBtn.Position = UDim2.new(0, 0, 0.5, -13)
		leftBtn.BackgroundColor3 = INP
		leftBtn.BackgroundTransparency = 0.7
		leftBtn.BorderSizePixel = 0
		leftBtn.Text = "<"
		leftBtn.TextColor3 = WHITE
		leftBtn.Font = Enum.Font.GothamBold
		leftBtn.TextSize = 13
		leftBtn.AutoButtonColor = false
		leftBtn.ZIndex = 9
		Instance.new("UICorner", leftBtn).CornerRadius = UDim.new(0, 6)
		local label = Instance.new("TextLabel", container)
		label.Size = UDim2.new(0, 80, 0, 26)
		label.Position = UDim2.new(0.5, -40, 0.5, -13)
		label.BackgroundTransparency = 1
		label.Text = tostring(default or "")
		label.TextColor3 = WHITE
		label.Font = Enum.Font.GothamBold
		label.TextSize = 12
		label.TextXAlignment = Enum.TextXAlignment.Center
		label.ZIndex = 9
		local rightBtn = Instance.new("TextButton", container)
		rightBtn.Size = UDim2.new(0, 28, 0, 26)
		rightBtn.Position = UDim2.new(1, -28, 0.5, -13)
		rightBtn.BackgroundColor3 = INP
		rightBtn.BackgroundTransparency = 0.7
		rightBtn.BorderSizePixel = 0
		rightBtn.Text = ">"
		rightBtn.TextColor3 = WHITE
		rightBtn.Font = Enum.Font.GothamBold
		rightBtn.TextSize = 13
		rightBtn.AutoButtonColor = false
		rightBtn.ZIndex = 9
		Instance.new("UICorner", rightBtn).CornerRadius = UDim.new(0, 6)
		local function updateLabel(newText)
			label.Text = tostring(newText or "")
		end
		leftBtn.Activated:Connect(function()
			if cb then
				cb(-1, updateLabel)
			end
		end)
		rightBtn.Activated:Connect(function()
			if cb then
				cb(1, updateLabel)
			end
		end)
		return label
	end
	local function mkToggleSelector(page, txt, cb, options, getKey, onSelect)
		local sv, row = mkToggle(page, txt, cb)
		local n = #options
		local arrow = Instance.new("TextButton", row)
		arrow.Name = "SelectorArrow"
		arrow.Size = UDim2.new(0, 36, 0, 30)
		arrow.AnchorPoint = Vector2.new(1, 0.5)
		arrow.Position = UDim2.new(1, -66, 0.5, 0)
		arrow.BackgroundColor3 = Color3.fromRGB(145, 150, 160)
		arrow.BackgroundTransparency = 0
		arrow.BorderSizePixel = 0
		arrow.Text = "▼"
		arrow.Font = Enum.Font.GothamBlack
		arrow.TextSize = 15
		arrow.TextColor3 = Color3.fromRGB(20, 15, 0)
		arrow.TextStrokeColor3 = Color3.fromRGB(115, 117, 120)
		arrow.TextStrokeTransparency = 0.3
		arrow.AutoButtonColor = false
		arrow.ZIndex = 14
		arrow.ClipsDescendants = true
		Instance.new("UICorner", arrow).CornerRadius = UDim.new(0, 9)
		local arrowGrad = Instance.new("UIGradient", arrow)
		arrowGrad.Rotation = 90
		arrowGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(220, 225, 235)),
			ColorSequenceKeypoint.new(0.45, Color3.fromRGB(200, 205, 215)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(130, 135, 145)),
		})
		local arrowStroke = Instance.new("UIStroke", arrow)
		arrowStroke.Thickness = 1.9
		arrowStroke.Color = Color3.fromRGB(230, 232, 235)
		arrowStroke.Transparency = 0.05
		local arrowScale = Instance.new("UIScale", arrow)
		arrowScale.Scale = 1
		local shineFx = Instance.new("Frame", arrow)
		shineFx.Name = "ArrowShineFx"
		shineFx.Size = UDim2.new(0.55, 0, 1.4, 0)
		shineFx.Position = UDim2.new(-0.6, 0, -0.2, 0)
		shineFx.BackgroundColor3 = Color3.fromRGB(240, 250, 255)
		shineFx.BackgroundTransparency = 0.55
		shineFx.BorderSizePixel = 0
		shineFx.ZIndex = 15
		shineFx.Rotation = 18
		Instance.new("UICorner", shineFx).CornerRadius = UDim.new(0, 6)
		local shineGrad = Instance.new("UIGradient", shineFx)
		shineGrad.Rotation = 90
		shineGrad.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.5, 0.2),
			NumberSequenceKeypoint.new(1, 1),
		})
		task.spawn(function()
			while arrow and arrow.Parent and shineFx and shineFx.Parent do
				shineFx.Position = UDim2.new(-0.7, 0, -0.2, 0)
				local tw = TS:Create(
					shineFx,
					TweenInfo.new(1.15, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
					{ Position = UDim2.new(1.15, 0, -0.2, 0) }
				)
				tw:Play()
				tw.Completed:Wait()
				task.wait(0.5)
			end
		end)
		arrow.MouseEnter:Connect(function()
			TS:Create(arrowScale, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.1 })
				:Play()
			TS:Create(arrowStroke, TweenInfo.new(0.14), { Transparency = 0, Thickness = 2.4 }):Play()
		end)
		arrow.MouseLeave:Connect(function()
			TS:Create(arrowScale, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
				:Play()
			TS:Create(arrowStroke, TweenInfo.new(0.16), { Transparency = 0.05, Thickness = 1.9 }):Play()
		end)
		local dd = Instance.new("Frame", page)
		dd.Name = "SelectorOptions"
		dd.Size = UDim2.new(1, -4, 0, 0)
		dd.BackgroundColor3 = Color3.fromRGB(65, 185, 251)
		dd.BackgroundTransparency = 0.02
		dd.BorderSizePixel = 0
		dd.LayoutOrder = getNextOrder(page)
		dd.Visible = false
		dd.ClipsDescendants = true
		dd.ZIndex = 7
		Instance.new("UICorner", dd).CornerRadius = UDim.new(0, 11)
		local ddStroke = Instance.new("UIStroke", dd)
		ddStroke.Thickness = 1.6
		ddStroke.Color = Color3.fromRGB(200, 205, 215)
		ddStroke.Transparency = 0.08
		local ddShine = Instance.new("UIGradient", dd)
		ddShine.Rotation = 0
		ddShine.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(0.4, Color3.fromRGB(191, 193, 196)),
			ColorSequenceKeypoint.new(0.6, Color3.fromRGB(40, 22, 8)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(165, 170, 180)),
		})
		ddShine.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.94),
			NumberSequenceKeypoint.new(0.45, 0.6),
			NumberSequenceKeypoint.new(0.65, 0.94),
			NumberSequenceKeypoint.new(1, 0.98),
		})
		task.spawn(function()
			while dd and dd.Parent do
				if dd.Visible then
					ddShine.Offset = Vector2.new(-1.2, 0)
					local tw = TS:Create(
						ddShine,
						TweenInfo.new(1.5, Enum.EasingStyle.Linear),
						{ Offset = Vector2.new(1.2, 0) }
					)
					tw:Play()
					tw.Completed:Wait()
					task.wait(0.3)
				else
					task.wait(0.4)
				end
			end
		end)
		local slider = Instance.new("Frame", dd)
		slider.Size = UDim2.new(1 / n, -6, 1, -8)
		slider.BackgroundColor3 = Color3.fromRGB(140, 145, 155)
		slider.BackgroundTransparency = 0.02
		slider.BorderSizePixel = 0
		slider.ZIndex = 8
		Instance.new("UICorner", slider).CornerRadius = UDim.new(0, 9)
		local sliderGrad = Instance.new("UIGradient", slider)
		sliderGrad.Rotation = 90
		sliderGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(190, 195, 205)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(145, 150, 160)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(130, 135, 145)),
		})
		local sliderStroke = Instance.new("UIStroke", slider)
		sliderStroke.Color = Color3.fromRGB(225, 228, 233)
		sliderStroke.Thickness = 1.6
		sliderStroke.Transparency = 0.05
		local labels = {}
		local function selIndex()
			local cur = getKey()
			for i, o in ipairs(options) do
				if o[1] == cur then
					return i
				end
			end
			return 1
		end
		local function paint(animate)
			local selTxt = Color3.fromRGB(255, 250, 225)
			local idx = selIndex()
			local pos = UDim2.new((idx - 1) / n, 3, 0, 4)
			slider.BackgroundColor3 = Color3.fromRGB(140, 145, 155)
			sliderStroke.Color = Color3.fromRGB(225, 228, 233)
			sliderStroke.Transparency = 0.05
			ddStroke.Color = Color3.fromRGB(200, 205, 215)
			ddStroke.Transparency = 0.08
			arrowStroke.Color = Color3.fromRGB(230, 232, 235)
			arrow.TextColor3 = Color3.fromRGB(20, 15, 0)
			if animate then
				TS:Create(
					slider,
					TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
					{ Position = pos }
				):Play()
				TS:Create(sliderStroke, TweenInfo.new(0.18), { Transparency = 0, Thickness = 2 }):Play()
				task.delay(0.2, function()
					if sliderStroke and sliderStroke.Parent then
						TS:Create(sliderStroke, TweenInfo.new(0.25), { Transparency = 0.05, Thickness = 1.6 }):Play()
					end
				end)
			else
				slider.Position = pos
			end
			for i, l in ipairs(labels) do
				if i == idx then
					l.TextColor3 = selTxt
					l.TextTransparency = 0
					l.TextStrokeTransparency = 0.55
				else
					l.TextColor3 = Color3.fromRGB(20, 15, 0)
					l.TextTransparency = 0
					l.TextStrokeTransparency = 1
				end
			end
		end
		for i, o in ipairs(options) do
			local lbl = Instance.new("TextLabel", dd)
			lbl.Size = UDim2.new(1 / n, 0, 1, 0)
			lbl.Position = UDim2.new((i - 1) / n, 0, 0, 0)
			lbl.BackgroundTransparency = 1
			lbl.Text = string.upper(tostring(o[2]))
			lbl.Font = Enum.Font.GothamBlack
			lbl.TextSize = 12
			lbl.TextStrokeColor3 = Color3.fromRGB(55, 145, 245)
			lbl.ZIndex = 9
			labels[i] = lbl
			local b = Instance.new("TextButton", dd)
			b.Size = UDim2.new(1 / n, 0, 1, 0)
			b.Position = UDim2.new((i - 1) / n, 0, 0, 0)
			b.BackgroundTransparency = 1
			b.Text = ""
			b.AutoButtonColor = false
			b.ZIndex = 11
			b.Activated:Connect(function()
				pcall(onSelect, o[1])
				paint(true)
				task.defer(function()
					pcall(saveAllSettings)
				end)
			end)
		end
		for i = 1, n - 1 do
			local separator = Instance.new("Frame", dd)
			separator.Name = "OptionSeparator"
			separator.Size = UDim2.new(0, 2, 1, -12)
			separator.Position = UDim2.new(i / n, -1, 0, 6)
			separator.BackgroundColor3 = Color3.fromRGB(177, 180, 185)
			separator.BackgroundTransparency = 0.08
			separator.BorderSizePixel = 0
			separator.ZIndex = 12
		end
		paint(false)
		local open, tw = false, nil
		arrow.Activated:Connect(function()
			open = not open
			if tw then
				tw:Cancel()
			end
			TS:Create(arrowScale, TweenInfo.new(0.08, Enum.EasingStyle.Quad), { Scale = 0.9 }):Play()
			task.delay(0.08, function()
				if arrowScale and arrowScale.Parent then
					TS:Create(
						arrowScale,
						TweenInfo.new(0.14, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
						{ Scale = 1 }
					):Play()
				end
			end)
			if open then
				paint(false)
				dd.Visible = true
				arrow.Text = "▲"
				arrowStroke.Transparency = 0
				arrowGrad.Rotation = 270
				TS:Create(arrowStroke, TweenInfo.new(0.15), { Color = Color3.fromRGB(225, 228, 233), Thickness = 2.3 })
					:Play()
				tw = TS:Create(
					dd,
					TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
					{ Size = UDim2.new(1, -4, 0, 42) }
				)
				tw:Play()
			else
				arrow.Text = "▼"
				arrowStroke.Transparency = 0.05
				arrowGrad.Rotation = 90
				TS:Create(arrowStroke, TweenInfo.new(0.15), { Color = Color3.fromRGB(230, 232, 235), Thickness = 1.9 })
					:Play()
				tw = TS:Create(
					dd,
					TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
					{ Size = UDim2.new(1, -4, 0, 0) }
				)
				tw.Completed:Connect(function()
					if not open then
						dd.Visible = false
					end
				end)
				tw:Play()
			end
		end)
		return sv, function()
			paint(false)
		end
	end
	local function mkBox(parent, default, w, xOff, cb)
		local tb = Instance.new("TextBox", parent)
		local bw = w or 50
		local xo = math.max(xOff or 56, bw + 12)
		tb.Size = UDim2.new(0, bw, 0, 24)
		tb.Position = UDim2.new(1, -xo, 0.5, -12)
		tb.BackgroundColor3 = (selectedColor or Color3.fromRGB(101, 207, 251))
		tb.BackgroundTransparency = 0.15
		tb.BorderSizePixel = 0
		tb.Text = tostring(default)
		tb.TextColor3 = Color3.fromRGB(15, 10, 0)
		tb.Font = Enum.Font.GothamMedium
		tb.TextSize = 11
		tb.ClearTextOnFocus = false
		tb.ZIndex = 8
		Instance.new("UICorner", tb).CornerRadius = UDim.new(0, 6)
		local bs = Instance.new("UIStroke", tb)
		bs.Color = ROW_BORDER
		bs.Thickness = 1.2
		bs.Transparency = 0.25
		tb.Focused:Connect(function()
			TS:Create(bs, TweenInfo.new(0.12), { Color = getThemeColor(), Transparency = 0 }):Play()
		end)
		tb.FocusLost:Connect(function()
			TS:Create(bs, TweenInfo.new(0.12), { Color = ROW_BORDER, Transparency = 0.25 }):Play()
			if cb then
				local n = tonumber(tb.Text)
				if n then
					cb(n)
				else
					tb.Text = tostring(default)
				end
				task.defer(function()
					saveAllSettings()
				end)
			end
		end)
		return tb
	end
	local function addSpeedStepper(row, box, step, applyValue)
		if not row or not box then
			return
		end
		step = tonumber(step) or 1
		box.Size = UDim2.new(0, 42, 0, 26)
		box.Position = UDim2.new(1, -78, 0.5, -13)
		box.BackgroundColor3 = Color3.fromRGB(79, 194, 251)
		box.BackgroundTransparency = 0
		box.TextSize = 12
		box.TextColor3 = Color3.fromRGB(20, 15, 0)
		local function makeStepButton(name, label, x)
			local b = Instance.new("TextButton", row)
			b.Name = name
			b.Size = UDim2.new(0, 24, 0, 26)
			b.Position = UDim2.new(1, x, 0.5, -13)
			b.BackgroundColor3 = Color3.fromRGB(65, 178, 251)
			b.BackgroundTransparency = 0
			b.BorderSizePixel = 0
			b.Text = label
			b.TextColor3 = Color3.fromRGB(20, 15, 0)
			b.Font = Enum.Font.GothamBold
			b.TextSize = 17
			b.AutoButtonColor = false
			b.ZIndex = 10
			Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
			local stroke = Instance.new("UIStroke", b)
			stroke.Color = Color3.fromRGB(82, 84, 91)
			stroke.Thickness = 1
			stroke.Transparency = 0.25
			b.Activated:Connect(function()
				local current = tonumber(box.Text) or 16
				local nextValue = math.clamp(current + step * (label == "+" and 1 or -1), 1, 1000)
				nextValue = math.floor(nextValue * 100 + 0.5) / 100
				box.Text = tostring(nextValue)
				if applyValue then
					applyValue(nextValue)
				end
				task.defer(function()
					pcall(saveAllSettings)
				end)
			end)
			return b
		end
		makeStepButton("SpeedMinus", "−", -106)
		makeStepButton("SpeedPlus", "+", -28)
	end
	local function mkKeyButton(parent, kbEntry)
		local btn = Instance.new("TextButton", parent)
		btn.Size = UDim2.new(0, 80, 0, 60)
		btn.Position = UDim2.new(1, -88, 0.5, -30)
		btn.BackgroundColor3 = INP
		btn.BackgroundTransparency = 0.5
		btn.BorderSizePixel = 0
		local function getLabel()
			return (kbEntry.gp and kbEntry.gp.Name) or (kbEntry.kb and kbEntry.kb.Name) or "None"
		end
		btn.Text = getLabel()
		btn.TextColor3 = WHITE
		btn.Font = Enum.Font.GothamBold
		btn.TextWrapped = true
		btn.TextSize = 13
		btn.ZIndex = 8
		btn.AutoButtonColor = false
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
		local bs = Instance.new("UIStroke", btn)
		bs.Color = ROW_BORDER
		bs.Thickness = 1
		local li = false
		local lc
		local pv = btn.Text
		local listenStart = 0
		btn.Activated:Connect(function()
			if li then
				li = false
				_anyKeyListening = false
				if lc then
					lc:Disconnect()
					lc = nil
				end
				btn.Text = pv
				btn.TextColor3 = WHITE
				return
			end
			pv = btn.Text
			li = true
			_anyKeyListening = true
			listenStart = _tick()
			btn.Text = "..."
			btn.TextColor3 = WHITE
			lc = UIS.InputBegan:Connect(function(inp)
				if not li then
					return
				end
				if inp.KeyCode == Enum.KeyCode.Escape then
					li = false
					_anyKeyListening = false
					if lc then
						lc:Disconnect()
						lc = nil
					end
					btn.Text = pv
					btn.TextColor3 = WHITE
					return
				end
				local isGp = isGamepadInput(inp)
				if isGp and _tick() - listenStart < 0.15 then
					return
				end
				if not isBindableInput(inp) then
					return
				end
				btn.Text = inp.KeyCode.Name
				pv = inp.KeyCode.Name
				btn.TextColor3 = WHITE
				li = false
				_anyKeyListening = false
				if lc then
					lc:Disconnect()
					lc = nil
				end
				if isGp then
					kbEntry.gp = inp.KeyCode
					kbEntry.kb = nil
				else
					kbEntry.kb = inp.KeyCode
					kbEntry.gp = nil
				end
				task.defer(function()
					saveAllSettings()
				end)
			end)
		end)
		table.insert(keyButtonRefs, { btn = btn, entry = kbEntry })
		return btn
	end
	local function addKeybindRow(page, labelText, kbEntry)
		local row = mkRow(page, 60)
		mkLabel(row, labelText)
		mkKeyButton(row, kbEntry)
	end
	local speedPage = contentPages["Speed"]
	if not speedPage then
		speedPage = contentPages["Settings"]
	end
	mkSect(speedPage, "Speeds")
	do
		local row = mkRow(speedPage, 42)
		mkLabel(row, "Normal Speed")
		local function applyNormal(v)
			if v == v and v > 0 and v < math.huge then
				NS = v
				if _G.__RivalHubApplySpeedNow then
					pcall(_G.__RivalHubApplySpeedNow)
				end
			end
		end
		normalBox = mkBox(row, NS, 50, 56, applyNormal)
		addSpeedStepper(row, normalBox, 1, applyNormal)
	end
	do
		local row = mkRow(speedPage, 42)
		mkLabel(row, "Carry Speed")
		local function applyCarry(v)
			if v == v and v > 0 and v < math.huge then
				CS = v
				if _G.__RivalHubApplySpeedNow then
					pcall(_G.__RivalHubApplySpeedNow)
				end
			end
		end
		carryBox = mkBox(row, CS, 50, 56, applyCarry)
		addSpeedStepper(row, carryBox, 1, applyCarry)
	end
	do
		local row = mkRow(speedPage, 42)
		mkLabel(row, "Lagger Normal Speed")
		local function applyLagger(v)
			if v == v and v > 0 and v < math.huge then
				LAGGER_SPEED = v
				if _G.__RivalHubApplySpeedNow then
					pcall(_G.__RivalHubApplySpeedNow)
				end
			end
		end
		laggerBox = mkBox(row, LAGGER_SPEED, 50, 56, applyLagger)
		addSpeedStepper(row, laggerBox, 1, applyLagger)
	end
	do
		local row = mkRow(speedPage, 42)
		mkLabel(row, "Lagger Carry Speed")
		local function applyLaggerCarry(v)
			if v == v and v > 0 and v < math.huge then
				LAGGER_CARRY_SPEED = v
				if _G.__RivalHubApplySpeedNow then
					pcall(_G.__RivalHubApplySpeedNow)
				end
			end
		end
		lagger2Box = mkBox(row, LAGGER_CARRY_SPEED, 50, 56, applyLaggerCarry)
		addSpeedStepper(row, lagger2Box, 1, applyLaggerCarry)
	end
	mkSect(speedPage, "Mode")
	do
		local row = mkRow(speedPage, 42)
		mkLabel(row, "Current Mode")
		modeValLbl = Instance.new("TextLabel", row)
		modeValLbl.Size = UDim2.new(0, 110, 1, 0)
		modeValLbl.Position = UDim2.new(1, -118, 0, 0)
		modeValLbl.BackgroundTransparency = 1
		modeValLbl.Text = "Normal"
		modeValLbl.TextColor3 = WHITE
		modeValLbl.Font = Enum.Font.GothamBold
		modeValLbl.TextSize = 12
		modeValLbl.TextXAlignment = Enum.TextXAlignment.Right
		modeValLbl.ZIndex = 8
		local clk = Instance.new("TextButton", row)
		clk.Size = UDim2.new(1, 0, 1, 0)
		clk.BackgroundTransparency = 1
		clk.Text = ""
		clk.AutoButtonColor = false
		clk.ZIndex = 8
		clk.Activated:Connect(function()
			toggleCarryMode()
		end)
	end
	mkSect(speedPage, "Auto Move")
	autoLeftSetVisual = mkToggle(speedPage, "Auto Left", function(on)
		autoLeftEnabled = on
		if on then
			startAutoLeft()
		else
			stopAutoLeft()
		end
		if mobSetAutoLeft then
			mobSetAutoLeft(on)
		end
	end)
	autoRightSetVisual = mkToggle(speedPage, "Auto Right", function(on)
		autoRightEnabled = on
		if on then
			startAutoRight()
		else
			stopAutoRight()
		end
		if mobSetAutoRight then
			mobSetAutoRight(on)
		end
	end)
	mkSect(speedPage, "Infinite Jump")
	infJumpSetVisual = mkToggle(speedPage, "Infinite Jump", function(on)
		if on then
			InfiniteJump.start()
		else
			InfiniteJump.stop()
		end
	end)
	do
		local row = mkRow(speedPage, 42)
		mkLabel(row, "Jump Mode")
		local modes = { "hold", "manual" }
		local modeIdx = 1
		for i, m in ipairs(modes) do
			if m == (InfiniteJump.mode or "hold") then
				modeIdx = i
				break
			end
		end
		local container = Instance.new("Frame", row)
		container.Size = UDim2.new(0, 148, 1, 0)
		container.Position = UDim2.new(1, -154, 0, 0)
		container.ClipsDescendants = true
		container.BackgroundTransparency = 1
		container.ZIndex = 8
		local leftBtn = Instance.new("TextButton", container)
		leftBtn.Size = UDim2.new(0, 28, 0, 26)
		leftBtn.Position = UDim2.new(0, 0, 0.5, -13)
		leftBtn.BackgroundColor3 = INP
		leftBtn.BackgroundTransparency = 0.7
		leftBtn.BorderSizePixel = 0
		leftBtn.Text = "<"
		leftBtn.TextColor3 = WHITE
		leftBtn.Font = Enum.Font.GothamBold
		leftBtn.TextSize = 13
		leftBtn.AutoButtonColor = false
		leftBtn.ZIndex = 9
		Instance.new("UICorner", leftBtn).CornerRadius = UDim.new(0, 6)
		local modeLabel = Instance.new("TextLabel", container)
		modeLabel.Size = UDim2.new(0, 80, 0, 26)
		modeLabel.Position = UDim2.new(0.5, -40, 0.5, -13)
		modeLabel.BackgroundTransparency = 1
		modeLabel.Text = modes[modeIdx]
		modeLabel.TextColor3 = WHITE
		modeLabel.Font = Enum.Font.GothamBold
		modeLabel.TextSize = 12
		modeLabel.TextXAlignment = Enum.TextXAlignment.Center
		modeLabel.ZIndex = 9
		local rightBtn = Instance.new("TextButton", container)
		rightBtn.Size = UDim2.new(0, 28, 0, 26)
		rightBtn.Position = UDim2.new(1, -28, 0.5, -13)
		rightBtn.BackgroundColor3 = INP
		rightBtn.BackgroundTransparency = 0.7
		rightBtn.BorderSizePixel = 0
		rightBtn.Text = ">"
		rightBtn.TextColor3 = WHITE
		rightBtn.Font = Enum.Font.GothamBold
		rightBtn.TextSize = 13
		rightBtn.AutoButtonColor = false
		rightBtn.ZIndex = 9
		Instance.new("UICorner", rightBtn).CornerRadius = UDim.new(0, 6)
		local function applyMode(idx)
			if idx < 1 then
				idx = #modes
			elseif idx > #modes then
				idx = 1
			end
			modeIdx = idx
			InfiniteJump.mode = modes[modeIdx]
			modeLabel.Text = modes[modeIdx]
			if InfiniteJump.running then
				InfiniteJump.stop()
				InfiniteJump.start()
			end
			pcall(saveAllSettings, true)
		end
		leftBtn.Activated:Connect(function()
			applyMode(modeIdx - 1)
		end)
		rightBtn.Activated:Connect(function()
			applyMode(modeIdx + 1)
		end)
	end
	local spinBotEnabled = _G.__ZeyHubbSpinBotEnabled == true
	local spinBotConnection = nil
	local spinBotSpeed = math.clamp(tonumber(_G.__ZeyHubbSpinBotSpeed) or 720, 180, 1800)
	local autoBrainrotEnabled = _G.__ZeyHubbAutoBrainrotEnabled == true
	local spinBotWasAutoRotating = nil
	local spinBotLastHumanoid = nil
	local spinBotLastCharacter = nil
	local spinBotLastWarn = 0
	local function spinBotHasBrainrot(character)
		if not character then
			return false
		end
		if LP:GetAttribute("Stealing") == true or character:GetAttribute("Stealing") == true then
			return true
		end
		for _, entry in ipairs({ "CarryingBrainrot", "HasBrainrot", "IsCarryingBrainrot", "Carrying", "IsCarrying" }) do
			local obj = character:FindFirstChild(entry, true)
			if
				obj
				and (
					(obj:IsA("BoolValue") and obj.Value)
					or (obj:IsA("ObjectValue") and obj.Value)
					or (obj:IsA("StringValue") and obj.Value ~= "")
				)
			then
				return true
			end
		end
		for _, obj in ipairs(character:GetDescendants()) do
			local n = tostring(obj.Name or ""):lower()
			if
				(n:find("brainrot", 1, true) or n:find("animalpodium", 1, true) or n:find("carriedbrainrot", 1, true))
				and (
					obj:IsA("Tool")
					or obj:IsA("Model")
					or obj:IsA("BasePart")
					or obj:IsA("BoolValue")
					or obj:IsA("ObjectValue")
				)
			then
				if
					not (obj:IsA("BoolValue") and obj.Value == false) and not (
						obj:IsA("ObjectValue") and obj.Value == nil
					)
				then
					return true
				end
			end
		end
		return false
	end
	local function shouldSpinBotRun()
		if autoBrainrotEnabled then
			local character = LP.Character
			return character ~= nil and spinBotHasBrainrot(character)
		end
		return spinBotEnabled
	end
	local function restoreSpinBotRotation()
		if spinBotLastHumanoid and spinBotLastHumanoid.Parent and spinBotWasAutoRotating ~= nil then
			pcall(function()
				spinBotLastHumanoid.AutoRotate = spinBotWasAutoRotating
			end)
		end
		spinBotLastHumanoid = nil
		spinBotWasAutoRotating = nil
	end
	local function setSpinBotEnabled(on)
		spinBotEnabled = on == true
		_G.__ZeyHubbSpinBotEnabled = spinBotEnabled
		if spinBotConnection then
			pcall(function()
				spinBotConnection:Disconnect()
			end)
			spinBotConnection = nil
		end
		if not spinBotEnabled and not autoBrainrotEnabled then
			restoreSpinBotRotation()
			local character = LP.Character
			local root = character and character:FindFirstChild("HumanoidRootPart")
			if root then
				pcall(function()
					root.AssemblyAngularVelocity = Vector3.zero
				end)
			end
			spinBotLastCharacter = nil
			return
		end
		spinBotConnection = RunService.RenderStepped:Connect(function(dt)
			local ok, err = pcall(function()
				local character = LP.Character
				local root = character and character:FindFirstChild("HumanoidRootPart")
				local humanoid = character and character:FindFirstChildOfClass("Humanoid")
				local shouldSpin = shouldSpinBotRun()
				if character ~= spinBotLastCharacter then
					restoreSpinBotRotation()
					spinBotLastCharacter = character
				end
				if not character or not root or not humanoid or humanoid.Health <= 0 then
					restoreSpinBotRotation()
					return
				end
				if shouldSpin then
					if spinBotLastHumanoid ~= humanoid then
						restoreSpinBotRotation()
						spinBotLastHumanoid = humanoid
						spinBotWasAutoRotating = humanoid.AutoRotate
					elseif spinBotWasAutoRotating == nil then
						spinBotWasAutoRotating = humanoid.AutoRotate
					end
					humanoid.AutoRotate = false
					local frameDt = math.clamp(tonumber(dt) or (1 / 60), 0, 0.1)
					local speed = math.clamp(tonumber(spinBotSpeed) or 720, 180, 1800)
					local pos = root.Position
					local _, yaw, _ = root.CFrame:ToOrientation()
					local velocity = root.AssemblyLinearVelocity
					root.CFrame = CFrame.new(pos) * CFrame.Angles(0, yaw + math.rad(speed) * frameDt, 0)
					root.AssemblyLinearVelocity = velocity
				else
					restoreSpinBotRotation()
				end
			end)
			if not ok and os.clock() - spinBotLastWarn > 3 then
				spinBotLastWarn = os.clock()
				warn("[ZeyHubb] Spin Bot update error: ", err)
			end
		end)
	end
	LP.CharacterAdded:Connect(function()
		restoreSpinBotRotation()
		spinBotLastCharacter = nil
		if spinBotEnabled or autoBrainrotEnabled then
			task.wait(0.5)
			setSpinBotEnabled(spinBotEnabled)
		end
	end)
	local combatPage = contentPages["Combat"] or contentPages["Speed"]
	mkSect(combatPage, "Defense")
	setAntiBatVisual = mkToggle(combatPage, "Anti Bat", function(on)
		if on then
			startAntiBat()
		else
			stopAntiBat()
		end
	end)
	setAntiFlingVisual = mkToggle(combatPage, "Anti Fling", function(on)
		antiFlingEnabled = on
		if on then
			startAntiFling()
		else
			stopAntiFling()
		end
		saveAllSettings()
	end)
	if setAntiFlingVisual then
		setAntiFlingVisual(antiFlingEnabled)
	end
	mkSect(combatPage, "Movement")
	local setSpinBotVisual = mkToggle(combatPage, "Spin Bot", function(on)
		setSpinBotEnabled(on)
		saveAllSettings()
	end)
	local setAutoBrainrotVisual = mkToggle(combatPage, "Auto Brainrot", function(on)
		autoBrainrotEnabled = on == true
		_G.__ZeyHubbAutoBrainrotEnabled = autoBrainrotEnabled
		setSpinBotEnabled(spinBotEnabled)
		saveAllSettings(true)
	end)
	local spinSpeedValues = { 180, 360, 540, 720, 900, 1080, 1440, 1800 }
	local spinSpeedIndex = 4
	local spinSpeedLabelUpdater = nil
	local spinSpeedSelectorLabel = nil
	do
		local row = mkRow(combatPage, 42)
		mkLabel(row, "Spin Speed")
		for i, v in ipairs(spinSpeedValues) do
			if v == spinBotSpeed then
				spinSpeedIndex = i
				break
			end
		end
		local selector = mkSelector(row, tostring(spinBotSpeed), {}, function(direction, updateLabel)
			spinSpeedIndex = spinSpeedIndex + direction
			if spinSpeedIndex < 1 then
				spinSpeedIndex = #spinSpeedValues
			elseif spinSpeedIndex > #spinSpeedValues then
				spinSpeedIndex = 1
			end
			spinBotSpeed = math.clamp(spinSpeedValues[spinSpeedIndex], 180, 1800)
			_G.__ZeyHubbSpinBotSpeed = spinBotSpeed
			updateLabel(tostring(spinBotSpeed))
			saveAllSettings(true)
		end)
		spinSpeedSelectorLabel = selector
		spinSpeedLabelUpdater = function(value)
			if value then
				for i, v in ipairs(spinSpeedValues) do
					if v == value then
						spinSpeedIndex = i
						break
					end
				end
			end
		end
	end
	_G.__ZeyHubbApplySpinSettings = function()
		spinBotEnabled = _G.__ZeyHubbSpinBotEnabled == true
		autoBrainrotEnabled = _G.__ZeyHubbAutoBrainrotEnabled == true
		spinBotSpeed = tonumber(_G.__ZeyHubbSpinBotSpeed) or 720
		if spinSpeedLabelUpdater then
			pcall(spinSpeedLabelUpdater, spinBotSpeed)
		end
		if spinSpeedSelectorLabel then
			spinSpeedSelectorLabel.Text = tostring(spinBotSpeed)
		end
		if setSpinBotVisual then
			pcall(setSpinBotVisual, spinBotEnabled)
		end
		if setAutoBrainrotVisual then
			pcall(setAutoBrainrotVisual, autoBrainrotEnabled)
		end
		setSpinBotEnabled(spinBotEnabled)
	end
	mkSect(combatPage, "Anti Ragdoll")
	do
		local choice = (antiRagdollMode == "v1" or antiRagdollMode == "v2") and antiRagdollMode or "v2"
		local sv, refresh = mkToggleSelector(combatPage, "Anti Ragdoll", function(on)
			if on then
				setAntiRagdollMode(choice)
			else
				setAntiRagdollMode("off")
			end
		end, { { "v1", "V1" }, { "v2", "V2" } }, function()
			return choice
		end, function(key)
			choice = key
			if antiRagdollMode ~= "off" then
				setAntiRagdollMode(key)
			end
		end)
		_G.updateAntiRagdollUI = function(mode)
			if mode == "v1" or mode == "v2" then
				choice = mode
			end
			sv(mode == "v1" or mode == "v2")
			refresh()
		end
		_G.updateAntiRagdollUI(antiRagdollMode)
		setAntiRagVisual = function(on)
			if not on then
				setAntiRagdollMode("off")
			end
		end
	end
	mkSect(combatPage, "Bat V2")
	do
		local sv, refresh = mkToggleSelector(combatPage, "Bat V2 / V3", function(on)
			if on then
				if _G.__RivalHubStartBatV2 then
					pcall(_G.__RivalHubStartBatV2)
				end
			else
				if _G.__RivalHubStopBatV2 then
					pcall(_G.__RivalHubStopBatV2)
				end
			end
			if mobSetBatV2 then
				pcall(mobSetBatV2, on)
			end
		end, { { "v2", "Bat V2" }, { "v3", "Bat V3" } }, function()
			return (_G.__RivalHubBatVersion == "v3") and "v3" or "v2"
		end, function(key)
			if _G.__RivalHubSetBatVersion then
				_G.__RivalHubSetBatVersion(key)
			else
				_G.__RivalHubBatVersion = key
			end
		end)
		_G.__RivalHubBatSetVisual = sv
		_G.updateBatVersionUI = function(ver)
			refresh()
		end
		sv(_G.__RivalHubIsBatV2 and _G.__RivalHubIsBatV2() or false)
		refresh()
	end
	mkSect(combatPage, "Bat TP")
	do
		local sv, refresh = mkToggleSelector(combatPage, "TP Bat", function(on)
			if on then
				pcall(tpBatSetEnabled, true)
			else
				pcall(tpBatSetEnabled, false)
			end
		end, { { "v1", "V1" }, { "v2", "V2" }, { "v3", "V3" } }, function()
			local version = _G.__ZeyHubbTPBatVersion or TPBatState.version or "v1"
			return (version == "v3" or version == "v2") and version or "v1"
		end, function(key)
			_G.__ZeyHubbTPBatVersion = key
			TPBatState.version = key
			if TPBatState.enabled then
				TPBatState.lockedTarget = nil
			end
			pcall(saveAllSettings, true)
		end)
		_G.__ZeyHubbTPBatSetVisual = sv
		_G.__ZeyHubbTPBatRefresh = refresh
		sv(TPBatState and TPBatState.enabled)
		refresh()
	end
	mkSect(combatPage, "Anti Die")
	setAntiDieVisual = mkToggle(combatPage, "Anti Die", function(on)
		antiDieEnabled = on
		if on then
			AntiDieModule.start()
		else
			AntiDieModule.stop()
		end
		saveAllSettings()
	end)
	if setAntiDieVisual then
		setAntiDieVisual(antiDieEnabled)
	end
	mkSect(combatPage, "Attack")
	do
		local batAimbotVisual, batAimbotRow = mkToggle(combatPage, "Bat Aimbot", function(on)
			local toggle = _G.__RivalHubBatAimbotToggle
			if type(toggle) == "function" then
				local ok, res = pcall(toggle)
				local state = ok and res == true
				if not ok then
					warn("[ZeyHubb.vs] Bat Aimbot toggle failed: " .. tostring(res))
				end
				if _G.__RivalHubBatAimbotSetVisual then
					pcall(_G.__RivalHubBatAimbotSetVisual, state)
				end
				if mobSetBatAimbot then
					pcall(mobSetBatAimbot, state)
				end
			end
			pcall(saveAllSettings, true)
		end)
		local batAimbotGlow = Instance.new("UIStroke")
		batAimbotGlow.Name = "BatAimbotActiveGlow"
		batAimbotGlow.Color = Color3.fromRGB(183, 185, 188)
		batAimbotGlow.Thickness = 1.8
		batAimbotGlow.Transparency = 1
		batAimbotGlow.Parent = batAimbotRow
		local batAimbotBaseVisual = batAimbotVisual
		batAimbotVisual = function(state)
			batAimbotBaseVisual(state)
			if batAimbotGlow and batAimbotGlow.Parent then
				batAimbotGlow.Transparency = state and 0 or 1
			end
		end
		_G.__RivalHubBatAimbotSetVisual = batAimbotVisual
		local batAimbotSpeedBox = nil
		do
			local row = mkRow(combatPage, 42)
			mkLabel(row, "Bat Aimbot Speed")
			batAimbotSpeedBox = mkBox(row, BAT_AIMBOT_SPEED, 50, 56, function(v)
				if v == v and v > 0 and v < math.huge then
					BAT_AIMBOT_SPEED = _clamp(v, 1, 200)
					pcall(saveAllSettings, true)
				end
			end)
		end
		_G.__ZeyHubbRefreshBatAimbotSpeed = function()
			if batAimbotSpeedBox then
				batAimbotSpeedBox.Text = tostring(BAT_AIMBOT_SPEED)
			end
		end
		local autoTPDownWithBatAimbot = _G.__ZeyHubbAutoTPDownEnabled == true
		local mirrorTPEnabled = _G.__ZeyHubbMirrorTPEnabled ~= false
		local autoTPDownGeneration = 0
		local autoTPDownSetVisual
		local function setAutoTPDownPreference(on, shouldSave)
			autoTPDownWithBatAimbot = on == true
			_G.__ZeyHubbAutoTPDownEnabled = autoTPDownWithBatAimbot
			autoTPDownGeneration = autoTPDownGeneration + 1
			local generation = autoTPDownGeneration
			if autoTPDownWithBatAimbot then
				task.spawn(function()
					while
						autoTPDownWithBatAimbot
						and generation == autoTPDownGeneration
						and _G.RivalHubRunning
						and _G.RivalHubSession == _mySession
					do
						local aimbotOn = (_G.__RivalHubBatAimbotIsEnabled == true)
						if not aimbotOn then
							local bb = _G.SnowVS and (_G.SnowVS.BatBypass or _G.SnowVS.BatBypassJoly)
							if bb and bb.Enabled then
								aimbotOn = true
							end
						end
						if aimbotOn and type(_G._VynxRunTPDown) == "function" then
							pcall(_G._VynxRunTPDown)
						end
						task.wait(0.12)
					end
				end)
			end
			if shouldSave ~= false then
				pcall(saveAllSettings, true)
			end
			if autoTPDownSetVisual then
				pcall(autoTPDownSetVisual, autoTPDownWithBatAimbot)
			end
		end
		_G.__ZeyHubbSetAutoTPDownPreference = setAutoTPDownPreference
		autoTPDownSetVisual = mkToggle(combatPage, "Auto TP Down (Bat Aimbot)", function(on)
			setAutoTPDownPreference(on, true)
		end)
		if autoTPDownSetVisual then
			autoTPDownSetVisual(autoTPDownWithBatAimbot)
		end
		mirrorTPSetVisual = mkToggle(combatPage, "Mirror TP", function(on)
			mirrorTPEnabled = on == true
			_G.__ZeyHubbMirrorTPEnabled = mirrorTPEnabled
			pcall(saveAllSettings, true)
		end)
		if mirrorTPSetVisual then
			mirrorTPSetVisual(mirrorTPEnabled)
		end
	end
	mkSect(combatPage, "Bypass")
	do
		local sv, refresh = mkToggleSelector(combatPage, "Bypass Bat", function(on)
			if on then
				enableAutoBat()
			else
				disableAutoBat()
			end
			if mobSetAutoBat then
				mobSetAutoBat(on)
			end
			pcall(saveAllSettings, true)
		end, { { "v1", "V1" }, { "v2", "V2" }, { "v3", "V3" } }, function()
			local v = _G.__ZeyHubbBypassBatVersion or "v1"
			return (v == "v2" or v == "v3") and v or "v1"
		end, function(key)
			_G.__ZeyHubbBypassBatVersion = key
			if autoBatEnabled then
				disableAutoBat()
				enableAutoBat()
			end
			pcall(saveAllSettings, true)
		end)
		autoBatSetVisual = sv
		if refresh then
			refresh()
		end
		sv(autoBatEnabled == true)
	end
	do
		local row = mkRow(combatPage, 42)
		mkLabel(row, "Bypass Speed")
		batSpeedBox = mkBox(row, BYPASS_AIMBOT_SPEED, 50, 56, function(v)
			if v == v and v > 0 and v < math.huge then
				BYPASS_AIMBOT_SPEED = v
				State.bypassBatSpeed = v
				if _G.SnowVS and _G.SnowVS.BatBypass and _G.SnowVS.BatBypass.ZCFG then
					_G.SnowVS.BatBypass.ZCFG.FOLLOW_SPEED = v
				end
				saveAllSettings()
			end
		end)
	end
	mkSect(combatPage, "Targeting")
	bodyLockSetVisual = mkToggle(combatPage, "Lock Enemy", function(on)
		bodyLockEnabled = on
		if on then
			if _blSuppressCount == 0 then
				startBodyLock()
			end
		else
			stopBodyLock()
		end
	end)
	do
		local row = mkRow(combatPage, 42)
		mkLabel(row, "Lock Enemy Range")
		bodyLockRangeBox = mkBox(row, bodyLockRange, 50, 56, function(v)
			if v and v > 0 then
				bodyLockRange = _clamp(_floor(v), 5, 200)
				if bodyLockRangeBox then
					bodyLockRangeBox.Text = tostring(bodyLockRange)
				end
			end
		end)
	end
	mkSect(combatPage, "Counters")
	setBatCounterVisual = mkToggle(combatPage, "Bat Counter", function(on)
		batCounterEnabled = on
		if on then
			startBatCounter()
		else
			stopBatCounter()
		end
	end)
	setMedusaVisual = mkToggle(combatPage, "Medusa Counter", function(on)
		medusaCounterEnabled = on
		if on then
			if LP.Character then
				setupMedusaCounter(LP.Character)
			else
				stopMedusaCounter()
			end
		else
			stopMedusaCounter()
		end
		if setMedusaVisual then
			setMedusaVisual(on)
		end
	end)
	mkSect(combatPage, "Drop")
	dropBrainrotSetVisual = mkToggle(combatPage, "Drop Brainrot", function(on)
		if on then
			executeDropWithToggle(function(v)
				dropBrainrotSetVisual(v)
				if mobSetDropBR then
					mobSetDropBR(v)
				end
			end)
		end
	end)
	setDropVisual = dropBrainrotSetVisual
	do
		local row = mkRow(combatPage, 42)
		mkLabel(row, "Drop Mode")
		dropModeBtnRef = mkSelector(
			row,
			dropMode == 1 and "Fling" or "Jump Drop",
			{ "Fling", "Jump Drop" },
			function(dir, update)
				if dropActive then
					stopDropBrainrot()
				end
				dropMode = dropMode == 1 and 2 or 1
				update(dropMode == 1 and "Fling" or "Jump Drop")
			end
		)
	end
	local stealPage = contentPages["Visual"] or contentPages["Combat"] or contentPages["Settings"]
	mkSect(stealPage, "Auto Steal")
	do
		local sv, refresh = mkToggleSelector(stealPage, "Auto Steal", function(on)
			CONFIG.AUTO_STEAL_ENABLED = on == true
			if on then
				pcall(startAutoSteal)
			else
				stopAutoSteal()
			end
			updateProgressBarVisibility()
			pcall(saveAllSettings, true)
		end, { { "73%", "73" }, { "80%", "80" }, { "85%", "85" }, { "95%", "95" } }, function()
			return tostring(autoStealMode or "73") .. "%"
		end, function(key)
			local k = tostring(key or "73"):gsub("%%", "")
			applyStealStopPercent(k)
			if CONFIG.AUTO_STEAL_ENABLED then
				stopAutoSteal()
				startAutoSteal()
			end
			pcall(saveAllSettings, true)
		end)
		setInstaGrab = sv
		autoStealModeBtn = setmetatable({}, {
			__newindex = function(_, k)
				if k == "Text" then
					refresh()
				end
			end,
		})
		_G._rivalHubStealModeSetter = function()
			refresh()
		end
	end
	do
		local row = mkRow(stealPage, 42)
		mkLabel(row, "Steal Radius")
		radInput = mkBox(row, CONFIG.STEAL_RANGE, 50, 56, function(v)
			if v and v >= 5 and v <= 300 then
				CONFIG.STEAL_RANGE = _floor(v + 0.5)
				Steal.StealRadius = CONFIG.STEAL_RANGE
				radInput.Text = tostring(CONFIG.STEAL_RANGE)
				saveAllSettings()
			end
		end)
	end
	mkSect(stealPage, "Auto Carry")
	do
		local sv, refresh = mkToggleSelector(stealPage, "Auto Carry", function(on)
			autoCarryEnabled = on
			if not on and _G.__RivalHubAutoCarryRestore then
				pcall(_G.__RivalHubAutoCarryRestore)
			end
			pcall(saveAllSettings)
		end, { { "On Pick Up", "On Pick Up" }, { "Soft Steal", "Soft Steal" } }, function()
			return autoCarryMode or "On Pick Up"
		end, function(key)
			autoCarryMode = key
			pcall(saveAllSettings)
		end)
		sv(autoCarryEnabled == true)
		_G.__RivalHubAutoCarrySetVisual = sv
		_G.__RivalHubAutoCarryRefresh = function()
			sv(autoCarryEnabled == true)
			refresh()
		end
	end
	do
		local row = mkRow(stealPage, 42)
		mkLabel(row, "Soft Steal Range")
		mkBox(row, tonumber(_G._VynxAutoSpeedRange) or 15, 50, 56, function(v)
			if v and v > 0 then
				_G._VynxAutoSpeedRange = _clamp(v, 1, 100)
			end
		end)
	end
	mkSect(stealPage, "Instant Reset")
	do
		local sv, refresh
		sv, refresh = mkToggleSelector(stealPage, "Instant Reset", function(on)
			if on then
				local run = _G.__ZeyHubbRunInstantReset
				if type(run) == "function" then
					local ok, err = pcall(run)
					if not ok then
						warn("[ZeyHubb Instant Reset] " .. tostring(err))
					end
				else
					warn("[ZeyHubb] Instant Reset engine is not ready.")
				end
				if sv then
					task.delay(0.1, function()
						pcall(sv, false)
					end)
				end
			end
		end, { { "V1", "V1" }, { "V2", "V2" } }, function()
			return instantResetVersion
		end, function(key)
			instantResetVersion = (key == "V2") and "V2" or "V1"
			_G.__ZeyHubbInstantResetVersion = instantResetVersion
			saveAllSettings()
		end)
		_G.__ZeyHubbInstantResetSetVisual = sv
		_G.__ZeyHubbInstantResetRefreshSelector = refresh
		_G.__ZeyHubbInstantResetSetVersion = function(v)
			instantResetVersion = (v == "V2") and "V2" or "V1"
			_G.__ZeyHubbInstantResetVersion = instantResetVersion
			pcall(refresh)
		end
		refresh()
	end
	mkSect(stealPage, "HUD")
	do
		local row = mkRow(stealPage, 42)
		mkLabel(row, "Show Auto Steal Bar")
		local pill, dot = mkPill(row, 62)
		local function setBar(s)
			showAutoStealBar = s == true
			animPill(pill, dot, showAutoStealBar)
			if pbFrame then
				pbFrame.Visible = showAutoStealBar
			end
			pcall(saveAllSettings, true)
		end
		setAutoStealBarVisual = function(v)
			showAutoStealBar = v ~= false
			animPill(pill, dot, showAutoStealBar)
			if pbFrame then
				pbFrame.Visible = showAutoStealBar
			end
		end
		animPill(pill, dot, showAutoStealBar ~= false)
		if pbFrame then
			pbFrame.Visible = showAutoStealBar ~= false
		end
		local clk = Instance.new("TextButton", pill)
		clk.Size = UDim2.new(1, 0, 1, 0)
		clk.BackgroundTransparency = 1
		clk.Text = ""
		clk.AutoButtonColor = false
		clk.ZIndex = 10
		clk.Activated:Connect(function()
			setBar(not showAutoStealBar)
		end)
	end
	local configPage = contentPages["Settings"]
	mkSect(configPage, "Hide Buttons")
	do
		for _, btnName in ipairs(MOBILE_BTN_HIDE_ORDER) do
			local label = MOBILE_BTN_HIDE_LABELS[btnName] or ("Hide " .. btnName)
			local setVis
			setVis = mkToggle(configPage, label, function(on)
				hiddenMobileButtons[btnName] = on and true or nil
				if on then
					hiddenMobileButtons[btnName] = true
				else
					hiddenMobileButtons[btnName] = nil
				end
				applyMobileButtonVisibility()
				saveAllSettings()
			end)
			if setVis then
				setVis(hiddenMobileButtons[btnName] == true)
			end
		end
	end
	mkSect(configPage, "Config")
	do
		local row = mkRow(configPage, 44)
		row.Size = UDim2.new(1, 0, 0, 44)
		local saveBtn = Instance.new("TextButton", row)
		saveBtn.Size = UDim2.new(1, -12, 0.8, 0)
		saveBtn.Position = UDim2.new(0, 6, 0.1, 0)
		saveBtn.BackgroundColor3 = Color3.fromRGB(245, 245, 250)
		saveBtn.BorderSizePixel = 0
		saveBtn.Text = "SAVE CONFIG"
		saveBtn.TextColor3 = Color3.fromRGB(65, 178, 251)
		saveBtn.Font = Enum.Font.GothamBold
		saveBtn.TextSize = 13
		saveBtn.AutoButtonColor = false
		saveBtn.ZIndex = 8
		Instance.new("UICorner", saveBtn).CornerRadius = UDim.new(0, 10)
		local saveStroke = Instance.new("UIStroke", saveBtn)
		saveStroke.Color = getThemeColor()
		saveStroke.Thickness = 1.5
		saveStroke.Transparency = 0.4
		saveBtn.MouseEnter:Connect(function()
			TS:Create(saveBtn, TweenInfo.new(0.15), { BackgroundColor3 = getThemeColor() }):Play()
			TS:Create(saveBtn, TweenInfo.new(0.15), { TextColor3 = Color3.fromRGB(20, 15, 0) }):Play()
		end)
		saveBtn.MouseLeave:Connect(function()
			TS:Create(saveBtn, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(245, 245, 250) }):Play()
			TS:Create(saveBtn, TweenInfo.new(0.15), { TextColor3 = Color3.fromRGB(65, 178, 251) }):Play()
		end)
		saveBtn.Activated:Connect(function()
			local ok = saveAllSettings(true)
			saveBtn.Text = ok and "SAVED" or "ERROR"
			task.delay(1.2, function()
				if saveBtn and saveBtn.Parent then
					saveBtn.Text = "SAVE CONFIG"
				end
			end)
		end)
	end
	do
		local row = mkRow(configPage, 44)
		row.Size = UDim2.new(1, 0, 0, 44)
		local resetPosBtn = Instance.new("TextButton", row)
		resetPosBtn.Size = UDim2.new(1, -12, 0.8, 0)
		resetPosBtn.Position = UDim2.new(0, 6, 0.1, 0)
		resetPosBtn.BackgroundColor3 = Color3.fromRGB(245, 245, 250)
		resetPosBtn.BorderSizePixel = 0
		resetPosBtn.Text = "RESET POSITIONS"
		resetPosBtn.TextColor3 = Color3.fromRGB(65, 178, 251)
		resetPosBtn.Font = Enum.Font.GothamBold
		resetPosBtn.TextSize = 13
		resetPosBtn.AutoButtonColor = false
		resetPosBtn.ZIndex = 8
		Instance.new("UICorner", resetPosBtn).CornerRadius = UDim.new(0, 10)
		local resetStroke = Instance.new("UIStroke", resetPosBtn)
		resetStroke.Color = getThemeColor()
		resetStroke.Thickness = 1.5
		resetStroke.Transparency = 0.4
		resetPosBtn.MouseEnter:Connect(function()
			TS:Create(resetPosBtn, TweenInfo.new(0.15), { BackgroundColor3 = getThemeColor() }):Play()
			TS:Create(resetPosBtn, TweenInfo.new(0.15), { TextColor3 = Color3.fromRGB(20, 15, 0) }):Play()
		end)
		resetPosBtn.MouseLeave:Connect(function()
			TS:Create(resetPosBtn, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(245, 245, 250) }):Play()
			TS:Create(resetPosBtn, TweenInfo.new(0.15), { TextColor3 = Color3.fromRGB(65, 178, 251) }):Play()
		end)
		local resetDebounce = false
		resetPosBtn.Activated:Connect(function()
			if resetDebounce then
				return
			end
			resetDebounce = true
			resetFloatingPositions()
			resetPosBtn.Text = "RESET"
			task.delay(1.2, function()
				if resetPosBtn and resetPosBtn.Parent then
					resetPosBtn.Text = "RESET POSITIONS"
					resetDebounce = false
				end
			end)
		end)
	end
	do
		local row = mkRow(configPage, 44)
		row.Size = UDim2.new(1, 0, 0, 44)
		local delBtn = Instance.new("TextButton", row)
		delBtn.Size = UDim2.new(1, -12, 0.8, 0)
		delBtn.Position = UDim2.new(0, 6, 0.1, 0)
		delBtn.BackgroundColor3 = Color3.fromRGB(245, 245, 250)
		delBtn.BorderSizePixel = 0
		delBtn.Text = "RESET ALL SETTINGS"
		delBtn.TextColor3 = Color3.fromRGB(170, 30, 50)
		delBtn.Font = Enum.Font.GothamBold
		delBtn.TextSize = 13
		delBtn.AutoButtonColor = false
		delBtn.ZIndex = 8
		Instance.new("UICorner", delBtn).CornerRadius = UDim.new(0, 10)
		local delStroke = Instance.new("UIStroke", delBtn)
		delStroke.Color = Color3.fromRGB(172, 174, 177)
		delStroke.Thickness = 1.5
		delStroke.Transparency = 0.4
		delBtn.MouseEnter:Connect(function()
			TS:Create(delBtn, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(168, 170, 173) }):Play()
			TS:Create(delBtn, TweenInfo.new(0.15), { TextColor3 = Color3.fromRGB(20, 15, 0) }):Play()
		end)
		delBtn.MouseLeave:Connect(function()
			TS:Create(delBtn, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(245, 245, 250) }):Play()
			TS:Create(delBtn, TweenInfo.new(0.15), { TextColor3 = Color3.fromRGB(170, 30, 50) }):Play()
		end)
		local deleteState = 0
		local originalDeleteText = "RESET ALL SETTINGS"
		local delDebounce = false
		delBtn.Activated:Connect(function()
			if delDebounce then
				return
			end
			if deleteState == 0 then
				deleteState = 1
				delBtn.Text = "CONFIRM?"
				delBtn.BackgroundColor3 = Color3.fromRGB(255, 220, 220)
				delBtn.TextColor3 = Color3.fromRGB(100, 102, 105)
				task.delay(2, function()
					if delBtn and delBtn.Parent and deleteState == 1 then
						deleteState = 0
						delBtn.Text = originalDeleteText
						delBtn.BackgroundColor3 = Color3.fromRGB(245, 245, 250)
						delBtn.TextColor3 = Color3.fromRGB(170, 30, 50)
					end
				end)
			elseif deleteState == 1 then
				delDebounce = true
				local invoked, success = pcall(resetToFactoryDefaults)
				success = invoked and success
				delBtn.Text = success and "SETTINGS RESET" or "ERROR"
				delBtn.BackgroundColor3 = Color3.fromRGB(245, 245, 250)
				delBtn.TextColor3 = Color3.fromRGB(170, 30, 50)
				deleteState = 0
				task.delay(1.5, function()
					if delBtn and delBtn.Parent then
						delBtn.Text = originalDeleteText
						delBtn.BackgroundColor3 = Color3.fromRGB(245, 245, 250)
						delBtn.TextColor3 = Color3.fromRGB(170, 30, 50)
						delDebounce = false
					end
				end)
			end
		end)
	end
	local keyPage = contentPages["Settings"] or contentPages["Speed"]
	mkSect(keyPage, "Keybinds")
	mkSect(keyPage, "Movement")
	addKeybindRow(keyPage, "Carry Mode", KB.CarryToggle)
	addKeybindRow(keyPage, "Lagger Mode", KB.LaggerMode)
	addKeybindRow(keyPage, "Auto Left", KB.AutoLeft)
	addKeybindRow(keyPage, "Auto Right", KB.AutoRight)
	mkSect(keyPage, "Combat")
	addKeybindRow(keyPage, "Bat Aimbot", KB.BatAimbot)
	addKeybindRow(keyPage, "Bypass Bat", KB.AutoBat)
	addKeybindRow(keyPage, "Bat V2", KB.BatV2)
	addKeybindRow(keyPage, "TP Bat", KB.TPBat)
	mkSect(keyPage, "Utility")
	addKeybindRow(keyPage, "Drop Brainrot", KB.DropBrainrot)
	addKeybindRow(keyPage, "TP Down", KB.TPFloor)
	addKeybindRow(keyPage, "Hide GUI", KB.GuiHide)
	addKeybindRow(keyPage, "Instant Reset", KB.InstantReset)
	local spacer = Instance.new("Frame", keyPage)
	spacer.Size = UDim2.new(1, 0, 0, 16)
	spacer.BackgroundTransparency = 1
	spacer.LayoutOrder = getNextOrder(keyPage)
	spacer.ZIndex = 7
	local visualPage = contentPages["Visual"] or contentPages["Speed"]
	local instantResetVersion = (_G.__ZeyHubbInstantResetVersion == "V2") and "V2" or "V1"
	_G.__ZeyHubbInstantResetVersion = instantResetVersion
	local headlessEnabled = false
	local korbloxEnabled = false
	local headlessConnections = {}
	local korbloxConnections = {}
	local resetCameraConnection = nil
	local resetCameraSaved = nil
	local instantResetBusy = false
	local resetGaveUp = false
	local function lockResetCamera()
		local cam = workspace.CurrentCamera
		if not cam then
			return
		end
		if resetCameraConnection then
			pcall(function()
				resetCameraConnection:Disconnect()
			end)
		end
		resetCameraConnection = nil
		resetCameraSaved = { cframe = cam.CFrame, type = cam.CameraType, subject = cam.CameraSubject }
		cam.CameraType = Enum.CameraType.Scriptable
		resetCameraConnection = RunService.RenderStepped:Connect(function()
			local current = workspace.CurrentCamera
			local saved = resetCameraSaved
			if not current or not saved then
				return
			end
			if current.CameraType ~= Enum.CameraType.Scriptable then
				current.CameraType = Enum.CameraType.Scriptable
			end
			current.CFrame = saved.cframe
		end)
	end
	local function unlockResetCamera()
		if resetCameraConnection then
			pcall(function()
				resetCameraConnection:Disconnect()
			end)
			resetCameraConnection = nil
		end
		local saved = resetCameraSaved
		resetCameraSaved = nil
		if not saved then
			return
		end
		local cam = workspace.CurrentCamera
		if not cam then
			return
		end
		pcall(function()
			local char = LP.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			cam.CameraType = (saved.type == Enum.CameraType.Scriptable) and Enum.CameraType.Custom or saved.type
			cam.CameraSubject = hum or saved.subject
		end)
	end
	local function doInstantResetV1()
		resetGaveUp = false
		local character = LP.Character
		if not character then
			resetGaveUp = true
			return
		end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if not humanoid then
			resetGaveUp = true
			return
		end
		local originalHipHeight = humanoid.HipHeight
		local attempts, done = 0, false
		while
			character
			and character.Parent
			and humanoid
			and humanoid.Health > 0
			and LP.Character == character
			and attempts < 40
		do
			pcall(function()
				humanoid.HipHeight = 1e30
				humanoid.AutoRotate = true
				for _, part in ipairs(character:GetChildren()) do
					if part:IsA("BasePart") then
						part.CanCollide = false
					end
				end
			end)
			if not character.Parent or humanoid.Health <= 0 or LP.Character ~= character then
				done = true
				break
			end
			attempts = attempts + 1
			task.wait(0.05)
		end
		if not done and character and character.Parent and humanoid and humanoid.Health > 0 then
			pcall(function()
				humanoid.Health = 0
			end)
			task.wait(0.1)
			if not character.Parent or humanoid.Health <= 0 then
				done = true
			end
		end
		if not done then
			resetGaveUp = true
			if character and character.Parent and humanoid then
				pcall(function()
					humanoid.HipHeight = originalHipHeight
					for _, part in ipairs(character:GetChildren()) do
						if part:IsA("BasePart") then
							part.CanCollide = true
						end
					end
				end)
			end
		end
	end
	local function doInstantResetV2()
		resetGaveUp = false
		local character = LP.Character
		if not character then
			resetGaveUp = true
			return
		end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		local root = character:FindFirstChild("HumanoidRootPart")
		if not humanoid or not root then
			resetGaveUp = true
			return
		end
		local savedPlatform, savedBreak = humanoid.PlatformStand, humanoid.BreakJointsOnDeath
		local BURST, WINDOW, FLING = 500, 0.3, 1e9
		local function applyFling(hum, r)
			hum.BreakJointsOnDeath = true
			hum.PlatformStand = true
			hum:ChangeState(Enum.HumanoidStateType.Physics)
			r.AssemblyAngularVelocity = Vector3.zero
			r.AssemblyLinearVelocity = Vector3.new(0, FLING, 0)
		end
		local function attempt()
			local ch = LP.Character
			if ch ~= character or not character.Parent then
				return false
			end
			local hum = ch:FindFirstChildOfClass("Humanoid")
			if not hum or hum.Health <= 0 then
				return false
			end
			local r = ch:FindFirstChild("HumanoidRootPart")
			if r then
				pcall(applyFling, hum, r)
			end
			return true
		end
		local t0 = os.clock()
		for _ = 1, BURST do
			if not attempt() then
				return
			end
		end
		while os.clock() - t0 < WINDOW do
			RunService.Heartbeat:Wait()
			if not attempt() then
				return
			end
		end
		if not character.Parent or LP.Character ~= character or humanoid.Health <= 0 then
			return
		end
		resetGaveUp = true
		pcall(function()
			humanoid.PlatformStand = savedPlatform
			humanoid.BreakJointsOnDeath = savedBreak
			humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
			root.AssemblyLinearVelocity = Vector3.zero
		end)
	end
	local function runInstantReset()
		if instantResetBusy then
			return
		end
		instantResetBusy = true
		resetGaveUp = false
		local oldCharacter = LP.Character
		local wasAntiDie = antiDieEnabled == true
		pcall(function()
			if _G.__CrystalAntiDieIsEnabled then
				wasAntiDie = (_G.__CrystalAntiDieIsEnabled() == true) or wasAntiDie
			end
		end)
		if wasAntiDie then
			if _G.__CrystalAntiDieStop then
				pcall(_G.__CrystalAntiDieStop)
			elseif AntiDieModule and AntiDieModule.stop then
				pcall(function()
					AntiDieModule.stop()
				end)
			end
		end
		lockResetCamera()
		task.spawn(function()
			local ok, err = pcall(function()
				if instantResetVersion == "V2" then
					doInstantResetV2()
				else
					doInstantResetV1()
				end
			end)
			if not ok then
				warn("[ZeyHubb Instant Reset] " .. tostring(err))
				resetGaveUp = true
			end
		end)
		task.spawn(function()
			local deadline = os.clock() + 25
			while os.clock() < deadline do
				if resetGaveUp then
					break
				end
				local ch = LP.Character
				if ch and ch.Parent and ch ~= oldCharacter then
					local hum = ch:FindFirstChildOfClass("Humanoid")
					local root = ch:FindFirstChild("HumanoidRootPart")
					if hum and root and hum.Health > 0 then
						break
					end
				end
				task.wait(0.05)
			end
			unlockResetCamera()
			if wasAntiDie then
				local aliveDeadline = os.clock() + 20
				while os.clock() < aliveDeadline do
					local ch = LP.Character
					local hum = ch and ch:FindFirstChildOfClass("Humanoid")
					if ch and ch.Parent and hum and hum.Health > 0 then
						break
					end
					task.wait(0.1)
				end
				if AntiDieModule and AntiDieModule.start then
					pcall(function()
						AntiDieModule.start()
					end)
				elseif _G.__CrystalAntiDieSet then
					pcall(_G.__CrystalAntiDieSet, true)
				end
				if setAntiDieVisual then
					pcall(setAntiDieVisual, true)
				end
			end
			instantResetBusy = false
		end)
	end
	_G.__ZeyHubbRunInstantReset = runInstantReset
	local function cleanConnections(list)
		for _, conn in ipairs(list) do
			pcall(function()
				conn:Disconnect()
			end)
		end
		for i = #list, 1, -1 do
			list[i] = nil
		end
	end
	local function setHeadless(on)
		headlessEnabled = on == true
		cleanConnections(headlessConnections)
		local char = LP.Character
		local head = char and char:FindFirstChild("Head")
		if not head then
			return
		end
		if headlessEnabled then
			head.Transparency = 1
			head.CanCollide = false
			local face = head:FindFirstChild("face")
			if face then
				pcall(function()
					face:Destroy()
				end)
			end
			if not head:FindFirstChild("HeadlessMesh") then
				local mesh = Instance.new("SpecialMesh")
				mesh.Name = "HeadlessMesh"
				mesh.MeshType = Enum.MeshType.FileMesh
				mesh.MeshId = "rbxassetid://1095708"
				mesh.Scale = Vector3.new(0.001, 0.001, 0.001)
				mesh.Parent = head
			end
			table.insert(
				headlessConnections,
				head:GetPropertyChangedSignal("Transparency"):Connect(function()
					if headlessEnabled and head.Parent and head.Transparency ~= 1 then
						head.Transparency = 1
					end
				end)
			)
			table.insert(
				headlessConnections,
				head.ChildAdded:Connect(function(child)
					if headlessEnabled and child.Name == "face" and child:IsA("Decal") then
						pcall(function()
							child:Destroy()
						end)
					end
				end)
			)
		else
			local mesh = head:FindFirstChild("HeadlessMesh")
			if mesh then
				pcall(function()
					mesh:Destroy()
				end)
			end
			head.Transparency = 0
			head.CanCollide = true
		end
	end
	local function setKorblox(on)
		korbloxEnabled = on == true
		cleanConnections(korbloxConnections)
		local char = LP.Character
		if not char then
			return
		end
		local humanoid = char:FindFirstChildOfClass("Humanoid")
		if not korbloxEnabled then
			local rightLeg = char:FindFirstChild("Right Leg")
			if rightLeg then
				local mesh = rightLeg:FindFirstChild("KorbloxMesh")
				if mesh then
					pcall(function()
						mesh:Destroy()
					end)
				end
			end
			local korbloxLeg = char:FindFirstChild("KorbloxLeg")
			if korbloxLeg then
				pcall(function()
					korbloxLeg:Destroy()
				end)
			end
			for _, name in ipairs({ "RightUpperLeg", "RightLowerLeg", "RightFoot" }) do
				local part = char:FindFirstChild(name)
				if part and part:IsA("BasePart") then
					part.Transparency = 0
				end
			end
			local r6 = char:FindFirstChild("Right Leg")
			if r6 and r6:IsA("BasePart") then
				r6.Color = Color3.fromRGB(163, 162, 165)
			end
			return
		end
		if not humanoid then
			return
		end
		task.spawn(function()
			task.wait(0.1)
			if not korbloxEnabled or LP.Character ~= char or not char.Parent then
				return
			end
			local meshId, textureId = "rbxassetid://101851696", "rbxassetid://101851254"
			local dark = Color3.fromRGB(64, 64, 64)
			if humanoid.RigType == Enum.HumanoidRigType.R6 then
				local rightLeg = char:FindFirstChild("Right Leg")
				if not rightLeg or rightLeg:FindFirstChild("KorbloxMesh") then
					return
				end
				for _, child in ipairs(rightLeg:GetChildren()) do
					if child:IsA("SpecialMesh") or child:IsA("CharacterMesh") then
						pcall(function()
							child:Destroy()
						end)
					end
				end
				rightLeg.Color = dark
				table.insert(
					korbloxConnections,
					rightLeg:GetPropertyChangedSignal("Color"):Connect(function()
						if korbloxEnabled and rightLeg.Parent and rightLeg.Color ~= dark then
							rightLeg.Color = dark
						end
					end)
				)
				local mesh = Instance.new("SpecialMesh")
				mesh.Name = "KorbloxMesh"
				mesh.MeshType = Enum.MeshType.FileMesh
				mesh.MeshId = meshId
				mesh.TextureId = textureId
				mesh.Scale = Vector3.one
				mesh.Parent = rightLeg
			elseif humanoid.RigType == Enum.HumanoidRigType.R15 then
				local upper = char:FindFirstChild("RightUpperLeg")
				if not upper or char:FindFirstChild("KorbloxLeg") then
					return
				end
				upper.Transparency = 1
				local lower, foot = char:FindFirstChild("RightLowerLeg"), char:FindFirstChild("RightFoot")
				if lower then
					lower.Transparency = 1
				end
				if foot then
					foot.Transparency = 1
				end
				local leg = Instance.new("Part")
				leg.Name = "KorbloxLeg"
				leg.Size = Vector3.new(1, 2, 1)
				leg.Anchored = false
				leg.CanCollide = false
				leg.Massless = true
				leg.Color = dark
				leg.Parent = char
				local mesh = Instance.new("SpecialMesh")
				mesh.MeshType = Enum.MeshType.FileMesh
				mesh.MeshId = meshId
				mesh.TextureId = textureId
				mesh.Scale = Vector3.one
				mesh.Parent = leg
				local weld = Instance.new("Weld")
				weld.Part0 = upper
				weld.Part1 = leg
				weld.C0 = CFrame.new(0, -0.45, 0)
				weld.Parent = leg
			end
		end)
	end
	LP.CharacterAdded:Connect(function(char)
		task.wait(0.35)
		if headlessEnabled then
			pcall(setHeadless, true)
		end
		if korbloxEnabled then
			pcall(setKorblox, true)
		end
	end)
	mkSect(visualPage, "UI Layout")
	rhLockSetB = mkToggle(visualPage, "Lock UI", function(on)
		toggleLockUI(on)
		mobileButtonsLocked = on
	end)
	setLockUIVisual = function(v)
		if rhLockSetB then
			rhLockSetB(v)
		end
	end
	if uiLocked then
		setLockUIVisual(true)
	end
	setHideButtonsVisual = mkToggle(visualPage, "Hide Button", function(on)
		toggleHideButtons(on)
	end)
	if setHideButtonsVisual then
		setHideButtonsVisual(hideButtonsEnabled)
	end
	mkSect(visualPage, "Scale")
	do
		local row = mkRow(visualPage, 42)
		mkLabel(row, "UI Scale")
		uiScaleBox = mkBox(row, uiScaleValue, 50, 56, function(v)
			local n = _clamp(_floor(v + 0.5), 50, 150)
			uiScaleValue = n
			if mainUIScale then
				mainUIScale.Scale = n / 100
			end
			saveAllSettings()
		end)
	end
	do
		local row = mkRow(visualPage, 42)
		mkLabel(row, "Button Scale")
		rhButtonScaleBox = mkBox(row, _floor(floatingButtonScale * 100), 50, 56, function(v)
			local val = _clamp(v, 50, 200)
			floatingButtonScale = val / 100
			applyFloatingButtonScale()
			saveAllSettings()
		end)
		setSmallButtonsVisual = function()
			if rhButtonScaleBox then
				rhButtonScaleBox.Text = tostring(_floor(floatingButtonScale * 100 + 0.5))
			end
		end
	end
	do
		local row = mkRow(visualPage, 42)
		mkLabel(row, "Auto Steal Scale")
		stealBarScaleBox = mkBox(row, _floor((stealBarScale or 1) * 100), 50, 56, function(v)
			local val = _clamp(v, 40, 200)
			stealBarScale = val / 100
			if pbScale then
				pbScale.Scale = stealBarScale
			end
			saveAllSettings()
		end)
	end
	mkSect(visualPage, "Avatar & Skins")
	do
		local row = mkRow(visualPage, 42)
		mkLabel(row, "Anim Pack")
		local currentIndex = 1
		for i, entry in ipairs(ANIM_PACK_ORDER) do
			if entry[2] == currentAnimPack then
				currentIndex = i
				break
			end
		end
		local container = Instance.new("Frame", row)
		container.Size = UDim2.new(0, 148, 1, 0)
		container.Position = UDim2.new(1, -154, 0, 0)
		container.ClipsDescendants = true
		container.BackgroundTransparency = 1
		container.ZIndex = 8
		local leftBtn = Instance.new("TextButton", container)
		leftBtn.Size = UDim2.new(0, 28, 0, 26)
		leftBtn.Position = UDim2.new(0, 0, 0.5, -13)
		leftBtn.BackgroundColor3 = INP
		leftBtn.BackgroundTransparency = 0.7
		leftBtn.BorderSizePixel = 0
		leftBtn.Text = "<"
		leftBtn.TextColor3 = WHITE
		leftBtn.Font = Enum.Font.GothamBold
		leftBtn.TextSize = 13
		leftBtn.AutoButtonColor = false
		leftBtn.ZIndex = 9
		Instance.new("UICorner", leftBtn).CornerRadius = UDim.new(0, 6)
		animSelectorLabel = Instance.new("TextLabel", container)
		animSelectorLabel.Size = UDim2.new(0, 80, 0, 26)
		animSelectorLabel.Position = UDim2.new(0.5, -40, 0.5, -13)
		animSelectorLabel.BackgroundTransparency = 1
		animSelectorLabel.Text = ANIM_PACK_ORDER[currentIndex][2]
		animSelectorLabel.TextColor3 = WHITE
		animSelectorLabel.Font = Enum.Font.GothamBold
		animSelectorLabel.TextSize = 12
		animSelectorLabel.TextXAlignment = Enum.TextXAlignment.Center
		animSelectorLabel.ZIndex = 9
		local rightBtn = Instance.new("TextButton", container)
		rightBtn.Size = UDim2.new(0, 28, 0, 26)
		rightBtn.Position = UDim2.new(1, -28, 0.5, -13)
		rightBtn.BackgroundColor3 = INP
		rightBtn.BackgroundTransparency = 0.7
		rightBtn.BorderSizePixel = 0
		rightBtn.Text = ">"
		rightBtn.TextColor3 = WHITE
		rightBtn.Font = Enum.Font.GothamBold
		rightBtn.TextSize = 13
		rightBtn.AutoButtonColor = false
		rightBtn.ZIndex = 9
		Instance.new("UICorner", rightBtn).CornerRadius = UDim.new(0, 6)
		local function updateAnimSelector(direction)
			local idx = 1
			for i, entry in ipairs(ANIM_PACK_ORDER) do
				if entry[2] == currentAnimPack then
					idx = i
					break
				end
			end
			local newIdx = idx + direction
			if newIdx < 1 then
				newIdx = #ANIM_PACK_ORDER
			end
			if newIdx > #ANIM_PACK_ORDER then
				newIdx = 1
			end
			local packName = ANIM_PACK_ORDER[newIdx][2]
			if currentAnimPack == "Unwalk" and packName ~= "Unwalk" then
				pcall(stopUnwalk)
				unwalkEnabled = false
			end
			if packName == "Off" then
				stopAnimPack()
				currentAnimPack = "Off"
				if animSelectorLabel then
					animSelectorLabel.Text = "Off"
				end
			elseif packName == "Unwalk" then
				stopAnimPack()
				unwalkEnabled = true
				pcall(startUnwalk)
				currentAnimPack = "Unwalk"
				if animSelectorLabel then
					animSelectorLabel.Text = "Unwalk"
				end
			else
				startAnimPack(packName)
			end
			pcall(saveAllSettings, true)
		end
		leftBtn.Activated:Connect(function()
			updateAnimSelector(-1)
		end)
		rightBtn.Activated:Connect(function()
			updateAnimSelector(1)
		end)
	end
	do
		local row = mkRow(visualPage, 42)
		mkLabel(row, "Outfit")
		local container = Instance.new("Frame", row)
		container.Size = UDim2.new(0, 148, 1, 0)
		container.Position = UDim2.new(1, -154, 0, 0)
		container.ClipsDescendants = true
		container.BackgroundTransparency = 1
		container.ZIndex = 8
		local leftBtn = Instance.new("TextButton", container)
		leftBtn.Size = UDim2.new(0, 28, 0, 26)
		leftBtn.Position = UDim2.new(0, 0, 0.5, -13)
		leftBtn.BackgroundColor3 = INP
		leftBtn.BackgroundTransparency = 0.7
		leftBtn.BorderSizePixel = 0
		leftBtn.Text = "<"
		leftBtn.TextColor3 = WHITE
		leftBtn.Font = Enum.Font.GothamBold
		leftBtn.TextSize = 13
		leftBtn.AutoButtonColor = false
		leftBtn.ZIndex = 9
		Instance.new("UICorner", leftBtn).CornerRadius = UDim.new(0, 6)
		outfitSelectorLabel = Instance.new("TextLabel", container)
		outfitSelectorLabel.Size = UDim2.new(0, 80, 0, 26)
		outfitSelectorLabel.Position = UDim2.new(0.5, -40, 0.5, -13)
		outfitSelectorLabel.BackgroundTransparency = 1
		outfitSelectorLabel.Text = OUTFITS[currentOutfitIndex].label
		outfitSelectorLabel.TextColor3 = WHITE
		outfitSelectorLabel.Font = Enum.Font.GothamBold
		outfitSelectorLabel.TextSize = 12
		outfitSelectorLabel.TextXAlignment = Enum.TextXAlignment.Center
		outfitSelectorLabel.ZIndex = 9
		local rightBtn = Instance.new("TextButton", container)
		rightBtn.Size = UDim2.new(0, 28, 0, 26)
		rightBtn.Position = UDim2.new(1, -28, 0.5, -13)
		rightBtn.BackgroundColor3 = INP
		rightBtn.BackgroundTransparency = 0.7
		rightBtn.BorderSizePixel = 0
		rightBtn.Text = ">"
		rightBtn.TextColor3 = WHITE
		rightBtn.Font = Enum.Font.GothamBold
		rightBtn.TextSize = 13
		rightBtn.AutoButtonColor = false
		rightBtn.ZIndex = 9
		Instance.new("UICorner", rightBtn).CornerRadius = UDim.new(0, 6)
		local function updateOutfit(direction)
			pcall(VX7A.stop)
			local newIdx = currentOutfitIndex + direction
			if newIdx < 1 then
				newIdx = #OUTFITS
			end
			if newIdx > #OUTFITS then
				newIdx = 1
			end
			currentOutfitIndex = newIdx
			pcall(function()
				applyOutfitByIndex(currentOutfitIndex)
			end)
			if outfitSelectorLabel then
				outfitSelectorLabel.Text = OUTFITS[currentOutfitIndex].label
			end
			saveAllSettings()
		end
		leftBtn.Activated:Connect(function()
			updateOutfit(-1)
		end)
		rightBtn.Activated:Connect(function()
			updateOutfit(1)
		end)
	end
	do
		local row = mkRow(visualPage, 42)
		mkLabel(row, "Best Avatars")
		local container = Instance.new("Frame", row)
		container.Size = UDim2.new(0, 148, 1, 0)
		container.Position = UDim2.new(1, -154, 0, 0)
		container.ClipsDescendants = true
		container.BackgroundTransparency = 1
		container.ZIndex = 8
		local leftBtn = Instance.new("TextButton", container)
		leftBtn.Size = UDim2.new(0, 28, 0, 26)
		leftBtn.Position = UDim2.new(0, 0, 0.5, -13)
		leftBtn.BackgroundColor3 = INP
		leftBtn.BackgroundTransparency = 0.7
		leftBtn.BorderSizePixel = 0
		leftBtn.Text = "<"
		leftBtn.TextColor3 = WHITE
		leftBtn.Font = Enum.Font.GothamBold
		leftBtn.TextSize = 13
		leftBtn.AutoButtonColor = false
		leftBtn.ZIndex = 9
		Instance.new("UICorner", leftBtn).CornerRadius = UDim.new(0, 6)
		VX7A.label = Instance.new("TextLabel", container)
		VX7A.label.Size = UDim2.new(0, 80, 0, 26)
		VX7A.label.Position = UDim2.new(0.5, -40, 0.5, -13)
		VX7A.label.BackgroundTransparency = 1
		VX7A.label.Text = VX7A.labels[VX7A.index + 1] or "OFF"
		VX7A.label.TextColor3 = WHITE
		VX7A.label.Font = Enum.Font.GothamBold
		VX7A.label.TextSize = 12
		VX7A.label.TextXAlignment = Enum.TextXAlignment.Center
		VX7A.label.ZIndex = 9
		local rightBtn = Instance.new("TextButton", container)
		rightBtn.Size = UDim2.new(0, 28, 0, 26)
		rightBtn.Position = UDim2.new(1, -28, 0.5, -13)
		rightBtn.BackgroundColor3 = INP
		rightBtn.BackgroundTransparency = 0.7
		rightBtn.BorderSizePixel = 0
		rightBtn.Text = ">"
		rightBtn.TextColor3 = WHITE
		rightBtn.Font = Enum.Font.GothamBold
		rightBtn.TextSize = 13
		rightBtn.AutoButtonColor = false
		rightBtn.ZIndex = 9
		Instance.new("UICorner", rightBtn).CornerRadius = UDim.new(0, 6)
		local function stepVX7Avatar(direction)
			local pos = VX7A.index + 1 + direction
			if pos < 1 then
				pos = #VX7A.labels
			end
			if pos > #VX7A.labels then
				pos = 1
			end
			VX7A.apply(pos - 1)
			task.defer(function()
				pcall(saveAllSettings)
			end)
		end
		leftBtn.Activated:Connect(function()
			stepVX7Avatar(-1)
		end)
		rightBtn.Activated:Connect(function()
			stepVX7Avatar(1)
		end)
	end
	do
		local CURSED_BAT_SKINS = {
			"NONE",
			"KATANA",
			"SCYTHE",
			"BAN HAMMER",
			"ILLUMINA",
			"DARKHEART",
			"GHOSTWALKER",
			"RENEGADE",
			"VOID",
			"CYBER",
			"GOLDEN",
			"NEON RIDER",
		}
		_G.CursedBatSkinName = _G.CursedBatSkinName or "NONE"
		local row = mkRow(visualPage, 42)
		mkLabel(row, "Bat Skin")
		local container = Instance.new("Frame", row)
		container.Size = UDim2.new(0, 148, 1, 0)
		container.Position = UDim2.new(1, -154, 0, 0)
		container.ClipsDescendants = true
		container.BackgroundTransparency = 1
		container.ZIndex = 8
		local leftBtn = Instance.new("TextButton", container)
		leftBtn.Size = UDim2.new(0, 28, 0, 26)
		leftBtn.Position = UDim2.new(0, 0, 0.5, -13)
		leftBtn.BackgroundColor3 = INP
		leftBtn.BackgroundTransparency = 0.7
		leftBtn.BorderSizePixel = 0
		leftBtn.Text = "<"
		leftBtn.TextColor3 = WHITE
		leftBtn.Font = Enum.Font.GothamBold
		leftBtn.TextSize = 13
		leftBtn.AutoButtonColor = false
		leftBtn.ZIndex = 9
		Instance.new("UICorner", leftBtn).CornerRadius = UDim.new(0, 6)
		local batSkinLabel = Instance.new("TextLabel", container)
		batSkinLabel.Size = UDim2.new(0, 80, 0, 26)
		batSkinLabel.Position = UDim2.new(0.5, -40, 0.5, -13)
		batSkinLabel.BackgroundTransparency = 1
		batSkinLabel.Text = tostring(_G.CursedBatSkinName or "NONE")
		batSkinLabel.TextColor3 = WHITE
		batSkinLabel.Font = Enum.Font.GothamBold
		batSkinLabel.TextSize = 11
		batSkinLabel.TextXAlignment = Enum.TextXAlignment.Center
		batSkinLabel.ZIndex = 9
		local rightBtn = Instance.new("TextButton", container)
		rightBtn.Size = UDim2.new(0, 28, 0, 26)
		rightBtn.Position = UDim2.new(1, -28, 0.5, -13)
		rightBtn.BackgroundColor3 = INP
		rightBtn.BackgroundTransparency = 0.7
		rightBtn.BorderSizePixel = 0
		rightBtn.Text = ">"
		rightBtn.TextColor3 = WHITE
		rightBtn.Font = Enum.Font.GothamBold
		rightBtn.TextSize = 13
		rightBtn.AutoButtonColor = false
		rightBtn.ZIndex = 9
		Instance.new("UICorner", rightBtn).CornerRadius = UDim.new(0, 6)
		local function stepCursedBatSkin(direction)
			local cur = _G.CursedBatSkinName or "NONE"
			local idx = 1
			for i, n in ipairs(CURSED_BAT_SKINS) do
				if n == cur then
					idx = i
					break
				end
			end
			local newIdx = idx + direction
			if newIdx < 1 then
				newIdx = #CURSED_BAT_SKINS
			end
			if newIdx > #CURSED_BAT_SKINS then
				newIdx = 1
			end
			local name = CURSED_BAT_SKINS[newIdx]
			_G.CursedBatSkinName = name
			batSkinLabel.Text = name
			if _G.CursedBatKatana and _G.CursedBatKatana.ApplySkin then
				pcall(function()
					_G.CursedBatKatana.State.Skin = name
					_G.CursedBatKatana.State.LastAppliedSkin = nil
					_G.CursedBatKatana.ApplySkin(name)
				end)
			end
			task.defer(function()
				pcall(saveAllSettings)
			end)
		end
		leftBtn.Activated:Connect(function()
			stepCursedBatSkin(-1)
		end)
		rightBtn.Activated:Connect(function()
			stepCursedBatSkin(1)
		end)
		_G.CursedBatSkinRefreshUI = function()
			if batSkinLabel then
				batSkinLabel.Text = tostring(_G.CursedBatSkinName or "NONE")
			end
		end
	end
	mkSect(visualPage, "Headless & Korblox")
	local setHeadlessVisual = mkToggle(visualPage, "Headless", function(on)
		_G.__ZeyHubbHeadlessEnabled = on == true
		setHeadless(on)
		saveAllSettings()
	end)
	_G.__ZeyHubbHeadlessSetVisual = setHeadlessVisual
	_G.__ZeyHubbHeadlessApply = setHeadless
	local setKorbloxVisual = mkToggle(visualPage, "Korblox", function(on)
		_G.__ZeyHubbKorbloxEnabled = on == true
		setKorblox(on)
		saveAllSettings()
	end)
	_G.__ZeyHubbKorbloxSetVisual = setKorbloxVisual
	_G.__ZeyHubbKorbloxApply = setKorblox
	mkSect(visualPage, "Graphics")
	setVividVisual = mkToggle(visualPage, "Vivid Graphics", function(on)
		toggleVividGraphics(on)
		if setVividVisual then
			setVividVisual(on)
		end
	end)
	if setVividVisual then
		setVividVisual(vividGraphicsEnabled)
	end
	local _climateNeonEffects = {}
	local _climateNeonEnabled = false
	local _climateNeonOld = nil
	local function setClimateNeon(on)
		on = on == true
		if on == _climateNeonEnabled then
			return
		end
		_climateNeonEnabled = on
		local terrain = workspace:FindFirstChildOfClass("Terrain")
		if on then
			_climateNeonOld = {
				ClockTime = Lighting.ClockTime,
				Brightness = Lighting.Brightness,
				Ambient = Lighting.Ambient,
				OutdoorAmbient = Lighting.OutdoorAmbient,
				FogColor = Lighting.FogColor,
				FogStart = Lighting.FogStart,
				FogEnd = Lighting.FogEnd,
				GlobalShadows = Lighting.GlobalShadows,
			}
			Lighting.ClockTime = 21.3
			Lighting.Brightness = 2.1
			Lighting.Ambient = Color3.fromRGB(75, 95, 165)
			Lighting.OutdoorAmbient = Color3.fromRGB(65, 85, 155)
			Lighting.FogColor = Color3.fromRGB(35, 45, 115)
			Lighting.FogStart = 0
			Lighting.FogEnd = 1200
			Lighting.GlobalShadows = true
			local sky = Instance.new("Sky")
			sky.Name = "ZeyHubbClimateNeonSky"
			sky:SetAttribute("_ZeyHubbClimateNeon", true)
			sky.SkyboxBk = "rbxasset://sky/sky512_bk.tex"
			sky.SkyboxDn = "rbxasset://sky/sky512_dn.tex"
			sky.SkyboxFt = "rbxasset://sky/sky512_ft.tex"
			sky.SkyboxLf = "rbxasset://sky/sky512_lf.tex"
			sky.SkyboxRt = "rbxasset://sky/sky512_rt.tex"
			sky.SkyboxUp = "rbxasset://sky/sky512_up.tex"
			sky.StarCount = 3000
			sky.Parent = Lighting
			table.insert(_climateNeonEffects, sky)
			local atm = Instance.new("Atmosphere")
			atm.Name = "ZeyHubbClimateNeonAtmosphere"
			atm:SetAttribute("_ZeyHubbClimateNeon", true)
			atm.Density = 0.38
			atm.Offset = 0.18
			atm.Color = Color3.fromRGB(95, 125, 255)
			atm.Decay = Color3.fromRGB(35, 15, 105)
			atm.Glare = 1.1
			atm.Haze = 2.4
			atm.Parent = Lighting
			table.insert(_climateNeonEffects, atm)
			local cc = Instance.new("ColorCorrectionEffect")
			cc.Name = "ZeyHubbClimateNeonColor"
			cc:SetAttribute("_ZeyHubbClimateNeon", true)
			cc.Saturation = 0.25
			cc.Contrast = 0.22
			cc.Brightness = 0.02
			cc.TintColor = Color3.fromRGB(175, 195, 255)
			cc.Parent = Lighting
			table.insert(_climateNeonEffects, cc)
			local bloom = Instance.new("BloomEffect")
			bloom.Name = "ZeyHubbClimateNeonBloom"
			bloom:SetAttribute("_ZeyHubbClimateNeon", true)
			bloom.Intensity = 0.7
			bloom.Size = 32
			bloom.Threshold = 1
			bloom.Parent = Lighting
			table.insert(_climateNeonEffects, bloom)
			if terrain then
				local clouds = Instance.new("Clouds")
				clouds.Name = "ZeyHubbClimateNeonClouds"
				clouds:SetAttribute("_ZeyHubbClimateNeon", true)
				clouds.Cover = 0.55
				clouds.Density = 0.65
				clouds.Color = Color3.fromRGB(105, 115, 210)
				clouds.Parent = terrain
				table.insert(_climateNeonEffects, clouds)
			end
		else
			for _, effect in ipairs(_climateNeonEffects) do
				pcall(function()
					effect:Destroy()
				end)
			end
			_climateNeonEffects = {}
			if _climateNeonOld then
				Lighting.ClockTime = _climateNeonOld.ClockTime
				Lighting.Brightness = _climateNeonOld.Brightness
				Lighting.Ambient = _climateNeonOld.Ambient
				Lighting.OutdoorAmbient = _climateNeonOld.OutdoorAmbient
				Lighting.FogColor = _climateNeonOld.FogColor
				Lighting.FogStart = _climateNeonOld.FogStart
				Lighting.FogEnd = _climateNeonOld.FogEnd
				Lighting.GlobalShadows = _climateNeonOld.GlobalShadows
			end
			_climateNeonOld = nil
		end
	end
	local setClimateNeonVisual = mkToggle(visualPage, "Climate Neon", function(on)
		setClimateNeon(on)
	end)
	setClimateNeon(true)
	if setClimateNeonVisual then
		setClimateNeonVisual(true)
	end
	do
		local row = mkRow(visualPage, 42)
		mkLabel(row, "Stretch Rez")
		local stretchPill, stretchDot = mkPill(row, 48)
		local stretchOn = false
		local function setStretch(s)
			stretchOn = s
			animPill(stretchPill, stretchDot, s)
			if s then
				enableStretch()
			else
				disableStretch()
			end
			stretchEnabled = s
		end
		local stretchClk = Instance.new("TextButton", stretchPill)
		stretchClk.Size = UDim2.new(1, 0, 1, 0)
		stretchClk.BackgroundTransparency = 1
		stretchClk.Text = ""
		stretchClk.AutoButtonColor = false
		stretchClk.ZIndex = 10
		stretchClk.Activated:Connect(function()
			setStretch(not stretchOn)
		end)
		_G.stretchToggleSetter = setStretch
	end
	setAntiLagVisual = mkToggle(visualPage, "Anti Lag", function(on)
		if on then
			enableAntiLag()
		else
			disableAntiLag()
		end
		antiLagEnabled = on == true
		pcall(saveAllSettings, true)
	end)
	mkSect(visualPage, "Theme Panel")
	do
		local function cycleTheme(dir)
			local idx = 1
			for i, k in ipairs(THEME_KEYS) do
				if k == currentThemeKey then
					idx = i
					break
				end
			end
			idx = ((idx - 1 + dir) % #THEME_KEYS) + 1
			currentThemeKey = THEME_KEYS[idx]
			backgroundIndex = 1
			local map = { azure = "Azure", purple = "Purple", green = "Green" }
			local cn = map[currentThemeKey] or "Azure"
			local accent = THEME_ACCENTS[currentThemeKey] or COLOR_THEMES[cn]
			if cn and COLOR_THEMES[cn] then
				currentColorTheme = cn
			end
			selectedColor = accent or COLOR_THEMES[cn] or COLOR_THEMES["Azure"]
			_lastThemeColor = nil
			_lastThemeUpdate = 0
			pcall(updateAllUIThemeColors, selectedColor)
			pcall(applyBackgroundMode)
			if themeKeySelectorLabel then
				themeKeySelectorLabel.Text = THEME_LABELS[currentThemeKey] or currentThemeKey
				themeKeySelectorLabel.TextColor3 = selectedColor
			end
			pcall(saveAllSettings, true)
		end
		local function cycleBg(dir)
			local list = getThemeBackgroundList()
			if #list == 0 then
				return
			end
			backgroundIndex = ((backgroundIndex - 1 + dir) % #list) + 1
			showMenuBackground = true
			pcall(applyBackgroundMode)
			if backgroundSelectorLabel then
				backgroundSelectorLabel.Text = "BG " .. tostring(backgroundIndex) .. "/" .. tostring(#list)
			end
			pcall(saveAllSettings, true)
		end
		local row = mkRow(visualPage, 42)
		mkLabel(row, "Theme Color")
		local container = Instance.new("Frame", row)
		container.Size = UDim2.new(0, 148, 1, 0)
		container.Position = UDim2.new(1, -154, 0, 0)
		container.ClipsDescendants = true
		container.BackgroundTransparency = 1
		container.ZIndex = 8
		local leftBtn = Instance.new("TextButton", container)
		leftBtn.Size = UDim2.new(0, 28, 0, 26)
		leftBtn.Position = UDim2.new(0, 0, 0.5, -13)
		leftBtn.BackgroundColor3 = INP
		leftBtn.BackgroundTransparency = 0.7
		leftBtn.BorderSizePixel = 0
		leftBtn.Text = "<"
		leftBtn.TextColor3 = WHITE
		leftBtn.Font = Enum.Font.GothamBold
		leftBtn.TextSize = 13
		leftBtn.AutoButtonColor = false
		leftBtn.ZIndex = 9
		Instance.new("UICorner", leftBtn).CornerRadius = UDim.new(0, 6)
		themeKeySelectorLabel = Instance.new("TextLabel", container)
		themeKeySelectorLabel.Size = UDim2.new(0, 96, 0, 26)
		themeKeySelectorLabel.Position = UDim2.new(0.5, -48, 0.5, -13)
		themeKeySelectorLabel.BackgroundTransparency = 1
		themeKeySelectorLabel.Text = THEME_LABELS[currentThemeKey] or "AZURE"
		themeKeySelectorLabel.TextColor3 = WHITE
		themeKeySelectorLabel.Font = Enum.Font.GothamBold
		themeKeySelectorLabel.TextSize = 11
		themeKeySelectorLabel.TextXAlignment = Enum.TextXAlignment.Center
		themeKeySelectorLabel.ZIndex = 9
		local rightBtn = Instance.new("TextButton", container)
		rightBtn.Size = UDim2.new(0, 28, 0, 26)
		rightBtn.Position = UDim2.new(1, -28, 0.5, -13)
		rightBtn.BackgroundColor3 = INP
		rightBtn.BackgroundTransparency = 0.7
		rightBtn.BorderSizePixel = 0
		rightBtn.Text = ">"
		rightBtn.TextColor3 = WHITE
		rightBtn.Font = Enum.Font.GothamBold
		rightBtn.TextSize = 13
		rightBtn.AutoButtonColor = false
		rightBtn.ZIndex = 9
		Instance.new("UICorner", rightBtn).CornerRadius = UDim.new(0, 6)
		leftBtn.MouseButton1Click:Connect(function()
			cycleTheme(-1)
		end)
		rightBtn.MouseButton1Click:Connect(function()
			cycleTheme(1)
		end)
		local row2 = mkRow(visualPage, 42)
		mkLabel(row2, "Background")
		local container2 = Instance.new("Frame", row2)
		container2.Size = UDim2.new(0, 148, 1, 0)
		container2.Position = UDim2.new(1, -154, 0, 0)
		container2.ClipsDescendants = true
		container2.BackgroundTransparency = 1
		container2.ZIndex = 8
		local leftBtn2 = Instance.new("TextButton", container2)
		leftBtn2.Size = UDim2.new(0, 28, 0, 26)
		leftBtn2.Position = UDim2.new(0, 0, 0.5, -13)
		leftBtn2.BackgroundColor3 = INP
		leftBtn2.BackgroundTransparency = 0.7
		leftBtn2.BorderSizePixel = 0
		leftBtn2.Text = "<"
		leftBtn2.TextColor3 = WHITE
		leftBtn2.Font = Enum.Font.GothamBold
		leftBtn2.TextSize = 13
		leftBtn2.AutoButtonColor = false
		leftBtn2.ZIndex = 9
		Instance.new("UICorner", leftBtn2).CornerRadius = UDim.new(0, 6)
		backgroundSelectorLabel = Instance.new("TextLabel", container2)
		backgroundSelectorLabel.Size = UDim2.new(0, 96, 0, 26)
		backgroundSelectorLabel.Position = UDim2.new(0.5, -48, 0.5, -13)
		backgroundSelectorLabel.BackgroundTransparency = 1
		backgroundSelectorLabel.Text = "BG 1"
		backgroundSelectorLabel.TextColor3 = WHITE
		backgroundSelectorLabel.Font = Enum.Font.GothamBold
		backgroundSelectorLabel.TextSize = 11
		backgroundSelectorLabel.TextXAlignment = Enum.TextXAlignment.Center
		backgroundSelectorLabel.ZIndex = 9
		local rightBtn2 = Instance.new("TextButton", container2)
		rightBtn2.Size = UDim2.new(0, 28, 0, 26)
		rightBtn2.Position = UDim2.new(1, -28, 0.5, -13)
		rightBtn2.BackgroundColor3 = INP
		rightBtn2.BackgroundTransparency = 0.7
		rightBtn2.BorderSizePixel = 0
		rightBtn2.Text = ">"
		rightBtn2.TextColor3 = WHITE
		rightBtn2.Font = Enum.Font.GothamBold
		rightBtn2.TextSize = 13
		rightBtn2.AutoButtonColor = false
		rightBtn2.ZIndex = 9
		Instance.new("UICorner", rightBtn2).CornerRadius = UDim.new(0, 6)
		leftBtn2.MouseButton1Click:Connect(function()
			cycleBg(-1)
		end)
		rightBtn2.MouseButton1Click:Connect(function()
			cycleBg(1)
		end)
		local showBgSetVisual = mkToggle(visualPage, "Show Background", function(on)
			showMenuBackground = on == true
			applyBackgroundMode()
			pcall(saveAllSettings, true)
		end)
		if showBgSetVisual then
			showBgSetVisual(showMenuBackground ~= false)
		end
		_G.__ZeyHubbShowBgSetVisual = showBgSetVisual
		_lastThemeColor = nil
		_lastThemeUpdate = 0
		if not currentThemeKey or not THEME_BG_PACKS[currentThemeKey] then
			currentThemeKey = "green"
		end
		if currentThemeKey == "azure" and not _G.__ZeyHubbThemeLoaded then
			currentThemeKey = "green"
		end
		local map = { azure = "Azure", purple = "Purple", green = "Green" }
		local cn = map[currentThemeKey] or "Green"
		currentColorTheme = cn
		local accent = THEME_ACCENTS[currentThemeKey]
			or COLOR_THEMES[cn]
			or selectedColor
			or Color3.fromRGB(70, 210, 110)
		selectedColor = accent
		pcall(updateAllUIThemeColors, accent)
		pcall(applyBackgroundMode)
		if themeKeySelectorLabel then
			themeKeySelectorLabel.Text = THEME_LABELS[currentThemeKey] or "GREEN"
		end
	end
	mkSect(visualPage, "Sky System")
	do
		local row = mkRow(visualPage, 42)
		mkLabel(row, "Sky Theme")
		local container = Instance.new("Frame", row)
		container.Size = UDim2.new(0, 148, 1, 0)
		container.Position = UDim2.new(1, -154, 0, 0)
		container.ClipsDescendants = true
		container.BackgroundTransparency = 1
		container.ZIndex = 8
		local leftBtn = Instance.new("TextButton", container)
		leftBtn.Size = UDim2.new(0, 28, 0, 26)
		leftBtn.Position = UDim2.new(0, 0, 0.5, -13)
		leftBtn.BackgroundColor3 = INP
		leftBtn.BackgroundTransparency = 0.7
		leftBtn.BorderSizePixel = 0
		leftBtn.Text = "<"
		leftBtn.TextColor3 = WHITE
		leftBtn.Font = Enum.Font.GothamBold
		leftBtn.TextSize = 13
		leftBtn.AutoButtonColor = false
		leftBtn.ZIndex = 9
		Instance.new("UICorner", leftBtn).CornerRadius = UDim.new(0, 6)
		skySelectorLabel = Instance.new("TextLabel", container)
		skySelectorLabel.Size = UDim2.new(0, 96, 0, 26)
		skySelectorLabel.Position = UDim2.new(0.5, -48, 0.5, -13)
		skySelectorLabel.BackgroundTransparency = 1
		skySelectorLabel.Text = skyTheme
		skySelectorLabel.TextColor3 = WHITE
		skySelectorLabel.Font = Enum.Font.GothamBold
		skySelectorLabel.TextSize = 11
		skySelectorLabel.TextXAlignment = Enum.TextXAlignment.Center
		skySelectorLabel.ZIndex = 9
		local rightBtn = Instance.new("TextButton", container)
		rightBtn.Size = UDim2.new(0, 28, 0, 26)
		rightBtn.Position = UDim2.new(1, -28, 0.5, -13)
		rightBtn.BackgroundColor3 = INP
		rightBtn.BackgroundTransparency = 0.7
		rightBtn.BorderSizePixel = 0
		rightBtn.Text = ">"
		rightBtn.TextColor3 = WHITE
		rightBtn.Font = Enum.Font.GothamBold
		rightBtn.TextSize = 13
		rightBtn.AutoButtonColor = false
		rightBtn.ZIndex = 9
		Instance.new("UICorner", rightBtn).CornerRadius = UDim.new(0, 6)
		local function updateSkySelector(direction)
			local idx = 1
			for i, name in ipairs(SKY_PRESETS_LIST) do
				if name == skyTheme then
					idx = i
					break
				end
			end
			local newIdx = idx + direction
			if newIdx < 1 then
				newIdx = #SKY_PRESETS_LIST
			end
			if newIdx > #SKY_PRESETS_LIST then
				newIdx = 1
			end
			local name = SKY_PRESETS_LIST[newIdx]
			skyTheme = name
			pcall(applyCustomSky, name)
			if skySelectorLabel then
				skySelectorLabel.Text = name
			end
			pcall(saveAllSettings, true)
		end
		leftBtn.Activated:Connect(function()
			updateSkySelector(-1)
		end)
		rightBtn.Activated:Connect(function()
			updateSkySelector(1)
		end)
	end
	mkSect(visualPage, "Effects")
	_G.__ZeyHubbTronTrailSetVisual = mkToggle(visualPage, "Tron Trail", function(on)
		if _G.__ZeyHubbSetTronTrail then
			_G.__ZeyHubbSetTronTrail(on)
		end
		pcall(saveAllSettings, true)
	end)
	mkSect(visualPage, "ESP & Overlays")
	setESPVIsual = mkToggle(visualPage, "Player ESP", function(on)
		toggleESP(on)
	end)
	setESPLineVisual = mkToggle(visualPage, "ESP Line", function(on)
		if on then
			startESPLine()
		else
			stopESPLine()
		end
	end)
	do
		mkSect(visualPage, "Ragdoll Timer")
		local setRagdollTimerVisual = mkToggle(visualPage, "Ragdoll Timer", function(on)
			if _G.__ZeyHubbRagdollTimerSet then
				_G.__ZeyHubbRagdollTimerSet(on)
			end
			pcall(saveAllSettings, true)
		end)
		_G.__ZeyHubbRagdollTimerVisualSet = setRagdollTimerVisual
	end
	do
		if _G.RHBrainrotTransparency then
			pcall(_G.RHBrainrotTransparency.SetHeld, false)
			pcall(_G.RHBrainrotTransparency.SetBase, false)
		end
	end
	pbFrame = Instance.new("Frame", gui)
	pbFrame.Name = "ZeyHubbAutoStealHud"
	local BAR_W, BAR_H = 300, 34
	pbFrame.Size = UDim2.new(0, BAR_W, 0, BAR_H)
	pbFrame.Position = UDim2.new(0.5, -BAR_W / 2, 0, 68)
	pbFrame.BackgroundColor3 = Color3.fromRGB(236, 238, 244)
	pbFrame.BackgroundTransparency = 0
	pbFrame.BorderSizePixel = 0
	pbFrame.Active = true
	pbFrame.Visible = false
	pbFrame.ZIndex = 500
	pbFrame.ClipsDescendants = true
	Instance.new("UICorner", pbFrame).CornerRadius = UDim.new(1, 0)
	pbScale = Instance.new("UIScale", pbFrame)
	pbScale.Scale = stealBarScale or 1
	local pbStroke = Instance.new("UIStroke", pbFrame)
	pbStroke.Name = "OuterStroke"
	pbStroke.Color = Color3.fromRGB(101, 204, 251)
	pbStroke.Thickness = 1.8
	pbStroke.Transparency = 0.12
	task.spawn(function()
		local up = true
		while pbFrame and pbFrame.Parent and pbStroke and pbStroke.Parent do
			local goalT = up and 0.05 or 0.28
			local goalC = up and Color3.fromRGB(145, 210, 255) or Color3.fromRGB(55, 145, 245)
			local tw = TS:Create(
				pbStroke,
				TweenInfo.new(0.85, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
				{ Transparency = goalT, Color = goalC }
			)
			tw:Play()
			tw.Completed:Wait()
			up = not up
		end
	end)
	local stealTrack = Instance.new("Frame", pbFrame)
	stealTrack.Name = "StealProgressTrack"
	stealTrack.Size = UDim2.new(1, -118, 1, -8)
	stealTrack.Position = UDim2.new(0, 4, 0, 4)
	stealTrack.BackgroundColor3 = Color3.fromRGB(210, 214, 222)
	stealTrack.BackgroundTransparency = 0
	stealTrack.BorderSizePixel = 0
	stealTrack.ClipsDescendants = true
	stealTrack.ZIndex = 501
	Instance.new("UICorner", stealTrack).CornerRadius = UDim.new(1, 0)
	local trackStroke = Instance.new("UIStroke", stealTrack)
	trackStroke.Color = Color3.fromRGB(160, 165, 175)
	trackStroke.Thickness = 1
	trackStroke.Transparency = 0.3
	progressFill = Instance.new("Frame", stealTrack)
	progressFill.Name = "StealProgressFill"
	progressFill.Size = UDim2.new(0, 0, 1, 0)
	progressFill.Position = UDim2.new(0, 0, 0, 0)
	progressFill.BackgroundColor3 = Color3.fromRGB(45, 48, 56)
	progressFill.BorderSizePixel = 0
	progressFill.ZIndex = 502
	progressFill.ClipsDescendants = true
	Instance.new("UICorner", progressFill).CornerRadius = UDim.new(1, 0)
	local fillGrad = Instance.new("UIGradient", progressFill)
	fillGrad.Name = "FillGrad"
	fillGrad.Rotation = 0
	fillGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromRGB(70, 74, 82)),
		ColorSequenceKeypoint.new(0.35, Color3.fromRGB(55, 58, 66)),
		ColorSequenceKeypoint.new(0.70, Color3.fromRGB(95, 100, 110)),
		ColorSequenceKeypoint.new(1.00, Color3.fromRGB(150, 155, 165)),
	})
	local shimmer = Instance.new("Frame", progressFill)
	shimmer.Name = "Shimmer"
	shimmer.Size = UDim2.new(0, 42, 1, 0)
	shimmer.Position = UDim2.new(-0.4, 0, 0, 0)
	shimmer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	shimmer.BackgroundTransparency = 0.5
	shimmer.BorderSizePixel = 0
	shimmer.ZIndex = 504
	local shGrad = Instance.new("UIGradient", shimmer)
	shGrad.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0.00, 1),
		NumberSequenceKeypoint.new(0.35, 0.2),
		NumberSequenceKeypoint.new(0.65, 0.2),
		NumberSequenceKeypoint.new(1.00, 1),
	})
	task.spawn(function()
		while shimmer and shimmer.Parent do
			shimmer.Position = UDim2.new(-0.5, 0, 0, 0)
			local tw =
				TS:Create(shimmer, TweenInfo.new(0.8, Enum.EasingStyle.Linear), { Position = UDim2.new(1.4, 0, 0, 0) })
			tw:Play()
			tw.Completed:Wait()
			task.wait(0.1)
		end
	end)
	_G._rivalHubStealSlide = progressFill
	progressPct = Instance.new("TextLabel", pbFrame)
	progressPct.Name = "StealProgressPercent"
	progressPct.Size = UDim2.new(1, -118, 1, 0)
	progressPct.Position = UDim2.new(0, 4, 0, 0)
	progressPct.BackgroundTransparency = 1
	progressPct.Text = "AUTO STEAL 0%"
	progressPct.TextColor3 = Color3.fromRGB(25, 25, 30)
	progressPct.Font = Enum.Font.GothamBlack
	progressPct.TextSize = 12
	progressPct.TextXAlignment = Enum.TextXAlignment.Center
	progressPct.TextYAlignment = Enum.TextYAlignment.Center
	progressPct.ZIndex = 510
	infoLabel = Instance.new("TextLabel", pbFrame)
	infoLabel.Name = "PerformanceStats"
	infoLabel.Size = UDim2.new(0, 108, 1, 0)
	infoLabel.Position = UDim2.new(1, -112, 0, 0)
	infoLabel.BackgroundTransparency = 1
	infoLabel.Text = "0 fps  0 ping"
	infoLabel.TextColor3 = Color3.fromRGB(30, 30, 35)
	infoLabel.Font = Enum.Font.GothamBold
	infoLabel.TextSize = 11
	infoLabel.TextXAlignment = Enum.TextXAlignment.Center
	infoLabel.TextYAlignment = Enum.TextYAlignment.Center
	infoLabel.ZIndex = 510
	local stealAvatar = Instance.new("Frame", pbFrame)
	stealAvatar.Name = "StealAvatar"
	stealAvatar.Visible = false
	stealAvatar.Size = UDim2.new(0, 0, 0, 0)
	local hudTitle = Instance.new("TextLabel", pbFrame)
	hudTitle.Name = "AutoStealTitle"
	hudTitle.Visible = false
	hudTitle.Size = UDim2.new(0, 0, 0, 0)
	hudTitle.BackgroundTransparency = 1
	hudTitle.Text = ""
	progressStatus = Instance.new("TextLabel", pbFrame)
	progressStatus.Name = "StealProgressStatus"
	progressStatus.Visible = false
	progressStatus.Size = UDim2.new(0, 0, 0, 0)
	progressStatus.BackgroundTransparency = 1
	progressStatus.Text = ""
	local speedLine = Instance.new("TextLabel", pbFrame)
	speedLine.Name = "SpeedLabel"
	speedLine.Visible = false
	speedLine.Size = UDim2.new(0, 0, 0, 0)
	speedLine.BackgroundTransparency = 1
	speedLine.Text = ""
	task.spawn(function()
		local statsService = game:GetService("Stats")
		local frames, last = 0, os.clock()
		local conn = RunService.RenderStepped:Connect(function()
			frames = frames + 1
		end)
		while pbFrame and pbFrame.Parent do
			task.wait(0.45)
			local now = os.clock()
			local elapsed = now - last
			local fps = elapsed > 0 and math.floor(frames / elapsed + 0.5) or 0
			frames = 0
			last = now
			local pingTxt = "0"
			local ok, ping = pcall(function()
				return statsService.Network.ServerStatsItem["Data Ping"]:GetValue()
			end)
			if ok and type(ping) == "number" then
				pingTxt = tostring(math.max(0, math.floor(ping + 0.5)))
			end
			if infoLabel and infoLabel.Parent then
				infoLabel.Text = tostring(fps) .. " fps  " .. pingTxt .. " ping"
			end
		end
		if conn then
			conn:Disconnect()
		end
	end)
	updateStealProgress(0, "READY")
	function applyStealBarStyle(style)
		stealBarStyle = "PHOTO"
		if not pbFrame or not pbFrame.Parent then
			return
		end
		for _, name in ipairs({ "WaterHubTitle", "HudHeaderDivider", "StealRadDuration", "StatsSeparator" }) do
			local o = pbFrame:FindFirstChild(name)
			if o then
				o:Destroy()
			end
		end
		local avatar = pbFrame:FindFirstChild("StealAvatar")
		if avatar then
			avatar.Visible = false
		end
		local status = pbFrame:FindFirstChild("StealProgressStatus")
		if status then
			status.Visible = false
		end
		local autoTitle = pbFrame:FindFirstChild("AutoStealTitle")
		if autoTitle then
			autoTitle.Visible = false
		end
		local track = pbFrame:FindFirstChild("StealProgressTrack")
		if track then
			for _, child in ipairs(track:GetChildren()) do
				if child.Name:match("^HudSegment") or child.Name == "StealProgressMarker" then
					child:Destroy()
				end
			end
		end
		if pbScale then
			pbScale.Scale = stealBarScale or 1
		end
	end
	_G.__ZeyHubbApplyStealBarStyle = applyStealBarStyle
	task.defer(function()
		pcall(applyStealBarStyle, stealBarStyle)
	end)
	task.spawn(function()
		local up = true
		while pbFrame and pbFrame.Parent and pbStroke and pbStroke.Parent do
			local goal = up and 0.02 or 0.22
			local tw = TS:Create(
				pbStroke,
				TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
				{ Transparency = goal }
			)
			tw:Play()
			tw.Completed:Wait()
			up = not up
		end
	end)
	task.spawn(function()
		local frames, fps, last = 0, 60, _tick()
		local fpsConn = RunService.RenderStepped:Connect(function()
			frames = frames + 1
		end)
		while pbFrame and pbFrame.Parent do
			local now = _tick()
			local elapsed = now - last
			if elapsed > 0 then
				fps = _floor(frames / elapsed + 0.5)
			end
			frames, last = 0, now
			local ms = 0
			pcall(function()
				local p = LP:GetNetworkPing()
				if type(p) == "number" and p >= 0 then
					ms = _floor(p * 1000 + 0.5)
				end
			end)
			if infoLabel and infoLabel.Parent then
				infoLabel.Text = string.format("%d fps  %d ping", fps, ms)
			end
			task.wait(0.5)
		end
		if fpsConn then
			fpsConn:Disconnect()
		end
	end)
	drag(pbFrame)
	pcall(function()
		if main then
			drag(main, 72)
		end
	end)
end
do
	local BAV2_ANG = "_GB_AngV"
	local BAV2_ATT = "_GB_Att"
	local BAV2_CLEAN = {
		"LockBAV",
		"LockAngVel",
		"LockBodyAtt",
		"BatLock",
		"LockBAVAtt",
		"AutoBatAtt",
		"AutoBatAV",
		"AntiBatDet",
		"AntiAim",
		"VelocityLock",
	}
	local V2 = {
		enabled = false,
		conn = nil,
		safetyConn = nil,
		target = nil,
		equipped = false,
		intendedVelocity = Vector3.zero,
		attachment = nil,
		angularVelocity = nil,
		speed = 58,
		swingRange = 12,
	}
	_G.__RivalHubBatV2 = V2
	local function cleanMovers(root)
		if not root then
			return
		end
		pcall(function()
			for _, n in ipairs(BAV2_CLEAN) do
				local c = root:FindFirstChild(n)
				if c then
					c:Destroy()
				end
			end
			for _, child in ipairs(root:GetChildren()) do
				if child.Name ~= BAV2_ANG and child.Name ~= BAV2_ATT then
					local ln = child.Name:lower()
					if
						ln:find("lockb")
						or ln:find("lockangv")
						or ln:find("batlock")
						or ln:find("antiaim")
						or ln:find("velocitylock")
					then
						child:Destroy()
					end
				end
			end
		end)
	end
	local function ensureAngular(root)
		if not root then
			return
		end
		pcall(function()
			local a = root:FindFirstChild(BAV2_ANG)
			if a then
				a:Destroy()
			end
			local b = root:FindFirstChild(BAV2_ATT)
			if b then
				b:Destroy()
			end
		end)
		local att = Instance.new("Attachment")
		att.Name = BAV2_ATT
		att.Parent = root
		local angV = Instance.new("AngularVelocity")
		angV.Name = BAV2_ANG
		angV.Attachment0 = att
		angV.RelativeTo = Enum.ActuatorRelativeTo.World
		angV.MaxTorque = math.huge
		angV.AngularVelocity = Vector3.zero
		angV.Parent = root
		V2.attachment = att
		V2.angularVelocity = angV
	end
	local function removeAngular()
		pcall(function()
			if V2.angularVelocity and V2.angularVelocity.Parent then
				V2.angularVelocity:Destroy()
			end
		end)
		pcall(function()
			if V2.attachment and V2.attachment.Parent then
				V2.attachment:Destroy()
			end
		end)
		V2.angularVelocity = nil
		V2.attachment = nil
	end
	local function pickTarget(root)
		local best, bestD = nil, math.huge
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= LP and p.Character then
				local hrp = p.Character:FindFirstChild("HumanoidRootPart")
				local hum = p.Character:FindFirstChildOfClass("Humanoid")
				if hrp and hum and hum.Health > 0 then
					local d = (hrp.Position - root.Position).Magnitude
					if d < bestD then
						bestD = d
						best = hrp
					end
				end
			end
		end
		return best, bestD
	end
	local function getBat(char)
		local eq = char and char:FindFirstChildOfClass("Tool")
		if eq then
			local n = eq.Name:lower()
			if n:find("bat") or n:find("slap") then
				return eq
			end
		end
		local bp = LP:FindFirstChildOfClass("Backpack")
		if bp then
			for _, t in ipairs(bp:GetChildren()) do
				if t:IsA("Tool") then
					local n = t.Name:lower()
					if n:find("bat") or n:find("slap") then
						return t
					end
				end
			end
		end
		return nil
	end
	local function stopBatV2()
		V2.enabled = false
		if BatAura and BatAura.refresh then
			task.defer(BatAura.refresh)
		elseif _G.__ZeyHubbBatAuraRefresh then
			task.defer(_G.__ZeyHubbBatAuraRefresh)
		end
		V2.equipped = false
		V2.target = nil
		if V2.conn then
			V2.conn:Disconnect()
			V2.conn = nil
		end
		if V2.safetyConn then
			V2.safetyConn:Disconnect()
			V2.safetyConn = nil
		end
		local c = LP.Character
		local root = c and c:FindFirstChild("HumanoidRootPart")
		if root then
			pcall(function()
				root.Velocity = root.Velocity * 0.3
			end)
		end
		local hum = c and c:FindFirstChildOfClass("Humanoid")
		if hum then
			hum.AutoRotate = true
		end
		if V2.angularVelocity then
			pcall(function()
				V2.angularVelocity.AngularVelocity = Vector3.zero
			end)
		end
		removeAngular()
		if _unsuppressBodyLock then
			pcall(_unsuppressBodyLock, true)
		end
	end
	local function startBatV2()
		stopBatV2()
		V2.enabled = true
		if BatAura and BatAura.refresh then
			task.defer(BatAura.refresh)
		elseif _G.__ZeyHubbBatAuraRefresh then
			task.defer(_G.__ZeyHubbBatAuraRefresh)
		end
		V2.equipped = false
		V2.target = nil
		V2.intendedVelocity = Vector3.zero
		V2.speed = tonumber(State and State.bypassBatSpeed) or 58
		if _suppressBodyLock then
			pcall(_suppressBodyLock)
		end
		local c = LP.Character
		local root = c and c:FindFirstChild("HumanoidRootPart")
		if root then
			cleanMovers(root)
			ensureAngular(root)
		end
		V2.conn = RunService.Heartbeat:Connect(function()
			if not V2.enabled then
				return
			end
			local char = LP.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			if not hrp or not hum or hum.Health <= 0 then
				return
			end
			cleanMovers(hrp)
			if not V2.angularVelocity or not V2.angularVelocity.Parent then
				ensureAngular(hrp)
			end
			if not V2.equipped then
				V2.equipped = true
				if not char:FindFirstChildOfClass("Tool") then
					local b = getBat(char)
					if b then
						pcall(function()
							hum:EquipTool(b)
						end)
					end
				end
			end
			local target, dist = pickTarget(hrp)
			if not target then
				V2.target = nil
				hum.AutoRotate = true
				if V2.angularVelocity then
					V2.angularVelocity.AngularVelocity = Vector3.zero
				end
				return
			end
			V2.target = target
			local aimPos = target.Position + target.CFrame.LookVector * (target.Velocity.Magnitude < 0.1 and 1.5 or 5)
			local delta = aimPos - hrp.Position
			local flat = Vector3.new(delta.X, 0, delta.Z)
			hum.AutoRotate = false
			if delta.Magnitude > 0.01 and flat.Magnitude > 0.01 then
				local curY = hrp.Orientation.Y
				local yawD = (math.deg(math.atan2(-flat.X, -flat.Z)) - curY + 180) % 360 - 180
				local curX = hrp.Orientation.X
				local pitchD = (math.deg(math.atan2(delta.Y, flat.Magnitude)) - curX + 180) % 360 - 180
				local rotY = math.clamp(math.rad(yawD) * 40, -28, 28)
				local rotX = math.clamp(math.rad(pitchD) * 40, -28, 28)
				local yawR = math.rad(hrp.Orientation.Y)
				local fwd = Vector3.new(math.cos(yawR), 0, -math.sin(yawR))
				V2.angularVelocity.AngularVelocity = Vector3.new(0, rotY, 0) + fwd * rotX
			else
				V2.angularVelocity.AngularVelocity = Vector3.zero
			end
			local spd = tonumber(V2.speed) or 58
			V2.intendedVelocity = (flat.Magnitude > 0.1 and flat.Unit * spd or Vector3.zero)
				+ (math.abs(delta.Y) > 0.8 and Vector3.new(0, math.sign(delta.Y) * spd, 0) or Vector3.new(0, -2, 0))
			hrp.AssemblyLinearVelocity = V2.intendedVelocity
			hrp.Velocity = V2.intendedVelocity
			if flat.Magnitude > 0.3 then
				pcall(function()
					hum:Move(flat.Unit, false)
				end)
			else
				pcall(function()
					hum:Move(Vector3.zero, false)
				end)
			end
			if dist <= V2.swingRange then
				local bat = char:FindFirstChildOfClass("Tool")
				if bat and (bat.Name:lower():find("bat") or bat.Name:lower():find("slap")) then
					pcall(function()
						bat:Activate()
						local re = bat:FindFirstChildWhichIsA("RemoteEvent")
						if re then
							re:FireServer()
						end
					end)
				end
			end
		end)
		V2.safetyConn = RunService.RenderStepped:Connect(function()
			if not V2.enabled then
				return
			end
			local char = LP.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if not hrp or not hum then
				return
			end
			if V2.target and V2.target.Parent then
				local delta = V2.target.Position - hrp.Position
				local flat = Vector3.new(delta.X, 0, delta.Z)
				if flat.Magnitude > 0.3 then
					pcall(function()
						hum:Move(flat.Unit, false)
					end)
				end
				if
					math.abs(hrp.AssemblyLinearVelocity.X - V2.intendedVelocity.X) > 30
					or math.abs(hrp.AssemblyLinearVelocity.Z - V2.intendedVelocity.Z) > 30
				then
					hrp.AssemblyLinearVelocity = V2.intendedVelocity
				end
			end
			local v = hrp.Velocity
			if math.abs(v.X) > 350 or math.abs(v.Z) > 350 then
				hrp.Velocity = V2.intendedVelocity
			end
			cleanMovers(hrp)
		end)
	end
	local V3 = {
		enabled = false,
		conn = nil,
		cfg = {
			FOLLOW_SPEED = 55,
			ACTIVATE_DISTANCE = 13,
			MIN_FOLLOW_DISTANCE = 1,
			PREDICTION_TIME = 0.22,
			PREDICT_AHEAD = 3,
			MAX_VELOCITY_CHANGE = 150,
			VELOCITY_SMOOTHING = 0.2,
			MAX_HORIZONTAL_VELOCITY = 80,
			SERVER_TICKRATE = 1 / 60,
			MIN_PING_COMPENSATION = 0.03,
			MAX_PING_COMPENSATION = 0.25,
			ACCELERATION_PREDICTION_WEIGHT = 0.3,
			DIRECTION_CHANGE_DETECTION_TIME = 0.12,
			QUICK_DIRECTION_CHANGE_MULTIPLIER = 1.5,
			GRAVITY = 196.2,
			AIR_CONTROL_FACTOR = 0.8,
			MIN_AIRBORNE_TIME = 0.08,
			SWING_COOLDOWN = 0.08,
		},
		st = {
			targetPlayer = nil,
			lastTargetPos = nil,
			targetVelocity = Vector3.zero,
			smoothedVelocity = Vector3.zero,
			velocityHistory = {},
			accelerationHistory = {},
			aerialVelocityHistory = {},
			verticalVelocityHistory = {},
			previousDirection = nil,
			lastDirectionChangeTime = 0,
			airborneTime = 0,
			lastYVelocity = 0,
			lastActivationTime = 0,
			currentPing = 0.1,
			realPingMs = 0,
			previousAutoRotate = nil,
			previousHumanoid = nil,
			swingLocked = false,
			nextSwingAt = 0,
		},
	}
	function V3.avg(list)
		if #list == 0 then
			return Vector3.zero
		end
		local sum = Vector3.zero
		for _, v in ipairs(list) do
			sum = sum + v
		end
		return sum / #list
	end
	function V3.push(list, value, maxSize)
		table.insert(list, value)
		if #list > maxSize then
			table.remove(list, 1)
		end
	end
	function V3.reset()
		local s = V3.st
		s.targetPlayer = nil
		s.lastTargetPos = nil
		s.targetVelocity = Vector3.zero
		s.smoothedVelocity = Vector3.zero
		s.velocityHistory = {}
		s.accelerationHistory = {}
		s.aerialVelocityHistory = {}
		s.verticalVelocityHistory = {}
		s.previousDirection = nil
		s.airborneTime = 0
		s.lastYVelocity = 0
	end
	function V3.findBat()
		local char = LP.Character
		if not char then
			return nil
		end
		local equipped = char:FindFirstChildOfClass("Tool")
		if equipped then
			local n = equipped.Name:lower()
			if n:find("bat") or n:find("slap") then
				return equipped
			end
		end
		local bp = LP:FindFirstChildOfClass("Backpack")
		if bp then
			for _, tool in ipairs(bp:GetChildren()) do
				if tool:IsA("Tool") then
					local n = tool.Name:lower()
					if n:find("bat") or n:find("slap") then
						return tool
					end
				end
			end
		end
		return nil
	end
	function V3.nearest(myRoot)
		local nearest, nearestDist = nil, math.huge
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LP and player.Character then
				local tr = player.Character:FindFirstChild("HumanoidRootPart")
				local th = player.Character:FindFirstChildOfClass("Humanoid")
				if tr and th and th.Health > 0 then
					local d = (tr.Position - myRoot.Position).Magnitude
					if d < nearestDist then
						nearestDist = d
						nearest = player
					end
				end
			end
		end
		return nearest, nearestDist
	end
	function V3.face(myRoot, direction)
		if direction.Magnitude < 0.01 then
			return
		end
		local cross = myRoot.CFrame.LookVector:Cross(direction.Unit)
		local angle = math.asin(math.clamp(cross.Magnitude, -1, 1))
		myRoot.AssemblyAngularVelocity = cross.Magnitude > 0.01 and cross.Unit * angle * 80 or Vector3.zero
	end
	function V3.updatePing()
		local ok, ping = pcall(function()
			return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
		end)
		if ok and type(ping) == "number" then
			V3.st.realPingMs = math.floor(ping)
		end
		V3.st.currentPing =
			math.clamp(V3.st.realPingMs / 1000, V3.cfg.MIN_PING_COMPENSATION, V3.cfg.MAX_PING_COMPENSATION)
	end
	function V3.swing()
		local s, cfg = V3.st, V3.cfg
		local now = tick()
		if s.swingLocked or now < s.nextSwingAt then
			return
		end
		s.swingLocked = true
		s.nextSwingAt = now + cfg.SWING_COOLDOWN
		pcall(function()
			local char = LP.Character
			if not char then
				return
			end
			local bat = V3.findBat()
			if not bat then
				return
			end
			if bat.Parent ~= char then
				local hum = char:FindFirstChildOfClass("Humanoid")
				if hum then
					hum:EquipTool(bat)
				end
			end
			bat:Activate()
			local remote = bat:FindFirstChildWhichIsA("RemoteEvent")
			if remote then
				remote:FireServer()
			end
		end)
		task.delay(cfg.SWING_COOLDOWN, function()
			s.swingLocked = false
		end)
	end
	function V3.loop(dt)
		local s, cfg = V3.st, V3.cfg
		local spd = tonumber(State and State.bypassBatSpeed) or tonumber(BYPASS_AIMBOT_SPEED) or 55
		if spd ~= spd or spd <= 0 or spd == math.huge then
			spd = 55
		end
		cfg.FOLLOW_SPEED = spd
		if not V3.enabled then
			return
		end
		local char = LP.Character
		if not char then
			return
		end
		local myRoot = char:FindFirstChild("HumanoidRootPart")
		local myHum = char:FindFirstChildOfClass("Humanoid")
		if not myRoot or not myHum or myHum.Health <= 0 then
			return
		end
		myHum.AutoRotate = false
		if not char:FindFirstChildOfClass("Tool") then
			local bat = V3.findBat()
			if bat and bat.Parent ~= char then
				local cur = char:FindFirstChildOfClass("Tool")
				if not (cur and isMedusaOrStoneTool(cur)) then
					pcall(function()
						myHum:EquipTool(bat)
					end)
				end
			end
		end
		local target = V3.nearest(myRoot)
		if not target or not target.Character then
			V3.reset()
			return
		end
		local targetRoot = target.Character:FindFirstChild("HumanoidRootPart")
		local targetHum = target.Character:FindFirstChildOfClass("Humanoid")
		if not targetRoot or not targetHum or targetHum.Health <= 0 then
			V3.reset()
			return
		end
		if s.targetPlayer ~= target then
			V3.reset()
		end
		s.targetPlayer = target
		V3.updatePing()
		local targetPos = targetRoot.Position
		local dtc = math.max(dt, 1 / 240)
		if s.lastTargetPos then
			local instantVel = (targetPos - s.lastTargetPos) / dtc
			local accel = instantVel - s.targetVelocity
			if accel.Magnitude > cfg.MAX_VELOCITY_CHANGE then
				instantVel = s.targetVelocity + accel.Unit * cfg.MAX_VELOCITY_CHANGE
			end
			local hv = Vector3.new(instantVel.X, 0, instantVel.Z)
			if hv.Magnitude > cfg.MAX_HORIZONTAL_VELOCITY then
				hv = hv.Unit * cfg.MAX_HORIZONTAL_VELOCITY
				instantVel = Vector3.new(hv.X, instantVel.Y, hv.Z)
			end
			V3.push(s.accelerationHistory, (instantVel - s.targetVelocity) / dtc, 4)
			V3.push(s.velocityHistory, instantVel, 8)
			V3.push(s.verticalVelocityHistory, instantVel.Y, 5)
			s.targetVelocity = instantVel
			s.smoothedVelocity = s.smoothedVelocity:Lerp(instantVel, cfg.VELOCITY_SMOOTHING)
		end
		s.lastTargetPos = targetPos
		local isAirborne = targetHum.FloorMaterial == Enum.Material.Air
		s.airborneTime = isAirborne and (s.airborneTime + dtc) or 0
		if isAirborne and s.airborneTime >= cfg.MIN_AIRBORNE_TIME then
			V3.push(s.aerialVelocityHistory, s.targetVelocity, 6)
		elseif not isAirborne then
			s.aerialVelocityHistory = {}
		end
		local smoothedVel = s.smoothedVelocity
		if isAirborne and #s.aerialVelocityHistory > 0 then
			local avgAerial = V3.avg(s.aerialVelocityHistory)
			smoothedVel = Vector3.new(avgAerial.X, s.targetVelocity.Y, avgAerial.Z) * cfg.AIR_CONTROL_FACTOR
		end
		local isQuickTurn = false
		local htv = Vector3.new(s.targetVelocity.X, 0, s.targetVelocity.Z)
		if htv.Magnitude > 5 then
			local newDir = htv.Unit
			if s.previousDirection and s.previousDirection:Dot(newDir) < 0.5 then
				isQuickTurn = (tick() - s.lastDirectionChangeTime) < cfg.DIRECTION_CHANGE_DETECTION_TIME
				s.lastDirectionChangeTime = tick()
			end
			s.previousDirection = newDir
		end
		local serverDelay = s.currentPing + cfg.SERVER_TICKRATE
		local adjustedDelay = isQuickTurn and (serverDelay * cfg.QUICK_DIRECTION_CHANGE_MULTIPLIER) or serverDelay
		local avgAccel = V3.avg(s.accelerationHistory)
		local accelContribution = avgAccel * cfg.ACCELERATION_PREDICTION_WEIGHT * (adjustedDelay * adjustedDelay * 0.5)
		local predictedPos = targetPos + smoothedVel * adjustedDelay + accelContribution
		local predictionTime = cfg.PREDICTION_TIME * 1.1
		if isAirborne then
			predictedPos = predictedPos
				+ smoothedVel * predictionTime
				+ Vector3.new(0, -0.5 * cfg.GRAVITY * predictionTime * predictionTime, 0)
		else
			predictedPos = predictedPos + smoothedVel * predictionTime
		end
		local hs = Vector3.new(smoothedVel.X, 0, smoothedVel.Z)
		if hs.Magnitude > 1 then
			predictedPos = predictedPos + hs.Unit * cfg.PREDICT_AHEAD
		end
		local direction = predictedPos - myRoot.Position
		V3.face(myRoot, direction)
		if (targetPos - myRoot.Position).Magnitude <= cfg.ACTIVATE_DISTANCE then
			if tick() - s.lastActivationTime >= 0.3 then
				V3.swing()
				s.lastActivationTime = tick()
			end
		end
		if direction.Magnitude > cfg.MIN_FOLLOW_DISTANCE then
			myRoot.AssemblyLinearVelocity = direction.Unit * cfg.FOLLOW_SPEED
		else
			local cv = myRoot.AssemblyLinearVelocity
			myRoot.AssemblyLinearVelocity = Vector3.new(0, cv.Y * 0.5, 0)
		end
	end
	function V3.start()
		if V3.enabled then
			return
		end
		V3.enabled = true
		if BatAura and BatAura.refresh then
			task.defer(BatAura.refresh)
		elseif _G.__ZeyHubbBatAuraRefresh then
			task.defer(_G.__ZeyHubbBatAuraRefresh)
		end
		if _suppressBodyLock then
			pcall(_suppressBodyLock)
		end
		local char = LP.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if hum then
			V3.st.previousHumanoid = hum
			V3.st.previousAutoRotate = hum.AutoRotate
			hum.AutoRotate = false
		end
		V3.reset()
		V3.st.lastActivationTime = 0
		V3.conn = RunService.RenderStepped:Connect(function(dt)
			if _mySession ~= _G.RivalHubSession then
				if _G.__RivalHubStopBatV2 then
					pcall(_G.__RivalHubStopBatV2)
				end
				return
			end
			pcall(V3.loop, dt)
		end)
	end
	function V3.stop()
		if not V3.enabled then
			return
		end
		V3.enabled = false
		if BatAura and BatAura.refresh then
			task.defer(BatAura.refresh)
		elseif _G.__ZeyHubbBatAuraRefresh then
			task.defer(_G.__ZeyHubbBatAuraRefresh)
		end
		if V3.conn then
			V3.conn:Disconnect()
			V3.conn = nil
		end
		local char = LP.Character
		if char then
			local myRoot = char:FindFirstChild("HumanoidRootPart")
			local hum = char:FindFirstChildOfClass("Humanoid")
			if myRoot then
				myRoot.AssemblyLinearVelocity = Vector3.zero
				myRoot.AssemblyAngularVelocity = Vector3.zero
			end
			local prev = V3.st.previousHumanoid
			if prev and prev.Parent then
				prev.AutoRotate = V3.st.previousAutoRotate == nil and true or V3.st.previousAutoRotate
			elseif hum then
				hum.AutoRotate = true
			end
		end
		V3.st.previousHumanoid = nil
		V3.st.previousAutoRotate = nil
		V3.reset()
		if _unsuppressBodyLock then
			pcall(_unsuppressBodyLock, true)
		end
	end
	_G.__RivalHubBatVersion = (_G.__RivalHubBatVersion == "v3") and "v3" or "v2"
	local BatAura = { token = 0, followConn = nil }
	local function _batAuraAnyOn()
		if _G.__RivalHubBatAimbotIsEnabled == true then
			return true
		end
		if type(_zeyHunterBat) == "table" and _zeyHunterBat.enabled == true then
			return true
		end
		if autoBatEnabled == true then
			return true
		end
		if TPBatState and TPBatState.enabled == true then
			return true
		end
		if type(V2) == "table" and V2.enabled == true then
			return true
		end
		if type(V3) == "table" and V3.enabled == true then
			return true
		end
		return false
	end
	local function _batAuraGetRoot(char)
		if not char then
			return nil
		end
		return char:FindFirstChild("HumanoidRootPart")
			or char:FindFirstChild("UpperTorso")
			or char:FindFirstChild("Torso")
	end
	local function _batAuraStrip(char)
		if not char then
			return
		end
		local folder = char:FindFirstChild("ZeyHubbBatAura")
		if folder then
			pcall(function()
				folder:Destroy()
			end)
		end
		local root = _batAuraGetRoot(char)
		if root then
			local pl = root:FindFirstChild("ZeyHubbBatAuraLight")
			if pl then
				pcall(function()
					pl:Destroy()
				end)
			end
		end
		for _, d in ipairs(char:GetDescendants()) do
			if
				d.Name == "ZeyHubbBatAuraLight"
				or d.Name == "BatAuraCore"
				or d.Name == "BatAuraHalo"
				or d.Name == "ZeyHubbBatAura"
			then
				pcall(function()
					d:Destroy()
				end)
			end
		end
	end
	function BatAura.clear()
		BatAura.token = (BatAura.token or 0) + 1
		if BatAura.followConn then
			pcall(function()
				BatAura.followConn:Disconnect()
			end)
			BatAura.followConn = nil
		end
		_batAuraStrip(LP.Character)
	end
	function BatAura.apply()
		local char = LP.Character
		if not char then
			return
		end
		local hrp = _batAuraGetRoot(char)
		if not hrp then
			return
		end
		_batAuraStrip(char)
		local folder = Instance.new("Folder")
		folder.Name = "ZeyHubbBatAura"
		folder.Parent = char
		local light = Instance.new("PointLight")
		light.Name = "ZeyHubbBatAuraLight"
		light.Color = Color3.fromRGB(205, 210, 220)
		light.Brightness = 6
		light.Range = 16
		light.Shadows = false
		light.Parent = hrp
		local body = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or hrp
		local core = Instance.new("Part")
		core.Name = "BatAuraCore"
		core.Shape = Enum.PartType.Ball
		core.Size = Vector3.new(0.5, 0.5, 0.5)
		core.Material = Enum.Material.Neon
		core.Color = Color3.fromRGB(224, 226, 229)
		core.Transparency = 0.1
		core.CanCollide = false
		core.CanTouch = false
		core.CanQuery = false
		core.Massless = true
		core.CastShadow = false
		core.Anchored = false
		core.CFrame = body.CFrame
		core.Parent = folder
		local w = Instance.new("Weld")
		w.Name = "BatAuraWeld"
		w.Part0 = body
		w.Part1 = core
		w.C0 = CFrame.new(0, 0.15, 0)
		w.C1 = CFrame.new()
		w.Parent = core
		local light2 = Instance.new("PointLight")
		light2.Name = "BatAuraCoreLight"
		light2.Color = Color3.fromRGB(182, 185, 190)
		light2.Brightness = 3.5
		light2.Range = 9
		light2.Shadows = false
		light2.Parent = core
		local halo = Instance.new("Part")
		halo.Name = "BatAuraHalo"
		halo.Shape = Enum.PartType.Ball
		halo.Size = Vector3.new(1.2, 1.2, 1.2)
		halo.Material = Enum.Material.Neon
		halo.Color = Color3.fromRGB(162, 164, 167)
		halo.Transparency = 0.8
		halo.CanCollide = false
		halo.CanTouch = false
		halo.CanQuery = false
		halo.Massless = true
		halo.CastShadow = false
		halo.Anchored = false
		halo.CFrame = body.CFrame
		halo.Parent = folder
		local w2 = Instance.new("Weld")
		w2.Name = "BatAuraHaloWeld"
		w2.Part0 = body
		w2.Part1 = halo
		w2.C0 = CFrame.new(0, 0.15, 0)
		w2.C1 = CFrame.new()
		w2.Parent = halo
		local groundAnchor = Instance.new("Part")
		groundAnchor.Name = "BatAuraGroundLightAnchor"
		groundAnchor.Size = Vector3.new(0.2, 0.2, 0.2)
		groundAnchor.Transparency = 1
		groundAnchor.CanCollide = false
		groundAnchor.CanTouch = false
		groundAnchor.CanQuery = false
		groundAnchor.Massless = true
		groundAnchor.CastShadow = false
		groundAnchor.Anchored = false
		groundAnchor.CFrame = hrp.CFrame * CFrame.new(0, -(hrp.Size.Y / 2 + 0.15), 0)
		groundAnchor.Parent = folder
		local gw = Instance.new("Weld")
		gw.Name = "BatAuraGroundWeld"
		gw.Part0 = hrp
		gw.Part1 = groundAnchor
		gw.C0 = CFrame.new(0, -(hrp.Size.Y / 2 + 0.15), 0)
		gw.C1 = CFrame.new()
		gw.Parent = groundAnchor
		local groundLight = Instance.new("PointLight")
		groundLight.Name = "BatAuraGroundLight"
		groundLight.Color = Color3.fromRGB(205, 210, 220)
		groundLight.Brightness = 3.2
		groundLight.Range = 11
		groundLight.Shadows = false
		groundLight.Parent = groundAnchor
		if BatAura.followConn then
			pcall(function()
				BatAura.followConn:Disconnect()
			end)
		end
		local myTok = BatAura.token
		BatAura.followConn = RunService.Heartbeat:Connect(function()
			if BatAura.token ~= myTok or not _batAuraAnyOn() then
				pcall(function()
					if BatAura.followConn then
						BatAura.followConn:Disconnect()
					end
				end)
				BatAura.followConn = nil
				return
			end
			local c = LP.Character
			if not c or not core or not core.Parent then
				return
			end
			local b = c:FindFirstChild("UpperTorso")
				or c:FindFirstChild("Torso")
				or c:FindFirstChild("HumanoidRootPart")
			if b and core.Parent then
				local root = _batAuraGetRoot(c)
				if root and light and light.Parent ~= root then
					light.Parent = root
				end
			end
		end)
		task.spawn(function()
			local t0 = tick()
			while BatAura.token == myTok and _batAuraAnyOn() do
				if not light or not light.Parent then
					break
				end
				local pulse = 0.55 + 0.45 * math.abs(math.sin((tick() - t0) * 3.4))
				light.Brightness = 4.5 + pulse * 2.8
				light.Range = 13 + pulse * 5
				if light2 and light2.Parent then
					light2.Brightness = 2.4 + pulse * 2
				end
				local gl = folder and folder:FindFirstChild("BatAuraGroundLightAnchor")
				local glight = gl and gl:FindFirstChild("BatAuraGroundLight")
				if glight then
					glight.Brightness = 2.6 + pulse * 1.8
					glight.Range = 9 + pulse * 4
				end
				if core and core.Parent then
					core.Transparency = 0.06 + pulse * 0.12
				end
				if halo and halo.Parent then
					halo.Transparency = 0.74 + pulse * 0.12
					local s = 1.15 + pulse * 0.22
					halo.Size = Vector3.new(s, s, s)
				end
				task.wait(0.03)
			end
		end)
	end
	function BatAura.refresh()
		if _batAuraAnyOn() then
			pcall(BatAura.apply)
		else
			pcall(BatAura.clear)
		end
	end
	_G.__ZeyHubbBatAuraRefresh = BatAura.refresh
	_G.__ZeyHubbBatAuraClear = BatAura.clear
	pcall(function()
		LP.CharacterAdded:Connect(function(char)
			task.delay(0.4, function()
				if _batAuraAnyOn() then
					pcall(BatAura.apply)
				end
			end)
		end)
	end)
	BatCtl = {}
	function BatCtl.isOn()
		return V2.enabled == true or V3.enabled == true
	end
	function BatCtl.stop()
		if V3.enabled then
			V3.stop()
		end
		stopBatV2()
	end
	function BatCtl.start()
		if V3.enabled then
			V3.stop()
		end
		if V2.enabled then
			stopBatV2()
		end
		if _G.__RivalHubBatVersion == "v3" then
			V3.start()
		else
			startBatV2()
		end
	end
	function BatCtl.setVersion(ver)
		ver = (ver == "v3") and "v3" or "v2"
		local wasOn = BatCtl.isOn()
		if wasOn then
			BatCtl.stop()
		end
		_G.__RivalHubBatVersion = ver
		if _G.updateBatVersionUI then
			pcall(_G.updateBatVersionUI, ver)
		end
		if _G.__RivalHubRefreshBatLabel then
			pcall(_G.__RivalHubRefreshBatLabel)
		end
		if wasOn then
			BatCtl.start()
		end
		if saveAllSettings then
			pcall(saveAllSettings)
		end
	end
	_G.__RivalHubStartBatV2 = BatCtl.start
	_G.__RivalHubStopBatV2 = BatCtl.stop
	_G.__RivalHubIsBatV2 = BatCtl.isOn
	_G.__RivalHubSetBatVersion = BatCtl.setVersion
	LP.CharacterAdded:Connect(function()
		task.wait(0.5)
		if V2.enabled then
			V2.equipped = false
			V2.target = nil
			local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
			if hrp then
				cleanMovers(hrp)
				ensureAngular(hrp)
			end
		end
	end)
end
function createMobilePanel()
	if savedButtonPositions.__layoutVersion ~= 2 then
		savedButtonPositions = {}
		savedButtonPositions.__layoutVersion = 2
	end
	local panel = Instance.new("ScreenGui")
	panel.Name = "RivalHubMobilePanel"
	panel.Enabled = false
	panel.ResetOnSpawn = false
	panel.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	panel.DisplayOrder = 10000
	panel.IgnoreGuiInset = true
	pcall(function()
		if syn and syn.protect_gui then
			syn.protect_gui(panel)
		end
	end)
	local okPanel = pcall(function()
		panel.Parent = game:GetService("CoreGui")
	end)
	if not okPanel then
		panel.Parent = LP:WaitForChild("PlayerGui")
	end
	local BTN_W, BTN_H = 62, 62
	local buttons = {}
	local buttonNames = {
		"DropBR",
		"AutoLeft",
		"AutoBat",
		"AutoRight",
		"BatAimbot",
		"TpDown",
		"Carry",
		"Lagger1",
		"Lagger2",
		"BatV2",
		"BatTP",
		"InstantReset",
	}
	local buttonTexts = {
		"DROP\nBR",
		"AUTO\nLEFT",
		"BYPASS\nBAT",
		"AUTO\nRIGHT",
		"BAT\nAIMBOT",
		"TP\nDOWN",
		"CARRY\nSPEED",
		"LAGGER\nNORMAL",
		"LAGGER\nCARRY",
		"BAT\nV2",
		"BAT\nTP",
		"INSTANT\nRESET",
	}
	local function createButton(name, text, order, isToggle, callback)
		local btn = Instance.new("TextButton", panel)
		btn.Name = name
		btn.Size = UDim2.new(0, BTN_W, 0, BTN_H)
		btn.BackgroundColor3 = Color3.fromRGB(68, 188, 251)
		btn.BorderSizePixel = 0
		btn.Text = ""
		btn.AutoButtonColor = false
		btn.Active = true
		btn.Selectable = true
		btn.ZIndex = 100
		local savedPos = savedButtonPositions[name]
		if name == "InstantReset" and savedPos then
			local cam = Workspace.CurrentCamera
			local view = cam and cam.ViewportSize or Vector2.new(390, 800)
			if
				type(savedPos.X) ~= "number"
				or type(savedPos.Y) ~= "number"
				or savedPos.X < 0
				or savedPos.Y < 0
				or savedPos.X > view.X - BTN_W
				or savedPos.Y > view.Y - BTN_H
			then
				savedPos = nil
			end
		end
		if savedPos then
			btn.Position = UDim2.new(0, savedPos.X or 0, 0, savedPos.Y or 0)
		else
			local defX, defY = getDefaultButtonPosition(name)
			btn.Position = UDim2.new(0, defX, 0, defY)
			if name == "InstantReset" then
				savedButtonPositions[name] = { X = defX, Y = defY }
			end
		end
		if name == "InstantReset" then
			btn.Visible = true
			btn:SetAttribute("ZeyHubbInstantResetButton", true)
		end
		btn.BackgroundColor3 = Color3.fromRGB(245, 245, 250)
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 16)
		local bgGrad = Instance.new("UIGradient", btn)
		bgGrad.Name = "BtnGrad"
		bgGrad.Rotation = 90
		bgGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(0.45, Color3.fromRGB(230, 232, 240)),
			ColorSequenceKeypoint.new(1.00, Color3.fromRGB(185, 190, 205)),
		})
		local stroke = Instance.new("UIStroke", btn)
		stroke.Color = Color3.fromRGB(255, 255, 255)
		stroke.Thickness = 0
		stroke.Transparency = 1
		stroke.Name = "NormalStroke"
		local label = Instance.new("TextLabel", btn)
		label.Name = "TextLabel"
		label.Size = UDim2.new(1, -8, 1, -14)
		label.Position = UDim2.new(0, 4, 0, 10)
		label.BackgroundTransparency = 1
		label.Text = text
		label.TextColor3 = Color3.fromRGB(35, 38, 48)
		label.Font = Enum.Font.GothamBlack
		label.TextSize = 10
		label.TextWrapped = true
		label.Active = false
		label.Selectable = false
		label.ZIndex = 101
		local uiScale = Instance.new("UIScale", btn)
		uiScale.Scale = floatingButtonScale
		table.insert(_floatingUIScales, uiScale)
		local active = false
		local function setActive(state)
			active = state
			btn:SetAttribute("MobActive", state and true or false)
			paintFloatingBtn(btn, state)
		end
		setActive(false)
		local dragging = false
		local hasMoved = false
		local dragStart = nil
		local startPos = nil
		local movedDistance = 0
		local dragConn = nil
		local touchConn = nil
		local lockedTapInput = nil
		local lockedTapHandled = false
		local function runButtonCallback()
			if isToggle then
				if callback then
					pcall(callback, setActive)
				end
			else
				if callback then
					pcall(callback, setActive, active)
				end
			end
		end
		local function endDrag(input)
			if lockedTapInput then
				if input ~= lockedTapInput or lockedTapHandled then
					return
				end
				lockedTapHandled = true
				local p = input.Position
				local ap, as = btn.AbsolutePosition, btn.AbsoluteSize
				local releasedInside = p.X >= ap.X and p.X <= ap.X + as.X and p.Y >= ap.Y and p.Y <= ap.Y + as.Y
				if releasedInside then
					runButtonCallback()
				end
				lockedTapInput = nil
				return
			end
			if not dragging then
				return
			end
			if movedDistance < 8 and not hasMoved then
				runButtonCallback()
			elseif hasMoved then
				savedButtonPositions[name] =
					{ X = math.floor(btn.Position.X.Offset + 0.5), Y = math.floor(btn.Position.Y.Offset + 0.5) }
				task.defer(function()
					pcall(function()
						saveAllSettings(true)
					end)
				end)
			end
			dragging = false
			hasMoved = false
			dragStart = nil
			startPos = nil
			movedDistance = 0
			_isDraggingButton = false
			if dragConn then
				dragConn:Disconnect()
				dragConn = nil
			end
			if touchConn then
				touchConn:Disconnect()
				touchConn = nil
			end
		end
		btn.Activated:Connect(function() end)
		local function updateDragPosition(input)
			if not dragging or not dragStart or not startPos then
				return
			end
			local delta = input.Position - dragStart
			movedDistance = delta.Magnitude
			if uiLocked or mobileButtonsLocked then
				return
			end
			if movedDistance >= 6 then
				hasMoved = true
				local cam = Workspace.CurrentCamera
				local viewport = cam and cam.ViewportSize or Vector2.new(390, 800)
				local maxX = math.max(0, viewport.X - btn.AbsoluteSize.X)
				local maxY = math.max(0, viewport.Y - btn.AbsoluteSize.Y)
				local x = math.clamp(startPos.X.Offset + delta.X, 0, maxX)
				local y = math.clamp(startPos.Y.Offset + delta.Y, 0, maxY)
				btn.Position = UDim2.new(0, x, 0, y)
			end
		end
		btn.InputBegan:Connect(function(input)
			if
				input.UserInputType ~= Enum.UserInputType.MouseButton1
				and input.UserInputType ~= Enum.UserInputType.Touch
			then
				return
			end
			if uiLocked or mobileButtonsLocked then
				lockedTapInput = input
				lockedTapHandled = false
				return
			end
			dragging = true
			hasMoved = false
			movedDistance = 0
			dragStart = input.Position
			startPos = btn.Position
			_isDraggingButton = true
			if dragConn then
				dragConn:Disconnect()
			end
			if touchConn then
				touchConn:Disconnect()
			end
			dragConn = UIS.InputChanged:Connect(function(inp)
				if
					inp.UserInputType == Enum.UserInputType.MouseMovement
					or inp.UserInputType == Enum.UserInputType.Touch
				then
					updateDragPosition(inp)
				end
			end)
			if input.UserInputType == Enum.UserInputType.Touch then
				touchConn = UIS.TouchMoved:Connect(function(inp)
					updateDragPosition(inp)
				end)
			end
		end)
		btn.InputEnded:Connect(function(input)
			if
				input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.Touch
			then
				endDrag(input)
			end
		end)
		UIS.InputEnded:Connect(function(input)
			if
				input.UserInputType == Enum.UserInputType.Touch
				or input.UserInputType == Enum.UserInputType.MouseButton1
			then
				endDrag(input)
			end
		end)
		buttons[name] = { btn = btn, setActive = setActive, label = label }
		return setActive
	end
	for i, name in ipairs(buttonNames) do
		local text = buttonTexts[i]
		local callback
		if name == "DropBR" then
			callback = function(setActive)
				if autoBatEnabled then
					return
				end
				setActive(true)
				executeDropWithToggle(function(v)
					if dropBrainrotSetVisual then
						dropBrainrotSetVisual(v)
					end
				end)
				task.delay(0.3, function()
					setActive(false)
				end)
			end
		elseif name == "AutoLeft" then
			callback = function(setActive)
				autoLeftEnabled = not autoLeftEnabled
				setActive(autoLeftEnabled)
				if autoLeftEnabled then
					startAutoLeft()
				else
					stopAutoLeft()
				end
				if autoLeftSetVisual then
					autoLeftSetVisual(autoLeftEnabled)
				end
			end
		elseif name == "AutoBat" then
			callback = function(setActive)
				if not autoBatEnabled then
					enableAutoBat()
				else
					disableAutoBat()
				end
				setActive(autoBatEnabled)
			end
		elseif name == "AutoRight" then
			callback = function(setActive)
				autoRightEnabled = not autoRightEnabled
				setActive(autoRightEnabled)
				if autoRightEnabled then
					startAutoRight()
				else
					stopAutoRight()
				end
				if autoRightSetVisual then
					autoRightSetVisual(autoRightEnabled)
				end
			end
		elseif name == "TpDown" then
			callback = function(setActive)
				doTpDown()
				setActive(true)
				task.delay(0.2, function()
					setActive(false)
				end)
			end
		elseif name == "Carry" then
			callback = function(setActive)
				if not speedMode then
					speedMode = true
					laggerToggled = false
					laggerCarryToggled = false
					setActive(true)
					if buttons.Lagger1 and buttons.Lagger1.setActive then
						buttons.Lagger1.setActive(false)
					end
					if buttons.Lagger2 and buttons.Lagger2.setActive then
						buttons.Lagger2.setActive(false)
					end
				else
					speedMode = false
					setActive(false)
				end
				refreshSpeedModeLabel()
				if _G.__RivalHubApplySpeedNow then
					pcall(_G.__RivalHubApplySpeedNow)
				end
			end
		elseif name == "Lagger1" then
			callback = function(setActive)
				if speedMode then
					speedMode = false
					if mobSetCarry then
						mobSetCarry(false)
					end
				end
				if not laggerToggled then
					laggerToggled = true
					laggerCarryToggled = false
					setActive(true)
					if buttons.Lagger2 and buttons.Lagger2.setActive then
						buttons.Lagger2.setActive(false)
					end
				else
					laggerToggled = false
					setActive(false)
				end
				refreshSpeedModeLabel()
				if _G.__RivalHubApplySpeedNow then
					pcall(_G.__RivalHubApplySpeedNow)
				end
			end
		elseif name == "Lagger2" then
			callback = function(setActive)
				if speedMode then
					speedMode = false
					if mobSetCarry then
						mobSetCarry(false)
					end
				end
				if not laggerCarryToggled then
					laggerCarryToggled = true
					laggerToggled = false
					setActive(true)
					if buttons.Lagger1 and buttons.Lagger1.setActive then
						buttons.Lagger1.setActive(false)
					end
				else
					laggerCarryToggled = false
					laggerToggled = false
					setActive(false)
				end
				refreshSpeedModeLabel()
				if _G.__RivalHubApplySpeedNow then
					pcall(_G.__RivalHubApplySpeedNow)
				end
			end
		elseif name == "BatV2" then
			callback = function(setActive)
				if not _G.__RivalHubIsBatV2() then
					_G.__RivalHubStartBatV2()
					setActive(true)
				else
					_G.__RivalHubStopBatV2()
					setActive(false)
				end
				if _G.__RivalHubBatSetVisual then
					pcall(_G.__RivalHubBatSetVisual, _G.__RivalHubIsBatV2() == true)
				end
			end
		elseif name == "BatTP" then
			callback = function(setActive)
				local on = not (TPBatState and TPBatState.enabled)
				if tpBatSetEnabled then
					pcall(tpBatSetEnabled, on)
				end
				setActive(TPBatState and TPBatState.enabled or false)
			end
		elseif name == "InstantReset" then
			callback = function(setActive)
				local run = _G.__ZeyHubbRunInstantReset
				if type(run) == "function" then
					setActive(true)
					pcall(run)
					task.delay(0.35, function()
						setActive(false)
					end)
				else
					setActive(false)
					warn("[ZeyHubb] Instant Reset engine is not ready.")
				end
			end
		end
		do
			local _zeyHunterBat = {
				enabled = false,
				connection = nil,
				characterConnection = nil,
				target = nil,
				lastScan = 0,
				swingBusy = false,
				savedAutoRotate = nil,
				proxyPart = nil,
				proxyWeld = nil,
				characterGlow = nil,
			}
			local function _zeyHunterSetCharacterGlow(character, enabled)
				if _zeyHunterBat.characterGlow then
					pcall(function()
						_zeyHunterBat.characterGlow:Destroy()
					end)
					_zeyHunterBat.characterGlow = nil
				end
				if not enabled or not character or not character.Parent then
					return
				end
				local glow = Instance.new("Highlight")
				glow.Name = "ZeyHubbBatAimbotGlow"
				glow.Adornee = character
				glow.Enabled = true
				glow.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				glow.FillColor = Color3.fromRGB(148, 150, 153)
				glow.FillTransparency = 0.72
				glow.OutlineColor = Color3.fromRGB(202, 204, 207)
				glow.OutlineTransparency = 0
				glow.Parent = character
				_zeyHunterBat.characterGlow = glow
			end
			local function _zeyHunterFindBat()
				local character = LP.Character
				if character then
					for _, item in ipairs(character:GetChildren()) do
						if item:IsA("Tool") and (item.Name:lower():find("bat") or item.Name:lower():find("slap")) then
							return item
						end
					end
				end
				local backpack = LP:FindFirstChildOfClass("Backpack")
				if backpack then
					for _, item in ipairs(backpack:GetChildren()) do
						if item:IsA("Tool") and (item.Name:lower():find("bat") or item.Name:lower():find("slap")) then
							return item
						end
					end
				end
				return nil
			end
			local function _zeyHunterCleanupProxy()
				if _zeyHunterBat.proxyWeld then
					pcall(function()
						_zeyHunterBat.proxyWeld:Destroy()
					end)
				end
				if _zeyHunterBat.proxyPart then
					pcall(function()
						_zeyHunterBat.proxyPart:Destroy()
					end)
				end
				_zeyHunterBat.proxyWeld, _zeyHunterBat.proxyPart = nil, nil
			end
			local function _zeyHunterCreateProxy()
				_zeyHunterCleanupProxy()
				local character = LP.Character
				local root = character and character:FindFirstChild("HumanoidRootPart")
				if not root then
					return
				end
				local proxy = Instance.new("Part")
				proxy.Name = "AMIRIBatAimbotProxy"
				proxy.Size = Vector3.new(1, 1, 1)
				proxy.Transparency = 1
				proxy.CanCollide = false
				proxy.Massless = true
				proxy.Parent = character
				local weld = Instance.new("Weld")
				weld.Part0 = root
				weld.Part1 = proxy
				weld.C0 = CFrame.new()
				weld.Parent = proxy
				_zeyHunterBat.proxyPart, _zeyHunterBat.proxyWeld = proxy, weld
			end
			local function _zeyHunterClosestTarget(root)
				local now = tick()
				if now - _zeyHunterBat.lastScan < 0.10 and _zeyHunterBat.target and _zeyHunterBat.target.Parent then
					local h = _zeyHunterBat.target.Parent:FindFirstChildOfClass("Humanoid")
					if h and h.Health > 0 then
						return _zeyHunterBat.target
					end
				end
				_zeyHunterBat.lastScan = now
				local closest, best = nil, math.huge
				for _, player in ipairs(Players:GetPlayers()) do
					if player ~= LP then
						local character = player.Character
						local targetRoot = character and character:FindFirstChild("HumanoidRootPart")
						local targetHum = character and character:FindFirstChildOfClass("Humanoid")
						if targetRoot and targetHum and targetHum.Health > 0 then
							local distance = (targetRoot.Position - root.Position).Magnitude
							if distance < best then
								best, closest = distance, targetRoot
							end
						end
					end
				end
				_zeyHunterBat.target = closest
				return closest
			end
			local function _zeyHunterSwing()
				if _zeyHunterBat.swingBusy then
					return
				end
				_zeyHunterBat.swingBusy = true
				task.spawn(function()
					local character = LP.Character
					if character then
						local humanoid = character:FindFirstChildOfClass("Humanoid")
						local bat = character:FindFirstChildOfClass("Tool")
						if not bat or not (bat.Name:lower():find("bat") or bat.Name:lower():find("slap")) then
							bat = _zeyHunterFindBat()
						end
						if bat then
							if bat.Parent ~= character and humanoid then
								pcall(function()
									humanoid:EquipTool(bat)
								end)
								task.wait(0.05)
							end
							local remote
							for _, descendant in ipairs(bat:GetDescendants()) do
								if descendant:IsA("RemoteEvent") then
									remote = descendant
									break
								end
							end
							if remote then
								pcall(function()
									remote:FireServer()
								end)
								task.wait(0.12)
								pcall(function()
									remote:FireServer()
								end)
							else
								pcall(function()
									bat:Activate()
								end)
								task.wait(0.12)
								pcall(function()
									bat:Activate()
								end)
							end
						end
					end
					task.delay(0.08, function()
						_zeyHunterBat.swingBusy = false
					end)
				end)
			end
			local function _zeyHunterStop()
				_zeyHunterBat.enabled = false
				_G.__RivalHubBatAimbotIsEnabled = false
				if type(_G.__ZeyHubbBatAuraRefresh) == "function" then
					task.defer(_G.__ZeyHubbBatAuraRefresh)
				elseif BatAura and BatAura.refresh then
					task.defer(BatAura.refresh)
				end
				if _zeyHunterBat.connection then
					_zeyHunterBat.connection:Disconnect()
					_zeyHunterBat.connection = nil
				end
				if _zeyHunterBat.characterConnection then
					_zeyHunterBat.characterConnection:Disconnect()
					_zeyHunterBat.characterConnection = nil
				end
				local character = LP.Character
				_zeyHunterSetCharacterGlow(character, false)
				local humanoid = character and character:FindFirstChildOfClass("Humanoid")
				local root = character and character:FindFirstChild("HumanoidRootPart")
				if humanoid then
					humanoid.AutoRotate = (_zeyHunterBat.savedAutoRotate == nil) and true
						or _zeyHunterBat.savedAutoRotate
					humanoid.PlatformStand = false
				end
				if root then
					root.AssemblyAngularVelocity = Vector3.zero
				end
				_zeyHunterBat.savedAutoRotate = nil
				_zeyHunterBat.target = nil
				_zeyHunterBat.swingBusy = false
				_zeyHunterCleanupProxy()
				if _G.__RivalHubBatAimbotSetVisual then
					pcall(_G.__RivalHubBatAimbotSetVisual, false)
				end
				return false
			end
			local function _zeyHunterStart()
				if _zeyHunterBat.enabled then
					return true
				end
				if type(disableAutoBat) == "function" and autoBatEnabled then
					pcall(disableAutoBat)
				end
				if type(stopAimbotAdapt) == "function" then
					pcall(stopAimbotAdapt)
				end
				if type(_suppressBodyLock) == "function" then
					pcall(_suppressBodyLock)
				end
				_zeyHunterBat.enabled = true
				_G.__RivalHubBatAimbotIsEnabled = true
				do
					local _arf = _G.__ZeyHubbBatAuraRefresh
					if type(_arf) == "function" then
						pcall(_arf)
						task.defer(_arf)
					elseif BatAura and BatAura.refresh then
						pcall(BatAura.refresh)
						task.defer(BatAura.refresh)
					end
				end
				local initialCharacter = LP.Character
				local initialHumanoid = initialCharacter and initialCharacter:FindFirstChildOfClass("Humanoid")
				if initialHumanoid then
					_zeyHunterBat.savedAutoRotate = initialHumanoid.AutoRotate
					initialHumanoid.AutoRotate = false
				end
				_zeyHunterSetCharacterGlow(initialCharacter, true)
				_zeyHunterBat.characterConnection = LP.CharacterAdded:Connect(function(character)
					task.wait(0.15)
					if not _zeyHunterBat.enabled then
						return
					end
					_zeyHunterSetCharacterGlow(character, true)
					if type(_G.__ZeyHubbBatAuraRefresh) == "function" then
						pcall(_G.__ZeyHubbBatAuraRefresh)
					end
					local humanoid = character:FindFirstChildOfClass("Humanoid")
					if humanoid then
						_zeyHunterBat.savedAutoRotate = humanoid.AutoRotate
						humanoid.AutoRotate = false
					end
					_zeyHunterBat.target = nil
				end)
				_zeyHunterBat.connection = RunService.RenderStepped:Connect(function()
					if not _zeyHunterBat.enabled then
						return
					end
					local character = LP.Character
					local root = character and character:FindFirstChild("HumanoidRootPart")
					local humanoid = character and character:FindFirstChildOfClass("Humanoid")
					if not root or not humanoid or humanoid.Health <= 0 then
						return
					end
					if not _zeyHunterBat.proxyPart or _zeyHunterBat.proxyPart.Parent ~= character then
						_zeyHunterCreateProxy()
					end
					local bat = _zeyHunterFindBat()
					if bat and bat.Parent ~= character then
						local cur = character:FindFirstChildOfClass("Tool")
						if not (cur and isMedusaOrStoneTool(cur)) then
							pcall(function()
								humanoid:EquipTool(bat)
							end)
						end
					end
					local target = _zeyHunterClosestTarget(root)
					if not target then
						humanoid.AutoRotate = true
						root.AssemblyAngularVelocity = Vector3.zero
						return
					end
					humanoid.AutoRotate = false
					local targetVelocity = target.AssemblyLinearVelocity
					local leadTime = math.clamp(targetVelocity.Magnitude / 130, 0.05, 0.15)
					local aimPosition = target.Position + targetVelocity * leadTime + Vector3.new(0, 1, 0)
					local look = aimPosition - root.Position
					local flatLook = Vector3.new(look.X, 0, look.Z)
					if look.Magnitude > 0.01 and flatLook.Magnitude > 0.01 then
						local targetYaw = math.deg(math.atan2(-flatLook.X, -flatLook.Z))
						local yawDelta = (targetYaw - root.Orientation.Y + 180) % 360 - 180
						local targetPitch = math.deg(math.atan2(look.Y, flatLook.Magnitude))
						local pitchDelta = (targetPitch - root.Orientation.X + 180) % 360 - 180
						local yawRate = math.clamp(math.rad(yawDelta) * 285, -40, 40)
						local pitchRate = math.clamp(math.rad(pitchDelta) * 285, -40, 40)
						local yawRad = math.rad(root.Orientation.Y)
						local rightAxis = Vector3.new(math.cos(yawRad), 0, -math.sin(yawRad))
						root.AssemblyAngularVelocity = Vector3.new(0, yawRate, 0) + rightAxis * pitchRate
					else
						root.AssemblyAngularVelocity = Vector3.zero
					end
					local direction = look.Magnitude > 0.01 and look.Unit or Vector3.zero
					local standPosition = aimPosition - direction + Vector3.new(0, 1.6, 0)
					local move = standPosition - root.Position
					local horizontal = Vector3.new(move.X, 0, move.Z)
					local speed = math.clamp(tonumber(BAT_AIMBOT_SPEED) or 58, 1, 200)
					local horizontalVelocity = horizontal.Magnitude > 0.1 and horizontal.Unit * speed or Vector3.zero
					local verticalVelocity = math.abs(move.Y) > 0.1 and Vector3.new(0, math.sign(move.Y) * 52, 0)
						or Vector3.new(0, -2, 0)
					root.AssemblyLinearVelocity = horizontalVelocity + verticalVelocity
					if horizontal.Magnitude > 0.5 then
						humanoid:Move(horizontal.Unit, false)
					end
					if (target.Position - root.Position).Magnitude < 6 then
						_zeyHunterSwing()
					end
				end)
				if _G.__RivalHubBatAimbotSetVisual then
					pcall(_G.__RivalHubBatAimbotSetVisual, true)
				end
				return true
			end
			_G.__RivalHubBatAimbotToggle = function()
				if _zeyHunterBat.enabled then
					return _zeyHunterStop()
				end
				return _zeyHunterStart()
			end
			_G.__RivalHubBatAimbotStop = _zeyHunterStop
			_G.__ZeyHubbBatAimbotToggle = _G.__RivalHubBatAimbotToggle
		end
		if name == "BatAimbot" then
			callback = function(setActive)
				local toggle = _G.__RivalHubBatAimbotToggle
				if type(toggle) == "function" then
					local ok, res = pcall(toggle)
					if ok then
						setActive(res == true)
					else
						setActive(false)
						warn("[ZeyHubb.vs] Bat Aimbot module failed: " .. tostring(res))
					end
				else
					setActive(false)
					warn("[ZeyHubb.vs] Bat Aimbot engine is not integrated; button/keybind UI is ready.")
				end
			end
		end
		local setActive = createButton(name, text, i - 1, true, callback)
		if name == "AutoBat" then
			mobSetAutoBat = setActive
		end
		if name == "AutoLeft" then
			mobSetAutoLeft = setActive
		end
		if name == "AutoRight" then
			mobSetAutoRight = setActive
		end
		if name == "DropBR" then
			mobSetDropBR = setActive
		end
		if name == "BatAimbot" then
			mobSetBatAimbot = setActive
		end
		if name == "TpDown" then
			mobSetTpDown = setActive
		end
		if name == "Carry" then
			mobSetCarry = setActive
		end
		if name == "Lagger1" then
			mobSetLagger1 = setActive
		end
		if name == "Lagger2" then
			mobSetLagger2 = setActive
		end
		if name == "BatV2" then
			mobSetBatV2 = setActive
		end
		if name == "BatTP" then
			mobSetBatTP = setActive
		end
	end
	_G.__RivalHubRefreshBatLabel = function()
		local b = buttons.BatV2
		if b and b.label then
			b.label.Text = (_G.__RivalHubBatVersion == "v3") and "BAT\nV3" or "BAT\nV2"
		end
	end
	pcall(_G.__RivalHubRefreshBatLabel)
	if buttons.AutoBat and buttons.AutoBat.setActive then
		buttons.AutoBat.setActive(autoBatEnabled)
	end
	if buttons.AutoLeft and buttons.AutoLeft.setActive then
		buttons.AutoLeft.setActive(autoLeftEnabled)
	end
	if buttons.AutoRight and buttons.AutoRight.setActive then
		buttons.AutoRight.setActive(autoRightEnabled)
	end
	if buttons.Carry and buttons.Carry.setActive then
		buttons.Carry.setActive(speedMode)
	end
	if buttons.Lagger1 and buttons.Lagger1.setActive then
		buttons.Lagger1.setActive(laggerToggled)
	end
	if buttons.Lagger2 and buttons.Lagger2.setActive then
		buttons.Lagger2.setActive(laggerCarryToggled)
	end
	if buttons.BatV2 and buttons.BatV2.setActive then
		buttons.BatV2.setActive(_G.__RivalHubIsBatV2 and _G.__RivalHubIsBatV2() or false)
	end
	if buttons.BatTP and buttons.BatTP.setActive then
		buttons.BatTP.setActive(TPBatState and TPBatState.enabled or false)
	end
	if buttons.InstantReset and buttons.InstantReset.setActive then
		buttons.InstantReset.btn.Visible = true
		buttons.InstantReset.setActive(false)
	else
		warn("[ZeyHubb] Instant Reset floating button was not created.")
	end
	pcall(function()
		local bv = buttons.BatV2 and buttons.BatV2.btn
		local bt = buttons.BatTP and buttons.BatTP.btn
		if bv and bt then
			local gap = 8
			local placeRight = bv.Position.X.Offset + BTN_W + gap
			local placeY = bv.Position.Y.Offset
			local saved = savedButtonPositions["BatTP"]
			local near = false
			if saved and type(saved.X) == "number" and type(saved.Y) == "number" then
				local dx = math.abs((saved.X or 0) - bv.Position.X.Offset)
				local dy = math.abs((saved.Y or 0) - bv.Position.Y.Offset)
				if dx < 200 and dy < 100 then
					near = true
				end
			end
			if not near then
				bt.Position = UDim2.new(0, placeRight, 0, placeY)
				savedButtonPositions["BatTP"] = { X = placeRight, Y = placeY }
			end
		end
	end)
	pcall(function()
		local cam = Workspace.CurrentCamera
		local viewport = cam and cam.ViewportSize or Vector2.new(390, 800)
		local gap, margin = 8, 12
		local names = {
			"DropBR",
			"AutoRight",
			"AutoBat",
			"AutoLeft",
			"BatAimbot",
			"TpDown",
			"Carry",
			"Lagger1",
			"Lagger2",
			"InstantReset",
			"BatTP",
			"BatV2",
		}
		local function put(name, x, y)
			local item = buttons[name]
			local btn = item and item.btn
			if not btn then
				return
			end
			local saved = savedButtonPositions[name]
			if type(saved) == "table" and type(saved.X) == "number" and type(saved.Y) == "number" then
				local sx = math.clamp(saved.X, 0, math.max(0, viewport.X - BTN_W))
				local sy = math.clamp(saved.Y, 0, math.max(0, viewport.Y - BTN_H))
				btn.Position = UDim2.new(0, sx, 0, sy)
				savedButtonPositions[name] = { X = sx, Y = sy }
				return
			end
			x = math.clamp(x, 0, math.max(0, viewport.X - BTN_W))
			y = math.clamp(y, 0, math.max(0, viewport.Y - BTN_H))
			btn.Position = UDim2.new(0, x, 0, y)
			savedButtonPositions[name] = { X = x, Y = y }
		end
		if viewport.X >= 900 then
			local totalW = 6 * BTN_W + 5 * gap
			local startX = math.max(margin, viewport.X - totalW - margin)
			local topY = math.max(margin, 24)
			local actionX = startX + 4 * (BTN_W + gap)
			put("InstantReset", startX, topY + BTN_H + gap)
			put(startX + (BTN_W + gap), topY + BTN_H + gap)
			put("BatTP", startX + 2 * (BTN_W + gap), topY + BTN_H + gap)
			put("BatV2", startX + 3 * (BTN_W + gap), topY + BTN_H + gap)
			local grid = {
				{ "DropBR", "AutoRight" },
				{ "AutoBat", "AutoLeft" },
				{ "BatAimbot", "Carry" },
				{ "TpDown", "Lagger1" },
				{ "Lagger2", "InstantReset" },
			}
			for r, pair in ipairs(grid) do
				put(pair[1], actionX, topY + (r - 1) * (BTN_H + gap))
				put(pair[2], actionX + BTN_W + gap, topY + (r - 1) * (BTN_H + gap))
			end
		else
			local startX = math.max(margin, viewport.X - (2 * BTN_W + gap) - margin)
			local startY = math.max(margin, 24)
			for i, name in ipairs(names) do
				local index = i - 1
				local col = index % 2
				local row = math.floor(index / 2)
				put(name, startX + col * (BTN_W + gap), startY + row * (BTN_H + gap))
			end
		end
	end)
	task.defer(applyMobileButtonVisibility)
	return panel
end
function updateUIFromLoaded()
	task.wait()
	pcall(applyMobileButtonVisibility)
	if normalBox then
		normalBox.Text = tostring(NS)
	end
	if carryBox then
		carryBox.Text = tostring(CS)
	end
	if radInput then
		radInput.Text = tostring(CONFIG.STEAL_RANGE)
	end
	if laggerBox then
		laggerBox.Text = tostring(LAGGER_SPEED)
	end
	if lagger2Box then
		lagger2Box.Text = tostring(LAGGER_CARRY_SPEED)
	end
	if batSpeedBox then
		batSpeedBox.Text = tostring(BYPASS_AIMBOT_SPEED)
	end
	if uiScaleBox then
		uiScaleBox.Text = tostring(uiScaleValue)
	end
	if stealBarScaleBox then
		stealBarScaleBox.Text = tostring(_floor((stealBarScale or 1) * 100 + 0.5))
	end
	if pbScale then
		pbScale.Scale = stealBarScale or 1
	end
	if dropModeBtnRef then
		dropModeBtnRef.Text = dropMode == 1 and "Fling" or "Jump Drop"
	end
	if bodyLockRangeBox then
		bodyLockRangeBox.Text = tostring(bodyLockRange)
	end
	if infJumpModeBtn then
		infJumpModeBtn.Text = string.upper(InfiniteJump.mode == "manual" and "manual" or "hold")
	end
	if autoStealModeBtn then
		autoStealModeBtn.Text = tostring(autoStealMode or "73") .. "%"
	end
	refreshSpeedModeLabel()
	local savedInfJumpEnabled = InfiniteJump.enabled == true
	InfiniteJump.stop()
	if savedInfJumpEnabled then
		InfiniteJump.start()
		if infJumpSetVisual then
			infJumpSetVisual(true)
		end
	elseif infJumpSetVisual then
		infJumpSetVisual(false)
	end
	for _, ref in ipairs(keyButtonRefs) do
		local entry = ref.entry
		local label = (entry.gp and entry.gp.Name) or (entry.kb and entry.kb.Name) or "None"
		ref.btn.Text = label
	end
	if savedProgressBarPos and pbFrame then
		pbFrame.Position = UDim2.new(
			savedProgressBarPos.XScale or 0.5,
			savedProgressBarPos.XOffset or -160,
			savedProgressBarPos.YScale or 0.80,
			savedProgressBarPos.YOffset or 0
		)
	end
	applyBackgroundMode()
	applyFloatingButtonScale()
	if setSmallButtonsVisual then
		setSmallButtonsVisual()
	end
	if uiLocked and setLockUIVisual then
		setLockUIVisual(true)
	end
	if _G.updateBatVersionUI then
		pcall(_G.updateBatVersionUI, _G.__RivalHubBatVersion or "v2")
	end
	if _G.__RivalHubRefreshBatLabel then
		pcall(_G.__RivalHubRefreshBatLabel)
	end
	if antiRagdollMode == "v1" or antiRagdollMode == "v2" then
		if _G.updateAntiRagdollUI then
			_G.updateAntiRagdollUI(antiRagdollMode)
		end
		setAntiRagdollMode(antiRagdollMode)
	else
		if _G.updateAntiRagdollUI then
			_G.updateAntiRagdollUI("off")
		end
	end
	if antiDieEnabled then
		if setAntiDieVisual then
			setAntiDieVisual(true)
		end
		AntiDieModule.start()
	else
		if setAntiDieVisual then
			setAntiDieVisual(false)
		end
	end
	if antiBatEnabled then
		if setAntiBatVisual then
			setAntiBatVisual(true)
		end
		startAntiBat()
	else
		if setAntiBatVisual then
			setAntiBatVisual(false)
		end
	end
	if antiFlingEnabled then
		if setAntiFlingVisual then
			setAntiFlingVisual(true)
		end
		startAntiFling()
	else
		if setAntiFlingVisual then
			setAntiFlingVisual(false)
		end
		stopAntiFling()
	end
	if CONFIG.AUTO_STEAL_ENABLED and setInstaGrab then
		setInstaGrab(true)
		pcall(startAutoSteal)
	end
	if medusaCounterEnabled then
		if setMedusaVisual then
			setMedusaVisual(true)
		end
		if LP.Character then
			setupMedusaCounter(LP.Character)
		end
	else
		if setMedusaVisual then
			setMedusaVisual(false)
		end
		stopMedusaCounter()
	end
	if batCounterEnabled and setBatCounterVisual then
		setBatCounterVisual(true)
		startBatCounter()
	end
	if unwalkEnabled and setUnwalkVisual then
		setUnwalkVisual(true)
		task.spawn(function()
			task.wait(0.5)
			startUnwalk()
		end)
	end
	if antiLagEnabled then
		if setAntiLagVisual then
			setAntiLagVisual(true)
		end
		enableAntiLag()
	else
		if setAntiLagVisual then
			setAntiLagVisual(false)
		end
		disableAntiLag()
	end
	if espEnabled then
		toggleESP(true)
		if setESPVIsual then
			setESPVIsual(true)
		end
	else
		toggleESP(false)
		if setESPVIsual then
			setESPVIsual(false)
		end
	end
	if espLineEnabled then
		if setESPLineVisual then
			setESPLineVisual(true)
		end
		startESPLine()
	else
		if setESPLineVisual then
			setESPLineVisual(false)
		end
		stopESPLine()
	end
	if vividGraphicsEnabled then
		enableVividGraphics()
		if setVividVisual then
			setVividVisual(true)
		end
	else
		disableVividGraphics()
		if setVividVisual then
			setVividVisual(false)
		end
	end
	if stretchEnabled then
		enableStretch()
		if _G.stretchToggleSetter then
			_G.stretchToggleSetter(true)
		end
	else
		if _G.stretchToggleSetter then
			_G.stretchToggleSetter(false)
		end
	end
	if mobSetAutoBat then
		mobSetAutoBat(autoBatEnabled)
	end
	if mobSetAutoLeft then
		mobSetAutoLeft(autoLeftEnabled)
	end
	if mobSetAutoRight then
		mobSetAutoRight(autoRightEnabled)
	end
	if mobSetCarry then
		mobSetCarry(speedMode)
	end
	if mobSetLagger1 then
		mobSetLagger1(laggerToggled)
	end
	if mobSetLagger2 then
		mobSetLagger2(laggerCarryToggled)
	end
	if mobSetBatV2 then
		mobSetBatV2(_G.__RivalHubIsBatV2 and _G.__RivalHubIsBatV2() or false)
	end
	if bodyLockEnabled and bodyLockSetVisual then
		if _blSuppressCount == 0 then
			bodyLockSetVisual(true)
			startBodyLock()
		else
			bodyLockSetVisual(false)
		end
	end
	if mirrorTPSetVisual then
		mirrorTPEnabled = _G.__ZeyHubbMirrorTPEnabled ~= false
		pcall(mirrorTPSetVisual, mirrorTPEnabled)
	end
	if autoTPDownSetVisual then
		autoTPDownWithBatAimbot = _G.__ZeyHubbAutoTPDownEnabled == true
		pcall(autoTPDownSetVisual, autoTPDownWithBatAimbot)
	end
	if setAutoStealBarVisual then
		pcall(setAutoStealBarVisual, showAutoStealBar ~= false)
	end
	pcall(applyBackgroundMode)
	if _G.__ZeyHubbShowBgSetVisual then
		pcall(_G.__ZeyHubbShowBgSetVisual, showMenuBackground ~= false)
	end
	updateProgressBarVisibility()
	startEnemySpeed()
	toggleLockUI(uiLocked)
	mobileButtonsLocked = uiLocked == true
	pcall(function()
		applyOutfitByIndex(currentOutfitIndex)
	end)
	if outfitSelectorLabel and OUTFITS[currentOutfitIndex] then
		outfitSelectorLabel.Text = OUTFITS[currentOutfitIndex].label
	end
	if tronTrailEnabled then
		if _G.__ZeyHubbSetTronTrail then
			pcall(_G.__ZeyHubbSetTronTrail, true)
		end
		if _G.__ZeyHubbTronTrailSetVisual then
			pcall(_G.__ZeyHubbTronTrailSetVisual, true)
		end
	else
		if _G.__ZeyHubbSetTronTrail then
			pcall(_G.__ZeyHubbSetTronTrail, false)
		end
		if _G.__ZeyHubbTronTrailSetVisual then
			pcall(_G.__ZeyHubbTronTrailSetVisual, false)
		end
	end
	if _G.__ZeyHubbApplySpinSettings then
		task.defer(function()
			task.wait(0.15)
			pcall(_G.__ZeyHubbApplySpinSettings)
		end)
	end
end
local _bootErrors = {}
local function _bootSection(name, fn)
	print("[Rival Hub Boot] Iniciando:", name)
	local ok, err = pcall(fn)
	if not ok then
		print("[Rival Hub Boot] FALLÓ:", name, tostring(err))
		table.insert(_bootErrors, { name = name, err = tostring(err) })
		warn("[Rival Hub Boot] Error en '" .. name .. "': " .. tostring(err))
	else
		print("[Rival Hub Boot] OK:", name)
	end
	return ok
end
_bootSection("buildGui", function()
	buildGui()
end)
if gui and main then
	pcall(function()
		gui.Enabled = false
		main.Visible = false
		if miniBtn then
			miniBtn.Visible = false
		end
		if pbFrame then
			pbFrame.Visible = false
		end
	end)
	_bootSection("loadAllSettings", function()
		if loadAllSettings() then
			updateUIFromLoaded()
			if _G.__ZeyHubbHeadlessApply then
				pcall(_G.__ZeyHubbHeadlessApply, _G.__ZeyHubbHeadlessEnabled == true)
			end
			if _G.__ZeyHubbHeadlessSetVisual then
				pcall(_G.__ZeyHubbHeadlessSetVisual, _G.__ZeyHubbHeadlessEnabled == true)
			end
			if _G.__ZeyHubbKorbloxApply then
				pcall(_G.__ZeyHubbKorbloxApply, _G.__ZeyHubbKorbloxEnabled == true)
			end
			if _G.__ZeyHubbKorbloxSetVisual then
				pcall(_G.__ZeyHubbKorbloxSetVisual, _G.__ZeyHubbKorbloxEnabled == true)
			end
			if _G.__ZeyHubbInstantResetRefreshSelector then
				pcall(_G.__ZeyHubbInstantResetRefreshSelector)
			end
		end
	end)
	_bootSection("applyFirstRunDefaults", function()
		if tronTrailEnabled then
			if _G.__ZeyHubbSetTronTrail then
				pcall(_G.__ZeyHubbSetTronTrail, true)
			end
			if _G.__ZeyHubbTronTrailSetVisual then
				pcall(_G.__ZeyHubbTronTrailSetVisual, true)
			end
		end
		if dropModeBtnRef then
			dropModeBtnRef.Text = dropMode == 1 and "Fling" or "Jump Drop"
		end
		ragdollTimerEnabled = true
		if _G.__ZeyHubbRagdollTimerSet then
			pcall(_G.__ZeyHubbRagdollTimerSet, true)
		end
		if _G.__ZeyHubbRagdollTimerVisualSet then
			pcall(_G.__ZeyHubbRagdollTimerVisualSet, true)
		end
	end)
	_bootSection("createMobilePanel", function()
		MobilePanel = createMobilePanel()
		if MobilePanel then
			MobilePanel.Enabled = false
		end
	end)
	if hideButtonsEnabled then
		_bootSection("applyHideButtons", function()
			applyHideButtons(true)
			if setHideButtonsVisual then
				setHideButtonsVisual(true)
			end
		end)
	end
	_bootSection("localizeRivalHubInterface", function()
		if gui then
			localizeRivalHubInterface(gui)
		end
		if MobilePanel then
			localizeRivalHubInterface(MobilePanel)
		end
	end)
	pcall(function()
		if gui then
			gui.Enabled = true
		end
		if main then
			main.Visible = true
			local s = main:FindFirstChildOfClass("UIScale")
			if s then
				s.Scale = (uiScaleValue or 78) / 100
			end
		end
		if pbFrame then
			pbFrame.Visible = showAutoStealBar ~= false
		end
		if MobilePanel then
			MobilePanel.Enabled = true
		end
	end)
	if LP.Character then
		task.spawn(function()
			task.wait(0.1)
			if waitForCharReady(LP.Character, 5) then
				pcall(function()
					captureOriginalAppearance(LP.Character)
				end)
				pcall(function()
					setupMovementAndIndicators(LP.Character)
				end)
				if currentAnimPack ~= "Off" then
					pcall(function()
						startAnimPack(currentAnimPack)
					end)
				end
				pcall(function()
					applyOutfitByIndex(currentOutfitIndex)
				end)
			end
		end)
	end
	if #_bootErrors > 0 then
		task.defer(function()
			pcall(function()
				local env = (getgenv and getgenv()) or _G
				local writeFn = env.writefile or (syn and syn.writefile)
				if type(writeFn) == "function" then
					local log = "[Rival Hub Boot Errors] " .. os.date("%Y-%m-%d %H:%M:%S") .. "\n"
					for _, e in ipairs(_bootErrors) do
						log = log .. e.name .. ": " .. e.err .. "\n"
					end
					pcall(writeFn, "RivalHub_boot_errors.txt", log)
					warn("[ZeyHubb.vs] Errores escritos a RivalHub_boot_errors.txt")
				end
			end)
		end)
		task.defer(function()
			pcall(function()
				local errGui = Instance.new("ScreenGui")
				errGui.Name = "RivalHubBootErrors"
				errGui.ResetOnSpawn = false
				errGui.DisplayOrder = 999
				local okCg, cg = pcall(function()
					return game:GetService("CoreGui")
				end)
				if okCg and cg then
					pcall(function()
						errGui.Parent = cg
					end)
				end
				if not errGui.Parent then
					errGui.Parent = LP:WaitForChild("PlayerGui")
				end
				local frame = Instance.new("Frame", errGui)
				frame.Size = UDim2.new(0, 460, 0, 60 + #_bootErrors * 22)
				frame.Position = UDim2.new(0, 10, 1, -80 - #_bootErrors * 22)
				frame.BackgroundColor3 = Color3.fromRGB(40, 10, 15)
				frame.BorderSizePixel = 0
				Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)
				local stroke = Instance.new("UIStroke", frame)
				stroke.Color = Color3.fromRGB(145, 150, 160)
				stroke.Thickness = 1.5
				local title = Instance.new("TextLabel", frame)
				title.Size = UDim2.new(1, -20, 0, 24)
				title.Position = UDim2.new(0, 10, 0, 8)
				title.BackgroundTransparency = 1
				title.Text = "⚠ ZeyHubb.vs: " .. #_bootErrors .. " sección(es) fallaron"
				title.TextColor3 = Color3.fromRGB(164, 166, 169)
				title.Font = Enum.Font.GothamBold
				title.TextSize = 13
				title.TextXAlignment = Enum.TextXAlignment.Left
				for i, e in ipairs(_bootErrors) do
					local lbl = Instance.new("TextLabel", frame)
					lbl.Size = UDim2.new(1, -20, 0, 18)
					lbl.Position = UDim2.new(0, 10, 0, 34 + (i - 1) * 20)
					lbl.BackgroundTransparency = 1
					lbl.Text = "• " .. e.name .. ": " .. e.err:sub(1, 110)
					lbl.TextColor3 = Color3.fromRGB(215, 217, 220)
					lbl.Font = Enum.Font.Code
					lbl.TextSize = 10
					lbl.TextXAlignment = Enum.TextXAlignment.Left
					lbl.TextTruncate = Enum.TextTruncate.AtEnd
				end
				local copyBtn = Instance.new("TextButton", frame)
				copyBtn.Size = UDim2.new(0, 100, 0, 22)
				copyBtn.Position = UDim2.new(0, 10, 1, -30)
				copyBtn.BackgroundColor3 = Color3.fromRGB(80, 20, 30)
				copyBtn.Text = "COPIAR LOG"
				copyBtn.TextColor3 = Color3.fromRGB(255, 200, 200)
				copyBtn.Font = Enum.Font.GothamBold
				copyBtn.TextSize = 11
				copyBtn.BorderSizePixel = 0
				Instance.new("UICorner", copyBtn).CornerRadius = UDim.new(0, 6)
				copyBtn.Activated:Connect(function()
					local buf = ""
					for _, e in ipairs(_bootErrors) do
						buf = buf .. e.name .. ": " .. e.err .. "\n"
					end
					pcall(function()
						if setclipboard then
							setclipboard(buf)
						end
					end)
					copyBtn.Text = "¡COPIADO!"
					task.delay(1.2, function()
						copyBtn.Text = "COPIAR LOG"
					end)
				end)
				local closeBtn = Instance.new("TextButton", frame)
				closeBtn.Size = UDim2.new(0, 60, 0, 22)
				closeBtn.Position = UDim2.new(1, -70, 1, -30)
				closeBtn.BackgroundColor3 = Color3.fromRGB(80, 20, 30)
				closeBtn.Text = "CERRAR"
				closeBtn.TextColor3 = Color3.fromRGB(255, 200, 200)
				closeBtn.Font = Enum.Font.GothamBold
				closeBtn.TextSize = 11
				closeBtn.BorderSizePixel = 0
				Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)
				closeBtn.Activated:Connect(function()
					pcall(function()
						errGui:Destroy()
					end)
				end)
				task.delay(60, function()
					pcall(function()
						errGui:Destroy()
					end)
				end)
			end)
		end)
	end
else
	warn("[Rival Hub Boot] Fatal: buildGui falló. El script no puede continuar.")
end
if LP and LP.CharacterAdded then
	pcall(function()
		local _respawnQueue = 0
		LP.CharacterAdded:Connect(function(char)
			pcall(function()
				_respawnQueue = _respawnQueue + 1
				local myId = _respawnQueue
				if stealConnection then
					stealConnection:Disconnect()
					stealConnection = nil
				end
				isStealing = false
				_stealLockUntil = 0
				if stopAutoLeft then
					stopAutoLeft()
				end
				if stopAutoRight then
					stopAutoRight()
				end
				if stopBatCounter then
					stopBatCounter()
				end
				if stopMedusaCounter then
					stopMedusaCounter()
				end
				if stopUnwalk then
					stopUnwalk()
				end
				if stopDropBrainrot then
					stopDropBrainrot()
				end
				if autoBatEnabled and disableAutoBat then
					disableAutoBat()
				end
				if bodyLockEnabled and stopBodyLock then
					stopBodyLock()
				end
				local deadline = _tick() + 5
				while
					not char.Parent
					or (not char:FindFirstChild("HumanoidRootPart"))
					or (not char:FindFirstChildOfClass("Humanoid"))
				do
					if _tick() > deadline then
						return
					end
					if myId ~= _respawnQueue then
						return
					end
					task.wait(0.05)
				end
				_hookedVelParts = {}
				local _hrpRespawn = _setupVelChecked(char)
				_hookVelHRP(_hrpRespawn)
				if not _originalAppearance then
					task.defer(function()
						captureOriginalAppearance(char)
					end)
				end
				if setupMovementAndIndicators then
					setupMovementAndIndicators(char)
				end
				if antiRagdollMode == "v1" then
					pcall(function()
						if AntiRagdollV1.isRunning() then
							cacheCharacterV1()
						else
							AntiRagdollV1.start()
						end
					end)
				elseif antiRagdollMode == "v2" then
					pcall(function()
						stopAntiRagdollV2()
						startAntiRagdollV2()
					end)
				end
				if antiBatEnabled then
					startAntiBat()
				end
				if antiFlingEnabled then
					startAntiFling()
				end
				if AntiDieModule.enabled then
					task.defer(function()
						activateOnCharacter(char)
					end)
				end
				if CONFIG.AUTO_STEAL_ENABLED then
					pcall(startAutoSteal)
				end
				if bodyLockEnabled and _blSuppressCount == 0 then
					startBodyLock()
				end
				if medusaCounterEnabled then
					setupMedusaCounter(char)
					if setMedusaVisual then
						setMedusaVisual(true)
					end
				else
					stopMedusaCounter()
					if setMedusaVisual then
						setMedusaVisual(false)
					end
				end
				if batCounterEnabled then
					startBatCounter()
				end
				if unwalkEnabled then
					startUnwalk()
				end
				if currentAnimPack ~= "Off" then
					task.wait(0.3)
					startAnimPack(currentAnimPack)
				end
				updateProgressBarVisibility()
				refreshSpeedModeLabel()
				pcall(function()
					applyOutfitByIndex(currentOutfitIndex)
				end)
				if outfitSelectorLabel and OUTFITS[currentOutfitIndex] then
					outfitSelectorLabel.Text = OUTFITS[currentOutfitIndex].label
				end
			end)
		end)
	end)
end
do
	local _featureWatchLast = 0
	task.spawn(function()
		while true do
			task.wait(1.5)
			pcall(function()
				if not _G.RivalHubRunning then
					return
				end
				if CONFIG and CONFIG.AUTO_STEAL_ENABLED then
					local alive = false
					if stealConnection then
						pcall(function()
							alive = stealConnection.Connected == true
						end)
					end
					if not alive then
						pcall(startAutoSteal)
					end
					if isStealing and _stealLockUntil and _stealLockUntil > 0 and _tick() > _stealLockUntil then
						isStealing = false
						_stealLockUntil = 0
					end
				end
				if antiRagdollMode == "v1" then
					if not AntiRagdollV1.isRunning() then
						pcall(AntiRagdollV1.start)
					else
						pcall(cacheCharacterV1)
					end
				elseif antiRagdollMode == "v2" then
					if not AntiRagdollV2.Enabled or not AntiRagdollV2.Connection then
						pcall(function()
							stopAntiRagdollV2()
							startAntiRagdollV2()
						end)
					end
				end
			end)
		end
	end)
	task.spawn(function()
		while true do
			task.wait(20)
			pcall(function()
				if saveAllSettings then
					saveAllSettings(false)
				end
			end)
		end
	end)
	pcall(function()
		game:BindToClose(function()
			pcall(function()
				if saveAllSettings then
					saveAllSettings(true)
				end
			end)
		end)
	end)
	pcall(function()
		Players.PlayerRemoving:Connect(function(plr)
			if plr == LP then
				pcall(function()
					if saveAllSettings then
						saveAllSettings(true)
					end
				end)
			end
		end)
	end)
	pcall(function()
		local TS = game:GetService("TeleportService")
		if TS and TS.TeleportInitFailed then
		end
		local GuiService = game:GetService("GuiService")
	end)
	pcall(function()
		if LP then
			LP.OnTeleport:Connect(function()
				pcall(function()
					if saveAllSettings then
						saveAllSettings(true)
					end
				end)
			end)
		end
	end)
end
local lastLaggerToggle = 0
local LAGGER_COOLDOWN = 0.3
UIS.InputBegan:Connect(function(input, gpe)
	if _anyKeyListening then
		return
	end
	if input.UserInputType == Enum.UserInputType.Keyboard then
		if gpe or UIS:GetFocusedTextBox() then
			return
		end
	elseif not isGamepadInput(input) then
		return
	end
	if not isBindableInput(input) then
		return
	end
	local kc = input.KeyCode
	if not kc then
		return
	end
	if kbMatch(KB.LaggerMode, kc) then
		if _tick() - lastLaggerToggle >= LAGGER_COOLDOWN then
			lastLaggerToggle = _tick()
			toggleLaggerCycle()
		end
		return
	end
	if kbMatch(KB.CarryToggle, kc) then
		toggleCarryMode()
		return
	end
	if kbMatch(KB.DropBrainrot, kc) then
		if not dropActive then
			if dropBrainrotSetVisual then
				dropBrainrotSetVisual(true)
			end
			executeDropWithToggle(dropBrainrotSetVisual)
		end
		return
	end
	if kbMatch(KB.TPFloor, kc) then
		doTpDown()
		return
	end
	if kbMatch(KB.AutoLeft, kc) then
		autoLeftEnabledReleased = not autoLeftEnabled
		if autoLeftEnabled then
			startAutoLeft()
		else
			stopAutoLeft()
		end
		if autoLeftSetVisual then
			autoLeftSetVisual(autoLeftEnabled)
		end
		if mobSetAutoLeft then
			mobSetAutoLeft(autoLeftEnabled)
		end
		return
	end
	if kbMatch(KB.AutoRight, kc) then
		autoRightEnabled = not autoRightEnabled
		if autoRightEnabled then
			startAutoRight()
		else
			stopAutoRight()
		end
		if autoRightSetVisual then
			autoRightSetVisual(autoRightEnabled)
		end
		if mobSetAutoRight then
			mobSetAutoRight(autoRightEnabled)
		end
		return
	end
	if kbMatch(KB.BatAimbot, kc) then
		local toggle = _G.__RivalHubBatAimbotToggle
		if type(toggle) == "function" then
			local ok, res = pcall(toggle)
			if ok then
				local state = res == true
				if _G.__RivalHubBatAimbotSetVisual then
					pcall(_G.__RivalHubBatAimbotSetVisual, state)
				end
				if mobSetBatAimbot then
					pcall(mobSetBatAimbot, state)
				end
				pcall(saveAllSettings, true)
			else
				warn("[ZeyHubb.vs] Bat Aimbot keybind failed: " .. tostring(res))
			end
		end
		return
	end
	if kbMatch(KB.AutoBat, kc) then
		if not autoBatEnabled then
			enableAutoBat()
			if autoBatSetVisual then
				autoBatSetVisual(true)
			end
			if mobSetAutoBat then
				mobSetAutoBat(true)
			end
		else
			disableAutoBat()
			if autoBatSetVisual then
				autoBatSetVisual(false)
			end
			if mobSetAutoBat then
				mobSetAutoBat(false)
			end
		end
		return
	end
	if kbMatch(KB.TPBat, kc) then
		toggleBatTP()
		return
	end
	if kbMatch(KB.BatV2, kc) then
		if _G.__RivalHubIsBatV2 and _G.__RivalHubIsBatV2() then
			if _G.__RivalHubStopBatV2 then
				pcall(_G.__RivalHubStopBatV2)
			end
			if mobSetBatV2 then
				mobSetBatV2(false)
			end
		else
			if _G.__RivalHubStartBatV2 then
				pcall(_G.__RivalHubStartBatV2)
			end
			if mobSetBatV2 then
				mobSetBatV2(true)
			end
		end
		return
	end
	if kbMatch(KB.InstantReset, kc) then
		local resetFn = _G.__ZeyHubbRunInstantReset
		if type(resetFn) == "function" then
			pcall(resetFn)
		end
		return
	end
	if kbMatch(KB.GuiHide, kc) then
		if main then
			if main.Visible then
				hideGui()
			else
				showGui()
			end
		end
		return
	end
end)
do
	local introGeneration = 0
	local wasHoldingBrainrot = false
	local activeIntroGui = nil
	local function isHoldingBrainrot()
		local char = LP and LP.Character
		if not char then
			return false
		end
		if LP:GetAttribute("Stealing") == true or char:GetAttribute("Stealing") == true then
			return true
		end
		local function nameIsBrainrot(n)
			n = tostring(n or ""):lower()
			if n == "" then
				return false
			end
			if
				n:find("bat", 1, true)
				or n:find("sword", 1, true)
				or n:find("katana", 1, true)
				or n:find("gun", 1, true)
				or n:find("medusa", 1, true)
				or n:find("slap", 1, true)
				or n:find("weapon", 1, true)
				or n:find("bypass", 1, true)
				or n:find("tool", 1, true)
			then
				return false
			end
			return n:find("brainrot", 1, true) ~= nil
				or n:find("animal", 1, true) ~= nil
				or n:find("stolen", 1, true) ~= nil
		end
		for _, entry in ipairs({ "StealHold", "IsCarrying", "Carrying" }) do
			local inst = char:FindFirstChild(entry, true)
			if inst and inst:IsA("BoolValue") and inst.Value == true then
				for _, child in ipairs(char:GetChildren()) do
					if (child:IsA("Tool") or child:IsA("Model")) and nameIsBrainrot(child.Name) then
						return true
					end
				end
			end
		end
		for _, child in ipairs(char:GetChildren()) do
			if (child:IsA("Tool") or child:IsA("Model")) and nameIsBrainrot(child.Name) then
				return true
			end
		end
		return false
	end
	local function playBrainrotIntro(myGeneration)
		if activeIntroGui then
			pcall(function()
				activeIntroGui:Destroy()
			end)
		end
		local playerGui = LP and (LP:FindFirstChildOfClass("PlayerGui") or LP:WaitForChild("PlayerGui", 5))
		if not playerGui or myGeneration ~= introGeneration or not isHoldingBrainrot() then
			return
		end
		local introGui = Instance.new("ScreenGui")
		introGui.Name = "BrainrotEnterIntro"
		introGui.ResetOnSpawn = false
		introGui.IgnoreGuiInset = true
		introGui.DisplayOrder = 1000000
		introGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		introGui.Parent = playerGui
		activeIntroGui = introGui
		local strip = Instance.new("Frame")
		strip.Name = "EnterStrip"
		strip.AnchorPoint = Vector2.new(0.5, 0.5)
		strip.Position = UDim2.new(0.5, 0, -0.18, 0)
		strip.Size = UDim2.fromOffset(240, 40)
		strip.BackgroundColor3 = Color3.fromRGB(55, 145, 245)
		strip.BorderSizePixel = 0
		strip.ClipsDescendants = true
		strip.ZIndex = 2
		strip.Parent = introGui
		Instance.new("UICorner", strip).CornerRadius = UDim.new(1, 0)
		local completeBorder = Instance.new("UIStroke", strip)
		completeBorder.Name = "CompleteLoadingBorder"
		completeBorder.Color = Color3.fromRGB(195, 200, 210)
		completeBorder.Thickness = 2.2
		completeBorder.Transparency = 0.2
		completeBorder.ZIndex = 6
		local scale = Instance.new("UIScale", strip)
		scale.Scale = 0.9
		local lineFill = Instance.new("Frame", strip)
		lineFill.Name = "LoadingLine"
		lineFill.Size = UDim2.new(0, 0, 1, 0)
		lineFill.Position = UDim2.new(0, 0, 0, 0)
		lineFill.BackgroundColor3 = Color3.fromRGB(200, 205, 215)
		lineFill.BackgroundTransparency = 0.15
		lineFill.BorderSizePixel = 0
		lineFill.ZIndex = 3
		Instance.new("UICorner", lineFill).CornerRadius = UDim.new(1, 0)
		local lfGrad = Instance.new("UIGradient", lineFill)
		lfGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 240, 200)),
			ColorSequenceKeypoint.new(0.35, Color3.fromRGB(195, 200, 210)),
			ColorSequenceKeypoint.new(1.00, Color3.fromRGB(154, 156, 159)),
		})
		local label = Instance.new("TextLabel", strip)
		label.Name = "EnterLabel"
		label.Size = UDim2.new(1, -32, 1, -16)
		label.Position = UDim2.fromOffset(16, 8)
		label.BackgroundTransparency = 1
		label.Text = "DON'T ENTER"
		label.TextColor3 = Color3.fromRGB(255, 230, 190)
		label.TextStrokeTransparency = 0.4
		label.TextStrokeColor3 = Color3.fromRGB(20, 8, 0)
		label.Font = Enum.Font.GothamBlack
		label.TextScaled = true
		label.TextWrapped = true
		label.ZIndex = 5
		local limit = Instance.new("UITextSizeConstraint", label)
		limit.MinTextSize = 10
		limit.MaxTextSize = 16
		local function stillValid()
			return myGeneration == introGeneration and introGui.Parent ~= nil and isHoldingBrainrot()
		end
		local function abortIf()
			if stillValid() then
				return false
			end
			if introGui.Parent then
				introGui:Destroy()
			end
			if activeIntroGui == introGui then
				activeIntroGui = nil
			end
			return true
		end
		local arrival = TS:Create(
			strip,
			TweenInfo.new(0.52, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
			{ Position = UDim2.fromScale(0.5, 0.12) }
		)
		TS:Create(scale, TweenInfo.new(0.52, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
		arrival:Play()
		arrival.Completed:Wait()
		if abortIf() then
			return
		end
		local revealTime = 1.9
		local elapsed = 0
		while elapsed < revealTime do
			lineFill.Size = UDim2.new(math.clamp(elapsed / revealTime, 0, 1), 0, 1, 0)
			elapsed = elapsed + task.wait()
			if abortIf() then
				return
			end
		end
		lineFill.Size = UDim2.new(1, 0, 1, 0)
		completeBorder.Transparency = 0
		label.Text = "ENTER"
		label.TextTransparency = 1
		TS:Create(label, TweenInfo.new(0.18), { TextTransparency = 0 }):Play()
		task.wait(0.3)
		if abortIf() then
			return
		end
		TS:Create(scale, TweenInfo.new(0.38, Enum.EasingStyle.Back, Enum.EasingDirection.In), { Scale = 1.35 }):Play()
		TS:Create(strip, TweenInfo.new(0.38), { BackgroundTransparency = 1 }):Play()
		TS:Create(lineFill, TweenInfo.new(0.3), { BackgroundTransparency = 1 }):Play()
		TS:Create(label, TweenInfo.new(0.25), { TextTransparency = 1 }):Play()
		TS:Create(completeBorder, TweenInfo.new(0.25), { Transparency = 1 }):Play()
		task.wait(0.4)
		if introGui.Parent then
			introGui:Destroy()
		end
		if activeIntroGui == introGui then
			activeIntroGui = nil
		end
	end
	task.spawn(function()
		while true do
			local holding = isHoldingBrainrot()
			if holding and not wasHoldingBrainrot then
				introGeneration = introGeneration + 1
				local thisGeneration = introGeneration
				task.spawn(function()
					playBrainrotIntro(thisGeneration)
				end)
			elseif not holding and wasHoldingBrainrot then
				introGeneration = introGeneration + 1
				if activeIntroGui then
					pcall(function()
						activeIntroGui:Destroy()
					end)
					activeIntroGui = nil
				end
			end
			wasHoldingBrainrot = holding
			task.wait(0.1)
		end
	end)
end
do
	local CleanKatanaPlayers = game:GetService("Players")
	local CleanKatanaLP = CleanKatanaPlayers.LocalPlayer
	local CLEAN_SLASH_SOUND = "rbxassetid://111808555599832"
	local cleanKatanaController
	local function createKatanaSkinController()
		local katanaPlayersService = game:GetService("Players")
		local katanaInsertService = game:GetService("InsertService")
		local katanaLighting = game:GetService("Lighting")
		local katanaReplicatedStorage = game:GetService("ReplicatedStorage")
		local katanaPlayer = katanaPlayersService.LocalPlayer
		local katanaColors =
			{ red = Color3.new(0.784314, 0, 0), red2 = Color3.new(1, 0, 0.392157), gold = Color3.new(1, 0.843137, 0) }
		local katanaState = {
			Skin = "KATANA",
			SkinOrder = {
				"NONE",
				"KATANA",
				"SCYTHE",
				"BAN HAMMER",
				"ILLUMINA",
				"DARKHEART",
				"GHOSTWALKER",
				"RENEGADE",
				"VOID",
				"CYBER",
				"GOLDEN",
				"NEON RIDER",
			},
			LastBat = nil,
			LastAppliedSkin = nil,
			OriginalKatanaTemplate = nil,
			ExactTemplates = {},
			ExactTemplateSearched = {},
			ExactAssetIds = {
				KATANA = "",
				SCYTHE = "8699386664",
				["BAN HAMMER"] = "14701192921",
				ILLUMINA = "",
				DARKHEART = "",
				GHOSTWALKER = "",
				RENEGADE = "",
				VOID = "",
				CYBER = "",
				GOLDEN = "",
				["NEON RIDER"] = "",
			},
			Original = {},
		}
		local function findBat()
			local character = katanaPlayer.Character
			if character then
				local bat = character:FindFirstChild("Bat")
				if bat and bat:IsA("Tool") then
					return bat
				end
			end
			local backpack = katanaPlayer:FindFirstChildOfClass("Backpack")
			if backpack then
				local bat = backpack:FindFirstChild("Bat")
				if bat and bat:IsA("Tool") then
					return bat
				end
			end
			backpack = katanaPlayer:FindFirstChildOfClass("Backpack")
			for _, container in ipairs({ katanaPlayer.Character, backpack }) do
				if container then
					for _, tool in ipairs(container:GetChildren()) do
						if tool:IsA("Tool") and tool.Name:lower():find("bat", 1, true) then
							return tool
						end
					end
				end
			end
			return nil
		end
		local function configureVisualPart(part)
			if not part or not part:IsA("BasePart") then
				return
			end
			part.Anchored = false
			part.CanCollide = false
			part.CanTouch = false
			part.CanQuery = false
			part.Massless = true
		end
		local function weldToHandle(part1, part0)
			if not part1 or not part0 or not part1:IsA("BasePart") or not part0:IsA("BasePart") then
				return
			end
			configureVisualPart(part1)
			local wc = Instance.new("WeldConstraint")
			wc.Name = "FlowerSkin_AssetWeld"
			wc.Part0 = part0
			wc.Part1 = part1
			wc.Parent = part1
		end
		local function cacheOriginalBatState(batTool)
			if not batTool then
				return
			end
			local handle = batTool:FindFirstChild("Handle")
			local slash = batTool:FindFirstChild("Slash")
			katanaState.Original[batTool] = katanaState.Original[batTool] or {}
			local o = katanaState.Original[batTool]
			if handle and handle:IsA("BasePart") and not o.Handle then
				o.Handle = {
					Transparency = handle.Transparency,
					LocalTransparencyModifier = handle.LocalTransparencyModifier,
					CastShadow = handle.CastShadow,
				}
			end
			if slash and slash:IsA("Sound") and not o.SlashSoundId then
				o.SlashSoundId = slash.SoundId
			end
		end
		local function captureOriginalKatanaTemplate()
			if katanaState.OriginalKatanaTemplate then
				return
			end
			local function scanContainer(container)
				if not container then
					return
				end
				local bat = container:FindFirstChild("Bat")
				if not bat then
					return
				end
				local f = bat:FindFirstChild("FlowerSkin_KatanaRealistic")
				f = f and f:FindFirstChild("FlowerSkin_AssetKatana")
				if f then
					katanaState.OriginalKatanaTemplate = f:Clone()
				end
			end
			scanContainer(katanaPlayer:FindFirstChildOfClass("Backpack"))
			scanContainer(katanaPlayer.Character)
		end
		local function setBatHandleHidden(batTool, hidden)
			local handle523 = batTool and batTool:FindFirstChild("Handle")
			if not handle523 or not handle523:IsA("BasePart") then
				return
			end
			cacheOriginalBatState(batTool)
			if hidden then
				handle523.LocalTransparencyModifier = 1
				handle523.Transparency = 1
				handle523.CastShadow = false
			else
				local h = katanaState.Original[batTool] and katanaState.Original[batTool].Handle
				handle523.LocalTransparencyModifier = h and h.LocalTransparencyModifier or 0
				handle523.Transparency = h and h.Transparency or 0
				handle523.CastShadow = h and h.CastShadow
				if handle523.CastShadow == nil then
					handle523.CastShadow = true
				end
			end
		end
		local function setBatSlashSound(batTool, soundId)
			cacheOriginalBatState(batTool)
			local slash = batTool and batTool:FindFirstChild("Slash")
			if slash and slash:IsA("Sound") then
				if not soundId then
					soundId = katanaState.Original[batTool] and katanaState.Original[batTool].SlashSoundId
						or slash.SoundId
				end
				slash.SoundId = soundId
			end
		end
		local function restoreOriginalBatVisual(batTool)
			if not batTool then
				return
			end
			local f = batTool:FindFirstChild("FlowerSkin_KatanaRealistic")
			if f then
				f:Destroy()
			end
			local fa = batTool:FindFirstChild("FlowerSkin_AssetKatana")
			if fa then
				fa:Destroy()
			end
			setBatHandleHidden(batTool, false)
			setBatSlashSound(batTool, nil)
		end
		local function addKatanaRedEffects(parent)
			if not parent or not parent:IsA("BasePart") then
				return
			end
			local old = parent:FindFirstChild("FictionHubSpeedIndicator")
			if old then
				old:Destroy()
			end
			local topAtt = Instance.new("Attachment")
			topAtt.Name = "FlowerSkin_ExtraRedVFX"
			topAtt.Position = Vector3.new(0, parent.Size.Y * 0.5, 0)
			topAtt.Parent = parent
			local botAtt = Instance.new("Attachment")
			botAtt.Name = "FlowerSkin_ExtraRedVFX_End"
			botAtt.Position = Vector3.new(0, -parent.Size.Y * 0.5, 0)
			botAtt.Parent = parent
			local trail = Instance.new("Trail")
			trail.Name = "FlowerSkin_ExtraRedVFX"
			trail.Attachment0 = topAtt
			trail.Attachment1 = botAtt
			trail.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, katanaColors.red2),
				ColorSequenceKeypoint.new(1, Color3.new(0.54902, 0, 0)),
			})
			trail.Transparency =
				NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(1, 1) })
			trail.Lifetime = 0.18
			trail.LightEmission = 0.55
			trail.Parent = parent
			local pe = Instance.new("ParticleEmitter")
			pe.Name = "FlowerSkin_ExtraRedVFX"
			pe.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.new(0.784314, 0, 0)),
				ColorSequenceKeypoint.new(1, katanaColors.red2),
			})
			pe.LightEmission = 0.55
			pe.Rate = 14
			pe.Lifetime = NumberRange.new(0.3, 0.45)
			pe.Speed = NumberRange.new(0.2, 0.7)
			pe.SpreadAngle = Vector2.new(12, 12)
			pe.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.08), NumberSequenceKeypoint.new(1, 0) })
			pe.Texture = "rbxasset://textures/particles/sparkles_main.dds"
			pe.Parent = parent
		end
		local function createKatanaPart(parent, name, size, cfOffset, color, material)
			local part = Instance.new("Part")
			part.Name = name
			part.Size = size
			part.Color = color
			part.Material = material or Enum.Material.Neon
			part.TopSurface = Enum.SurfaceType.Smooth
			part.BottomSurface = Enum.SurfaceType.Smooth
			configureVisualPart(part)
			part.Parent = parent
			return part, cfOffset or CFrame.identity
		end
		local katanaCandidateNames = {
			KATANA = { "FlowerSkin_AssetKatana", "Katana", "FlowerSkin_KatanaRealistic" },
			SCYTHE = { "Scythe", "FlowerSkin_AssetKatana", "FlowerSkin_KatanaRealistic" },
			["BAN HAMMER"] = { "Ban Hammer", "BanHammer", "Hammer", "FlowerSkin_AssetKatana", "FlowerSkin_KatanaRealistic" },
			ILLUMINA = { "Illumina", "Handle", "FlowerSkin_AssetKatana" },
			DARKHEART = { "Darkheart", "Handle", "FlowerSkin_AssetKatana" },
			GHOSTWALKER = { "Ghostwalker", "Handle", "FlowerSkin_AssetKatana" },
		}
		local function isScriptInstance(instance)
			return instance:IsA("Script") or instance:IsA("LocalScript") or instance:IsA("ModuleScript")
		end
		local function removeScripts(root)
			if not root then
				return
			end
			if isScriptInstance(root) then
				root:Destroy()
				return
			end
			for _, d in ipairs(root:GetDescendants()) do
				if isScriptInstance(d) then
					d:Destroy()
				end
			end
		end
		local function hasBasePart(candidate)
			if not candidate then
				return false
			end
			if candidate:IsA("BasePart") then
				return true
			end
			return candidate:FindFirstChildWhichIsA("BasePart", true) ~= nil
		end
		local function isGeneratedSkin(candidate)
			local ok, result = pcall(function()
				return candidate:GetAttribute("CursedBatSkinsGenerated")
			end)
			return ok and result == true
		end
		local function validateSkinCandidate(candidate)
			if not candidate or isGeneratedSkin(candidate) then
				return nil
			end
			if
				candidate:IsA("Model")
				or candidate:IsA("Tool")
				or candidate:IsA("Accessory")
				or candidate:IsA("BasePart")
			then
				if hasBasePart(candidate) then
					return candidate
				end
			end
			return nil
		end
		local function findNamedSkinCandidate(root, candidateNames)
			if not root then
				return nil
			end
			for _, entry in ipairs(candidateNames) do
				if root.Name ~= entry then
					continue
				end
				local c = validateSkinCandidate(root)
				if c then
					return c
				end
			end
			for _, cn in ipairs(candidateNames) do
				local inst = root:FindFirstChild(cn, true)
				local v = validateSkinCandidate(inst)
				if v then
					return v
				end
			end
			return nil
		end
		local function normalizeAssetId(assetId)
			local n = tostring(assetId or ""):gsub("%s+", "")
			if n == "" then
				return nil
			end
			if n:match("^rbxassetid://") or n:match("^rbxasset://") then
				return n
			end
			if n:match("^%d+$") then
				return "rbxassetid://" .. n
			end
			return n
		end
		local function loadAssetSkinTemplate(skinName)
			local uri = normalizeAssetId(katanaState.ExactAssetIds[skinName])
			if not uri then
				return nil
			end
			local loaded = {}
			pcall(function()
				loaded = game:GetObjects(uri)
			end)
			if #loaded == 0 then
				local m = tostring(uri):match("(%d+)")
				if m then
					pcall(function()
						table.insert(loaded, katanaInsertService:LoadAsset(tonumber(m)))
					end)
				end
			end
			local names = katanaCandidateNames[skinName] or {}
			for _, entry in ipairs(loaded) do
				local c = findNamedSkinCandidate(entry, names) or validateSkinCandidate(entry)
				if c then
					local clone = c:Clone()
					removeScripts(clone)
					return clone
				end
			end
			return nil
		end
		local function findExistingSkinTemplate(skinName)
			local names = katanaCandidateNames[skinName]
			if not names then
				return nil
			end
			local roots = {
				katanaPlayer.Character,
				katanaPlayer:FindFirstChildOfClass("Backpack"),
				katanaReplicatedStorage,
				katanaLighting,
				workspace,
			}
			for _, entry in ipairs(roots) do
				local c = findNamedSkinCandidate(entry, names)
				if c then
					local clone = c:Clone()
					removeScripts(clone)
					return clone
				end
			end
			return nil
		end
		local function getSkinTemplate(skinName)
			if skinName == "KATANA" and katanaState.OriginalKatanaTemplate then
				return katanaState.OriginalKatanaTemplate
			end
			if katanaState.ExactTemplates[skinName] then
				return katanaState.ExactTemplates[skinName]
			end
			if katanaState.ExactTemplateSearched[skinName] then
				return nil
			end
			katanaState.ExactTemplateSearched[skinName] = true
			local t = loadAssetSkinTemplate(skinName) or findExistingSkinTemplate(skinName)
			if t then
				katanaState.ExactTemplates[skinName] = t
			end
			return t
		end
		local normalizeSkinModel
		normalizeSkinModel = function(source, parent)
			if source:IsA("Model") then
				source.Name = "FlowerSkin_AssetKatana"
				source.Parent = parent
				return source
			end
			if source:IsA("BasePart") then
				local m = Instance.new("Model")
				m.Name = "FlowerSkin_AssetKatana"
				m.Parent = parent
				source.Parent = m
				return m
			end
			if source:IsA("Tool") or source:IsA("Folder") then
				local f = source:FindFirstChild("FlowerSkin_AssetKatana")
					or source:FindFirstChildWhichIsA("Model")
					or source:FindFirstChildWhichIsA("BasePart")
				if f and f.Parent == source then
					f.Parent = nil
					source:Destroy()
					return normalizeSkinModel(f, parent)
				end
				local m = Instance.new("Model")
				m.Name = "FlowerSkin_AssetKatana"
				m.Parent = parent
				for _, c in ipairs(source:GetChildren()) do
					if not isScriptInstance(c) then
						c.Parent = m
					end
				end
				source:Destroy()
				return m
			end
			return nil
		end
		local function applyExactSkinTemplate(batTool, skinName)
			local handle = batTool and batTool:FindFirstChild("Handle")
			if not handle or not handle:IsA("BasePart") then
				return false
			end
			local template = getSkinTemplate(skinName)
			if not template then
				return false
			end
			local folder = Instance.new("Folder")
			folder.Name = "FlowerSkin_KatanaRealistic"
			folder.Parent = batTool
			local skinModel = normalizeSkinModel(template:Clone(), folder)
			if not skinModel or not hasBasePart(skinModel) then
				folder:Destroy()
				return false
			end
			removeScripts(skinModel)
			pcall(function()
				skinModel:SetAttribute("CursedBatSkinsExactMesh", true)
			end)
			local firstPart
			for _, d in ipairs(skinModel:GetDescendants()) do
				if d:IsA("BasePart") then
					firstPart = firstPart or d
					configureVisualPart(d)
				end
			end
			if not firstPart then
				folder:Destroy()
				return false
			end
			if skinModel:IsA("Model") then
				skinModel.PrimaryPart = skinModel.PrimaryPart or firstPart
				local okBB, bbPack = pcall(function()
					local cf, sz = skinModel:GetBoundingBox()
					return { cf, sz }
				end)
				local bbSize = okBB and bbPack and bbPack[2]
				if bbSize then
					local longest = math.max(bbSize.X, bbSize.Y, bbSize.Z)
					if longest and longest > 0.05 then
						local targetScale = ({
							KATANA = 5.5,
							SCYTHE = 6,
							["BAN HAMMER"] = 4,
							ILLUMINA = 5,
							DARKHEART = 5,
							GHOSTWALKER = 5,
							RENEGADE = 5.2,
							VOID = 5.4,
							CYBER = 5.1,
							GOLDEN = 5.3,
							["NEON RIDER"] = 5.2,
						})[skinName] or 5
						local sc = math.clamp(targetScale / longest, 0.12, 10)
						pcall(function()
							skinModel:ScaleTo(sc)
						end)
					end
				end
				local adj = ({
					KATANA = CFrame.new(0.09, 0.5, 0.55) * CFrame.Angles(math.rad(18), math.rad(-180), math.rad(95)),
					SCYTHE = CFrame.new(0.09, -1, -0.8) * CFrame.Angles(math.rad(5), math.rad(-90), 0),
					["BAN HAMMER"] = CFrame.new(0, -1, 0) * CFrame.Angles(0, math.rad(180), 0),
					ILLUMINA = CFrame.new(0, 0.2, 0),
					DARKHEART = CFrame.new(0, 0.2, 0),
					GHOSTWALKER = CFrame.new(0, 0.2, 0),
					RENEGADE = CFrame.new(0, 0.15, 0),
					VOID = CFrame.new(0, 0.2, 0),
					CYBER = CFrame.new(0, 0.18, 0),
					GOLDEN = CFrame.new(0, 0.1, 0),
					["NEON RIDER"] = CFrame.new(0, 0.25, 0),
				})[skinName] or CFrame.new()
				pcall(function()
					skinModel:PivotTo(handle.CFrame * adj)
				end)
			end
			for _, d in ipairs(skinModel:GetDescendants()) do
				if d:IsA("BasePart") then
					weldToHandle(d, handle)
				end
			end
			local weaponPart = skinModel:FindFirstChild("SharpParts", true)
				or skinModel:FindFirstChild("WeaponPart", true)
				or skinModel:FindFirstChild("Handle", true)
				or firstPart
			if weaponPart and not weaponPart:FindFirstChild("FlowerSkin_ExtraRedVFX") then
				addKatanaRedEffects(weaponPart)
			end
			return true
		end
		local function createProceduralKatana(batTool, skinName)
			local handle = batTool and batTool:FindFirstChild("Handle")
			if not handle or not handle:IsA("BasePart") then
				return nil
			end
			local folder = Instance.new("Folder")
			folder.Name = "FlowerSkin_KatanaRealistic"
			folder.Parent = batTool
			local model = Instance.new("Model")
			model.Name = "FlowerSkin_AssetKatana"
			model:SetAttribute("CursedBatSkinsGenerated", true)
			model.Parent = folder
			local created = {}
			local function createPart(name, size, cfOffset, color, material)
				local p, off = createKatanaPart(model, name, size, cfOffset, color, material)
				p.CFrame = handle.CFrame * off
				weldToHandle(p, handle)
				table.insert(created, p)
				return p
			end
			do
				local col, col2, bladeLen, bladeThick = katanaColors.red, katanaColors.red2, 2.4, 0.18
				local handleCol, accentCol = Color3.fromRGB(30, 30, 32), katanaColors.gold
				local matBlade, matAccent = Enum.Material.Neon, Enum.Material.Neon
				if skinName == "ILLUMINA" then
					col = Color3.fromRGB(160, 210, 255)
					col2 = Color3.fromRGB(90, 170, 255)
					bladeLen = 2.6
					accentCol = Color3.fromRGB(200, 230, 255)
				elseif skinName == "DARKHEART" then
					col = Color3.fromRGB(55, 0, 80)
					col2 = Color3.fromRGB(120, 20, 160)
					bladeLen = 2.55
					accentCol = Color3.fromRGB(40, 0, 60)
				elseif skinName == "GHOSTWALKER" then
					col = Color3.fromRGB(160, 255, 190)
					col2 = Color3.fromRGB(80, 220, 140)
					bladeLen = 2.5
					accentCol = Color3.fromRGB(180, 255, 200)
				elseif skinName == "SCYTHE" then
					col = Color3.fromRGB(180, 10, 10)
					col2 = Color3.fromRGB(255, 40, 40)
					bladeLen = 2.95
					handleCol = Color3.fromRGB(20, 10, 10)
				elseif skinName == "BAN HAMMER" then
					col = Color3.fromRGB(57, 185, 251)
					col2 = Color3.fromRGB(35, 146, 251)
					bladeLen = 1.7
					bladeThick = 0.35
					accentCol = Color3.fromRGB(79, 198, 251)
				elseif skinName == "RENEGADE" then
					col = Color3.fromRGB(25, 25, 28)
					col2 = Color3.fromRGB(46, 116, 251)
					bladeLen = 2.55
					bladeThick = 0.22
					handleCol = Color3.fromRGB(73, 191, 251)
					accentCol = Color3.fromRGB(51, 133, 251)
					matBlade = Enum.Material.Metal
				elseif skinName == "VOID" then
					col = Color3.fromRGB(8, 0, 18)
					col2 = Color3.fromRGB(90, 0, 160)
					bladeLen = 2.7
					bladeThick = 0.16
					handleCol = Color3.fromRGB(5, 0, 12)
					accentCol = Color3.fromRGB(140, 40, 255)
				elseif skinName == "CYBER" then
					col = Color3.fromRGB(0, 40, 60)
					col2 = Color3.fromRGB(0, 220, 255)
					bladeLen = 2.45
					bladeThick = 0.14
					handleCol = Color3.fromRGB(10, 20, 30)
					accentCol = Color3.fromRGB(0, 255, 200)
				elseif skinName == "GOLDEN" then
					col = Color3.fromRGB(55, 145, 245)
					col2 = Color3.fromRGB(101, 204, 251)
					bladeLen = 2.5
					bladeThick = 0.2
					handleCol = Color3.fromRGB(40, 30, 10)
					accentCol = Color3.fromRGB(175, 220, 255)
					matBlade = Enum.Material.Metal
				elseif skinName == "NEON RIDER" then
					col = Color3.fromRGB(255, 20, 120)
					col2 = Color3.fromRGB(0, 255, 200)
					bladeLen = 2.6
					bladeThick = 0.15
					handleCol = Color3.fromRGB(20, 5, 25)
					accentCol = Color3.fromRGB(255, 80, 180)
				elseif skinName ~= "KATANA" then
					col = katanaColors.red
					col2 = katanaColors.red2
				end
				createPart(
					"Handle2",
					Vector3.new(0.22, 1.05, 0.22),
					CFrame.new(0, -0.48, 0),
					handleCol,
					Enum.Material.Metal
				)
				local sp = createPart(
					"SharpParts",
					Vector3.new(bladeThick, bladeLen, 0.12),
					CFrame.new(0, 1.05, 0),
					col2,
					matBlade
				)
				createPart(
					"WeaponPart",
					Vector3.new(0.28, bladeLen + 0.25, 0.07),
					CFrame.new(0.07, 1.12, 0),
					col,
					matBlade
				)
				createPart("GoldAccent", Vector3.new(0.55, 0.14, 0.09), CFrame.new(0, -0.28, 0), accentCol, matAccent)
				if skinName == "BAN HAMMER" then
					createPart(
						"HammerHead",
						Vector3.new(0.95, 0.58, 0.58),
						CFrame.new(0, 1.55, 0),
						col,
						Enum.Material.Neon
					)
					createPart(
						"HammerHead2",
						Vector3.new(0.72, 0.42, 0.72),
						CFrame.new(0, 1.55, 0),
						col2,
						Enum.Material.Metal
					)
				elseif skinName == "SCYTHE" then
					createPart(
						"ScytheHook",
						Vector3.new(0.16, 1.0, 0.55),
						CFrame.new(0.38, 2.25, 0) * CFrame.Angles(0, 0, math.rad(-38)),
						col2,
						Enum.Material.Neon
					)
					createPart(
						"ScytheSpine",
						Vector3.new(0.12, 2.2, 0.08),
						CFrame.new(0.05, 1.2, 0),
						col,
						Enum.Material.Metal
					)
				elseif skinName == "ILLUMINA" then
					createPart(
						"IlluminaGlow",
						Vector3.new(0.12, bladeLen, 0.12),
						CFrame.new(0.16, 1.05, 0),
						Color3.fromRGB(220, 240, 255),
						Enum.Material.Neon
					)
					local pl = Instance.new("PointLight")
					pl.Name = "FlowerSkin_ExtraRedVFX"
					pl.Color = Color3.fromRGB(140, 200, 255)
					pl.Brightness = 1.4
					pl.Range = 9
					pl.Parent = sp
				elseif skinName == "DARKHEART" then
					createPart(
						"DarkCore",
						Vector3.new(0.14, bladeLen * 0.9, 0.14),
						CFrame.new(0.16, 1.0, 0),
						Color3.fromRGB(20, 0, 30),
						Enum.Material.Neon
					)
					local pl = Instance.new("PointLight")
					pl.Name = "FlowerSkin_ExtraRedVFX"
					pl.Color = Color3.fromRGB(100, 0, 140)
					pl.Brightness = 1.2
					pl.Range = 8
					pl.Parent = sp
				elseif skinName == "GHOSTWALKER" then
					createPart(
						"GhostEdge",
						Vector3.new(0.1, bladeLen, 0.1),
						CFrame.new(0.16, 1.05, 0),
						Color3.fromRGB(220, 255, 230),
						Enum.Material.Neon
					)
					local pl = Instance.new("PointLight")
					pl.Name = "FlowerSkin_ExtraRedVFX"
					pl.Color = Color3.fromRGB(120, 255, 160)
					pl.Brightness = 1.2
					pl.Range = 8
					pl.Parent = sp
				elseif skinName == "RENEGADE" then
					createPart(
						"RenegadeGuard",
						Vector3.new(0.55, 0.18, 0.28),
						CFrame.new(0, -0.05, 0),
						Color3.fromRGB(46, 116, 251),
						Enum.Material.Neon
					)
					createPart(
						"RenegadeEdge",
						Vector3.new(0.08, bladeLen * 0.95, 0.05),
						CFrame.new(0.18, 1.08, 0),
						Color3.fromRGB(57, 146, 251),
						Enum.Material.Neon
					)
					createPart(
						"RenegadeTip",
						Vector3.new(0.2, 0.35, 0.08),
						CFrame.new(0, 2.25, 0),
						col2,
						Enum.Material.Neon
					)
					local pl = Instance.new("PointLight")
					pl.Name = "FlowerSkin_ExtraRedVFX"
					pl.Color = Color3.fromRGB(46, 120, 251)
					pl.Brightness = 1.3
					pl.Range = 7
					pl.Parent = sp
				elseif skinName == "VOID" then
					createPart(
						"VoidCore",
						Vector3.new(0.11, bladeLen * 0.95, 0.11),
						CFrame.new(0.15, 1.05, 0),
						Color3.fromRGB(60, 0, 110),
						Enum.Material.Neon
					)
					createPart(
						"VoidAura",
						Vector3.new(0.35, 0.2, 0.35),
						CFrame.new(0, 2.2, 0),
						Color3.fromRGB(120, 20, 200),
						Enum.Material.Neon
					)
					local pl = Instance.new("PointLight")
					pl.Name = "FlowerSkin_ExtraRedVFX"
					pl.Color = Color3.fromRGB(90, 0, 180)
					pl.Brightness = 1.5
					pl.Range = 9
					pl.Parent = sp
				elseif skinName == "CYBER" then
					createPart(
						"CyberLine",
						Vector3.new(0.06, bladeLen, 0.06),
						CFrame.new(0.2, 1.05, 0),
						Color3.fromRGB(0, 255, 220),
						Enum.Material.Neon
					)
					createPart(
						"CyberRing",
						Vector3.new(0.4, 0.08, 0.4),
						CFrame.new(0, -0.1, 0),
						Color3.fromRGB(0, 180, 255),
						Enum.Material.Neon
					)
					createPart(
						"CyberTip",
						Vector3.new(0.18, 0.3, 0.06),
						CFrame.new(0, 2.2, 0),
						col2,
						Enum.Material.Neon
					)
					local pl = Instance.new("PointLight")
					pl.Name = "FlowerSkin_ExtraRedVFX"
					pl.Color = Color3.fromRGB(0, 220, 255)
					pl.Brightness = 1.6
					pl.Range = 8
					pl.Parent = sp
				elseif skinName == "GOLDEN" then
					createPart(
						"GoldEdge",
						Vector3.new(0.1, bladeLen, 0.08),
						CFrame.new(0.18, 1.05, 0),
						Color3.fromRGB(117, 211, 251),
						Enum.Material.Neon
					)
					createPart(
						"GoldGuard",
						Vector3.new(0.6, 0.16, 0.25),
						CFrame.new(0, -0.08, 0),
						Color3.fromRGB(55, 145, 245),
						Enum.Material.Metal
					)
					createPart(
						"GoldPommel",
						Vector3.new(0.28, 0.22, 0.28),
						CFrame.new(0, -0.95, 0),
						Color3.fromRGB(62, 178, 251),
						Enum.Material.Neon
					)
					local pl = Instance.new("PointLight")
					pl.Name = "FlowerSkin_ExtraRedVFX"
					pl.Color = Color3.fromRGB(55, 145, 245)
					pl.Brightness = 1.4
					pl.Range = 8
					pl.Parent = sp
				elseif skinName == "NEON RIDER" then
					createPart(
						"RiderStripe",
						Vector3.new(0.07, bladeLen, 0.07),
						CFrame.new(0.2, 1.05, 0),
						Color3.fromRGB(0, 255, 180),
						Enum.Material.Neon
					)
					createPart(
						"RiderGuard",
						Vector3.new(0.5, 0.15, 0.22),
						CFrame.new(0, -0.05, 0),
						Color3.fromRGB(255, 40, 140),
						Enum.Material.Neon
					)
					createPart(
						"RiderCore",
						Vector3.new(0.2, 0.2, 0.2),
						CFrame.new(0, 2.25, 0),
						Color3.fromRGB(255, 100, 200),
						Enum.Material.Neon
					)
					local pl = Instance.new("PointLight")
					pl.Name = "FlowerSkin_ExtraRedVFX"
					pl.Color = Color3.fromRGB(255, 60, 160)
					pl.Brightness = 1.5
					pl.Range = 8
					pl.Parent = sp
				end
				addKatanaRedEffects(sp)
			end
			model.PrimaryPart = created[1]
			return model
		end
		local slashSoundIds = {
			KATANA = "rbxassetid://111808555599832",
			SCYTHE = "rbxassetid://111808555599832",
			["BAN HAMMER"] = "rbxassetid://137964779511233",
			ILLUMINA = "rbxassetid://111808555599832",
			DARKHEART = "rbxassetid://111808555599832",
			GHOSTWALKER = "rbxassetid://111808555599832",
			RENEGADE = "rbxassetid://111808555599832",
			VOID = "rbxassetid://111808555599832",
			CYBER = "rbxassetid://111808555599832",
			GOLDEN = "rbxassetid://137964779511233",
			["NEON RIDER"] = "rbxassetid://111808555599832",
			NONE = "rbxassetid://9113305311",
		}
		return {
			State = katanaState,
			ApplySkin = function(skinName)
				captureOriginalKatanaTemplate()
				local lastBat = findBat()
				if not lastBat then
					katanaState.LastBat = nil
					katanaState.LastAppliedSkin = nil
					return false
				end
				cacheOriginalBatState(lastBat)
				restoreOriginalBatVisual(lastBat)
				if skinName == "NONE" then
					katanaState.LastBat = lastBat
					katanaState.LastAppliedSkin = skinName
					return true
				end
				setBatHandleHidden(lastBat, true)
				setBatSlashSound(lastBat, slashSoundIds[skinName])
				local forceProc = (
					skinName == "KATANA"
					or skinName == "ILLUMINA"
					or skinName == "DARKHEART"
					or skinName == "GHOSTWALKER"
					or skinName == "RENEGADE"
					or skinName == "VOID"
					or skinName == "CYBER"
					or skinName == "GOLDEN"
					or skinName == "NEON RIDER"
				)
				local applied = false
				if not forceProc then
					applied = applyExactSkinTemplate(lastBat, skinName)
				end
				if not applied then
					createProceduralKatana(lastBat, skinName)
				else
					local folder = lastBat:FindFirstChild("FlowerSkin_KatanaRealistic")
					local hasPart = folder and folder:FindFirstChildWhichIsA("BasePart", true)
					if not hasPart then
						if folder then
							folder:Destroy()
						end
						createProceduralKatana(lastBat, skinName)
					end
				end
				local handle = lastBat:FindFirstChild("Handle")
				if handle then
					local fire = handle:FindFirstChildOfClass("Fire") or handle:FindFirstChild("Fire")
					if fire and fire:IsA("Fire") then
						fire.Enabled = true
						fire.Color = katanaColors.red
						fire.SecondaryColor = katanaColors.red2
					end
				end
				katanaState.LastBat = lastBat
				katanaState.LastAppliedSkin = skinName
				return true
			end,
			SetExactAssetId = function(assetId)
				katanaState.ExactAssetIds.KATANA = tostring(assetId or "")
				katanaState.ExactTemplateSearched.KATANA = nil
				katanaState.ExactTemplates.KATANA = nil
			end,
		}
	end
	cleanKatanaController = createKatanaSkinController()
	_G.CursedBatKatana = cleanKatanaController
	_G.CursedBatSkinName = _G.CursedBatSkinName or "NONE"
	if cleanKatanaController.State then
		cleanKatanaController.State.Skin = _G.CursedBatSkinName
	end
	_G.CleanKatana = { controller = cleanKatanaController, slashSound = CLEAN_SLASH_SOUND }
	task.spawn(function()
		while true do
			pcall(function()
				local char = CleanKatanaLP.Character
				local backpack = CleanKatanaLP:FindFirstChildOfClass("Backpack")
				local bat = nil
				for _, container in ipairs({ char, backpack }) do
					if container and not bat then
						local b = container:FindFirstChild("Bat")
						if b and b:IsA("Tool") then
							bat = b
						end
					end
				end
				if not bat then
					for _, container in ipairs({ char, backpack }) do
						if container and not bat then
							for _, tool in ipairs(container:GetChildren()) do
								if tool:IsA("Tool") and tool.Name:lower():find("bat", 1, true) then
									bat = tool
									break
								end
							end
						end
					end
				end
				if bat then
					local st = cleanKatanaController.State
					local wanted = (_G.CursedBatSkinName or st.Skin or "NONE")
					if wanted == "Off" or wanted == "OFF" then
						wanted = "NONE"
					end
					st.Skin = wanted
					if bat ~= st.LastBat or st.LastAppliedSkin ~= wanted then
						cleanKatanaController.ApplySkin(wanted)
					end
					local sid = ({
						KATANA = "rbxassetid://111808555599832",
						SCYTHE = "rbxassetid://111808555599832",
						["BAN HAMMER"] = "rbxassetid://137964779511233",
						ILLUMINA = "rbxassetid://111808555599832",
						DARKHEART = "rbxassetid://111808555599832",
						GHOSTWALKER = "rbxassetid://111808555599832",
					})[wanted]
					local slash = bat:FindFirstChild("Slash")
					if slash and slash:IsA("Sound") and sid and slash.SoundId ~= sid then
						slash.SoundId = sid
					end
				end
			end)
			task.wait(0.5)
		end
	end)
end
do
	local SkinPlayers = game:GetService("Players")
	local SkinLP = SkinPlayers.LocalPlayer
	local function isMedusaSkinTool(obj)
		if not obj or not obj:IsA("Tool") then
			return false
		end
		local n = obj.Name:lower()
		return n:find("medusa", 1, true) ~= nil or n:find("head", 1, true) ~= nil or n:find("stone", 1, true) ~= nil
	end
	local function removeBombSkin(tool)
		local f = tool:FindFirstChild("ShelMedusaBombSkin")
		if f then
			f:Destroy()
		end
		if tool:GetAttribute("ShelMedusaBombSkin") then
			tool:SetAttribute("ShelMedusaBombSkin", nil)
			for _, obj in ipairs(tool:GetDescendants()) do
				if obj:IsA("BasePart") then
					obj.LocalTransparencyModifier = 0
				end
			end
		end
	end
	local function applyMedusaSkin(tool)
		if not isMedusaSkinTool(tool) then
			return
		end
		if (_G.RivalMedusaSkin or "Default") ~= "Default" then
			removeBombSkin(tool)
			return
		end
		if tool:GetAttribute("ShelMedusaBombSkin") and tool:FindFirstChild("ShelMedusaBombSkin") then
			return
		end
		local handle = tool:FindFirstChild("Handle") or tool:FindFirstChildWhichIsA("BasePart", true)
		if not handle or not handle:IsA("BasePart") then
			return
		end
		tool:SetAttribute("ShelMedusaBombSkin", true)
		for _, obj in ipairs(tool:GetDescendants()) do
			if obj:IsA("BasePart") then
				obj.LocalTransparencyModifier = 1
			end
		end
		local bomb = Instance.new("Folder")
		bomb.Name = "ShelMedusaBombSkin"
		bomb.Parent = tool
		local function block(name, size, color, offset, shape, material)
			local part = Instance.new("Part")
			part.Name = name
			part.Size = size
			part.Shape = shape or Enum.PartType.Block
			part.Color = color
			part.Material = material or Enum.Material.SmoothPlastic
			part.CFrame = handle.CFrame * offset
			part.CanCollide = false
			part.CanTouch = false
			part.CanQuery = false
			part.CastShadow = false
			part.Massless = true
			part.Anchored = false
			part.Parent = bomb
			local weld = Instance.new("WeldConstraint")
			weld.Part0 = handle
			weld.Part1 = part
			weld.Parent = part
			return part
		end
		local black = Color3.fromRGB(12, 12, 15)
		local darkRed = Color3.fromRGB(95, 8, 12)
		local red = Color3.fromRGB(90, 95, 105)
		local fuse = Color3.fromRGB(145, 150, 160)
		block("BombBody", Vector3.new(1.25, 1.25, 1.25), black, CFrame.new(0, 0, 0), Enum.PartType.Ball)
		block("BombBand", Vector3.new(1.32, 0.18, 1.32), darkRed, CFrame.new(0, 0.02, 0))
		block(
			"BombCore",
			Vector3.new(0.72, 0.72, 0.72),
			red,
			CFrame.new(0, 0, -0.57),
			Enum.PartType.Ball,
			Enum.Material.Neon
		)
		block("BombCap", Vector3.new(0.42, 0.22, 0.42), darkRed, CFrame.new(0, 0.73, 0))
		block(
			"BombFuse",
			Vector3.new(0.14, 0.48, 0.14),
			fuse,
			CFrame.new(0, 1.03, 0),
			Enum.PartType.Cylinder,
			Enum.Material.Neon
		)
		block(
			"BombSpark",
			Vector3.new(0.24, 0.24, 0.24),
			Color3.fromRGB(210, 215, 225),
			CFrame.new(0, 1.34, 0),
			Enum.PartType.Ball,
			Enum.Material.Neon
		)
		if not tool:GetAttribute("ShelMedusaDescHook") then
			tool:SetAttribute("ShelMedusaDescHook", true)
			tool.DescendantAdded:Connect(function(obj)
				if (_G.RivalMedusaSkin or "Default") ~= "Default" then
					return
				end
				if obj:FindFirstAncestor("ShelMedusaBombSkin") then
					return
				end
				if obj:IsA("BasePart") then
					obj.LocalTransparencyModifier = 1
				end
			end)
		end
	end
	local function watchSkinContainer(container)
		if not container then
			return
		end
		for _, child in ipairs(container:GetChildren()) do
			if child:IsA("Tool") then
				task.defer(applyMedusaSkin, child)
			end
		end
		if not container:GetAttribute("ShelMedusaSkinWatch") then
			container:SetAttribute("ShelMedusaSkinWatch", true)
			container.ChildAdded:Connect(function(child)
				if not child:IsA("Tool") then
					return
				end
				task.wait()
				applyMedusaSkin(child)
			end)
		end
	end
	local function scanSkinTools()
		watchSkinContainer(SkinLP:FindFirstChildOfClass("Backpack"))
		watchSkinContainer(SkinLP.Character)
	end
	scanSkinTools()
	SkinLP.ChildAdded:Connect(function(child)
		if child:IsA("Backpack") then
			watchSkinContainer(child)
		end
	end)
	SkinLP.CharacterAdded:Connect(function(character)
		task.wait(0.5)
		watchSkinContainer(character)
		scanSkinTools()
	end)
	task.spawn(function()
		while task.wait(1) do
			scanSkinTools()
		end
	end)
	_G.ShelMedusaSkin = { apply = scanSkinTools }
end
do
	local LPl = game:GetService("Players").LocalPlayer
	local ALPHA_HELD = 0.85
	local ALPHA_BASE = 0.7
	local ATTR = "RHBrOrigT"
	local state = { held = false, base = false, heldDirty = false, baseDirty = false }
	local BODY = {
		Head = 1,
		Torso = 1,
		UpperTorso = 1,
		LowerTorso = 1,
		HumanoidRootPart = 1,
		["Left Arm"] = 1,
		["Right Arm"] = 1,
		["Left Leg"] = 1,
		["Right Leg"] = 1,
		LeftUpperArm = 1,
		LeftLowerArm = 1,
		LeftHand = 1,
		RightUpperArm = 1,
		RightLowerArm = 1,
		RightHand = 1,
		LeftUpperLeg = 1,
		LeftLowerLeg = 1,
		LeftFoot = 1,
		RightUpperLeg = 1,
		RightLowerLeg = 1,
		RightFoot = 1,
	}
	local function isMedusaPiece(inst)
		local cur = inst
		while cur and cur ~= workspace and cur ~= game do
			if
				cur.Name == "RivalMedusaReplica"
				or cur.Name == "ShelMedusaBombSkin"
				or cur.Name:lower():find("medusa", 1, true)
			then
				return true
			end
			if cur:IsA("Tool") then
				local n = cur.Name:lower()
				if n:find("medusa", 1, true) or n:find("stone", 1, true) or n:find("head", 1, true) then
					return true
				end
			end
			cur = cur.Parent
		end
		return false
	end
	local function setT(inst, on, alpha)
		if inst:IsA("BasePart") or inst:IsA("Decal") or inst:IsA("Texture") then
			local o = inst:GetAttribute(ATTR)
			if isMedusaPiece(inst) then
				if o ~= nil then
					inst.Transparency = o
					inst:SetAttribute(ATTR, nil)
				end
				return
			end
			if on then
				if o == nil then
					o = inst.Transparency
					inst:SetAttribute(ATTR, o)
				end
				local want = math.max(o, alpha)
				if inst.Transparency ~= want then
					inst.Transparency = want
				end
			elseif o ~= nil then
				inst.Transparency = o
				inst:SetAttribute(ATTR, nil)
			end
		end
	end
	local function setXray(root, on)
		local hl = root:FindFirstChild("RHBrXray")
		if on then
			if not hl then
				hl = Instance.new("Highlight")
				hl.Name = "RHBrXray"
				hl.Adornee = root
				hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				hl.FillColor = Color3.fromRGB(180, 185, 195)
				hl.FillTransparency = 1
				hl.OutlineColor = Color3.fromRGB(195, 197, 200)
				hl.OutlineTransparency = 1
				hl.Parent = root
			else
				hl.FillTransparency = 1
				hl.OutlineTransparency = 1
			end
		elseif hl then
			hl:Destroy()
		end
	end
	local function applyTree(root, on, alpha)
		setT(root, on, alpha)
		for _, d in ipairs(root:GetDescendants()) do
			setT(d, on, alpha)
		end
		setXray(root, on)
	end
	local function topOf(part, char)
		local top = part
		local m = part:FindFirstAncestorOfClass("Model")
		while m and m ~= workspace and m ~= char and not m:IsDescendantOf(char) do
			top = m
			m = m.Parent and m.Parent:FindFirstAncestorOfClass("Model")
		end
		return top
	end
	local function heldTargets(char)
		local list, seen = {}, {}
		local function add(o)
			if o and not seen[o] then
				seen[o] = true
				list[#list + 1] = o
			end
		end
		for _, child in ipairs(char:GetChildren()) do
			if child:IsA("Model") then
				add(child)
			elseif child:IsA("BasePart") and not BODY[child.Name] then
				add(child)
			end
		end
		local root = char:FindFirstChild("HumanoidRootPart")
		if root then
			local ok, connected = pcall(function()
				return root:GetConnectedParts(true)
			end)
			if ok and connected then
				for _, p in ipairs(connected) do
					if not p:IsDescendantOf(char) then
						add(topOf(p, char))
					end
				end
			end
		end
		return list
	end
	local function myPlot()
		local plots = workspace:FindFirstChild("Plots")
		if not plots then
			return nil
		end
		for _, plot in ipairs(plots:GetChildren()) do
			local sign = plot:FindFirstChild("PlotSign")
			local yb = sign and sign:FindFirstChild("YourBase")
			if yb and yb:IsA("BillboardGui") and yb.Enabled then
				return plot
			end
		end
		return nil
	end
	local lastHeld = {}
	local function processHeld(on)
		local char = LPl.Character
		if not char then
			return
		end
		local targets = heldTargets(char)
		for _, o in ipairs(targets) do
			applyTree(o, on, ALPHA_HELD)
			lastHeld[o] = true
		end
		local current = {}
		for _, o in ipairs(targets) do
			current[o] = true
		end
		for o in pairs(lastHeld) do
			if not current[o] then
				if o.Parent then
					applyTree(o, false, ALPHA_HELD)
				end
				lastHeld[o] = nil
			end
		end
	end
	local lastBase = {}
	local printed = {}
	local function baseTargets()
		local list, seen = {}, {}
		local function add(o)
			if o and not seen[o] then
				seen[o] = true
				list[#list + 1] = o
			end
		end
		local plot = myPlot()
		local pods = plot and plot:FindFirstChild("AnimalPodiums")
		if not pods then
			return list
		end
		local function isContainer(inst)
			return inst == workspace or inst == plot or inst == pods or inst.Parent == pods or inst:IsA("Folder")
		end
		for _, pod in ipairs(pods:GetChildren()) do
			local podBase = pod:FindFirstChild("Base")
			for _, c in ipairs(pod:GetChildren()) do
				if c ~= podBase and c:IsA("Model") and not c:FindFirstChildOfClass("Humanoid") then
					add(c)
				end
			end
			local spawnPart = podBase and podBase:FindFirstChild("Spawn")
			if spawnPart and spawnPart:IsA("BasePart") then
				local ok, parts = pcall(function()
					return workspace:GetPartBoundsInRadius(spawnPart.Position + Vector3.new(0, 3, 0), 6)
				end)
				if ok and parts then
					for _, part in ipairs(parts) do
						if not part:IsDescendantOf(LPl.Character or workspace) or not LPl.Character then
							local top = nil
							local cur = part.Parent
							while cur and not isContainer(cur) do
								if cur:IsA("Model") then
									top = cur
								end
								cur = cur.Parent
							end
							if
								top
								and top ~= pod
								and top ~= podBase
								and not top:IsAncestorOf(podBase)
								and not top:FindFirstChild("Spawn", true)
								and not top:FindFirstChildOfClass("Humanoid")
								and not top:IsDescendantOf(podBase)
								and not (LPl.Character and top:IsDescendantOf(LPl.Character))
							then
								add(top)
							end
						end
					end
				end
			end
		end
		return list
	end
	local function processBase(on)
		local targets = baseTargets()
		local current = {}
		for _, o in ipairs(targets) do
			current[o] = true
			applyTree(o, on, ALPHA_BASE)
			lastBase[o] = true
			if on and not printed[o] then
				printed[o] = true
				pcall(function()
					print("[ZeyHubb.vs] Brainrot base transparente:", o:GetFullName())
				end)
			end
		end
		for o in pairs(lastBase) do
			if not current[o] then
				if o.Parent then
					applyTree(o, false, ALPHA_BASE)
				end
				lastBase[o] = nil
			end
		end
	end
	_G.RHBrainrotTransparency = {
		SetHeld = function(v)
			state.held = v and true or false
			state.heldDirty = true
		end,
		SetBase = function(v)
			state.base = v and true or false
			state.baseDirty = true
		end,
	}
	task.spawn(function()
		while true do
			pcall(function()
				if state.held or state.heldDirty then
					processHeld(state.held)
					state.heldDirty = false
				end
			end)
			task.wait(0.1)
		end
	end)
	task.spawn(function()
		while true do
			pcall(function()
				if state.base or state.baseDirty then
					processBase(state.base)
					state.baseDirty = false
				end
			end)
			task.wait(0.4)
		end
	end)
end
do
	local Players = game:GetService("Players")
	local RunService = game:GetService("RunService")
	local LP = Players.LocalPlayer
	_G.SnowVS = _G.SnowVS or {}
	local SnowVS = _G.SnowVS
	SnowVS.BatBypass = SnowVS.BatBypass or {}
	local BB = SnowVS.BatBypass
	BB.Enabled = false
	BB.Connection = nil
	BB.Z = {
		targetPlayer = nil,
		lastTargetPos = nil,
		targetVelocity = Vector3.zero,
		smoothedVelocity = Vector3.zero,
		velocityHistory = {},
		accelerationHistory = {},
		aerialVelocityHistory = {},
		previousDirection = nil,
		lastDirectionChangeTime = 0,
		airborneTime = 0,
		lastActivationTime = 0,
		currentPing = 0.1,
	}
	BB.ZCFG = {
		FOLLOW_SPEED = 55,
		ACTIVATE_DISTANCE = 13,
		MIN_FOLLOW_DISTANCE = 1,
		PREDICTION_TIME = 0.22,
		PREDICT_AHEAD = 3,
		MAX_HORIZONTAL_VELOCITY = 80,
		SERVER_TICKRATE = 1 / 60,
		MIN_PING_COMPENSATION = 0.03,
		MAX_PING_COMPENSATION = 0.25,
		ACCELERATION_PREDICTION_WEIGHT = 0.3,
		DIRECTION_CHANGE_DETECTION_TIME = 0.12,
		QUICK_DIRECTION_CHANGE_MULTIPLIER = 1.5,
		GRAVITY = 196.2,
		AIR_CONTROL_FACTOR = 0.8,
		MIN_AIRBORNE_TIME = 0.08,
		VELOCITY_SMOOTHING = 0.2,
	}
	local function avg(history)
		if #history == 0 then
			return Vector3.zero
		end
		local total = Vector3.zero
		for i = 1, #history do
			total = total + history[i]
		end
		return total / #history
	end
	local function push(history, value, maximum)
		history[#history + 1] = value
		if #history > maximum then
			table.remove(history, 1)
		end
	end
	local function findBat()
		local char = LP.Character
		if not char then
			return nil
		end
		local eq = char:FindFirstChildOfClass("Tool")
		if eq then
			local n = string.lower(eq.Name)
			if string.find(n, "bat", 1, true) or string.find(n, "slap", 1, true) then
				return eq
			end
		end
		local bp = LP:FindFirstChildOfClass("Backpack")
		if bp then
			for _, tool in ipairs(bp:GetChildren()) do
				if tool:IsA("Tool") then
					local n = string.lower(tool.Name)
					if string.find(n, "bat", 1, true) or string.find(n, "slap", 1, true) then
						return tool
					end
				end
			end
		end
		return nil
	end
	local function resetTarget()
		local Z = BB.Z
		Z.targetPlayer = nil
		Z.lastTargetPos = nil
		Z.targetVelocity = Vector3.zero
		Z.smoothedVelocity = Vector3.zero
		Z.velocityHistory = {}
		Z.accelerationHistory = {}
		Z.aerialVelocityHistory = {}
		Z.previousDirection = nil
		Z.airborneTime = 0
	end
	local function nearestTarget(root)
		local nearest, best = nil, math.huge
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= LP and plr.Character then
				local tr = plr.Character:FindFirstChild("HumanoidRootPart")
				local th = plr.Character:FindFirstChildOfClass("Humanoid")
				if tr and th and th.Health > 0 then
					local d = (tr.Position - root.Position).Magnitude
					if d < best then
						nearest = plr
						best = d
					end
				end
			end
		end
		return nearest
	end
	local function rotateRoot(root, direction)
		if direction.Magnitude < 0.05 then
			return
		end
		local flat = Vector3.new(direction.X, 0, direction.Z)
		if flat.Magnitude < 0.05 then
			return
		end
		root.CFrame = CFrame.new(root.Position, root.Position + flat)
	end
	task.spawn(function()
		while true do
			pcall(function()
				local ping = game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
				if type(ping) == "number" then
					local sec = ping / 1000
					if sec < BB.ZCFG.MIN_PING_COMPENSATION then
						sec = BB.ZCFG.MIN_PING_COMPENSATION
					end
					if sec > BB.ZCFG.MAX_PING_COMPENSATION then
						sec = BB.ZCFG.MAX_PING_COMPENSATION
					end
					BB.Z.currentPing = sec
				end
			end)
			task.wait(0.5)
		end
	end)
	BB.Stop = function()
		BB.Enabled = false
		if BB.Connection then
			BB.Connection:Disconnect()
			BB.Connection = nil
		end
		local char = LP.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if hum then
			hum.AutoRotate = true
		end
		if root then
			root.AssemblyAngularVelocity = Vector3.zero
		end
		resetTarget()
		BB.Z.lastActivationTime = 0
	end
	BB.Start = function()
		if BB.Connection then
			return
		end
		local char = LP.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if not hum or not root then
			return
		end
		BB.Enabled = true
		hum.AutoRotate = false
		local bat = findBat()
		if bat and bat.Parent ~= char then
			local cur = char:FindFirstChildOfClass("Tool")
			if not (cur and isMedusaOrStoneTool(cur)) then
				pcall(function()
					hum:EquipTool(bat)
				end)
			end
		end
		BB.Connection = RunService.RenderStepped:Connect(function(dt)
			if not BB.Enabled then
				BB.Stop()
				return
			end
			local Z = BB.Z
			local ZCFG = BB.ZCFG
			if State and State.bypassBatSpeed then
				local spd = tonumber(State.bypassBatSpeed)
				if spd then
					ZCFG.FOLLOW_SPEED = spd
				end
			end
			local cchar = LP.Character
			local croot = cchar and cchar:FindFirstChild("HumanoidRootPart")
			local chum = cchar and cchar:FindFirstChildOfClass("Humanoid")
			if not croot or not chum or chum.Health <= 0 then
				return
			end
			chum.AutoRotate = false
			root = croot
			hum = chum
			bat = cchar:FindFirstChildOfClass("Tool") or findBat()
			if bat and bat.Parent ~= cchar then
				local cur = cchar:FindFirstChildOfClass("Tool")
				if not (cur and isMedusaOrStoneTool(cur)) then
					pcall(function()
						chum:EquipTool(bat)
					end)
				end
			end
			Z.targetPlayer = nearestTarget(root)
			local tchar = Z.targetPlayer and Z.targetPlayer.Character
			local troot = tchar and tchar:FindFirstChild("HumanoidRootPart")
			local thum = tchar and tchar:FindFirstChildOfClass("Humanoid")
			if not troot or not thum or thum.Health <= 0 then
				resetTarget()
				return
			end
			local targetPos = troot.Position
			local safeDt = math.max(dt, 1 / 240)
			if Z.lastTargetPos then
				local raw = (targetPos - Z.lastTargetPos) / safeDt
				local horiz = Vector3.new(raw.X, 0, raw.Z)
				if horiz.Magnitude > ZCFG.MAX_HORIZONTAL_VELOCITY then
					horiz = horiz.Unit * ZCFG.MAX_HORIZONTAL_VELOCITY
					raw = Vector3.new(horiz.X, raw.Y, horiz.Z)
				end
				push(Z.velocityHistory, raw, 6)
				push(Z.accelerationHistory, (raw - Z.targetVelocity) / safeDt, 4)
				Z.targetVelocity = raw
				Z.smoothedVelocity = Z.smoothedVelocity:Lerp(raw, ZCFG.VELOCITY_SMOOTHING)
			end
			Z.lastTargetPos = targetPos
			local airborne = thum.FloorMaterial == Enum.Material.Air
			if airborne then
				Z.airborneTime = Z.airborneTime + safeDt
				push(Z.aerialVelocityHistory, Z.smoothedVelocity, 4)
			else
				Z.airborneTime = 0
			end
			local predVel = Z.smoothedVelocity
			if airborne and Z.airborneTime >= ZCFG.MIN_AIRBORNE_TIME then
				local aerial = avg(Z.aerialVelocityHistory)
				predVel = Vector3.new(aerial.X, Z.targetVelocity.Y, aerial.Z) * ZCFG.AIR_CONTROL_FACTOR
			end
			local quickTurn = false
			local hvel = Vector3.new(Z.targetVelocity.X, 0, Z.targetVelocity.Z)
			if hvel.Magnitude > 5 then
				local dir = hvel.Unit
				if Z.previousDirection and Z.previousDirection:Dot(dir) < 0.5 then
					quickTurn = (tick() - Z.lastDirectionChangeTime) < ZCFG.DIRECTION_CHANGE_DETECTION_TIME
					Z.lastDirectionChangeTime = tick()
				end
				Z.previousDirection = dir
			end
			local serverDelay = Z.currentPing + ZCFG.SERVER_TICKRATE
			if quickTurn then
				serverDelay = serverDelay * ZCFG.QUICK_DIRECTION_CHANGE_MULTIPLIER
			end
			local predicted = targetPos + predVel * serverDelay
			local accel = avg(Z.accelerationHistory)
			predicted = predicted + accel * ZCFG.ACCELERATION_PREDICTION_WEIGHT * (serverDelay * serverDelay * 0.5)
			local ptime = ZCFG.PREDICTION_TIME * 1.1
			if airborne then
				predicted = predicted + predVel * ptime
				predicted = predicted + Vector3.new(0, -0.5 * ZCFG.GRAVITY * ptime * ptime, 0)
			else
				predicted = predicted + predVel * ptime
			end
			local flatPred = Vector3.new(predVel.X, 0, predVel.Z)
			if flatPred.Magnitude > 1 then
				predicted = predicted + flatPred.Unit * ZCFG.PREDICT_AHEAD
			end
			local toTarget = predicted - root.Position
			rotateRoot(root, toTarget)
			if
				(targetPos - root.Position).Magnitude <= ZCFG.ACTIVATE_DISTANCE
				and (tick() - Z.lastActivationTime) >= 0.3
			then
				if bat then
					pcall(function()
						bat:Activate()
					end)
				end
				Z.lastActivationTime = tick()
			end
			if toTarget.Magnitude > ZCFG.MIN_FOLLOW_DISTANCE then
				root.AssemblyLinearVelocity = toTarget.Unit * ZCFG.FOLLOW_SPEED
			else
				root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y * 0.5, 0)
			end
		end)
	end
	_G.__ZeyHubbStartBypassBatV2 = function()
		local spd = 60
		if State and State.bypassBatSpeed then
			spd = tonumber(State.bypassBatSpeed) or spd
		elseif BYPASS_AIMBOT_SPEED then
			spd = tonumber(BYPASS_AIMBOT_SPEED) or spd
		end
		BB.ZCFG.FOLLOW_SPEED = spd
		BB.Start()
	end
	_G.__ZeyHubbStopBypassBatV2 = function()
		BB.Stop()
	end
end
BAT_V2_SPEED = BAT_V2_SPEED or 55
BAT_V2_HIT_DIST = BAT_V2_HIT_DIST or 13
BAT_V2_LEAD_STUDS = BAT_V2_LEAD_STUDS or 3
BAT_V2_BODY_LOCK_RANGE = BAT_V2_BODY_LOCK_RANGE or 60
snowVS = _G.SnowVS or {}
_G.SnowVS = snowVS
snowVS.BatBypassJoly = snowVS.BatBypassJoly or {}
do
	local batBypass = snowVS.BatBypassJoly
	batBypass.Enabled = batBypass.Enabled or false
	batBypass.Connection = batBypass.Connection or nil
	batBypass.Z = batBypass.Z
		or {
			targetPlayer = nil,
			lastTargetPos = nil,
			targetVelocity = Vector3.zero,
			smoothedVelocity = Vector3.zero,
			velocityHistory = {},
			accelerationHistory = {},
			aerialVelocityHistory = {},
			previousDirection = nil,
			lastDirectionChangeTime = 0,
			airborneTime = 0,
			lastActivationTime = 0,
			currentPing = 0.1,
			realPingMs = 0,
		}
	batBypass.ZCFG = batBypass.ZCFG
		or {
			FOLLOW_SPEED = BAT_V2_SPEED,
			ACTIVATE_DISTANCE = BAT_V2_HIT_DIST,
			MIN_FOLLOW_DISTANCE = 1,
			PREDICTION_TIME = 0.22,
			PREDICT_AHEAD = BAT_V2_LEAD_STUDS,
			MAX_VELOCITY_CHANGE = 150,
			VELOCITY_SMOOTHING = 0.2,
			MAX_HORIZONTAL_VELOCITY = 80,
			SERVER_TICKRATE = 0.016666666666666666,
			MIN_PING_COMPENSATION = 0.03,
			MAX_PING_COMPENSATION = 0.25,
			ACCELERATION_PREDICTION_WEIGHT = 0.3,
			DIRECTION_CHANGE_DETECTION_TIME = 0.12,
			QUICK_DIRECTION_CHANGE_MULTIPLIER = 1.5,
			GRAVITY = 196.2,
			AIR_CONTROL_FACTOR = 0.8,
			MIN_AIRBORNE_TIME = 0.08,
		}
	local function averageVectors(vectors)
		if #vectors == 0 then
			return Vector3.zero
		end
		local sum = Vector3.zero
		for _, entry in ipairs(vectors) do
			sum = sum + entry
		end
		return sum / #vectors
	end
	local function pushBounded(history, entry, maxEntries)
		table.insert(history, entry)
		if #history > maxEntries then
			table.remove(history, 1)
		end
	end
	batBypass.FindBat = function()
		local character = LP.Character
		if not character then
			return nil
		end
		local tool = character:FindFirstChildOfClass("Tool")
		if tool then
			local lowercaseText = tool.Name:lower()
			if lowercaseText:find("bat", 1, true) or lowercaseText:find("slap", 1, true) then
				return tool
			end
		end
		local backpack = LP:FindFirstChildOfClass("Backpack")
		if backpack then
			for _, child in ipairs(backpack:GetChildren()) do
				if child:IsA("Tool") then
					local lowercaseText = child.Name:lower()
					if lowercaseText:find("bat", 1, true) or lowercaseText:find("slap", 1, true) then
						return child
					end
				end
			end
		end
		return nil
	end
	local function resetPredictionState()
		local z = batBypass.Z
		z.targetPlayer = nil
		z.lastTargetPos = nil
		z.targetVelocity = Vector3.zero
		z.smoothedVelocity = Vector3.zero
		z.velocityHistory = {}
		z.accelerationHistory = {}
		z.aerialVelocityHistory = {}
		z.previousDirection = nil
		z.airborneTime = 0
	end
	local function findClosestPlayer(rootPart)
		local closestDistance = math.huge
		local closestPlayer = nil
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LP and player.Character then
				local humanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")
				local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
				if humanoidRootPart and humanoid and humanoid.Health > 0 then
					local magnitude = (rootPart.Position - humanoidRootPart.Position).Magnitude
					if magnitude < closestDistance then
						closestDistance = magnitude
						closestPlayer = player
					end
				end
			end
		end
		return closestPlayer
	end
	local function applyAngularAim(rootPart, direction)
		if direction.Magnitude < 0.01 then
			return
		end
		local crossVector = rootPart.CFrame.LookVector:Cross(direction.Unit)
		local angle = math.asin(math.clamp(crossVector.Magnitude, -1, 1))
		rootPart.AssemblyAngularVelocity = crossVector.Magnitude > 0.1 and crossVector.Unit * angle * 80 or Vector3.zero
	end
	local function updatePing()
		local ok, result = pcall(function()
			return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
		end)
		local z = batBypass.Z
		if ok and type(result) == "number" then
			z.realPingMs = math.floor(result)
		end
		z.currentPing =
			math.clamp(z.realPingMs / 1000, batBypass.ZCFG.MIN_PING_COMPENSATION, batBypass.ZCFG.MAX_PING_COMPENSATION)
	end
	batBypass.PingLoopStarted = batBypass.PingLoopStarted or false
	if not batBypass.PingLoopStarted then
		batBypass.PingLoopStarted = true
		task.spawn(function()
			while true do
				pcall(updatePing)
				task.wait(0.5)
			end
		end)
	end
	batBypass.StartBodyLock = function() end
	batBypass.StopBodyLock = function() end
	batBypass.Stop = function()
		local z = batBypass.Z
		batBypass.Enabled = false
		if batBypass.Connection then
			batBypass.Connection:Disconnect()
			batBypass.Connection = nil
		end
		local character = LP.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		character = character and character:FindFirstChild("HumanoidRootPart")
		if humanoid then
			humanoid.AutoRotate = true
		end
		if character then
			character.AssemblyAngularVelocity = Vector3.zero
		end
		resetPredictionState()
		z.lastActivationTime = 0
	end
	batBypass.Start = function()
		if batBypass.Connection then
			return
		end
		local character = LP.Character
		local humanoid1387 = character and character:FindFirstChildOfClass("Humanoid")
		local rootPart = character and character:FindFirstChild("HumanoidRootPart")
		if not humanoid1387 or not rootPart then
			return
		end
		batBypass.Enabled = true
		humanoid1387.AutoRotate = false
		local tool = batBypass.FindBat()
		if tool and tool.Parent ~= character then
			pcall(function()
				humanoid1387:EquipTool(tool)
			end)
		end
		batBypass.Connection = RunService.RenderStepped:Connect(function(deltaTime)
			if not batBypass.Enabled then
				batBypass.Stop()
				return
			end
			local z = batBypass.Z
			local zcfg = batBypass.ZCFG
			if _G.AceGetAntiBypassAimbotSpeed then
				zcfg.FOLLOW_SPEED = _G.AceGetAntiBypassAimbotSpeed()
			end
			local character2 = LP.Character
			local rootPart1394 = character2 and character2:FindFirstChild("HumanoidRootPart")
			local humanoid = character2 and character2:FindFirstChildOfClass("Humanoid")
			if not rootPart1394 or not humanoid or humanoid.Health <= 0 then
				return
			end
			humanoid.AutoRotate = false
			rootPart = rootPart1394
			humanoid1387 = humanoid
			tool = character2:FindFirstChildOfClass("Tool") or batBypass.FindBat()
			if tool and tool.Parent ~= character2 then
				local cur = character2:FindFirstChildOfClass("Tool")
				if not (cur and isMedusaOrStoneTool(cur)) then
					pcall(humanoid.EquipTool, humanoid, tool)
				end
			end
			z.targetPlayer = findClosestPlayer(rootPart)
			local character3 = z.targetPlayer and z.targetPlayer.Character
			local rootPart1442 = character3 and character3:FindFirstChild("HumanoidRootPart")
			character3 = character3 and character3:FindFirstChildOfClass("Humanoid")
			if not rootPart1442 or not character3 or character3.Health <= 0 then
				resetPredictionState()
				return
			end
			local position = rootPart1442.Position
			local sampleDeltaTime = math.max(deltaTime, 0.0041666666666666666)
			if z.lastTargetPos then
				local targetVelocity = (position - z.lastTargetPos) / sampleDeltaTime
				local vector = targetVelocity - z.targetVelocity
				if zcfg.MAX_VELOCITY_CHANGE < vector.Magnitude then
					targetVelocity = z.targetVelocity + vector.Unit * zcfg.MAX_VELOCITY_CHANGE
				end
				local vector3 = Vector3.new(targetVelocity.X, 0, targetVelocity.Z)
				if vector3.Magnitude > zcfg.MAX_HORIZONTAL_VELOCITY then
					local vector = vector3.Unit * zcfg.MAX_HORIZONTAL_VELOCITY
					targetVelocity = Vector3.new(vector.X, targetVelocity.Y, vector.Z)
				end
				pushBounded(z.accelerationHistory, (targetVelocity - z.targetVelocity) / sampleDeltaTime, 4)
				pushBounded(z.velocityHistory, targetVelocity, 8)
				z.targetVelocity = targetVelocity
				z.smoothedVelocity = z.smoothedVelocity:Lerp(targetVelocity, zcfg.VELOCITY_SMOOTHING)
			end
			z.lastTargetPos = position
			local isAirborne = character3.FloorMaterial == Enum.Material.Air
			z.airborneTime = isAirborne and z.airborneTime + sampleDeltaTime or 0
			if isAirborne and z.airborneTime >= zcfg.MIN_AIRBORNE_TIME then
				pushBounded(z.aerialVelocityHistory, z.targetVelocity, 6)
			elseif not isAirborne then
				z.aerialVelocityHistory = {}
			end
			local smoothedVelocity = z.smoothedVelocity
			if isAirborne and #z.aerialVelocityHistory > 0 then
				local vector = averageVectors(z.aerialVelocityHistory)
				smoothedVelocity = Vector3.new(vector.X, z.targetVelocity.Y, vector.Z) * zcfg.AIR_CONTROL_FACTOR
			end
			local changedDirectionQuickly = false
			local vector3 = Vector3.new(z.targetVelocity.X, 0, z.targetVelocity.Z)
			if vector3.Magnitude > 5 then
				local unit = vector3.Unit
				if z.previousDirection and z.previousDirection:Dot(unit) < 0.5 then
					local lastDirectionChangeTime = z.lastDirectionChangeTime
					changedDirectionQuickly = tick() - lastDirectionChangeTime < zcfg.DIRECTION_CHANGE_DETECTION_TIME
					z.lastDirectionChangeTime = tick()
				end
				z.previousDirection = unit
			end
			local predictionTime = z.currentPing + zcfg.SERVER_TICKRATE
			if changedDirectionQuickly then
				predictionTime = predictionTime * zcfg.QUICK_DIRECTION_CHANGE_MULTIPLIER
			end
			local accelerationPredictionWeight = zcfg.ACCELERATION_PREDICTION_WEIGHT
			local predictedPosition = position
				+ smoothedVelocity * predictionTime
				+ averageVectors(z.accelerationHistory)
					* accelerationPredictionWeight
					* predictionTime
					* predictionTime
					* 0.5
			local leadTime = zcfg.PREDICTION_TIME * 1.1
			local leadPosition
			if isAirborne then
				leadPosition = predictedPosition
					+ smoothedVelocity * leadTime
					+ Vector3.new(0, -0.5 * zcfg.GRAVITY * leadTime * leadTime, 0)
			else
				leadPosition = predictedPosition + smoothedVelocity * leadTime
			end
			local vector4 = Vector3.new(smoothedVelocity.X, 0, smoothedVelocity.Z)
			if vector4.Magnitude > 1 then
				leadPosition = leadPosition + (vector4.Unit * zcfg.PREDICT_AHEAD)
			end
			local targetDirection = leadPosition - rootPart.Position
			applyAngularAim(rootPart, targetDirection)
			local withinActivationRange = (position - rootPart.Position).Magnitude <= zcfg.ACTIVATE_DISTANCE
			if withinActivationRange then
				local lastActivationTime = z.lastActivationTime
				withinActivationRange = tick() - lastActivationTime >= 0.3
			end
			if withinActivationRange then
				if tool then
					pcall(tool.Activate, tool)
				end
				z.lastActivationTime = tick()
			end
			if zcfg.MIN_FOLLOW_DISTANCE < targetDirection.Magnitude then
				rootPart.AssemblyLinearVelocity = targetDirection.Unit * zcfg.FOLLOW_SPEED
			else
				rootPart.AssemblyLinearVelocity = Vector3.new(0, rootPart.AssemblyLinearVelocity.Y * 0.5, 0)
			end
		end)
	end
	batBypass.Toggle = function()
		if batBypass.Enabled then
			batBypass.Stop()
		else
			batBypass.Start()
		end
	end
end
_G.__ZeyHubbStartBypassBatV3 = function()
	local BB = _G.SnowVS and _G.SnowVS.BatBypassJoly
	if not BB then
		return
	end
	local spd = 60
	if State and State.bypassBatSpeed then
		spd = tonumber(State.bypassBatSpeed) or spd
	elseif BYPASS_AIMBOT_SPEED then
		spd = tonumber(BYPASS_AIMBOT_SPEED) or spd
	end
	if BB.ZCFG then
		BB.ZCFG.FOLLOW_SPEED = spd
	end
	if BB.Start then
		BB.Start()
	end
end
_G.__ZeyHubbStopBypassBatV3 = function()
	local BB = _G.SnowVS and _G.SnowVS.BatBypassJoly
	if BB and BB.Stop then
		BB.Stop()
	end
end
task.defer(function()
	task.wait(1)
	setClimateNeon(false)
	setClimateNeon(true)
	if setClimateNeonVisual then
		setClimateNeonVisual(true)
	end
end)