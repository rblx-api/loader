----[zynx dueks deobf my @getgenv()]
---- join https://discord.gg/7C7ybTPMd

_G.YoutRunning = false
_G.__YoutMainOriginalPos = nil

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local HS = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

-- Embedded CO2 logo image removed to reduce script size.
local LP = Players.LocalPlayer
if not LP then
    local _lpConn
    _lpConn = Players.PlayerAdded:Connect(function(p) LP = p end)
    local _t0 = tick()
    while not LP and tick() - _t0 < 15 do task.wait(0.1) end
    if _lpConn then _lpConn:Disconnect() end
end
if not LP then
    return
end

local pgui = LP:WaitForChild("PlayerGui", 20)
if not pgui then
    return
end

local camera = Workspace.CurrentCamera

do
    if type(_G.__MVPIntroCleanup) == "function" then
        pcall(_G.__MVPIntroCleanup)
    end
    _G.__MVPIntroDone = true
    _G.__MVPIntroHoldGui = function(root)
        if typeof(root) == "Instance" and root:IsA("ScreenGui") then
            root.Enabled = true
        end
    end
    _G.__MVPIntroReveal = function() end
    _G.__MVPIntroCleanup = function() end
end

_G.YoutRunning = true
_G.YoutSession = (_G.YoutSession or 0) + 1
local _mySession = _G.YoutSession

local YOUT_LANGUAGE = "en"

local YOUT_TRANSLATIONS = {
    es = { ["RESET ALL SETTINGS"]="RESTABLECER TODO", ["SETTINGS RESET"]="AJUSTES RESTABLECIDOS", ["CONFIRM?"]="¿CONFIRMAR?", ["ERROR"]="ERROR", ["Reset All Keybinds"]="RESTABLECER TECLAS", ["RESET"]="RESTABLECER", ["Keybinds"]="TECLAS", ["Carry Mode"]="MODO CARGAR", ["Lagger Mode"]="MODO LAG", ["Auto Left"]="AUTO IZQUIERDA", ["Auto Right"]="AUTO DERECHA", ["Auto Bat"]="AUTO BATE", ["Insta Reset"]="REINICIO RÁPIDO", ["TP Down"]="TP ABAJO", ["Drop Brainrot"]="SOLTAR BRAINROT", ["Hide GUI"]="OCULTAR MENÚ", ["Normal Speed"]="VELOCIDAD NORMAL", ["Carry Speed"]="VELOCIDAD CARGAR", ["Current Mode"]="MODO ACTUAL", ["ACTIVATE"]="ACTIVAR" },
    pt = { ["RESET ALL SETTINGS"]="REDEFINIR TUDO", ["SETTINGS RESET"]="CONFIGURAÇÕES REDEFINIDAS", ["CONFIRM?"]="CONFIRMAR?", ["ERROR"]="ERRO", ["Reset All Keybinds"]="REDEFINIR TECLAS", ["RESET"]="REDEFINIR", ["Keybinds"]="TECLAS", ["Carry Mode"]="MODO CARREGAR", ["Auto Left"]="AUTO ESQUERDA", ["Auto Right"]="AUTO DIREITA", ["Hide GUI"]="OCULTAR MENU", ["Normal Speed"]="VELOCIDADE NORMAL", ["Carry Speed"]="VELOCIDADE CARREGAR", ["ACTIVATE"]="ATIVAR" },
    fr = { ["RESET ALL SETTINGS"]="RÉINITIALISER", ["SETTINGS RESET"]="PARAMÈTRES RÉINITIALISÉS", ["CONFIRM?"]="CONFIRMER ?", ["ERROR"]="ERREUR", ["Reset All Keybinds"]="RÉINITIALISER LES TOUCHES", ["RESET"]="RÉINITIALISER", ["Keybinds"]="RACCOURCIS", ["Carry Mode"]="MODE PORTER", ["Auto Left"]="AUTO GAUCHE", ["Auto Right"]="AUTO DROITE", ["Hide GUI"]="MASQUER LE MENU", ["Normal Speed"]="VITESSE NORMALE", ["Carry Speed"]="VITESSE PORTER", ["ACTIVATE"]="ACTIVER" },
    de = { ["RESET ALL SETTINGS"]="ALLES ZURÜCKSETZEN", ["SETTINGS RESET"]="EINSTELLUNGEN ZURÜCKGESETZT", ["CONFIRM?"]="BESTÄTIGEN?", ["ERROR"]="FEHLER", ["Reset All Keybinds"]="TASTEN ZURÜCKSETZEN", ["RESET"]="ZURÜCKSETZEN", ["Keybinds"]="TASTEN", ["Carry Mode"]="TRAGEMODUS", ["Auto Left"]="AUTO LINKS", ["Auto Right"]="AUTO RECHTS", ["Hide GUI"]="MENÜ AUSBLENDEN", ["Normal Speed"]="NORMALE GESCHWINDIGKEIT", ["Carry Speed"]="TRAGEGESCHWINDIGKEIT", ["ACTIVATE"]="AKTIVIEREN" },
}

-- Intro screen removed: the hub now opens directly without a logo splash.

local function localizeYoutInterface(root)
    local dictionary = YOUT_TRANSLATIONS[YOUT_LANGUAGE]
    if not dictionary or not root then return end
    for _, object in ipairs(root:GetDescendants()) do
        if object:IsA("TextLabel") or object:IsA("TextButton") then
            local source = object:GetAttribute("YoutSourceText") or object.Text
            object:SetAttribute("YoutSourceText", source)
            local translated = dictionary[source]
            if translated then object.Text = translated end
        end
    end
end

local function youtTranslate(source)
    local dictionary = YOUT_TRANSLATIONS[YOUT_LANGUAGE]
    return (dictionary and dictionary[source]) or source
end

local _tick          = tick
local _clamp         = math.clamp
local _floor         = math.floor
local _abs           = math.abs
local _huge          = math.huge
local _sqrt          = math.sqrt
local _V3new         = Vector3.new
local _V3zero        = Vector3.zero
local _CFnew         = CFrame.new
local _CFlookAt      = CFrame.lookAt
local _RayParams_new = RaycastParams.new

local _GetPlayersCached
do
    local cache, cacheTime = nil, 0
    _GetPlayersCached = function()
        local now = _tick()
        if cache and now - cacheTime < 0.03 then return cache end
        cache = Players:GetPlayers()
        cacheTime = now
        return cache
    end
end

local function waitForCharReady(char, timeout)
    timeout = timeout or 5
    local deadline = _tick() + timeout
    while (not char) or (not char.Parent)
          or (not char:FindFirstChild("HumanoidRootPart"))
          or (not char:FindFirstChildOfClass("Humanoid")) do
        if _tick() > deadline then return false end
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
BAT_AIMBOT_MODE = "V1"
BAT_AIM_V2_SPEED = 59
BAT_AIM_V2_LAGGER_SPEED = 40
CONFIG_FILE = "ZYNX_HUB_" .. tostring(LP.UserId) .. ".json"
_isDraggingButton = false

backgroundIndex = 1
-- Upload the supplied ZYNX HUB avatar to Roblox and put its image asset ID below.
-- "0" is a safe placeholder; Background 1 will remain blank until an ID is supplied.
local ZYNX_AVATAR_ASSET_ID = "0"
backgroundImages = {
    ZYNX_AVATAR_ASSET_ID,
    "119872918184711",
}

backgroundImageTransparency = 0
backgroundMode = "Background 1"
backgroundSelectorLabel = nil
floatingButtonScale = 1
_floatingUIScales = {}

local function setYoutAssetImage(guiObject, assetId)
    if not guiObject or not assetId then return end
    assetId = tostring(assetId)
    local direct = "rbxassetid://" .. assetId
    guiObject.Image = direct
    guiObject.ImageTransparency = 0
    task.spawn(function()
        local resolved = nil
        local ok, objects = pcall(function() return game:GetObjects(direct) end)
        if ok and type(objects) == "table" then
            for _, object in ipairs(objects) do
                if object:IsA("Decal") or object:IsA("Texture") then
                    if object.Texture and object.Texture ~= "" then resolved = object.Texture end
                elseif object:IsA("ImageLabel") or object:IsA("ImageButton") then
                    if object.Image and object.Image ~= "" then resolved = object.Image end
                end
                if not resolved then
                    for _, descendant in ipairs(object:GetDescendants()) do
                        if descendant:IsA("Decal") or descendant:IsA("Texture") then
                            if descendant.Texture and descendant.Texture ~= "" then resolved = descendant.Texture; break end
                        elseif descendant:IsA("ImageLabel") or descendant:IsA("ImageButton") then
                            if descendant.Image and descendant.Image ~= "" then resolved = descendant.Image; break end
                        end
                    end
                end
                pcall(function() object:Destroy() end)
                if resolved then break end
            end
        end
        if guiObject and guiObject.Parent and resolved and resolved ~= "" then guiObject.Image = resolved end
        pcall(function() game:GetService("ContentProvider"):PreloadAsync({guiObject}) end)
        task.wait(1.25)
        if guiObject and guiObject.Parent then
            local loaded = false
            pcall(function() loaded = guiObject.IsLoaded end)
            if not loaded then
                guiObject.Image = "rbxthumb://type=Asset&id=" .. assetId .. "&w=420&h=420"
                pcall(function() game:GetService("ContentProvider"):PreloadAsync({guiObject}) end)
            end
        end
    end)
end

function applyBackgroundMode(mode)
    if mode == "Background 1" then
        backgroundMode = "Background 1"
        backgroundIndex = 1
    elseif mode == "Background 2" then
        backgroundMode = "Background 2"
        backgroundIndex = 2
    else
        backgroundMode = "None"
        backgroundIndex = 1
    end

    if main then
        main.BackgroundColor3 = Color3.fromRGB(5, 3, 18)
        main.BackgroundTransparency = backgroundMode == "None" and 0 or 1
        local bgImage = main:FindFirstChild("BackgroundImage")
        if bgImage then
            if backgroundMode == "None" then
                bgImage.ImageTransparency = 1
                bgImage.Image = ""
            else
                local assetId = backgroundImages[backgroundIndex]
                if assetId and tostring(assetId) ~= "" and tostring(assetId) ~= "0" then
                    bgImage.ImageTransparency = 0
                    setYoutAssetImage(bgImage, assetId)
                else
                    bgImage.ImageTransparency = 1
                    bgImage.Image = ""
                end
            end
        end
    end
    if backgroundSelectorLabel then backgroundSelectorLabel.Text = backgroundMode end
end

local COLOR_THEMES = {
    ["Purple"] = Color3.fromRGB(151, 78, 255),
    ["Cyan"] = Color3.fromRGB(42, 220, 255),
    ["Blue"] = Color3.fromRGB(70, 125, 255),
}
local THEME_ORDER = {"Purple", "Cyan", "Blue"}

currentColorTheme = "Purple"
selectedColor = COLOR_THEMES["Purple"]

function getThemeColor() return selectedColor end

function youtGradient(c)
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, c:Lerp(Color3.new(1,1,1), 0.45)),
        ColorSequenceKeypoint.new(0.45, c),
        ColorSequenceKeypoint.new(1.00, c:Lerp(Color3.new(0,0,0), 0.45)),
    })
end

local ACTIVE_PINK = Color3.fromRGB(151, 78, 255)

local function activePinkShine()
    local c = selectedColor or Color3.fromRGB(151, 78, 255)
    local black, white = Color3.new(0, 0, 0), Color3.new(1, 1, 1)
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, c:Lerp(black, 0.72)),
        ColorSequenceKeypoint.new(0.20, c:Lerp(black, 0.38)),
        ColorSequenceKeypoint.new(0.40, c:Lerp(white, 0.18)),
        ColorSequenceKeypoint.new(0.47, c:Lerp(white, 0.70)),
        ColorSequenceKeypoint.new(0.50, white),
        ColorSequenceKeypoint.new(0.53, c:Lerp(white, 0.70)),
        ColorSequenceKeypoint.new(0.60, c:Lerp(black, 0.16)),
        ColorSequenceKeypoint.new(0.80, c:Lerp(black, 0.46)),
        ColorSequenceKeypoint.new(1.00, c:Lerp(black, 0.72)),
    })
end

local ACTIVE_SHINE_GRADS = setmetatable({}, { __mode = "k" })
local _activeShineHeartbeat = nil

local function setAnimatedActiveShine(grad, enabled, rotation)
    if not grad then return end
    if enabled then
        ACTIVE_SHINE_GRADS[grad] = rotation or grad.Rotation or 0
        grad.Color = activePinkShine()
        grad.Rotation = rotation or grad.Rotation or 45
        grad.Offset = Vector2.new(-1.2, -1.2)
        if not _activeShineHeartbeat then
            _activeShineHeartbeat = RunService.Heartbeat:Connect(function()
                local t = tick() * 2.4
                local live = false
                for g, rot in pairs(ACTIVE_SHINE_GRADS) do
                    if g and g.Parent then
                        live = true
                        g.Rotation = rot or g.Rotation
                        local p = ((t % 2.8) / 1.4) - 1.0
                        g.Offset = Vector2.new(p, p)
                    else
                        ACTIVE_SHINE_GRADS[g] = nil
                    end
                end
                if not live and _activeShineHeartbeat then
                    _activeShineHeartbeat:Disconnect()
                    _activeShineHeartbeat = nil
                end
            end)
        end
    else
        ACTIVE_SHINE_GRADS[grad] = nil
        grad.Offset = Vector2.new(0, 0)
    end
end

function youtGradientSoft(c)
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, c:Lerp(Color3.new(1,1,1), 0.75)),
        ColorSequenceKeypoint.new(0.50, c:Lerp(Color3.new(1,1,1), 0.25)),
        ColorSequenceKeypoint.new(1.00, c:Lerp(Color3.new(0,0,0), 0.15)),
    })
end

function youtGradientDark(c)
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, c:Lerp(Color3.fromRGB(0,0,0), 0.35)),
        ColorSequenceKeypoint.new(0.55, c:Lerp(Color3.fromRGB(0,0,0), 0.65)),
        ColorSequenceKeypoint.new(1.00, c:Lerp(Color3.fromRGB(0,0,0), 0.80)),
    })
end

function applyYoutGradientToLabel(label, c)
    if not label then return end
    local grad = label:FindFirstChildOfClass("UIGradient")
    if not grad then grad = Instance.new("UIGradient", label) end
    grad.Rotation = 0
    grad.Color = youtGradient(c)
end

local _lastThemeUpdate = 0
local _lastThemeColor = nil
local _themeRefreshQueued = false

function applyColorTheme(themeName)
    local color = COLOR_THEMES[themeName]
    if not color then return end
    currentColorTheme = themeName
    selectedColor = color
    updateAllUIThemeColors(color, true)
    saveAllSettings()
end

_uicStroke = nil
_uicAvatarStroke = nil
_uicHandle = nil
_uicLine = nil

function applySpeedLabelTheme(label, color)
    if not (label and label.Parent) then return end
    color = color or selectedColor
    if not color then return end
    local white = Color3.new(1, 1, 1)
    label.TextColor3 = white
    local grad = label:FindFirstChildOfClass("UIGradient")
    if grad then
        grad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0.0, color),
            ColorSequenceKeypoint.new(0.3, color:Lerp(white, 0.30)),
            ColorSequenceKeypoint.new(0.5, color:Lerp(white, 0.75)),
            ColorSequenceKeypoint.new(0.7, color:Lerp(white, 0.30)),
            ColorSequenceKeypoint.new(1.0, color),
        })
    end
end

function updateAllUIThemeColors(color, force)
    color = color or selectedColor
    if not color then return end
    local now = _tick()
    if not force and color == _lastThemeColor and now - _lastThemeUpdate < 0.1 then return end
    _lastThemeUpdate = now
    _lastThemeColor = color

    if progressFill then
        progressFill.BackgroundColor3 = color
        local grad = progressFill:FindFirstChildOfClass("UIGradient")
        if grad then
            grad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0.00, color:Lerp(Color3.new(1,1,1), 0.24)),
                ColorSequenceKeypoint.new(0.50, color),
                ColorSequenceKeypoint.new(1.00, color:Lerp(Color3.new(0,0,0), 0.58)),
            })
            grad.Rotation = 0
        end
    end
    if speedLabel then applySpeedLabelTheme(speedLabel, color) end
    if pbFrame then
        local grayAccent = color
        local border = pbFrame:FindFirstChild("OuterStroke") or pbFrame:FindFirstChildOfClass("UIStroke")
        if border then border.Color = grayAccent end
        local title = pbFrame:FindFirstChild("DiscordText", true)
        if title then title.TextColor3 = Color3.fromRGB(161, 161, 161) end
        local fpsNeon = pbFrame:FindFirstChild("FPSNeon", true)
        if fpsNeon then fpsNeon.TextColor3 = Color3.fromRGB(135, 135, 135) end
        local pingNeon = pbFrame:FindFirstChild("PingNeon", true)
        if pingNeon then pingNeon.TextColor3 = Color3.fromRGB(135, 135, 135) end
        local divider = pbFrame:FindFirstChild("Divider", true)
        if divider and divider:IsA("Frame") then divider.BackgroundColor3 = grayAccent end
    end

    if _uicStroke then _uicStroke.Color = color end
    if _uicAvatarStroke then _uicAvatarStroke.Color = color end
    if _uicHandle then _uicHandle.TextColor3 = color end
    if _uicLine then _uicLine.BackgroundColor3 = color end

    local function searchAndUpdateText(parent)
        for _, child in ipairs(parent:GetDescendants()) do
            if child:IsA("TextLabel") then
                if child.Name == "SpeedLabel" then
                    applySpeedLabelTheme(child, color)
                elseif child.Name == "ConfigLabel" then
                    child.TextColor3 = child:GetAttribute("ThemeActive") and Color3.fromRGB(255,255,255) or Color3.fromRGB(242,244,255)
                elseif child.Parent and child.Parent:IsA("TextButton") and child.Parent.Name:match("^Seg%d+$") then
                    child.TextColor3 = child.Parent:GetAttribute("ThemeActive") and Color3.fromRGB(255,255,255) or color:Lerp(Color3.new(1,1,1), 0.34)
                end
            elseif child:IsA("TextBox") then
                if child.BackgroundTransparency < 0.98 then
                    child.BackgroundColor3 = color:Lerp(Color3.new(0,0,0), 0.78)
                end
                child.TextColor3 = Color3.fromRGB(255,255,255)
            elseif child:IsA("TextButton") or child:IsA("ImageButton") then
                if child.BackgroundTransparency < 0.98 then
                    local active = child:GetAttribute("ThemeActive") == true or child:GetAttribute("MobActive") == true
                    if not active then
                        for _, effect in ipairs(child:GetChildren()) do
                            if effect:IsA("UIGradient") and ACTIVE_SHINE_GRADS[effect] then active = true; break end
                        end
                    end
                    child.BackgroundColor3 = color:Lerp(Color3.new(0,0,0), active and 0.30 or 0.48)
                end
                if child:IsA("TextButton") and child.BackgroundTransparency < 0.98 then
                    child.TextColor3 = Color3.fromRGB(255,255,255)
                end
            elseif child:IsA("UIStroke") then
                if child.Name == "TabStroke" then
                    local surface = child.Parent
                    local tabButton = surface and surface.Parent
                    local tabActive = tabButton and tabButton:GetAttribute("ThemeTabActive") == true
                    child.Color = tabActive and Color3.fromRGB(255,255,255) or color
                    child.Transparency = tabActive and 0.18 or 0.40
                    child.Thickness = tabActive and 1.2 or 1
                elseif child.Transparency > 0.05 then
                    child.Color = color
                end
            elseif child:IsA("Frame") then
                if child.Name == "Underline" then
                    local tabButton = child.Parent
                    local tabActive = tabButton and tabButton:GetAttribute("ThemeTabActive") == true
                    child.BackgroundColor3 = tabActive and Color3.fromRGB(255,255,255) or color:Lerp(Color3.new(0,0,0), 0.38)
                elseif child.Name == "RowAccent" or child.Name == "SectAccent" or child.Name == "Fill" or child.Name == "Knob" then
                    child.BackgroundColor3 = color
                elseif child.Name == "TabSurface" then
                    local tabButton = child.Parent
                    local tabActive = tabButton and tabButton:GetAttribute("ThemeTabActive") == true
                    child.BackgroundColor3 = color:Lerp(Color3.new(0,0,0), tabActive and 0.42 or 0.70)
                    child.BackgroundTransparency = tabActive and 0 or 0.12
                elseif child.Name == "SelectedSlide" then
                    child.BackgroundColor3 = color:Lerp(Color3.new(0,0,0), 0.40)
                    local slideGrad = child:FindFirstChildOfClass("UIGradient")
                    if slideGrad then slideGrad.Color = youtGradient(color:Lerp(Color3.new(0,0,0), 0.40)) end
                    local slideStroke = child:FindFirstChildOfClass("UIStroke")
                    if slideStroke then slideStroke.Color = color:Lerp(Color3.new(1,1,1), 0.25) end
                elseif child.Name == "ToggleBox" or child.Name == "Track" or child.Name == "SegmentedControl" or child.Name == "StealModeSelector" then
                    child.BackgroundColor3 = color:Lerp(Color3.new(0,0,0), 0.78)
                elseif child.Name == "ConfigRow" then
                    child.BackgroundColor3 = color:Lerp(Color3.fromRGB(25, 28, 40), 0.84)
                end
            elseif child:IsA("UIGradient") then
                if ACTIVE_SHINE_GRADS[child] then
                    child.Color = activePinkShine()
                elseif child.Name == "TabBgGrad" then
                    child.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, color:Lerp(Color3.new(0,0,0), 0.55)),
                        ColorSequenceKeypoint.new(1, color:Lerp(Color3.new(0,0,0), 0.82)),
                    })
                elseif child.Parent and (child.Parent:IsA("TextButton") or child.Parent:IsA("ImageButton")) then
                    child.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, color:Lerp(Color3.new(0,0,0), 0.62)),
                        ColorSequenceKeypoint.new(0.5, color:Lerp(Color3.new(0,0,0), 0.42)),
                        ColorSequenceKeypoint.new(1, color:Lerp(Color3.new(0,0,0), 0.68)),
                    })
                end
            end
        end
    end
    if gui then searchAndUpdateText(gui) end
    if main then
        local title = main:FindFirstChild("HubTitle")
        if title and title:IsA("TextLabel") then
            title.TextColor3 = color
            local titleGrad = title:FindFirstChildOfClass("UIGradient")
            if titleGrad then titleGrad.Color = activePinkShine() end
        end
        local menuDiscord = main:FindFirstChild("MenuDiscordText")
        if menuDiscord and menuDiscord:IsA("TextLabel") then
            applySpeedLabelTheme(menuDiscord, color)
        end
    end
    local character = LP and LP.Character
    local head = character and character:FindFirstChild("Head")
    local speedBillboard = head and head:FindFirstChild("YoutSpeedIndicator")
    local discordAboveCharacter = speedBillboard and speedBillboard:FindFirstChild("DiscordText")
    if discordAboveCharacter and discordAboveCharacter:IsA("TextLabel") then
        applySpeedLabelTheme(discordAboveCharacter, color)
    end
    for grad in pairs(ACTIVE_SHINE_GRADS) do
        if grad and grad.Parent then grad.Color = activePinkShine() end
    end
    for _, tab in ipairs(tabButtons or {}) do
        tab.TextColor3 = Color3.fromRGB(255,255,255)
        tab.TextTransparency = 0
        tab.BackgroundTransparency = 1
        local surface = tab:FindFirstChild("TabSurface")
        if surface then surface.ClipsDescendants = true end
    end
    if main then
        local rail = main:FindFirstChild("YoutRightRail")
        local ring = rail and rail:FindFirstChild("AvatarRing")
        local ringStroke = ring and ring:FindFirstChildOfClass("UIStroke")
        if ringStroke then ringStroke.Color = color end
    end
    if _G.__YoutRefreshESPTheme then pcall(_G.__YoutRefreshESPTheme, color) end
    if main then
        local titleFrame = main:FindFirstChild("Frame")
        if titleFrame then
            for _, child in ipairs(titleFrame:GetDescendants()) do
                if child:IsA("UIStroke") and child.Color == Color3.fromRGB(183, 183, 183) then
                    child.Color = color
                end
            end
        end
    end
    if colorSelectorLabel then
        colorSelectorLabel.Text = currentColorTheme
        colorSelectorLabel.TextColor3 = color
    end
    if _G.__YoutStealModeSetter and selectedStealMode then
        pcall(_G.__YoutStealModeSetter, selectedStealMode)
    end

    if _G._youtStealSlide then
        _G._youtStealSlide.BackgroundColor3 = color:Lerp(Color3.new(0,0,0), 0.45)
        local sg = _G._youtStealSlide:FindFirstChildOfClass("UIGradient")
        if sg then sg.Color = activePinkShine() end
        local ss = _G._youtStealSlide:FindFirstChildOfClass("UIStroke")
        if ss then ss.Color = color:Lerp(Color3.new(1,1,1), 0.30) end
    end

    if miniBtn then
        miniBtn.BackgroundColor3 = color:Lerp(Color3.new(0,0,0), 0.42)
        miniBtn.TextColor3 = Color3.fromRGB(255,255,255)
        local stroke = miniBtn:FindFirstChildOfClass("UIStroke")
        if stroke then
            stroke.Color = color
            stroke.Thickness = 1.6
            stroke.Transparency = 0.05
        end
    end

    if MobilePanel then
        for _, btn in ipairs(MobilePanel:GetChildren()) do
            if btn:IsA("TextButton") and btn:FindFirstChild("BtnGrad") then
                paintFloatingBtn(btn, btn:GetAttribute("MobActive") == true)
            end
        end
    end
    if instaResetFloatingButton then
        local frame = instaResetFloatingButton:FindFirstChild("Frame", true)
        if frame then paintFloatingBtn(frame, false) end
    end
end

local HOMERO_CFG = {
    body = { 10725826963, 86500008, 86500054, 86500036, 86500064, 86500078 },
    aplicarCuerpo = true,
    items = {
        { id = 103227869700418, offset = _CFnew(0,0,0) },
        { id = 84952305140948,   offset = _CFnew(0,0,0) },
        { id = 122465238537030,  offset = _CFnew(0,0,0) },
    },
    shirt = nil,
    pants = "rbxassetid://78591690208112",
    skinColor = Color3.fromRGB(234,184,146),
    headColor = Color3.fromRGB(0,0,0),
}

local TAG = "LocalOutfit_"

local function loadObjects(id)
    local ok, res = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(id)) end)
    if ok and typeof(res) == "table" and #res > 0 then return res end
    ok, res = pcall(function() return game:GetService("InsertService"):LoadAsset(id) end)
    if ok and res then return { res } end
    return nil
end

local function collectParts(objs)
    local out = {}
    for _, o in ipairs(objs) do
        if o:IsA("BasePart") then out[#out + 1] = o end
        for _, d in ipairs(o:GetDescendants()) do
            if d:IsA("BasePart") then out[#out + 1] = d end
        end
    end
    return out
end

local function findAtt(char, name)
    for _, p in ipairs(char:GetDescendants()) do
        if p:IsA("Attachment") and p.Name == name and p.Parent:IsA("BasePart") then return p end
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
                    c.CanCollide = false; c.Anchored = false; c.Massless = true
                    c.Size = orig.Size; c.CFrame = orig.CFrame; c.Parent = char
                    local w = Instance.new("WeldConstraint")
                    w.Part0 = orig; w.Part1 = c; w.Parent = c
                    if orig:GetAttribute("YoutOutfitOriginalTransparency") == nil then
                        orig:SetAttribute("YoutOutfitOriginalTransparency", orig.Transparency)
                    end
                    orig.Transparency = 1
                    total = total + 1
                end
            end
            for _, o in ipairs(objs) do pcall(function() o:Destroy() end) end
        end
    end
    return total
end

local function attachItem(char, entry)
    local objs = loadObjects(entry.id)
    if not objs then return false end
    local handle
    for _, p in ipairs(collectParts(objs)) do
        if p.Name == "Handle" then handle = p; break end
        if not handle then handle = p end
    end
    if not handle then
        for _, o in ipairs(objs) do pcall(function() o:Destroy() end) end
        return false
    end
    local H = handle:Clone()
    for _, o in ipairs(objs) do pcall(function() o:Destroy() end) end
    H.Name = TAG .. "item_" .. tostring(entry.id)
    H.CanCollide = false; H.Anchored = false; H.Massless = true
    local wrap = H:FindFirstChildWhichIsA("WrapLayer")
    local target, c0, c1
    if wrap then
        target = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or char:FindFirstChild("HumanoidRootPart")
        c0 = entry.offset or _CFnew(); c1 = _CFnew()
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
    if not target then H:Destroy(); return false end
    H.CFrame = target.CFrame * c0 * c1:Inverse()
    H.Parent = char
    local w = Instance.new("Weld")
    w.Part0 = target; w.Part1 = H; w.C0 = c0; w.C1 = c1; w.Parent = H
    return true
end

function applyHomeroOutfit(char)
    if not char then char = LP.Character end
    if not char then return end
    char:WaitForChild("Humanoid", 10)
    char:WaitForChild("Head", 10)
    task.wait(0.4)
    for _, d in ipairs(char:GetChildren()) do
        if d.Name:sub(1, #TAG) == TAG then pcall(function() d:Destroy() end) end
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
            if h then h.Transparency = 1 end
        end
    end
    if HOMERO_CFG.shirt then
        local s = char:FindFirstChildWhichIsA("Shirt") or Instance.new("Shirt")
        s.Name = "Shirt"; s.ShirtTemplate = HOMERO_CFG.shirt; s.Parent = char
    end
    if HOMERO_CFG.pants then
        local p = char:FindFirstChildWhichIsA("Pants") or Instance.new("Pants")
        p.Name = "Pants"; p.PantsTemplate = HOMERO_CFG.pants; p.Parent = char
    end
    if HOMERO_CFG.aplicarCuerpo then applyBody(char) end
    for _, e in ipairs(HOMERO_CFG.items) do attachItem(char, e) end
end

local _originalAppearance = nil

local function captureOriginalAppearance(char)
    if not char or _originalAppearance then return end
    local data = { bodyColors = nil, shirt = nil, pants = nil, headMesh = nil, headTexture = nil }
    local bc = char:FindFirstChildWhichIsA("BodyColors")
    if bc then
        data.bodyColors = {
            head = bc.HeadColor3, torso = bc.TorsoColor3,
            leftArm = bc.LeftArmColor3, rightArm = bc.RightArmColor3,
            leftLeg = bc.LeftLegColor3, rightLeg = bc.RightLegColor3,
        }
    end
    local sh = char:FindFirstChildWhichIsA("Shirt")
    if sh then data.shirt = sh.ShirtTemplate end
    local pa = char:FindFirstChildWhichIsA("Pants")
    if pa then data.pants = pa.PantsTemplate end
    local head = char:FindFirstChild("Head")
    if head then
        local sm = head:FindFirstChildWhichIsA("SpecialMesh")
        if sm and sm.MeshType == Enum.MeshType.FileMesh then
            data.headMesh = sm.MeshId; data.headTexture = sm.TextureId
        end
    end
    _originalAppearance = data
end

local function clearPreviousOutfitAssets(char)
    if not char then return end
    for _, child in ipairs(char:GetChildren()) do
        if child.Name:sub(1, #TAG) == TAG
        or child.Name == "AuFfitAccessory"
        or child.Name == "Korblox_RightLeg"
        or child.Name == "Korblox_LeftLeg" then
            pcall(function() child:Destroy() end)
        elseif child:IsA("CharacterMesh") and child.BodyPart == Enum.BodyPart.Head then
            pcall(function() child:Destroy() end)
        end
    end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            local oT = part:GetAttribute("YoutOutfitOriginalTransparency")
            if oT ~= nil then
                part.Transparency = oT
                part:SetAttribute("YoutOutfitOriginalTransparency", nil)
            end
            local oLT = part:GetAttribute("YoutOutfitOriginalLocalTransparency")
            if oLT ~= nil then
                part.LocalTransparencyModifier = oLT
                part:SetAttribute("YoutOutfitOriginalLocalTransparency", nil)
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
    if head and head:IsA("MeshPart") and head:GetAttribute("YoutOutfitModifiedMeshPart") then
        pcall(function()
            head.MeshId = head:GetAttribute("YoutOutfitOriginalMeshId") or ""
            head.TextureID = head:GetAttribute("YoutOutfitOriginalTextureId") or ""
        end)
        head:SetAttribute("YoutOutfitModifiedMeshPart", nil)
        head:SetAttribute("YoutOutfitOriginalMeshId", nil)
        head:SetAttribute("YoutOutfitOriginalTextureId", nil)
    elseif head then
        local sm = head:FindFirstChildWhichIsA("SpecialMesh")
        if sm and sm:GetAttribute("YoutOutfitCreatedMesh") then sm:Destroy()
        elseif sm and sm:GetAttribute("YoutOutfitModifiedMesh") then
            sm.MeshId = sm:GetAttribute("YoutOutfitOriginalMeshId") or ""
            sm.TextureId = sm:GetAttribute("YoutOutfitOriginalTextureId") or ""
            sm:SetAttribute("YoutOutfitModifiedMesh", nil)
            sm:SetAttribute("YoutOutfitOriginalMeshId", nil)
            sm:SetAttribute("YoutOutfitOriginalTextureId", nil)
        end
    end
end

local function applyNoOutfit(char)
    if not char then char = LP.Character end
    if not char then return end
    for _, d in ipairs(char:GetChildren()) do
        if d.Name:sub(1, #TAG) == TAG then pcall(function() d:Destroy() end) end
    end
    local oldAcc = char:FindFirstChild("AuFfitAccessory")
    if oldAcc then pcall(function() oldAcc:Destroy() end) end
    local oldKorbloxR = char:FindFirstChild("Korblox_RightLeg")
    if oldKorbloxR then pcall(function() oldKorbloxR:Destroy() end) end
    local oldKorbloxL = char:FindFirstChild("Korblox_LeftLeg")
    if oldKorbloxL then pcall(function() oldKorbloxL:Destroy() end) end
    for _, d in ipairs(char:GetChildren()) do
        if d:IsA("CharacterMesh") and d.BodyPart == Enum.BodyPart.Head then
            pcall(function() d:Destroy() end)
        end
    end
    local head = char:FindFirstChild("Head")
    if head then
        head.Transparency = 0; head.CanCollide = true; head.LocalTransparencyModifier = 0
        local face = head:FindFirstChild("face")
        if face then face.Transparency = 0 end
        local sm = head:FindFirstChildWhichIsA("SpecialMesh")
        if sm then
            if _originalAppearance and _originalAppearance.headMesh then
                sm.MeshId = _originalAppearance.headMesh
                sm.TextureId = _originalAppearance.headTexture or ""
            else
                pcall(function() sm:Destroy() end)
            end
        end
    end
    pcall(function()
        local neck = char:FindFirstChild("Neck")
        if neck then neck.Enabled = true end
    end)
    for _, partName in ipairs({"RightUpperLeg", "RightLowerLeg", "RightFoot", "LeftUpperLeg", "LeftLowerLeg", "LeftFoot"}) do
        local limb = char:FindFirstChild(partName)
        if limb then limb.Transparency = 0 end
    end
    if _originalAppearance and _originalAppearance.bodyColors then
        local bc = char:FindFirstChildWhichIsA("BodyColors") or Instance.new("BodyColors")
        local o = _originalAppearance.bodyColors
        bc.HeadColor3 = o.head; bc.TorsoColor3 = o.torso
        bc.LeftArmColor3 = o.leftArm; bc.RightArmColor3 = o.rightArm
        bc.LeftLegColor3 = o.leftLeg; bc.RightLegColor3 = o.rightLeg
        bc.Parent = char
    end
    if _originalAppearance and _originalAppearance.shirt then
        local s = char:FindFirstChildWhichIsA("Shirt") or Instance.new("Shirt")
        s.ShirtTemplate = _originalAppearance.shirt; s.Parent = char
    end
    if _originalAppearance and _originalAppearance.pants then
        local p = char:FindFirstChildWhichIsA("Pants") or Instance.new("Pants")
        p.PantsTemplate = _originalAppearance.pants; p.Parent = char
    end
    for _, a in ipairs(char:GetChildren()) do
        if a:IsA("Accessory") then
            local h = a:FindFirstChild("Handle")
            if h then h.Transparency = 0 end
        end
    end
end

local OUTFITS = {
    { label = "OFF", customApply = applyNoOutfit },
    {
        accessory = 134121637145513,
        offset = _V3new(0.0000, 0.3000, 0.0000),
        headMesh = "rbxassetid://97775534287645",
        headTexture = "rbxassetid://85261384027747",
        shirt = "rbxassetid://5340654651",
        pants = nil,
        label = "Store 1",
    },
    {
        accessory = 123800647409495,
        offset = _V3new(0.0000, 1.4000, -0.1000),
        headMesh = "rbxassetid://113112170498124",
        headTexture = "rbxassetid://139035320790806",
        shirt = "rbxassetid://104075024263435",
        pants = "rbxassetid://9164888166",
        label = "Store 2",
    },
    { label = "Homero Chino", customApply = applyHomeroOutfit },
}
local currentOutfitIndex = 1
local outfitSelectorLabel = nil

OUTFIT_HEADLESS = OUTFIT_HEADLESS or false
OUTFIT_KORBLOX   = OUTFIT_KORBLOX or "none"
setOutfitHeadlessVisual = nil
setOutfitKorbloxVisual  = nil

BAT_SKIN_LIST = { "None", "Katana" }
currentBatSkin = "None"
batSkinSelectorLabel = nil
_batSkinWatcherConn = nil
_batSkinApplyCooldown = 0
_batSkinState = _G.__YoutBatSkinState
if type(_batSkinState) ~= "table" then
    _batSkinState = { applying = false, lastCheck = 0, lastTool = nil }
    _G.__YoutBatSkinState = _batSkinState
end

do
    local Skins_Players = game:GetService("Players")
    local Skins_LP = Skins_Players.LocalPlayer

    local State = {
        OriginalKatanaTemplate = nil,
        ExactTemplates = {},
        ExactTemplateSearched = {},
        ExactAssetIds = { KATANA = "" },
        Original = {},
    }

    local SKIN_SOUND_IDS = { KATANA = "rbxassetid://111808555599832" }

    local function setPartSafe(part)
        if not part or not part:IsA("BasePart") then return end
        part.Anchored = false
        part.CanCollide = false
        part.CanTouch = false
        part.CanQuery = false
        part.Massless = true
    end

    local function weldToHandle(part, handle)
        if not part or not handle or not part:IsA("BasePart") or not handle:IsA("BasePart") then return end
        setPartSafe(part)
        local weld = Instance.new("WeldConstraint")
        weld.Name = "FlowerSkin_AssetWeld"
        weld.Part0 = handle
        weld.Part1 = part
        weld.Parent = part
    end

    local function findBatTool()
        local character = Skins_LP.Character
        if character then
            local tool = character:FindFirstChild("Bat")
            if tool and tool:IsA("Tool") then return tool end
        end
        local backpack = Skins_LP:FindFirstChildOfClass("Backpack")
        if backpack then
            local tool = backpack:FindFirstChild("Bat")
            if tool and tool:IsA("Tool") then return tool end
        end
        return nil
    end

    local function rememberOriginal(tool)
        if not tool then return end
        local handle = tool:FindFirstChild("Handle")
        local slash = tool:FindFirstChild("Slash")
        State.Original[tool] = State.Original[tool] or {}
        local original = State.Original[tool]
        if handle and handle:IsA("BasePart") and not original.Handle then
            original.Handle = {
                Transparency = handle.Transparency,
                LocalTransparencyModifier = handle.LocalTransparencyModifier,
                CastShadow = handle.CastShadow,
            }
        end
        if slash and slash:IsA("Sound") and not original.SlashSoundId then
            original.SlashSoundId = slash.SoundId
        end
    end

    local function hideOriginalHandle(tool, hidden)
        local handle = tool and tool:FindFirstChild("Handle")
        if not handle or not handle:IsA("BasePart") then return end
        rememberOriginal(tool)
        if hidden then
            handle.LocalTransparencyModifier = 1
            handle.Transparency = 1
            handle.CastShadow = false
        else
            local original = State.Original[tool] and State.Original[tool].Handle
            handle.LocalTransparencyModifier = original and original.LocalTransparencyModifier or 0
            handle.Transparency = original and original.Transparency or 0
            handle.CastShadow = original and original.CastShadow
            if handle.CastShadow == nil then handle.CastShadow = true end
        end
    end

    local function setSlashSound(tool, soundId)
        rememberOriginal(tool)
        local slash = tool and tool:FindFirstChild("Slash")
        if slash and slash:IsA("Sound") then
            slash.SoundId = soundId or ((State.Original[tool] and State.Original[tool].SlashSoundId) or slash.SoundId)
        end
    end

    local function removeSkin(tool)
        if not tool then return end
        local oldFolder = tool:FindFirstChild("FlowerSkin_KatanaRealistic")
        if oldFolder then oldFolder:Destroy() end
        local oldLoose = tool:FindFirstChild("FlowerSkin_AssetKatana")
        if oldLoose then oldLoose:Destroy() end
        hideOriginalHandle(tool, false)
        setSlashSound(tool, nil)
    end

    local COLORS = {
        red = Color3.new(0.784314, 0, 0),
        red2 = Color3.new(1, 0.392157, 0.392157),
        gold = Color3.new(1, 0.72549, 0.196078),
    }

    local function addRedVFX(parentPart)
        if not parentPart or not parentPart:IsA("BasePart") then return end
        local existing = parentPart:FindFirstChild("FlowerSkin_ExtraRedVFX")
        if existing then existing:Destroy() end
        local top = Instance.new("Attachment")
        top.Name = "FlowerSkin_ExtraRedVFX"
        top.Position = Vector3.new(0, parentPart.Size.Y * 0.5, 0)
        top.Parent = parentPart
        local bottom = Instance.new("Attachment")
        bottom.Name = "FlowerSkin_ExtraRedVFX_End"
        bottom.Position = Vector3.new(0, -parentPart.Size.Y * 0.5, 0)
        bottom.Parent = parentPart
        local trail = Instance.new("Trail")
        trail.Name = "FlowerSkin_ExtraRedVFX"
        trail.Attachment0 = top
        trail.Attachment1 = bottom
        trail.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, COLORS.red2),
            ColorSequenceKeypoint.new(1, Color3.new(0.54902, 0, 0)),
        })
        trail.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.35),
            NumberSequenceKeypoint.new(1, 1),
        })
        trail.Lifetime = 0.18
        trail.LightEmission = 0.55
        trail.Parent = parentPart
        local emitter = Instance.new("ParticleEmitter")
        emitter.Name = "FlowerSkin_ExtraRedVFX"
        emitter.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.new(0.784314, 0, 0)),
            ColorSequenceKeypoint.new(1, COLORS.red2),
        })
        emitter.LightEmission = 0.55
        emitter.Rate = 14
        emitter.Lifetime = NumberRange.new(0.25, 0.45)
        emitter.Speed = NumberRange.new(0.2, 0.7)
        emitter.SpreadAngle = Vector2.new(12, 12)
        emitter.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.08),
            NumberSequenceKeypoint.new(1, 0),
        })
        emitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
        emitter.Parent = parentPart
    end

    local function captureKatanaTemplate()
        if State.OriginalKatanaTemplate then return end
        local function scan(container)
            if not container then return end
            local bat = container:FindFirstChild("Bat")
            if not bat then return end
            local folder = bat:FindFirstChild("FlowerSkin_KatanaRealistic")
            local asset = folder and folder:FindFirstChild("FlowerSkin_AssetKatana")
            if asset then State.OriginalKatanaTemplate = asset:Clone() end
        end
        scan(Skins_LP:FindFirstChildOfClass("Backpack"))
        scan(Skins_LP.Character)
    end

    local EXACT_TEMPLATE_NAMES_KATANA = {
        "FlowerSkin_AssetKatana", "Katana", "FlowerSkin_KatanaRealistic",
    }

    local function isScriptObject(inst)
        return inst:IsA("Script") or inst:IsA("LocalScript") or inst:IsA("ModuleScript")
    end

    local function stripScripts(root)
        if not root then return end
        if isScriptObject(root) then root:Destroy() return end
        for _, inst in ipairs(root:GetDescendants()) do
            if isScriptObject(inst) then inst:Destroy() end
        end
    end

    local function hasAnyBasePart(root)
        if not root then return false end
        if root:IsA("BasePart") then return true end
        return root:FindFirstChildWhichIsA("BasePart", true) ~= nil
    end

    local function isGeneratedProxy(root)
        local ok, value = pcall(function()
            return root:GetAttribute("CursedBatSkinsGenerated")
        end)
        return ok and value == true
    end

    local function usableTemplate(root)
        if not root or isGeneratedProxy(root) then return nil end
        if root:IsA("Model") or root:IsA("Tool") or root:IsA("Folder") or root:IsA("BasePart") then
            if hasAnyBasePart(root) then return root end
        end
        return nil
    end

    local function findUsableNamed(root, names)
        if not root then return nil end
        for _, name in ipairs(names) do
            if root.Name == name then
                local direct = usableTemplate(root)
                if direct then return direct end
            end
        end
        for _, name in ipairs(names) do
            local found = root:FindFirstChild(name, true)
            local usable = usableTemplate(found)
            if usable then return usable end
        end
        return nil
    end

    local function assetTextFromId(assetId)
        local raw = tostring(assetId or ""):gsub("%s+", "")
        if raw == "" then return nil end
        if raw:match("^rbxassetid://") or raw:match("^rbxasset://") then return raw end
        if raw:match("^%d+$") then return "rbxassetid://" .. raw end
        return raw
    end

    local function loadExactTemplateFromAssetId()
        local assetText = assetTextFromId(State.ExactAssetIds.KATANA)
        if not assetText then return nil end
        local loaded = {}
        pcall(function() loaded = game:GetObjects(assetText) end)
        if #loaded == 0 then
            local id = tostring(assetText):match("(%d+)")
            if id then
                pcall(function()
                    table.insert(loaded, game:GetService("InsertService"):LoadAsset(tonumber(id)))
                end)
            end
        end
        for _, root in ipairs(loaded) do
            local exact = findUsableNamed(root, EXACT_TEMPLATE_NAMES_KATANA) or usableTemplate(root)
            if exact then
                local clone = exact:Clone()
                stripScripts(clone)
                return clone
            end
        end
        return nil
    end

    local function findExactTemplateInGame()
        local containers = {
            Skins_LP.Character,
            Skins_LP:FindFirstChildOfClass("Backpack"),
            game:GetService("ReplicatedStorage"),
            game:GetService("Lighting"),
            workspace,
        }
        for _, container in ipairs(containers) do
            local source = findUsableNamed(container, EXACT_TEMPLATE_NAMES_KATANA)
            if source then
                local clone = source:Clone()
                stripScripts(clone)
                return clone
            end
        end
        return nil
    end

    local function getExactTemplate()
        if State.OriginalKatanaTemplate then return State.OriginalKatanaTemplate end
        if State.ExactTemplates.KATANA then return State.ExactTemplates.KATANA end
        if State.ExactTemplateSearched.KATANA then return nil end
        State.ExactTemplateSearched.KATANA = true
        local loaded = loadExactTemplateFromAssetId() or findExactTemplateInGame()
        if loaded then State.ExactTemplates.KATANA = loaded end
        return loaded
    end

    local function containerToModel(clone, folder)
        if clone:IsA("Model") then
            clone.Name = "FlowerSkin_AssetKatana"
            clone.Parent = folder
            return clone
        end
        if clone:IsA("BasePart") then
            local model = Instance.new("Model")
            model.Name = "FlowerSkin_AssetKatana"
            model.Parent = folder
            clone.Parent = model
            return model
        end
        if clone:IsA("Tool") or clone:IsA("Folder") then
            local nested = clone:FindFirstChild("FlowerSkin_AssetKatana")
                or clone:FindFirstChildWhichIsA("Model")
                or clone:FindFirstChildWhichIsA("BasePart")
            if nested and nested.Parent == clone then
                nested.Parent = nil
                clone:Destroy()
                return containerToModel(nested, folder)
            end
            local model = Instance.new("Model")
            model.Name = "FlowerSkin_AssetKatana"
            model.Parent = folder
            for _, child in ipairs(clone:GetChildren()) do
                if not isScriptObject(child) then child.Parent = model end
            end
            clone:Destroy()
            return model
        end
        return nil
    end

    local function applyExactMesh(tool, skinName)
        local handle = tool and tool:FindFirstChild("Handle")
        if not handle or not handle:IsA("BasePart") then return false end
        local template = getExactTemplate(skinName)
        if not template then return false end
        local folder = Instance.new("Folder")
        folder.Name = "FlowerSkin_KatanaRealistic"
        folder.Parent = tool
        local model = containerToModel(template:Clone(), folder)
        if not model or not hasAnyBasePart(model) then
            folder:Destroy()
            return false
        end
        stripScripts(model)
        pcall(function() model:SetAttribute("CursedBatSkinsExactMesh", true) end)
        local firstPart = nil
        for _, inst in ipairs(model:GetDescendants()) do
            if inst:IsA("BasePart") then
                firstPart = firstPart or inst
                setPartSafe(inst)
            end
        end
        if not firstPart then
            folder:Destroy()
            return false
        end
        if model:IsA("Model") then
            model.PrimaryPart = model.PrimaryPart or firstPart
            pcall(function() model:PivotTo(handle.CFrame) end)
        end
        for _, inst in ipairs(model:GetDescendants()) do
            if inst:IsA("BasePart") then weldToHandle(inst, handle) end
        end
        local vfxPart = model:FindFirstChild("SharpParts", true)
            or model:FindFirstChild("WeaponPart", true)
            or model:FindFirstChild("Handle", true)
            or firstPart
        if vfxPart and not vfxPart:FindFirstChild("FlowerSkin_ExtraRedVFX") then
            addRedVFX(vfxPart)
        end
        return true
    end

    local function newPart(parent, name, size, offset, color, material)
        local part = Instance.new("Part")
        part.Name = name
        part.Size = size
        part.Color = color
        part.Material = material or Enum.Material.Neon
        part.TopSurface = Enum.SurfaceType.Smooth
        part.BottomSurface = Enum.SurfaceType.Smooth
        setPartSafe(part)
        part.Parent = parent
        return part, offset or CFrame.identity
    end

    local function buildProxyKatana(tool)
        local handle = tool and tool:FindFirstChild("Handle")
        if not handle or not handle:IsA("BasePart") then return nil end
        local folder = Instance.new("Folder")
        folder.Name = "FlowerSkin_KatanaRealistic"
        folder.Parent = tool
        local model = Instance.new("Model")
        model.Name = "FlowerSkin_AssetKatana"
        model:SetAttribute("CursedBatSkinsGenerated", true)
        model.Parent = folder
        local parts = {}
        local function add(name, size, offset, color, material)
            local part, cfOffset = newPart(model, name, size, offset, color, material)
            part.CFrame = handle.CFrame * cfOffset
            weldToHandle(part, handle)
            table.insert(parts, part)
            return part
        end
        add("Handle2", Vector3.new(0.22, 1.0, 0.22), CFrame.new(0, -0.85, 0), Color3.new(0.04, 0.04, 0.045), Enum.Material.Metal)
        local sharp = add("SharpParts", Vector3.new(0.22, 3.35, 0.12), CFrame.new(0, 1.05, 0), COLORS.red2, Enum.Material.Neon)
        add("WeaponPart", Vector3.new(0.3, 2.7, 0.08), CFrame.new(0.08, 1.15, 0), COLORS.red, Enum.Material.Neon)
        add("NeonAccent", Vector3.new(0.75, 0.12, 0.42), CFrame.new(0, -0.28, 0), COLORS.gold, Enum.Material.Neon)
        addRedVFX(sharp)
        model.PrimaryPart = parts[1]
        return model
    end

    local function applyTemplateKatana(tool)
        local handle = tool and tool:FindFirstChild("Handle")
        if not handle or not State.OriginalKatanaTemplate then return false end
        local folder = Instance.new("Folder")
        folder.Name = "FlowerSkin_KatanaRealistic"
        folder.Parent = tool
        local clone = State.OriginalKatanaTemplate:Clone()
        clone.Name = "FlowerSkin_AssetKatana"
        clone.Parent = folder
        for _, inst in ipairs(clone:GetDescendants()) do
            if inst:IsA("BasePart") then
                setPartSafe(inst)
                pcall(function() inst.CFrame = handle.CFrame end)
                weldToHandle(inst, handle)
            elseif inst:IsA("Script") or inst:IsA("LocalScript") then
                inst:Destroy()
            end
        end
        pcall(function()
            local _, size = clone:GetBoundingBox()
            local target = math.max(handle.Size.Y, 1)
            local current = math.max(size.Y, 1)
            clone:ScaleTo(math.clamp(target / current * 2.4, 0.35, 2.5))
            clone:PivotTo(handle.CFrame)
        end)
        local sharp = clone:FindFirstChild("SharpParts", true) or clone:FindFirstChildWhichIsA("BasePart", true)
        addRedVFX(sharp)
        return true
    end

    local function applyKatanaSkin()
        captureKatanaTemplate()
        local tool = findBatTool()
        if not tool then return false, "Bat tool not found" end
        rememberOriginal(tool)
        removeSkin(tool)
        hideOriginalHandle(tool, true)
        setSlashSound(tool, SKIN_SOUND_IDS.KATANA)
        if State.OriginalKatanaTemplate then
            applyTemplateKatana(tool)
        elseif not applyExactMesh(tool, "KATANA") then
            buildProxyKatana(tool)
        end
        local handle = tool:FindFirstChild("Handle")
        if handle then
            local fire = handle:FindFirstChildOfClass("Fire") or handle:FindFirstChild("Fire")
            if fire and fire:IsA("Fire") then
                fire.Enabled = true
                fire.Color = COLORS.red
                fire.SecondaryColor = COLORS.red2
            end
        end
        return true
    end

    _G.CursedBatSkins_Katana = {
        SetExactAssetId = function(assetId)
            State.ExactAssetIds.KATANA = tostring(assetId or "")
            State.ExactTemplateSearched.KATANA = nil
            State.ExactTemplates.KATANA = nil
            return true
        end,
        SetExactTemplate = function(instance)
            local usable = usableTemplate(instance)
            if not usable then
                return false, "template needs a Model/Tool/Folder/BasePart with BaseParts"
            end
            State.ExactTemplates.KATANA = usable:Clone()
            State.ExactTemplateSearched.KATANA = true
            stripScripts(State.ExactTemplates.KATANA)
            return true
        end,
        Apply = applyKatanaSkin,
        Clear = function()
            local tool = findBatTool()
            if tool then removeSkin(tool) end
        end,
    }
end

local function applyCurrentBatSkin()
    if currentBatSkin == "None" then
        if _G.CursedBatSkins_Katana then
            pcall(function() _G.CursedBatSkins_Katana.Clear() end)
        end
        return
    end
    if currentBatSkin == "Katana" and _G.CursedBatSkins_Katana then
        pcall(function() _G.CursedBatSkins_Katana.Apply() end)
    end
end

local function startBatSkinWatcher()
    if _batSkinWatcherConn then _batSkinWatcherConn:Disconnect() end
    _batSkinWatcherConn = RunService.Heartbeat:Connect(function()
        if currentBatSkin == "None" then return end
        if _batSkinState.applying then return end
        local now = _tick()
        if now - _batSkinState.lastCheck < 0.5 then return end
        _batSkinState.lastCheck = now
        local char = LP.Character
        if not char then return end
        local tool = char:FindFirstChild("Bat")
        if tool and tool:IsA("Tool") then
            if not tool:FindFirstChild("FlowerSkin_KatanaRealistic") then
                _batSkinState.applying = true
                applyCurrentBatSkin()
                _batSkinState.applying = false
            end
        end
    end)
end

local function stopBatSkinWatcher()
    if _batSkinWatcherConn then
        _batSkinWatcherConn:Disconnect()
        _batSkinWatcherConn = nil
    end
end

function setBatSkin(skinName)
    local valid = false
    for _, v in ipairs(BAT_SKIN_LIST) do
        if v == skinName then valid = true break end
    end
    if not valid then skinName = "None" end
    currentBatSkin = skinName
    if batSkinSelectorLabel then batSkinSelectorLabel.Text = currentBatSkin end
    if currentBatSkin == "None" then
        stopBatSkinWatcher()
        if _G.CursedBatSkins_Katana then
            pcall(function() _G.CursedBatSkins_Katana.Clear() end)
        end
    else
        startBatSkinWatcher()
        pcall(applyCurrentBatSkin)
    end
    if not _isLoading and not _isResetting then
        pcall(saveAllSettings)
    end
end

local function loadObjectsStd(id)
    local ok, res = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(id)) end)
    if ok and typeof(res) == "table" and #res > 0 then return res end
    ok, res = pcall(function() return game:GetService("InsertService"):LoadAsset(id) end)
    if ok and res then return {res} end
    return nil
end

local function applyHeadlessToChar(char)
    if not char then return end
    pcall(function() LP.CharacterAvatarType = Enum.AvatarType.R6 end)
    local head = char:FindFirstChild("Head")
    if head then
        if head:GetAttribute("YoutOutfitOriginalTransparency") == nil then
            head:SetAttribute("YoutOutfitOriginalTransparency", head.Transparency)
            head:SetAttribute("YoutOutfitOriginalLocalTransparency", head.LocalTransparencyModifier)
        end
        head.Transparency = 1
        head.CanCollide = false
        head.LocalTransparencyModifier = 1
        local face = head:FindFirstChild("face")
        if face then face.Transparency = 1 end
    end
    pcall(function()
        local neck = char:FindFirstChild("Neck")
        if neck then neck.Enabled = false end
    end)
    for _, v in pairs(char:GetChildren()) do
        if v:IsA("Accessory") then
            local w = v:FindFirstChildWhichIsA("Weld") or v:FindFirstChildWhichIsA("WeldConstraint") or v:FindFirstChildWhichIsA("Motor6D")
            if w then
                local p0, p1 = w.Part0, w.Part1
                if (p0 and p0.Name == "Head") or (p1 and p1.Name == "Head") then
                    for _, part in ipairs(v:GetDescendants()) do
                        if part:IsA("BasePart") then
                            if part:GetAttribute("YoutOutfitOriginalTransparency") == nil then
                                part:SetAttribute("YoutOutfitOriginalTransparency", part.Transparency)
                                part:SetAttribute("YoutOutfitOriginalLocalTransparency", part.LocalTransparencyModifier)
                            end
                            part.Transparency = 1
                            part.LocalTransparencyModifier = 1
                        end
                    end
                end
            end
        end
    end
end

local function applyKorbloxToChar(char, side)
    if not char then return end
    side = side or "right"

    local korbloxId = (side == "left") and "rbxassetid://139607625" or "rbxassetid://139607718"
    local targetBodyPart = (side == "left") and "LeftUpperLeg" or "RightUpperLeg"
    local partsToHide = (side == "left")
        and {"LeftUpperLeg", "LeftLowerLeg", "LeftFoot"}
        or  {"RightUpperLeg", "RightLowerLeg", "RightFoot"}
    local assetName = (side == "left") and "Korblox_LeftLeg" or "Korblox_RightLeg"

    local targetPart = char:FindFirstChild(targetBodyPart)
    if not targetPart then return end

    local oldAsset = char:FindFirstChild(assetName)
    if oldAsset then oldAsset:Destroy() end

    for _, partName in ipairs(partsToHide) do
        local limb = char:FindFirstChild(partName)
        if limb and limb:IsA("BasePart") then
            if limb:GetAttribute("YoutOutfitOriginalTransparency") == nil then
                limb:SetAttribute("YoutOutfitOriginalTransparency", limb.Transparency)
            end
            limb.Transparency = 1
        end
    end

    local success, objects = pcall(function() return game:GetObjects(korbloxId) end)
    if success and objects and #objects > 0 then
        local assetModel = objects[1]
        assetModel.Name = assetName
        local mainMesh = assetModel:IsA("BasePart") and assetModel or assetModel:FindFirstChildWhichIsA("BasePart", true)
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

local function applyOutfitModifiers(char)
    if not char then return end

    for _, name in ipairs({"Korblox_LeftLeg", "Korblox_RightLeg"}) do
        local old = char:FindFirstChild(name)
        if old then old:Destroy() end
    end

    if OUTFIT_HEADLESS then
        pcall(applyHeadlessToChar, char)
    end

    if OUTFIT_KORBLOX == "both" then
        pcall(applyKorbloxToChar, char, "left")
        pcall(applyKorbloxToChar, char, "right")
    elseif OUTFIT_KORBLOX == "left" then
        pcall(applyKorbloxToChar, char, "left")
    elseif OUTFIT_KORBLOX == "right" then
        pcall(applyKorbloxToChar, char, "right")
    end
end

function applyOutfitByIndex(index)
    local cfg = OUTFITS[index]
    if not cfg then return end
    local char = LP.Character
    if not char then return end
    clearPreviousOutfitAssets(char)
    if cfg.customApply then
        cfg.customApply(char)
        applyOutfitModifiers(char)
        if outfitSelectorLabel then outfitSelectorLabel.Text = cfg.label end
        return
    end
    char:WaitForChild("Head", 5)
    local head = char:FindFirstChild("Head")
    if not head then return end
    for _, d in ipairs(char:GetChildren()) do
        if d:IsA("CharacterMesh") and d.BodyPart == Enum.BodyPart.Head then
            pcall(function() d:Destroy() end)
        end
    end
    local done = false
    if head:IsA("MeshPart") then
        done = pcall(function()
            if not head:GetAttribute("YoutOutfitModifiedMeshPart") then
                head:SetAttribute("YoutOutfitOriginalMeshId", head.MeshId)
                head:SetAttribute("YoutOutfitOriginalTextureId", head.TextureID)
                head:SetAttribute("YoutOutfitModifiedMeshPart", true)
            end
            head.MeshId = cfg.headMesh
            head.TextureID = cfg.headTexture or ""
        end)
    end
    if not done then
        local sm = head:FindFirstChildWhichIsA("SpecialMesh")
        if not sm then
            sm = Instance.new("SpecialMesh")
            sm:SetAttribute("YoutOutfitCreatedMesh", true)
        elseif not sm:GetAttribute("YoutOutfitModifiedMesh") then
            sm:SetAttribute("YoutOutfitOriginalMeshId", sm.MeshId)
            sm:SetAttribute("YoutOutfitOriginalTextureId", sm.TextureId)
            sm:SetAttribute("YoutOutfitModifiedMesh", true)
        end
        sm.Parent = head
        sm.MeshType = Enum.MeshType.FileMesh
        sm.MeshId = cfg.headMesh
        sm.TextureId = cfg.headTexture or ""
    end
    if cfg.shirt then
        local s = char:FindFirstChildWhichIsA("Shirt") or Instance.new("Shirt")
        s.Name = "Shirt"; s.ShirtTemplate = cfg.shirt; s.Parent = char
    end
    if cfg.pants then
        local p = char:FindFirstChildWhichIsA("Pants") or Instance.new("Pants")
        p.Name = "Pants"; p.PantsTemplate = cfg.pants; p.Parent = char
    end
    local old = char:FindFirstChild("AuFfitAccessory")
    if old then old:Destroy() end
    if cfg.accessory and head then
        local objs = loadObjectsStd(cfg.accessory)
        if objs then
            local handle
            for _, o in ipairs(objs) do
                if o:IsA("BasePart") then handle = o; break end
                local f = o:FindFirstChildWhichIsA("BasePart", true)
                if f then handle = f; break end
            end
            if handle then
                local h = handle:Clone()
                h.Name = "AuFfitAccessory"
                h.CanCollide = false; h.Anchored = false; h.Massless = true
                h.Parent = char
                local weld = Instance.new("Weld")
                weld.Part0 = head; weld.Part1 = h
                weld.C0 = _CFnew(cfg.offset); weld.Parent = h
            end
            for _, o in ipairs(objs) do pcall(function() o:Destroy() end) end
        end
    end

    applyOutfitModifiers(char)

    if outfitSelectorLabel then outfitSelectorLabel.Text = cfg.label end
end

selectedStealMode = "V1"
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
dropMode = 1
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
instaResetFloatingPos = nil
instaResetFloatingButton = nil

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

local InfiniteJump = { enabled = false, jumpPower = 55, minVelocity = 35, fallClamp = -120, jumpConn = nil, heartbeatConn = nil }

local function applyJump(root)
    if not root then return end
    pcall(function()
        root.Velocity = _V3new(root.Velocity.X, InfiniteJump.jumpPower, root.Velocity.Z)
    end)
end

local function onJumpRequest()
    if not InfiniteJump.enabled then return end
    local char = LP.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if root then applyJump(root) end
end

local function onHeartbeat()
    if not InfiniteJump.enabled then return end
    local char = LP.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local jumpHeld = UIS:IsKeyDown(Enum.KeyCode.Space) or (hum.Jump == true)
    if jumpHeld and root.Velocity.Y < InfiniteJump.minVelocity then
        applyJump(root)
    end
    if root.Velocity.Y < InfiniteJump.fallClamp then
        root.Velocity = _V3new(root.Velocity.X, InfiniteJump.fallClamp, root.Velocity.Z)
    end
end

local function connectEvents()
    if InfiniteJump.jumpConn then InfiniteJump.jumpConn:Disconnect() end
    if InfiniteJump.heartbeatConn then InfiniteJump.heartbeatConn:Disconnect() end
    InfiniteJump.jumpConn = UIS.JumpRequest:Connect(onJumpRequest)
    InfiniteJump.heartbeatConn = RunService.Heartbeat:Connect(onHeartbeat)
end

function InfiniteJump.start()
    if InfiniteJump.enabled then return end
    InfiniteJump.enabled = true
    connectEvents()
end

function InfiniteJump.stop()
    InfiniteJump.enabled = false
    if InfiniteJump.jumpConn then InfiniteJump.jumpConn:Disconnect(); InfiniteJump.jumpConn = nil end
    if InfiniteJump.heartbeatConn then InfiniteJump.heartbeatConn:Disconnect(); InfiniteJump.heartbeatConn = nil end
end

function InfiniteJump.setJumpPower(power)
    power = tonumber(power) or 55
    InfiniteJump.jumpPower = _clamp(power, 10, 200)
end

function InfiniteJump.isRunning() return InfiniteJump.enabled == true end

pcall(InfiniteJump.start)

function getActiveMoveSpeed()
    if laggerCarryToggled then return LAGGER_CARRY_SPEED
    elseif laggerToggled then return LAGGER_SPEED
    elseif speedMode then return CS
    else return NS end
end

function getSpeedModeName()
    if laggerToggled or laggerCarryToggled then return "LAGGER"
    elseif speedMode then return "CARRY"
    else return "NORMAL" end
end

local _s2VelState = _G.__YoutSpeedHookState
if type(_s2VelState) ~= "table" then
    _s2VelState = {
        hooked = false,
        velChecked = setmetatable({}, { __mode = "k" }),
        root = nil,
        v = _V3zero,
    }
    _G.__YoutSpeedHookState = _s2VelState
end
local _velChecked = _s2VelState.velChecked
local _hookedVelParts = {}

local _hookVelSupported = nil
local function _hookVelHRP(hrp)
    if not hrp then return end
    _s2VelState.root = hrp
    _velChecked[hrp] = true
    if _s2VelState.hooked then return end
    if type(getrawmetatable) ~= "function" or type(setreadonly) ~= "function"
       or type(newcclosure) ~= "function" or type(checkcaller) ~= "function" then
        return
    end
    local ok = pcall(function()
        local mt = getrawmetatable(game)
        if not mt then return end
        setreadonly(mt, false)
        local originalIndex = rawget(mt, "__index")
        local originalNewIndex = rawget(mt, "__newindex")
        local function isOurRoot(t, k)
            local tk = tostring(k)
            if tk ~= "AssemblyLinearVelocity" and tk ~= "Velocity" then return false end
            if typeof(t) ~= "Instance" or not t:IsA("BasePart") then return false end
            local tn = t.Name
            if tn ~= "HumanoidRootPart" and tn ~= "Torso" and tn ~= "UpperTorso" then return false end
            local char = LP.Character
            return char ~= nil and t:IsDescendantOf(char)
        end
        if type(originalIndex) == "function" or type(originalIndex) == "table" then
            local replacementIndex = newcclosure(function(self, key)
                if not checkcaller() then
                    local good, mine = pcall(isOurRoot, self, key)
                    if good and mine then return _s2VelState.v end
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
    if not ok then _s2VelState.hooked = false end
end

local function _setupVelChecked(char)
    _velChecked = setmetatable({}, { __mode = "k" })
    _s2VelState.velChecked = _velChecked
    if not char then _s2VelState.root = nil; return nil end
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
    if not hum then return true end
    local st = hum:GetState()
    return hum.PlatformStand
        or st == Enum.HumanoidStateType.Physics
        or st == Enum.HumanoidStateType.Ragdoll
        or st == Enum.HumanoidStateType.FallingDown
end

local _youtVelRng = Random.new()

local function _applyVelocitySpeed(dir, speed, hrp)
    if not hrp or not hrp.Parent then return end
    if autoBatEnabled then return end
    if type(speed) ~= "number" or speed ~= speed or speed <= 0 or speed == math.huge then return end
    local verticalVelocity = hrp.AssemblyLinearVelocity.Y
    if dir and dir.Magnitude > 0.05 then
        pcall(function()
            if hrp.SetNetworkOwner then hrp:SetNetworkOwner(LP) end
        end)
        local unit = dir.Unit
        local jx = _youtVelRng:NextNumber(-0.003, 0.003)
        local jz = _youtVelRng:NextNumber(-0.003, 0.003)
        _s2VelState.v = _V3new(unit.X * 16 + jx, verticalVelocity, unit.Z * 16 + jz)
        hrp.AssemblyLinearVelocity = _V3new(unit.X * speed + jx, verticalVelocity, unit.Z * speed + jz)
        _G.__YoutLiveSpeed = { t = os.clock(), v = speed }
    else
        _s2VelState.v = _V3new(0, verticalVelocity, 0)
        hrp.AssemblyLinearVelocity = _V3new(0, verticalVelocity, 0)
    end
end

function getAutoPathSpeed()
    if laggerCarryToggled or laggerToggled then return LAGGER_SPEED end
    return NS
end

ANIM_PACKS = {
    ["Zombie"] = { idle1="rbxassetid://616158929", idle2="rbxassetid://616160636", walk="rbxassetid://616168032", run="rbxassetid://616163682", jump="rbxassetid://616161997", fall="rbxassetid://616157476", climb="rbxassetid://616156119", swim="rbxassetid://616165109", swimidle="rbxassetid://616166655" },
    ["Ninja"] = { idle1="rbxassetid://656117400", idle2="rbxassetid://656117400", walk="rbxassetid://656121766", run="rbxassetid://656118852", jump="rbxassetid://656117878", fall="rbxassetid://656115606", climb="rbxassetid://656114359", swim="rbxassetid://656117400", swimidle="rbxassetid://656117400" },
    ["Knight"] = { idle1="rbxassetid://657595757", idle2="rbxassetid://657595757", walk="rbxassetid://657552124", run="rbxassetid://657564596", jump="rbxassetid://658409194", fall="rbxassetid://657600338", climb="rbxassetid://658360781", swim="rbxassetid://657595757", swimidle="rbxassetid://657595757" },
    ["Elder"] = { idle1="rbxassetid://845397899", idle2="rbxassetid://845397899", walk="rbxassetid://845403856", run="rbxassetid://845386501", jump="rbxassetid://845398858", fall="rbxassetid://845397673", climb="rbxassetid://845392038", swim="rbxassetid://845397899", swimidle="rbxassetid://845397899" },
    ["Levitate"] = { idle1="rbxassetid://616006778", idle2="rbxassetid://616006778", walk="rbxassetid://616013216", run="rbxassetid://616013216", jump="rbxassetid://616008936", fall="rbxassetid://616005863", climb="rbxassetid://616003713", swim="rbxassetid://616006778", swimidle="rbxassetid://616006778" },
    ["Astronaut"] = { idle1="rbxassetid://891621366", idle2="rbxassetid://891621366", walk="rbxassetid://891636393", run="rbxassetid://891636393", jump="rbxassetid://891627522", fall="rbxassetid://891617961", climb="rbxassetid://891609353", swim="rbxassetid://891621366", swimidle="rbxassetid://891621366" },
    ["Pirate"] = { idle1="rbxassetid://750781874", idle2="rbxassetid://750781874", walk="rbxassetid://750785693", run="rbxassetid://750783738", jump="rbxassetid://750782230", fall="rbxassetid://750780242", climb="rbxassetid://750779899", swim="rbxassetid://750781874", swimidle="rbxassetid://750781874" },
    ["Toy"] = { idle1="rbxassetid://782841498", idle2="rbxassetid://782841498", walk="rbxassetid://782843345", run="rbxassetid://782842708", jump="rbxassetid://782847020", fall="rbxassetid://782846423", climb="rbxassetid://782843869", swim="rbxassetid://782841498", swimidle="rbxassetid://782841498" },
    ["Vampire"] = { idle1="rbxassetid://1083445855", idle2="rbxassetid://1083445855", walk="rbxassetid://1083473930", run="rbxassetid://1083462077", jump="rbxassetid://1083455352", fall="rbxassetid://1083443587", climb="rbxassetid://1083439238", swim="rbxassetid://1083445855", swimidle="rbxassetid://1083445855" },
    ["Werewolf"] = { idle1="rbxassetid://1083195517", idle2="rbxassetid://1083195517", walk="rbxassetid://1083178339", run="rbxassetid://1083216690", jump="rbxassetid://1083218792", fall="rbxassetid://1083189019", climb="rbxassetid://1083182000", swim="rbxassetid://1083195517", swimidle="rbxassetid://1083195517" },
    ["Rthro"] = { idle1="rbxassetid://2510196951", idle2="rbxassetid://2510196951", walk="rbxassetid://2510202577", run="rbxassetid://2510198475", jump="rbxassetid://2510197830", fall="rbxassetid://2510195892", climb="rbxassetid://2510192778", swim="rbxassetid://2510196951", swimidle="rbxassetid://2510196951" },
    ["Stylish"] = { idle1="rbxassetid://616136790", idle2="rbxassetid://616136790", walk="rbxassetid://616146177", run="rbxassetid://616140816", jump="rbxassetid://616139451", fall="rbxassetid://616134815", climb="rbxassetid://616133594", swim="rbxassetid://616136790", swimidle="rbxassetid://616136790" },
}

-- CO2 animation packs merged into ZYNX.
-- CO2 uses numeric IDs and alternate field names; normalize them to ZYNX's
-- rbxassetid:// format so the existing selector and respawn handling work.
local CO2_ANIM_PACKS = {
    ["Adidas Sports"]={WalkAnim=18537392113,RunAnim=18537384940,JumpAnim=18537380791,FallAnim=18537367238,SwimIdle=18537387180,Swim=18537389531,Animation1=18537376492,Animation2=18537371272,ClimbAnim=18537363391},
    ["Adidas Community"]={WalkAnim=122150855457006,RunAnim=82598234841035,JumpAnim=75290611992385,FallAnim=98600215928904,SwimIdle=109346520324160,Swim=133308483266208,Animation1=122257458498464,Animation2=102357151005774,ClimbAnim=88763136693023},
    ["Adidas Aura"]={WalkAnim=83842218823011,RunAnim=118320322718866,JumpAnim=109996626521204,FallAnim=95603166884636,SwimIdle=94922130551805,Swim=134530128383903,Animation1=110211186840347,Animation2=114191137265065,ClimbAnim=97824616490448},
    ["Wicked Popular"]={WalkAnim=92072849924640,RunAnim=72301599441680,JumpAnim=104325245285198,FallAnim=121152442762481,Animation1=118832222982049,ClimbAnim=131326830509784,SwimIdle=113199415118199,Swim=99384245425157,Animation2=76049494037641},
    Elder={WalkAnim=10921111375,RunAnim=10921104374,JumpAnim=10921107367,FallAnim=10921105765,SwimIdle=10921110146,Swim=10921108971,ClimbAnim=10921100400,Animation1=10921101664,Animation2=10921102574},
    Zombie={WalkAnim=10921355261,RunAnim=616163682,JumpAnim=10921351278,FallAnim=10921350320,SwimIdle=10921353442,Swim=10921352344,Animation1=10921344533,Animation2=10921345304,ClimbAnim=10921343576},
    Mage={WalkAnim=10921152678,RunAnim=10921148209,JumpAnim=10921149743,FallAnim=10921148939,SwimIdle=10921151661,Swim=10921150788,ClimbAnim=10921143404,Animation1=10921144709,Animation2=10921145797},
    ["Catwalk Glam"]={WalkAnim=109168724482748,RunAnim=81024476153754,JumpAnim=116936326516985,FallAnim=92294537340807,SwimIdle=98854111361360,Swim=134591743181628,ClimbAnim=119377220967554,Animation1=133806214992291,Animation2=94970088341563},
    Astronaut={WalkAnim=10921046031,RunAnim=10921039308,JumpAnim=10921042494,FallAnim=10921040576,SwimIdle=10921045006,Swim=10921044000,ClimbAnim=10921032124,Animation1=10921034824,Animation2=10921036806},
    ['Wicked "Dancing Through Life"']={WalkAnim=73718308412641,RunAnim=135515454877967,JumpAnim=78508480717326,FallAnim=78147885297412,SwimIdle=129183123083281,Swim=110657013921774,ClimbAnim=129447497744818,Animation1=92849173543269,Animation2=132238900951109},
    Werewolf={WalkAnim=10921342074,RunAnim=10921336997,FallAnim=10921337907,SwimIdle=10921341319,Swim=10921340419,ClimbAnim=10921329322,Animation1=10921330408,Animation2=10921333667},
    Superhero={WalkAnim=10921298616,RunAnim=10921291831,JumpAnim=10921294559,FallAnim=10921293373,SwimIdle=10921297391,Swim=10921295495,ClimbAnim=10921286911,Animation1=10921288909,Animation2=10921290167},
    Toy={WalkAnim=10921312010,RunAnim=10921306285,JumpAnim=10921308158,FallAnim=10921307241,SwimIdle=10921310341,Swim=10921309319,ClimbAnim=10921300839,Animation1=10921301576},
    ["No Boundaries"]={WalkAnim=18747074203,RunAnim=18747070484,JumpAnim=18747069148,FallAnim=18747062535,SwimIdle=18747071682,Swim=18747073181,ClimbAnim=18747060903,Animation1=18747067405,Animation2=18747063918},
    NFL={WalkAnim=110358958299415,RunAnim=117333533048078,JumpAnim=119846112151352,FallAnim=129773241321032,SwimIdle=79090109939093,Swim=132697394189921,ClimbAnim=134630013742019,Animation1=92080889861410,Animation2=74451233229259},
    ["Amazon Unboxed"]={WalkAnim=90478085024465,RunAnim=134824450619865,JumpAnim=121454505477205,FallAnim=94788218468396,SwimIdle=129126268464847,Swim=105962919001086,ClimbAnim=121145883950231,Animation1=98281136301627},
    Vampire={WalkAnim=10921326949,RunAnim=10921320299,JumpAnim=10921322186,FallAnim=10921321317,SwimIdle=10921325443,Swim=10921324408,ClimbAnim=10921314188,Animation1=10921315373},
    Ninja={Run=656118852,Walk=656121766,Jump=656117878,Fall=656115606,Swim=656119721,SwimIdle=656121397,Climb=656114359,Idle={656117400,656118341,886742569}},
    Robot={Run=616091570,Walk=616095330,Jump=616090535,Fall=616087089,Swim=616092998,SwimIdle=616094091,Climb=616086039,Idle={616088211,616089559,885531463}},
    Levitation={Run=616010382,Walk=616013216,Jump=616008936,Fall=616005863,Swim=616011509,SwimIdle=616012453,Climb=616003713,Idle={616006778,616008087,886862142}},
    Stylish={Run=616140816,Walk=616146177,Jump=616139451,Fall=616134815,Swim=616143378,SwimIdle=616144772,Climb=616133594,Idle={616136790,616138447,886888594}},
    Bubbly={Run=910025107,Walk=910034870,Jump=910016857,Fall=910001910,Swim=910028158,SwimIdle=910030921,Climb=909997997,Idle={910004836,910009958,1018536639}},
    Cartoon={Run=742638842,Walk=742640026,Jump=742637942,Fall=742637151,Swim=742639220,SwimIdle=742639812,Climb=742636889,Idle={742637544,742638445,885477856}},
}

local function CO2AnimAsset(value)
    if value == nil then return nil end
    local id = tostring(value)
    if id:find("rbxassetid://", 1, true) then return id end
    return "rbxassetid://" .. id
end

for packName, source in pairs(CO2_ANIM_PACKS) do
    local idle = source.Idle
    ANIM_PACKS[packName] = {
        idle1 = CO2AnimAsset(source.Animation1 or (type(idle) == "table" and idle[1])),
        idle2 = CO2AnimAsset(source.Animation2 or (type(idle) == "table" and (idle[2] or idle[1]))),
        walk = CO2AnimAsset(source.WalkAnim or source.Walk),
        run = CO2AnimAsset(source.RunAnim or source.Run),
        jump = CO2AnimAsset(source.JumpAnim or source.Jump),
        fall = CO2AnimAsset(source.FallAnim or source.Fall),
        climb = CO2AnimAsset(source.ClimbAnim or source.Climb),
        swim = CO2AnimAsset(source.Swim),
        swimidle = CO2AnimAsset(source.SwimIdle or source.Swim),
    }
end

local ZYNX_ANIM_ORDER_NAMES = {
    "Off", "Zombie", "Ninja", "Knight", "Elder", "Levitate", "Astronaut",
    "Pirate", "Toy", "Vampire", "Werewolf", "Rthro", "Stylish"
}
local CO2_ANIM_ORDER_NAMES = {
    "Adidas Sports", "Adidas Community", "Adidas Aura", "Wicked Popular",
    "Elder", "Zombie", "Mage", "Catwalk Glam", "Astronaut",
    'Wicked "Dancing Through Life"', "Werewolf", "Superhero", "Toy",
    "No Boundaries", "NFL", "Amazon Unboxed", "Vampire", "Ninja",
    "Robot", "Levitation", "Stylish", "Bubbly", "Cartoon"
}
local _animOrderSeen = {}
ANIM_PACK_ORDER = {}
local function addAnimOrder(name)
    if not _animOrderSeen[name] then
        _animOrderSeen[name] = true
        ANIM_PACK_ORDER[#ANIM_PACK_ORDER + 1] = {name, name}
    end
end
for _, name in ipairs(ZYNX_ANIM_ORDER_NAMES) do addAnimOrder(name) end
for _, name in ipairs(CO2_ANIM_ORDER_NAMES) do addAnimOrder(name) end


local function isPackAnim(id)
    for _, pack in pairs(ANIM_PACKS) do
        for _, v in pairs(pack) do
            if v == id then return true end
        end
    end
    return false
end

local function saveOriginalAnims(char)
    if not char or not char.Parent then return false end
    -- Animate may be inserted shortly after CharacterAdded; wait briefly so
    -- the original IDs are captured before a pack overwrites them.
    local animate = char:FindFirstChild("Animate") or char:WaitForChild("Animate", 5)
    if not animate or LP.Character ~= char then return false end
    local function child(parent, name)
        return parent and parent:FindFirstChild(name)
    end
    local function g(obj) return obj and obj.AnimationId or nil end
    local idle, walk, run = child(animate, "idle"), child(animate, "walk"), child(animate, "run")
    local jump, fall = child(animate, "jump"), child(animate, "fall")
    local climb, swim, swimidle = child(animate, "climb"), child(animate, "swim"), child(animate, "swimidle")
    local ids = {
        idle1 = g(child(idle, "Animation1")), idle2 = g(child(idle, "Animation2")),
        walk = g(child(walk, "WalkAnim")), run = g(child(run, "RunAnim")),
        jump = g(child(jump, "JumpAnim")), fall = g(child(fall, "FallAnim")),
        climb = g(child(climb, "ClimbAnim")), swim = g(child(swim, "Swim")),
        swimidle = g(child(swimidle, "SwimIdle")),
    }
    -- Never replace the saved defaults with IDs from an already-active pack.
    if ids.walk and not isPackAnim(ids.walk) then
        originalTryardAnims = ids
        return true
    end
    return originalTryardAnims ~= nil
end

local function applyAnimPack(packName)
    currentAnimPack = packName
    if animSelectorLabel then animSelectorLabel.Text = packName end
    if packName == "Off" then
        if tryardHeartbeatConn then tryardHeartbeatConn:Disconnect(); tryardHeartbeatConn = nil end
        local char = LP.Character
        if char and originalTryardAnims then
            task.spawn(function()
                local animate = char:FindFirstChild("Animate") or char:WaitForChild("Animate", 5)
                if not animate or LP.Character ~= char then return end
                local function setOriginal(parentName, childName, id)
                    local parent = animate:FindFirstChild(parentName)
                    local obj = parent and parent:FindFirstChild(childName)
                    if obj and id then obj.AnimationId = id end
                end
                setOriginal("idle", "Animation1", originalTryardAnims.idle1)
                setOriginal("idle", "Animation2", originalTryardAnims.idle2)
                setOriginal("walk", "WalkAnim", originalTryardAnims.walk)
                setOriginal("run", "RunAnim", originalTryardAnims.run)
                setOriginal("jump", "JumpAnim", originalTryardAnims.jump)
                setOriginal("fall", "FallAnim", originalTryardAnims.fall)
                setOriginal("climb", "ClimbAnim", originalTryardAnims.climb)
                setOriginal("swim", "Swim", originalTryardAnims.swim)
                setOriginal("swimidle", "SwimIdle", originalTryardAnims.swimidle)
            end)
        end
        return
    end
    local pack = ANIM_PACKS[packName]
    if not pack then return end
    if tryardHeartbeatConn then tryardHeartbeatConn:Disconnect() end
    -- Apply the selected pack once after Animate exists. The old Heartbeat loop
    -- rewrote every AnimationId 60+ times/second and could cause unnecessary load.
    task.spawn(function()
        local c = LP.Character
        if not c then return end
        local animate = c:FindFirstChild("Animate") or c:WaitForChild("Animate", 5)
        if not animate or LP.Character ~= c then return end
        local function setId(obj, id)
            if obj and id then obj.AnimationId = id end
        end
        setId(animate.idle and animate.idle:FindFirstChild("Animation1"), pack.idle1)
        setId(animate.idle and animate.idle:FindFirstChild("Animation2"), pack.idle2)
        setId(animate.walk and animate.walk:FindFirstChild("WalkAnim"), pack.walk)
        setId(animate.run and animate.run:FindFirstChild("RunAnim"), pack.run)
        setId(animate.jump and animate.jump:FindFirstChild("JumpAnim"), pack.jump)
        setId(animate.fall and animate.fall:FindFirstChild("FallAnim"), pack.fall)
        setId(animate.climb and animate.climb:FindFirstChild("ClimbAnim"), pack.climb)
        setId(animate.swim and animate.swim:FindFirstChild("Swim"), pack.swim)
        setId(animate.swimidle and animate.swimidle:FindFirstChild("SwimIdle"), pack.swimidle)
    end)
end

local function startAnimPack(packName)
    local char = LP.Character
    if char then
        saveOriginalAnims(char)
        applyAnimPack(packName)
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            for _, track in ipairs(hum:GetPlayingAnimationTracks()) do track:Stop(0) end
            hum:ChangeState(Enum.HumanoidStateType.Running)
        end
    else
        applyAnimPack(packName)
    end
    currentAnimPack = packName
end

local function stopAnimPack()
    currentAnimPack = "Off"
    if animSelectorLabel then animSelectorLabel.Text = "Off" end
    applyAnimPack("Off")
end

DEFAULT_KB = {
    DropBrainrot = {kb = Enum.KeyCode.X, gp = nil},
    AutoLeft     = {kb = Enum.KeyCode.Z, gp = nil},
    AutoRight    = {kb = Enum.KeyCode.C, gp = nil},
    AutoBat      = {kb = Enum.KeyCode.E, gp = nil},
    TPFloor      = {kb = Enum.KeyCode.F, gp = nil},
    GuiHide      = {kb = Enum.KeyCode.LeftControl, gp = nil},
    CarryToggle  = {kb = Enum.KeyCode.Q, gp = nil},
    LaggerMode   = {kb = Enum.KeyCode.R, gp = nil},
    InstaReset   = {kb = Enum.KeyCode.H, gp = nil},
}

KB = {
    DropBrainrot = {kb = DEFAULT_KB.DropBrainrot.kb, gp = DEFAULT_KB.DropBrainrot.gp},
    AutoLeft     = {kb = DEFAULT_KB.AutoLeft.kb, gp = DEFAULT_KB.AutoLeft.gp},
    AutoRight    = {kb = DEFAULT_KB.AutoRight.kb, gp = DEFAULT_KB.AutoRight.gp},
    AutoBat      = {kb = DEFAULT_KB.AutoBat.kb, gp = DEFAULT_KB.AutoBat.gp},
    TPFloor      = {kb = DEFAULT_KB.TPFloor.kb, gp = DEFAULT_KB.TPFloor.gp},
    GuiHide      = {kb = DEFAULT_KB.GuiHide.kb, gp = DEFAULT_KB.GuiHide.gp},
    CarryToggle  = {kb = DEFAULT_KB.CarryToggle.kb, gp = DEFAULT_KB.CarryToggle.gp},
    LaggerMode   = {kb = DEFAULT_KB.LaggerMode.kb, gp = DEFAULT_KB.LaggerMode.gp},
    InstaReset   = {kb = DEFAULT_KB.InstaReset.kb, gp = DEFAULT_KB.InstaReset.gp},
}

_isResetting = false
_lastSavedJSON = nil
_isLoading = false

CONFIG = { AUTO_STEAL_ENABLED = false, STEAL_RANGE = 61 }

-- Compatibility helpers for the YOUT Auto Steal engine inside ZYNX.
local function hubConnect(signal, handler)
    return signal:Connect(function(...)
        local ok, err = pcall(handler, ...)
        if not ok then warn("[ZYNX Auto Steal]", err) end
    end)
end

local function hubSpawn(fn, ...)
    return task.spawn(fn, ...)
end

local function setProgressTarget(value)
    if progressFill and progressFill.Parent then
        progressFill.Size = UDim2.new(math.clamp(tonumber(value) or 0, 0, 1), 0, 1, 0)
    end
end


local stealConnection = nil

local Steal = {
    AutoStealEnabled = false,
    StealRadius = CONFIG.STEAL_RANGE,
    TriggerRadius = 14,
    StealDuration = 1.3,
    StealDelay = 0.04,
    Mode = "NX1",
}

local autoGrabSetDelayRadius = 9
local autoGrabStopTime = 0.96 -- retained for backward-compatible settings saves
local autoGrabStopEnabled = true

do
    local ReplicatedStorageS = game:GetService("ReplicatedStorage")

    local DEFAULT_RADIUS, DEFAULT_DURATION, DEFAULT_DELAY = 70, 1.3, 0.02
    local LIST_MAX_AGE, LIST_EMPTY_AGE, LIST_DIRTY_AGE = 1, 0.05, 0.02
    local LEASH_FACTOR = 1.15
    local MAX_SKIP = 0.35
    local FLASH_TIME = 0.15
    local PAUSE_TIMEOUT = 2.2

    local STATES = {
        idle = {fill = 0}, searching = {fill = 0},
        stolen = {fill = 1}, missed = {fill = 0},
    }

    local Scan = {
        generation = 0, busy = false, busySince = 0, confirming = false,
        nextPrefetch = 0, cooldownUntil = 0,
        list = {}, listAt = 0, dirty = true,
        watchRoot = nil, watch = {},
        callbacks = setmetatable({}, {__mode = "k"}),
        skip = setmetatable({}, {__mode = "k"}),
        fails = setmetatable({}, {__mode = "k"}),
        holdOrig = setmetatable({}, {__mode = "k"}),
    }
    local ui = {state = nil, flashUntil = 0}
    local stealRemote = nil

    local function number(value, minimum, maximum, fallback)
        local n = tonumber(value)
        if not n or n ~= n then n = fallback end
        return math.clamp(n, minimum, maximum)
    end

    local function getRootS(character)
        return character and (character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("UpperTorso"))
    end

    local function isCarrying()
        return LP:GetAttribute("Stealing") == true
    end

    local function canAct(humanoid)
        if not humanoid or humanoid.Health <= 0 then return false end
        if antiRagdollMode == "v2" then return true end
        local ok, ragdolled = pcall(_isRagdollState, humanoid)
        return ok and not ragdolled
    end

    local function showState(state, force)
        if ui.state == state and not force then return end
        ui.state = state
        local info = STATES[state]
        local fill = progressFill
        if fill and fill.Parent then setProgressTarget(info.fill or 0) end
        local label = progressPct
        if label and label.Parent then label.Text = "0%" end
    end

    local function showProgress(progress)
        if ui.state ~= "stealing" then ui.state = "stealing" end
        local fill = progressFill
        if fill and fill.Parent then setProgressTarget(progress) end
        local label = progressPct
        if label and label.Parent then
            label.Text = math.floor(progress * 100) .. "%"
        end
    end

    local function flash(state)
        ui.flashUntil = os.clock() + FLASH_TIME
        showState(state, true)
    end

    local function cancelCurrent()
        Scan.generation = Scan.generation + 1
        Scan.busy = false
        Scan.confirming = false
        ui.flashUntil = 0
        showState("idle", true)
    end

    local function unwatchPlots()
        for _, connection in ipairs(Scan.watch) do pcall(function() connection:Disconnect() end) end
        Scan.watch = {}
        Scan.watchRoot = nil
    end

    local function watchPlots(plotsRoot)
        if Scan.watchRoot == plotsRoot then return end
        unwatchPlots()
        Scan.watchRoot = plotsRoot
        local function onChange(instance)
            if instance:IsA("ProximityPrompt") or instance.Name == "PromptAttachment"
                or instance.Name == "AnimalPodiums" or instance.Name == "Spawn" then
                Scan.dirty = true
            end
        end
        local function markDirty() Scan.dirty = true end
        Scan.watch[#Scan.watch + 1] = hubConnect(plotsRoot.DescendantAdded, onChange)
        Scan.watch[#Scan.watch + 1] = hubConnect(plotsRoot.DescendantRemoving, onChange)
        Scan.watch[#Scan.watch + 1] = hubConnect(plotsRoot.ChildAdded, markDirty)
        Scan.watch[#Scan.watch + 1] = hubConnect(plotsRoot.ChildRemoved, markDirty)
    end

    local function isMyPlot(plot)
        local sign = plot and plot:FindFirstChild("PlotSign")
        local yourBase = sign and sign:FindFirstChild("YourBase")
        return yourBase ~= nil and yourBase:IsA("BillboardGui") and yourBase.Enabled == true
    end

    local function rebuildPromptList()
        local prompts, seen = {}, {}
        local plotsRoot = Workspace:FindFirstChild("Plots")
        if plotsRoot then
            watchPlots(plotsRoot)
            for _, plot in ipairs(plotsRoot:GetChildren()) do
                if not isMyPlot(plot) then
                    local podiums = plot:FindFirstChild("AnimalPodiums")
                    if podiums then
                        for _, podium in ipairs(podiums:GetChildren()) do
                            local base = podium:FindFirstChild("Base")
                            local spawnPart = base and base:FindFirstChild("Spawn")
                            local attachment = spawnPart and spawnPart:FindFirstChild("PromptAttachment")
                            if attachment then
                                for _, prompt in ipairs(attachment:GetChildren()) do
                                    if prompt:IsA("ProximityPrompt") and not seen[prompt] then
                                        seen[prompt] = true
                                        prompts[#prompts + 1] = {prompt = prompt, part = spawnPart, name = podium.Name}
                                    end
                                end
                            end
                        end
                    end
                end
            end
        else
            unwatchPlots()
        end
        Scan.list = prompts
        Scan.listAt = os.clock()
        Scan.dirty = false
    end

    local function findNearestPromptS(root, now)
        local age = now - Scan.listAt
        if (Scan.dirty and age > LIST_DIRTY_AGE) or age > (#Scan.list == 0 and LIST_EMPTY_AGE or LIST_MAX_AGE) then
            rebuildPromptList()
        end
        local radius = math.min(
            number(Steal.StealRadius, 0.5, 500, DEFAULT_RADIUS),
            number(Steal.TriggerRadius, 1, 100, 14)
        )
        local origin = root.Position
        local best, bestName, bestPart, bestDistance = nil, nil, nil, math.huge
        for _, entry in ipairs(Scan.list) do
            local prompt, part = entry.prompt, entry.part
            if prompt.Parent and part.Parent and prompt.Enabled then
                local blockedUntil = Scan.skip[prompt]
                if not blockedUntil or blockedUntil <= now then
                    local distance = (part.Position - origin).Magnitude
                    if distance <= radius and distance < bestDistance
                        and string.lower(tostring(prompt.ActionText or "")):find("steal", 1, true) then
                        best, bestName, bestPart, bestDistance = prompt, entry.name, part, distance
                    end
                end
            end
        end
        return best, bestName, bestPart
    end

    local function getCallbacks(prompt)
        local cached = Scan.callbacks[prompt]
        if cached then return cached end
        local data = {hold = {}, trigger = {}}
        if type(getconnections) == "function" then
            local function collect(signal, out)
                local ok, connections = pcall(getconnections, signal)
                if not ok or type(connections) ~= "table" then return end
                for _, connection in ipairs(connections) do
                    local okFn, callback = pcall(function() return connection.Function end)
                    if okFn and type(callback) == "function" then out[#out + 1] = callback end
                end
            end
            collect(prompt.PromptButtonHoldBegan, data.hold)
            collect(prompt.Triggered, data.trigger)
        end
        Scan.callbacks[prompt] = data
        return data
    end

    local function holdDurationOf(prompt)
        local original = Scan.holdOrig[prompt]
        if original == nil then
            local ok, value = pcall(function() return prompt.HoldDuration end)
            original = (ok and type(value) == "number") and value or 0
            Scan.holdOrig[prompt] = original
        end
        return original
    end

    local function prefetchPrompts(root, now)
        if now < Scan.nextPrefetch then return end
        Scan.nextPrefetch = now + 0.05
        local reach = number(Steal.StealRadius, 0.5, 500, DEFAULT_RADIUS) * LEASH_FACTOR
        local warmed = 0
        for _, entry in ipairs(Scan.list) do
            local prompt, part = entry.prompt, entry.part
            if not Scan.callbacks[prompt] and prompt.Parent and part.Parent
                and (part.Position - root.Position).Magnitude <= reach then
                getCallbacks(prompt)
                holdDurationOf(prompt)
                warmed = warmed + 1
                if warmed >= 4 then return end
            end
        end
    end

    local function fireAll(callbacks)
        for _, callback in ipairs(callbacks) do hubSpawn(callback) end
    end

    local function getStealRemote()
        if stealRemote and stealRemote.Parent then return stealRemote end
        local found = ReplicatedStorageS:FindFirstChild("StealAnimal")
        stealRemote = (found and found:IsA("RemoteEvent")) and found or nil
        return stealRemote
    end

    local function fireSteal(prompt, callbacks, podiumName, attempt)
        local methods = {}
        if #callbacks.trigger > 0 then
            methods[#methods + 1] = function()
                fireAll(callbacks.trigger)
                return true
            end
        end
        if type(fireproximityprompt) == "function" then
            methods[#methods + 1] = function() return pcall(fireproximityprompt, prompt) end
        end
        local remote = podiumName and getStealRemote()
        if remote then
            methods[#methods + 1] = function() return pcall(function() remote:FireServer(podiumName) end) end
        end
        methods[#methods + 1] = function()
            return pcall(function() prompt:InputHoldBegin(); prompt:InputHoldEnd() end)
        end
        return methods[((attempt - 1) % #methods) + 1]()
    end

    local function confirmSteal(prompt, generation, timeout)
        local deadline = os.clock() + timeout
        repeat
            if isCarrying() or not prompt.Parent or not prompt.Enabled then return true end
            if generation ~= Scan.generation then return false end
            RunService.Heartbeat:Wait()
        until os.clock() >= deadline
        return isCarrying() or not prompt.Parent or not prompt.Enabled
    end

    local startNext

    local function beginSteal(prompt, podiumName, part)
        if Scan.busy or Scan.confirming or not prompt.Parent or not prompt.Enabled then return end
        Scan.busy = true
        Scan.busySince = os.clock()
        Scan.generation = Scan.generation + 1
        local generation = Scan.generation
        ui.flashUntil = 0
        showProgress(0)

        hubSpawn(function()
            local outcome = "aborted"
            local callbacks = getCallbacks(prompt)
            local duration = number(Steal.StealDuration, 0.05, 30, DEFAULT_DURATION)
            local origHold = holdDurationOf(prompt)
            if origHold >= 0.05 and origHold < duration then duration = origHold end
            local leash = number(Steal.StealRadius, 0.5, 500, DEFAULT_RADIUS) * LEASH_FACTOR
            local started = os.clock()
            local stopTime = 0.96
            local stopRadius = number(autoGrabSetDelayRadius, 0.5, 100, 9)
            local stopAt = (selectedStealMode == "V2") and 0.80 or 0.90
            local reachedPause = false

            local function alive()
                return generation == Scan.generation and Steal.AutoStealEnabled
                    and prompt.Parent ~= nil and prompt.Enabled
            end

            pcall(function()
                pcall(function() prompt.HoldDuration = 0 end)
                fireAll(callbacks.hold)

                while alive() and os.clock() - started < stopTime do
                    local character = LP.Character
                    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
                    local root = getRootS(character)
                    if not (humanoid and root and part.Parent and canAct(humanoid)) then break end
                    if isCarrying() then
                        outcome = "fired"
                        break
                    end
                    local distance = (root.Position - part.Position).Magnitude
                    if distance > leash then break end
                    showProgress(math.clamp((os.clock() - started) / duration, 0, stopAt))
                    RunService.Heartbeat:Wait()
                end

                if outcome ~= "fired" and alive() then
                    showProgress(stopAt)
                    local waitStarted = os.clock()
                    while alive() and os.clock() - waitStarted <= PAUSE_TIMEOUT do
                        local character = LP.Character
                        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
                        local root = getRootS(character)
                        if not (humanoid and root and part.Parent and canAct(humanoid)) then break end
                        if isCarrying() then
                            outcome = "fired"
                            break
                        end
                        local distance = (root.Position - part.Position).Magnitude
                        if distance > leash then break end
                        if distance <= stopRadius then
                            reachedPause = true
                            break
                        end
                        RunService.Heartbeat:Wait()
                    end
                end

                if outcome ~= "fired" and reachedPause and alive() then
                    local finalStarted = os.clock()
                    local finalDuration = math.max(duration - stopTime, 0.05)
                    while alive() do
                        local character = LP.Character
                        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
                        local root = getRootS(character)
                        if not (humanoid and root and part.Parent and canAct(humanoid)) then break end
                        if isCarrying() then
                            outcome = "fired"
                            break
                        end
                        local distance = (root.Position - part.Position).Magnitude
                        if distance > leash then break end
                        local finalProgress = math.clamp((os.clock() - finalStarted) / finalDuration, 0, 1)
                        showProgress(stopAt + finalProgress * (1 - stopAt))
                        if finalProgress >= 1 then
                            outcome = fireSteal(prompt, callbacks, podiumName, 1) and "fired" or "missed"
                            break
                        end
                        RunService.Heartbeat:Wait()
                    end
                end
            end)

            local delay = number(Steal.StealDelay, 0.03, 5, DEFAULT_DELAY)

            if outcome == "fired" then
                local pingS = 0.1
                local okP, seconds = pcall(function() return LP:GetNetworkPing() end)
                if okP and tonumber(seconds) and tonumber(seconds) > 0 then pingS = tonumber(seconds) end
                local gap = math.clamp(pingS * 0.6 + 0.015, 0.035, 0.1)
                Scan.skip[prompt] = os.clock() + gap * 3 + delay
                Scan.confirming = true
                hubSpawn(function()
                    local okConfirm, confirmed = pcall(function()
                        local result = confirmSteal(prompt, generation, gap)
                        local retries = 0
                        while not result and retries < 3 and Steal.AutoStealEnabled and generation == Scan.generation do
                            retries = retries + 1
                            if not fireSteal(prompt, callbacks, podiumName, retries + 1) then break end
                            result = confirmSteal(prompt, generation, gap)
                        end
                        return result
                    end)
                    if generation ~= Scan.generation then return end
                    if not okConfirm then confirmed = false end
                    local t = os.clock()
                    if confirmed then
                        Scan.fails[prompt] = nil
                        Scan.callbacks[prompt] = nil
                        Scan.skip[prompt] = t + delay
                        Scan.dirty = true
                        if Steal.AutoStealEnabled and not Scan.busy then flash("stolen") end
                    else
                        local fails = (Scan.fails[prompt] or 0) + 1
                        Scan.fails[prompt] = fails
                        Scan.callbacks[prompt] = nil
                        Scan.skip[prompt] = t + math.min(delay * (2 ^ (fails - 1)), MAX_SKIP)
                        if Steal.AutoStealEnabled and not Scan.busy then flash("missed") end
                    end
                    Scan.confirming = false
                    if Steal.AutoStealEnabled and not isCarrying() and startNext then
                        pcall(startNext, os.clock())
                    end
                end)
                if generation ~= Scan.generation then return end
                Scan.busy = false
                Scan.cooldownUntil = os.clock()
                showState("searching", true)
                return
            end

            local now = os.clock()
            if outcome == "missed" then
                local fails = (Scan.fails[prompt] or 0) + 1
                Scan.fails[prompt] = fails
                Scan.skip[prompt] = now + math.min(delay * (2 ^ (fails - 1)), MAX_SKIP)
            else
                Scan.skip[prompt] = now + delay
            end

            if generation ~= Scan.generation then return end
            Scan.busy = false
            Scan.cooldownUntil = 0
            if outcome == "missed" then
                flash("missed")
            else
                showState("searching", true)
            end
            if Steal.AutoStealEnabled and not isCarrying() and startNext then
                task.defer(function() pcall(startNext, os.clock()) end)
            end
        end)
    end

    local function tryStart(now)
        local character = LP.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        local root = getRootS(character)
        if not (humanoid and root and canAct(humanoid)) then return false end
        local ok, prompt, name, part = pcall(findNearestPromptS, root, now)
        if ok then pcall(prefetchPrompts, root, now) end
        if ok and prompt then
            beginSteal(prompt, name, part)
            return true
        end
        return false
    end

    local function step()
        if not Steal.AutoStealEnabled or Scan.confirming or isCarrying() then return end
        local now = os.clock()

        if Scan.busy then
            local timeout = math.max(3.5, number(Steal.StealDuration, 0.05, 30, DEFAULT_DURATION) + PAUSE_TIMEOUT + 1.5)
            if now - Scan.busySince > timeout then cancelCurrent() end
            return
        end
        if now < Scan.cooldownUntil then return end

        if not tryStart(now) and now >= ui.flashUntil then showState("searching") end
    end

    startNext = function(now)
        if not Steal.AutoStealEnabled or Scan.busy or Scan.confirming or isCarrying() then return end
        tryStart(now)
    end

    function resetAutoStealState()
        cancelCurrent()
        Scan.cooldownUntil = 0
        Scan.dirty = true
    end

    function startAutoSteal()
        Steal.Mode = (selectedStealMode == "V2") and "NX2" or "NX1"
        Steal.AutoStealEnabled = true
        CONFIG.AUTO_STEAL_ENABLED = true
        Steal.StealRadius = CONFIG.STEAL_RANGE
        cancelCurrent()
        Scan.cooldownUntil, Scan.dirty = 0, true
        if Conns.autoSteal then pcall(function() Conns.autoSteal:Disconnect() end) end
        if Conns.autoStealCarry then pcall(function() Conns.autoStealCarry:Disconnect() end) end
        Conns.autoStealCarry = hubConnect(LP:GetAttributeChangedSignal("Stealing"), function()
            if not Steal.AutoStealEnabled or isCarrying() then return end
            Scan.dirty = true
            task.defer(startNext, os.clock())
        end)
        Conns.autoSteal = hubConnect(RunService.Heartbeat, function()
            pcall(step)
        end)
        return true
    end

    function stopAutoSteal()
        Steal.AutoStealEnabled = false
        CONFIG.AUTO_STEAL_ENABLED = false
        cancelCurrent()
        if Conns.autoSteal then pcall(function() Conns.autoSteal:Disconnect() end); Conns.autoSteal = nil end
        if Conns.autoStealCarry then pcall(function() Conns.autoStealCarry:Disconnect() end); Conns.autoStealCarry = nil end
        unwatchPlots()
        Scan.list, Scan.listAt, Scan.dirty = {}, 0, true
        Scan.callbacks = setmetatable({}, {__mode = "k"})
        Scan.skip = setmetatable({}, {__mode = "k"})
        Scan.fails = setmetatable({}, {__mode = "k"})
        Scan.holdOrig = setmetatable({}, {__mode = "k"})
    end
end

medusaDebounce = false
medusaLastUsed = 0
dropActive = false
lastDropTime = 0
lastMoveDir = _V3new(0,0,0)
origFOV = nil
fovEnabled = false
fovValue = 70

_anyKeyListening = false
_aimbotConn = nil
_batActiveMode = nil
_prevAutoRotate = nil

enemySpeedConn = nil
movementLoop = nil
steppedConn = nil
alConn = nil
arConn = nil
stretchConn = nil
stretchFovConn = nil
dropConnections = {}
enemySpeedLabels = {}
Conns = {autoSteal = nil, batCounter = nil, anchor = {}, progress = nil, autoLeft = nil, autoRight = nil}
keyButtonRefs = {}
progressFill = nil
progressPct = nil
pbFrame = nil
speedLabel = nil
modeValLbl = nil
normalBox, carryBox, laggerBox, lagger2Box, radInput, batSpeedBox, uiScaleBox = nil, nil, nil, nil, nil, nil, nil
batModeSelectorRef, batSpeedRow, batV2SpeedRow, batV2LaggerRow, batV2SpeedBox, batV2LaggerBox = nil, nil, nil, nil, nil, nil
mobBatModeLabel = nil
modeSelectBtn, dropModeBtnRef = nil, nil
autoBatSetVisual, autoLeftSetVisual, autoRightSetVisual, setBatCounterVisual, setMedusaVisual = nil, nil, nil, nil, nil
setAntiRagVisual, setUnwalkVisual, setAntiLagVisual, setLockUIVisual, setInstaGrab = nil, nil, nil, nil, nil
setLockUISettingsVisual = nil
setAntiDieVisual = nil
setAntiBatVisual = nil
setAntiFlingVisual = nil
setESPVIsual = nil
setESPLineVisual = nil
mobSetAutoBat, mobSetAutoLeft, mobSetAutoRight, mobSetDropBR, mobSetTpDown, mobSetCarry, mobSetLagger1, mobSetLagger2 = nil, nil, nil, nil, nil, nil, nil, nil
miniBtn, main, gui = nil, nil, nil
MobilePanel = nil
instaResetFloatingButton = nil
showGui = nil
hideGui = nil
mainUIScale = nil
animSelectorLabel = nil
pbScale = nil
tabButtons = nil
colorSelectorLabel = nil

GAMEPAD_KEYS = {
    [Enum.KeyCode.ButtonA] = true, [Enum.KeyCode.ButtonB] = true,
    [Enum.KeyCode.ButtonX] = true, [Enum.KeyCode.ButtonY] = true,
    [Enum.KeyCode.ButtonL1] = true, [Enum.KeyCode.ButtonR1] = true,
    [Enum.KeyCode.ButtonL2] = true, [Enum.KeyCode.ButtonR2] = true,
    [Enum.KeyCode.ButtonL3] = true, [Enum.KeyCode.ButtonR3] = true,
    [Enum.KeyCode.ButtonStart] = true, [Enum.KeyCode.ButtonSelect] = true,
    [Enum.KeyCode.DPadUp] = true, [Enum.KeyCode.DPadDown] = true,
    [Enum.KeyCode.DPadLeft] = true, [Enum.KeyCode.DPadRight] = true,
}

MOVE_KEYS = {
    [Enum.KeyCode.W] = true, [Enum.KeyCode.A] = true,
    [Enum.KeyCode.S] = true, [Enum.KeyCode.D] = true,
    [Enum.KeyCode.Up] = true, [Enum.KeyCode.Left] = true,
    [Enum.KeyCode.Down] = true, [Enum.KeyCode.Right] = true,
}

BAT_COUNTER_SLAP_LIST = {
    "Bat", "Slap", "Iron Slap", "Gold Slap", "Diamond Slap",
    "Emerald Slap", "Ruby Slap", "Dark Matter Slap", "Flame Slap",
    "Nuclear Slap", "Galaxy Slap", "Glitched Slap"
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
    if not inp or inp.KeyCode == Enum.KeyCode.Unknown then return false end
    if inp.UserInputType == Enum.UserInputType.Keyboard then return true end
    return isGamepadInput(inp) and GAMEPAD_KEYS[inp.KeyCode] == true
end

function kbMatch(entry, kc)
    return kc and (kc == entry.kb or (entry.gp and kc == entry.gp))
end

function resetProgressBar()
    if progressPct then progressPct.Text = "0%" end
    if progressFill then progressFill.Size = UDim2.new(0, 0, 1, 0) end
end

-- FAST HUB TP DOWN logic (ported to this script's existing keybind/settings).
_G._VynxAutoTPDownEnabled = (_G._VynxAutoTPDownEnabled == true)
_G._VynxAutoTPDownHeightTrigger = tonumber(_G._VynxAutoTPDownHeightTrigger) or 20

local _tpDownLastRun = 0
local function executeTPDown()
    if dropActive or _G.IsDropping then return end
    local now = os.clock()
    if now - _tpDownLastRun < 0.1 then return end

    local char = LP.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not root or not hum or hum.Health <= 0 or root.Anchored or hum.Sit or hum.SeatPart then return end

    _tpDownLastRun = now
    local _, yaw = root.CFrame:ToEulerAnglesYXZ()
    pcall(function()
        root.CFrame = _CFnew(root.Position.X, -7, root.Position.Z) * CFrame.Angles(0, yaw, 0)
        root.AssemblyLinearVelocity = _V3zero
    end)
end

function doTpDown()
    executeTPDown()
end

-- FAST-style Auto TP Down: trigger once when the player is far enough above ground.
local _tpAutoElapsed = 0
local _tpAutoTriggered = false
local _tpAutoRoot = nil
local _tpAutoRayParams = _RayParams_new()
_tpAutoRayParams.FilterType = Enum.RaycastFilterType.Exclude
pcall(function() _tpAutoRayParams.RespectCanCollide = true end)

local _tpAutoConn = RunService.Heartbeat:Connect(function(dt)
    if _G._VynxAutoTPDownEnabled ~= true then
        _tpAutoElapsed = 0
        _tpAutoTriggered = false
        _tpAutoRoot = nil
        return
    end
    if dropActive or _G.IsDropping then
        _tpAutoElapsed = 0
        return
    end

    _tpAutoElapsed = _tpAutoElapsed + (dt or 0)
    if _tpAutoElapsed < 0.1 then return end
    _tpAutoElapsed = 0

    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not char or not hum or hum.Health <= 0 or not root then
        _tpAutoTriggered = false
        _tpAutoRoot = nil
        return
    end
    if root ~= _tpAutoRoot then
        _tpAutoRoot = root
        _tpAutoTriggered = false
    end

    _tpAutoRayParams.FilterDescendantsInstances = {char}
    local hit = workspace:Raycast(root.Position, _V3new(0, -2048, 0), _tpAutoRayParams)
    local height = hit and math.max(0, root.Position.Y - hit.Position.Y) or nil
    local threshold = math.clamp(tonumber(_G._VynxAutoTPDownHeightTrigger) or 20, 1, 1000)
    local shouldTrigger = height ~= nil and height >= threshold
    if shouldTrigger and not _tpAutoTriggered then
        _tpAutoTriggered = true
        executeTPDown()
    elseif not shouldTrigger then
        _tpAutoTriggered = false
    end
end)

_G._VynxRunTPDown = executeTPDown
_G._VynxSetTPDownMode = function() return "full" end
_G._VynxTPDownIsAutoOn = function() return _G._VynxAutoTPDownEnabled == true end

local AntiRagdollV2 = { Enabled = false, Connection = nil, ResetCooldown = 0 }

local function startAntiRagdollV2()
    if AntiRagdollV2.Connection then return end
    AntiRagdollV2.Enabled = true
    AntiRagdollV2.Connection = RunService.Heartbeat:Connect(function()
        if not AntiRagdollV2.Enabled then return end
        local char = LP.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local root = char:FindFirstChild("HumanoidRootPart")
        if not hum or not root or hum.Health <= 0 then return end
        if dropActive or _G.IsDropping then return end
        local state = hum:GetState()
        local now = _tick()
        if state == Enum.HumanoidStateType.Physics or
           state == Enum.HumanoidStateType.Ragdoll or
           state == Enum.HumanoidStateType.FallingDown then
            if now - AntiRagdollV2.ResetCooldown > 0.15 then
                AntiRagdollV2.ResetCooldown = now
                pcall(function()
                    hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                    root.Velocity = _V3zero
                    root.RotVelocity = _V3zero
                    root.AssemblyLinearVelocity = _V3zero
                    root.AssemblyAngularVelocity = _V3zero
                    for _, obj in ipairs(char:GetDescendants()) do
                        if obj:IsA("Motor6D") then obj.Enabled = true end
                        if obj:IsA("Constraint") then obj.Enabled = true end
                    end
                    workspace.CurrentCamera.CameraSubject = hum
                    local PM = LP.PlayerScripts:FindFirstChild("PlayerModule")
                    if PM then
                        local CM = require(PM:FindFirstChild("ControlModule"))
                        if CM then CM:Enable() end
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

LP.CharacterAdded:Connect(function()
    task.wait(0.5)
    if antiRagdollMode == "v2" then
        if AntiRagdollV2.Connection then
            AntiRagdollV2.Connection:Disconnect()
            AntiRagdollV2.Connection = nil
        end
        startAntiRagdollV2()
    end
end)

function setAntiRagdollMode(mode)
    if mode == "v2" then
        startAntiRagdollV2()
        antiRagdollMode = "v2"
    else
        stopAntiRagdollV2()
        antiRagdollMode = "off"
    end
    if setAntiRagVisual then setAntiRagVisual(antiRagdollMode == "v2") end
    saveAllSettings()
end

_antiDieEnabled = false
_antiDieStopped = false
_antiDieSources = { toggle = false, autobat = false }

_antiDie = {
    enabled = false, loop = nil, healthConn = nil, charConn = nil,
    lastHealTime = 0, invincibleUntil = 0,
    config = {
        healthThreshold = 50,
        invincibilityFrames = 0.75,
        fallDamageProtection = false,
        ragdollProtection = true,
        autoRevive = true,
    },
}

function _antiDie.SuperHeal(hum)
    if not hum or not hum.Parent then return end
    local maxHealth = hum.MaxHealth or 100
    if maxHealth <= 0 or maxHealth == math.huge then maxHealth = 100 end
    pcall(function()
        hum.Health = maxHealth
        if hum.MaxHealth < maxHealth then hum.MaxHealth = maxHealth end
    end)
    _antiDie.invincibleUntil = _tick() + _antiDie.config.invincibilityFrames
    _antiDie.lastHealTime = _tick()
    pcall(function()
        local char = hum.Parent
        if not char then return end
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
    if not hum then return end
    if hum.Health < (hum.MaxHealth or 100) then _antiDie.SuperHeal(hum) end
    if _tick() < _antiDie.invincibleUntil then
        if hum.Health < (hum.MaxHealth or 100) then hum.Health = hum.MaxHealth or 100 end
    end
    if _antiDie.config.ragdollProtection then
        local state = hum:GetState()
        if state == Enum.HumanoidStateType.Physics or
           state == Enum.HumanoidStateType.Ragdoll or
           state == Enum.HumanoidStateType.FallingDown or
           state == Enum.HumanoidStateType.Dead then
            pcall(function()
                hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                hum:ChangeState(Enum.HumanoidStateType.Running)
            end)
            _antiDie.SuperHeal(hum)
            if root then pcall(function() root.AssemblyAngularVelocity = Vector3.zero end) end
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
    if not _antiDie.config.autoRevive then return end
    local char = LP.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local root = char:FindFirstChild("HumanoidRootPart")
    if not hum then return end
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
    if _antiDie.healthConn then _antiDie.healthConn:Disconnect(); _antiDie.healthConn = nil end
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then hum = char and char:WaitForChild("Humanoid", 3) end
    if not hum then return end
    _antiDie.healthConn = hum:GetPropertyChangedSignal("Health"):Connect(function()
        if not _antiDie.enabled then return end
        if hum.Health < (hum.MaxHealth or 100) then _antiDie.SuperHeal(hum) end
        if hum.Health <= 0 then _antiDie.AutoRevive() end
    end)
    if hum.Health < (hum.MaxHealth or 100) then _antiDie.SuperHeal(hum) end
end

function _antiDie.StartEngine()
    if _antiDie.enabled and _antiDie.loop then return end
    _antiDie.enabled = true
    _antiDieEnabled = true
    antiDieEnabled = true
    if _antiDie.loop then _antiDie.loop:Disconnect(); _antiDie.loop = nil end
    if _antiDie.healthConn then _antiDie.healthConn:Disconnect(); _antiDie.healthConn = nil end
    _antiDie.loop = RunService.Heartbeat:Connect(function()
        if not _antiDie.enabled then return end
        local char = LP.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local root = char:FindFirstChild("HumanoidRootPart")
        if not hum then return end
        if hum.Health <= 0 then _antiDie.AutoRevive()
        elseif hum.Health <= _antiDie.config.healthThreshold then _antiDie.SuperHeal(hum)
        elseif hum.Health < (hum.MaxHealth or 100) then _antiDie.SuperHeal(hum) end
        _antiDie.PreventDamage(root, hum)
    end)
    if LP.Character then _antiDie.AttachHealth(LP.Character) end
    if _antiDie.charConn then _antiDie.charConn:Disconnect(); _antiDie.charConn = nil end
    _antiDie.charConn = LP.CharacterAdded:Connect(function(char)
        if not _antiDie.enabled then return end
        task.wait(0.05)
        _antiDie.AttachHealth(char)
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then _antiDie.SuperHeal(hum) end
    end)
end

function _antiDie.StopEngine()
    _antiDie.enabled = false
    _antiDieEnabled = false
    antiDieEnabled = false
    if _antiDie.loop then _antiDie.loop:Disconnect(); _antiDie.loop = nil end
    if _antiDie.healthConn then _antiDie.healthConn:Disconnect(); _antiDie.healthConn = nil end
    if _antiDie.charConn then _antiDie.charConn:Disconnect(); _antiDie.charConn = nil end
    pcall(function()
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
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
    if enabled == _antiDieEnabled then return end
    if enabled then _antiDie.StartEngine() else _antiDie.StopEngine() end
end

function _antiDieRefresh()
    if _antiDieStopped then return end
    local manual = _antiDieSources.toggle
    _antiDieSetEnabled(manual or _antiDieSources.autobat)
end

_G.__CrystalAntiDieSource = function(source, enabled)
    if _antiDieStopped or _antiDieSources[source] == nil then return end
    _antiDieSources[source] = enabled == true
    _antiDieRefresh()
end

_G.__CrystalAntiDieSet = function(enabled)
    _G.__CrystalAntiDieSource("autobat", enabled)
end

_G.__CrystalAntiDieIsEnabled = function() return _antiDieEnabled end
_G.__CrystalAntiDieStop = function()
    _antiDieStopped = true
    _antiDieSources.toggle = false
    _antiDieSources.autobat = false
    _antiDieSetEnabled(false)
end

function activateOnCharacter(char)
    if not _antiDieEnabled then return end
    _antiDie.AttachHealth(char)
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then _antiDie.SuperHeal(hum) end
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
    local char = LP.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    AntiBat.Connection = RunService.Heartbeat:Connect(function()
        if not antiBatEnabled then return end
        if not root or not root.Parent then
            root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
            if not root then return end
        end
        local vel  = root.AssemblyLinearVelocity
        local flat = Vector3.new(vel.X, 0, vel.Z)
        root.AssemblyLinearVelocity = Vector3.new(500, vel.Y, 500)
        RunService.RenderStepped:Wait()
        if root and root.Parent then
            local y2 = root.AssemblyLinearVelocity.Y
            root.AssemblyLinearVelocity = Vector3.new(flat.X, y2, flat.Z)
        end
    end)
end

LP.CharacterAdded:Connect(function()
    task.wait(0.3)
    if antiBatEnabled then startAntiBat() end
end)

setAntiFlingVisual = nil

local _antiFlingState = { connection = nil, threshold = 80, spinThreshold = 40 }
local _ANTI_FLING_DRIVE_GRACE = 0.3

local function _afHubSpeedLive()
    local live = _G.__YoutLiveSpeed
    if type(live) ~= "table" then return false end
    local stamp, speed = tonumber(live.t), tonumber(live.v)
    if not stamp or not speed or speed <= 0 then return false end
    return (os.clock() - stamp) <= _ANTI_FLING_DRIVE_GRACE
end

local function _afOwnMoverActive()
    if autoBatEnabled then return true end
    if autoLeftEnabled or autoRightEnabled then return true end
    return false
end

function startAntiFling()
    if _antiFlingState.connection then return end
    antiFlingEnabled = true
    _antiFlingState.connection = RunService.Heartbeat:Connect(function()
        if not antiFlingEnabled then return end
        local character = LP.Character
        if not character then return end
        local root = character:FindFirstChild("HumanoidRootPart")
        if not root then return end
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid and (humanoid.Health <= 0 or humanoid.SeatPart) then return end
        if dropActive or _G.IsDropping then return end
        if _afOwnMoverActive() then return end
        if _afHubSpeedLive() then return end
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
            pcall(function() root.AssemblyAngularVelocity = Vector3.zero end)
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
    if antiFlingEnabled then startAntiFling() end
end)

local espEnabled = espEnabled or false
local espActivePlayers = {}
local espLoopConn = nil
local Camera = workspace.CurrentCamera
local GUI2_ESP_COLOR = Color3.fromRGB(91, 91, 91)
local GUI2_ESP_TEXT_STROKE = Color3.fromRGB(30, 8, 50)

local function getESPThemeColors(accent)
    local c = getThemeColor() or accent or Color3.fromRGB(247, 247, 247)
    return c, Color3.fromRGB(0, 0, 0)
end

local function createESP()
    local currentFill, currentLine = getESPThemeColors()
    local esp = {
        Tracer = Drawing and Drawing.new("Line") or nil,
        Highlight = Instance.new("Highlight"),
        Lines = {},
    }
    if esp.Tracer then
        esp.Tracer.Color = currentLine
        esp.Tracer.Thickness = 3
        esp.Tracer.Transparency = 1
        esp.Tracer.ZIndex = 2
    end
    esp.Highlight.Name = "YoutESP_Highlight"
    esp.Highlight.FillColor = currentFill
    esp.Highlight.OutlineColor = Color3.fromRGB(0, 0, 0)
    esp.Highlight.FillTransparency = 0.12
    esp.Highlight.OutlineTransparency = 0.18
    esp.Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    local parentGui
    local ok, robGui = pcall(function() return game:GetService("CoreGui"):FindFirstChild("RobloxGui") end)
    if ok and robGui then parentGui = robGui else parentGui = LP:FindFirstChildOfClass("PlayerGui") end
    if not parentGui then parentGui = game:GetService("CoreGui") end
    pcall(function() esp.Highlight.Parent = parentGui end)
    local nameBillboard = Instance.new("BillboardGui")
    nameBillboard.Name = "YoutESP_Name"
    nameBillboard.Size = UDim2.new(0, 170, 0, 28)
    nameBillboard.StudsOffset = Vector3.new(0, 1.3, 0)
    nameBillboard.AlwaysOnTop = true
    nameBillboard.Parent = parentGui
    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(0, 170, 0, 28)
    nameLabel.AnchorPoint = Vector2.new(0.5, 0)
    nameLabel.Position = UDim2.new(0.5, 0, 0, 2)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = ""
    nameLabel.TextColor3 = getThemeColor()
    nameLabel.TextSize = 15
    nameLabel.Font = Enum.Font.FredokaOne
    nameLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    nameLabel.TextStrokeTransparency = 0
    nameLabel.TextXAlignment = Enum.TextXAlignment.Center
    nameLabel.TextYAlignment = Enum.TextYAlignment.Center
    nameLabel.ZIndex = 5
    nameLabel.Parent = nameBillboard
    local nameOutline = Instance.new("UIStroke")
    nameOutline.Color = Color3.fromRGB(0, 0, 0)
    nameOutline.Thickness = 2.2
    nameOutline.Transparency = 0.12
    nameOutline.Parent = nameLabel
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
    esp.NameTag = nameBillboard
    esp.NameLabel = nameLabel
    esp.NameOutline = nameOutline
    return esp
end

_G.__YoutRefreshESPTheme = function(accent, outlineColor)
    local fillColor, lineColor = getESPThemeColors(accent)
    for _, data in pairs(espActivePlayers) do
        if type(data) == "table" and data.esp then
            local esp = data.esp
            if esp.Tracer then pcall(function() esp.Tracer.Color = lineColor end) end
            if esp.Highlight then
                esp.Highlight.FillColor = fillColor
                esp.Highlight.OutlineColor = Color3.fromRGB(0, 0, 0)
            end
            if esp.NameLabel then
                esp.NameLabel.TextColor3 = getThemeColor()
                esp.NameLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            end
            if esp.NameOutline then esp.NameOutline.Color = Color3.fromRGB(0, 0, 0) end
            for _, line in ipairs(esp.Lines or {}) do pcall(function() line.Color = lineColor end) end
        end
    end
end

local function removeESP(plr)
    local data = espActivePlayers[plr]
    if data then
        if data.esp.Tracer then pcall(function() data.esp.Tracer:Remove() end) end
        if data.esp.Highlight then pcall(function() data.esp.Highlight:Destroy() end) end
        if data.esp.NameTag then pcall(function() data.esp.NameTag:Destroy() end) end
        for _, line in ipairs(data.esp.Lines) do
            pcall(function() line:Remove() end)
        end
        espActivePlayers[plr] = nil
    end
end

local function updateESP(plr, esp)
    if not espEnabled then
        if esp.Tracer then esp.Tracer.Visible = false end
        esp.Highlight.Enabled = false
        for _, line in ipairs(esp.Lines) do line.Visible = false end
        if esp.NameTag then esp.NameTag.Enabled = false end
        return
    end
    local character = plr.Character
    local hum = character and character:FindFirstChildOfClass("Humanoid")
    local trackPart = character and (
        character:FindFirstChild("HumanoidRootPart")
        or character.PrimaryPart
        or character:FindFirstChild("UpperTorso")
        or character:FindFirstChild("Torso")
        or character:FindFirstChild("Head")
    )
    if character and trackPart and (not hum or hum.Health > 0) then
        esp.Highlight.Adornee = character
        esp.Highlight.Enabled = espEnabled
        if esp.Tracer then esp.Tracer.Visible = false end
        for _, line in ipairs(esp.Lines) do line.Visible = false end
        if esp.NameTag and esp.NameLabel then
            pcall(function()
                esp.NameTag.Adornee = trackPart
                esp.NameTag.Enabled = espEnabled
                esp.NameLabel.Text = plr.Name or plr.DisplayName or ""
                esp.NameLabel.TextColor3 = getThemeColor()
            end)
        end
    else
        if esp.Tracer then esp.Tracer.Visible = false end
        esp.Highlight.Enabled = false
        esp.Highlight.Adornee = nil
        for _, line in ipairs(esp.Lines) do line.Visible = false end
        if esp.NameTag then esp.NameTag.Enabled = false end
    end
end

local function createESPForPlayer(plr)
    if plr == LP then return end
    if espActivePlayers[plr] and espActivePlayers[plr].esp then
        if espActivePlayers[plr].esp.NameTag then
            pcall(function() espActivePlayers[plr].esp.NameTag.Enabled = espEnabled end)
        end
        return
    end
    removeESP(plr)
    local esp = createESP()
    espActivePlayers[plr] = { esp = esp }
end

local espJoinConn, espLeaveConn
local function enableESP()
    if espEnabled then return end
    espEnabled = true
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= LP then task.spawn(function() createESPForPlayer(plr) end) end
    end
    local espAccumulator = 0
    if espLoopConn then espLoopConn:Disconnect() end
    espLoopConn = RunService.Heartbeat:Connect(function(dt)
        espAccumulator = espAccumulator + (dt or 0)
        if espAccumulator < 0.15 then return end
        espAccumulator = 0
        for plr, data in pairs(espActivePlayers) do
            if typeof(plr) == "Instance" and plr:IsA("Player") and data and data.esp then
                pcall(function() updateESP(plr, data.esp) end)
            end
        end
    end)
    espJoinConn = Players.PlayerAdded:Connect(function(plr)
        if not espEnabled or plr == LP then return end
        task.wait(0.3)
        createESPForPlayer(plr)
    end)
    espLeaveConn = Players.PlayerRemoving:Connect(function(plr) removeESP(plr) end)
end

local function disableESP()
    espEnabled = false
    if espLoopConn then espLoopConn:Disconnect(); espLoopConn = nil end
    if espJoinConn then pcall(function() espJoinConn:Disconnect() end); espJoinConn = nil end
    if espLeaveConn then pcall(function() espLeaveConn:Disconnect() end); espLeaveConn = nil end
    for plr in pairs(espActivePlayers) do
        if typeof(plr) == "Instance" and plr:IsA("Player") and plr ~= LP then removeESP(plr) end
    end
end

function toggleESP(on)
    if on then enableESP() else disableESP() end
    if setESPVIsual then setESPVIsual(on) end
end

local _espLineGui = nil
local _espLineFrame = nil
local _espLineOutline = nil
local _espLineConn = nil
local _espLineState = { scanElapsed = math.huge, targetRoot = nil }

local function ensureESPLineGui()
    if _espLineGui and _espLineGui.Parent then return end
    _espLineGui = Instance.new("ScreenGui")
    _espLineGui.Name = "YoutESPLine"
    _espLineGui.IgnoreGuiInset = true
    _espLineGui.ResetOnSpawn = false
    _espLineGui.DisplayOrder = 1000
    _espLineGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    local okP = pcall(function() _espLineGui.Parent = game:GetService("CoreGui") end)
    if not okP then _espLineGui.Parent = LP:WaitForChild("PlayerGui") end
    _espLineFrame = Instance.new("Frame")
    _espLineFrame.Name = "ESPLine"
    _espLineFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    _espLineFrame.BorderSizePixel = 0
    _espLineFrame.Active = false
    _espLineFrame.Visible = false
    _espLineFrame.BackgroundColor3 = getThemeColor()
    _espLineFrame.ZIndex = 1
    _espLineFrame.Parent = _espLineGui
    _espLineOutline = Instance.new("UIStroke", _espLineFrame)
    _espLineOutline.Color = Color3.fromRGB(255, 255, 255)
    _espLineOutline.Thickness = 0.7
    _espLineOutline.Transparency = 0.45
end

function stopESPLine()
    espLineEnabled = false
    if _espLineConn then _espLineConn:Disconnect(); _espLineConn = nil end
    if _espLineFrame then _espLineFrame.Visible = false end
    _espLineState.targetRoot = nil
    _espLineState.scanElapsed = math.huge
    if _espLineGui and _espLineGui.Parent then
        pcall(function() _espLineGui:Destroy() end)
    end
    _espLineGui = nil
    _espLineFrame = nil
    _espLineOutline = nil
end

function startESPLine()
    espLineEnabled = true
    ensureESPLineGui()
    if _espLineConn then _espLineConn:Disconnect() end
    _espLineState.scanElapsed = math.huge
    _espLineState.targetRoot = nil
    _espLineConn = RunService.RenderStepped:Connect(function(dt)
        if not espLineEnabled then
            if _espLineFrame then _espLineFrame.Visible = false end
            return
        end
        local ok = pcall(function()
            local activeCamera = workspace.CurrentCamera
            local myChar = LP.Character
            local myRoot = myChar and (myChar:FindFirstChild("LowerTorso") or myChar:FindFirstChild("HumanoidRootPart") or myChar:FindFirstChild("Torso"))
            if not activeCamera or not myRoot then
                if _espLineFrame then _espLineFrame.Visible = false end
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
                        local root = character and (character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("LowerTorso") or character:FindFirstChild("Torso"))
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
                if _espLineFrame then _espLineFrame.Visible = false end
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
                if to.Z <= 0 then direction = -direction end
                if direction.Magnitude < 0.001 then direction = Vector2.new(0, -1) end
                local limit = Vector2.new(math.max(8, center.X - 8), math.max(8, center.Y - 8))
                local scaleX = limit.X / math.max(math.abs(direction.X), 0.001)
                local scaleY = limit.Y / math.max(math.abs(direction.Y), 0.001)
                targetPoint = center + direction * math.min(scaleX, scaleY)
            end
            if from.Z <= 0 or fromPoint.X < 0 or fromPoint.X > viewport.X or fromPoint.Y < 0 or fromPoint.Y > viewport.Y then
                fromPoint = Vector2.new(viewport.X * 0.5, viewport.Y - 8)
            end
            local delta = targetPoint - fromPoint
            local midpoint = (fromPoint + targetPoint) * 0.5
            _espLineFrame.Position = UDim2.fromOffset(midpoint.X, midpoint.Y)
            _espLineFrame.Size = UDim2.fromOffset(math.max(delta.Magnitude, 1), 2)
            _espLineFrame.Rotation = math.deg(math.atan2(delta.Y, delta.X))
            _espLineFrame.BackgroundColor3 = getThemeColor()
            _espLineFrame.Visible = true
        end)
        if not ok and _espLineFrame then pcall(function() _espLineFrame.Visible = false end) end
    end)
end

local _enemySpeedAcc = 0
function updateEnemySpeedLabels()
    _enemySpeedAcc = _enemySpeedAcc + 1
    if _enemySpeedAcc < 6 then return end
    _enemySpeedAcc = 0
    local color = getThemeColor()
    local players = _GetPlayersCached()
    for i = 1, #players do
        local player = players[i]
        if player ~= LP then
            local char = player.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hrp and hum and hum.Health > 0 then
                local v = hrp.AssemblyLinearVelocity
                local speed = _sqrt(v.X*v.X + v.Z*v.Z)
                local label = enemySpeedLabels[player]
                if not label then
                    local head = char:FindFirstChild("Head")
                    if head then
                        local bb = Instance.new("BillboardGui")
                        bb.Size = UDim2.new(0, 100, 0, 25)
                        bb.StudsOffset = _V3new(0, 5.5, 0)
                        bb.AlwaysOnTop = true
                        bb.Name = "EnemySpeedGui"
                        bb.Parent = head
                        local tl = Instance.new("TextLabel", bb)
                        tl.Size = UDim2.new(1, 0, 1, 0)
                        tl.BackgroundTransparency = 1
                        tl.TextColor3 = color
                        tl.Font = Enum.Font.FredokaOne
                        tl.TextScaled = true
                        tl.TextStrokeTransparency = 0
                        tl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                        enemySpeedLabels[player] = tl
                        label = tl
                    end
                elseif label.Parent and label.Parent.Parent ~= char then
                    local head = char:FindFirstChild("Head")
                    if head then label.Parent.Parent = head end
                end
                if label then
                    label.Text = string.format("SPEED: %.1f", speed)
                    if label.TextColor3 ~= color then label.TextColor3 = color end
                end
            else
                local label = enemySpeedLabels[player]
                if label and label.Parent and label.Parent.Parent then label.Parent.Parent = nil end
                enemySpeedLabels[player] = nil
            end
        end
    end
end

function startEnemySpeed()
    if enemySpeedConn then enemySpeedConn:Disconnect() end
    enemySpeedConn = RunService.Heartbeat:Connect(updateEnemySpeedLabels)
end

function stopEnemySpeed()
    if enemySpeedConn then enemySpeedConn:Disconnect(); enemySpeedConn = nil end
end

local function getClosestTargetBody()
    local char = LP.Character
    if not char then return nil end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return nil end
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
                        local d = dx*dx + dy*dy + dz*dz
                        if d < minDist then minDist = d; closest = tRoot end
                    end
                end
            end
        end
    end
    return closest
end

local function _bodyLockTick()
    local char = LP.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local target = getClosestTargetBody()
    if not target then
        if not hum.AutoRotate then hum.AutoRotate = true end
        return
    end
    local dist = (target.Position - root.Position).Magnitude
    if dist > bodyLockRange then
        if not hum.AutoRotate then hum.AutoRotate = true end
        return
    end
    if hum.AutoRotate then hum.AutoRotate = false end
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
    if _bodyLockConn then _bodyLockConn:Disconnect() end
    local acc = 0
    _bodyLockConn = RunService.Heartbeat:Connect(function(dt)
        if not bodyLockEnabled then return end
        if _blSuppressCount > 0 then return end
        acc = acc + dt
        if acc < 0.033 then return end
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
    if hum2 then hum2.AutoRotate = true end
end

function _suppressBodyLock()
    _blSuppressCount = _blSuppressCount + 1
    if _blSuppressCount == 1 and bodyLockEnabled then
        _blWasEnabled = true
        stopBodyLock()
        if bodyLockSetVisual then bodyLockSetVisual(false) end
        if _blRestoreTimer then
            task.cancel(_blRestoreTimer)
            _blRestoreTimer = nil
        end
        _blSmoothRestore = false
    end
end

function _unsuppressBodyLock(delayed)
    if _blSuppressCount > 0 then _blSuppressCount = _blSuppressCount - 1 end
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
                if bodyLockSetVisual then bodyLockSetVisual(true) end
                task.delay(0.5, function() _blSmoothRestore = false end)
            end
        end
        if delayed then _blRestoreTimer = task.delay(1, restore) else restore() end
    end
end

function setupSpeedIndicator(char)
    local head = char:WaitForChild("Head", 5)
    if not head then return end
    local oldBB = head:FindFirstChild("YoutSpeedIndicator")
    if oldBB then oldBB:Destroy() end
    local oldDiscord = head:FindFirstChild("DiscordText")
    if oldDiscord then oldDiscord:Destroy() end
    local bb = Instance.new("BillboardGui", head)
    bb.Name = "YoutSpeedIndicator"
    bb.Size = UDim2.fromOffset(420, 64)
    bb.StudsOffset = Vector3.new(0, 3.2, 0)
    bb.AlwaysOnTop = true
    bb.LightInfluence = 0
    bb.MaxDistance = 0
    local discordLabel = Instance.new("TextLabel", bb)
    discordLabel.Name = "DiscordText"
    discordLabel.Size = UDim2.new(1, 0, 0, 30)
    discordLabel.Position = UDim2.new(0, 0, 0, 0)
    discordLabel.BackgroundTransparency = 1
    discordLabel.Text = "ZYNX | discord.gg/GzZZexYwXF"
    discordLabel.TextColor3 = getThemeColor()
    discordLabel.Font = Enum.Font.FredokaOne
    discordLabel.TextSize = 17
    discordLabel.TextXAlignment = Enum.TextXAlignment.Center
    discordLabel.TextYAlignment = Enum.TextYAlignment.Center
    discordLabel.TextStrokeTransparency = 0
    discordLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    local dlStroke = Instance.new("UIStroke", discordLabel)
    dlStroke.Color = Color3.fromRGB(0, 0, 0)
    dlStroke.Thickness = 1.5
    dlStroke.Transparency = 0.2
    applyShimmerToText(discordLabel, 0.9)
    applySpeedLabelTheme(discordLabel, getThemeColor())

    speedLabel = Instance.new("TextLabel", bb)
    speedLabel.Name = "SpeedLabel"
    speedLabel.Size = UDim2.new(1, 0, 0, 30)
    speedLabel.Position = UDim2.new(0, 0, 0, 30)
    speedLabel.BackgroundTransparency = 1
    speedLabel.Text = "SPEED: 0.0"
    speedLabel.TextColor3 = Color3.fromRGB(245, 245, 245)
    speedLabel.Font = Enum.Font.FredokaOne
    speedLabel.TextSize = 22
    speedLabel.TextXAlignment = Enum.TextXAlignment.Center
    speedLabel.TextYAlignment = Enum.TextYAlignment.Center
    speedLabel.TextStrokeTransparency = 0
    speedLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    local slStroke = Instance.new("UIStroke", speedLabel)
    slStroke.Color = Color3.fromRGB(0, 0, 0)
    slStroke.Thickness = 1.5
    slStroke.Transparency = 0.2
    applyShimmerToText(speedLabel, 0.9)
    applySpeedLabelTheme(speedLabel, getThemeColor())
end

local unwalkSavedAnimate = nil

function startUnwalk()
    local c = LP.Character
    if not c then return end
    local hum = c:FindFirstChildOfClass("Humanoid")
    if hum then
        for _, t in ipairs(hum:GetPlayingAnimationTracks()) do pcall(function() t:Stop() end) end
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
        if laggerCarryToggled then modeValLbl.Text = "Lagger Carry"
        elseif laggerToggled then modeValLbl.Text = "Lagger Normal"
        elseif speedMode then modeValLbl.Text = "Carry"
        else modeValLbl.Text = "Normal" end
    end
    if setCarryModeVisual then setCarryModeVisual(speedMode) end
    if setLaggerModeVisual then setLaggerModeVisual(laggerToggled) end
    if setLaggerCarryVisual then setLaggerCarryVisual(laggerCarryToggled) end
end

function refreshOutfitModifierVisuals()
    if setOutfitHeadlessVisual then
        setOutfitHeadlessVisual(OUTFIT_HEADLESS and "On" or "Off")
    end
    if setOutfitKorbloxVisual then
        local lbl = "None"
        if OUTFIT_KORBLOX == "left" then lbl = "Left"
        elseif OUTFIT_KORBLOX == "right" then lbl = "Right"
        elseif OUTFIT_KORBLOX == "both" then lbl = "Both" end
        setOutfitKorbloxVisual(lbl)
    end
end

function resetMovementState()
    refreshSpeedModeLabel()
    if mobSetCarry then mobSetCarry(speedMode) end
    if setLaggerModeVisual then setLaggerModeVisual(laggerToggled) end
    if setLaggerCarryVisual then setLaggerCarryVisual(laggerCarryToggled) end
end

function toggleCarryMode()
    -- Carry Mode keybind: each press alternates only Normal <-> Carry.
    -- Clear either Lagger profile so it cannot intercept the standard toggle.
    laggerToggled = false
    laggerCarryToggled = false
    speedMode = not speedMode
    resetMovementState()
    if _G.__YoutApplySpeedNow then pcall(_G.__YoutApplySpeedNow) end
end

function toggleLaggerMode()
    if laggerCarryToggled then laggerCarryToggled = false end
    speedMode = false; laggerToggled = not laggerToggled
    resetMovementState()
    if _G.__YoutApplySpeedNow then pcall(_G.__YoutApplySpeedNow) end
end
function toggleLaggerCarryMode()
    if laggerToggled then laggerToggled = false end
    speedMode = false; laggerCarryToggled = not laggerCarryToggled
    resetMovementState()
    if _G.__YoutApplySpeedNow then pcall(_G.__YoutApplySpeedNow) end
end

function toggleLaggerCycle()
    -- PC Lagger keybind: cycle only between Lagger Normal and Lagger Carry.
    -- Never fall back to the regular Normal/Carry speed modes.
    if laggerToggled then
        speedMode = false
        laggerToggled = false
        laggerCarryToggled = true
    else
        speedMode = false
        laggerToggled = true
        laggerCarryToggled = false
    end
    resetMovementState()
    if _G.__YoutApplySpeedNow then pcall(_G.__YoutApplySpeedNow) end
end

function stopAutoLeft()
    if alConn then alConn:Disconnect(); alConn = nil end
    alPhase = 1
    local char = LP.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum:Move(_V3zero, false) end
    end
    if autoLeftSetVisual then autoLeftSetVisual(false) end
    if mobSetAutoLeft then mobSetAutoLeft(false) end
    _unsuppressBodyLock(true)
end

function startAutoLeft()
    if autoRightEnabled then
        autoRightEnabled = false
        stopAutoRight()
        if autoRightSetVisual then autoRightSetVisual(false) end
        if mobSetAutoRight then mobSetAutoRight(false) end
    end
    disableAllAimbots()
    _suppressBodyLock()
    if alConn then alConn:Disconnect() end
    alPhase = 1
    alConn = RunService.Heartbeat:Connect(function()
        if not autoLeftEnabled then return end
        local char = LP.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not root or not hum then return end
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
                if alConn then alConn:Disconnect(); alConn = nil end
                alPhase = 1
                if autoLeftSetVisual then autoLeftSetVisual(false) end
                if mobSetAutoLeft then mobSetAutoLeft(false) end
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
    if arConn then arConn:Disconnect(); arConn = nil end
    arPhase = 1
    local char = LP.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum:Move(_V3zero, false) end
    end
    if autoRightSetVisual then autoRightSetVisual(false) end
    if mobSetAutoRight then mobSetAutoRight(false) end
    _unsuppressBodyLock(true)
end

function startAutoRight()
    if autoLeftEnabled then
        autoLeftEnabled = false
        stopAutoLeft()
        if autoLeftSetVisual then autoLeftSetVisual(false) end
        if mobSetAutoLeft then mobSetAutoLeft(false) end
    end
    disableAllAimbots()
    _suppressBodyLock()
    if arConn then arConn:Disconnect() end
    arPhase = 1
    arConn = RunService.Heartbeat:Connect(function()
        if not autoRightEnabled then return end
        local char = LP.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not root or not hum then return end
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
                if arConn then arConn:Disconnect(); arConn = nil end
                arPhase = 1
                if autoRightSetVisual then autoRightSetVisual(false) end
                if mobSetAutoRight then mobSetAutoRight(false) end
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
    if not char then return nil end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return nil end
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
                        local d = dx*dx + dy*dy + dz*dz
                        if d < minDist then minDist = d; closest = tRoot end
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
        if not char then return end
        local currentTool = char:FindFirstChildOfClass("Tool")
        if currentTool and not isBatTool(currentTool) then return end
        local bat = findBat()
        if bat then
            if bat.Parent ~= char then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then pcall(function() hum:EquipTool(bat) end) end
            end
            pcall(function() bat:Activate() end)
        end
    end)
end

function _batV1Stop()
    if _aimbotConn then
        pcall(function() _aimbotConn:Disconnect() end)
        _aimbotConn = nil
    end
    local char = LP.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.AutoRotate = (_prevAutoRotate == nil) and true or _prevAutoRotate
        hum.PlatformStand = false
        pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
    end
    if root then
        root.AssemblyLinearVelocity = _V3new(0, -0.1, 0)
        root.AssemblyAngularVelocity = _V3zero
    end
    _prevAutoRotate = nil
    lastMoveDir = _V3zero
    _unsuppressBodyLock(true)
end

function _batV1Start()
    if _aimbotConn then return end
    _suppressBodyLock()
    local hum0 = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum0 then
        if _prevAutoRotate == nil then _prevAutoRotate = hum0.AutoRotate end
        hum0.AutoRotate = false
    end
    _aimbotConn = RunService.RenderStepped:Connect(function()
        if not autoBatEnabled then return end
        local char = LP.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not root or not hum then return end
        if not char:FindFirstChildOfClass("Tool") then
            local bat = findBat()
            if bat then pcall(function() hum:EquipTool(bat) end) end
        end
        local target = getClosestTarget()
        if not target then return end
        local targetVel = target.AssemblyLinearVelocity
        local myPos = root.Position
        local targetPos = target.Position
        local predictPos = targetPos + targetVel * 0.14
        predictPos = predictPos + target.CFrame.LookVector * 0.3
        local direction = predictPos - myPos
        local flatDir = _V3new(direction.X, 0, direction.Z)
        if flatDir.Magnitude > 0 then flatDir = flatDir.Unit else flatDir = _V3new(0,0,0) end
        local desiredHeight = targetPos.Y + 3.7
        local yVel = (desiredHeight - myPos.Y) * 19.5 + targetVel.Y * 0.8
        if hum.FloorMaterial ~= Enum.Material.Air then yVel = math.max(yVel, 13) end
        yVel = _clamp(yVel, -70, 110)
        local desiredVel = _V3new(flatDir.X * BAT_AIMBOT_SPEED, yVel, flatDir.Z * BAT_AIMBOT_SPEED)
        root.AssemblyLinearVelocity = root.AssemblyLinearVelocity:Lerp(desiredVel, 0.8)
        local speed3 = targetVel.Magnitude
        local predictTime = _clamp(speed3 / 150, 0.05, 0.2)
        local predictedPos = targetPos + targetVel * predictTime
        local toPredict = predictedPos - myPos
        if toPredict.Magnitude > 0.1 then
            local goalCF = _CFlookAt(myPos, predictedPos)
            local diffCF = root.CFrame:Inverse() * goalCF
            local rx, ry, rz = diffCF:ToEulerAnglesXYZ()
            rx = _clamp(rx, -2.5, 2.5)
            ry = _clamp(ry, -2.5, 2.5)
            rz = _clamp(rz, -2.5, 2.5)
            root.AssemblyAngularVelocity = root.CFrame:VectorToWorldSpace(_V3new(rx * 42, ry * 42, rz * 42))
        end
        local distToTarget = (root.Position - target.Position).Magnitude
        if distToTarget <= 8 then trySwing() end
    end)
end

do
    local Pursuit = {
        on = false,
        link = nil,
        humanoid = nil,
        savedAutoRotate = nil,
        swinging = false,
        sweptAt = 0,
        tracks = setmetatable({}, { __mode = "k" }),
    }
    local SWING_RANGE = 8
    local SWING_COOLDOWN = 0.35

    local function guarded(handler)
        return function(...)
            pcall(handler, ...)
        end
    end

    function Pursuit.measure(root, now)
        local track = Pursuit.tracks[root]
        if not track then
            track = { pos = nil, t = 0, vel = Vector3.zero, primed = false }
            Pursuit.tracks[root] = track
        end
        local position = root.Position
        if track.pos then
            local span = now - track.t
            if span > 1 / 240 and span < 0.2 then
                local raw = (position - track.pos) / span
                local bounded = Vector3.new(
                    math.clamp(raw.X, -150, 150),
                    math.clamp(raw.Y, -150, 150),
                    math.clamp(raw.Z, -150, 150)
                )
                if track.primed then
                    track.vel = track.vel:Lerp(bounded, 0.5)
                else
                    track.vel = bounded
                    track.primed = true
                end
            end
        end
        track.pos, track.t = position, now
        return track.vel
    end

    function Pursuit.trustedVelocity(root, now)
        local reported = root.AssemblyLinearVelocity
        local measured = Pursuit.measure(root, now)
        if measured.Magnitude < 0.5 then
            return reported.Magnitude > 400 and Vector3.zero or reported
        end
        local gap = (reported - measured).Magnitude
        if reported.Magnitude > 250 or gap > math.max(80, measured.Magnitude * 1.5) then
            return measured
        end
        return reported
    end

    function Pursuit.forget()
        Pursuit.tracks = setmetatable({}, { __mode = "k" })
    end

    function Pursuit.sweep(now)
        if now - Pursuit.sweptAt < 5 then
            return
        end
        Pursuit.sweptAt = now
        for root in pairs(Pursuit.tracks) do
            if not root.Parent then
                Pursuit.tracks[root] = nil
            end
        end
    end

    function Pursuit.pickTarget(myRoot)
        local bestRoot, bestDistance = nil, math.huge
        for _, player in ipairs(Players:GetPlayers()) do
            local character = player ~= LP and player.Character
            local root = character and character:FindFirstChild("HumanoidRootPart")
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            if root and humanoid and humanoid.Health > 0 then
                local distance = (root.Position - myRoot.Position).Magnitude
                if distance < bestDistance then
                    bestRoot, bestDistance = root, distance
                end
            end
        end
        return bestRoot, bestDistance
    end

    local function looksMelee(tool)
        local name = tool.Name:lower()
        return name:find("bat") or name:find("slap")
    end

    function Pursuit.findWeapon()
        local character = LP.Character
        if not character then
            return nil
        end
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        local backpack = LP:FindFirstChildOfClass("Backpack") or LP:FindFirstChild("Backpack")

        local function equip(tool)
            if humanoid then
                pcall(function()
                    humanoid:EquipTool(tool)
                end)
            end
        end

        for _, name in ipairs(BAT_COUNTER_SLAP_LIST) do
            local tool = character:FindFirstChild(name)
            if tool and tool:IsA("Tool") then
                return tool
            end
        end
        if backpack then
            for _, name in ipairs(BAT_COUNTER_SLAP_LIST) do
                local tool = backpack:FindFirstChild(name)
                if tool and tool:IsA("Tool") then
                    equip(tool)
                    return tool
                end
            end
        end
        for _, child in ipairs(character:GetChildren()) do
            if child:IsA("Tool") and looksMelee(child) then
                return child
            end
        end
        if backpack then
            for _, child in ipairs(backpack:GetChildren()) do
                if child:IsA("Tool") and looksMelee(child) then
                    equip(child)
                    return child
                end
            end
        end
        return nil
    end

    function Pursuit.strike()
        if Pursuit.swinging then
            return
        end
        Pursuit.swinging = true
        pcall(function()
            local character = LP.Character
            if not character then
                return
            end
            local tool = Pursuit.findWeapon()
            if not tool then
                return
            end
            if tool.Parent ~= character then
                local humanoid = character:FindFirstChildOfClass("Humanoid")
                if humanoid then
                    pcall(function()
                        humanoid:EquipTool(tool)
                    end)
                end
            end
            pcall(function()
                tool:Activate()
            end)
        end)
        task.delay(SWING_COOLDOWN, function()
            Pursuit.swinging = false
        end)
    end

    function Pursuit.settle()
        local character = LP.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        local current = Pursuit.humanoid
        if not (current and current.Parent) then
            current = character and character:FindFirstChildOfClass("Humanoid")
        end

        if current then
            if Pursuit.savedAutoRotate == nil then
                current.AutoRotate = true
            else
                current.AutoRotate = Pursuit.savedAutoRotate
            end
            current.PlatformStand = false
            pcall(function()
                current:ChangeState(Enum.HumanoidStateType.GettingUp)
            end)
        end

        if root then
            root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y * 0.3, 0)
            root.AssemblyAngularVelocity = Vector3.zero
        end

        Pursuit.humanoid = nil
        Pursuit.savedAutoRotate = nil
    end

    local function chaseSpeed()
        if laggerToggled or laggerCarryToggled then
            return BAT_AIM_V2_LAGGER_SPEED
        end
        return BAT_AIM_V2_SPEED
    end

    local function planVelocity(humanoid, myPos, targetRoot, targetVel)
        local targetPos = targetRoot.Position
        local lead = targetPos + targetVel * 0.14 + targetRoot.CFrame.LookVector * 0.3 - myPos
        local flat = Vector3.new(lead.X, 0, lead.Z)
        local heading = flat.Magnitude > 0 and flat.Unit or Vector3.zero
        local speed = chaseSpeed()

        local vertical = (targetPos.Y + 3.7 - myPos.Y) * 19.5 + targetVel.Y * 0.8
        if humanoid.FloorMaterial ~= Enum.Material.Air then
            vertical = math.max(vertical, 13)
        end

        return Vector3.new(heading.X * speed, math.clamp(vertical, -70, 110), heading.Z * speed)
    end

    local function faceTarget(root, myPos, targetRoot, targetVel)
        local aim = targetRoot.Position + targetVel * math.clamp(targetVel.Magnitude / 150, 0.05, 0.2)
        if (aim - myPos).Magnitude <= 0.1 then
            return
        end
        local wanted = CFrame.lookAt(myPos, aim)
        local rx, ry, rz = (root.CFrame:Inverse() * wanted):ToEulerAnglesXYZ()
        root.AssemblyAngularVelocity = root.CFrame:VectorToWorldSpace(Vector3.new(
            math.clamp(rx, -2.5, 2.5) * 42,
            math.clamp(ry, -2.5, 2.5) * 42,
            math.clamp(rz, -2.5, 2.5) * 42
        ))
    end

    function Pursuit.frame()
        if not Pursuit.on or not autoBatEnabled then
            return
        end
        local character = LP.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if not root or not humanoid then
            return
        end

        if humanoid ~= Pursuit.humanoid then
            Pursuit.humanoid = humanoid
            Pursuit.savedAutoRotate = humanoid.AutoRotate
        end
        humanoid.AutoRotate = false

        if not character:FindFirstChildOfClass("Tool") then
            local weapon = Pursuit.findWeapon()
            if weapon then
                pcall(function()
                    humanoid:EquipTool(weapon)
                end)
            end
        end

        local targetRoot, distance = Pursuit.pickTarget(root)
        if not targetRoot then
            return
        end

        local now = os.clock()
        Pursuit.sweep(now)

        local targetVel = Pursuit.trustedVelocity(targetRoot, now)
        local myPos = root.Position
        local desired = planVelocity(humanoid, myPos, targetRoot, targetVel)

        root.AssemblyLinearVelocity = root.AssemblyLinearVelocity:Lerp(desired, 0.8)
        local applied = root.AssemblyLinearVelocity
        if math.abs(applied.X) > 350 or math.abs(applied.Z) > 350 then
            root.AssemblyLinearVelocity = desired
        end

        faceTarget(root, myPos, targetRoot, targetVel)

        if distance <= SWING_RANGE then
            Pursuit.strike()
        end
    end

    local function detach()
        if Pursuit.link then
            pcall(function()
                Pursuit.link:Disconnect()
            end)
            Pursuit.link = nil
        end
    end

    _batV2Stop = function()
        local wasOn = Pursuit.on
        Pursuit.on = false
        detach()
        Pursuit.swinging = false
        Pursuit.forget()
        if wasOn then
            Pursuit.settle()
            _unsuppressBodyLock(true)
        end
    end

    _batV2Start = function()
        if Pursuit.on then
            return
        end
        detach()
        _suppressBodyLock()
        Pursuit.on = true
        Pursuit.forget()

        local humanoid = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            Pursuit.humanoid = humanoid
            Pursuit.savedAutoRotate = humanoid.AutoRotate
            humanoid.AutoRotate = false
        end

        Pursuit.link = RunService.RenderStepped:Connect(guarded(Pursuit.frame))
    end
end

function stopAimbotAdapt()
    if _batActiveMode == "V2" then
        _batActiveMode = nil
        _batV2Stop()
        return
    end
    _batActiveMode = nil
    _batV1Stop()
end

function startAimbotAdapt()
    if _batActiveMode then return end
    if BAT_AIMBOT_MODE == "V2" then
        _batActiveMode = "V2"
        _batV2Start()
    else
        _batActiveMode = "V1"
        _batV1Start()
    end
end

function _batSyncModeUI()
    if batModeSelectorRef then batModeSelectorRef.Text = BAT_AIMBOT_MODE end
    local isV2 = BAT_AIMBOT_MODE == "V2"
    if batSpeedRow then batSpeedRow.Visible = not isV2 end
    if batV2SpeedRow then batV2SpeedRow.Visible = isV2 end
    if batV2LaggerRow then batV2LaggerRow.Visible = isV2 end
    if batSpeedBox then batSpeedBox.Text = tostring(BAT_AIMBOT_SPEED) end
    if batV2SpeedBox then batV2SpeedBox.Text = tostring(BAT_AIM_V2_SPEED) end
    if batV2LaggerBox then batV2LaggerBox.Text = tostring(BAT_AIM_V2_LAGGER_SPEED) end
    if mobBatModeLabel and mobBatModeLabel.Parent then
        local text = "BAT " .. BAT_AIMBOT_MODE
        mobBatModeLabel.Text = text
        mobBatModeLabel:SetAttribute("YoutSourceText", text)
    end
end

function setBatAimbotMode(mode)
    mode = (mode == "V2") and "V2" or "V1"
    if mode ~= BAT_AIMBOT_MODE then
        local wasRunning = _batActiveMode ~= nil
        if wasRunning then stopAimbotAdapt() end
        BAT_AIMBOT_MODE = mode
        if wasRunning and autoBatEnabled then startAimbotAdapt() end
    end
    _batSyncModeUI()
end

function disableAutoBat()
    autoBatEnabled = false
    if autoBatSetVisual then autoBatSetVisual(false) end
    if mobSetAutoBat then mobSetAutoBat(false) end
    stopAimbotAdapt()
end

function enableAutoBat()
    if autoLeftEnabled then
        autoLeftEnabled = false
        if autoLeftSetVisual then autoLeftSetVisual(false) end
        stopAutoLeft()
    end
    if autoRightEnabled then
        autoRightEnabled = false
        if autoRightSetVisual then autoRightSetVisual(false) end
        stopAutoRight()
    end
    autoBatEnabled = true
    if autoBatSetVisual then autoBatSetVisual(true) end
    if mobSetAutoBat then mobSetAutoBat(true) end
    startAimbotAdapt()
end

function findBat()
    local char = LP.Character
    if not char then return nil end
    for _, name in ipairs(BAT_COUNTER_SLAP_LIST) do
        local t = char:FindFirstChild(name)
        if t and t:IsA("Tool") then return t end
    end
    local bp = LP:FindFirstChildOfClass("Backpack")
    if bp then
        for _, name in ipairs(BAT_COUNTER_SLAP_LIST) do
            local t = bp:FindFirstChild(name)
            if t and t:IsA("Tool") then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then pcall(function() hum:EquipTool(t) end) end
                return t
            end
        end
    end
    for _, ch in ipairs(char:GetChildren()) do
        if ch:IsA("Tool") and (ch.Name:lower():find("bat") or ch.Name:lower():find("slap")) then return ch end
    end
    return nil
end

function isBatTool(tool)
    if not tool then return false end
    for _, name in ipairs(BAT_COUNTER_SLAP_LIST) do
        if tool.Name == name then return true end
    end
    return tool.Name:lower():find("bat") or tool.Name:lower():find("slap")
end

function findBatForCounter()
    local char = LP.Character
    if not char then return nil end
    local backpack = LP:FindFirstChildOfClass("Backpack")
    for _, name in ipairs(BAT_COUNTER_SLAP_LIST) do
        local tool = char:FindFirstChild(name) or (backpack and backpack:FindFirstChild(name))
        if tool then return tool end
    end
    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Tool") and (child.Name:lower():find("bat") or child.Name:lower():find("slap")) then return child end
    end
    if backpack then
        for _, child in ipairs(backpack:GetChildren()) do
            if child:IsA("Tool") and (child.Name:lower():find("bat") or child.Name:lower():find("slap")) then return child end
        end
    end
    return nil
end

function swingBatForCounter(bat, character)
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

batCounterDebounce = false

function stopBatCounter()
    if Conns.batCounter then
        Conns.batCounter:Disconnect()
        Conns.batCounter = nil
    end
    batCounterDebounce = false
end

function startBatCounter()
    if Conns.batCounter then return end
    Conns.batCounter = RunService.Heartbeat:Connect(function()
        if not batCounterEnabled then return end
        if batCounterDebounce then return end
        local character = LP.Character
        if not character then return end
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if not humanoid then return end
        local state = humanoid:GetState()
        if state == Enum.HumanoidStateType.Physics or state == Enum.HumanoidStateType.Ragdoll or state == Enum.HumanoidStateType.FallingDown then
            batCounterDebounce = true
            _suppressBodyLock()
            task.spawn(function()
                task.wait(0.15)
                local bat = findBatForCounter()
                if bat then swingBatForCounter(bat, character) end
                task.wait(0.3)
                batCounterDebounce = false
                _unsuppressBodyLock(true)
            end)
        end
    end)
end

function findMedusa()
    local c = LP.Character
    if not c then return nil end
    for _, t in ipairs(c:GetChildren()) do
        if t:IsA("Tool") then
            local n = t.Name:lower()
            if n:find("medusa") or n:find("head") or n:find("stone") then return t end
        end
    end
    local bp = LP:FindFirstChild("Backpack")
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

function useMedusaCounter()
    if medusaDebounce then return end
    if _tick() - medusaLastUsed < MEDUSA_COOLDOWN then return end
    local c = LP.Character
    if not c then return end
    medusaDebounce = true
    local med = findMedusa()
    if not med then medusaDebounce = false; return end
    if med.Parent ~= c then
        local hum2 = c:FindFirstChildOfClass("Humanoid")
        if hum2 then hum2:EquipTool(med) end
    end
    pcall(function() med:Activate() end)
    medusaLastUsed = _tick()
    medusaDebounce = false
end

function onAnchorChanged(part)
    return part:GetPropertyChangedSignal("Anchored"):Connect(function()
        if medusaCounterEnabled and part.Anchored and part.Transparency == 1 then useMedusaCounter() end
    end)
end

function setupMedusaCounter(char)
    for _, c in pairs(Conns.anchor) do pcall(function() c:Disconnect() end) end
    Conns.anchor = {}
    if not char or not medusaCounterEnabled then return end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            table.insert(Conns.anchor, onAnchorChanged(part))
        end
    end
    table.insert(Conns.anchor, char.DescendantAdded:Connect(function(part)
        if part:IsA("BasePart") then
            table.insert(Conns.anchor, onAnchorChanged(part))
        end
    end))
end

function stopMedusaCounter()
    for _, c in pairs(Conns.anchor) do pcall(function() c:Disconnect() end) end
    Conns.anchor = {}
end

local DROP_ASCEND_DURATION = 0.2
local DROP_ASCEND_SPEED = 150
local _dropConn = nil

function stopDropBrainrot()
    dropActive = false
    if _dropConn then _dropConn:Disconnect(); _dropConn = nil end
    for _, t in ipairs(dropConnections) do
        if type(t) == "thread" then pcall(task.cancel, t)
        elseif type(t) == "RBXScriptConnection" then pcall(t.Disconnect, t) end
    end
    dropConnections = {}
    local c = LP.Character
    if c then
        local root = c:FindFirstChild("HumanoidRootPart")
        if root then root.AssemblyLinearVelocity = _V3zero end
    end
    if dropBrainrotSetVisual then dropBrainrotSetVisual(false) end
    if mobSetDropBR then mobSetDropBR(false) end
end

function runDropBrainrot()
    if dropActive then return end
    local char = LP.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not root or not hum then return end
    if dropMode == 1 then
        local speedH = 0
        if root then
            local vel = root.AssemblyLinearVelocity
            speedH = _V3new(vel.X, 0, vel.Z).Magnitude
        end
        local cooldown = (speedH > 5) and 0.6 or 0.25
        if _tick() - lastDropTime < cooldown then return end
        lastDropTime = _tick()
        dropActive = true
        if dropBrainrotSetVisual then dropBrainrotSetVisual(true) end
        if mobSetDropBR then mobSetDropBR(true) end
        local wasAutoBat = false
        if autoBatEnabled then
            wasAutoBat = true
            disableAutoBat()
            if autoBatSetVisual then autoBatSetVisual(false) end
            if mobSetAutoBat then mobSetAutoBat(false) end
        end
        local function finishDrop(threadRef)
            if threadRef and dropConnections then
                for i = #dropConnections, 1, -1 do
                    if dropConnections[i] == threadRef then
                        table.remove(dropConnections, i); break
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
                    if r.Position.Y < -100 then r.CFrame = _CFnew(r.Position.X, 5, r.Position.Z) end
                    local rp = RaycastParams.new()
                    rp.FilterDescendantsInstances = {c}
                    rp.FilterType = Enum.RaycastFilterType.Exclude
                    local rr = workspace:Raycast(r.Position, _V3new(0, -2000, 0), rp)
                    if rr then
                        local off = (h and h.HipHeight or 2) + (r.Size.Y / 2)
                        r.CFrame = _CFnew(r.Position.X, rr.Position.Y + off, r.Position.Z)
                    end
                    if h and h.Health > 0 then h:ChangeState(Enum.HumanoidStateType.Running) end
                end
            end
            if wasAutoBat then
                enableAutoBat()
                if autoBatSetVisual then autoBatSetVisual(true) end
                if mobSetAutoBat then mobSetAutoBat(true) end
            end
            if dropBrainrotSetVisual then dropBrainrotSetVisual(false) end
            if mobSetDropBR then mobSetDropBR(false) end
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
        return
    end
    if autoBatEnabled then
        autoBatEnabled = false
        if autoBatSetVisual then autoBatSetVisual(false) end
        if mobSetAutoBat then mobSetAutoBat(false) end
        if stopAimbotAdapt then stopAimbotAdapt() end
    end
    dropActive = true
    if dropBrainrotSetVisual then dropBrainrotSetVisual(true) end
    if mobSetDropBR then mobSetDropBR(false) end
    local t0 = _tick()
    if _dropConn then _dropConn:Disconnect() end
    _dropConn = RunService.Heartbeat:Connect(function()
        local r = char and char:FindFirstChild("HumanoidRootPart")
        if not r then
            if _dropConn then _dropConn:Disconnect(); _dropConn = nil end
            dropActive = false
            if dropBrainrotSetVisual then dropBrainrotSetVisual(false) end
            if mobSetDropBR then mobSetDropBR(false) end
            return
        end
        if _tick() - t0 >= DROP_ASCEND_DURATION then
            if _dropConn then _dropConn:Disconnect(); _dropConn = nil end
            local rp = _RayParams_new()
            rp.FilterDescendantsInstances = {char}
            rp.FilterType = Enum.RaycastFilterType.Exclude
            local rr = workspace:Raycast(r.Position, _V3new(0, -2000, 0), rp)
            if rr then
                local hum2 = char:FindFirstChildOfClass("Humanoid")
                local off = ((hum2 and hum2.HipHeight) or 2) + (r.Size.Y / 2)
                r.CFrame = _CFnew(r.Position.X, rr.Position.Y + off, r.Position.Z)
                r.AssemblyLinearVelocity = _V3zero
            end
            dropActive = false
            if dropBrainrotSetVisual then dropBrainrotSetVisual(false) end
            if mobSetDropBR then mobSetDropBR(false) end
            return
        end
        r.Velocity = _V3new(r.Velocity.X, DROP_ASCEND_SPEED, r.Velocity.Z)
    end)
end

function executeDropWithToggle(setVisual)
    if dropActive then return end
    task.spawn(function()
        if setVisual then setVisual(true) end
        runDropBrainrot()
        while dropActive do task.wait() end
        task.wait(0.1)
        if setVisual then setVisual(false) end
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
    {"DFIntClusterSenderMaxJoinBandwidthBps", "2100000000"},
    {"DFIntClusterSenderMaxUpdateBandwidthBps", "2100000000"},
    {"DFIntServerFramesBetweenJoins", "1"},
    {"DFIntRaknetBandwidthInfluxHundredthsPercentageV2", "10000"},
    {"DFIntConnectionMTUSize", "1400"},
    {"FIntRakNetResendBufferArrayLength", "1024"},
    {"DFIntRakNetNakResendDelayMsMax", "1"},
    {"DFIntWaitOnUpdateNetworkLoopEndedMS", "100"},
    {"DFIntWaitOnRecvFromLoopEndedMS", "100"},
    {"DFIntLargePacketQueueSizeCutoffMB", "1000"},
    {"DFIntSendRakNetStatsInterval", "2147483647"},
    {"DFIntRakNetLoopMs", "1"},
    {"DFIntRakNetSelectTimeoutMs", "1"},
    {"DFIntNetworkClusterPacketCacheNumParallelTasks", "8"},
    {"DFIntReplicationDataCacheNumParallelTasks", "8"},
    {"DFIntMegaReplicatorNumParallelTasks", "16"},
    {"DFIntMaxProcessPacketsStepsPerCyclic", "512"},
    {"DFIntMaxProcessPacketsStepsAccumulated", "0"},
    {"DFIntMaxProcessPacketsJobScaling", "1000"},
    {"DFIntClientPacketMaxFrameMicroseconds", "200000"},
    {"DFIntClientPacketExcessMicroseconds", "10000"},
    {"DFIntClientPacketMinMicroseconds", "1"},
    {"DFIntClientPacketMaxDelayMs", "1"},
    {"DFIntMaxWaitTimeBeforeForcePacketProcessMS", "1"},
    {"DFIntMaxFrameBufferSize", "4"},
    {"DFIntBufferCompressionThreshold", "100"},
    {"DFIntOverrideISRReplicatorStepBandwidthBytes", "131072"},
    {"DFIntTaskSchedulerJobInitThreads", "8"},
    {"DFIntTaskSchedulerJobInGameThreads", "8"},
    {"FIntTaskSchedulerAutoThreadLimit", "16"},
    {"FIntTaskSchedulerAsyncTasksMinimumThreadCount", "4"},
    {"DFIntRuntimeConcurrency", "16"},
    {"FIntSimWorldTaskQueueParallelTasks", "20"},
    {"DFIntHttpBatchLimit", "256"},
    {"FIntHttpBatchLimit", "256"},
    {"DFIntHttpCurlConnectionCacheSize", "512"},
    {"FIntDefaultMeshCacheSizeMB", "512"},
    {"DFIntMemCacheMaxCapacityMB", "256"},
    {"DFIntNumAssetsMaxToPreload", "1"},
    {"DFFlagEnableSoundPreloading", "false"},
    {"FFlagSlimContentProvider", "true"},
    {"DFFlagDebugSkipMeshVoxelizer", "true"},
    {"DFFlagTextureQualityOverrideEnabled", "true"},
    {"DFIntTextureQualityOverride", "0"},
    {"FIntDebugTextureManagerSkipMips", "7"},
    {"DFIntDebugLimitMinTextureResolutionWhenSkipMips", "8"},
    {"FFlagTM2SkipMipsForUnstreamable2", "true"},
    {"DFFlagDoNotSkipMipsBasedOnSystemMemoryPS", "true"},
    {"FFlagRenderUseTextureManager224", "false"},
    {"DFIntDebugFRMQualityLevelOverride", "1"},
    {"DFFlagDebugPauseVoxelizer", "true"},
    {"FFlagFastGPULightCulling3", "true"},
    {"FIntRenderLocalLightFadeInMs", "0"},
    {"FIntRenderLocalLightUpdatesMax", "1"},
    {"FIntRenderShadowmapBias", "0"},
    {"FIntSSAOMipLevels", "0"},
    {"FIntDebugForceMSAASamples", "1"},
    {"FIntDebugFRMOptionalMSAALevelOverride", "0"},
    {"FIntRobloxGuiBlurIntensity", "0"},
    {"FIntFRMMinGrassDistance", "0"},
    {"FIntFRMMaxGrassDistance", "0"},
    {"DFFlagCoreScriptTelemetry2", "false"},
    {"DFFlagBrowserTrackerIdTelemetryEnabled", "false"},
    {"FFlagPerfDataOnTelemetryV2", "false"},
    {"FFlagSendRenderFidelityTelemetry2", "false"},
    {"FFlagEnableTelemetryServiceMemoryCPUInfo", "false"},
    {"DFIntTelemetryProfilerHundredthsPercentage", "0"},
    {"FIntTelemetryProfilerFrequency", "0"},
    {"FIntPerformanceTelemetryQueueProcessLimit", "0"},
    {"DFIntContentProviderPreloadHangTelemetryHundredthsPercentage", "0"},
}

local function _alApplyLowFlags()
    local env = (getgenv and getgenv()) or _G
    local setter = rawget(env, "setfflag") or rawget(_G, "set_fflag")
    local getter = rawget(env, "getfflag") or rawget(_G, "get_fflag")
    if type(setter) ~= "function" then return end
    for _, flag in ipairs(AL_LOW_FLAGS) do
        local canSet = true
        if type(getter) == "function" then
            local ok, current = pcall(getter, flag[1])
            canSet = ok and current ~= nil
        end
        if canSet then pcall(setter, flag[1], tostring(flag[2])) end
    end
end

local function _alSaveLighting()
    if _alLightOrig then return end
    _alLightOrig = {
        Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime,
        OutdoorAmbient = Lighting.OutdoorAmbient, Ambient = Lighting.Ambient,
        GlobalShadows = Lighting.GlobalShadows,
        EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
        EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
        FogStart = Lighting.FogStart, FogEnd = Lighting.FogEnd,
    }
end

local function _alApplyLowPermanentSettings()
    pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
    pcall(function()
        UserSettings():GetService("UserGameSettings").SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1
    end)
    pcall(function()
        Lighting.GlobalShadows = false
        Lighting.EnvironmentDiffuseScale = 0
        Lighting.EnvironmentSpecularScale = 0
        Lighting.FogStart = 0
        Lighting.FogEnd = 1e10
    end)
    pcall(function()
        local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
        if atmosphere then
            atmosphere.Density = 0; atmosphere.Glare = 0; atmosphere.Haze = 0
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
            if clouds then clouds.Enabled = false end
        end
    end)
end

local function _alChange(object, property, value)
    pcall(function()
        local original = object[property]
        if original == value then return end
        object[property] = value
        local bucket = _alSaved[object]
        if not bucket then bucket = {}; _alSaved[object] = bucket end
        if not bucket[property] then bucket[property] = { value = original } end
    end)
end

local function _alIsProtectedVisual(object)
    local char = LP.Character
    if char and (object == char or object:IsDescendantOf(char)) then return true end
    local parent = object
    while parent and parent ~= workspace do
        if parent:IsA("LayerCollector") or parent:IsA("GuiObject") or parent:IsA("GuiBase2d") then
            return true
        end
        local name = parent.Name or ""
        if name:match("^Crystal") or name:match("^Eclipse") or name:match("^ESP_")
            or name:match("^Yout") then
            return true
        end
        parent = parent.Parent
    end
    return false
end

function applyAntiLagDerender(obj)
    pcall(function()
        if not _alRunning then return end
        if _alIsProtectedVisual(obj) then return end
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
            pcall(function() obj:Clear() end)
        elseif obj:IsA("Trail") then
            _alChange(obj, "Enabled", false)
            pcall(function() obj:Clear() end)
        elseif obj:IsA("Beam") or obj:IsA("Fire") or obj:IsA("Smoke")
            or obj:IsA("Sparkles") or obj:IsA("Light") or obj:IsA("PostEffect")
            or obj:IsA("Clouds") then
            _alChange(obj, "Enabled", false)
        elseif obj:IsA("Atmosphere") then
            _alChange(obj, "Density", 0)
            _alChange(obj, "Haze", 0)
            _alChange(obj, "Glare", 0)
        elseif obj:IsA("Sky") then
            for _, face in ipairs({"SkyboxBk","SkyboxDn","SkyboxFt","SkyboxLf","SkyboxRt","SkyboxUp","SunTextureId","MoonTextureId"}) do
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
                            if not _alRunning or _alGeneration ~= token then return end
                            task.defer(function()
                                if _alRunning and _alGeneration == token then
                                    pcall(function() track:Stop(0) end)
                                end
                            end)
                        end)
                    end)
                    if ok then table.insert(_alConns, conn) end
                    pcall(function()
                        for _, track in ipairs(obj:GetPlayingAnimationTracks()) do
                            if track.IsPlaying then
                                _alStoppedTracks[track] = {
                                    animator = obj,
                                    time = track.TimePosition,
                                    speed = track.Speed,
                                }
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
    if _alRunning then return end
    _alRunning = true
    antiLagEnabled = true
    _alGeneration = _alGeneration + 1
    local token = _alGeneration
    _alSaveLighting()
    _alApplyLowFlags()
    _alApplyLowPermanentSettings()
    for _, delaySeconds in ipairs({2, 6, 12, 20}) do
        task.delay(delaySeconds, function()
            if _alRunning and _alGeneration == token then _alApplyLowFlags() end
        end)
    end
    pcall(function() game:GetService("ReplicatedFirst"):RemoveDefaultLoadingScreen() end)
    table.insert(_alConns, workspace.DescendantAdded:Connect(function(obj)
        task.defer(function()
            if _alRunning and _alGeneration == token then pcall(applyAntiLagDerender, obj) end
        end)
    end))
    table.insert(_alConns, Lighting.DescendantAdded:Connect(function(obj)
        task.defer(function()
            if _alRunning and _alGeneration == token then pcall(applyAntiLagDerender, obj) end
        end)
    end))
    local function walkBatched(roots, apply, shouldContinue)
        task.spawn(function()
            local pending = {}
            for _, root in ipairs(roots) do
                if root then
                    local ok, children = pcall(function() return root:GetChildren() end)
                    if ok then for _, c in ipairs(children) do table.insert(pending, c) end end
                end
            end
            while #pending > 0 and _alRunning and _alGeneration == token and shouldContinue() do
                local deadline = os.clock() + 0.0008
                while #pending > 0 and os.clock() < deadline do
                    local obj = table.remove(pending)
                    pcall(apply, obj)
                    local ok, children = pcall(function() return obj:GetChildren() end)
                    if ok then for _, c in ipairs(children) do table.insert(pending, c) end end
                end
                RunService.Heartbeat:Wait()
            end
        end)
    end
    walkBatched({workspace, Lighting}, applyAntiLagDerender, function()
        return _alRunning and _alGeneration == token
    end)
end

function disableAntiLag()
    if not _alRunning then antiLagEnabled = false; return end
    _alRunning = false
    antiLagEnabled = false
    _alGeneration = _alGeneration + 1
    if _alScanCancel then pcall(_alScanCancel); _alScanCancel = nil end
    for _, conn in ipairs(_alConns) do pcall(function() conn:Disconnect() end) end
    _alConns = {}
    for object, properties in pairs(_alSaved) do
        for property, original in pairs(properties) do
            pcall(function() object[property] = original.value end)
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
    end
end

function applyStretchFOV(val)
    local cam = workspace.CurrentCamera
    if cam then pcall(function() cam.FieldOfView = val end) end
end

function enableStretch()
    if stretchConn then return end
    stretchEnabled = true
    local cam = workspace.CurrentCamera
    if not cam then return end
    origFOV = cam.FieldOfView or 70
    applyStretchFOV(stretchFOV)
    stretchConn = RunService.RenderStepped:Connect(function()
        if not stretchEnabled then
            stretchConn:Disconnect()
            stretchConn = nil
            return
        end
        local c = workspace.CurrentCamera
        if c then c.CFrame = c.CFrame * _CFnew(0,0,0,1,0,0,0,0.7,0,0,0,1) end
    end)
    if stretchFovConn then stretchFovConn:Disconnect() end
    stretchFovConn = RunService.RenderStepped:Connect(function()
        if stretchEnabled then applyStretchFOV(stretchFOV)
        else stretchFovConn:Disconnect(); stretchFovConn = nil end
    end)
end

function disableStretch()
    stretchEnabled = false
    if stretchConn then stretchConn:Disconnect(); stretchConn = nil end
    if stretchFovConn then stretchFovConn:Disconnect(); stretchFovConn = nil end
    local cam = workspace.CurrentCamera
    if cam then pcall(function() cam.FieldOfView = origFOV or 70 end) end
end

local function saveLightingState()
    if _originalLighting then return end
    _originalLighting = {
        Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime,
        OutdoorAmbient = Lighting.OutdoorAmbient, GlobalShadows = Lighting.GlobalShadows,
        FogEnd = Lighting.FogEnd, FogStart = Lighting.FogStart,
        FogColor = Lighting.FogColor, Ambient = Lighting.Ambient,
        ColorCorrection = nil, Bloom = nil,
    }
    for _, e in ipairs(Lighting:GetChildren()) do
        if e:IsA("ColorCorrectionEffect") then
            _originalLighting.ColorCorrection = { Enabled = e.Enabled, Brightness = e.Brightness, Contrast = e.Contrast, Saturation = e.Saturation, TintColor = e.TintColor }
        elseif e:IsA("BloomEffect") then
            _originalLighting.Bloom = { Enabled = e.Enabled, Intensity = e.Intensity, Size = e.Size, Threshold = e.Threshold }
        end
    end
end

local function restoreLightingState()
    if not _originalLighting then return end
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
            cc.Enabled = old.ColorCorrection.Enabled; cc.Brightness = old.ColorCorrection.Brightness
            cc.Contrast = old.ColorCorrection.Contrast; cc.Saturation = old.ColorCorrection.Saturation
            cc.TintColor = old.ColorCorrection.TintColor
        end
    end
    if old.Bloom then
        local bloom = Lighting:FindFirstChildOfClass("BloomEffect")
        if bloom then
            bloom.Enabled = old.Bloom.Enabled; bloom.Intensity = old.Bloom.Intensity
            bloom.Size = old.Bloom.Size; bloom.Threshold = old.Bloom.Threshold
        end
    end
end

SKY_PRESETS_LIST = {"Off","Night","Aurora","Sunset","Galaxy","Cyber","Sakura","Pink Night","Blood Moon","Emerald Dawn","Volcanic","Arctic","Midnight Ocean","Vaporwave","Toxic","Solar Eclipse","Hellscape","Heaven","Storm","Sunrise","Deep Space","Lavender Dream","Inferno","Mint Sky"}

SKY_PRESETS = {
    ["Off"]={kind="off"},
    ["Night"]={clock=22,brightness=2,ambient={110,100,130},outAmb={120,110,140},sky={stars=4000,moon=18,sun=0,moonTex=true},atm={dens=0.45,color={120,60,180},decay={60,20,100},glare=0.5,haze=1.2}},
    ["Aurora"]={clock=14,brightness=3,ambient={150,120,150},outAmb={160,130,150},atm={dens=0.55,color={255,80,200},decay={255,20,150},glare=2.5,haze=3},clouds={cover=0.7,dens=0.7,color={255,240,250}}},
    ["Sunset"]={clock=17.2,brightness=2.5,ambient={170,120,100},outAmb={180,130,110},sky={stars=0,sun=25,moon=0},atm={dens=0.5,color={255,130,60},decay={255,80,30},glare=2,haze=2.5},clouds={cover=0.55,dens=0.55,color={255,200,140}}},
    ["Galaxy"]={clock=0,brightness=1.5,ambient={70,60,100},outAmb={80,70,110},sky={stars=10000,moon=30,sun=0},atm={dens=0.15,color={40,20,80},decay={20,10,50},glare=0.3,haze=0.5}},
    ["Cyber"]={clock=21,brightness=2.2,ambient={90,130,170},outAmb={100,140,180},sky={stars=2000,moon=12},atm={dens=0.4,color={0,200,255},decay={150,0,255},glare=2,haze=2},clouds={cover=0.4,dens=0.6,color={100,200,255}}},
    ["Sakura"]={clock=11,brightness=3.5,ambient={170,150,160},outAmb={180,160,170},sky={sun=8},atm={dens=0.3,color={255,200,220},decay={255,170,200},glare=1,haze=1.5},clouds={cover=0.6,dens=0.4,color={255,250,252}}},
    ["Pink Night"]={clock=23,brightness=2.2,ambient={120,60,110},outAmb={140,70,120},sky={stars=5000,moon=22,sun=0,moonTex=true},atm={dens=0.5,color={255,80,180},decay={140,30,100},glare=0.7,haze=1.4},clouds={cover=0.3,dens=0.5,color={180,90,150}}},
    ["Blood Moon"]={clock=22.5,brightness=1.6,ambient={130,40,40},outAmb={150,50,50},sky={stars=1500,moon=28,sun=0,moonTex=true},atm={dens=0.6,color={220,30,30},decay={120,10,10},glare=1.4,haze=2},clouds={cover=0.5,dens=0.7,color={120,30,30}}},
    ["Emerald Dawn"]={clock=6.5,brightness=2.8,ambient={130,170,140},outAmb={140,180,150},sky={sun=18,moon=0,stars=0},atm={dens=0.4,color={80,200,140},decay={40,150,90},glare=1.8,haze=2.2},clouds={cover=0.5,dens=0.5,color={200,255,220}}},
    ["Volcanic"]={clock=19,brightness=2,ambient={180,80,40},outAmb={200,90,50},sky={stars=200,sun=12,moon=0},atm={dens=0.75,color={255,60,0},decay={180,20,0},glare=3,haze=3.5},clouds={cover=0.8,dens=0.9,color={120,40,20}}},
    ["Arctic"]={clock=9,brightness=3.2,ambient={200,220,235},outAmb={210,230,245},sky={sun=10,stars=0,moon=0},atm={dens=0.3,color={180,220,255},decay={140,200,240},glare=1.5,haze=1.8},clouds={cover=0.7,dens=0.6,color={250,253,255}}},
    ["Midnight Ocean"]={clock=1.5,brightness=1.7,ambient={60,90,130},outAmb={70,100,140},sky={stars=6000,moon=24,sun=0,moonTex=true},atm={dens=0.5,color={20,60,140},decay={10,30,90},glare=0.6,haze=1.5}},
    ["Vaporwave"]={clock=19.5,brightness=2.4,ambient={180,120,200},outAmb={190,130,210},sky={stars=1000,moon=14},atm={dens=0.45,color={255,100,220},decay={120,60,255},glare=2.2,haze=2.4},clouds={cover=0.55,dens=0.55,color={200,150,255}}},
    ["Toxic"]={clock=13,brightness=2.5,ambient={140,180,80},outAmb={150,190,90},atm={dens=0.55,color={100,220,40},decay={60,150,20},glare=1.8,haze=2.6},clouds={cover=0.65,dens=0.7,color={180,255,120}}},
    ["Solar Eclipse"]={clock=12,brightness=0.9,ambient={50,40,60},outAmb={60,50,70},sky={stars=3500,sun=22,moon=0},atm={dens=0.5,color={255,140,40},decay={30,20,40},glare=2.8,haze=1.8}},
    ["Hellscape"]={clock=18,brightness=1.8,ambient={200,60,30},outAmb={220,70,40},sky={stars=100,sun=30,moon=0},atm={dens=0.85,color={255,30,0},decay={120,0,0},glare=3.5,haze=4},clouds={cover=0.95,dens=0.95,color={80,20,10}}},
    ["Heaven"]={clock=12,brightness=4,ambient={240,235,210},outAmb={250,245,220},sky={sun=16,moon=0,stars=0},atm={dens=0.25,color={255,250,220},decay={255,240,200},glare=3,haze=1.5},clouds={cover=0.85,dens=0.5,color={255,255,255}}},
    ["Storm"]={clock=15,brightness=1.4,ambient={90,90,110},outAmb={100,100,120},sky={stars=0,sun=6,moon=0},atm={dens=0.65,color={80,90,120},decay={40,50,80},glare=0.5,haze=3},clouds={cover=0.95,dens=0.95,color={60,65,80}}},
    ["Sunrise"]={clock=6.2,brightness=2.8,ambient={220,180,130},outAmb={230,190,140},sky={sun=22,stars=0,moon=0},atm={dens=0.45,color={255,180,100},decay={255,140,80},glare=2.4,haze=2.2},clouds={cover=0.4,dens=0.4,color={255,220,180}}},
    ["Deep Space"]={clock=0,brightness=1,ambient={30,25,50},outAmb={40,35,60},sky={stars=15000,moon=0,sun=0},atm={dens=0.08,color={15,5,40},decay={5,0,20},glare=0.2,haze=0.3}},
    ["Lavender Dream"]={clock=18.5,brightness=2.6,ambient={180,160,220},outAmb={190,170,230},sky={stars=800,moon=16,sun=0},atm={dens=0.4,color={200,160,255},decay={160,120,220},glare=1.4,haze=1.8},clouds={cover=0.55,dens=0.5,color={220,200,255}}},
    ["Inferno"]={clock=17.5,brightness=2.2,ambient={220,100,40},outAmb={235,110,50},sky={sun=26,moon=0,stars=0},atm={dens=0.6,color={255,90,20},decay={200,40,0},glare=3,haze=3.2},clouds={cover=0.7,dens=0.7,color={200,80,40}}},
    ["Mint Sky"]={clock=10,brightness=3.2,ambient={180,230,210},outAmb={190,240,220},sky={sun=10},atm={dens=0.32,color={150,255,210},decay={100,220,180},glare=1.6,haze=1.6},clouds={cover=0.55,dens=0.45,color={240,255,250}}},
}

local function _vC3(t) return Color3.fromRGB(t[1], t[2], t[3]) end

function _v4mpClearSky()
    for _, child in ipairs(Lighting:GetChildren()) do
        if child:GetAttribute("_AdaptDuelsSky") then
            pcall(function() child:Destroy() end)
        end
    end
    local terrain = workspace:FindFirstChildOfClass("Terrain")
    if terrain then
        for _, child in ipairs(terrain:GetChildren()) do
            if child:GetAttribute("_AdaptDuelsSky") then
                pcall(function() child:Destroy() end)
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
        Lighting.OutdoorAmbient = Color3.fromRGB(127,127,127)
        Lighting.Ambient = Color3.fromRGB(127,127,127)
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = true
        skyTheme = "Off"
        return
    end
    Lighting.FogStart = 0
    Lighting.FogEnd = 100000
    Lighting.FogColor = Color3.fromRGB(200,200,200)
    Lighting.ColorShift_Top = Color3.fromRGB(0,0,0)
    Lighting.ColorShift_Bottom = Color3.fromRGB(0,0,0)
    Lighting.GlobalShadows = true
    Lighting.ClockTime = preset.clock or 14
    Lighting.Brightness = preset.brightness or 2
    if preset.outAmb then Lighting.OutdoorAmbient = _vC3(preset.outAmb) end
    if preset.ambient then Lighting.Ambient = _vC3(preset.ambient) end
    if preset.sky then
        local skyInst = Instance.new("Sky")
        skyInst:SetAttribute("_AdaptDuelsSky", true)
        if preset.sky.stars then skyInst.StarCount = preset.sky.stars end
        if preset.sky.moon then skyInst.MoonAngularSize = preset.sky.moon end
        if preset.sky.sun then skyInst.SunAngularSize = preset.sky.sun end
        if preset.sky.moonTex then skyInst.MoonTextureId = "rbxasset://sky/moon.jpg" end
        skyInst.Parent = Lighting
    end
    if preset.atm then
        local atm = Instance.new("Atmosphere")
        atm:SetAttribute("_AdaptDuelsSky", true)
        atm.Density = preset.atm.dens or 0.3
        atm.Color = _vC3(preset.atm.color)
        atm.Decay = _vC3(preset.atm.decay)
        atm.Glare = preset.atm.glare or 1
        atm.Haze = preset.atm.haze or 1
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
    if vividGraphicsEnabled and #_vividEffects > 0 then return end
    vividGraphicsEnabled = true
    for _, eff in ipairs(_vividEffects) do pcall(function() eff:Destroy() end) end
    _vividEffects = {}
    local color = Instance.new("ColorCorrectionEffect")
    color.Parent = Lighting
    color.Saturation = 0.6; color.Contrast = 0.4; color.Brightness = 0.05
    color.TintColor = Color3.fromRGB(218, 218, 218)
    table.insert(_vividEffects, color)
    local bloom = Instance.new("BloomEffect")
    bloom.Parent = Lighting
    bloom.Intensity = 0.8; bloom.Size = 24; bloom.Threshold = 1
    table.insert(_vividEffects, bloom)
    local atmosphere = Instance.new("Atmosphere")
    atmosphere.Parent = Lighting
    atmosphere.Density = 0.3; atmosphere.Offset = 0.25
    atmosphere.Color = Color3.fromRGB(203, 203, 203)
    atmosphere.Decay = Color3.fromRGB(106, 112, 125)
    atmosphere.Glare = 0.2; atmosphere.Haze = 1
    table.insert(_vividEffects, atmosphere)
    local sun = Instance.new("SunRaysEffect")
    sun.Parent = Lighting
    sun.Intensity = 0.2; sun.Spread = 0.8
    table.insert(_vividEffects, sun)
    local dof = Instance.new("DepthOfFieldEffect")
    dof.Parent = Lighting
    dof.FocusDistance = 25; dof.InFocusRadius = 10
    dof.NearIntensity = 0.2; dof.FarIntensity = 0.4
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
    for _, eff in ipairs(_vividEffects) do pcall(function() eff:Destroy() end) end
    _vividEffects = {}
end

function toggleVividGraphics(on)
    if on then enableVividGraphics() else disableVividGraphics() end
    saveAllSettings(true)
end

function applyHideButtons(state)
    hideButtonsEnabled = state
    if MobilePanel then
        for _, child in ipairs(MobilePanel:GetChildren()) do
            if child:IsA("TextButton") then child.Visible = not state end
        end
    end
    if instaResetFloatingButton then
        local frame = instaResetFloatingButton:FindFirstChild("Frame")
        if frame then frame.Visible = not state end
    end
end

function toggleHideButtons(on)
    applyHideButtons(on)
    if setHideButtonsVisual then setHideButtonsVisual(on) end
    saveAllSettings(true)
end

function paintFloatingBtn(btnFrame, active)
    if not btnFrame then return end
    local theme = selectedColor or Color3.fromRGB(91, 91, 91)
    local black, white = Color3.new(0,0,0), Color3.new(1,1,1)
    local bg = btnFrame:FindFirstChild("BtnGrad")
    local label = btnFrame:FindFirstChild("TextLabel")
    local stroke = btnFrame:FindFirstChildOfClass("UIStroke")
    if active then
        btnFrame.BackgroundColor3 = theme:Lerp(black, 0.30)
        if bg then
            bg.Enabled = true
            setAnimatedActiveShine(bg, true, 45)
            bg.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0.00, theme:Lerp(black, 0.55)),
                ColorSequenceKeypoint.new(0.38, theme:Lerp(black, 0.12)),
                ColorSequenceKeypoint.new(0.48, white),
                ColorSequenceKeypoint.new(0.52, white),
                ColorSequenceKeypoint.new(0.56, theme:Lerp(white, 0.55)),
                ColorSequenceKeypoint.new(0.68, theme:Lerp(black, 0.22)),
                ColorSequenceKeypoint.new(1.00, theme:Lerp(black, 0.70)),
            })
            bg.Rotation = 45
        end
        if label then label.TextColor3 = white end
        if stroke then
            stroke.Color = theme:Lerp(white, 0.48)
            stroke.Thickness = 1.2
            stroke.Transparency = 0.08
        end
    else
        btnFrame.BackgroundColor3 = theme:Lerp(black, 0.72)
        if bg then
            setAnimatedActiveShine(bg, false)
            bg.Enabled = true
            bg.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0.00, theme:Lerp(black, 0.55)),
                ColorSequenceKeypoint.new(0.52, theme:Lerp(black, 0.73)),
                ColorSequenceKeypoint.new(1.00, theme:Lerp(black, 0.86)),
            })
            bg.Rotation = 90
            bg.Offset = Vector2.new(0, 0)
        end
        if label then label.TextColor3 = Color3.fromRGB(230, 230, 230) end
        if stroke then
            stroke.Color = theme:Lerp(black, 0.24)
            stroke.Thickness = 1
            stroke.Transparency = 0.12
        end
    end
end

function applyFloatingButtonScale()
    for _, uiScale in ipairs(_floatingUIScales) do
        if uiScale and uiScale.Parent then uiScale.Scale = floatingButtonScale end
    end
end

local function drag(f, dragZoneHeight, moveTarget)
    local target = moveTarget or f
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
        if wasDragging then task.defer(function() pcall(saveAllSettings) end) end
    end
    f.InputBegan:Connect(function(i)
        if uiLocked then return end
        if _isDraggingButton then return end
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            local framePos = f.AbsolutePosition
            if i.Position.Y > framePos.Y + zone then return end
            dn = true; ds = i.Position; sp = target.Position
            if endConn then endConn:Disconnect() end
            endConn = i.Changed:Connect(function()
                if i.UserInputState == Enum.UserInputState.End then stopDrag() end
            end)
        end
    end)
    f.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then stopDrag() end
    end)
    UIS.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then stopDrag() end
    end)
    f.InputChanged:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then di = i end
    end)
    UIS.InputChanged:Connect(function(i)
        if i == di and dn then
            if uiLocked then stopDrag(); return end
            if _isDraggingButton then return end
            if not ds or not sp then return end
            local nX = sp.X.Offset + (i.Position.X - ds.X)
            local nY = sp.Y.Offset + (i.Position.Y - ds.Y)
            target.Position = UDim2.new(sp.X.Scale, nX, sp.Y.Scale, nY)
        end
    end)
end

_G.__YoutSpeedEngine = _G.__YoutSpeedEngine or { started = false, conn = nil }
_G.__YoutSpeedEngine.signal = nil
do
    local _ok, _sig = pcall(function() return RunService.PreSimulation end)
    _G.__YoutSpeedEngine.signal = (_ok and _sig) or RunService.Heartbeat
end

local function _spd_isRagdollState(hum)
    if not hum then return true end
    local st = hum:GetState()
    return hum.PlatformStand or st == Enum.HumanoidStateType.Physics
        or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown
end

local function _spd_shouldUseStealSpeed(isStealing)
    -- Carry Speed is manual only; Auto Steal never switches the speed mode.
    return speedMode == true
end

local function _spd_getSelectedBoostSpeed()
    if laggerToggled or laggerCarryToggled then return LAGGER_SPEED end
    return NS
end

local function _spd_getSelectedStealSpeed()
    if laggerCarryToggled then return LAGGER_CARRY_SPEED end
    if laggerToggled then return LAGGER_SPEED end
    return CS
end

local function _spd_getTargetSpeed(isStealing)
    -- Keep the two Lagger profiles independent; otherwise follow the manual
    -- Normal/Carry selection only. Auto Steal does not change movement mode.
    if laggerCarryToggled then return LAGGER_CARRY_SPEED end
    if laggerToggled then return LAGGER_SPEED end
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
    if _G.__YoutSpeedEngine.conn then
        _G.__YoutSpeedEngine.conn:Disconnect()
        _G.__YoutSpeedEngine.conn = nil
    end
    _spd_resetMovement()
end

local function _spd_start()
    _spd_stop()
    _G.__YoutSpeedEngine.started = true
    _G.__YoutSpeedEngine.acc = 0
    _G.__YoutSpeedEngine.conn = _G.__YoutSpeedEngine.signal:Connect(function(dt)
        _G.__YoutSpeedEngine.acc = (_G.__YoutSpeedEngine.acc or 0) + (dt or 0)
        if _G.__YoutSpeedEngine.acc < 0.016 then return end
        _G.__YoutSpeedEngine.acc = 0
        local character = LP.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if not humanoid or not root or humanoid.Health <= 0 then return end
        if autoBatEnabled or autoLeftEnabled or autoRightEnabled or dropActive or _G.IsDropping then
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
    if not hum or not root or hum.Health <= 0 or _spd_isRagdollState(hum) then return end
    local direction = hum.MoveDirection.Magnitude > 0.05 and hum.MoveDirection or nil
    _applyVelocitySpeed(direction, _spd_getTargetSpeed(LP:GetAttribute("Stealing") == true), root)
end

local function _spd_refresh() _spd_start() end

_G.__YoutRefreshSpeedEngine = _spd_refresh
_G.__YoutStopSpeedEngine = _spd_stop
_G.__YoutApplySpeedNow = _spd_applyNow

pcall(_spd_start)

LP.CharacterAdded:Connect(function(character)
    task.wait(0.5)
    _spd_resetMovement()
    local root = character:WaitForChild("HumanoidRootPart", 5)
    if root then _setupVelChecked(character); _hookVelHRP(root) end
    _spd_start()
end)
LP.CharacterRemoving:Connect(function()
    _spd_stop()
    _s2VelState.root = nil
end)

function setupMovementAndIndicators(char)
    if steppedConn then steppedConn:Disconnect(); steppedConn = nil end
    if movementLoop then movementLoop:Disconnect(); movementLoop = nil end
    local ccAcc = 0
    steppedConn = RunService.Heartbeat:Connect(function(dt)
        ccAcc = ccAcc + dt
        if ccAcc < 0.05 then return end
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
                        if part:IsA("BasePart") and part.CanCollide then part.CanCollide = false end
                    end
                end
            end
        end
    end)
    movementLoop = RunService.RenderStepped:Connect(function()
        local char2 = LP.Character
        if not char2 then return end
        local hum = char2:FindFirstChildOfClass("Humanoid")
        local hrp = char2:FindFirstChild("HumanoidRootPart")
        if not hum or not hrp then return end
        if not autoBatEnabled and not autoLeftEnabled and not autoRightEnabled then
            if _isRagdollState(hum) then
                lastMoveDir = _V3zero
            else
                local md = hum.MoveDirection
                if md.Magnitude > 0 then lastMoveDir = md end
            end
        end
        if speedLabel then
            local displaySpeed = _spd_getTargetSpeed(LP:GetAttribute("Stealing") == true)
            speedLabel.Text = string.format("SPEED: %.1f", displaySpeed)
        end
    end)
    setupSpeedIndicator(char)
    startEnemySpeed()
end

function toggleLockUI(state)
    if state == nil then uiLocked = not uiLocked else uiLocked = state end
    if setLockUIVisual then setLockUIVisual(uiLocked) end
    if setLockUISettingsVisual then setLockUISettingsVisual(uiLocked) end
end

function disableAllAimbots()
    if autoBatEnabled then
        disableAutoBat()
        if autoBatSetVisual then autoBatSetVisual(false) end
        if mobSetAutoBat then mobSetAutoBat(false) end
    end
end

function stopAllBackgroundTasks()
    if movementLoop then movementLoop:Disconnect(); movementLoop = nil end
    if steppedConn then steppedConn:Disconnect(); steppedConn = nil end
    stopEnemySpeed()
    if stretchEnabled then disableStretch() end
    if stretchConn then stretchConn:Disconnect(); stretchConn = nil end
    if stretchFovConn then stretchFovConn:Disconnect(); stretchFovConn = nil end
    if AntiRagdollV2.Enabled then stopAntiRagdollV2() end
    if antiDieEnabled then AntiDieModule.stop() end
    if antiBatEnabled then stopAntiBat() end
    if antiFlingEnabled then stopAntiFling() end
    stopBatCounter()
    stopMedusaCounter()
    stopAutoSteal()
    disableAutoBat()
    stopAutoLeft()
    stopAutoRight()
    if unwalkEnabled then stopUnwalk() end
    if antiLagEnabled then disableAntiLag() end
    if espEnabled then toggleESP(false) end
    if espLineEnabled then stopESPLine() end
    if dropActive then stopDropBrainrot() end
    if bodyLockEnabled then stopBodyLock() end
    _blSuppressCount = 0
    _blWasEnabled = false
    if _blRestoreTimer then pcall(task.cancel, _blRestoreTimer); _blRestoreTimer = nil end
    if _bodyLockConn then _bodyLockConn:Disconnect(); _bodyLockConn = nil end
    for _, t in ipairs(dropConnections) do
        if type(t) == "thread" then pcall(task.cancel, t)
        elseif type(t) == "RBXScriptConnection" then pcall(t.Disconnect, t) end
    end
    dropConnections = {}
    dropActive = false
    alPhase = 1
    arPhase = 1
    lastDropTime = 0
    medusaDebounce = false
    medusaLastUsed = 0
    if _G.__YoutStopSpeedEngine then pcall(_G.__YoutStopSpeedEngine) end
end

local _youtSaveState = {lastAt = 0, queued = false, writing = false, revision = 0}
local function resolveYoutFileApi()
    local env = _G
    pcall(function()
        if type(getgenv) == "function" then
            local candidate = getgenv()
            if type(candidate) == "table" then env = candidate end
        end
    end)
    local synEnv = type(syn) == "table" and syn or nil
    local readCandidates = {readfile, synEnv and synEnv.readfile, env and env.readfile}
    local writeCandidates = {writefile, synEnv and synEnv.writefile, env and env.writefile}
    local readFn, writeFn
    for _, fn in pairs(readCandidates) do
        if type(fn) == "function" then readFn = fn; break end
    end
    for _, fn in pairs(writeCandidates) do
        if type(fn) == "function" then writeFn = fn; break end
    end
    return readFn, writeFn
end

local function youtFileExists(path)
    local readFn = resolveYoutFileApi()
    if not readFn then return false end
    local ok, data = pcall(readFn, path)
    return ok and type(data) == "string"
end

function buildConfigTable()
    local config = {
        normalSpeed = NS, carrySpeed = CS,
        laggerSpeed1 = LAGGER_SPEED, laggerSpeed2 = LAGGER_CARRY_SPEED,
        stealRadius = CONFIG.STEAL_RANGE,
        antiRagdollMode = antiRagdollMode, antiDieEnabled = antiDieEnabled,
        antiBat = antiBatEnabled, antiFling = antiFlingEnabled,
        selectedStealMode = selectedStealMode,
        autoSteal = CONFIG.AUTO_STEAL_ENABLED,
        medusaCounter = medusaCounterEnabled, batCounter = batCounterEnabled,
        unwalkEnabled = unwalkEnabled,
        laggerToggled = laggerToggled, laggerCarryToggled = laggerCarryToggled,
        carryMode = speedMode, batAimbotSpeed = BAT_AIMBOT_SPEED,
        batAimbotMode = BAT_AIMBOT_MODE, batAimV2Speed = BAT_AIM_V2_SPEED, batAimV2LaggerSpeed = BAT_AIM_V2_LAGGER_SPEED,
        dropMode = dropMode, stretchEnabled = stretchEnabled, stretchFOV = stretchFOV,
        mobileLayoutVersion = 2,
        uiScale = uiScaleValue, animPack = currentAnimPack,
        espEnabled = espEnabled, espLineEnabled = espLineEnabled,
        vividGraphics = vividGraphicsEnabled, hideButtons = hideButtonsEnabled,
        antiLag = antiLagEnabled,
        autoLeftEnabled = autoLeftEnabled,
        autoRightEnabled = autoRightEnabled,
        autoBatEnabled = autoBatEnabled,
        -- Additional settings included in the full persistence profile.
        jumpEnabled = jumpEnabled,
        removeAccessoriesEnabled = removeAccessoriesEnabled,
        neonWeatherEnabled = neonWeatherEnabled,
        fovEnabled = fovEnabled,
        fovValue = fovValue,
        autoGrabSetDelayRadius = autoGrabSetDelayRadius,
        autoGrabStopTime = autoGrabStopTime,
        autoGrabStopEnabled = autoGrabStopEnabled,
        autoTPDownEnabled = (_G._VynxAutoTPDownEnabled == true),
        autoTPDownHeightTrigger = tonumber(_G._VynxAutoTPDownHeightTrigger) or 20,
        skyTheme = skyTheme, mobileButtonPositions = savedButtonPositions,
        dropBrainrotKey = {kb = KB.DropBrainrot.kb and KB.DropBrainrot.kb.Name, gp = KB.DropBrainrot.gp and KB.DropBrainrot.gp.Name},
        autoLeftKey = {kb = KB.AutoLeft.kb and KB.AutoLeft.kb.Name, gp = KB.AutoLeft.gp and KB.AutoLeft.gp.Name},
        autoRightKey = {kb = KB.AutoRight.kb and KB.AutoRight.kb.Name, gp = KB.AutoRight.gp and KB.AutoRight.gp.Name},
        autoBatKey = {kb = KB.AutoBat.kb and KB.AutoBat.kb.Name, gp = KB.AutoBat.gp and KB.AutoBat.gp.Name},
        tpFloorKey = {kb = KB.TPFloor.kb and KB.TPFloor.kb.Name, gp = KB.TPFloor.gp and KB.TPFloor.gp.Name},
        guiHideKey = {kb = KB.GuiHide.kb and KB.GuiHide.kb.Name, gp = KB.GuiHide.gp and KB.GuiHide.gp.Name},
        carryToggleKey = {kb = KB.CarryToggle.kb and KB.CarryToggle.kb.Name, gp = KB.CarryToggle.gp and KB.CarryToggle.gp.Name},
        laggerModeKey = {kb = KB.LaggerMode.kb and KB.LaggerMode.kb.Name, gp = KB.LaggerMode.gp and KB.LaggerMode.gp.Name},
        instaResetKey = {kb = KB.InstaReset.kb and KB.InstaReset.kb.Name, gp = KB.InstaReset.gp and KB.InstaReset.gp.Name},
        instaResetFloatingPos = instaResetFloatingPos,
        bodyLockEnabled = bodyLockEnabled, bodyLockRange = bodyLockRange,
        progressBarPos = savedProgressBarPos, lockUI = uiLocked,
        backgroundIndex = backgroundIndex, backgroundImageTransparency = backgroundImageTransparency,
        backgroundMode = backgroundMode, floatingButtonScale = floatingButtonScale,
        outfitIndex = currentOutfitIndex,
        outfitHeadless = OUTFIT_HEADLESS,
        outfitKorblox = OUTFIT_KORBLOX,
        themeColor = currentColorTheme,
        batSkin = currentBatSkin,
    }
    if main then
        local basePos = _G.__YoutMainOriginalPos or main.Position
        config.mainPosition = {
            XScale = basePos.X.Scale, XOffset = basePos.X.Offset,
            YScale = basePos.Y.Scale, YOffset = basePos.Y.Offset,
        }
    end
    if pbFrame then
        config.progressBarPos = {XScale = pbFrame.Position.X.Scale, XOffset = pbFrame.Position.X.Offset, YScale = pbFrame.Position.Y.Scale, YOffset = pbFrame.Position.Y.Offset}
    end
    -- YoutMobilePanel is a ScreenGui, so it has no Position property.
    -- Persist the positions of its actual mobile buttons instead.
    if MobilePanel then
        for _, btn in ipairs(MobilePanel:GetChildren()) do
            if btn:IsA("TextButton") and btn.Name then
                savedButtonPositions[btn.Name] = {
                    X = btn.Position.X.Offset,
                    Y = btn.Position.Y.Offset,
                }
            end
        end
        config.mobileButtonPositions = savedButtonPositions
    end
    return config
end

function saveAllSettings(force)
    if _isResetting or _isLoading then return true end
    local config = buildConfigTable()
    config.configVersion = 5
    config.userId = LP.UserId
    local encodedOk, snapshot = pcall(function() return HS:JSONEncode(config) end)
    if not encodedOk then return false end
    if not force and snapshot == _lastSavedJSON then return true end
    if _youtSaveState.writing or (not force and _tick() - _youtSaveState.lastAt < 0.25) then
        if not _youtSaveState.queued then
            _youtSaveState.queued = true
            task.delay(0.25, function()
                _youtSaveState.queued = false
                saveAllSettings(true)
            end)
        end
        return true
    end
    local readFn, writeFn = resolveYoutFileApi()
    -- Some executors expose writefile without readfile. Saving should still work there.
    if not writeFn then return false end
    _youtSaveState.writing = true
    _youtSaveState.revision = _youtSaveState.revision + 1
    config.revision = _youtSaveState.revision
    config.savedAt = os.time()
    local ok = pcall(function()
        if readFn and youtFileExists(CONFIG_FILE) then
            local previous = readFn(CONFIG_FILE)
            if type(previous) == "string" then
                pcall(function() writeFn(CONFIG_FILE .. ".backup", previous) end)
            end
        end
        local json = HS:JSONEncode(config)
        writeFn(CONFIG_FILE, json)
        if readFn then
            local readBack = readFn(CONFIG_FILE)
            if readBack ~= json then error("save verification failed") end
            HS:JSONDecode(readBack)
        end
    end)
    _youtSaveState.writing = false
    _youtSaveState.lastAt = _tick()
    if ok then _lastSavedJSON = snapshot end
    return ok
end

function loadAllSettings()
    local readFn = resolveYoutFileApi()
    if not readFn or not youtFileExists(CONFIG_FILE) then return false end
    local success, data = pcall(function() return HS:JSONDecode(readFn(CONFIG_FILE)) end)
    if not success or not data then return false end
    _isLoading = true
    NS = data.normalSpeed or NS
    CS = data.carrySpeed or CS
    LAGGER_SPEED = data.laggerSpeed1 or LAGGER_SPEED
    LAGGER_CARRY_SPEED = data.laggerSpeed2 or LAGGER_CARRY_SPEED
    CONFIG.STEAL_RANGE = data.stealRadius or CONFIG.STEAL_RANGE
    if radInput then radInput.Text = tostring(CONFIG.STEAL_RANGE) end
    if tonumber(data.configVersion) >= 2 and data.lockUI ~= nil then uiLocked = data.lockUI
    else uiLocked = false end
    mobileButtonsLocked = false
    if data.antiRagdollMode then antiRagdollMode = data.antiRagdollMode
    else antiRagdollMode = data.antiRagdoll and "v2" or "off" end
    antiDieEnabled = data.antiDieEnabled or false
    antiBatEnabled = data.antiBat or false
    antiFlingEnabled = data.antiFling or false
    selectedStealMode = (data.selectedStealMode == "V2") and "V2" or "V1"
    if selectedStealMode == "V2" then
        CONFIG.STEAL_RANGE = 60
        Steal.StealRadius = 60
        if radInput then radInput.Text = "60" end
    end
    CONFIG.AUTO_STEAL_ENABLED = data.autoSteal or false
    medusaCounterEnabled = data.medusaCounter or false
    batCounterEnabled = data.batCounter or false
    unwalkEnabled = data.unwalkEnabled or data.unwalk or false
    antiLagEnabled = data.antiLag or false
    autoLeftEnabled = data.autoLeftEnabled == true
    autoRightEnabled = data.autoRightEnabled == true
    autoBatEnabled = data.autoBatEnabled == true
    jumpEnabled = data.jumpEnabled == true
    removeAccessoriesEnabled = data.removeAccessoriesEnabled == true
    neonWeatherEnabled = data.neonWeatherEnabled == true
    fovEnabled = data.fovEnabled == true
    fovValue = _clamp(tonumber(data.fovValue) or 70, 40, 120)
    autoGrabSetDelayRadius = _clamp(tonumber(data.autoGrabSetDelayRadius) or 9, 1, 50)
    autoGrabStopTime = _clamp(tonumber(data.autoGrabStopTime) or 0.96, 0.05, 5)
    if data.autoGrabStopEnabled ~= nil then autoGrabStopEnabled = data.autoGrabStopEnabled == true end
    _G._VynxAutoTPDownEnabled = data.autoTPDownEnabled == true
    _G._VynxAutoTPDownHeightTrigger = _clamp(tonumber(data.autoTPDownHeightTrigger) or 20, 1, 500)
    laggerToggled = data.laggerToggled or false
    speedMode = data.carryMode or false
    laggerCarryToggled = data.laggerCarryToggled or false
    uiScaleValue = _clamp(tonumber(data.uiScale) or 78, 50, 150)
    if mainUIScale then mainUIScale.Scale = uiScaleValue / 100 end
    if pbScale then pbScale.Scale = uiScaleValue / 100 end
    espEnabled = data.espEnabled or false
    espLineEnabled = data.espLineEnabled or false
    if espEnabled then pcall(toggleESP, true) else pcall(toggleESP, false) end
    vividGraphicsEnabled = data.vividGraphics or false
    hideButtonsEnabled = data.hideButtons or false
    currentColorTheme = COLOR_THEMES[data.themeColor] and data.themeColor or "Purple"
    selectedColor = COLOR_THEMES[currentColorTheme]
    task.defer(function() updateAllUIThemeColors(selectedColor) end)
    skyTheme = data.skyTheme or "Off"
    if skyTheme ~= "Off" then pcall(applyCustomSky, skyTheme) end
    if skySelectorLabel then skySelectorLabel.Text = skyTheme end
    if data.animPack and ANIM_PACKS[data.animPack] then
        pcall(startAnimPack, data.animPack)
    else
        currentAnimPack = "Off"
        stopAnimPack()
    end
    local function lk(e, d)
        if not d then return end
        if d.kb and Enum.KeyCode[d.kb] then e.kb = Enum.KeyCode[d.kb] end
        if d.gp and Enum.KeyCode[d.gp] then e.gp = Enum.KeyCode[d.gp] end
    end
    lk(KB.DropBrainrot, data.dropBrainrotKey)
    lk(KB.AutoLeft, data.autoLeftKey)
    lk(KB.AutoRight, data.autoRightKey)
    lk(KB.AutoBat, data.autoBatKey)
    lk(KB.TPFloor, data.tpFloorKey)
    lk(KB.GuiHide, data.guiHideKey)
    lk(KB.CarryToggle, data.carryToggleKey)
    lk(KB.LaggerMode, data.laggerModeKey)
    lk(KB.InstaReset, data.instaResetKey)
    -- Migrate older saved positions to the new screenshot-style 3-column layout.
    if tonumber(data.mobileLayoutVersion) >= 2 and type(data.mobileButtonPositions) == "table" then
        savedButtonPositions = data.mobileButtonPositions
    else
        savedButtonPositions = {}
        instaResetFloatingPos = nil
    end
    -- Ignore legacy mobilePanelPos data: ScreenGui itself cannot be positioned.
    if data.mainPosition and main then
        main.Position = UDim2.new(data.mainPosition.XScale or 0, data.mainPosition.XOffset or 20, data.mainPosition.YScale or 0, data.mainPosition.YOffset or 2)
    end
    if tonumber(data.mobileLayoutVersion) >= 2 and data.instaResetFloatingPos then instaResetFloatingPos = data.instaResetFloatingPos end
    if data.progressBarPos then savedProgressBarPos = data.progressBarPos end
    if data.bodyLockEnabled ~= nil then
        bodyLockEnabled = data.bodyLockEnabled
        if bodyLockEnabled then
            task.defer(function()
                if bodyLockSetVisual then bodyLockSetVisual(true) end
                startBodyLock()
            end)
        end
    end
    if data.bodyLockRange then
        bodyLockRange = data.bodyLockRange
        if bodyLockRangeBox then bodyLockRangeBox.Text = tostring(bodyLockRange) end
    end
    dropMode = data.dropMode or 1
    stretchEnabled = data.stretchEnabled or false
    stretchFOV = data.stretchFOV or 120
    BAT_AIMBOT_SPEED = data.batAimbotSpeed or BAT_AIMBOT_SPEED
    BAT_AIM_V2_SPEED = _clamp(_floor((tonumber(data.batAimV2Speed) or BAT_AIM_V2_SPEED) + 0.5), 8, 120)
    BAT_AIM_V2_LAGGER_SPEED = _clamp(_floor((tonumber(data.batAimV2LaggerSpeed) or BAT_AIM_V2_LAGGER_SPEED) + 0.5), 8, 120)
    if _batActiveMode then stopAimbotAdapt() end
    setBatAimbotMode(data.batAimbotMode)
    if data.backgroundMode then
        if data.backgroundMode == "None" then
            backgroundMode = "None"
            backgroundIndex = 1
        elseif data.backgroundMode == "Background 1" then
            backgroundMode = "Background 1"
            backgroundIndex = 1
        elseif data.backgroundMode == "Background 2" then
            backgroundMode = "Background 2"
            backgroundIndex = 2
        else
            backgroundMode = "Background 1"
            backgroundIndex = 1
        end
    end
    backgroundImageTransparency = data.backgroundImageTransparency or 0
    floatingButtonScale = data.floatingButtonScale or 1
    if data.outfitIndex and data.outfitIndex >= 1 and data.outfitIndex <= #OUTFITS then
        currentOutfitIndex = data.outfitIndex
        task.defer(function()
            pcall(function() applyOutfitByIndex(currentOutfitIndex) end)
            if outfitSelectorLabel then outfitSelectorLabel.Text = OUTFITS[currentOutfitIndex].label end
        end)
    end
    if data.outfitHeadless ~= nil then
        OUTFIT_HEADLESS = data.outfitHeadless == true
    end
    if data.outfitKorblox then
        local k = tostring(data.outfitKorblox)
        if k == "left" or k == "right" or k == "both" then
            OUTFIT_KORBLOX = k
        else
            OUTFIT_KORBLOX = "none"
        end
    end

    if data.batSkin then
        currentBatSkin = data.batSkin
        if batSkinSelectorLabel then batSkinSelectorLabel.Text = currentBatSkin end
        task.defer(function() pcall(setBatSkin, currentBatSkin) end)
    end
    if _G._youtStealModeSetter then
        task.defer(function() _G._youtStealModeSetter(selectedStealMode) end)
    end
    if vividGraphicsEnabled then
        task.defer(function() pcall(enableVividGraphics) end)
    else
        task.defer(function() pcall(disableVividGraphics) end)
    end
    autoBatEnabled = false
    autoLeftEnabled = false
    autoRightEnabled = false
    if dropModeBtnRef then dropModeBtnRef.Text = dropMode == 1 and "Fling" or "Jump Drop" end
    refreshSpeedModeLabel()
    _lastSavedJSON = HS:JSONEncode(buildConfigTable())
    _isLoading = false
    return true
end

function forceResetUI()
    if normalBox then normalBox.Text = tostring(NS) end
    if carryBox then carryBox.Text = tostring(CS) end
    if radInput then radInput.Text = tostring(CONFIG.STEAL_RANGE) end
    if laggerBox then laggerBox.Text = tostring(LAGGER_SPEED) end
    if lagger2Box then lagger2Box.Text = tostring(LAGGER_CARRY_SPEED) end
    if batSpeedBox then batSpeedBox.Text = tostring(BAT_AIMBOT_SPEED) end
    _batSyncModeUI()
    if uiScaleBox then uiScaleBox.Text = tostring(uiScaleValue) end
    if dropModeBtnRef then dropModeBtnRef.Text = dropMode == 1 and "Fling" or "Jump Drop" end
    if bodyLockRangeBox then bodyLockRangeBox.Text = tostring(bodyLockRange) end
    local function safeSet(fn, val) if fn then fn(val) end end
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
    disableVividGraphics()
    applyHideButtons(false)
    if _G.stretchToggleSetter then _G.stretchToggleSetter(false) end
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
    if stopAntiBat then stopAntiBat() end
    if stopAntiFling then stopAntiFling() end
    if stopESPLine then stopESPLine() end
    skyTheme = "Off"
    pcall(applyCustomSky, "Off")
    if skySelectorLabel then skySelectorLabel.Text = "Off" end
    if antiDieEnabled then AntiDieModule.stop(); antiDieEnabled = false end
    for _, ref in ipairs(keyButtonRefs) do
        local entry = ref.entry
        local label = (entry.gp and entry.gp.Name) or (entry.kb and entry.kb.Name) or "None"
        ref.btn.Text = label
    end
    currentColorTheme = "Purple"
    selectedColor = COLOR_THEMES["Purple"]
    updateAllUIThemeColors(selectedColor)
    OUTFIT_HEADLESS = false
    OUTFIT_KORBLOX = "none"
    if setOutfitHeadlessVisual then setOutfitHeadlessVisual("Off") end
    if setOutfitKorbloxVisual then setOutfitKorbloxVisual("None") end

    if batSkinSelectorLabel then batSkinSelectorLabel.Text = currentBatSkin end
    if miniBtn then
        local stroke = miniBtn:FindFirstChildOfClass("UIStroke")
        if stroke then stroke.Color = Color3.fromRGB(38, 38, 38) end
    end
    if MobilePanel then
        for _, btn in ipairs(MobilePanel:GetChildren()) do
            if btn:IsA("TextButton") then
                local label = btn:FindFirstChildOfClass("TextLabel")
                if label then
                    local isActive = btn.BackgroundColor3 == selectedColor
                    if not isActive then label.TextColor3 = selectedColor end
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
    if instaResetFloatingButton and instaResetFloatingButton:FindFirstChild("Frame") then
        local viewport = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize) or Vector2.new(800, 600)
        local groupWidth = 76 * 3 + 7 * 2
        local totalHeight = 4 * 50 + 3 * 7
        local startX = math.max(12, viewport.X - groupWidth - 14)
        local startY = math.max(80, math.floor((viewport.Y - totalHeight) * 0.5))
        instaResetFloatingButton.Frame.Position = UDim2.new(0, startX, 0, startY)
        instaResetFloatingButton.Frame.Size = UDim2.new(0, 76, 0, 50)
        instaResetFloatingPos = nil
    end
    if pbFrame then
        pbFrame.Position = UDim2.new(0.5, -172, 0.80, 0)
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
        if AntiRagdollV2.Enabled then stopAntiRagdollV2() end
        if antiDieEnabled then AntiDieModule.stop() end
        if antiBatEnabled and stopAntiBat then stopAntiBat() end
        if antiFlingEnabled and stopAntiFling then stopAntiFling() end
        stopUnwalk()
        disableAutoBat()
        stopBodyLock()
        if espEnabled then toggleESP(false) end
        if espLineEnabled and stopESPLine then stopESPLine() end
        if stretchEnabled then disableStretch() end
        if antiLagEnabled then disableAntiLag() end
        if vividGraphicsEnabled then disableVividGraphics() end
        if hideButtonsEnabled then applyHideButtons(false) end
        if dropActive then stopDropBrainrot() end
        skyTheme = "Off"
        pcall(applyCustomSky, "Off")
        if skySelectorLabel then skySelectorLabel.Text = "Off" end
        if antiDieEnabled then AntiDieModule.stop(); antiDieEnabled = false end
        NS = 60; CS = 29; LAGGER_SPEED = 15; LAGGER_CARRY_SPEED = 24.5
        CONFIG.STEAL_RANGE = 61
        speedMode = false; laggerToggled = false; laggerCarryToggled = false
        antiRagdollMode = "off"; antiDieEnabled = false
        antiBatEnabled = false
        antiFlingEnabled = false
        medusaCounterEnabled = false; batCounterEnabled = false
        autoBatEnabled = false; autoLeftEnabled = false; autoRightEnabled = false
        unwalkEnabled = false; antiLagEnabled = false
        uiLocked = false; mobileButtonsLocked = false
        if setLockUISettingsVisual then setLockUISettingsVisual(false) end
        CONFIG.AUTO_STEAL_ENABLED = false
        selectedStealMode = "V1"
        if _G._youtStealModeSetter then pcall(_G._youtStealModeSetter, "V1") end
        BAT_AIMBOT_SPEED = 58
        BAT_AIM_V2_SPEED = 59
        BAT_AIM_V2_LAGGER_SPEED = 40
        setBatAimbotMode("V1")
        dropMode = 1; stretchEnabled = false; stretchFOV = 120
        uiScaleValue = 78
        if mainUIScale then mainUIScale.Scale = 1 end
        if pbScale then pbScale.Scale = 1 end
        espEnabled = false; espLineEnabled = false; vividGraphicsEnabled = false; hideButtonsEnabled = false
        bodyLockEnabled = false; bodyLockRange = 20
        backgroundIndex = 1; backgroundImageTransparency = 0; backgroundMode = "Background 1"
        floatingButtonScale = 1
        currentAnimPack = "Off"; stopAnimPack()
        currentOutfitIndex = 1
        OUTFIT_HEADLESS = false
        OUTFIT_KORBLOX = "none"

        currentBatSkin = "None"
        if batSkinSelectorLabel then batSkinSelectorLabel.Text = "None" end
        pcall(stopBatSkinWatcher)
        if _G.CursedBatSkins_Katana then pcall(function() _G.CursedBatSkins_Katana.Clear() end) end
        currentColorTheme = "Purple"; selectedColor = COLOR_THEMES["Purple"]
        if main then main.Position = UDim2.new(0, 20, 0, 2); _G.__YoutMainOriginalPos = main.Position end
        for key, val in pairs(DEFAULT_KB) do
            if KB[key] then KB[key].kb = val.kb; KB[key].gp = val.gp end
        end
        resetFloatingPositions()
        forceResetUI()
        updateProgressBarVisibility()
        refreshSpeedModeLabel()
        _lastSavedJSON = nil
    end)
    _isResetting = false
    if ok then saveAllSettings(true) end
    return ok
end

function updateProgressBarVisibility()
    if pbFrame then pbFrame.Visible = CONFIG.AUTO_STEAL_ENABLED end
end

function applyShimmerToText(obj, speed)
    speed = speed or 0.8
    local grad = Instance.new("UIGradient", obj)
    grad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0,   Color3.fromRGB(91, 91, 91)),
        ColorSequenceKeypoint.new(0.3, Color3.fromRGB(168, 168, 168)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 235, 255)),
        ColorSequenceKeypoint.new(0.7, Color3.fromRGB(168, 168, 168)),
        ColorSequenceKeypoint.new(1,   Color3.fromRGB(91, 91, 91)),
    })
    grad.Rotation = 45
    grad.Offset = Vector2.new(0,0)
    task.spawn(function()
        local t = 0
        while grad and grad.Parent do
            t = t + 0.02
            grad.Offset = Vector2.new(math.sin(t * speed) * 0.4, 0)
            task.wait(0.04)
        end
    end)
    return grad
end

function getDefaultButtonPosition(btnName)
    -- Three-column layout matching the supplied screenshot; Insta Reset uses tile 1.
    local BTN_W, BTN_H = 76, 50
    local GAP_X, GAP_Y = 7, 7
    local orderMap = { DropBR = 1, AutoLeft = 2, AutoBat = 4, AutoRight = 5, TpDown = 7, Carry = 8, Lagger1 = 10, Lagger2 = 11 }
    local order = orderMap[btnName] or 1
    local row = _floor(order / 3)
    local col = order % 3
    local camera = workspace.CurrentCamera
    local viewport = camera and camera.ViewportSize or Vector2.new(800, 600)
    local groupWidth = BTN_W * 3 + GAP_X * 2
    local startX = math.max(12, viewport.X - groupWidth - 14)
    local totalHeight = 4 * BTN_H + 3 * GAP_Y
    local startY = math.max(80, math.floor((viewport.Y - totalHeight) * 0.5))
    return startX + col * (BTN_W + GAP_X), startY + row * (BTN_H + GAP_Y)
end

do
    if not _G.InstaResetLoaded then
        _G.InstaResetLoaded = true
        local state = _G._YoutInstaResetState
        if type(state) ~= "table" then
            state = {
                busy = false, busyAt = 0, token = 0,
                cameraConn = nil, cameraHeld = false, cameraHeldAt = 0,
                speed = 1000000,
                wantAntiDie = nil, wantAntiBat = nil,
            }
            _G._YoutInstaResetState = state
        end
        local HOLD_TIME   = 1.5
        local FALLBACK    = 1.2
        local WAIT_RESPAWN = 8
        local function suspendGuards()
            if _antiDieEnabled then
                state.wantAntiDie = true
                pcall(function() _antiDieSetEnabled(false) end)
            end
            if AntiDieModule and AntiDieModule.enabled then
                state.wantAntiDie = true
                pcall(function() AntiDieModule.stop() end)
            end
            if antiBatEnabled then
                state.wantAntiBat = true
                pcall(stopAntiBat)
            end
        end
        local function restoreGuards()
            if state.wantAntiDie then
                state.wantAntiDie = nil
                pcall(function()
                    antiDieEnabled = true
                    if AntiDieModule then AntiDieModule.start() end
                    if _antiDieSetEnabled then _antiDieSetEnabled(true) end
                end)
            end
            if state.wantAntiBat then
                state.wantAntiBat = nil
                pcall(function() if antiBatEnabled then startAntiBat() end end)
            end
        end
        local function holdCamera(oldChar)
            local cam = workspace.CurrentCamera
            if not cam then return end
            if state.cameraHeld and (os.clock() - (state.cameraHeldAt or 0)) < 5 then return end
            state.cameraHeld = true
            state.cameraHeldAt = os.clock()
            local heldCFrame, heldFocus = cam.CFrame, cam.Focus
            pcall(function()
                cam.CameraType = Enum.CameraType.Scriptable
                cam.CFrame = heldCFrame
                cam.Focus = heldFocus
            end)
            state.cameraConn = RunService.RenderStepped:Connect(function()
                if workspace.CurrentCamera ~= cam then return end
                cam.CameraType = Enum.CameraType.Scriptable
                cam.CFrame = heldCFrame
                cam.Focus = heldFocus
            end)
            task.spawn(function()
                local elapsed = 0
                while LP.Character == oldChar and elapsed < 3 do
                    elapsed = elapsed + task.wait()
                end
                if state.cameraConn then
                    pcall(function() state.cameraConn:Disconnect() end)
                    state.cameraConn = nil
                end
                state.cameraHeld = false
                local newCam = workspace.CurrentCamera or cam
                if newCam then
                    pcall(function()
                        newCam.CameraType = Enum.CameraType.Custom
                        local newChar = LP.Character
                        local hum = newChar and newChar:FindFirstChildOfClass("Humanoid")
                        if hum then newCam.CameraSubject = hum end
                    end)
                end
            end)
        end
        local function flingUp(character)
            local root = character and character:FindFirstChild("HumanoidRootPart")
            if not (root and root:IsA("BasePart")) then return false end
            local hum = character:FindFirstChildOfClass("Humanoid")
            if hum then
                pcall(function()
                    hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
                    hum.BreakJointsOnDeath = true
                    hum.PlatformStand = true
                    hum:ChangeState(Enum.HumanoidStateType.Freefall)
                end)
            end
            local vel = Vector3.new(0, math.clamp(state.speed, 1000, 10000000), 0)
            local function pulse()
                if not root.Parent then return false end
                return pcall(function()
                    root.AssemblyAngularVelocity = Vector3.zero
                    root.AssemblyLinearVelocity = vel
                end)
            end
            if not pulse() then return false end
            task.spawn(function()
                local elapsed = 0
                while elapsed < HOLD_TIME do
                    elapsed = elapsed + RunService.Heartbeat:Wait()
                    if not root.Parent then return end
                    if LP.Character ~= character then return end
                    pulse()
                end
            end)
            return true
        end
        local function hardKill(character)
            local hum = character and character:FindFirstChildOfClass("Humanoid")
            if not hum then return end
            pcall(function()
                hum.PlatformStand = false
                hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
                hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
                hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
                hum.BreakJointsOnDeath = true
                if hum.MaxHealth == math.huge or hum.MaxHealth <= 0 then hum.MaxHealth = 100 end
                hum.Health = 0
            end)
            pcall(function() character:BreakJoints() end)
        end
        local function doReset()
            local character = LP.Character
            local hum = character and character:FindFirstChildOfClass("Humanoid")
            local root = character and character:FindFirstChild("HumanoidRootPart")
            if not (character and hum and root and root:IsA("BasePart")) then return end
            if state.busy and (os.clock() - (state.busyAt or 0)) < 5 then return end
            state.busy = true
            state.busyAt = os.clock()
            state.token = (state.token or 0) + 1
            local myToken = state.token
            suspendGuards()
            task.spawn(function()
                holdCamera(character)
                if not flingUp(character) then hardKill(character) end
                local elapsed = 0
                while LP.Character == character and elapsed < FALLBACK do
                    elapsed = elapsed + task.wait()
                end
                if LP.Character == character then
                    local hum2 = character:FindFirstChildOfClass("Humanoid")
                    if hum2 and hum2.Health > 0 then hardKill(character) end
                end
                local waited = 0
                while LP.Character == character and waited < WAIT_RESPAWN do
                    waited = waited + task.wait()
                end
                if state.token ~= myToken then return end
                state.busy = false
                restoreGuards()
            end)
        end
        RunService.Heartbeat:Connect(function()
            if not state.wantAntiDie then return end
            if state.busy and (os.clock() - (state.busyAt or 0)) < 10 then
                if _antiDieEnabled then pcall(function() _antiDieSetEnabled(false) end) end
                if AntiDieModule and AntiDieModule.enabled then pcall(function() AntiDieModule.stop() end) end
                return
            end
            if (os.clock() - (state.busyAt or 0)) >= 10 then
                state.busy = false
                restoreGuards()
            end
        end)
        LP.CharacterAdded:Connect(function()
            state.cameraHeld = false
            if state.cameraConn then
                pcall(function() state.cameraConn:Disconnect() end)
                state.cameraConn = nil
            end
        end)
        local _lastRequest = 0
        _G.InstaReset = {
            Trigger = function()
                local now = os.clock()
                if now - _lastRequest < 0.15 then return end
                _lastRequest = now
                doReset()
            end,
        }
        _G.VynxDoInstaReset = _G.InstaReset.Trigger
    end
end

function buildGui()
    local WHITE = Color3.fromRGB(255,255,255)
    local INP = Color3.fromRGB(12, 5, 25)
    local GUI_W, GUI_H = 348, 468
    local GUI_NAMES = {"Yout", "YoutMobilePanel", "InstaResetButton", "YoutBatV2Button", "YoutSpeedIndicator"}
    local _okCg, _coreGui = pcall(function() return game:GetService("CoreGui") end)
    local _pgOld = LP:FindFirstChild("PlayerGui")
    for _, n in ipairs(GUI_NAMES) do
        if _okCg and _coreGui then
            local okFind, oldCg = pcall(function() return _coreGui:FindFirstChild(n) end)
            if okFind and oldCg then pcall(function() oldCg:Destroy() end) end
        end
        if _pgOld then
            local okFind2, o = pcall(function() return _pgOld:FindFirstChild(n) end)
            if okFind2 and o then pcall(function() o:Destroy() end) end
        end
    end

    gui = Instance.new("ScreenGui")
    if type(_G.__MVPIntroHoldGui)=="function"then _G.__MVPIntroHoldGui(gui)end
    gui.Name = "Yout"
    gui.ResetOnSpawn = false
    gui.DisplayOrder = 10
    gui.IgnoreGuiInset = true
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) end end)
    local guiOk = pcall(function() gui.Parent = game:GetService("CoreGui") end)
    if not guiOk then gui.Parent = LP:WaitForChild("PlayerGui") end
    gui.DescendantAdded:Connect(function()
        if _themeRefreshQueued then return end
        _themeRefreshQueued = true
        task.defer(function()
            _themeRefreshQueued = false
            if gui and gui.Parent then updateAllUIThemeColors(selectedColor, true) end
        end)
    end)

    main = Instance.new("Frame", gui)
    main.Size = UDim2.new(0, GUI_W, 0, GUI_H)
    main.Position = UDim2.new(0, 20, 0, 2)
    main.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    main.BackgroundTransparency = 1
    main.BorderSizePixel = 0
    main.Active = true
    main.ClipsDescendants = true
    Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)
    local mainDragHandle = Instance.new("TextButton", main)
    mainDragHandle.Name = "MainDragHandle"
    mainDragHandle.Size = UDim2.new(1, -52, 0, 64)
    mainDragHandle.Position = UDim2.new(0, 0, 0, 0)
    mainDragHandle.BackgroundTransparency = 1
    mainDragHandle.BorderSizePixel = 0
    mainDragHandle.Text = ""
    mainDragHandle.AutoButtonColor = false
    mainDragHandle.Active = true
    mainDragHandle.ZIndex = 80
    drag(mainDragHandle, 99999, main)

    local bgImage = Instance.new("ImageLabel", main)
    bgImage.Name = "BackgroundImage"
    bgImage.Size = UDim2.new(1, 0, 1, 0)
    bgImage.Position = UDim2.new(0, 0, 0, 0)
    bgImage.BackgroundColor3 = Color3.fromRGB(5, 2, 12)
    bgImage.BackgroundTransparency = 0
    bgImage.ImageTransparency = 0
    bgImage.ScaleType = Enum.ScaleType.Crop
    bgImage.ZIndex = 1
    if backgroundImages[backgroundIndex] and tostring(backgroundImages[backgroundIndex]) ~= "0" then
        setYoutAssetImage(bgImage, backgroundImages[backgroundIndex])
    else
        bgImage.ImageTransparency = 1
    end
    bgImage.ClipsDescendants = true
    Instance.new("UICorner", bgImage).CornerRadius = UDim.new(0, 12)

    mainUIScale = Instance.new("UIScale", main)
    mainUIScale.Scale = uiScaleValue / 100

    local closeBtn = Instance.new("TextButton", main)
    closeBtn.Size = UDim2.new(0, 32, 0, 32)
    closeBtn.Position = UDim2.new(1, -42, 0, 14)
    closeBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    closeBtn.BackgroundTransparency = 1
    closeBtn.BorderSizePixel = 0
    closeBtn.Text = "-"
    closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeBtn.Font = Enum.Font.FredokaOne
    closeBtn.TextSize = 30
    closeBtn.AutoButtonColor = false
    closeBtn.ZIndex = 200
    Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 10)

    local mainTitle = Instance.new("TextLabel", main)
    mainTitle.Name = "HubTitle"
    mainTitle.AnchorPoint = Vector2.new(0, 0)
    mainTitle.Size = UDim2.new(0, 220, 0, 31)
    mainTitle.Position = UDim2.new(0, 14, 0, 1)
    mainTitle.BackgroundTransparency = 1
    mainTitle.Text = "ZYNX HUB"
    mainTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
    mainTitle.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    mainTitle.TextStrokeTransparency = 0.18
    mainTitle.Font = Enum.Font.FredokaOne
    mainTitle.TextSize = 23
    mainTitle.TextXAlignment = Enum.TextXAlignment.Left
    mainTitle.TextYAlignment = Enum.TextYAlignment.Center
    mainTitle.ZIndex = 190
    applyShimmerToText(mainTitle, 0.72)
    mainTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
    local titleShimmer = mainTitle:FindFirstChildOfClass("UIGradient")
    if titleShimmer then titleShimmer.Color = activePinkShine() end

    local menuDiscord = Instance.new("TextLabel", main)
    menuDiscord.Name = "MenuDiscordText"
    menuDiscord.Size = UDim2.new(0, 300, 0, 22)
    menuDiscord.AnchorPoint = Vector2.new(0, 0)
    menuDiscord.Position = UDim2.new(0, 14, 0, 31)
    menuDiscord.BackgroundTransparency = 1
    menuDiscord.Text = "discord.gg/GzZZexYwXF"
    menuDiscord.TextColor3 = getThemeColor()
    menuDiscord.Font = Enum.Font.FredokaOne
    menuDiscord.TextSize = 15
    menuDiscord.TextXAlignment = Enum.TextXAlignment.Left
    menuDiscord.TextYAlignment = Enum.TextYAlignment.Center
    menuDiscord.TextStrokeTransparency = 0.15
    menuDiscord.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    menuDiscord.ZIndex = 190
    applyShimmerToText(menuDiscord, 0.72)
    applySpeedLabelTheme(menuDiscord, getThemeColor())

    closeBtn.MouseEnter:Connect(function()
        TS:Create(closeBtn, TweenInfo.new(0.12), {TextColor3 = getThemeColor()}):Play()
    end)
    closeBtn.MouseLeave:Connect(function()
        TS:Create(closeBtn, TweenInfo.new(0.12), {TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
    end)

    miniBtn = Instance.new("TextButton", gui)
    miniBtn.Name = "MinimizedFrame"
    miniBtn.Size = UDim2.new(0, 124, 0, 44)
    miniBtn.Position = UDim2.new(0, 12, 0, 12)
    miniBtn.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
    miniBtn.BackgroundTransparency = 0.02
    miniBtn.BorderSizePixel = 0
    miniBtn.Text = ""
    miniBtn.AutoButtonColor = false
    miniBtn.ZIndex = 20
    miniBtn.Visible = false
    Instance.new("UICorner", miniBtn).CornerRadius = UDim.new(0, 11)

    local miniIcon = Instance.new("TextLabel", miniBtn)
    miniIcon.Name = "MenuIcon"
    miniIcon.Size = UDim2.new(0, 28, 1, 0)
    miniIcon.Position = UDim2.new(0, 7, 0, 0)
    miniIcon.BackgroundTransparency = 1
    miniIcon.Text = "☰"
    miniIcon.TextColor3 = Color3.fromRGB(235, 235, 235)
    miniIcon.Font = Enum.Font.GothamBlack
    miniIcon.TextSize = 18
    miniIcon.TextXAlignment = Enum.TextXAlignment.Center
    miniIcon.TextYAlignment = Enum.TextYAlignment.Center
    miniIcon.ZIndex = 21

    local miniTitle = Instance.new("TextLabel", miniBtn)
    miniTitle.Name = "MiniHubTitle"
    miniTitle.Size = UDim2.new(1, -42, 1, 0)
    miniTitle.Position = UDim2.new(0, 37, 0, 0)
    miniTitle.BackgroundTransparency = 1
    miniTitle.Text = "ZYNX HUB"
    miniTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
    miniTitle.Font = Enum.Font.GothamBlack
    miniTitle.TextSize = 13
    miniTitle.TextXAlignment = Enum.TextXAlignment.Left
    miniTitle.TextYAlignment = Enum.TextYAlignment.Center
    miniTitle.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    miniTitle.TextStrokeTransparency = 0.35
    miniTitle.ZIndex = 21

    local miniStroke = Instance.new("UIStroke", miniBtn)
    miniStroke.Color = Color3.fromRGB(185, 185, 185)
    miniStroke.Thickness = 1.4
    miniStroke.Transparency = 0.12

    local mainOriginalPos = main.Position
    local mainExpandedSize = main.Size
    local mainDefaultAnchor = main.AnchorPoint
    _G.__YoutMainOriginalPos = mainOriginalPos
    main:GetPropertyChangedSignal("Position"):Connect(function()
        mainOriginalPos = main.Position
        _G.__YoutMainOriginalPos = mainOriginalPos
    end)

    showGui = function()
        if not main then return end
        main.AnchorPoint = mainDefaultAnchor
        main.Size = mainExpandedSize
        main.Position = mainOriginalPos
        main.Rotation = 0
        main.Visible = true
        miniBtn.Visible = false
    end

    hideGui = function()
        if not main or not main.Visible then return end
        mainOriginalPos = main.Position
        _G.__YoutMainOriginalPos = mainOriginalPos
        main.Visible = false
        miniBtn.Visible = true
    end

    closeBtn.MouseButton1Click:Connect(hideGui)
    local miniDragInput, miniDragStart, miniStartPos, miniMoved
    miniBtn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            miniDragInput = input
            miniDragStart = input.Position
            miniStartPos = miniBtn.Position
            miniMoved = false
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if not miniDragInput or uiLocked then return end
        local isTouch = miniDragInput.UserInputType == Enum.UserInputType.Touch and input == miniDragInput
        local isMouse = miniDragInput.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement
        if not isTouch and not isMouse then return end
        local delta = input.Position - miniDragStart
        if delta.Magnitude > 8 then miniMoved = true end
        if miniMoved then
            miniBtn.Position = UDim2.new(miniStartPos.X.Scale, miniStartPos.X.Offset + delta.X, miniStartPos.Y.Scale, miniStartPos.Y.Offset + delta.Y)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if miniDragInput and (input == miniDragInput or input.UserInputType == Enum.UserInputType.MouseButton1) then
            miniDragInput = nil
        end
    end)
    miniBtn.MouseButton1Click:Connect(function()
        if miniMoved then miniMoved = false; return end
        showGui()
    end)

    local tabs = {"Moment", "Combat", "Visuals", "Settings", "Keybinds"}
    tabButtons = {}
    local contentPages = {}

    local bottomNav = Instance.new("ScrollingFrame", main)
    bottomNav.Name = "YoutBottomTabs"
    bottomNav.AnchorPoint = Vector2.new(0, 1)
    bottomNav.Position = UDim2.new(0, 8, 1, -8)
    bottomNav.Size = UDim2.new(1, -16, 0, 46)
    bottomNav.BackgroundColor3 = Color3.fromRGB(6, 2, 15)
    bottomNav.BackgroundTransparency = 0.16
    bottomNav.BorderSizePixel = 0
    bottomNav.ScrollBarThickness = 0
    bottomNav.ScrollBarImageTransparency = 1
    bottomNav.ScrollingDirection = Enum.ScrollingDirection.X
    bottomNav.AutomaticCanvasSize = Enum.AutomaticSize.X
    bottomNav.CanvasSize = UDim2.new(0, 0, 0, 0)
    bottomNav.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
    bottomNav.ClipsDescendants = true
    bottomNav.ZIndex = 20
    Instance.new("UICorner", bottomNav).CornerRadius = UDim.new(0, 0)

    local navStroke = Instance.new("UIStroke", bottomNav)
    navStroke.Color = Color3.fromRGB(38, 38, 38)
    navStroke.Transparency = 0.52
    navStroke.Thickness = 1

    local navLayout = Instance.new("UIListLayout", bottomNav)
    navLayout.FillDirection = Enum.FillDirection.Horizontal
    navLayout.SortOrder = Enum.SortOrder.LayoutOrder
    navLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    navLayout.Padding = UDim.new(0, 6)

    local navPadding = Instance.new("UIPadding", bottomNav)
    navPadding.PaddingLeft = UDim.new(0, 7)
    navPadding.PaddingRight = UDim.new(0, 7)
    navPadding.PaddingTop = UDim.new(0, 5)
    navPadding.PaddingBottom = UDim.new(0, 5)

    local tabContent = Instance.new("Frame", main)
    tabContent.Name = "YoutTabContent"
    tabContent.Size = UDim2.new(1, -14, 1, -137)
    tabContent.Position = UDim2.new(0, 7, 0, 78)
    tabContent.BackgroundTransparency = 1
    tabContent.ClipsDescendants = true
    tabContent.ZIndex = 5

    local tabDisplayNames = {
        Moment = "SPEED", Combat = "Combat",
        Visuals = "Visuals", Settings = "Settings", Keybinds = "Keybinds",
    }

    local TAB_SHINE_LOOPS = setmetatable({}, { __mode = "k" })

    local function setTabShine(surface, enabled)
        if not surface then return end
        surface.ClipsDescendants = true
        local shine = surface:FindFirstChild("AnimatedWhiteShine")
        if not shine then
            shine = Instance.new("Frame", surface)
            shine.Name = "AnimatedWhiteShine"
            shine.AnchorPoint = Vector2.new(0.5, 0.5)
            shine.Size = UDim2.new(0, 18, 0.82, 0)
            shine.Position = UDim2.new(-0.10, 0, 0.5, 0)
            shine.Rotation = 20
            shine.BackgroundColor3 = Color3.fromRGB(255,255,255)
            shine.BackgroundTransparency = 0.22
            shine.BorderSizePixel = 0
            shine.ZIndex = 21
            shine.Visible = false
            Instance.new("UICorner", shine).CornerRadius = UDim.new(0, 4)
            local sg = Instance.new("UIGradient", shine)
            sg.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255,255,255)),
                ColorSequenceKeypoint.new(0.50, Color3.fromRGB(255,255,255)),
                ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255,255,255)),
            })
            sg.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0.00, 1),
                NumberSequenceKeypoint.new(0.35, 0.92),
                NumberSequenceKeypoint.new(0.50, 0.42),
                NumberSequenceKeypoint.new(0.65, 0.92),
                NumberSequenceKeypoint.new(1.00, 1),
            })
        end
        local loop = TAB_SHINE_LOOPS[shine]
        if loop then
            loop.alive = false
            TAB_SHINE_LOOPS[shine] = nil
        end
        shine.Visible = enabled == true
        shine:SetAttribute("ShineEnabled", enabled == true)
        if enabled then
            local state = { alive = true }
            TAB_SHINE_LOOPS[shine] = state
            task.spawn(function()
                while state.alive and shine and shine.Parent and shine:GetAttribute("ShineEnabled") == true do
                    shine.Position = UDim2.new(-0.10, 0, 0.5, 0)
                    shine.BackgroundTransparency = 0.22
                    local tw = TS:Create(shine, TweenInfo.new(0.95, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                        Position = UDim2.new(1.10, 0, 0.5, 0)
                    })
                    tw:Play()
                    tw.Completed:Wait()
                    if not state.alive or not shine or not shine.Parent or shine:GetAttribute("ShineEnabled") ~= true then break end
                    task.wait(0.16)
                end
            end)
        end
    end

    local function styleTab(btn, active)
        local edge = btn:FindFirstChild("Underline")
        local surface = btn:FindFirstChild("TabSurface")
        local stroke = surface and surface:FindFirstChild("TabStroke")
        local grad = surface and surface:FindFirstChild("TabBgGrad")
        local theme = getThemeColor()
        btn:SetAttribute("ThemeTabActive", active == true)
        if edge then
            edge.Visible = active == true
            edge.BackgroundColor3 = active and Color3.fromRGB(255,255,255) or theme:Lerp(Color3.new(0,0,0), 0.38)
        end
        btn.BackgroundTransparency = 1
        btn.TextColor3 = Color3.fromRGB(255,255,255)
        btn.TextTransparency = 0
        if surface then
            surface.BackgroundColor3 = theme:Lerp(Color3.new(0,0,0), active and 0.42 or 0.70)
            surface.BackgroundTransparency = active and 0.00 or 0.12
            setTabShine(surface, active)
        end
        if stroke then
            stroke.Color = active and Color3.fromRGB(255,255,255) or theme
            stroke.Transparency = active and 0.18 or 0.40
            stroke.Thickness = active and 1.2 or 1
        end
        if grad then
            if active then
                setAnimatedActiveShine(grad, true, 90)
            else
                setAnimatedActiveShine(grad, false)
                grad.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0.00, theme:Lerp(Color3.new(0,0,0), 0.55)),
                    ColorSequenceKeypoint.new(1.00, theme:Lerp(Color3.new(0,0,0), 0.82)),
                })
                grad.Rotation = 0
            end
        end
    end

    for i, name in ipairs(tabs) do
        local btn = Instance.new("TextButton", bottomNav)
        btn.Name = name .. "Tab"
        btn.Size = UDim2.new(0, 78, 0, 34)
        btn.BackgroundColor3 = Color3.fromRGB(34, 34, 34)
        btn.BackgroundTransparency = 1
        btn.BorderSizePixel = 0
        btn.Text = tabDisplayNames[name] or name
        btn.TextColor3 = Color3.fromRGB(255,255,255)
        btn.TextTransparency = 0
        btn.Font = Enum.Font.FredokaOne
        btn.TextSize = 11
        btn.AutoButtonColor = false
        btn.LayoutOrder = i
        btn.ZIndex = 21
        btn.ClipsDescendants = true
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 3)

        local surface = Instance.new("Frame", btn)
        surface.Name = "TabSurface"
        surface.Size = UDim2.new(1,0,1,0)
        surface.Position = UDim2.new(0,0,0,0)
        surface.BackgroundColor3 = Color3.fromRGB(34, 34, 34)
        surface.BackgroundTransparency = 0.12
        surface.BorderSizePixel = 0
        surface.ClipsDescendants = true
        surface.Active = false
        surface.ZIndex = 20
        Instance.new("UICorner", surface).CornerRadius = UDim.new(0, 3)

        local grad = Instance.new("UIGradient", surface)
        grad.Name = "TabBgGrad"
        grad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(59, 59, 59)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(27, 27, 27)),
        })
        grad.Rotation = 0

        local stroke = Instance.new("UIStroke", surface)
        stroke.Name = "TabStroke"
        stroke.Color = Color3.fromRGB(85, 85, 85)
        stroke.Transparency = 0.40
        stroke.Thickness = 1

        local edge = Instance.new("Frame", btn)
        edge.Name = "Underline"
        edge.AnchorPoint = Vector2.new(0.5, 1)
        edge.Size = UDim2.new(0.48, 0, 0, 2)
        edge.Position = UDim2.new(0.5, 0, 1, -3)
        edge.BackgroundColor3 = getThemeColor()
        edge.BorderSizePixel = 0
        edge.Visible = false
        edge.ZIndex = 22
        Instance.new("UICorner", edge).CornerRadius = UDim.new(1, 0)

        local page = Instance.new("ScrollingFrame", tabContent)
        page.Name = name .. "Page"
        page.Size = UDim2.new(1, 0, 1, 0)
        page.Position = UDim2.new(0, 0, 0, 0)
        page.BackgroundColor3 = Color3.fromRGB(6, 2, 15)
        page.BackgroundTransparency = 0.62
        page.BorderSizePixel = 0
        page.ClipsDescendants = true
        page.ScrollBarThickness = 0
        page.ScrollBarImageTransparency = 1
        page.CanvasSize = UDim2.new(0, 0, 0, 0)
        page.AutomaticCanvasSize = Enum.AutomaticSize.Y
        page.ScrollingDirection = Enum.ScrollingDirection.Y
        page.ZIndex = 6
        page.Visible = (i == 1)
        Instance.new("UICorner", page).CornerRadius = UDim.new(0, 0)

        local layout = Instance.new("UIListLayout", page)
        layout.SortOrder = Enum.SortOrder.LayoutOrder
        layout.Padding = UDim.new(0, 7)
        layout.HorizontalAlignment = Enum.HorizontalAlignment.Center

        local padding = Instance.new("UIPadding", page)
        padding.PaddingLeft = UDim.new(0, 7)
        padding.PaddingRight = UDim.new(0, 7)
        padding.PaddingTop = UDim.new(0, 7)
        padding.PaddingBottom = UDim.new(0, 12)

        contentPages[name] = page

        btn.Activated:Connect(function()
            for _, pg in pairs(contentPages) do pg.Visible = false end
            page.Visible = true
            page.Position = UDim2.fromOffset(0, 5)
            TS:Create(page, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2.fromOffset(0,0)}):Play()
            for _, b in ipairs(tabButtons) do styleTab(b, b == btn) end
        end)

        btn.MouseEnter:Connect(function()
            if btn:GetAttribute("ThemeTabActive") then return end
            local theme = getThemeColor()
            btn.TextColor3 = Color3.fromRGB(255,255,255)
            if surface then
                surface.BackgroundColor3 = theme:Lerp(Color3.new(0,0,0), 0.52)
                surface.BackgroundTransparency = 0.04
            end
            if stroke then
                stroke.Color = theme:Lerp(Color3.new(1,1,1), 0.25)
                stroke.Transparency = 0.18
            end
        end)
        btn.MouseLeave:Connect(function()
            if not btn:GetAttribute("ThemeTabActive") then styleTab(btn, false) end
        end)

        table.insert(tabButtons, btn)
    end

    for i, btn in ipairs(tabButtons) do styleTab(btn, i == 1) end

    local pageCounters = {}

    local function getNextOrder(page)
        if not pageCounters[page] then pageCounters[page] = 0 end
        pageCounters[page] = pageCounters[page] + 1
        return pageCounters[page]
    end

    local function mkSect(page, txt)
        local f = Instance.new("Frame", page)
        f.Size = UDim2.new(1, 0, 0, 32)
        f.BackgroundTransparency = 1
        f.BorderSizePixel = 0
        f.LayoutOrder = getNextOrder(page)
        f.ZIndex = 7

        local accent = Instance.new("Frame", f)
        accent.Name = "SectAccent"
        accent.Size = UDim2.new(0, 9, 0, 9)
        accent.Position = UDim2.new(0, 5, 0.5, -4)
        accent.BackgroundColor3 = ACTIVE_PINK
        accent.BorderSizePixel = 0
        accent.Rotation = 45
        accent.ZIndex = 8
        Instance.new("UICorner", accent).CornerRadius = UDim.new(0, 3)

        local accentGrad = Instance.new("UIGradient", accent)
        accentGrad.Name = "SectAccentGrad"
        accentGrad.Color = activePinkShine()
        accentGrad.Rotation = 90
        setAnimatedActiveShine(accentGrad, true, 90)

        local l = Instance.new("TextLabel", f)
        l.Size = UDim2.new(1, -22, 1, 0)
        l.Position = UDim2.new(0, 19, 0, 0)
        l.BackgroundTransparency = 1
        l.Text = txt:upper()
        l.TextColor3 = Color3.fromRGB(248, 248, 255)
        l.Font = Enum.Font.FredokaOne
        l.TextSize = 13
        l.TextXAlignment = Enum.TextXAlignment.Left
        l.TextStrokeTransparency = 1
        l.ZIndex = 8

        local lGrad = Instance.new("UIGradient", l)
        lGrad.Name = "SectTextGrad"
        lGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(0.5, getThemeColor():Lerp(Color3.new(1,1,1), 0.35)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(225, 230, 255)),
        })
        lGrad.Rotation = 0

        local line = Instance.new("Frame", f)
        line.Size = UDim2.new(0.35, 0, 0, 1)
        line.AnchorPoint = Vector2.new(1, 0.5)
        line.Position = UDim2.new(1, -4, 0.5, 0)
        line.BackgroundColor3 = Color3.fromRGB(58, 58, 58)
        line.BorderSizePixel = 0
        line.ZIndex = 8
        Instance.new("UICorner", line).CornerRadius = UDim.new(1, 0)
        return f
    end

    local function mkRow(page, h)
        h = math.max(tonumber(h) or 34, 32)
        local f = Instance.new("Frame", page)
        f.Name = "ConfigRow"
        f.Size = UDim2.new(1, -4, 0, h)
        f.BackgroundColor3 = getThemeColor():Lerp(Color3.fromRGB(25, 28, 40), 0.84)
        f.BackgroundTransparency = 0.08
        f.BorderSizePixel = 0
        f.LayoutOrder = getNextOrder(page)
        f.ZIndex = 7
        Instance.new("UICorner", f).CornerRadius = UDim.new(0, 0)

        local accent = Instance.new("Frame", f)
        accent.Name = "RowAccent"
        accent.Size = UDim2.new(0, 3, 1, -10)
        accent.Position = UDim2.new(0, 4, 0.5, 0)
        accent.AnchorPoint = Vector2.new(0, 0.5)
        accent.BackgroundColor3 = Color3.fromRGB(38, 38, 38)
        accent.BorderSizePixel = 0
        accent.ZIndex = 8
        Instance.new("UICorner", accent).CornerRadius = UDim.new(1, 0)

        local rowStroke = Instance.new("UIStroke", f)
        rowStroke.Color = getThemeColor():Lerp(Color3.new(1,1,1), 0.18)
        rowStroke.Thickness = 1
        rowStroke.Transparency = 0.48

        f.MouseEnter:Connect(function()
            TS:Create(f, TweenInfo.new(0.14), {BackgroundColor3 = getThemeColor():Lerp(Color3.fromRGB(28, 32, 48), 0.72), BackgroundTransparency = 0.02}):Play()
            TS:Create(rowStroke, TweenInfo.new(0.14), {Color = getThemeColor(), Transparency = 0.18}):Play()
            TS:Create(accent, TweenInfo.new(0.14), {BackgroundColor3 = getThemeColor(), Size = UDim2.new(0, 4, 1, -4)}):Play()
        end)
        f.MouseLeave:Connect(function()
            TS:Create(f, TweenInfo.new(0.14), {BackgroundColor3 = getThemeColor():Lerp(Color3.fromRGB(25, 28, 40), 0.84), BackgroundTransparency = 0.08}):Play()
            TS:Create(rowStroke, TweenInfo.new(0.14), {Color = getThemeColor():Lerp(Color3.new(1,1,1), 0.18), Transparency = 0.48}):Play()
            TS:Create(accent, TweenInfo.new(0.14), {BackgroundColor3 = getThemeColor():Lerp(Color3.new(0,0,0), 0.55), Size = UDim2.new(0, 3, 1, -10)}):Play()
        end)
        return f
    end

    local function mkLabel(row, txt)
        local l = Instance.new("TextLabel", row)
        l.Size = UDim2.new(1, -92, 1, 0)
        l.Position = UDim2.new(0, 15, 0, 0)
        l.BackgroundTransparency = 1
        l.Name = "ConfigLabel"
        l.Text = txt
        l.TextColor3 = Color3.fromRGB(242, 244, 255)
        l.Font = Enum.Font.FredokaOne
        l.TextSize = 12
        l.TextXAlignment = Enum.TextXAlignment.Left
        l.TextTruncate = Enum.TextTruncate.AtEnd
        l.TextStrokeTransparency = 1
        l.ZIndex = 8
        return l
    end

    local function mkToggle(page, txt, cb)
        local row = mkRow(page, 38)
        local label = mkLabel(row, txt)
        local box = Instance.new("Frame", row)
        box.Name = "ToggleBox"
        box.Size = UDim2.new(0, 28, 0, 28)
        box.AnchorPoint = Vector2.new(0.5, 0.5)
        box.Position = UDim2.new(1, -20, 0.5, 0)
        box.BackgroundColor3 = Color3.fromRGB(6, 2, 15)
        box.BorderSizePixel = 0
        box.ZIndex = 9
        box.ClipsDescendants = true
        Instance.new("UICorner", box).CornerRadius = UDim.new(0, 0)

        local fill = Instance.new("Frame", box)
        fill.Name = "Fill"
        fill.Size = UDim2.new(0, 0, 1, 0)
        fill.Position = UDim2.new(0, 0, 0, 0)
        fill.BackgroundColor3 = getThemeColor()
        fill.BorderSizePixel = 0
        fill.ZIndex = 10
        Instance.new("UICorner", fill).CornerRadius = UDim.new(0, 0)
        local fillGrad = Instance.new("UIGradient", fill)
        fillGrad.Color = activePinkShine()
        fillGrad.Rotation = 45
        setAnimatedActiveShine(fillGrad, true, 45)

        local checkMark = Instance.new("TextLabel", box)
        checkMark.Name = "CheckMark"
        checkMark.Size = UDim2.new(1, 0, 1, 0)
        checkMark.BackgroundTransparency = 1
        checkMark.Text = "✓"
        checkMark.TextColor3 = Color3.fromRGB(255, 255, 255)
        checkMark.TextStrokeTransparency = 0.25
        checkMark.Font = Enum.Font.GothamBold
        checkMark.TextSize = 19
        checkMark.Visible = false
        checkMark.ZIndex = 12

        local outline = Instance.new("UIStroke", box)
        outline.Color = Color3.fromRGB(38, 38, 38)
        outline.Thickness = 1.2
        outline.Transparency = 0.4

        local on = false
        local function sv(s)
            on = s == true
            label:SetAttribute("ThemeActive", on)
            label.TextColor3 = on and Color3.fromRGB(255, 255, 255) or getThemeColor():Lerp(Color3.new(1,1,1), 0.40)
            checkMark.Visible = on
            local info = TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
            TS:Create(fill, info, {Size = on and UDim2.new(1, 0, 1, 0) or UDim2.new(0, 0, 1, 0)}):Play()
            TS:Create(outline, info, {
                Color = on and Color3.fromRGB(255, 255, 255) or getThemeColor():Lerp(Color3.new(0,0,0), 0.52),
                Transparency = on and 0 or 0.4,
                Thickness = on and 2.2 or 1.2,
            }):Play()
        end

        local clk = Instance.new("TextButton", box)
        clk.Size = UDim2.new(1, 0, 1, 0)
        clk.BackgroundTransparency = 1
        clk.Text = ""
        clk.AutoButtonColor = false
        clk.ZIndex = 13
        clk.Activated:Connect(function()
            on = not on
            sv(on)
            pcall(cb, on)
            task.defer(function() pcall(saveAllSettings) end)
        end)
        return sv
    end

    local function mkPill(row, offset)
        local pill = Instance.new("Frame", row)
        pill.Name = "Track"
        pill.Size = UDim2.new(0, 28, 0, 28)
        pill.AnchorPoint = Vector2.new(0.5, 0.5)
        pill.Position = UDim2.new(1, -(offset or 44), 0.5, 0)
        pill.BackgroundColor3 = Color3.fromRGB(6, 2, 15)
        pill.BorderSizePixel = 0
        pill.ZIndex = 8
        Instance.new("UICorner", pill).CornerRadius = UDim.new(0, 8)
        local stroke = Instance.new("UIStroke", pill)
        stroke.Name = "PillStroke"
        stroke.Color = Color3.fromRGB(38, 38, 38)
        stroke.Thickness = 1
        stroke.Transparency = 0.4
        local dot = Instance.new("Frame", pill)
        dot.Name = "Knob"
        dot.Size = UDim2.new(1, 0, 1, 0)
        dot.Position = UDim2.new(0, 0, 0, 0)
        dot.BackgroundColor3 = Color3.fromRGB(91, 91, 91)
        dot.BorderSizePixel = 0
        dot.BackgroundTransparency = 1
        dot.ZIndex = 9
        Instance.new("UICorner", dot).CornerRadius = UDim.new(0, 8)
        return pill, dot
    end

    local function animPill(pill, dot, on)
        local info = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        dot.BackgroundColor3 = on and getThemeColor() or getThemeColor():Lerp(Color3.new(0,0,0), 0.55)
        TS:Create(dot, info, {BackgroundTransparency = on and 0 or 1}):Play()
        local stroke = pill:FindFirstChild("PillStroke")
        if stroke then
            TS:Create(stroke, info, {Color = on and getThemeColor() or getThemeColor():Lerp(Color3.new(0,0,0), 0.45), Transparency = on and 0 or 0.4}):Play()
        end
    end

    local function mkSelector(parent, default, options, cb)
        local segW = 56
        local totalW = #options * segW
        local container = Instance.new("Frame", parent)
        container.Name = "SegmentedControl"
        container.Size = UDim2.new(0, totalW, 0, 28)
        container.Position = UDim2.new(1, -(totalW + 8), 0.5, -14)
        container.BackgroundColor3 = Color3.fromRGB(6, 2, 15)
        container.BorderSizePixel = 0
        container.ZIndex = 8
        container.ClipsDescendants = true
        Instance.new("UICorner", container).CornerRadius = UDim.new(0, 9)

        local outerStroke = Instance.new("UIStroke", container)
        outerStroke.Color = Color3.fromRGB(38, 38, 38)
        outerStroke.Thickness = 1
        outerStroke.Transparency = 0.4

        local layout = Instance.new("UIListLayout", container)
        layout.FillDirection = Enum.FillDirection.Horizontal
        layout.SortOrder = Enum.SortOrder.LayoutOrder
        layout.Padding = UDim.new(0, 0)

        local segments = {}
        local currentIndex = 1
        for i, opt in ipairs(options) do
            if opt == default then currentIndex = i end
        end

        local function updateVisuals()
            local theme = getThemeColor()
            local black = Color3.new(0,0,0)
            for i, seg in ipairs(segments) do
                local isActive = (i == currentIndex)
                seg.bg:SetAttribute("ThemeActive", isActive)
                TS:Create(seg.bg, TweenInfo.new(0.18, Enum.EasingStyle.Quint), {
                    BackgroundColor3 = theme:Lerp(black, isActive and 0.30 or 0.60)
                }):Play()
                TS:Create(seg.label, TweenInfo.new(0.15), {
                    TextColor3 = isActive and Color3.fromRGB(255,255,255) or theme:Lerp(Color3.new(1,1,1), 0.34)
                }):Play()
                if seg.fillGrad then
                    setAnimatedActiveShine(seg.fillGrad, isActive, 45)
                    if not isActive then
                        seg.fillGrad.Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, theme:Lerp(black, 0.62)),
                            ColorSequenceKeypoint.new(1, theme:Lerp(black, 0.75)),
                        })
                    end
                end
            end
        end

        for i, opt in ipairs(options) do
            local seg = Instance.new("TextButton", container)
            seg.Name = "Seg" .. i
            seg.Size = UDim2.new(0, segW, 1, 0)
            seg.BackgroundColor3 = Color3.fromRGB(12, 5, 25)
            seg.BorderSizePixel = 0
            seg.Text = ""
            seg.AutoButtonColor = false
            seg.LayoutOrder = i
            seg.ZIndex = 9
            seg.ClipsDescendants = true
            Instance.new("UICorner", seg).CornerRadius = UDim.new(0, 8)

            local segGrad = Instance.new("UIGradient", seg)
            segGrad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, getThemeColor():Lerp(Color3.new(0,0,0), 0.62)),
                ColorSequenceKeypoint.new(1, getThemeColor():Lerp(Color3.new(0,0,0), 0.75)),
            })
            segGrad.Rotation = 45

            local lbl = Instance.new("TextLabel", seg)
            lbl.Size = UDim2.new(1, 0, 1, 0)
            lbl.BackgroundTransparency = 1
            lbl.Text = opt
            lbl.TextColor3 = Color3.fromRGB(111, 111, 111)
            lbl.Font = Enum.Font.FredokaOne
            lbl.TextSize = 10
            lbl.TextXAlignment = Enum.TextXAlignment.Center
            lbl.TextYAlignment = Enum.TextYAlignment.Center
            lbl.ZIndex = 10

            if i < #options then
                local divider = Instance.new("Frame", seg)
                divider.Size = UDim2.new(0, 1, 0.5, 0)
                divider.Position = UDim2.new(1, -1, 0.5, 0)
                divider.AnchorPoint = Vector2.new(0, 0.5)
                divider.BackgroundColor3 = Color3.fromRGB(38, 38, 38)
                divider.BorderSizePixel = 0
                divider.ZIndex = 10
                Instance.new("UICorner", divider).CornerRadius = UDim.new(1, 0)
            end

            table.insert(segments, {bg = seg, label = lbl, btn = seg, fillGrad = segGrad})

            seg.MouseButton1Click:Connect(function()
                if i == currentIndex then return end
                local oldIdx = currentIndex
                currentIndex = i
                updateVisuals()
                if cb then
                    local delta = i - oldIdx
                    cb(delta, function() end)
                end
                task.defer(function() pcall(saveAllSettings) end)
            end)
            seg.MouseEnter:Connect(function()
                if i == currentIndex then return end
                TS:Create(seg, TweenInfo.new(0.12), {BackgroundColor3 = getThemeColor():Lerp(Color3.new(0,0,0), 0.42)}):Play()
            end)
            seg.MouseLeave:Connect(function()
                if i == currentIndex then return end
                TS:Create(seg, TweenInfo.new(0.12), {BackgroundColor3 = getThemeColor():Lerp(Color3.new(0,0,0), 0.60)}):Play()
            end)
        end

        updateVisuals()

        local proxyLabel = Instance.new("TextLabel", container)
        proxyLabel.Size = UDim2.new(0, 0, 0, 0)
        proxyLabel.Visible = false
        proxyLabel.Text = default
        proxyLabel.ZIndex = 1
        proxyLabel:GetPropertyChangedSignal("Text"):Connect(function()
            for i, opt in ipairs(options) do
                if opt == proxyLabel.Text then
                    currentIndex = i
                    updateVisuals()
                    break
                end
            end
        end)
        return proxyLabel
    end

    local function mkBox(parent, default, w, xOff, cb)
        local tb = Instance.new("TextBox", parent)
        local bw = w or 50
        local xo = math.max(xOff or 56, bw + 12)
        tb.Size = UDim2.new(0, bw, 0, 22)
        tb.Position = UDim2.new(1, -xo, 0.5, -11)
        tb.BackgroundColor3 = Color3.fromRGB(6, 2, 15)
        tb.BackgroundTransparency = 0.30
        tb.BorderSizePixel = 0
        tb.Text = tostring(default)
        tb.TextColor3 = WHITE
        tb.Font = Enum.Font.FredokaOne
        tb.TextSize = 11
        tb.ClearTextOnFocus = false
        tb.ZIndex = 8
        Instance.new("UICorner", tb).CornerRadius = UDim.new(0, 7)
        local bs = Instance.new("UIStroke", tb)
        bs.Color = Color3.fromRGB(38, 38, 38)
        bs.Thickness = 1
        bs.Transparency = 0.35
        tb.Focused:Connect(function() TS:Create(bs, TweenInfo.new(0.12), {Color = getThemeColor(), Transparency = 0.05}):Play() end)
        tb.FocusLost:Connect(function()
            TS:Create(bs, TweenInfo.new(0.12), {Color = getThemeColor():Lerp(Color3.new(0,0,0), 0.45), Transparency = 0.35}):Play()
            if cb then
                local n = tonumber(tb.Text)
                if n then cb(n) else tb.Text = tostring(default) end
                task.defer(function() pcall(saveAllSettings) end)
            end
        end)
        return tb
    end

    local function mkKeyButton(parent, kbEntry)
        local btn = Instance.new("TextButton", parent)
        btn.Size = UDim2.new(0, 80, 0, 22)
        btn.Position = UDim2.new(1, -88, 0.5, -11)
        btn.BackgroundColor3 = Color3.fromRGB(6, 2, 15)
        btn.BackgroundTransparency = 0.28
        btn.BorderSizePixel = 0
        local function getLabel() return (kbEntry.gp and kbEntry.gp.Name) or (kbEntry.kb and kbEntry.kb.Name) or "None" end
        btn.Text = getLabel()
        btn.TextColor3 = WHITE
        btn.Font = Enum.Font.FredokaOne
        btn.TextSize = 10
        btn.ZIndex = 8
        btn.AutoButtonColor = false
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)
        local bs = Instance.new("UIStroke", btn)
        bs.Color = Color3.fromRGB(38, 38, 38)
        bs.Transparency = 0.32
        bs.Thickness = 1
        local li = false; local lc; local lc2; local pv = btn.Text; local listenStart = 0
        btn.Activated:Connect(function()
            if li then li = false; _anyKeyListening = false; if lc then lc:Disconnect(); lc = nil end; if lc2 then lc2:Disconnect(); lc2 = nil end; btn.Text = pv; btn.TextColor3 = WHITE; return end
            pv = btn.Text; li = true; _anyKeyListening = true; listenStart = _tick(); btn.Text = "..."; btn.TextColor3 = getThemeColor()
            lc = UIS.InputBegan:Connect(function(inp)
                if not li then return end
                if inp.KeyCode == Enum.KeyCode.Escape then li = false; _anyKeyListening = false; if lc then lc:Disconnect(); lc = nil end; if lc2 then lc2:Disconnect(); lc2 = nil end; btn.Text = pv; btn.TextColor3 = WHITE; return end
                local isGp = isGamepadInput(inp)
                if isGp and _tick()-listenStart < 0.15 then return end
                if not isBindableInput(inp) then return end
                btn.Text = inp.KeyCode.Name; pv = inp.KeyCode.Name; btn.TextColor3 = WHITE
                li = false; _anyKeyListening = false; if lc then lc:Disconnect(); lc = nil end; if lc2 then lc2:Disconnect(); lc2 = nil end
                if isGp then kbEntry.gp = inp.KeyCode; kbEntry.kb = nil else kbEntry.kb = inp.KeyCode; kbEntry.gp = nil end
                task.defer(function() pcall(saveAllSettings) end)
            end)
            lc2 = UIS.InputChanged:Connect(function(inp)
                if not li or not isGamepadInput(inp) then return end
                if inp.KeyCode ~= Enum.KeyCode.ButtonL2 and inp.KeyCode ~= Enum.KeyCode.ButtonR2 then return end
                if inp.Position.Z < 0.45 then return end
                btn.Text = inp.KeyCode.Name; pv = inp.KeyCode.Name; btn.TextColor3 = WHITE
                li = false; _anyKeyListening = false; if lc then lc:Disconnect(); lc = nil end; if lc2 then lc2:Disconnect(); lc2 = nil end
                kbEntry.gp = inp.KeyCode; kbEntry.kb = nil
                task.defer(function() pcall(saveAllSettings) end)
            end)
        end)
        table.insert(keyButtonRefs, {btn = btn, entry = kbEntry})
        return btn
    end

    local function addKeybindRow(page, labelText, kbEntry)
        local row = mkRow(page, 34)
        mkLabel(row, labelText)
        mkKeyButton(row, kbEntry)
    end

    local speedPage = contentPages["Moment"]

    mkSect(speedPage, "Speed Profile  ·  Normal / Carry")
    do local row = mkRow(speedPage, 42); mkLabel(row, "Normal Speed"); normalBox = mkBox(row, NS, 50, 56, function(v) if v > 0 and v <= 500 then NS = v; if _G.__YoutApplySpeedNow then pcall(_G.__YoutApplySpeedNow) end end end) end
    do local row = mkRow(speedPage, 42); mkLabel(row, "Carry Speed"); carryBox = mkBox(row, CS, 50, 56, function(v) if v > 0 and v <= 500 then CS = v; if _G.__YoutApplySpeedNow then pcall(_G.__YoutApplySpeedNow) end end end) end
    do local row = mkRow(speedPage, 42); mkLabel(row, "Lagger Normal Speed"); laggerBox = mkBox(row, LAGGER_SPEED, 50, 56, function(v) if v > 0 and v <= 500 then LAGGER_SPEED = v; if _G.__YoutApplySpeedNow then pcall(_G.__YoutApplySpeedNow) end end end) end
    do local row = mkRow(speedPage, 42); mkLabel(row, "Lagger Carry Speed"); lagger2Box = mkBox(row, LAGGER_CARRY_SPEED, 50, 56, function(v) if v > 0 and v <= 500 then LAGGER_CARRY_SPEED = v; if _G.__YoutApplySpeedNow then pcall(_G.__YoutApplySpeedNow) end end end) end

    mkSect(speedPage, "SPEED Mode")
    do
        local row = mkRow(speedPage, 42)
        mkLabel(row, "Current Mode")
        modeValLbl = Instance.new("TextLabel", row)
        modeValLbl.Size = UDim2.new(0, 110, 1, 0)
        modeValLbl.Position = UDim2.new(1, -118, 0, 0)
        modeValLbl.BackgroundTransparency = 1
        modeValLbl.Text = "Normal"
        modeValLbl.TextColor3 = WHITE
        modeValLbl.Font = Enum.Font.FredokaOne
        modeValLbl.TextSize = 13
        modeValLbl.TextXAlignment = Enum.TextXAlignment.Right
        modeValLbl.ZIndex = 8
        local clk = Instance.new("TextButton", row)
        clk.Size = UDim2.new(1,0,1,0)
        clk.BackgroundTransparency = 1
        clk.Text = ""
        clk.AutoButtonColor = false
        clk.ZIndex = 8
        clk.MouseButton1Click:Connect(function() toggleCarryMode() end)
    end

    mkSect(speedPage, "Auto SPEED")
    autoLeftSetVisual = mkToggle(speedPage, "Auto Left", function(on)
        autoLeftEnabled = on
        if on then startAutoLeft() else stopAutoLeft() end
        if mobSetAutoLeft then mobSetAutoLeft(on) end
    end)
    autoRightSetVisual = mkToggle(speedPage, "Auto Right", function(on)
        autoRightEnabled = on
        if on then startAutoRight() else stopAutoRight() end
        if mobSetAutoRight then mobSetAutoRight(on) end
    end)

    local combatPage = contentPages["Combat"]
    mkSect(combatPage, "Defense")
    setAntiBatVisual = mkToggle(combatPage, "Anti Bat", function(on)
        if on then startAntiBat() else stopAntiBat() end
    end)
    setAntiFlingVisual = mkToggle(combatPage, "Anti Fling", function(on)
        antiFlingEnabled = on
        if on then startAntiFling() else stopAntiFling() end
        saveAllSettings()
    end)
    if setAntiFlingVisual then setAntiFlingVisual(antiFlingEnabled) end
    setAntiRagVisual = mkToggle(combatPage, "Anti Ragdoll", function(on)
        if on then startAntiRagdollV2(); antiRagdollMode = "v2" else stopAntiRagdollV2(); antiRagdollMode = "off" end
        saveAllSettings()
    end)
    if setAntiRagVisual then setAntiRagVisual(antiRagdollMode == "v2") end
    setAntiDieVisual = mkToggle(combatPage, "Anti Die", function(on)
        antiDieEnabled = on
        if on then AntiDieModule.start() else AntiDieModule.stop() end
        saveAllSettings()
    end)
    if setAntiDieVisual then setAntiDieVisual(antiDieEnabled) end
    setUnwalkVisual = mkToggle(combatPage, "Unwalk", function(on)
        unwalkEnabled = on
        if on then startUnwalk() else stopUnwalk() end
    end)

    mkSect(combatPage, "Attack")
    autoBatSetVisual = mkToggle(combatPage, "Auto Bat", function(on)
        if on then enableAutoBat() else disableAutoBat() end
        if mobSetAutoBat then mobSetAutoBat(on) end
    end)
    do
        local row = mkRow(combatPage, 42)
        mkLabel(row, "Bat Aimbot Mode")
        batModeSelectorRef = mkSelector(row, BAT_AIMBOT_MODE, {"V1", "V2"}, function()
            setBatAimbotMode(BAT_AIMBOT_MODE == "V1" and "V2" or "V1")
        end)
    end
    do
        local row = mkRow(combatPage, 42)
        batSpeedRow = row
        mkLabel(row, "Bat Aimbot Speed")
        batSpeedBox = mkBox(row, BAT_AIMBOT_SPEED, 50, 56, function(v) if v > 0 and v <= 200 then BAT_AIMBOT_SPEED = v end end)
    end
    do
        local row = mkRow(combatPage, 42)
        batV2SpeedRow = row
        mkLabel(row, "Bat Aimbot V2 Speed")
        batV2SpeedBox = mkBox(row, BAT_AIM_V2_SPEED, 50, 56, function(v)
            BAT_AIM_V2_SPEED = _clamp(_floor(v + 0.5), 8, 120)
            if batV2SpeedBox then batV2SpeedBox.Text = tostring(BAT_AIM_V2_SPEED) end
        end)
    end
    do
        local row = mkRow(combatPage, 42)
        batV2LaggerRow = row
        mkLabel(row, "Bat Aimbot V2 Lagger Speed")
        batV2LaggerBox = mkBox(row, BAT_AIM_V2_LAGGER_SPEED, 50, 56, function(v)
            BAT_AIM_V2_LAGGER_SPEED = _clamp(_floor(v + 0.5), 8, 120)
            if batV2LaggerBox then batV2LaggerBox.Text = tostring(BAT_AIM_V2_LAGGER_SPEED) end
        end)
    end
    _batSyncModeUI()
    mkSect(combatPage, "Targeting")
    bodyLockSetVisual = mkToggle(combatPage, "Lock Enemy", function(on)
        bodyLockEnabled = on
        if on then
            if _blSuppressCount == 0 then startBodyLock() end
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
                if bodyLockRangeBox then bodyLockRangeBox.Text = tostring(bodyLockRange) end
            end
        end)
    end

    mkSect(combatPage, "Counters")
    setBatCounterVisual = mkToggle(combatPage, "Bat Counter", function(on)
        batCounterEnabled = on
        if on then startBatCounter() else stopBatCounter() end
    end)
    setMedusaVisual = mkToggle(combatPage, "Medusa Counter", function(on)
        medusaCounterEnabled = on
        if on then
            if LP.Character then setupMedusaCounter(LP.Character) else stopMedusaCounter() end
        else
            stopMedusaCounter()
        end
        if setMedusaVisual then setMedusaVisual(on) end
    end)

    mkSect(combatPage, "Drop")
    dropBrainrotSetVisual = mkToggle(combatPage, "Drop Brainrot", function(on)
        if on then
            executeDropWithToggle(function(v)
                dropBrainrotSetVisual(v)
                if mobSetDropBR then mobSetDropBR(v) end
            end)
        end
    end)
    setDropVisual = dropBrainrotSetVisual
    do
        local row = mkRow(combatPage, 42)
        mkLabel(row, "Drop Mode")
        dropModeBtnRef = mkSelector(row, dropMode == 1 and "Fling" or "Jump Drop", {"Fling", "Jump Drop"}, function(dir, update)
            if dropActive then stopDropBrainrot() end
            dropMode = dropMode == 1 and 2 or 1
            update(dropMode == 1 and "Fling" or "Jump Drop")
        end)
    end

    local visualPage = contentPages["Visuals"]
    mkSect(visualPage, "Interface")
    do
        local row = mkRow(visualPage, 42)
        mkLabel(row, "Background")
        local container = Instance.new("Frame", row)
        container.Size = UDim2.new(0, 176, 1, 0)
        container.Position = UDim2.new(1, -184, 0, 0)
        container.BackgroundTransparency = 1
        container.ZIndex = 8
        local leftBtn = Instance.new("TextButton", container)
        leftBtn.Size = UDim2.fromOffset(28, 26)
        leftBtn.Position = UDim2.new(0, 0, 0.5, -13)
        leftBtn.BackgroundColor3 = Color3.fromRGB(53, 53, 53)
        leftBtn.BackgroundTransparency = 0.08
        leftBtn.BorderSizePixel = 0
        leftBtn.Text = "<"
        leftBtn.TextColor3 = Color3.fromRGB(241, 241, 241)
        leftBtn.Font = Enum.Font.GothamBold
        leftBtn.TextSize = 14
        leftBtn.AutoButtonColor = false
        leftBtn.ZIndex = 9
        Instance.new("UICorner", leftBtn).CornerRadius = UDim.new(0, 7)
        local bgLabel = Instance.new("TextLabel", container)
        bgLabel.Size = UDim2.new(0, 112, 0, 26)
        bgLabel.Position = UDim2.new(0.5, -56, 0.5, -13)
        bgLabel.BackgroundTransparency = 1
        bgLabel.Text = backgroundMode
        bgLabel.TextColor3 = Color3.fromRGB(230, 230, 230)
        bgLabel.Font = Enum.Font.GothamBold
        bgLabel.TextSize = 11
        bgLabel.TextXAlignment = Enum.TextXAlignment.Center
        bgLabel.ZIndex = 9
        backgroundSelectorLabel = bgLabel
        local rightBtn = Instance.new("TextButton", container)
        rightBtn.Size = UDim2.fromOffset(28, 26)
        rightBtn.Position = UDim2.new(1, -28, 0.5, -13)
        rightBtn.BackgroundColor3 = Color3.fromRGB(53, 53, 53)
        rightBtn.BackgroundTransparency = 0.08
        rightBtn.BorderSizePixel = 0
        rightBtn.Text = ">"
        rightBtn.TextColor3 = Color3.fromRGB(241, 241, 241)
        rightBtn.Font = Enum.Font.GothamBold
        rightBtn.TextSize = 14
        rightBtn.AutoButtonColor = false
        rightBtn.ZIndex = 9
        Instance.new("UICorner", rightBtn).CornerRadius = UDim.new(0, 7)
        local options = {"None", "Background 1", "Background 2"}
        local function changeBackground(direction)
            local current = 1
            for i, opt in ipairs(options) do
                if opt == backgroundMode then current = i; break end
            end
            local nextIndex = current + direction
            if nextIndex < 1 then nextIndex = #options end
            if nextIndex > #options then nextIndex = 1 end
            applyBackgroundMode(options[nextIndex])
            if backgroundSelectorLabel then backgroundSelectorLabel.Text = backgroundMode end
            pcall(saveAllSettings)
        end
        leftBtn.MouseButton1Click:Connect(function() changeBackground(-1) end)
        rightBtn.MouseButton1Click:Connect(function() changeBackground(1) end)
        applyBackgroundMode(backgroundMode)
    end
    do
        local row = mkRow(visualPage, 42)
        local themeTitle = mkLabel(row, "Theme Color")
        themeTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
        local container = Instance.new("Frame", row)
        container.Size = UDim2.new(0, 176, 1, 0)
        container.Position = UDim2.new(1, -184, 0, 0)
        container.BackgroundTransparency = 1
        container.ZIndex = 8
        local function makeThemeArrow(text, x)
            local button = Instance.new("TextButton", container)
            button.Size = UDim2.fromOffset(28, 26)
            button.Position = UDim2.new(x, x == 0 and 0 or -28, 0.5, -13)
            button.BackgroundColor3 = getThemeColor():Lerp(Color3.new(0,0,0), 0.55)
            button.BorderSizePixel = 0
            button.Text = text
            button.TextColor3 = Color3.fromRGB(255,255,255)
            button.Font = Enum.Font.GothamBold
            button.TextSize = 14
            button.AutoButtonColor = false
            button.ZIndex = 9
            Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)
            local gradient = Instance.new("UIGradient", button)
            gradient.Name = "ThemeArrowShine"
            gradient.Color = activePinkShine()
            gradient.Rotation = 45
            setAnimatedActiveShine(gradient, true, 45)
            local outline = Instance.new("UIStroke", button)
            outline.Name = "ThemeArrowStroke"
            outline.Color = Color3.fromRGB(255,255,255)
            outline.Transparency = 0.55
            outline.Thickness = 1
            return button
        end
        local leftTheme = makeThemeArrow("<", 0)
        local rightTheme = makeThemeArrow(">", 1)
        local themeLabel = Instance.new("TextLabel", container)
        themeLabel.Name = "ThemeColorLabel"
        themeLabel.Size = UDim2.new(0, 112, 0, 26)
        themeLabel.Position = UDim2.new(0.5, -56, 0.5, -13)
        themeLabel.BackgroundTransparency = 1
        themeLabel.Text = currentColorTheme
        themeLabel.TextColor3 = getThemeColor()
        themeLabel.Font = Enum.Font.GothamBold
        themeLabel.TextSize = 11
        themeLabel.TextXAlignment = Enum.TextXAlignment.Center
        themeLabel.ZIndex = 9
        local themeLabelStroke = Instance.new("UIStroke", themeLabel)
        themeLabelStroke.Color = Color3.fromRGB(255,255,255)
        themeLabelStroke.Thickness = 0.45
        themeLabelStroke.Transparency = 0.58
        colorSelectorLabel = themeLabel
        local function changeTheme(direction)
            local current = 1
            for i, name in ipairs(THEME_ORDER) do
                if name == currentColorTheme then current = i; break end
            end
            local nextIndex = current + direction
            if nextIndex < 1 then nextIndex = #THEME_ORDER end
            if nextIndex > #THEME_ORDER then nextIndex = 1 end
            applyColorTheme(THEME_ORDER[nextIndex])
        end
        leftTheme.Activated:Connect(function() changeTheme(-1) end)
        rightTheme.Activated:Connect(function() changeTheme(1) end)
    end
    setLockUIVisual = mkToggle(visualPage, "Lock GUI", function(on) toggleLockUI(on) end)
    setHideButtonsVisual = mkToggle(visualPage, "Hide Button", function(on) toggleHideButtons(on) end)
    if setHideButtonsVisual then setHideButtonsVisual(hideButtonsEnabled) end

    mkSect(visualPage, "Display")
    do
        local row = mkRow(visualPage, 42)
        mkLabel(row, "UI Scale")
        uiScaleBox = mkBox(row, uiScaleValue, 50, 56, function(v)
            local n = _clamp(_floor(v+0.5), 50, 150)
            uiScaleValue = n
            if mainUIScale then mainUIScale.Scale = n/100 end
            if pbScale then pbScale.Scale = n/100 end
        end)
    end
    do
        local row = mkRow(visualPage, 42)
        mkLabel(row, "Button Scale")
        local box = mkBox(row, _floor(floatingButtonScale * 100), 50, 56, function(v)
            local val = _clamp(v, 50, 200)
            floatingButtonScale = val / 100
            applyFloatingButtonScale()
            saveAllSettings()
        end)
    end

    mkSect(visualPage, "Character")
    do
        local row = mkRow(visualPage, 42)
        mkLabel(row, "Anim Pack")
        local currentIndex = 1
        for i, entry in ipairs(ANIM_PACK_ORDER) do
            if entry[2] == currentAnimPack then currentIndex = i; break end
        end
        local container = Instance.new("Frame", row)
        container.Size = UDim2.new(0, 160, 1, 0)
        container.Position = UDim2.new(1, -168, 0, 0)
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
        leftBtn.Font = Enum.Font.FredokaOne
        leftBtn.TextSize = 13
        leftBtn.AutoButtonColor = false
        leftBtn.ZIndex = 9
        Instance.new("UICorner", leftBtn).CornerRadius = UDim.new(0, 7)
        animSelectorLabel = Instance.new("TextLabel", container)
        animSelectorLabel.Size = UDim2.new(0, 80, 0, 26)
        animSelectorLabel.Position = UDim2.new(0.5, -40, 0.5, -13)
        animSelectorLabel.BackgroundTransparency = 1
        animSelectorLabel.Text = ANIM_PACK_ORDER[currentIndex][2]
        animSelectorLabel.TextColor3 = WHITE
        animSelectorLabel.Font = Enum.Font.FredokaOne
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
        rightBtn.Font = Enum.Font.FredokaOne
        rightBtn.TextSize = 13
        rightBtn.AutoButtonColor = false
        rightBtn.ZIndex = 9
        Instance.new("UICorner", rightBtn).CornerRadius = UDim.new(0, 7)
        local function updateAnimSelector(direction)
            local idx = 1
            for i, entry in ipairs(ANIM_PACK_ORDER) do
                if entry[2] == currentAnimPack then idx = i; break end
            end
            local newIdx = idx + direction
            if newIdx < 1 then newIdx = #ANIM_PACK_ORDER end
            if newIdx > #ANIM_PACK_ORDER then newIdx = 1 end
            local packName = ANIM_PACK_ORDER[newIdx][2]
            if packName == "Off" then stopAnimPack() else startAnimPack(packName) end
        end
        leftBtn.MouseButton1Click:Connect(function() updateAnimSelector(-1) end)
        rightBtn.MouseButton1Click:Connect(function() updateAnimSelector(1) end)
    end
    do
        local row = mkRow(visualPage, 42)
        mkLabel(row, "Outfit")
        local container = Instance.new("Frame", row)
        container.Size = UDim2.new(0, 160, 1, 0)
        container.Position = UDim2.new(1, -168, 0, 0)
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
        leftBtn.Font = Enum.Font.FredokaOne
        leftBtn.TextSize = 13
        leftBtn.AutoButtonColor = false
        leftBtn.ZIndex = 9
        Instance.new("UICorner", leftBtn).CornerRadius = UDim.new(0, 7)
        outfitSelectorLabel = Instance.new("TextLabel", container)
        outfitSelectorLabel.Size = UDim2.new(0, 80, 0, 26)
        outfitSelectorLabel.Position = UDim2.new(0.5, -40, 0.5, -13)
        outfitSelectorLabel.BackgroundTransparency = 1
        outfitSelectorLabel.Text = OUTFITS[currentOutfitIndex].label
        outfitSelectorLabel.TextColor3 = WHITE
        outfitSelectorLabel.Font = Enum.Font.FredokaOne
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
        rightBtn.Font = Enum.Font.FredokaOne
        rightBtn.TextSize = 13
        rightBtn.AutoButtonColor = false
        rightBtn.ZIndex = 9
        Instance.new("UICorner", rightBtn).CornerRadius = UDim.new(0, 7)
        local function updateOutfit(direction)
            local newIdx = currentOutfitIndex + direction
            if newIdx < 1 then newIdx = #OUTFITS end
            if newIdx > #OUTFITS then newIdx = 1 end
            currentOutfitIndex = newIdx
            pcall(function() applyOutfitByIndex(currentOutfitIndex) end)
            if outfitSelectorLabel then outfitSelectorLabel.Text = OUTFITS[currentOutfitIndex].label end
            saveAllSettings()
        end
        leftBtn.MouseButton1Click:Connect(function() updateOutfit(-1) end)
        rightBtn.MouseButton1Click:Connect(function() updateOutfit(1) end)
    end

    do
        local row = mkRow(visualPage, 42)
        mkLabel(row, "Bat Skin")
        local container = Instance.new("Frame", row)
        container.Size = UDim2.new(0, 160, 1, 0)
        container.Position = UDim2.new(1, -168, 0, 0)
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
        leftBtn.Font = Enum.Font.FredokaOne
        leftBtn.TextSize = 13
        leftBtn.AutoButtonColor = false
        leftBtn.ZIndex = 9
        Instance.new("UICorner", leftBtn).CornerRadius = UDim.new(0, 7)
        batSkinSelectorLabel = Instance.new("TextLabel", container)
        batSkinSelectorLabel.Size = UDim2.new(0, 96, 0, 26)
        batSkinSelectorLabel.Position = UDim2.new(0.5, -48, 0.5, -13)
        batSkinSelectorLabel.BackgroundTransparency = 1
        batSkinSelectorLabel.Text = currentBatSkin
        batSkinSelectorLabel.TextColor3 = WHITE
        batSkinSelectorLabel.Font = Enum.Font.FredokaOne
        batSkinSelectorLabel.TextSize = 12
        batSkinSelectorLabel.TextXAlignment = Enum.TextXAlignment.Center
        batSkinSelectorLabel.ZIndex = 9
        local rightBtn = Instance.new("TextButton", container)
        rightBtn.Size = UDim2.new(0, 28, 0, 26)
        rightBtn.Position = UDim2.new(1, -28, 0.5, -13)
        rightBtn.BackgroundColor3 = INP
        rightBtn.BackgroundTransparency = 0.7
        rightBtn.BorderSizePixel = 0
        rightBtn.Text = ">"
        rightBtn.TextColor3 = WHITE
        rightBtn.Font = Enum.Font.FredokaOne
        rightBtn.TextSize = 13
        rightBtn.AutoButtonColor = false
        rightBtn.ZIndex = 9
        Instance.new("UICorner", rightBtn).CornerRadius = UDim.new(0, 7)
        local function updateBatSkinSelector(direction)
            local idx = 1
            for i, name in ipairs(BAT_SKIN_LIST) do
                if name == currentBatSkin then idx = i break end
            end
            local newIdx = idx + direction
            if newIdx < 1 then newIdx = #BAT_SKIN_LIST end
            if newIdx > #BAT_SKIN_LIST then newIdx = 1 end
            setBatSkin(BAT_SKIN_LIST[newIdx])
        end
        leftBtn.MouseButton1Click:Connect(function() updateBatSkinSelector(-1) end)
        rightBtn.MouseButton1Click:Connect(function() updateBatSkinSelector(1) end)
    end

    do
        local row = mkRow(visualPage, 42)
        mkLabel(row, "Headless")
        local options = {"Off", "On"}
        setOutfitHeadlessVisual = mkSelector(row, OUTFIT_HEADLESS and "On" or "Off", options, function(direction, updateLabel)
            local current = OUTFIT_HEADLESS and 2 or 1
            local nextIndex = current + direction
            if nextIndex < 1 then nextIndex = #options end
            if nextIndex > #options then nextIndex = 1 end
            OUTFIT_HEADLESS = (options[nextIndex] == "On")
            updateLabel(options[nextIndex])
            pcall(function() applyOutfitByIndex(currentOutfitIndex) end)
            pcall(saveAllSettings)
        end)
    end

    do
        local row = mkRow(visualPage, 42)
        mkLabel(row, "Korblox")
        local options = {"None", "Left", "Right", "Both"}
        local defaultLabel = "None"
        if OUTFIT_KORBLOX == "left" then defaultLabel = "Left"
        elseif OUTFIT_KORBLOX == "right" then defaultLabel = "Right"
        elseif OUTFIT_KORBLOX == "both" then defaultLabel = "Both" end
        setOutfitKorbloxVisual = mkSelector(row, defaultLabel, options, function(direction, updateLabel)
            local current = 1
            for i, opt in ipairs(options) do
                local cur = "None"
                if OUTFIT_KORBLOX == "left" then cur = "Left"
                elseif OUTFIT_KORBLOX == "right" then cur = "Right"
                elseif OUTFIT_KORBLOX == "both" then cur = "Both" end
                if opt == cur then current = i; break end
            end
            local nextIndex = current + direction
            if nextIndex < 1 then nextIndex = #options end
            if nextIndex > #options then nextIndex = 1 end
            local chosen = options[nextIndex]
            if chosen == "None" then OUTFIT_KORBLOX = "none"
            elseif chosen == "Left" then OUTFIT_KORBLOX = "left"
            elseif chosen == "Right" then OUTFIT_KORBLOX = "right"
            elseif chosen == "Both" then OUTFIT_KORBLOX = "both" end
            updateLabel(chosen)
            pcall(function() applyOutfitByIndex(currentOutfitIndex) end)
            pcall(saveAllSettings)
        end)
    end

    mkSect(visualPage, "Effects")
    setVividVisual = mkToggle(visualPage, "Vivid Graphics", function(on)
        toggleVividGraphics(on)
        if setVividVisual then setVividVisual(on) end
    end)
    if setVividVisual then setVividVisual(vividGraphicsEnabled) end
    do
        local row = mkRow(visualPage, 42)
        mkLabel(row, "Stretch Rez")
        local stretchPill, stretchDot = mkPill(row, 48)
        local stretchOn = false
        local function setStretch(s)
            stretchOn = s
            animPill(stretchPill, stretchDot, s)
            if s then enableStretch() else disableStretch() end
            stretchEnabled = s
        end
        local stretchClk = Instance.new("TextButton", stretchPill)
        stretchClk.Size = UDim2.new(1,0,1,0)
        stretchClk.BackgroundTransparency = 1
        stretchClk.Text = ""
        stretchClk.AutoButtonColor = false
        stretchClk.ZIndex = 10
        stretchClk.MouseButton1Click:Connect(function() setStretch(not stretchOn) end)
        _G.stretchToggleSetter = setStretch
    end
    setAntiLagVisual = mkToggle(visualPage, "Anti Lag", function(on)
        if on then enableAntiLag() else disableAntiLag() end
    end)
    do
        local row = mkRow(visualPage, 42)
        mkLabel(row, "Sky Theme")
        local container = Instance.new("Frame", row)
        container.Size = UDim2.new(0, 160, 1, 0)
        container.Position = UDim2.new(1, -168, 0, 0)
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
        leftBtn.Font = Enum.Font.FredokaOne
        leftBtn.TextSize = 13
        leftBtn.AutoButtonColor = false
        leftBtn.ZIndex = 9
        Instance.new("UICorner", leftBtn).CornerRadius = UDim.new(0, 7)
        skySelectorLabel = Instance.new("TextLabel", container)
        skySelectorLabel.Size = UDim2.new(0, 96, 0, 26)
        skySelectorLabel.Position = UDim2.new(0.5, -48, 0.5, -13)
        skySelectorLabel.BackgroundTransparency = 1
        skySelectorLabel.Text = skyTheme
        skySelectorLabel.TextColor3 = WHITE
        skySelectorLabel.Font = Enum.Font.FredokaOne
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
        rightBtn.Font = Enum.Font.FredokaOne
        rightBtn.TextSize = 13
        rightBtn.AutoButtonColor = false
        rightBtn.ZIndex = 9
        Instance.new("UICorner", rightBtn).CornerRadius = UDim.new(0, 7)
        local function updateSkySelector(direction)
            local idx = 1
            for i, name in ipairs(SKY_PRESETS_LIST) do
                if name == skyTheme then idx = i; break end
            end
            local newIdx = idx + direction
            if newIdx < 1 then newIdx = #SKY_PRESETS_LIST end
            if newIdx > #SKY_PRESETS_LIST then newIdx = 1 end
            local name = SKY_PRESETS_LIST[newIdx]
            skyTheme = name
            pcall(applyCustomSky, name)
            if skySelectorLabel then skySelectorLabel.Text = name end
            pcall(saveAllSettings)
        end
        leftBtn.MouseButton1Click:Connect(function() updateSkySelector(-1) end)
        rightBtn.MouseButton1Click:Connect(function() updateSkySelector(1) end)
    end

    mkSect(visualPage, "Overlays")
    setESPVIsual = mkToggle(visualPage, "Player ESP", function(on) toggleESP(on) end)
    setESPLineVisual = mkToggle(visualPage, "ESP Line", function(on)
        if on then startESPLine() else stopESPLine() end
    end)

    local configPage = contentPages["Settings"]
    mkSect(configPage, "Steal Settings")

    do
        local row = mkRow(configPage, 42)
        mkLabel(row, "Auto Steal Mode")
        local holder = Instance.new("Frame", row)
        holder.Name = "StealModeSelector"
        holder.BackgroundColor3 = Color3.fromRGB(6, 2, 15)
        holder.BackgroundTransparency = 0.15
        holder.Size = UDim2.new(0, 120, 0, 30)
        holder.Position = UDim2.new(1, -130, 0.5, -15)
        holder.BorderSizePixel = 0
        holder.ClipsDescendants = true
        holder.ZIndex = 8
        Instance.new("UICorner", holder).CornerRadius = UDim.new(0, 9)

        local holderStroke = Instance.new("UIStroke", holder)
        holderStroke.Color = getThemeColor()
        holderStroke.Thickness = 1
        holderStroke.Transparency = 0.35

        local slide = Instance.new("Frame", holder)
        slide.Name = "SelectedSlide"
        slide.BackgroundColor3 = Color3.fromRGB(68, 68, 68)
        slide.BackgroundTransparency = 0.15
        slide.Size = UDim2.new(0.5, -3, 1, -4)
        slide.Position = UDim2.new(0, 2, 0, 2)
        slide.BorderSizePixel = 0
        slide.ZIndex = 9
        Instance.new("UICorner", slide).CornerRadius = UDim.new(0, 8)

        local slideGrad = Instance.new("UIGradient", slide)
        slideGrad.Color = youtGradient(Color3.fromRGB(68, 68, 68))
        slideGrad.Rotation = 0

        local slideStroke = Instance.new("UIStroke", slide)
        slideStroke.Color = getThemeColor():Lerp(Color3.new(1,1,1), 0.25)
        slideStroke.Thickness = 1.2
        slideStroke.Transparency = 0.1

        local v1Text = Instance.new("TextLabel", holder)
        v1Text.Name = "StealModeV1Label"
        v1Text.BackgroundTransparency = 1
        v1Text.Text = "V1"
        v1Text.TextColor3 = Color3.fromRGB(218, 218, 218)
        v1Text.Font = Enum.Font.FredokaOne
        v1Text.TextSize = 13
        v1Text.Size = UDim2.new(0.5, 0, 1, 0)
        v1Text.Position = UDim2.new(0, 0, 0, 0)
        v1Text.ZIndex = 10

        local v2Text = Instance.new("TextLabel", holder)
        v2Text.Name = "StealModeV2Label"
        v2Text.BackgroundTransparency = 1
        v2Text.Text = "V2"
        v2Text.TextColor3 = Color3.fromRGB(111, 111, 111)
        v2Text.Font = Enum.Font.FredokaOne
        v2Text.TextSize = 13
        v2Text.Size = UDim2.new(0.5, 0, 1, 0)
        v2Text.Position = UDim2.new(0.5, 0, 0, 0)
        v2Text.ZIndex = 10

        local v1Click = Instance.new("TextButton", holder)
        v1Click.BackgroundTransparency = 1
        v1Click.Text = ""
        v1Click.AutoButtonColor = false
        v1Click.Size = UDim2.new(0.5, 0, 1, 0)
        v1Click.Position = UDim2.new(0, 0, 0, 0)
        v1Click.ZIndex = 11

        local v2Click = Instance.new("TextButton", holder)
        v2Click.BackgroundTransparency = 1
        v2Click.Text = ""
        v2Click.AutoButtonColor = false
        v2Click.Size = UDim2.new(0.5, 0, 1, 0)
        v2Click.Position = UDim2.new(0.5, 0, 0, 0)
        v2Click.ZIndex = 11

        local function setStealModeVisual(mode)
            local onV2 = (mode == "V2")
            TS:Create(slide, TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Position = onV2 and UDim2.new(0.5, 1, 0, 2) or UDim2.new(0, 2, 0, 2)
            }):Play()
            local theme = getThemeColor()
            local inactiveText = theme:Lerp(Color3.new(1,1,1), 0.34)
            TS:Create(v1Text, TweenInfo.new(0.18), {
                TextColor3 = onV2 and inactiveText or Color3.fromRGB(255,255,255)
            }):Play()
            TS:Create(v2Text, TweenInfo.new(0.18), {
                TextColor3 = onV2 and Color3.fromRGB(255,255,255) or inactiveText
            }):Play()
        end

        local function changeMode(mode)
            local newMode = (mode == "V2") and "V2" or "V1"
            if newMode == selectedStealMode then return end
            selectedStealMode = newMode
            if selectedStealMode == "V2" then
                CONFIG.STEAL_RANGE = 60
                Steal.StealRadius = 60
                if radInput then radInput.Text = "60" end
            end
            setStealModeVisual(selectedStealMode)
            if CONFIG.AUTO_STEAL_ENABLED then pcall(startAutoSteal) end
            saveAllSettings()
        end

        v1Click.MouseButton1Click:Connect(function() changeMode("V1") end)
        v2Click.MouseButton1Click:Connect(function() changeMode("V2") end)

        _G._youtStealSlide = slide
        _G._youtStealModeSetter = setStealModeVisual
        setStealModeVisual(selectedStealMode)
    end

    do
        local row = mkRow(configPage, 42)
        mkLabel(row, "Steal Radius")
        radInput = mkBox(row, CONFIG.STEAL_RANGE, 50, 56, function(v)
            if v and v >= 5 and v <= 300 then
                CONFIG.STEAL_RANGE = _floor(v+0.5)
                Steal.StealRadius = CONFIG.STEAL_RANGE
                radInput.Text = tostring(CONFIG.STEAL_RANGE)
                saveAllSettings()
            end
        end)
    end

    mkSect(configPage, "Management")
    setLockUISettingsVisual = mkToggle(configPage, "Lock UI", function(on) toggleLockUI(on) end)
    if setLockUISettingsVisual then setLockUISettingsVisual(uiLocked) end
    setInstaGrab = mkToggle(configPage, "Auto Steal", function(on)
        CONFIG.AUTO_STEAL_ENABLED = on
        if on then pcall(startAutoSteal) else stopAutoSteal() end
        updateProgressBarVisibility()
    end)
    do
        local row = mkRow(configPage, 44)
        row.Size = UDim2.new(1, 0, 0, 44)
        local saveBtn = Instance.new("TextButton", row)
        saveBtn.Size = UDim2.new(1, -12, 0.8, 0)
        saveBtn.Position = UDim2.new(0, 6, 0.1, 0)
        saveBtn.BackgroundColor3 = getThemeColor():Lerp(Color3.new(0,0,0), 0.76)
        saveBtn.BorderSizePixel = 0
        saveBtn.Text = "SAVE SETTINGS"
        saveBtn.TextColor3 = Color3.fromRGB(175, 175, 175)
        saveBtn.Font = Enum.Font.FredokaOne
        saveBtn.TextSize = 14
        saveBtn.AutoButtonColor = false
        saveBtn.ZIndex = 8
        Instance.new("UICorner", saveBtn).CornerRadius = UDim.new(0, 8)
        local saveStroke = Instance.new("UIStroke", saveBtn)
        saveStroke.Color = getThemeColor()
        saveStroke.Thickness = 1.5
        saveStroke.Transparency = 0.4
        saveBtn.MouseEnter:Connect(function()
            TS:Create(saveBtn, TweenInfo.new(0.15), {BackgroundColor3 = getThemeColor():Lerp(Color3.new(0,0,0), 0.42)}):Play()
            TS:Create(saveBtn, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(255,255,255)}):Play()
        end)
        saveBtn.MouseLeave:Connect(function()
            TS:Create(saveBtn, TweenInfo.new(0.15), {BackgroundColor3 = getThemeColor():Lerp(Color3.new(0,0,0), 0.76)}):Play()
            TS:Create(saveBtn, TweenInfo.new(0.15), {TextColor3 = getThemeColor():Lerp(Color3.new(1,1,1), 0.34)}):Play()
        end)
        saveBtn.MouseButton1Click:Connect(function()
            local ok = saveAllSettings(true)
            saveBtn.Text = ok and "SAVED" or "ERROR"
            task.delay(1.2, function()
                if saveBtn and saveBtn.Parent then saveBtn.Text = "SAVE SETTINGS" end
            end)
        end)
    end
    do
        local row = mkRow(configPage, 44)
        row.Size = UDim2.new(1, 0, 0, 44)
        local resetPosBtn = Instance.new("TextButton", row)
        resetPosBtn.Size = UDim2.new(1, -12, 0.8, 0)
        resetPosBtn.Position = UDim2.new(0, 6, 0.1, 0)
        resetPosBtn.BackgroundColor3 = getThemeColor():Lerp(Color3.new(0,0,0), 0.76)
        resetPosBtn.BorderSizePixel = 0
        resetPosBtn.Text = "RESET POSITIONS"
        resetPosBtn.TextColor3 = Color3.fromRGB(175, 175, 175)
        resetPosBtn.Font = Enum.Font.FredokaOne
        resetPosBtn.TextSize = 14
        resetPosBtn.AutoButtonColor = false
        resetPosBtn.ZIndex = 8
        Instance.new("UICorner", resetPosBtn).CornerRadius = UDim.new(0, 8)
        local resetStroke = Instance.new("UIStroke", resetPosBtn)
        resetStroke.Color = getThemeColor()
        resetStroke.Thickness = 1.5
        resetStroke.Transparency = 0.4
        resetPosBtn.MouseEnter:Connect(function()
            TS:Create(resetPosBtn, TweenInfo.new(0.15), {BackgroundColor3 = getThemeColor():Lerp(Color3.new(0,0,0), 0.42)}):Play()
            TS:Create(resetPosBtn, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(255,255,255)}):Play()
        end)
        resetPosBtn.MouseLeave:Connect(function()
            TS:Create(resetPosBtn, TweenInfo.new(0.15), {BackgroundColor3 = getThemeColor():Lerp(Color3.new(0,0,0), 0.76)}):Play()
            TS:Create(resetPosBtn, TweenInfo.new(0.15), {TextColor3 = getThemeColor():Lerp(Color3.new(1,1,1), 0.34)}):Play()
        end)
        local resetDebounce = false
        resetPosBtn.MouseButton1Click:Connect(function()
            if resetDebounce then return end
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
        delBtn.BackgroundColor3 = getThemeColor():Lerp(Color3.new(0,0,0), 0.76)
        delBtn.BorderSizePixel = 0
        delBtn.Text = "RESET ALL SETTINGS"
        delBtn.TextColor3 = Color3.fromRGB(175, 175, 175)
        delBtn.Font = Enum.Font.FredokaOne
        delBtn.TextSize = 14
        delBtn.AutoButtonColor = false
        delBtn.ZIndex = 8
        Instance.new("UICorner", delBtn).CornerRadius = UDim.new(0, 8)
        local delStroke = Instance.new("UIStroke", delBtn)
        delStroke.Color = getThemeColor()
        delStroke.Thickness = 1.5
        delStroke.Transparency = 0.4
        delBtn.MouseEnter:Connect(function()
            TS:Create(delBtn, TweenInfo.new(0.15), {BackgroundColor3 = getThemeColor():Lerp(Color3.new(0,0,0), 0.42)}):Play()
            TS:Create(delBtn, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(255,255,255)}):Play()
        end)
        delBtn.MouseLeave:Connect(function()
            TS:Create(delBtn, TweenInfo.new(0.15), {BackgroundColor3 = getThemeColor():Lerp(Color3.new(0,0,0), 0.76)}):Play()
            TS:Create(delBtn, TweenInfo.new(0.15), {TextColor3 = getThemeColor():Lerp(Color3.new(1,1,1), 0.34)}):Play()
        end)
        local deleteState = 0
        local originalDeleteText = "RESET ALL SETTINGS"
        local delDebounce = false
        delBtn.MouseButton1Click:Connect(function()
            if delDebounce then return end
            if deleteState == 0 then
                deleteState = 1
                delBtn.Text = "CONFIRM?"
                delBtn.BackgroundColor3 = getThemeColor():Lerp(Color3.new(0,0,0), 0.30)
                delBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
                task.delay(2, function()
                    if delBtn and delBtn.Parent and deleteState == 1 then
                        deleteState = 0
                        delBtn.Text = originalDeleteText
                        delBtn.BackgroundColor3 = getThemeColor():Lerp(Color3.new(0,0,0), 0.76)
                        delBtn.TextColor3 = getThemeColor():Lerp(Color3.new(1,1,1), 0.34)
                    end
                end)
            elseif deleteState == 1 then
                delDebounce = true
                local invoked, success = pcall(resetToFactoryDefaults)
                success = invoked and success
                delBtn.Text = success and "SETTINGS RESET" or "ERROR"
                delBtn.BackgroundColor3 = getThemeColor():Lerp(Color3.new(0,0,0), 0.76)
                delBtn.TextColor3 = getThemeColor():Lerp(Color3.new(1,1,1), 0.34)
                deleteState = 0
                task.delay(1.5, function()
                    if delBtn and delBtn.Parent then
                        delBtn.Text = originalDeleteText
                        delBtn.BackgroundColor3 = getThemeColor():Lerp(Color3.new(0,0,0), 0.76)
                        delBtn.TextColor3 = getThemeColor():Lerp(Color3.new(1,1,1), 0.34)
                        delDebounce = false
                    end
                end)
            end
        end)
    end

    local keyPage = contentPages["Keybinds"]
    mkSect(keyPage, "Keybinds")
    do
        local resetRow = mkRow(keyPage, 40)
        mkLabel(resetRow, "Reset All Keybinds")
        local resetBtn = Instance.new("TextButton", resetRow)
        resetBtn.Size = UDim2.new(0, 92, 0, 24)
        resetBtn.Position = UDim2.new(1, -100, 0.5, -12)
        resetBtn.BackgroundColor3 = Color3.fromRGB(20, 8, 40)
        resetBtn.BorderSizePixel = 0
        resetBtn.Text = "RESET"
        resetBtn.TextColor3 = Color3.fromRGB(175, 175, 175)
        resetBtn.Font = Enum.Font.FredokaOne
        resetBtn.TextSize = 12
        resetBtn.ZIndex = 9
        Instance.new("UICorner", resetBtn).CornerRadius = UDim.new(0, 7)
        resetBtn.MouseButton1Click:Connect(function()
            for key, value in pairs(DEFAULT_KB) do
                if KB[key] then KB[key].kb = value.kb; KB[key].gp = value.gp end
            end
            for _, ref in ipairs(keyButtonRefs) do
                local entry = ref.entry
                ref.btn.Text = (entry.gp and entry.gp.Name) or (entry.kb and entry.kb.Name) or "None"
            end
            resetBtn.Text = "RESET"
            task.defer(function() saveAllSettings(true) end)
            task.delay(1, function()
                if resetBtn and resetBtn.Parent then resetBtn.Text = "RESET" end
            end)
        end)
    end

    mkSect(keyPage, "SPEED")
    addKeybindRow(keyPage, "Carry Mode", KB.CarryToggle)
    addKeybindRow(keyPage, "Lagger Mode", KB.LaggerMode)
    addKeybindRow(keyPage, "Auto Left", KB.AutoLeft)
    addKeybindRow(keyPage, "Auto Right", KB.AutoRight)

    mkSect(keyPage, "Combat")
    addKeybindRow(keyPage, "Auto Bat", KB.AutoBat)

    mkSect(keyPage, "Utility")
    addKeybindRow(keyPage, "Drop Brainrot", KB.DropBrainrot)
    addKeybindRow(keyPage, "Insta Reset", KB.InstaReset)
    addKeybindRow(keyPage, "TP Down", KB.TPFloor)
    addKeybindRow(keyPage, "Hide GUI", KB.GuiHide)

    local spacer = Instance.new("Frame", keyPage)
    spacer.Size = UDim2.new(1, 0, 0, 16)
    spacer.BackgroundTransparency = 1
    spacer.LayoutOrder = getNextOrder(keyPage)
    spacer.ZIndex = 7

    pbFrame = Instance.new("Frame", gui)
    pbFrame.Name = "YoutAutoGrabBar"
    pbFrame.Size = UDim2.new(0, 440, 0, 56)
    pbFrame.Position = UDim2.new(0.5, -220, 0.80, 0)
    pbFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    pbFrame.BackgroundTransparency = 0.02
    pbFrame.BorderSizePixel = 0
    pbFrame.Active = true
    pbFrame.Visible = CONFIG.AUTO_STEAL_ENABLED
    pbFrame.ZIndex = 500
    pbFrame.ClipsDescendants = true
    Instance.new("UICorner", pbFrame).CornerRadius = UDim.new(0, 28)

    pbScale = Instance.new("UIScale", pbFrame)
    pbScale.Scale = uiScaleValue / 100

    if savedProgressBarPos then
        pbFrame.Position = UDim2.new(
            savedProgressBarPos.XScale or 0.5,
            savedProgressBarPos.XOffset or -220,
            savedProgressBarPos.YScale or 0.80,
            savedProgressBarPos.YOffset or 0
        )
    end

    local pbOuterStroke = Instance.new("UIStroke", pbFrame)
    pbOuterStroke.Name = "OuterStroke"
    pbOuterStroke.Color = Color3.fromRGB(220, 220, 220)
    pbOuterStroke.Thickness = 1.8
    pbOuterStroke.Transparency = 0.05
    pbOuterStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    -- Left section: inset pill track, fill grows from left to right.
    local pbBarBg = Instance.new("Frame", pbFrame)
    pbBarBg.Name = "BarBg"
    pbBarBg.Size = UDim2.new(0.58, -16, 1, -12)
    pbBarBg.Position = UDim2.new(0, 8, 0, 6)
    pbBarBg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    pbBarBg.BorderSizePixel = 0
    pbBarBg.ClipsDescendants = true
    pbBarBg.ZIndex = 501
    Instance.new("UICorner", pbBarBg).CornerRadius = UDim.new(1, 0)

    local trackStroke = Instance.new("UIStroke", pbBarBg)
    trackStroke.Name = "TrackStroke"
    trackStroke.Color = Color3.fromRGB(205, 205, 205)
    trackStroke.Thickness = 1.5
    trackStroke.Transparency = 0.08

    progressFill = Instance.new("Frame", pbBarBg)
    progressFill.Name = "ProgressFill"
    progressFill.Size = UDim2.new(0, 0, 1, 0)
    progressFill.Position = UDim2.new(0, 0, 0, 0)
    progressFill.BackgroundColor3 = Color3.fromRGB(190, 190, 190)
    progressFill.BorderSizePixel = 0
    progressFill.ClipsDescendants = true
    progressFill.ZIndex = 502
    Instance.new("UICorner", progressFill).CornerRadius = UDim.new(1, 0)

    local fillGrad = Instance.new("UIGradient", progressFill)
    fillGrad.Name = "FillGrad"
    fillGrad.Rotation = 90
    fillGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(235, 235, 235)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(135, 135, 135)),
    })

    local stealLabel = Instance.new("TextLabel", progressFill)
    stealLabel.Name = "StealLabel"
    stealLabel.Size = UDim2.new(1, -8, 1, 0)
    stealLabel.Position = UDim2.new(0, 4, 0, 0)
    stealLabel.BackgroundTransparency = 1
    stealLabel.Text = "STEAL"
    stealLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    stealLabel.Font = Enum.Font.GothamBlack
    stealLabel.TextSize = 11
    stealLabel.TextScaled = false
    stealLabel.TextXAlignment = Enum.TextXAlignment.Center
    stealLabel.TextYAlignment = Enum.TextYAlignment.Center
    stealLabel.TextStrokeColor3 = Color3.fromRGB(50, 50, 50)
    stealLabel.TextStrokeTransparency = 0.45
    stealLabel.ZIndex = 504

    progressPct = Instance.new("TextLabel", pbBarBg)
    progressPct.Name = "ProgressPercent"
    progressPct.Size = UDim2.new(0, 58, 1, 0)
    progressPct.Position = UDim2.new(1, -66, 0, 0)
    progressPct.BackgroundTransparency = 1
    progressPct.Text = "0%"
    progressPct.TextColor3 = Color3.fromRGB(245, 245, 245)
    progressPct.Font = Enum.Font.GothamBold
    progressPct.TextSize = 14
    progressPct.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    progressPct.TextStrokeTransparency = 0.45
    progressPct.TextXAlignment = Enum.TextXAlignment.Right
    progressPct.TextYAlignment = Enum.TextYAlignment.Center
    progressPct.ZIndex = 505

    -- Vertical divider and right-side live performance readout.
    local pbDivider = Instance.new("Frame", pbFrame)
    pbDivider.Name = "InfoDivider"
    pbDivider.Size = UDim2.new(0, 1, 1, -2)
    pbDivider.Position = UDim2.new(0.58, 0, 0, 1)
    pbDivider.BackgroundColor3 = Color3.fromRGB(205, 205, 205)
    pbDivider.BackgroundTransparency = 0.2
    pbDivider.BorderSizePixel = 0
    pbDivider.ZIndex = 505

    local infoText = Instance.new("TextLabel", pbFrame)
    infoText.Name = "InfoText"
    infoText.Size = UDim2.new(0.42, -12, 1, 0)
    infoText.Position = UDim2.new(0.58, 7, 0, 0)
    infoText.BackgroundTransparency = 1
    infoText.Text = "-- FPS | --ms | R:8"
    infoText.TextColor3 = Color3.fromRGB(225, 225, 225)
    infoText.Font = Enum.Font.GothamBold
    infoText.TextSize = 13
    infoText.TextScaled = true
    infoText.TextXAlignment = Enum.TextXAlignment.Center
    infoText.TextYAlignment = Enum.TextYAlignment.Center
    infoText.ZIndex = 506

    -- Keep compatibility with existing theme code that looks up these names.
    local fpsNeon = Instance.new("TextLabel", pbFrame)
    fpsNeon.Name = "FPSNeon"
    fpsNeon.Size = UDim2.new(0, 1, 0, 1)
    fpsNeon.Position = UDim2.new(0, -10, 0, -10)
    fpsNeon.BackgroundTransparency = 1
    fpsNeon.Text = "-- FPS"
    fpsNeon.TextColor3 = Color3.fromRGB(225, 225, 225)
    fpsNeon.Visible = false

    local pingNeon = Instance.new("TextLabel", pbFrame)
    pingNeon.Name = "PingNeon"
    pingNeon.Size = UDim2.new(0, 1, 0, 1)
    pingNeon.Position = UDim2.new(0, -10, 0, -10)
    pingNeon.BackgroundTransparency = 1
    pingNeon.Text = "-- MS"
    pingNeon.TextColor3 = Color3.fromRGB(225, 225, 225)
    pingNeon.Visible = false

    task.spawn(function()
        local lastFrame = _tick()
        local fpsSamples = {}
        local fpsAvg = 60
        RunService.RenderStepped:Connect(function()
            local now = _tick()
            local dt = now - lastFrame
            lastFrame = now
            if dt > 0 then
                table.insert(fpsSamples, 1 / dt)
                if #fpsSamples > 30 then table.remove(fpsSamples, 1) end
                local sum = 0
                for _, v in ipairs(fpsSamples) do sum = sum + v end
                fpsAvg = sum / #fpsSamples
            end
        end)
        while pbFrame and pbFrame.Parent do
            local ping = 0
            pcall(function() ping = LP:GetNetworkPing() * 1000 end)
            if fpsNeon then fpsNeon.Text = string.format("%d FPS", _floor(fpsAvg + 0.5)) end
            if pingNeon then pingNeon.Text = string.format("%d MS", _floor(ping + 0.5)) end
            if infoText and infoText.Parent then
                infoText.Text = string.format("%d FPS | %dms | R:8", _floor(fpsAvg + 0.5), _floor(ping + 0.5))
            end
            task.wait(0.75)
        end
    end)

    drag(pbFrame)
end

function createMobilePanel()
    local panel = Instance.new("ScreenGui")
    if type(_G.__MVPIntroHoldGui)=="function"then _G.__MVPIntroHoldGui(panel)end
    panel.Name = "YoutMobilePanel"
    panel.ResetOnSpawn = false
    panel.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(panel) end end)
    local okPanel = pcall(function() panel.Parent = game:GetService("CoreGui") end)
    if not okPanel then panel.Parent = LP:WaitForChild("PlayerGui") end

    local BTN_W, BTN_H = 76, 50
    local buttons = {}
    local buttonNames = {"DropBR", "AutoLeft", "AutoBat", "AutoRight", "TpDown", "Carry", "Lagger1", "Lagger2"}
    local buttonTexts = {"DROP\nBR", "AUTO\nLEFT", "BAT\nV1", "AUTO\nRIGHT", "TP\nDOWN", "CARRY\nSPD", "LAGGER\nNORMAL", "LAGGER\nCARRY"}

    local function createButton(name, text, order, isToggle, callback)
        local btn = Instance.new("TextButton", panel)
        btn.Name = name
        btn.Size = UDim2.new(0, BTN_W, 0, BTN_H)
        btn.BackgroundColor3 = Color3.fromRGB(0,0,0)
        btn.BorderSizePixel = 0
        btn.Text = ""
        btn.AutoButtonColor = false
        btn.ZIndex = 10

        local savedPos = savedButtonPositions[name]
        if savedPos then
            btn.Position = UDim2.new(0, savedPos.X or 0, 0, savedPos.Y or 0)
        else
            local defX, defY = getDefaultButtonPosition(name)
            btn.Position = UDim2.new(0, defX, 0, defY)
        end

        btn.BackgroundColor3 = Color3.fromRGB(255,255,255)
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 12)

        local bgGrad = Instance.new("UIGradient", btn)
        bgGrad.Name = "BtnGrad"
        bgGrad.Rotation = 90
        bgGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(20, 8, 35)),
            ColorSequenceKeypoint.new(0.45, Color3.fromRGB(10, 3, 20)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(0, 0, 0)),
        })

        local stroke = Instance.new("UIStroke", btn)
        stroke.Color = Color3.fromRGB(38, 38, 38)
        stroke.Thickness = 1
        stroke.Transparency = 0.55
        stroke.Name = "NormalStroke"

        local label = Instance.new("TextLabel", btn)
        label.Name = "TextLabel"
        label.Size = UDim2.new(1, 0, 1, 0)
        label.BackgroundTransparency = 1
        label.Text = text
        label.TextColor3 = Color3.fromRGB(175, 175, 175)
        label.Font = Enum.Font.FredokaOne
        label.TextSize = 10
        label.TextWrapped = true
        label.ZIndex = 11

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

        local function onInputBegan(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true; hasMoved = false; movedDistance = 0
                dragStart = input.Position; startPos = btn.Position
                _isDraggingButton = true
            end
        end
        local function onInputChanged(input)
            if not dragging then return end
            if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                local delta = input.Position - dragStart
                movedDistance = delta.Magnitude
                if not uiLocked then
                    hasMoved = true
                    btn.Position = UDim2.new(0, startPos.X.Offset + delta.X, 0, startPos.Y.Offset + delta.Y)
                end
            end
        end
        local function onInputEnded(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                if dragging then
                    if movedDistance < 12 then
                        if isToggle then
                            if callback then callback(setActive) end
                        else
                            if callback then callback(setActive, active) end
                        end
                    elseif not uiLocked and hasMoved then
                        savedButtonPositions[name] = {X = btn.Position.X.Offset, Y = btn.Position.Y.Offset}
                        task.defer(function() pcall(saveAllSettings) end)
                    end
                    dragging = false; hasMoved = false
                    dragStart = nil; startPos = nil; movedDistance = 0
                    _isDraggingButton = false
                end
            end
        end
        btn.InputBegan:Connect(onInputBegan)
        btn.InputChanged:Connect(onInputChanged)
        btn.InputEnded:Connect(onInputEnded)
        UIS.InputEnded:Connect(function(inp)
            if inp.UserInputType ~= Enum.UserInputType.Touch
               and inp.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
            if dragging then onInputEnded(inp) end
        end)

        buttons[name] = {btn = btn, setActive = setActive, label = label}
        return setActive
    end

    for i, name in ipairs(buttonNames) do
        local text = buttonTexts[i]
        local callback
        if name == "DropBR" then
            callback = function(setActive)
                if autoBatEnabled then return end
                setActive(true)
                executeDropWithToggle(function(v)
                    if dropBrainrotSetVisual then dropBrainrotSetVisual(v) end
                end)
                task.delay(0.3, function() setActive(false) end)
            end
        elseif name == "AutoLeft" then
            callback = function(setActive)
                autoLeftEnabled = not autoLeftEnabled
                setActive(autoLeftEnabled)
                if autoLeftEnabled then startAutoLeft() else stopAutoLeft() end
                if autoLeftSetVisual then autoLeftSetVisual(autoLeftEnabled) end
            end
        elseif name == "AutoBat" then
            callback = function(setActive)
                if not autoBatEnabled then enableAutoBat() else disableAutoBat() end
                setActive(autoBatEnabled)
            end
        elseif name == "AutoRight" then
            callback = function(setActive)
                autoRightEnabled = not autoRightEnabled
                setActive(autoRightEnabled)
                if autoRightEnabled then startAutoRight() else stopAutoRight() end
                if autoRightSetVisual then autoRightSetVisual(autoRightEnabled) end
            end
        elseif name == "TpDown" then
            callback = function(setActive)
                doTpDown()
                setActive(true)
                task.delay(0.2, function() setActive(false) end)
            end
        elseif name == "Carry" then
            callback = function(setActive)
                if not speedMode then
                    speedMode = true; laggerToggled = false; laggerCarryToggled = false; setActive(true)
                    if buttons.Lagger1 and buttons.Lagger1.setActive then buttons.Lagger1.setActive(false) end
                    if buttons.Lagger2 and buttons.Lagger2.setActive then buttons.Lagger2.setActive(false) end
                else
                    speedMode = false; setActive(false)
                end
                refreshSpeedModeLabel()
                if _G.__YoutApplySpeedNow then pcall(_G.__YoutApplySpeedNow) end
            end
        elseif name == "Lagger1" then
            callback = function(setActive)
                if speedMode then speedMode = false; if mobSetCarry then mobSetCarry(false) end end
                if not laggerToggled then
                    laggerToggled = true; laggerCarryToggled = false; setActive(true)
                    if buttons.Lagger2 and buttons.Lagger2.setActive then buttons.Lagger2.setActive(false) end
                else
                    laggerToggled = false; setActive(false)
                end
                refreshSpeedModeLabel()
                if _G.__YoutApplySpeedNow then pcall(_G.__YoutApplySpeedNow) end
            end
        elseif name == "Lagger2" then
            callback = function(setActive)
                if speedMode then speedMode = false; if mobSetCarry then mobSetCarry(false) end end
                if not laggerCarryToggled then
                    laggerCarryToggled = true; laggerToggled = false; setActive(true)
                    if buttons.Lagger1 and buttons.Lagger1.setActive then buttons.Lagger1.setActive(false) end
                else
                    laggerCarryToggled = false; setActive(false)
                end
                refreshSpeedModeLabel()
                if _G.__YoutApplySpeedNow then pcall(_G.__YoutApplySpeedNow) end
            end
        end
        local setActive = createButton(name, text, i-1, true, callback)
        if name == "AutoBat" then mobSetAutoBat = setActive end
        if name == "AutoLeft" then mobSetAutoLeft = setActive end
        if name == "AutoRight" then mobSetAutoRight = setActive end
        if name == "DropBR" then mobSetDropBR = setActive end
        if name == "TpDown" then mobSetTpDown = setActive end
        if name == "Carry" then mobSetCarry = setActive end
        if name == "Lagger1" then mobSetLagger1 = setActive end
        if name == "Lagger2" then mobSetLagger2 = setActive end
    end

    if buttons.AutoBat and buttons.AutoBat.setActive then buttons.AutoBat.setActive(autoBatEnabled) end
    mobBatModeLabel = buttons.AutoBat and buttons.AutoBat.label or nil
    _batSyncModeUI()
    if buttons.AutoLeft and buttons.AutoLeft.setActive then buttons.AutoLeft.setActive(autoLeftEnabled) end
    if buttons.AutoRight and buttons.AutoRight.setActive then buttons.AutoRight.setActive(autoRightEnabled) end
    if buttons.Carry and buttons.Carry.setActive then buttons.Carry.setActive(speedMode) end
    if buttons.Lagger1 and buttons.Lagger1.setActive then buttons.Lagger1.setActive(laggerToggled) end
    if buttons.Lagger2 and buttons.Lagger2.setActive then buttons.Lagger2.setActive(laggerCarryToggled) end
    for _, info in pairs(buttons) do
        if info and info.btn then
            paintFloatingBtn(info.btn, info.btn:GetAttribute("MobActive") == true)
        end
    end
    return panel
end

function createInstaResetFloatingButton()
    local panel = Instance.new("ScreenGui")
    if type(_G.__MVPIntroHoldGui)=="function"then _G.__MVPIntroHoldGui(panel)end
    panel.Name = "InstaResetButton"
    panel.ResetOnSpawn = false
    panel.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    panel.DisplayOrder = 23
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(panel) end end)
    local okPanel = pcall(function() panel.Parent = game:GetService("CoreGui") end)
    if not okPanel then panel.Parent = LP:WaitForChild("PlayerGui") end
    local btnFrame = Instance.new("Frame", panel)
    btnFrame.Size = UDim2.new(0, 76, 0, 50)
    btnFrame.Name = "Frame"
    do
        local viewport = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize) or Vector2.new(800, 600)
        local groupWidth = 76 * 3 + 7 * 2
        local totalHeight = 4 * 50 + 3 * 7
        local startX = math.max(12, viewport.X - groupWidth - 14)
        local startY = math.max(80, math.floor((viewport.Y - totalHeight) * 0.5))
        if instaResetFloatingPos then
            btnFrame.Position = UDim2.new(instaResetFloatingPos.XScale or 0, instaResetFloatingPos.XOffset or startX, instaResetFloatingPos.YScale or 0, instaResetFloatingPos.YOffset or startY)
        else
            btnFrame.Position = UDim2.new(0, startX, 0, startY)
        end
    end
    btnFrame.BackgroundColor3 = Color3.fromRGB(255,255,255)
    btnFrame.BorderSizePixel = 0
    btnFrame.ZIndex = 20
    Instance.new("UICorner", btnFrame).CornerRadius = UDim.new(0, 12)
    local bgGrad = Instance.new("UIGradient", btnFrame)
    bgGrad.Name = "BtnGrad"
    bgGrad.Rotation = 90
    bgGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(20, 8, 35)),
        ColorSequenceKeypoint.new(0.45, Color3.fromRGB(10, 3, 20)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(0, 0, 0)),
    })
    local label = Instance.new("TextLabel", btnFrame)
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = "INSTA\nRESET"
    label.TextColor3 = Color3.fromRGB(175, 175, 175)
    label.Font = Enum.Font.FredokaOne
    label.TextSize = 10
    label.TextWrapped = true
    label.ZIndex = 21
    local uiScale = Instance.new("UIScale", btnFrame)
    uiScale.Scale = floatingButtonScale
    table.insert(_floatingUIScales, uiScale)
    local dragging, hasMoved, dragStart, startPos, activeInput
    local RESET_TAP_THRESHOLD = 12
    local function pointInside(pos)
        local ap = btnFrame.AbsolutePosition
        local as = btnFrame.AbsoluteSize
        return pos.X >= ap.X and pos.X <= ap.X + as.X and pos.Y >= ap.Y and pos.Y <= ap.Y + as.Y
    end
    local function setActive(state)
        paintFloatingBtn(btnFrame, state and true or false)
    end
    setActive(false)
    btnFrame.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            if activeInput then return end
            activeInput = inp
            dragging = true; hasMoved = false
            dragStart = inp.Position; startPos = btnFrame.Position
        end
    end)
    UIS.InputChanged:Connect(function(inp)
        if not dragging or not activeInput then return end
        local isTouchMove = activeInput.UserInputType == Enum.UserInputType.Touch and inp == activeInput
        local isMouseMove = activeInput.UserInputType == Enum.UserInputType.MouseButton1 and inp.UserInputType == Enum.UserInputType.MouseMovement
        if not isTouchMove and not isMouseMove then return end
        local delta = inp.Position - dragStart
        if delta.Magnitude > RESET_TAP_THRESHOLD then hasMoved = true end
        if hasMoved and not uiLocked then
            btnFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    UIS.InputEnded:Connect(function(inp)
        if inp ~= activeInput then return end
        if inp.UserInputType ~= Enum.UserInputType.MouseButton1 and inp.UserInputType ~= Enum.UserInputType.Touch then return end
        if dragging then
            local delta = inp.Position - dragStart
            local validTap = not hasMoved and delta.Magnitude <= RESET_TAP_THRESHOLD and pointInside(inp.Position)
            if validTap then
                setActive(true)
                if _G.InstaReset and _G.InstaReset.Trigger then _G.InstaReset.Trigger() end
                task.delay(0.2, function() setActive(false) end)
            elseif not uiLocked and hasMoved then
                instaResetFloatingPos = {XScale = btnFrame.Position.X.Scale, XOffset = btnFrame.Position.X.Offset, YScale = btnFrame.Position.Y.Scale, YOffset = btnFrame.Position.Y.Offset}
                pcall(saveAllSettings)
            end
            dragging = false; hasMoved = false
            activeInput = nil
        end
    end)
    instaResetFloatingButton = panel
    return panel
end

function updateUIFromLoaded()
    task.wait()
    if normalBox then normalBox.Text = tostring(NS) end
    if carryBox then carryBox.Text = tostring(CS) end
    if radInput then radInput.Text = tostring(CONFIG.STEAL_RANGE) end
    if laggerBox then laggerBox.Text = tostring(LAGGER_SPEED) end
    if lagger2Box then lagger2Box.Text = tostring(LAGGER_CARRY_SPEED) end
    if batSpeedBox then batSpeedBox.Text = tostring(BAT_AIMBOT_SPEED) end
    _batSyncModeUI()
    if uiScaleBox then uiScaleBox.Text = tostring(uiScaleValue) end
    if dropModeBtnRef then dropModeBtnRef.Text = dropMode == 1 and "Fling" or "Jump Drop" end
    if bodyLockRangeBox then bodyLockRangeBox.Text = tostring(bodyLockRange) end
    refreshSpeedModeLabel()
    for _, ref in ipairs(keyButtonRefs) do
        local entry = ref.entry
        local label = (entry.gp and entry.gp.Name) or (entry.kb and entry.kb.Name) or "None"
        ref.btn.Text = label
    end
    if savedProgressBarPos and pbFrame then
        pbFrame.Position = UDim2.new(savedProgressBarPos.XScale or 0.5, savedProgressBarPos.XOffset or -134, savedProgressBarPos.YScale or 0.80, savedProgressBarPos.YOffset or 0)
    end
    applyBackgroundMode(backgroundMode)
    applyFloatingButtonScale()
    if uiLocked and setLockUIVisual then setLockUIVisual(true) end
    if antiRagdollMode == "v2" then
        if setAntiRagVisual then setAntiRagVisual(true) end
        startAntiRagdollV2()
    else
        if setAntiRagVisual then setAntiRagVisual(false) end
    end
    if antiDieEnabled then
        if setAntiDieVisual then setAntiDieVisual(true) end
        AntiDieModule.start()
    else
        if setAntiDieVisual then setAntiDieVisual(false) end
    end
    if antiBatEnabled then
        if setAntiBatVisual then setAntiBatVisual(true) end
        startAntiBat()
    else
        if setAntiBatVisual then setAntiBatVisual(false) end
    end
    if antiFlingEnabled then
        if setAntiFlingVisual then setAntiFlingVisual(true) end
        startAntiFling()
    else
        if setAntiFlingVisual then setAntiFlingVisual(false) end
        stopAntiFling()
    end
    if CONFIG.AUTO_STEAL_ENABLED and setInstaGrab then setInstaGrab(true); pcall(startAutoSteal) end
    if medusaCounterEnabled then
        if setMedusaVisual then setMedusaVisual(true) end
        if LP.Character then setupMedusaCounter(LP.Character) end
    else
        if setMedusaVisual then setMedusaVisual(false) end
        stopMedusaCounter()
    end
    if batCounterEnabled and setBatCounterVisual then
        setBatCounterVisual(true)
        startBatCounter()
    end
    if unwalkEnabled and setUnwalkVisual then
        setUnwalkVisual(true)
        task.spawn(function() task.wait(0.5); startUnwalk() end)
    end
    if antiLagEnabled then
        if setAntiLagVisual then setAntiLagVisual(true) end
        enableAntiLag()
    else
        if setAntiLagVisual then setAntiLagVisual(false) end
        disableAntiLag()
    end
    if espEnabled then
        toggleESP(true)
        if setESPVIsual then setESPVIsual(true) end
    else
        toggleESP(false)
        if setESPVIsual then setESPVIsual(false) end
    end
    if espLineEnabled then
        if setESPLineVisual then setESPLineVisual(true) end
        startESPLine()
    else
        if setESPLineVisual then setESPLineVisual(false) end
        stopESPLine()
    end
    if vividGraphicsEnabled then
        enableVividGraphics()
        if setVividVisual then setVividVisual(true) end
    else
        disableVividGraphics()
        if setVividVisual then setVividVisual(false) end
    end
    if stretchEnabled then
        enableStretch()
        if _G.stretchToggleSetter then _G.stretchToggleSetter(true) end
    else
        if _G.stretchToggleSetter then _G.stretchToggleSetter(false) end
    end
    if mobSetAutoBat then mobSetAutoBat(autoBatEnabled) end
    if mobSetAutoLeft then mobSetAutoLeft(autoLeftEnabled) end
    if mobSetAutoRight then mobSetAutoRight(autoRightEnabled) end
    if mobSetCarry then mobSetCarry(speedMode) end
    if mobSetLagger1 then mobSetLagger1(laggerToggled) end
    if mobSetLagger2 then mobSetLagger2(laggerCarryToggled) end
    if bodyLockEnabled and bodyLockSetVisual then
        if _blSuppressCount == 0 then
            bodyLockSetVisual(true)
            startBodyLock()
        else
            bodyLockSetVisual(false)
        end
    end
    updateProgressBarVisibility()
    startEnemySpeed()
    toggleLockUI(uiLocked)
    pcall(function() applyOutfitByIndex(currentOutfitIndex) end)
    if outfitSelectorLabel then outfitSelectorLabel.Text = OUTFITS[currentOutfitIndex].label end
    pcall(refreshOutfitModifierVisuals)
    updateAllUIThemeColors(selectedColor, true)

    if currentBatSkin and currentBatSkin ~= "None" then
        task.defer(function() pcall(setBatSkin, currentBatSkin) end)
    end
end

local function _bootSection(name, fn)
    return pcall(fn)
end

_bootSection("buildGui", function() buildGui() end)

if gui and main then
    -- Build movable controls first so saved positions can be restored on real instances.
    _bootSection("createMobilePanel", function() MobilePanel = createMobilePanel() end)
    _bootSection("createInstaResetFloatingButton", function() instaResetFloatingButton = createInstaResetFloatingButton() end)
    _bootSection("loadAllSettings", function()
        if loadAllSettings() then
            updateUIFromLoaded()
            if MobilePanel and savedButtonPositions then
                for _, btn in ipairs(MobilePanel:GetChildren()) do
                    local pos = savedButtonPositions[btn.Name]
                    if btn:IsA("TextButton") and type(pos) == "table" and pos.X ~= nil and pos.Y ~= nil then
                        btn.Position = UDim2.new(0, pos.X, 0, pos.Y)
                    end
                end
            end
        end
    end)
    updateAllUIThemeColors(selectedColor, true)
    if hideButtonsEnabled then
        _bootSection("applyHideButtons", function()
            applyHideButtons(true)
            if setHideButtonsVisual then setHideButtonsVisual(true) end
        end)
    end
    _bootSection("localizeYoutInterface", function()
        if gui then localizeYoutInterface(gui) end
        if MobilePanel then localizeYoutInterface(MobilePanel) end
        if instaResetFloatingButton then localizeYoutInterface(instaResetFloatingButton) end
    end)
    if LP.Character then
        task.spawn(function()
            task.wait(0.1)
            if waitForCharReady(LP.Character, 5) then
                pcall(function() captureOriginalAppearance(LP.Character) end)
                pcall(function() setupMovementAndIndicators(LP.Character) end)
                if currentAnimPack ~= "Off" then pcall(function() startAnimPack(currentAnimPack) end) end
                pcall(function() applyOutfitByIndex(currentOutfitIndex) end)
            end
        end)
    end
end

-- Autosave all settings periodically, including values changed by controls without
-- a dedicated save callback. The existing JSON comparison avoids unnecessary writes.
task.spawn(function()
    while gui and gui.Parent do
        task.wait(2)
        if not _isLoading and not _isResetting then
            pcall(function() saveAllSettings(false) end)
        end
    end
end)

if LP and LP.CharacterAdded then
    pcall(function()
        local _respawnQueue = 0
        LP.CharacterAdded:Connect(function(char)
            pcall(function()
                _respawnQueue = _respawnQueue + 1
                local myId = _respawnQueue
                if stealConnection then stealConnection:Disconnect(); stealConnection = nil end
                isStealing = false
                if stopAutoLeft then stopAutoLeft() end
                if stopAutoRight then stopAutoRight() end
                if stopBatCounter then stopBatCounter() end
                if stopMedusaCounter then stopMedusaCounter() end
                if stopUnwalk then stopUnwalk() end
                if stopDropBrainrot then stopDropBrainrot() end
                if autoBatEnabled and disableAutoBat then disableAutoBat() end
                if bodyLockEnabled and stopBodyLock then stopBodyLock() end
                local deadline = _tick() + 5
                while (not char.Parent) or (not char:FindFirstChild("HumanoidRootPart")) or (not char:FindFirstChildOfClass("Humanoid")) do
                    if _tick() > deadline then return end
                    if myId ~= _respawnQueue then return end
                    task.wait(0.05)
                end
                _hookedVelParts = {}
                local _hrpRespawn = _setupVelChecked(char)
                _hookVelHRP(_hrpRespawn)
                if not _originalAppearance then task.defer(function() captureOriginalAppearance(char) end) end
                if setupMovementAndIndicators then setupMovementAndIndicators(char) end
                if antiRagdollMode == "v2" then startAntiRagdollV2() end
                if antiBatEnabled then startAntiBat() end
                if antiFlingEnabled then startAntiFling() end
                if AntiDieModule.enabled then task.defer(function() activateOnCharacter(char) end) end
                if CONFIG.AUTO_STEAL_ENABLED then pcall(startAutoSteal) end
                if bodyLockEnabled and _blSuppressCount == 0 then startBodyLock() end
                if medusaCounterEnabled then
                    setupMedusaCounter(char)
                    if setMedusaVisual then setMedusaVisual(true) end
                else
                    stopMedusaCounter()
                    if setMedusaVisual then setMedusaVisual(false) end
                end
                if batCounterEnabled then startBatCounter() end
                if unwalkEnabled then startUnwalk() end
                if currentAnimPack ~= "Off" then task.wait(0.3); startAnimPack(currentAnimPack) end
                updateProgressBarVisibility()
                refreshSpeedModeLabel()
                pcall(function() applyOutfitByIndex(currentOutfitIndex) end)
                if outfitSelectorLabel then outfitSelectorLabel.Text = OUTFITS[currentOutfitIndex].label end

                if currentBatSkin ~= "None" then
                    task.delay(0.6, function()
                        if currentBatSkin ~= "None" then
                            pcall(applyCurrentBatSkin)
                        end
                    end)
                end
            end)
        end)
    end)
end

local lastLaggerToggle = 0
local LAGGER_COOLDOWN = 0.3

local function runTest20Keybind(kc)
    if not kc or kc == Enum.KeyCode.Unknown then return end
    if kbMatch(KB.LaggerMode, kc) then
        if _tick() - lastLaggerToggle >= LAGGER_COOLDOWN then
            lastLaggerToggle = _tick()
            toggleLaggerCycle()
        end
        return
    end
    if kbMatch(KB.CarryToggle, kc) then toggleCarryMode(); return end
    if kbMatch(KB.DropBrainrot, kc) then
        if not dropActive then
            if dropBrainrotSetVisual then dropBrainrotSetVisual(true) end
            executeDropWithToggle(dropBrainrotSetVisual)
        end
        return
    end
    if kbMatch(KB.TPFloor, kc) then doTpDown(); return end
    if kbMatch(KB.InstaReset, kc) then
        if _G.InstaReset and _G.InstaReset.Trigger then _G.InstaReset.Trigger() end
        return
    end
    if kbMatch(KB.AutoLeft, kc) then
        autoLeftEnabled = not autoLeftEnabled
        if autoLeftEnabled then startAutoLeft() else stopAutoLeft() end
        if autoLeftSetVisual then autoLeftSetVisual(autoLeftEnabled) end
        if mobSetAutoLeft then mobSetAutoLeft(autoLeftEnabled) end
        return
    end
    if kbMatch(KB.AutoRight, kc) then
        autoRightEnabled = not autoRightEnabled
        if autoRightEnabled then startAutoRight() else stopAutoRight() end
        if autoRightSetVisual then autoRightSetVisual(autoRightEnabled) end
        if mobSetAutoRight then mobSetAutoRight(autoRightEnabled) end
        return
    end
    if kbMatch(KB.AutoBat, kc) then
        if not autoBatEnabled then
            enableAutoBat()
            if autoBatSetVisual then autoBatSetVisual(true) end
            if mobSetAutoBat then mobSetAutoBat(true) end
        else
            disableAutoBat()
            if autoBatSetVisual then autoBatSetVisual(false) end
            if mobSetAutoBat then mobSetAutoBat(false) end
        end
        return
    end
    if kbMatch(KB.GuiHide, kc) then
        if main then
            if main.Visible then hideGui() else showGui() end
        end
        return
    end
end

local _test20TriggerHeld = {}

UIS.InputBegan:Connect(function(input, gpe)
    if _anyKeyListening then return end
    if input.UserInputType == Enum.UserInputType.Keyboard then
        if gpe or UIS:GetFocusedTextBox() then return end
    elseif not isGamepadInput(input) then
        return
    end
    if not isBindableInput(input) then return end
    local kc = input.KeyCode
    if kc == Enum.KeyCode.ButtonL2 or kc == Enum.KeyCode.ButtonR2 then
        _test20TriggerHeld[kc.Name] = true
    end
    runTest20Keybind(kc)
end)

UIS.InputChanged:Connect(function(input)
    if _anyKeyListening or not isGamepadInput(input) then return end
    local kc = input.KeyCode
    if kc ~= Enum.KeyCode.ButtonL2 and kc ~= Enum.KeyCode.ButtonR2 then return end
    local z = input.Position.Z
    local name = kc.Name
    if z >= 0.45 then
        if not _test20TriggerHeld[name] then
            _test20TriggerHeld[name] = true
            runTest20Keybind(kc)
        end
    elseif z <= 0.15 then
        _test20TriggerHeld[name] = false
    end
end)

UIS.InputEnded:Connect(function(input)
    local kc = input.KeyCode
    if kc == Enum.KeyCode.ButtonL2 or kc == Enum.KeyCode.ButtonR2 then
        _test20TriggerHeld[kc.Name] = false
    end
end)

task.spawn(function()

local bootstrapPlayers = game:GetService("Players")
local bootstrapPlayer = bootstrapPlayers.LocalPlayer
local function getMvpRoots()
    local roots = {}
    local okCore, core = pcall(function() return game:GetService("CoreGui") end)
    if okCore and core then table.insert(roots, core) end
    local playerGui = bootstrapPlayer and bootstrapPlayer:FindFirstChildOfClass("PlayerGui")
    if playerGui then table.insert(roots, playerGui) end
    return roots
end
local mvpScreen, settingsPage
local lookupDeadline = os.clock() + 12
repeat
    for _, root in ipairs(getMvpRoots()) do
        local candidate = root:FindFirstChild("Yout")
        if candidate and candidate:IsA("ScreenGui") then
            local content = candidate:FindFirstChild("YoutTabContent", true)
            local settings = content and content:FindFirstChild("SettingsPage")
            if settings then mvpScreen, settingsPage = candidate, settings; break end
        end
    end
    if not mvpScreen then task.wait(0.1) end
until mvpScreen or os.clock() >= lookupDeadline
if not mvpScreen or not settingsPage then
    return
end

local oldConnections = _G.__MVPHubMusicConnections
if type(oldConnections) == "table" then
    for _, connection in ipairs(oldConnections) do pcall(function() connection:Disconnect() end) end
end
_G.__MVPHubMusicConnections = nil
for _, key in ipairs({"AlaskaMusicStandalone", "__MVPHubMusicHost", "__MVPHubMusicPlayer"}) do
    local old = _G[key]
    if typeof(old) == "Instance" and old:IsA("ScreenGui") and old ~= mvpScreen then
        pcall(function() old:Destroy() end)
    end
    _G[key] = nil
end
for _, root in ipairs(getMvpRoots()) do
    for _, name in ipairs({"MVPHubMusicHost", "MVPHubMusicPlayer", "AlaskaMusicHost", "AlaskaMusicPlayer"}) do
        local old = root:FindFirstChild(name)
        if old and old ~= mvpScreen then pcall(function() old:Destroy() end) end
    end
end
local soundService = game:GetService("SoundService")
for _, name in ipairs({"AlaskaMusic", "MVPHubMusicSound"}) do
    local oldSound = soundService:FindFirstChild(name)
    if oldSound and oldSound:IsA("Sound") then pcall(function() oldSound:Stop(); oldSound:Destroy() end) end
end
local integrationConnections = {}
_G.__MVPHubMusicConnections = integrationConnections
local settingsRow
local settingsOpenConnection

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local HS = game:GetService("HttpService")
local LP = Players.LocalPlayer

local uiVisual = {}
local P = {
    BG = Color3.fromRGB(4, 4, 4),
    BG2 = Color3.fromRGB(10, 10, 10),
    WHITE = Color3.fromRGB(248, 248, 248),
    ACCENT = Color3.fromRGB(240, 240, 240),
    DARK_TEXT = Color3.fromRGB(6, 6, 6),
}
uiVisual.palette = P

function uiVisual.silverGradient(object, kind)
    local C = Color3.fromRGB
    local gradient = object:FindFirstChild("AlaskaSilver") or Instance.new("UIGradient", object)
    gradient.Name, gradient.Rotation = "AlaskaSilver", 90
    if kind == "text" or kind == "head" then
        object.TextColor3 = Color3.new(1, 1, 1)
        gradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, C(252, 252, 252)),
            ColorSequenceKeypoint.new(0.48, C(207, 207, 207)),
            ColorSequenceKeypoint.new(1, C(243, 243, 243)),
        })
    elseif kind == "edge" then
        gradient.Rotation = 25
        gradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, C(119, 119, 119)),
            ColorSequenceKeypoint.new(0.35, C(242, 242, 242)),
            ColorSequenceKeypoint.new(0.64, C(141, 141, 141)),
            ColorSequenceKeypoint.new(1, C(212, 212, 212)),
        })
    else
        gradient.Color = ColorSequence.new(C(250, 250, 250), C(200, 200, 200))
    end
    return gradient
end
function uiVisual.decorate() end

local gui = mvpScreen

do
local C = Color3.fromRGB
local M = {alive=true,tracks={},results={},queue={},mode="search",filter="all",connections={},playingToken=0,repeatMode=0,volume=0.65}
uiVisual.music = M
local env = (function()
    if type(getgenv) == "function" then
        local ok, value = pcall(getgenv)
        if ok and type(value) == "table" then return value end
    end
    return _G
end)()
local fileRead=env.readfile or readfile or(syn and syn.readfile)
local fileWrite=env.writefile or writefile or(syn and syn.writefile)
local fileExists=env.isfile or isfile
local fileList=env.listfiles or listfiles
local asset=env.getcustomasset or getcustomasset or env.getsynasset or getsynasset
local HttpService = HS
local audioIO = {}
function audioIO.check(job)
    if job and (job.active == false or os.clock() > (job.deadline or math.huge)) then
        error("Opération annulée ou expirée.", 0)
    end
end
function audioIO.status(job, message)
    audioIO.check(job)
    if M.toast then M.toast(message or "") end
end
function audioIO.call(fn, job)
    audioIO.check(job)
    return fn()
end
function audioIO.resolve()
    return {}
end

local function save()M.saved.likedTracks={}for _,t in pairs(M.tracks)do if M.favorites[t.id]then M.saved.likedTracks[#M.saved.likedTracks+1]={kind=t.kind,id=t.id,name=t.name,artist=t.artist,url=t.url,path=t.path,saved=t.saved}end end local favorites={};for id in pairs(M.favorites)do favorites[#favorites+1]=id end M.favoriteData[1]=M.favoriteData[1]or{Key=""};M.favoriteData[1].Favorites=favorites jsonWrite("Bless Songs/Internal/Data.json",M.favoriteData)jsonWrite("Bless Songs/Internal/Tracks.json",M.metadata)M.saved.volume=M.volume;M.saved.repeatMode=M.repeatMode jsonWrite("Bless Songs/Internal/BlessMusic.json",M.saved)end function M.like(t)M.upsert(t);M.favorites[t.id]=not M.favorites[t.id]or nil if M.favorites[t.id]then M.metadata[t.id]={name=t.name,author=t.artist}end save();if M.render then M.render()end end function M.toast(text)if M.notice then M.notice.Text=text end end local function trackKey(t)return t.kind..":"..tostring(t.id)end function M.upsert(t)t.id=tostring(t.id);t.key=trackKey(t)local old=M.tracks[t.key]if old then for key,value in pairs(t)do old[key]=value end;return old end M.tracks[t.key]=t;return t end function M.scan()if type(fileList)~="function"then return end for _,folder in ipairs({{"Musica","Bless Songs/Musics",".mp3"},{"Local","Bless Songs/Local Audios",".mp3"},{"Roblox","Bless Songs/Roblox IDS",".rbx"}})do local ok,files=pcall(fileList,folder[2])if ok and type(files)=="table"then for _,path in ipairs(files)do local name=tostring(path):match("[^/\\]+$")if name and name:sub(-#folder[3]):lower()==folder[3]then local id=name:sub(1,-#folder[3]-1)if id~="LvvrO6JifEA"and id~="TAn5b0_j64s"then local meta=M.metadata[id]or{}M.upsert({kind=meta.kind or folder[1],id=meta.sourceId or id,path=path,url=meta.url,saved=true,name=meta.name or id,artist=meta.author or(folder[1]=="Local"and"Audio local"or"Biblioteca")})end end end end end end M.scan()for _,t in ipairs(M.saved.imports or{})do if type(t)=="table"and t.id and t.kind then M.upsert(t)end end for _,t in ipairs(M.saved.likedTracks or{})do if type(t)=="table"and t.id and(t.kind=="Musica"or t.kind=="Roblox"or t.kind=="Local")then M.upsert(t);M.favorites[tostring(t.id)]=true end end for id in pairs(M.favorites)do local found=false;for _,t in pairs(M.tracks)do if t.id==id then found=true;break end end local meta=M.metadata[id]if not found and type(meta)=="table"and type(meta.name)=="string"then local kind=id:match("^%d+$")and"Roblox"or(id:match("^https?://")and"Local"or"Musica")M.upsert({kind=kind,id=id,name=meta.name,artist=meta.author or"",url=kind=="Local"and id or nil})end end M.sound=Instance.new("Sound");M.sound.Name="AlaskaMusic";M.sound.Volume=M.volume;M.sound.Parent=game:GetService("SoundService")function M.catalog()local result={}for _,t in pairs(M.tracks)do if M.favorites[t.id]then result[#result+1]=t end end table.sort(result,function(a,b)return tostring(a.name):lower()<tostring(b.name):lower()end)return result end local function validAudio(bytes)
    if type(bytes) ~= "string" or #bytes < 128 then return false end
    local head = bytes:sub(1,128):lower():match("^%s*(.*)") or ""
    return not head:match("^[<{%[]") and not head:match("^error[:%s]")
end
local function performDownload(t, job)
    audioIO.check(job)
    if t.kind == "Roblox" then return "rbxassetid://" .. t.id end
    if t.path and exists(t.path) and type(asset) == "function" then
        local id = audioIO.call(function() return asset(t.path) end, job, 10)
        if type(id) == "string" and id ~= "" then return id end
    end
    if type(fileWrite) ~= "function" or type(asset) ~= "function" then
        error("Tu ejecutor no admite audio local. Usa un ID de Roblox.", 0)
    end
    local urls = t.url and {t.url} or audioIO.resolve(t.id, job)
    local lastError = "No se pudo descargar un archivo de audio válido."
    for _, url in ipairs(urls) do
        audioIO.status(job, "Descargando audio…")
        local ok, bytes = pcall(audioIO.call, function()
            local response = requestData({Url=url, Method="GET", Timeout=20})
            return response.Body or response.body
        end, job, 25)
        audioIO.check(job)
        if ok and validAudio(bytes) then
            local safeId = t.id:gsub("[^%w_-]", ""):sub(1,88)
            local path = (t.kind == "Local" and "Bless Songs/Local Audios/" or "Bless Songs/Musics/") .. safeId .. ".mp3"
            audioIO.status(job, "Guardando audio…")
            local wrote = audioIO.call(function() return fileWrite(path, bytes) end, job, 10)
            if wrote == false then error("No se pudo guardar el audio en tu dispositivo.", 0) end
            audioIO.status(job, "Cargando audio…")
            local id = audioIO.call(function() return asset(path) end, job, 10)
            if type(id) ~= "string" or id == "" then error("Tu ejecutor no pudo abrir el audio descargado.", 0) end
            audioIO.check(job)
            t.path, t.saved = path, true
            M.metadata[safeId] = {name=t.name,author=t.artist,sourceId=t.id,kind=t.kind,url=t.url}
            M.metadata[t.id] = M.metadata[safeId]
            save()
            return id
        end
        if not ok then lastError=tostring(bytes) end
    end
    error(lastError, 0)
end
M.inflight = {}
function M.download(t, token)
    local key = t.key or trackKey(t)
    local previous = M.inflight[key]
    if type(previous) == "table" then previous.active=false end
    local job = {active=true, token=token or M.playingToken, deadline=os.clock()+110}
    M.inflight[key] = job
    local ok, result = pcall(audioIO.call, function() return performDownload(t, job) end, job, 110)
    job.active = false
    if M.inflight[key] == job then M.inflight[key]=nil end
    if not ok then error(result, 0) end
    return result
end
function M.play(t, queue)
    if not t or not M.alive then return end
    M.playingToken = M.playingToken + 1
    local token = M.playingToken
    M.sound:Stop()
    M.sound.SoundId = ""
    M.current, M.loading, M.lastDownloadError = t, true, nil
    M.queue = queue or M.catalog()
    M.toast("Cargando " .. t.name .. "…")
    if M.render then M.render() end
    task.spawn(function()
        local ok, result = pcall(function()
            local id = M.download(t, token)
            if not M.alive or token ~= M.playingToken then error("Reproducción cancelada.", 0) end
            M.sound.SoundId = id
            M.sound.TimePosition = 0
            M.sound.Volume = M.volume
            M.toast("Cargando audio…")
            local deadline = os.clock() + 15
            while not M.sound.IsLoaded do
                if not M.alive or token ~= M.playingToken then error("Reproducción cancelada.", 0) end
                if os.clock() >= deadline then error("El audio se descargó, pero no pudo cargarse. Vuelve a intentarlo.", 0) end
                task.wait(0.05)
            end
            if not M.alive or token ~= M.playingToken then error("Reproducción cancelada.", 0) end
            M.sound:Play()
        end)
        if not M.alive or token ~= M.playingToken then return end
        M.loading = false
        if ok then
            M.toast("")
        else
            M.lastDownloadError = tostring(result)
            M.sound:Stop()
            M.sound.SoundId = ""
            M.toast(M.lastDownloadError:gsub("^.-:%d+: ", ""))
        end
        if M.render then M.render() elseif M.sync then M.sync() end
    end)
end

function M.toggle()if M.loading then M.playingToken=M.playingToken+1;M.loading=false;M.toast("");return end if not M.current then local list=M.catalog();if list[1]then M.play(list[1],list)else M.toast("Busca una canción o agrega un audio.")end;return end if M.sound.Playing then M.sound:Pause()elseif M.sound.SoundId~=""then M.sound:Resume()else M.play(M.current,M.queue)end if M.sync then M.sync()end end function M.step(delta)local queue=M.queue if#queue==0 then queue=M.catalog()end if#queue==0 then return end local index=0;for i,t in ipairs(queue)do if M.current and t.key==M.current.key then index=i;break end end local nextIndex=((index-1+delta)%#queue)+1 if M.shuffle and#queue>1 then nextIndex=math.random(1,#queue);if nextIndex==index then nextIndex=index%#queue+1 end end M.play(queue[nextIndex],queue)end listen(M.sound.Ended,function()if M.alive and M.sync then M.sync()end end)function M.search(text)
    text = tostring(text or ""):match("^%s*(.-)%s*$")
    if text == "" then return end
    M.searchToken = (M.searchToken or 0) + 1
    M.mode = "search"
    M.lastSearchError = nil
    M.results = {}
    local numeric = text:match("^(%d+)$") or text:match("^rbxassetid://(%d+)$")
    if numeric then
        local track = M.upsert({
            kind="Roblox",
            id=numeric,
            name="Roblox " .. numeric,
            artist="Audio de Roblox",
            saved=true
        })
        M.results[1] = track
        M.saved.imports = M.saved.imports or {}
        local found = false
        for _, entry in ipairs(M.saved.imports) do
            if entry.id == track.id then found = true; break end
        end
        if not found then
            M.saved.imports[#M.saved.imports + 1] = {
                kind=track.kind, id=track.id, name=track.name,
                artist=track.artist, saved=true
            }
        end
        save()
        M.toast("")
    else
        M.toast("Entre un ID audio Roblox numérique.")
    end
    if M.render then M.render() end
end

function M.cleanup()if not M.alive then return end M.alive=false;M.playingToken=M.playingToken+1;M.searchToken=(M.searchToken or 0)+1 for _,c in ipairs(M.connections)do pcall(function()c:Disconnect()end)end M.sound:Stop();M.sound:Destroy();save()end
function uiVisual.mountMusic(parent)
local W, DIM, BG = C(245,245,245), C(163,163,163), C(6,6,6)
for _, child in ipairs(parent:GetChildren()) do
if child:IsA("UIListLayout") or child:IsA("UIPadding") then child:Destroy() end
end
parent.ScrollingEnabled, parent.ScrollBarThickness = false, 0
parent.AutomaticCanvasSize, parent.CanvasSize = Enum.AutomaticSize.None, UDim2.new()
local function new(class, owner, props)
local object = Instance.new(class)
for key, value in pairs(props or {}) do object[key] = value end
object.Parent = owner
return object
end
local function round(object, radius)
new("UICorner", object, {CornerRadius = UDim.new(0, radius or 10)})
end
local function edge(object, alpha)
local stroke = new("UIStroke", object, {ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
Color = W, Transparency = alpha or 0.76, Thickness = 1})
return stroke
end
local function label(owner, text, pos, size, fontSize, color)
return new("TextLabel", owner, {Text = text, Position = pos, Size = size,
BackgroundTransparency = 1, TextColor3 = color or W, TextSize = fontSize or 11,
Font = Enum.Font.GothamMedium, TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 11})
end
local function button(owner, text, pos, size, fn)
local object = new("TextButton", owner, {Text = text, Position = pos, Size = size,
BackgroundColor3 = C(22,22,22), BorderSizePixel = 0, TextColor3 = W,
Font = Enum.Font.GothamBold, TextSize = 12, AutoButtonColor = false, ZIndex = 12})
round(object, 8); edge(object, 0.78)
uiVisual.silverGradient(object, "surface")
object.Activated:Connect(fn)
return object
end
local root = new("Frame", parent, {Name = "AlaskaMusic", Position = UDim2.fromOffset(4,4),
Size = UDim2.new(1,-8,1,-8), BackgroundTransparency = 1, ZIndex = 7})
local heading = label(root, "MUSIC", UDim2.new(), UDim2.new(0.5,0,0,21), 12)
heading.Font = Enum.Font.GothamBold
local signature = label(root, "HUB PLAYER", UDim2.new(0.5,0,0,0), UDim2.new(0.5,0,0,21), 8, DIM)
signature.TextXAlignment = Enum.TextXAlignment.Right
local search = new("TextBox", root, {Name = "MusicSearch", Position = UDim2.fromOffset(0,28),
Size = UDim2.new(1,-38,0,32), Text = "", PlaceholderText = "Canción, enlace o ID…",
PlaceholderColor3 = DIM, TextColor3 = W, TextSize = 11, Font = Enum.Font.GothamMedium,
ClearTextOnFocus = false, BackgroundColor3 = BG, BorderSizePixel = 0, ZIndex = 10})
round(search, 9); edge(search)
new("UIPadding", search, {PaddingLeft = UDim.new(0,10), PaddingRight = UDim.new(0,8)})
local searchButton = button(root, "", UDim2.new(1,-32,0,28), UDim2.fromOffset(32,32), function() M.search(search.Text) end)
local glass = new("Frame",searchButton,{Position=UDim2.fromOffset(8,7),Size=UDim2.fromOffset(11,11),
BackgroundTransparency=1,BorderSizePixel=0,ZIndex=13})
round(glass,6)
local glassStroke = edge(glass,0.06)
glassStroke:SetAttribute("FunctionalStroke", true)
new("Frame",searchButton,{Position=UDim2.fromOffset(18,19),Size=UDim2.fromOffset(7,2),Rotation=45,
BackgroundColor3=W,BorderSizePixel=0,ZIndex=13})
search.FocusLost:Connect(function(enter) if enter then M.search(search.Text) end end)
local tabs = {}
for index, entry in ipairs({{"search","BUSCAR"},{"likes","♥ LIKES"}}) do
local mode = entry[1]
local tab = button(root, entry[2], UDim2.new((index-1)/2,index==1 and 0 or 3,0,66),
UDim2.new(0.5,-3,0,28), function()
M.mode = mode
if mode == "likes" then M.scan() end
M.render()
end)
tab.TextSize = 10; tabs[mode] = tab
end
local list = new("ScrollingFrame", root, {Name = "Tracks", Position = UDim2.fromOffset(0,102),
Size = UDim2.new(1,0,1,-246), BackgroundTransparency = 1, BorderSizePixel = 0,
ScrollBarThickness = 2, ScrollBarImageColor3 = DIM, CanvasSize = UDim2.new(),
AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y,
ClipsDescendants = true, ZIndex = 8})
new("UIListLayout", list, {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0,6)})
new("UIPadding", list, {PaddingRight = UDim.new(0,4), PaddingBottom = UDim.new(0,4)})
M.notice = label(root, "", UDim2.new(0,0,1,-138), UDim2.new(1,0,0,24), 9, DIM)
M.notice.TextWrapped = true
local dock = new("Frame", root, {Name = "Player", Position = UDim2.new(0,0,1,-112),
Size = UDim2.new(1,0,0,112), BackgroundColor3 = C(15,15,15), BorderSizePixel = 0, ZIndex = 9})
round(dock, 12); uiVisual.silverGradient(edge(dock,0.45), "edge")
uiVisual.silverGradient(dock, "surface")
local title = label(dock, "Sin reproducción", UDim2.fromOffset(12,8), UDim2.new(1,-24,0,20), 12)
title.Font = Enum.Font.GothamBold
local subtitle = label(dock, "Elige una canción", UDim2.fromOffset(12,30), UDim2.new(1,-24,0,15), 9, DIM)
button(dock, "‹", UDim2.fromOffset(12,52), UDim2.fromOffset(30,30), function() M.step(-1) end).TextSize = 22
local play = button(dock, "▶", UDim2.fromOffset(48,49), UDim2.fromOffset(40,36), M.toggle)
play.Name, play.TextSize = "PlayPause", 16
play.BackgroundColor3, play.TextColor3 = W, BG
button(dock, "›", UDim2.fromOffset(94,52), UDim2.fromOffset(30,30), function() M.step(1) end).TextSize = 22
label(dock, "VOL", UDim2.fromOffset(135,52), UDim2.fromOffset(30,30), 8, DIM)
local currentLike = button(dock, "♡", UDim2.new(1,-40,0,52), UDim2.fromOffset(28,30), function()
if M.current then M.like(M.current) end
end)
currentLike.TextSize = 20
local function slider(owner, pos, size)
local hit = new("TextButton", owner, {Position = pos, Size = size, Text = "",
BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, ZIndex = 13})
hit:SetAttribute("NoPressAnimation", true)
local track = new("Frame", hit, {Position = UDim2.new(0,0,0.5,-2), Size = UDim2.new(1,0,0,4),
BackgroundColor3 = C(47,47,47), BorderSizePixel = 0, ZIndex = 13})
round(track, 3)
local fill = new("Frame", track, {Size = UDim2.fromScale(0,1),
BackgroundColor3 = W, BorderSizePixel = 0, ZIndex = 14})
round(fill, 3); uiVisual.silverGradient(fill, "surface")
return hit, fill
end
local volume, volumeFill = slider(dock, UDim2.fromOffset(169,55), UDim2.new(1,-219,0,24))
volume.Name = "Volume"
local seek, seekFill = slider(dock, UDim2.new(0,12,1,-22), UDim2.new(1,-24,0,18))
seek.Name = "Seek"
local dragging, activePointer
local function adjust(hit, input)
local fraction = math.clamp((input.Position.X-hit.AbsolutePosition.X)/math.max(1,hit.AbsoluteSize.X),0,1)
if hit == volume then
M.volume, M.sound.Volume = fraction, fraction
volumeFill.Size = UDim2.fromScale(fraction,1)
elseif M.sound.TimeLength > 0 then
M.sound.TimePosition = M.sound.TimeLength * fraction
end
end
for _, hit in ipairs({seek,volume}) do
hit.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
dragging, activePointer = hit, input; adjust(hit,input)
end
end)
end
listen(UIS.InputChanged, function(input)
if dragging and (input == activePointer or input.UserInputType == Enum.UserInputType.MouseMovement) then adjust(dragging,input) end
end)
listen(UIS.InputEnded, function(input)
if dragging and (input == activePointer or input.UserInputType == Enum.UserInputType.MouseButton1) then
if dragging == volume then save() end
dragging, activePointer = nil, nil
end
end)
local function clock(value)
value = math.max(0,math.floor(value or 0))
return string.format("%d:%02d",math.floor(value/60),value%60)
end
M.rowRefs = {}
function M.sync()
if not M.alive or not root.Parent then return end
title.Text = M.current and M.current.name or "Sin reproducción"
subtitle.Text = M.current and (clock(M.sound.TimePosition).." / "..clock(M.sound.TimeLength).."  ·  "..tostring(M.current.artist or "")) or "Elige una canción"
play.Text = M.loading and "…" or (M.sound.Playing and "Ⅱ" or "▶")
currentLike.Text = M.current and M.favorites[M.current.id] and "♥" or "♡"
volumeFill.Size = UDim2.fromScale(M.volume,1)
seekFill.Size = UDim2.fromScale(M.sound.TimeLength>0 and math.clamp(M.sound.TimePosition/M.sound.TimeLength,0,1) or 0,1)
for _, ref in ipairs(M.rowRefs) do
if ref.icon.Parent then
local current = M.current and M.current.key == ref.track.key
ref.icon.Text = current and M.loading and "…" or (current and M.sound.Playing and "Ⅱ" or "▶")
ref.edge.Transparency = current and 0.25 or 0.82
end
end
end
function M.render()
if not M.alive or not root.Parent then return end
M.rowRefs = {}
for _, child in ipairs(list:GetChildren()) do if child:IsA("GuiObject") then child:Destroy() end end
local liked = M.catalog()
tabs.likes.Text = "♥ LIKES  "..tostring(#liked)
for mode, tab in pairs(tabs) do
tab.BackgroundColor3 = mode == M.mode and W or C(22,22,22)
tab.TextColor3 = mode == M.mode and BG or DIM
end
local tracks = M.mode == "likes" and liked or M.results
for index, track in ipairs(tracks) do
local t = track
local row = new("Frame", list, {Name = "Track", Size = UDim2.new(1,0,0,49),
BackgroundColor3 = BG, BorderSizePixel = 0, LayoutOrder = index, ZIndex = 9})
round(row, 9)
local stroke = edge(row,0.82)
local hit = new("TextButton", row, {Name = "PlayTrack", Size = UDim2.new(1,-45,1,0),
Text = "", BackgroundTransparency = 1, AutoButtonColor = false, ZIndex = 10})
hit.Activated:Connect(function()
if M.current and M.current.key == t.key then M.toggle() else M.play(t,tracks) end
end)
local icon = label(hit,"▶",UDim2.fromOffset(8,0),UDim2.fromOffset(21,49),12)
icon.TextXAlignment = Enum.TextXAlignment.Center
local name = label(hit,t.name,UDim2.fromOffset(35,5),UDim2.new(1,-39,0,20),11)
name.Font = Enum.Font.GothamBold
label(hit,t.artist or "",UDim2.fromOffset(35,27),UDim2.new(1,-39,0,15),9,DIM)
local heart = button(row,M.favorites[t.id] and "♥" or "♡",UDim2.new(1,-40,0,7),UDim2.fromOffset(33,35),function() M.like(t) end)
heart.Name, heart.TextSize = "LikeTrack", 21
M.rowRefs[#M.rowRefs+1] = {icon=icon,track=t,edge=stroke}
end
if #tracks == 0 then
local message = M.mode == "likes" and "Tus canciones con ♥ aparecerán aquí." or "Busca una canción, pega un MP3 o usa un ID de audio."
local empty = label(list,message,UDim2.fromOffset(8,3),UDim2.new(1,-16,0,64),11,DIM)
empty.TextWrapped, empty.TextTruncate = true, Enum.TextTruncate.None
end
M.sync()
end
function M.layout()
list.Size = UDim2.new(1,0,1,-246)
end
function M.refresh() M.scan(); M.render() end
local elapsed = 0
listen(RunService.Heartbeat,function(dt)
elapsed = elapsed + dt
if elapsed < 0.25 then return end
elapsed = 0
if root.Parent and parent.Visible and (not uiVisual.musicScreen or uiVisual.musicScreen.Enabled) then M.sync() end
end)
listen(root.Destroying,M.cleanup)
M.layout(); M.render()
end
end

do
local musicScreen = Instance.new("ScreenGui")
musicScreen.Name = "MVPHubMusicPlayer"
musicScreen.ResetOnSpawn, musicScreen.IgnoreGuiInset = false, true
musicScreen.DisplayOrder, musicScreen.Enabled = gui.DisplayOrder + 20, false
musicScreen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function() if syn and syn.protect_gui then syn.protect_gui(musicScreen) end end)
musicScreen.Parent = gui.Parent
_G.AlaskaMusicStandalone = musicScreen
_G.__MVPHubMusicPlayer = musicScreen
uiVisual.musicScreen = musicScreen
local window = Instance.new("Frame", musicScreen)
window.Name = "MusicWindow"
window.Size, window.Position = UDim2.fromOffset(352, 500), UDim2.fromOffset(20,20)
window.BackgroundColor3, window.BorderSizePixel = P.BG, 0
window.ClipsDescendants, window.Active = true, true
window.BackgroundTransparency = 1
local musicBackground = Instance.new("ImageLabel", window)
musicBackground.Name = "SelectedBackground"
musicBackground.Size = UDim2.fromScale(1,1)
musicBackground.Position = UDim2.fromScale(0,0)
musicBackground.BackgroundTransparency = 1
musicBackground.ImageTransparency = 1
musicBackground.ScaleType = Enum.ScaleType.Crop
musicBackground.ZIndex = 1
local musicShade = Instance.new("Frame", window)
musicShade.Name = "SelectedBackgroundShade"
musicShade.Size = UDim2.fromScale(1,1)
musicShade.BackgroundColor3 = Color3.fromRGB(5,5,5)
musicShade.BackgroundTransparency = 0.34
musicShade.BorderSizePixel = 0
musicShade.ZIndex = 1
local sourceBackground = mvpScreen:FindFirstChild("BackgroundImage", true)
local function setMusicBackground(asset, visible)
    if not musicBackground or not musicBackground.Parent then return end
    musicBackground.Image = asset or "rbxassetid://0"
    musicBackground.Visible = visible == true
    musicBackground.ImageTransparency = visible == true and 0.32 or 1
end
local function syncMusicBackground()
    if not sourceBackground or not sourceBackground.Parent then return end
    local visible = sourceBackground.Visible and sourceBackground.ImageTransparency < 1
        and sourceBackground.Image ~= "" and sourceBackground.Image ~= "rbxassetid://0"
    setMusicBackground(sourceBackground.Image, visible)
end
_G.__MVPHubMusicBackground = setMusicBackground
if sourceBackground then
    syncMusicBackground()
    for _, property in ipairs({"Image", "Visible", "ImageTransparency"}) do
        table.insert(integrationConnections, sourceBackground:GetPropertyChangedSignal(property):Connect(syncMusicBackground))
    end
end
Instance.new("UICorner", window).CornerRadius = UDim.new(0,14)
local outline = Instance.new("UIStroke", window)
outline.Color, outline.Transparency = P.WHITE, 0.32
uiVisual.silverGradient(outline,"edge")
local scale = Instance.new("UIScale", window)
local viewportConnection, cameraConnection, moveConnection, endConnection, guiConnection
local function fitMusic()
if not window.Parent then return end
local cam = workspace.CurrentCamera
local vp = cam and cam.ViewportSize or Vector2.new(1920,1080)
scale.Scale = math.min(1,math.max(0.2,(vp.X-16)/352),math.max(0.2,(vp.Y-16)/500))
local pos = window.AbsolutePosition
window.Position = UDim2.fromOffset(math.clamp(pos.X,8,math.max(8,vp.X-352*scale.Scale-8)),
math.clamp(pos.Y,8,math.max(8,vp.Y-500*scale.Scale-8)))
end
local function hookMusicCamera()
if viewportConnection then viewportConnection:Disconnect() end
local cam = workspace.CurrentCamera
if cam then viewportConnection = cam:GetPropertyChangedSignal("ViewportSize"):Connect(fitMusic) end
fitMusic()
end
cameraConnection = workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(hookMusicCamera)
hookMusicCamera()
local opened = false
uiVisual.openMusic = function()
musicScreen.Enabled = true
fitMusic()
if not opened then
opened = true
local cam = workspace.CurrentCamera
local vp = cam and cam.ViewportSize or Vector2.new(1920,1080)
window.Position = UDim2.fromOffset(math.max(8,(vp.X-352*scale.Scale)/2),
math.max(8,(vp.Y-500*scale.Scale)/2))
end
if uiVisual.music and uiVisual.music.sync then uiVisual.music.sync() end
end
uiVisual.closeMusic = function() musicScreen.Enabled = false end
local handle = Instance.new("TextButton",window)
handle.Name = "MusicDragHandle"
handle.Size = UDim2.new(1,-48,0,40)
handle.BackgroundTransparency, handle.Text = 1, ""
handle.AutoButtonColor, handle.ZIndex = false, 5
local title = Instance.new("TextLabel",handle)
title.Position, title.Size = UDim2.fromOffset(14,0), UDim2.new(1,-20,1,0)
title.BackgroundTransparency, title.Text = 1, "HUB"
title.Font, title.TextSize = Enum.Font.GothamBold, 14
title.TextXAlignment, title.ZIndex = Enum.TextXAlignment.Left, 6
uiVisual.silverGradient(title,"text")
local close = Instance.new("TextButton",window)
close.Name = "CloseMusic"
close.Size, close.Position = UDim2.fromOffset(28,28), UDim2.new(1,-36,0,7)
close.BackgroundColor3, close.BorderSizePixel = P.BG2, 0
close.Text, close.TextColor3 = "×", P.WHITE
close.Font, close.TextSize = Enum.Font.GothamMedium, 20
close.AutoButtonColor, close.ZIndex = false, 8
Instance.new("UICorner",close).CornerRadius = UDim.new(0,8)
close.Activated:Connect(uiVisual.closeMusic)
local dragging, pointer, start, origin
handle.InputBegan:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
dragging, pointer, start, origin = true, input, input.Position, window.AbsolutePosition
end)
moveConnection = UIS.InputChanged:Connect(function(input)
if not dragging or (input ~= pointer and input.UserInputType ~= Enum.UserInputType.MouseMovement) then return end
window.Position = UDim2.fromOffset(origin.X+input.Position.X-start.X,origin.Y+input.Position.Y-start.Y)
fitMusic()
end)
endConnection = UIS.InputEnded:Connect(function(input)
if input == pointer or input.UserInputType == Enum.UserInputType.MouseButton1 then
dragging, pointer, start, origin = false, nil, nil, nil
end
end)
local body = Instance.new("ScrollingFrame",window)
body.Name = "MusicContent"
body.Position, body.Size = UDim2.fromOffset(8,44), UDim2.new(1,-16,1,-56)
body.BackgroundTransparency, body.BorderSizePixel, body.ZIndex = 1, 0, 2
uiVisual.mountMusic(body)
uiVisual.decorate(musicScreen)
guiConnection = gui.Destroying:Connect(function() if musicScreen.Parent then musicScreen:Destroy() end end)
musicScreen.Destroying:Connect(function()
if viewportConnection then viewportConnection:Disconnect() end
if cameraConnection then cameraConnection:Disconnect() end
if moveConnection then moveConnection:Disconnect() end
if endConnection then endConnection:Disconnect() end
if guiConnection then guiConnection:Disconnect() end
if settingsOpenConnection then pcall(function() settingsOpenConnection:Disconnect() end); settingsOpenConnection = nil end
for _, connection in ipairs(integrationConnections) do pcall(function() connection:Disconnect() end) end
if settingsRow and settingsRow.Parent then pcall(function() settingsRow:Destroy() end) end
if _G.__MVPHubMusicConnections == integrationConnections then _G.__MVPHubMusicConnections = nil end
if _G.__MVPHubMusicBackground == setMusicBackground then _G.__MVPHubMusicBackground = nil end
if _G.AlaskaMusicStandalone == musicScreen then _G.AlaskaMusicStandalone = nil end
if _G.__MVPHubMusicPlayer == musicScreen then _G.__MVPHubMusicPlayer = nil end
if uiVisual.musicScreen == musicScreen then
uiVisual.musicScreen, uiVisual.openMusic, uiVisual.closeMusic = nil, nil, nil
end
end)
end

do
    local oldRow = settingsPage:FindFirstChild("MVPHubMusicRow")
    if oldRow then oldRow:Destroy() end
    settingsRow = Instance.new("Frame")
    settingsRow.Name = "MVPHubMusicRow"
    settingsRow.Size = UDim2.new(1,-4,0,46)
    settingsRow.BackgroundColor3 = Color3.fromRGB(12,12,14)
    settingsRow.BackgroundTransparency = 0.05
    settingsRow.BorderSizePixel = 0
    settingsRow.LayoutOrder = -100
    settingsRow.ZIndex = 7
    settingsRow.Parent = settingsPage
    Instance.new("UICorner", settingsRow).CornerRadius = UDim.new(0,13)
    local rowStroke = Instance.new("UIStroke", settingsRow)
    rowStroke.Color = Color3.fromRGB(46,46,46)
    rowStroke.Transparency = 0.5
    local rowTitle = Instance.new("TextLabel", settingsRow)
    rowTitle.Size = UDim2.new(1,-126,1,0)
    rowTitle.Position = UDim2.fromOffset(14,0)
    rowTitle.BackgroundTransparency = 1
    rowTitle.Text = "HUB"
    rowTitle.TextColor3 = Color3.fromRGB(232,232,232)
    rowTitle.Font = Enum.Font.GothamBold
    rowTitle.TextSize = 12
    rowTitle.TextXAlignment = Enum.TextXAlignment.Left
    rowTitle.ZIndex = 8
    local open = Instance.new("TextButton", settingsRow)
    open.Name = "OpenMusic"
    open.Size = UDim2.fromOffset(100,30)
    open.Position = UDim2.new(1,-112,0.5,-15)
    open.BackgroundColor3 = P.ACCENT
    open.BorderSizePixel = 0
    open.Text = "Open Music"
    open.TextColor3 = P.DARK_TEXT
    open.Font = Enum.Font.GothamBold
    open.TextSize = 11
    open.AutoButtonColor = false
    open.ZIndex = 9
    Instance.new("UICorner", open).CornerRadius = UDim.new(0,8)
    uiVisual.silverGradient(open,"surface")
    settingsOpenConnection = open.Activated:Connect(function()
        if uiVisual.openMusic then uiVisual.openMusic() end
    end)
    table.insert(integrationConnections, settingsOpenConnection)
end
end)