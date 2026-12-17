--[[ v2.0.2 STRIKE DESOFUSCADOR PRIVADO ]]
--[[discord.gg/XaDYCb3BdM ]]

local _nineNow = os.clock()
local _nineExisting = false
pcall(function()
    local cg = game:GetService("CoreGui")
    _nineExisting = cg:FindFirstChild("NINE") ~= nil
    if not _nineExisting then
        local pl = game:GetService("Players").LocalPlayer
        local pg = pl and pl:FindFirstChildOfClass("PlayerGui")
        _nineExisting = pg and pg:FindFirstChild("NINE") ~= nil or false
    end
end)
if _nineExisting then
    _G.NINERunning = true
    return
end
if _G.__NINE_RUNTIME and _G.__NINE_RUNTIME.running then
    if (_nineNow - (_G.__NINE_RUNTIME.started or 0)) < 30 then
        return
    end
    _G.__NINE_RUNTIME = nil
end

_G.__NINE_RUNTIME = { running = true, started = _nineNow, phase = "boot" }
_G.NINERunning = true

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local HS = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")
local LP = Players.LocalPlayer

local _tick = tick
local _clamp = math.clamp
local _floor = math.floor
local _huge = math.huge
local _sqrt = math.sqrt
local _V3new = Vector3.new
local _V3zero = Vector3.zero
local _CFnew = CFrame.new
local _CFlookAt = CFrame.lookAt
local _RayParams_new = RaycastParams.new

local _GetPlayersCached do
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

local function safeDisconnect(conn)
    if conn then
        pcall(function() conn:Disconnect() end)
    end
end

local function safeDestroy(obj)
    if obj then
        pcall(function() obj:Destroy() end)
    end
end

local function waitForCharReady(char, timeout)
    local deadline = _tick() + (timeout or 5)
    while (not char) or (not char.Parent) or (not char:FindFirstChild("HumanoidRootPart")) or (not char:FindFirstChildOfClass("Humanoid")) do
        if _tick() > deadline then return false end
        task.wait(0.05)
    end
    return true
end

-- ============================================================================
-- VARIABLES GLOBALES DE ESTADO Y CONFIGURACIÓN
-- ============================================================================
NS = 60
CS = 29
LAGGER_SPEED = 40
LAGGER_CARRY_SPEED = 24
MEDUSA_COOLDOWN = 25
BAT_AIMBOT_SPEED = 58
CONFIG_FILE = "NINE.json"
BAT_BYPASS_SPEED = 60
BAT_BYPASS_HIT_DIST = 13

_isDraggingButton = false
_activeFloatingDragOwner = nil
backgroundIndex = 1
backgroundImages = { "78651549282620", "119117693796782", "84483570159895", "73025272343295", "80325564880050" }
backgroundImageTransparency = 0
floatingButtonScale = 0.65
mobileButtonsHidden = false
_floatingUIScales = {}
_mobilePanelContainer = nil
stealBarScale = 0.45

local COLOR_THEMES = {
    ["Gris"] = Color3.fromRGB(180, 180, 190),
    ["Morado"] = Color3.fromRGB(160, 100, 220),
    ["Azul"] = Color3.fromRGB(80, 150, 255),
    ["Rosado"] = Color3.fromRGB(255, 120, 180),
    ["Verde"] = Color3.fromRGB(80, 220, 120),
    ["Vainilla"] = Color3.fromRGB(212, 180, 135),
}
currentColorTheme = "Gris"
selectedColor = Color3.fromRGB(254, 254, 254)
function getThemeColor() return selectedColor end

_G.__NINE_FEATURE_CONFIG = type(_G.__NINE_FEATURE_CONFIG) == "table" and _G.__NINE_FEATURE_CONFIG or {}
speedMode = false
antiRagdollMode = "off"
infiniteJumpEnabled = false
antiDieEnabled = false
laggerToggled = false
laggerCarryToggled = false
medusaCounterEnabled = false
batCounterEnabled = false
autoLeftEnabled = false
autoRightEnabled = false
autoBatEnabled = false
dropMode = 2
antiLagEnabled = false
stretchEnabled = false
stretchAmount = 0
stretchFOV = 120
uiLocked = false
uiScaleValue = 68
espEnabled = false
espBoxEnabled = false
espTrackerEnabled = false
ragdollCountdownEnabled = true
antiTpEspEnabled = false
antiFlingEnabled = false
NINEShowE01Warning = false
NINEE01StartedAt = nil
NINEE01Gui = nil
savedProgressBarPos = nil
savedButtonPositions = {}
savedMobilePanelPos = nil
tpBatFloatingPos = nil
batBypassFloatingPos = nil
instaResetFloatingPos = nil
instaResetFloatingButton = nil
skyTheme = "Off"
skySelectorLabel = nil
autoBatBypassEnabled = false
batBypassMode = "V1"
lastMoveDir = _V3zero

medusaDebounce = false
medusaLastUsed = 0
dropActive = false
lastDropTime = 0
origFOV = nil
fovEnabled = false
fovValue = 70
customFovConn = nil
fovStepperSet = nil
stretchStepperSet = nil
_anyKeyListening = false
_aimbotConn = nil
_prevAutoRotate = nil
tpBatFloatingButton = nil
batBypassFloatingButton = nil
enemySpeedConn = nil
movementLoop = nil
steppedConn = nil
alConn = nil
arConn = nil
stretchConn = nil

antiLagDescConn = nil
dropConnections = {}
enemySpeedLabels = {}
Conns = { batCounter = nil, anchor = {} }
keyButtonRefs = {}
progressFill, progressPct, pbFrame, pbScale = nil, nil, nil, nil
speedLabel, modeValLbl = nil, nil
normalBox, carryBox, laggerBox, lagger2Box, radStepperSet, batSpeedBox, batBypassBox = nil, nil, nil, nil, nil, nil, nil
updateDropModeUI = nil
autoBatSetVisual, autoLeftSetVisual, autoRightSetVisual, setBatCounterVisual, setMedusaVisual = nil, nil, nil, nil, nil
setAntiLagVisual, setLockUIVisual, setInstaGrab = nil, nil, nil
setAntiDieVisual, setAntiFlingVisual, setAntiRagdollVisual, setInfiniteJumpVisual, setInfiniteJumpModeVisual = nil, nil, nil, nil, nil
setESPVIsual, setESPBoxVisual, setESPTrackerVisual, setRagdollCountdownVisual, setAntiTpEspVisual = nil, nil, nil, nil, nil
mobSetAutoBat, mobSetAutoLeft, mobSetAutoRight, mobSetDropBR, mobSetTpDown, mobSetCarry, mobSetLagger1, mobSetLagger2 = nil, nil, nil, nil, nil, nil, nil, nil
autoBatBypassSetVisual, updateBatBypassModeUI, updateBatBypassSphereTheme = nil, nil, nil
batDesyncTpSetVisual, tpBatCamLockSetVisual = nil, nil
hideMobileBtnsSetVisual = nil
uiScaleStepperSet, floatScaleStepperSet, stealBarStepperSet = nil, nil, nil
miniBtn, main, gui, MobilePanel = nil, nil, nil, nil
musicOpenBtn, nineMusicCtrl, updateMusicThemeColors = nil, nil, nil
showGui, hideGui, mainUIScale, _menuHomePos = nil, nil, nil, nil
miniBtnPos = nil
applyMiniBtnLayout = nil
animSelectorLabel = nil
animIndex = 1
currentAnimPack = "OFF"
applyAnimPackGlobal = nil
autoCarrySpeedEnabled, setAutoCarrySpeedVisual = false, nil
autoCarrySoftEnabled, setAutoCarrySoftVisual = false, nil
NINEShowE01WarningSetVisual = nil
autoTpDownEnabled, tpHeightValue = false, 17
setAutoTpDownVisual, tpHeightStepperSet = nil, nil
bodyLockEnabled, bodyLockRange = false, 20
bodyLockRangeStepperSet, bodyLockSetVisual = nil, nil
_bodyLockConn, _blSuppressCount, _blWasEnabled, _blRestoreTimer = nil, 0, false, nil
baseXRayEnabled, brainrotXRayEnabled = false, false
setBaseXRayVisual, setBrainrotXRayVisual = nil, nil

local themeToggleRegistry = {}
local _lastThemeUpdate, _lastThemeColor = 0, nil

-- ============================================================================
-- DETECCIÓN COMPARTIDA DE ROBO / CARRY (Usada por Auto Carry)
-- ============================================================================
local CARRY_VALUE_NAMES = { "Carrying", "IsCarrying", "Grabbed", "Holding", "StealHold", "HasGrab" }

local function isCarryingBrainrot(checkWalkSpeed)
    local char = LP.Character
    if not char then return false end
    local ok1, v1 = pcall(function() return LP:GetAttribute("Stealing") end)
    if ok1 and v1 == true then return true end
    local ok2, v2 = pcall(function() return char:GetAttribute("Stealing") end)
    if ok2 and v2 == true then return true end
    for _, name in ipairs(CARRY_VALUE_NAMES) do
        local obj = char:FindFirstChild(name)
        if obj then
            if (obj:IsA("BoolValue") and obj.Value) or (obj:IsA("ObjectValue") and obj.Value) or (obj:IsA("StringValue") and obj.Value ~= "") then
                return true
            end
        end
    end
    if checkWalkSpeed then
        local hum = char:FindFirstChildOfClass("Humanoid")
        local ws = hum and hum.WalkSpeed or 16
        if ws < 25 and ws > 0 then return true end
    else
        for _, child in ipairs(char:GetChildren()) do
            if child:IsA("Model") and child:FindFirstChildWhichIsA("BasePart", true) then
                local n = child.Name:lower()
                if n:find("brainrot", 1, true) or n:find("animal", 1, true) or n:find("carry", 1, true) or n:find("grab", 1, true) or n:find("steal", 1, true) or n:find("hold", 1, true) then
                    return true
                end
            end
        end
    end
    return false
end

-- ============================================================================
-- TEMA DE COLORES GLOBAL
-- ============================================================================
function updateAllUIThemeColors(color)
    local now = _tick()
    if color == _lastThemeColor and now - _lastThemeUpdate < 0.1 then return end
    _lastThemeUpdate = now
    local prevCol = _lastThemeColor
    _lastThemeColor = color

    if speedLabel then
        speedLabel.TextColor3 = color
        local bb = speedLabel.Parent
        if bb then
            for _, lbl in ipairs(bb:GetChildren()) do
                if lbl:IsA("TextLabel") then
                    lbl.TextColor3 = color
                end
            end
        end
    end
    if progressFill then
        progressFill.BackgroundColor3 = color
        local grad = progressFill:FindFirstChildOfClass("UIGradient")
        if grad then
            grad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, color:Lerp(Color3.new(1, 1, 1), 0.28)),
                ColorSequenceKeypoint.new(0.5, color),
                ColorSequenceKeypoint.new(1, color:Lerp(Color3.new(0, 0, 0), 0.25)),
            })
        end
    end
    if pbFrame then
        pbFrame.BackgroundColor3 = Color3.fromRGB(4, 4, 5)
        local border = pbFrame:FindFirstChildOfClass("UIStroke")
        if border then border.Color = Color3.fromRGB(22, 22, 26) end
        local track = pbFrame:FindFirstChild("StealTrack")
        if track and track:IsA("Frame") then
            track.BackgroundColor3 = Color3.fromRGB(12, 12, 15)
            local ts = track:FindFirstChildOfClass("UIStroke")
            if ts then ts.Color = Color3.fromRGB(26, 26, 30) end
        end
    end
    if gui then
        for _, child in ipairs(gui:GetDescendants()) do
            if child:IsA("TextLabel") then
                if child.Name == "SectTitle" or child.Name == "NINESpeedIndicator" then
                    child.TextColor3 = color
                end
            elseif child:IsA("UIStroke") then
                if child.Color == Color3.fromRGB(180, 180, 190) or (prevCol and child.Color == prevCol) then
                    child.Color = color
                end
            elseif child:IsA("Frame") and child.Name == "Track" and child.BackgroundTransparency < 0.1 then
                child.BackgroundColor3 = color
            end
        end
    end
    if tpBatFloatingButton then paintFloatingBtn(tpBatFloatingButton:FindFirstChild("Frame"), batDesyncTpEnabled) end
    if batBypassFloatingButton then paintFloatingBtn(batBypassFloatingButton:FindFirstChild("Frame"), autoBatBypassEnabled) end
    if type(updateBatBypassSphereTheme) == "function" then pcall(updateBatBypassSphereTheme, color) end
    for _, line in pairs(espTrackerCache or {}) do
        if line then pcall(function() line.BackgroundColor3 = color end) end
    end
    for _, box in pairs(espBoxCache or {}) do
        if box then
            pcall(function()
                box.BackgroundColor3 = color
                local stroke = box:FindFirstChildOfClass("UIStroke")
                if stroke then stroke.Color = color end
            end)
        end
    end
    local nineTitle = main and main:FindFirstChild("NINETitle", true)
    if nineTitle and nineTitle:IsA("ImageLabel") then
        nineTitle.ImageColor3 = Color3.new(1, 1, 1)
    end
    if miniBtn then
        miniBtn.TextColor3 = color
        local miniStroke = miniBtn:FindFirstChildOfClass("UIStroke")
        local miniLetter = miniBtn:FindFirstChild("MiniLetter")
        if miniLetter and miniLetter:IsA("TextLabel") then
            miniLetter.TextColor3 = color:Lerp(Color3.new(1, 1, 1), 0.45)
            local lGrad = miniLetter:FindFirstChildOfClass("UIGradient")
            if lGrad then
                lGrad.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, color),
                    ColorSequenceKeypoint.new(0.45, color:Lerp(Color3.new(1, 1, 1), 0.75)),
                    ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
                    ColorSequenceKeypoint.new(0.55, color:Lerp(Color3.new(1, 1, 1), 0.75)),
                    ColorSequenceKeypoint.new(1, color),
                })
            end
        end
        local miniSub = miniBtn:FindFirstChild("MiniSub")
        if miniSub and miniSub:IsA("TextLabel") then
            miniSub.TextColor3 = color:Lerp(Color3.new(1, 1, 1), 0.55)
        end
        if miniStroke then
            miniStroke.Color = color:Lerp(Color3.new(1, 1, 1), 0.28)
            local sGrad = miniStroke:FindFirstChildOfClass("UIGradient")
            if sGrad then
                sGrad.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, color),
                    ColorSequenceKeypoint.new(0.45, color:Lerp(Color3.new(1, 1, 1), 0.85)),
                    ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
                    ColorSequenceKeypoint.new(0.55, color:Lerp(Color3.new(1, 1, 1), 0.85)),
                    ColorSequenceKeypoint.new(1, color),
                })
            end
        end
        local grad = miniBtn:FindFirstChildOfClass("UIGradient")
        if grad then
            grad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, color:Lerp(Color3.fromRGB(55, 60, 72), 0.4)),
                ColorSequenceKeypoint.new(0.45, color:Lerp(Color3.fromRGB(22, 24, 32), 0.72)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 9, 14)),
            })
        end
    end
    local pGui = LP:FindFirstChild("PlayerGui")
    local bb = pGui and pGui:FindFirstChild("RagCountdownBillboard")
    local lbl = bb and bb:FindFirstChildOfClass("TextLabel")
    if lbl then
        lbl.TextColor3 = color
        local grad = lbl:FindFirstChildOfClass("UIGradient")
        if grad then
            grad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, color),
                ColorSequenceKeypoint.new(0.3, Color3.new(1, 1, 1)),
                ColorSequenceKeypoint.new(0.7, Color3.new(1, 1, 1)),
                ColorSequenceKeypoint.new(1, color),
            })
        end
    end
    if _G._NINEAntiTpEsp and _G._NINEAntiTpEsp.SetColor then pcall(_G._NINEAntiTpEsp.SetColor, color) end
    if MobilePanel then
        local btnContainer = MobilePanel:FindFirstChild("FloatingPanel") and MobilePanel.FloatingPanel:FindFirstChild("ButtonsContainer")
        if btnContainer then
            for _, btn in ipairs(btnContainer:GetChildren()) do
                if btn:IsA("TextButton") and btn:FindFirstChild("BtnGrad") then
                    paintFloatingBtn(btn, btn:GetAttribute("MobActive") == true)
                end
            end
        end
    end
    for _, eLbl in pairs(enemySpeedLabels or {}) do
        if eLbl and eLbl.Parent then pcall(function() eLbl.TextColor3 = color end) end
    end
    for _, paintToggle in ipairs(themeToggleRegistry) do pcall(paintToggle) end
    if type(NINESyncE01Theme) == "function" then pcall(NINESyncE01Theme, color) end
    if type(updateMusicThemeColors) == "function" then pcall(updateMusicThemeColors, color) end
end

-- ============================================================================
-- ANTI E01 WARNING
-- ============================================================================
local function NINEIsCarrying()
    local char = LP.Character
    if not char then return false end
    for _, child in ipairs(char:GetChildren()) do
        local name = child.Name:lower()
        if name:find("brain", 1, true) or name:find("animal", 1, true) or name:find("carry", 1, true) or name:find("steal", 1, true) then
            return true
        end
    end
    local hum = char:FindFirstChildOfClass("Humanoid")
    return hum and hum.WalkSpeed > 0 and hum.WalkSpeed <= 25 and hum.WalkSpeed ~= 16
end

function NINESyncE01Theme(col)
    if not NINEE01Gui then return end
    local bar = NINEE01Gui:FindFirstChild("Bar")
    if not bar then return end
    local themeCol = col or (getThemeColor and getThemeColor()) or Color3.fromRGB(180, 180, 190)
    local stroke = bar:FindFirstChild("BarStroke") or bar:FindFirstChildOfClass("UIStroke")
    if stroke then stroke.Color = themeCol end
    local bgImg = bar:FindFirstChild("BgImage")
    local overlay = bar:FindFirstChild("BgOverlay")
    local bgId = (backgroundImages and backgroundImages[backgroundIndex]) or (backgroundImages and backgroundImages[1])
    if bgImg and bgImg:IsA("ImageLabel") then
        if bgId then
            bgImg.Image = "rbxassetid://" .. bgId
            bgImg.ImageTransparency = backgroundImageTransparency or 0
            bgImg.BackgroundTransparency = 1
        end
    end
    if overlay and overlay:IsA("Frame") then
        overlay.BackgroundTransparency = bgId and 0.42 or 1
    end
end

local function NINECreateE01Gui()
    if NINEE01Gui and NINEE01Gui.Parent then return NINEE01Gui end
    local playerGui = LP:FindFirstChildOfClass("PlayerGui")
    if not playerGui then return nil end

    local sg = Instance.new("ScreenGui")
    sg.Name, sg.ResetOnSpawn, sg.IgnoreGuiInset, sg.DisplayOrder, sg.Parent = "NINEE01Warning", false, true, 2000000000, playerGui

    local bar = Instance.new("Frame")
    bar.Name, bar.AnchorPoint, bar.Position, bar.Size = "Bar", Vector2.new(0.5, 0), UDim2.new(0.5, 0, 0, 24), UDim2.new(0, 250, 0, 58)
    bar.BackgroundColor3, bar.BackgroundTransparency, bar.BorderSizePixel, bar.ClipsDescendants, bar.Parent = Color3.fromRGB(10, 10, 14), 0.05, 0, true, sg
    Instance.new("UIScale", bar).Scale = 0.9
    Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 16)
    local stroke = Instance.new("UIStroke", bar)
    stroke.Name, stroke.Color, stroke.Thickness, stroke.Transparency = "BarStroke", getThemeColor(), 1.6, 0.15

    local bgImg = Instance.new("ImageLabel", bar)
    bgImg.Name, bgImg.Size, bgImg.ScaleType, bgImg.ZIndex, bgImg.ClipsDescendants = "BgImage", UDim2.fromScale(1, 1), Enum.ScaleType.Crop, 1, true
    bgImg.BackgroundColor3, bgImg.BorderSizePixel = Color3.fromRGB(10, 10, 14), 0
    Instance.new("UICorner", bgImg).CornerRadius = UDim.new(0, 16)

    local overlay = Instance.new("Frame", bar)
    overlay.Name, overlay.Size, overlay.BackgroundColor3, overlay.BackgroundTransparency, overlay.BorderSizePixel, overlay.ZIndex = "BgOverlay", UDim2.fromScale(1, 1), Color3.new(0, 0, 0), 0.42, 0, 2
    Instance.new("UICorner", overlay).CornerRadius = UDim.new(0, 16)

    local textFrame = Instance.new("Frame", bar)
    textFrame.Name, textFrame.AnchorPoint, textFrame.Position, textFrame.Size = "TextFrame", Vector2.new(0.5, 0.5), UDim2.new(0.5, 0, 0.5, 0), UDim2.new(1, -20, 0, 42)
    textFrame.BackgroundTransparency, textFrame.ZIndex = 1, 5

    local title = Instance.new("TextLabel", textFrame)
    title.Name, title.Size, title.BackgroundTransparency, title.Font, title.Text, title.TextSize = "Title", UDim2.new(1, 0, 0.5, -1), 1, Enum.Font.GothamBlack, "WARNING E01", 14
    title.TextColor3, title.TextXAlignment, title.TextYAlignment, title.ZIndex = Color3.new(1, 1, 1), Enum.TextXAlignment.Center, Enum.TextYAlignment.Bottom, 6
    title.TextStrokeColor3, title.TextStrokeTransparency = Color3.new(0, 0, 0), 0.25

    local sub = Instance.new("TextLabel", textFrame)
    sub.Name, sub.Position, sub.Size, sub.BackgroundTransparency, sub.Font, sub.Text, sub.TextSize = "Sub", UDim2.new(0, 0, 0.5, 1), UDim2.new(1, 0, 0.5, -1), 1, Enum.Font.GothamBold, "SAFE IN 3.00s", 13
    sub.TextColor3, sub.TextXAlignment, sub.TextYAlignment, sub.ZIndex = Color3.fromRGB(235, 235, 240), Enum.TextXAlignment.Center, Enum.TextYAlignment.Top, 6
    sub.TextStrokeColor3, sub.TextStrokeTransparency = Color3.new(0, 0, 0), 0.25

    NINEE01Gui = sg
    NINESyncE01Theme()
    return sg
end

RunService.Heartbeat:Connect(function()
    if not NINEShowE01Warning or not NINEIsCarrying() then
        if NINEE01Gui then NINEE01Gui.Enabled = false end
        NINEE01StartedAt = nil
        return
    end
    NINEE01StartedAt = NINEE01StartedAt or _tick()
    local duration = 3.0
    local remaining = math.max(0, duration - (_tick() - NINEE01StartedAt))
    local sg = NINECreateE01Gui()
    if not sg then return end
    sg.Enabled = true
    local finished = remaining <= 0
    local bar = sg:FindFirstChild("Bar")
    if not bar then return end
    local textFrame = bar:FindFirstChild("TextFrame")
    local title = textFrame and textFrame:FindFirstChild("Title")
    local sub = textFrame and textFrame:FindFirstChild("Sub")
    local green, white = Color3.fromRGB(85, 255, 125), Color3.fromRGB(235, 235, 240)

    if title then title.Text = "WARNING E01"; title.TextColor3 = Color3.new(1, 1, 1) end
    if sub then
        sub.Text = finished and "READY TO STEAL" or string.format("SAFE IN %.2fs", remaining)
        sub.TextColor3 = finished and green or white
    end
end)

-- ============================================================================
-- INFINITE JUMP
-- ============================================================================
local InfiniteJump = {
    enabled = false,
    mode = "hold",
    jumpPower = 55,
    minVelocity = 35,
    fallClamp = -120,
    jumpConn = nil,
    presimConn = nil,
}

function InfiniteJump.start()
    if InfiniteJump.enabled then return end
    InfiniteJump.enabled = true
    safeDisconnect(InfiniteJump.jumpConn)
    safeDisconnect(InfiniteJump.presimConn)
    InfiniteJump.jumpConn = UIS.JumpRequest:Connect(function()
        if not InfiniteJump.enabled then return end
        local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        if root then
            pcall(function()
                local v = root.AssemblyLinearVelocity
                root.AssemblyLinearVelocity = _V3new(v.X, InfiniteJump.jumpPower, v.Z)
            end)
        end
    end)
    InfiniteJump.presimConn = RunService.PreSimulation:Connect(function()
        if not InfiniteJump.enabled or InfiniteJump.mode ~= "hold" then return end
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not hum or not root then return end
        local held = UIS:IsKeyDown(Enum.KeyCode.Space) or UIS:IsKeyDown(Enum.KeyCode.ButtonA) or hum.Jump == true
        local v = root.AssemblyLinearVelocity
        if held then
            if v.Y < InfiniteJump.minVelocity then
                root.AssemblyLinearVelocity = _V3new(v.X, InfiniteJump.jumpPower, v.Z)
            end
        elseif v.Y < InfiniteJump.fallClamp then
            root.AssemblyLinearVelocity = _V3new(v.X, InfiniteJump.fallClamp, v.Z)
        end
    end)
end

function InfiniteJump.stop()
    InfiniteJump.enabled = false
    safeDisconnect(InfiniteJump.jumpConn); InfiniteJump.jumpConn = nil
    safeDisconnect(InfiniteJump.presimConn); InfiniteJump.presimConn = nil
end

function InfiniteJump.setMode(mode)
    InfiniteJump.mode = (mode == "manual") and "manual" or "hold"
end

-- ============================================================================
-- VELOCIDAD Y HOOK METATABLE
-- ============================================================================
function getActiveMoveSpeed()
    local autoCarry = type(_G.NINEShouldUseAutoCarry) == "function" and _G.NINEShouldUseAutoCarry() or false
    if laggerCarryToggled or (laggerToggled and autoCarry) then return LAGGER_CARRY_SPEED end
    if laggerToggled then return LAGGER_SPEED end
    if speedMode or autoCarry then return CS end
    return NS
end

local _velChecked, _hookedVelParts = {}, {}
local _hookVelSupported = nil

local function _setupVelChecked(char)
    _velChecked = {}
    local hrp = char and char:WaitForChild("HumanoidRootPart", 5)
    if hrp then _velChecked[hrp] = true end
    return hrp
end

local function _hookVelHRP(hrp)
    if not hrp or _hookedVelParts[hrp] or _hookVelSupported == false then return end
    if _hookVelSupported == nil then
        _hookVelSupported = (type(getrawmetatable) == "function") and (type(setreadonly) == "function") and (type(newcclosure) == "function") and (type(checkcaller) == "function")
    end
    if not _hookVelSupported then return end
    _hookedVelParts[hrp] = true
    local ok = pcall(function()
        local mt = getrawmetatable(hrp)
        if not mt then return end
        setreadonly(mt, false)
        local origIndex = rawget(mt, "__index")
        mt.__index = newcclosure(function(self, key)
            local real = type(origIndex) == "function" and origIndex(self, key) or (type(origIndex) == "table" and origIndex[key] or nil)
            if not checkcaller() and _velChecked[self] and (key == "AssemblyLinearVelocity" or key == "Velocity") then
                if real and real.Magnitude > 20 then return real.Unit * 20 end
            end
            return real
        end)
        setreadonly(mt, true)
    end)
    if not ok then _hookVelSupported = false end
end
if LP.Character then _hookVelHRP(_setupVelChecked(LP.Character)) end

local function _isRagdollState(hum)
    if not hum then return true end
    local st = hum:GetState()
    return hum.PlatformStand or st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown
end

local function _applyVelocitySpeed(dir, speed, hrp)
    if not hrp or not hrp.Parent or autoBatBypassEnabled or batDesyncTpEnabled or autoBatEnabled then return end
    local vy = hrp.AssemblyLinearVelocity.Y
    if dir and dir.Magnitude > 0.05 then
        pcall(function() if hrp.SetNetworkOwner then hrp:SetNetworkOwner(LP) end end)
        local u = dir.Unit
        hrp.AssemblyLinearVelocity = _V3new(u.X * speed, vy, u.Z * speed)
    else
        hrp.AssemblyLinearVelocity = _V3new(0, vy, 0)
    end
end

-- ============================================================================
-- KEYBINDS
-- ============================================================================
local KB_NAMES = { "DropBrainrot", "AutoLeft", "AutoRight", "AutoBat", "TPFloor", "GuiHide", "CarryToggle", "LaggerMode", "TPBat", "BatBypass", "Carry", "LaggerCarry", "InstaReset" }
KB = {}
for _, name in ipairs(KB_NAMES) do KB[name] = { kb = nil, gp = nil } end

local GAMEPAD_KEYS = {
    [Enum.KeyCode.ButtonA] = true, [Enum.KeyCode.ButtonB] = true, [Enum.KeyCode.ButtonX] = true, [Enum.KeyCode.ButtonY] = true,
    [Enum.KeyCode.ButtonL1] = true, [Enum.KeyCode.ButtonR1] = true, [Enum.KeyCode.ButtonL2] = true, [Enum.KeyCode.ButtonR2] = true,
    [Enum.KeyCode.ButtonL3] = true, [Enum.KeyCode.ButtonR3] = true, [Enum.KeyCode.ButtonStart] = true, [Enum.KeyCode.ButtonSelect] = true,
    [Enum.KeyCode.DPadUp] = true, [Enum.KeyCode.DPadDown] = true, [Enum.KeyCode.DPadLeft] = true, [Enum.KeyCode.DPadRight] = true,
}
local MOVE_KEYS = {
    [Enum.KeyCode.W] = true, [Enum.KeyCode.A] = true, [Enum.KeyCode.S] = true, [Enum.KeyCode.D] = true,
    [Enum.KeyCode.Up] = true, [Enum.KeyCode.Left] = true, [Enum.KeyCode.Down] = true, [Enum.KeyCode.Right] = true,
}
local BAT_COUNTER_SLAP_LIST = { "Bat", "Slap", "Iron Slap", "Gold Slap", "Diamond Slap", "Emerald Slap", "Ruby Slap", "Dark Matter Slap", "Flame Slap", "Nuclear Slap", "Galaxy Slap", "Glitched Slap" }
local AP = {
    L1 = _V3new(-476.48, -6.28, 92.73), L2 = _V3new(-483.12, -4.95, 94.80), L_FACE = _V3new(-482.25, -4.96, 92.09),
    R1 = _V3new(-476.16, -6.52, 25.62), R2 = _V3new(-483.06, -5.03, 25.48), R_FACE = _V3new(-482.06, -6.93, 35.47),
}

local function isGamepadInput(inp)
    return inp and inp.UserInputType and inp.UserInputType.Name:match("^Gamepad") ~= nil
end

local function isBindableInput(inp)
    if not inp or inp.KeyCode == Enum.KeyCode.Unknown then return false end
    if inp.UserInputType == Enum.UserInputType.Keyboard then return true end
    return isGamepadInput(inp) and GAMEPAD_KEYS[inp.KeyCode] == true
end

local function kbMatch(entry, kc)
    return kc and (kc == entry.kb or (entry.gp and kc == entry.gp))
end

local function refreshKeybindButtonLabels()
    for _, ref in ipairs(keyButtonRefs) do
        if ref.btn and ref.entry then
            ref.btn.Text = (ref.entry.gp and ref.entry.gp.Name) or (ref.entry.kb and ref.entry.kb.Name) or "None"
        end
    end
end

local function assignUniqueKeybind(targetEntry, keyCode, isGp)
    for _, entry in pairs(KB) do
        if entry ~= targetEntry then
            if entry.kb == keyCode then entry.kb = nil end
            if entry.gp == keyCode then entry.gp = nil end
        end
    end
    targetEntry.kb, targetEntry.gp = nil, nil
    targetEntry[isGp and "gp" or "kb"] = keyCode
    refreshKeybindButtonLabels()
    pcall(saveAllSettings)
end

local function removeDuplicateLoadedKeybinds()
    local seen = {}
    for _, name in ipairs(KB_NAMES) do
        local entry = KB[name]
        if entry then
            for _, field in ipairs({ "kb", "gp" }) do
                local key = entry[field]
                if key then
                    if seen[key.Name] then entry[field] = nil else seen[key.Name] = true end
                end
            end
        end
    end
end

-- ============================================================================
-- AUTO STEAL
-- ============================================================================
_isResetting, _lastSavedJSON, _isLoading, _configReady = false, nil, false, false
CONFIG = { AUTO_STEAL_ENABLED = false, STEAL_RANGE = 61 }
local stealConnection, isStealing = nil, false
local Steal = { AutoStealEnabled = false, StealRadius = CONFIG.STEAL_RANGE, StealDuration = 1.3, Data = {} }
local autoGrabSetDelayRadius, autoGrabStopTime = 9, 0.96
local _plotsCache, _plotsCacheTime = nil, 0

local function getPlotsRoot()
    local now = _tick()
    if _plotsCache and now - _plotsCacheTime < 2 and _plotsCache.Parent then return _plotsCache end
    _plotsCache = Workspace:FindFirstChild("Plots")
    _plotsCacheTime = now
    return _plotsCache
end

local function findNearestPrompt()
    local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    local plotsRoot = getPlotsRoot()
    if not root or not plotsRoot then return nil, nil end
    local nearestPrompt, nearestDist, nearestName = nil, _huge, nil
    local rpos = root.Position
    local maxRadius = Steal.StealRadius
    for _, plot in ipairs(plotsRoot:GetChildren()) do
        local sign = plot:FindFirstChild("PlotSign")
        local yb = sign and sign:FindFirstChild("YourBase")
        local isMine = yb and yb:IsA("BillboardGui") and yb.Enabled == true
        if not isMine then
            local pods = plot:FindFirstChild("AnimalPodiums")
            if pods then
                for _, pod in ipairs(pods:GetChildren()) do
                    local base = pod:FindFirstChild("Base")
                    local spawn = base and base:FindFirstChild("Spawn")
                    if spawn and spawn:IsA("BasePart") then
                        local dist = (spawn.Position - rpos).Magnitude
                        if dist < nearestDist and dist <= maxRadius then
                            local att = spawn:FindFirstChild("PromptAttachment")
                            if att then
                                for _, child in ipairs(att:GetChildren()) do
                                    if child:IsA("ProximityPrompt") and child.ActionText and child.ActionText:find("Steal", 1, true) then
                                        nearestPrompt, nearestDist, nearestName = child, dist, pod.Name
                                        break
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    return nearestPrompt, nearestName
end

local function setStealProgressUI(p)
    if progressFill then progressFill.Size = UDim2.new(p, 0, 1, 0) end
    if progressPct then progressPct.Text = _floor(p * 100) .. "%" end
end

local function fireStealPrompt(data, prompt, podName)
    pcall(function()
        for _, f in ipairs(data.trigger) do task.spawn(f) end
        local remote = ReplicatedStorage:FindFirstChild("StealAnimal")
        if remote and podName then remote:FireServer(podName) end
        if prompt then prompt:Fire() end
    end)
end

local function executeSteal(prompt, podName)
    if isStealing then return end
    if math.random(30) == 1 then
        for p in pairs(Steal.Data) do if not p.Parent then Steal.Data[p] = nil end end
    end
    if not Steal.Data[prompt] then
        Steal.Data[prompt] = { hold = {}, trigger = {}, ready = true }
        pcall(function()
            if getconnections then
                for _, c in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
                    if c.Function then table.insert(Steal.Data[prompt].hold, c.Function) end
                end
                for _, c in ipairs(getconnections(prompt.Triggered)) do
                    if c.Function then table.insert(Steal.Data[prompt].trigger, c.Function) end
                end
            end
        end)
    end
    local data = Steal.Data[prompt]
    if not data.ready then return end
    data.ready = false
    isStealing = true
    setStealProgressUI(0)

    task.spawn(function()
        for _, f in ipairs(data.hold) do task.spawn(f) end
        local startTime = _tick()
        local duration = Steal.StealDuration

        local function outOfRangeOrGone()
            if not prompt.Parent or not prompt.Parent.Parent then return true end
            local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
            return hrp and (hrp.Position - prompt.Parent.Parent.Position).Magnitude > Steal.StealRadius
        end

        while isStealing and Steal.AutoStealEnabled do
            local elapsed = _tick() - startTime
            if elapsed >= autoGrabStopTime then break end
            setStealProgressUI(_clamp(elapsed / duration, 0, 1))
            if outOfRangeOrGone() then break end
            task.wait()
        end

        local stopProgress = _clamp(autoGrabStopTime / duration, 0, 1)
        setStealProgressUI(stopProgress)
        local phase2Timeout = math.max(2.99 - autoGrabStopTime - math.max(duration - autoGrabStopTime, 0), 0.05)
        local phase2Start = _tick()

        while isStealing and Steal.AutoStealEnabled do
            if _tick() - phase2Start >= phase2Timeout then
                setStealProgressUI(0)
                data.ready = true
                isStealing = false
                task.wait()
                local np, nn = findNearestPrompt()
                if np then executeSteal(np, nn) end
                return
            end
            if outOfRangeOrGone() then
                isStealing = false
                setStealProgressUI(0)
                data.ready = true
                return
            end
            local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
            if hrp and (hrp.Position - prompt.Parent.Parent.Position).Magnitude <= autoGrabSetDelayRadius then
                break
            end
            task.wait()
        end

        if isStealing and Steal.AutoStealEnabled then
            local fillStart = _tick()
            local fillDuration = math.max(duration - autoGrabStopTime, 0.05)
            while true do
                local fp = _clamp((_tick() - fillStart) / fillDuration, 0, 1)
                setStealProgressUI(stopProgress + fp * (1 - stopProgress))
                if fp >= 1 then
                    fireStealPrompt(data, prompt, podName)
                    break
                end
                task.wait()
            end
        end

        setStealProgressUI(0)
        data.ready = true
        isStealing = false
    end)
end

function startAutoSteal()
    if stealConnection then
        local connected = false
        pcall(function() connected = stealConnection.Connected == true end)
        if connected then
            Steal.StealRadius = CONFIG.STEAL_RANGE
            Steal.AutoStealEnabled = true
            CONFIG.AUTO_STEAL_ENABLED = true
            return true
        end
        safeDisconnect(stealConnection); stealConnection = nil
    end
    Steal.StealRadius = CONFIG.STEAL_RANGE
    Steal.AutoStealEnabled = true
    CONFIG.AUTO_STEAL_ENABLED = true
    local lastScan = 0
    stealConnection = RunService.Heartbeat:Connect(function()
        if not Steal.AutoStealEnabled or isStealing then return end
        local now = _tick()
        if now - lastScan < 0.03 then return end
        lastScan = now
        local p, n = findNearestPrompt()
        if p then executeSteal(p, n) end
    end)
    return true
end

function stopAutoSteal()
    safeDisconnect(stealConnection); stealConnection = nil
    isStealing = false
    Steal.AutoStealEnabled = false
    CONFIG.AUTO_STEAL_ENABLED = false
    if progressFill then TS:Create(progressFill, TweenInfo.new(0.2), { Size = UDim2.new(0, 0, 1, 0) }):Play() end
    if progressPct then progressPct.Text = "0%" end
end

-- ============================================================================
-- TP DOWN, ANTI-RAGDOLL (V1/V2), ANTI-DIE, ANTI-FLING, RAGDOLL COUNTDOWN
-- ============================================================================
local function doTpDown()
    pcall(function()
        local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        if not root then return end
        root.CFrame = _CFnew(root.Position.X, -7, root.Position.Z) * CFrame.Angles(0, select(2, root.CFrame:ToEulerAnglesYXZ()), 0)
        root.AssemblyLinearVelocity = _V3zero
        root.Velocity = _V3zero
    end)
end

local _tpDownFlashSeq = 0
local function flashMobTpDown(dur)
    _tpDownFlashSeq = _tpDownFlashSeq + 1
    local seq = _tpDownFlashSeq
    local pulseDur = math.min(dur or 0.05, 0.06)
    if mobSetTpDown then
        pcall(mobSetTpDown, false)
        task.defer(function()
            if _tpDownFlashSeq ~= seq or not mobSetTpDown then return end
            pcall(mobSetTpDown, true)
            task.delay(pulseDur, function()
                if _tpDownFlashSeq == seq and mobSetTpDown then
                    pcall(mobSetTpDown, false)
                end
            end)
        end)
    end
end

local _lastAutoTpDown = 0
RunService.Heartbeat:Connect(function()
    if not autoTpDownEnabled then return end
    local now = _tick()
    if now - _lastAutoTpDown < 0.35 then return end
    local char = LP.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not root or not hum or hum.Health <= 0 then return end
    local hLimit = tpHeightValue or 17
    if root.Position.Y >= hLimit then
        _lastAutoTpDown = now
        doTpDown()
        flashMobTpDown(0.05)
    end
end)

-- AntiRagdoll V1
local AntiRagdollV1 = { active = false, isBoosting = false, cachedChar = nil, conns = {} }
local function isRagdollType(st)
    return st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown
end

function AntiRagdollV1.isRunning() return AntiRagdollV1.active end

function AntiRagdollV1.stop()
    AntiRagdollV1.active = false
    if AntiRagdollV1.isBoosting and AntiRagdollV1.cachedChar and AntiRagdollV1.cachedChar.humanoid then
        AntiRagdollV1.cachedChar.humanoid.WalkSpeed = 16
    end
    AntiRagdollV1.isBoosting = false
    for _, conn in ipairs(AntiRagdollV1.conns) do safeDisconnect(conn) end
    AntiRagdollV1.conns = {}
    AntiRagdollV1.cachedChar = nil
end

local function cacheCharV1()
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not hum or not root then return false end
    AntiRagdollV1.cachedChar = { character = char, humanoid = hum, root = root }
    return true
end

function AntiRagdollV1.start()
    if AntiRagdollV1.active then return end
    AntiRagdollV1.stop()
    if not cacheCharV1() then return end
    AntiRagdollV1.active = true
    table.insert(AntiRagdollV1.conns, RunService.RenderStepped:Connect(function()
        local cam = Workspace.CurrentCamera
        local hum = AntiRagdollV1.cachedChar and AntiRagdollV1.cachedChar.humanoid
        if cam and hum and cam.CameraSubject ~= hum then
            cam.CameraSubject = hum
        end
    end))
    table.insert(AntiRagdollV1.conns, LP.CharacterAdded:Connect(function()
        AntiRagdollV1.isBoosting = false
        task.wait(0.5)
        cacheCharV1()
    end))
    task.spawn(function()
        while AntiRagdollV1.active do
            task.wait()
            local c = AntiRagdollV1.cachedChar
            local rag = c and c.humanoid and isRagdollType(c.humanoid:GetState())
            if rag then
                pcall(function() LP:SetAttribute("RagdollEndTime", Workspace:GetServerTimeNow()) end)
                for _, d in ipairs(c.character:GetDescendants()) do
                    if d:IsA("BallSocketConstraint") or (d:IsA("Attachment") and d.Name:find("RagdollAttachment", 1, true)) then
                        d:Destroy()
                    end
                end
                if not AntiRagdollV1.isBoosting then
                    AntiRagdollV1.isBoosting = true
                    c.humanoid.WalkSpeed = 400
                end
                if c.humanoid.Health > 0 then c.humanoid:ChangeState(Enum.HumanoidStateType.Running) end
                c.root.Anchored = false
            elseif AntiRagdollV1.isBoosting and c and c.humanoid then
                AntiRagdollV1.isBoosting = false
                c.humanoid.WalkSpeed = 16
            end
        end
    end)
end

-- AntiRagdoll V2
local AntiRagdollV2 = { Enabled = false, Connection = nil, ResetCooldown = 0 }
local function stopAntiRagdollV2()
    AntiRagdollV2.Enabled = false
    safeDisconnect(AntiRagdollV2.Connection); AntiRagdollV2.Connection = nil
    AntiRagdollV2.ResetCooldown = 0
end

local function startAntiRagdollV2()
    if AntiRagdollV2.Connection then return end
    AntiRagdollV2.Enabled = true
    AntiRagdollV2.Connection = RunService.Heartbeat:Connect(function()
        if not AntiRagdollV2.Enabled then return end
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not hum or not root or hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead then return end
        local now = _tick()
        if isRagdollType(hum:GetState()) and now - AntiRagdollV2.ResetCooldown > 0.15 then
            AntiRagdollV2.ResetCooldown = now
            pcall(function()
                if hum:GetState() == Enum.HumanoidStateType.GettingUp or hum.Health <= 0 then return end
                hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                root.Velocity, root.RotVelocity = _V3zero, _V3zero
                root.AssemblyLinearVelocity, root.AssemblyAngularVelocity = _V3zero, _V3zero
                for _, obj in ipairs(char:GetDescendants()) do
                    if obj:IsA("Motor6D") or obj:IsA("Constraint") then obj.Enabled = true end
                end
                Workspace.CurrentCamera.CameraSubject = hum
                local PM = LP.PlayerScripts:FindFirstChild("PlayerModule")
                local CM = PM and require(PM:FindFirstChild("ControlModule"))
                if CM then CM:Enable() end
                hum.AutoRotate, hum.PlatformStand, hum.Sit = true, false, false
            end)
        end
    end)
end

function setAntiRagdollMode(mode)
    if AntiRagdollV1.isRunning() then AntiRagdollV1.stop() end
    if AntiRagdollV2.Enabled then stopAntiRagdollV2() end
    if mode == "v1" or mode == "v2" then
        antiRagdollMode = mode
        if mode == "v1" then AntiRagdollV1.start() else startAntiRagdollV2() end
    else
        antiRagdollMode = "off"
    end
    if setAntiRagdollVisual then setAntiRagdollVisual(antiRagdollMode ~= "off") end
    if updateAntiRagdollModeUI then updateAntiRagdollModeUI(antiRagdollMode) end
    saveAllSettings()
end

-- Anti Die
local AntiDieModule = { enabled = false, healthConn = nil, diedConn = nil, charConn = nil, humanoid = nil, _reviving = false }
local function disconnectAntiDieHum()
    safeDisconnect(AntiDieModule.healthConn); AntiDieModule.healthConn = nil
    safeDisconnect(AntiDieModule.diedConn); AntiDieModule.diedConn = nil
    AntiDieModule.humanoid = nil
end

local function activateOnCharacter(char)
    if not AntiDieModule.enabled then return end
    char = char or LP.Character or LP.CharacterAdded:Wait()
    local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 3)
    if not hum or not AntiDieModule.enabled then return end
    disconnectAntiDieHum()
    AntiDieModule.humanoid = hum
    pcall(function()
        hum.BreakJointsOnDeath = false
        hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
        hum:SetStateEnabled(Enum.HumanoidStateType.Dying, false)
    end)
    local function revive()
        if not AntiDieModule.enabled or not char.Parent or not hum.Parent or AntiDieModule._reviving then return end
        AntiDieModule._reviving = true
        pcall(function()
            hum.Health = hum.MaxHealth
            hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
            if hum.Health > 0 then hum:ChangeState(Enum.HumanoidStateType.Running) end
        end)
        task.delay(0.2, function() AntiDieModule._reviving = false end)
    end
    AntiDieModule.healthConn = hum:GetPropertyChangedSignal("Health"):Connect(function()
        if hum.Health <= 0 then revive() end
    end)
    AntiDieModule.diedConn = hum.Died:Connect(function()
        task.defer(revive)
    end)
end

function AntiDieModule.start()
    AntiDieModule.enabled = true
    safeDisconnect(AntiDieModule.charConn)
    AntiDieModule.charConn = LP.CharacterAdded:Connect(function(char)
        if AntiDieModule.enabled then task.defer(activateOnCharacter, char) end
    end)
    task.defer(activateOnCharacter, LP.Character)
end

function AntiDieModule.stop()
    AntiDieModule.enabled = false
    safeDisconnect(AntiDieModule.charConn); AntiDieModule.charConn = nil
    local hum = AntiDieModule.humanoid
    disconnectAntiDieHum()
    if hum and hum.Parent then
        pcall(function()
            hum.BreakJointsOnDeath = true
            hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
        end)
    end
end
_G.AntiDie = AntiDieModule

-- Anti Fling
local AntiFlingModule = { enabled = false, connection = nil, threshold = 80, spinThreshold = 40 }
function AntiFlingModule.start()
    AntiFlingModule.enabled = true
    safeDisconnect(AntiFlingModule.connection)
    AntiFlingModule.connection = RunService.Heartbeat:Connect(function()
        if not AntiFlingModule.enabled then return end
        local char = LP.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not root or (hum and (hum.Health <= 0 or hum.SeatPart)) then return end
        local vel = root.AssemblyLinearVelocity
        if _V3new(vel.X, 0, vel.Z).Magnitude > AntiFlingModule.threshold then
            pcall(function()
                root.AssemblyLinearVelocity = _V3new(0, vel.Y, 0)
                root.AssemblyAngularVelocity = _V3zero
            end)
        elseif root.AssemblyAngularVelocity.Magnitude > AntiFlingModule.spinThreshold then
            pcall(function() root.AssemblyAngularVelocity = _V3zero end)
        end
    end)
end

function AntiFlingModule.stop()
    AntiFlingModule.enabled = false
    safeDisconnect(AntiFlingModule.connection); AntiFlingModule.connection = nil
end
_G._NINEAntiFling = AntiFlingModule

-- Ragdoll Countdown Billboard
do
    local _ragRunning, _wasRag = false, false
    local function startRagCountdown()
        if not ragdollCountdownEnabled or _ragRunning then return end
        _ragRunning = true
        task.spawn(function()
            local char = LP.Character
            local upperTorso = char and char:FindFirstChild("UpperTorso")
            local torso = char and char:FindFirstChild("Torso")
            local head = char and char:FindFirstChild("Head")
            local adornee = upperTorso or torso or head
            local offset = upperTorso and _V3new(0, 0.35, 0) or (torso and _V3new(0, 0.45, 0) or _V3new(0, -1.1, 0))
            local pGui = LP:FindFirstChild("PlayerGui")
            if not adornee or not pGui then _ragRunning = false; return end
            safeDestroy(pGui:FindFirstChild("RagCountdownBillboard"))
            local bb = Instance.new("BillboardGui")
            bb.Name, bb.Size, bb.StudsOffset, bb.AlwaysOnTop, bb.Adornee, bb.Parent = "RagCountdownBillboard", UDim2.new(0, 84, 0, 42), offset, true, adornee, pGui
            local lbl = Instance.new("TextLabel", bb)
            lbl.Size, lbl.AnchorPoint, lbl.Position, lbl.BackgroundTransparency = UDim2.fromScale(1, 1), Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5), 1
            lbl.Font, lbl.TextScaled, lbl.TextColor3, lbl.TextStrokeColor3, lbl.TextStrokeTransparency = Enum.Font.GothamBlack, true, getThemeColor(), Color3.new(0, 0, 0), 0
            local grad = Instance.new("UIGradient", lbl)
            grad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, getThemeColor()), ColorSequenceKeypoint.new(0.3, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, getThemeColor()) })
            grad.Rotation = 45

            local timeLeft = 2.5
            while timeLeft > 0 and bb.Parent do
                lbl.Text = string.format("%.1f", timeLeft)
                task.wait(0.1)
                timeLeft = timeLeft - 0.1
            end
            if bb.Parent then
                lbl.Text = "READY!"
                task.wait(0.5)
                safeDestroy(bb)
            end
            _ragRunning = false
        end)
    end
    RunService.Heartbeat:Connect(function()
        local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then _wasRag = false; return end
        local inRag = isRagdollType(hum:GetState())
        if inRag and not _wasRag then _wasRag = true; startRagCountdown() elseif not inRag then _wasRag = false end
    end)
end

-- ============================================================================
-- ESP & ANTI TP ESP & ENEMY SPEED
-- ============================================================================
espHighlightCache, espBoxCache, espTrackerCache = {}, {}, {}
local espNameCache, espConn, _espLastRun, _espGui, _espTrackerGui = {}, nil, 0, nil, nil

local function clearESP()
    for _, tbl in ipairs({ espHighlightCache, espBoxCache, espTrackerCache, espNameCache }) do
        for _, obj in pairs(tbl) do safeDestroy(obj) end
    end
    espHighlightCache, espBoxCache, espTrackerCache, espNameCache = {}, {}, {}, {}
end

local function getESPGui()
    if _espGui and _espGui.Parent then return _espGui end
    local pg = LP:FindFirstChildOfClass("PlayerGui") or LP:WaitForChild("PlayerGui", 5)
    if not pg then return nil end
    safeDestroy(pg:FindFirstChild("NINEESP"))
    safeDestroy(pg:FindFirstChild("NINEESPTracker"))
    _espGui = Instance.new("ScreenGui")
    _espGui.Name, _espGui.ResetOnSpawn, _espGui.IgnoreGuiInset, _espGui.DisplayOrder, _espGui.ZIndexBehavior, _espGui.Parent = "NINEESP", false, true, -1000, Enum.ZIndexBehavior.Sibling, pg
    _espTrackerGui = Instance.new("ScreenGui")
    _espTrackerGui.Name, _espTrackerGui.ResetOnSpawn, _espTrackerGui.IgnoreGuiInset, _espTrackerGui.DisplayOrder, _espTrackerGui.ZIndexBehavior, _espTrackerGui.Parent = "NINEESPTracker", false, true, -1100, Enum.ZIndexBehavior.Sibling, pg
    return _espGui
end

local function removeESPPlayer(plr)
    safeDestroy(espHighlightCache[plr]); espHighlightCache[plr] = nil
    safeDestroy(espBoxCache[plr]); espBoxCache[plr] = nil
    safeDestroy(espTrackerCache[plr]); espTrackerCache[plr] = nil
    safeDestroy(espNameCache[plr]); espNameCache[plr] = nil
end

local function ensureESPPlayer(plr)
    if plr == LP then return end
    local g = getESPGui()
    if not g then return end
    if not espBoxCache[plr] then
        local box = Instance.new("Frame", g)
        box.Name, box.BackgroundColor3, box.BackgroundTransparency, box.BorderSizePixel, box.Visible, box.ZIndex = "ESP_BOX_" .. plr.Name, Color3.new(1, 1, 1), 0.78, 0, false, 9999
        local st = Instance.new("UIStroke", box)
        st.Color, st.Thickness, st.ApplyStrokeMode = Color3.new(1, 1, 1), 1.6, Enum.ApplyStrokeMode.Border
        espBoxCache[plr] = box
    end
    if not espTrackerCache[plr] and _espTrackerGui then
        local line = Instance.new("Frame", _espTrackerGui)
        line.Name, line.AnchorPoint, line.BackgroundColor3, line.BackgroundTransparency, line.BorderSizePixel, line.Visible, line.ZIndex = "ESP_TRACKER_" .. plr.Name, Vector2.new(0.5, 0.5), Color3.new(1, 1, 1), 0.05, 0, false, 9998
        espTrackerCache[plr] = line
    end
    if not espNameCache[plr] then
        local lbl = Instance.new("TextLabel", g)
        lbl.Name, lbl.BackgroundTransparency, lbl.TextColor3, lbl.TextStrokeColor3, lbl.TextStrokeTransparency = "ESP_NAME_" .. plr.Name, 1, Color3.new(1, 1, 1), Color3.new(0, 0, 0), 0.35
        lbl.Font, lbl.TextSize, lbl.TextYAlignment, lbl.Visible, lbl.ZIndex = Enum.Font.GothamBold, 11, Enum.TextYAlignment.Bottom, false, 10000
        espNameCache[plr] = lbl
    end
    if plr.Character then
        local old = espHighlightCache[plr]
        if not old or old.Parent ~= plr.Character then
            safeDestroy(old)
            safeDestroy(plr.Character:FindFirstChild("NINEESPHighlight"))
            local hl = Instance.new("Highlight", plr.Character)
            hl.Name, hl.FillColor, hl.OutlineColor = "NINEESPHighlight", getThemeColor(), getThemeColor()
            hl.FillTransparency, hl.OutlineTransparency, hl.DepthMode, hl.Enabled, hl.Adornee = 0.58, 0, Enum.HighlightDepthMode.AlwaysOnTop, espEnabled, plr.Character
            espHighlightCache[plr] = hl
        end
    end
end

local function pointLine(line, x1, y1, x2, y2)
    if not line then return end
    local dx, dy = x2 - x1, y2 - y1
    line.Position = UDim2.fromOffset((x1 + x2) * 0.5, (y1 + y2) * 0.5)
    line.Size = UDim2.fromOffset(_sqrt(dx * dx + dy * dy), 1)
    line.Rotation = math.deg(math.atan2(dy, dx))
end

local function updateESP()
    local now = _tick()
    if now - _espLastRun < 0.03 then return end
    _espLastRun = now
    if not espEnabled then
        for _, hl in pairs(espHighlightCache) do if hl then hl.Enabled = false end end
        for _, box in pairs(espBoxCache) do if box then box.Visible = false end end
        for _, line in pairs(espTrackerCache) do if line then line.Visible = false end end
        for _, lbl in pairs(espNameCache) do if lbl then lbl.Visible = false end end
        return
    end
    if not getESPGui() then return end
    local cam = Workspace.CurrentCamera
    local myRoot = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if not cam or not myRoot then return end
    local myPoint, myOnScreen = cam:WorldToViewportPoint(myRoot.Position)
    local themeCol = getThemeColor()
    local seen = {}

    for _, plr in ipairs(_GetPlayersCached()) do
        if plr ~= LP then
            seen[plr] = true
            ensureESPPlayer(plr)
            local char = plr.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local head = char and char:FindFirstChild("Head")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local hl, box, tracker, nameLabel = espHighlightCache[plr], espBoxCache[plr], espTrackerCache[plr], espNameCache[plr]
            if not (root and head and hum and hum.Health > 0) then
                if hl then hl.Enabled = false end
                if box then box.Visible = false end
                if tracker then tracker.Visible = false end
                if nameLabel then nameLabel.Visible = false end
            else
                if hl then hl.FillColor, hl.OutlineColor, hl.Enabled = themeCol, themeCol, true end
                local top = cam:WorldToViewportPoint(root.Position + _V3new(0, 3.2, 0))
                local bottom = cam:WorldToViewportPoint(root.Position + _V3new(0, -3, 0))
                if top.Z > 0 and bottom.Z > 0 then
                    local height = math.abs(bottom.Y - top.Y)
                    local width = height * 0.55
                    local cx, cy = (top.X + bottom.X) * 0.5, (top.Y + bottom.Y) * 0.5
                    if box then
                        box.Position = UDim2.fromOffset(cx - width * 0.5, cy - height * 0.5)
                        box.Size = UDim2.fromOffset(width, height)
                        box.Visible = espBoxEnabled
                        local st = box:FindFirstChildOfClass("UIStroke")
                        if st then st.Color = themeCol end
                    end
                    if nameLabel then
                        nameLabel.Text = string.format("%s  Speed: %.1f", plr.DisplayName or plr.Name, root.AssemblyLinearVelocity.Magnitude)
                        nameLabel.Position = UDim2.fromOffset(cx - width * 0.75, cy - height * 0.5 - 18)
                        nameLabel.Size = UDim2.fromOffset(width * 1.5, 18)
                        nameLabel.Visible = espBoxEnabled
                    end
                    if tracker then
                        pointLine(tracker, myPoint.X, myPoint.Y, cx, cy)
                        tracker.Visible = espTrackerEnabled and myOnScreen
                        tracker.BackgroundColor3 = themeCol
                    end
                else
                    if box then box.Visible = false end
                    if nameLabel then nameLabel.Visible = false end
                    if tracker then
                        local off = cam:WorldToViewportPoint(root.Position)
                        local tx, ty = off.X, off.Y
                        if off.Z <= 0 then tx, ty = cam.ViewportSize.X - tx, cam.ViewportSize.Y - ty end
                        pointLine(tracker, cam.ViewportSize.X * 0.5, cam.ViewportSize.Y * 0.5, tx, ty)
                        tracker.Visible = espTrackerEnabled
                        tracker.BackgroundColor3 = themeCol
                    end
                end
            end
        end
    end
    for plr in pairs(espHighlightCache) do if not seen[plr] then removeESPPlayer(plr) end end
end

Players.PlayerAdded:Connect(function(plr)
    if espEnabled then task.defer(ensureESPPlayer, plr) end
end)
Players.PlayerRemoving:Connect(removeESPPlayer)

function toggleESP(on)
    espEnabled = on == true
    if espEnabled then
        if not espConn then espConn = RunService.RenderStepped:Connect(updateESP) end
        getESPGui()
    else
        safeDisconnect(espConn); espConn = nil
        clearESP()
    end
    if setESPVIsual then setESPVIsual(espEnabled) end
end

function toggleESPBox(on)
    espBoxEnabled = on == true
    if setESPBoxVisual then setESPBoxVisual(espBoxEnabled) end
    if type(saveAllSettings) == "function" then pcall(saveAllSettings) end
end

function toggleESPTracker(on)
    espTrackerEnabled = on == true
    if setESPTrackerVisual then setESPTrackerVisual(espTrackerEnabled) end
    if type(saveAllSettings) == "function" then pcall(saveAllSettings) end
end

function toggleRagdollCountdown(on)
    ragdollCountdownEnabled = on == true
    if not ragdollCountdownEnabled then
        local pg = LP:FindFirstChildOfClass("PlayerGui")
        safeDestroy(pg and pg:FindFirstChild("RagCountdownBillboard"))
    end
    if setRagdollCountdownVisual then setRagdollCountdownVisual(ragdollCountdownEnabled) end
end

-- Anti TP ESP
do
    local antiTpEsp = {
        Enabled = false,
        Settings = { Color = Color3.fromRGB(132, 70, 255), MaxDistance = 300, MaxAcceptedSpeed = 300, GhostShowDistance = 3, GhostHideDistance = 3 },
        Connections = {},
        Ghosts = {},
    }
    _G._NINEAntiTpEsp = antiTpEsp
    safeDestroy(Workspace:FindFirstChild("NINEAntiTpGhosts"))
    local antiTpFolder = Instance.new("Folder", Workspace)
    antiTpFolder.Name = "NINEAntiTpGhosts"
    local observed = setmetatable({}, { __mode = "k" })
    local renderStates = setmetatable({}, { __mode = "k" })

    local function validVec(v)
        return typeof(v) == "Vector3" and v.X == v.X and v.Y == v.Y and v.Z == v.Z and math.abs(v.X) < 1e6 and math.abs(v.Y) < 1e6 and math.abs(v.Z) < 1e6
    end

    local function createGhost(name)
        local model = Instance.new("Model")
        model.Name = "NINEGhost_" .. tostring(name)
        local function mkPart(sz)
            local p = Instance.new("Part", model)
            p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch, p.CastShadow = true, false, false, false, false
            p.Material, p.Size, p.Transparency = Enum.Material.Neon, sz, 0.35
            p.TopSurface, p.BottomSurface = Enum.SurfaceType.Smooth, Enum.SurfaceType.Smooth
            return p
        end
        local ghost = {
            Model = model,
            Torso = mkPart(_V3new(2, 2, 1)), Head = mkPart(_V3new(1.2, 1.2, 1.2)),
            LeftArm = mkPart(_V3new(0.9, 2, 0.9)), RightArm = mkPart(_V3new(0.9, 2, 0.9)),
            LeftLeg = mkPart(_V3new(0.9, 2, 0.9)), RightLeg = mkPart(_V3new(0.9, 2, 0.9)),
        }
        local bb = Instance.new("BillboardGui", ghost.Head)
        bb.Size, bb.StudsOffset, bb.AlwaysOnTop = UDim2.new(0, 110, 0, 18), _V3new(0, 1.6, 0), true
        local lbl = Instance.new("TextLabel", bb)
        lbl.Size, lbl.BackgroundTransparency, lbl.Text, lbl.Font, lbl.TextSize, lbl.TextStrokeTransparency = UDim2.fromScale(1, 1), 1, tostring(name), Enum.Font.GothamBlack, 12, 0
        ghost.Label = lbl
        model.Parent = antiTpFolder
        return ghost
    end

    local function showGhost(player, pos, root)
        if not antiTpEsp.Enabled then return end
        local ghost = antiTpEsp.Ghosts[player]
        if not ghost then ghost = createGhost(player.Name); antiTpEsp.Ghosts[player] = ghost end
        if not ghost.Model.Parent then ghost.Model.Parent = antiTpFolder end
        ghost.Shown = true
        local yaw = 0
        pcall(function() local _, y = root.CFrame:ToEulerAnglesYXZ(); yaw = y end)
        local cf = _CFnew(pos) * CFrame.Angles(0, yaw, 0)
        ghost.Torso.CFrame = cf
        ghost.Head.CFrame = cf * _CFnew(0, 1.6, 0)
        ghost.LeftArm.CFrame = cf * _CFnew(-1.45, 0, 0)
        ghost.RightArm.CFrame = cf * _CFnew(1.45, 0, 0)
        ghost.LeftLeg.CFrame = cf * _CFnew(-0.55, -2, 0)
        ghost.RightLeg.CFrame = cf * _CFnew(0.55, -2, 0)
        local col = antiTpEsp.Settings.Color
        for _, ch in ipairs(ghost.Model:GetChildren()) do
            if ch:IsA("BasePart") then ch.Color = col end
        end
        ghost.Label.TextColor3 = col
    end

    local function hideGhost(player)
        local g = antiTpEsp.Ghosts[player]
        if g then g.Model.Parent = nil; g.Shown = false end
    end

    local hbAcc, rsAcc = 0, 0
    table.insert(antiTpEsp.Connections, RunService.Heartbeat:Connect(function(dt)
        if not antiTpEsp.Enabled then return end
        hbAcc = hbAcc + (dt or 0.016)
        if hbAcc < 1 / 30 then return end
        hbAcc = 0
        local myRoot = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        if not myRoot then return end
        local now = os.clock()
        for _, player in ipairs(_GetPlayersCached()) do
            if player ~= LP then
                local char = player.Character
                local root = char and char:FindFirstChild("HumanoidRootPart")
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                if root and hum and hum.Health > 0 then
                    local pos = root.Position
                    local dist = validVec(pos) and (myRoot.Position - pos).Magnitude or _huge
                    local valid = validVec(pos) and pos.Y > -30 and pos.Y < 350 and dist <= antiTpEsp.Settings.MaxDistance and root.AssemblyLinearVelocity.Magnitude <= 180 and root.AssemblyAngularVelocity.Magnitude <= 45
                    local st = observed[player]
                    if not st or st.Character ~= char then
                        st = { Character = char, Locked = false, CandidateCount = 0 }
                        observed[player] = st
                    end
                    if validVec(pos) and st.LastObserved and (pos - st.LastObserved).Magnitude >= 8 then st.Locked = true end
                    if not valid then
                        st.Locked, st.Candidate, st.CandidateAt, st.CandidateCount = true, nil, nil, 0
                    elseif not st.Locked then
                        if st.Candidate and (pos - st.Candidate).Magnitude <= 7 then
                            st.Candidate = st.Candidate:Lerp(pos, 0.35)
                            st.CandidateCount = st.CandidateCount + 1
                            if st.CandidateCount >= 4 and (now - (st.CandidateAt or now)) >= 0.1 then
                                st.Position, st.PositionAt, st.Confirmed = st.Candidate, now, true
                            end
                        else
                            st.Candidate, st.CandidateAt, st.CandidateCount = pos, now, 1
                        end
                    end
                    if validVec(pos) then st.LastObserved = pos end
                end
            end
        end
    end))

    table.insert(antiTpEsp.Connections, RunService.RenderStepped:Connect(function(dt)
        if not antiTpEsp.Enabled then return end
        rsAcc = rsAcc + (dt or 0.016)
        if rsAcc < 1 / 144 then return end
        rsAcc = 0
        local myRoot = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        if not myRoot then return end
        local now = os.clock()
        for _, player in ipairs(_GetPlayersCached()) do
            if player ~= LP then
                local char = player.Character
                local root = char and char:FindFirstChild("HumanoidRootPart")
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                if root and hum and hum.Health > 0 then
                    local st = renderStates[player]
                    if not st or st.Character ~= char then
                        st = { Character = char, At = now, CandidateAt = 0, CandidateCount = 0, Frozen = false }
                        renderStates[player] = st
                    end
                    local pos = root.Position
                    if validVec(pos) and (pos.Y < -35 or pos.Y > 350) then
                        hideGhost(player)
                    else
                        local obs = observed[player]
                        if not st.Position then
                            st.Position = (obs and obs.Confirmed and obs.Character == char and obs.Position) or pos
                            st.At = now
                            st.Frozen = obs and obs.Confirmed == true or false
                        else
                            local elapsed = math.max(now - (st.At or now), 1 / 240)
                            local moved = (pos - st.Position).Magnitude
                            if (not st.Frozen and moved <= antiTpEsp.Settings.MaxAcceptedSpeed * elapsed) or (st.Frozen and moved <= 12) then
                                st.Position, st.At, st.Frozen = pos, now, false
                            elseif not st.Candidate or (pos - st.Candidate).Magnitude > 9 then
                                st.Candidate, st.CandidateAt, st.CandidateCount = pos, now, 1
                            else
                                st.Candidate = st.Candidate:Lerp(pos, 0.45)
                                st.CandidateCount = st.CandidateCount + 1
                                if st.CandidateCount >= 3 and (now - st.CandidateAt) >= 0.075 then
                                    st.Position, st.At, st.Candidate, st.CandidateCount, st.Frozen = pos, now, nil, 0, false
                                end
                            end
                        end
                        if st.Position and (st.Position - myRoot.Position).Magnitude <= antiTpEsp.Settings.MaxDistance then
                            local delta = (st.Position - pos).Magnitude
                            if delta >= antiTpEsp.Settings.GhostShowDistance or (antiTpEsp.Ghosts[player] and antiTpEsp.Ghosts[player].Shown and delta > antiTpEsp.Settings.GhostHideDistance) then
                                showGhost(player, st.Position, root)
                            elseif delta <= antiTpEsp.Settings.GhostHideDistance then
                                hideGhost(player)
                            end
                        else
                            hideGhost(player)
                        end
                    end
                else
                    hideGhost(player)
                end
            end
        end
    end))

    table.insert(antiTpEsp.Connections, Players.PlayerRemoving:Connect(function(player)
        local g = antiTpEsp.Ghosts[player]
        if g then safeDestroy(g.Model); antiTpEsp.Ghosts[player] = nil end
        observed[player], renderStates[player] = nil, nil
    end))

    antiTpEsp.SetEnabled = function(on)
        antiTpEsp.Enabled = on == true
        if not antiTpEsp.Enabled then
            for player in pairs(antiTpEsp.Ghosts) do hideGhost(player) end
            table.clear(observed); table.clear(renderStates)
        end
    end
    antiTpEsp.SetColor = function(col) if typeof(col) == "Color3" then antiTpEsp.Settings.Color = col end end

    function toggleAntiTpEsp(on)
        antiTpEspEnabled = on == true
        antiTpEsp.SetEnabled(antiTpEspEnabled)
        if setAntiTpEspVisual then setAntiTpEspVisual(antiTpEspEnabled) end
    end
end

-- Enemy Speed Labels & Local Speed Indicator
local _enemySpeedAcc = 0
local function updateEnemySpeedLabels()
    _enemySpeedAcc = _enemySpeedAcc + 1
    if _enemySpeedAcc < 6 then return end
    _enemySpeedAcc = 0
    local themeCol = getThemeColor()
    for _, player in ipairs(_GetPlayersCached()) do
        if player ~= LP then
            local char = player.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local label = enemySpeedLabels[player]
            if hrp and hum and hum.Health > 0 then
                local v = hrp.AssemblyLinearVelocity
                local spd = _sqrt(v.X * v.X + v.Z * v.Z)
                local head = char:FindFirstChild("Head")
                if not label and head then
                    local bb = Instance.new("BillboardGui", head)
                    bb.Name, bb.Size, bb.StudsOffset, bb.AlwaysOnTop = "EnemySpeedGui", UDim2.new(0, 100, 0, 25), _V3new(0, 5.5, 0), true
                    label = Instance.new("TextLabel", bb)
                    label.Size, label.BackgroundTransparency, label.TextColor3 = UDim2.fromScale(1, 1), 1, themeCol
                    label.Font, label.TextScaled, label.TextStrokeTransparency, label.TextStrokeColor3 = Enum.Font.GothamBold, true, 0, Color3.new(0, 0, 0)
                    enemySpeedLabels[player] = label
                elseif label and label.Parent and label.Parent.Parent ~= char and head then
                    label.Parent.Parent = head
                end
                if label then
                    label.Text = string.format("%.1f", spd)
                    label.TextColor3 = themeCol
                end
            else
                if label and label.Parent then safeDestroy(label.Parent) end
                enemySpeedLabels[player] = nil
            end
        end
    end
end

Players.PlayerRemoving:Connect(function(player)
    local label = enemySpeedLabels[player]
    if label and label.Parent then safeDestroy(label.Parent) end
    enemySpeedLabels[player] = nil
end)

function startEnemySpeed()
    safeDisconnect(enemySpeedConn)
    enemySpeedConn = RunService.Heartbeat:Connect(updateEnemySpeedLabels)
end

function stopEnemySpeed()
    safeDisconnect(enemySpeedConn); enemySpeedConn = nil
end

function setupSpeedIndicator(char)
    local head = char:WaitForChild("Head", 5)
    if not head then return end
    safeDestroy(head:FindFirstChild("NINESpeedIndicator"))
    safeDestroy(head:FindFirstChild("DiscordText"))

    local themeCol = getThemeColor()
    local bb = Instance.new("BillboardGui", head)
    bb.Name, bb.Size, bb.StudsOffset, bb.AlwaysOnTop = "NINESpeedIndicator", UDim2.new(0, 220, 0, 50), _V3new(0, 3.0, 0), true

    local dLbl = Instance.new("TextLabel", bb)
    dLbl.Name, dLbl.Size, dLbl.Position = "DiscordLabel", UDim2.new(1, 0, 0.46, 0), UDim2.new(0, 0, 0, 0)
    dLbl.BackgroundTransparency, dLbl.Text = 1, "discord.gg/EbFrMchyyr"
    dLbl.TextColor3, dLbl.Font, dLbl.TextScaled = themeCol, Enum.Font.GothamBold, true
    dLbl.TextStrokeTransparency, dLbl.TextStrokeColor3 = 0, Color3.new(0, 0, 0)

    speedLabel = Instance.new("TextLabel", bb)
    speedLabel.Name, speedLabel.Size, speedLabel.Position = "SpeedValueLabel", UDim2.new(1, 0, 0.52, 0), UDim2.new(0, 0, 0.48, 0)
    speedLabel.BackgroundTransparency, speedLabel.Text = 1, "0.0"
    speedLabel.TextColor3, speedLabel.Font, speedLabel.TextScaled = themeCol, Enum.Font.GothamBlack, true
    speedLabel.TextStrokeTransparency, speedLabel.TextStrokeColor3 = 0, Color3.new(0, 0, 0)
end

-- ============================================================================
-- MODOS DE VELOCIDAD & AUTO CARRY
-- ============================================================================
function refreshSpeedModeLabel()
    if modeValLbl then
        modeValLbl.Text = laggerCarryToggled and "Lagger Carry" or (laggerToggled and "Lagger" or (speedMode and "Carry" or "Normal"))
    end
end

function resetMovementState()
    refreshSpeedModeLabel()
    if mobSetCarry then mobSetCarry(speedMode) end
    if mobSetLagger1 then mobSetLagger1(laggerToggled) end
    if mobSetLagger2 then mobSetLagger2(laggerCarryToggled) end
end

function toggleCarryMode()
    if laggerToggled or laggerCarryToggled then
        laggerToggled, laggerCarryToggled, speedMode = false, false, true
    else
        speedMode = not speedMode
    end
    resetMovementState()
end

function toggleLaggerCycle()
    if speedMode then
        speedMode, laggerToggled, laggerCarryToggled = false, true, false
    elseif laggerToggled then
        speedMode, laggerToggled, laggerCarryToggled = false, false, true
    else
        speedMode, laggerToggled, laggerCarryToggled = true, false, false
    end
    resetMovementState()
end

do
    local autoCarrySoft = { radius = 9.5, animals = {}, lastScan = 0, scanInterval = 2 }
    local autoCarryAS = { wasLow = false, locked = false, savedSpeedMode = nil, savedLagger = nil, savedLaggerCarry = nil }
    local autoCarryLatched = false
    local autoCarryCheckAt = 0
    local autoCarryIsCarrying = false

    local function scanAutoCarryAnimals()
        local now = _tick()
        if (now - (autoCarrySoft.lastScan or 0)) < (autoCarrySoft.scanInterval or 2) then return end
        autoCarrySoft.lastScan = now
        local list = {}
        local plots = getPlotsRoot() or Workspace:FindFirstChild("Plots")
        if not plots then autoCarrySoft.animals = list; return end
        for _, plot in ipairs(plots:GetChildren()) do
            if plot:IsA("Model") then
                local mine = false
                local sign = plot:FindFirstChild("PlotSign")
                local yourBase = sign and sign:FindFirstChild("YourBase")
                if yourBase and yourBase:IsA("BillboardGui") and yourBase.Enabled == true then mine = true end
                if not mine then
                    local podiums = plot:FindFirstChild("AnimalPodiums")
                    if podiums then
                        for _, podium in ipairs(podiums:GetChildren()) do
                            if podium:IsA("Model") then
                                local base = podium:FindFirstChild("Base")
                                local spawn = base and base:FindFirstChild("Spawn")
                                if spawn and spawn:IsA("BasePart") then list[#list + 1] = spawn.Position end
                            end
                        end
                    end
                end
            end
        end
        autoCarrySoft.animals = list
    end

    local function autoCarryNearTarget()
        scanAutoCarryAnimals()
        local char = LP.Character
        local root = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso"))
        if not root then return false end
        local best, rp = _huge, root.Position
        for _, pos in ipairs(autoCarrySoft.animals) do
            local d = (rp - pos).Magnitude
            if d < best then best = d end
        end
        return best <= (tonumber(autoCarrySoft.radius) or 9.5)
    end

    local function detectAutoCarry()
        local now = _tick()
        if now - autoCarryCheckAt < 0.05 then return autoCarryIsCarrying end
        autoCarryCheckAt = now
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        -- Primary signal (Vynx / Ambitious): reduced WalkSpeed while carrying
        local carrying = hum and hum.WalkSpeed > 0 and hum.WalkSpeed < 25
        if not carrying then
            carrying = LP:GetAttribute("Stealing") == true
                or (char and char:GetAttribute("Stealing") == true)
                or isCarryingBrainrot(false)
                or false
        end
        autoCarryIsCarrying = carrying == true
        return autoCarryIsCarrying
    end

    local function applyAutoCarryLock(wantCarry)
        if wantCarry then
            if not autoCarryAS.locked then
                autoCarryAS.savedSpeedMode = speedMode == true
                autoCarryAS.savedLagger = laggerToggled == true
                autoCarryAS.savedLaggerCarry = laggerCarryToggled == true
            end
            autoCarryAS.locked = true
            if laggerToggled and not laggerCarryToggled then
                speedMode, laggerToggled, laggerCarryToggled = false, false, true
            elseif not laggerToggled and not laggerCarryToggled then
                speedMode, laggerToggled, laggerCarryToggled = true, false, false
            end
            resetMovementState()
            autoCarryLatched = true
        else
            if autoCarryAS.locked then
                autoCarryAS.locked = false
                if autoCarryAS.savedSpeedMode == false and autoCarryAS.savedLaggerCarry == false then
                    speedMode = false
                    laggerToggled = autoCarryAS.savedLagger == true
                    laggerCarryToggled = false
                end
                autoCarryAS.savedSpeedMode = nil
                autoCarryAS.savedLagger = nil
                autoCarryAS.savedLaggerCarry = nil
            end
            resetMovementState()
            autoCarryLatched = false
        end
    end

    local function updateAutoSwitchToCarry()
        if autoCarrySpeedEnabled ~= true and autoCarrySoftEnabled ~= true then
            if autoCarryAS.locked then applyAutoCarryLock(false) end
            autoCarryAS.wasLow = false
            autoCarryLatched = false
            return
        end
        local isLow = detectAutoCarry()
        if autoCarrySoftEnabled == true then
            isLow = isLow or autoCarryNearTarget()
        end
        local needsSync = isLow and not speedMode and not laggerCarryToggled
        if isLow == autoCarryAS.wasLow and not needsSync then return end
        autoCarryAS.wasLow = isLow
        applyAutoCarryLock(isLow)
    end

    function _G.NINEShouldUseAutoCarry(isStealing)
        if speedMode or laggerCarryToggled then return true end
        if autoCarrySpeedEnabled ~= true and autoCarrySoftEnabled ~= true then
            autoCarryLatched = false
            return false
        end
        local carrying = isStealing or detectAutoCarry()
        if autoCarrySoftEnabled == true and autoCarryNearTarget() then carrying = true end
        if carrying then autoCarryLatched = true; return true end
        if autoCarryLatched and detectAutoCarry() then return true end
        autoCarryLatched = false
        return false
    end

    function _G.NINESetAutoCarrySpeed(on)
        autoCarrySpeedEnabled = on and true or false
        autoCarryCheckAt = 0
        autoCarryIsCarrying = false
        autoCarryAS.wasLow = false
        if not autoCarrySpeedEnabled and not autoCarrySoftEnabled then
            if autoCarryAS.locked then applyAutoCarryLock(false) end
            autoCarryLatched = false
        else
            updateAutoSwitchToCarry()
        end
        if setAutoCarrySpeedVisual then pcall(setAutoCarrySpeedVisual, autoCarrySpeedEnabled) end
    end

    function _G.NINESetAutoCarrySoft(on)
        autoCarrySoftEnabled = on and true or false
        autoCarryCheckAt = 0
        autoCarryIsCarrying = false
        autoCarrySoft.lastScan = 0
        autoCarryAS.wasLow = false
        if not autoCarrySoftEnabled then
            autoCarrySoft.animals = {}
            if not autoCarrySpeedEnabled then
                if autoCarryAS.locked then applyAutoCarryLock(false) end
                autoCarryLatched = false
            else
                updateAutoSwitchToCarry()
            end
        else
            updateAutoSwitchToCarry()
        end
        if setAutoCarrySoftVisual then pcall(setAutoCarrySoftVisual, autoCarrySoftEnabled) end
    end

    RunService.Heartbeat:Connect(function()
        updateAutoSwitchToCarry()
    end)
end

-- ============================================================================
-- AUTO LEFT / AUTO RIGHT (Unificado)
-- ============================================================================
local function stopAutoPath(side)
    local wasRunning = (side == "Left" and alConn ~= nil) or (side == "Right" and arConn ~= nil)
    if side == "Left" then
        safeDisconnect(alConn); alConn = nil
        if autoLeftSetVisual then autoLeftSetVisual(false) end
        if mobSetAutoLeft then mobSetAutoLeft(false) end
    else
        safeDisconnect(arConn); arConn = nil
        if autoRightSetVisual then autoRightSetVisual(false) end
        if mobSetAutoRight then mobSetAutoRight(false) end
    end
    local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum:Move(_V3zero, false) end
    if wasRunning then _unsuppressBodyLock(true) end
end

local function startAutoPath(side)
    local isLeft = (side == "Left")
    if isLeft and autoRightEnabled then autoRightEnabled = false; stopAutoPath("Right") end
    if not isLeft and autoLeftEnabled then autoLeftEnabled = false; stopAutoPath("Left") end
    disableAllAimbots()
    local alreadyRunning = (isLeft and alConn ~= nil) or (not isLeft and arConn ~= nil)
    if not alreadyRunning then _suppressBodyLock() end

    local p1 = isLeft and AP.L1 or AP.R1
    local p2 = isLeft and AP.L2 or AP.R2
    local pFace = isLeft and AP.L_FACE or AP.R_FACE
    local phase = 1

    if isLeft then safeDisconnect(alConn) else safeDisconnect(arConn) end
    local conn
    conn = RunService.Heartbeat:Connect(function()
        if (isLeft and not autoLeftEnabled) or (not isLeft and not autoRightEnabled) then return end
        local char = LP.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not root or not hum then return end

        local target = phase == 1 and p1 or p2
        local flatTarget = _V3new(target.X, root.Position.Y, target.Z)
        if (flatTarget - root.Position).Magnitude < 1 then
            if phase == 1 then
                phase = 2
                target = p2
            else
                hum:Move(_V3zero, false)
                root.AssemblyLinearVelocity = _V3zero
                if isLeft then autoLeftEnabled = false else autoRightEnabled = false end
                stopAutoPath(side)
                local facePos = _V3new(pFace.X, root.Position.Y, pFace.Z)
                if (facePos - root.Position).Magnitude > 0.01 then
                    root.CFrame = _CFnew(root.Position, facePos)
                end
                return
            end
        end
        local mv = _V3new(target.X - root.Position.X, 0, target.Z - root.Position.Z).Unit
        hum:Move(mv, false)
        root.AssemblyLinearVelocity = _V3new(mv.X * NS, root.AssemblyLinearVelocity.Y, mv.Z * NS)
    end)
    if isLeft then alConn = conn else arConn = conn end
end

function stopAutoLeft() stopAutoPath("Left") end
function startAutoLeft() startAutoPath("Left") end
function stopAutoRight() stopAutoPath("Right") end
function startAutoRight() startAutoPath("Right") end

-- ============================================================================
-- COMBAT: AUTO BAT, BAT BYPASS V2, TP BAT, COUNTERS, DROP, INSTA RESET
-- ============================================================================
function isBatTool(tool)
    if not tool then return false end
    for _, name in ipairs(BAT_COUNTER_SLAP_LIST) do
        if tool.Name == name then return true end
    end
    local low = tool.Name:lower()
    return low:find("bat", 1, true) ~= nil or low:find("slap", 1, true) ~= nil
end

function findBat(autoEquip)
    local char = LP.Character
    if not char then return nil end
    for _, ch in ipairs(char:GetChildren()) do
        if ch:IsA("Tool") and isBatTool(ch) then return ch end
    end
    local bp = LP:FindFirstChildOfClass("Backpack")
    if bp then
        for _, ch in ipairs(bp:GetChildren()) do
            if ch:IsA("Tool") and isBatTool(ch) then
                if autoEquip ~= false then
                    local hum = char:FindFirstChildOfClass("Humanoid")
                    if hum then pcall(function() hum:EquipTool(ch) end) end
                end
                return ch
            end
        end
    end
    return nil
end

local function getClosestTarget(maxDist)
    local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if not root then return nil, nil end
    local rpos = root.Position
    local closestRoot, closestPlr, minDist = nil, nil, maxDist or _huge
    for _, plr in ipairs(_GetPlayersCached()) do
        if plr ~= LP and plr.Character then
            local tRoot = plr.Character:FindFirstChild("HumanoidRootPart")
            local hum = plr.Character:FindFirstChildOfClass("Humanoid")
            if tRoot and hum and hum.Health > 0 then
                local d = (tRoot.Position - rpos).Magnitude
                if d < minDist then
                    minDist, closestRoot, closestPlr = d, tRoot, plr
                end
            end
        end
    end
    return closestRoot, closestPlr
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
    safeDisconnect(_bodyLockConn); _bodyLockConn = nil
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
    safeDisconnect(_bodyLockConn); _bodyLockConn = nil
    local c = LP.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    if root then
        root.AssemblyAngularVelocity = _V3zero
        root.AssemblyLinearVelocity = _V3new(root.AssemblyLinearVelocity.X, -0.1, root.AssemblyLinearVelocity.Z)
    end
    local hum2 = c and c:FindFirstChildOfClass("Humanoid")
    if hum2 then hum2.AutoRotate = true end
end

local function _hasActiveAimbotOrBlocker()
    return autoBatEnabled == true
        or autoBatBypassEnabled == true
        or batDesyncTpEnabled == true
        or autoLeftEnabled == true
        or autoRightEnabled == true
end

function _suppressBodyLock()
    _blSuppressCount = _blSuppressCount + 1
    if _blRestoreTimer then pcall(task.cancel, _blRestoreTimer); _blRestoreTimer = nil end
    if bodyLockEnabled then
        _blWasEnabled = true
        stopBodyLock()
        if bodyLockSetVisual then bodyLockSetVisual(false) end
    end
end

function _unsuppressBodyLock(delayed)
    if _blSuppressCount > 0 then _blSuppressCount = _blSuppressCount - 1 end
    if _blSuppressCount == 0 and not _hasActiveAimbotOrBlocker() and (bodyLockEnabled or _blWasEnabled) then
        _blWasEnabled = false
        if _blRestoreTimer then pcall(task.cancel, _blRestoreTimer); _blRestoreTimer = nil end
        local function restore()
            _blRestoreTimer = nil
            if bodyLockEnabled and _blSuppressCount == 0 and not _hasActiveAimbotOrBlocker() then
                startBodyLock()
                if bodyLockSetVisual then bodyLockSetVisual(true) end
            end
        end
        if delayed then
            _blRestoreTimer = task.delay(1, restore)
        else
            restore()
        end
    end
end

function stopAimbotAdapt()
    local wasActive = (_aimbotConn ~= nil)
    safeDisconnect(_aimbotConn); _aimbotConn = nil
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
    _prevAutoRotate, lastMoveDir = nil, _V3zero
    if wasActive then _unsuppressBodyLock(false) end
end

function disableAutoBat()
    autoBatEnabled = false
    if autoBatSetVisual then autoBatSetVisual(false) end
    if mobSetAutoBat then mobSetAutoBat(false) end
    stopAimbotAdapt()
end

function enableAutoBat()
    if autoBatEnabled and _aimbotConn then return end
    autoBatEnabled = true
    _suppressBodyLock()
    if autoLeftEnabled then autoLeftEnabled = false; stopAutoLeft() end
    if autoRightEnabled then autoRightEnabled = false; stopAutoRight() end
    if batDesyncTpEnabled then toggleBatDesyncTp() end
    if autoBatBypassEnabled then disableBatBypass() end
    if autoBatSetVisual then autoBatSetVisual(true) end
    if mobSetAutoBat then mobSetAutoBat(true) end

    if _aimbotConn then return end
    local hum0 = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum0 then
        if _prevAutoRotate == nil then _prevAutoRotate = hum0.AutoRotate end
        hum0.AutoRotate = false
    end
    _aimbotConn = RunService.RenderStepped:Connect(function()
        if not autoBatEnabled then return end
        local char = LP.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not root or not hum then return end
        if not char:FindFirstChildOfClass("Tool") then findBat(true) end
        local target = getClosestTarget()
        if not target then return end

        local targetVel = target.AssemblyLinearVelocity
        local myPos, targetPos = root.Position, target.Position
        local predictPos = targetPos + targetVel * 0.14 + target.CFrame.LookVector * 0.3
        local flatDir = _V3new(predictPos.X - myPos.X, 0, predictPos.Z - myPos.Z)
        flatDir = flatDir.Magnitude > 0 and flatDir.Unit or _V3zero

        local yVel = (targetPos.Y + 3.7 - myPos.Y) * 19.5 + targetVel.Y * 0.8
        if hum.FloorMaterial ~= Enum.Material.Air then yVel = math.max(yVel, 13) end
        yVel = _clamp(yVel, -70, 110)

        root.AssemblyLinearVelocity = root.AssemblyLinearVelocity:Lerp(_V3new(flatDir.X * BAT_AIMBOT_SPEED, yVel, flatDir.Z * BAT_AIMBOT_SPEED), 0.8)
        local predictedPos = targetPos + targetVel * _clamp(targetVel.Magnitude / 150, 0.05, 0.2)
        if (predictedPos - myPos).Magnitude > 0.1 then
            local rx, ry, rz = (root.CFrame:Inverse() * _CFlookAt(myPos, predictedPos)):ToEulerAnglesXYZ()
            root.AssemblyAngularVelocity = root.CFrame:VectorToWorldSpace(_V3new(_clamp(rx, -2.5, 2.5) * 42, _clamp(ry, -2.5, 2.5) * 42, _clamp(rz, -2.5, 2.5) * 42))
        end
        if (root.Position - targetPos).Magnitude <= 8 then
            local curTool = char:FindFirstChildOfClass("Tool")
            if not curTool or isBatTool(curTool) then
                local bat = findBat(true)
                if bat then pcall(function() bat:Activate() end) end
            end
        end
    end)
end

-- BAT BYPASS (V1 Normal NINE / V2, V3, V4 Rival Hub)
local BatBypass = {
    on = false,
    mode = batBypassMode or "V1",
    speed = tonumber(BAT_BYPASS_SPEED) or 60,
    hitDist = tonumber(BAT_BYPASS_HIT_DIST) or 13,
    predictAhead = 3,
    conn = nil,
    safetyConn = nil,
    respawnConn = nil,
    pingToken = 0,
    sphere = nil,
    attachment = nil,
    angularVelocity = nil,
    target = nil,
    targetPlayer = nil,
    equipped = false,
    intendedVelocity = _V3zero,
    lastActivationTime = 0,
    swingRange = 12,
}

local function normalizeBatBypassMode(mode)
    if mode == "V2" or mode == "V3" or mode == "V4" then
        return mode
    end
    return "V1"
end

local startBatBypassEngine, stopBatBypassEngine

do
    -- ===== ESTADO V1 (Bat Bypass Normal NINE) =====
    local C = {
        targetPlayer = nil, lastTargetPos = nil, targetVelocity = _V3zero, smoothedVelocity = _V3zero,
        velocityHistory = {}, accelerationHistory = {}, aerialVelocityHistory = {}, verticalVelocityHistory = {},
        pingHistory = {}, currentPing = 0.1, realPingMs = 0, airborneTime = 0, highYVelocityTime = 0,
        lastActivationTime = 0, lastDirectionChangeTime = 0, previousDirection = nil, lastYVelocity = 0,
        peakHeight = 0, groundHeight = 0, lastJumpTime = 0, aerialSmoothVelocity = _V3zero,
    }
    local CFG = {
        MIN_FOLLOW_DISTANCE = 1, PREDICTION_TIME = 0.22, ACTIVATION_DELAY = 0.2,
        AIRBORNE_THRESHOLD = 0.15, FLOAT_Y_THRESHOLD = 3, FALLING_THRESHOLD = -8, RISING_THRESHOLD = 8,
        VERTICAL_OFFSET_MULTIPLIER = 0.15, JUMPBOOST_Y_THRESHOLD = 35, EXTREME_JUMPBOOST_THRESHOLD = 50,
        JUMPBOOST_SUSTAINED_TIME = 0.15, MAX_VELOCITY_CHANGE = 150, VELOCITY_SMOOTHING = 0.2,
        MAX_HORIZONTAL_VELOCITY = 80, ERRATIC_MOVEMENT_THRESHOLD = 3, SERVER_TICKRATE = 1 / 60,
        PING_SAMPLE_SIZE = 10, MIN_PING_COMPENSATION = 0.03, MAX_PING_COMPENSATION = 0.25,
        ACCELERATION_PREDICTION_WEIGHT = 0.3, DIRECTION_CHANGE_DETECTION_TIME = 0.12, QUICK_DIRECTION_CHANGE_MULTIPLIER = 1.5,
        GRAVITY = 196.2, AIR_CONTROL_FACTOR = 0.8, AERIAL_VELOCITY_DECAY = 0.95,
        AERIAL_DIRECTION_CHANGE_WEIGHT = 0.6, MIN_AIRBORNE_TIME = 0.08, AERIAL_SMOOTHING = 0.15,
        STRAFE_DETECTION_THRESHOLD = 0.7, HIGH_JUMP_THRESHOLD = 20, FALLING_SPEED_THRESHOLD = -15,
        UPWARD_VELOCITY_RESET_THRESHOLD = 10,
        VERTICAL_POSITION_LEAD = 2.5, FALLING_VERTICAL_LEAD = 3.5, SPHERE_SMOOTH_SPEED = 15,
    }

    local function resetV1State()
        C.targetPlayer, C.lastTargetPos, C.previousDirection = nil, nil, nil
        C.targetVelocity, C.smoothedVelocity, C.aerialSmoothVelocity = _V3zero, _V3zero, _V3zero
        C.velocityHistory, C.accelerationHistory, C.aerialVelocityHistory, C.verticalVelocityHistory = {}, {}, {}, {}
        C.airborneTime, C.highYVelocityTime, C.lastYVelocity, C.peakHeight, C.groundHeight, C.lastActivationTime = 0, 0, 0, 0, 0, 0
    end

    local function avgVec(list, flatOnly)
        if #list == 0 then return _V3zero end
        local sum = _V3zero
        for _, v in ipairs(list) do
            sum = sum + (flatOnly and _V3new(v.X, 0, v.Z) or v)
        end
        return sum / #list
    end

    local function avgNum(list)
        if #list == 0 then return 0 end
        local sum = 0
        for _, v in ipairs(list) do sum = sum + v end
        return sum / #list
    end

    local function pushCap(list, val, cap)
        table.insert(list, val)
        if #list > cap then table.remove(list, 1) end
    end

    local function createSphere()
        safeDestroy(BatBypass.sphere)
        local s = Instance.new("Part")
        s.Name, s.Shape, s.Size = "PredictionSphere", Enum.PartType.Ball, _V3new(2, 2, 2)
        s.Anchored, s.CanCollide, s.Material, s.Transparency = true, false, Enum.Material.Neon, 0.4
        local accent = getThemeColor()
        s.Color = accent
        local light = Instance.new("PointLight", s)
        light.Color, light.Range, light.Brightness = accent, 8, 2
        local outline = Instance.new("Highlight", s)
        outline.FillTransparency, outline.OutlineColor, outline.OutlineTransparency = 1, accent, 0
        s.Parent = Workspace
        BatBypass.sphere = s
        updateBatBypassSphereTheme = function(col)
            if not s.Parent then return end
            local c = col or getThemeColor()
            s.Color, light.Color, outline.OutlineColor = c, c, c
        end
    end

    local function predictAerial(pos, vel, dt, isStrafing, isFastFalling, isMultiJump)
        local horizVel = (isStrafing and avgVec(C.aerialVelocityHistory, true) or _V3new(vel.X, 0, vel.Z)) * CFG.AIR_CONTROL_FACTOR * CFG.AERIAL_VELOCITY_DECAY
        local vertVel = vel.Y
        local g = CFG.GRAVITY
        if isMultiJump then g = g * 0.3; vertVel = vertVel * 0.9 end
        local dy = isFastFalling and ((vertVel * dt) - (0.5 * g * 1.2 * dt * dt) - (CFG.FALLING_VERTICAL_LEAD * dt))
            or ((vertVel * dt) - (0.5 * g * dt * dt))
        if vertVel > CFG.RISING_THRESHOLD and not isMultiJump then dy = dy + (CFG.VERTICAL_POSITION_LEAD * dt) end
        return pos + horizVel * dt + _V3new(0, dy, 0)
    end

    local function startBypassLoopV1(char)
        local hum = char:FindFirstChildOfClass("Humanoid")
        local root = char:FindFirstChild("HumanoidRootPart")
        if not hum or not root then return end
        hum.AutoRotate = false
        if not char:FindFirstChildOfClass("Tool") then findBat(true) end
        if not BatBypass.sphere then createSphere() end
        safeDisconnect(BatBypass.conn)

        BatBypass.conn = RunService.RenderStepped:Connect(function(dt)
            if not BatBypass.on or BatBypass.mode ~= "V1" or hum.Health <= 0 or hum.PlatformStand then return end
            local _, nearestPlr = getClosestTarget()
            C.targetPlayer = nearestPlr
            local targetRoot = nearestPlr and nearestPlr.Character and nearestPlr.Character:FindFirstChild("HumanoidRootPart")
            if not targetRoot then resetV1State(); return end

            local targetPos, myPos = targetRoot.Position, root.Position
            if C.lastTargetPos then
                local rawVel = (targetPos - C.lastTargetPos) / dt
                local dv = rawVel - C.targetVelocity
                if dv.Magnitude > CFG.MAX_VELOCITY_CHANGE then rawVel = C.targetVelocity + dv.Unit * CFG.MAX_VELOCITY_CHANGE end
                local hVel = _V3new(rawVel.X, 0, rawVel.Z)
                if hVel.Magnitude > CFG.MAX_HORIZONTAL_VELOCITY then
                    hVel = hVel.Unit * CFG.MAX_HORIZONTAL_VELOCITY
                    rawVel = _V3new(hVel.X, rawVel.Y, hVel.Z)
                end
                pushCap(C.accelerationHistory, (rawVel - C.targetVelocity) / dt, 4)
                pushCap(C.verticalVelocityHistory, rawVel.Y, 5)
                C.targetVelocity = rawVel
                C.smoothedVelocity = C.smoothedVelocity:Lerp(rawVel, CFG.VELOCITY_SMOOTHING)
                pushCap(C.velocityHistory, rawVel, 8)
            end
            C.lastTargetPos = targetPos
            C.highYVelocityTime = math.abs(C.targetVelocity.Y) > CFG.JUMPBOOST_Y_THRESHOLD and (C.highYVelocityTime + dt) or 0

            local rp = _RayParams_new()
            rp.FilterType = Enum.RaycastFilterType.Exclude
            rp.FilterDescendantsInstances = { nearestPlr.Character, char }
            local groundRay = Workspace:Raycast(targetRoot.Position, _V3new(0, -100, 0), rp)
            if groundRay then C.groundHeight = groundRay.Position.Y end
            local isAirborne = not groundRay
            if isAirborne then
                C.airborneTime = C.airborneTime + dt
                if targetPos.Y > C.peakHeight then C.peakHeight = targetPos.Y end
                if C.airborneTime >= CFG.MIN_AIRBORNE_TIME then
                    pushCap(C.aerialVelocityHistory, C.targetVelocity, 6)
                    C.aerialSmoothVelocity = C.aerialSmoothVelocity:Lerp(C.targetVelocity, CFG.AERIAL_SMOOTHING)
                end
            else
                C.airborneTime, C.peakHeight = 0, 0
                C.aerialVelocityHistory, C.aerialSmoothVelocity = {}, _V3zero
            end

            local yc, changes, dc = 0, 0, 0
            for i = 2, #C.velocityHistory do
                local v1, v2 = C.velocityHistory[i - 1], C.velocityHistory[i]
                if math.abs(v2.Y - v1.Y) > 15 then yc = yc + 1 end
                local h1, h2 = _V3new(v1.X, 0, v1.Z), _V3new(v2.X, 0, v2.Z)
                if h1.Magnitude > 5 and h2.Magnitude > 5 and h1.Unit:Dot(h2.Unit) < 0.3 then changes = changes + 1 end
            end
            for i = 2, #C.aerialVelocityHistory do
                local h1 = _V3new(C.aerialVelocityHistory[i - 1].X, 0, C.aerialVelocityHistory[i - 1].Z)
                local h2 = _V3new(C.aerialVelocityHistory[i].X, 0, C.aerialVelocityHistory[i].Z)
                if h1.Magnitude > 3 and h2.Magnitude > 3 and h1.Unit:Dot(h2.Unit) < CFG.STRAFE_DETECTION_THRESHOLD then dc = dc + 1 end
            end

            local isInfJump, isErratic, isStrafing = yc >= 2, changes >= CFG.ERRATIC_MOVEMENT_THRESHOLD, dc >= 2
            local isFloater = C.airborneTime > CFG.AIRBORNE_THRESHOLD and math.abs(C.targetVelocity.Y) > CFG.FLOAT_Y_THRESHOLD
            local isJumpBoost = math.abs(C.targetVelocity.Y) > CFG.JUMPBOOST_Y_THRESHOLD and C.highYVelocityTime > CFG.JUMPBOOST_SUSTAINED_TIME
            local isExtremeBoost = math.abs(C.targetVelocity.Y) > CFG.EXTREME_JUMPBOOST_THRESHOLD
            local isTrulyAirborne = isAirborne and C.airborneTime >= CFG.MIN_AIRBORNE_TIME
            local isFastFalling = (targetPos.Y - C.groundHeight > CFG.HIGH_JUMP_THRESHOLD) and C.targetVelocity.Y < CFG.FALLING_SPEED_THRESHOLD

            local isMultiJump = false
            if C.lastYVelocity < -5 and C.targetVelocity.Y > CFG.UPWARD_VELOCITY_RESET_THRESHOLD then
                C.lastJumpTime, isMultiJump = _tick(), true
            end
            C.lastYVelocity = C.targetVelocity.Y

            local isQuickTurn = false
            local horizCur = _V3new(C.targetVelocity.X, 0, C.targetVelocity.Z)
            if horizCur.Magnitude >= 5 then
                if C.previousDirection and C.previousDirection:Dot(horizCur.Unit) < 0.5 then
                    local t = _tick()
                    if t - C.lastDirectionChangeTime < CFG.DIRECTION_CHANGE_DETECTION_TIME then isQuickTurn = true end
                    C.lastDirectionChangeTime = t
                end
                C.previousDirection = horizCur.Unit
            end

            local avgVel, avgAccel, avgYVel = avgVec(C.velocityHistory), avgVec(C.accelerationHistory), avgNum(C.verticalVelocityHistory)
            local predVel, predAccel, useCurrentPos = C.targetVelocity, avgAccel, false

            if isExtremeBoost then
                useCurrentPos, predVel, predAccel = true, _V3new(avgVel.X, 0, avgVel.Z), _V3zero
            elseif isJumpBoost then
                predVel = _V3new(avgVel.X, C.targetVelocity.Y * 0.15, avgVel.Z)
                predAccel = _V3new(avgAccel.X, 0, avgAccel.Z)
            elseif isInfJump or isFloater then
                predVel = _V3new(avgVel.X, C.targetVelocity.Y * 0.5, avgVel.Z)
                predAccel = _V3new(avgAccel.X * 0.5, 0, avgAccel.Z * 0.5)
            elseif isTrulyAirborne and isStrafing then
                local avgAerial = avgVec(C.aerialVelocityHistory, true)
                local w = CFG.AERIAL_DIRECTION_CHANGE_WEIGHT
                predVel = _V3new(C.aerialSmoothVelocity.X * w + avgAerial.X * (1 - w), avgYVel, C.aerialSmoothVelocity.Z * w + avgAerial.Z * (1 - w))
                predAccel = _V3new(avgAccel.X * 0.3, 0, avgAccel.Z * 0.3)
            elseif isTrulyAirborne then
                predVel, predAccel = _V3new(C.aerialSmoothVelocity.X, avgYVel, C.aerialSmoothVelocity.Z), _V3zero
            elseif isErratic then
                predVel = _V3new(C.smoothedVelocity.X, C.targetVelocity.Y, C.smoothedVelocity.Z)
                predAccel = _V3new(avgAccel.X * 0.7, 0, avgAccel.Z * 0.7)
            end

            local serverDelay = C.currentPing + CFG.SERVER_TICKRATE
            if isQuickTurn then serverDelay = serverDelay * CFG.QUICK_DIRECTION_CHANGE_MULTIPLIER end
            local serverPos = useCurrentPos and targetPos or (isTrulyAirborne and predictAerial(targetPos, predVel, serverDelay, isStrafing, isFastFalling, isMultiJump)
                or (targetPos + predVel * serverDelay + (predAccel.Magnitude > 1 and (predAccel * CFG.ACCELERATION_PREDICTION_WEIGHT) * (serverDelay * serverDelay * 0.5) or _V3zero)))

            local predTime = CFG.PREDICTION_TIME * 1.1
            if isErratic then predTime = predTime * 0.6
            elseif isQuickTurn then predTime = predTime * 1.2
            elseif isTrulyAirborne then predTime = predTime * (isStrafing and 0.7 or (isFastFalling and 1.3 or 0.85)) end

            local predictedPos = isTrulyAirborne and predictAerial(serverPos, predVel, predTime, isStrafing, isFastFalling, isMultiJump) or (serverPos + predVel * predTime)
            if not isTrulyAirborne and not isExtremeBoost and not isJumpBoost and not isInfJump then
                if C.targetVelocity.Y < CFG.FALLING_THRESHOLD or C.targetVelocity.Y > CFG.RISING_THRESHOLD then
                    predictedPos = predictedPos + _V3new(0, C.targetVelocity.Y * CFG.VERTICAL_OFFSET_MULTIPLIER, 0)
                end
            end

            local hPred = _V3new(predVel.X, 0, predVel.Z)
            local interceptPoint = predictedPos + ((hPred.Magnitude > 1 and not useCurrentPos) and (hPred.Unit * BatBypass.predictAhead) or _V3zero)
            if BatBypass.sphere then
                BatBypass.sphere.CFrame = BatBypass.sphere.CFrame:Lerp(_CFnew(interceptPoint), math.min(1, dt * CFG.SPHERE_SMOOTH_SPEED))
            end

            local toTarget = interceptPoint - myPos
            if toTarget.Magnitude >= 0.01 then
                local axis = root.CFrame.LookVector:Cross(toTarget.Unit)
                if axis.Magnitude > 0.01 then
                    root.AssemblyAngularVelocity = axis.Unit * math.asin(_clamp(axis.Magnitude, -1, 1)) * 80
                else
                    root.AssemblyAngularVelocity = _V3zero
                end
            end

            if (targetPos - myPos).Magnitude <= BatBypass.hitDist and (_tick() - C.lastActivationTime) >= 0.3 then
                interceptPoint = (useCurrentPos or (isErratic and not isTrulyAirborne)) and serverPos
                    or (isTrulyAirborne and predictAerial(serverPos, predVel, CFG.ACTIVATION_DELAY, isStrafing, isFastFalling, isMultiJump) or (serverPos + predVel * CFG.ACTIVATION_DELAY))
                local tool = char:FindFirstChildOfClass("Tool")
                if tool then tool:Activate() end
                C.lastActivationTime = _tick()
            end

            local dir = interceptPoint - myPos
            local liveSpd = tonumber(BAT_BYPASS_SPEED) or tonumber(BatBypass.speed) or 60
            if dir.Magnitude > CFG.MIN_FOLLOW_DISTANCE then
                root.AssemblyLinearVelocity = dir.Unit * _clamp(liveSpd, 1, 120)
            else
                root.AssemblyLinearVelocity = _V3new(0, root.AssemblyLinearVelocity.Y * 0.5, 0)
            end
        end)
    end

    local function startModeV1()
        BatBypass.pingToken = BatBypass.pingToken + 1
        local tok = BatBypass.pingToken
        task.spawn(function()
            while tok == BatBypass.pingToken do
                pcall(function()
                    local val = LP:GetNetworkPing() * 1000
                    if type(val) == "number" and val > 0 then C.realPingMs = val end
                end)
                pushCap(C.pingHistory, C.realPingMs / 1000, CFG.PING_SAMPLE_SIZE)
                C.currentPing = _clamp(avgNum(C.pingHistory), CFG.MIN_PING_COMPENSATION, CFG.MAX_PING_COMPENSATION)
                task.wait(0.5)
            end
        end)
        if LP.Character then startBypassLoopV1(LP.Character) end
        safeDisconnect(BatBypass.respawnConn)
        BatBypass.respawnConn = LP.CharacterAdded:Connect(function(ch)
            task.wait(0.5)
            if BatBypass.on and BatBypass.mode == "V1" then startBypassLoopV1(ch) end
        end)
    end

    -- ===== CONSTANTES Y HELPERS V2 / V3 / V4 (Rival Hub) =====
    local BAV2_ANG = "_GB_AngV"
    local BAV2_ATT = "_GB_Att"
    local BAV2_CLEAN = {
        "LockBAV", "LockAngVel", "LockBodyAtt", "BatLock", "LockBAVAtt",
        "AutoBatAtt", "AutoBatAV", "AntiBatDet", "AntiAim", "VelocityLock"
    }

    local V3_ATT = "VynxAimbotV2Attachment"
    local V3_MOVER = "VynxAimbotV2Velocity"
    local v3Pred = setmetatable({}, { __mode = "k" })

    local function getBatTool(char)
        local eq = char and char:FindFirstChildOfClass("Tool")
        if eq then
            local n = eq.Name:lower()
            if n:find("bat") or n:find("slap") then return eq end
        end
        local bp = LP:FindFirstChildOfClass("Backpack")
        if bp then
            for _, t in ipairs(bp:GetChildren()) do
                if t:IsA("Tool") then
                    local n = t.Name:lower()
                    if n:find("bat") or n:find("slap") then return t end
                end
            end
        end
        return nil
    end

    local function cleanV2Movers(root)
        if not root then return end
        pcall(function()
            for _, n in ipairs(BAV2_CLEAN) do
                local c = root:FindFirstChild(n)
                if c then c:Destroy() end
            end
            for _, child in ipairs(root:GetChildren()) do
                if child.Name ~= BAV2_ANG and child.Name ~= BAV2_ATT then
                    local ln = child.Name:lower()
                    if ln:find("lockb") or ln:find("lockangv")
                       or ln:find("batlock") or ln:find("antiaim")
                       or ln:find("velocitylock") then
                        child:Destroy()
                    end
                end
            end
        end)
    end

    local function ensureV2Angular(root)
        if not root then return end
        pcall(function()
            local a = root:FindFirstChild(BAV2_ANG); if a then a:Destroy() end
            local b = root:FindFirstChild(BAV2_ATT); if b then b:Destroy() end
        end)
        local att = Instance.new("Attachment")
        att.Name = BAV2_ATT
        att.Parent = root
        local angV = Instance.new("AngularVelocity")
        angV.Name = BAV2_ANG
        angV.Attachment0 = att
        angV.RelativeTo = Enum.ActuatorRelativeTo.World
        angV.MaxTorque = math.huge
        angV.AngularVelocity = _V3zero
        angV.Parent = root
        BatBypass.attachment = att
        BatBypass.angularVelocity = angV
    end

    local function removeV2Angular(root)
        pcall(function() if BatBypass.angularVelocity and BatBypass.angularVelocity.Parent then BatBypass.angularVelocity:Destroy() end end)
        pcall(function() if BatBypass.attachment and BatBypass.attachment.Parent then BatBypass.attachment:Destroy() end end)
        if root then
            pcall(function()
                local a = root:FindFirstChild(BAV2_ANG); if a then a:Destroy() end
                local b = root:FindFirstChild(BAV2_ATT); if b then b:Destroy() end
            end)
        end
        BatBypass.angularVelocity = nil
        BatBypass.attachment = nil
    end

    local function clearV3Mover(root)
        if not root then return end
        pcall(function()
            local m = root:FindFirstChild(V3_MOVER); if m then m:Destroy() end
            local a = root:FindFirstChild(V3_ATT); if a then a:Destroy() end
        end)
    end

    local function ensureV3Mover(root, speed)
        local att = root:FindFirstChild(V3_ATT)
        if not att then
            att = Instance.new("Attachment")
            att.Name = V3_ATT
            att.Parent = root
        end
        local lv = root:FindFirstChild(V3_MOVER)
        if not lv then
            lv = Instance.new("LinearVelocity")
            lv.Name = V3_MOVER
            lv.Attachment0 = att
            lv.RelativeTo = Enum.ActuatorRelativeTo.World
            lv.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
            lv.ForceLimitsEnabled = true
            lv.ForceLimitMode = Enum.ForceLimitMode.PerAxis
            lv.VectorVelocity = _V3zero
            lv.Parent = root
        end
        local f = _clamp(root.AssemblyMass * math.max(speed * 220, 6000), 1000000, 50000000)
        lv.MaxAxesForce = _V3new(f, f, f)
        lv.Enabled = true
        return lv
    end

    local function pickTargetPart(currentRoot)
        local best, bestD = nil, math.huge
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP and p.Character then
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                local hum = p.Character:FindFirstChildOfClass("Humanoid")
                if hrp and hum and hum.Health > 0 then
                    local d = (hrp.Position - currentRoot.Position).Magnitude
                    if d < bestD then
                        bestD = d
                        best = hrp
                    end
                end
            end
        end
        return best, bestD
    end

    local function pickTargetPlayer(currentRoot)
        local bestPlayer, bestDist = nil, math.huge
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP and p.Character then
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                local hum = p.Character:FindFirstChildOfClass("Humanoid")
                if hrp and hum and hum.Health > 0 then
                    local d = (hrp.Position - currentRoot.Position).Magnitude
                    if d < bestDist then
                        bestDist = d
                        bestPlayer = p
                    end
                end
            end
        end
        return bestPlayer
    end

    stopBatBypassEngine = function()
        BatBypass.on = false
        BatBypass.pingToken = BatBypass.pingToken + 1
        BatBypass.equipped = false
        BatBypass.target = nil
        BatBypass.targetPlayer = nil
        BatBypass.intendedVelocity = _V3zero
        safeDisconnect(BatBypass.conn); BatBypass.conn = nil
        safeDisconnect(BatBypass.safetyConn); BatBypass.safetyConn = nil
        safeDisconnect(BatBypass.respawnConn); BatBypass.respawnConn = nil
        safeDestroy(BatBypass.sphere); BatBypass.sphere = nil
        updateBatBypassSphereTheme = nil
        resetV1State()
        table.clear(v3Pred)

        local c = LP.Character
        local hum = c and c:FindFirstChildOfClass("Humanoid")
        local root = c and c:FindFirstChild("HumanoidRootPart")
        if hum then hum.AutoRotate = true end
        if BatBypass.angularVelocity then
            pcall(function() BatBypass.angularVelocity.AngularVelocity = _V3zero end)
        end
        removeV2Angular(root)
        clearV3Mover(root)
        if root then
            root.AssemblyAngularVelocity = _V3zero
            root.AssemblyLinearVelocity = root.AssemblyLinearVelocity * 0.25
        end
    end

    -- V2 (Rival Hub Bat V2)
    local function startModeV2()
        local c = LP.Character
        local root = c and c:FindFirstChild("HumanoidRootPart")
        if root then
            cleanV2Movers(root)
            ensureV2Angular(root)
        end

        BatBypass.conn = RunService.Heartbeat:Connect(function()
            if not BatBypass.on or BatBypass.mode ~= "V2" then return end
            local char = LP.Character
            local hum  = char and char:FindFirstChildOfClass("Humanoid")
            local hrp  = char and char:FindFirstChild("HumanoidRootPart")
            if not hrp or not hum or hum.Health <= 0 then return end

            cleanV2Movers(hrp)
            if not BatBypass.angularVelocity or not BatBypass.angularVelocity.Parent then
                ensureV2Angular(hrp)
            end

            if not BatBypass.equipped then
                BatBypass.equipped = true
                if not char:FindFirstChildOfClass("Tool") then
                    local b = getBatTool(char)
                    if b then pcall(function() hum:EquipTool(b) end) end
                end
            end

            local target, dist = pickTargetPart(hrp)
            if not target then
                BatBypass.target = nil
                hum.AutoRotate = true
                if BatBypass.angularVelocity then
                    BatBypass.angularVelocity.AngularVelocity = _V3zero
                end
                return
            end
            BatBypass.target = target

            local aimPos = target.Position
                + target.CFrame.LookVector * (target.Velocity.Magnitude < 0.1 and 1.5 or 5)
            local delta = aimPos - hrp.Position
            local flat  = _V3new(delta.X, 0, delta.Z)
            hum.AutoRotate = false

            if delta.Magnitude > 0.01 and flat.Magnitude > 0.01 then
                local curY   = hrp.Orientation.Y
                local yawD   = (math.deg(math.atan2(-flat.X, -flat.Z)) - curY + 180) % 360 - 180
                local curX   = hrp.Orientation.X
                local pitchD = (math.deg(math.atan2(delta.Y, flat.Magnitude)) - curX + 180) % 360 - 180
                local rotY   = _clamp(math.rad(yawD)   * 40, -28, 28)
                local rotX   = _clamp(math.rad(pitchD) * 40, -28, 28)
                local yawR   = math.rad(hrp.Orientation.Y)
                local fwd    = _V3new(math.cos(yawR), 0, -math.sin(yawR))
                BatBypass.angularVelocity.AngularVelocity = _V3new(0, rotY, 0) + fwd * rotX
            else
                BatBypass.angularVelocity.AngularVelocity = _V3zero
            end

            local spd = tonumber(BAT_BYPASS_SPEED) or tonumber(BatBypass.speed) or 60
            BatBypass.intendedVelocity =
                (flat.Magnitude > 0.1 and flat.Unit * spd or _V3zero)
                + (math.abs(delta.Y) > 0.8
                    and _V3new(0, math.sign(delta.Y) * spd, 0)
                    or  _V3new(0, -2, 0))
            hrp.AssemblyLinearVelocity = BatBypass.intendedVelocity
            hrp.Velocity = BatBypass.intendedVelocity

            if flat.Magnitude > 0.3 then
                pcall(function() hum:Move(flat.Unit, false) end)
            else
                pcall(function() hum:Move(_V3zero, false) end)
            end

            if dist <= (BatBypass.swingRange or 12) then
                local bat = char:FindFirstChildOfClass("Tool")
                if bat and (bat.Name:lower():find("bat") or bat.Name:lower():find("slap")) then
                    pcall(function()
                        bat:Activate()
                        local re = bat:FindFirstChildWhichIsA("RemoteEvent")
                        if re then re:FireServer() end
                    end)
                end
            end
        end)

        BatBypass.safetyConn = RunService.RenderStepped:Connect(function()
            if not BatBypass.on or BatBypass.mode ~= "V2" then return end
            local char = LP.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if not hrp or not hum then return end

            if BatBypass.target and BatBypass.target.Parent then
                local delta = BatBypass.target.Position - hrp.Position
                local flat = _V3new(delta.X, 0, delta.Z)
                if flat.Magnitude > 0.3 then
                    pcall(function() hum:Move(flat.Unit, false) end)
                end
                if math.abs(hrp.AssemblyLinearVelocity.X - BatBypass.intendedVelocity.X) > 30
                   or math.abs(hrp.AssemblyLinearVelocity.Z - BatBypass.intendedVelocity.Z) > 30 then
                    hrp.AssemblyLinearVelocity = BatBypass.intendedVelocity
                end
            end

            local v = hrp.Velocity
            if math.abs(v.X) > 350 or math.abs(v.Z) > 350 then
                hrp.Velocity = BatBypass.intendedVelocity
            end
            cleanV2Movers(hrp)
        end)
    end

    -- V3 (Rival Hub Bat V3)
    local function startModeV3()
        BatBypass.conn = RunService.RenderStepped:Connect(function(deltaTime)
            if not BatBypass.on or BatBypass.mode ~= "V3" then return end
            local currentCharacter = LP.Character
            local currentRoot = currentCharacter and currentCharacter:FindFirstChild("HumanoidRootPart")
            local currentHumanoid = currentCharacter and currentCharacter:FindFirstChildOfClass("Humanoid")
            if not currentRoot or not currentHumanoid or currentHumanoid.Health <= 0 then return end

            if not BatBypass.equipped then
                BatBypass.equipped = true
                if not currentCharacter:FindFirstChildOfClass("Tool") then
                    local tool = getBatTool(currentCharacter)
                    if tool then pcall(function() currentHumanoid:EquipTool(tool) end) end
                end
            end

            local targetPlayer = pickTargetPlayer(currentRoot)
            local tChar = targetPlayer and targetPlayer.Character
            local tRoot = tChar and tChar:FindFirstChild("HumanoidRootPart")
            if not tRoot then
                currentHumanoid.AutoRotate = true
                currentRoot.AssemblyAngularVelocity = _V3zero
                clearV3Mover(currentRoot)
                return
            end

            BatBypass.targetPlayer = targetPlayer
            local speed = _clamp(tonumber(BAT_BYPASS_SPEED) or tonumber(BatBypass.speed) or 60, 1, 500)
            currentHumanoid.AutoRotate = false
            local now = _tick()
            local tPos = tRoot.Position

            local rec = v3Pred[tRoot]
            local vel
            if not rec then
                v3Pred[tRoot] = { pos = tPos, time = now, vel = _V3zero }
                vel = _V3zero
            else
                local dt = _clamp(now - rec.time, 1 / 120, 0.25)
                local raw = (tPos - rec.pos) / dt
                rec.vel = rec.vel:Lerp(raw.Magnitude > 80 and raw.Unit * 80 or raw, 0.25)
                rec.pos, rec.time = tPos, now
                vel = rec.vel
            end

            local aim = tPos + vel * _clamp(vel.Magnitude / 130, 0.05, 0.12) + _V3new(0, 1, 0)
            local d = aim - currentRoot.Position
            local dirUnit = d.Magnitude > 0.01 and d.Unit or _V3zero
            local flat = _V3new(d.X, 0, d.Z)
            if d.Magnitude > 0.01 and flat.Magnitude > 0.01 then
                local yawErr = (math.deg(math.atan2(-flat.X, -flat.Z)) - currentRoot.Orientation.Y + 180) % 360 - 180
                local pitchErr = (math.deg(math.atan2(d.Y, flat.Magnitude)) - currentRoot.Orientation.X + 180) % 360 - 180
                local yawRate = _clamp(math.rad(yawErr) * 285, -28, 28)
                local pitchRate = _clamp(math.rad(pitchErr) * 285, -28, 28)
                local yawRad = math.rad(currentRoot.Orientation.Y)
                local axis = _V3new(math.cos(yawRad), 0, -math.sin(yawRad))
                currentRoot.AssemblyAngularVelocity = _V3new(0, yawRate, 0) + axis * pitchRate
            else
                currentRoot.AssemblyAngularVelocity = _V3zero
            end

            local off = aim + dirUnit * 2.8 + _V3new(0, 4.75, 0) - currentRoot.Position
            local hOff = _V3new(off.X, 0, off.Z)
            local hVel = hOff.Magnitude > 0.1 and hOff.Unit * speed or _V3zero
            local vVel = math.abs(off.Y) > 0.1 and _V3new(0, math.sign(off.Y) * 52, 0) or _V3new(0, -2, 0)
            local lv = ensureV3Mover(currentRoot, speed)
            local k = 1 - math.exp(-math.max(deltaTime or 1 / 60, 0) * 26)
            lv.VectorVelocity = lv.VectorVelocity:Lerp(hVel + vVel, k)
            if hOff.Magnitude > 0.5 then currentHumanoid:Move(hOff.Unit, false) end

            local tool = currentCharacter:FindFirstChildOfClass("Tool")
            if tool and (tool.Name:lower():find("bat") or tool.Name:lower():find("slap")) then
                if now - (BatBypass.lastActivationTime or 0) >= 0.08 then
                    BatBypass.lastActivationTime = now
                    pcall(tool.Activate, tool)
                    local re = tool:FindFirstChildWhichIsA("RemoteEvent")
                    if re then re:FireServer() end
                end
            end
        end)
    end

    -- V4 (Rival Hub Bat V4)
    local function startModeV4()
        BatBypass.conn = RunService.RenderStepped:Connect(function()
            if not BatBypass.on or BatBypass.mode ~= "V4" then return end
            local character2 = LP.Character
            if not character2 then return end
            local humanoidRootPart = character2:FindFirstChild("HumanoidRootPart")
            local humanoid = character2:FindFirstChildOfClass("Humanoid")
            if not humanoidRootPart or not humanoid or humanoid.Health <= 0 then return end

            humanoid.AutoRotate = false

            if not BatBypass.equipped then
                BatBypass.equipped = true
                if not character2:FindFirstChildOfClass("Tool") then
                    local batTool = getBatTool(character2)
                    if batTool then pcall(function() humanoid:EquipTool(batTool) end) end
                end
            end

            local targetPart = pickTargetPart(humanoidRootPart)
            if not targetPart then
                humanoid.AutoRotate = true
                humanoidRootPart.AssemblyAngularVelocity = _V3zero
                return
            end

            local assemblyLinearVelocity = targetPart.AssemblyLinearVelocity
            local position = humanoidRootPart.Position
            local position2 = targetPart.Position
            local numVal3 = position2 + assemblyLinearVelocity * 0.14 + targetPart.CFrame.LookVector * 0.3 - position
            local flatV = _V3new(numVal3.X, 0, numVal3.Z)
            local unit = flatV.Magnitude > 0.001 and flatV.Unit or _V3zero
            local moveSpeed = tonumber(BAT_BYPASS_SPEED) or tonumber(BatBypass.speed) or 60
            local numVal2 = (position2.Y + 3.7 - position.Y) * 19.5 + assemblyLinearVelocity.Y * 0.8
            local numVal = humanoid.FloorMaterial ~= Enum.Material.Air and math.max(numVal2, 13) or numVal2

            humanoidRootPart.AssemblyLinearVelocity = humanoidRootPart.AssemblyLinearVelocity:Lerp(
                _V3new(unit.X * moveSpeed, _clamp(numVal, -70, 110), unit.Z * moveSpeed),
                0.8
            )
            local dist = position2 + assemblyLinearVelocity * _clamp(assemblyLinearVelocity.Magnitude / 150, 0.05, 0.2)

            if (dist - position).Magnitude > 0.1 then
                local cframe = _CFlookAt(position, dist)
                local ref, ref2, ref3 = (humanoidRootPart.CFrame:Inverse() * cframe):ToEulerAnglesXYZ()
                humanoidRootPart.AssemblyAngularVelocity = humanoidRootPart.CFrame:VectorToWorldSpace(
                    _V3new(_clamp(ref, -2.5, 2.5) * 42, _clamp(ref2, -2.5, 2.5) * 42, _clamp(ref3, -2.5, 2.5) * 42)
                )
            else
                humanoidRootPart.AssemblyAngularVelocity = _V3zero
            end

            local now = _tick()
            local tool = character2:FindFirstChildOfClass("Tool")
            if tool and (tool.Name:lower():find("bat") or tool.Name:lower():find("slap")) then
                if now - (BatBypass.lastActivationTime or 0) >= 0.08 then
                    BatBypass.lastActivationTime = now
                    pcall(tool.Activate, tool)
                    local re = tool:FindFirstChildWhichIsA("RemoteEvent")
                    if re then re:FireServer() end
                end
            end
        end)
    end

    startBatBypassEngine = function(mode)
        stopBatBypassEngine()
        local norm = normalizeBatBypassMode(mode)
        BatBypass.mode = norm
        BatBypass.on = true
        BatBypass.equipped = false
        BatBypass.target = nil
        BatBypass.targetPlayer = nil
        BatBypass.intendedVelocity = _V3zero
        BatBypass.lastActivationTime = 0
        BatBypass.speed = tonumber(BAT_BYPASS_SPEED) or 60
        if norm == "V1" then
            startModeV1()
        elseif norm == "V2" then
            startModeV2()
        elseif norm == "V3" then
            startModeV3()
        else
            startModeV4()
        end
    end
end

function setBatBypassMode(mode)
    local norm = normalizeBatBypassMode(mode)
    batBypassMode = norm
    BatBypass.mode = norm
    if updateBatBypassModeUI then updateBatBypassModeUI(norm) end
    if autoBatBypassEnabled then
        startBatBypassEngine(norm)
    end
    pcall(saveAllSettings)
end

function enableBatBypass()
    if autoBatBypassEnabled then return end
    autoBatBypassEnabled = true
    _suppressBodyLock()
    if autoBatEnabled then disableAutoBat() end
    if batDesyncTpEnabled then toggleBatDesyncTp() end
    if autoLeftEnabled then autoLeftEnabled = false; stopAutoLeft() end
    if autoRightEnabled then autoRightEnabled = false; stopAutoRight() end
    BatBypass.speed = tonumber(BAT_BYPASS_SPEED) or 60
    BatBypass.hitDist = tonumber(BAT_BYPASS_HIT_DIST) or 13
    startBatBypassEngine(batBypassMode)
    if autoBatBypassSetVisual then autoBatBypassSetVisual(true) end
    if batBypassFloatingButton then paintFloatingBtn(batBypassFloatingButton:FindFirstChild("Frame"), true) end
end

function disableBatBypass()
    local wasActive = autoBatBypassEnabled
    autoBatBypassEnabled = false
    stopBatBypassEngine()
    if autoBatBypassSetVisual then autoBatBypassSetVisual(false) end
    if batBypassFloatingButton then paintFloatingBtn(batBypassFloatingButton:FindFirstChild("Frame"), false) end
    if wasActive then _unsuppressBodyLock(false) end
end

function toggleBatBypass()
    if autoBatBypassEnabled then disableBatBypass() else enableBatBypass() end
end

-- TP BAT
batDesyncTpEnabled = false
local batDesyncTpConn, hittingCooldownDesync, tpbCharConn = nil, false, nil
local TPBAT_CFG = { range = 850, loopDelay = 0.05, autoBat = true, autoBatDelay = 0.12, cameraLock = false, heightOffset = 0.9 }
if _G.NINE_TP_CAMLOCK ~= nil then TPBAT_CFG.cameraLock = _G.NINE_TP_CAMLOCK == true end

local function tpbRecoverRagdoll()
    local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    pcall(function()
        hum.PlatformStand, hum.Sit, hum.AutoRotate = false, false, true
        local st = hum:GetState()
        if isRagdollType(st) or st == Enum.HumanoidStateType.PlatformStanding then
            hum:ChangeState(Enum.HumanoidStateType.GettingUp)
        end
    end)
end

local function tpbStartLoops()
    if batDesyncTpConn then pcall(task.cancel, batDesyncTpConn) end
    batDesyncTpConn = task.spawn(function()
        while batDesyncTpEnabled do
            local target = getClosestTarget(TPBAT_CFG.range)
            local me = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
            local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
            if target and target.Parent and me and me.Parent then
                tpbRecoverRagdoll()
                pcall(function()
                    me.CFrame = _CFnew(target.Position + _V3new(0, TPBAT_CFG.heightOffset, 0))
                    me.AssemblyLinearVelocity = target.AssemblyLinearVelocity
                end)
                if hum then hum.PlatformStand, hum.Sit = false, false end
                if TPBAT_CFG.cameraLock then
                    pcall(function()
                        local cam = Workspace.CurrentCamera
                        if cam then cam.CFrame = _CFnew(cam.CFrame.Position, target.Position) end
                    end)
                end
                if TPBAT_CFG.autoBat and not hittingCooldownDesync then
                    hittingCooldownDesync = true
                    tpbRecoverRagdoll()
                    pcall(function()
                        local bat = findBat(true)
                        if not bat then return end
                        pcall(function() bat:Activate() end)
                        local handle = typeof(firetouchinterest) == "function" and bat:FindFirstChild("Handle")
                        if handle then
                            pcall(function() firetouchinterest(handle, target, 0); firetouchinterest(handle, target, 1) end)
                            local torso = target.Parent:FindFirstChild("UpperTorso") or target.Parent:FindFirstChild("Torso") or target.Parent:FindFirstChild("Head")
                            if torso then pcall(function() firetouchinterest(handle, torso, 0); firetouchinterest(handle, torso, 1) end) end
                        end
                    end)
                    task.delay(TPBAT_CFG.autoBatDelay, function() hittingCooldownDesync = false end)
                end
            end
            local isRag = hum and (hum.PlatformStand or hum.Sit or isRagdollType(hum:GetState()))
            task.wait(isRag and 0.03 or TPBAT_CFG.loopDelay)
        end
    end)
end

function startBatDesyncTp()
    if batDesyncTpEnabled and batDesyncTpConn then return end
    batDesyncTpEnabled = true
    _suppressBodyLock()
    tpbStartLoops()
    if batDesyncTpSetVisual then batDesyncTpSetVisual(true) end
    if tpBatFloatingButton then paintFloatingBtn(tpBatFloatingButton:FindFirstChild("Frame"), true) end
    if not tpbCharConn then
        tpbCharConn = LP.CharacterAdded:Connect(function()
            if not batDesyncTpEnabled then return end
            if batDesyncTpConn then pcall(task.cancel, batDesyncTpConn); batDesyncTpConn = nil end
            task.wait(0.5)
            if batDesyncTpEnabled then tpbStartLoops() end
        end)
    end
    saveAllSettings()
end

function stopBatDesyncTp()
    local wasActive = batDesyncTpEnabled or (batDesyncTpConn ~= nil)
    batDesyncTpEnabled, hittingCooldownDesync = false, false
    if batDesyncTpConn then pcall(task.cancel, batDesyncTpConn); batDesyncTpConn = nil end
    safeDisconnect(tpbCharConn); tpbCharConn = nil
    if batDesyncTpSetVisual then batDesyncTpSetVisual(false) end
    if tpBatFloatingButton then paintFloatingBtn(tpBatFloatingButton:FindFirstChild("Frame"), false) end
    if wasActive then _unsuppressBodyLock(true) end
end

function toggleBatDesyncTp()
    if batDesyncTpEnabled then stopBatDesyncTp() else startBatDesyncTp() end
    saveAllSettings()
end

-- Bat Counter & Medusa Counter
local batCounterDebounce = false
function stopBatCounter()
    local wasSwinging = batCounterDebounce
    safeDisconnect(Conns.batCounter); Conns.batCounter = nil
    batCounterDebounce = false
    if wasSwinging then _unsuppressBodyLock(false) end
end

function startBatCounter()
    if Conns.batCounter then return end
    Conns.batCounter = RunService.Heartbeat:Connect(function()
        if not batCounterEnabled or batCounterDebounce then return end
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum and isRagdollType(hum:GetState()) then
            batCounterDebounce = true
            _suppressBodyLock()
            task.spawn(function()
                task.wait(0.15)
                local bat = findBat(false)
                if bat and char.Parent then
                    if bat.Parent ~= char then pcall(function() hum:EquipTool(bat) end); task.wait(0.05) end
                    local remote = bat:FindFirstChildOfClass("RemoteEvent")
                    if remote then
                        pcall(function() remote:FireServer() end); task.wait(0.1); pcall(function() remote:FireServer() end)
                    else
                        pcall(function() bat:Activate() end); task.wait(0.1); pcall(function() bat:Activate() end)
                    end
                end
                task.wait(0.3)
                batCounterDebounce = false
                _unsuppressBodyLock(true)
            end)
        end
    end)
end

function stopMedusaCounter()
    for _, c in pairs(Conns.anchor) do safeDisconnect(c) end
    Conns.anchor = {}
end

local function useMedusaCounter()
    if medusaDebounce or (_tick() - medusaLastUsed < MEDUSA_COOLDOWN) then return end
    local char = LP.Character
    if not char then return end
    medusaDebounce = true
    local med = nil
    for _, container in ipairs({ char, LP:FindFirstChild("Backpack") }) do
        if container and not med then
            for _, t in ipairs(container:GetChildren()) do
                if t:IsA("Tool") then
                    local n = t.Name:lower()
                    if n:find("medusa", 1, true) or n:find("head", 1, true) or n:find("stone", 1, true) then med = t; break end
                end
            end
        end
    end
    if med then
        if med.Parent ~= char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum:EquipTool(med) end
        end
        pcall(function() med:Activate() end)
        medusaLastUsed = _tick()
    end
    medusaDebounce = false
end

function setupMedusaCounter(char)
    stopMedusaCounter()
    if not char or not medusaCounterEnabled then return end
    local function watchPart(part)
        if part:IsA("BasePart") then
            table.insert(Conns.anchor, part:GetPropertyChangedSignal("Anchored"):Connect(function()
                if medusaCounterEnabled and part.Anchored and part.Transparency == 1 then useMedusaCounter() end
            end))
        end
    end
    for _, p in ipairs(char:GetDescendants()) do watchPart(p) end
    table.insert(Conns.anchor, char.DescendantAdded:Connect(watchPart))
end

-- Drop Brainrot
local _dropConn = nil
function stopDropBrainrot()
    dropActive = false
    safeDisconnect(_dropConn); _dropConn = nil
    for _, t in ipairs(dropConnections) do
        if type(t) == "thread" then pcall(task.cancel, t) else safeDisconnect(t) end
    end
    dropConnections = {}
    local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if root then root.AssemblyLinearVelocity = _V3zero end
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
        local vel = root.AssemblyLinearVelocity
        local cooldown = _V3new(vel.X, 0, vel.Z).Magnitude > 5 and 0.6 or 0.25
        if _tick() - lastDropTime < cooldown then return end
        lastDropTime, dropActive = _tick(), true
        if dropBrainrotSetVisual then dropBrainrotSetVisual(true) end
        if mobSetDropBR then mobSetDropBR(true) end
        local wasAutoBat = autoBatEnabled
        if wasAutoBat then disableAutoBat() end

        local function finishDrop()
            dropActive = false
            local c = LP.Character
            local r = c and c:FindFirstChild("HumanoidRootPart")
            local h = c and c:FindFirstChildOfClass("Humanoid")
            if r then
                r.AssemblyLinearVelocity, r.AssemblyAngularVelocity = _V3zero, _V3zero
                if r.Position.Y < -100 then r.CFrame = _CFnew(r.Position.X, 5, r.Position.Z) end
                local rp = _RayParams_new()
                rp.FilterDescendantsInstances, rp.FilterType = { c }, Enum.RaycastFilterType.Exclude
                local rr = Workspace:Raycast(r.Position, _V3new(0, -2000, 0), rp)
                if rr then
                    local off = (h and h.HipHeight or 2) + (r.Size.Y / 2)
                    r.CFrame = _CFnew(r.Position.X, rr.Position.Y + off, r.Position.Z)
                end
                if h and h.Health > 0 then h:ChangeState(Enum.HumanoidStateType.Running) end
            end
            if wasAutoBat then enableAutoBat() end
            if dropBrainrotSetVisual then dropBrainrotSetVisual(false) end
            if mobSetDropBR then mobSetDropBR(false) end
        end

        local th = task.spawn(function()
            local t0 = _tick()
            while dropActive and (_tick() - t0) < 0.25 do
                RunService.Heartbeat:Wait()
                local r = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
                if not r then break end
                local v = _V3new(0, r.AssemblyLinearVelocity.Y, 0)
                r.AssemblyLinearVelocity = v * 10000 + _V3new(0, 10000, 0)
                RunService.RenderStepped:Wait()
                if r.Parent then r.AssemblyLinearVelocity = v end
                RunService.Stepped:Wait()
                if r.Parent then r.AssemblyLinearVelocity = v + _V3new(0, 0.1, 0) end
            end
            finishDrop()
        end)
        table.insert(dropConnections, th)
        task.delay(0.35, function() if dropActive then finishDrop() end end)
        return
    end

    dropActive = true
    if dropBrainrotSetVisual then dropBrainrotSetVisual(true) end
    if mobSetDropBR then mobSetDropBR(true) end
    local t0 = _tick()
    safeDisconnect(_dropConn)
    _dropConn = RunService.Heartbeat:Connect(function()
        local c = LP.Character
        local r = c and c:FindFirstChild("HumanoidRootPart")
        if not r or not dropActive then
            stopDropBrainrot()
            return
        end
        if _tick() - t0 >= 0.22 then
            safeDisconnect(_dropConn); _dropConn = nil
            pcall(function()
                local rp = _RayParams_new()
                rp.FilterDescendantsInstances, rp.FilterType = { c }, Enum.RaycastFilterType.Exclude
                local rr = Workspace:Raycast(r.Position, _V3new(0, -3000, 0), rp)
                local h2 = c:FindFirstChildOfClass("Humanoid")
                if rr then
                    local off = (h2 and h2.HipHeight or 2) + (r.Size.Y / 2)
                    r.CFrame = _CFnew(r.Position.X, rr.Position.Y + off, r.Position.Z)
                    r.AssemblyLinearVelocity, r.AssemblyAngularVelocity = _V3zero, _V3zero
                end
                if h2 and h2.Health > 0 then h2:ChangeState(Enum.HumanoidStateType.Running) end
            end)
            dropActive = false
            if dropBrainrotSetVisual then dropBrainrotSetVisual(false) end
            if mobSetDropBR then mobSetDropBR(false) end
            return
        end
        local lv = r.AssemblyLinearVelocity
        r.AssemblyLinearVelocity = _V3new(lv.X, 160, lv.Z)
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

-- Insta Reset
if not _G.InstaResetLoaded then
    _G.InstaResetLoaded = true
    local resetCooldown, resetThread, stopResetSequence, cameraLocked, lockedCamCF, lastReq = false, nil, false, false, nil, 0

    local function instaReset()
        local now = os.clock()
        if now - lastReq < 0.75 or resetCooldown then return end
        lastReq, resetCooldown, stopResetSequence = now, true, false
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum then resetCooldown = false; return end
        local cam = Workspace.CurrentCamera
        if cam then lockedCamCF = cam.CFrame; cameraLocked = true; cam.CFrame = lockedCamCF end

        resetThread = task.spawn(function()
            local origHH = hum.HipHeight
            local okReset = false
            for _ = 1, 40 do
                if not char.Parent or hum.Health <= 0 or LP.Character ~= char or stopResetSequence then
                    okReset = true; break
                end
                pcall(function()
                    hum.HipHeight, hum.AutoRotate = 1e30, true
                    for _, part in ipairs(char:GetChildren()) do
                        if part:IsA("BasePart") then part.CanCollide = false end
                    end
                end)
                task.wait(0.05)
            end
            if not okReset and char.Parent and hum.Health > 0 then
                pcall(function() hum.Health = 0 end)
                task.wait(0.1)
                okReset = (not char.Parent or hum.Health <= 0)
            end
            if not okReset and char.Parent and hum then
                pcall(function()
                    hum.HipHeight = origHH
                    for _, part in ipairs(char:GetChildren()) do
                        if part:IsA("BasePart") then part.CanCollide = true end
                    end
                end)
            end
            cameraLocked, resetCooldown, resetThread, stopResetSequence = false, false, nil, false
        end)
    end

    LP.CharacterAdded:Connect(function()
        stopResetSequence = true
        if resetThread then pcall(task.cancel, resetThread); resetThread = nil end
        resetCooldown, cameraLocked = false, false
    end)

    RunService.RenderStepped:Connect(function()
        local cam = Workspace.CurrentCamera
        if cameraLocked and lockedCamCF and cam then cam.CFrame = lockedCamCF end
    end)

    _G.InstaReset = { Trigger = instaReset }
end

-- ============================================================================
-- VISUALES DE ENTORNO: ANTI LAG, FOV, STRETCH REZ, SKY PRESETS
-- ============================================================================
local function _derenderObj(obj)
    if obj:IsA("BasePart") then
        obj.Material, obj.Reflectance, obj.CastShadow = Enum.Material.Plastic, 0, false
    elseif obj:IsA("Decal") or obj:IsA("Texture") then
        obj.Transparency = 1
    elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") then
        obj.Enabled = false
    elseif obj:IsA("AnimationController") or obj:IsA("Animator") then
        for _, t in ipairs(obj:GetPlayingAnimationTracks()) do t:Stop(0) end
    end
end

local function applyAntiLagDerender(obj)
    pcall(_derenderObj, obj)
end

function enableAntiLag()
    antiLagEnabled = true
    task.spawn(function()
        local descs = Workspace:GetDescendants()
        for i = 1, #descs do
            if not antiLagEnabled then break end
            applyAntiLagDerender(descs[i])
            if i % 200 == 0 then task.wait() end
        end
    end)
    safeDisconnect(antiLagDescConn)
    antiLagDescConn = Workspace.DescendantAdded:Connect(function(obj)
        if antiLagEnabled then applyAntiLagDerender(obj) end
    end)
end

function disableAntiLag()
    antiLagEnabled = false
    safeDisconnect(antiLagDescConn); antiLagDescConn = nil
end

local CUSTOM_FOV_BIND = "NINECustomFOV"
function enableCustomFov()
    local cam = Workspace.CurrentCamera
    if cam and origFOV == nil then origFOV = cam.FieldOfView end
    fovEnabled = true
    if cam then
        pcall(function() cam.FieldOfViewMode = Enum.FieldOfViewMode.Diagonal end)
        pcall(function() cam.FieldOfView = fovValue end)
    end
    safeDisconnect(customFovConn); customFovConn = nil
    pcall(function() RunService:UnbindFromRenderStep(CUSTOM_FOV_BIND) end)
    local prio = 200
    pcall(function() prio = Enum.RenderPriority.Camera.Value + 10 end)
    local ok = pcall(function()
        RunService:BindToRenderStep(CUSTOM_FOV_BIND, prio, function()
            if not fovEnabled then return end
            local c = Workspace.CurrentCamera
            if c and c.FieldOfView ~= fovValue then c.FieldOfView = fovValue end
        end)
    end)
    if not ok then
        customFovConn = RunService.RenderStepped:Connect(function()
            local c = Workspace.CurrentCamera
            if c and fovEnabled then c.FieldOfView = fovValue end
        end)
    end
end

function disableCustomFov()
    fovEnabled = false
    pcall(function() RunService:UnbindFromRenderStep(CUSTOM_FOV_BIND) end)
    safeDisconnect(customFovConn); customFovConn = nil
    local cam = Workspace.CurrentCamera
    if cam then
        pcall(function() cam.FieldOfViewMode = Enum.FieldOfViewMode.Vertical end)
        pcall(function() cam.FieldOfView = origFOV or 70 end)
    end
end

function enableStretch()
    stretchEnabled = true
    if stretchAmount <= 0 then stretchAmount = 30 end
    if stretchConn then return end
    stretchConn = RunService.RenderStepped:Connect(function()
        if not stretchEnabled or stretchAmount <= 0 then
            safeDisconnect(stretchConn); stretchConn = nil
            return
        end
        local c = Workspace.CurrentCamera
        if c then
            local yScale = _clamp(1 - (stretchAmount / 100), 0.35, 1)
            c.CFrame = c.CFrame * _CFnew(0, 0, 0, 1, 0, 0, 0, yScale, 0, 0, 0, 1)
        end
    end)
end

function disableStretch()
    stretchEnabled = false
    safeDisconnect(stretchConn); stretchConn = nil
end

local BASE_XRAY_TARGETS = {
    Base = true, PlotSign = true, FriendPanel = true, Cash = true,
    Laser = true, Decorations = true, Skin = true, Unlock = true, Purchases = true
}
local baseXRayOriginal = setmetatable({}, { __mode = "k" })
local baseXRayConn = nil

local function belongsBaseXRay(d)
    local p = d
    while p and p ~= Workspace do
        if BASE_XRAY_TARGETS[p.Name] then return true end
        p = p.Parent
    end
    return false
end

local function applyBaseXRayPart(d)
    if not (d:IsA("BasePart") or d:IsA("Decal") or d:IsA("Texture")) or not belongsBaseXRay(d) then return end
    if baseXRayOriginal[d] == nil then baseXRayOriginal[d] = d.Transparency end
    pcall(function() d.Transparency = math.max(baseXRayOriginal[d] or 0, 0.5) end)
end

function setBaseXRay(on)
    baseXRayEnabled = on == true
    safeDisconnect(baseXRayConn); baseXRayConn = nil
    if baseXRayEnabled then
        for _, d in ipairs(Workspace:GetDescendants()) do applyBaseXRayPart(d) end
        baseXRayConn = Workspace.DescendantAdded:Connect(function(d)
            task.defer(function()
                if baseXRayEnabled then applyBaseXRayPart(d) end
            end)
        end)
    else
        for d, v in pairs(baseXRayOriginal) do
            if d and d.Parent then pcall(function() d.Transparency = v end) end
        end
        table.clear(baseXRayOriginal)
    end
end

local brainrotXRayNames = {}
local brainrotXRayOriginal = setmetatable({}, { __mode = "k" })
local brainrotXRayConn = nil

local function loadBrainrotAnimalNames()
    table.clear(brainrotXRayNames)
    pcall(function()
        local datas = ReplicatedStorage:FindFirstChild("Datas")
        local mod = datas and datas:FindFirstChild("Animals")
        local t = mod and require(mod)
        if type(t) == "table" then
            for name in pairs(t) do brainrotXRayNames[tostring(name)] = true end
        end
    end)
end

local function isBrainrotAnimalVisual(d)
    local p = d
    while p and p ~= Workspace do
        if brainrotXRayNames[p.Name] then return true end
        p = p.Parent
    end
    return false
end

local function applyBrainrotXRayPart(d)
    if not (d:IsA("BasePart") or d:IsA("Decal") or d:IsA("Texture")) or not isBrainrotAnimalVisual(d) then return end
    if brainrotXRayOriginal[d] == nil then brainrotXRayOriginal[d] = d.Transparency end
    pcall(function() d.Transparency = math.max(brainrotXRayOriginal[d] or 0, 0.5) end)
end

function setBrainrotXRay(on)
    brainrotXRayEnabled = on == true
    safeDisconnect(brainrotXRayConn); brainrotXRayConn = nil
    if brainrotXRayEnabled then
        loadBrainrotAnimalNames()
        for _, d in ipairs(Workspace:GetDescendants()) do applyBrainrotXRayPart(d) end
        brainrotXRayConn = Workspace.DescendantAdded:Connect(function(d)
            task.defer(function()
                if brainrotXRayEnabled then applyBrainrotXRayPart(d) end
            end)
        end)
    else
        for d, v in pairs(brainrotXRayOriginal) do
            if d and d.Parent then pcall(function() d.Transparency = v end) end
        end
        table.clear(brainrotXRayOriginal)
    end
end

SKY_PRESETS_LIST = { "Off", "Night", "Aurora", "Sunset", "Galaxy", "Cyber", "Sakura", "Pink Night", "Blood Moon", "Emerald Dawn", "Volcanic", "Arctic", "Midnight Ocean", "Vaporwave", "Toxic", "Solar Eclipse", "Hellscape", "Heaven", "Storm", "Sunrise", "Deep Space", "Lavender Dream", "Inferno", "Mint Sky" }
SKY_PRESETS = {
    ["Off"] = { kind = "off" },
    ["Night"] = { clock = 22, brightness = 2, ambient = {110,100,130}, outAmb = {120,110,140}, sky = { stars = 4000, moon = 18, sun = 0, moonTex = true }, atm = { dens = 0.45, color = {120,60,180}, decay = {60,20,100}, glare = 0.5, haze = 1.2 } },
    ["Aurora"] = { clock = 14, brightness = 3, ambient = {150,120,150}, outAmb = {160,130,150}, atm = { dens = 0.55, color = {255,80,200}, decay = {255,20,150}, glare = 2.5, haze = 3 }, clouds = { cover = 0.7, dens = 0.7, color = {255,240,250} } },
    ["Sunset"] = { clock = 17.2, brightness = 2.5, ambient = {170,120,100}, outAmb = {180,130,110}, sky = { stars = 0, sun = 25, moon = 0 }, atm = { dens = 0.5, color = {255,130,60}, decay = {255,80,30}, glare = 2, haze = 2.5 }, clouds = { cover = 0.55, dens = 0.55, color = {255,200,140} } },
    ["Galaxy"] = { clock = 0, brightness = 1.5, ambient = {70,60,100}, outAmb = {80,70,110}, sky = { stars = 10000, moon = 30, sun = 0 }, atm = { dens = 0.15, color = {40,20,80}, decay = {20,10,50}, glare = 0.3, haze = 0.5 } },
    ["Cyber"] = { clock = 21, brightness = 2.2, ambient = {90,130,170}, outAmb = {100,140,180}, sky = { stars = 2000, moon = 12 }, atm = { dens = 0.4, color = {0,200,255}, decay = {150,0,255}, glare = 2, haze = 2 }, clouds = { cover = 0.4, dens = 0.6, color = {100,200,255} } },
    ["Sakura"] = { clock = 11, brightness = 3.5, ambient = {170,150,160}, outAmb = {180,160,170}, sky = { sun = 8 }, atm = { dens = 0.3, color = {255,200,220}, decay = {255,170,200}, glare = 1, haze = 1.5 }, clouds = { cover = 0.6, dens = 0.4, color = {255,250,252} } },
    ["Pink Night"] = { clock = 23, brightness = 2.2, ambient = {120,60,110}, outAmb = {140,70,120}, sky = { stars = 5000, moon = 22, sun = 0, moonTex = true }, atm = { dens = 0.5, color = {255,80,180}, decay = {140,30,100}, glare = 0.7, haze = 1.4 }, clouds = { cover = 0.3, dens = 0.5, color = {180,90,150} } },
    ["Blood Moon"] = { clock = 22.5, brightness = 1.6, ambient = {130,40,40}, outAmb = {150,50,50}, sky = { stars = 1500, moon = 28, sun = 0, moonTex = true }, atm = { dens = 0.6, color = {220,30,30}, decay = {120,10,10}, glare = 1.4, haze = 2 }, clouds = { cover = 0.5, dens = 0.7, color = {120,30,30} } },
    ["Emerald Dawn"] = { clock = 6.5, brightness = 2.8, ambient = {130,170,140}, outAmb = {140,180,150}, sky = { sun = 18, moon = 0, stars = 0 }, atm = { dens = 0.4, color = {80,200,140}, decay = {40,150,90}, glare = 1.8, haze = 2.2 }, clouds = { cover = 0.5, dens = 0.5, color = {200,255,220} } },
    ["Volcanic"] = { clock = 19, brightness = 2, ambient = {180,80,40}, outAmb = {200,90,50}, sky = { stars = 200, sun = 12, moon = 0 }, atm = { dens = 0.75, color = {255,60,0}, decay = {180,20,0}, glare = 3, haze = 3.5 }, clouds = { cover = 0.8, dens = 0.9, color = {120,40,20} } },
    ["Arctic"] = { clock = 9, brightness = 3.2, ambient = {200,220,235}, outAmb = {210,230,245}, sky = { sun = 10, stars = 0, moon = 0 }, atm = { dens = 0.3, color = {180,220,255}, decay = {140,200,240}, glare = 1.5, haze = 1.8 }, clouds = { cover = 0.7, dens = 0.6, color = {250,253,255} } },
    ["Midnight Ocean"] = { clock = 1.5, brightness = 1.7, ambient = {60,90,130}, outAmb = {70,100,140}, sky = { stars = 6000, moon = 24, sun = 0, moonTex = true }, atm = { dens = 0.5, color = {20,60,140}, decay = {10,30,90}, glare = 0.6, haze = 1.5 } },
    ["Vaporwave"] = { clock = 19.5, brightness = 2.4, ambient = {180,120,200}, outAmb = {190,130,210}, sky = { stars = 1000, moon = 14 }, atm = { dens = 0.45, color = {255,100,220}, decay = {120,60,255}, glare = 2.2, haze = 2.4 }, clouds = { cover = 0.55, dens = 0.55, color = {200,150,255} } },
    ["Toxic"] = { clock = 13, brightness = 2.5, ambient = {140,180,80}, outAmb = {150,190,90}, atm = { dens = 0.55, color = {100,220,40}, decay = {60,150,20}, glare = 1.8, haze = 2.6 }, clouds = { cover = 0.65, dens = 0.7, color = {180,255,120} } },
    ["Solar Eclipse"] = { clock = 12, brightness = 0.9, ambient = {50,40,60}, outAmb = {60,50,70}, sky = { stars = 3500, sun = 22, moon = 0 }, atm = { dens = 0.5, color = {255,140,40}, decay = {30,20,40}, glare = 2.8, haze = 1.8 } },
    ["Hellscape"] = { clock = 18, brightness = 1.8, ambient = {200,60,30}, outAmb = {220,70,40}, sky = { stars = 100, sun = 30, moon = 0 }, atm = { dens = 0.85, color = {255,30,0}, decay = {120,0,0}, glare = 3.5, haze = 4 }, clouds = { cover = 0.95, dens = 0.95, color = {80,20,10} } },
    ["Heaven"] = { clock = 12, brightness = 4, ambient = {240,235,210}, outAmb = {250,245,220}, sky = { sun = 16, moon = 0, stars = 0 }, atm = { dens = 0.25, color = {255,250,220}, decay = {255,240,200}, glare = 3, haze = 1.5 }, clouds = { cover = 0.85, dens = 0.5, color = {255,255,255} } },
    ["Storm"] = { clock = 15, brightness = 1.4, ambient = {90,90,110}, outAmb = {100,100,120}, sky = { stars = 0, sun = 6, moon = 0 }, atm = { dens = 0.65, color = {80,90,120}, decay = {40,50,80}, glare = 0.5, haze = 3 }, clouds = { cover = 0.95, dens = 0.95, color = {60,65,80} } },
    ["Sunrise"] = { clock = 6.2, brightness = 2.8, ambient = {220,180,130}, outAmb = {230,190,140}, sky = { sun = 22, stars = 0, moon = 0 }, atm = { dens = 0.45, color = {255,180,100}, decay = {255,140,80}, glare = 2.4, haze = 2.2 }, clouds = { cover = 0.4, dens = 0.4, color = {255,220,180} } },
    ["Deep Space"] = { clock = 0, brightness = 1, ambient = {30,25,50}, outAmb = {40,35,60}, sky = { stars = 15000, moon = 0, sun = 0 }, atm = { dens = 0.08, color = {15,5,40}, decay = {5,0,20}, glare = 0.2, haze = 0.3 } },
    ["Lavender Dream"] = { clock = 18.5, brightness = 2.6, ambient = {180,160,220}, outAmb = {190,170,230}, sky = { stars = 800, moon = 16, sun = 0 }, atm = { dens = 0.4, color = {200,160,255}, decay = {160,120,220}, glare = 1.4, haze = 1.8 }, clouds = { cover = 0.55, dens = 0.5, color = {220,200,255} } },
    ["Inferno"] = { clock = 17.5, brightness = 2.2, ambient = {220,100,40}, outAmb = {235,110,50}, sky = { sun = 26, moon = 0, stars = 0 }, atm = { dens = 0.6, color = {255,90,20}, decay = {200,40,0}, glare = 3, haze = 3.2 }, clouds = { cover = 0.7, dens = 0.7, color = {200,80,40} } },
    ["Mint Sky"] = { clock = 10, brightness = 3.2, ambient = {180,230,210}, outAmb = {190,240,220}, sky = { sun = 10 }, atm = { dens = 0.32, color = {150,255,210}, decay = {100,220,180}, glare = 1.6, haze = 1.6 }, clouds = { cover = 0.55, dens = 0.45, color = {240,255,250} } },
}

local function _vC3(t) return Color3.fromRGB(t[1], t[2], t[3]) end

function applyCustomSky(mode)
    for _, child in ipairs(Lighting:GetChildren()) do
        if child:GetAttribute("_AdaptDuelsSky") then safeDestroy(child) end
    end
    local terrain = Workspace:FindFirstChildOfClass("Terrain")
    if terrain then
        for _, child in ipairs(terrain:GetChildren()) do
            if child:GetAttribute("_AdaptDuelsSky") then safeDestroy(child) end
        end
    end
    local preset = SKY_PRESETS[mode]
    if not preset or preset.kind == "off" then
        Lighting.ClockTime, Lighting.Brightness, Lighting.FogEnd, Lighting.GlobalShadows = 14, 2, 100000, true
        Lighting.OutdoorAmbient, Lighting.Ambient = Color3.fromRGB(127, 127, 127), Color3.fromRGB(127, 127, 127)
        skyTheme = "Off"
        return
    end
    Lighting.FogStart, Lighting.FogEnd, Lighting.FogColor = 0, 100000, Color3.fromRGB(200, 200, 200)
    Lighting.ColorShift_Top, Lighting.ColorShift_Bottom = Color3.new(0, 0, 0), Color3.new(0, 0, 0)
    Lighting.GlobalShadows, Lighting.ClockTime, Lighting.Brightness = true, preset.clock or 14, preset.brightness or 2
    if preset.outAmb then Lighting.OutdoorAmbient = _vC3(preset.outAmb) end
    if preset.ambient then Lighting.Ambient = _vC3(preset.ambient) end
    if preset.sky then
        local skyInst = Instance.new("Sky", Lighting)
        skyInst:SetAttribute("_AdaptDuelsSky", true)
        if preset.sky.stars then skyInst.StarCount = preset.sky.stars end
        if preset.sky.moon then skyInst.MoonAngularSize = preset.sky.moon end
        if preset.sky.sun then skyInst.SunAngularSize = preset.sky.sun end
        if preset.sky.moonTex then skyInst.MoonTextureId = "rbxasset://sky/moon.jpg" end
    end
    if preset.atm then
        local atm = Instance.new("Atmosphere", Lighting)
        atm:SetAttribute("_AdaptDuelsSky", true)
        atm.Density, atm.Color, atm.Decay = preset.atm.dens or 0.3, _vC3(preset.atm.color), _vC3(preset.atm.decay)
        atm.Glare, atm.Haze = preset.atm.glare or 1, preset.atm.haze or 1
    end
    if preset.clouds and terrain then
        local clouds = Instance.new("Clouds", terrain)
        clouds:SetAttribute("_AdaptDuelsSky", true)
        clouds.Cover, clouds.Density, clouds.Color = preset.clouds.cover or 0.5, preset.clouds.dens or 0.5, _vC3(preset.clouds.color)
    end
    skyTheme = mode
end

-- ============================================================================
-- UTILIDADES DE UI FLOTANTE, MOVIMIENTO Y LIMPIEZA
-- ============================================================================
do
    BTN_ACTIVE_COLOR = Color3.fromRGB(255, 255, 255)
    function paintFloatingBtn(btnFrame, active)
        if not btnFrame then return end
        local activeCol = (getThemeColor and getThemeColor()) or BTN_ACTIVE_COLOR
        local bg = btnFrame:FindFirstChild("BtnGrad")
        local label = btnFrame:FindFirstChild("TextLabel")
        local stroke = btnFrame:FindFirstChildOfClass("UIStroke")
        if stroke then safeDestroy(stroke) end
        local inactiveCol = Color3.new(0, 0, 0)
        btnFrame.BackgroundColor3 = active and activeCol or inactiveCol
        btnFrame.BackgroundTransparency = 0
        if bg then
            local c = active and activeCol or inactiveCol
            bg.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, c),
                ColorSequenceKeypoint.new(0.5, c),
                ColorSequenceKeypoint.new(1, c),
            })
        end
        if label then
            label.TextColor3 = active and Color3.new(0, 0, 0) or Color3.new(1, 1, 1)
        end
    end

    local function _getViewportSize()
        local cam = Workspace.CurrentCamera
        return (cam and cam.ViewportSize) or Vector2.new(1280, 720)
    end

    local function _getMobileGridLayout(scale)
        local s = (scale and scale > 0) and scale or floatingButtonScale or 0.65
        local vp = _getViewportSize()
        local cols, rows = 2, 4
        local btnPx = 86 * s
        local gap = math.max(4, _floor(8 * s + 0.5))
        local stepX = btnPx + gap
        local stepY = math.min(btnPx + gap, math.max(btnPx * 0.65, (vp.Y - 24 - btnPx) / (rows - 1)))
        local w = btnPx + stepX
        local h = btnPx + (rows - 1) * stepY
        return cols, w, h, btnPx, stepX, stepY
    end

    local function _clampAbsPos(frame, wPx, hPx)
        if not frame then return end
        local vp = _getViewportSize()
        local x = frame.Position.X.Scale * vp.X + frame.Position.X.Offset
        local y = frame.Position.Y.Scale * vp.Y + frame.Position.Y.Offset
        local maxX = math.max(8, vp.X - wPx - 8)
        local maxY = math.max(8, vp.Y - hPx - 8)
        frame.Position = UDim2.new(0, _floor(_clamp(x, 8, maxX) + 0.5), 0, _floor(_clamp(y, 8, maxY) + 0.5))
    end

    local function _clampCenterPos(frame, wPx, hPx)
        if not frame then return end
        local vp = _getViewportSize()
        local halfW, halfH = wPx * 0.5, hPx * 0.5
        local x = frame.Position.X.Scale * vp.X + frame.Position.X.Offset
        local y = frame.Position.Y.Scale * vp.Y + frame.Position.Y.Offset
        local minX = math.min(vp.X * 0.5, halfW + 2)
        local maxX = math.max(minX, vp.X - halfW - 2)
        local minY = math.min(vp.Y * 0.5, halfH + 2)
        local maxY = math.max(minY, vp.Y - halfH - 2)
        frame.Position = UDim2.new(0, _floor(_clamp(x, minX, maxX) + 0.5), 0, _floor(_clamp(y, minY, maxY) + 0.5))
    end

    function applyStealBarScale()
        local vp = _getViewportSize()
        local requested = (stealBarScale and stealBarScale > 0) and stealBarScale or 0.45
        local maxFit = math.min((vp.X - 16) / 640, (vp.Y - 16) / 96)
        local effScale = math.max(0.25, math.min(requested, maxFit))
        if pbScale then pbScale.Scale = effScale end
        if pbFrame then
            pbFrame.AnchorPoint = Vector2.new(0.5, 0.5)
            _clampCenterPos(pbFrame, 640 * effScale, 96 * effScale)
        end
    end

    -- Grid en esquina superior derecha (colFromRight: 0 = derecha, 1 = centro, 2 = izquierda; row: 0..4 de arriba hacia abajo)
    local DEFAULT_MOBILE_GRID_SLOT = {
        BatBypass  = { 2, 0 },
        DropBR     = { 1, 0 },
        AutoLeft   = { 0, 0 },
        AutoBat    = { 1, 1 },
        AutoRight  = { 0, 1 },
        TpDown     = { 1, 2 },
        Carry      = { 0, 2 },
        Lagger2    = { 1, 3 },
        Lagger1    = { 0, 3 },
        TpBat      = { 1, 4 },
        InstaReset = { 0, 4 },
    }

    function getDefaultButtonPosition(btnName, scale)
        local vp = _getViewportSize()
        local s = (scale and scale > 0) and scale or floatingButtonScale or 0.65
        local btnPx = 86 * s
        local gap = math.max(5, _floor(7 * s + 0.5))
        local stepX = btnPx + gap
        local rightMargin = 14
        local maxRows = 5
        local desiredStepY = btnPx + gap
        local totalH = btnPx + (maxRows - 1) * desiredStepY
        local topMargin = math.max(14, math.min(_floor(vp.Y * 0.15), math.max(14, vp.Y - totalH - 16)))
        local stepY = math.min(desiredStepY, math.max(btnPx * 0.85, (vp.Y - topMargin - 16 - btnPx) / (maxRows - 1)))
        local slot = DEFAULT_MOBILE_GRID_SLOT[btnName]
        if slot then
            local cx = vp.X - rightMargin - btnPx * 0.5 - slot[1] * stepX
            local cy = topMargin + btnPx * 0.5 + slot[2] * stepY
            return _floor(cx + 0.5), _floor(cy + 0.5)
        end
        return _floor(vp.X * 0.5 + 0.5), _floor(vp.Y * 0.5 + 0.5)
    end

    function applyFloatingButtonScale()
        local scale = (floatingButtonScale and floatingButtonScale > 0) and floatingButtonScale or 0.65

        for i = #_floatingUIScales, 1, -1 do
            local uiScale = _floatingUIScales[i]
            if uiScale and uiScale.Parent then
                uiScale.Scale = scale
            else
                table.remove(_floatingUIScales, i)
            end
        end

        local _, _, _, btnPx = _getMobileGridLayout(scale)

        if MobilePanel and MobilePanel:FindFirstChild("FloatingPanel") then
            local container = MobilePanel.FloatingPanel
            container.Size = UDim2.fromScale(1, 1)
            container.Position = UDim2.fromScale(0, 0)
            local btnContainer = container:FindFirstChild("ButtonsContainer")
            if btnContainer then
                for _, btn in ipairs(btnContainer:GetChildren()) do
                    if btn:IsA("TextButton") then
                        btn.AnchorPoint = Vector2.new(0.5, 0.5)
                        local sp = savedButtonPositions[btn.Name]
                        if type(sp) == "table" and sp.abs then
                            btn.Position = UDim2.new(0, sp.X or 0, 0, sp.Y or 0)
                        else
                            local defX, defY = getDefaultButtonPosition(btn.Name, scale)
                            btn.Position = UDim2.new(0, defX, 0, defY)
                        end
                        _clampCenterPos(btn, btnPx, btnPx)
                    end
                end
            end
        end

        local standalones = {
            { tpBatFloatingButton,      tpBatFloatingPos,      "TpBat" },
            { batBypassFloatingButton,  batBypassFloatingPos,  "BatBypass" },
            { instaResetFloatingButton, instaResetFloatingPos, "InstaReset" },
        }
        for _, item in ipairs(standalones) do
            local g, saved, slotName = item[1], item[2], item[3]
            local fr = g and g:FindFirstChild("Frame")
            if fr then
                fr.AnchorPoint = Vector2.new(0.5, 0.5)
                if type(saved) == "table" then
                    fr.Position = UDim2.new(saved.XScale or 0, saved.XOffset or 0, saved.YScale or 0, saved.YOffset or 0)
                    _clampCenterPos(fr, btnPx, btnPx)
                else
                    local cx, cy = getDefaultButtonPosition(slotName, scale)
                    fr.Position = UDim2.new(0, cx, 0, cy)
                    _clampCenterPos(fr, btnPx, btnPx)
                end
            end
        end
    end

    function setMobileButtonsHidden(state)
        mobileButtonsHidden = state and true or false
        if _mobilePanelContainer then _mobilePanelContainer.Visible = not mobileButtonsHidden end
        for _, g in ipairs({ tpBatFloatingButton, batBypassFloatingButton, instaResetFloatingButton }) do
            if g then pcall(function() g.Enabled = not mobileButtonsHidden end) end
        end
    end

    local _shimmerEntries = {}
    local _shimmerLoopRunning = false
    local function _isShimmerVisible(obj)
        if not obj or not obj.Parent then return false end
        if obj:IsDescendantOf(Workspace) then return true end
        local sg = obj:FindFirstAncestorOfClass("ScreenGui")
        if sg and not sg.Enabled then return false end
        if main and obj:IsDescendantOf(main) and not main.Visible then return false end
        if miniBtn and obj:IsDescendantOf(miniBtn) and not miniBtn.Visible then return false end
        return true
    end
    function applyShimmerToText(obj, speed)
        speed = speed or 0.8
        local base = Color3.fromRGB(210, 210, 215)
        local mid = Color3.fromRGB(235, 235, 240)
        local grad = Instance.new("UIGradient", obj)
        grad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, base),
            ColorSequenceKeypoint.new(0.3, mid),
            ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
            ColorSequenceKeypoint.new(0.7, mid),
            ColorSequenceKeypoint.new(1, base),
        })
        grad.Rotation = 45
        table.insert(_shimmerEntries, { grad = grad, obj = obj, speed = speed })
        if not _shimmerLoopRunning then
            _shimmerLoopRunning = true
            task.spawn(function()
                local t = 0
                while #_shimmerEntries > 0 do
                    t = t + 0.02
                    for i = #_shimmerEntries, 1, -1 do
                        local e = _shimmerEntries[i]
                        if not e.grad or not e.grad.Parent or not e.obj or not e.obj.Parent then
                            table.remove(_shimmerEntries, i)
                        elseif _isShimmerVisible(e.obj) then
                            e.grad.Offset = Vector2.new(math.sin(t * e.speed) * 0.4, 0)
                        end
                    end
                    task.wait(0.04)
                end
                _shimmerLoopRunning = false
            end)
        end
        return grad
    end

    function updateProgressBarVisibility()
        if pbFrame then pbFrame.Visible = true end
    end

    local function serializePos(pos)
        return { XScale = pos.X.Scale, XOffset = pos.X.Offset, YScale = pos.Y.Scale, YOffset = pos.Y.Offset }
    end

    local function drag(f)
        local dn, ds, spAbsX, spAbsY, di, endConn, movedThis = false, nil, 0, 0, nil, nil, false
        local function stopDrag()
            local didMove = movedThis
            dn, di, movedThis = false, nil, false
            safeDisconnect(endConn); endConn = nil
            if didMove then
                if f == main then
                    _menuHomePos = main.Position
                elseif f == pbFrame then
                    local p = serializePos(pbFrame.Position)
                    p.Anchor = 0.5
                    savedProgressBarPos = p
                end
                pcall(saveAllSettings)
            end
        end
        f.InputBegan:Connect(function(i)
            if uiLocked or _isDraggingButton then return end
            if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                local vp = _getViewportSize()
                spAbsX = f.Position.X.Scale * vp.X + f.Position.X.Offset
                spAbsY = f.Position.Y.Scale * vp.Y + f.Position.Y.Offset
                dn, ds, movedThis = true, i.Position, false
                safeDisconnect(endConn)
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
            if i ~= di or not dn then return end
            if uiLocked then stopDrag(); return end
            if _isDraggingButton or not ds then return end
            f.Position = UDim2.new(0, spAbsX + (i.Position.X - ds.X), 0, spAbsY + (i.Position.Y - ds.Y))
            if f == pbFrame then
                local eff = (pbScale and pbScale.Scale > 0) and pbScale.Scale or stealBarScale or 0.45
                _clampCenterPos(pbFrame, 640 * eff, 96 * eff)
            end
            movedThis = true
        end)
    end

    function setupMovementAndIndicators(char)
        safeDisconnect(steppedConn); steppedConn = nil
        safeDisconnect(movementLoop); movementLoop = nil

        local ccAcc = 0
        steppedConn = RunService.Heartbeat:Connect(function(dt)
            ccAcc = ccAcc + dt
            if ccAcc < 0.05 then return end
            ccAcc = 0
            for _, p in ipairs(_GetPlayersCached()) do
                if p ~= LP and p.Character then
                    for _, part in ipairs(p.Character:GetChildren()) do
                        if part:IsA("BasePart") and part.CanCollide then part.CanCollide = false end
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

            if not autoBatEnabled and not autoLeftEnabled and not autoRightEnabled and not autoBatBypassEnabled and not batDesyncTpEnabled then
                if _isRagdollState(hum) then
                    lastMoveDir = _V3zero
                else
                    local md = hum.MoveDirection
                    local dir = nil
                    if md.Magnitude > 0 then
                        lastMoveDir = md
                        dir = md
                    elseif lastMoveDir.Magnitude > 0 then
                        for key in pairs(MOVE_KEYS) do
                            if UIS:IsKeyDown(key) then dir = lastMoveDir; break end
                        end
                    end
                    _applyVelocitySpeed(dir, getActiveMoveSpeed(), hrp)
                end
            end

            if speedLabel then
                local v = hrp.AssemblyLinearVelocity
                local s = _sqrt(v.X * v.X + v.Z * v.Z)
                local txt = string.format("%.1f", s < 0.05 and 0 or s)
                if speedLabel.Text ~= txt then speedLabel.Text = txt end
            end
        end)

        setupSpeedIndicator(char)
        startEnemySpeed()
    end

    function toggleLockUI(state)
        uiLocked = (state == nil) and (not uiLocked) or (state == true)
        if setLockUIVisual then setLockUIVisual(uiLocked) end
    end

    function disableAllAimbots()
        if autoBatEnabled then disableAutoBat() end
        if batDesyncTpEnabled then stopBatDesyncTp() end
        if autoBatBypassEnabled then disableBatBypass() end
    end

    function stopAllBackgroundTasks()
        safeDisconnect(movementLoop); movementLoop = nil
        safeDisconnect(steppedConn); steppedConn = nil
        stopEnemySpeed()
        if stretchEnabled then disableStretch() end
        if AntiRagdollV1.isRunning() then AntiRagdollV1.stop() end
        if AntiRagdollV2.Enabled then stopAntiRagdollV2() end
        if antiDieEnabled then AntiDieModule.stop() end
        if antiFlingEnabled then AntiFlingModule.stop() end
        stopBatCounter(); stopMedusaCounter(); stopAutoSteal(); disableAutoBat()
        if batDesyncTpEnabled then stopBatDesyncTp() end
        if autoBatBypassEnabled then disableBatBypass() end
        stopAutoLeft(); stopAutoRight()
        if antiLagEnabled then disableAntiLag() end
        if espEnabled then toggleESP(false) end
        if baseXRayEnabled then setBaseXRay(false) end
        if brainrotXRayEnabled then setBrainrotXRay(false) end
        if dropActive then stopDropBrainrot() end
        if bodyLockEnabled then stopBodyLock() end
        _blSuppressCount, _blWasEnabled = 0, false
        if _blRestoreTimer then pcall(task.cancel, _blRestoreTimer); _blRestoreTimer = nil end
        safeDisconnect(_bodyLockConn); _bodyLockConn = nil
        autoTpDownEnabled = false
        if mobSetTpDown then mobSetTpDown(false) end
        dropActive, lastDropTime, medusaDebounce, medusaLastUsed = false, 0, false, 0
    end

    -- ========================================================================
    -- GUARDADO / CARGA / REINICIO DE CONFIGURACIÓN (NINE.json)
    -- ========================================================================
    local function encodeKB(entry)
        return { kb = entry.kb and entry.kb.Name, gp = entry.gp and entry.gp.Name }
    end

    local function decodeKB(entry, d)
        if not entry or type(d) ~= "table" then return end
        if d.kb and Enum.KeyCode[d.kb] then entry.kb = Enum.KeyCode[d.kb] end
        if d.gp and Enum.KeyCode[d.gp] then entry.gp = Enum.KeyCode[d.gp] end
    end

    local buttonType = "Default"
    local buttonTypeValueLabel = nil
    local buttonCornerDefaults = setmetatable({}, { __mode = "k" })

    local function addCartoonButtonFeedback(button)
        if not (button and (button:IsA("TextButton") or button:IsA("ImageButton"))) then return end
        if button:GetAttribute("NINECartoonFeedback") then return end
        button:SetAttribute("NINECartoonFeedback", true)
        local scale = button:FindFirstChild("NINEPressScale")
        if not scale then
            scale = Instance.new("UIScale")
            scale.Name = "NINEPressScale"
            scale.Scale = 1
            scale.Parent = button
        end
        button.MouseButton1Down:Connect(function()
            if not button.Parent then return end
            TS:Create(scale, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = 0.94}):Play()
        end)
        button.MouseButton1Up:Connect(function()
            if not button.Parent then return end
            TS:Create(scale, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
        end)
        button.MouseLeave:Connect(function()
            if button.Parent then
                TS:Create(scale, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = 1}):Play()
            end
        end)
    end
    local function applyButtonType()
        if not main then return end
        for _, obj in ipairs(main:GetDescendants()) do
            if obj:IsA("TextButton") or obj:IsA("ImageButton") then
                addCartoonButtonFeedback(obj)
                for _, child in ipairs(obj:GetChildren()) do
                    if child:IsA("UICorner") then
                        if not buttonCornerDefaults[child] then
                            buttonCornerDefaults[child] = child.CornerRadius
                        end
                        if buttonType == "Rectangle" then
                            child.CornerRadius = UDim.new(0, 11)
                        else
                            child.CornerRadius = buttonCornerDefaults[child]
                        end
                    end
                end
            end
        end
    end

    function buildConfigTable()
        local config = {
            autoTpDownEnabled = autoTpDownEnabled == true,
            tpHeight = tonumber(tpHeightValue) or 17,
            ultraModeEnabled = (_G.__NINE_ULTRA and _G.__NINE_ULTRA.on) == true,
            baseXRayEnabled = baseXRayEnabled == true,
            brainrotXRayEnabled = brainrotXRayEnabled == true,
            normalSpeed = NS,
            carrySpeed = CS,
            laggerSpeed1 = LAGGER_SPEED,
            laggerSpeed2 = LAGGER_CARRY_SPEED,
            stealRadius = CONFIG.STEAL_RANGE,
            antiRagdollMode = antiRagdollMode,
            infiniteJumpEnabled = InfiniteJump.enabled == true,
            infiniteJumpMode = InfiniteJump.mode == "manual" and "manual" or "hold",
            animPack = currentAnimPack or "OFF",
            antiDieEnabled = antiDieEnabled,
            antiFlingEnabled = antiFlingEnabled,
            autoSteal = CONFIG.AUTO_STEAL_ENABLED,
            medusaCounter = medusaCounterEnabled,
            batCounter = batCounterEnabled,
            laggerToggled = laggerToggled,
            laggerCarryToggled = laggerCarryToggled,
            autoBatEnabled = autoBatEnabled == true,
            autoLeftEnabled = autoLeftEnabled == true,
            autoRightEnabled = autoRightEnabled == true,
            carryMode = speedMode,
            batAimbotSpeed = BAT_AIMBOT_SPEED,
            batBypassSpeed = BAT_BYPASS_SPEED,
            batBypassMode = batBypassMode,
            dropMode = dropMode,
            stretchEnabled = stretchEnabled,
            stretchAmount = stretchAmount,
            stretchFOV = stretchFOV,
            fovEnabled = fovEnabled,
            fovValue = fovValue,
            uiScale = uiScaleValue,
            displaySkin = (_G.NINEDisplaySkinState and _G.NINEDisplaySkinState.displaySkin) or "Off",
            espEnabled = espEnabled,
            espBoxEnabled = espBoxEnabled,
            espTrackerEnabled = espTrackerEnabled,
            ragdollCountdownEnabled = ragdollCountdownEnabled,
            antiTpEspEnabled = antiTpEspEnabled,
            antiLag = antiLagEnabled,
            showE01Warning = NINEShowE01Warning == true,
            tpBatEnabled = batDesyncTpEnabled,
            tpBatCameraLock = TPBAT_CFG.cameraLock == true,
            skyTheme = skyTheme,
            autoBatBypassEnabled = autoBatBypassEnabled,
            mobileButtonPositions = savedButtonPositions,
            dropBrainrotKey = encodeKB(KB.DropBrainrot),
            autoLeftKey = encodeKB(KB.AutoLeft),
            autoRightKey = encodeKB(KB.AutoRight),
            autoBatKey = encodeKB(KB.AutoBat),
            tpFloorKey = encodeKB(KB.TPFloor),
            carryToggleKey = encodeKB(KB.CarryToggle),
            laggerModeKey = encodeKB(KB.LaggerMode),
            tpBatKey = encodeKB(KB.TPBat),
            batBypassKey = encodeKB(KB.BatBypass),
            carryKey = encodeKB(KB.Carry),
            laggerCarryKey = encodeKB(KB.LaggerCarry),
            instaResetKey = encodeKB(KB.InstaReset),
            tpBatFloatingPos = tpBatFloatingPos,
            batBypassFloatingPos = batBypassFloatingPos,
            instaResetFloatingPos = instaResetFloatingPos,
            miniBtnPos = miniBtnPos,
            progressBarPos = savedProgressBarPos,
            lockUI = uiLocked,
            backgroundIndex = backgroundIndex,
            backgroundImageTransparency = backgroundImageTransparency,
            floatingButtonScale = floatingButtonScale,
            hideMobileButtons = mobileButtonsHidden,
            stealBarScale = stealBarScale,
            buttonType = buttonType or "Default",
            themeColor = currentColorTheme,
            autoCarrySpeedEnabled = autoCarrySpeedEnabled == true,
            autoCarrySoftEnabled = autoCarrySoftEnabled == true,
            bodyLockEnabled = bodyLockEnabled == true,
            bodyLockRange = tonumber(bodyLockRange) or 20,
        }
        if pbFrame then
            local p = serializePos(pbFrame.Position)
            p.Anchor = 0.5
            config.progressBarPos = p
        end
        if main then config.menuPos = serializePos(main.Position) end
        return config
    end

    function saveAllSettings()
        if _isResetting or _isLoading or not _configReady then return true end
        if type(writefile) ~= "function" then return false end
        local okEncode, json = pcall(function() return HS:JSONEncode(buildConfigTable()) end)
        if not okEncode or type(json) ~= "string" then return false end
        if json == _lastSavedJSON then return true end
        local ok = pcall(function() writefile(CONFIG_FILE, json) end)
        if ok then _lastSavedJSON = json end
        return ok
    end

    function loadAllSettings()
        if not isfile or not isfile(CONFIG_FILE) then return false end
        local ok, data = pcall(function() return HS:JSONDecode(readfile(CONFIG_FILE)) end)
        if not ok or type(data) ~= "table" then return false end
        _isLoading = true

        autoTpDownEnabled = data.autoTpDownEnabled == true
        if type(data.tpHeight) == "number" then
            tpHeightValue = _clamp(_floor(data.tpHeight + 0.5), 1, 150)
        end

        local savedUltra = data.ultraModeEnabled == true
        _G.__NINE_ULTRA = type(_G.__NINE_ULTRA) == "table" and _G.__NINE_ULTRA or { on = false, runtimeOn = false, originals = {}, conns = {} }
        _G.__NINE_ULTRA.on = savedUltra
        task.defer(function()
            if savedUltra and type(_G.__NINE_ULTRA_START) == "function" then
                pcall(_G.__NINE_ULTRA_START)
            elseif not savedUltra and type(_G.__NINE_ULTRA_STOP) == "function" then
                pcall(_G.__NINE_ULTRA_STOP)
            end
            if type(_G.__NINE_ULTRA_SET_VISUAL) == "function" then
                pcall(_G.__NINE_ULTRA_SET_VISUAL, savedUltra)
            end
        end)
        baseXRayEnabled = data.baseXRayEnabled == true
        brainrotXRayEnabled = data.brainrotXRayEnabled == true
        setBaseXRay(baseXRayEnabled)
        setBrainrotXRay(brainrotXRayEnabled)

        NS = data.normalSpeed or NS
        CS = data.carrySpeed or CS
        LAGGER_SPEED = data.laggerSpeed1 or LAGGER_SPEED
        LAGGER_CARRY_SPEED = data.laggerSpeed2 or LAGGER_CARRY_SPEED
        CONFIG.STEAL_RANGE = data.stealRadius or CONFIG.STEAL_RANGE
        Steal.StealRadius = CONFIG.STEAL_RANGE
        if radStepperSet then radStepperSet(CONFIG.STEAL_RANGE) end

        uiLocked = data.lockUI == true
        if data.antiRagdollMode == "v1" or data.antiRagdollMode == "v2" then
            antiRagdollMode = data.antiRagdollMode
        else
            antiRagdollMode = data.antiRagdoll and "v2" or "off"
        end

        local fc = _G.__NINE_FEATURE_CONFIG
        if fc.infiniteJumpEnabled ~= nil then
            infiniteJumpEnabled = fc.infiniteJumpEnabled == true
        else
            infiniteJumpEnabled = data.infiniteJumpEnabled == true
        end
        InfiniteJump.setMode(data.infiniteJumpMode == "manual" and "manual" or "hold")
        if infiniteJumpEnabled then InfiniteJump.start() else InfiniteJump.stop() end

        currentAnimPack = type(data.animPack) == "string" and string.upper(data.animPack) or "OFF"

        if fc.antiDieEnabled ~= nil then
            antiDieEnabled = fc.antiDieEnabled == true
        else
            antiDieEnabled = data.antiDieEnabled == true
        end
        if fc.antiFlingEnabled ~= nil then
            antiFlingEnabled = fc.antiFlingEnabled == true
        else
            antiFlingEnabled = data.antiFlingEnabled == true
        end
        fc.infiniteJumpEnabled, fc.antiDieEnabled, fc.antiFlingEnabled = infiniteJumpEnabled, antiDieEnabled, antiFlingEnabled
        if antiFlingEnabled then AntiFlingModule.start() else AntiFlingModule.stop() end

        CONFIG.AUTO_STEAL_ENABLED = data.autoSteal == true
        medusaCounterEnabled = data.medusaCounter == true
        batCounterEnabled = data.batCounter == true
        antiLagEnabled = data.antiLag == true
        NINEShowE01Warning = data.showE01Warning == true
        laggerToggled = data.laggerToggled == true
        speedMode = data.carryMode == true
        laggerCarryToggled = data.laggerCarryToggled == true
        autoBatEnabled = data.autoBatEnabled == true
        autoLeftEnabled = data.autoLeftEnabled == true
        autoRightEnabled = data.autoRightEnabled == true
        autoCarrySpeedEnabled = data.autoCarrySpeedEnabled == true
        autoCarrySoftEnabled = data.autoCarrySoftEnabled == true
        if data.bodyLockEnabled ~= nil then
            bodyLockEnabled = data.bodyLockEnabled == true
        end
        if type(data.bodyLockRange) == "number" then
            bodyLockRange = _clamp(_floor(data.bodyLockRange + 0.5), 5, 200)
        end

        uiScaleValue = data.uiScale or 68
        if mainUIScale then mainUIScale.Scale = uiScaleValue / 100 end

        if type(data.menuPos) == "table" then
            local cam = Workspace.CurrentCamera
            local vp = (cam and cam.ViewportSize) or Vector2.new(1280, 720)
            local scale = (mainUIScale and mainUIScale.Scale > 0) and mainUIScale.Scale or 1
            local x = _clamp((data.menuPos.XScale or 0) * vp.X + (data.menuPos.XOffset or 0), 8, math.max(8, vp.X - 530 * scale - 8))
            local y = _clamp((data.menuPos.YScale or 0) * vp.Y + (data.menuPos.YOffset or 0), 8, math.max(8, vp.Y - 500 * scale - 8))
            _menuHomePos = UDim2.new(0, _floor(x + 0.5), 0, _floor(y + 0.5))
            if main then pcall(function() main.Position = _menuHomePos end) end
        end

        stealBarScale = data.stealBarScale or 0.45
        applyStealBarScale()
        buttonType = (data.buttonType == "Rectangle" or data.buttonType == "Button Rectangle") and "Rectangle" or "Default"
        if buttonTypeValueLabel and buttonTypeValueLabel.Parent then buttonTypeValueLabel.Text = buttonType end
        if applyButtonType then pcall(applyButtonType) end

        espEnabled = data.espEnabled == true
        espBoxEnabled = data.espBoxEnabled == true
        espTrackerEnabled = data.espTrackerEnabled == true
        ragdollCountdownEnabled = data.ragdollCountdownEnabled ~= false
        antiTpEspEnabled = data.antiTpEspEnabled == true
        toggleESP(espEnabled)
        toggleESPBox(espBoxEnabled)
        toggleESPTracker(espTrackerEnabled)
        toggleRagdollCountdown(ragdollCountdownEnabled)
        toggleAntiTpEsp(antiTpEspEnabled)

        if data.themeColor and COLOR_THEMES[data.themeColor] then
            currentColorTheme = data.themeColor
            selectedColor = COLOR_THEMES[data.themeColor]
            task.defer(updateAllUIThemeColors, selectedColor)
        end

        batBypassMode = normalizeBatBypassMode(data.batBypassMode)
        BatBypass.mode = batBypassMode
        if updateBatBypassModeUI then updateBatBypassModeUI(batBypassMode) end
        autoBatBypassEnabled = data.autoBatBypassEnabled == true
        if autoBatBypassEnabled then
            task.defer(function()
                autoBatBypassEnabled = false
                enableBatBypass()
            end)
        elseif autoBatBypassSetVisual then
            autoBatBypassSetVisual(false)
        end

        TPBAT_CFG.cameraLock = (data.tpBatCameraLock == true)
        if tpBatCamLockSetVisual then tpBatCamLockSetVisual(TPBAT_CFG.cameraLock) end
        if data.tpBatEnabled then
            task.defer(startBatDesyncTp)
        else
            if batDesyncTpSetVisual then batDesyncTpSetVisual(false) end
            if tpBatFloatingButton then paintFloatingBtn(tpBatFloatingButton:FindFirstChild("Frame"), false) end
        end

        skyTheme = (type(data.skyTheme) == "string" and SKY_PRESETS[data.skyTheme]) and data.skyTheme or "Off"
        pcall(applyCustomSky, skyTheme)
        if skySelectorLabel then skySelectorLabel.Text = skyTheme end

        if type(data.displaySkin) == "string" then
            _G.__NINESavedDisplaySkin = data.displaySkin
            local st = _G.NINEDisplaySkinState
            if st then
                st.displaySkin = NINE_DISPLAY_SKIN_SETS and NINE_DISPLAY_SKIN_SETS[data.displaySkin] and data.displaySkin or "Off"
                st.customSkinEnabled = st.displaySkin ~= "Off"
                if _G.NINEDisplaySkinSelectorRefresh then
                    pcall(_G.NINEDisplaySkinSelectorRefresh, st.displaySkin)
                elseif st.displaySkinSelectorLabel then
                    st.displaySkinSelectorLabel.Text = st.displaySkin == "Off" and "None" or st.displaySkin
                end
            end
        end

        decodeKB(KB.DropBrainrot, data.dropBrainrotKey)
        decodeKB(KB.AutoLeft, data.autoLeftKey)
        decodeKB(KB.AutoRight, data.autoRightKey)
        decodeKB(KB.AutoBat, data.autoBatKey)
        decodeKB(KB.TPFloor, data.tpFloorKey)
        decodeKB(KB.CarryToggle, data.carryToggleKey)
        decodeKB(KB.LaggerMode, data.laggerModeKey)
        decodeKB(KB.TPBat, data.tpBatKey)
        decodeKB(KB.BatBypass, data.batBypassKey)
        decodeKB(KB.Carry, data.carryKey)
        decodeKB(KB.LaggerCarry, data.laggerCarryKey)
        decodeKB(KB.InstaReset, data.instaResetKey)
        removeDuplicateLoadedKeybinds()

        if data.mobileButtonPositions then savedButtonPositions = data.mobileButtonPositions end
        if data.mobilePanelPos then savedMobilePanelPos = data.mobilePanelPos end
        if data.tpBatFloatingPos then tpBatFloatingPos = data.tpBatFloatingPos end
        if data.batBypassFloatingPos then batBypassFloatingPos = data.batBypassFloatingPos end
        if data.instaResetFloatingPos then instaResetFloatingPos = data.instaResetFloatingPos end
        if type(data.miniBtnPos) == "table" then
            miniBtnPos = data.miniBtnPos
        else
            miniBtnPos = nil
        end
        if data.progressBarPos then savedProgressBarPos = data.progressBarPos end

        dropMode = data.dropMode or 2
        stretchAmount = _clamp(_floor((tonumber(data.stretchAmount) or 0) + 0.5), 0, 60)
        stretchEnabled = stretchAmount > 0
        if stretchStepperSet then stretchStepperSet(stretchAmount) end
        fovValue = _clamp(_floor((tonumber(data.fovValue) or 70) + 0.5), 20, 120)
        fovEnabled = (data.fovEnabled == true) or (fovValue ~= 70)
        if fovStepperSet then fovStepperSet(fovValue) end
        if fovEnabled then enableCustomFov() else disableCustomFov() end
        stretchFOV = data.stretchFOV or 120
        BAT_AIMBOT_SPEED = data.batAimbotSpeed or BAT_AIMBOT_SPEED
        BAT_BYPASS_SPEED = data.batBypassSpeed or BAT_BYPASS_SPEED
        BatBypass.speed = BAT_BYPASS_SPEED

        backgroundIndex = _clamp(tonumber(data.backgroundIndex) or 1, 1, #backgroundImages)
        backgroundImageTransparency = data.backgroundImageTransparency or 0
        floatingButtonScale = data.floatingButtonScale or 0.65
        mobileButtonsHidden = data.hideMobileButtons == true
        setMobileButtonsHidden(mobileButtonsHidden)
        if hideMobileBtnsSetVisual then hideMobileBtnsSetVisual(mobileButtonsHidden) end

        if updateDropModeUI then updateDropModeUI(dropMode) end
        refreshSpeedModeLabel()
        _lastSavedJSON = HS:JSONEncode(buildConfigTable())
        _isLoading = false
        return true
    end

    function resetFloatingPositions()
        savedButtonPositions = {}
        savedProgressBarPos, savedMobilePanelPos, tpBatFloatingPos, batBypassFloatingPos, instaResetFloatingPos, miniBtnPos = nil, nil, nil, nil, nil, nil
        if pbFrame then
            pbFrame.AnchorPoint = Vector2.new(0.5, 0.5)
            pbFrame.Position = UDim2.new(0.4524, 0, 0.9332, 0)
        end
        applyStealBarScale()
        applyFloatingButtonScale()
        task.defer(applyButtonType)
        if applyMiniBtnLayout then pcall(applyMiniBtnLayout) end
        pcall(saveAllSettings)
    end

    local function syncTextFieldsAndUI()
        if normalBox then normalBox.Text = tostring(NS) end
        if carryBox then carryBox.Text = tostring(CS) end
        if radStepperSet then radStepperSet(CONFIG.STEAL_RANGE) end
        if laggerBox then laggerBox.Text = tostring(LAGGER_SPEED) end
        if lagger2Box then lagger2Box.Text = tostring(LAGGER_CARRY_SPEED) end
        if batSpeedBox then batSpeedBox.Text = tostring(BAT_AIMBOT_SPEED) end
        if batBypassBox then batBypassBox.Text = tostring(BAT_BYPASS_SPEED) end
        if uiScaleStepperSet then uiScaleStepperSet(uiScaleValue) end
        if floatScaleStepperSet then floatScaleStepperSet(floatingButtonScale) end
        if stealBarStepperSet then stealBarStepperSet(stealBarScale) end
        if updateDropModeUI then updateDropModeUI(dropMode) end
        if bodyLockRangeStepperSet then bodyLockRangeStepperSet(bodyLockRange) end
        refreshKeybindButtonLabels()
    end

    function resetToFactoryDefaults()
        _isResetting = true
        local ok, err = pcall(function()
            stopAllBackgroundTasks()
            NS, CS, LAGGER_SPEED, LAGGER_CARRY_SPEED, CONFIG.STEAL_RANGE = 60, 29, 40, 24, 61
            Steal.StealRadius = 61
            speedMode, laggerToggled, laggerCarryToggled = false, false, false
            antiRagdollMode, antiDieEnabled, antiFlingEnabled, infiniteJumpEnabled = "off", false, false, false
            InfiniteJump.stop(); InfiniteJump.setMode("hold")
            medusaCounterEnabled, batCounterEnabled, autoBatEnabled, autoLeftEnabled, autoRightEnabled = false, false, false, false, false
            antiLagEnabled, NINEShowE01Warning, NINEE01StartedAt = false, false, nil
            if NINEE01Gui then NINEE01Gui.Enabled = false end
            uiLocked, CONFIG.AUTO_STEAL_ENABLED, BAT_AIMBOT_SPEED, BAT_BYPASS_SPEED, dropMode = false, false, 58, 60, 2
            BatBypass.speed = 60
            batBypassMode = "V1"
            BatBypass.mode = "V1"
            stretchEnabled, stretchAmount, stretchFOV, fovValue = false, 0, 120, 70
            disableStretch()
            disableCustomFov()
            if stretchStepperSet then stretchStepperSet(0) end
            if fovStepperSet then fovStepperSet(70) end
            uiScaleValue, stealBarScale = 68, 0.45
            if mainUIScale then mainUIScale.Scale = 0.68 end
            applyStealBarScale()
            espEnabled, espBoxEnabled, espTrackerEnabled, ragdollCountdownEnabled, antiTpEspEnabled = false, false, false, true, false
            bodyLockEnabled, bodyLockRange = false, 20
            if bodyLockRangeStepperSet then pcall(bodyLockRangeStepperSet, 20) end
            autoBatBypassEnabled, autoCarrySpeedEnabled, autoCarrySoftEnabled = false, false, false
            backgroundIndex, backgroundImageTransparency, floatingButtonScale, mobileButtonsHidden = 1, 0, 0.65, false
            miniBtnPos = nil
            if applyMiniBtnLayout then pcall(applyMiniBtnLayout) end
            applyFloatingButtonScale(); setMobileButtonsHidden(false)
            TPBAT_CFG.cameraLock = false
            if tpBatCamLockSetVisual then pcall(tpBatCamLockSetVisual, false) end
            if setInfiniteJumpModeVisual then pcall(setInfiniteJumpModeVisual, InfiniteJump.mode) end

            autoTpDownEnabled, tpHeightValue = false, 17
            if setAutoTpDownVisual then pcall(setAutoTpDownVisual, false) end
            if tpHeightStepperSet then pcall(tpHeightStepperSet, 17) end
            if type(_G.__NINE_ULTRA_STOP) == "function" then pcall(_G.__NINE_ULTRA_STOP) end
            if type(_G.__NINE_ULTRA_SET_VISUAL) == "function" then pcall(_G.__NINE_ULTRA_SET_VISUAL, false) end
            setBaseXRay(false)
            setBrainrotXRay(false)

            currentAnimPack = "OFF"
            if applyAnimPackGlobal then pcall(applyAnimPackGlobal, "OFF") end

            local bgImg = main and main:FindFirstChild("BackgroundImage")
            if bgImg then bgImg.Image, bgImg.BackgroundTransparency, bgImg.ImageTransparency = "rbxassetid://" .. backgroundImages[1], 1, 0 end

            skyTheme = "Off"; pcall(applyCustomSky, "Off")
            if skySelectorLabel then skySelectorLabel.Text = "Off" end
            if NINEDisplaySkin and NINEDisplaySkin.setSkin then
                pcall(NINEDisplaySkin.setSkin, "Off", false)
            end
            _G.__NINESavedDisplaySkin = "Off"
            if _G.NINEDisplaySkinSelectorRefresh then pcall(_G.NINEDisplaySkinSelectorRefresh, "Off") end

            currentColorTheme = "Gris"
            selectedColor = Color3.fromRGB(254, 254, 254)
            if _G.NINERefreshBgPicker then pcall(_G.NINERefreshBgPicker) end
            for _, entry in pairs(KB) do entry.kb, entry.gp = nil, nil end

            if isfile and isfile(CONFIG_FILE) then pcall(delfile, CONFIG_FILE) end
            _menuHomePos = nil
            resetFloatingPositions()
            syncTextFieldsAndUI()

            for _, setter in ipairs({
                autoBatSetVisual, autoLeftSetVisual, autoRightSetVisual, setBatCounterVisual, setMedusaVisual,
                setAntiLagVisual, setLockUIVisual, setInstaGrab, batDesyncTpSetVisual, setESPVIsual,
                setESPBoxVisual, setESPTrackerVisual, setAntiTpEspVisual, autoBatBypassSetVisual, setAntiDieVisual,
                setAntiFlingVisual, setAntiRagdollVisual, setInfiniteJumpVisual, setAutoCarrySpeedVisual,
                setAutoCarrySoftVisual, bodyLockSetVisual, setBaseXRayVisual, setBrainrotXRayVisual,
                NINEShowE01WarningSetVisual, hideMobileBtnsSetVisual,
                mobSetAutoBat, mobSetAutoLeft, mobSetAutoRight, mobSetDropBR, mobSetTpDown, mobSetCarry, mobSetLagger1, mobSetLagger2,
            }) do
                if setter then pcall(setter, false) end
            end
            if setRagdollCountdownVisual then setRagdollCountdownVisual(true) end
            if updateAntiRagdollModeUI then updateAntiRagdollModeUI("off") end
            if updateBatBypassModeUI then updateBatBypassModeUI("V1") end
            if tpBatFloatingButton then paintFloatingBtn(tpBatFloatingButton:FindFirstChild("Frame"), false) end
            if batBypassFloatingButton then paintFloatingBtn(batBypassFloatingButton:FindFirstChild("Frame"), false) end
            updateAllUIThemeColors(selectedColor)
            updateProgressBarVisibility()
            refreshSpeedModeLabel()
            _lastSavedJSON = nil
            saveAllSettings()
        end)
        _isResetting = false
        if not ok then warn("[resetToFactoryDefaults]", err) end
        return ok
    end

-- ============================================================================
-- NINE MUSIC COMPACT UI (ABRE DESDE "Music Open")
-- ============================================================================
local function createNINESpatialMusicPlayer(onVisChange)
    local _env = (type(getgenv) == "function" and getgenv()) or _G
    _env.NINEMusic = true
    pcall(function() math.randomseed(os.time() + math.floor((os.clock() % 1) * 10000)) end)

    local fn = cloneref or function(arg) return arg end
    local HttpService = fn(game:GetService("HttpService"))
    local LocalCoreGui = fn(game:GetService("CoreGui"))
    local LocalPlayers = fn(game:GetService("Players"))
    local LocalSoundService = fn(game:GetService("SoundService"))
    local LocalWorkspace = fn(game:GetService("Workspace"))
    local LocalUIS = fn(game:GetService("UserInputService"))
    local LocalPlayer = LocalPlayers.LocalPlayer
    local cam = LocalWorkspace.CurrentCamera

    local requestAsync = request or http_request or syn_request or (syn and syn.request) or (http and http.request) or (fluxus and fluxus.request) or (getgenv and getgenv().request) or (http and http.request_async)

    local hasFileAPIs = true
    for _, fname in ipairs({ "writefile", "readfile", "isfile", "delfile", "listfiles", "makefolder", "isfolder", "getcustomasset" }) do
        if type(_G[fname] or _env[fname]) ~= "function" then
            hasFileAPIs = false
            break
        end
    end

    if hasFileAPIs then
        for _, dir in ipairs({
            "NINEMusic",
            "NINEMusic/Musics",
            "NINEMusic/Local Audios",
            "NINEMusic/Internal",
            "NINEMusic/Internal/Cache",
        }) do
            pcall(function()
                if not isfolder(dir) then makefolder(dir) end
            end)
        end
        pcall(function()
            if not isfile("NINEMusic/Internal/Data.json") then
                writefile("NINEMusic/Internal/Data.json", '[{"Favorites":[]}]')
            end
        end)
    end

    local currentTheme = (type(getThemeColor) == "function" and getThemeColor()) or Color3.fromRGB(228, 231, 239)
    local WHITE_COL = Color3.new(1, 1, 1)

    local function Corner(parent, radius)
        local c = parent:FindFirstChildOfClass("UICorner") or Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, radius)
        c.Parent = parent
        return c
    end

    local function Stroke(parent, color, thickness, transparency)
        local s = parent:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke")
        s.Color = color
        s.Thickness = thickness or 1
        s.Transparency = transparency ~= nil and transparency or 0.35
        s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        s.Parent = parent
        return s
    end

    local function applyGrad(obj, c0, c1, cMid, midPos, rot)
        local g = obj:FindFirstChildOfClass("UIGradient") or Instance.new("UIGradient")
        g.Rotation = rot ~= nil and rot or 90
        if cMid then
            g.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, c0),
                ColorSequenceKeypoint.new(midPos or 0.35, cMid),
                ColorSequenceKeypoint.new(1, c1),
            })
        else
            g.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, c0),
                ColorSequenceKeypoint.new(1, c1),
            })
        end
        g.Parent = obj
        return g
    end

    local function applyActivePillGrad(obj, col)
        local accent = (col or currentTheme):Lerp(WHITE_COL, 0.12)
        return applyGrad(obj, WHITE_COL, accent, nil, nil, 90)
    end

    local function setBtnLabel(btn, txt, col, font, sz)
        if btn:IsA("TextButton") then btn.Text = "" end
        local l = btn:FindFirstChild("BtnLabel")
        if not l then
            l = Instance.new("TextLabel", btn)
            l.Name = "BtnLabel"
            l.Size = UDim2.fromScale(1, 1)
            l.BackgroundTransparency = 1
            l.ZIndex = (btn.ZIndex or 1) + 1
        end
        l.Text = txt
        l.TextColor3 = col or Color3.fromRGB(245, 248, 255)
        l.Font = font or Enum.Font.GothamBold
        l.TextSize = sz or 12
        l.Visible = true
        return l
    end

    local cachedAssets = {}
    local function cacheIcon(url, cacheName, imgLbl, hideLbl, onReady)
        if cachedAssets[cacheName] then
            if imgLbl and imgLbl.Parent then
                imgLbl.Image = cachedAssets[cacheName]
                imgLbl.Visible = true
                if hideLbl then
                    if hideLbl:IsA("TextButton") then hideLbl.Text = "" elseif hideLbl:IsA("TextLabel") then hideLbl.Visible = false end
                end
            end
            if onReady then pcall(onReady, cachedAssets[cacheName]) end
            return
        end
        if not hasFileAPIs then return end
        task.spawn(function()
            local p = "NINEMusic/Internal/Cache/" .. cacheName
            pcall(function()
                if not isfile(p) then
                    local okH, bin = pcall(function() return game:HttpGet(url) end)
                    if (not okH or type(bin) ~= "string" or #bin < 80) and requestAsync then
                        local okR, res = pcall(function() return requestAsync({ Url = url, Method = "GET" }) end)
                        bin = okR and type(res) == "table" and (res.Body or res.body) or nil
                    end
                    if type(bin) == "string" and #bin >= 80 then
                        local b1, b2, b3 = string.byte(bin, 1, 3)
                        if b1 == 137 and b2 == 80 and b3 == 78 then writefile(p, bin) end
                    end
                end
                if isfile(p) then
                    local okA, asset = pcall(getcustomasset, p)
                    if okA and type(asset) == "string" and asset ~= "" then
                        cachedAssets[cacheName] = asset
                        if imgLbl and imgLbl.Parent then
                            imgLbl.Image = asset
                            imgLbl.Visible = true
                            if hideLbl then
                                if hideLbl:IsA("TextButton") then hideLbl.Text = "" elseif hideLbl:IsA("TextLabel") then hideLbl.Visible = false end
                            end
                        end
                        if onReady then pcall(onReady, asset) end
                    end
                end
            end)
        end)
    end

    -- Vector Pause bars + crisp Play triangle icon (matches preview 100%, larger and never tofu)
    local function setPlayPauseVisual(parentObj, isPlaying, color, iconPx, fallbackSize)
        local szPx = iconPx or 15
        local lbl = setBtnLabel(parentObj, "▶", color, Enum.Font.GothamBold, fallbackSize or 15)
        lbl.Position = UDim2.new(0, 1, 0, 0)

        local playImg = parentObj:FindFirstChild("PlayIcon")
        if not playImg then
            playImg = Instance.new("ImageLabel", parentObj)
            playImg.Name = "PlayIcon"
            playImg.AnchorPoint = Vector2.new(0.5, 0.5)
            playImg.Position = UDim2.new(0.5, 1, 0.5, 0)
            playImg.Size = UDim2.new(0, szPx, 0, szPx)
            playImg.BackgroundTransparency = 1
            playImg.ScaleType = Enum.ScaleType.Fit
            playImg.ZIndex = (parentObj.ZIndex or 1) + 2
            playImg.Visible = false
        end
        playImg.Size = UDim2.new(0, szPx, 0, szPx)
        playImg.ImageColor3 = color

        local pBars = parentObj:FindFirstChild("PauseBars")
        if not pBars then
            pBars = Instance.new("Frame", parentObj)
            pBars.Name = "PauseBars"
            pBars.AnchorPoint = Vector2.new(0.5, 0.5)
            pBars.Position = UDim2.fromScale(0.5, 0.5)
            pBars.Size = UDim2.new(0, math.floor(szPx * 0.8), 0, math.floor(szPx * 0.88))
            pBars.BackgroundTransparency = 1
            pBars.ZIndex = (parentObj.ZIndex or 1) + 2
            local b1 = Instance.new("Frame", pBars)
            b1.Name = "B1"
            b1.Position = UDim2.new(0, 1, 0, 0)
            b1.Size = UDim2.new(0, 4, 1, 0)
            b1.BorderSizePixel = 0
            Corner(b1, 1)
            local b2 = Instance.new("Frame", pBars)
            b2.Name = "B2"
            b2.Position = UDim2.new(1, -5, 0, 0)
            b2.Size = UDim2.new(0, 4, 1, 0)
            b2.BorderSizePixel = 0
            Corner(b2, 1)
        end
        local b1 = pBars:FindFirstChild("B1")
        local b2 = pBars:FindFirstChild("B2")
        if b1 then b1.BackgroundColor3 = color end
        if b2 then b2.BackgroundColor3 = color end

        if isPlaying then
            pBars.Visible = true
            playImg.Visible = false
            lbl.Visible = false
        else
            pBars.Visible = false
            if cachedAssets["ico_play_compact.png"] then
                playImg.Image = cachedAssets["ico_play_compact.png"]
                playImg.Visible = true
                lbl.Visible = false
            else
                playImg.Visible = false
                lbl.Visible = true
                cacheIcon("https://img.icons8.com/ios-filled/64/ffffff/play--v1.png", "ico_play_compact.png", playImg, lbl, function()
                    if pBars and pBars.Parent and not pBars.Visible then
                        playImg.Visible = true
                        lbl.Visible = false
                    end
                end)
            end
        end
    end

    local function applyShimmer(strokeObj, col)
        local g = strokeObj:FindFirstChildOfClass("UIGradient") or Instance.new("UIGradient")
        local c = col or currentTheme
        local hi = c:Lerp(WHITE_COL, 0.85)
        g.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, c),
            ColorSequenceKeypoint.new(0.42, hi),
            ColorSequenceKeypoint.new(0.5, WHITE_COL),
            ColorSequenceKeypoint.new(0.58, hi),
            ColorSequenceKeypoint.new(1, c),
        })
        g.Rotation = 35
        g.Parent = strokeObj
        if not strokeObj:GetAttribute("NINEShimmerRun") then
            strokeObj:SetAttribute("NINEShimmerRun", true)
            task.spawn(function()
                local t = 0
                while g and g.Parent do
                    local host = strokeObj.Parent
                    if host and host:IsA("GuiObject") and not host.Visible then
                        task.wait(0.25)
                    else
                        t += 0.025
                        g.Offset = Vector2.new(math.sin(t * 0.8) * 0.45, 0)
                        task.wait(0.04)
                    end
                end
            end)
        end
        return g
    end

    local function fmtSec(s)
        s = math.max(0, math.floor(tonumber(s) or 0))
        return string.format("%d:%02d", math.floor(s / 60), s % 60)
    end

    local function Draggable(obj)
        local dragging, dragInput, dragKind, startPos, startObjPos = false, nil, nil, nil, nil
        local function stopDrag()
            dragging = false
            dragInput = nil
            dragKind = nil
        end
        obj.InputBegan:Connect(function(input)
            if dragging then return end
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                dragInput = input
                dragKind = input.UserInputType
                startPos = input.Position
                startObjPos = obj.Position
                local conn
                conn = input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End then
                        stopDrag()
                        if conn then conn:Disconnect() end
                    end
                end)
            end
        end)
        local cChanged, cEnded
        cChanged = LocalUIS.InputChanged:Connect(function(input)
            if not obj or not obj.Parent then stopDrag(); safeDisconnect(cChanged); safeDisconnect(cEnded); return end
            if not dragging then return end
            local isMatch = false
            if dragKind == Enum.UserInputType.MouseButton1 then
                isMatch = (input.UserInputType == Enum.UserInputType.MouseMovement)
            elseif dragKind == Enum.UserInputType.Touch then
                isMatch = (input == dragInput)
            end
            if not isMatch then return end
            local delta = input.Position - startPos
            local sg = obj:FindFirstAncestorWhichIsA("ScreenGui")
            local vs = (sg and sg.AbsoluteSize.X > 0) and sg.AbsoluteSize or (cam and cam.ViewportSize) or Vector2.new(1280, 720)
            local as = obj.AbsoluteSize
            local ap = obj.AnchorPoint
            local nx = math.clamp(
                startObjPos.X.Offset + delta.X,
                -startObjPos.X.Scale * vs.X + ap.X * as.X + 6,
                (1 - startObjPos.X.Scale) * vs.X - (1 - ap.X) * as.X - 6
            )
            local ny = math.clamp(
                startObjPos.Y.Offset + delta.Y,
                -startObjPos.Y.Scale * vs.Y + ap.Y * as.Y + 6,
                (1 - startObjPos.Y.Scale) * vs.Y - (1 - ap.Y) * as.Y - 6
            )
            obj.Position = UDim2.new(startObjPos.X.Scale, nx, startObjPos.Y.Scale, ny)
        end)
        cEnded = LocalUIS.InputEnded:Connect(function(input)
            if not obj or not obj.Parent then stopDrag(); safeDisconnect(cChanged); safeDisconnect(cEnded); return end
            if not dragging then return end
            if (dragKind == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseButton1)
                or (dragKind == Enum.UserInputType.Touch and input == dragInput) then
                stopDrag()
            end
        end)
    end

    local API_BASE = "https://ymp-api.ddns.net"
    local META_FILE = "NINEMusic/Internal/TrackMeta.json"
    local TrackMetaCache = {}
    local favoritesList = {}
    if hasFileAPIs then
        pcall(function()
            local d = HttpService:JSONDecode(readfile("NINEMusic/Internal/Data.json"))
            if type(d) == "table" and d[1] and type(d[1].Favorites) == "table" then
                favoritesList = d[1].Favorites
            end
        end)
        pcall(function()
            if isfile(META_FILE) then
                local decoded = HttpService:JSONDecode(readfile(META_FILE))
                if type(decoded) == "table" then TrackMetaCache = decoded end
            end
        end)
    end

    local function SaveFavorites()
        if not hasFileAPIs then return end
        local snap = {}
        for i, v in ipairs(favoritesList) do snap[i] = v end
        task.spawn(function()
            pcall(function()
                local d = { { Favorites = snap } }
                if isfile("NINEMusic/Internal/Data.json") then
                    local ok, dec = pcall(function() return HttpService:JSONDecode(readfile("NINEMusic/Internal/Data.json")) end)
                    if ok and type(dec) == "table" and dec[1] then
                        d = dec
                        d[1].Favorites = snap
                    end
                end
                writefile("NINEMusic/Internal/Data.json", HttpService:JSONEncode(d))
            end)
        end)
    end

    local function SaveTrackMeta(id, name, author, dur, isRobloxId)
        if not hasFileAPIs then return end
        id = tostring(id or "")
        if id == "" then return end
        local ex = TrackMetaCache[id] or {}
        if name and name ~= "" and name ~= id then ex.name = tostring(name) end
        if author and author ~= "" then ex.author = tostring(author) end
        if dur and dur ~= "" then ex.dur = tostring(dur) end
        if isRobloxId ~= nil then ex.isRobloxId = isRobloxId == true end
        TrackMetaCache[id] = ex
        local encoded = HttpService:JSONEncode(TrackMetaCache)
        task.spawn(function()
            pcall(function() writefile(META_FILE, encoded) end)
        end)
    end

    local function IsFavorite(id)
        id = tostring(id or "")
        for _, v in ipairs(favoritesList) do
            if tostring(v) == id then return true end
        end
        return false
    end

    local function FindLocalMP3(id)
        if not hasFileAPIs then return nil end
        id = tostring(id or "")
        if id == "" then return nil end
        local p1 = "NINEMusic/Musics/" .. id .. ".mp3"
        if isfile(p1) then return p1 end
        local p2 = "NINEMusic/Local Audios/" .. id .. ".mp3"
        if isfile(p2) then return p2 end
        return nil
    end

    local function BuildSavedItems()
        local items = {}
        local seen = {}
        if not hasFileAPIs then return items end
        for _, folder in ipairs({ "NINEMusic/Musics", "NINEMusic/Local Audios" }) do
            pcall(function()
                if not isfolder(folder) then return end
                for _, fp in ipairs(listfiles(folder)) do
                    local norm = tostring(fp):gsub("\\", "/")
                    local base = norm:match("([^/]+)$") or norm
                    local id = base:match("^(.+)%.mp3$")
                    if id and id ~= "" and not seen[id] then
                        seen[id] = true
                        local meta = TrackMetaCache[id] or {}
                        table.insert(items, {
                            id = id,
                            name = (meta.name and meta.name ~= "") and meta.name or id,
                            author = (meta.author and meta.author ~= "") and meta.author or "MP3 Guardado",
                            dur = meta.dur or "",
                            isRobloxId = false,
                            path = norm,
                        })
                    end
                end
            end)
        end
        return items
    end

    for _, ch in ipairs(LocalSoundService:GetChildren()) do
        if ch:IsA("Sound") and ch.Name == "NINECompactMusicSound" then
            pcall(function() ch:Stop(); ch:Destroy() end)
        end
    end
    local musicSound = Instance.new("Sound")
    musicSound.Name = "NINECompactMusicSound"
    musicSound.Volume = 0.68
    musicSound.Looped = false
    musicSound.Parent = LocalSoundService

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "NINESpatialMusicUI"
    screenGui.ResetOnSpawn = false
    screenGui.IgnoreGuiInset = true
    screenGui.DisplayOrder = 50
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(screenGui) end end)
    if not pcall(function() screenGui.Parent = LocalCoreGui end) then
        screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    end

    -- Main Compact NovaCard Frame (368 x 456)
    local frame = Instance.new("Frame")
    frame.Name = "NINEMusicCompact"
    frame.AnchorPoint = Vector2.new(0.5, 0.5)
    frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    frame.Size = UDim2.new(0, 368, 0, 456)
    frame.BackgroundColor3 = WHITE_COL
    frame.BackgroundTransparency = 0.02
    frame.BorderSizePixel = 0
    frame.Active = true
    frame.ClipsDescendants = true
    frame.Parent = screenGui
    Corner(frame, 15)
    applyGrad(frame, Color3.fromRGB(34, 37, 46), Color3.fromRGB(7, 8, 11), Color3.fromRGB(15, 17, 22), 0.28, 90)
    local frameStroke = Stroke(frame, currentTheme:Lerp(WHITE_COL, 0.3), 1.45, 0.08)
    applyShimmer(frameStroke, currentTheme)
    Draggable(frame)

    local uiScale = Instance.new("UIScale", frame)
    local function updateScale()
        -- Match the main menu scale so the music panel grows/shrinks with it.
        if mainUIScale and mainUIScale.Parent then
            uiScale.Scale = math.clamp(mainUIScale.Scale, 0.62, 1)
            return
        end
        if not cam then return end
        local vs = cam.ViewportSize
        local sx = (vs.X - 24) / 368
        local sy = (vs.Y - 24) / 456
        uiScale.Scale = math.clamp(math.min(sx, sy, 1), 0.62, 1)
    end
    if cam then cam:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale) end
    if mainUIScale then
        mainUIScale:GetPropertyChangedSignal("Scale"):Connect(updateScale)
    end
    updateScale()

    -- Header (48px)
    local header = Instance.new("Frame", frame)
    header.Size = UDim2.new(1, 0, 0, 48)
    header.BackgroundColor3 = WHITE_COL
    header.BackgroundTransparency = 0.94
    header.BorderSizePixel = 0
    local hGloss = applyGrad(header, WHITE_COL, Color3.fromRGB(12, 14, 18), nil, nil, 90)
    hGloss.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.3),
        NumberSequenceKeypoint.new(1, 1),
    })

    local iconBadge = Instance.new("Frame", header)
    iconBadge.Position = UDim2.new(0, 14, 0.5, -12)
    iconBadge.Size = UDim2.new(0, 24, 0, 24)
    iconBadge.BackgroundColor3 = WHITE_COL
    iconBadge.BorderSizePixel = 0
    Corner(iconBadge, 7)
    local iconBadgeGrad = applyGrad(iconBadge, currentTheme:Lerp(Color3.fromRGB(36, 40, 50), 0.62), Color3.fromRGB(12, 13, 18), nil, nil, 90)
    Stroke(iconBadge, WHITE_COL, 1, 0.78)
    local iconGlyph = Instance.new("TextLabel", iconBadge)
    iconGlyph.Size = UDim2.fromScale(1, 1)
    iconGlyph.BackgroundTransparency = 1
    iconGlyph.Text = "♫"
    iconGlyph.TextColor3 = Color3.fromRGB(248, 249, 252)
    iconGlyph.Font = Enum.Font.GothamBold
    iconGlyph.TextSize = 13

    local headerTitle = Instance.new("TextLabel", header)
    headerTitle.Position = UDim2.new(0, 46, 0, 0)
    headerTitle.Size = UDim2.new(0, 112, 1, 0)
    headerTitle.BackgroundTransparency = 1
    headerTitle.Text = "NINE MUSIC"
    headerTitle.TextColor3 = Color3.fromRGB(248, 249, 252)
    headerTitle.Font = Enum.Font.GothamBlack
    headerTitle.TextSize = 11
    headerTitle.TextXAlignment = Enum.TextXAlignment.Left

    local liveBadge = Instance.new("TextLabel", header)
    liveBadge.Position = UDim2.new(0, 164, 0.5, -9)
    liveBadge.Size = UDim2.new(0, 38, 0, 18)
    liveBadge.BackgroundColor3 = currentTheme
    liveBadge.BackgroundTransparency = 0.84
    liveBadge.Text = "LIVE"
    liveBadge.TextColor3 = currentTheme:Lerp(WHITE_COL, 0.35)
    liveBadge.Font = Enum.Font.GothamBold
    liveBadge.TextSize = 9
    liveBadge.Visible = false
    Corner(liveBadge, 5)
    local liveStroke = Stroke(liveBadge, currentTheme, 1, 0.45)

    local closeBtn = Instance.new("TextButton", header)
    closeBtn.Position = UDim2.new(1, -42, 0.5, -14)
    closeBtn.Size = UDim2.new(0, 28, 0, 28)
    closeBtn.BackgroundColor3 = WHITE_COL
    closeBtn.AutoButtonColor = false
    Corner(closeBtn, 8)
    applyGrad(closeBtn, Color3.fromRGB(54, 58, 70), Color3.fromRGB(16, 18, 24), nil, nil, 90)
    Stroke(closeBtn, WHITE_COL, 1, 0.72)
    setBtnLabel(closeBtn, "×", Color3.fromRGB(246, 248, 255), Enum.Font.GothamBold, 17)

    local div = Instance.new("Frame", frame)
    div.Position = UDim2.new(0, 0, 0, 48)
    div.Size = UDim2.new(1, 0, 0, 1)
    div.BackgroundColor3 = WHITE_COL
    div.BackgroundTransparency = 0.88
    div.BorderSizePixel = 0

    -- Search input box (36px)
    local searchWrap = Instance.new("Frame", frame)
    searchWrap.Position = UDim2.new(0, 14, 0, 60)
    searchWrap.Size = UDim2.new(1, -28, 0, 36)
    searchWrap.BackgroundColor3 = WHITE_COL
    searchWrap.BorderSizePixel = 0
    Corner(searchWrap, 11)
    applyGrad(searchWrap, Color3.fromRGB(22, 24, 31), Color3.fromRGB(10, 11, 15), nil, nil, 90)
    Stroke(searchWrap, WHITE_COL, 1, 0.82)

    local searchBox = Instance.new("TextBox", searchWrap)
    searchBox.Position = UDim2.new(0, 12, 0, 0)
    searchBox.Size = UDim2.new(1, -44, 1, 0)
    searchBox.BackgroundTransparency = 1
    searchBox.Text = ""
    searchBox.PlaceholderText = "Canción, enlace o ID..."
    searchBox.PlaceholderColor3 = Color3.fromRGB(145, 150, 162)
    searchBox.TextColor3 = Color3.fromRGB(246, 248, 252)
    searchBox.Font = Enum.Font.GothamMedium
    searchBox.TextSize = 12
    searchBox.TextXAlignment = Enum.TextXAlignment.Center
    searchBox.ClearTextOnFocus = false

    local searchBtn = Instance.new("TextButton", searchWrap)
    searchBtn.Position = UDim2.new(1, -32, 0.5, -13)
    searchBtn.Size = UDim2.new(0, 26, 0, 26)
    searchBtn.BackgroundTransparency = 1
    searchBtn.Text = "Ir"
    searchBtn.TextColor3 = Color3.fromRGB(224, 228, 236)
    searchBtn.Font = Enum.Font.GothamBold
    searchBtn.TextSize = 10
    local searchIco = Instance.new("ImageLabel", searchBtn)
    searchIco.AnchorPoint = Vector2.new(0.5, 0.5)
    searchIco.Position = UDim2.fromScale(0.5, 0.5)
    searchIco.Size = UDim2.new(0, 15, 0, 15)
    searchIco.BackgroundTransparency = 1
    searchIco.ScaleType = Enum.ScaleType.Fit
    searchIco.ImageColor3 = Color3.fromRGB(224, 228, 236)
    cacheIcon("https://img.icons8.com/ios-filled/96/ffffff/search.png", "ico_search_compact.png", searchIco, searchBtn)

    -- 3 Glossy Tabs (BUSCAR | ♥ LIKES N | ↓ MP3 N)
    local tabRow = Instance.new("Frame", frame)
    tabRow.Position = UDim2.new(0, 14, 0, 104)
    tabRow.Size = UDim2.new(1, -28, 0, 32)
    tabRow.BackgroundTransparency = 1

    local tabBuscar = Instance.new("TextButton", tabRow)
    tabBuscar.Position = UDim2.new(0, 0, 0, 0)
    tabBuscar.Size = UDim2.new(0.32, -3, 1, 0)
    tabBuscar.BackgroundColor3 = WHITE_COL
    tabBuscar.AutoButtonColor = false
    Corner(tabBuscar, 10)
    local tabBuscarStroke = Stroke(tabBuscar, WHITE_COL, 1, 0.25)
    applyActivePillGrad(tabBuscar, currentTheme)
    local tabBuscarLbl = setBtnLabel(tabBuscar, "BUSCAR", Color3.fromRGB(9, 10, 13), Enum.Font.GothamBlack, 10)

    local tabLikes = Instance.new("TextButton", tabRow)
    tabLikes.Position = UDim2.new(0.32, 3, 0, 0)
    tabLikes.Size = UDim2.new(0.32, -3, 1, 0)
    tabLikes.BackgroundColor3 = WHITE_COL
    tabLikes.AutoButtonColor = false
    Corner(tabLikes, 10)
    local tabLikesStroke = Stroke(tabLikes, WHITE_COL, 1, 0.82)
    applyGrad(tabLikes, Color3.fromRGB(34, 38, 48), Color3.fromRGB(12, 13, 18), nil, nil, 90)
    local tabLikesLbl = setBtnLabel(tabLikes, "♥ LIKES  0", Color3.fromRGB(235, 240, 248), Enum.Font.GothamBlack, 10)

    local tabSaved = Instance.new("TextButton", tabRow)
    tabSaved.Position = UDim2.new(0.64, 6, 0, 0)
    tabSaved.Size = UDim2.new(0.36, -6, 1, 0)
    tabSaved.BackgroundColor3 = WHITE_COL
    tabSaved.AutoButtonColor = false
    Corner(tabSaved, 10)
    local tabSavedStroke = Stroke(tabSaved, WHITE_COL, 1, 0.82)
    applyGrad(tabSaved, Color3.fromRGB(34, 38, 48), Color3.fromRGB(12, 13, 18), nil, nil, 90)
    local tabSavedLbl = setBtnLabel(tabSaved, "↓ MP3  0", Color3.fromRGB(235, 240, 248), Enum.Font.GothamBlack, 10)

    -- Track List Scroll
    local listScroll = Instance.new("ScrollingFrame", frame)
    listScroll.Position = UDim2.new(0, 14, 0, 144)
    listScroll.Size = UDim2.new(1, -28, 1, -276)
    listScroll.BackgroundTransparency = 1
    listScroll.BorderSizePixel = 0
    listScroll.ScrollBarThickness = 4
    listScroll.ScrollBarImageColor3 = Color3.fromRGB(155, 160, 172)
    listScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    listScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    listScroll.ScrollingDirection = Enum.ScrollingDirection.Y

    local listLayout = Instance.new("UIListLayout", listScroll)
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    listLayout.Padding = UDim.new(0, 7)

    local emptyLbl = Instance.new("TextLabel", listScroll)
    emptyLbl.LayoutOrder = 0
    emptyLbl.Size = UDim2.new(1, 0, 0, 48)
    emptyLbl.BackgroundTransparency = 1
    emptyLbl.Text = "Cargando canciones..."
    emptyLbl.TextColor3 = Color3.fromRGB(150, 155, 166)
    emptyLbl.Font = Enum.Font.GothamMedium
    emptyLbl.TextSize = 12
    emptyLbl.TextWrapped = true
    emptyLbl.Visible = false

    local loadMoreBtn = Instance.new("TextButton", listScroll)
    loadMoreBtn.LayoutOrder = 999999
    loadMoreBtn.Size = UDim2.new(1, -6, 0, 32)
    loadMoreBtn.BackgroundColor3 = WHITE_COL
    loadMoreBtn.AutoButtonColor = false
    loadMoreBtn.Visible = false
    Corner(loadMoreBtn, 9)
    applyGrad(loadMoreBtn, Color3.fromRGB(32, 36, 46), Color3.fromRGB(12, 13, 18), nil, nil, 90)
    Stroke(loadMoreBtn, WHITE_COL, 1, 0.80)
    local loadMoreLbl = setBtnLabel(loadMoreBtn, "Cargar más canciones ↓", Color3.fromRGB(220, 226, 238), Enum.Font.GothamBold, 11)

    -- Bottom Glossy Player Card (height = 112)
    local playerCard = Instance.new("Frame", frame)
    playerCard.Position = UDim2.new(0, 14, 1, -124)
    playerCard.Size = UDim2.new(1, -28, 0, 112)
    playerCard.BackgroundColor3 = WHITE_COL
    playerCard.BorderSizePixel = 0
    Corner(playerCard, 12)
    applyGrad(playerCard, Color3.fromRGB(32, 35, 44), Color3.fromRGB(7, 8, 11), Color3.fromRGB(12, 13, 18), 0.55, 90)
    local playerStroke = Stroke(playerCard, currentTheme, 1.1, 0.5)

    local npTitle = Instance.new("TextLabel", playerCard)
    npTitle.Position = UDim2.new(0, 12, 0, 9)
    npTitle.Size = UDim2.new(1, -96, 0, 17)
    npTitle.BackgroundTransparency = 1
    npTitle.Text = "Sin reproducción"
    npTitle.TextColor3 = Color3.fromRGB(246, 248, 252)
    npTitle.Font = Enum.Font.GothamBold
    npTitle.TextSize = 12
    npTitle.TextTruncate = Enum.TextTruncate.AtEnd
    npTitle.TextXAlignment = Enum.TextXAlignment.Left

    local npTime = Instance.new("TextLabel", playerCard)
    npTime.Position = UDim2.new(1, -84, 0, 9)
    npTime.Size = UDim2.new(0, 72, 0, 17)
    npTime.BackgroundTransparency = 1
    npTime.Text = "0:00 / 0:00"
    npTime.TextColor3 = Color3.fromRGB(165, 170, 184)
    npTime.Font = Enum.Font.GothamMedium
    npTime.TextSize = 10
    npTime.TextXAlignment = Enum.TextXAlignment.Right

    local npSub = Instance.new("TextLabel", playerCard)
    npSub.Position = UDim2.new(0, 12, 0, 26)
    npSub.Size = UDim2.new(1, -24, 0, 15)
    npSub.BackgroundTransparency = 1
    npSub.Text = "Elige una canción"
    npSub.TextColor3 = Color3.fromRGB(154, 160, 174)
    npSub.Font = Enum.Font.Gotham
    npSub.TextSize = 10
    npSub.TextTruncate = Enum.TextTruncate.AtEnd
    npSub.TextXAlignment = Enum.TextXAlignment.Left

    local ctrlRow = Instance.new("Frame", playerCard)
    ctrlRow.Position = UDim2.new(0, 12, 0, 48)
    ctrlRow.Size = UDim2.new(1, -24, 0, 32)
    ctrlRow.BackgroundTransparency = 1

    local function mkCtrlBtn(txt, x, w, isActive, txtSz)
        local b = Instance.new("TextButton", ctrlRow)
        b.Position = UDim2.new(0, x, 0, 0)
        b.Size = UDim2.new(0, w, 1, 0)
        b.BackgroundColor3 = WHITE_COL
        b.AutoButtonColor = false
        Corner(b, 8)
        if isActive then
            applyActivePillGrad(b, currentTheme)
            Stroke(b, WHITE_COL, 1, 0.25)
            setBtnLabel(b, txt, Color3.fromRGB(10, 11, 14), Enum.Font.GothamBold, txtSz or 15)
        else
            applyGrad(b, Color3.fromRGB(38, 42, 52), Color3.fromRGB(14, 15, 20), nil, nil, 90)
            Stroke(b, WHITE_COL, 1, 0.80)
            setBtnLabel(b, txt, Color3.fromRGB(238, 242, 250), Enum.Font.GothamBold, txtSz or 12)
        end
        return b
    end

    local function attachCtrlIcon(btn, url, cacheName, px, tint)
        local lbl = btn:FindFirstChild("BtnLabel")
        local img = Instance.new("ImageLabel", btn)
        img.Name = "BtnIcon"
        img.AnchorPoint = Vector2.new(0.5, 0.5)
        img.Position = UDim2.fromScale(0.5, 0.5)
        img.Size = UDim2.new(0, px, 0, px)
        img.BackgroundTransparency = 1
        img.ScaleType = Enum.ScaleType.Fit
        img.ImageColor3 = tint or Color3.fromRGB(235, 240, 248)
        img.ZIndex = (btn.ZIndex or 1) + 2
        img.Visible = false
        cacheIcon(url, cacheName, img, lbl)
        return img
    end

    local shuffleBtn = mkCtrlBtn("SHF", 0, 25, false, 8)
    local shuffleIco = attachCtrlIcon(shuffleBtn, "https://img.icons8.com/ios-filled/64/ffffff/shuffle.png", "ico_shuffle_compact.png", 14, Color3.fromRGB(205, 212, 224))

    local prevBtn = mkCtrlBtn("|<", 28, 28, false, 12)
    attachCtrlIcon(prevBtn, "https://img.icons8.com/ios-filled/64/ffffff/skip-to-start.png", "ico_prev_compact.png", 15, Color3.fromRGB(238, 242, 250))

    local playBtn = mkCtrlBtn("▶", 59, 40, true, 16)

    local nextBtn = mkCtrlBtn(">|", 102, 28, false, 12)
    attachCtrlIcon(nextBtn, "https://img.icons8.com/ios-filled/64/ffffff/end.png", "ico_next_compact.png", 15, Color3.fromRGB(238, 242, 250))

    local loopBtn = mkCtrlBtn("RPT", 133, 25, false, 8)
    local loopIco = attachCtrlIcon(loopBtn, "https://img.icons8.com/ios-filled/64/ffffff/repeat.png", "ico_repeat_compact.png", 14, Color3.fromRGB(205, 212, 224))

    local volLbl = Instance.new("TextLabel", ctrlRow)
    volLbl.Position = UDim2.new(0, 163, 0, 0)
    volLbl.Size = UDim2.new(0, 21, 1, 0)
    volLbl.BackgroundTransparency = 1
    volLbl.Text = "VOL"
    volLbl.TextColor3 = Color3.fromRGB(162, 168, 182)
    volLbl.Font = Enum.Font.GothamBold
    volLbl.TextSize = 9
    volLbl.TextXAlignment = Enum.TextXAlignment.Left

    local volHit = Instance.new("TextButton", ctrlRow)
    volHit.Position = UDim2.new(0, 186, 0.5, -10)
    volHit.Size = UDim2.new(1, -250, 0, 20)
    volHit.BackgroundTransparency = 1
    volHit.Text = ""

    local volTrack = Instance.new("Frame", volHit)
    volTrack.AnchorPoint = Vector2.new(0, 0.5)
    volTrack.Position = UDim2.new(0, 0, 0.5, 0)
    volTrack.Size = UDim2.new(1, 0, 0, 4)
    volTrack.BackgroundColor3 = Color3.fromRGB(52, 55, 64)
    volTrack.BorderSizePixel = 0
    Corner(volTrack, 2)

    local volFill = Instance.new("Frame", volTrack)
    volFill.Size = UDim2.new(musicSound.Volume, 0, 1, 0)
    volFill.BackgroundColor3 = WHITE_COL
    volFill.BorderSizePixel = 0
    Corner(volFill, 2)
    local volFillGrad = applyGrad(volFill, currentTheme, WHITE_COL, nil, nil, 0)

    local volKnob = Instance.new("Frame", volTrack)
    volKnob.AnchorPoint = Vector2.new(0.5, 0.5)
    volKnob.Position = UDim2.new(musicSound.Volume, 0, 0.5, 0)
    volKnob.Size = UDim2.new(0, 11, 0, 11)
    volKnob.BackgroundColor3 = WHITE_COL
    volKnob.BorderSizePixel = 0
    Corner(volKnob, 6)

    local npDlBtn = mkCtrlBtn("↓", 0, 28, false, 14)
    npDlBtn.Position = UDim2.new(1, -60, 0, 0)
    local npDlIco = attachCtrlIcon(npDlBtn, "https://img.icons8.com/ios-filled/64/ffffff/download--v1.png", "ico_dl_compact.png", 14, Color3.fromRGB(238, 242, 250))

    local npHeartBtn = mkCtrlBtn("♡", 0, 28, false, 15)
    npHeartBtn.Position = UDim2.new(1, -28, 0, 0)

    -- Seek / Progress bar
    local progHit = Instance.new("TextButton", playerCard)
    progHit.Position = UDim2.new(0, 12, 1, -18)
    progHit.Size = UDim2.new(1, -24, 0, 12)
    progHit.BackgroundTransparency = 1
    progHit.Text = ""

    local progTrack = Instance.new("Frame", progHit)
    progTrack.AnchorPoint = Vector2.new(0, 0.5)
    progTrack.Position = UDim2.new(0, 0, 0.5, 0)
    progTrack.Size = UDim2.new(1, 0, 0, 4)
    progTrack.BackgroundColor3 = Color3.fromRGB(40, 42, 50)
    progTrack.BorderSizePixel = 0
    Corner(progTrack, 2)

    local progFill = Instance.new("Frame", progTrack)
    progFill.Size = UDim2.new(0, 0, 1, 0)
    progFill.BackgroundColor3 = WHITE_COL
    progFill.BorderSizePixel = 0
    Corner(progFill, 2)
    local progFillGrad = applyGrad(progFill, currentTheme, WHITE_COL, nil, nil, 0)

    local progKnob = Instance.new("Frame", progTrack)
    progKnob.AnchorPoint = Vector2.new(0.5, 0.5)
    progKnob.Position = UDim2.new(0, 0, 0.5, 0)
    progKnob.Size = UDim2.new(0, 8, 0, 8)
    progKnob.BackgroundColor3 = WHITE_COL
    progKnob.BorderSizePixel = 0
    Corner(progKnob, 4)

    -- Grouped state
    local st = {
        activeTab = "BUSCAR",
        shuffle = false,
        loop = false,
        isRandomFeed = true,
        activeQuery = "",
        lastSearchText = "",
        page = 1,
        isFetchingMore = false,
        searchSeq = 0,
        currentIdx = 0,
        currentSong = nil,
        seenIds = {},
        usedTopics = {},
        activeDownloads = {},
        downloadQueue = {},
        isDownloadingWorker = false,
    }
    local searchResults = {}
    local currentQueue = {}
    local renderList

    local DISCOVER_TOPICS = {
        "trending pop hits", "latin urban reggaeton hits", "phonk drift bass",
        "electronic synthwave mix", "hip hop top tracks", "corridos tumbados hits",
        "brazilian phonk mix", "rock classics hits", "chill lofi beats",
        "top music hits", "r&b hits playlist", "trap latino hits",
        "dance club remix", "indie pop hits",
    }
    local DISCOVER_SUFFIXES = {
        "official audio", "remix", "hits", "live", "bass boosted", "slowed reverb", "acoustic", "mix",
    }

    local function pickRandomTopic()
        local pool = {}
        for _, t in ipairs(DISCOVER_TOPICS) do
            if not st.usedTopics[t] then table.insert(pool, t) end
        end
        if #pool == 0 then
            st.usedTopics = {}
            pool = DISCOVER_TOPICS
        end
        local chosen = pool[math.random(1, #pool)]
        st.usedTopics[chosen] = true
        return chosen
    end

    -- SHA256 + SaveNow POW Downloader (preserved)
    local shaConstants = {
        1116352408, 1899447441, 3049323471, 3921009573, 961987163, 1508970993, 2453635748, 2870763221,
        3624381080, 310598401, 607225278, 1426881987, 1925078388, 2162078206, 2614888103, 3248222580,
        3835390401, 4022224774, 264347078, 604807628, 770255983, 1249150122, 1555081692, 1996064986,
        2554220882, 2821834349, 2952996808, 3210313671, 3336571891, 3584528711, 113926993, 338241895,
        666307205, 773529912, 1294757372, 1396182291, 1695183700, 1986661051, 2177026350, 2456956037,
        2730485921, 2820302411, 3259730800, 3345764771, 3516065817, 3600352804, 4094571909, 275423344,
        430227734, 506948616, 659060556, 883997877, 958139571, 1322822218, 1537002063, 1747873779,
        1955562222, 2024104815, 2227730452, 2361852424, 2428436474, 2756734187, 3204031479, 3329325298,
    }
    local function rrotate(a, b) return bit32.rrotate(a, b) end
    local function add32(...)
        local args = table.pack(...)
        local s = 0
        for i = 1, args.n do s = bit32.band(s + args[i], 4294967295) end
        return s
    end
    local function sha256(str)
        local n = #str
        local bytes = { string.byte(str, 1, n) }
        local bits = n * 8
        bytes[#bytes + 1] = 128
        while #bytes % 64 ~= 56 do bytes[#bytes + 1] = 0 end
        local hi, lo = math.floor(bits / 4294967296), bits % 4294967296
        for i = 24, 0, -8 do bytes[#bytes + 1] = bit32.band(bit32.rshift(hi, i), 255) end
        for i = 24, 0, -8 do bytes[#bytes + 1] = bit32.band(bit32.rshift(lo, i), 255) end
        local h0, h1, h2, h3, h4, h5, h6, h7 = 1779033703, 3144134277, 1013904242, 2773480762, 1359893119, 2600822924, 528734635, 1541459225
        for i = 1, #bytes, 64 do
            local w = {}
            for j = 0, 15 do
                local o = i + j * 4
                w[j + 1] = bit32.bor(bit32.lshift(bytes[o], 24), bit32.lshift(bytes[o + 1], 16), bit32.lshift(bytes[o + 2], 8), bytes[o + 3])
            end
            for j = 17, 64 do
                local v1, v2 = w[j - 15], w[j - 2]
                local s0 = bit32.bxor(rrotate(v1, 7), rrotate(v1, 18), bit32.rshift(v1, 3))
                local s1 = bit32.bxor(rrotate(v2, 17), rrotate(v2, 19), bit32.rshift(v2, 10))
                w[j] = add32(w[j - 16], s0, w[j - 7], s1)
            end
            local a, b, c, d, e, f, g, h = h0, h1, h2, h3, h4, h5, h6, h7
            for j = 1, 64 do
                local S1 = bit32.bxor(rrotate(e, 6), rrotate(e, 11), rrotate(e, 25))
                local ch = bit32.bxor(bit32.band(e, f), bit32.band(bit32.bnot(e), g))
                local temp1 = add32(h, S1, ch, shaConstants[j], w[j])
                local S0 = bit32.bxor(rrotate(a, 2), rrotate(a, 13), rrotate(a, 22))
                local maj = bit32.bxor(bit32.band(a, b), bit32.band(a, c), bit32.band(b, c))
                local temp2 = add32(S0, maj)
                h, g, f, e, d, c, b, a = g, f, e, add32(d, temp1), c, b, a, add32(temp1, temp2)
            end
            h0 = add32(h0, a); h1 = add32(h1, b); h2 = add32(h2, c); h3 = add32(h3, d)
            h4 = add32(h4, e); h5 = add32(h5, f); h6 = add32(h6, g); h7 = add32(h7, h)
        end
        return string.format("%08x%08x%08x%08x%08x%08x%08x%08x", h0, h1, h2, h3, h4, h5, h6, h7)
    end

    local powToken, powExp = nil, 0
    local function GetPowToken()
        if powToken and os.time() < powExp - 30 then return powToken end
        if not requestAsync then return nil end
        local ok, res, exp = pcall(function()
            local chRes = requestAsync({ Url = "https://p.savenow.to/api/pow/challenge", Method = "GET", Headers = { accept = "*/*", referer = "https://en.loader.to/" } })
            local ch = HttpService:JSONDecode(chRes.Body or chRes.body)
            local target = string.rep("0", tonumber(ch.difficulty))
            local nonce, clock = 0, os.clock()
            while sha256(tostring(ch.salt) .. ":" .. tostring(nonce)):sub(1, #target) ~= target do
                nonce += 1
                if os.clock() - clock >= 0.004 then
                    task.wait()
                    clock = os.clock()
                end
            end
            local verRes = requestAsync({
                Url = "https://p.savenow.to/api/pow/verify",
                Method = "POST",
                Headers = { accept = "*/*", ["content-type"] = "application/json", referer = "https://en.loader.to/" },
                Body = HttpService:JSONEncode({ salt = ch.salt, difficulty = ch.difficulty, expires_at = ch.expires_at, signature = ch.signature, nonce = tostring(nonce) }),
            })
            local ver = HttpService:JSONDecode(verRes.Body or verRes.body)
            return ver.token, tonumber(ver.expires_at) or (os.time() + 300)
        end)
        if ok and type(res) == "string" then
            powToken, powExp = res, exp or (os.time() + 300)
            return powToken
        end
        return nil
    end

    local function UpdateTabsUI()
        local savedCount = #BuildSavedItems()
        local defs = {
            { btn = tabBuscar, lbl = tabBuscarLbl, st = tabBuscarStroke, key = "BUSCAR", text = "BUSCAR" },
            { btn = tabLikes, lbl = tabLikesLbl, st = tabLikesStroke, key = "LIKES", text = "♥ LIKES  " .. tostring(#favoritesList) },
            { btn = tabSaved, lbl = tabSavedLbl, st = tabSavedStroke, key = "SAVED", text = "↓ MP3  " .. tostring(savedCount) },
        }
        for _, d in ipairs(defs) do
            local isAct = (st.activeTab == d.key)
            d.lbl.Text = d.text
            if isAct then
                applyActivePillGrad(d.btn, currentTheme)
                d.lbl.TextColor3 = Color3.fromRGB(9, 10, 13)
                d.st.Color = WHITE_COL
                d.st.Transparency = 0.25
            else
                applyGrad(d.btn, Color3.fromRGB(34, 38, 48), Color3.fromRGB(12, 13, 18), nil, nil, 90)
                d.lbl.TextColor3 = Color3.fromRGB(235, 240, 248)
                d.st.Color = WHITE_COL
                d.st.Transparency = 0.82
            end
        end
    end

    local function UpdateModeButtons()
        local shfStroke = shuffleBtn:FindFirstChildOfClass("UIStroke")
        if shfStroke then
            shfStroke.Color = st.shuffle and currentTheme or WHITE_COL
            shfStroke.Transparency = st.shuffle and 0.3 or 0.80
        end
        local shfLbl = shuffleBtn:FindFirstChild("BtnLabel")
        if shfLbl then shfLbl.TextColor3 = st.shuffle and currentTheme:Lerp(WHITE_COL, 0.25) or Color3.fromRGB(220, 226, 236) end
        shuffleIco.ImageColor3 = st.shuffle and currentTheme:Lerp(WHITE_COL, 0.25) or Color3.fromRGB(210, 216, 228)

        local rptStroke = loopBtn:FindFirstChildOfClass("UIStroke")
        if rptStroke then
            rptStroke.Color = st.loop and currentTheme or WHITE_COL
            rptStroke.Transparency = st.loop and 0.3 or 0.80
        end
        local rptLbl = loopBtn:FindFirstChild("BtnLabel")
        if rptLbl then rptLbl.TextColor3 = st.loop and currentTheme:Lerp(WHITE_COL, 0.25) or Color3.fromRGB(220, 226, 236) end
        loopIco.ImageColor3 = st.loop and currentTheme:Lerp(WHITE_COL, 0.25) or Color3.fromRGB(210, 216, 228)
    end

    local function UpdatePlayerCardUI()
        setPlayPauseVisual(playBtn, musicSound.IsPlaying, Color3.fromRGB(10, 11, 14), 17, 16)
        liveBadge.Visible = musicSound.IsPlaying or (next(st.activeDownloads) ~= nil)

        local dlLbl = npDlBtn:FindFirstChild("BtnLabel")
        local dlStroke = npDlBtn:FindFirstChildOfClass("UIStroke")
        local heartLbl = npHeartBtn:FindFirstChild("BtnLabel")
        local hStroke = npHeartBtn:FindFirstChildOfClass("UIStroke")
        local cs = st.currentSong

        if cs then
            local sid = tostring(cs.id)
            local dlPct = st.activeDownloads[sid]
            local isSaved = (not cs.isRobloxId) and ((cs.path and isfile and isfile(cs.path)) or FindLocalMP3(sid) ~= nil)
            npTitle.Text = tostring(cs.name or sid)
            if dlPct then
                npSub.Text = (dlPct == "Cola") and "En cola de descarga..." or ("Descargando MP3 (" .. tostring(dlPct) .. ")...")
            elseif (not cs.isRobloxId) and (not isSaved) then
                npSub.Text = tostring(cs.author or "NINE Music") .. "  ·  Toca ↓ para descargar"
            else
                npSub.Text = tostring(cs.author or "NINE Music")
            end
            local len = (musicSound.TimeLength and musicSound.TimeLength > 0) and musicSound.TimeLength or 0
            local pos = (musicSound.TimePosition and musicSound.TimePosition > 0) and musicSound.TimePosition or 0
            npTime.Text = len > 0 and (fmtSec(pos) .. " / " .. fmtSec(len)) or (fmtSec(pos) .. " / " .. (cs.dur ~= "" and cs.dur or "0:00"))

            if dlLbl then
                if cs.isRobloxId then
                    npDlIco.Visible = false; dlLbl.Visible = true
                    dlLbl.Text = "ID"; dlLbl.TextSize = 9; dlLbl.TextColor3 = Color3.fromRGB(170, 178, 192)
                elseif dlPct then
                    npDlIco.Visible = false; dlLbl.Visible = true
                    dlLbl.Text = tostring(dlPct); dlLbl.TextSize = 8; dlLbl.TextColor3 = currentTheme:Lerp(WHITE_COL, 0.3)
                elseif isSaved then
                    npDlIco.Visible = false; dlLbl.Visible = true
                    dlLbl.Text = "✓"; dlLbl.TextSize = 14; dlLbl.TextColor3 = Color3.fromRGB(115, 240, 155)
                else
                    if cachedAssets["ico_dl_compact.png"] then
                        npDlIco.Image = cachedAssets["ico_dl_compact.png"]
                        npDlIco.Visible = true
                        dlLbl.Visible = false
                    else
                        npDlIco.Visible = false; dlLbl.Visible = true
                        dlLbl.Text = "↓"; dlLbl.TextSize = 14; dlLbl.TextColor3 = Color3.fromRGB(242, 246, 255)
                    end
                end
            end
            if dlStroke then
                dlStroke.Color = isSaved and Color3.fromRGB(115, 240, 155) or (dlPct and currentTheme or WHITE_COL)
                dlStroke.Transparency = (isSaved or dlPct) and 0.4 or 0.80
            end

            local liked = IsFavorite(sid)
            if heartLbl then
                heartLbl.Text = liked and "♥" or "♡"
                heartLbl.TextColor3 = liked and currentTheme:Lerp(WHITE_COL, 0.25) or Color3.fromRGB(220, 226, 236)
            end
            if hStroke then
                hStroke.Color = liked and currentTheme or WHITE_COL
                hStroke.Transparency = liked and 0.35 or 0.80
            end
        else
            npTitle.Text = "Sin reproducción"
            npSub.Text = "Elige una canción"
            npTime.Text = "0:00 / 0:00"
            if dlLbl then
                if cachedAssets["ico_dl_compact.png"] then
                    npDlIco.Image = cachedAssets["ico_dl_compact.png"]
                    npDlIco.Visible = true; dlLbl.Visible = false
                else
                    npDlIco.Visible = false; dlLbl.Visible = true
                    dlLbl.Text = "↓"; dlLbl.TextSize = 14; dlLbl.TextColor3 = Color3.fromRGB(190, 198, 212)
                end
            end
            if dlStroke then dlStroke.Color = WHITE_COL; dlStroke.Transparency = 0.80 end
            if heartLbl then heartLbl.Text = "♡"; heartLbl.TextColor3 = Color3.fromRGB(220, 226, 236) end
            if hStroke then hStroke.Color = WHITE_COL; hStroke.Transparency = 0.80 end
        end
        UpdateModeButtons()
    end

    local function ApplyThemeToMusicUI(col)
        currentTheme = col or (type(getThemeColor) == "function" and getThemeColor()) or currentTheme
        frameStroke.Color = currentTheme:Lerp(WHITE_COL, 0.3)
        applyShimmer(frameStroke, currentTheme)
        iconBadgeGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, currentTheme:Lerp(Color3.fromRGB(36, 40, 50), 0.62)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 13, 18)),
        })
        liveBadge.BackgroundColor3 = currentTheme
        liveBadge.TextColor3 = currentTheme:Lerp(WHITE_COL, 0.35)
        liveStroke.Color = currentTheme
        playerStroke.Color = currentTheme
        applyActivePillGrad(playBtn, currentTheme)
        volFillGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, currentTheme), ColorSequenceKeypoint.new(1, WHITE_COL) })
        progFillGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, currentTheme), ColorSequenceKeypoint.new(1, WHITE_COL) })
        UpdateTabsUI()
        UpdatePlayerCardUI()
        if renderList then renderList() end
    end

    -- Sequential 1-by-1 MP3 Download Queue (downloads #2 automatically right after #1 finishes)
    local function processDownloadQueue()
        if st.isDownloadingWorker then return end
        st.isDownloadingWorker = true
        task.spawn(function()
            while #st.downloadQueue > 0 do
                local job = table.remove(st.downloadQueue, 1)
                local item = job and job.item
                local autoPlayAfter = job and job.autoPlay
                if item then
                    local songId = tostring(item.id)
                    local outPath = "NINEMusic/Musics/" .. songId .. ".mp3"
                    local okFile = isfile(outPath)

                    if not okFile then
                        st.activeDownloads[songId] = "0%"
                        UpdatePlayerCardUI()
                        if renderList then renderList() end

                        pcall(function()
                            local token = GetPowToken()
                            local headers = { accept = "*/*", referer = "https://en.loader.to/" }
                            if token then headers.authorization = "Bearer " .. token end
                            local dlUrl = "https://p.savenow.to/api/v2/download?format=mp3&url=" .. HttpService:UrlEncode("https://youtu.be/" .. songId) .. "&apikey=dfcb6d76f2f6a9894gjkege8a4ab232222"
                            local initRes = requestAsync({ Url = dlUrl, Method = "GET", Headers = headers })
                            local initData = HttpService:JSONDecode(initRes.Body or initRes.body)
                            if initData and initData.progress_url then
                                local started = os.clock()
                                while os.clock() - started < 120 do
                                    task.wait(1.4)
                                    local pRes = requestAsync({ Url = initData.progress_url, Method = "GET", Headers = headers })
                                    local pData = HttpService:JSONDecode(pRes.Body or pRes.body)
                                    if pData and tonumber(pData.progress) then
                                        local pct = math.clamp(math.floor(tonumber(pData.progress) / 10), 0, 99)
                                        st.activeDownloads[songId] = tostring(pct) .. "%"
                                        UpdatePlayerCardUI()
                                        if renderList then renderList() end
                                    end
                                    if pData and tonumber(pData.progress) and tonumber(pData.progress) >= 1000 and type(pData.download_url) == "string" then
                                        st.activeDownloads[songId] = "99%"
                                        UpdatePlayerCardUI()
                                        local okDl, bin = pcall(function() return game:HttpGet(pData.download_url) end)
                                        if not okDl or type(bin) ~= "string" or #bin <= 512 then
                                            local reqRes = requestAsync({ Url = pData.download_url, Method = "GET", Headers = headers })
                                            bin = type(reqRes) == "table" and (reqRes.Body or reqRes.body) or nil
                                        end
                                        if type(bin) == "string" and #bin > 512 then
                                            writefile(outPath, bin)
                                            okFile = true
                                        end
                                        break
                                    end
                                end
                            end
                        end)
                    end

                    st.activeDownloads[songId] = nil
                    if okFile and isfile(outPath) then
                        item.path = outPath
                        for _, qIt in ipairs(searchResults) do
                            if tostring(qIt.id) == songId then qIt.path = outPath end
                        end
                        if autoPlayAfter and st.currentSong and tostring(st.currentSong.id) == songId then
                            musicSound:Stop()
                            musicSound.TimePosition = 0
                            musicSound.SoundId = getcustomasset(outPath)
                            musicSound:SetAttribute("NINETrackPath", outPath)
                            musicSound:Play()
                        elseif st.currentSong and tostring(st.currentSong.id) == songId then
                            npSub.Text = "Guardada en MP3 ✓"
                        end
                    elseif st.currentSong and tostring(st.currentSong.id) == songId then
                        npSub.Text = "Error al descargar MP3"
                    end
                    UpdateTabsUI()
                    UpdatePlayerCardUI()
                    if renderList then renderList() end
                end
            end
            st.isDownloadingWorker = false
        end)
    end

    local function DownloadTrackMP3(item, autoPlayAfter)
        if not item or item.isRobloxId then return end
        local songId = tostring(item.id or "")
        if songId == "" then return end

        local existing = item.path or FindLocalMP3(songId)
        if existing then
            item.path = existing
            if autoPlayAfter then
                musicSound:Stop()
                musicSound.TimePosition = 0
                musicSound.SoundId = getcustomasset(existing)
                musicSound:SetAttribute("NINETrackPath", existing)
                musicSound:Play()
            end
            UpdatePlayerCardUI()
            if renderList then renderList() end
            return
        end

        if not hasFileAPIs or not requestAsync then
            npSub.Text = "Descarga no disponible (pega Sound ID)"
            return
        end
        if st.activeDownloads[songId] then return end

        SaveTrackMeta(songId, item.name, item.author, item.dur, false)
        st.activeDownloads[songId] = st.isDownloadingWorker and "Cola" or "0%"
        table.insert(st.downloadQueue, { item = item, autoPlay = autoPlayAfter == true })
        UpdatePlayerCardUI()
        if renderList then renderList() end
        processDownloadQueue()
    end

    local function PlayTrackItem(item, idx)
        if not item then return end
        st.currentSong = item
        if idx then st.currentIdx = idx end
        SaveTrackMeta(item.id, item.name, item.author, item.dur, item.isRobloxId)

        if item.isRobloxId then
            musicSound:Stop()
            musicSound.TimePosition = 0
            musicSound.SoundId = "rbxassetid://" .. tostring(item.id)
            musicSound:Play()
            UpdatePlayerCardUI()
            if renderList then renderList() end
            return
        end

        local localPath = item.path or FindLocalMP3(item.id)
        if localPath then
            item.path = localPath
            if musicSound:GetAttribute("NINETrackPath") == localPath and musicSound.SoundId ~= "" then
                if musicSound.IsPlaying then
                    musicSound:Pause()
                else
                    musicSound:Resume()
                end
            else
                musicSound:Stop()
                musicSound.TimePosition = 0
                musicSound.SoundId = getcustomasset(localPath)
                musicSound:SetAttribute("NINETrackPath", localPath)
                musicSound:Play()
            end
            UpdatePlayerCardUI()
            if renderList then renderList() end
            return
        end

        UpdatePlayerCardUI()
        if renderList then renderList() end
        if st.activeDownloads[tostring(item.id)] == nil then
            npSub.Text = "Toca ↓ para descargar y escuchar"
        end
    end

    local function ToggleFavorite(item)
        if not item or tostring(item.id or "") == "" then return end
        local id = tostring(item.id)
        local removed = false
        for i, v in ipairs(favoritesList) do
            if tostring(v) == id then
                table.remove(favoritesList, i)
                removed = true
                break
            end
        end
        if not removed then
            table.insert(favoritesList, id)
            SaveTrackMeta(id, item.name, item.author, item.dur, item.isRobloxId)
        end
        SaveFavorites()
        UpdateTabsUI()
        UpdatePlayerCardUI()
        if renderList then renderList() end
    end

    local function BuildLikesItems()
        local items = {}
        local seen = {}
        for _, rawId in ipairs(favoritesList) do
            local id = tostring(rawId or "")
            if id ~= "" and not seen[id] then
                seen[id] = true
                local meta = TrackMetaCache[id] or {}
                local lp = FindLocalMP3(id)
                table.insert(items, {
                    id = id,
                    name = (meta.name and meta.name ~= "") and meta.name or id,
                    author = (meta.author and meta.author ~= "") and meta.author or "Favorito",
                    dur = meta.dur or "",
                    isRobloxId = meta.isRobloxId == true,
                    path = lp,
                })
            end
        end
        return items
    end

    local function createTrackRow(idx, item)
        local sid = tostring(item.id)
        local isCurrent = st.currentSong and tostring(st.currentSong.id) == sid
        local isPlayingThis = isCurrent and musicSound.IsPlaying
        local dlPct = st.activeDownloads[sid]
        local savedPath = item.path or FindLocalMP3(sid)
        local isSaved = (not item.isRobloxId) and (savedPath ~= nil)
        local tagTxt = item.isRobloxId and "ID" or (isSaved and "MP3" or "YT")

        local row = Instance.new("Frame", listScroll)
        row.LayoutOrder = idx
        row.Size = UDim2.new(1, -6, 0, 56)
        row.BackgroundColor3 = WHITE_COL
        row.BorderSizePixel = 0
        Corner(row, 11)
        applyGrad(
            row,
            isCurrent and Color3.fromRGB(46, 50, 62) or Color3.fromRGB(22, 24, 31),
            isCurrent and Color3.fromRGB(14, 16, 22) or Color3.fromRGB(10, 11, 15),
            nil, nil, 90
        )
        Stroke(row, isCurrent and currentTheme or WHITE_COL, isCurrent and 1.25 or 1, isCurrent and 0.25 or 0.86)

        local coverBox = Instance.new("Frame", row)
        coverBox.Position = UDim2.new(0, 8, 0.5, -18)
        coverBox.Size = UDim2.new(0, 36, 0, 36)
        coverBox.BackgroundColor3 = WHITE_COL
        coverBox.BorderSizePixel = 0
        Corner(coverBox, 8)
        if isCurrent then
            applyActivePillGrad(coverBox, currentTheme)
            Stroke(coverBox, WHITE_COL, 1, 0.3)
        else
            applyGrad(coverBox, Color3.fromRGB(42, 46, 56), Color3.fromRGB(14, 15, 20), nil, nil, 90)
            Stroke(coverBox, WHITE_COL, 1, 0.82)
        end
        setPlayPauseVisual(coverBox, isPlayingThis, isCurrent and Color3.fromRGB(10, 11, 14) or Color3.fromRGB(238, 242, 250), 15, 15)

        local tLbl = Instance.new("TextLabel", row)
        tLbl.Position = UDim2.new(0, 52, 0, 9)
        tLbl.Size = UDim2.new(1, -132, 0, 17)
        tLbl.BackgroundTransparency = 1
        tLbl.Text = tostring(item.name or sid)
        tLbl.TextColor3 = Color3.fromRGB(246, 248, 252)
        tLbl.Font = Enum.Font.GothamBold
        tLbl.TextSize = 12
        tLbl.TextTruncate = Enum.TextTruncate.AtEnd
        tLbl.TextXAlignment = Enum.TextXAlignment.Left

        local aLbl = Instance.new("TextLabel", row)
        aLbl.Position = UDim2.new(0, 52, 0, 29)
        aLbl.Size = UDim2.new(1, -200, 0, 16)
        aLbl.BackgroundTransparency = 1
        if dlPct == "Cola" then
            aLbl.Text = "En cola..."
        elseif dlPct then
            aLbl.Text = "Descargando " .. tostring(dlPct) .. "..."
        else
            aLbl.Text = tostring(item.author or "NINE Music")
        end
        aLbl.TextColor3 = dlPct and currentTheme:Lerp(WHITE_COL, 0.3) or Color3.fromRGB(154, 160, 172)
        aLbl.Font = Enum.Font.Gotham
        aLbl.TextSize = 10
        aLbl.TextTruncate = Enum.TextTruncate.AtEnd
        aLbl.TextXAlignment = Enum.TextXAlignment.Left

        local tagBadge = Instance.new("TextLabel", row)
        tagBadge.Position = UDim2.new(1, -144, 0, 30)
        tagBadge.Size = UDim2.new(0, 28, 0, 15)
        tagBadge.BackgroundColor3 = (tagTxt == "MP3") and currentTheme or WHITE_COL
        tagBadge.BackgroundTransparency = (tagTxt == "MP3") and 0.86 or 0.92
        tagBadge.Text = tagTxt
        tagBadge.TextColor3 = (tagTxt == "MP3") and currentTheme:Lerp(WHITE_COL, 0.3) or Color3.fromRGB(202, 208, 220)
        tagBadge.Font = Enum.Font.GothamBold
        tagBadge.TextSize = 8
        Corner(tagBadge, 4)
        Stroke(tagBadge, (tagTxt == "MP3") and currentTheme or WHITE_COL, 1, (tagTxt == "MP3") and 0.5 or 0.80)

        local durLbl = Instance.new("TextLabel", row)
        durLbl.Position = UDim2.new(1, -114, 0, 29)
        durLbl.Size = UDim2.new(0, 32, 0, 16)
        durLbl.BackgroundTransparency = 1
        durLbl.Text = tostring(item.dur or "")
        durLbl.TextColor3 = Color3.fromRGB(145, 152, 166)
        durLbl.Font = Enum.Font.GothamMedium
        durLbl.TextSize = 10
        durLbl.TextXAlignment = Enum.TextXAlignment.Right

        local clickBtn = Instance.new("TextButton", row)
        clickBtn.Size = UDim2.new(1, -80, 1, 0)
        clickBtn.BackgroundTransparency = 1
        clickBtn.Text = ""
        clickBtn.MouseButton1Click:Connect(function()
            PlayTrackItem(item, idx)
        end)

        local dlBtn = Instance.new("TextButton", row)
        dlBtn.Position = UDim2.new(1, -74, 0.5, -15)
        dlBtn.Size = UDim2.new(0, 30, 0, 30)
        dlBtn.BackgroundColor3 = WHITE_COL
        dlBtn.AutoButtonColor = false
        Corner(dlBtn, 8)
        applyGrad(dlBtn, Color3.fromRGB(36, 40, 50), Color3.fromRGB(12, 13, 18), nil, nil, 90)
        if st.activeTab == "SAVED" and isSaved then
            Stroke(dlBtn, Color3.fromRGB(244, 92, 108), 1, 0.45)
            setBtnLabel(dlBtn, "×", Color3.fromRGB(255, 135, 145), Enum.Font.GothamBold, 15)
            dlBtn.MouseButton1Click:Connect(function()
                if hasFileAPIs and savedPath and isfile(savedPath) then
                    local normSaved = tostring(savedPath):gsub("\\", "/")
                    local activePath = tostring(musicSound:GetAttribute("NINETrackPath") or ""):gsub("\\", "/")
                    local isLoadedOrPlaying = (st.currentSong and tostring(st.currentSong.id) == sid)
                        or (activePath ~= "" and activePath == normSaved)
                    if isLoadedOrPlaying then
                        musicSound:Stop()
                        musicSound.TimePosition = 0
                        musicSound.SoundId = ""
                        musicSound:SetAttribute("NINETrackPath", nil)
                        progFill.Size = UDim2.new(0, 0, 1, 0)
                        progKnob.Position = UDim2.new(0, 0, 0.5, 0)
                        if st.currentSong and tostring(st.currentSong.id) == sid then
                            st.currentSong = nil
                            st.currentIdx = 0
                        end
                    end
                    pcall(delfile, savedPath)
                    item.path = nil
                    for _, sIt in ipairs(searchResults) do
                        if tostring(sIt.id) == sid then sIt.path = nil end
                    end
                    UpdateTabsUI()
                    UpdatePlayerCardUI()
                    renderList()
                end
            end)
        elseif item.isRobloxId then
            Stroke(dlBtn, WHITE_COL, 1, 0.84)
            setBtnLabel(dlBtn, "ID", Color3.fromRGB(175, 182, 196), Enum.Font.GothamBold, 9)
        elseif dlPct then
            Stroke(dlBtn, currentTheme, 1, 0.35)
            setBtnLabel(dlBtn, tostring(dlPct), currentTheme:Lerp(WHITE_COL, 0.3), Enum.Font.GothamBold, 8)
        elseif isSaved then
            Stroke(dlBtn, Color3.fromRGB(115, 240, 155), 1, 0.42)
            setBtnLabel(dlBtn, "✓", Color3.fromRGB(115, 240, 155), Enum.Font.GothamBold, 14)
            dlBtn.MouseButton1Click:Connect(function()
                PlayTrackItem(item, idx)
            end)
        else
            Stroke(dlBtn, WHITE_COL, 1, 0.78)
            setBtnLabel(dlBtn, "↓", Color3.fromRGB(242, 246, 255), Enum.Font.GothamBold, 14)
            attachCtrlIcon(dlBtn, "https://img.icons8.com/ios-filled/64/ffffff/download--v1.png", "ico_dl_compact.png", 14, Color3.fromRGB(242, 246, 255))
            dlBtn.MouseButton1Click:Connect(function()
                DownloadTrackMP3(item, false)
            end)
        end

        local liked = IsFavorite(sid)
        local hBtn = Instance.new("TextButton", row)
        hBtn.Position = UDim2.new(1, -38, 0.5, -15)
        hBtn.Size = UDim2.new(0, 30, 0, 30)
        hBtn.BackgroundColor3 = WHITE_COL
        hBtn.AutoButtonColor = false
        Corner(hBtn, 8)
        applyGrad(hBtn, Color3.fromRGB(36, 40, 50), Color3.fromRGB(12, 13, 18), nil, nil, 90)
        Stroke(hBtn, liked and currentTheme or WHITE_COL, 1, liked and 0.42 or 0.80)
        setBtnLabel(hBtn, liked and "♥" or "♡", liked and currentTheme:Lerp(WHITE_COL, 0.25) or Color3.fromRGB(220, 226, 236), Enum.Font.GothamBold, 15)
        hBtn.MouseButton1Click:Connect(function()
            ToggleFavorite(item)
        end)
    end

    renderList = function()
        for _, ch in ipairs(listScroll:GetChildren()) do
            if ch:IsA("Frame") then ch:Destroy() end
        end
        local items = (st.activeTab == "LIKES") and BuildLikesItems() or ((st.activeTab == "SAVED") and BuildSavedItems() or searchResults)
        currentQueue = items
        UpdateTabsUI()

        if #items == 0 then
            loadMoreBtn.Visible = false
            emptyLbl.Visible = true
            if st.activeTab == "LIKES" then
                emptyLbl.Text = "Aún no tienes canciones en Likes."
            elseif st.activeTab == "SAVED" then
                emptyLbl.Text = "No tienes canciones descargadas todavía. Usa ↓ para guardar MP3."
            else
                emptyLbl.Text = "Escribe una canción, enlace o toca BUSCAR para descubrir música."
            end
            return
        end
        emptyLbl.Visible = false

        for idx, item in ipairs(items) do
            createTrackRow(idx, item)
        end
        loadMoreBtn.Visible = (st.activeTab == "BUSCAR" and #items > 0)
        loadMoreLbl.Text = st.isFetchingMore and "Cargando más canciones..." or "Cargar más canciones ↓"
    end

    local function ApiSearchFree(query)
        local url = API_BASE .. "/search/youtube/free/" .. HttpService:UrlEncode(query)
        local ok, res = pcall(function() return game:HttpGet(url) end)
        if (not ok or type(res) ~= "string" or res == "") and requestAsync then
            local okReq, reqRes = pcall(function() return requestAsync({ Url = url, Method = "GET" }) end)
            res = okReq and type(reqRes) == "table" and (reqRes.Body or reqRes.body) or nil
        end
        if type(res) ~= "string" or res == "" then return nil end
        local okJ, dec = pcall(function() return HttpService:JSONDecode(res) end)
        if okJ and type(dec) == "table" and type(dec.results) == "table" then
            return dec.results
        end
        return nil
    end

    local function formatApiBatch(results, onlyUndownloaded, shuffleOrder)
        local out = {}
        if type(results) == "table" then
            for _, r in ipairs(results) do
                if type(r) == "table" and r.id and r.type ~= "roblox" then
                    local sid = tostring(r.id)
                    if not st.seenIds[sid] then
                        local lp = FindLocalMP3(sid)
                        if (not onlyUndownloaded) or (lp == nil) then
                            st.seenIds[sid] = true
                            table.insert(out, {
                                id = sid,
                                name = tostring(r.name or sid),
                                author = tostring(r.author or "YouTube Music"),
                                dur = tostring(r.duration or ""),
                                isRobloxId = false,
                                path = lp,
                            })
                        end
                    end
                end
            end
        end
        if shuffleOrder and #out > 1 then
            for k = #out, 2, -1 do
                local j = math.random(1, k)
                out[k], out[j] = out[j], out[k]
            end
        end
        return out
    end

    local function LoadMoreTracks()
        if st.activeTab ~= "BUSCAR" or st.isFetchingMore then return end
        st.isFetchingMore = true
        local mySeq = st.searchSeq
        loadMoreLbl.Text = "Cargando más canciones..."
        loadMoreBtn.Visible = true

        task.spawn(function()
            local totalAdded = 0
            local attempts = 0
            while attempts < 3 and totalAdded == 0 and mySeq == st.searchSeq and st.activeTab == "BUSCAR" do
                attempts += 1
                st.page += 1
                local nextQ = st.isRandomFeed and pickRandomTopic()
                    or (st.activeQuery .. " " .. DISCOVER_SUFFIXES[((st.page - 2) % #DISCOVER_SUFFIXES) + 1])
                local raw = ApiSearchFree(nextQ)
                if mySeq ~= st.searchSeq then
                    st.isFetchingMore = false
                    return
                end
                local batch = formatApiBatch(raw, st.isRandomFeed, st.isRandomFeed)
                for _, item in ipairs(batch) do
                    table.insert(searchResults, item)
                    if st.activeTab == "BUSCAR" then
                        createTrackRow(#searchResults, item)
                    end
                    totalAdded += 1
                end
            end
            if mySeq == st.searchSeq then
                currentQueue = (st.activeTab == "BUSCAR") and searchResults or currentQueue
                loadMoreLbl.Text = totalAdded > 0 and "Cargar más canciones ↓" or "Toca para cargar otras canciones ↓"
                loadMoreBtn.Visible = (st.activeTab == "BUSCAR" and #searchResults > 0)
            end
            st.isFetchingMore = false
        end)
    end

    local function RunSearch(rawQuery)
        local q = tostring(rawQuery or ""):match("^%s*(.-)%s*$")
        local rbxId = q:match("^rbxassetid://(%d+)$") or q:match("^(%d+)$")
        if rbxId then
            st.activeTab = "BUSCAR"
            st.isRandomFeed = false
            st.lastSearchText = q
            local customItem = {
                id = rbxId,
                name = "Roblox Audio " .. rbxId,
                author = "Sound ID",
                dur = "",
                isRobloxId = true,
            }
            searchResults = { customItem }
            renderList()
            PlayTrackItem(customItem, 1)
            return
        end

        st.searchSeq += 1
        local mySeq = st.searchSeq
        st.activeTab = "BUSCAR"
        st.isRandomFeed = (q == "")
        st.lastSearchText = q
        st.activeQuery = st.isRandomFeed and pickRandomTopic() or q
        st.page = 1
        st.isFetchingMore = false
        st.seenIds = {}
        listScroll.CanvasPosition = Vector2.new(0, 0)

        emptyLbl.Visible = true
        emptyLbl.Text = st.isRandomFeed and "Cargando canciones..." or ('Buscando "' .. st.activeQuery .. '"...')
        loadMoreBtn.Visible = false
        for _, ch in ipairs(listScroll:GetChildren()) do
            if ch:IsA("Frame") then ch:Destroy() end
        end
        UpdateTabsUI()

        task.spawn(function()
            local out = {}
            local tries = st.isRandomFeed and 3 or 1
            for t = 1, tries do
                local queryToRun = (t == 1) and st.activeQuery or pickRandomTopic()
                local raw = ApiSearchFree(queryToRun)
                if mySeq ~= st.searchSeq then return end
                local batch = formatApiBatch(raw, st.isRandomFeed, st.isRandomFeed)
                for _, it in ipairs(batch) do table.insert(out, it) end
                if #out >= 8 then break end
            end
            searchResults = out
            renderList()
        end)
    end

    listScroll:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
        if st.activeTab ~= "BUSCAR" or st.isFetchingMore or #searchResults == 0 then return end
        local maxY = math.max(0, listScroll.AbsoluteCanvasSize.Y - listScroll.AbsoluteWindowSize.Y)
        if maxY > 5 and listScroll.CanvasPosition.Y >= maxY - 90 then
            LoadMoreTracks()
        end
    end)

    loadMoreBtn.MouseButton1Click:Connect(LoadMoreTracks)

    tabBuscar.MouseButton1Click:Connect(function()
        local q = tostring(searchBox.Text or ""):match("^%s*(.-)%s*$")
        if q ~= "" and (q ~= st.lastSearchText or st.isRandomFeed) then
            RunSearch(q)
        elseif st.activeTab == "BUSCAR" then
            searchBox.Text = ""
            RunSearch("")
        else
            st.activeTab = "BUSCAR"
            renderList()
        end
    end)

    tabLikes.MouseButton1Click:Connect(function()
        st.activeTab = "LIKES"
        renderList()
    end)

    tabSaved.MouseButton1Click:Connect(function()
        st.activeTab = "SAVED"
        renderList()
    end)

    searchBtn.MouseButton1Click:Connect(function()
        RunSearch(searchBox.Text)
    end)

    searchBox.FocusLost:Connect(function(enterPressed)
        if enterPressed then
            RunSearch(searchBox.Text)
        end
    end)

    shuffleBtn.MouseButton1Click:Connect(function()
        st.shuffle = not st.shuffle
        UpdateModeButtons()
    end)

    loopBtn.MouseButton1Click:Connect(function()
        st.loop = not st.loop
        musicSound.Looped = st.loop
        UpdateModeButtons()
    end)

    playBtn.MouseButton1Click:Connect(function()
        if st.currentSong then
            local lp = st.currentSong.path or FindLocalMP3(st.currentSong.id)
            local loadedThis = (st.currentSong.isRobloxId and musicSound.SoundId == ("rbxassetid://" .. tostring(st.currentSong.id)))
                or (lp and musicSound:GetAttribute("NINETrackPath") == lp and musicSound.SoundId ~= "")
            if loadedThis then
                if musicSound.IsPlaying then
                    musicSound:Pause()
                else
                    musicSound:Resume()
                    if not musicSound.IsPlaying then musicSound:Play() end
                end
                UpdatePlayerCardUI()
                renderList()
            else
                PlayTrackItem(st.currentSong, st.currentIdx)
            end
        elseif #currentQueue > 0 then
            PlayTrackItem(currentQueue[1], 1)
        end
    end)

    local function stepQueue(dir)
        if #currentQueue == 0 then return end
        local nextI
        if st.shuffle and #currentQueue > 1 then
            repeat
                nextI = math.random(1, #currentQueue)
            until nextI ~= st.currentIdx
        else
            nextI = ((math.max(1, st.currentIdx) - 1 + dir) % #currentQueue) + 1
        end
        PlayTrackItem(currentQueue[nextI], nextI)
    end

    prevBtn.MouseButton1Click:Connect(function() stepQueue(-1) end)
    nextBtn.MouseButton1Click:Connect(function() stepQueue(1) end)

    npDlBtn.MouseButton1Click:Connect(function()
        if st.currentSong and not st.currentSong.isRobloxId then
            DownloadTrackMP3(st.currentSong, false)
        end
    end)

    npHeartBtn.MouseButton1Click:Connect(function()
        if st.currentSong then ToggleFavorite(st.currentSong) end
    end)

    musicSound:GetPropertyChangedSignal("IsPlaying"):Connect(function()
        UpdatePlayerCardUI()
        if renderList then renderList() end
    end)

    musicSound.Ended:Connect(function()
        if st.loop then
            musicSound.TimePosition = 0
            musicSound:Play()
            UpdatePlayerCardUI()
        elseif #currentQueue > 1 then
            stepQueue(1)
        else
            UpdatePlayerCardUI()
            renderList()
        end
    end)

    local dragVol, dragProg = false, false
    local function setVolFromX(px)
        local r = math.clamp((px - volTrack.AbsolutePosition.X) / math.max(1, volTrack.AbsoluteSize.X), 0, 1)
        musicSound.Volume = r
        volFill.Size = UDim2.new(r, 0, 1, 0)
        volKnob.Position = UDim2.new(r, 0, 0.5, 0)
    end
    volHit.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragVol = true
            setVolFromX(i.Position.X)
        end
    end)
    progHit.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            if musicSound.TimeLength > 0 then
                dragProg = true
                local r = math.clamp((i.Position.X - progTrack.AbsolutePosition.X) / math.max(1, progTrack.AbsoluteSize.X), 0, 0.999)
                progFill.Size = UDim2.new(r, 0, 1, 0)
                progKnob.Position = UDim2.new(r, 0, 0.5, 0)
                musicSound.TimePosition = r * musicSound.TimeLength
            end
        end
    end)
    do
        local uisCh = LocalUIS.InputChanged:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
                if dragVol then
                    setVolFromX(i.Position.X)
                elseif dragProg and musicSound.TimeLength > 0 then
                    local r = math.clamp((i.Position.X - progTrack.AbsolutePosition.X) / math.max(1, progTrack.AbsoluteSize.X), 0, 0.999)
                    progFill.Size = UDim2.new(r, 0, 1, 0)
                    progKnob.Position = UDim2.new(r, 0, 0.5, 0)
                end
            end
        end)
        local uisEnd = LocalUIS.InputEnded:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                if dragProg and musicSound.TimeLength > 0 then
                    local r = math.clamp((i.Position.X - progTrack.AbsolutePosition.X) / math.max(1, progTrack.AbsoluteSize.X), 0, 0.999)
                    musicSound.TimePosition = r * musicSound.TimeLength
                end
                dragVol = false
                dragProg = false
            end
        end)
        screenGui.Destroying:Connect(function()
            safeDisconnect(uisCh)
            safeDisconnect(uisEnd)
        end)
    end

    task.spawn(function()
        while screenGui and screenGui.Parent do
            if frame.Visible then
                liveBadge.Visible = musicSound.IsPlaying or (next(st.activeDownloads) ~= nil)
                if not dragProg and musicSound and musicSound.TimeLength > 0 then
                    local ratio = math.clamp(musicSound.TimePosition / musicSound.TimeLength, 0, 1)
                    progFill.Size = UDim2.new(ratio, 0, 1, 0)
                    progKnob.Position = UDim2.new(ratio, 0, 0.5, 0)
                    npTime.Text = fmtSec(musicSound.TimePosition) .. " / " .. fmtSec(musicSound.TimeLength)
                end
            end
            task.wait(0.2)
        end
    end)

    closeBtn.MouseButton1Click:Connect(function()
        frame.Visible = false
        if onVisChange then pcall(onVisChange, false) end
    end)

    UpdateTabsUI()
    UpdatePlayerCardUI()
    RunSearch("")
    frame.Visible = true
    if onVisChange then pcall(onVisChange, true) end

    return {
        open = function()
            frame.Visible = true
            if onVisChange then pcall(onVisChange, true) end
        end,
        close = function()
            frame.Visible = false
            if onVisChange then pcall(onVisChange, false) end
        end,
        toggle = function()
            frame.Visible = not frame.Visible
            if onVisChange then pcall(onVisChange, frame.Visible) end
        end,
        isOpen = function()
            return frame ~= nil and frame.Parent ~= nil and frame.Visible == true
        end,
        setTheme = function(col)
            ApplyThemeToMusicUI(col)
        end,
    }
end

    -- ========================================================================
    -- CONSTRUCCIÓN DE LA INTERFAZ PRINCIPAL (buildGui)
    -- ========================================================================
    function buildGui()
        local ROW_BG = Color3.fromRGB(10, 11, 15)
        local ROW_BORDER = Color3.fromRGB(150, 155, 175)
        local CHIP_BORDER = Color3.fromRGB(165, 170, 190)
        local WHITE = Color3.new(1, 1, 1)
        local INP = Color3.fromRGB(16, 17, 22)
        local ROW_BG_TRANSP = 0.68
        local ROW_HOVER_TRANSP = 0.54
        local CTRL_BG_TRANSP = 0.62
        local function getMutedAccent(tc)
            return (tc or getThemeColor()):Lerp(Color3.new(0, 0, 0), 0.32)
        end
        local GUI_W, GUI_H = 530, 512
        local SIDEBAR_X, SIDEBAR_W, CONTENT_TOP = 12, 126, 94
        local DIVIDER_X = SIDEBAR_X + SIDEBAR_W + 8
        local CONTENT_X = DIVIDER_X + 8

        safeDestroy(CoreGui:FindFirstChild("NINE"))
        safeDestroy(CoreGui:FindFirstChild("NINESpatialMusicUI"))
        local pg = LP:FindFirstChild("PlayerGui")
        if pg then
            safeDestroy(pg:FindFirstChild("NINE"))
            safeDestroy(pg:FindFirstChild("NINESpatialMusicUI"))
        end
        pcall(function()
            local env = (type(getgenv) == "function" and getgenv()) or _G
            env.NINEMusic = false
        end)
        nineMusicCtrl = nil

        gui = Instance.new("ScreenGui")
        gui.Name, gui.ResetOnSpawn, gui.DisplayOrder, gui.IgnoreGuiInset = "NINE", false, 20, true
        pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) end end)
        if not pcall(function() gui.Parent = CoreGui end) then gui.Parent = LP:WaitForChild("PlayerGui") end

        main = Instance.new("Frame", gui)
        main.Size, main.Position = UDim2.new(0, GUI_W, 0, GUI_H), _menuHomePos or UDim2.new(0, 20, 0, 140)
        main.BackgroundColor3, main.BackgroundTransparency, main.BorderSizePixel, main.ClipsDescendants = Color3.new(0, 0, 0), 1, 0, true
        Instance.new("UICorner", main).CornerRadius = UDim.new(0, 18)

        local bgImage = Instance.new("ImageLabel", main)
        bgImage.Name, bgImage.Size, bgImage.ScaleType, bgImage.ZIndex, bgImage.ClipsDescendants = "BackgroundImage", UDim2.fromScale(1, 1), Enum.ScaleType.Crop, 0, true
        bgImage.BackgroundColor3 = Color3.new(0, 0, 0)
        local initBgId = backgroundImages[backgroundIndex] or backgroundImages[1]
        bgImage.BackgroundTransparency, bgImage.Image = 1, "rbxassetid://" .. initBgId
        bgImage.ImageTransparency = backgroundImageTransparency
        Instance.new("UICorner", bgImage).CornerRadius = UDim.new(0, 18)

        mainUIScale = Instance.new("UIScale", main)
        mainUIScale.Scale = uiScaleValue / 100

        local titleFrame = Instance.new("Frame", main)
        titleFrame.Name = "NINETitleHolder"
        titleFrame.Size = UDim2.new(1, -190, 0, 104)
        titleFrame.Position = UDim2.new(0, 95, 0, -2)
        titleFrame.BackgroundTransparency = 1
        titleFrame.BorderSizePixel = 0
        titleFrame.ZIndex = 20
        local titleLabel = Instance.new("ImageLabel", titleFrame)
        titleLabel.Name = "NINETitle"
        titleLabel.Size = UDim2.new(1, -8, 1, -4)
        titleLabel.Position = UDim2.new(0, 4, 0, 2)
        titleLabel.BackgroundTransparency = 1
        titleLabel.Image = "rbxassetid://102707612331004"
        titleLabel.ScaleType = Enum.ScaleType.Fit
        titleLabel.ImageColor3 = Color3.new(1, 1, 1)
        titleLabel.ZIndex = 21
        -- Pulso de escala discreto, sin borde alrededor del título.
        local titleScale = Instance.new("UIScale", titleLabel)
        task.spawn(function()
            while titleLabel.Parent do
                local grow = TS:Create(titleScale, TweenInfo.new(1.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Scale = 1.035})
                grow:Play(); grow.Completed:Wait()
                if not titleLabel.Parent then break end
                local shrink = TS:Create(titleScale, TweenInfo.new(1.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Scale = 1})
                shrink:Play(); shrink.Completed:Wait()
            end
        end)

        local _mCol0 = getThemeColor()
        musicOpenBtn = Instance.new("TextButton", main)
        musicOpenBtn.Name = "MusicOpenBtn"
        musicOpenBtn.Size, musicOpenBtn.Position = UDim2.new(0, 96, 0, 32), UDim2.new(1, -144, 0, 8)
        musicOpenBtn.BackgroundColor3, musicOpenBtn.BackgroundTransparency, musicOpenBtn.BorderSizePixel = Color3.new(1, 1, 1), 0.06, 0
        musicOpenBtn.Text, musicOpenBtn.AutoButtonColor, musicOpenBtn.ClipsDescendants, musicOpenBtn.ZIndex = "", false, true, 200
        Instance.new("UICorner", musicOpenBtn).CornerRadius = UDim.new(0, 11)
        local musicOpenGrad = Instance.new("UIGradient", musicOpenBtn)
        musicOpenGrad.Rotation = 90
        musicOpenGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, _mCol0:Lerp(Color3.fromRGB(55, 60, 72), 0.4)),
            ColorSequenceKeypoint.new(0.45, _mCol0:Lerp(Color3.fromRGB(22, 24, 32), 0.72)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 9, 14)),
        })
        local musicOpenStroke = Instance.new("UIStroke", musicOpenBtn)
        musicOpenStroke.Color, musicOpenStroke.Thickness, musicOpenStroke.Transparency, musicOpenStroke.ApplyStrokeMode = _mCol0:Lerp(WHITE, 0.28), 1.4, 0.08, Enum.ApplyStrokeMode.Border
        applyShimmerToText(musicOpenStroke, 0.75)
        local musicOpenLbl = Instance.new("TextLabel", musicOpenBtn)
        musicOpenLbl.Name, musicOpenLbl.Size, musicOpenLbl.BackgroundTransparency = "MusicOpenLbl", UDim2.fromScale(1, 1), 1
        musicOpenLbl.Text, musicOpenLbl.TextColor3, musicOpenLbl.Font, musicOpenLbl.TextSize, musicOpenLbl.ZIndex = "Music Open", _mCol0:Lerp(WHITE, 0.55), Enum.Font.GothamBlack, 12, 202
        applyShimmerToText(musicOpenLbl, 0.9)
        musicOpenBtn.MouseEnter:Connect(function()
            TS:Create(musicOpenBtn, TweenInfo.new(0.12), { BackgroundTransparency = 0.01 }):Play()
            TS:Create(musicOpenStroke, TweenInfo.new(0.12), { Thickness = 1.75, Transparency = 0.02 }):Play()
        end)
        local function refreshMusicOpenBtnVisual(isOpen)
            if not musicOpenBtn then return end
            local c = getThemeColor()
            local openFlag = isOpen == true
            musicOpenBtn.BackgroundTransparency = openFlag and 0.02 or 0.06
            musicOpenGrad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, c:Lerp(Color3.fromRGB(55, 60, 72), openFlag and 0.28 or 0.4)),
                ColorSequenceKeypoint.new(0.45, c:Lerp(Color3.fromRGB(22, 24, 32), 0.72)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 9, 14)),
            })
            musicOpenStroke.Color = c:Lerp(WHITE, 0.28)
            musicOpenStroke.Thickness = openFlag and 1.7 or 1.4
            musicOpenStroke.Transparency = openFlag and 0.02 or 0.08
            local sg = musicOpenStroke:FindFirstChildOfClass("UIGradient")
            if sg then
                sg.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, c),
                    ColorSequenceKeypoint.new(0.45, c:Lerp(WHITE, 0.85)),
                    ColorSequenceKeypoint.new(0.5, WHITE),
                    ColorSequenceKeypoint.new(0.55, c:Lerp(WHITE, 0.85)),
                    ColorSequenceKeypoint.new(1, c),
                })
            end
            musicOpenLbl.TextColor3 = c:Lerp(WHITE, 0.55)
        end

        updateMusicThemeColors = function(color)
            local isOpen = nineMusicCtrl and nineMusicCtrl.isOpen()
            refreshMusicOpenBtnVisual(isOpen)
            if nineMusicCtrl and nineMusicCtrl.setTheme then
                pcall(nineMusicCtrl.setTheme, color)
            end
        end

        musicOpenBtn.MouseLeave:Connect(function()
            local isOpen = nineMusicCtrl and nineMusicCtrl.isOpen()
            TS:Create(musicOpenBtn, TweenInfo.new(0.12), { BackgroundTransparency = isOpen and 0.02 or 0.06 }):Play()
            TS:Create(musicOpenStroke, TweenInfo.new(0.12), { Thickness = isOpen and 1.7 or 1.4, Transparency = isOpen and 0.02 or 0.08 }):Play()
        end)

        musicOpenBtn.MouseButton1Click:Connect(function()
            if not nineMusicCtrl then
                local ok, ctrl = pcall(createNINESpatialMusicPlayer, function(isOpen)
                    refreshMusicOpenBtnVisual(isOpen)
                end)
                if ok and type(ctrl) == "table" then
                    nineMusicCtrl = ctrl
                    refreshMusicOpenBtnVisual(ctrl.isOpen())
                else
                    warn("[NINE MUSIC] Could not launch NINE Spatial Music: " .. tostring(ctrl))
                end
            else
                nineMusicCtrl.toggle()
            end
        end)

        local closeBtn = Instance.new("TextButton", main)
        closeBtn.Size, closeBtn.Position = UDim2.new(0, 32, 0, 32), UDim2.new(1, -42, 0, 8)
        closeBtn.BackgroundColor3, closeBtn.BackgroundTransparency, closeBtn.BorderSizePixel = Color3.fromRGB(30, 30, 35), 0.6, 0
        closeBtn.Text, closeBtn.TextColor3, closeBtn.Font, closeBtn.TextSize, closeBtn.AutoButtonColor, closeBtn.ZIndex = "−", WHITE, Enum.Font.GothamBold, 26, false, 200
        Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)
        closeBtn.MouseEnter:Connect(function() TS:Create(closeBtn, TweenInfo.new(0.12), { BackgroundColor3 = getThemeColor() }):Play() end)
        closeBtn.MouseLeave:Connect(function() TS:Create(closeBtn, TweenInfo.new(0.12), { BackgroundColor3 = Color3.fromRGB(30, 30, 35) }):Play() end)

        miniBtn = Instance.new("TextButton", gui)
        miniBtn.Name = "NINEMiniBtn"
        miniBtn.BackgroundColor3, miniBtn.BackgroundTransparency, miniBtn.BorderSizePixel = Color3.fromRGB(10, 11, 16), 0.14, 0
        miniBtn.Text, miniBtn.TextColor3, miniBtn.AutoButtonColor, miniBtn.Visible, miniBtn.ZIndex = "", selectedColor, false, false, 20
        miniBtn.ClipsDescendants = true
        local miniCorner = Instance.new("UICorner", miniBtn)
        miniCorner.CornerRadius = UDim.new(0, 15)
        local miniStroke = Instance.new("UIStroke", miniBtn)
        miniStroke.Color, miniStroke.Thickness, miniStroke.Transparency, miniStroke.ApplyStrokeMode = Color3.fromRGB(80, 83, 90), 1, 1, Enum.ApplyStrokeMode.Border
        local miniLetter = Instance.new("TextLabel", miniBtn)
        miniLetter.Name, miniLetter.Size, miniLetter.Position, miniLetter.BackgroundTransparency, miniLetter.Text = "MiniLetter", UDim2.new(1, -12, 0, 18), UDim2.new(0, 6, 0, 7), 1, "NINE"
        miniLetter.TextColor3, miniLetter.Font, miniLetter.TextSize, miniLetter.Visible, miniLetter.ZIndex = getThemeColor(), Enum.Font.GothamBlack, 14, false, 22
        local miniSub = Instance.new("TextLabel", miniBtn)
        miniSub.Name, miniSub.Size, miniSub.Position, miniSub.BackgroundTransparency = "MiniSub", UDim2.new(1, -12, 0, 12), UDim2.new(0, 6, 1, -16), 1
        miniSub.Text, miniSub.TextColor3, miniSub.Font, miniSub.TextSize, miniSub.Visible, miniSub.ZIndex = "TAP TO OPEN", getThemeColor():Lerp(WHITE, 0.55), Enum.Font.GothamBold, 8, false, 22
        local menuIcon = Instance.new("ImageLabel", miniBtn)
        menuIcon.Name = "NINEMenuIcon"
        menuIcon.BackgroundTransparency = 1
        menuIcon.Image = "rbxassetid://102707612331004"
        menuIcon.ScaleType = Enum.ScaleType.Fit
        menuIcon.Size = UDim2.new(0, 54, 0, 54)
        menuIcon.AnchorPoint = Vector2.new(0.5, 0.5)
        menuIcon.Position = UDim2.fromScale(0.5, 0.5)
        menuIcon.ZIndex = 23
        menuIcon.ImageColor3 = Color3.new(1, 1, 1)
        local miniGrad = Instance.new("UIGradient", miniBtn)
        miniGrad.Enabled = false
        miniBtn.BackgroundColor3 = Color3.fromRGB(105, 108, 115)
        miniBtn.BackgroundTransparency = 0.08
        miniGrad.Rotation = 90

        applyMiniBtnLayout = function()
            if not miniBtn or not miniBtn.Parent then return end
            local col = getThemeColor()
            miniBtn.Rotation = 0
            miniBtn.Size = UDim2.new(0, 94, 0, 62)
            miniCorner.CornerRadius = UDim.new(0, 17)
            miniBtn.BackgroundColor3 = Color3.fromRGB(105, 108, 115)
            miniBtn.BackgroundTransparency = 0.08
            menuIcon.Size = UDim2.new(0, 54, 0, 54)
            menuIcon.Position = UDim2.fromScale(0.5, 0.5)
            miniStroke.Color = Color3.fromRGB(80, 83, 90)
            miniStroke.Transparency = 1
            miniStroke.Thickness = 1
            miniStroke.Transparency = 0.08
            miniBtn.BackgroundColor3 = Color3.new(1, 1, 1)
            miniBtn.BackgroundTransparency = 0.06
            miniGrad.Enabled = true
            miniGrad.Rotation = 90
            miniGrad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, col:Lerp(Color3.fromRGB(55, 60, 72), 0.4)),
                ColorSequenceKeypoint.new(0.45, col:Lerp(Color3.fromRGB(22, 24, 32), 0.72)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 9, 14)),
            })
            miniBtn.BackgroundColor3 = Color3.fromRGB(105, 108, 115)

            if type(miniBtnPos) == "table" and (miniBtnPos.XOffset or miniBtnPos.XScale) then
                miniBtn.AnchorPoint = Vector2.new(0, 0)
                miniBtn.Position = UDim2.new(miniBtnPos.XScale or 0, miniBtnPos.XOffset or 14, miniBtnPos.YScale or 0, miniBtnPos.YOffset or 120)
                _clampAbsPos(miniBtn, miniBtn.Size.X.Offset, miniBtn.Size.Y.Offset)
            else
                miniBtn.AnchorPoint = Vector2.new(0, 0.5)
                miniBtn.Position = UDim2.new(0, 14, 0.44, 0)
            end
        end
        applyMiniBtnLayout()
        local miniPulseScale = Instance.new("UIScale", miniBtn)
        miniPulseScale.Scale = 1
        task.spawn(function()
            while miniBtn.Parent do
                local up = TS:Create(miniPulseScale, TweenInfo.new(0.85, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Scale = 1.035})
                up:Play(); up.Completed:Wait()
                if not miniBtn.Parent then break end
                local down = TS:Create(miniPulseScale, TweenInfo.new(0.85, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Scale = 1})
                down:Play(); down.Completed:Wait()
            end
        end)

        local slideTween = nil
        local function getDefaultMenuPos()
            local vp = (Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize) or Vector2.new(1280, 720)
            local s = (mainUIScale and mainUIScale.Scale > 0) and mainUIScale.Scale or 0.68
            local maxX = math.max(8, vp.X - GUI_W * s - 8)
            local targetX = _clamp(_floor(vp.X * 0.12), 8, maxX)
            local maxY = math.max(12, vp.Y - GUI_H * s - 12)
            local minY = math.min(64, maxY)
            local targetY = _clamp(_floor((vp.Y - GUI_H * s) * 0.40), minY, maxY)
            return UDim2.new(0, targetX, 0, targetY)
        end

        local function getSafeMenuPos()
            local vp = (Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize) or Vector2.new(1280, 720)
            local s = (mainUIScale and mainUIScale.Scale > 0) and mainUIScale.Scale or 1
            local pos = _menuHomePos or getDefaultMenuPos()
            local x = _clamp(pos.X.Scale * vp.X + pos.X.Offset, 8, math.max(8, vp.X - GUI_W * s - 8))
            local y = _clamp(pos.Y.Scale * vp.Y + pos.Y.Offset, 8, math.max(8, vp.Y - GUI_H * s - 8))
            return UDim2.new(0, _floor(x + 0.5), 0, _floor(y + 0.5))
        end

        if main then
            main.Position = getSafeMenuPos()
            _menuHomePos = main.Position
        end

        local menuAnimToken = 0
        local menuOpenScale = main and main:FindFirstChildOfClass("UIScale")
        showGui = function()
            if slideTween then pcall(function() slideTween:Cancel() end); slideTween = nil end
            if not main or not miniBtn or not gui then return end
            menuAnimToken += 1
            local token = menuAnimToken
            local targetPos = getSafeMenuPos()
            gui.Enabled, main.Visible, miniBtn.Visible = true, true, false
            main.Position = UDim2.new(targetPos.X.Scale, targetPos.X.Offset, targetPos.Y.Scale, targetPos.Y.Offset + 24)
            _menuHomePos = targetPos
            if menuOpenScale then menuOpenScale.Scale = 0.94 end
            local move = TS:Create(main, TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = targetPos})
            slideTween = move
            move:Play()
            if menuOpenScale then
                TS:Create(menuOpenScale, TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
            end
            move.Completed:Connect(function()
                if menuAnimToken == token then slideTween = nil end
            end)
        end

        hideGui = function()
            if slideTween then pcall(function() slideTween:Cancel() end) end
            if not main or not main.Visible then return end
            menuAnimToken += 1
            local token = menuAnimToken
            local offPos = UDim2.new(0, -GUI_W - 30, main.Position.Y.Scale, main.Position.Y.Offset)
            local move = TS:Create(main, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Position = offPos})
            slideTween = move
            move:Play()
            if menuOpenScale then
                TS:Create(menuOpenScale, TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Scale = 0.94}):Play()
            end
            move.Completed:Connect(function()
                if menuAnimToken ~= token then return end
                main.Visible, miniBtn.Visible, slideTween = false, true, nil
                if menuOpenScale then menuOpenScale.Scale = 1 end
                main.Position = getSafeMenuPos()
            end)
        end
        closeBtn.MouseButton1Click:Connect(hideGui)

        do
            local dragging, hasMoved, dragStart, startAbsX, startAbsY, movedDist, activeInput = false, false, nil, 0, 0, 0, nil
            miniBtn.InputBegan:Connect(function(inp)
                if inp.UserInputType ~= Enum.UserInputType.MouseButton1 and inp.UserInputType ~= Enum.UserInputType.Touch then return end
                if dragging then return end
                local absPos = miniBtn.AbsolutePosition
                startAbsX, startAbsY = absPos.X, absPos.Y
                activeInput, dragging, hasMoved, movedDist, dragStart = inp, true, false, 0, inp.Position
            end)
            UIS.InputChanged:Connect(function(inp)
                if not dragging or not activeInput then return end
                if inp ~= activeInput and not (activeInput.UserInputType == Enum.UserInputType.MouseButton1 and inp.UserInputType == Enum.UserInputType.MouseMovement) then return end
                local delta = inp.Position - dragStart
                movedDist = delta.Magnitude
                if movedDist > 6 then hasMoved = true end
                if hasMoved and not uiLocked then
                    miniBtn.AnchorPoint = Vector2.new(0, 0)
                    miniBtn.Position = UDim2.new(0, startAbsX + delta.X, 0, startAbsY + delta.Y)
                    _clampAbsPos(miniBtn, miniBtn.Size.X.Offset, miniBtn.Size.Y.Offset)
                end
            end)
            UIS.InputEnded:Connect(function(inp)
                if not dragging or inp ~= activeInput then return end
                if inp.UserInputType ~= Enum.UserInputType.MouseButton1 and inp.UserInputType ~= Enum.UserInputType.Touch then return end
                if movedDist <= (uiLocked and 20 or 6) then
                    showGui()
                elseif not uiLocked and hasMoved then
                    miniBtnPos = serializePos(miniBtn.Position)
                    pcall(saveAllSettings)
                end
                dragging, hasMoved, activeInput, movedDist = false, false, nil, 0
            end)
        end

        -- Navegación por pestañas en barra lateral izquierda (Speed / Combat / Steal / Visual / Config)
        local tabContent = Instance.new("Frame", main)
        tabContent.Size, tabContent.Position, tabContent.BackgroundTransparency, tabContent.ClipsDescendants, tabContent.ZIndex = UDim2.new(1, -(CONTENT_X + 10), 1, -(CONTENT_TOP + 12)), UDim2.new(0, CONTENT_X, 0, CONTENT_TOP), 1, true, 5

        local tabs = { "Speed", "Combat", "Steal", "Visual", "Config" }
        local contentPages = {}
        for i, name in ipairs(tabs) do
            local page = Instance.new("ScrollingFrame", tabContent)
            page.Size, page.BackgroundColor3, page.BackgroundTransparency, page.BorderSizePixel = UDim2.fromScale(1, 1), Color3.fromRGB(5, 5, 8), 1.00, 0
            page.ClipsDescendants, page.ScrollBarThickness, page.ScrollBarImageColor3, page.ScrollBarImageTransparency = true, 2, Color3.fromRGB(30, 30, 35), 0.3
            page.CanvasSize, page.AutomaticCanvasSize, page.ScrollingDirection, page.ZIndex, page.Visible = UDim2.new(), Enum.AutomaticSize.Y, Enum.ScrollingDirection.Y, 6, (i == 1)
            Instance.new("UICorner", page).CornerRadius = UDim.new(0, 14)
            local layout = Instance.new("UIListLayout", page)
            layout.SortOrder, layout.Padding, layout.HorizontalAlignment = Enum.SortOrder.LayoutOrder, UDim.new(0, 6), Enum.HorizontalAlignment.Center
            local pad = Instance.new("UIPadding", page)
            pad.PaddingLeft, pad.PaddingRight, pad.PaddingTop, pad.PaddingBottom = UDim.new(0, 6), UDim.new(0, 6), UDim.new(0, 4), UDim.new(0, 20)
            contentPages[name] = page
        end

        local sidebar = Instance.new("Frame", main)
        sidebar.Name, sidebar.Size, sidebar.Position = "NINESidebar", UDim2.new(0, SIDEBAR_W, 1, -(CONTENT_TOP + 12)), UDim2.new(0, SIDEBAR_X, 0, CONTENT_TOP)
        sidebar.BackgroundTransparency, sidebar.BorderSizePixel, sidebar.ZIndex = 1, 0, 60
        local sbLayout = Instance.new("UIListLayout", sidebar)
        sbLayout.SortOrder, sbLayout.FillDirection, sbLayout.HorizontalAlignment, sbLayout.VerticalAlignment, sbLayout.Padding = Enum.SortOrder.LayoutOrder, Enum.FillDirection.Vertical, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Top, UDim.new(0, 7)

        local sidebarDivider = Instance.new("Frame", main)
        sidebarDivider.Name, sidebarDivider.Size, sidebarDivider.Position = "NINESidebarDivider", UDim2.new(0, 1, 1, -(CONTENT_TOP + 14)), UDim2.new(0, DIVIDER_X, 0, CONTENT_TOP + 2)
        sidebarDivider.BackgroundColor3, sidebarDivider.BackgroundTransparency, sidebarDivider.BorderSizePixel, sidebarDivider.ZIndex = WHITE, 0.82, 0, 20

        local navCur = 1
        local navTabBtns = {}
        local function refreshSidebarTabs()
            local col = getThemeColor()
            for k, entry in ipairs(navTabBtns) do
                local active = (k == navCur)
                entry.btn.BackgroundColor3 = active and Color3.fromRGB(20, 21, 28) or Color3.fromRGB(11, 12, 16)
                entry.btn.BackgroundTransparency = active and 0.45 or 0.72
                entry.lbl.TextColor3 = active and WHITE or Color3.fromRGB(195, 198, 210)
                entry.stroke.Color = active and col or Color3.fromRGB(150, 155, 175)
                entry.stroke.Thickness = active and 1.4 or 1
                entry.stroke.Transparency = active and 0.12 or 0.65
                entry.bar.Visible = active
                entry.bar.BackgroundColor3 = col
            end
        end

        local function selectTab(idx)
            idx = ((idx - 1) % #tabs) + 1
            navCur = idx
            for _, pgFrame in pairs(contentPages) do pgFrame.Visible = false end
            if contentPages[tabs[idx]] then contentPages[tabs[idx]].Visible = true end
            refreshSidebarTabs()
        end

        for k, nm in ipairs(tabs) do
            local btn = Instance.new("TextButton", sidebar)
            btn.Name = "Tab_" .. nm
            btn.Size = UDim2.new(1, 0, 0, 46)
            btn.BackgroundColor3, btn.BackgroundTransparency, btn.BorderSizePixel = Color3.fromRGB(11, 12, 16), 0.72, 0
            btn.Text, btn.AutoButtonColor, btn.LayoutOrder, btn.ZIndex = "", false, k, 62
            Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 12)

            local st = Instance.new("UIStroke", btn)
            st.Color, st.Thickness, st.Transparency, st.ApplyStrokeMode = Color3.fromRGB(150, 155, 175), 1, 0.65, Enum.ApplyStrokeMode.Border

            local bar = Instance.new("Frame", btn)
            bar.Name, bar.Size, bar.AnchorPoint, bar.Position = "ActiveBar", UDim2.new(0, 3, 0, 20), Vector2.new(0, 0.5), UDim2.new(0, 9, 0.5, 0)
            bar.BackgroundColor3, bar.BorderSizePixel, bar.Visible, bar.ZIndex = getThemeColor(), 0, (k == 1), 63
            Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

            local lbl = Instance.new("TextLabel", btn)
            lbl.Name, lbl.Size, lbl.Position, lbl.BackgroundTransparency = "TabLabel", UDim2.new(1, -22, 1, 0), UDim2.new(0, 14, 0, 0), 1
            lbl.Text, lbl.TextColor3, lbl.Font, lbl.TextSize, lbl.TextXAlignment, lbl.ZIndex = nm:upper(), WHITE, Enum.Font.GothamBold, 14, Enum.TextXAlignment.Center, 64
            lbl.TextStrokeColor3, lbl.TextStrokeTransparency = Color3.new(0, 0, 0), 0.5

            navTabBtns[k] = { btn = btn, lbl = lbl, stroke = st, bar = bar }
            btn.MouseEnter:Connect(function()
                if navCur ~= k then
                    TS:Create(btn, TweenInfo.new(0.12), { BackgroundTransparency = 0.56 }):Play()
                    TS:Create(lbl, TweenInfo.new(0.12), { TextColor3 = WHITE }):Play()
                end
            end)
            btn.MouseLeave:Connect(function()
                if navCur ~= k then
                    TS:Create(btn, TweenInfo.new(0.12), { BackgroundTransparency = 0.72 }):Play()
                    TS:Create(lbl, TweenInfo.new(0.12), { TextColor3 = Color3.fromRGB(195, 198, 210) }):Play()
                end
            end)
            btn.Activated:Connect(function()
                selectTab(k)
            end)
        end
        selectTab(1)
        table.insert(themeToggleRegistry, refreshSidebarTabs)

        -- Constructores de filas y controles
        local pageCounters = {}
        local function nextOrder(page)
            pageCounters[page] = (pageCounters[page] or 0) + 1
            return pageCounters[page]
        end

        local function mkSect(page, txt)
            local f = Instance.new("Frame", page)
            f.Size, f.BackgroundTransparency, f.BorderSizePixel, f.LayoutOrder, f.ZIndex = UDim2.new(1, 0, 0, 30), 1, 0, nextOrder(page), 7
            local l = Instance.new("TextLabel", f)
            l.Name, l.Size, l.Position, l.BackgroundTransparency = "SectTitle", UDim2.new(1, -16, 1, 0), UDim2.new(0, 8, 0, 0), 1
            l.Text, l.TextColor3, l.Font, l.TextSize, l.TextXAlignment = txt:upper(), getThemeColor(), Enum.Font.GothamBold, 16, Enum.TextXAlignment.Left
            l.TextStrokeColor3, l.TextStrokeTransparency, l.ZIndex = Color3.new(0, 0, 0), 0.45, 8
            local line = Instance.new("Frame", f)
            line.Size, line.Position, line.BackgroundColor3, line.BackgroundTransparency, line.BorderSizePixel, line.ZIndex = UDim2.new(1, -24, 0, 1), UDim2.new(0, 12, 1, -4), WHITE, 0.78, 0, 8
            return f
        end

        local function mkRow(page, h)
            local f = Instance.new("Frame", page)
            f.Size, f.BackgroundColor3, f.BackgroundTransparency, f.BorderSizePixel, f.LayoutOrder, f.ZIndex = UDim2.new(1, -4, 0, h or 40), ROW_BG, ROW_BG_TRANSP, 0, nextOrder(page), 7
            Instance.new("UICorner", f).CornerRadius = UDim.new(0, 10)
            local rs = Instance.new("UIStroke", f)
            rs.Color, rs.Thickness, rs.Transparency = ROW_BORDER, 1, 0.72
            f.MouseEnter:Connect(function() TS:Create(f, TweenInfo.new(0.1), { BackgroundColor3 = Color3.fromRGB(22, 23, 30), BackgroundTransparency = ROW_HOVER_TRANSP }):Play() end)
            f.MouseLeave:Connect(function() TS:Create(f, TweenInfo.new(0.1), { BackgroundColor3 = ROW_BG, BackgroundTransparency = ROW_BG_TRANSP }):Play() end)
            return f
        end

        local function mkLabel(row, txt)
            local l = Instance.new("TextLabel", row)
            l.Size, l.Position, l.BackgroundTransparency = UDim2.new(0.56, 0, 1, 0), UDim2.new(0, 11, 0, 0), 1
            l.Text, l.TextColor3, l.Font, l.TextSize, l.TextXAlignment, l.TextTruncate = txt, WHITE, Enum.Font.GothamBold, 16, Enum.TextXAlignment.Left, Enum.TextTruncate.AtEnd
            l.TextStrokeColor3, l.TextStrokeTransparency, l.ZIndex = Color3.new(0, 0, 0), 0.45, 8
            return l
        end

        local function mkPill(row, offset)
            local pill = Instance.new("Frame", row)
            pill.Name, pill.Size, pill.AnchorPoint, pill.Position = "Track", UDim2.new(0, 44, 0, 22), Vector2.new(0.5, 0.5), UDim2.new(1, -(offset or 36), 0.5, 0)
            pill.BackgroundColor3, pill.BackgroundTransparency, pill.BorderSizePixel, pill.ZIndex = Color3.fromRGB(14, 15, 20), 0.55, 0, 8
            Instance.new("UICorner", pill).CornerRadius = UDim.new(0, 11)
            local stroke = Instance.new("UIStroke", pill)
            stroke.Color, stroke.Thickness, stroke.Transparency, stroke.Name = ROW_BORDER, 1, 0.45, "PillStroke"
            local dot = Instance.new("Frame", pill)
            dot.Name, dot.Size, dot.Position, dot.BackgroundColor3, dot.BorderSizePixel, dot.ZIndex = "Knob", UDim2.new(0, 16, 0, 16), UDim2.new(0, 3, 0.5, -8), Color3.fromRGB(210, 215, 225), 0, 9
            Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
            local shine = Instance.new("Frame", dot)
            shine.Name, shine.Size, shine.Position, shine.BackgroundColor3, shine.BackgroundTransparency, shine.BorderSizePixel, shine.ZIndex = "Shine", UDim2.new(1, -6, 0, 4), UDim2.new(0, 3, 0, 2), WHITE, 0.72, 0, 10
            Instance.new("UICorner", shine).CornerRadius = UDim.new(0, 4)
            return pill, dot
        end

        local function animPill(pill, dot, on)
            local col = getThemeColor()
            local dotOnColor = (backgroundIndex == 1) and Color3.fromRGB(108, 112, 124) or WHITE
            local info = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
            TS:Create(dot, info, { Position = on and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8), BackgroundColor3 = on and dotOnColor or Color3.fromRGB(210, 215, 225) }):Play()
            TS:Create(pill, info, { BackgroundColor3 = on and col or Color3.fromRGB(14, 15, 20), BackgroundTransparency = on and 0.08 or 0.55 }):Play()
            local st = pill:FindFirstChildOfClass("UIStroke")
            if st then TS:Create(st, info, { Color = on and col or ROW_BORDER, Transparency = on and 0.15 or 0.45 }):Play() end
        end

        local function mkKeyButton(parent, kbEntry)
            local btn = Instance.new("TextButton", parent)
            btn.Size, btn.Position = UDim2.new(0, 108, 0, 24), UDim2.new(1, -116, 0.5, -12)
            btn.BackgroundColor3, btn.BackgroundTransparency, btn.BorderSizePixel = INP, CTRL_BG_TRANSP, 0
            btn.Text = (kbEntry.gp and kbEntry.gp.Name) or (kbEntry.kb and kbEntry.kb.Name) or "None"
            btn.TextColor3, btn.Font, btn.TextSize, btn.TextStrokeColor3, btn.TextStrokeTransparency, btn.ZIndex, btn.AutoButtonColor = WHITE, Enum.Font.GothamBold, 11, Color3.new(0, 0, 0), 0.5, 8, false
            Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)
            local bs = Instance.new("UIStroke", btn)
            bs.Color, bs.Thickness, bs.Transparency, bs.ApplyStrokeMode = CHIP_BORDER, 1, 0.62, Enum.ApplyStrokeMode.Border

            local li, lc, pv, listenStart = false, nil, btn.Text, 0
            local function cancelListen()
                li, _anyKeyListening = false, false
                safeDisconnect(lc); lc = nil
                btn.Text, btn.TextColor3 = pv, WHITE
            end
            btn.Activated:Connect(function()
                if li then cancelListen(); return end
                pv, li, _anyKeyListening, listenStart = btn.Text, true, true, _tick()
                btn.Text = "..."
                lc = UIS.InputBegan:Connect(function(inp)
                    if not li then return end
                    if inp.KeyCode == Enum.KeyCode.Escape then cancelListen(); return end
                    local isGp = isGamepadInput(inp)
                    if (isGp and _tick() - listenStart < 0.15) or not isBindableInput(inp) then return end
                    li, _anyKeyListening = false, false
                    safeDisconnect(lc); lc = nil
                    assignUniqueKeybind(kbEntry, inp.KeyCode, isGp)
                    pv = (kbEntry.gp and kbEntry.gp.Name) or (kbEntry.kb and kbEntry.kb.Name) or "None"
                    btn.Text, btn.TextColor3 = pv, WHITE
                end)
            end)
            table.insert(keyButtonRefs, { btn = btn, entry = kbEntry })
            return btn
        end

        local function mkToggle(page, txt, cb, kbEntry)
            local row = mkRow(page, 38)
            mkLabel(row, txt)
            if kbEntry then
                local kbBtn = mkKeyButton(row, kbEntry)
                if kbEntry == KB.AutoLeft or kbEntry == KB.AutoRight then
                    kbBtn.Size, kbBtn.Position = UDim2.new(0, 70, 0, 24), UDim2.new(1, -142, 0.5, -12)
                else
                    kbBtn.Size, kbBtn.Position = UDim2.new(0, 74, 0, 24), UDim2.new(1, -142, 0.5, -12)
                end
            end
            local pill, dot = mkPill(row, 36)
            local on = false
            local function sv(s) on = s == true; animPill(pill, dot, on) end
            table.insert(themeToggleRegistry, function() animPill(pill, dot, on) end)
            local clk = Instance.new("TextButton", pill)
            clk.Size, clk.BackgroundTransparency, clk.Text, clk.AutoButtonColor, clk.ZIndex = UDim2.fromScale(1, 1), 1, "", false, 10
            clk.MouseButton1Click:Connect(function()
                on = not on
                sv(on)
                if cb then pcall(cb, on) end
            end)
            return sv, row
        end

        local function mkBox(parent, default, w, xOff, cb)
            local tb = Instance.new("TextBox", parent)
            local bw = w or 52
            tb.Size, tb.Position = UDim2.new(0, bw, 0, 26), UDim2.new(1, -math.max(xOff or 56, bw + 12), 0.5, -13)
            tb.BackgroundColor3, tb.BackgroundTransparency, tb.BorderSizePixel = INP, CTRL_BG_TRANSP, 0
            tb.Text, tb.TextColor3, tb.Font, tb.TextSize, tb.TextStrokeColor3, tb.TextStrokeTransparency, tb.ClearTextOnFocus, tb.ZIndex = tostring(default), WHITE, Enum.Font.GothamMedium, 15, Color3.new(0, 0, 0), 0.5, false, 8
            Instance.new("UICorner", tb).CornerRadius = UDim.new(0, 7)
            local bs = Instance.new("UIStroke", tb)
            bs.Color, bs.Thickness, bs.Transparency, bs.ApplyStrokeMode = CHIP_BORDER, 1, 0.62, Enum.ApplyStrokeMode.Border
            tb.Focused:Connect(function() TS:Create(bs, TweenInfo.new(0.12), { Color = getThemeColor(), Transparency = 0 }):Play() end)
            tb.FocusLost:Connect(function()
                TS:Create(bs, TweenInfo.new(0.12), { Color = CHIP_BORDER, Transparency = 0.62 }):Play()
                if cb then
                    local n = tonumber(tb.Text)
                    if n then cb(n); pcall(saveAllSettings) else tb.Text = tostring(default) end
                end
            end)
            return tb
        end

        local function mkStepper(parent, value, minV, maxV, step, decimals, cb)
            local container = Instance.new("Frame", parent)
            container.Size, container.Position, container.BackgroundTransparency, container.ZIndex = UDim2.new(0, 118, 0, 26), UDim2.new(1, -126, 0.5, -13), 1, 8
            local cur = value
            local function fmt(v)
                return (decimals and decimals > 0) and string.format("%." .. decimals .. "f", v) or tostring(_floor(v + 0.5))
            end
            local function mkNavChip(txt, xpos)
                local c = Instance.new("TextButton", container)
                c.Size, c.Position, c.BackgroundColor3, c.BackgroundTransparency, c.BorderSizePixel = UDim2.new(0, 26, 0, 26), xpos, INP, CTRL_BG_TRANSP, 0
                c.Text, c.TextColor3, c.Font, c.TextSize, c.TextStrokeColor3, c.TextStrokeTransparency, c.AutoButtonColor, c.ZIndex = txt, WHITE, Enum.Font.GothamBold, 16, Color3.new(0, 0, 0), 0.5, false, 9
                Instance.new("UICorner", c).CornerRadius = UDim.new(0, 7)
                local st = Instance.new("UIStroke", c); st.Color, st.Thickness, st.Transparency, st.ApplyStrokeMode = getMutedAccent(), 1, 0.32, Enum.ApplyStrokeMode.Border
                return c, st
            end
            local minusBtn, minusStroke = mkNavChip("-", UDim2.new(0, 0, 0, 0))
            local valBox = Instance.new("Frame", container)
            valBox.Size, valBox.Position, valBox.BackgroundColor3, valBox.BackgroundTransparency, valBox.BorderSizePixel, valBox.ZIndex = UDim2.new(0, 56, 0, 26), UDim2.new(0.5, -28, 0, 0), INP, CTRL_BG_TRANSP, 0, 9
            Instance.new("UICorner", valBox).CornerRadius = UDim.new(0, 7)
            local valStroke = Instance.new("UIStroke", valBox); valStroke.Color, valStroke.Thickness, valStroke.Transparency = getThemeColor(), 1.2, 0.08
            local valLbl = Instance.new("TextBox", valBox)
            valLbl.Size, valLbl.BackgroundTransparency, valLbl.ZIndex = UDim2.fromScale(1, 1), 1, 10
            valLbl.Text, valLbl.Font, valLbl.TextSize, valLbl.TextStrokeColor3, valLbl.TextStrokeTransparency, valLbl.ClearTextOnFocus = fmt(cur), Enum.Font.GothamMedium, 15, Color3.new(0, 0, 0), 0.5, false
            valLbl.TextXAlignment = Enum.TextXAlignment.Center
            valLbl.TextColor3 = getThemeColor():Lerp(WHITE, 0.3)
            local plusBtn, plusStroke = mkNavChip("+", UDim2.new(1, -26, 0, 0))
            table.insert(themeToggleRegistry, function()
                local tc = getThemeColor()
                local muted = getMutedAccent(tc)
                valLbl.TextColor3 = tc:Lerp(WHITE, 0.3)
                valStroke.Color = tc
                minusStroke.Color = muted
                plusStroke.Color = muted
            end)
            local function setVal(v, fire)
                cur = _clamp(v, minV, maxV)
                valLbl.Text = fmt(cur)
                if fire and cb then cb(cur) end
            end
            valLbl.Focused:Connect(function()
                TS:Create(valStroke, TweenInfo.new(0.12), { Color = WHITE, Transparency = 0 }):Play()
            end)
            valLbl.FocusLost:Connect(function()
                TS:Create(valStroke, TweenInfo.new(0.12), { Color = getThemeColor(), Transparency = 0.08 }):Play()
                local n = tonumber(valLbl.Text)
                if n then
                    local nextV = (decimals and decimals > 0) and n or _floor(n + 0.5)
                    setVal(nextV, true)
                    pcall(saveAllSettings)
                else
                    valLbl.Text = fmt(cur)
                end
            end)
            minusBtn.MouseButton1Click:Connect(function() setVal(cur - step, true) end)
            plusBtn.MouseButton1Click:Connect(function() setVal(cur + step, true) end)
            return setVal
        end

        local function attachExpandArrow(row, xOff, subRows, styled)
            local arrow = Instance.new("TextButton", row)
            local aw = (styled == false) and 26 or 30
            arrow.Size, arrow.Position = UDim2.new(0, aw, 0, 26), UDim2.new(1, xOff, 0.5, -13)
            arrow.BackgroundColor3, arrow.BackgroundTransparency, arrow.BorderSizePixel = INP, CTRL_BG_TRANSP, 0
            arrow.Text, arrow.TextColor3, arrow.Font, arrow.TextSize, arrow.TextStrokeColor3, arrow.TextStrokeTransparency, arrow.AutoButtonColor, arrow.ZIndex = "▼", WHITE, Enum.Font.GothamBold, 11, Color3.new(0, 0, 0), 0.5, false, 10
            Instance.new("UICorner", arrow).CornerRadius = UDim.new(0, 7)
            local st = Instance.new("UIStroke", arrow); st.Color, st.Thickness, st.Transparency, st.ApplyStrokeMode = getMutedAccent(), 1, 0.32, Enum.ApplyStrokeMode.Border
            table.insert(themeToggleRegistry, function()
                st.Color = getMutedAccent()
            end)
            local open = false
            arrow.MouseButton1Click:Connect(function()
                open = not open
                for _, r in ipairs(subRows) do r.Visible = open end
                arrow.Text = open and "▲" or "▼"
            end)
            return arrow
        end

        -- ==================== PESTAÑA SPEED ====================
        local speedPage = contentPages["Speed"]
        mkSect(speedPage, "Auto Carry")
        setAutoCarrySpeedVisual = mkToggle(speedPage, "Auto Carry Speed", function(on) _G.NINESetAutoCarrySpeed(on); saveAllSettings() end)
        setAutoCarrySoftVisual = mkToggle(speedPage, "Auto Carry Soft", function(on) _G.NINESetAutoCarrySoft(on); saveAllSettings() end)

        mkSect(speedPage, "Speed Settings")
        local function mkSpeedPairRow(title, leftCap, rightCap, leftVal, rightVal, leftCb, rightCb)
            local row = mkRow(speedPage, 70)
            local tl = Instance.new("TextLabel", row)
            tl.Size, tl.Position, tl.BackgroundTransparency = UDim2.new(0.42, 0, 0, 24), UDim2.new(0, 11, 0.5, -12), 1
            tl.Text, tl.TextColor3, tl.Font, tl.TextSize, tl.TextXAlignment, tl.TextTruncate, tl.ZIndex = title, WHITE, Enum.Font.GothamBold, 15, Enum.TextXAlignment.Left, Enum.TextTruncate.AtEnd, 8
            for _, cap in ipairs({ { leftCap, -112 }, { rightCap, -58 } }) do
                local h = Instance.new("TextLabel", row)
                h.Size, h.Position, h.BackgroundTransparency = UDim2.new(0, 46, 0, 12), UDim2.new(1, cap[2], 0, 4), 1
                h.Text, h.TextColor3, h.Font, h.TextSize, h.ZIndex = cap[1], WHITE, Enum.Font.GothamMedium, 10, 8
            end
            return mkBox(row, leftVal, 46, 112, leftCb), mkBox(row, rightVal, 46, 58, rightCb)
        end
        normalBox, carryBox = mkSpeedPairRow("Normal Speed", "normal", "carry", NS, CS,
            function(v) if v > 0 and v <= 500 then NS = v end end,
            function(v) if v > 0 and v <= 500 then CS = v end end)
        laggerBox, lagger2Box = mkSpeedPairRow("Lagger Speed", "lagger", "carry SPD", LAGGER_SPEED, LAGGER_CARRY_SPEED,
            function(v) if v > 0 and v <= 500 then LAGGER_SPEED = v end end,
            function(v) if v > 0 and v <= 500 then LAGGER_CARRY_SPEED = v end end)
        local nmk = mkKeyButton(normalBox.Parent, KB.Carry); nmk.Size, nmk.Position = UDim2.new(0, 46, 0, 24), UDim2.new(1, -164, 0.5, -12)
        local lmk = mkKeyButton(laggerBox.Parent, KB.LaggerCarry); lmk.Size, lmk.Position = UDim2.new(0, 46, 0, 24), UDim2.new(1, -164, 0.5, -12)
        do
            local row = mkRow(speedPage, 38); mkLabel(row, "Current Mode")
            modeValLbl = Instance.new("TextLabel", row)
            modeValLbl.Size, modeValLbl.Position, modeValLbl.BackgroundTransparency = UDim2.new(0, 110, 1, 0), UDim2.new(1, -132, 0, 0), 1
            modeValLbl.Text, modeValLbl.TextColor3, modeValLbl.Font, modeValLbl.TextSize, modeValLbl.TextXAlignment, modeValLbl.ZIndex = "Normal", WHITE, Enum.Font.GothamBold, 13, Enum.TextXAlignment.Right, 8
            local clk = Instance.new("TextButton", row)
            clk.Size, clk.BackgroundTransparency, clk.Text, clk.AutoButtonColor, clk.ZIndex = UDim2.fromScale(1, 1), 1, "", false, 8
            clk.MouseButton1Click:Connect(toggleCarryMode)
        end

        mkSect(speedPage, "Auto Movement")
        autoLeftSetVisual = mkToggle(speedPage, "Auto Left", function(on)
            autoLeftEnabled = on
            if on then startAutoLeft() else stopAutoLeft() end
            if mobSetAutoLeft then mobSetAutoLeft(on) end
        end, KB.AutoLeft)
        autoRightSetVisual = mkToggle(speedPage, "Auto Right", function(on)
            autoRightEnabled = on
            if on then startAutoRight() else stopAutoRight() end
            if mobSetAutoRight then mobSetAutoRight(on) end
        end, KB.AutoRight)

        mkSect(speedPage, "TP & Reset")
        do
            local row = mkRow(speedPage, 38)
            local title = mkLabel(row, "TP Down"); title.Size, title.TextXAlignment = UDim2.new(1, -112, 1, 0), Enum.TextXAlignment.Center
            local clk = Instance.new("TextButton", row)
            clk.Size, clk.BackgroundTransparency, clk.Text, clk.AutoButtonColor, clk.ZIndex = UDim2.new(0.58, 0, 1, 0), 1, "", false, 7
            clk.MouseButton1Click:Connect(function() doTpDown(); flashMobTpDown(0.05) end)
            mkKeyButton(row, KB.TPFloor)
        end

        mkSect(speedPage, "DROP")
        do
            local row = mkRow(speedPage, 42)
            local lbl = mkLabel(row, "Drop Brainrot"); lbl.Size, lbl.TextXAlignment = UDim2.new(1, -112, 1, 0), Enum.TextXAlignment.Center
            local keyBtn = mkKeyButton(row, KB.DropBrainrot); keyBtn.Size, keyBtn.Position = UDim2.new(0, 44, 0, 24), UDim2.new(1, -84, 0.5, -12)
            local on = false
            dropBrainrotSetVisual = function(v) on = v == true end
            local clk = Instance.new("TextButton", row)
            clk.Size, clk.BackgroundTransparency, clk.Text, clk.AutoButtonColor, clk.ZIndex = UDim2.new(1, -112, 1, 0), 1, "", false, 9
            clk.MouseButton1Click:Connect(function()
                if not on then on = true; executeDropWithToggle(dropBrainrotSetVisual) end
            end)

            local modeRow = mkRow(speedPage, 38); modeRow.Visible = false; mkLabel(modeRow, "Drop Mode")
            local mc = Instance.new("Frame", modeRow); mc.Size, mc.Position, mc.BackgroundTransparency, mc.ZIndex = UDim2.new(0, 92, 0, 26), UDim2.new(1, -100, 0.5, -13), 1, 8
            local function mkDropV(txt, x)
                local b = Instance.new("TextButton", mc)
                b.Size, b.Position, b.BackgroundColor3, b.BackgroundTransparency, b.BorderSizePixel = UDim2.new(0, 43, 1, 0), UDim2.new(0, x, 0, 0), INP, CTRL_BG_TRANSP, 0
                b.Text, b.TextColor3, b.Font, b.TextSize, b.AutoButtonColor, b.ZIndex = txt, WHITE, Enum.Font.GothamBold, 11, false, 9
                Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
                local st = Instance.new("UIStroke", b); st.Color, st.Thickness, st.Transparency, st.ApplyStrokeMode = CHIP_BORDER, 1, 0.62, Enum.ApplyStrokeMode.Border
                return b
            end
            local v1Btn, v2Btn = mkDropV("V1", 0), mkDropV("V2", 49)
            updateDropModeUI = function(mode)
                local isV1 = (mode == 1)
                v1Btn.BackgroundColor3 = isV1 and Color3.fromRGB(115, 115, 125) or INP
                v2Btn.BackgroundColor3 = (not isV1) and Color3.fromRGB(115, 115, 125) or INP
                v1Btn.BackgroundTransparency = isV1 and 0.22 or CTRL_BG_TRANSP
                v2Btn.BackgroundTransparency = (not isV1) and 0.22 or CTRL_BG_TRANSP
            end
            v1Btn.MouseButton1Click:Connect(function() if dropActive then stopDropBrainrot() end; dropMode = 1; updateDropModeUI(1); pcall(saveAllSettings) end)
            v2Btn.MouseButton1Click:Connect(function() if dropActive then stopDropBrainrot() end; dropMode = 2; updateDropModeUI(2); pcall(saveAllSettings) end)
            attachExpandArrow(row, -116, { modeRow }, true)
            updateDropModeUI(dropMode)
        end

        mkSect(speedPage, "RESET")
        do
            local row = mkRow(speedPage, 42)
            local l = mkLabel(row, "Insta Reset"); l.Size, l.TextXAlignment = UDim2.new(1, -112, 1, 0), Enum.TextXAlignment.Center
            mkKeyButton(row, KB.InstaReset)
        end

        -- ==================== PESTAÑA COMBAT ====================
        local combatPage = contentPages["Combat"]
        mkSect(combatPage, "Teleport")
        setAutoTpDownVisual = mkToggle(combatPage, "Auto TP Down", function(on)
            autoTpDownEnabled = on == true
            pcall(saveAllSettings)
        end)
        setAutoTpDownVisual(autoTpDownEnabled)
        do
            local row = mkRow(combatPage, 38); mkLabel(row, "TP Height")
            tpHeightStepperSet = mkStepper(row, tpHeightValue, 1, 150, 1, 0, function(v)
                tpHeightValue = _clamp(_floor(v + 0.5), 1, 150)
                pcall(saveAllSettings)
            end)
        end

        mkSect(combatPage, "Anti Ragdoll")
        do
            local arVisual, row = mkToggle(combatPage, "Anti Ragdoll", function(nextOn)
                setAntiRagdollMode(nextOn and (antiRagdollMode == "off" and "v2" or antiRagdollMode) or "off")
            end)
            setAntiRagdollVisual = arVisual
            local modeRow = mkRow(combatPage, 38); modeRow.Visible = false; mkLabel(modeRow, "Ragdoll Mode")
            local mc = Instance.new("Frame", modeRow); mc.Size, mc.Position, mc.BackgroundTransparency, mc.ZIndex = UDim2.new(0, 92, 0, 26), UDim2.new(1, -100, 0.5, -13), 1, 8
            local function mkRagBtn(txt, x)
                local b = Instance.new("TextButton", mc)
                b.Size, b.Position, b.BackgroundColor3, b.BackgroundTransparency, b.BorderSizePixel = UDim2.new(0, 43, 1, 0), UDim2.new(0, x, 0, 0), INP, CTRL_BG_TRANSP, 0
                b.Text, b.TextColor3, b.Font, b.TextSize, b.AutoButtonColor, b.ZIndex = txt, WHITE, Enum.Font.GothamBold, 11, false, 9
                Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
                local st = Instance.new("UIStroke", b); st.Color, st.Thickness, st.Transparency, st.ApplyStrokeMode = CHIP_BORDER, 1, 0.62, Enum.ApplyStrokeMode.Border
                return b
            end
            local v1Btn, v2Btn = mkRagBtn("V1", 0), mkRagBtn("V2", 49)
            local selCol = Color3.fromRGB(132, 143, 160)
            updateAntiRagdollModeUI = function(mode)
                local a1, a2 = (mode == "v1"), (mode == "v2")
                v1Btn.BackgroundColor3, v2Btn.BackgroundColor3 = a1 and selCol or INP, a2 and selCol or INP
                v1Btn.BackgroundTransparency, v2Btn.BackgroundTransparency = a1 and 0.15 or CTRL_BG_TRANSP, a2 and 0.15 or CTRL_BG_TRANSP
                v1Btn.TextColor3, v2Btn.TextColor3 = a1 and Color3.fromRGB(20, 20, 24) or WHITE, a2 and Color3.fromRGB(20, 20, 24) or WHITE
                arVisual(mode ~= "off")
            end
            v1Btn.MouseButton1Click:Connect(function() setAntiRagdollMode("v1") end)
            v2Btn.MouseButton1Click:Connect(function() setAntiRagdollMode("v2") end)
            attachExpandArrow(row, -94, { modeRow }, true)
            updateAntiRagdollModeUI(antiRagdollMode)
        end

        setInfiniteJumpVisual = mkToggle(combatPage, "Infinite Jump", function(on)
            infiniteJumpEnabled = on == true
            _G.__NINE_FEATURE_CONFIG.infiniteJumpEnabled = infiniteJumpEnabled
            if infiniteJumpEnabled then InfiniteJump.start() else InfiniteJump.stop() end
            saveAllSettings()
        end)
        setInfiniteJumpVisual(infiniteJumpEnabled)
        do
            local row = mkRow(combatPage, 40); mkLabel(row, "Jump Mode")
            local mb = Instance.new("TextButton", row)
            mb.Size, mb.Position, mb.BackgroundColor3, mb.BackgroundTransparency, mb.BorderSizePixel = UDim2.new(0, 100, 0, 26), UDim2.new(1, -108, 0.5, -13), INP, CTRL_BG_TRANSP, 0
            mb.Text, mb.TextColor3, mb.Font, mb.TextSize, mb.AutoButtonColor, mb.ZIndex = InfiniteJump.mode:upper(), WHITE, Enum.Font.GothamBold, 12, false, 8
            Instance.new("UICorner", mb).CornerRadius = UDim.new(0, 7)
            local mst = Instance.new("UIStroke", mb); mst.Color, mst.Thickness, mst.Transparency, mst.ApplyStrokeMode = CHIP_BORDER, 1, 0.62, Enum.ApplyStrokeMode.Border
            setInfiniteJumpModeVisual = function(mode)
                mb.Text = (mode == "manual" and "manual" or "hold"):upper()
            end
            mb.Activated:Connect(function()
                local nextMode = InfiniteJump.mode == "hold" and "manual" or "hold"
                InfiniteJump.setMode(nextMode)
                setInfiniteJumpModeVisual(nextMode)
                if InfiniteJump.enabled then InfiniteJump.stop(); InfiniteJump.start() end
                pcall(saveAllSettings)
            end)
        end

        mkSect(combatPage, "LOCKER ENEMIGO")
        bodyLockSetVisual = mkToggle(combatPage, "Lock Enemy", function(on)
            bodyLockEnabled = on == true
            if bodyLockEnabled then
                if _blSuppressCount == 0 and not _hasActiveAimbotOrBlocker() then
                    startBodyLock()
                else
                    _blWasEnabled = true
                    if bodyLockSetVisual then bodyLockSetVisual(false) end
                end
            else
                _blWasEnabled = false
                stopBodyLock()
            end
            pcall(saveAllSettings)
        end)
        bodyLockSetVisual(bodyLockEnabled)
        do
            local row = mkRow(combatPage, 38)
            mkLabel(row, "Lock Enemy Range")
            bodyLockRangeStepperSet = mkStepper(row, bodyLockRange, 5, 200, 1, 0, function(v)
                bodyLockRange = _clamp(_floor(v + 0.5), 5, 200)
                pcall(saveAllSettings)
            end)
        end

        mkSect(combatPage, "Proteccion")
        setAntiDieVisual = mkToggle(combatPage, "Anti Die", function(on)
            antiDieEnabled = on == true
            _G.__NINE_FEATURE_CONFIG.antiDieEnabled = antiDieEnabled
            if antiDieEnabled then AntiDieModule.start() else AntiDieModule.stop() end
            saveAllSettings()
        end)
        setAntiDieVisual(antiDieEnabled)
        setAntiFlingVisual = mkToggle(combatPage, "Anti Fling", function(on)
            antiFlingEnabled = on == true
            _G.__NINE_FEATURE_CONFIG.antiFlingEnabled = antiFlingEnabled
            if antiFlingEnabled then AntiFlingModule.start() else AntiFlingModule.stop() end
            saveAllSettings()
        end)
        setAntiFlingVisual(antiFlingEnabled)

        mkSect(combatPage, "Counters")
        setBatCounterVisual = mkToggle(combatPage, "Bat Counter", function(on)
            batCounterEnabled = on
            if on then startBatCounter() else stopBatCounter() end
        end)
        setMedusaVisual = mkToggle(combatPage, "Medusa Counter", function(on)
            medusaCounterEnabled = on
            if on and LP.Character then setupMedusaCounter(LP.Character) else stopMedusaCounter() end
        end)

        mkSect(combatPage, "Aimbots")
        do
            local abVisual, abRow = mkToggle(combatPage, "Auto Bat", function(on)
                if on then enableAutoBat() else disableAutoBat() end
                if mobSetAutoBat then mobSetAutoBat(on) end
            end, KB.AutoBat)
            autoBatSetVisual = abVisual
            local abSpeedRow = mkRow(combatPage, 38); abSpeedRow.Visible = false; mkLabel(abSpeedRow, "Bat Aimbot Speed")
            batSpeedBox = mkBox(abSpeedRow, BAT_AIMBOT_SPEED, 50, 56, function(v)
                if v > 0 and v <= 200 then BAT_AIMBOT_SPEED = v end
            end)
            attachExpandArrow(abRow, -174, { abSpeedRow }, false)
        end

        mkSect(combatPage, "TP BAT")
        batDesyncTpSetVisual = mkToggle(combatPage, "TP Bat", function(on)
            if on and not batDesyncTpEnabled then startBatDesyncTp()
            elseif not on and batDesyncTpEnabled then stopBatDesyncTp() end
        end, KB.TPBat)
        batDesyncTpSetVisual(batDesyncTpEnabled)
        tpBatCamLockSetVisual = mkToggle(combatPage, "TP Camera Lock", function(on)
            TPBAT_CFG.cameraLock = on
            pcall(saveAllSettings)
        end)
        tpBatCamLockSetVisual(TPBAT_CFG.cameraLock)

        do
            local bbVisual, bbRow = mkToggle(combatPage, "Bat Bypass", function(on)
                if on then enableBatBypass() else disableBatBypass() end
            end, KB.BatBypass)
            autoBatBypassSetVisual = bbVisual
            autoBatBypassSetVisual(autoBatBypassEnabled)

            local bbVerRow = Instance.new("Frame", combatPage)
            bbVerRow.Size = UDim2.new(1, -4, 0, 32)
            bbVerRow.BackgroundTransparency = 1
            bbVerRow.BorderSizePixel = 0
            bbVerRow.LayoutOrder = nextOrder(combatPage)
            bbVerRow.ZIndex = 7

            local bbVerBtns = {}
            local bbVerStrokes = {}
            local bbModes = { "V1", "V2", "V3", "V4" }
            local btnW, gap = 64, 8
            for idx, m in ipairs(bbModes) do
                local b = Instance.new("TextButton", bbVerRow)
                b.Name = "BatBypass_" .. m
                b.Size = UDim2.new(0, btnW, 0, 26)
                b.Position = UDim2.new(0, (idx - 1) * (btnW + gap), 0.5, -13)
                b.BackgroundColor3 = INP
                b.BackgroundTransparency = CTRL_BG_TRANSP
                b.BorderSizePixel = 0
                b.Text = m
                b.TextColor3 = WHITE
                b.Font = Enum.Font.GothamBold
                b.TextSize = 12
                b.AutoButtonColor = false
                b.ZIndex = 9
                Instance.new("UICorner", b).CornerRadius = UDim.new(0, 9)
                local st = Instance.new("UIStroke", b)
                st.Color, st.Thickness, st.Transparency, st.ApplyStrokeMode = CHIP_BORDER, 1, 0.55, Enum.ApplyStrokeMode.Border
                bbVerBtns[m] = b
                bbVerStrokes[m] = st
                b.Activated:Connect(function()
                    setBatBypassMode(m)
                end)
            end

            updateBatBypassModeUI = function(mode)
                local norm = normalizeBatBypassMode(mode)
                local col = getThemeColor()
                local activeTextCol = (backgroundIndex == 1) and Color3.fromRGB(10, 10, 14) or WHITE
                for _, m in ipairs(bbModes) do
                    local b = bbVerBtns[m]
                    local st = bbVerStrokes[m]
                    local active = (m == norm)
                    if b then
                        b.BackgroundColor3 = active and col or INP
                        b.BackgroundTransparency = active and 0.12 or CTRL_BG_TRANSP
                        b.TextColor3 = active and activeTextCol or WHITE
                    end
                    if st then
                        st.Color = active and col or CHIP_BORDER
                        st.Transparency = active and 0.18 or 0.55
                    end
                end
            end
            table.insert(themeToggleRegistry, function()
                if updateBatBypassModeUI then updateBatBypassModeUI(batBypassMode) end
            end)
            updateBatBypassModeUI(batBypassMode)

            local bbSpeedRow = mkRow(combatPage, 38); bbSpeedRow.Visible = false; mkLabel(bbSpeedRow, "Bat Bypass Speed")
            batBypassBox = mkBox(bbSpeedRow, BAT_BYPASS_SPEED, 50, 56, function(v)
                if v > 0 and v <= 200 then BAT_BYPASS_SPEED = v; BatBypass.speed = v end
            end)
            attachExpandArrow(bbRow, -174, { bbSpeedRow }, false)
        end

        -- ==================== PESTAÑA STEAL ====================
        local stealPage = contentPages["Steal"]
        mkSect(stealPage, "Auto Steal")
        do
            local stealVis = mkToggle(stealPage, "Auto Steal", function(on)
                CONFIG.AUTO_STEAL_ENABLED = on
                if on then pcall(startAutoSteal) else stopAutoSteal() end
                updateProgressBarVisibility()
            end)
            setInstaGrab = stealVis
            local rRow = mkRow(stealPage, 38); mkLabel(rRow, "Radius")
            radStepperSet = mkStepper(rRow, CONFIG.STEAL_RANGE, 5, 300, 1, 0, function(v)
                CONFIG.STEAL_RANGE = _clamp(_floor(v + 0.5), 5, 300)
                Steal.StealRadius = CONFIG.STEAL_RANGE
                pcall(saveAllSettings)
            end)
        end
        mkSect(stealPage, "STEAL BAR")
        do
            local row = mkRow(stealPage, 38); mkLabel(row, "Steal Bar Scale")
            stealBarStepperSet = mkStepper(row, stealBarScale, 0.3, 1.5, 0.05, 2, function(v)
                stealBarScale = _clamp(v, 0.3, 1.5)
                applyStealBarScale()
                saveAllSettings()
            end)
        end

        -- ==================== PESTAÑA VISUAL ====================
        local visualPage = contentPages["Visual"]
        mkSect(visualPage, "ESP")
        do
            local espVis, row = mkToggle(visualPage, "ESP", toggleESP)
            setESPVIsual = espVis; espVis(espEnabled)

            local espTray = mkRow(visualPage, 78)
            espTray.Visible = false
            local trayAccent = Instance.new("Frame", espTray)
            trayAccent.Size, trayAccent.Position, trayAccent.BackgroundColor3, trayAccent.BackgroundTransparency, trayAccent.BorderSizePixel, trayAccent.ZIndex = UDim2.new(0, 3, 1, -14), UDim2.new(0, 7, 0, 7), getThemeColor(), 0.2, 0, 8
            Instance.new("UICorner", trayAccent).CornerRadius = UDim.new(1, 0)

            local dock = Instance.new("Frame", espTray)
            dock.Size, dock.Position, dock.BackgroundTransparency, dock.ZIndex = UDim2.new(1, -26, 0, 64), UDim2.new(0, 16, 0.5, -32), 1, 8
            local dockGrid = Instance.new("UIGridLayout", dock)
            dockGrid.CellSize, dockGrid.CellPadding = UDim2.new(0.5, -3, 0, 29), UDim2.new(0, 6, 0, 6)
            dockGrid.FillDirection, dockGrid.HorizontalAlignment, dockGrid.VerticalAlignment, dockGrid.SortOrder = Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center, Enum.SortOrder.LayoutOrder

            local chipRefreshers = {}
            local function mkEspModuleChip(title, initState, order, onToggle)
                local state = initState == true
                local btn = Instance.new("TextButton", dock)
                btn.BackgroundColor3, btn.BorderSizePixel, btn.Text, btn.AutoButtonColor, btn.LayoutOrder, btn.ZIndex = Color3.fromRGB(16, 17, 22), 0, "", false, order, 9
                Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
                local st = Instance.new("UIStroke", btn); st.Thickness, st.ApplyStrokeMode = 1, Enum.ApplyStrokeMode.Border

                local dot = Instance.new("Frame", btn)
                dot.Size, dot.Position, dot.BorderSizePixel, dot.ZIndex = UDim2.new(0, 6, 0, 6), UDim2.new(0, 9, 0.5, -3), 0, 10
                Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

                local lbl = Instance.new("TextLabel", btn)
                lbl.Size, lbl.Position, lbl.BackgroundTransparency = UDim2.new(1, -22, 1, 0), UDim2.new(0, 18, 0, 0), 1
                lbl.Text, lbl.Font, lbl.TextSize, lbl.TextXAlignment, lbl.TextTruncate, lbl.ZIndex = title, Enum.Font.GothamBold, 13, Enum.TextXAlignment.Center, Enum.TextTruncate.AtEnd, 10

                local function paint()
                    local tc = getThemeColor()
                    if state then
                        btn.BackgroundColor3, btn.BackgroundTransparency = tc, 0.72
                        st.Color, st.Transparency = tc, 0.08
                        dot.BackgroundColor3, dot.BackgroundTransparency = tc, 0
                        lbl.TextColor3 = WHITE
                    else
                        btn.BackgroundColor3, btn.BackgroundTransparency = INP, CTRL_BG_TRANSP
                        st.Color, st.Transparency = CHIP_BORDER, 0.62
                        dot.BackgroundColor3, dot.BackgroundTransparency = Color3.fromRGB(95, 100, 115), 0.1
                        lbl.TextColor3 = Color3.fromRGB(165, 170, 185)
                    end
                end
                paint()
                table.insert(chipRefreshers, paint)
                btn.MouseButton1Click:Connect(function()
                    state = not state
                    paint()
                    if onToggle then pcall(onToggle, state) end
                end)
                return function(v) state = v == true; paint() end
            end

            setESPBoxVisual = mkEspModuleChip("Boxed ESP", espBoxEnabled, 1, toggleESPBox)
            setESPTrackerVisual = mkEspModuleChip("Show Tracker", espTrackerEnabled, 2, toggleESPTracker)
            setRagdollCountdownVisual = mkEspModuleChip("Ragdoll Countdown", ragdollCountdownEnabled, 3, toggleRagdollCountdown)
            setAntiTpEspVisual = mkEspModuleChip("Anti TP ESP", antiTpEspEnabled, 4, toggleAntiTpEsp)

            local arrowBtn = attachExpandArrow(row, -94, { espTray }, true)
            local function refreshEspTrayTheme()
                local tc = getThemeColor()
                trayAccent.BackgroundColor3 = tc
                for _, fn in ipairs(chipRefreshers) do fn() end
                if arrowBtn and arrowBtn.Parent then
                    local st = arrowBtn:FindFirstChildOfClass("UIStroke")
                    if espTray.Visible then
                        arrowBtn.TextColor3 = tc
                        if st then st.Color = tc end
                    else
                        arrowBtn.TextColor3 = WHITE
                        if st then st.Color = getMutedAccent(tc) end
                    end
                end
            end
            espTray:GetPropertyChangedSignal("Visible"):Connect(refreshEspTrayTheme)
            table.insert(themeToggleRegistry, refreshEspTrayTheme)
        end

        do
            local us = type(_G.__NINE_ULTRA) == "table" and _G.__NINE_ULTRA or { on = false, runtimeOn = false, conns = {}, originals = {} }
            _G.__NINE_ULTRA = us
            local function ultraApply(inst)
                pcall(function()
                    if inst:IsA("BasePart") then
                        us.originals[inst] = us.originals[inst] or { Material = inst.Material, Reflectance = inst.Reflectance, CastShadow = inst.CastShadow }
                        inst.Material, inst.Reflectance, inst.CastShadow = Enum.Material.SmoothPlastic, 0.75, false
                    end
                end)
            end
            local function ultraFx(cls, nm)
                local e = Lighting:FindFirstChild(nm)
                if e and not e:IsA(cls) then safeDestroy(e); e = nil end
                if not e then e = Instance.new(cls); e.Name = nm; e.Parent = Lighting end
                return e
            end
            local function startUltra()
                us.on = true
                if not us.runtimeOn then
                    us.runtimeOn = true
                    for _, d in ipairs(Workspace:GetDescendants()) do ultraApply(d) end
                    for _, c in ipairs(us.conns) do safeDisconnect(c) end
                    us.conns = { Workspace.DescendantAdded:Connect(function(d) if us.on then ultraApply(d) end end) }
                end
                local bloom = ultraFx("BloomEffect", "NINEUltraBloom"); bloom.Intensity, bloom.Size, bloom.Threshold, bloom.Enabled = 1.6, 95, 0.75, true
                local sun = ultraFx("SunRaysEffect", "NINEUltraSunRays"); sun.Intensity, sun.Spread, sun.Enabled = 0.55, 1, true
                local cc = ultraFx("ColorCorrectionEffect", "NINEUltraColorCorrection"); cc.Saturation, cc.Contrast, cc.Brightness, cc.Enabled = 0.9, 0.22, 0.07, true
            end
            local function stopUltra()
                us.on, us.runtimeOn = false, false
                for _, c in ipairs(us.conns) do safeDisconnect(c) end
                us.conns = {}
                for inst, orig in pairs(us.originals) do
                    pcall(function() inst.Material, inst.Reflectance, inst.CastShadow = orig.Material, orig.Reflectance, orig.CastShadow end)
                end
                us.originals = {}
                for _, nm in ipairs({ "NINEUltraBloom", "NINEUltraSunRays", "NINEUltraColorCorrection" }) do
                    safeDestroy(Lighting:FindFirstChild(nm))
                end
            end
            _G.__NINE_ULTRA_START, _G.__NINE_ULTRA_STOP = startUltra, stopUltra
            _G.__NINE_ULTRA_SET_VISUAL = mkToggle(visualPage, "Ultra Mode", function(on)
                if on then startUltra() else stopUltra() end
                pcall(saveAllSettings)
            end)
        end

        mkSect(visualPage, "X RAY")
        setBaseXRayVisual = mkToggle(visualPage, "Base X-Ray", function(on)
            setBaseXRay(on)
            pcall(saveAllSettings)
        end)
        if setBaseXRayVisual then setBaseXRayVisual(baseXRayEnabled) end
        setBrainrotXRayVisual = mkToggle(visualPage, "Brainrot X-Ray", function(on)
            setBrainrotXRay(on)
            pcall(saveAllSettings)
        end)
        if setBrainrotXRayVisual then setBrainrotXRayVisual(brainrotXRayEnabled) end

        mkSect(visualPage, "Camera")
        do
            local row = mkRow(visualPage, 38); mkLabel(row, "Stretch Rez")
            stretchStepperSet = mkStepper(row, stretchAmount, 0, 60, 5, 0, function(v)
                stretchAmount = _clamp(_floor(v + 0.5), 0, 60)
                if stretchAmount > 0 then enableStretch() else disableStretch() end
                pcall(saveAllSettings)
            end)
        end
        do
            local row = mkRow(visualPage, 38); mkLabel(row, "FOV")
            fovStepperSet = mkStepper(row, fovValue, 20, 120, 5, 0, function(v)
                fovValue = _clamp(_floor(v + 0.5), 20, 120)
                if fovValue == 70 then disableCustomFov() else enableCustomFov() end
                pcall(saveAllSettings)
            end)
        end
        setAntiLagVisual = mkToggle(visualPage, "Anti Lag", function(on)
            if on then enableAntiLag() else disableAntiLag() end
        end)

        mkSect(visualPage, "ANTI EO1")
        NINEShowE01WarningSetVisual = mkToggle(visualPage, "Show E01 Warning", function(on)
            NINEShowE01Warning = on == true
            if not NINEShowE01Warning then
                NINEE01StartedAt = nil
                if NINEE01Gui then NINEE01Gui.Enabled = false end
            end
            saveAllSettings()
        end)
        NINEShowE01WarningSetVisual(NINEShowE01Warning)

        mkSect(visualPage, "Sky Theme")
        do
            local row = mkRow(visualPage, 42)
            local c = Instance.new("Frame", row); c.Size, c.Position, c.BackgroundTransparency, c.ZIndex = UDim2.new(1, -20, 0, 30), UDim2.new(0, 10, 0.5, -15), 1, 8
            local function mkSkyBtn(txt, pos)
                local b = Instance.new("TextButton", c)
                b.Size, b.Position, b.BackgroundColor3, b.BackgroundTransparency, b.BorderSizePixel = UDim2.new(0, 36, 0, 28), pos, INP, CTRL_BG_TRANSP, 0
                b.Text, b.TextColor3, b.Font, b.TextSize, b.AutoButtonColor, b.ZIndex = txt, WHITE, Enum.Font.GothamBold, 14, false, 9
                Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
                local st = Instance.new("UIStroke", b); st.Color, st.Thickness, st.Transparency, st.ApplyStrokeMode = getMutedAccent(), 1, 0.32, Enum.ApplyStrokeMode.Border
                return b, st
            end
            local lb, lSt = mkSkyBtn("<", UDim2.new(0, 0, 0, 1))
            local rb, rSt = mkSkyBtn(">", UDim2.new(1, -36, 0, 1))
            table.insert(themeToggleRegistry, function()
                local muted = getMutedAccent()
                lSt.Color = muted
                rSt.Color = muted
            end)
            skySelectorLabel = Instance.new("TextLabel", c)
            skySelectorLabel.Size, skySelectorLabel.Position, skySelectorLabel.BackgroundTransparency = UDim2.new(1, -96, 0, 28), UDim2.new(0, 48, 0, 1), 1
            skySelectorLabel.Text, skySelectorLabel.TextColor3, skySelectorLabel.Font, skySelectorLabel.TextSize, skySelectorLabel.TextStrokeColor3, skySelectorLabel.TextStrokeTransparency, skySelectorLabel.TextXAlignment, skySelectorLabel.ZIndex = skyTheme, WHITE, Enum.Font.GothamBold, 15, Color3.new(0, 0, 0), 0.5, Enum.TextXAlignment.Center, 9
            local function changeSky(dir)
                local idx = table.find(SKY_PRESETS_LIST, skyTheme) or 1
                idx = ((idx - 1 + dir) % #SKY_PRESETS_LIST) + 1
                local name = SKY_PRESETS_LIST[idx]
                skyTheme = name
                skySelectorLabel.Text = name
                pcall(applyCustomSky, name)
                pcall(saveAllSettings)
            end
            lb.MouseButton1Click:Connect(function() changeSky(-1) end)
            rb.MouseButton1Click:Connect(function() changeSky(1) end)
        end

        -- ==================== ANIMATIONS (Unificado Animation + Pack Animation) ====================
        mkSect(visualPage, "ANIMATIONS")
        do
            local ANIM_PACKS = {
                ["Ninja"]     = { idle = {656117400,656118341},   walk = 656121766,  run = 656118852,  jump = 656117878,  fall = 656115606,  climb = 656114359,  swim = 656119721,  swimidle = 656120133 },
                ["Zombie"]    = { idle = {616158929,616160636},   walk = 616168032,  run = 616163682,  jump = 616161997,  fall = 616157476,  climb = 616156119,  swim = 616165109,  swimidle = 616166655 },
                ["Werewolf"]  = { idle = {1083445855,1083450166}, walk = 1083473930, run = 1083462077, jump = 1083455352, fall = 1083443587, climb = 1083439238, swim = 1083467779, swimidle = 1083471346 },
                ["Superhero"] = { idle = {616111295,616113536},   walk = 616122287,  run = 616117076,  jump = 616115533,  fall = 616108001,  climb = 616104706,  swim = 616119430,  swimidle = 616120211 },
                ["Toy"]       = { idle = {782841498,782845736},   walk = 782843345,  run = 782842708,  jump = 782847020,  fall = 782846423,  climb = 782843869,  swim = 782844582,  swimidle = 782845091 },
                ["Robot"]     = { idle = {616090211,616088211},   walk = 616095330,  run = 616091570,  jump = 616090535,  fall = 616086894,  climb = 616086790,  swim = 616092998,  swimidle = 616093932 },
                ["Mage"]      = { idle = {707742142,707855907},   walk = 707897309,  run = 707861613,  jump = 707853694,  fall = 707829716,  climb = 707826056,  swim = 707876443,  swimidle = 707887908 },
                ["Astronaut"] = { idle = {891621366,891633237},   walk = 891667138,  run = 891636393,  jump = 891627522,  fall = 891617961,  climb = 891609353,  swim = 891663592,  swimidle = 891661553 },
                ["Stylish"]   = { idle = {616006778,616008087},   walk = 616013216,  run = 616010382,  jump = 616008936,  fall = 616005863,  climb = 616003713,  swim = 616011509,  swimidle = 616012453 },
            }
            ANIM_ORDER = { "OFF", "Ninja", "Zombie", "Werewolf", "Superhero", "Toy", "Robot", "Mage", "Astronaut", "Stylish" }
            local ANIM_GROUPS = { "idle", "walk", "run", "jump", "fall", "climb", "swim", "swimidle" }
            local defaultsByAnimate = _G.__NINE_ANIM_DEFAULTS or setmetatable({}, { __mode = "k" })
            _G.__NINE_ANIM_DEFAULTS = defaultsByAnimate

            local function getAnimate(waitTime)
                local ch = LP and LP.Character
                if not ch then return nil end
                return waitTime and (ch:FindFirstChild("Animate") or ch:WaitForChild("Animate", waitTime)) or ch:FindFirstChild("Animate")
            end

            local function captureDefaults(animate)
                if defaultsByAnimate[animate] then return defaultsByAnimate[animate] end
                local defs = {}
                for _, gn in ipairs(ANIM_GROUPS) do
                    local grp = animate:FindFirstChild(gn)
                    if grp then
                        local ids = {}
                        for _, child in ipairs(grp:GetChildren()) do
                            if child:IsA("Animation") then ids[#ids + 1] = child.AnimationId end
                        end
                        defs[gn] = ids
                    end
                end
                defaultsByAnimate[animate] = defs
                return defs
            end

            local function restoreDefaults(animate)
                local defs = captureDefaults(animate)
                for gn, ids in pairs(defs) do
                    local grp = animate:FindFirstChild(gn)
                    if grp then
                        local idx = 1
                        for _, child in ipairs(grp:GetChildren()) do
                            if child:IsA("Animation") then
                                if ids[idx] then child.AnimationId = ids[idx] end
                                idx = idx + 1
                            end
                        end
                    end
                end
            end

            local function setAnimGroup(animate, groupName, value)
                local grp = animate:FindFirstChild(groupName)
                if not grp or not value then return end
                local anims = {}
                for _, child in ipairs(grp:GetChildren()) do
                    if child:IsA("Animation") then anims[#anims + 1] = child end
                end
                for i, anim in ipairs(anims) do
                    local id = type(value) == "table" and (value[i] or value[#value]) or value
                    if id then
                        local s = tostring(id)
                        anim.AnimationId = s:find("rbxassetid://", 1, true) and s or ("rbxassetid://" .. s)
                    end
                end
            end

            local function restartAnimate(animate, soft)
                local hum = animate and animate.Parent and animate.Parent:FindFirstChildOfClass("Humanoid")
                if hum then
                    for _, tr in ipairs(hum:GetPlayingAnimationTracks()) do
                        if not soft or tr.Priority == Enum.AnimationPriority.Core then
                            pcall(function() tr:Stop(soft and 0.12 or 0) end)
                        end
                    end
                end
                if soft then
                    if hum then pcall(function() hum:ChangeState(hum:GetState()) end) end
                else
                    pcall(function() animate.Disabled = true; task.wait(0.05); animate.Disabled = false end)
                end
            end

            local function syncSelectors()
                if animSelectorLabel then animSelectorLabel.Text = currentAnimPack or "OFF" end
                animIndex = table.find(ANIM_ORDER, currentAnimPack or "OFF") or 1
            end

            local function applyAnimPack(name, fromLoad)
                local canonical = "OFF"
                local upper = tostring(name or "OFF"):upper()
                for _, cand in ipairs(ANIM_ORDER) do
                    if cand:upper() == upper then canonical = cand; break end
                end
                local animate = getAnimate()
                if not animate then currentAnimPack = canonical; syncSelectors(); return end
                captureDefaults(animate)
                currentAnimPack = canonical
                syncSelectors()
                if canonical == "OFF" then
                    restoreDefaults(animate)
                else
                    local pack = ANIM_PACKS[canonical]
                    if pack then for _, gn in ipairs(ANIM_GROUPS) do setAnimGroup(animate, gn, pack[gn]) end end
                end
                restartAnimate(animate, false)
                if not fromLoad and not _isLoading then pcall(saveAllSettings) end
            end

            applyAnimPackGlobal = function(name) applyAnimPack(name or currentAnimPack or "OFF", true); syncSelectors() end
            syncSelectors()

            local animRow = mkRow(visualPage, 42)
            local ac = Instance.new("Frame", animRow); ac.Size, ac.Position, ac.BackgroundTransparency, ac.ZIndex = UDim2.new(1, -20, 0, 30), UDim2.new(0, 10, 0.5, -15), 1, 8
            local function mkAnimBtn(txt, pos)
                local b = Instance.new("TextButton", ac)
                b.Size, b.Position, b.BackgroundColor3, b.BackgroundTransparency, b.BorderSizePixel = UDim2.new(0, 36, 0, 28), pos, INP, CTRL_BG_TRANSP, 0
                b.Text, b.TextColor3, b.Font, b.TextSize, b.TextStrokeTransparency, b.AutoButtonColor, b.ZIndex = txt, WHITE, Enum.Font.GothamBold, 14, 1, false, 9
                Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
                local st = Instance.new("UIStroke", b); st.Color, st.Thickness, st.Transparency, st.ApplyStrokeMode = getMutedAccent(), 1, 0.32, Enum.ApplyStrokeMode.Border
                return b, st
            end
            local alb, alSt = mkAnimBtn("<", UDim2.new(0, 0, 0, 1))
            local arb, arSt = mkAnimBtn(">", UDim2.new(1, -36, 0, 1))
            table.insert(themeToggleRegistry, function()
                local muted = getMutedAccent()
                alSt.Color = muted
                arSt.Color = muted
            end)
            animSelectorLabel = Instance.new("TextLabel", ac)
            animSelectorLabel.Size, animSelectorLabel.Position, animSelectorLabel.BackgroundTransparency = UDim2.new(1, -96, 0, 28), UDim2.new(0, 48, 0, 1), 1
            animSelectorLabel.Text, animSelectorLabel.TextColor3, animSelectorLabel.Font, animSelectorLabel.TextSize, animSelectorLabel.TextStrokeColor3, animSelectorLabel.TextStrokeTransparency, animSelectorLabel.TextXAlignment, animSelectorLabel.ZIndex = currentAnimPack or "OFF", WHITE, Enum.Font.GothamBold, 15, Color3.new(0, 0, 0), 0.5, Enum.TextXAlignment.Center, 9
            local function stepAnim(dir)
                animIndex = ((animIndex - 1 + dir) % #ANIM_ORDER) + 1
                local sel = ANIM_ORDER[animIndex]
                animSelectorLabel.Text = sel
                applyAnimPack(sel, false)
            end
            alb.MouseButton1Click:Connect(function() stepAnim(-1) end)
            arb.MouseButton1Click:Connect(function() stepAnim(1) end)

            if not _G.__NINE_ANIM_RESPAWN_HOOK then
                _G.__NINE_ANIM_RESPAWN_HOOK = true
                LP.CharacterAdded:Connect(function(ch)
                    task.delay(0.65, function()
                        if ch ~= LP.Character then return end
                        if applyAnimPackGlobal then pcall(applyAnimPackGlobal, currentAnimPack or "OFF") end
                    end)
                end)
            end
        end

        -- ==================== COSMETICS (SKINS) ====================
        do
            _G.NINEDisplaySkinState = _G.NINEDisplaySkinState or { _skinApplyToken = 0, displaySkin = "Off", customSkinEnabled = false }
            local S = _G.NINEDisplaySkinState
            if type(_G.__NINESavedDisplaySkin) == "string" then
                S.displaySkin = _G.__NINESavedDisplaySkin
                S.customSkinEnabled = S.displaySkin ~= "Off" and S.displaySkin ~= "None"
            end
            NINEDisplaySkin = {}
            NINE_DISPLAY_SKIN_ORDER = { "Off", "PURPLE", "BLUE", "RED", "BLACK", "GREEN", "WHITE", "BLEED 1", "BLEED 2", "BLEED 3", "BLEED 4", "BLEED 5", "BRUJO", "NAVIDAD" }
            NINE_DISPLAY_SKIN_SETS = {
                NAVIDAD = { accessories = { 92378521480641 }, clothing = { 11752836582, 11372689045 } },
                ["BLEED 1"] = { accessories = { 306969564 },       shirtTemplate = "rbxassetid://10632503795",   pantsTemplate = "rbxassetid://123161592384863", headMesh = "rbxassetid://134079402",   headTexture = "rbxassetid://133940918", color = Color3.new(1, 1, 1) },
                ["BLEED 2"] = { accessories = { 1744060292 },      shirtTemplate = "rbxassetid://11526718530",   pantsTemplate = "rbxassetid://93710523210027",  headMesh = "rbxassetid://134079402",   headTexture = "rbxassetid://133940918", color = Color3.new(1, 1, 1) },
                ["BLEED 3"] = { accessories = { 112564966849233 }, shirtTemplate = "rbxassetid://11849088376",   pantsTemplate = "rbxassetid://16534673928",     headMesh = "rbxassetid://134079402",   headTexture = "rbxassetid://133940918", color = Color3.new(1, 1, 1) },
                ["BLEED 4"] = { accessories = { 10159600649 },     shirtTemplate = "rbxassetid://9683332638",    pantsTemplate = "rbxassetid://93182020184041",  headMesh = "rbxassetid://134079402",   headTexture = "rbxassetid://133940918", color = Color3.new(1, 1, 1) },
                ["BLEED 5"] = { accessories = { 8349240186 },      shirtTemplate = "rbxassetid://11926549070",   pantsTemplate = "rbxassetid://13189494471",     headMesh = "rbxassetid://16673245747", headTexture = nil,                       color = Color3.new(1, 1, 1) },
                BRUJO   = { accessories = { 76067749357172 }, clothing = { 103269443513306, 88270342307378 } },
                PURPLE = { hats = "1744060292,439945661,1125510,1029025", hair = "", headless = true, accessories = { 1744060292, 439945661, 1125510, 1029025, 11748356, 8465506143, 11444217173 }, clothing = { 7424637509, 7689651773 }, color = Color3.fromRGB(200, 200, 200) },
                BLUE   = { hats = "74891470", hair = "16630147,6346833550,6594911228,6594919952,6823338112,7097747842", headless = true, accessories = { 74891470, 16630147, 6346833550, 6594911228, 6594919952, 6823338112, 7097747842 }, clothing = { 18423061209, 18423154566 }, color = Color3.fromRGB(55, 145, 255) },
                RED    = { hats = "215718515,439945661", hair = "7183785281", headless = true, accessories = { 215718515, 439945661, 7183785281 }, clothing = { 15998365201, 7689651773 }, color = Color3.fromRGB(235, 62, 72) },
                BLACK  = { hats = "10159600649,439946249,17798262442,92482095662016", hair = "139101716417676", headless = true, accessories = { 10159600649, 439946249, 17798262442, 92482095662016, 139101716417676, 12490213797 }, clothing = { 18766106994, 13925390578 }, color = Color3.fromRGB(24, 24, 30) },
                GREEN  = { hats = "553970961,1744060292", hair = "93268856876777", headless = true, accessories = { 553970961, 1744060292, 93268856876777 }, clothing = { 9478068776, 6348682339 }, color = Color3.fromRGB(62, 210, 112) },
                WHITE  = { hats = "74891470,215718515,439945661,1016143686,1744060292,10159600649,89012651581593,88365652378427", hair = "126447390530523", headless = true, accessories = { 74891470, 215718515, 439945661, 1016143686, 1744060292, 10159600649, 89012651581593, 126447390530523 }, clothing = { 88032876921227, 108259950755140 }, color = Color3.fromRGB(238, 238, 244) },
            }
            NINE_DISPLAY_ASSET_PROPERTIES = {
                [1744060292]="HatAccessory",[439945661]="HatAccessory",[1125510]="HatAccessory",[1029025]="HatAccessory",[8465506143]="HatAccessory",[74891470]="HatAccessory",[215718515]="HatAccessory",[10159600649]="HatAccessory",[439946249]="HatAccessory",[17798262442]="HatAccessory",[92482095662016]="HatAccessory",[553970961]="HatAccessory",[1016143686]="HatAccessory",[89012651581593]="HatAccessory",[88365652378427]="HatAccessory",
                [16630147]="HairAccessory",[6346833550]="HairAccessory",[6594911228]="HairAccessory",[6594919952]="HairAccessory",[6823338112]="HairAccessory",[7097747842]="HairAccessory",[7183785281]="HairAccessory",[139101716417676]="HairAccessory",[93268856876777]="HairAccessory",[126447390530523]="HairAccessory",
                [11748356]="FaceAccessory",[12490213797]="FaceAccessory",[11444217173]="NeckAccessory",
                [7424637509]="Shirt",[18423061209]="Shirt",[15998365201]="Shirt",[18766106994]="Shirt",[9478068776]="Shirt",[88032876921227]="Shirt",
                [7689651773]="Pants",[18423154566]="Pants",[13925390578]="Pants",[6348682339]="Pants",[108259950755140]="Pants",
            }
            local NINE_ASSET_TYPE_TO_PROP = {
                [11] = "Shirt", [12] = "Pants", [2] = "GraphicTShirt",
                [8] = "HatAccessory", [41] = "HairAccessory", [42] = "FaceAccessory",
                [43] = "NeckAccessory", [44] = "ShouldersAccessory", [45] = "FrontAccessory",
                [46] = "BackAccessory", [47] = "WaistAccessory", [64] = "TShirtAccessory",
                [65] = "ShirtAccessory", [66] = "PantsAccessory", [67] = "JacketAccessory",
                [68] = "SweaterAccessory", [69] = "ShortsAccessory", [70] = "LeftShoeAccessory",
                [71] = "RightShoeAccessory", [72] = "DressSkirtAccessory",
            }
            local function resolveAssetProp(assetId)
                local numId = tonumber(assetId)
                if not numId then return nil end
                if NINE_DISPLAY_ASSET_PROPERTIES[numId] then return NINE_DISPLAY_ASSET_PROPERTIES[numId] end
                local ok, info = pcall(function()
                    return game:GetService("MarketplaceService"):GetProductInfo(numId, Enum.InfoType.Asset)
                end)
                local prop = ok and info and NINE_ASSET_TYPE_TO_PROP[tonumber(info.AssetTypeId)]
                if prop then NINE_DISPLAY_ASSET_PROPERTIES[numId] = prop end
                return prop
            end
            local origDesc = setmetatable({}, { __mode = "k" })
            local origOutfits = setmetatable({}, { __mode = "k" })

            local function isSkinItem(c) return c:IsA("Accessory") or c:IsA("Accoutrement") or c:IsA("Shirt") or c:IsA("Pants") or c:IsA("ShirtGraphic") end

            local function attachAcc(ch, hum, acc)
                local handle = acc:FindFirstChild("Handle", true)
                pcall(function() hum:AddAccessory(acc) end)
                if not acc.Parent then acc.Parent = ch end
                if not handle or not handle:IsA("BasePart") then return acc.Parent == ch end
                local hAtt = handle:FindFirstChildWhichIsA("Attachment")
                if not hAtt then return acc.Parent == ch end
                local tAtt
                for _, d in ipairs(ch:GetDescendants()) do
                    if d:IsA("Attachment") and d.Name == hAtt.Name and not d:IsDescendantOf(acc) then tAtt = d; break end
                end
                if tAtt and tAtt.Parent:IsA("BasePart") then
                    handle.Anchored, handle.CanCollide, handle.CanTouch, handle.CanQuery, handle.Massless = false, false, false, false, true
                    handle.CFrame = tAtt.Parent.CFrame * tAtt.CFrame * hAtt.CFrame:Inverse()
                    if not handle:FindFirstChild("NINEAccessoryWeld") then
                        local w = Instance.new("WeldConstraint", handle)
                        w.Name, w.Part0, w.Part1 = "NINEAccessoryWeld", tAtt.Parent, handle
                    end
                end
                return acc.Parent == ch
            end

            local function applyDesc(hum, desc)
                for _, mName in ipairs({ "ApplyDescriptionClientServer", "ApplyDescriptionReset", "ApplyDescription" }) do
                    local okM, method = pcall(function() return hum[mName] end)
                    if okM and type(method) == "function" then
                        local copy = desc:Clone()
                        local ok = pcall(method, hum, copy)
                        copy:Destroy()
                        if ok then return true end
                    end
                end
                return false
            end

            local function setHeadless(ch, on)
                local head = ch and ch:FindFirstChild("Head")
                if not head then return end
                local tr = on and 1 or 0
                head.Transparency, head.LocalTransparencyModifier = tr, tr
                for _, c in ipairs(head:GetChildren()) do
                    if c:IsA("Decal") or c:IsA("Texture") then c.Transparency = tr end
                end
            end

            local function addAsset(ch, hum, assetId)
                assetId = tonumber(assetId)
                if not assetId then return false end
                for _, c in ipairs(ch:GetChildren()) do
                    local sid; pcall(function() sid = tonumber(c.SourceAssetId) end)
                    if sid == assetId or tonumber(c:GetAttribute("NINESkinAssetId")) == assetId then return true end
                end
                local ok, objs = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(assetId)) end)
                if not ok or type(objs) ~= "table" or #objs == 0 then
                    local loaded; pcall(function() loaded = game:GetService("InsertService"):LoadAsset(assetId) end)
                    objs = loaded and { loaded } or {}
                end
                local added = false
                for _, root in ipairs(objs) do
                    local list = {}
                    if root:IsA("Accessory") or root:IsA("Shirt") or root:IsA("Pants") or root:IsA("ShirtGraphic") then list[#list + 1] = root end
                    for _, d in ipairs(root:GetDescendants()) do
                        if d:IsA("Accessory") or d:IsA("Shirt") or d:IsA("Pants") or d:IsA("ShirtGraphic") then list[#list + 1] = d end
                    end
                    for _, src in ipairs(list) do
                        local cl = src:Clone()
                        cl:SetAttribute("NINECompleteSkin", true); cl:SetAttribute("NINESkinAssetId", assetId)
                        if cl:IsA("Accessory") then
                            if attachAcc(ch, hum, cl) then added = true end
                        else
                            for _, old in ipairs(ch:GetChildren()) do
                                if old.ClassName == cl.ClassName and old:GetAttribute("NINECompleteSkin") then old:Destroy() end
                            end
                            cl.Parent = ch; added = true
                        end
                    end
                    safeDestroy(root)
                end
                return added
            end

            local function markAndColor(ch, setData)
                local setLookup = {}
                for _, id in ipairs(setData.accessories or {}) do setLookup[id] = true end
                for _, id in ipairs(setData.clothing or {}) do setLookup[id] = true end
                for _, c in ipairs(ch:GetChildren()) do
                    if isSkinItem(c) then
                        local id; pcall(function() id = tonumber(c.SourceAssetId) end)
                        if id and setLookup[id] then c:SetAttribute("NINECompleteSkin", true) end
                    end
                end
                for _, d in ipairs(ch:GetDescendants()) do
                    if d:IsA("BasePart") then
                        local p = d
                        while p and p ~= ch do
                            if p:GetAttribute("NINECompleteSkin") then
                                if setData.color then d.Color = setData.color end
                                break
                            end
                            p = p.Parent
                        end
                    end
                end
            end

            function NINEDisplaySkin.apply(token)
                token = token or S._skinApplyToken
                local ch, setName = LP.Character, S.displaySkin
                if token ~= S._skinApplyToken or not ch or setName == "Off" or not S.customSkinEnabled then return end
                local hum = ch:FindFirstChildOfClass("Humanoid")
                local setData = NINE_DISPLAY_SKIN_SETS[setName]
                if not hum or not setData then return end

                if not origDesc[ch] then pcall(function() origDesc[ch] = hum:GetAppliedDescription():Clone() end) end
                if not origOutfits[ch] then
                    local saved = {}
                    for _, c in ipairs(ch:GetChildren()) do
                        if isSkinItem(c) then
                            local ok, cl = pcall(function() return c:Clone() end)
                            if ok and cl then saved[#saved + 1] = cl end
                        end
                    end
                    origOutfits[ch] = saved
                end

                local head = ch:FindFirstChild("Head")
                local hMesh = head and head:FindFirstChildOfClass("SpecialMesh")
                if hMesh and head:GetAttribute("NINEOrigHeadMesh") ~= nil then
                    hMesh.MeshId = head:GetAttribute("NINEOrigHeadMesh")
                    hMesh.TextureId = head:GetAttribute("NINEOrigHeadTex") or ""
                end

                for _, c in ipairs(ch:GetChildren()) do
                    if c:IsA("Accessory") or c:IsA("Accoutrement") then pcall(function() c:Destroy() end) end
                end

                local desc
                pcall(function() desc = hum:GetAppliedDescription():Clone() end)
                if not desc then pcall(function() desc = Players:GetHumanoidDescriptionFromUserId(LP.UserId) end) end
                if not desc then desc = Instance.new("HumanoidDescription") end
                for _, prop in ipairs({ "HatAccessory","HairAccessory","FaceAccessory","NeckAccessory","ShouldersAccessory","FrontAccessory","BackAccessory","WaistAccessory","ShirtAccessory","PantsAccessory","JacketAccessory","SweaterAccessory","ShortsAccessory","TShirtAccessory","DressSkirtAccessory" }) do
                    pcall(function() desc[prop] = "" end)
                end
                pcall(function() desc.Shirt, desc.Pants, desc.GraphicTShirt, desc.HatAccessory, desc.HairAccessory = 0, 0, 0, setData.hats or "", setData.hair or "" end)
                for _, list in ipairs({ setData.accessories or {}, setData.clothing or {} }) do
                    for _, id in ipairs(list) do
                        local prop = resolveAssetProp(id)
                        if prop == "Shirt" or prop == "Pants" or prop == "GraphicTShirt" then
                            desc[prop] = tonumber(id)
                        elseif prop then
                            local old = tostring(desc[prop] or "")
                            if not old:find(tostring(id), 1, true) then desc[prop] = (old == "" and tostring(id) or (old .. "," .. tostring(id))) end
                        end
                    end
                end
                applyDesc(hum, desc)
                task.wait(0.18)
                if token ~= S._skinApplyToken then desc:Destroy(); return end

                for _, id in ipairs(setData.accessories or {}) do addAsset(ch, hum, id) end
                for _, id in ipairs(setData.clothing or {}) do addAsset(ch, hum, id) end
                task.wait(0.35)
                if token ~= S._skinApplyToken then desc:Destroy(); return end

                local srcModel
                pcall(function() srcModel = Players:CreateHumanoidModelFromDescriptionAsync(desc, Enum.HumanoidRigType.R15) end)
                if srcModel then
                    for _, c in ipairs(srcModel:GetChildren()) do
                        if c:IsA("Accessory") then
                            local cl = c:Clone(); cl:SetAttribute("NINECompleteSkin", true); attachAcc(ch, hum, cl)
                        elseif c:IsA("Shirt") or c:IsA("Pants") or c:IsA("ShirtGraphic") then
                            for _, cur in ipairs(ch:GetChildren()) do if cur.ClassName == c.ClassName then safeDestroy(cur) end end
                            local cl = c:Clone(); cl:SetAttribute("NINECompleteSkin", true); cl.Parent = ch
                        end
                    end
                    srcModel:Destroy()
                end
                desc:Destroy()
                markAndColor(ch, setData)

                if setData.shirtTemplate then
                    for _, item in ipairs(ch:GetChildren()) do if item:IsA("Shirt") or item:IsA("Pants") then item:Destroy() end end
                    local sh = Instance.new("Shirt", ch); sh.ShirtTemplate = setData.shirtTemplate; sh:SetAttribute("NINECompleteSkin", true)
                    local pn = Instance.new("Pants", ch); pn.PantsTemplate = setData.pantsTemplate; pn:SetAttribute("NINECompleteSkin", true)
                end
                if setData.headMesh and hMesh then
                    if head:GetAttribute("NINEOrigHeadMesh") == nil then
                        head:SetAttribute("NINEOrigHeadMesh", hMesh.MeshId)
                        head:SetAttribute("NINEOrigHeadTex", hMesh.TextureId)
                    end
                    hMesh.MeshId, hMesh.TextureId = setData.headMesh, setData.headTexture or ""
                end
                setHeadless(ch, setData.headless == true)
            end

            function NINEDisplaySkin.off()
                local ch = LP.Character
                if not ch then return end
                local hum = ch:FindFirstChildOfClass("Humanoid")
                local head = ch:FindFirstChild("Head")
                local hMesh = head and head:FindFirstChildOfClass("SpecialMesh")
                if hMesh and head:GetAttribute("NINEOrigHeadMesh") ~= nil then
                    hMesh.MeshId = head:GetAttribute("NINEOrigHeadMesh")
                    hMesh.TextureId = head:GetAttribute("NINEOrigHeadTex") or ""
                    head:SetAttribute("NINEOrigHeadMesh", nil); head:SetAttribute("NINEOrigHeadTex", nil)
                end
                for _, c in ipairs(ch:GetChildren()) do if c:GetAttribute("NINECompleteSkin") then safeDestroy(c) end end
                if hum and origDesc[ch] then applyDesc(hum, origDesc[ch]:Clone()); task.wait(0.2) end
                if origOutfits[ch] then
                    for _, c in ipairs(ch:GetChildren()) do if isSkinItem(c) then safeDestroy(c) end end
                    for _, cl in ipairs(origOutfits[ch]) do
                        local cp = cl:Clone()
                        if cp:IsA("Accessory") and hum then attachAcc(ch, hum, cp) else cp.Parent = ch end
                    end
                end
                setHeadless(ch, false)
            end

            function NINEDisplaySkin.setSkin(name, save)
                S._skinApplyToken = S._skinApplyToken + 1
                local tok = S._skinApplyToken
                S.displaySkin = table.find(NINE_DISPLAY_SKIN_ORDER, name) and name or "Off"
                if S.displaySkin == "Off" then
                    S.customSkinEnabled = false
                    NINEDisplaySkin.off()
                else
                    S.customSkinEnabled = true
                    task.spawn(function() pcall(NINEDisplaySkin.apply, tok) end)
                end
                if S.displaySkinSelectorLabel then S.displaySkinSelectorLabel.Text = S.displaySkin == "Off" and "None" or S.displaySkin end
                if save then pcall(saveAllSettings) end
            end

            LP.CharacterAdded:Connect(function(ch)
                task.wait(0.4)
                origDesc[ch], origOutfits[ch] = nil, nil
                if S.customSkinEnabled and S.displaySkin ~= "Off" then task.spawn(NINEDisplaySkin.apply) end
            end)

            mkSect(visualPage, "COSMETICS")
            local skinChoices = { "None", "PURPLE", "BLUE", "RED", "BLACK", "GREEN", "WHITE", "BLEED 1", "BLEED 2", "BLEED 3", "BLEED 4", "BLEED 5", "BRUJO", "NAVIDAD" }
            local skinIndex = (S.displaySkin == "Off" and 1) or (table.find(skinChoices, S.displaySkin) or 1)
            local skinRow = mkRow(visualPage, 72)
            local skinTitle = mkLabel(skinRow, "Skins")
            skinTitle.Size, skinTitle.Position, skinTitle.TextSize = UDim2.new(1, -20, 0, 22), UDim2.new(0, 10, 0, 3), 12
            local skinContainer = Instance.new("Frame", skinRow)
            skinContainer.Size, skinContainer.Position, skinContainer.BackgroundTransparency, skinContainer.ZIndex = UDim2.new(1, -20, 0, 30), UDim2.new(0, 10, 1, -35), 1, 8
            local function mkSkinBtn(txt, pos)
                local b = Instance.new("TextButton", skinContainer)
                b.Size, b.Position, b.BackgroundColor3, b.BackgroundTransparency, b.BorderSizePixel = UDim2.new(0, 36, 0, 28), pos, INP, CTRL_BG_TRANSP, 0
                b.Text, b.TextColor3, b.Font, b.TextSize, b.AutoButtonColor, b.ZIndex = txt, WHITE, Enum.Font.GothamBold, 14, false, 9
                Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
                local st = Instance.new("UIStroke", b); st.Color, st.Thickness, st.Transparency, st.ApplyStrokeMode = getMutedAccent(), 1, 0.32, Enum.ApplyStrokeMode.Border
                return b, st
            end
            local skinLb, skinLSt = mkSkinBtn("<", UDim2.new(0, 0, 0, 1))
            local skinRb, skinRSt = mkSkinBtn(">", UDim2.new(1, -36, 0, 1))
            table.insert(themeToggleRegistry, function()
                local muted = getMutedAccent()
                skinLSt.Color = muted
                skinRSt.Color = muted
            end)
            local skinLabel = Instance.new("TextLabel", skinContainer)
            skinLabel.Size, skinLabel.Position, skinLabel.BackgroundTransparency = UDim2.new(1, -96, 0, 28), UDim2.new(0, 48, 0, 1), 1
            skinLabel.Text, skinLabel.TextColor3, skinLabel.Font, skinLabel.TextSize, skinLabel.TextStrokeColor3, skinLabel.TextStrokeTransparency, skinLabel.TextXAlignment, skinLabel.ZIndex = skinChoices[skinIndex], WHITE, Enum.Font.GothamBold, 16, Color3.new(0, 0, 0), 0.5, Enum.TextXAlignment.Center, 9
            local function changeSkin(dir)
                skinIndex = ((skinIndex - 1 + dir) % #skinChoices) + 1
                local sel = skinChoices[skinIndex]
                skinLabel.Text = sel
                pcall(NINEDisplaySkin.setSkin, sel == "None" and "Off" or sel, true)
            end
            skinLb.MouseButton1Click:Connect(function() changeSkin(-1) end)
            skinRb.MouseButton1Click:Connect(function() changeSkin(1) end)
            S.displaySkinSelectorLabel = skinLabel
            _G.NINEDisplaySkinSelectorRefresh = function(name)
                local sel = (name == nil or name == "Off") and "None" or name
                skinIndex = table.find(skinChoices, sel) or 1
                skinLabel.Text = skinChoices[skinIndex]
            end
        end

        -- ==================== PESTAÑA CONFIG ====================
        local configPage = contentPages["Config"]
        mkSect(configPage, "SOCIAL")
        do
            local row = mkRow(configPage, 42)
            mkLabel(row, "DC")
            local copyBtn = Instance.new("TextButton", row)
            copyBtn.Size, copyBtn.Position = UDim2.new(0, 108, 0, 28), UDim2.new(1, -118, 0.5, -14)
            copyBtn.BackgroundColor3, copyBtn.BackgroundTransparency, copyBtn.BorderSizePixel = getThemeColor(), 0.78, 0
            copyBtn.Text, copyBtn.TextColor3, copyBtn.Font, copyBtn.TextSize = "COPY", WHITE, Enum.Font.GothamBold, 12
            copyBtn.AutoButtonColor, copyBtn.ZIndex = false, 9
            Instance.new("UICorner", copyBtn).CornerRadius = UDim.new(0, 8)
            local copyStroke = Instance.new("UIStroke", copyBtn)
            copyStroke.Color, copyStroke.Thickness, copyStroke.Transparency = getThemeColor(), 1, 0.25
            table.insert(themeToggleRegistry, function()
                local accent = getThemeColor()
                copyBtn.BackgroundColor3 = accent
                copyStroke.Color = accent
            end)
            copyBtn.Activated:Connect(function()
                local invite = "https://discord.gg/EbFrMchyyr"
                local copied = false
                if type(setclipboard) == "function" then
                    copied = pcall(setclipboard, invite)
                elseif type(toclipboard) == "function" then
                    copied = pcall(toclipboard, invite)
                elseif type(syn) == "table" and type(syn.write_clipboard) == "function" then
                    copied = pcall(syn.write_clipboard, invite)
                elseif type(Clipboard) == "table" and type(Clipboard.set) == "function" then
                    copied = pcall(Clipboard.set, invite)
                end
                copyBtn.Text = copied and "COPIED ✓" or "COPY FAILED"
                task.delay(1.5, function()
                    if copyBtn and copyBtn.Parent then copyBtn.Text = "COPY" end
                end)
            end)
        end

        mkSect(configPage, "INTERFACE")
        do
            local wrap = Instance.new("Frame", configPage)
            wrap.Size, wrap.BackgroundColor3, wrap.BackgroundTransparency, wrap.BorderSizePixel, wrap.LayoutOrder, wrap.ZIndex = UDim2.new(1, -4, 0, 104), ROW_BG, ROW_BG_TRANSP, 0, nextOrder(configPage), 7
            Instance.new("UICorner", wrap).CornerRadius = UDim.new(0, 10)
            local ws = Instance.new("UIStroke", wrap); ws.Color, ws.Thickness, ws.Transparency = ROW_BORDER, 1, 0.72
            local ttl = Instance.new("TextLabel", wrap)
            ttl.Size, ttl.Position, ttl.BackgroundTransparency = UDim2.new(1, -20, 0, 22), UDim2.new(0, 10, 0, 6), 1
            ttl.Text, ttl.TextColor3, ttl.Font, ttl.TextSize, ttl.TextStrokeColor3, ttl.TextStrokeTransparency, ttl.TextXAlignment, ttl.ZIndex = "Background Image", WHITE, Enum.Font.GothamBold, 15, Color3.new(0, 0, 0), 0.45, Enum.TextXAlignment.Left, 8
            local scroll = Instance.new("ScrollingFrame", wrap)
            scroll.Size, scroll.Position, scroll.BackgroundTransparency, scroll.BorderSizePixel = UDim2.new(1, -64, 0, 62), UDim2.new(0, 32, 0, 34), 1, 0
            scroll.ScrollBarThickness, scroll.ScrollingDirection, scroll.AutomaticCanvasSize, scroll.CanvasSize, scroll.ClipsDescendants, scroll.ZIndex = 0, Enum.ScrollingDirection.X, Enum.AutomaticSize.X, UDim2.new(), true, 8
            local sl = Instance.new("UIListLayout", scroll)
            sl.FillDirection, sl.Padding, sl.SortOrder, sl.VerticalAlignment = Enum.FillDirection.Horizontal, UDim.new(0, 8), Enum.SortOrder.LayoutOrder, Enum.VerticalAlignment.Center
            local sp = Instance.new("UIPadding", scroll); sp.PaddingLeft, sp.PaddingRight = UDim.new(0, 2), UDim.new(0, 2)

            local bgThumbs = {}
            local bgAccents = {
                [1] = Color3.fromRGB(254, 254, 254), [2] = Color3.fromRGB(60, 135, 90),
                [3] = Color3.fromRGB(175, 95, 255), [4] = Color3.fromRGB(60, 110, 255), [5] = Color3.fromRGB(255, 220, 40),
            }
            local function refreshBg()
                for idx, b in pairs(bgThumbs) do
                    local sel = (idx == backgroundIndex)
                    local st = b:FindFirstChildOfClass("UIStroke")
                    if st then st.Color, st.Thickness, st.Transparency = sel and WHITE or ROW_BORDER, sel and 2 or 1, sel and 0 or 0.62 end
                    local tk = b:FindFirstChild("Tick")
                    if tk then tk.Visible = sel end
                end
                local acc = bgAccents[backgroundIndex] or COLOR_THEMES[currentColorTheme] or Color3.fromRGB(180, 180, 190)
                selectedColor = acc
                pcall(updateAllUIThemeColors, acc)
                for _, paintToggle in ipairs(themeToggleRegistry) do pcall(paintToggle) end
                if type(NINESyncE01Theme) == "function" then pcall(NINESyncE01Theme, acc) end
            end

            for i, id in ipairs(backgroundImages) do
                local b = Instance.new("ImageButton", scroll)
                b.Size, b.BackgroundColor3, b.BackgroundTransparency, b.BorderSizePixel, b.AutoButtonColor, b.LayoutOrder, b.ZIndex, b.ScaleType = UDim2.new(0, 56, 0, 56), ROW_BG, 0.15, 0, false, i, 9, Enum.ScaleType.Crop
                b.Image = "rbxthumb://type=Asset&id=" .. id .. "&w=150&h=150"
                Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
                local st = Instance.new("UIStroke", b); st.Color, st.Thickness, st.Transparency = ROW_BORDER, 1, 0.62
                local tk = Instance.new("TextLabel", b)
                tk.Name, tk.Size, tk.Position, tk.BackgroundTransparency = "Tick", UDim2.new(0, 16, 0, 16), UDim2.new(1, -18, 0, 2), 1
                tk.Text, tk.TextColor3, tk.Font, tk.TextSize, tk.Visible, tk.ZIndex = utf8.char(10003), WHITE, Enum.Font.GothamBlack, 14, false, 11
                b.MouseButton1Click:Connect(function()
                    backgroundIndex = i
                    local bi = main and main:FindFirstChild("BackgroundImage")
                    if bi then
                        bi.Image = "rbxassetid://" .. id
                        bi.BackgroundTransparency = 1
                        bi.ImageTransparency = backgroundImageTransparency
                    end
                    refreshBg()
                    pcall(saveAllSettings)
                end)
                bgThumbs[i] = b
            end
            for _, arr in ipairs({ { "<", -1, UDim2.new(0, 4, 0, 34) }, { ">", 1, UDim2.new(1, -28, 0, 34) } }) do
                local a = Instance.new("TextButton", wrap)
                a.Size, a.Position, a.BackgroundTransparency, a.Text, a.TextColor3, a.Font, a.TextSize, a.AutoButtonColor, a.ZIndex = UDim2.new(0, 24, 0, 56), arr[3], 1, arr[1], WHITE, Enum.Font.GothamBlack, 18, false, 10
                a.MouseButton1Click:Connect(function()
                    local mx = math.max(0, scroll.AbsoluteCanvasSize.X - scroll.AbsoluteSize.X)
                    TS:Create(scroll, TweenInfo.new(0.2), { CanvasPosition = Vector2.new(_clamp(scroll.CanvasPosition.X + arr[2] * 128, 0, mx), 0) }):Play()
                end)
            end
            refreshBg()
            _G.NINERefreshBgPicker = refreshBg
        end

        do
            local row = mkRow(configPage, 42)
            mkLabel(row, "Button Type")
            local selector = Instance.new("Frame", row)
            selector.Name = "ButtonTypeStepper"
            selector.Size = UDim2.new(0, 150, 0, 28)
            selector.Position = UDim2.new(1, -160, 0.5, -14)
            selector.BackgroundTransparency = 1
            selector.ZIndex = 10

            local function makeTypeArrow(symbol, pos)
                local b = Instance.new("TextButton", selector)
                b.Size = UDim2.new(0, 28, 0, 28)
                b.Position = pos
                b.BackgroundColor3 = Color3.fromRGB(35, 37, 43)
                b.BackgroundTransparency = 0.04
                b.BorderSizePixel = 0
                b.Text = symbol
                b.TextColor3 = WHITE
                b.Font = Enum.Font.GothamBlack
                b.TextSize = 17
                b.AutoButtonColor = false
                b.ZIndex = 11
                Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
                local st = Instance.new("UIStroke", b)
                st.Color, st.Thickness, st.Transparency = getMutedAccent(), 1, 0.35
                return b, st
            end

            local prevBtn, prevStroke = makeTypeArrow("-", UDim2.new(0, 0, 0, 0))
            local nextBtn, nextStroke = makeTypeArrow("+", UDim2.new(1, -28, 0, 0))
            local valueBox = Instance.new("Frame", selector)
            valueBox.Size = UDim2.new(0, 86, 0, 28)
            valueBox.Position = UDim2.new(0.5, -43, 0, 0)
            valueBox.BackgroundColor3 = Color3.fromRGB(24, 26, 31)
            valueBox.BorderSizePixel = 0
            valueBox.ZIndex = 10
            Instance.new("UICorner", valueBox).CornerRadius = UDim.new(0, 8)
            local valueStroke = Instance.new("UIStroke", valueBox)
            valueStroke.Color, valueStroke.Thickness, valueStroke.Transparency = getThemeColor(), 1.1, 0.25
            local valueLabel = Instance.new("TextLabel", valueBox)
            buttonTypeValueLabel = valueLabel
            valueLabel.Size = UDim2.fromScale(1, 1)
            valueLabel.BackgroundTransparency = 1
            valueLabel.Text = buttonType
            valueLabel.TextColor3 = WHITE
            valueLabel.Font = Enum.Font.GothamBold
            valueLabel.TextSize = 11
            valueLabel.ZIndex = 11

            local function changeButtonType(direction)
                buttonType = (direction < 0) and "Default" or "Rectangle"
                valueLabel.Text = buttonType
                applyButtonType()
                saveAllSettings()
                local target = direction < 0 and prevBtn or nextBtn
                local original = target.Size
                TS:Create(target, TweenInfo.new(0.1, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                    Size = UDim2.new(0, 31, 0, 31)
                }):Play()
                task.delay(0.11, function()
                    if target.Parent then
                        TS:Create(target, TweenInfo.new(0.12), {Size = original}):Play()
                    end
                end)
            end
            prevBtn.Activated:Connect(function() changeButtonType(-1) end)
            nextBtn.Activated:Connect(function() changeButtonType(1) end)
            table.insert(themeToggleRegistry, function()
                local tc = getThemeColor()
                valueStroke.Color = tc
                prevStroke.Color, nextStroke.Color = getMutedAccent(tc), getMutedAccent(tc)
            end)
        end

        do
            local row = mkRow(configPage, 38); mkLabel(row, "UI Scale")
            uiScaleStepperSet = mkStepper(row, uiScaleValue, 50, 150, 5, 0, function(v)
                uiScaleValue = _clamp(_floor(v + 0.5), 50, 150)
                local s = uiScaleValue / 100
                if mainUIScale then mainUIScale.Scale = s end
                if main then
                    _clampAbsPos(main, GUI_W * s, GUI_H * s)
                    _menuHomePos = main.Position
                end
                saveAllSettings()
            end)
        end

        mkSect(configPage, "MOBILE BUTTONS")
        do
            local row = mkRow(configPage, 38); mkLabel(row, "Mobile Buttons Size")
            floatScaleStepperSet = mkStepper(row, floatingButtonScale, 0.5, 2.0, 0.05, 2, function(v)
                floatingButtonScale = _clamp(v, 0.5, 2.0)
                applyFloatingButtonScale()
                saveAllSettings()
            end)
        end
        hideMobileBtnsSetVisual = mkToggle(configPage, "Hide Mobile Buttons", function(on) setMobileButtonsHidden(on); saveAllSettings() end)

        mkSect(configPage, "UI LOCK")
        setLockUIVisual = mkToggle(configPage, "Lock UI", function(on) uiLocked = on == true; pcall(saveAllSettings) end)

        do
            local row = mkRow(configPage, 42); mkLabel(row, "RESET BUTTONS")
            local btn = Instance.new("TextButton", row)
            btn.Size, btn.Position = UDim2.new(0, 86, 0, 28), UDim2.new(1, -96, 0.5, -14)
            btn.BackgroundColor3, btn.BackgroundTransparency, btn.BorderSizePixel = getThemeColor(), 0.8, 0
            btn.Text, btn.TextColor3, btn.Font, btn.TextSize, btn.AutoButtonColor, btn.ZIndex = "RESET", getThemeColor(), Enum.Font.GothamBold, 13, false, 8
            Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
            local state, db = 0, false
            local function syncResetBtnTheme()
                if state ~= 0 then return end
                local tc = getThemeColor()
                btn.BackgroundColor3 = tc
                btn.BackgroundTransparency = 0.8
                btn.TextColor3 = tc
            end
            table.insert(themeToggleRegistry, syncResetBtnTheme)
            btn.MouseButton1Click:Connect(function()
                if db then return end
                if state == 0 then
                    state = 1
                    btn.Text = "CONFIRM?"
                    btn.BackgroundColor3 = Color3.fromRGB(230, 58, 72)
                    btn.BackgroundTransparency = 0.2
                    btn.TextColor3 = WHITE
                    task.delay(2, function()
                        if btn.Parent and state == 1 then
                            state = 0
                            btn.Text = "RESET"
                            syncResetBtnTheme()
                        end
                    end)
                else
                    db = true
                    state = 0
                    resetFloatingPositions()
                    btn.Text = "RESET ✓"
                    syncResetBtnTheme()
                    task.delay(1.2, function()
                        if btn.Parent then
                            btn.Text = "RESET"
                            db = false
                        end
                    end)
                end
            end)
        end

        do
            local row = mkRow(configPage, 42); mkLabel(row, "RESET CONFIG")
            local delBtn = Instance.new("TextButton", row)
            delBtn.Size, delBtn.Position = UDim2.new(0, 86, 0, 28), UDim2.new(1, -96, 0.5, -14)
            delBtn.BackgroundColor3, delBtn.BackgroundTransparency, delBtn.BorderSizePixel = Color3.fromRGB(205, 42, 42), 0.28, 0
            delBtn.Text, delBtn.TextColor3, delBtn.Font, delBtn.TextSize, delBtn.AutoButtonColor, delBtn.ZIndex = "RESET", WHITE, Enum.Font.GothamBold, 13, false, 8
            Instance.new("UICorner", delBtn).CornerRadius = UDim.new(0, 8)
            local state, db = 0, false
            delBtn.MouseButton1Click:Connect(function()
                if db then return end
                if state == 0 then
                    state = 1; delBtn.Text = "CONFIRM?"; delBtn.BackgroundColor3 = Color3.fromRGB(230, 58, 72)
                    task.delay(2, function() if delBtn.Parent and state == 1 then state = 0; delBtn.Text = "RESET"; delBtn.BackgroundColor3 = Color3.fromRGB(205, 42, 42) end end)
                else
                    db = true
                    local okReset = pcall(resetToFactoryDefaults)
                    delBtn.Text = okReset and "DONE ✓" or "ERROR"
                    delBtn.BackgroundColor3 = Color3.fromRGB(205, 42, 42); state = 0
                    task.delay(1.5, function() if delBtn.Parent then delBtn.Text = "RESET"; db = false end end)
                end
            end)
        end

        -- ==================== PROGRESS BAR FLOTANTE ====================
        pbFrame = Instance.new("Frame", gui)
        pbFrame.AnchorPoint = Vector2.new(0.5, 0.5)
        pbFrame.Size = UDim2.new(0, 640, 0, 96)
        pbFrame.Position = type(savedProgressBarPos) == "table" and UDim2.new(savedProgressBarPos.XScale or 0, savedProgressBarPos.XOffset or 441, savedProgressBarPos.YScale or 0, savedProgressBarPos.YOffset or 600) or UDim2.new(0.4524, 0, 0.9332, 0)
        pbFrame.BackgroundColor3, pbFrame.BorderSizePixel, pbFrame.Active, pbFrame.ClipsDescendants, pbFrame.Visible, pbFrame.ZIndex = Color3.fromRGB(4, 4, 5), 0, true, true, true, 500
        pbScale = Instance.new("UIScale", pbFrame)
        applyStealBarScale()
        Instance.new("UICorner", pbFrame).CornerRadius = UDim.new(1, 0)
        local pbStroke = Instance.new("UIStroke", pbFrame)
        pbStroke.Color, pbStroke.Thickness, pbStroke.Transparency, pbStroke.ApplyStrokeMode = Color3.fromRGB(22, 22, 26), 1.8, 0.2, Enum.ApplyStrokeMode.Border

        local fillRegion = Instance.new("Frame", pbFrame)
        fillRegion.Name = "StealTrack"
        fillRegion.Size = UDim2.new(0.56, -8, 1, -16)
        fillRegion.Position = UDim2.new(0, 8, 0, 8)
        fillRegion.BackgroundColor3, fillRegion.BackgroundTransparency, fillRegion.BorderSizePixel, fillRegion.ClipsDescendants, fillRegion.ZIndex = Color3.fromRGB(12, 12, 15), 0, 0, true, 511
        Instance.new("UICorner", fillRegion).CornerRadius = UDim.new(1, 0)
        local trackStroke = Instance.new("UIStroke", fillRegion)
        trackStroke.Color, trackStroke.Thickness, trackStroke.Transparency, trackStroke.ApplyStrokeMode = Color3.fromRGB(26, 26, 30), 1.4, 0.3, Enum.ApplyStrokeMode.Border

        local tc = getThemeColor()
        progressFill = Instance.new("Frame", fillRegion)
        progressFill.Name = "ProgressFill"
        progressFill.Size, progressFill.BackgroundColor3, progressFill.BorderSizePixel, progressFill.ZIndex = UDim2.new(0, 0, 1, 0), tc, 0, 512
        Instance.new("UICorner", progressFill).CornerRadius = UDim.new(1, 0)
        local fg = Instance.new("UIGradient", progressFill)
        fg.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, tc:Lerp(WHITE, 0.28)),
            ColorSequenceKeypoint.new(0.5, tc),
            ColorSequenceKeypoint.new(1, tc:Lerp(Color3.new(0, 0, 0), 0.25)),
        })

        local stealLabel = Instance.new("TextLabel", fillRegion)
        stealLabel.Name, stealLabel.Size, stealLabel.Position, stealLabel.BackgroundTransparency = "StealLabel", UDim2.new(0.55, 0, 1, 0), UDim2.new(0, 26, 0, 0), 1
        stealLabel.Text, stealLabel.TextColor3, stealLabel.Font, stealLabel.TextSize, stealLabel.TextXAlignment, stealLabel.TextYAlignment = "STEAL", WHITE, Enum.Font.GothamBlack, 28, Enum.TextXAlignment.Left, Enum.TextYAlignment.Center
        stealLabel.TextStrokeColor3, stealLabel.TextStrokeTransparency, stealLabel.ZIndex = Color3.new(0, 0, 0), 0.2, 514

        progressPct = Instance.new("TextLabel", fillRegion)
        progressPct.Name, progressPct.Size, progressPct.Position, progressPct.BackgroundTransparency = "ProgressPct", UDim2.new(0.45, -22, 1, 0), UDim2.new(0.55, 0, 0, 0), 1
        progressPct.Text, progressPct.TextColor3, progressPct.Font, progressPct.TextSize, progressPct.TextXAlignment, progressPct.TextYAlignment = "0%", WHITE, Enum.Font.GothamBold, 25, Enum.TextXAlignment.Right, Enum.TextYAlignment.Center
        progressPct.TextStrokeColor3, progressPct.TextStrokeTransparency, progressPct.ZIndex = Color3.new(0, 0, 0), 0.2, 514

        local statsRow = Instance.new("Frame", pbFrame)
        statsRow.Name, statsRow.Size, statsRow.Position, statsRow.BackgroundTransparency, statsRow.ZIndex = "StatsRow", UDim2.new(0.44, -22, 1, 0), UDim2.new(0.56, 12, 0, 0), 1, 512
        local fpsNeon = Instance.new("TextLabel", statsRow)
        fpsNeon.Size, fpsNeon.Position, fpsNeon.BackgroundTransparency, fpsNeon.Text, fpsNeon.TextColor3, fpsNeon.Font, fpsNeon.TextSize, fpsNeon.TextXAlignment, fpsNeon.TextYAlignment, fpsNeon.TextStrokeTransparency, fpsNeon.ZIndex = UDim2.new(0.46, 0, 1, 0), UDim2.new(0, 4, 0, 0), 1, "FPS:0", WHITE, Enum.Font.GothamBold, 25, Enum.TextXAlignment.Left, Enum.TextYAlignment.Center, 0.35, 514
        local pingLabel = Instance.new("TextLabel", statsRow)
        pingLabel.Size, pingLabel.Position, pingLabel.BackgroundTransparency, pingLabel.Text, pingLabel.TextColor3, pingLabel.Font, pingLabel.TextSize, pingLabel.TextXAlignment, pingLabel.TextYAlignment, pingLabel.TextStrokeTransparency, pingLabel.ZIndex = UDim2.new(0.54, -2, 1, 0), UDim2.new(0.46, 2, 0, 0), 1, "PING:0", WHITE, Enum.Font.GothamBold, 25, Enum.TextXAlignment.Left, Enum.TextYAlignment.Center, 0.35, 514

        task.spawn(function()
            local frameCount, lastSampleAt, fpsAvg = 0, _tick(), 60
            local c = RunService.RenderStepped:Connect(function()
                frameCount = frameCount + 1
            end)
            while pbFrame.Parent do
                task.wait(0.5)
                local now = _tick()
                local elapsed = now - lastSampleAt
                if elapsed > 0 then
                    fpsAvg = frameCount / elapsed
                    frameCount, lastSampleAt = 0, now
                end
                local ping = 0; pcall(function() ping = LP:GetNetworkPing() * 1000 end)
                fpsNeon.Text = string.format("FPS:%d", _floor(fpsAvg + 0.5))
                pingLabel.Text = string.format("PING:%d", _floor(ping + 0.5))
            end
            safeDisconnect(c)
        end)

        drag(pbFrame)
        drag(main)
    end

    -- ========================================================================
    -- PANEL MÓVIL Y BOTONES FLOTANTES UNIFICADOS
    -- ========================================================================
    local function attachGuiParent(panel)
        pcall(function() if syn and syn.protect_gui then syn.protect_gui(panel) end end)
        if not pcall(function() panel.Parent = CoreGui end) then
            panel.Parent = LP:WaitForChild("PlayerGui")
        end
    end

    local function buildFloatingGuiShell(name, displayOrder, defaultPos, savedPos, labelText)
        local panel = Instance.new("ScreenGui")
        panel.Name, panel.ResetOnSpawn, panel.IgnoreGuiInset, panel.ZIndexBehavior, panel.DisplayOrder = name, false, true, Enum.ZIndexBehavior.Sibling, displayOrder
        attachGuiParent(panel)

        local btnFrame = Instance.new("Frame", panel)
        btnFrame.Name, btnFrame.AnchorPoint, btnFrame.Size = "Frame", Vector2.new(0.5, 0.5), UDim2.new(0, 86, 0, 86)
        btnFrame.Position = type(savedPos) == "table" and UDim2.new(savedPos.XScale or 0, savedPos.XOffset or 0, savedPos.YScale or 0, savedPos.YOffset or 0) or defaultPos
        btnFrame.BackgroundColor3, btnFrame.BackgroundTransparency, btnFrame.BorderSizePixel, btnFrame.ZIndex = Color3.new(0, 0, 0), 0, 0, 20

        local btnCorner = Instance.new("UICorner", btnFrame); btnCorner.CornerRadius = UDim.new(0.14, 0)

        local bgGrad = Instance.new("UIGradient", btnFrame)
        bgGrad.Name, bgGrad.Rotation = "BtnGrad", 90
        bgGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.new(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.new(0, 0, 0)) })

        local label = Instance.new("TextLabel", btnFrame)
        label.Size, label.Position, label.BackgroundTransparency, label.Text, label.TextColor3 = UDim2.new(1, -6, 1, -6), UDim2.new(0, 3, 0, 3), 1, labelText, Color3.new(1, 1, 1)
        label.Font, label.TextSize, label.TextWrapped, label.ZIndex = Enum.Font.GothamBold, 15, true, 21

        local uiScale = Instance.new("UIScale", btnFrame); uiScale.Scale = floatingButtonScale
        table.insert(_floatingUIScales, uiScale)

        return panel, btnFrame
    end

    local function createFloatingButton(cfg)
        if cfg.existing and cfg.existing.Parent then safeDestroy(cfg.existing) end
        local panel, btnFrame = buildFloatingGuiShell(cfg.name, cfg.order, cfg.defaultPos, cfg.getSavedPos(), cfg.text)
        local conns = {}
        local function track(sig, fn) local c = sig:Connect(fn); conns[#conns + 1] = c; return c end

        panel.Destroying:Connect(function()
            for _, c in ipairs(conns) do safeDisconnect(c) end
            table.clear(conns)
            if _activeFloatingDragOwner == btnFrame then _activeFloatingDragOwner = nil end
        end)

        local dragging, hasMoved, dragStart, startAbsX, startAbsY, activeInput = false, false, nil, 0, 0, nil
        local tapThreshold = cfg.tapThreshold or 5

        track(btnFrame.InputBegan, function(inp)
            if inp.UserInputType ~= Enum.UserInputType.MouseButton1 and inp.UserInputType ~= Enum.UserInputType.Touch then return end
            if activeInput or (_activeFloatingDragOwner and _activeFloatingDragOwner ~= btnFrame) then return end
            local vp = _getViewportSize()
            startAbsX = btnFrame.Position.X.Scale * vp.X + btnFrame.Position.X.Offset
            startAbsY = btnFrame.Position.Y.Scale * vp.Y + btnFrame.Position.Y.Offset
            _activeFloatingDragOwner, activeInput, dragging, hasMoved, dragStart = btnFrame, inp, true, false, inp.Position
        end)

        track(UIS.InputChanged, function(inp)
            if not dragging or not activeInput or _activeFloatingDragOwner ~= btnFrame then return end
            local isTouchMove = activeInput.UserInputType == Enum.UserInputType.Touch and inp == activeInput
            local isMouseMove = activeInput.UserInputType == Enum.UserInputType.MouseButton1 and inp.UserInputType == Enum.UserInputType.MouseMovement
            if not isTouchMove and not isMouseMove then return end
            local delta = inp.Position - dragStart
            if delta.Magnitude > tapThreshold then hasMoved = true end
            if hasMoved and not uiLocked then
                btnFrame.Position = UDim2.new(0, startAbsX + delta.X, 0, startAbsY + delta.Y)
                local btnPx = 86 * ((floatingButtonScale and floatingButtonScale > 0) and floatingButtonScale or 0.65)
                _clampCenterPos(btnFrame, btnPx, btnPx)
            end
        end)

        track(UIS.InputEnded, function(inp)
            if not dragging or inp ~= activeInput or _activeFloatingDragOwner ~= btnFrame then return end
            if inp.UserInputType ~= Enum.UserInputType.MouseButton1 and inp.UserInputType ~= Enum.UserInputType.Touch then return end
            local delta = inp.Position - dragStart
            if not hasMoved and delta.Magnitude <= tapThreshold then
                cfg.onTap(btnFrame)
            elseif not uiLocked and hasMoved then
                local p = serializePos(btnFrame.Position)
                p.Anchor = 0.5
                cfg.onSavePos(p)
                pcall(saveAllSettings)
            end
            dragging, hasMoved, activeInput, _activeFloatingDragOwner = false, false, nil, nil
        end)

        paintFloatingBtn(btnFrame, cfg.initialActive())
        return panel
    end

    function createTpBatFloatingButton()
        local dx, dy = getDefaultButtonPosition("TpBat", floatingButtonScale)
        tpBatFloatingButton = createFloatingButton({
            name = "TpBatButton", order = 22, text = "TP BAT",
            defaultPos = UDim2.new(0, dx, 0, dy),
            getSavedPos = function() return tpBatFloatingPos end,
            onSavePos = function(p) tpBatFloatingPos = p end,
            initialActive = function() return batDesyncTpEnabled == true end,
            onTap = function(btnFrame) toggleBatDesyncTp(); paintFloatingBtn(btnFrame, batDesyncTpEnabled) end,
        })
        return tpBatFloatingButton
    end

    function createBatBypassFloatingButton()
        local dx, dy = getDefaultButtonPosition("BatBypass", floatingButtonScale)
        batBypassFloatingButton = createFloatingButton({
            name = "BatBypassButton", order = 23, text = "BAT\nBYPASS",
            defaultPos = UDim2.new(0, dx, 0, dy),
            getSavedPos = function() return batBypassFloatingPos end,
            onSavePos = function(p) batBypassFloatingPos = p end,
            initialActive = function() return autoBatBypassEnabled == true end,
            onTap = function(btnFrame) toggleBatBypass(); paintFloatingBtn(btnFrame, autoBatBypassEnabled) end,
        })
        return batBypassFloatingButton
    end

    function createInstaResetFloatingButton()
        local dx, dy = getDefaultButtonPosition("InstaReset", floatingButtonScale)
        instaResetFloatingButton = createFloatingButton({
            existing = instaResetFloatingButton,
            name = "InstaResetButton", order = 24, text = "INSTA RESET", tapThreshold = 12,
            defaultPos = UDim2.new(0, dx, 0, dy),
            getSavedPos = function() return instaResetFloatingPos end,
            onSavePos = function(p) instaResetFloatingPos = p end,
            initialActive = function() return false end,
            onTap = function(btnFrame)
                paintFloatingBtn(btnFrame, true)
                local trigger = _G.InstaReset and _G.InstaReset.Trigger
                if type(trigger) == "function" then pcall(trigger) end
                task.delay(0.2, function() if btnFrame.Parent then paintFloatingBtn(btnFrame, false) end end)
            end,
        })
        return instaResetFloatingButton
    end

    function createMobilePanel()
        local panel = Instance.new("ScreenGui")
        panel.Name, panel.ResetOnSpawn, panel.IgnoreGuiInset, panel.ZIndexBehavior, panel.DisplayOrder = "NINEMobilePanel", false, true, Enum.ZIndexBehavior.Sibling, 21
        attachGuiParent(panel)

        local container = Instance.new("Frame", panel)
        container.Name, container.Size, container.Position = "FloatingPanel", UDim2.fromScale(1, 1), UDim2.fromScale(0, 0)
        container.BackgroundTransparency, container.BorderSizePixel, container.ClipsDescendants = 1, 0, false
        _mobilePanelContainer = container

        local btnContainer = Instance.new("Frame", container)
        btnContainer.Name, btnContainer.Size, btnContainer.BackgroundTransparency, btnContainer.ClipsDescendants = "ButtonsContainer", UDim2.fromScale(1, 1), 1, false

        local defs = {
            { "DropBR",    "DROP BR" },
            { "AutoLeft",  "AUTO\nLEFT" },
            { "AutoBat",   "BAT AIMBOT" },
            { "AutoRight", "AUTO\nRIGHT" },
            { "TpDown",    "TP DOWN" },
            { "Carry",     "CARRY\nSPD" },
            { "Lagger1",   "LAGGER\nNORMAL" },
            { "Lagger2",   "LAGGER\nCARRY" },
        }
        local buttons, conns = {}, {}
        panel.Destroying:Connect(function()
            for _, c in ipairs(conns) do safeDisconnect(c) end
            table.clear(conns)
        end)

        local callbacks = {
            DropBR = function(setActive)
                if autoBatEnabled then return end
                setActive(true)
                executeDropWithToggle(function(v) if dropBrainrotSetVisual then dropBrainrotSetVisual(v) end end)
                task.delay(0.3, function() setActive(false) end)
            end,
            AutoLeft = function(setActive)
                autoLeftEnabled = not autoLeftEnabled; setActive(autoLeftEnabled)
                if autoLeftEnabled then startAutoLeft() else stopAutoLeft() end
                if autoLeftSetVisual then autoLeftSetVisual(autoLeftEnabled) end
            end,
            AutoBat = function(setActive)
                if not autoBatEnabled then enableAutoBat() else disableAutoBat() end
                setActive(autoBatEnabled)
            end,
            AutoRight = function(setActive)
                autoRightEnabled = not autoRightEnabled; setActive(autoRightEnabled)
                if autoRightEnabled then startAutoRight() else stopAutoRight() end
                if autoRightSetVisual then autoRightSetVisual(autoRightEnabled) end
            end,
            TpDown = function()
                doTpDown()
                flashMobTpDown(0.05)
            end,
            Carry = function(setActive)
                speedMode = not speedMode
                if speedMode then laggerToggled, laggerCarryToggled = false, false end
                setActive(speedMode)
                if buttons.Lagger1 then buttons.Lagger1.setActive(false) end
                if buttons.Lagger2 then buttons.Lagger2.setActive(false) end
                refreshSpeedModeLabel()
            end,
            Lagger1 = function(setActive)
                speedMode = false
                if buttons.Carry then buttons.Carry.setActive(false) end
                laggerToggled = not laggerToggled
                if laggerToggled then laggerCarryToggled = false; if buttons.Lagger2 then buttons.Lagger2.setActive(false) end end
                setActive(laggerToggled)
                refreshSpeedModeLabel()
            end,
            Lagger2 = function(setActive)
                speedMode = false
                if buttons.Carry then buttons.Carry.setActive(false) end
                laggerCarryToggled = not laggerCarryToggled
                if laggerCarryToggled then laggerToggled = false; if buttons.Lagger1 then buttons.Lagger1.setActive(false) end end
                setActive(laggerCarryToggled)
                refreshSpeedModeLabel()
            end,
        }

        for _, d in ipairs(defs) do
            local name, text = d[1], d[2]
            local btn = Instance.new("TextButton", btnContainer)
            btn.Name, btn.AnchorPoint, btn.Size, btn.BorderSizePixel, btn.Text, btn.AutoButtonColor, btn.ZIndex = name, Vector2.new(0.5, 0.5), UDim2.new(0, 86, 0, 86), 0, "", false, 20
            local bScale = Instance.new("UIScale", btn); bScale.Scale = floatingButtonScale
            table.insert(_floatingUIScales, bScale)
            local sp = savedButtonPositions[name]
            if type(sp) == "table" and sp.abs then
                btn.Position = UDim2.new(0, sp.X or 0, 0, sp.Y or 0)
            else
                local dx, dy = getDefaultButtonPosition(name, floatingButtonScale)
                btn.Position = UDim2.new(0, dx, 0, dy)
            end
            local corner = Instance.new("UICorner", btn); corner.CornerRadius = UDim.new(0.14, 0)
            btn.BackgroundColor3, btn.BackgroundTransparency = Color3.new(0, 0, 0), 0
            local grad = Instance.new("UIGradient", btn); grad.Name, grad.Rotation = "BtnGrad", 90
            local lbl = Instance.new("TextLabel", btn)
            lbl.Name, lbl.Size, lbl.Position, lbl.BackgroundTransparency, lbl.Text, lbl.Font, lbl.TextSize, lbl.TextWrapped, lbl.ZIndex = "TextLabel", UDim2.new(1, -6, 1, -6), UDim2.new(0, 3, 0, 3), 1, text, Enum.Font.GothamBold, 15, true, 21

            local function setActive(s)
                btn:SetAttribute("MobActive", s == true)
                paintFloatingBtn(btn, s == true)
            end
            setActive(false)

            local dragging, hasMoved, dragStart, startAbsX, startAbsY, movedDist, activeInput = false, false, nil, 0, 0, 0, nil
            conns[#conns + 1] = btn.InputBegan:Connect(function(inp)
                if inp.UserInputType ~= Enum.UserInputType.MouseButton1 and inp.UserInputType ~= Enum.UserInputType.Touch then return end
                if dragging or (_activeFloatingDragOwner and _activeFloatingDragOwner ~= btn) then return end
                local vp = _getViewportSize()
                startAbsX = btn.Position.X.Scale * vp.X + btn.Position.X.Offset
                startAbsY = btn.Position.Y.Scale * vp.Y + btn.Position.Y.Offset
                _activeFloatingDragOwner, activeInput, dragging, hasMoved, movedDist, dragStart, _isDraggingButton = btn, inp, true, false, 0, inp.Position, true
            end)
            conns[#conns + 1] = UIS.InputChanged:Connect(function(inp)
                if not dragging or not activeInput or _activeFloatingDragOwner ~= btn then return end
                if inp ~= activeInput and not (activeInput.UserInputType == Enum.UserInputType.MouseButton1 and inp.UserInputType == Enum.UserInputType.MouseMovement) then return end
                local delta = inp.Position - dragStart
                movedDist = delta.Magnitude
                if movedDist > 5 then hasMoved = true end
                if hasMoved and not uiLocked then
                    local s = (floatingButtonScale and floatingButtonScale > 0) and floatingButtonScale or 0.65
                    local btnPx = 86 * s
                    btn.Position = UDim2.new(0, startAbsX + delta.X, 0, startAbsY + delta.Y)
                    _clampCenterPos(btn, btnPx, btnPx)
                end
            end)
            conns[#conns + 1] = UIS.InputEnded:Connect(function(inp)
                if not dragging or inp ~= activeInput or _activeFloatingDragOwner ~= btn then return end
                if inp.UserInputType ~= Enum.UserInputType.MouseButton1 and inp.UserInputType ~= Enum.UserInputType.Touch then return end
                if movedDist <= (uiLocked and 20 or 5) then
                    if callbacks[name] then callbacks[name](setActive) end
                elseif not uiLocked and hasMoved then
                    savedButtonPositions[name] = { abs = true, X = btn.Position.X.Offset, Y = btn.Position.Y.Offset }
                    pcall(saveAllSettings)
                end
                dragging, hasMoved, activeInput, movedDist, _isDraggingButton, _activeFloatingDragOwner = false, false, nil, 0, false, nil
            end)

            buttons[name] = { btn = btn, setActive = setActive }
        end

        mobSetAutoBat  = buttons.AutoBat.setActive
        mobSetAutoLeft = buttons.AutoLeft.setActive
        mobSetAutoRight= buttons.AutoRight.setActive
        mobSetDropBR   = buttons.DropBR.setActive
        mobSetTpDown   = buttons.TpDown.setActive
        mobSetCarry    = buttons.Carry.setActive
        mobSetLagger1  = buttons.Lagger1.setActive
        mobSetLagger2  = buttons.Lagger2.setActive

        mobSetAutoBat(autoBatEnabled)
        mobSetAutoLeft(autoLeftEnabled)
        mobSetAutoRight(autoRightEnabled)
        mobSetTpDown(false)
        mobSetCarry(speedMode)
        mobSetLagger1(laggerToggled)
        mobSetLagger2(laggerCarryToggled)
        return panel
    end

    local function applySavedFloatingPositions()
        if _isDraggingButton or _activeFloatingDragOwner ~= nil then return end
        applyFloatingButtonScale()
    end

    function updateUIFromLoaded()
        task.wait()
        if setAutoTpDownVisual then pcall(setAutoTpDownVisual, autoTpDownEnabled) end
        if mobSetTpDown then pcall(mobSetTpDown, false) end
        if tpHeightStepperSet then pcall(tpHeightStepperSet, tpHeightValue) end
        syncTextFieldsAndUI()
        if setAutoCarrySpeedVisual then pcall(setAutoCarrySpeedVisual, autoCarrySpeedEnabled) end
        if setAutoCarrySoftVisual then pcall(setAutoCarrySoftVisual, autoCarrySoftEnabled) end
        if setInfiniteJumpVisual then pcall(setInfiniteJumpVisual, infiniteJumpEnabled) end
        if setInfiniteJumpModeVisual then pcall(setInfiniteJumpModeVisual, InfiniteJump.mode) end
        refreshSpeedModeLabel()
        if NINEShowE01WarningSetVisual then pcall(NINEShowE01WarningSetVisual, NINEShowE01Warning) end
        if not NINEShowE01Warning then NINEE01StartedAt = nil; if NINEE01Gui then NINEE01Gui.Enabled = false end end

        if type(savedProgressBarPos) == "table" and pbFrame then
            pbFrame.AnchorPoint = Vector2.new(0.5, 0.5)
            pbFrame.Position = UDim2.new(savedProgressBarPos.XScale or 0, savedProgressBarPos.XOffset or 441, savedProgressBarPos.YScale or 0, savedProgressBarPos.YOffset or 600)
        end
        applyStealBarScale()

        if main and not main:GetAttribute("NINEButtonStyleHooked") then
            main:SetAttribute("NINEButtonStyleHooked", true)
            main.DescendantAdded:Connect(function(obj)
                if obj:IsA("TextButton") or obj:IsA("ImageButton") then
                    task.defer(function()
                        if not obj.Parent then return end
                        addCartoonButtonFeedback(obj)
                        if buttonType == "Rectangle" then
                            for _, child in ipairs(obj:GetChildren()) do
                                if child:IsA("UICorner") then
                                    if not buttonCornerDefaults[child] then buttonCornerDefaults[child] = child.CornerRadius end
                                    child.CornerRadius = UDim.new(0, 11)
                                end
                            end
                        end
                    end)
                end
            end)
        end
        local bgImg = main and main:FindFirstChild("BackgroundImage")
        if bgImg then
            local id = backgroundImages[backgroundIndex] or backgroundImages[1]
            bgImg.Image = "rbxassetid://" .. id
            bgImg.BackgroundTransparency = 1
            bgImg.ImageTransparency = backgroundImageTransparency
        end
        if _G.NINERefreshBgPicker then pcall(_G.NINERefreshBgPicker) end
        if applyMiniBtnLayout then pcall(applyMiniBtnLayout) end
        applyFloatingButtonScale()
        if setLockUIVisual then setLockUIVisual(uiLocked) end

        if antiRagdollMode == "v1" then AntiRagdollV1.start() elseif antiRagdollMode == "v2" then startAntiRagdollV2() end
        if updateAntiRagdollModeUI then updateAntiRagdollModeUI(antiRagdollMode) end
        if setAntiDieVisual then setAntiDieVisual(antiDieEnabled) end
        if antiDieEnabled then AntiDieModule.start() end
        if setAntiFlingVisual then pcall(setAntiFlingVisual, antiFlingEnabled) end
        if antiFlingEnabled then pcall(AntiFlingModule.start) else pcall(AntiFlingModule.stop) end

        if CONFIG.AUTO_STEAL_ENABLED and setInstaGrab then setInstaGrab(true); pcall(startAutoSteal) end
        if setMedusaVisual then setMedusaVisual(medusaCounterEnabled) end
        if medusaCounterEnabled and LP.Character then setupMedusaCounter(LP.Character) else stopMedusaCounter() end
        if batCounterEnabled and setBatCounterVisual then setBatCounterVisual(true); startBatCounter() end
        if setAntiLagVisual then setAntiLagVisual(antiLagEnabled) end
        if antiLagEnabled then enableAntiLag() else disableAntiLag() end

        toggleESP(espEnabled); toggleESPBox(espBoxEnabled); toggleESPTracker(espTrackerEnabled)
        toggleRagdollCountdown(ragdollCountdownEnabled); toggleAntiTpEsp(antiTpEspEnabled)
        setBaseXRay(baseXRayEnabled); if setBaseXRayVisual then setBaseXRayVisual(baseXRayEnabled) end
        setBrainrotXRay(brainrotXRayEnabled); if setBrainrotXRayVisual then setBrainrotXRayVisual(brainrotXRayEnabled) end

        if batDesyncTpSetVisual then batDesyncTpSetVisual(batDesyncTpEnabled) end
        if autoBatBypassSetVisual then autoBatBypassSetVisual(autoBatBypassEnabled) end
        if updateBatBypassModeUI then updateBatBypassModeUI(batBypassMode) end
        if stretchEnabled or stretchAmount > 0 then
            if stretchAmount <= 0 then stretchAmount = 30 end
            enableStretch()
        else
            disableStretch()
        end
        if stretchStepperSet then stretchStepperSet(stretchAmount) end
        if fovStepperSet then fovStepperSet(fovValue) end
        if fovEnabled or fovValue ~= 70 then enableCustomFov() else disableCustomFov() end

        if autoBatEnabled then pcall(enableAutoBat) else pcall(disableAutoBat) end
        if autoLeftEnabled then pcall(startAutoLeft) else pcall(stopAutoLeft) end
        if autoRightEnabled then pcall(startAutoRight) else pcall(stopAutoRight) end
        if mobSetAutoBat then mobSetAutoBat(autoBatEnabled) end
        if mobSetAutoLeft then mobSetAutoLeft(autoLeftEnabled) end
        if mobSetAutoRight then mobSetAutoRight(autoRightEnabled) end
        if mobSetCarry then mobSetCarry(speedMode) end
        if mobSetLagger1 then mobSetLagger1(laggerToggled) end
        if mobSetLagger2 then mobSetLagger2(laggerCarryToggled) end
        if bodyLockEnabled then
            if _blSuppressCount == 0 then
                if bodyLockSetVisual then bodyLockSetVisual(true) end
                startBodyLock()
            else
                if bodyLockSetVisual then bodyLockSetVisual(false) end
            end
        else
            stopBodyLock()
            if bodyLockSetVisual then bodyLockSetVisual(false) end
        end

        pcall(applySavedFloatingPositions)
        task.delay(0.15, function() pcall(applySavedFloatingPositions) end)
        updateProgressBarVisibility()
        startEnemySpeed()
        toggleLockUI(uiLocked)
    end

    -- ========================================================================
    -- INTRO ANIMADA DE NINE (PIRAMIDE DEL FENIX - 3 CARTAS EN CADENA)
    -- ========================================================================
    local INTRO_CARD_ASSETS = {
        phoenix = {
            path = "NINEIntro/card_phoenix.jpg",
            b64 = table.concat({
        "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",
            }),
        },
        crown = {
            path = "NINEIntro/card_crown.jpg",
            b64 = table.concat({
        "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",
            }),
        },
        oni = {
            path = "NINEIntro/card_oni.jpg",
            b64 = table.concat({
        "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",
            }),
        },
    }

    local function decodeIntroB64(data)
        local b = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
        data = string.gsub(data, "[^" .. b .. "=]", "")
        return (data:gsub(".", function(x)
            if x == "=" then return "" end
            local r, f = "", (b:find(x, 1, true) - 1)
            for i = 6, 1, -1 do
                r = r .. (f % 2 ^ i - f % 2 ^ (i - 1) > 0 and "1" or "0")
            end
            return r
        end):gsub("%d%d%d?%d?%d?%d?%d?%d?", function(x)
            if #x ~= 8 then return "" end
            local c = 0
            for i = 1, 8 do
                c = c + (x:sub(i, i) == "1" and 2 ^ (8 - i) or 0)
            end
            return string.char(c)
        end))
    end

    local function resolveIntroCardImage(key)
        local entry = INTRO_CARD_ASSETS[key]
        if not entry then return nil end
        local assetGetter = getcustomasset or (getgenv and getgenv().getcustomasset)
        if type(assetGetter) ~= "function" then return nil end

        pcall(function()
            if type(isfolder) == "function" and type(makefolder) == "function" then
                if not isfolder("NINEIntro") then makefolder("NINEIntro") end
            end
        end)

        local exists = false
        if type(isfile) == "function" then
            local okE, res = pcall(isfile, entry.path)
            exists = okE and res == true
        end
        if not exists and type(writefile) == "function" then
            local okDec, bin = pcall(decodeIntroB64, entry.b64)
            if okDec and type(bin) == "string" and #bin > 500 then
                pcall(writefile, entry.path, bin)
                exists = true
            end
        end
        if type(isfile) == "function" then
            local okE, res = pcall(isfile, entry.path)
            exists = okE and res == true
        end
        if exists then
            local okUri, uri = pcall(assetGetter, entry.path)
            if okUri and type(uri) == "string" and uri ~= "" then
                return uri
            end
        end
        return nil
    end

    local INTRO_SONG_URL = "https://files.catbox.moe/2eysnf.mp3"
    local INTRO_SONG_PATH = "NINEIntro/intro_song_2eysnf.mp3"

    local function fetchIntroUrlBytes(url)
        local ok, res = pcall(function() return game:HttpGet(url) end)
        if ok and type(res) == "string" and #res > 10000 then return res end
        local req = request or http_request or (http and http.request) or (syn and syn.request)
        if type(req) == "function" then
            local okR, resp = pcall(req, { Url = url, Method = "GET" })
            if okR and type(resp) == "table" and type(resp.Body) == "string" and #resp.Body > 10000 then
                return resp.Body
            end
        end
        return nil
    end

    local function resolveIntroSongUri()
        local assetGetter = getcustomasset or (getgenv and getgenv().getcustomasset)
        if type(assetGetter) ~= "function" then return nil end

        pcall(function()
            if type(isfolder) == "function" and type(makefolder) == "function" then
                if not isfolder("NINEIntro") then makefolder("NINEIntro") end
            end
        end)

        local exists = false
        if type(isfile) == "function" then
            local okE, res = pcall(isfile, INTRO_SONG_PATH)
            exists = okE and res == true
        end
        if not exists and type(writefile) == "function" then
            local bin = fetchIntroUrlBytes(INTRO_SONG_URL)
            if type(bin) == "string" and #bin > 10000 then
                pcall(writefile, INTRO_SONG_PATH, bin)
                exists = true
            end
        end
        if type(isfile) == "function" then
            local okE, res = pcall(isfile, INTRO_SONG_PATH)
            exists = okE and res == true
        end
        if exists then
            local okUri, uri = pcall(assetGetter, INTRO_SONG_PATH)
            if okUri and type(uri) == "string" and uri ~= "" then
                return uri
            end
        end
        return nil
    end

    function playNINEIntro()
        local SoundService = game:GetService("SoundService")
        safeDestroy(CoreGui:FindFirstChild("NINEIntroGui"))
        safeDestroy(SoundService:FindFirstChild("NINEIntroSound"))
        local pg = LP and LP:FindFirstChildOfClass("PlayerGui")
        if pg then safeDestroy(pg:FindFirstChild("NINEIntroGui")) end

        local GOLD_ACCENT = Color3.fromRGB(251, 146, 60)
        local GOLD_BRIGHT = Color3.fromRGB(253, 214, 128)
        local CRIMSON_ACC = Color3.fromRGB(239, 68, 68)
        local CROWN_ACC   = Color3.fromRGB(251, 191, 36)
        local OBSIDIAN_BG = Color3.fromRGB(6, 7, 11)
        local CARD_BG     = Color3.fromRGB(9, 11, 16)

        local introGui = Instance.new("ScreenGui")
        introGui.Name = "NINEIntroGui"
        introGui.ResetOnSpawn = false
        introGui.IgnoreGuiInset = true
        introGui.DisplayOrder = 250
        pcall(function() if syn and syn.protect_gui then syn.protect_gui(introGui) end end)
        if not pcall(function() introGui.Parent = CoreGui end) then
            if pg then introGui.Parent = pg else return end
        end

        local backdrop = Instance.new("Frame", introGui)
        backdrop.Name = "Backdrop"
        backdrop.Size = UDim2.fromScale(1, 1)
        backdrop.BackgroundColor3 = OBSIDIAN_BG
        backdrop.BackgroundTransparency = 1
        backdrop.BorderSizePixel = 0
        backdrop.ZIndex = 1

        local bgGrad = Instance.new("UIGradient", backdrop)
        bgGrad.Rotation = 90
        bgGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(5, 6, 10)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(14, 12, 16)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(5, 6, 10)),
        })

        local stage = Instance.new("Frame", backdrop)
        stage.Name = "Stage"
        stage.AnchorPoint = Vector2.new(0.5, 0.5)
        stage.Position = UDim2.fromScale(0.5, 0.48)
        stage.Size = UDim2.fromOffset(720, 480)
        stage.BackgroundTransparency = 1
        stage.ZIndex = 5

        local function createCardFrame(opts)
            local holder = Instance.new("Frame", stage)
            holder.Name = opts.name
            holder.AnchorPoint = Vector2.new(0.5, 0.5)
            holder.Position = UDim2.new(0.5, opts.startX, 0.5, opts.startY)
            holder.Size = UDim2.fromOffset(opts.w, opts.h)
            holder.BackgroundColor3 = CARD_BG
            holder.BackgroundTransparency = 1
            holder.Rotation = opts.startRot or 0
            holder.ZIndex = opts.zIndex
            Instance.new("UICorner", holder).CornerRadius = UDim.new(0, 14)

            local cardScale = Instance.new("UIScale", holder)
            cardScale.Scale = opts.startScale or 0.72

            local outerStroke = Instance.new("UIStroke", holder)
            outerStroke.Color = opts.accent
            outerStroke.Thickness = 1.8
            outerStroke.Transparency = 1
            outerStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

            local inner = Instance.new("Frame", holder)
            inner.AnchorPoint = Vector2.new(0.5, 0.5)
            inner.Position = UDim2.fromScale(0.5, 0.5)
            inner.Size = UDim2.new(1, -12, 1, -12)
            inner.BackgroundColor3 = Color3.fromRGB(6, 7, 10)
            inner.BackgroundTransparency = 1
            inner.ClipsDescendants = true
            inner.ZIndex = opts.zIndex + 1
            Instance.new("UICorner", inner).CornerRadius = UDim.new(0, 10)

            local innerStroke = Instance.new("UIStroke", inner)
            innerStroke.Color = opts.accent
            innerStroke.Thickness = 1
            innerStroke.Transparency = 1

            local imgUri = resolveIntroCardImage(opts.imgKey)
            local imgLabel = Instance.new("ImageLabel", inner)
            imgLabel.Size = UDim2.fromScale(1, 1)
            imgLabel.BackgroundTransparency = 1
            imgLabel.ScaleType = Enum.ScaleType.Crop
            imgLabel.Image = imgUri or ""
            imgLabel.ImageTransparency = 1
            imgLabel.ZIndex = opts.zIndex + 2

            local fallbackRank = nil
            if not imgUri then
                fallbackRank = Instance.new("TextLabel", inner)
                fallbackRank.Size = UDim2.fromScale(1, 1)
                fallbackRank.BackgroundTransparency = 1
                fallbackRank.Text = opts.rank .. "\n" .. opts.suit
                fallbackRank.TextColor3 = opts.accent
                fallbackRank.Font = Enum.Font.GothamBlack
                fallbackRank.TextSize = 28
                fallbackRank.TextTransparency = 1
                fallbackRank.ZIndex = opts.zIndex + 2
            end

            local topIndex = Instance.new("TextLabel", inner)
            topIndex.Position = UDim2.fromOffset(7, 6)
            topIndex.Size = UDim2.fromOffset(32, 28)
            topIndex.BackgroundTransparency = 1
            topIndex.Text = opts.rank .. "\n" .. opts.suit
            topIndex.TextColor3 = opts.accent
            topIndex.Font = Enum.Font.Code
            topIndex.TextSize = 11
            topIndex.TextXAlignment = Enum.TextXAlignment.Center
            topIndex.TextYAlignment = Enum.TextYAlignment.Top
            topIndex.TextTransparency = 1
            topIndex.ZIndex = opts.zIndex + 4

            local botIndex = Instance.new("TextLabel", inner)
            botIndex.AnchorPoint = Vector2.new(1, 1)
            botIndex.Position = UDim2.new(1, -7, 1, -6)
            botIndex.Size = UDim2.fromOffset(32, 28)
            botIndex.BackgroundTransparency = 1
            botIndex.Rotation = 180
            botIndex.Text = opts.rank .. "\n" .. opts.suit
            botIndex.TextColor3 = opts.accent
            botIndex.Font = Enum.Font.Code
            botIndex.TextSize = 11
            botIndex.TextXAlignment = Enum.TextXAlignment.Center
            botIndex.TextYAlignment = Enum.TextYAlignment.Top
            botIndex.TextTransparency = 1
            botIndex.ZIndex = opts.zIndex + 4

            local gleam = Instance.new("Frame", inner)
            gleam.Size = UDim2.fromScale(1, 1)
            gleam.BackgroundColor3 = Color3.new(1, 1, 1)
            gleam.BackgroundTransparency = 1
            gleam.BorderSizePixel = 0
            gleam.ZIndex = opts.zIndex + 5
            local gleamGrad = Instance.new("UIGradient", gleam)
            gleamGrad.Rotation = 25
            gleamGrad.Offset = Vector2.new(-1.3, 0)
            gleamGrad.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.4, 0.85),
                NumberSequenceKeypoint.new(0.5, 0.35),
                NumberSequenceKeypoint.new(0.6, 0.85),
                NumberSequenceKeypoint.new(1, 1),
            })

            local function setBaseZ(z)
                holder.ZIndex = z
                inner.ZIndex = z + 1
                imgLabel.ZIndex = z + 2
                if fallbackRank then fallbackRank.ZIndex = z + 2 end
                topIndex.ZIndex = z + 4
                botIndex.ZIndex = z + 4
                gleam.ZIndex = z + 5
            end

            local function setAlpha(visible, dur)
                local ti = TweenInfo.new(dur or 0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                TS:Create(holder, ti, { BackgroundTransparency = visible and 0.04 or 1 }):Play()
                TS:Create(inner, ti, { BackgroundTransparency = visible and 0 or 1 }):Play()
                TS:Create(outerStroke, ti, { Transparency = visible and 0.12 or 1 }):Play()
                TS:Create(innerStroke, ti, { Transparency = visible and 0.55 or 1 }):Play()
                TS:Create(imgLabel, ti, { ImageTransparency = visible and 0 or 1 }):Play()
                if fallbackRank then TS:Create(fallbackRank, ti, { TextTransparency = visible and 0 or 1 }):Play() end
                TS:Create(topIndex, ti, { TextTransparency = visible and 0.05 or 1 }):Play()
                TS:Create(botIndex, ti, { TextTransparency = visible and 0.05 or 1 }):Play()
            end

            local function playGleam()
                gleam.BackgroundTransparency = 0.25
                gleamGrad.Offset = Vector2.new(-1.3, 0)
                local tw = TS:Create(gleamGrad, TweenInfo.new(0.58, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { Offset = Vector2.new(1.3, 0) })
                tw:Play()
                task.delay(0.6, function()
                    if gleam and gleam.Parent then gleam.BackgroundTransparency = 1 end
                end)
            end

            return {
                holder = holder,
                scale = cardScale,
                setBaseZ = setBaseZ,
                setAlpha = setAlpha,
                playGleam = playGleam,
            }
        end

        local crownCard = createCardFrame({
            name = "CrownCard", imgKey = "crown", rank = "K", suit = "W",
            accent = CROWN_ACC, w = 166, h = 234, zIndex = 20,
            startX = 0, startY = 205, startRot = 0, startScale = 0.68,
        })
        local oniCard = createCardFrame({
            name = "OniCard", imgKey = "oni", rank = "ONI", suit = "*",
            accent = CRIMSON_ACC, w = 166, h = 234, zIndex = 25,
            startX = 0, startY = 205, startRot = 0, startScale = 0.68,
        })
        local phoenixCard = createCardFrame({
            name = "PhoenixCard", imgKey = "phoenix", rank = "IX", suit = "^",
            accent = GOLD_ACCENT, w = 192, h = 270, zIndex = 35,
            startX = 0, startY = 215, startRot = 0, startScale = 0.72,
        })

        local skipLbl = Instance.new("TextLabel", stage)
        skipLbl.Name = "SkipLabel"
        skipLbl.AnchorPoint = Vector2.new(0.5, 0.5)
        skipLbl.Position = UDim2.new(0.5, 0, 0.5, 196)
        skipLbl.Size = UDim2.fromOffset(420, 36)
        skipLbl.BackgroundTransparency = 1
        skipLbl.Text = "TAP ANYWHERE TO SKIP"
        skipLbl.TextColor3 = Color3.fromRGB(230, 234, 240)
        skipLbl.Font = Enum.Font.GothamMedium
        skipLbl.TextSize = 18
        skipLbl.TextTransparency = 1
        skipLbl.ZIndex = 50
        local skipStroke = Instance.new("UIStroke", skipLbl)
        skipStroke.Color = Color3.fromRGB(0, 0, 0)
        skipStroke.Thickness = 1.2
        skipStroke.Transparency = 1

        local skipBtn = Instance.new("TextButton", introGui)
        skipBtn.Name = "SkipButton"
        skipBtn.Size = UDim2.fromScale(1, 1)
        skipBtn.BackgroundTransparency = 1
        skipBtn.Text = ""
        skipBtn.AutoButtonColor = false
        skipBtn.ZIndex = 100

        local emberAlive = true
        local skipped = false
        local finishing = false
        local introSound = nil

        local function finishIntro(fast)
            if finishing then return end
            finishing = true
            emberAlive = false
            local d = fast and 0.22 or 0.55
            local exitTi = TweenInfo.new(d, Enum.EasingStyle.Quint, Enum.EasingDirection.In)

            if introSound and introSound.Parent then
                TS:Create(introSound, TweenInfo.new(fast and 0.22 or 0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Volume = 0 }):Play()
            end

            oniCard.setAlpha(false, fast and 0.2 or 0.45)
            TS:Create(oniCard.holder, exitTi, { Position = UDim2.new(0.5, 205, 0.5, -80), Rotation = 18 }):Play()

            if not fast then task.wait(0.12) end
            crownCard.setAlpha(false, fast and 0.2 or 0.45)
            TS:Create(crownCard.holder, exitTi, { Position = UDim2.new(0.5, -205, 0.5, -80), Rotation = -18 }):Play()

            if not fast then task.wait(0.14) end
            phoenixCard.setAlpha(false, fast and 0.22 or 0.5)
            TS:Create(phoenixCard.holder, exitTi, { Position = UDim2.new(0.5, 0, 0.5, -110), Rotation = 0 }):Play()
            TS:Create(phoenixCard.scale, exitTi, { Scale = 1.15 }):Play()

            TS:Create(skipLbl, TweenInfo.new(fast and 0.2 or 0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                TextTransparency = 1,
                Position = UDim2.new(0.5, 0, 0.5, 155),
            }):Play()
            TS:Create(skipStroke, TweenInfo.new(fast and 0.2 or 0.5), { Transparency = 1 }):Play()
            TS:Create(backdrop, TweenInfo.new(fast and 0.24 or 0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundTransparency = 1 }):Play()

            task.wait(fast and 0.25 or 0.68)
            safeDestroy(introSound)
            safeDestroy(introGui)
        end

        skipBtn.Activated:Connect(function()
            if skipped then return end
            skipped = true
            task.spawn(finishIntro, true)
        end)

        local function spawnEmber(boost)
            if not stage or not stage.Parent then return end
            local dot = Instance.new("Frame", stage)
            dot.AnchorPoint = Vector2.new(0.5, 0.5)
            local sz = boost and math.random(4, 8) or math.random(3, 6)
            dot.Size = UDim2.fromOffset(sz, sz)
            local sx = math.random(-195, 195)
            local sy = boost and math.random(10, 120) or math.random(40, 140)
            dot.Position = UDim2.new(0.5, sx, 0.5, sy)
            dot.BackgroundColor3 = (math.random(1, 2) == 1) and GOLD_ACCENT or GOLD_BRIGHT
            dot.BackgroundTransparency = boost and 0.05 or 0.15
            dot.BorderSizePixel = 0
            dot.ZIndex = 12
            Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
            local dur = (boost and math.random(8, 13) or math.random(10, 17)) / 10
            local tw = TS:Create(dot, TweenInfo.new(dur, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Position = UDim2.new(0.5, sx + math.random(-50, 50), 0.5, sy - math.random(140, 230)),
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(1, 1),
            })
            tw:Play()
            tw.Completed:Connect(function() safeDestroy(dot) end)
        end

        local function pulseCard(card, x, y, rot, sc, lift, extraScale)
            task.spawn(function()
                card.playGleam()
                TS:Create(card.holder, TweenInfo.new(0.22, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Position = UDim2.new(0.5, x, 0.5, y - (lift or 22)),
                    Rotation = rot * 0.45,
                }):Play()
                TS:Create(card.scale, TweenInfo.new(0.22, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Scale = sc + (extraScale or 0.08),
                }):Play()
                task.wait(0.23)
                if skipped or not introGui.Parent then return end
                TS:Create(card.holder, TweenInfo.new(0.28, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                    Position = UDim2.new(0.5, x, 0.5, y),
                    Rotation = rot,
                }):Play()
                TS:Create(card.scale, TweenInfo.new(0.28), { Scale = sc }):Play()
            end)
        end

        -- 1) Backdrop Fade-In + Descarga/Precarga del Audio
        TS:Create(backdrop, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundTransparency = 0.08 }):Play()

        local songUri = resolveIntroSongUri()
        if skipped or not introGui.Parent then return end
        if songUri then
            local snd = Instance.new("Sound")
            snd.Name = "NINEIntroSound"
            snd.SoundId = songUri
            snd.Volume = 0.78
            snd.Looped = false
            snd.Parent = SoundService
            introSound = snd
            local waitLoadStart = _tick()
            while not snd.IsLoaded and (_tick() - waitLoadStart) < 2.5 and not skipped and introGui.Parent do
                task.wait(0.03)
            end
            if skipped or not introGui.Parent then
                safeDestroy(snd)
                return
            end
            snd.TimePosition = 0
            snd:Play()
        end

        local fallbackStart = _tick()
        local maxObservedTime = 0
        local function getSongTime()
            local elapsed = _tick() - fallbackStart
            if introSound and introSound.Parent and introSound.IsPlaying then
                local tp = introSound.TimePosition
                if tp > maxObservedTime then maxObservedTime = tp end
                return maxObservedTime
            end
            return math.max(maxObservedTime, elapsed)
        end

        local function waitUntilBeat(targetSec)
            while not skipped and introGui.Parent do
                if getSongTime() >= targetSec then return false end
                task.wait(0.015)
            end
            return true
        end

        task.spawn(function()
            while emberAlive and introGui.Parent do
                spawnEmber(getSongTime() >= 11.5)
                task.wait(getSongTime() >= 11.5 and 0.07 or 0.11)
            end
        end)

        -- 2) Entrada de cartas sincronizada a los primeros beats (0.55s / 0.90s / 1.25s)
        local easeBack = TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        if waitUntilBeat(0.50) then return end
        crownCard.setAlpha(true, 0.25)
        TS:Create(crownCard.holder, easeBack, { Position = UDim2.new(0.5, -172, 0.5, 4), Rotation = -11 }):Play()
        TS:Create(crownCard.scale, easeBack, { Scale = 0.96 }):Play()
        crownCard.playGleam()

        if waitUntilBeat(0.86) then return end
        oniCard.setAlpha(true, 0.25)
        TS:Create(oniCard.holder, easeBack, { Position = UDim2.new(0.5, 172, 0.5, 4), Rotation = 11 }):Play()
        TS:Create(oniCard.scale, easeBack, { Scale = 0.96 }):Play()
        oniCard.playGleam()

        if waitUntilBeat(1.22) then return end
        phoenixCard.setAlpha(true, 0.25)
        TS:Create(phoenixCard.holder, easeBack, { Position = UDim2.new(0.5, 0, 0.5, -34), Rotation = 0 }):Play()
        TS:Create(phoenixCard.scale, easeBack, { Scale = 1.06 }):Play()
        phoenixCard.playGleam()

        TS:Create(skipLbl, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = UDim2.new(0.5, 0, 0.5, 176),
            TextTransparency = 0.15,
        }):Play()
        TS:Create(skipStroke, TweenInfo.new(0.45), { Transparency = 0.45 }):Play()

        -- 3) Onda en cadena al golpe de 1.55s / 1.90s / 2.25s
        if waitUntilBeat(1.52) then return end
        pulseCard(crownCard, -172, 4, -11, 0.96, 24, 0.08)

        if waitUntilBeat(1.88) then return end
        pulseCard(phoenixCard, 0, -34, 0, 1.06, 26, 0.09)

        if waitUntilBeat(2.25) then return end
        pulseCard(oniCard, 172, 4, 11, 0.96, 24, 0.08)

        -- 4) Relevo en Piramide sincronizado al golpe fuerte de 2.90s
        if waitUntilBeat(2.86) then return end
        local swapFast = TweenInfo.new(0.55, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
        crownCard.setBaseZ(16)
        oniCard.setBaseZ(28)
        phoenixCard.setBaseZ(40)

        TS:Create(crownCard.holder, swapFast, { Position = UDim2.new(0.5, 56, 0.5, 22), Rotation = 6 }):Play()
        TS:Create(crownCard.scale, swapFast, { Scale = 0.88 }):Play()
        TS:Create(oniCard.holder, swapFast, { Position = UDim2.new(0.5, -172, 0.5, 4), Rotation = -11 }):Play()
        TS:Create(oniCard.scale, swapFast, { Scale = 0.96 }):Play()
        TS:Create(phoenixCard.holder, swapFast, { Position = UDim2.new(0.5, 152, 0.5, -16), Rotation = 9 }):Play()
        TS:Create(phoenixCard.scale, swapFast, { Scale = 1.02 }):Play()
        phoenixCard.playGleam()

        -- 5) Regreso al centro al golpe fuerte de 4.25s
        if waitUntilBeat(4.20) then return end
        crownCard.setBaseZ(22)
        oniCard.setBaseZ(20)
        phoenixCard.setBaseZ(42)

        TS:Create(crownCard.holder, swapFast, { Position = UDim2.new(0.5, -172, 0.5, 4), Rotation = -11 }):Play()
        TS:Create(crownCard.scale, swapFast, { Scale = 0.96 }):Play()
        crownCard.playGleam()
        TS:Create(oniCard.holder, swapFast, { Position = UDim2.new(0.5, 172, 0.5, 4), Rotation = 11 }):Play()
        TS:Create(oniCard.scale, swapFast, { Scale = 0.96 }):Play()
        oniCard.playGleam()
        TS:Create(phoenixCard.holder, TweenInfo.new(0.58, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Position = UDim2.new(0.5, 0, 0.5, -36),
            Rotation = 0,
        }):Play()
        TS:Create(phoenixCard.scale, swapFast, { Scale = 1.08 }):Play()
        phoenixCard.playGleam()

        -- 6) Contrarrelevo 3D al golpe fuerte de 5.55s
        if waitUntilBeat(5.52) then return end
        crownCard.setBaseZ(28)
        oniCard.setBaseZ(16)
        phoenixCard.setBaseZ(44)

        TS:Create(oniCard.holder, swapFast, { Position = UDim2.new(0.5, -58, 0.5, 22), Rotation = -6 }):Play()
        TS:Create(oniCard.scale, swapFast, { Scale = 0.88 }):Play()
        TS:Create(crownCard.holder, swapFast, { Position = UDim2.new(0.5, 172, 0.5, 4), Rotation = 11 }):Play()
        TS:Create(crownCard.scale, swapFast, { Scale = 0.96 }):Play()
        crownCard.playGleam()
        TS:Create(phoenixCard.holder, swapFast, { Position = UDim2.new(0.5, -148, 0.5, -24), Rotation = -9 }):Play()
        TS:Create(phoenixCard.scale, swapFast, { Scale = 1.05 }):Play()
        phoenixCard.playGleam()

        -- 7) Abanico Real al golpe de 6.90s
        if waitUntilBeat(6.86) then return end
        crownCard.setBaseZ(22)
        oniCard.setBaseZ(24)
        phoenixCard.setBaseZ(46)

        local lockBack = TweenInfo.new(0.52, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        TS:Create(crownCard.holder, lockBack, { Position = UDim2.new(0.5, -184, 0.5, 6), Rotation = -13 }):Play()
        TS:Create(crownCard.scale, lockBack, { Scale = 0.99 }):Play()
        crownCard.playGleam()
        TS:Create(oniCard.holder, lockBack, { Position = UDim2.new(0.5, 184, 0.5, 6), Rotation = 13 }):Play()
        TS:Create(oniCard.scale, lockBack, { Scale = 0.99 }):Play()
        oniCard.playGleam()
        TS:Create(phoenixCard.holder, lockBack, { Position = UDim2.new(0.5, 0, 0.5, -42), Rotation = 0 }):Play()
        TS:Create(phoenixCard.scale, lockBack, { Scale = 1.12 }):Play()
        phoenixCard.playGleam()

        -- 8) Pulsos del buildup (8.25s / 8.90s / 9.55s) + Carga pre-drop (10.90s)
        if waitUntilBeat(8.22) then return end
        pulseCard(crownCard, -184, 6, -13, 0.99, 20, 0.07)

        if waitUntilBeat(8.88) then return end
        pulseCard(phoenixCard, 0, -42, 0, 1.12, 22, 0.08)

        if waitUntilBeat(9.52) then return end
        pulseCard(oniCard, 184, 6, 13, 0.99, 20, 0.07)

        if waitUntilBeat(10.86) then return end
        local chargeTi = TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        TS:Create(crownCard.holder, chargeTi, { Position = UDim2.new(0.5, -142, 0.5, 10), Rotation = -7 }):Play()
        TS:Create(crownCard.scale, chargeTi, { Scale = 0.92 }):Play()
        TS:Create(oniCard.holder, chargeTi, { Position = UDim2.new(0.5, 142, 0.5, 10), Rotation = 7 }):Play()
        TS:Create(oniCard.scale, chargeTi, { Scale = 0.92 }):Play()
        TS:Create(phoenixCard.holder, chargeTi, { Position = UDim2.new(0.5, 0, 0.5, -24), Rotation = 0 }):Play()
        TS:Create(phoenixCard.scale, chargeTi, { Scale = 1.00 }):Play()

        -- 9) DROP PRINCIPAL (11.55s) + Remates de drop (12.55s / 13.25s / 14.25s / 15.25s)
        if waitUntilBeat(11.52) then return end
        local dropBack = TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        TS:Create(crownCard.holder, dropBack, { Position = UDim2.new(0.5, -198, 0.5, 8), Rotation = -15 }):Play()
        TS:Create(crownCard.scale, dropBack, { Scale = 1.04 }):Play()
        crownCard.playGleam()
        TS:Create(oniCard.holder, dropBack, { Position = UDim2.new(0.5, 198, 0.5, 8), Rotation = 15 }):Play()
        TS:Create(oniCard.scale, dropBack, { Scale = 1.04 }):Play()
        oniCard.playGleam()
        TS:Create(phoenixCard.holder, dropBack, { Position = UDim2.new(0.5, 0, 0.5, -48), Rotation = 0 }):Play()
        TS:Create(phoenixCard.scale, dropBack, { Scale = 1.18 }):Play()
        phoenixCard.playGleam()
        for _ = 1, 10 do spawnEmber(true) end

        if waitUntilBeat(12.52) then return end
        pulseCard(crownCard, -198, 8, -15, 1.04, 18, 0.06)

        if waitUntilBeat(13.22) then return end
        pulseCard(phoenixCard, 0, -48, 0, 1.18, 22, 0.07)

        if waitUntilBeat(14.22) then return end
        pulseCard(oniCard, 198, 8, 15, 1.04, 18, 0.06)

        if waitUntilBeat(15.22) then return end
        crownCard.playGleam()
        oniCard.playGleam()
        phoenixCard.playGleam()

        -- 10) Salida Escalonada sincronizada con el cierre del track (~15.85s)
        if waitUntilBeat(15.85) then return end
        finishIntro(false)
    end

    -- ========================================================================
    -- ARRANQUE, RECUPERACIÓN DE CONTROLES Y KEYBINDS
    -- ========================================================================
    task.spawn(function() pcall(playNINEIntro) end)

    local buildOk, buildErr = pcall(buildGui)
    if not buildOk then
        warn("[NINE GUI] buildGui error: " .. tostring(buildErr))
        safeDestroy(CoreGui:FindFirstChild("NINE"))
        local pg = LP and LP:FindFirstChildOfClass("PlayerGui")
        if pg then safeDestroy(pg:FindFirstChild("NINE")) end
        _G.__NINE_RUNTIME, _G.NINERunning = nil, nil
        return
    end
    _G.__NINE_RUNTIME.phase = "menu_ready"

    task.defer(function()
        local ok, loaded = pcall(loadAllSettings)
        _isLoading, _configReady = false, true
        if ok and loaded then
            if applyAnimPackGlobal then
                pcall(applyAnimPackGlobal, currentAnimPack or "OFF")
            end
            local ds = _G.NINEDisplaySkinState
            if ds and ds.customSkinEnabled and ds.displaySkin ~= "Off" and NINEDisplaySkin and NINEDisplaySkin.apply then
                task.delay(0.8, function() pcall(NINEDisplaySkin.apply) end)
            end
            pcall(updateUIFromLoaded)
        else
            _lastSavedJSON = nil
            saveAllSettings()
        end
    end)

    local function ensureFloatingControls()
        local function alive(obj, name) return obj ~= nil and obj.Parent ~= nil and obj.Name == name end
        local function wipe(name)
            safeDestroy(CoreGui:FindFirstChild(name))
            local pg = LP:FindFirstChild("PlayerGui")
            if pg then safeDestroy(pg:FindFirstChild(name)) end
        end
        local recreated = false
        if not alive(MobilePanel, "NINEMobilePanel") then wipe("NINEMobilePanel"); local ok, o = pcall(createMobilePanel); if ok then MobilePanel = o; recreated = true end end
        if not alive(tpBatFloatingButton, "TpBatButton") then wipe("TpBatButton"); local ok, o = pcall(createTpBatFloatingButton); if ok then tpBatFloatingButton = o; recreated = true end end
        if not alive(batBypassFloatingButton, "BatBypassButton") then wipe("BatBypassButton"); local ok, o = pcall(createBatBypassFloatingButton); if ok then batBypassFloatingButton = o; recreated = true end end
        if not alive(instaResetFloatingButton, "InstaResetButton") then wipe("InstaResetButton"); local ok, o = pcall(createInstaResetFloatingButton); if ok then instaResetFloatingButton = o; recreated = true end end
        pcall(setMobileButtonsHidden, mobileButtonsHidden)
        if hideMobileBtnsSetVisual then pcall(hideMobileBtnsSetVisual, mobileButtonsHidden) end
        if recreated then pcall(applySavedFloatingPositions) end
    end

    do
        local cam = Workspace.CurrentCamera
        if cam then
            cam:GetPropertyChangedSignal("ViewportSize"):Connect(function()
                pcall(applyStealBarScale)
                if not _isDraggingButton and _activeFloatingDragOwner == nil then
                    pcall(applyFloatingButtonScale)
                end
            end)
        end
    end

    _G.__NINE_RUNTIME.phase = "floating_controls"
    pcall(ensureFloatingControls)
    for i = 1, 4 do task.delay(0.35 * i, function() pcall(ensureFloatingControls) end) end
    task.spawn(function()
        while _G.__NINE_RUNTIME and _G.__NINE_RUNTIME.running do
            task.wait(2.5)
            pcall(ensureFloatingControls)
        end
    end)

    _G.__NINE_RUNTIME.phase = "running"
    if LP.Character and waitForCharReady(LP.Character, 5) then
        setupMovementAndIndicators(LP.Character)
    end

    local respawnQueue = 0
    LP.CharacterAdded:Connect(function(char)
        respawnQueue = respawnQueue + 1
        local myId = respawnQueue
        safeDisconnect(stealConnection); stealConnection = nil
        isStealing = false
        autoLeftEnabled, autoRightEnabled = false, false
        stopAutoLeft(); stopAutoRight(); stopBatCounter(); stopMedusaCounter(); stopDropBrainrot()
        if autoBatEnabled then disableAutoBat() end
        if batDesyncTpEnabled then stopBatDesyncTp() end
        if autoBatBypassEnabled then disableBatBypass() end
        if bodyLockEnabled then stopBodyLock() end

        if not waitForCharReady(char, 5) or myId ~= respawnQueue then return end
        _hookedVelParts = {}
        _hookVelHRP(_setupVelChecked(char))
        setupMovementAndIndicators(char)

        if antiRagdollMode == "v1" then AntiRagdollV1.start() elseif antiRagdollMode == "v2" then startAntiRagdollV2() end
        if updateAntiRagdollModeUI then updateAntiRagdollModeUI(antiRagdollMode) end
        if AntiDieModule.enabled then task.defer(activateOnCharacter, char) end
        if CONFIG.AUTO_STEAL_ENABLED then pcall(startAutoSteal) end
        if bodyLockEnabled and _blSuppressCount == 0 and not _hasActiveAimbotOrBlocker() then
            startBodyLock()
            if bodyLockSetVisual then bodyLockSetVisual(true) end
        end
        if setMedusaVisual then setMedusaVisual(medusaCounterEnabled) end
        if medusaCounterEnabled then setupMedusaCounter(char) else stopMedusaCounter() end
        if batCounterEnabled then startBatCounter() end
        updateProgressBarVisibility()
        refreshSpeedModeLabel()
    end)

    local lastLaggerToggle = 0
    UIS.InputBegan:Connect(function(input, gpe)
        if _anyKeyListening then return end
        if input.UserInputType == Enum.UserInputType.Keyboard then
            if gpe or UIS:GetFocusedTextBox() then return end
        elseif not isGamepadInput(input) then
            return
        end
        if not isBindableInput(input) then return end
        local kc = input.KeyCode
        if not kc then return end

        if kbMatch(KB.LaggerMode, kc) then
            if _tick() - lastLaggerToggle >= 0.3 then lastLaggerToggle = _tick(); toggleLaggerCycle() end
        elseif kbMatch(KB.CarryToggle, kc) or kbMatch(KB.Carry, kc) then
            toggleCarryMode()
        elseif kbMatch(KB.LaggerCarry, kc) then
            speedMode, laggerToggled, laggerCarryToggled = false, false, not laggerCarryToggled
            resetMovementState()
        elseif kbMatch(KB.DropBrainrot, kc) then
            if not dropActive then
                if dropBrainrotSetVisual then dropBrainrotSetVisual(true) end
                executeDropWithToggle(dropBrainrotSetVisual)
            end
        elseif kbMatch(KB.TPFloor, kc) then
            doTpDown()
            flashMobTpDown(0.05)
        elseif kbMatch(KB.InstaReset, kc) then
            if instaResetFloatingButton and instaResetFloatingButton:FindFirstChild("Frame") then
                local fr = instaResetFloatingButton.Frame
                paintFloatingBtn(fr, true)
                task.delay(0.22, function() if fr.Parent then paintFloatingBtn(fr, false) end end)
            end
            if _G.InstaReset and type(_G.InstaReset.Trigger) == "function" then pcall(_G.InstaReset.Trigger) end
        elseif kbMatch(KB.AutoLeft, kc) then
            autoLeftEnabled = not autoLeftEnabled
            if autoLeftEnabled then startAutoLeft() else stopAutoLeft() end
            if autoLeftSetVisual then autoLeftSetVisual(autoLeftEnabled) end
            if mobSetAutoLeft then mobSetAutoLeft(autoLeftEnabled) end
        elseif kbMatch(KB.AutoRight, kc) then
            autoRightEnabled = not autoRightEnabled
            if autoRightEnabled then startAutoRight() else stopAutoRight() end
            if autoRightSetVisual then autoRightSetVisual(autoRightEnabled) end
            if mobSetAutoRight then mobSetAutoRight(autoRightEnabled) end
        elseif kbMatch(KB.AutoBat, kc) then
            if autoBatEnabled then disableAutoBat() else enableAutoBat() end
        elseif kbMatch(KB.TPBat, kc) then
            toggleBatDesyncTp()
        elseif kbMatch(KB.BatBypass, kc) then
            toggleBatBypass()
        elseif kbMatch(KB.GuiHide, kc) and main then
            if main.Visible then hideGui() else showGui() end
        end
    end)
end