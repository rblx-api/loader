-- A previous copy could set this flag and then stop while waiting for a
-- game-specific object. Clear that stale state so a fixed copy can start.
if _G.YoutRunning then
    warn("[Y-out] Instancia previa detectada. Se recomienda rejoin si hay comportamiento errático.")
end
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
local Stats = game:GetService("Stats")
local StarterGui = game:GetService("StarterGui")

local LP = Players.LocalPlayer
if not LP then
    local _lpConn
    _lpConn = Players.PlayerAdded:Connect(function(p) LP = p end)
    local _t0 = tick()
    while not LP and tick() - _t0 < 15 do task.wait(0.1) end
    if _lpConn then _lpConn:Disconnect() end
end
if not LP then
    warn("[Y-out] LocalPlayer no disponible en 15s. Abortando.")
    return
end

local pgui = LP:WaitForChild("PlayerGui", 20)
if not pgui then
    warn("[Y-out] PlayerGui no cargó en 20s. Abortando.")
    return
end

local camera = Workspace.CurrentCamera
-- ============================================================
-- DRAKO HUB — PREMIUM INTRO (integrada en Yout)
-- ============================================================
do
    local _introTweenService = TS  -- ya está definido arriba en Yout
    local _introPlayers = Players

    local INTRO_CONFIG = {
        IntroTime = 5.5,
        Title = "DRAKO",
        Subtitle = "HUB",
        Tagline = "NEXT GENERATION INTERFACE",
        Background = Color3.fromRGB(4, 4, 7),
        White = Color3.fromRGB(245, 245, 248),
        Gray = Color3.fromRGB(145, 145, 155),
        DarkGray = Color3.fromRGB(35, 35, 43),
        SkipText = "SKIP INTRO",
    }

    -- Limpiar si ya existía
    local _introOld = pgui:FindFirstChild("NorthHubIntro")
    if _introOld then _introOld:Destroy() end

    local function _introCreate(class, parent, props)
        local obj = Instance.new(class)
        for property, value in pairs(props or {}) do
            obj[property] = value
        end
        obj.Parent = parent
        return obj
    end

    local function _introTween(object, duration, properties, style, direction)
        local info = TweenInfo.new(
            duration,
            style or Enum.EasingStyle.Quint,
            direction or Enum.EasingDirection.Out
        )
        local animation = _introTweenService:Create(object, info, properties)
        animation:Play()
        return animation
    end

    local introGui = _introCreate("ScreenGui", pgui, {
        Name = "NorthHubIntro",
        IgnoreGuiInset = true,
        ResetOnSpawn = false,
        DisplayOrder = 999999,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    })

    local background = _introCreate("Frame", introGui, {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = INTRO_CONFIG.Background,
        BorderSizePixel = 0,
        ZIndex = 1,
    })

    _introCreate("UIGradient", background, {
        Rotation = 35,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(2, 2, 4)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(13, 13, 19)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(2, 2, 4)),
        }),
    })

    local aura = _introCreate("Frame", introGui, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.32, 0.32),
        BackgroundColor3 = Color3.fromRGB(175, 175, 190),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 2,
    })
    _introCreate("UICorner", aura, { CornerRadius = UDim.new(1, 0) })

    local topBar = _introCreate("Frame", introGui, {
        Size = UDim2.new(1, 0, 0, 5),
        Position = UDim2.new(0, 0, 0, -5),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BorderSizePixel = 0,
        ZIndex = 100,
    })

    local bottomBar = _introCreate("Frame", introGui, {
        Size = UDim2.new(1, 0, 0, 5),
        Position = UDim2.new(0, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BorderSizePixel = 0,
        ZIndex = 100,
    })

    local container = _introCreate("Frame", introGui, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.72, 0.5),
        BackgroundTransparency = 1,
        ZIndex = 10,
    })

    local scale = _introCreate("UIScale", container, { Scale = 0.78 })

    local ring = _introCreate("Frame", container, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.48),
        Size = UDim2.fromScale(0.48, 0.7),
        BackgroundTransparency = 1,
        Rotation = -15,
        ZIndex = 5,
    })
    _introCreate("UICorner", ring, { CornerRadius = UDim.new(1, 0) })
    _introCreate("UIStroke", ring, {
        Color = Color3.fromRGB(0, 200, 90),
        Thickness = 1,
        Transparency = 0.45,
    })

    local ring2 = _introCreate("Frame", container, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.48),
        Size = UDim2.fromScale(0.6, 0.48),
        BackgroundTransparency = 1,
        Rotation = 18,
        ZIndex = 5,
    })
    _introCreate("UICorner", ring2, { CornerRadius = UDim.new(1, 0) })
    _introCreate("UIStroke", ring2, {
        Color = Color3.fromRGB(0, 200, 90),
        Thickness = 1,
        Transparency = 0.6,
    })

    local crown = _introCreate("TextLabel", container, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.17),
        Size = UDim2.fromScale(0.1, 0.1),
        BackgroundTransparency = 1,
        Text = "♛",
        TextColor3 = INTRO_CONFIG.White,
        TextTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextScaled = true,
        ZIndex = 20,
    })

    local north = _introCreate("TextLabel", container, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.42),
        Size = UDim2.fromScale(0.85, 0.27),
        BackgroundTransparency = 1,
        Text = INTRO_CONFIG.Title,
        TextColor3 = INTRO_CONFIG.White,
        TextTransparency = 1,
        Font = Enum.Font.GothamBlack,
        TextScaled = true,
        TextXAlignment = Enum.TextXAlignment.Center,
        ZIndex = 20,
    })

    local northGradient = _introCreate("UIGradient", north, {
        Rotation = 90,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(190, 190, 200)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(75, 75, 85)),
        }),
    })

    _introCreate("UIStroke", north, {
        Color = Color3.fromRGB(0, 200, 90),
        Thickness = 1,
        Transparency = 0.75,
    })

    local hub = _introCreate("TextLabel", container, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.65),
        Size = UDim2.fromScale(0.4, 0.15),
        BackgroundTransparency = 1,
        Text = INTRO_CONFIG.Subtitle,
        TextColor3 = Color3.fromRGB(215, 215, 222),
        TextTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextScaled = true,
        ZIndex = 21,
    })

    local hubGradient = _introCreate("UIGradient", hub, {
        Rotation = 0,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(90, 90, 100)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(90, 90, 100)),
        }),
    })

    local divider = _introCreate("Frame", container, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.79),
        Size = UDim2.new(0, 0, 0, 1),
        BackgroundColor3 = INTRO_CONFIG.White,
        BorderSizePixel = 0,
        ZIndex = 20,
    })

    _introCreate("UIGradient", divider, {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(80, 80, 90)),
            ColorSequenceKeypoint.new(0.5, INTRO_CONFIG.White),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(80, 80, 90)),
        }),
    })

    local tagline = _introCreate("TextLabel", container, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.87),
        Size = UDim2.fromScale(0.65, 0.08),
        BackgroundTransparency = 1,
        Text = INTRO_CONFIG.Tagline,
        TextColor3 = INTRO_CONFIG.Gray,
        TextTransparency = 1,
        Font = Enum.Font.GothamMedium,
        TextSize = 10,
        ZIndex = 20,
    })

    local leftLine = _introCreate("Frame", introGui, {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.fromScale(0, 0.5),
        Size = UDim2.new(0, 0, 0, 1),
        BackgroundColor3 = INTRO_CONFIG.Gray,
        BorderSizePixel = 0,
        ZIndex = 15,
    })

    local rightLine = _introCreate("Frame", introGui, {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(1, 0.5),
        Size = UDim2.new(0, 0, 0, 1),
        BackgroundColor3 = INTRO_CONFIG.Gray,
        BorderSizePixel = 0,
        ZIndex = 15,
    })

    local loadingText = _introCreate("TextLabel", introGui, {
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 0.925),
        Size = UDim2.new(0, 220, 0, 18),
        BackgroundTransparency = 1,
        Text = "INITIALIZING  0%",
        TextColor3 = INTRO_CONFIG.Gray,
        TextTransparency = 1,
        Font = Enum.Font.GothamMedium,
        TextSize = 9,
        ZIndex = 30,
    })

    local loadingBar = _introCreate("Frame", introGui, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.955),
        Size = UDim2.new(0, 220, 0, 2),
        BackgroundColor3 = INTRO_CONFIG.DarkGray,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 30,
    })
    _introCreate("UICorner", loadingBar, { CornerRadius = UDim.new(1, 0) })

    local loadingFill = _introCreate("Frame", loadingBar, {
        Size = UDim2.new(0, 0, 1, 0),
        BackgroundColor3 = INTRO_CONFIG.White,
        BorderSizePixel = 0,
        ZIndex = 31,
    })
    _introCreate("UICorner", loadingFill, { CornerRadius = UDim.new(1, 0) })
    _introCreate("UIGradient", loadingFill, {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(90, 90, 100)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(90, 90, 100)),
        }),
    })

    local skip = _introCreate("TextButton", introGui, {
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -24, 1, -22),
        Size = UDim2.new(0, 112, 0, 32),
        BackgroundColor3 = Color3.fromRGB(18, 18, 23),
        BackgroundTransparency = 0.15,
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        ZIndex = 80,
    })
    _introCreate("UICorner", skip, { CornerRadius = UDim.new(0, 9) })

    local skipStroke = _introCreate("UIStroke", skip, {
        Color = Color3.fromRGB(100, 100, 110),
        Thickness = 1,
        Transparency = 0.25,
    })

    local skipText = _introCreate("TextLabel", skip, {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Text = INTRO_CONFIG.SkipText,
        TextColor3 = Color3.fromRGB(205, 205, 212),
        TextTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 9,
        ZIndex = 81,
    })

    local skipArrow = _introCreate("TextLabel", skip, {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -9, 0.5, 0),
        Size = UDim2.new(0, 15, 0, 15),
        BackgroundTransparency = 1,
        Text = "›",
        TextColor3 = INTRO_CONFIG.White,
        TextTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 16,
        ZIndex = 82,
    })

    local particles = _introCreate("Frame", introGui, {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        ZIndex = 4,
    })

    local random = Random.new()

    for i = 1, 32 do
        local dot = _introCreate("Frame", particles, {
            Size = UDim2.fromOffset(
                random:NextInteger(1, 3),
                random:NextInteger(1, 3)
            ),
            Position = UDim2.fromScale(
                random:NextNumber(0.03, 0.97),
                random:NextNumber(0.05, 0.95)
            ),
            BackgroundColor3 = INTRO_CONFIG.White,
            BackgroundTransparency = random:NextNumber(0.45, 0.9),
            BorderSizePixel = 0,
            ZIndex = 4,
        })
        _introCreate("UICorner", dot, { CornerRadius = UDim.new(1, 0) })

        task.spawn(function()
            while dot.Parent do
                local target = UDim2.fromScale(
                    math.clamp(dot.Position.X.Scale + random:NextNumber(-0.025, 0.025), 0, 1),
                    math.clamp(dot.Position.Y.Scale + random:NextNumber(-0.035, 0.035), 0, 1)
                )
                local anim = _introTween(dot, random:NextNumber(1.5, 3), {
                    Position = target,
                    BackgroundTransparency = random:NextNumber(0.3, 0.9),
                }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
                anim.Completed:Wait()
            end
        end)
    end

    local _introSkipped = false
    local _introFinished = false

    local function _finishIntro()
        if _introFinished then return end
        _introFinished = true

        _introTween(scale, 0.45, { Scale = 1.08 })
        _introTween(north, 0.35, { TextTransparency = 1 })
        _introTween(hub, 0.3, { TextTransparency = 1 })
        _introTween(crown, 0.25, { TextTransparency = 1 })
        _introTween(tagline, 0.25, { TextTransparency = 1 })
        _introTween(divider, 0.25, { Size = UDim2.new(0, 0, 0, 1) })
        _introTween(background, 0.5, { BackgroundTransparency = 1 })
        _introTween(aura, 0.5, { BackgroundTransparency = 1 })
        _introTween(loadingText, 0.2, { TextTransparency = 1 })
        _introTween(loadingBar, 0.2, { BackgroundTransparency = 1 })
        _introTween(skip, 0.2, { BackgroundTransparency = 1 })
        _introTween(skipText, 0.2, { TextTransparency = 1 })
        _introTween(skipArrow, 0.2, { TextTransparency = 1 })

        task.wait(0.55)
        if introGui then introGui:Destroy() end
    end

    skip.MouseButton1Click:Connect(function()
        _introSkipped = true
        _finishIntro()
    end)

    skip.MouseEnter:Connect(function()
        _introTween(skip, 0.15, { BackgroundColor3 = Color3.fromRGB(38, 38, 46) })
        _introTween(skipStroke, 0.15, { Color = INTRO_CONFIG.White, Transparency = 0 })
        _introTween(skipArrow, 0.15, { Position = UDim2.new(1, -6, 0.5, 0) })
    end)

    skip.MouseLeave:Connect(function()
        _introTween(skip, 0.15, { BackgroundColor3 = Color3.fromRGB(18, 18, 23) })
        _introTween(skipStroke, 0.15, { Color = Color3.fromRGB(100, 100, 110), Transparency = 0.25 })
        _introTween(skipArrow, 0.15, { Position = UDim2.new(1, -9, 0.5, 0) })
    end)

    _introTween(background, 0.8, { BackgroundTransparency = 0 })
    _introTween(aura, 1.1, { BackgroundTransparency = 0.94, Size = UDim2.fromScale(0.48, 0.48) })
    _introTween(topBar, 0.7, { Position = UDim2.new(0, 0, 0, 0) })
    _introTween(bottomBar, 0.7, { Position = UDim2.new(0, 0, 1, -5) })
    _introTween(scale, 1, { Scale = 1 }, Enum.EasingStyle.Back)

    task.wait(0.35)
    _introTween(crown, 0.45, { TextTransparency = 0, Position = UDim2.fromScale(0.5, 0.15) }, Enum.EasingStyle.Back)
    task.wait(0.12)
    _introTween(north, 0.7, { TextTransparency = 0, Position = UDim2.fromScale(0.5, 0.40) }, Enum.EasingStyle.Quint)
    task.wait(0.12)
    _introTween(hub, 0.55, { TextTransparency = 0, Position = UDim2.fromScale(0.5, 0.64) }, Enum.EasingStyle.Quint)
    _introTween(divider, 0.7, { Size = UDim2.new(0.48, 0, 0, 1) })
    task.delay(0.15, function() _introTween(tagline, 0.5, { TextTransparency = 0 }) end)
    task.delay(0.35, function()
        _introTween(skipText, 0.35, { TextTransparency = 0 })
        _introTween(skipArrow, 0.35, { TextTransparency = 0 })
    end)
    _introTween(loadingText, 0.35, { TextTransparency = 0 })
    _introTween(loadingBar, 0.35, { BackgroundTransparency = 0 })

    task.spawn(function()
        local start = os.clock()
        while not _introFinished and introGui.Parent do
            local elapsed = os.clock() - start
            local progress = math.clamp(elapsed / INTRO_CONFIG.IntroTime, 0, 1)
            loadingFill.Size = UDim2.new(progress, 0, 1, 0)
            loadingText.Text = string.format("INITIALIZING  %d%%", math.floor(progress * 100))
            if progress >= 1 then
                _finishIntro()
                break
            end
            RunService.RenderStepped:Wait()
        end
    end)

    task.spawn(function()
        while not _introFinished and introGui.Parent do
            local anim = _introTween(ring, 6, { Rotation = ring.Rotation + 360 }, Enum.EasingStyle.Linear)
            anim.Completed:Wait()
        end
    end)

    task.spawn(function()
        while not _introFinished and introGui.Parent do
            local anim = _introTween(ring2, 8, { Rotation = ring2.Rotation - 360 }, Enum.EasingStyle.Linear)
            anim.Completed:Wait()
        end
    end)

    task.spawn(function()
        local offset = -1
        while not _introFinished and introGui.Parent do
            offset += 0.018
            if offset > 1 then offset = -1 end
            northGradient.Offset = Vector2.new(offset, 0)
            hubGradient.Offset = Vector2.new(-offset, 0)
            task.wait(0.03)
        end
    end)

    -- Bloquear la ejecución del script mientras la intro se muestra
    -- (comentar si no quieres que bloquee, o poner <= 0.1 para que sea instantáneo)
    local _waitStart = os.clock()
    while not _introFinished and os.clock() - _waitStart < INTRO_CONFIG.IntroTime + 2 do
        task.wait(0.1)
    end
end
-- ============================================================
-- FIN DRAKO HUB INTRO
-- ============================================================
_G.YoutRunning = true
_G.YoutSession = (_G.YoutSession or 0) + 1
local _mySession = _G.YoutSession

local YOUT_LANGUAGE = "en"

local YOUT_TRANSLATIONS = {
    es = { ["RESET ALL SETTINGS"]="RESTABLECER TODO", ["SETTINGS RESET"]="AJUSTES RESTABLECIDOS", ["CONFIRM?"]="¿CONFIRMAR?", ["ERROR"]="ERROR", ["Reset All Keybinds"]="RESTABLECER TECLAS", ["RESET"]="RESTABLECER", ["Keybinds"]="TECLAS", ["Carry Mode"]="MODO CARGAR", ["Lagger Mode"]="MODO LAG", ["Auto Left"]="AUTO IZQUIERDA", ["Auto Right"]="AUTO DERECHA", ["Auto Bat"]="AUTO BATE", ["TP BAT"]="TP BATE", ["Insta Reset"]="REINICIO RÁPIDO", ["TP Down"]="TP ABAJO", ["Drop Brainrot"]="SOLTAR BRAINROT", ["Hide GUI"]="OCULTAR MENÚ", ["Normal Speed"]="VELOCIDAD NORMAL", ["Carry Speed"]="VELOCIDAD CARGAR", ["Current Mode"]="MODO ACTUAL", ["ACTIVATE"]="ACTIVAR" },
    pt = { ["RESET ALL SETTINGS"]="REDEFINIR TUDO", ["SETTINGS RESET"]="CONFIGURAÇÕES REDEFINIDAS", ["CONFIRM?"]="CONFIRMAR?", ["ERROR"]="ERRO", ["Reset All Keybinds"]="REDEFINIR TECLAS", ["RESET"]="REDEFINIR", ["Keybinds"]="TECLAS", ["Carry Mode"]="MODO CARREGAR", ["Auto Left"]="AUTO ESQUERDA", ["Auto Right"]="AUTO DIREITA", ["Hide GUI"]="OCULTAR MENU", ["Normal Speed"]="VELOCIDADE NORMAL", ["Carry Speed"]="VELOCIDADE CARREGAR", ["ACTIVATE"]="ATIVAR" },
    fr = { ["RESET ALL SETTINGS"]="RÉINITIALISER", ["SETTINGS RESET"]="PARAMÈTRES RÉINITIALISÉS", ["CONFIRM?"]="CONFIRMER ?", ["ERROR"]="ERREUR", ["Reset All Keybinds"]="RÉINITIALISER LES TOUCHES", ["RESET"]="RÉINITIALISER", ["Keybinds"]="RACCOURCIS", ["Carry Mode"]="MODE PORTER", ["Auto Left"]="AUTO GAUCHE", ["Auto Right"]="AUTO DROITE", ["Hide GUI"]="MASQUER LE MENU", ["Normal Speed"]="VITESSE NORMALE", ["Carry Speed"]="VITESSE PORTER", ["ACTIVATE"]="ACTIVER" },
    de = { ["RESET ALL SETTINGS"]="ALLES ZURÜCKSETZEN", ["SETTINGS RESET"]="EINSTELLUNGEN ZURÜCKGESETZT", ["CONFIRM?"]="BESTÄTIGEN?", ["ERROR"]="FEHLER", ["Reset All Keybinds"]="TASTEN ZURÜCKSETZEN", ["RESET"]="ZURÜCKSETZEN", ["Keybinds"]="TASTEN", ["Carry Mode"]="TRAGEMODUS", ["Auto Left"]="AUTO LINKS", ["Auto Right"]="AUTO RECHTS", ["Hide GUI"]="MENÜ AUSBLENDEN", ["Normal Speed"]="NORMALE GESCHWINDIGKEIT", ["Carry Speed"]="TRAGEGESCHWINDIGKEIT", ["ACTIVATE"]="AKTIVIEREN" },
}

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
BYPASS_AIMBOT_SPEED = 60
CONFIG_FILE = "north_" .. tostring(LP.UserId) .. ".json"
BAT_V2_HIT_DIST = 4.5
_isDraggingButton = false

backgroundIndex = 1
backgroundImages = {
    "91008119295668",
    "139809580861396",
    "128783669099588",
}

backgroundImageTransparency = 0
backgroundMode = "Background 1"
backgroundSelectorLabel = nil
backgroundTransitionBusy = false
backgroundMotionTween = nil
backgroundInitialized = false
floatingButtonScale = 1
_floatingUIScales = {}

function applyBackgroundMode(mode)
    backgroundMode = mode
    if mode ~= "None" then
        backgroundIndex = tonumber(string.match(mode, "%d+")) or 1
    end

    local targetTransparency = backgroundMode == "None" and 1 or backgroundImageTransparency
    if main then
        main.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        main.BackgroundTransparency = backgroundMode == "None" and 0 or 1
        local bgImage = main:FindFirstChild("BackgroundImage")
        if bgImage then
            if backgroundMotionTween then pcall(function() backgroundMotionTween:Cancel() end) end
            bgImage.Size = UDim2.new(1.08, 0, 1.08, 0)
            bgImage.Position = UDim2.new(-0.04, 0, -0.04, 0)

            local function finishBackground()
                if not bgImage or not bgImage.Parent then return end
                bgImage.Image = "rbxassetid://" .. backgroundImages[backgroundIndex]
                bgImage.ImageTransparency = targetTransparency
                if backgroundMode ~= "None" then
                    bgImage.Position = UDim2.new(-0.04, 0, -0.04, 0)
                    backgroundMotionTween = TS:Create(
                        bgImage,
                        TweenInfo.new(18, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
                        {Position = UDim2.new(-0.065, 0, -0.055, 0)}
                    )
                    backgroundMotionTween:Play()
                else
                    bgImage.Position = UDim2.new(0, 0, 0, 0)
                    bgImage.Size = UDim2.new(1, 0, 1, 0)
                end
            end

            if backgroundInitialized and backgroundMode ~= "None" then
                backgroundTransitionBusy = true
                local fadeOut = TS:Create(bgImage, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {ImageTransparency = 1})
                fadeOut:Play()
                fadeOut.Completed:Connect(function()
                    finishBackground()
                    TS:Create(bgImage, TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {ImageTransparency = targetTransparency}):Play()
                    backgroundTransitionBusy = false
                end)
            else
                finishBackground()
            end
            backgroundInitialized = true
        end
    end
    if backgroundSelectorLabel then backgroundSelectorLabel.Text = backgroundMode end
end

-- Monochromatic UI palette: grayscale only.
-- Theme names are preserved for compatibility with existing saved settings.
local COLOR_THEMES = {
    ["Gray"] = Color3.fromRGB(0, 200, 90),
    ["Purple"] = Color3.fromRGB(0, 200, 90),
    ["Blue"] = Color3.fromRGB(0, 200, 90),
    ["Pink"] = Color3.fromRGB(0, 200, 90),
    ["Green"] = Color3.fromRGB(0, 200, 90),
    ["Vanilla"] = Color3.fromRGB(0, 200, 90),
}

currentColorTheme = "Green"
selectedColor = COLOR_THEMES["Green"]

function getThemeColor() return selectedColor end

function youtGradient(c)
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, c:Lerp(Color3.new(1,1,1), 0.55)),
        ColorSequenceKeypoint.new(0.45, c),
        ColorSequenceKeypoint.new(1.00, c:Lerp(Color3.new(0,0,0), 0.35)),
    })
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
    if not grad then
        grad = Instance.new("UIGradient", label)
    end
    grad.Rotation = 0
    grad.Color = youtGradient(c)
end

local _lastThemeUpdate = 0
local _lastThemeColor = nil

function applyColorTheme(themeName)
    local color = COLOR_THEMES[themeName]
    if not color then return end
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
    local now = _tick()
    if color == _lastThemeColor and now - _lastThemeUpdate < 0.1 then return end
    _lastThemeUpdate = now
    _lastThemeColor = color

    if progressFill then
        progressFill.BackgroundColor3 = color
        local grad = progressFill:FindFirstChildOfClass("UIGradient")
        if grad then
            grad.Color = youtGradient(color)
            grad.Rotation = 0
        end
    end
    if pbFrame then
        local border = pbFrame:FindFirstChild("OuterStroke") or pbFrame:FindFirstChildOfClass("UIStroke")
        if border then border.Color = color end
        local fpsNeon = pbFrame:FindFirstChild("FPSNeon", true)
        if fpsNeon then fpsNeon.TextColor3 = color end
        local pingNeon = pbFrame:FindFirstChild("PingNeon", true)
        if pingNeon then pingNeon.TextColor3 = color end
        local divider = pbFrame:FindFirstChild("Divider", true)
        if divider and divider:IsA("Frame") then divider.BackgroundColor3 = color end
    end

    if _uicStroke then _uicStroke.Color = color end
    if _uicAvatarStroke then _uicAvatarStroke.Color = color end
    if _uicHandle then _uicHandle.TextColor3 = color end
    if _uicLine then _uicLine.BackgroundColor3 = color end

    local function searchAndUpdateText(parent)
        for _, child in ipairs(parent:GetDescendants()) do
            if child:IsA("TextLabel") then
                if child.Name == "DiscordText" or child.Name == "SpeedLabel" then
                    child.TextColor3 = color
                end
            end
            if child:IsA("UIStroke") then
                if child.Color == Color3.fromRGB(180, 180, 190) then child.Color = color end
            end
        end
    end
    if gui then searchAndUpdateText(gui) end
    if tpBatFloatingButton then
        paintFloatingBtn(tpBatFloatingButton:FindFirstChild("Frame"), batDesyncTpEnabled)
    end
    for _, tab in ipairs(tabButtons or {}) do
        local isActive = tab:FindFirstChild("Underline") and tab.Underline.Visible
        if isActive then
            tab.TextColor3 = Color3.fromRGB(245, 245, 255)
            tab.BackgroundColor3 = color
            tab.BackgroundTransparency = 0.15
            local tg = tab:FindFirstChild("TabBgGrad")
            if tg then tg.Color = youtGradient(color) end
        else
            tab.TextColor3 = Color3.fromRGB(150, 150, 165)
            tab.BackgroundColor3 = Color3.fromRGB(26, 26, 34)
            tab.BackgroundTransparency = 1
        end
        local ul = tab:FindFirstChild("Underline")
        if ul then ul.BackgroundColor3 = color end
        local s = tab:FindFirstChild("TabStroke")
        if s then s.Color = color end
    end
    if _G.__YoutRefreshESPTheme then pcall(_G.__YoutRefreshESPTheme, color) end
    if main then
        local titleFrame = main:FindFirstChild("Frame")
        if titleFrame then
            for _, child in ipairs(titleFrame:GetDescendants()) do
                if child:IsA("UIStroke") and child.Color == Color3.fromRGB(180, 180, 190) then
                    child.Color = color
                end
            end
        end
    end
    if colorSelectorLabel then
        colorSelectorLabel.Text = currentColorTheme
        colorSelectorLabel.TextColor3 = color
    end

    if _G._youtStealSlide then
        _G._youtStealSlide.BackgroundColor3 = color
        local sg = _G._youtStealSlide:FindFirstChildOfClass("UIGradient")
        if sg then sg.Color = youtGradient(color) end
        local ss = _G._youtStealSlide:FindFirstChildOfClass("UIStroke")
        if ss then ss.Color = color end
    end

    if miniBtn then
        local stroke = miniBtn:FindFirstChildOfClass("UIStroke")
        if stroke then stroke.Color = color end
    end

    if MobilePanel then
        for _, btn in ipairs(MobilePanel:GetChildren()) do
            if btn:IsA("TextButton") and btn:FindFirstChild("BtnGrad") then
                paintFloatingBtn(btn, btn:GetAttribute("MobActive") == true)
            end
        end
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
    local ok, res = pcall(function()
        return game:GetObjects("rbxassetid://" .. tostring(id))
    end)
    if ok and typeof(res) == "table" and #res > 0 then return res end
    ok, res = pcall(function()
        return game:GetService("InsertService"):LoadAsset(id)
    end)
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

    if not target then H:Destroy(); return false end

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
    if HOMERO_CFG.aplicarCuerpo then applyBody(char) end
    for _, e in ipairs(HOMERO_CFG.items) do attachItem(char, e) end
end

local _originalAppearance = nil

local function captureOriginalAppearance(char)
    if not char or _originalAppearance then return end
    local data = {
        bodyColors = nil,
        shirt = nil,
        pants = nil,
        headMesh = nil,
        headTexture = nil,
    }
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
    if sh then data.shirt = sh.ShirtTemplate end
    local pa = char:FindFirstChildWhichIsA("Pants")
    if pa then data.pants = pa.PantsTemplate end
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
    if not char then return end
    for _, child in ipairs(char:GetChildren()) do
        if child.Name:sub(1, #TAG) == TAG
        or child.Name == "AuFfitAccessory"
        or child.Name == "Korblox_RightLeg" then
            pcall(function() child:Destroy() end)
        elseif child:IsA("CharacterMesh") and child.BodyPart == Enum.BodyPart.Head then
            pcall(function() child:Destroy() end)
        end
    end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            local originalTransparency = part:GetAttribute("YoutOutfitOriginalTransparency")
            if originalTransparency ~= nil then
                part.Transparency = originalTransparency
                part:SetAttribute("YoutOutfitOriginalTransparency", nil)
            end
            local originalLocalTransparency = part:GetAttribute("YoutOutfitOriginalLocalTransparency")
            if originalLocalTransparency ~= nil then
                part.LocalTransparencyModifier = originalLocalTransparency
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
        local specialMesh = head:FindFirstChildWhichIsA("SpecialMesh")
        if specialMesh and specialMesh:GetAttribute("YoutOutfitCreatedMesh") then
            specialMesh:Destroy()
        elseif specialMesh and specialMesh:GetAttribute("YoutOutfitModifiedMesh") then
            specialMesh.MeshId = specialMesh:GetAttribute("YoutOutfitOriginalMeshId") or ""
            specialMesh.TextureId = specialMesh:GetAttribute("YoutOutfitOriginalTextureId") or ""
            specialMesh:SetAttribute("YoutOutfitModifiedMesh", nil)
            specialMesh:SetAttribute("YoutOutfitOriginalMeshId", nil)
            specialMesh:SetAttribute("YoutOutfitOriginalTextureId", nil)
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
    local oldKorblox = char:FindFirstChild("Korblox_RightLeg")
    if oldKorblox then pcall(function() oldKorblox:Destroy() end) end
    for _, d in ipairs(char:GetChildren()) do
        if d:IsA("CharacterMesh") and d.BodyPart == Enum.BodyPart.Head then
            pcall(function() d:Destroy() end)
        end
    end
    local head = char:FindFirstChild("Head")
    if head then
        head.Transparency = 0
        head.CanCollide = true
        head.LocalTransparencyModifier = 0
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
    for _, partName in ipairs({"RightUpperLeg", "RightLowerLeg", "RightFoot"}) do
        local limb = char:FindFirstChild(partName)
        if limb then limb.Transparency = 0 end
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
            if h then h.Transparency = 0 end
        end
    end
end

local OUTFITS = {
    { label = "OFF", customApply = applyNoOutfit },
    { accessory = 10159600649, offset = _V3new(0, 1, -0.2), shirt = "http://www.roblox.com/asset/?id=9683332638", pants = "http://www.roblox.com/asset/?id=93182020184041", headMesh = "http://www.roblox.com/asset/?id=134079402", headTexture = "http://www.roblox.com/asset/?id=133940918 ", korblox = "none", label = "Outfit 1", headlessKorblox = true },
    { accessory = 1744060292, offset = _V3new(0, 1.3, -0.2), shirt = "http://www.roblox.com/asset/?id=9683332638", pants = "http://www.roblox.com/asset/?id=93182020184041", headMesh = "http://www.roblox.com/asset/?id=134079402", headTexture = "http://www.roblox.com/asset/?id=133940918 ", korblox = "none", label = "Outfit 2", headlessKorblox = true },
    { accessory = 8349240186, offset = _V3new(0, 0.9, 0), shirt = "http://www.roblox.com/asset/?id=11926549070", pants = "http://www.roblox.com/asset/?id=13189494471", headMesh = "https://assetdelivery.roblox.com/v1/asset/?id=16673245747", headTexture = nil, korblox = "none", label = "Outfit 3", headlessKorblox = true },
    { accessory = 121097973925756, offset = _V3new(0, 0.9, 0), shirt = "http://www.roblox.com/asset/?id=123181702116947", pants = "http://www.roblox.com/asset/?id=93330291631062", headMesh = "http://www.roblox.com/asset/?id=134079402", headTexture = "http://www.roblox.com/asset/?id=133940918 ", korblox = "none", label = "Outfit 4", headlessKorblox = true },
    { label = "Homero Chino", customApply = applyHomeroOutfit },
}
local currentOutfitIndex = 1
local outfitSelectorLabel = nil

local function loadObjectsStd(id)
    local ok, res = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(id)) end)
    if ok and typeof(res) == "table" and #res > 0 then return res end
    ok, res = pcall(function() return game:GetService("InsertService"):LoadAsset(id) end)
    if ok and res then return {res} end
    return nil
end

local function applyHeadlessKorblox(char)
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
    local rightLegConfig = { id = "rbxassetid://139607718", targetBodyPart = "RightUpperLeg", partsToHide = {"RightUpperLeg", "RightLowerLeg", "RightFoot"}, scale = _V3new(1, 1, 1), offset = _CFnew(0, 0, 0) }
    local targetPart = char:FindFirstChild(rightLegConfig.targetBodyPart)
    if targetPart then
        local oldAsset = char:FindFirstChild("Korblox_RightLeg")
        if oldAsset then oldAsset:Destroy() end
        for _, partName in ipairs(rightLegConfig.partsToHide) do
            local limb = char:FindFirstChild(partName)
            if limb and limb:IsA("BasePart") then
                if limb:GetAttribute("YoutOutfitOriginalTransparency") == nil then
                    limb:SetAttribute("YoutOutfitOriginalTransparency", limb.Transparency)
                end
                limb.Transparency = 1
            end
        end
        local success, objects = pcall(function() return game:GetObjects(rightLegConfig.id) end)
        if success and objects and #objects > 0 then
            local assetModel = objects[1]
            assetModel.Name = "Korblox_RightLeg"
            local mainMesh = assetModel:IsA("BasePart") and assetModel or assetModel:FindFirstChildWhichIsA("BasePart", true)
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

function applyOutfitByIndex(index)
    local cfg = OUTFITS[index]
    if not cfg then return end
    local char = LP.Character
    if not char then return end
    clearPreviousOutfitAssets(char)
    if cfg.customApply then
        cfg.customApply(char)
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
            for _, o in ipairs(objs) do pcall(function() o:Destroy() end) end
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
                if face2 then face2.Transparency = 0 end
            end
            pcall(function()
                local neck = char:FindFirstChild("Neck")
                if neck then neck.Enabled = true end
            end)
            for _, partName in ipairs({"RightUpperLeg", "RightLowerLeg", "RightFoot"}) do
                local limb = char:FindFirstChild(partName)
                if limb then limb.Transparency = 0 end
            end
            local oldKorblox = char:FindFirstChild("Korblox_RightLeg")
            if oldKorblox then oldKorblox:Destroy() end
        end
    end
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
tpBatFloatingPos = nil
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

-- =====================================================================
-- [FIX SPEED VIOLETTE] VELOCITY HOOK
-- Ahora instala DOS hooks sobre el metatable de game:
--   __index:    devuelve _s2VelState.v (velocidad fake) a contexto externo
--   __newindex: captura escrituras externas sin aplicarlas
-- Además usa un storage compartido en _s2VelState.v para el valor visible.
-- =====================================================================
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

-- [FIX SPEED VIOLETTE] aplica velocidad con jitter + oculta la real al juego.
-- El juego verá _s2VelState.v = 16 (fake). Nosotros aplicamos la real en
-- AssemblyLinearVelocity directamente (checkcaller bypass).
local _youtVelRng = Random.new()

local function _applyVelocitySpeed(dir, speed, hrp)
    if not hrp or not hrp.Parent then return end
    if batDesyncTpEnabled or autoBatEnabled then return end
    if type(speed) ~= "number" or speed ~= speed or speed <= 0 or speed == math.huge then return end

    local verticalVelocity = hrp.AssemblyLinearVelocity.Y

    if dir and dir.Magnitude > 0.05 then
        pcall(function()
            if hrp.SetNetworkOwner then hrp:SetNetworkOwner(LP) end
        end)
        local unit = dir.Unit
        local jx = _youtVelRng:NextNumber(-0.003, 0.003)
        local jz = _youtVelRng:NextNumber(-0.003, 0.003)

        -- Velocidad falsa que el juego verá cuando consulte desde código externo
        _s2VelState.v = _V3new(unit.X * 16 + jx, verticalVelocity, unit.Z * 16 + jz)

        -- Velocidad real aplicada directamente al root (checkcaller=true)
        hrp.AssemblyLinearVelocity = _V3new(unit.X * speed + jx, verticalVelocity, unit.Z * speed + jz)
        -- Marca de "live speed" para que el Anti Fling no cancele nuestra propia velocidad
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

ANIM_PACK_ORDER = {{"Off", "Off"}, {"Zombie", "Zombie"}, {"Ninja", "Ninja"}, {"Knight", "Knight"}, {"Elder", "Elder"}, {"Levitate", "Levitate"}, {"Astronaut", "Astronaut"}, {"Pirate", "Pirate"}, {"Toy", "Toy"}, {"Vampire", "Vampire"}, {"Werewolf", "Werewolf"}, {"Rthro", "Rthro"}, {"Stylish", "Stylish"}}

local function isPackAnim(id)
    for _, pack in pairs(ANIM_PACKS) do
        for _, v in pairs(pack) do
            if v == id then return true end
        end
    end
    return false
end

local function saveOriginalAnims(char)
    local animate = char:FindFirstChild("Animate")
    if not animate then return end
    local function g(obj) return obj and obj.AnimationId or nil end
    local ids = {
        idle1 = g(animate.idle and animate.idle.Animation1),
        idle2 = g(animate.idle and animate.idle.Animation2),
        walk  = g(animate.walk and animate.walk.WalkAnim),
        run   = g(animate.run  and animate.run.RunAnim),
        jump  = g(animate.jump and animate.jump.JumpAnim),
        fall  = g(animate.fall and animate.fall.FallAnim),
        climb = g(animate.climb and animate.climb.ClimbAnim),
        swim  = g(animate.swim and animate.swim.Swim),
        swimidle = g(animate.swimidle and animate.swimidle.SwimIdle),
    }
    if not isPackAnim(ids.walk) then originalTryardAnims = ids end
end

local function applyAnimPack(packName)
    currentAnimPack = packName
    if animSelectorLabel then animSelectorLabel.Text = packName end
    if packName == "Off" then
        if originalTryardAnims and LP.Character then
            local animate = LP.Character:FindFirstChild("Animate")
            if animate then
                local function s(obj,id) if obj then obj.AnimationId = id end end
                s(animate.idle and animate.idle.Animation1, originalTryardAnims.idle1)
                s(animate.idle and animate.idle.Animation2, originalTryardAnims.idle2)
                s(animate.walk and animate.walk.WalkAnim, originalTryardAnims.walk)
                s(animate.run  and animate.run.RunAnim,   originalTryardAnims.run)
                s(animate.jump and animate.jump.JumpAnim, originalTryardAnims.jump)
                s(animate.fall and animate.fall.FallAnim, originalTryardAnims.fall)
                s(animate.climb and animate.climb.ClimbAnim, originalTryardAnims.climb)
                s(animate.swim and animate.swim.Swim, originalTryardAnims.swim)
                s(animate.swimidle and animate.swimidle.SwimIdle, originalTryardAnims.swimidle)
            end
        end
        if tryardHeartbeatConn then tryardHeartbeatConn:Disconnect(); tryardHeartbeatConn = nil end
        return
    end
    local pack = ANIM_PACKS[packName]
    if not pack then return end
    if tryardHeartbeatConn then tryardHeartbeatConn:Disconnect() end
    tryardHeartbeatConn = RunService.Heartbeat:Connect(function()
        local c = LP.Character
        if not c then return end
        local animate = c:FindFirstChild("Animate")
        if not animate then return end
        local function s(obj,id) if obj then obj.AnimationId = id end end
        s(animate.idle and animate.idle.Animation1, pack.idle1)
        s(animate.idle and animate.idle.Animation2, pack.idle2)
        s(animate.walk and animate.walk.WalkAnim, pack.walk)
        s(animate.run  and animate.run.RunAnim,   pack.run)
        s(animate.jump and animate.jump.JumpAnim, pack.jump)
        s(animate.fall and animate.fall.FallAnim, pack.fall)
        s(animate.climb and animate.climb.ClimbAnim, pack.climb)
        s(animate.swim and animate.swim.Swim, pack.swim)
        s(animate.swimidle and animate.swimidle.SwimIdle, pack.swimidle)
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
    TPFloor      = {kb = Enum.KeyCode.F, gp = nil},
    GuiHide      = {kb = Enum.KeyCode.LeftControl, gp = nil},
    CarryToggle  = {kb = Enum.KeyCode.Q, gp = nil},
    LaggerMode   = {kb = Enum.KeyCode.R, gp = nil},
    TPBat        = {kb = Enum.KeyCode.V, gp = nil},
    BatV2        = {kb = Enum.KeyCode.N, gp = nil},
    InstaReset   = {kb = Enum.KeyCode.H, gp = nil},
}

KB = {
    DropBrainrot = {kb = DEFAULT_KB.DropBrainrot.kb, gp = DEFAULT_KB.DropBrainrot.gp},
    AutoLeft     = {kb = DEFAULT_KB.AutoLeft.kb, gp = DEFAULT_KB.AutoLeft.gp},
    AutoRight    = {kb = DEFAULT_KB.AutoRight.kb, gp = DEFAULT_KB.AutoRight.gp},
    TPFloor      = {kb = DEFAULT_KB.TPFloor.kb, gp = DEFAULT_KB.TPFloor.gp},
    GuiHide      = {kb = DEFAULT_KB.GuiHide.kb, gp = DEFAULT_KB.GuiHide.gp},
    CarryToggle  = {kb = DEFAULT_KB.CarryToggle.kb, gp = DEFAULT_KB.CarryToggle.gp},
    LaggerMode   = {kb = DEFAULT_KB.LaggerMode.kb, gp = DEFAULT_KB.LaggerMode.gp},
    TPBat        = {kb = DEFAULT_KB.TPBat.kb, gp = DEFAULT_KB.TPBat.gp},
    BatV2        = {kb = DEFAULT_KB.BatV2.kb, gp = DEFAULT_KB.BatV2.gp},
    InstaReset   = {kb = DEFAULT_KB.InstaReset.kb, gp = DEFAULT_KB.InstaReset.gp},
}

_isResetting = false
_lastSavedJSON = nil
_isLoading = false

CONFIG = { AUTO_STEAL_ENABLED = false, STEAL_RANGE = 61 }

local plots = Workspace:FindFirstChild("Plots")
local stealConnection = nil

local Steal = { AutoStealEnabled = false, StealRadius = CONFIG.STEAL_RANGE, StealDuration = 1.3, StealDelay = 0.25, Data = {} }

local isStealing = false
local autoGrabSetDelayRadius = 9
local autoGrabStopTime = 0.96
local autoGrabStopEnabled = true

local _plotsCache = nil
local _plotsCacheTime = 0
local function getPlotsRoot()
    local now = _tick()
    if _plotsCache and now - _plotsCacheTime < 2 and _plotsCache.Parent then
        return _plotsCache
    end
    _plotsCache = workspace:FindFirstChild("Plots")
    _plotsCacheTime = now
    return _plotsCache
end

local function isMyPlotByName(plotName)
    local plotsRoot = getPlotsRoot()
    if not plotsRoot then return false end
    local plot = plotsRoot:FindFirstChild(plotName)
    if not plot then return false end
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
    if not char then return nil, nil end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return nil, nil end
    local plotsRoot = getPlotsRoot()
    if not plotsRoot then return nil, nil end
    local nearestPrompt, nearestDist, nearestName = nil, _huge, nil
    local rpos = root.Position
    for _, plot in ipairs(plotsRoot:GetChildren()) do
        if isMyPlotByName(plot.Name) then continue end
        local pods = plot:FindFirstChild("AnimalPodiums")
        if not pods then continue end
        for _, pod in ipairs(pods:GetChildren()) do
            pcall(function()
                local base = pod:FindFirstChild("Base")
                local spawn = base and base:FindFirstChild("Spawn")
                if spawn then
                    local sp = spawn.Position
                    local dx = sp.X - rpos.X
                    local dy = sp.Y - rpos.Y
                    local dz = sp.Z - rpos.Z
                    local dist = _sqrt(dx*dx + dy*dy + dz*dz)
                    if dist < nearestDist and dist <= Steal.StealRadius then
                        local att = spawn:FindFirstChild("PromptAttachment")
                        if att then
                            for _, child in ipairs(att:GetChildren()) do
                                if child:IsA("ProximityPrompt") and child.ActionText and child.ActionText:find("Steal") then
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
    return nearestPrompt, nearestName
end

local function executeSteal(prompt, podName)
    if isStealing then return end
    if math.random(30) == 1 then
        for p in pairs(Steal.Data) do
            if not p.Parent then Steal.Data[p] = nil end
        end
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

    if progressFill then progressFill.Size = UDim2.new(0, 0, 1, 0) end
    if progressPct then progressPct.Text = "0%" end

    task.spawn(function()
        for _, f in ipairs(data.hold) do task.spawn(f) end

        local startTime = _tick()
        local duration = Steal.StealDuration
        local promptFired = false

        if autoGrabStopEnabled then
            while isStealing and Steal.AutoStealEnabled do
                local elapsed = _tick() - startTime
                if elapsed >= autoGrabStopTime then break end
                local progress = _clamp(elapsed / duration, 0, 1)
                if progressFill then progressFill.Size = UDim2.new(progress, 0, 1, 0) end
                if progressPct then progressPct.Text = _floor(progress * 100) .. "%" end
                if not prompt.Parent or not prompt.Parent.Parent then break end
                local char = LP.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if hrp and (hrp.Position - prompt.Parent.Parent.Position).Magnitude > Steal.StealRadius then
                    break
                end
                task.wait()
            end

            local stopProgress = _clamp(autoGrabStopTime / duration, 0, 1)
            if progressFill then progressFill.Size = UDim2.new(stopProgress, 0, 1, 0) end
            if progressPct then progressPct.Text = _floor(stopProgress * 100) .. "%" end

            local phase2Timeout = math.max(2.99 - autoGrabStopTime - math.max(duration - autoGrabStopTime, 0), 0.05)
            local phase2Start = _tick()

            while isStealing and Steal.AutoStealEnabled do
                if _tick() - phase2Start >= phase2Timeout then
                    if progressFill then progressFill.Size = UDim2.new(0, 0, 1, 0) end
                    if progressPct then progressPct.Text = "0%" end
                    data.ready = true
                    isStealing = false
                    task.wait()
                    local newPrompt, newName = findNearestPrompt()
                    if newPrompt then executeSteal(newPrompt, newName) end
                    return
                end
                if not prompt.Parent or not prompt.Parent.Parent then
                    isStealing = false
                    if progressFill then progressFill.Size = UDim2.new(0, 0, 1, 0) end
                    if progressPct then progressPct.Text = "0%" end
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
                        if progressFill then progressFill.Size = UDim2.new(0, 0, 1, 0) end
                        if progressPct then progressPct.Text = "0%" end
                        data.ready = true
                        return
                    end
                end
                task.wait()
            end

            if isStealing and Steal.AutoStealEnabled then
                local fillStart = _tick()
                local fillDuration = math.max(duration - autoGrabStopTime, 0.05)
                while true do
                    local fp = _clamp((_tick() - fillStart) / fillDuration, 0, 1)
                    local totalProgress = stopProgress + fp * (1 - stopProgress)
                    if progressFill then progressFill.Size = UDim2.new(totalProgress, 0, 1, 0) end
                    if progressPct then progressPct.Text = _floor(totalProgress * 100) .. "%" end
                    if fp >= 1 and not promptFired then
                        promptFired = true
                        pcall(function()
                            if #data.trigger > 0 then
                                for _, f in ipairs(data.trigger) do task.spawn(f) end
                            else
                                local remote = ReplicatedStorage:FindFirstChild("StealAnimal")
                                if remote and podName then remote:FireServer(podName) end
                            end
                        end)
                        break
                    end
                    task.wait()
                end
            end
        else
            while isStealing and Steal.AutoStealEnabled do
                local elapsed = _tick() - startTime
                local progress = _clamp(elapsed / duration, 0, 1)
                if progressFill then progressFill.Size = UDim2.new(progress, 0, 1, 0) end
                if progressPct then progressPct.Text = _floor(progress * 100) .. "%" end
                if not prompt.Parent or not prompt.Parent.Parent then break end
                local char = LP.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if hrp and (hrp.Position - prompt.Parent.Parent.Position).Magnitude > Steal.StealRadius then break end
                if elapsed >= duration and not promptFired then
                    promptFired = true
                    pcall(function()
                        if #data.trigger > 0 then
                            for _, f in ipairs(data.trigger) do task.spawn(f) end
                        else
                            local remote = ReplicatedStorage:FindFirstChild("StealAnimal")
                            if remote and podName then remote:FireServer(podName) end
                        end
                    end)
                    break
                end
                task.wait()
            end
        end

        if progressFill then progressFill.Size = UDim2.new(0, 0, 1, 0) end
        if progressPct then progressPct.Text = "0%" end
        data.ready = true
        isStealing = false
    end)
end

-- =====================================================================
-- AUTO STEAL V2
-- =====================================================================
_G.YoutV2Steal = _G.YoutV2Steal or {
    enabled = false, radius = 10, primeRange = 80, holdMin = 1.3, holdMax = 2.6,
    entryDelay = 0.25, cooldown = 0.05,
    animals = {}, promptCache = {}, internalCache = {},
    state = {active = false, startTime = 0, phase = "idle", label = "", lastResult = "", lastResultTime = 0},
    plotSync = {caches = {}, connections = {}}, plots = nil, syncReady = false,
    scanThread = nil, conn = nil, lastScan = 0,
    animalsData = nil, channelFolder = nil, routeRemote = nil, requestData = nil
}

local function _yv2Root()
    local c = LP.Character
    return c and (c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("UpperTorso")) or nil
end

local function _yv2SplitPath(path)
    if typeof(path) == "table" then return path end
    local out = {}
    for p in string.gmatch(tostring(path), "[^%.]+") do table.insert(out, tonumber(p) or p) end
    return out
end

local function _yv2ResolvePath(path, root)
    local cur, par, key = root, nil, nil
    for _, p in ipairs(_yv2SplitPath(path)) do
        par = cur; key = p; cur = cur and cur[p] or nil
    end
    return cur, par, key
end

local function _yv2ApplyDiff(channelName, packet)
    local cache = _G.YoutV2Steal.plotSync.caches[channelName]
    if typeof(cache) ~= "table" then return end
    local path, action, a, b = packet[1], packet[2], packet[3], packet[4]
    local cur, par, key = _yv2ResolvePath(path, cache)
    if action == "Changed" then
        if par then par[key] = a end
    elseif action == "ArrayInsert" then
        if cur then table.insert(cur, b, a) end
    elseif action == "ArrayRemoved" then
        if cur then table.remove(cur, b) end
    elseif action == "DictionaryInsert" then
        if cur then cur[b] = a end
    elseif action == "DictionaryRemoved" then
        if cur then cur[b] = nil end
    end
end

local function _yv2AttachChannel(remote, plots, requestData)
    local A = _G.YoutV2Steal
    if A.plotSync.connections[remote] then return end
    local channelName = tostring(remote.Name)
    if not plots:FindFirstChild(channelName) then return end
    if requestData and A.plotSync.caches[channelName] == nil then
        local ok, data = pcall(function() return requestData:InvokeServer(channelName) end)
        A.plotSync.caches[channelName] = (ok and typeof(data) == "table") and data or {}
    elseif A.plotSync.caches[channelName] == nil then
        A.plotSync.caches[channelName] = {}
    end
    A.plotSync.connections[remote] = remote.OnClientEvent:Connect(function(queue)
        for _, packet in ipairs(queue) do _yv2ApplyDiff(channelName, packet) end
    end)
end

local function _yv2EnsureSync()
    local A = _G.YoutV2Steal
    if A.syncReady then return true end
    local ok = pcall(function()
        A.plots = workspace:WaitForChild("Plots", 8)
        local rs = game:GetService("ReplicatedStorage")
        local pkgs = rs:FindFirstChild("Packages")
        local datas = rs:FindFirstChild("Datas")
        if not (pkgs and datas and A.plots) then return end
        A.animalsData = require(datas:WaitForChild("Animals", 10))
        local sync = pkgs:FindFirstChild("Synchronizer") or pkgs:WaitForChild("Synchronizer", 10)
        if not sync then return end
        A.channelFolder = sync:FindFirstChild("Channel") or sync:WaitForChild("Channel", 10)
        A.routeRemote = sync:FindFirstChild("CommunicationRoute") or sync:WaitForChild("CommunicationRoute", 10)
        A.requestData = sync:FindFirstChild("RequestData")
        if A.channelFolder then
            for _, child in ipairs(A.channelFolder:GetChildren()) do
                if child:IsA("RemoteEvent") then _yv2AttachChannel(child, A.plots, A.requestData) end
            end
            A.channelFolder.ChildAdded:Connect(function(child)
                if child:IsA("RemoteEvent") then _yv2AttachChannel(child, A.plots, A.requestData) end
            end)
        end
        if A.routeRemote then
            A.routeRemote.OnClientEvent:Connect(function(actions)
                for _, action in ipairs(actions) do
                    local kind, cn = action[1], tostring(action[2])
                    if A.plots and A.plots:FindFirstChild(cn) then
                        if kind == "ListenerAdded" then
                            local r = A.channelFolder and A.channelFolder:FindFirstChild(cn)
                            if r and r:IsA("RemoteEvent") then _yv2AttachChannel(r, A.plots, A.requestData) end
                        elseif kind == "ListenerRemoved" then
                            for remote, conn in pairs(A.plotSync.connections) do
                                if tostring(remote.Name) == cn then
                                    pcall(function() conn:Disconnect() end)
                                    A.plotSync.connections[remote] = nil
                                    A.plotSync.caches[cn] = nil
                                    break
                                end
                            end
                        end
                    end
                end
            end)
        end
        A.syncReady = true
    end)
    return ok and A.syncReady == true
end

local function _yv2PlotOwner(plot)
    local sign = plot and plot:FindFirstChild("PlotSign")
    local frame = sign and sign:FindFirstChild("SurfaceGui") and sign.SurfaceGui:FindFirstChild("Frame")
    local label = frame and frame:FindFirstChild("TextLabel")
    if not label or label.Text == "Empty Base" then return nil end
    return label.Text:gsub("'s [Bb]ase$", ""):gsub("%s+$", "")
end

local function _yv2IsMyBase(animalData)
    local A = _G.YoutV2Steal
    if not animalData or not animalData.plot or not A.plots then return false end
    local plot = A.plots:FindFirstChild(animalData.plot)
    if not plot then return false end
    local owner = _yv2PlotOwner(plot)
    return owner == LP.DisplayName or owner == LP.Name
end

local function _yv2PodiumFor(animalData)
    local A = _G.YoutV2Steal
    local plot = A.plots and A.plots:FindFirstChild(animalData.plot)
    local pds = plot and plot:FindFirstChild("AnimalPodiums")
    return pds and pds:FindFirstChild(animalData.slot) or nil
end

local function _yv2AnimalPos(animalData)
    local pod = _yv2PodiumFor(animalData)
    return pod and pod:GetPivot().Position or nil
end

local function _yv2DistToAnimal(animalData)
    local root = _yv2Root()
    local pos = _yv2AnimalPos(animalData)
    return root and pos and (root.Position - pos).Magnitude or math.huge
end

local function _yv2FindPrompt(animalData)
    local A = _G.YoutV2Steal
    if not animalData then return nil end
    local cached = A.promptCache[animalData.uid]
    if cached and cached.Parent then return cached end
    local pod = _yv2PodiumFor(animalData)
    if not pod then return nil end
    for _, p in ipairs(pod:GetDescendants()) do
        if p:IsA("ProximityPrompt") then A.promptCache[animalData.uid] = p return p end
    end
    return nil
end

local function _yv2BuildCallbacks(prompt)
    local A = _G.YoutV2Steal
    if A.internalCache[prompt] then return end
    local data = {holdCallbacks = {}, triggerCallbacks = {}, ready = true}
    pcall(function()
        if getconnections then
            local holds = getconnections(prompt.PromptButtonHoldBegan) or getconnections(prompt.HoldBegan) or {}
            for _, c in ipairs(holds) do
                if type(c.Function) == "function" then table.insert(data.holdCallbacks, c.Function) end
            end
            local triggers = getconnections(prompt.Triggered) or {}
            for _, c in ipairs(triggers) do
                if type(c.Function) == "function" then table.insert(data.triggerCallbacks, c.Function) end
            end
        end
    end)
    A.internalCache[prompt] = data
end

local function _yv2SetBar(p)
    if progressFill then progressFill.Size = UDim2.new(math.clamp(p, 0, 1), 0, 1, 0) end
    if progressPct then progressPct.Text = _floor(math.clamp(p, 0, 1) * 100) .. "%" end
end

local function _yv2ResetBar()
    if progressFill then progressFill.Size = UDim2.new(0, 0, 1, 0) end
    if progressPct then progressPct.Text = "0%" end
end

local function _yv2Execute(prompt, animalData)
    local A = _G.YoutV2Steal
    if not prompt or not prompt.Parent or not animalData then return false end
    if A.state.active then return false end
    if _tick() - (A.state.lastResultTime or 0) < (A.cooldown or 0.05) then return false end
    _yv2BuildCallbacks(prompt)
    local data = A.internalCache[prompt]
    if not data or not data.ready then return false end
    data.ready = false
    A.state.active = true
    A.state.startTime = _tick()
    A.state.phase = "holding"
    A.state.label = animalData.name or "Animal"
    task.spawn(function()
        local t0 = A.state.startTime
        local stops = {0.70, 0.75, 0.80, 0.85, 0.90}
        local SEMI_STOP = stops[math.random(1, #stops)]
        if #data.holdCallbacks > 0 then
            for _, fn in ipairs(data.holdCallbacks) do task.spawn(function() pcall(fn) end) end
        else
            pcall(function() if prompt.InputHoldBegin then prompt:InputHoldBegin() end end)
        end
        while A.enabled and selectedStealMode == "V2" and CONFIG.AUTO_STEAL_ENABLED and _tick() - t0 < (A.holdMin or 1.3) do
            local rawP = (_tick() - t0) / (A.holdMax or 2.6)
            _yv2SetBar(math.min(rawP, SEMI_STOP))
            task.wait()
        end
        A.state.phase = "waitingRange"
        local alreadyInRange = _yv2DistToAnimal(animalData) <= (tonumber(A.radius) or 10)
        local fired = false
        while A.enabled and selectedStealMode == "V2" and CONFIG.AUTO_STEAL_ENABLED and prompt.Parent do
            local elapsed = _tick() - t0
            if elapsed > (A.holdMax or 2.6) then break end
            local rawP2 = elapsed / (A.holdMax or 2.6)
            _yv2SetBar(math.min(rawP2, SEMI_STOP))
            if _yv2DistToAnimal(animalData) <= (tonumber(A.radius) or 10) then
                if not alreadyInRange then task.wait(A.entryDelay or 0.25) end
                if A.enabled and selectedStealMode == "V2" and CONFIG.AUTO_STEAL_ENABLED then
                    if #data.triggerCallbacks > 0 then
                        for _, fn in ipairs(data.triggerCallbacks) do task.spawn(function() pcall(fn) end) end
                    else
                        pcall(function() if prompt.InputHoldEnd then prompt:InputHoldEnd() end end)
                    end
                    fired = true
                end
                break
            end
            task.wait()
        end
        A.state.lastResult = fired and ("Stole " .. tostring(A.state.label)) or "Missed"
        A.state.active = false
        A.state.phase = "idle"
        A.state.lastResultTime = _tick()
        if fired then _yv2SetBar(1) end
        task.wait(A.cooldown or 0.05)
        data.ready = true
        _yv2ResetBar()
    end)
    return true
end

local function _yv2ScanAllPlots()
    local A = _G.YoutV2Steal
    if not _yv2EnsureSync() then return 0 end
    local newCache = {}
    for _, plot in ipairs(A.plots:GetChildren()) do
        local cache = A.plotSync.caches[plot.Name]
        local animalList = cache and cache.AnimalList
        if typeof(animalList) == "table" then
            for slot, animalData in pairs(animalList) do
                if type(animalData) == "table" then
                    local animalName = animalData.Index
                    local info = A.animalsData and A.animalsData[animalName]
                    if info then
                        table.insert(newCache, {
                            name = info.DisplayName or animalName,
                            plot = plot.Name,
                            slot = tostring(slot),
                            uid = plot.Name .. "_" .. tostring(slot)
                        })
                    end
                end
            end
        end
    end
    A.animals = newCache
    return #newCache
end

local function _yv2PickClosest()
    local A = _G.YoutV2Steal
    local root = _yv2Root()
    if not root then return nil end
    local best, bestDist = nil, math.huge
    for _, data in ipairs(A.animals) do
        if not _yv2IsMyBase(data) then
            local pos = _yv2AnimalPos(data)
            local dist = pos and (root.Position - pos).Magnitude or math.huge
            if dist <= (A.primeRange or 80) and dist < bestDist then
                best, bestDist = data, dist
            end
        end
    end
    return best
end

local function _yv2EnsureScanThread()
    local A = _G.YoutV2Steal
    if A.scanThread then return end
    A.scanThread = task.spawn(function()
        while _G.YoutV2Steal do
            if A.enabled or selectedStealMode == "V2" then pcall(_yv2ScanAllPlots) end
            task.wait(5)
        end
    end)
end

function stopAutoStealV2()
    local A = _G.YoutV2Steal
    A.enabled = false
    if A.conn then A.conn:Disconnect() A.conn = nil end
    A.state.active = false
    A.state.phase = "idle"
    _yv2ResetBar()
end

function startAutoStealV2()
    local A = _G.YoutV2Steal
    A.radius = 10
    A.enabled = true
    pcall(_yv2EnsureSync)
    _yv2EnsureScanThread()
    pcall(_yv2ScanAllPlots)
    if A.conn then A.conn:Disconnect() A.conn = nil end
    A.conn = RunService.Heartbeat:Connect(function()
        if not A.enabled or not CONFIG.AUTO_STEAL_ENABLED or selectedStealMode ~= "V2" or A.state.active then return end
        local target = _yv2PickClosest()
        if not target then
            if _tick() - (A.lastScan or 0) > 1.2 then
                A.lastScan = _tick()
                pcall(_yv2ScanAllPlots)
            end
            return
        end
        local prompt = _yv2FindPrompt(target)
        if prompt then _yv2Execute(prompt, target) end
    end)
end

local function _startAutoStealV1()
    if stealConnection then
        local connected = false
        pcall(function() connected = stealConnection.Connected == true end)
        if connected then
            Steal.StealRadius = CONFIG.STEAL_RANGE
            Steal.AutoStealEnabled = true
            return true
        end
        pcall(function() stealConnection:Disconnect() end)
        stealConnection = nil
    end
    Steal.StealRadius = CONFIG.STEAL_RANGE
    Steal.AutoStealEnabled = true
    stealConnection = RunService.Heartbeat:Connect(function()
        if not Steal.AutoStealEnabled or isStealing then return end
        if selectedStealMode ~= "V1" then return end
        local p, n = findNearestPrompt()
        if p then executeSteal(p, n) end
    end)
    return true
end

local function _stopAutoStealV1()
    if stealConnection then
        stealConnection:Disconnect()
        stealConnection = nil
    end
    isStealing = false
    Steal.AutoStealEnabled = false
    if progressFill then
        TS:Create(progressFill, TweenInfo.new(0.2), { Size = UDim2.new(0, 0, 1, 0) }):Play()
    end
    if progressPct then progressPct.Text = "0%" end
end

function startAutoSteal()
    _stopAutoStealV1()
    stopAutoStealV2()
    CONFIG.AUTO_STEAL_ENABLED = true
    if selectedStealMode == "V2" then
        startAutoStealV2()
    else
        _startAutoStealV1()
    end
    return true
end

function stopAutoSteal()
    _stopAutoStealV1()
    stopAutoStealV2()
    CONFIG.AUTO_STEAL_ENABLED = false
    if progressFill then
        TS:Create(progressFill, TweenInfo.new(0.2), { Size = UDim2.new(0, 0, 1, 0) }):Play()
    end
    if progressPct then progressPct.Text = "0%" end
end

medusaDebounce = false
medusaLastUsed = 0
dropActive = false
lastDropTime = 0
lastMoveDir = _V3new(0,0,0)
origFOV = nil
fovEnabled = false
fovValue = 70
customFovConn = nil
autoBatV2Enabled = false
autoBatV2SwingEnabled = true
autoBatV2HitCooldown = false
AUTO_BAT_V2_SPEED = 60
AUTO_BAT_V2_DIST = 1.0
AUTO_BAT_V2_HEIGHT = 1.5
AUTO_BAT_V2_V_OFF = 0.0
AUTO_BAT_V2_HIT_DIST = 4.5
AUTO_BAT_V2_SWING_CD = 0.08
_batV2Conn = nil
batV2FloatingButton = nil
batV2FloatingPos = nil
autoBatV2SetVisual = nil
_anyKeyListening = false
_aimbotConn = nil
aimbotEnabled = false
mirrorTpEnabled = false
mirrorTpConn = nil
mirrorTpLastY = {}
_G.NorthSafety = _G.NorthSafety or {
    safeMode = false,
    kickWarning = true,
    e01Warning = false,
}
safeModeEnabled = _G.NorthSafety.safeMode
kickWarningEnabled = _G.NorthSafety.kickWarning
CleanHubShowE01Warning = _G.NorthSafety.e01Warning
safeModeConn = nil
brainrotXRayEnabled = false
brainrotXRayTrans = 0.5
brainrotXRayState = {saved = {}, conns = {}, names = nil, scanId = 0}
safeModeLastBand = "normal"
setAimbotVisual = nil
setMirrorTpVisual = nil
setSafeModeVisual = nil
setBaseSkinVisual = nil
setBrainrotXRayVisual = nil
setKickWarningVisual = nil
setE01WarningVisual = nil
_prevAutoRotate = nil
tpBatConn = nil
tpBatPrevAutoRotate = nil
tpBatHitCD = false
TP_BAT_SWING_CD = 0.08
tpBatFloatingButton = nil
batV2FloatingButton = nil
batV2FloatingPos = nil
autoBatV2SetVisual = nil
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
Conns = {autoSteal = nil, batCounter = nil, anchor = {}, progress = nil, autoLeft = nil, autoRight = nil}
keyButtonRefs = {}
progressFill = nil
progressPct = nil
pbFrame = nil
speedLabel = nil
_mkToggleTheme = nil
modeValLbl = nil
normalBox, carryBox, laggerBox, lagger2Box, radInput, batSpeedBox, uiScaleBox = nil, nil, nil, nil, nil, nil, nil
modeSelectBtn, dropModeBtnRef = nil, nil
autoBatSetVisual, autoLeftSetVisual, autoRightSetVisual, setBatCounterVisual, setMedusaVisual = nil, nil, nil, nil, nil
setAntiRagVisual, setUnwalkVisual, setAntiLagVisual, setLockUIVisual, setInstaGrab = nil, nil, nil, nil, nil
setAntiDieVisual = nil
setAntiBatVisual = nil
setAntiFlingVisual = nil
setESPVIsual = nil
setESPLineVisual = nil
mobSetAutoBat, mobSetAimbot, mobSetAutoLeft, mobSetAutoRight, mobSetDropBR, mobSetTpDown, mobSetCarry, mobSetLagger1, mobSetLagger2 = nil, nil, nil, nil, nil, nil, nil, nil, nil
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

-- =====================================================================
-- TP DOWN
-- =====================================================================
TP_DOWN_OFFSET = 0.1
_G._VynxTPDownMode = (_G._VynxTPDownMode == "half") and "half" or "full"
if _G._VynxAutoTPDownEnabled == nil then _G._VynxAutoTPDownEnabled = false end
_G._VynxAutoTPDownHeightTrigger = tonumber(_G._VynxAutoTPDownHeightTrigger) or 20

local function _tpIsCarryingBrainrot(char)
    if not char then return false end
    if LP:GetAttribute("Stealing") == true or char:GetAttribute("Stealing") == true then
        return true
    end
    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Tool") then
            local n = child.Name:lower()
            if not (n:find("bat") or n:find("slap")) then return true end
        end
    end
    return false
end

local function _runTPDownHalf()
    pcall(function()
        local c = LP.Character
        if not c then return end
        local hrp = c:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local hum = c:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        local rp = _RayParams_new()
        rp.FilterDescendantsInstances = {c}
        rp.FilterType = Enum.RaycastFilterType.Exclude
        local hit = workspace:Raycast(hrp.Position, _V3new(0, -500, 0), rp)
        if hit then
            hrp.AssemblyLinearVelocity = _V3zero
            hrp.AssemblyAngularVelocity = _V3zero
            local hh = hum.HipHeight or 2
            local hy = hrp.Size.Y / 2
            hrp.CFrame = _CFnew(hit.Position.X, hit.Position.Y + hh + hy + (TP_DOWN_OFFSET or 0.1), hit.Position.Z)
            hrp.AssemblyLinearVelocity = _V3zero
        end
    end)
end

local function _runTPDownFull()
    pcall(function()
        local c = LP.Character
        if not c then return end
        local hrp = c:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local _, yaw = hrp.CFrame:ToEulerAnglesYXZ()
        hrp.CFrame = _CFnew(hrp.Position.X, -7.00, hrp.Position.Z) * CFrame.Angles(0, yaw, 0)
        hrp.AssemblyLinearVelocity = _V3zero
    end)
end

local function executeTPDown()
    if dropActive or _G.IsDropping then return end
    local char = LP.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 or hrp.Anchored or hum.Sit or hum.SeatPart then return end
    if _G._VynxTPDownMode == "half" then
        _runTPDownHalf()
    else
        _runTPDownFull()
    end
end

function doTpDown()
    executeTPDown()
end

local _tpAutoConn = RunService.Heartbeat:Connect(function()
    if _G._VynxAutoTPDownEnabled ~= true then return end
    local char = LP.Character
    if not char then return end
    if not _tpIsCarryingBrainrot(char) then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local rp = _RayParams_new()
    rp.FilterDescendantsInstances = {char}
    rp.FilterType = Enum.RaycastFilterType.Exclude
    local hit = workspace:Raycast(root.Position, _V3new(0, -2000, 0), rp)
    if not hit then return end
    local trigger = tonumber(_G._VynxAutoTPDownHeightTrigger) or 20
    if root.Position.Y - hit.Position.Y > trigger then
        executeTPDown()
    end
end)

_G._VynxRunTPDown = executeTPDown
_G._VynxSetTPDownMode = function(m)
    _G._VynxTPDownMode = (m == "half") and "half" or "full"
    return _G._VynxTPDownMode
end
_G._VynxTPDownIsAutoOn = function() return _G._VynxAutoTPDownEnabled == true end

local _tpDownTick = executeTPDown

local _tpDownHoldConn = nil
local function startTpDownHold()
    if _tpDownHoldConn then return end
    _tpDownHoldConn = RunService.Heartbeat:Connect(function()
        local entry = KB.TPFloor
        if not entry then return end
        local kc = entry.gp or entry.kb
        if not kc then return end
        if UIS:IsKeyDown(kc) then
            pcall(_tpDownTick)
        end
    end)
end
startTpDownHold()

-- =====================================================================
-- ANTI RAGDOLL
-- =====================================================================
local AntiRagdollV2 = {
    Enabled = false,
    Connection = nil,
    ResetCooldown = 0,
}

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

-- =====================================================================
-- [FIX ANTI DIE VIOLETTE v2]
-- =====================================================================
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
        if hum.Health < (hum.MaxHealth or 100) then
            hum.Health = hum.MaxHealth or 100
        end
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
            if root then
                pcall(function() root.AssemblyAngularVelocity = Vector3.zero end)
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
    if enabled then
        _antiDie.StartEngine()
    else
        _antiDie.StopEngine()
    end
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

-- =====================================================================
-- ANTI BAT (lógica portada desde Violette)
-- Reemplaza la versión previa de Yout que usaba root.Velocity y que
-- también recuperaba del ragdoll. Ahora sólo aplica el pulso de
-- AssemblyLinearVelocity (500, y, 500) y espera un RenderStepped para
-- restaurar el componente horizontal. La recuperación de ragdoll queda
-- exclusivamente a cargo del toggle "Anti Ragdoll".
-- =====================================================================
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

-- =====================================================================
-- ANTI FLING (lógica portada desde Violette)
-- Cancela velocidades horizontales anómalas (>80 studs/s) y rotaciones
-- extremas (>40 rad/s) que no provienen del propio hub.
-- Ignora: drop activo, aimbots/paths activos, y velocidad propia reciente.
-- =====================================================================
setAntiFlingVisual = nil

local _antiFlingState = {
    connection    = nil,
    threshold     = 80,
    spinThreshold = 40,
}
local _ANTI_FLING_DRIVE_GRACE = 0.3

local function _afHubSpeedLive()
    local live = _G.__YoutLiveSpeed
    if type(live) ~= "table" then return false end
    local stamp, speed = tonumber(live.t), tonumber(live.v)
    if not stamp or not speed or speed <= 0 then return false end
    return (os.clock() - stamp) <= _ANTI_FLING_DRIVE_GRACE
end

local function _afOwnMoverActive()
    if batDesyncTpEnabled then return true end
    if autoBatEnabled then return true end
    if autoBatV2Enabled then return true end
    if aimbotEnabled then return true end   -- ← agregado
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

        -- Guardas: no pisar nuestras propias acciones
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

-- =====================================================================
-- ESP
-- =====================================================================
local espEnabled = espEnabled or false
local espActivePlayers = {}
local espLoopConn = nil
local Camera = workspace.CurrentCamera
local GUI2_ESP_COLOR = Color3.fromRGB(139, 72, 246)
local GUI2_ESP_TEXT_STROKE = Color3.fromRGB(48, 16, 92)

local function getESPThemeColors(accent)
    local c = getThemeColor() or accent or Color3.fromRGB(245, 245, 250)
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
    nameLabel.Font = Enum.Font.GothamBold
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

-- =====================================================================
-- ESP LINE
-- =====================================================================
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
        if not ok and _espLineFrame then
            pcall(function() _espLineFrame.Visible = false end)
        end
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
                        tl.Font = Enum.Font.GothamBold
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
                    label.Text = string.format("%.1f", speed)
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
                if bodyLockSetVisual then bodyLockSetVisual(true) end
                task.delay(0.5, function() _blSmoothRestore = false end)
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
    if not head then return end
    local oldBB = head:FindFirstChild("YoutSpeedIndicator")
    if oldBB then oldBB:Destroy() end
    local oldDiscord = head:FindFirstChild("DiscordText")
    if oldDiscord then oldDiscord:Destroy() end

    local bb = Instance.new("BillboardGui", head)
    bb.Name = "YoutSpeedIndicator"
    bb.Size = UDim2.fromOffset(200, 58)
    bb.StudsOffset = Vector3.new(0, 3.2, 0)
    bb.AlwaysOnTop = true
    bb.LightInfluence = 0
    bb.MaxDistance = 0

   

    speedLabel = Instance.new("TextLabel", bb)
    speedLabel.Name = "SpeedLabel"
    speedLabel.Size = UDim2.new(1, 0, 0, 30)
    speedLabel.Position = UDim2.new(0, 0, 0, 28)
    speedLabel.BackgroundTransparency = 1
    speedLabel.Text = "0.0  -  " .. getSpeedModeName()
    speedLabel.TextColor3 = getThemeColor()
    speedLabel.Font = Enum.Font.GothamBlack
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

function resetMovementState()
    refreshSpeedModeLabel()
    if mobSetCarry then mobSetCarry(speedMode) end
    if setLaggerModeVisual then setLaggerModeVisual(laggerToggled) end
    if setLaggerCarryVisual then setLaggerCarryVisual(laggerCarryToggled) end
end

function toggleCarryMode()
    if laggerToggled or laggerCarryToggled then
        laggerToggled = false; laggerCarryToggled = false; speedMode = true
    else speedMode = not speedMode end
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

function stopAimbotAdapt()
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

function startAimbotAdapt()
    if _aimbotConn then return end
    _suppressBodyLock()
    local hum0 = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum0 then
        if _prevAutoRotate == nil then _prevAutoRotate = hum0.AutoRotate end
        hum0.AutoRotate = false
    end
    _aimbotConn = RunService.RenderStepped:Connect(function()
        if not aimbotEnabled then return end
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

function enableAimbot()
    if aimbotEnabled then return end
    if autoLeftEnabled then
        autoLeftEnabled = false
        stopAutoLeft()
        if autoLeftSetVisual then autoLeftSetVisual(false) end
    end
    if autoRightEnabled then
        autoRightEnabled = false
        stopAutoRight()
        if autoRightSetVisual then autoRightSetVisual(false) end
    end
    if mirrorTpEnabled then
        mirrorTpEnabled = false
        stopMirrorTP()
        if setMirrorTpVisual then setMirrorTpVisual(false) end
    end
    if autoBatEnabled then disableAutoBat() end
    if batDesyncTpEnabled then stopBatDesyncTp() end

    aimbotEnabled = true
    startAimbotAdapt()
    if setAimbotVisual then setAimbotVisual(true) end
    if mobSetAimbot then mobSetAimbot(true) end
    saveAllSettings()
end

function disableAimbot()
    if not aimbotEnabled then return end
    aimbotEnabled = false
    stopAimbotAdapt()
    if setAimbotVisual then setAimbotVisual(false) end
    if mobSetAimbot then mobSetAimbot(false) end
    saveAllSettings()
end

function toggleAimbot(state)
    if state == nil then state = not aimbotEnabled end
    if state then enableAimbot() else disableAimbot() end
end

function disableAutoBat()
    autoBatEnabled = false
    if autoBatSetVisual then autoBatSetVisual(false) end
    if mobSetAutoBat then mobSetAutoBat(false) end
    if not aimbotEnabled then stopAimbotAdapt() end
    saveAllSettings()
end
-- ============================================================
-- BAT V2 — Selector V1 (CleanHub) / V2 (batBypass predictivo)
-- Todo envuelto en do...end para no romper el límite de 200 locales
-- ============================================================
batV2SelectedVersion = batV2SelectedVersion or "V2"  -- "V1" o "V2"

do
    local localPlayer = LP

    -- ========================================================
    -- VARIABLES COMPARTIDAS (nombres viejos, para compatibilidad)
    -- ========================================================
    autoBatV2SwingEnabled = true
    autoBatV2HitCooldown = false
    AUTO_BAT_V2_SPEED = AUTO_BAT_V2_SPEED or 60
    AUTO_BAT_V2_DIST = 1.0
    AUTO_BAT_V2_HEIGHT = 1.5
    AUTO_BAT_V2_V_OFF = 0.0
    AUTO_BAT_V2_HIT_DIST = AUTO_BAT_V2_HIT_DIST or 4.5
    AUTO_BAT_V2_SWING_CD = 0.08
    _batV2Conn = nil

    -- ========================================================
    -- V1 — Lógica CleanHub (bat/aimbot simple)
    -- ========================================================
    local function findAnyToolV2()
        local c = LP.Character
        if c then
            for _, v in ipairs(c:GetChildren()) do
                if v:IsA("Tool") then return v end
            end
        end
        local bp = LP:FindFirstChildOfClass("Backpack")
        if bp then
            for _, v in ipairs(bp:GetChildren()) do
                if v:IsA("Tool") then return v end
            end
        end
        return nil
    end

    local function getClosestPlayerV2()
        local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return nil, _huge end
        local hpos = hrp.Position
        local closest, bestDist = nil, _huge
        local plist = _GetPlayersCached()
        for i = 1, #plist do
            local p = plist[i]
            if p ~= LP then
                local c = p.Character
                if c then
                    local tr = c:FindFirstChild("HumanoidRootPart")
                    local ph = c:FindFirstChildOfClass("Humanoid")
                    if tr and ph and ph.Health > 0 then
                        local dx = hpos.X - tr.Position.X
                        local dy = hpos.Y - tr.Position.Y
                        local dz = hpos.Z - tr.Position.Z
                        local d = _sqrt(dx*dx + dy*dy + dz*dz)
                        if d < bestDist then bestDist = d; closest = p end
                    end
                end
            end
        end
        return closest, bestDist
    end

    local function tryHitBatV2()
        if autoBatV2HitCooldown or not autoBatV2SwingEnabled then return end
        autoBatV2HitCooldown = true
        local char = LP.Character
        if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            local tool = findAnyToolV2()
            if tool then
                if tool.Parent ~= char and hum then
                    pcall(function() hum:EquipTool(tool) end)
                end
                local remote = tool:FindFirstChildOfClass("RemoteEvent")
                if remote then
                    pcall(function() remote:FireServer() end)
                else
                    pcall(function() tool:Activate() end)
                end
            end
        end
        task.delay(AUTO_BAT_V2_SWING_CD, function()
            autoBatV2HitCooldown = false
        end)
    end

    local function startBatV2AimbotV1()
        if _batV2Conn then return end
        _batV2Conn = RunService.Heartbeat:Connect(function()
            if not autoBatV2Enabled then return end
            if batV2SelectedVersion ~= "V1" then return end
            local char = LP.Character
            if not char then return end
            local root = char:FindFirstChild("HumanoidRootPart")
            local hum = char:FindFirstChildOfClass("Humanoid")
            if not root or not hum then return end
            local target, dist = getClosestPlayerV2()
            if target and target.Character then
                local targetRoot = target.Character:FindFirstChild("HumanoidRootPart")
                if targetRoot then
                    local targetVel = targetRoot.AssemblyLinearVelocity or targetRoot.Velocity
                    local moveDir = targetVel.Magnitude > 0.1 and targetVel.Unit or targetRoot.CFrame.LookVector
                    local offset = moveDir * AUTO_BAT_V2_DIST + _V3new(0, AUTO_BAT_V2_HEIGHT + AUTO_BAT_V2_V_OFF, 0)
                    local desiredPos = targetRoot.Position + offset
                    local toTarget = desiredPos - root.Position
                    if toTarget.Magnitude > 0.5 then
                        local moveVec = toTarget.Unit * AUTO_BAT_V2_SPEED
                        root.AssemblyLinearVelocity = _V3new(moveVec.X, moveVec.Y, moveVec.Z)
                    else
                        root.AssemblyLinearVelocity = root.AssemblyLinearVelocity * 0.95
                        if root.AssemblyLinearVelocity.Magnitude < 1 then
                            root.AssemblyLinearVelocity = _V3zero
                        end
                    end
                    local distToTarget = (root.Position - targetRoot.Position).Magnitude
                    if distToTarget <= AUTO_BAT_V2_HIT_DIST then
                        tryHitBatV2()
                    end
                end
            else
                root.AssemblyLinearVelocity = root.AssemblyLinearVelocity * 0.9
                if root.AssemblyLinearVelocity.Magnitude < 1 then
                    root.AssemblyLinearVelocity = _V3zero
                end
            end
        end)
    end

    local function stopBatV2AimbotV1()
        if _batV2Conn then
            _batV2Conn:Disconnect()
            _batV2Conn = nil
        end
        local c = LP.Character
        local root = c and c:FindFirstChild("HumanoidRootPart")
        if root then
            root.AssemblyLinearVelocity = _V3zero
        end
        autoBatV2HitCooldown = false
    end

    -- ========================================================
    -- V2 — Aimbot predictivo (batBypass)
    -- ========================================================
    BAT_V2_SPEED = BAT_V2_SPEED or 55
    BAT_V2_LEAD_STUDS = BAT_V2_LEAD_STUDS or 3
    BAT_V2_BODY_LOCK_RANGE = BAT_V2_BODY_LOCK_RANGE or 60

    _G.YoutBatBypass = _G.YoutBatBypass or {}
    local batBypass = _G.YoutBatBypass

    batBypass.Enabled = batBypass.Enabled or false
    batBypass.Connection = batBypass.Connection or nil
    batBypass.Z = batBypass.Z or {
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
    batBypass.ZCFG = batBypass.ZCFG or {
        FOLLOW_SPEED = BAT_V2_SPEED,
        ACTIVATE_DISTANCE = BAT_V2_HIT_DIST,
        MIN_FOLLOW_DISTANCE = 1,
        PREDICTION_TIME = 0.22,
        PREDICT_AHEAD = BAT_V2_LEAD_STUDS,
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
    }

    local function averageVectors(vectors)
        if #vectors == 0 then return Vector3.zero end
        local sum = Vector3.zero
        for _, entry in ipairs(vectors) do
            sum += entry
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
        local character = localPlayer.Character
        if not character then return nil end
        local tool = character:FindFirstChildOfClass("Tool")
        if tool then
            local lowercaseText = tool.Name:lower()
            if lowercaseText:find("bat", 1, true) or lowercaseText:find("slap", 1, true) then
                return tool
            end
        end
        local backpack = localPlayer:FindFirstChildOfClass("Backpack")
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
            if player ~= localPlayer and player.Character then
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
        if direction.Magnitude < 0.01 then return end
        local crossVector = rootPart.CFrame.LookVector:Cross(direction.Unit)
        local angle = math.asin(math.clamp(crossVector.Magnitude, -1, 1))
        rootPart.AssemblyAngularVelocity = crossVector.Magnitude > 0.1
            and crossVector.Unit * angle * 80
            or Vector3.zero
    end

    local function updatePing()
        local ok, result = pcall(function()
            return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
        end)
        local z = batBypass.Z
        if ok and type(result) == "number" then
            z.realPingMs = math.floor(result)
        end
        z.currentPing = math.clamp(
            z.realPingMs / 1000,
            batBypass.ZCFG.MIN_PING_COMPENSATION,
            batBypass.ZCFG.MAX_PING_COMPENSATION
        )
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

    batBypass.Stop = function()
        local z = batBypass.Z
        batBypass.Enabled = false
        if batBypass.Connection then
            batBypass.Connection:Disconnect()
            batBypass.Connection = nil
        end
        local character = localPlayer.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        local rootPart = character and character:FindFirstChild("HumanoidRootPart")
        if humanoid then humanoid.AutoRotate = true end
        if rootPart then rootPart.AssemblyAngularVelocity = Vector3.zero end
        resetPredictionState()
        z.lastActivationTime = 0
    end

    batBypass.Start = function()
        if batBypass.Connection then return end
        if batV2SelectedVersion ~= "V2" then return end
        local character = localPlayer.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        local rootPart = character and character:FindFirstChild("HumanoidRootPart")
        if not humanoid or not rootPart then return end

        batBypass.Enabled = true
        humanoid.AutoRotate = false

        local tool = batBypass.FindBat()
        if tool and tool.Parent ~= character then
            pcall(function() humanoid:EquipTool(tool) end)
        end

        batBypass.Connection = RunService.RenderStepped:Connect(function(deltaTime)
            if not batBypass.Enabled then
                batBypass.Stop()
                return
            end
            if batV2SelectedVersion ~= "V2" then return end

            local z = batBypass.Z
            local zcfg = batBypass.ZCFG

            if _G.AceGetAntiBypassAimbotSpeed then
                zcfg.FOLLOW_SPEED = _G.AceGetAntiBypassAimbotSpeed()
            end

            local character2 = localPlayer.Character
            local rootPart2 = character2 and character2:FindFirstChild("HumanoidRootPart")
            local humanoid2 = character2 and character2:FindFirstChildOfClass("Humanoid")
            if not rootPart2 or not humanoid2 or humanoid2.Health <= 0 then return end

            humanoid2.AutoRotate = false
            rootPart = rootPart2
            humanoid = humanoid2

            tool = character2:FindFirstChildOfClass("Tool") or batBypass.FindBat()
            if tool and tool.Parent ~= character2 then
                pcall(humanoid.EquipTool, humanoid, tool)
            end

            z.targetPlayer = findClosestPlayer(rootPart)
            local character3 = z.targetPlayer and z.targetPlayer.Character
            local targetRootPart = character3 and character3:FindFirstChild("HumanoidRootPart")
            local targetHumanoid = character3 and character3:FindFirstChildOfClass("Humanoid")
            if not targetRootPart or not targetHumanoid or targetHumanoid.Health <= 0 then
                resetPredictionState()
                return
            end

            local targetPosition = targetRootPart.Position
            local sampleDeltaTime = math.max(deltaTime, 1 / 240)

            if z.lastTargetPos then
                local targetVelocity = (targetPosition - z.lastTargetPos) / sampleDeltaTime
                local velocityDelta = targetVelocity - z.targetVelocity

                if zcfg.MAX_VELOCITY_CHANGE < velocityDelta.Magnitude then
                    targetVelocity = z.targetVelocity + velocityDelta.Unit * zcfg.MAX_VELOCITY_CHANGE
                end

                local flatVelocity = Vector3.new(targetVelocity.X, 0, targetVelocity.Z)
                if flatVelocity.Magnitude > zcfg.MAX_HORIZONTAL_VELOCITY then
                    local capped = flatVelocity.Unit * zcfg.MAX_HORIZONTAL_VELOCITY
                    targetVelocity = Vector3.new(capped.X, targetVelocity.Y, capped.Z)
                end

                pushBounded(z.accelerationHistory, (targetVelocity - z.targetVelocity) / sampleDeltaTime, 4)
                pushBounded(z.velocityHistory, targetVelocity, 8)
                z.targetVelocity = targetVelocity
                z.smoothedVelocity = z.smoothedVelocity:Lerp(targetVelocity, zcfg.VELOCITY_SMOOTHING)
            end
            z.lastTargetPos = targetPosition

            local isAirborne = targetHumanoid.FloorMaterial == Enum.Material.Air
            z.airborneTime = isAirborne and z.airborneTime + sampleDeltaTime or 0

            if isAirborne and z.airborneTime >= zcfg.MIN_AIRBORNE_TIME then
                pushBounded(z.aerialVelocityHistory, z.targetVelocity, 6)
            elseif not isAirborne then
                z.aerialVelocityHistory = {}
            end

            local smoothedVelocity = z.smoothedVelocity
            if isAirborne and #z.aerialVelocityHistory > 0 then
                local avg = averageVectors(z.aerialVelocityHistory)
                smoothedVelocity = Vector3.new(avg.X, z.targetVelocity.Y, avg.Z) * zcfg.AIR_CONTROL_FACTOR
            end

            local changedDirectionQuickly = false
            local flatTargetVelocity = Vector3.new(z.targetVelocity.X, 0, z.targetVelocity.Z)
            if flatTargetVelocity.Magnitude > 5 then
                local unit = flatTargetVelocity.Unit
                if z.previousDirection and z.previousDirection:Dot(unit) < 0.5 then
                    local lastDirectionChangeTime = z.lastDirectionChangeTime
                    changedDirectionQuickly = tick() - lastDirectionChangeTime < zcfg.DIRECTION_CHANGE_DETECTION_TIME
                    z.lastDirectionChangeTime = tick()
                end
                z.previousDirection = unit
            end

            local predictionTime = z.currentPing + zcfg.SERVER_TICKRATE
            if changedDirectionQuickly then
                predictionTime *= zcfg.QUICK_DIRECTION_CHANGE_MULTIPLIER
            end

            local accelerationPredictionWeight = zcfg.ACCELERATION_PREDICTION_WEIGHT
            local predictedPosition = targetPosition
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

            local flatSmoothedVelocity = Vector3.new(smoothedVelocity.X, 0, smoothedVelocity.Z)
            if flatSmoothedVelocity.Magnitude > 1 then
                leadPosition += flatSmoothedVelocity.Unit * zcfg.PREDICT_AHEAD
            end

            local targetDirection = leadPosition - rootPart.Position
            applyAngularAim(rootPart, targetDirection)

            local withinActivationRange = (targetPosition - rootPart.Position).Magnitude <= zcfg.ACTIVATE_DISTANCE
            if withinActivationRange then
                local lastActivationTime = z.lastActivationTime
                withinActivationRange = tick() - lastActivationTime >= 0.3
            end

            if withinActivationRange then
                if tool then pcall(tool.Activate, tool) end
                z.lastActivationTime = tick()
            end

            if zcfg.MIN_FOLLOW_DISTANCE < targetDirection.Magnitude then
                rootPart.AssemblyLinearVelocity = targetDirection.Unit * zcfg.FOLLOW_SPEED
            else
                rootPart.AssemblyLinearVelocity = Vector3.new(0, rootPart.AssemblyLinearVelocity.Y * 0.5, 0)
            end
        end)
    end

    _G.AceGetAntiBypassAimbotSpeed = _G.AceGetAntiBypassAimbotSpeed or function()
        if laggerToggled or laggerCarryToggled then
            return tonumber(_G.AceAntiBypassLaggerAimbotSpeed) or 40
        end
        return tonumber(_G.AceAntiBypassAimbotSpeed) or 60
    end

    _G.AceAntiBypassAimbotSpeed = _G.AceAntiBypassAimbotSpeed or 60
    _G.AceAntiBypassLaggerAimbotSpeed = _G.AceAntiBypassLaggerAimbotSpeed or 40
    _G.AceAntiBypassAimbotOn = _G.AceAntiBypassAimbotOn or false

    _G.AceRefreshAimbotVisual = function()
        if _G.AceAimbotSetVisual then
            _G.AceAimbotSetVisual(_G.AceAntiBypassAimbotOn == true)
        end
    end

    _G.AceStopAntiBypassAimbot = function(updateVisual)
        batBypass.Stop()
        _G.AceAntiBypassAimbotOn = false
        if updateVisual ~= false and _G.AceRefreshAimbotVisual then
            _G.AceRefreshAimbotVisual()
        end
    end

    _G.AceStartAntiBypassAimbot = function()
        if _G.AceSafeModeTryStart and not _G.AceSafeModeTryStart() then
            return false
        end
        if _G.AceStopAutoTPForAction then
            _G.AceStopAutoTPForAction()
        end
        _G.AceAntiBypassAimbotOn = true
        batBypass.ZCFG.FOLLOW_SPEED = _G.AceGetAntiBypassAimbotSpeed()
        batBypass.Start()
        if _G.AceRefreshAimbotVisual then
            _G.AceRefreshAimbotVisual()
        end
        return true
    end

    _G.AceStopAutoTPForAction = _G.AceStopAutoTPForAction or function()
        if batDesyncTpEnabled and type(stopBatDesyncTp) == "function" then
            stopBatDesyncTp()
        end
    end

    _G.AceStopNormalAimbot = _G.AceStopNormalAimbot or function()
        if autoBatEnabled and type(disableAutoBat) == "function" then
            disableAutoBat()
        end
    end

    -- ========================================================
    -- SELECTOR V1 / V2 + enable/disable/toggle unificados
    -- ========================================================
    _G.enableBatV2 = function()
        selectedAimbotMode = "Bat Bypass"
        if batV2SelectedVersion == "V2" then
            if _G.AceStartAntiBypassAimbot() ~= false then
                autoBatV2Enabled = true
                if autoBatV2SetVisual then autoBatV2SetVisual(true) end
                if batV2FloatingButton then
                    local frame = batV2FloatingButton:FindFirstChild("Frame")
                    if frame then paintFloatingBtn(frame, true) end
                end
            end
        else
            -- V1 (CleanHub)
            if autoBatEnabled then disableAutoBat() end
            if batDesyncTpEnabled then toggleBatDesyncTp() end
            if autoLeftEnabled then
                autoLeftEnabled = false
                stopAutoLeft()
                if autoLeftSetVisual then autoLeftSetVisual(false) end
                if mobSetAutoLeft then mobSetAutoLeft(false) end
            end
            if autoRightEnabled then
                autoRightEnabled = false
                stopAutoRight()
                if autoRightSetVisual then autoRightSetVisual(false) end
                if mobSetAutoRight then mobSetAutoRight(false) end
            end
            autoBatV2Enabled = true
            startBatV2AimbotV1()
            if autoBatV2SetVisual then autoBatV2SetVisual(true) end
            if batV2FloatingButton then
                local frame = batV2FloatingButton:FindFirstChild("Frame")
                if frame then paintFloatingBtn(frame, true) end
            end
        end
    end

    _G.disableBatV2 = function()
        if batV2SelectedVersion == "V2" then
            _G.AceStopAntiBypassAimbot()
        else
            stopBatV2AimbotV1()
        end
        autoBatV2Enabled = false
        if autoBatV2SetVisual then autoBatV2SetVisual(false) end
        if batV2FloatingButton then
            local frame = batV2FloatingButton:FindFirstChild("Frame")
            if frame then paintFloatingBtn(frame, false) end
        end
    end

    _G.toggleBatV2 = function()
        if autoBatV2Enabled then
            _G.disableBatV2()
        else
            _G.enableBatV2()
        end
    end

    -- ========================================================
    -- Cambiar versión en caliente (V1 <-> V2)
    -- ========================================================
    _G.setBatV2Version = function(version)
        version = (version == "V1") and "V1" or "V2"
        if version == batV2SelectedVersion then return end
        local wasEnabled = autoBatV2Enabled
        if wasEnabled then
            _G.disableBatV2()
        end
        batV2SelectedVersion = version
        if wasEnabled then
            _G.enableBatV2()
        end
        if _G.__YoutBatV2VersionLabel then
            _G.__YoutBatV2VersionLabel.Text = version
        end
        task.defer(function() pcall(saveAllSettings) end)
    end

    _G.getBatV2Version = function()
        return batV2SelectedVersion
    end
end

-- Alias en el scope principal
enableBatV2 = _G.enableBatV2
disableBatV2 = _G.disableBatV2
toggleBatV2 = _G.toggleBatV2
setBatV2Version = _G.setBatV2Version
getBatV2Version = _G.getBatV2Version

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
    if batDesyncTpEnabled then toggleBatDesyncTp() end
    autoBatEnabled = true
    if autoBatSetVisual then autoBatSetVisual(true) end
    if mobSetAutoBat then mobSetAutoBat(true) end
    startAimbotAdapt()
    saveAllSettings()
end

local function updateTpBatButtonWithAntiDie(state)
    if tpBatFloatingButton then
        local btnFrame = tpBatFloatingButton:FindFirstChild("Frame")
        if btnFrame then
            local label = btnFrame:FindFirstChild("TextLabel")
            if state then
                btnFrame.BackgroundColor3 = getThemeColor()
                if label then
                    label.Text = "TP\nBAT"
                    label.TextColor3 = Color3.fromRGB(0,0,0)
                end
            else
                if label then label.Text = "TP\nBAT" end
                paintFloatingBtn(btnFrame, batDesyncTpEnabled)
            end
        end
    end
end

do
    batDesyncTpEnabled = batDesyncTpEnabled or false
    batDesyncTpConn = batDesyncTpConn or nil
    batDesyncTpSetVisual = function(state)
    if _G.tpBatFloatingBtnSetActive then
        _G.tpBatFloatingBtnSetActive(state)
    elseif tpBatFloatingButton then
        local btnFrame = tpBatFloatingButton:FindFirstChild("Frame")
        if btnFrame then paintFloatingBtn(btnFrame, state) end
    end
end
    hittingCooldownDesync = hittingCooldownDesync or false
    _tpBatUnwalkForced = _tpBatUnwalkForced or false

    _G.AlvaroTP = _G.AlvaroTP or {
        on = false,
        conn = nil,
        h = nil,
        hrp = nil,
        hittingCooldown = false,
        _charConn = nil,
    }

    local _antiDieAutoByTpBat = false

    local desyncLoopRunning, networkSpamThread
    local startCharacterRecoveryLoop, stopCharacterRecoveryLoop
    local setOutgoingBandwidthLimit, sendBlockListPayload

    local function createNestedPayload()
        local payloadRoot = {}
        local payloadCursor = payloadRoot
        for i = 1, 12 do
            local nestedTable = {}
            payloadCursor[1] = nestedTable
            payloadCursor = nestedTable
        end
        return payloadRoot
    end

    local function createBlockListPayload()
        local nestedPayload = createNestedPayload()
        local blockListPayload = table.create(800)
        for i = 1, 300 do
            blockListPayload[i] = nestedPayload
        end
        return blockListPayload
    end

    setOutgoingBandwidthLimit = function(limit)
        pcall(function()
            game:GetService("NetworkClient"):SetOutgoingKBPSLimit(limit)
        end)
    end

    sendBlockListPayload = function()
        pcall(function()
            local playersService = game:GetService("Players")
            if playersService and playersService:FindFirstChild("SetPlayerBlockList") then
                playersService.SetPlayerBlockList:FireServer(createBlockListPayload())
            end
        end)
    end

    local recoveryThread = nil

    startCharacterRecoveryLoop = function()
        if recoveryThread then return end
        recoveryThread = task.spawn(function()
            while batDesyncTpEnabled do
                pcall(function()
                    local character = LP.Character
                    if not character then
                        task.wait(0.1)
                        return
                    end
                    local humanoid = character:FindFirstChildOfClass("Humanoid")
                    local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
                    if humanoid then
                        if humanoid.Health <= 0 then
                            humanoid.Health = humanoid.MaxHealth
                        end
                        if humanoid.PlatformStand then
                            humanoid.PlatformStand = false
                        end
                        if humanoid.Sit then
                            humanoid.Sit = false
                        end
                        local state = humanoid:GetState()
                        if state == Enum.HumanoidStateType.Physics
                            or state == Enum.HumanoidStateType.Ragdoll
                            or state == Enum.HumanoidStateType.FallingDown
                        then
                            humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
                            humanoid:ChangeState(Enum.HumanoidStateType.Running)
                        end
                    end
                    if humanoidRootPart and sethiddenproperty then
                        pcall(sethiddenproperty, humanoidRootPart, "PhysicsRepRootPart", nil)
                    end
                    if character then
                        for _, descendant in ipairs(character:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.CanCollide = false
                            end
                        end
                    end
                end)
                task.wait(0.05)
            end
            recoveryThread = nil
        end)
    end

    stopCharacterRecoveryLoop = function()
        if recoveryThread then
            pcall(task.cancel, recoveryThread)
            recoveryThread = nil
        end
    end

    local function startNetworkSpamLoop()
        if not networkSpamThread then
            networkSpamThread = task.spawn(function()
                task.wait(0.05)
                while batDesyncTpEnabled do
                    setOutgoingBandwidthLimit(12000)
                    sendBlockListPayload()
                    task.wait(0.15)
                end
                setOutgoingBandwidthLimit(0)
                networkSpamThread = nil
            end)
            return
        end
    end

    local function stopNetworkSpamLoop()
        if networkSpamThread then
            pcall(task.cancel, networkSpamThread)
            networkSpamThread = nil
        end
        setOutgoingBandwidthLimit(0)
    end

    local function findAndEquipBat()
        local character = LP.Character
        if not character then return nil end
        for _, child in ipairs(character:GetChildren()) do
            if child:IsA("Tool") then
                local lowercaseText = child.Name:lower()
                if lowercaseText:find("bat") or lowercaseText:find("slap") then
                    return child
                end
            end
        end
        local backpack = LP:FindFirstChild("Backpack")
        if not backpack then return nil end
        for _, child in ipairs(backpack:GetChildren()) do
            if child:IsA("Tool") then
                local lowercaseText = child.Name:lower()
                if lowercaseText:find("bat") or lowercaseText:find("slap") then
                    local humanoid = character:FindFirstChildOfClass("Humanoid")
                    if humanoid then
                        pcall(function()
                            humanoid:EquipTool(child)
                        end)
                    end
                    return child
                end
            end
        end
        return nil
    end

    local function tryHitBatDesync()
        if desyncLoopRunning then return end
        desyncLoopRunning = true
        pcall(function()
            local bat = findAndEquipBat()
            if not bat then return end
            bat:Activate()
            local remoteEvent = bat:FindFirstChildWhichIsA("RemoteEvent")
            if remoteEvent then
                remoteEvent:FireServer()
            end
        end)
        task.delay(0.08, function()
            desyncLoopRunning = false
        end)
    end

    local function findNearestOpponent(rootPart)
        local closestDist = math.huge
        local closestPlayer = nil
        for _, player in ipairs(Players:GetPlayers()) do
            local character = player ~= LP and player.Character
            local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            if humanoidRootPart and humanoid and humanoid.Health > 0 then
                local magnitude = (rootPart.Position - humanoidRootPart.Position).Magnitude
                if magnitude < closestDist then
                    closestDist = magnitude
                    closestPlayer = player
                end
            end
        end
        return closestPlayer, closestDist
    end

    local function teleportToTarget(hrp, targetRoot)
        pcall(function()
            if hrp.SetNetworkOwner then
                hrp:SetNetworkOwner(nil)
            end
        end)
        task.wait()
        hrp.CFrame = CFrame.new(targetRoot.Position + Vector3.new(0, 2.5, 0))
        hrp.AssemblyLinearVelocity = targetRoot.AssemblyLinearVelocity
        pcall(function()
            if hrp.SetNetworkOwner then
                hrp:SetNetworkOwner(LP)
            end
        end)
    end

    local function updateBatDesyncTeleport()
        if not batDesyncTpEnabled then return end
        local character = LP.Character
        local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if not humanoidRootPart or not humanoid then return end

        local batInstance = findAndEquipBat()
        if batInstance and batInstance.Parent ~= character then
            pcall(function()
                humanoid:EquipTool(batInstance)
            end)
        end

        local player, distance = findNearestOpponent(humanoidRootPart)
        if not player or distance > 100 then return end
        local targetRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
        if not targetRoot then return end

        teleportToTarget(humanoidRootPart, targetRoot)

        local currentCamera = workspace.CurrentCamera
        if currentCamera then
            currentCamera.CFrame = CFrame.new(currentCamera.CFrame.Position, targetRoot.Position)
        end

        tryHitBatDesync()

        pcall(function()
            for _, descendant in ipairs(character:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.CanCollide = false
                end
            end
        end)
    end

    local function startTpBat()
        if _G.AceSafeModeTryStart and not _G.AceSafeModeTryStart() then
            return
        end

        if not unwalkEnabled then
            startUnwalk()
            unwalkEnabled = true
            _tpBatUnwalkForced = true
            if setUnwalkVisual then setUnwalkVisual(true) end
        end

        if not antiDieEnabled then
            _antiDieAutoByTpBat = true
            antiDieEnabled = true
            if AntiDieModule then
                AntiDieModule.enabled = true
                antiDieEnabled = true
                _antiDieStopped = false
                _G.__CrystalAntiDieSource("toggle", true)
            end
            if setAntiDieVisual then
                pcall(setAntiDieVisual, true)
            end
        else
            _antiDieAutoByTpBat = false
        end

        batDesyncTpEnabled = true
        _G.AlvaroTP.on = true

        local character = LP.Character
        if character then
            _G.AlvaroTP.h = character:FindFirstChildOfClass("Humanoid")
            _G.AlvaroTP.hrp = character:FindFirstChild("HumanoidRootPart")
        end

        if batDesyncTpConn then
            batDesyncTpConn:Disconnect()
            batDesyncTpConn = nil
        end
        desyncLoopRunning = false

        batDesyncTpConn = RunService.Heartbeat:Connect(updateBatDesyncTeleport)
        _G.AlvaroTP.conn = batDesyncTpConn

        startCharacterRecoveryLoop()
        startNetworkSpamLoop()

        if _G.tpBatFloatingBtnSetActive then
            _G.tpBatFloatingBtnSetActive(true)
        end
        task.defer(function() pcall(saveAllSettings) end)
    end

    local function stopTpBat()
        batDesyncTpEnabled = false
        _G.AlvaroTP.on = false

        if batDesyncTpConn then
            batDesyncTpConn:Disconnect()
            batDesyncTpConn = nil
        end
        _G.AlvaroTP.conn = nil
        _G.AlvaroTP.hittingCooldown = false
        desyncLoopRunning = false

        stopCharacterRecoveryLoop()
        stopNetworkSpamLoop()

        local hrp = _G.AlvaroTP.hrp
        if hrp and hrp.Parent then
            pcall(function()
                if hrp.SetNetworkOwner then
                    hrp:SetNetworkOwner(LP)
                end
            end)
        end

        if _tpBatUnwalkForced then
            stopUnwalk()
            unwalkEnabled = false
            _tpBatUnwalkForced = false
            if setUnwalkVisual then setUnwalkVisual(false) end
        end

        if _antiDieAutoByTpBat then
            _antiDieAutoByTpBat = false
            antiDieEnabled = false
            if AntiDieModule then
                AntiDieModule.enabled = false
                antiDieEnabled = false
                _G.__CrystalAntiDieSource("toggle", false)
            end
            if setAntiDieVisual then
                pcall(setAntiDieVisual, false)
            end
        end

        if _G.tpBatFloatingBtnSetActive then
            _G.tpBatFloatingBtnSetActive(false)
        end
        task.defer(function() pcall(saveAllSettings) end)
    end

    _G.startBatDesyncTp = startTpBat
    _G.stopBatDesyncTp = stopTpBat
    _G.toggleBatDesyncTp = function()
        if batDesyncTpEnabled then
            stopTpBat()
        else
            disableAllAimbots()
            if autoLeftEnabled then
                autoLeftEnabled = false
                stopAutoLeft()
                if autoLeftSetVisual then autoLeftSetVisual(false) end
                if mobSetAutoLeft then mobSetAutoLeft(false) end
            end
            if autoRightEnabled then
                autoRightEnabled = false
                stopAutoRight()
                if autoRightSetVisual then autoRightSetVisual(false) end
                if mobSetAutoRight then mobSetAutoRight(false) end
            end
            startTpBat()
        end
        if _G.tpBatFloatingBtnSetActive then
            _G.tpBatFloatingBtnSetActive(batDesyncTpEnabled)
        end
        saveAllSettings()
    end

    startAlvaroTP = _G.startBatDesyncTp
    stopAlvaroTP = _G.stopBatDesyncTp
    toggleAlvaroTP = _G.toggleBatDesyncTp

    UIS.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        if _G.AlvaroTP.on then
            if input.KeyCode == Enum.KeyCode.LeftShift or input.KeyCode == Enum.KeyCode.RightShift then
                pcall(function()
                    UIS.MouseBehavior = Enum.MouseBehavior.Default
                end)
            end
        end
    end)

    if _G.AlvaroTP._charConn then
        pcall(function() _G.AlvaroTP._charConn:Disconnect() end)
        _G.AlvaroTP._charConn = nil
    end

    local function updateAlvaroCharacterReferences(character)
        task.wait(0.15)
        _G.AlvaroTP.h = character and character:FindFirstChildOfClass("Humanoid") or nil
        _G.AlvaroTP.hrp = character and character:FindFirstChild("HumanoidRootPart") or nil
        if batDesyncTpEnabled and not batDesyncTpConn then
            startTpBat()
        end
    end
    _G.AlvaroTP._charConn = LP.CharacterAdded:Connect(function(character)
        pcall(function()
            updateAlvaroCharacterReferences(character)
        end)
    end)
    if LP.Character then
        task.spawn(function()
            pcall(function()
                updateAlvaroCharacterReferences(LP.Character)
            end)
        end)
    end

    updateTpBatButtonWithAntiDie = function(value)
        if tpBatFloatingButton then
            local btnFrame = tpBatFloatingButton:FindFirstChild("Frame")
            if btnFrame then
                paintFloatingBtn(btnFrame, value)
            end
        end
    end

    _G.AlvaroTPBat = {
        toggle = _G.toggleBatDesyncTp,
        start = _G.startBatDesyncTp,
        stop = _G.stopBatDesyncTp,
        getStatus = function()
            return batDesyncTpEnabled
        end,
    }

    batDesyncTpSetVisual = function(state)
        if _G.tpBatFloatingBtnSetActive then
            _G.tpBatFloatingBtnSetActive(state)
        elseif tpBatFloatingButton then
            local btnFrame = tpBatFloatingButton:FindFirstChild("Frame")
            if btnFrame then
                paintFloatingBtn(btnFrame, state)
            end
        end
    end
end

startBatDesyncTp = _G.startBatDesyncTp
stopBatDesyncTp = _G.stopBatDesyncTp
toggleBatDesyncTp = _G.toggleBatDesyncTp
updateTpBatButtonWithAntiDie = _G.updateTpBatButtonWithAntiDie
startAlvaroTP = _G.startBatDesyncTp
stopAlvaroTP = _G.stopBatDesyncTp
toggleAlvaroTP = _G.toggleBatDesyncTp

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
        if ch:IsA("Tool") and (ch.Name:lower():find("bat") or ch.Name:lower():find("slap")) then
            return ch
        end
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
    if _dropConn then
        _dropConn:Disconnect()
        _dropConn = nil
    end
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

-- =====================================================================
-- ANTI LAG ULTRA
-- =====================================================================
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
            or name:match("^BloodHounds") or name:match("^Yout") then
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
            if _alRunning and _alGeneration == token then
                _alApplyLowFlags()
            end
        end)
    end

    pcall(function() game:GetService("ReplicatedFirst"):RemoveDefaultLoadingScreen() end)

    table.insert(_alConns, workspace.DescendantAdded:Connect(function(obj)
        task.defer(function()
            if _alRunning and _alGeneration == token then
                pcall(applyAntiLagDerender, obj)
            end
        end)
    end))
    table.insert(_alConns, Lighting.DescendantAdded:Connect(function(obj)
        task.defer(function()
            if _alRunning and _alGeneration == token then
                pcall(applyAntiLagDerender, obj)
            end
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
    if not _alRunning then
        antiLagEnabled = false
        return
    end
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
    for _, eff in ipairs(_vividEffects) do
        pcall(function() eff:Destroy() end)
    end
    _vividEffects = {}
    local color = Instance.new("ColorCorrectionEffect")
    color.Parent = Lighting
    color.Saturation = 0.6; color.Contrast = 0.4; color.Brightness = 0.05
    color.TintColor = Color3.fromRGB(255, 240, 220)
    table.insert(_vividEffects, color)
    local bloom = Instance.new("BloomEffect")
    bloom.Parent = Lighting
    bloom.Intensity = 0.8; bloom.Size = 24; bloom.Threshold = 1
    table.insert(_vividEffects, bloom)
    local atmosphere = Instance.new("Atmosphere")
    atmosphere.Parent = Lighting
    atmosphere.Density = 0.3; atmosphere.Offset = 0.25
    atmosphere.Color = Color3.fromRGB(199, 199, 255)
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
    for _, eff in ipairs(_vividEffects) do
        pcall(function() eff:Destroy() end)
    end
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
            if child:IsA("TextButton") then
                child.Visible = not state
            end
        end
    end
    if tpBatFloatingButton then
        local frame = tpBatFloatingButton:FindFirstChild("Frame")
        if frame then frame.Visible = not state end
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

local NORTH_ORANGE = Color3.fromRGB(0, 200, 90)
local NORTH_ORANGE_LIGHT = Color3.fromRGB(255, 190, 90)

function paintFloatingBtn(btnFrame, active)
    if not btnFrame then return end
    local bg = btnFrame:FindFirstChild("BtnGrad")
    local label = btnFrame:FindFirstChild("TextLabel")
    local stroke = btnFrame:FindFirstChildOfClass("UIStroke")
    local isBatBypassButton = btnFrame.Parent and btnFrame.Parent.Name == "BatV2Button"
    btnFrame.BackgroundColor3 = Color3.fromRGB(255,255,255)
    if active then
        if bg then
            bg.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0.00, NORTH_ORANGE_LIGHT),
                ColorSequenceKeypoint.new(0.45, NORTH_ORANGE),
                ColorSequenceKeypoint.new(1.00, Color3.fromRGB(220, 105, 0)),
            })
        end
        if label then label.TextColor3 = Color3.fromRGB(255,255,255) end
        if stroke then
            stroke.Color = NORTH_ORANGE
            stroke.Thickness = 1.5
            stroke.Transparency = 0.05
        end
    else
        if bg then
            bg.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255,255,255)),
                ColorSequenceKeypoint.new(0.45, Color3.fromRGB(250,250,250)),
                ColorSequenceKeypoint.new(1.00, Color3.fromRGB(232,232,232)),
            })
        end
        if label then label.TextColor3 = Color3.fromRGB(35,35,35) end
        if stroke then
            stroke.Color = NORTH_ORANGE
            stroke.Thickness = 1.25
            stroke.Transparency = 0.15
        end
    end
end

-- ============================================================
-- NORTH ACTION BUTTON GRADIENT TRANSITION
-- Shimmer suave para los botones de acciones rápidas.
-- ============================================================
local function northActionGradientTransition(btn)
    if not btn or not btn:IsA("GuiObject") then return end
    local grad = btn:FindFirstChild("BtnGrad")
    if not grad or not grad:IsA("UIGradient") then return end
    local busy = false
    local function playGradient()
        if busy or not grad.Parent then return end
        busy = true
        grad.Offset = Vector2.new(-1, 0)
        local tween = TS:Create(grad, TweenInfo.new(0.42, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Offset = Vector2.new(1, 0)})
        tween:Play()
        tween.Completed:Connect(function()
            if grad and grad.Parent then
                local back = TS:Create(grad, TweenInfo.new(0.20, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Offset = Vector2.new(0, 0)})
                back:Play()
                back.Completed:Connect(function() busy = false end)
            else
                busy = false
            end
        end)
    end
    btn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            playGradient()
        end
    end)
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
        if wasDragging then task.defer(function() pcall(saveAllSettings) end) end
    end
    f.InputBegan:Connect(function(i)
        if uiLocked then return end
        if _isDraggingButton then return end
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            local framePos = f.AbsolutePosition
            if i.Position.Y > framePos.Y + zone then return end
            dn = true; ds = i.Position; sp = f.Position
            if endConn then endConn:Disconnect() end
            endConn = i.Changed:Connect(function()
                if i.UserInputState == Enum.UserInputState.End then stopDrag() end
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
        if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then di = i end
    end)
    UIS.InputChanged:Connect(function(i)
        if i == di and dn then
            if uiLocked then stopDrag(); return end
            if _isDraggingButton then return end
            if not ds or not sp then return end
            local nX = sp.X.Offset + (i.Position.X - ds.X)
            local nY = sp.Y.Offset + (i.Position.Y - ds.Y)
            f.Position = UDim2.new(sp.X.Scale, nX, sp.Y.Scale, nY)
        end
    end)
end

-- =====================================================================
-- [FIX SPEED VIOLETTE] SPEED ENGINE
-- Evento: PreSimulation (pre-física)
-- SetNetworkOwner por frame con movimiento
-- Jitter aleatorio para no ser detectado por patrones
-- Acumulador de 16ms
-- =====================================================================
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
    if speedMode then return true end
    if isStealing and CONFIG.AUTO_STEAL_ENABLED then return true end
    return false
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
    if _spd_shouldUseStealSpeed(isStealing) then return _spd_getSelectedStealSpeed() end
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
if autoBatEnabled or batDesyncTpEnabled or autoBatV2Enabled
   or autoLeftEnabled or autoRightEnabled
   or aimbotEnabled or mirrorTpEnabled
   or dropActive or _G.IsDropping then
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

local function _spd_refresh()
    _spd_start()
end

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
        if not char2 then return end
        local hum = char2:FindFirstChildOfClass("Humanoid")
        local hrp = char2:FindFirstChild("HumanoidRootPart")
        if not hum or not hrp then return end
        if not autoBatEnabled and not autoLeftEnabled and not autoRightEnabled
           and not batDesyncTpEnabled then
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
    if state == nil then uiLocked = not uiLocked else uiLocked = state end
    if setLockUIVisual then setLockUIVisual(uiLocked) end
end

local function stopMirrorTP()
    if mirrorTpConn then
        pcall(function() mirrorTpConn:Disconnect() end)
        mirrorTpConn = nil
    end
    table.clear(mirrorTpLastY)
end

local function startMirrorTP()
    stopMirrorTP()
    mirrorTpConn = RunService.Heartbeat:Connect(function()
        if not mirrorTpEnabled then return end
        local char = LP.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LP and player.Character then
                local targetRoot = player.Character:FindFirstChild("HumanoidRootPart")
                local hum = player.Character:FindFirstChildOfClass("Humanoid")
                if targetRoot and hum and hum.Health > 0 then
                    local dx = targetRoot.Position.X - root.Position.X
                    local dz = targetRoot.Position.Z - root.Position.Z
                    if dx * dx + dz * dz <= 64 then
                        local y = targetRoot.Position.Y
                        local previous = mirrorTpLastY[player.UserId]
                        if previous and previous - y >= 3 then
                            local _, yaw = root.CFrame:ToEulerAnglesYXZ()
                            root.CFrame = CFrame.new(root.Position.X, -7, root.Position.Z) * CFrame.Angles(0, yaw, 0)
                            root.AssemblyLinearVelocity = _V3zero
                            root.AssemblyAngularVelocity = _V3zero
                            mirrorTpLastY[player.UserId] = nil
                        else
                            mirrorTpLastY[player.UserId] = y
                        end
                    else
                        mirrorTpLastY[player.UserId] = nil
                    end
                else
                    mirrorTpLastY[player.UserId] = nil
                end
            end
        end
    end)
end

function toggleMirrorTP(state)
    if state == nil then state = not mirrorTpEnabled end
    mirrorTpEnabled = state == true
    if mirrorTpEnabled then startMirrorTP() else stopMirrorTP() end
    if setMirrorTpVisual then setMirrorTpVisual(mirrorTpEnabled) end
    saveAllSettings()
end

function disableAllAimbots()
    aimbotEnabled = false
    stopAimbotAdapt()
    mirrorTpEnabled = false
    stopMirrorTP()
    if autoBatEnabled then
        disableAutoBat()
        if autoBatSetVisual then autoBatSetVisual(false) end
        if mobSetAutoBat then mobSetAutoBat(false) end
    end
    if batDesyncTpEnabled then stopBatDesyncTp() end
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
    stopBatCounterV2()
    stopMedusaCounter()
    stopAutoSteal()
    disableAutoBat()
    if aimbotEnabled then aimbotEnabled = false end
    stopAimbotAdapt()
    if mirrorTpEnabled then mirrorTpEnabled = false end
    if mirrorTpConn then mirrorTpConn:Disconnect(); mirrorTpConn = nil end
    table.clear(mirrorTpLastY)
    if batDesyncTpEnabled then stopBatDesyncTp() end
    stopAutoLeft()
    stopAutoRight()
    if unwalkEnabled and not _tpBatUnwalkForced then stopUnwalk() end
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
    local env = (getgenv and getgenv()) or _G
    local readCandidates = {readfile, syn and syn.readfile, env.readfile}
    local writeCandidates = {writefile, syn and syn.writefile, env.writefile}
    local readFn, writeFn
    for _, fn in pairs(readCandidates) do if type(fn) == "function" then readFn = fn; break end end
    for _, fn in pairs(writeCandidates) do if type(fn) == "function" then writeFn = fn; break end end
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
        antiBat = antiBatEnabled,
        antiFling = antiFlingEnabled,
        selectedStealMode = selectedStealMode,
        autoSteal = CONFIG.AUTO_STEAL_ENABLED,
        medusaCounter = medusaCounterEnabled, batCounter = batCounterEnabled,
        batCounterV2 = batCounterV2Enabled, unwalkEnabled = unwalkEnabled,
        aimbotEnabled = aimbotEnabled, mirrorTpEnabled = mirrorTpEnabled,
        safeModeEnabled = _G.NorthSafety.safeMode == true,
        kickWarningEnabled = _G.NorthSafety.kickWarning == true,
        e01WarningEnabled = _G.NorthSafety.e01Warning == true,
        laggerToggled = laggerToggled, laggerCarryToggled = laggerCarryToggled,
        carryMode = speedMode, batAimbotSpeed = BAT_AIMBOT_SPEED,
        dropMode = dropMode, stretchEnabled = stretchEnabled, stretchFOV = stretchFOV,
        uiScale = uiScaleValue, animPack = currentAnimPack,
        espEnabled = espEnabled,
        espLineEnabled = espLineEnabled,
        vividGraphics = vividGraphicsEnabled,
        hideButtons = hideButtonsEnabled,
        antiLag = antiLagEnabled, tpBatEnabled = batDesyncTpEnabled,
        skyTheme = skyTheme, mobileButtonPositions = savedButtonPositions,
        dropBrainrotKey = {kb = KB.DropBrainrot.kb and KB.DropBrainrot.kb.Name, gp = KB.DropBrainrot.gp and KB.DropBrainrot.gp.Name},
        autoLeftKey = {kb = KB.AutoLeft.kb and KB.AutoLeft.kb.Name, gp = KB.AutoLeft.gp and KB.AutoLeft.gp.Name},
        autoRightKey = {kb = KB.AutoRight.kb and KB.AutoRight.kb.Name, gp = KB.AutoRight.gp and KB.AutoRight.gp.Name},
        tpFloorKey = {kb = KB.TPFloor.kb and KB.TPFloor.kb.Name, gp = KB.TPFloor.gp and KB.TPFloor.gp.Name},
        guiHideKey = {kb = KB.GuiHide.kb and KB.GuiHide.kb.Name, gp = KB.GuiHide.gp and KB.GuiHide.gp.Name},
        carryToggleKey = {kb = KB.CarryToggle.kb and KB.CarryToggle.kb.Name, gp = KB.CarryToggle.gp and KB.CarryToggle.gp.Name},
        laggerModeKey = {kb = KB.LaggerMode.kb and KB.LaggerMode.kb.Name, gp = KB.LaggerMode.gp and KB.LaggerMode.gp.Name},
        tpBatKey = {kb = KB.TPBat.kb and KB.TPBat.kb.Name, gp = KB.TPBat.gp and KB.TPBat.gp.Name},
        instaResetKey = {kb = KB.InstaReset.kb and KB.InstaReset.kb.Name, gp = KB.InstaReset.gp and KB.InstaReset.gp.Name},
        tpBatFloatingPos = tpBatFloatingPos, batV2FloatingPos = batV2FloatingPos, instaResetFloatingPos = instaResetFloatingPos,
        bodyLockEnabled = bodyLockEnabled, bodyLockRange = bodyLockRange,
        progressBarPos = savedProgressBarPos, lockUI = uiLocked,
        backgroundIndex = backgroundIndex,
        backgroundImageTransparency = backgroundImageTransparency,
        backgroundMode = backgroundMode, floatingButtonScale = floatingButtonScale,
        outfitIndex = currentOutfitIndex, themeColor = currentColorTheme,
        skinFavorites = skinFavorites,
        skinSelectedId = _skinSelectedId,
        baseSkinEnabled = (baseSkinEnabled == true),
        brainrotXRayEnabled = brainrotXRayEnabled,
        brainrotXRayTransparency = brainrotXRayTrans,
        skinSelectedId = _G.__NorthSkinSelectedId or _skinSelectedId,
skinFavorites = skinFavorites, 
                batV2Version = batV2SelectedVersion,
    }
    if main then
        local basePos = _G.__YoutMainOriginalPos or main.Position
        config.mainPosition = {
            XScale = basePos.X.Scale,
            XOffset = basePos.X.Offset,
            YScale = basePos.Y.Scale,
            YOffset = basePos.Y.Offset,
        }
    end
    if pbFrame then
        config.progressBarPos = {XScale = pbFrame.Position.X.Scale, XOffset = pbFrame.Position.X.Offset, YScale = pbFrame.Position.Y.Scale, YOffset = pbFrame.Position.Y.Offset}
    end
    if MobilePanel then
        config.mobilePanelPos = {XScale = 0, XOffset = 10, YScale = 0, YOffset = 0}
        for _, btn in ipairs(MobilePanel:GetChildren()) do
            if btn:IsA("TextButton") then
                savedButtonPositions[btn.Name] = {X = btn.Position.X.Offset, Y = btn.Position.Y.Offset}
            end
        end
        config.mobileButtonPositions = savedButtonPositions
    end
    return config
end

function saveAllSettings(force)
    if _isResetting or _isLoading then return true end
    local config = buildConfigTable()
    config.configVersion = 2
    config.userId = LP.UserId
    local encodedOk, json = pcall(function() return HS:JSONEncode(config) end)
    if not encodedOk then return false end
    if not force and json == _lastSavedJSON then return true end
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
    if not readFn or not writeFn then
        warn("[Y-out Save] Executor file API is unavailable.")
        return false
    end
    _youtSaveState.writing = true
    _youtSaveState.revision = _youtSaveState.revision + 1
    config.revision = _youtSaveState.revision
    config.savedAt = os.time()
    json = HS:JSONEncode(config)
    local ok = pcall(function()
        if youtFileExists(CONFIG_FILE) then
            local previous = readFn(CONFIG_FILE)
            if type(previous) == "string" then writeFn(CONFIG_FILE .. ".backup", previous) end
        end
        writeFn(CONFIG_FILE, json)
        local readBack = readFn(CONFIG_FILE)
        if readBack ~= json then error("save verification failed") end
        HS:JSONDecode(readBack)
    end)
    _youtSaveState.writing = false
    _youtSaveState.lastAt = _tick()
    if ok then _lastSavedJSON = json else warn("[Y-out Save] Write or verification failed.") end
    return ok
end

do
    local readFn, writeFn = resolveYoutFileApi()
    if readFn and writeFn then
        local oldPath = "BloodHounds_" .. tostring(LP.UserId) .. ".json"
        local okOld, old = pcall(readFn, oldPath)
        local okNew, _ = pcall(readFn, CONFIG_FILE)
        if okOld and type(old) == "string" and not okNew then
            pcall(writeFn, CONFIG_FILE, old)
            warn("[Yout] Config migrada de " .. oldPath .. " a " .. CONFIG_FILE)
        end
    end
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
    if tonumber(data.configVersion) >= 2 and data.lockUI ~= nil then
        uiLocked = data.lockUI
    else
        uiLocked = false
    end
    mobileButtonsLocked = false
    if data.antiRagdollMode then
        antiRagdollMode = data.antiRagdollMode
    else
        antiRagdollMode = data.antiRagdoll and "v2" or "off"
    end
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
    batCounterV2Enabled = data.batCounterV2 or false
    unwalkEnabled = data.unwalkEnabled or data.unwalk or false
    antiLagEnabled = data.antiLag or false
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

    currentColorTheme = COLOR_THEMES[data.themeColor] and data.themeColor or "Pink"
    selectedColor = COLOR_THEMES[currentColorTheme]
    task.defer(function() updateAllUIThemeColors(selectedColor) end)

    local tpBatStateLoaded = data.tpBatEnabled or false
    if tpBatStateLoaded then
        task.defer(function()
            if type(startBatDesyncTp) == "function" then
                pcall(function()
                    startBatDesyncTp()
                end)
            end
            if batDesyncTpSetVisual then batDesyncTpSetVisual(true) end
            if type(updateTpBatButtonWithAntiDie) == "function" then
                pcall(updateTpBatButtonWithAntiDie, true)
            end
        end)
    else
        if batDesyncTpSetVisual then batDesyncTpSetVisual(false) end
        if type(updateTpBatButtonWithAntiDie) == "function" then
            pcall(updateTpBatButtonWithAntiDie, false)
        end
    end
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
    lk(KB.TPFloor, data.tpFloorKey)
    lk(KB.GuiHide, data.guiHideKey)
    lk(KB.CarryToggle, data.carryToggleKey)
    lk(KB.LaggerMode, data.laggerModeKey)
    lk(KB.TPBat, data.tpBatKey)
    lk(KB.InstaReset, data.instaResetKey)
    if data.mobileButtonPositions then savedButtonPositions = data.mobileButtonPositions end
    if data.mobilePanelPos then savedMobilePanelPos = data.mobilePanelPos end
    if data.mainPosition and main then
        main.Position = UDim2.new(data.mainPosition.XScale or 0, data.mainPosition.XOffset or 20, data.mainPosition.YScale or 0, data.mainPosition.YOffset or 2)
    end
    if data.tpBatFloatingPos then tpBatFloatingPos = data.tpBatFloatingPos end
    if data.batV2FloatingPos then batV2FloatingPos = data.batV2FloatingPos end
    if data.instaResetFloatingPos then instaResetFloatingPos = data.instaResetFloatingPos end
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
    aimbotEnabled = data.aimbotEnabled == true
    mirrorTpEnabled = data.mirrorTpEnabled == true
        if data.batV2Version == "V1" or data.batV2Version == "V2" then
        batV2SelectedVersion = data.batV2Version
        task.defer(function()
            if _G.setBatV2Version then
                pcall(_G.setBatV2Version, batV2SelectedVersion)
            end
        end)
    end
    _G.NorthSafety.safeMode = (data.safeModeEnabled == true) or (data.safeModeEnabled == "true")
    _G.NorthSafety.kickWarning = not (data.kickWarningEnabled == false or data.kickWarningEnabled == "false")
    _G.NorthSafety.e01Warning = (data.e01WarningEnabled == true) or (data.e01WarningEnabled == "true")
    safeModeEnabled = _G.NorthSafety.safeMode
    kickWarningEnabled = _G.NorthSafety.kickWarning
    CleanHubShowE01Warning = _G.NorthSafety.e01Warning
    brainrotXRayEnabled = data.brainrotXRayEnabled == true
    brainrotXRayTrans = _clamp(tonumber(data.brainrotXRayTransparency) or 0.5, 0, 1)
    backgroundIndex = data.backgroundIndex or 3
    backgroundImageTransparency = data.backgroundImageTransparency or 0
    do
        local loadedMode = type(data.backgroundMode) == "string" and data.backgroundMode or "Background 1"
        local validMode = loadedMode == "None" or tonumber(string.match(loadedMode, "%d+")) ~= nil
        backgroundMode = validMode and loadedMode or "Background 1"
    end
    floatingButtonScale = data.floatingButtonScale or 1
    skinFavorites = type(data.skinFavorites) == "table" and data.skinFavorites or {}
    if type(data.skinSelectedId) == "string" then
        _G.__YoutPendingSkinId = data.skinSelectedId
    end
    baseSkinEnabled = data.baseSkinEnabled == true
    local savedBaseSkinEnabled = baseSkinEnabled
    if data.outfitIndex and data.outfitIndex >= 1 and data.outfitIndex <= #OUTFITS then
        currentOutfitIndex = data.outfitIndex
        task.defer(function()
            pcall(function() applyOutfitByIndex(currentOutfitIndex) end)
            if outfitSelectorLabel then
                outfitSelectorLabel.Text = OUTFITS[currentOutfitIndex].label
            end
        end)
    end
    task.defer(function()
        -- ✅ La skin guardada se aplica después, en el bloque del Skin Changer,
        -- porque SC_SKINS todavía no existe aquí.
        if savedBaseSkinEnabled and _G.BaseSkinStart then
            pcall(_G.BaseSkinStart)
        end
        if baseSkinBtnRef then baseSkinBtnRef.Text = _G.BaseSkinRunning and "ON" or "OPEN" end
    end)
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
    if data.skinSelectedId then
    _G.__NorthSkinSelectedId = data.skinSelectedId
    task.defer(function()
        task.wait(0.5)
        if _G.__NorthApplySkinById then
            pcall(_G.__NorthApplySkinById, data.skinSelectedId)
        end
    end)
end
if type(data.skinFavorites) == "table" then
    skinFavorites = data.skinFavorites
end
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
    if uiScaleBox then uiScaleBox.Text = tostring(uiScaleValue) end
    if dropModeBtnRef then dropModeBtnRef.Text = dropMode == 1 and "Fling" or "Jump Drop" end
    if bodyLockRangeBox then bodyLockRangeBox.Text = tostring(bodyLockRange) end
    local function safeSet(fn, val) if fn then fn(val) end end
    safeSet(autoBatSetVisual, false)
    safeSet(autoLeftSetVisual, false)
    safeSet(autoRightSetVisual, false)
    safeSet(setBatCounterVisual, false)
    safeSet(setBatCounterV2Visual, false)
    safeSet(setMedusaVisual, false)
    safeSet(setUnwalkVisual, false)
    safeSet(setAntiLagVisual, false)
    safeSet(setLockUIVisual, false)
    safeSet(setE01WarningVisual, false)
CleanHubShowE01Warning = false
    safeSet(setInstaGrab, false)
    safeSet(batDesyncTpSetVisual, false)
    safeSet(setESPVIsual, false)
    safeSet(setESPLineVisual, false)
    safeSet(setVividVisual, false)
    brainrotXRayEnabled = false
    brainrotXRayStop()
    safeSet(setBrainrotXRayVisual, false)
    if _G.__NorthXRayButton then _G.__NorthXRayButton.Text = "OFF" end
    if _G.BaseSkinStop then pcall(_G.BaseSkinStop) end
    baseSkinEnabled = false
    safeSet(setBaseSkinVisual, false)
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
    if antiDieEnabled then
        AntiDieModule.stop()
        antiDieEnabled = false
    end
    updateTpBatButtonWithAntiDie(false)
    for _, ref in ipairs(keyButtonRefs) do
        local entry = ref.entry
        local label = (entry.gp and entry.gp.Name) or (entry.kb and entry.kb.Name) or "None"
        ref.btn.Text = label
    end
    currentColorTheme = "Pink"
    selectedColor = COLOR_THEMES["Pink"]
    updateAllUIThemeColors(selectedColor)
    if miniBtn then
        local stroke = miniBtn:FindFirstChildOfClass("UIStroke")
        if stroke then stroke.Color = Color3.fromRGB(42, 43, 47) end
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
    if tpBatFloatingButton and tpBatFloatingButton:FindFirstChild("Frame") then
        local btnFrame = tpBatFloatingButton:FindFirstChild("Frame")
        btnFrame.Position = UDim2.new(0.5, 20, 0, 10)
        tpBatFloatingPos = nil
    end
    if batV2FloatingButton and batV2FloatingButton:FindFirstChild("Frame") then
        batV2FloatingButton.Frame.Position = UDim2.new(0.5, -50, 0, 10)
        batV2FloatingPos = nil
    end
    if instaResetFloatingButton and instaResetFloatingButton:FindFirstChild("Frame") then
        instaResetFloatingButton.Frame.Position = UDim2.new(0.5, 90, 0, 10)
        instaResetFloatingPos = nil
    end
    if pbFrame then
        pbFrame.Position = UDim2.new(0.5, -160, 0.80, 0)
        savedProgressBarPos = nil
    end
    savedMobilePanelPos = nil
    tpBatFloatingPos = nil
end

function resetToFactoryDefaults()
    _isResetting = true
    local ok, err = pcall(function()
        stopAutoSteal()
        stopBatCounter()
        stopBatCounterV2()
        stopMedusaCounter()
        if AntiRagdollV2.Enabled then stopAntiRagdollV2() end
        if antiDieEnabled then AntiDieModule.stop() end
        if antiBatEnabled and stopAntiBat then stopAntiBat() end
        if antiFlingEnabled and stopAntiFling then stopAntiFling() end
        stopUnwalk()
        disableAutoBat()
        if batDesyncTpEnabled then stopBatDesyncTp() end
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
        medusaCounterEnabled = false; batCounterEnabled = false; batCounterV2Enabled = false
        autoBatEnabled = false; autoLeftEnabled = false; autoRightEnabled = false
        unwalkEnabled = false; antiLagEnabled = false
        uiLocked = false; mobileButtonsLocked = false
        CONFIG.AUTO_STEAL_ENABLED = false
        selectedStealMode = "V1"
        if _G._youtStealModeSetter then pcall(_G._youtStealModeSetter, "V1") end
        BAT_AIMBOT_SPEED = 58
        dropMode = 1; stretchEnabled = false; stretchFOV = 120
        uiScaleValue = 78
        if mainUIScale then mainUIScale.Scale = 1 end
        if pbScale then pbScale.Scale = 1 end
        espEnabled = false; espLineEnabled = false; vividGraphicsEnabled = false; hideButtonsEnabled = false
        bodyLockEnabled = false; bodyLockRange = 20
        backgroundIndex = 3; backgroundImageTransparency = 0; backgroundMode = "Background 1"
        batV2FloatingPos = nil
        floatingButtonScale = 1
        if batDesyncTpEnabled then stopBatDesyncTp() end
        currentAnimPack = "Off"; stopAnimPack()
        currentOutfitIndex = 1
        currentColorTheme = "Pink"; selectedColor = COLOR_THEMES["Pink"]
        CleanHubShowE01Warning = false
if setE01WarningVisual then setE01WarningVisual(false) end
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
    if not ok then warn("[resetToFactoryDefaults]", err) end
    if ok then saveAllSettings(true) end
    return ok
end

function updateProgressBarVisibility()
    if pbFrame then pbFrame.Visible = CONFIG.AUTO_STEAL_ENABLED end
end

function applyShimmerToText(obj, speed)
    speed = speed or 0.8
    local color = getThemeColor()
    local grad = Instance.new("UIGradient", obj)
    grad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, color),
        ColorSequenceKeypoint.new(0.3, Color3.fromRGB(200,200,200)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255,255,255)),
        ColorSequenceKeypoint.new(0.7, Color3.fromRGB(200,200,200)),
        ColorSequenceKeypoint.new(1, color),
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
    local BTN_W, BTN_H = 60, 60
    local GAP = 8
    local orderMap = { DropBR = 0, AutoLeft = 1, Aimbot = 2, AutoRight = 3, TpDown = 4, Carry = 5, Lagger1 = 6, Lagger2 = 7 }
    local order = orderMap[btnName] or 0
    local row = _floor(order / 2)
    local col = order % 2
    return col * (BTN_W + GAP), row * (BTN_H + GAP + 10)
end

-- [FIX INSTA RESET VIOLETTE]
do
    if not _G.InstaResetLoaded then
        _G.InstaResetLoaded = true

        local state = _G._YoutInstaResetState
        if type(state) ~= "table" then
            state = {
                busy = false, busyAt = 0,
                token = 0,
                cameraConn = nil, cameraHeld = false, cameraHeldAt = 0,
                speed = 1000000,
                wantAntiDie = nil,
                wantAntiBat = nil,
                wantTpBatDie = nil,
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
            if _G._AdaptTpBatAntiDie and _G._VynxTPBatOn then
                state.wantTpBatDie = true
                pcall(_G._AdaptTpBatAntiDie.stop)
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
            if state.wantTpBatDie and _G._AdaptTpBatAntiDie and _G._VynxTPBatOn then
                state.wantTpBatDie = nil
                pcall(_G._AdaptTpBatAntiDie.start)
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
            if not (character and hum and root and root:IsA("BasePart")) then
                return
            end
            if state.busy and (os.clock() - (state.busyAt or 0)) < 5 then return end

            state.busy = true
            state.busyAt = os.clock()
            state.token = (state.token or 0) + 1
            local myToken = state.token

            suspendGuards()

            task.spawn(function()
                holdCamera(character)

                if not flingUp(character) then
                    hardKill(character)
                end

                local elapsed = 0
                while LP.Character == character and elapsed < FALLBACK do
                    elapsed = elapsed + task.wait()
                end
                if LP.Character == character then
                    local hum2 = character:FindFirstChildOfClass("Humanoid")
                    if hum2 and hum2.Health > 0 then
                        hardKill(character)
                    end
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
    local ROW_BG = Color3.fromRGB(10,10,10)
    local ROW_BORDER = Color3.fromRGB(50,50,50)
    local WHITE = Color3.fromRGB(255,255,255)
    local INP = Color3.fromRGB(15,15,15)
    local GUI_W, GUI_H = 330, 480

    local GUI_NAMES = {"Yout", "YoutMobilePanel", "TpBatButton", "InstaResetButton",
                       "YoutSpeedIndicator", "YoutBootErrors"}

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
    gui.Name = "Yout"
    gui.ResetOnSpawn = false
    gui.DisplayOrder = 10
    gui.IgnoreGuiInset = true
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) end end)
    local guiOk = pcall(function() gui.Parent = game:GetService("CoreGui") end)
    if not guiOk then gui.Parent = LP:WaitForChild("PlayerGui") end

    main = Instance.new("Frame", gui)
    main.Size = UDim2.new(0, GUI_W, 0, GUI_H)
    main.Position = UDim2.new(0, 20, 0, 2)
    main.BackgroundColor3 = Color3.fromRGB(0,0,0)
    main.BackgroundTransparency = 1
    main.BorderSizePixel = 0
    main.ClipsDescendants = true
    Instance.new("UICorner", main).CornerRadius = UDim.new(0, 18)

    local scriptHeader = Instance.new("Frame", main)
    scriptHeader.Name = "ScriptHeader"
    scriptHeader.Size = UDim2.new(1, -20, 0, 104)
    scriptHeader.Position = UDim2.new(0, 10, 0, 0)
    scriptHeader.BackgroundTransparency = 1
    scriptHeader.BorderSizePixel = 0
    scriptHeader.ZIndex = 8
    Instance.new("UICorner", scriptHeader).CornerRadius = UDim.new(0, 13)

    local scriptLogo = Instance.new("ImageLabel", scriptHeader)
    scriptLogo.Name = "ScriptLogo"
    scriptLogo.AnchorPoint = Vector2.new(0.5, 0.5)
    scriptLogo.Position = UDim2.new(0.5, 0, 0.5, 0)
    scriptLogo.Size = UDim2.new(1, 0, 1, 0)
    scriptLogo.BackgroundTransparency = 1
    scriptLogo.Image = "rbxassetid://107111331099398"
    scriptLogo.ScaleType = Enum.ScaleType.Crop
    scriptLogo.ZIndex = 9

    -- Logo visible actualizado a DRAKO HUB
    local scriptLogoCover = Instance.new("Frame", scriptHeader)
    scriptLogoCover.Name = "DrakoHubLogoCover"
    scriptLogoCover.Size = UDim2.fromScale(1, 1)
    scriptLogoCover.Position = UDim2.fromScale(0, 0)
    scriptLogoCover.BackgroundColor3 = Color3.fromRGB(8, 8, 12)
    scriptLogoCover.BackgroundTransparency = 0
    scriptLogoCover.BorderSizePixel = 0
    scriptLogoCover.ZIndex = 10
    Instance.new("UICorner", scriptLogoCover).CornerRadius = UDim.new(0, 13)

    local scriptLogoTitle = Instance.new("TextLabel", scriptLogoCover)
    scriptLogoTitle.Name = "DrakoHubTitle"
    scriptLogoTitle.Size = UDim2.fromScale(1, 1)
    scriptLogoTitle.BackgroundTransparency = 1
    scriptLogoTitle.Text = "DRAKO HUB"
    scriptLogoTitle.TextColor3 = Color3.fromRGB(245, 245, 248)
    scriptLogoTitle.Font = Enum.Font.GothamBlack
    scriptLogoTitle.TextScaled = true
    scriptLogoTitle.ZIndex = 11

    local bgImage = Instance.new("ImageLabel", main)
    bgImage.Name = "BackgroundImage"
    bgImage.Size = UDim2.new(1, -2, 1, -2)
    bgImage.Position = UDim2.new(0, 1, 0, 1)
    bgImage.BackgroundTransparency = 1
    bgImage.Image = "rbxassetid://" .. backgroundImages[backgroundIndex]
    bgImage.ImageTransparency = backgroundImageTransparency
    bgImage.ScaleType = Enum.ScaleType.Stretch
    bgImage.ZIndex = 0
    bgImage.ClipsDescendants = true
    local bgCorner = Instance.new("UICorner", bgImage)
    bgCorner.CornerRadius = UDim.new(0, 18)
    local bgStroke = Instance.new("UIStroke", bgImage)
    bgStroke.Thickness = 1
    bgStroke.Transparency = 0.55
    bgStroke.Color = Color3.fromRGB(70,70,75)

    mainUIScale = Instance.new("UIScale", main)
    mainUIScale.Scale = uiScaleValue / 100

    local closeBtn = Instance.new("TextButton", main)
    closeBtn.Size = UDim2.new(0, 32, 0, 32)
    closeBtn.Position = UDim2.new(1, -42, 0, 8)
    closeBtn.BackgroundColor3 = Color3.fromRGB(30,30,35)
    closeBtn.BackgroundTransparency = 1
    closeBtn.BorderSizePixel = 0
    closeBtn.Text = "-"
    closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 30
    closeBtn.AutoButtonColor = false
    closeBtn.ZIndex = 200

    closeBtn.MouseEnter:Connect(function()
        TS:Create(closeBtn, TweenInfo.new(0.12), {TextColor3 = getThemeColor()}):Play()
    end)
    closeBtn.MouseLeave:Connect(function()
        TS:Create(closeBtn, TweenInfo.new(0.12), {TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
    end)

    miniBtn = Instance.new("ImageButton", gui)
miniBtn.Name = "MinimizedFrame"
miniBtn.Size = UDim2.new(0, 160, 0, 40)
miniBtn.Position = UDim2.new(0, 18, 0, 60)
miniBtn.BackgroundColor3 = Color3.fromRGB(12, 12, 16)
miniBtn.BackgroundTransparency = 0.02
miniBtn.BorderSizePixel = 0
miniBtn.Image = "rbxassetid://117298194645681"
miniBtn.ScaleType = Enum.ScaleType.Fit
miniBtn.AutoButtonColor = false
miniBtn.ZIndex = 20
miniBtn.Visible = false

Instance.new("UICorner", miniBtn).CornerRadius = UDim.new(0, 16)

    local _mainAnimating = false
    local mainOriginalPos = main.Position
    _G.__YoutMainOriginalPos = mainOriginalPos
    main:GetPropertyChangedSignal("Position"):Connect(function()
        if not _mainAnimating then
            mainOriginalPos = main.Position
            _G.__YoutMainOriginalPos = mainOriginalPos
        end
    end)

    local animScale = Instance.new("UIScale", main)
    animScale.Scale = 1
    local _openTween, _closeTween = nil, nil

    showGui = function()
        if not main then return end
        if _openTween then _openTween:Cancel() end
        if _closeTween then _closeTween:Cancel() end
        _mainAnimating = true
        main.Visible = true
        miniBtn.Visible = false
        main.Position = UDim2.new(mainOriginalPos.X.Scale, mainOriginalPos.X.Offset - 60, mainOriginalPos.Y.Scale, mainOriginalPos.Y.Offset)
        animScale.Scale = 0.5
        local info = TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        _openTween = TS:Create(main, info, {Position = mainOriginalPos})
        TS:Create(animScale, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
        _openTween:Play()
        _openTween.Completed:Connect(function()
            _openTween = nil
            _mainAnimating = false
        end)
    end

    hideGui = function()
        if not main or not main.Visible then return end
        if _openTween then _openTween:Cancel() end
        if _closeTween then _closeTween:Cancel() end
        _mainAnimating = true
        local targetPos = UDim2.new(mainOriginalPos.X.Scale, mainOriginalPos.X.Offset - 60, mainOriginalPos.Y.Scale, mainOriginalPos.Y.Offset)
        local info = TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        _closeTween = TS:Create(main, info, {Position = targetPos})
        TS:Create(animScale, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Scale = 0.5}):Play()
        _closeTween:Play()
        _closeTween.Completed:Connect(function()
            main.Visible = false
            miniBtn.Visible = true
            _closeTween = nil
            _mainAnimating = false
        end)
    end

    closeBtn.MouseButton1Click:Connect(hideGui)
    miniBtn.MouseButton1Click:Connect(showGui)

    local tabBar = Instance.new("Frame", main)
    tabBar.Size = UDim2.new(1, -8, 0, 40)
    tabBar.Position = UDim2.new(0, 4, 0, 108)
    tabBar.BackgroundTransparency = 1
    tabBar.ZIndex = 10

    local tabLayout = Instance.new("UIListLayout", tabBar)
    tabLayout.FillDirection = Enum.FillDirection.Horizontal
    tabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    tabLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    tabLayout.Padding = UDim.new(0, 3)

    local tabContent = Instance.new("Frame", main)
    tabContent.Size = UDim2.new(1, 0, 1, -158)
    tabContent.Position = UDim2.new(0, 0, 0, 154)
    tabContent.BackgroundTransparency = 1
    tabContent.ClipsDescendants = true
    tabContent.ZIndex = 5

    local tabFade = Instance.new("Frame", tabContent)
    tabFade.Name = "TabTransitionFade"
    tabFade.Size = UDim2.fromScale(1, 1)
    tabFade.Position = UDim2.fromScale(0, 0)
    tabFade.BackgroundColor3 = Color3.fromRGB(5, 5, 8)
    tabFade.BackgroundTransparency = 1
    tabFade.BorderSizePixel = 0
    tabFade.ZIndex = 30
    tabFade.Visible = false

    local tabIndicator = Instance.new("Frame", main)
    tabIndicator.Name = "SlidingIndicator"
    tabIndicator.AnchorPoint = Vector2.new(0.5, 1)
    tabIndicator.Size = UDim2.new(0, 38, 0, 3)
    tabIndicator.Position = UDim2.new(0.5, 0, 1, -1)
    tabIndicator.BackgroundColor3 = getThemeColor()
    tabIndicator.BorderSizePixel = 0
    tabIndicator.ZIndex = 20
    Instance.new("UICorner", tabIndicator).CornerRadius = UDim.new(1, 0)
    local tabIndicatorGrad = Instance.new("UIGradient", tabIndicator)
    tabIndicatorGrad.Color = youtGradient(getThemeColor())

    local function moveTabIndicator(targetBtn, instant)
        if not targetBtn or not tabIndicator then return end
        task.defer(function()
            local x = (targetBtn.AbsolutePosition.X - main.AbsolutePosition.X) + (targetBtn.AbsoluteSize.X * 0.5)
            if instant then
                tabIndicator.Position = UDim2.new(0, x, 0, 144)
            else
                TS:Create(tabIndicator, TweenInfo.new(0.32, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2.new(0, x, 0, 144)}):Play()
            end
        end)
    end

    local tabs = {"Movement", "Combat", "Mechanics", "Visual", "Settings"}
    tabButtons = {}
    local contentPages = {}

    for i, name in ipairs(tabs) do
        local btn = Instance.new("TextButton", tabBar)
        btn.Size = UDim2.new(0, 62, 1, -6)
        btn.BackgroundColor3 = Color3.fromRGB(26, 26, 34)
        btn.BackgroundTransparency = 1
        btn.BorderSizePixel = 0
        btn.Text = name
        btn.TextColor3 = Color3.fromRGB(150, 150, 165)
        btn.Font = Enum.Font.GothamBlack
        btn.TextSize = 14
        btn.AutoButtonColor = false
        btn.ZIndex = 11
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)

        local tabBgGrad = Instance.new("UIGradient", btn)
        tabBgGrad.Name = "TabBgGrad"
        tabBgGrad.Color = youtGradient(getThemeColor())
        tabBgGrad.Rotation = 0

        local tabStroke = Instance.new("UIStroke", btn)
        tabStroke.Name = "TabStroke"
        tabStroke.Color = getThemeColor()
        tabStroke.Thickness = 1.5
        tabStroke.Transparency = 1

        local underline = Instance.new("Frame", btn)
        underline.Name = "Underline"
        underline.Size = UDim2.new(0, 34, 0, 3)
        underline.Position = UDim2.new(0.5, 0, 1, -3)
        underline.AnchorPoint = Vector2.new(0.5, 0)
        underline.BackgroundColor3 = getThemeColor()
        underline.BorderSizePixel = 0
        underline.Visible = false
        underline.ZIndex = 12
        Instance.new("UICorner", underline).CornerRadius = UDim.new(1, 0)

        local page = Instance.new("ScrollingFrame", tabContent)
        page.Size = UDim2.new(1, 0, 1, 0)
        page.Position = UDim2.new(0, 0, 0, 0)
        page.BackgroundTransparency = 1
        page.BorderSizePixel = 0
        page.ClipsDescendants = true
        page.ScrollBarThickness = 2
        page.ScrollBarImageColor3 = getThemeColor()
        page.ScrollBarImageTransparency = 0.3
        page.CanvasSize = UDim2.new(0, 0, 0, 0)
        page.AutomaticCanvasSize = Enum.AutomaticSize.Y
        page.ScrollingDirection = Enum.ScrollingDirection.Y
        page.ZIndex = 6
        page.Visible = (i == 1)

        local layout = Instance.new("UIListLayout", page)
        layout.SortOrder = Enum.SortOrder.LayoutOrder
        layout.Padding = UDim.new(0, 6)
        layout.HorizontalAlignment = Enum.HorizontalAlignment.Center

        local padding = Instance.new("UIPadding", page)
        padding.PaddingLeft = UDim.new(0, 8)
        padding.PaddingRight = UDim.new(0, 8)
        padding.PaddingTop = UDim.new(0, 6)
        padding.PaddingBottom = UDim.new(0, 20)

        contentPages[name] = page

        btn.MouseButton1Click:Connect(function()
            local previousPage = nil
            for _, pg2 in pairs(contentPages) do
                if pg2.Visible then previousPage = pg2 end
            end
            if previousPage == page then return end

            tabFade.Visible = true
            tabFade.BackgroundTransparency = 1
            TS:Create(tabFade, TweenInfo.new(0.10, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 0.28}):Play()

            for _, pg2 in pairs(contentPages) do pg2.Visible = false end
            page.Visible = true
            page.Position = UDim2.new(0, 24, 0, 8)
            page.CanvasPosition = Vector2.new(0, 0)
            TS:Create(page, TweenInfo.new(0.32, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2.new(0, 0, 0, 0)}):Play()

            for _, b in ipairs(tabButtons) do
                local ul = b:FindFirstChild("Underline")
                if ul then
                    ul.Visible = false
                    ul.Size = UDim2.new(0, 8, 0, 3)
                end
                local bs = b:FindFirstChild("TabStroke")
                TS:Create(b, TweenInfo.new(0.2, Enum.EasingStyle.Quint), {
                    BackgroundTransparency = 1,
                    BackgroundColor3 = Color3.fromRGB(26, 26, 34),
                    TextColor3 = Color3.fromRGB(150, 150, 165)
                }):Play()
                if bs then TS:Create(bs, TweenInfo.new(0.2), {Transparency = 1}):Play() end
            end
            local ul = btn:FindFirstChild("Underline")
            if ul then
                ul.Visible = false
                TS:Create(ul, TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2.new(0, 38, 0, 3)}):Play()
            end
            local bs = btn:FindFirstChild("TabStroke")
            TS:Create(btn, TweenInfo.new(0.22, Enum.EasingStyle.Quint), {
                BackgroundTransparency = 0.15,
                BackgroundColor3 = getThemeColor(),
                TextColor3 = Color3.fromRGB(245, 245, 255)
            }):Play()
            if bs then TS:Create(bs, TweenInfo.new(0.22), {Transparency = 0.3}):Play() end

            local grad = btn:FindFirstChild("TabBgGrad")
            if grad then
                grad.Offset = Vector2.new(-0.5, 0)
                TS:Create(grad, TweenInfo.new(0.65, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Offset = Vector2.new(0.5, 0)}):Play()
            end
            moveTabIndicator(btn, false)
            task.delay(0.10, function()
                if tabFade and tabFade.Parent then
                    TS:Create(tabFade, TweenInfo.new(0.26, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundTransparency = 1}):Play()
                    task.delay(0.28, function() if tabFade and tabFade.Parent then tabFade.Visible = false end end)
                end
            end)
        end)

        btn.MouseEnter:Connect(function()
            if btn:FindFirstChild("Underline") and btn.Underline.Visible then return end
            local grad = btn:FindFirstChild("TabBgGrad")
            if grad then TS:Create(grad, TweenInfo.new(0.35, Enum.EasingStyle.Quint), {Offset = Vector2.new(0.25, 0)}):Play() end
            TS:Create(btn, TweenInfo.new(0.15), {
                BackgroundTransparency = 0.55,
                TextColor3 = Color3.fromRGB(215, 215, 230)
            }):Play()
        end)
        btn.MouseLeave:Connect(function()
            if btn:FindFirstChild("Underline") and btn.Underline.Visible then return end
            local grad = btn:FindFirstChild("TabBgGrad")
            if grad then TS:Create(grad, TweenInfo.new(0.35, Enum.EasingStyle.Quint), {Offset = Vector2.new(0, 0)}):Play() end
            TS:Create(btn, TweenInfo.new(0.15), {
                BackgroundTransparency = 1,
                TextColor3 = Color3.fromRGB(150, 150, 165)
            }):Play()
        end)

        table.insert(tabButtons, btn)
    end

    if tabButtons[1] then
        local ul = tabButtons[1]:FindFirstChild("Underline")
        if ul then
            ul.Visible = false
            ul.Size = UDim2.new(0, 38, 0, 3)
        end
        tabButtons[1].BackgroundColor3 = getThemeColor()
        tabButtons[1].BackgroundTransparency = 0.15
        tabButtons[1].TextColor3 = Color3.fromRGB(245, 245, 255)
        moveTabIndicator(tabButtons[1], true)
        local bs = tabButtons[1]:FindFirstChild("TabStroke")
        if bs then bs.Transparency = 0.3 end
    end

    local pageCounters = {}

    local function getNextOrder(page)
        if not pageCounters[page] then pageCounters[page] = 0 end
        pageCounters[page] = pageCounters[page] + 1
        return pageCounters[page]
    end

    local function mkSect(page, txt)
        local f = Instance.new("Frame", page)
        f.Size = UDim2.new(1, 0, 0, 30)
        f.BackgroundTransparency = 1
        f.BorderSizePixel = 0
        f.LayoutOrder = getNextOrder(page)
        f.ZIndex = 7

        local accent = Instance.new("Frame", f)
        accent.Name = "SectAccent"
        accent.Size = UDim2.new(0, 3, 0, 15)
        accent.Position = UDim2.new(0, 5, 0.5, -7)
        accent.AnchorPoint = Vector2.new(0, 0.5)
        accent.BackgroundColor3 = getThemeColor()
        accent.BorderSizePixel = 0
        accent.ZIndex = 8
        Instance.new("UICorner", accent).CornerRadius = UDim.new(1, 0)
        local accentGrad = Instance.new("UIGradient", accent)
        accentGrad.Color = youtGradient(getThemeColor())
        accentGrad.Rotation = 90

        local l = Instance.new("TextLabel", f)
        l.Size = UDim2.new(0.5, -24, 1, 0)
        l.Position = UDim2.new(0, 14, 0, 0)
        l.BackgroundTransparency = 1
        l.Text = txt:upper()
        l.TextColor3 = Color3.fromRGB(235, 235, 245)
        l.Font = Enum.Font.GothamBlack
        l.TextSize = 11
        l.TextXAlignment = Enum.TextXAlignment.Left
        l.TextStrokeColor3 = Color3.fromRGB(0,0,0)
        l.TextStrokeTransparency = 0.55
        l.ZIndex = 8

        local line = Instance.new("Frame", f)
        line.Name = "SectLine"
        line.Size = UDim2.new(0, 110, 0, 1)
        line.Position = UDim2.new(1, -6, 0.5, 0)
        line.AnchorPoint = Vector2.new(1, 0.5)
        line.BackgroundColor3 = getThemeColor()
        line.BorderSizePixel = 0
        line.ZIndex = 8
        local lineGrad = Instance.new("UIGradient", line)
        lineGrad.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0.00, 0.45),
            NumberSequenceKeypoint.new(1.00, 1.00),
        })

        return f
    end

    local function mkRow(page, h)
        local f = Instance.new("Frame", page)
        f.Size = UDim2.new(1, -4, 0, h or 42)
        f.BackgroundColor3 = ROW_BG
        f.BackgroundTransparency = 0.7
        f.BorderSizePixel = 0
        f.LayoutOrder = getNextOrder(page)
        f.ZIndex = 7
        Instance.new("UICorner", f).CornerRadius = UDim.new(0, 11)

        local rowGrad = Instance.new("UIGradient", f)
        rowGrad.Name = "RowGrad"
        rowGrad.Rotation = 90
        rowGrad.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0.00, 0.00),
            NumberSequenceKeypoint.new(1.00, 0.30),
        })

        local rowStroke = Instance.new("UIStroke", f)
        rowStroke.Color = ROW_BORDER
        rowStroke.Thickness = 1
        rowStroke.Transparency = 0.55

        f.MouseEnter:Connect(function()
            TS:Create(f, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(22,22,26)}):Play()
            TS:Create(rowStroke, TweenInfo.new(0.15), {Color = getThemeColor(), Transparency = 0.35}):Play()
        end)
        f.MouseLeave:Connect(function()
            TS:Create(f, TweenInfo.new(0.15), {BackgroundColor3 = ROW_BG}):Play()
            TS:Create(rowStroke, TweenInfo.new(0.15), {Color = ROW_BORDER, Transparency = 0.55}):Play()
        end)
        return f
    end

    local function mkLabel(row, txt)
        local l = Instance.new("TextLabel", row)
        l.Size = UDim2.new(0.55, 0, 1, 0)
        l.Position = UDim2.new(0, 12, 0, 0)
        l.BackgroundTransparency = 1
        l.Text = txt
        l.TextColor3 = Color3.fromRGB(240, 240, 250)
        l.Font = Enum.Font.GothamBold
        l.TextSize = 14
        l.TextXAlignment = Enum.TextXAlignment.Left
        l.TextTruncate = Enum.TextTruncate.AtEnd
        l.TextStrokeColor3 = Color3.fromRGB(0,0,0)
        l.TextStrokeTransparency = 0.5
        l.ZIndex = 8
        return l
    end

    local function mkPill(row, offset)
        local pill = Instance.new("Frame", row)
        pill.Name = "Track"
        pill.Size = UDim2.new(0, 20, 0, 20)
        -- Align all activation toggles to the right edge of the row (a bit further left than before)
        pill.AnchorPoint = Vector2.new(1, 0.5)
        pill.Position = UDim2.new(1, -18, 0.5, 0)
        pill.BackgroundTransparency = 1
        pill.BorderSizePixel = 0
        pill.ZIndex = 8

        local dot = Instance.new("Frame", pill)
        dot.Name = "Knob"
        dot.Size = UDim2.new(1, 0, 1, 0)
        dot.AnchorPoint = Vector2.new(0.5, 0.5)
        dot.Position = UDim2.new(0.5, 0, 0.5, 0)
        dot.BackgroundColor3 = Color3.fromRGB(100, 100, 120)
        dot.BorderSizePixel = 0
        dot.ZIndex = 9
        Instance.new("UICorner", dot).CornerRadius = UDim.new(0, 10)

        local dotStroke = Instance.new("UIStroke", dot)
        dotStroke.Color = Color3.fromRGB(120, 120, 140)
        dotStroke.Thickness = 1
        dotStroke.Transparency = 0.5
        dotStroke.Name = "KnobStroke"

        local shine = Instance.new("Frame", dot)
        shine.Name = "Shine"
        shine.Size = UDim2.new(1, -6, 0, 6)
        shine.Position = UDim2.new(0, 3, 0, 3)
        shine.BackgroundColor3 = WHITE
        shine.BackgroundTransparency = 0.65
        shine.BorderSizePixel = 0
        shine.ZIndex = 10
        Instance.new("UICorner", shine).CornerRadius = UDim.new(0, 3)

        return pill, dot
    end

    local function animPill(pill, dot, on)
        local dotStroke = dot:FindFirstChild("KnobStroke")
        local fadeInfo = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        
        TS:Create(dot, fadeInfo, {
            BackgroundColor3 = on and getThemeColor() or Color3.fromRGB(100, 100, 120),
            BackgroundTransparency = on and 0 or 0.1,
        }):Play()
        
        if dotStroke then
            TS:Create(dotStroke, fadeInfo, {
                Color = on and getThemeColor() or Color3.fromRGB(120, 120, 140),
                Transparency = on and 0.2 or 0.5,
            }):Play()
        end
    end

        -- ============================================================
    -- MKTOGGLE MONOCROMÁTICO A++ (sin icono, sin cuadro de brillo)
    -- ============================================================
    local function mkToggle(page, txt, cb)
        local row = mkRow(page, 42)

        -- Label de la izquierda
        local lbl = mkLabel(row, txt)
        lbl.Size = UDim2.new(0.62, 0, 1, 0)

        -- ============================================
        -- TRACK (píldora deslizante)
        -- ============================================
        local track = Instance.new("Frame", row)
        track.Name = "Track"
        track.Size = UDim2.new(0, 50, 0, 26)
        track.AnchorPoint = Vector2.new(1, 0.5)
        track.Position = UDim2.new(1, -14, 0.5, 0)
        track.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
        track.BackgroundTransparency = 0
        track.BorderSizePixel = 0
        track.ZIndex = 8
        track.ClipsDescendants = false
        Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

        local trackGrad = Instance.new("UIGradient", track)
        trackGrad.Name = "TrackGrad"
        trackGrad.Rotation = 90
        trackGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(48, 48, 48)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(18, 18, 18)),
        })

        local trackStroke = Instance.new("UIStroke", track)
        trackStroke.Color = Color3.fromRGB(75, 75, 75)
        trackStroke.Thickness = 1.2
        trackStroke.Transparency = 0.35
        trackStroke.Name = "TrackStroke"

        -- Línea interna oscura (abajo)
        local innerShadow = Instance.new("Frame", track)
        innerShadow.Name = "InnerShadow"
        innerShadow.Size = UDim2.new(1, -8, 0, 1)
        innerShadow.Position = UDim2.new(0, 4, 1, -2)
        innerShadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        innerShadow.BackgroundTransparency = 0.5
        innerShadow.BorderSizePixel = 0
        innerShadow.ZIndex = 9
        Instance.new("UICorner", innerShadow).CornerRadius = UDim.new(1, 0)

        -- Línea de vidrio blanca (arriba)
        local glassLine = Instance.new("Frame", track)
        glassLine.Name = "GlassLine"
        glassLine.Size = UDim2.new(1, -8, 0, 1)
        glassLine.Position = UDim2.new(0, 4, 0, 2)
        glassLine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        glassLine.BackgroundTransparency = 0.7
        glassLine.BorderSizePixel = 0
        glassLine.ZIndex = 9
        Instance.new("UICorner", glassLine).CornerRadius = UDim.new(1, 0)

        -- ============================================
        -- GLOW (halo blanco pulsante cuando ON)
        -- ============================================
        local glow = Instance.new("ImageLabel", track)
        glow.Name = "Glow"
        glow.AnchorPoint = Vector2.new(0.5, 0.5)
        glow.Position = UDim2.new(0.5, 0, 0.5, 0)
        glow.Size = UDim2.new(1, 26, 1, 26)
        glow.BackgroundTransparency = 1
        glow.Image = "rbxassetid://5028857084"
        glow.ImageColor3 = Color3.fromRGB(255, 255, 255)
        glow.ImageTransparency = 1
        glow.ZIndex = 6
        glow.ScaleType = Enum.ScaleType.Slice
        glow.SliceCenter = Rect.new(24, 24, 276, 276)

        -- ============================================
        -- KNOB (con sombra multicapa, sin brillo cuadrado)
        -- ============================================
        -- Sombra grande (capa exterior)
        local shadow2 = Instance.new("ImageLabel", track)
        shadow2.Name = "KnobShadow2"
        shadow2.AnchorPoint = Vector2.new(0, 0.5)
        shadow2.Size = UDim2.new(0, 30, 0, 30)
        shadow2.Position = UDim2.new(0, -2, 0.5, 4)
        shadow2.BackgroundTransparency = 1
        shadow2.Image = "rbxassetid://5028857084"
        shadow2.ImageColor3 = Color3.fromRGB(0, 0, 0)
        shadow2.ImageTransparency = 0.75
        shadow2.ZIndex = 9
        shadow2.ScaleType = Enum.ScaleType.Slice
        shadow2.SliceCenter = Rect.new(24, 24, 276, 276)

        -- Sombra media (capa media)
        local shadow1 = Instance.new("ImageLabel", track)
        shadow1.Name = "KnobShadow1"
        shadow1.AnchorPoint = Vector2.new(0, 0.5)
        shadow1.Size = UDim2.new(0, 26, 0, 26)
        shadow1.Position = UDim2.new(0, -1, 0.5, 2)
        shadow1.BackgroundTransparency = 1
        shadow1.Image = "rbxassetid://5028857084"
        shadow1.ImageColor3 = Color3.fromRGB(0, 0, 0)
        shadow1.ImageTransparency = 0.5
        shadow1.ZIndex = 10
        shadow1.ScaleType = Enum.ScaleType.Slice
        shadow1.SliceCenter = Rect.new(24, 24, 276, 276)

        -- Knob principal
        local knob = Instance.new("Frame", track)
        knob.Name = "Knob"
        knob.AnchorPoint = Vector2.new(0, 0.5)
        knob.Size = UDim2.new(0, 20, 0, 20)
        knob.Position = UDim2.new(0, 3, 0.5, 0)
        knob.BackgroundColor3 = Color3.fromRGB(220, 220, 220)
        knob.BorderSizePixel = 0
        knob.ZIndex = 12
        Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

        -- Gradiente esférico del knob
        local knobGrad = Instance.new("UIGradient", knob)
        knobGrad.Name = "KnobGrad"
        knobGrad.Rotation = 90
        knobGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(210, 210, 210)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 150, 150)),
        })

        local knobStroke = Instance.new("UIStroke", knob)
        knobStroke.Color = Color3.fromRGB(255, 255, 255)
        knobStroke.Thickness = 1
        knobStroke.Transparency = 0.4
        knobStroke.Name = "KnobStroke"

        -- ============================================
        -- RIPPLE + FLASH
        -- ============================================
        local ripple = Instance.new("Frame", track)
        ripple.Name = "Ripple"
        ripple.AnchorPoint = Vector2.new(0.5, 0.5)
        ripple.Position = UDim2.new(0.5, 0, 0.5, 0)
        ripple.Size = UDim2.new(0, 0, 0, 0)
        ripple.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        ripple.BackgroundTransparency = 1
        ripple.BorderSizePixel = 0
        ripple.ZIndex = 7
        Instance.new("UICorner", ripple).CornerRadius = UDim.new(1, 0)

        local flash = Instance.new("Frame", track)
        flash.Name = "Flash"
        flash.Size = UDim2.new(1, 0, 1, 0)
        flash.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        flash.BackgroundTransparency = 1
        flash.BorderSizePixel = 0
        flash.ZIndex = 16
        Instance.new("UICorner", flash).CornerRadius = UDim.new(1, 0)

        -- Botón invisible
        local clickBtn = Instance.new("TextButton", track)
        clickBtn.Size = UDim2.new(1, 0, 1, 0)
        clickBtn.BackgroundTransparency = 1
        clickBtn.Text = ""
        clickBtn.AutoButtonColor = false
        clickBtn.ZIndex = 17

        -- ============================================
        -- LÓGICA
        -- ============================================
        local on = false
        local glowConn = nil

        local function startGlow()
            if glowConn then glowConn:Disconnect() end
            local t = 0
            glowConn = RunService.RenderStepped:Connect(function(dt)
                if not on or not glow.Parent then return end
                t = t + dt
                local pulse = (math.sin(t * 2.2) + 1) * 0.5
                glow.ImageTransparency = 0.78 - pulse * 0.22
            end)
        end

        local function stopGlow()
            if glowConn then glowConn:Disconnect(); glowConn = nil end
            TS:Create(glow, TweenInfo.new(0.2), {ImageTransparency = 1}):Play()
        end

        local function setVisual(state, animate)
            on = state
            local info = animate and TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                         or TweenInfo.new(0)

            -- Posiciones del knob y sombras
            local knobX = state and UDim2.new(1, -23, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
            local sh1X  = state and UDim2.new(1, -24, 0.5, 2) or UDim2.new(0, -1, 0.5, 2)
            local sh2X  = state and UDim2.new(1, -25, 0.5, 4) or UDim2.new(0, -2, 0.5, 4)

            TS:Create(knob, info, {Position = knobX}):Play()
            TS:Create(shadow1, info, {Position = sh1X}):Play()
            TS:Create(shadow2, info, {Position = sh2X}):Play()

            -- Track naranja: ON fuerte, OFF oscuro con borde naranja.
            TS:Create(track, info, {
                BackgroundColor3 = state and NORTH_ORANGE or Color3.fromRGB(35, 35, 35),
            }):Play()

            -- Gradiente naranja cuando está activado; oscuro cuando está desactivado.
            if state then
                trackGrad.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, NORTH_ORANGE_LIGHT),
                    ColorSequenceKeypoint.new(0.5, NORTH_ORANGE),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(220, 105, 0)),
                })
            else
                trackGrad.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(62, 62, 62)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(24, 24, 24)),
                })
            end

            -- Borde naranja en ambos estados.
            TS:Create(trackStroke, info, {
                Color = NORTH_ORANGE,
                Transparency = state and 0.05 or 0.2,
            }):Play()

            -- Knob naranja al activar; claro al desactivar.
            TS:Create(knob, info, {
                BackgroundColor3 = state and Color3.fromRGB(255, 205, 120) or Color3.fromRGB(220, 220, 220),
            }):Play()

            if state then
                knobGrad.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 235, 190)),
                    ColorSequenceKeypoint.new(0.5, NORTH_ORANGE_LIGHT),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(210, 105, 0)),
                })
                knobStroke.Color = NORTH_ORANGE
                knobStroke.Transparency = 0.1
            else
                knobGrad.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(210, 210, 210)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 150, 150)),
                })
                knobStroke.Color = NORTH_ORANGE
                knobStroke.Transparency = 0.25
            end

            -- Sombra más intensa cuando ON
            TS:Create(shadow1, info, {
                ImageTransparency = state and 0.35 or 0.5,
            }):Play()
            TS:Create(shadow2, info, {
                ImageTransparency = state and 0.6 or 0.75,
            }):Play()

            -- Glow
            if state then
                glow.ImageTransparency = 0.85
                startGlow()
            else
                stopGlow()
            end

            -- Flash al activar
            if animate and state then
                flash.BackgroundTransparency = 0.85
                TS:Create(flash, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    BackgroundTransparency = 1,
                }):Play()
            end

            -- Pop del knob
            if animate then
                task.spawn(function()
                    TS:Create(knob, TweenInfo.new(0.12, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                        Size = UDim2.new(0, 24, 0, 24),
                    }):Play()
                    task.wait(0.12)
                    TS:Create(knob, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Size = UDim2.new(0, 20, 0, 20),
                    }):Play()
                end)
            end
        end

        -- Hover
        track.MouseEnter:Connect(function()
            TS:Create(trackStroke, TweenInfo.new(0.15), {
                Transparency = on and 0.02 or 0.08,
                Color = NORTH_ORANGE,
            }):Play()
            TS:Create(knob, TweenInfo.new(0.15), {
                Size = UDim2.new(0, 22, 0, 22),
            }):Play()
        end)
        track.MouseLeave:Connect(function()
            TS:Create(trackStroke, TweenInfo.new(0.15), {
                Transparency = on and 0.05 or 0.2,
                Color = NORTH_ORANGE,
            }):Play()
            TS:Create(knob, TweenInfo.new(0.15), {
                Size = UDim2.new(0, 20, 0, 20),
            }):Play()
        end)

        -- Presión (el track se achica)
        clickBtn.MouseButton1Down:Connect(function()
            TS:Create(track, TweenInfo.new(0.08), {
                Size = UDim2.new(0, 48, 0, 25),
            }):Play()
        end)
        clickBtn.MouseButton1Up:Connect(function()
            TS:Create(track, TweenInfo.new(0.14, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Size = UDim2.new(0, 50, 0, 26),
            }):Play()
        end)

        -- Click
        clickBtn.MouseButton1Click:Connect(function()
            -- Ripple
            ripple.Size = UDim2.new(0, 0, 0, 0)
            ripple.BackgroundTransparency = 0.35
            TS:Create(ripple, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.new(0, 70, 0, 70),
                BackgroundTransparency = 1,
            }):Play()

            local newState = not on
            setVisual(newState, true)
            pcall(cb, newState)
            task.defer(function() pcall(saveAllSettings, true) end)
        end)

        -- API compatible con el resto de Yout
        local sv = function(state)
            setVisual(state, true)
        end

        return sv
    end

    local function mkSelector(parent, default, options, cb)
        local container = Instance.new("Frame", parent)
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
        leftBtn.Font = Enum.Font.GothamBold
        leftBtn.TextSize = 13
        leftBtn.AutoButtonColor = false
        leftBtn.ZIndex = 9
        Instance.new("UICorner", leftBtn).CornerRadius = UDim.new(0, 6)
        local label = Instance.new("TextLabel", container)
        label.Size = UDim2.new(0, 80, 0, 26)
        label.Position = UDim2.new(0.5, -40, 0.5, -13)
        label.BackgroundTransparency = 1
        label.Text = default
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
        local function updateLabel(newText) label.Text = newText end
        leftBtn.MouseButton1Click:Connect(function()
            if cb then cb(-1, updateLabel); task.defer(function() pcall(saveAllSettings) end) end
        end)
        rightBtn.MouseButton1Click:Connect(function()
            if cb then cb(1, updateLabel); task.defer(function() pcall(saveAllSettings) end) end
        end)
        return label
    end

    local function mkBox(parent, default, w, xOff, cb)
        local tb = Instance.new("TextBox", parent)
        local bw = w or 50
        local xo = math.max(xOff or 56, bw + 12)
        tb.Size = UDim2.new(0, bw, 0, 24)
        tb.Position = UDim2.new(1, -xo, 0.5, -12)
        tb.BackgroundColor3 = INP
        tb.BackgroundTransparency = 0.7
        tb.BorderSizePixel = 0
        tb.Text = tostring(default)
        tb.TextColor3 = WHITE
        tb.Font = Enum.Font.GothamBold
        tb.TextSize = 11
        tb.ClearTextOnFocus = false
        tb.ZIndex = 8
        Instance.new("UICorner", tb).CornerRadius = UDim.new(0, 6)
        local bs = Instance.new("UIStroke", tb)
        bs.Color = ROW_BORDER
        bs.Thickness = 1.2
        bs.Transparency = 0.25
        tb.Focused:Connect(function() TS:Create(bs, TweenInfo.new(0.12), {Color = getThemeColor(), Transparency = 0}):Play() end)
        tb.FocusLost:Connect(function()
            TS:Create(bs, TweenInfo.new(0.12), {Color = ROW_BORDER, Transparency = 0.25}):Play()
            if cb then
                local n = tonumber(tb.Text)
                if n then cb(n) else tb.Text = tostring(default) end
                task.defer(function() saveAllSettings() end)
            end
        end)
        return tb
    end

        local function mkKeyButton(parent, kbEntry)
        local btn = Instance.new("TextButton", parent)
        btn.Size = UDim2.new(0, 80, 0, 24)
        btn.Position = UDim2.new(1, -88, 0.5, -12)
        btn.BackgroundColor3 = INP
        btn.BackgroundTransparency = 0.5
        btn.BorderSizePixel = 0
        local function getLabel() return (kbEntry.gp and kbEntry.gp.Name) or (kbEntry.kb and kbEntry.kb.Name) or "None" end
        btn.Text = getLabel()
        btn.TextColor3 = WHITE
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 9
        btn.ZIndex = 8
        btn.AutoButtonColor = false
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
        local bs = Instance.new("UIStroke", btn)
        bs.Color = ROW_BORDER
        bs.Thickness = 1
        local li = false; local lc; local pv = btn.Text; local listenStart = 0
        btn.Activated:Connect(function()
            if li then li = false; _anyKeyListening = false; if lc then lc:Disconnect(); lc = nil end; btn.Text = pv; btn.TextColor3 = WHITE; return end
            pv = btn.Text; li = true; _anyKeyListening = true; listenStart = _tick(); btn.Text = "..."; btn.TextColor3 = WHITE
            lc = UIS.InputBegan:Connect(function(inp)
                if not li then return end
                if inp.KeyCode == Enum.KeyCode.Escape then li = false; _anyKeyListening = false; if lc then lc:Disconnect(); lc = nil end; btn.Text = pv; btn.TextColor3 = WHITE; return end
                local isGp = isGamepadInput(inp)
                if isGp and _tick()-listenStart < 0.15 then return end
                if not isBindableInput(inp) then return end
                btn.Text = inp.KeyCode.Name; pv = inp.KeyCode.Name; btn.TextColor3 = WHITE
                li = false; _anyKeyListening = false; if lc then lc:Disconnect(); lc = nil end
                if isGp then kbEntry.gp = inp.KeyCode; kbEntry.kb = nil else kbEntry.kb = inp.KeyCode; kbEntry.gp = nil end
                task.defer(function() saveAllSettings() end)
            end)
        end)
        table.insert(keyButtonRefs, {btn = btn, entry = kbEntry})
        return btn
    end

    -- ============================================================
    -- BOTÓN DE ACCIÓN MONOCROMÁTICO A++
    -- variant: "primary" | "danger" | "normal"
    -- ============================================================
    local function mkActionButton(parent, text, icon, variant, cb)
        variant = variant or "normal"

        local btn = Instance.new("TextButton", parent)
        btn.Size = UDim2.new(1, -12, 0.8, 0)
        btn.Position = UDim2.new(0, 6, 0.1, 0)
        btn.BackgroundColor3 = Color3.fromRGB(240, 240, 240)
        btn.BackgroundTransparency = 0
        btn.BorderSizePixel = 0
        btn.Text = ""
        btn.AutoButtonColor = false
        btn.ZIndex = 8
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)

        local btnGrad = Instance.new("UIGradient", btn)
        btnGrad.Name = "BtnGrad"
        btnGrad.Rotation = 90
        btnGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(252, 252, 253)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(235, 235, 238)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(205, 205, 210)),
        })

        local stroke = Instance.new("UIStroke", btn)
        stroke.Name = "BtnStroke"
        if variant == "danger" then
            stroke.Color = Color3.fromRGB(180, 60, 70)
        else
            stroke.Color = Color3.fromRGB(140, 140, 150)
        end
        stroke.Thickness = 1.2
        stroke.Transparency = 0.4

        local topShine = Instance.new("Frame", btn)
        topShine.Name = "TopShine"
        topShine.Size = UDim2.new(1, -12, 0, 1)
        topShine.Position = UDim2.new(0, 6, 0, 1)
        topShine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        topShine.BackgroundTransparency = 0.5
        topShine.BorderSizePixel = 0
        topShine.ZIndex = 9
        Instance.new("UICorner", topShine).CornerRadius = UDim.new(1, 0)

        local content = Instance.new("Frame", btn)
        content.Name = "Content"
        content.Size = UDim2.new(1, 0, 1, 0)
        content.BackgroundTransparency = 1
        content.ZIndex = 10

        local contentLayout = Instance.new("UIListLayout", content)
        contentLayout.FillDirection = Enum.FillDirection.Horizontal
        contentLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        contentLayout.VerticalAlignment = Enum.VerticalAlignment.Center
        contentLayout.Padding = UDim.new(0, 8)

        local iconLbl = Instance.new("TextLabel", content)
        iconLbl.Name = "Icon"
        iconLbl.Size = UDim2.new(0, 16, 0, 16)
        iconLbl.BackgroundTransparency = 1
        iconLbl.Text = icon or ""
        iconLbl.TextColor3 = variant == "danger" and Color3.fromRGB(170, 30, 50) or Color3.fromRGB(40, 40, 50)
        iconLbl.Font = Enum.Font.GothamBold
        iconLbl.TextSize = 14
        iconLbl.ZIndex = 11
        iconLbl.Visible = icon ~= nil and icon ~= ""

        local txtLbl = Instance.new("TextLabel", content)
        txtLbl.Name = "TextLbl"
        txtLbl.Size = UDim2.new(0, 200, 1, 0)
        txtLbl.BackgroundTransparency = 1
        txtLbl.Text = text
        txtLbl.TextColor3 = variant == "danger" and Color3.fromRGB(170, 30, 50) or Color3.fromRGB(20, 20, 25)
        txtLbl.Font = Enum.Font.GothamBold
        txtLbl.TextSize = 13
        txtLbl.TextXAlignment = Enum.TextXAlignment.Center
        txtLbl.TextYAlignment = Enum.TextYAlignment.Center
        txtLbl.ZIndex = 11
        txtLbl.AutomaticSize = Enum.AutomaticSize.X

        local spinner = Instance.new("Frame", btn)
        spinner.Name = "Spinner"
        spinner.AnchorPoint = Vector2.new(1, 0.5)
        spinner.Position = UDim2.new(1, -14, 0.5, 0)
        spinner.Size = UDim2.new(0, 14, 0, 14)
        spinner.BackgroundTransparency = 1
        spinner.ZIndex = 12
        spinner.Visible = false

        local spinnerRing = Instance.new("Frame", spinner)
        spinnerRing.Name = "Ring"
        spinnerRing.Size = UDim2.new(1, 0, 1, 0)
        spinnerRing.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
        spinnerRing.BackgroundTransparency = 0.5
        spinnerRing.BorderSizePixel = 0
        spinnerRing.ZIndex = 12
        Instance.new("UICorner", spinnerRing).CornerRadius = UDim.new(1, 0)

        local spinnerGrad = Instance.new("UIGradient", spinnerRing)
        spinnerGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 20, 30)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(180, 180, 190)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 20, 30)),
        })

        local spinnerHole = Instance.new("Frame", spinnerRing)
        spinnerHole.Size = UDim2.new(0.55, 0, 0.55, 0)
        spinnerHole.AnchorPoint = Vector2.new(0.5, 0.5)
        spinnerHole.Position = UDim2.new(0.5, 0, 0.5, 0)
        spinnerHole.BackgroundColor3 = Color3.fromRGB(240, 240, 240)
        spinnerHole.BorderSizePixel = 0
        spinnerHole.ZIndex = 13
        Instance.new("UICorner", spinnerHole).CornerRadius = UDim.new(1, 0)

        local ripple = Instance.new("Frame", btn)
        ripple.Name = "Ripple"
        ripple.AnchorPoint = Vector2.new(0.5, 0.5)
        ripple.Position = UDim2.new(0.5, 0, 0.5, 0)
        ripple.Size = UDim2.new(0, 0, 0, 0)
        ripple.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        ripple.BackgroundTransparency = 1
        ripple.BorderSizePixel = 0
        ripple.ZIndex = 7
        Instance.new("UICorner", ripple).CornerRadius = UDim.new(1, 0)

        local hovered = false

        local function applyStyle(hover, press)
            local theme = getThemeColor()
            local baseColor = variant == "danger" and Color3.fromRGB(240, 240, 240) or Color3.fromRGB(240, 240, 240)
            if hover then
                baseColor = variant == "danger" and Color3.fromRGB(250, 235, 235) or Color3.fromRGB(252, 252, 254)
            end
            TS:Create(btn, TweenInfo.new(press and 0.06 or 0.14), { BackgroundColor3 = baseColor }):Play()
            if hover then
                btnGrad.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(250, 250, 252)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(225, 225, 230)),
                })
            else
                btnGrad.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(252, 252, 253)),
                    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(235, 235, 238)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(205, 205, 210)),
                })
            end
            if variant == "danger" then
                TS:Create(stroke, TweenInfo.new(0.14), {
                    Color = hover and Color3.fromRGB(200, 40, 60) or Color3.fromRGB(180, 60, 70),
                    Transparency = hover and 0.15 or 0.4,
                }):Play()
            else
                TS:Create(stroke, TweenInfo.new(0.14), {
                    Color = hover and theme or Color3.fromRGB(140, 140, 150),
                    Transparency = hover and 0.2 or 0.4,
                }):Play()
            end
            TS:Create(txtLbl, TweenInfo.new(0.14), {
                TextColor3 = hover
                    and (variant == "danger" and Color3.fromRGB(140, 10, 30) or Color3.fromRGB(0, 0, 0))
                    or (variant == "danger" and Color3.fromRGB(170, 30, 50) or Color3.fromRGB(20, 20, 25)),
            }):Play()
            TS:Create(iconLbl, TweenInfo.new(0.14), {
                TextColor3 = hover
                    and (variant == "danger" and Color3.fromRGB(140, 10, 30) or Color3.fromRGB(0, 0, 0))
                    or (variant == "danger" and Color3.fromRGB(170, 30, 50) or Color3.fromRGB(40, 40, 50)),
            }):Play()
        end

        btn.MouseEnter:Connect(function()
            hovered = true
            applyStyle(true, false)
        end)
        btn.MouseLeave:Connect(function()
            hovered = false
            applyStyle(false, false)
        end)

        btn.MouseButton1Down:Connect(function()
            TS:Create(btn, TweenInfo.new(0.08), { Size = UDim2.new(1, -14, 0.78, 0) }):Play()
            applyStyle(true, true)
        end)
        btn.MouseButton1Up:Connect(function()
            TS:Create(btn, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Size = UDim2.new(1, -12, 0.8, 0),
            }):Play()
            applyStyle(hovered, false)
        end)

        local function showRipple()
            ripple.Size = UDim2.new(0, 0, 0, 0)
            ripple.BackgroundTransparency = 0.5
            TS:Create(ripple, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.new(0, 300, 0, 300),
                BackgroundTransparency = 1,
            }):Play()
        end

        local function setText(newText) txtLbl.Text = newText end
        local function setIcon(newIcon)
            iconLbl.Text = newIcon or ""
            iconLbl.Visible = newIcon ~= nil and newIcon ~= ""
        end
        local function setLoading(state)
            if state then
                spinner.Visible = true
                txtLbl.TextTransparency = 0.3
                iconLbl.TextTransparency = 0.3
                task.spawn(function()
                    local rot = 0
                    while spinner.Visible and spinner.Parent do
                        rot = rot + 8
                        spinnerRing.Rotation = rot
                        RunService.RenderStepped:Wait()
                    end
                end)
            else
                spinner.Visible = false
                txtLbl.TextTransparency = 0
                iconLbl.TextTransparency = 0
            end
        end
        local function flashSuccess()
            local original = txtLbl.TextColor3
            TS:Create(txtLbl, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(0, 0, 0)}):Play()
            task.delay(0.6, function()
                if txtLbl.Parent then TS:Create(txtLbl, TweenInfo.new(0.3), {TextColor3 = original}):Play() end
            end)
        end
        local function flashError()
            local original = txtLbl.TextColor3
            TS:Create(txtLbl, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(200, 20, 40)}):Play()
            task.delay(0.6, function()
                if txtLbl.Parent then TS:Create(txtLbl, TweenInfo.new(0.3), {TextColor3 = original}):Play() end
            end)
        end

        local actionGrad = btn:FindFirstChildOfClass("UIGradient")
        if actionGrad then
            btn.MouseEnter:Connect(function()
                TS:Create(actionGrad, TweenInfo.new(0.35, Enum.EasingStyle.Quint), {Offset = Vector2.new(0.25, 0)}):Play()
            end)
            btn.MouseLeave:Connect(function()
                TS:Create(actionGrad, TweenInfo.new(0.35, Enum.EasingStyle.Quint), {Offset = Vector2.new(0, 0)}):Play()
            end)
        end

        btn.MouseButton1Click:Connect(function()
            showRipple()
            if cb then
                cb({
                    setText = setText,
                    setIcon = setIcon,
                    setLoading = setLoading,
                    flashSuccess = flashSuccess,
                    flashError = flashError,
                })
            end
        end)

        return {
            btn = btn,
            setText = setText,
            setIcon = setIcon,
            setLoading = setLoading,
            flashSuccess = flashSuccess,
            flashError = flashError,
        }
    end

    local function addKeybindRow(page, labelText, kbEntry)
        local row = mkRow(page, 40)
        mkLabel(row, labelText)
        mkKeyButton(row, kbEntry)
    end

    local speedPage = contentPages["Movement"]

    mkSect(speedPage, "Movement Speeds")
    do local row = mkRow(speedPage, 42); mkLabel(row, "Normal Speed"); normalBox = mkBox(row, NS, 50, 56, function(v) if v > 0 and v <= 500 then NS = v; if _G.__YoutApplySpeedNow then pcall(_G.__YoutApplySpeedNow) end end end) end
    do local row = mkRow(speedPage, 42); mkLabel(row, "Carry Speed"); carryBox = mkBox(row, CS, 50, 56, function(v) if v > 0 and v <= 500 then CS = v; if _G.__YoutApplySpeedNow then pcall(_G.__YoutApplySpeedNow) end end end) end
    do local row = mkRow(speedPage, 42); mkLabel(row, "Lagger Normal Speed"); laggerBox = mkBox(row, LAGGER_SPEED, 50, 56, function(v) if v > 0 and v <= 500 then LAGGER_SPEED = v; if _G.__YoutApplySpeedNow then pcall(_G.__YoutApplySpeedNow) end end end) end
    do local row = mkRow(speedPage, 42); mkLabel(row, "Lagger Carry Speed"); lagger2Box = mkBox(row, LAGGER_CARRY_SPEED, 50, 56, function(v) if v > 0 and v <= 500 then LAGGER_CARRY_SPEED = v; if _G.__YoutApplySpeedNow then pcall(_G.__YoutApplySpeedNow) end end end) end

    mkSect(speedPage, "Active Mode")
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
        clk.Size = UDim2.new(1,0,1,0)
        clk.BackgroundTransparency = 1
        clk.Text = ""
        clk.AutoButtonColor = false
        clk.ZIndex = 8
        clk.MouseButton1Click:Connect(function() toggleCarryMode() end)
    end

    mkSect(speedPage, "Auto Movement")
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
    setAimbotVisual = mkToggle(combatPage, "Aimbot", function(on)
        toggleAimbot(on)
    end)
    if setAimbotVisual then setAimbotVisual(aimbotEnabled) end
    setMirrorTpVisual = mkToggle(combatPage, "Mirror TP", function(on)
        toggleMirrorTP(on)
    end)
    if setMirrorTpVisual then setMirrorTpVisual(mirrorTpEnabled) end
    do local row = mkRow(combatPage, 42); mkLabel(row, "Aimbot Speed"); batSpeedBox = mkBox(row, BAT_AIMBOT_SPEED, 50, 56, function(v) if v > 0 and v <= 200 then BAT_AIMBOT_SPEED = v end end) end
    batDesyncTpSetVisual = mkToggle(combatPage, "TP BAT", function(on)
        if on then if not batDesyncTpEnabled then toggleBatDesyncTp() end else if batDesyncTpEnabled then toggleBatDesyncTp() end end
    end)
    if batDesyncTpSetVisual then batDesyncTpSetVisual(batDesyncTpEnabled) end
    -- ================================================================
    -- SELECTOR V1 / V2 para BAT V2
    -- ================================================================
    do
        local row = mkRow(combatPage, 42)
        mkLabel(row, "Bat V2 Version")

        local versionLabel = Instance.new("TextLabel", row)
        versionLabel.Size = UDim2.new(0, 110, 1, 0)
        versionLabel.Position = UDim2.new(1, -118, 0, 0)
        versionLabel.BackgroundTransparency = 1
        versionLabel.Text = batV2SelectedVersion or "V2"
        versionLabel.TextColor3 = Color3.fromRGB(245, 245, 255)
        versionLabel.Font = Enum.Font.GothamBold
        versionLabel.TextSize = 12
        versionLabel.TextXAlignment = Enum.TextXAlignment.Right
        versionLabel.ZIndex = 8
        _G.__YoutBatV2VersionLabel = versionLabel

        local clickBtn = Instance.new("TextButton", row)
        clickBtn.Size = UDim2.new(1, 0, 1, 0)
        clickBtn.BackgroundTransparency = 1
        clickBtn.Text = ""
        clickBtn.AutoButtonColor = false
        clickBtn.ZIndex = 9
        clickBtn.MouseButton1Click:Connect(function()
            local newVersion = (batV2SelectedVersion == "V1") and "V2" or "V1"
            if _G.setBatV2Version then
                _G.setBatV2Version(newVersion)
            end
        end)
    end
    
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
    setBatCounterV2Visual = mkToggle(combatPage, "Bat Counter V2", function(on)
        batCounterV2Enabled = on
        if on then startBatCounterV2() else stopBatCounterV2() end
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

-- ============================================================
-- NORTH SKIN CHANGER + BASE SKIN
-- ============================================================
-- =====================================================================
-- NORTH SKIN CHANGER 3D — v11 (clean UI + gradientes)
-- Outfits de North + Skins de Zurich
-- =====================================================================
if _G.__NorthSkinChangerRunning then
    pcall(function() if _G.NorthCloseSkinChanger then _G.NorthCloseSkinChanger() end end)
    task.wait(0.3)
end
_G.__NorthSkinChangerRunning = true

-- Paleta refinada (menos saturada)
local ACCENT      = Color3.fromRGB(245, 245, 248)
local ACCENT_SOFT = Color3.fromRGB(180, 180, 185)
local BG_TOP      = Color3.fromRGB(18, 18, 20)
local BG_BOTTOM   = Color3.fromRGB(5, 5, 6)
local CARD_BG     = Color3.fromRGB(24, 24, 27)
local CARD_HOVER  = Color3.fromRGB(32, 32, 35)
local CARD_ACTIVE = Color3.fromRGB(40, 40, 44)
local TEXT_PRIMARY = Color3.fromRGB(245, 245, 248)
local TEXT_DIM     = Color3.fromRGB(150, 150, 155)
local STROKE_SOFT  = Color3.fromRGB(75, 75, 80)

-- ============================================================
-- Catálogo
-- ============================================================
local SC_PANTS_ID = 101481154733615

local SC_SKINS = {
    -- === NORTH outfits ===
    { id = "ORIGINAL", name = "TU PERSONAJE", original = true, accessories = {} },
    { id = "OUTFIT_1", name = "OUTFIT 1",
      shirtId = 9683332638, pantsId = 93182020184041, accessoryId = 10159600649, headless = true },
    { id = "OUTFIT_2", name = "OUTFIT 2",
      shirtId = 9683332638, pantsId = 93182020184041, accessoryId = 1744060292, headless = true },
    { id = "OUTFIT_3", name = "OUTFIT 3",
      shirtId = 11926549070, pantsId = 13189494471, accessoryId = 8349240186, headless = true },
    { id = "OUTFIT_4", name = "OUTFIT 4",
      shirtId = 123181702116947, pantsId = 93330291631062, accessoryId = 121097973925756, headless = true },
    { id = "HOMERO", name = "HOMERO CHINO",
      shirtId = 0, pantsId = 78591690208112,
      skinColor = Color3.fromRGB(234,184,146), headColor = Color3.fromRGB(0,0,0) },

    -- === ADAPT / EXACT PRESETS ===
    -- ADAPT uses the original asset lists + bundle expansion, not North's generic clothing resolver.
    { id = "DARK_STYLE", name = "DARK STYLE", adaptAssets = {
        10928435480, 6913613757, 9683332649,
    }, adaptBundleId = 263995361762992, adaptKorblox = true, adaptHeadless = true },
    { id = "ADAPT_RED", name = "RED", adaptAssets = {
        107377896731216, 215718515, 82831174733357,
        122851471549264, 139051312584295, 124572458012582,
        105029428205930,
    }, adaptKorblox = true, adaptHeadless = true },
    { id = "ADAPT_BLUE", name = "BLUE", adaptAssets = {
        76059443, 74891470, 1180433861, 8781331764, 8682542843,
    }, adaptKorblox = true, adaptHeadless = true },
    { id = "ADAPT_GALAXY", name = "GALAXY", adaptAssets = {
        82831174733357, 139051312584295, 107062966543626,
        71184246276344, 111383282415116, 78289009309744, 71017311084699,
    }, adaptKorblox = true, adaptHeadless = true },

    -- === ZURICH ===
    {
        id = "CAT_MEME", name = "GATO MEME",
        shirtId = 130666125397672, pantsId = 91321960147976,
        accessories = {
            { name = "Capa",       id = 111553288808103 },
            { name = "Gorro",      id = 17274218093 },
            { name = "Zapatillas", id = 17387240647 },
        },
    },
    {
        id = "BATMAN_CLASSIC", name = "BATMAN",
        shirtId = 77038549270215, pantsId = 16717004839,
        accessories = {
            { name = "Cabeza Batman", id = 127788745429250 },
            { name = "Botas",         id = 143803235928952 },
        },
    },
    {
        id = "MONSTER_KORBLOX", name = "MONSTER KORBLOX",
        shirtId = 7884186381, pantsId = 13063157758,
        headless = true, korblox = true,
        accessories = { { name = "Monster Buddy", id = 8261840689 } },
    },
    {
        id = "HORNED_KORBLOX", name = "HORNED KORBLOX",
        shirtId = 9683332649, pantsId = 13063157758,
        headless = true, korblox = true,
        accessories = {
            { name = "Cuernos", id = 91950080535908 },
            { name = "Pelo",    id = 96954292222783 },
            { name = "Bolsa",   id = 17309352545 },
            { name = "Cuello",  id = 132404403424262 },
        },
    },
}
for _, skin in ipairs(SC_SKINS) do
    skin.pantsId = skin.pantsId or SC_PANTS_ID
    skin.accessories = skin.accessories or {}
end

-- ============================================================
-- Korblox + Headless
-- ============================================================
local SC_KORBLOX_MESH_ID    = "rbxassetid://101851696"
local SC_KORBLOX_TEXTURE_ID = "rbxassetid://101851254"
local SC_KORBLOX_COLOR      = Color3.fromRGB(38, 38, 38)

local function scRestoreRightLeg(char)
    if not char then return end
    local adaptLeg = char:FindFirstChild("AdaptKorblox_RightLeg")
    if adaptLeg then pcall(function() adaptLeg:Destroy() end) end
    local prev = char:FindFirstChild("ZurichKorbloxLeg")
    if prev then prev:Destroy() end
    for _, n in ipairs({"Right Leg", "RightUpperLeg", "RightLowerLeg", "RightFoot"}) do
        local part = char:FindFirstChild(n)
        if part and part:IsA("BasePart") then
            part.Transparency = 0
            part.LocalTransparencyModifier = 0
            local m = part:FindFirstChild("ZurichKorbloxMesh")
            if m then m:Destroy() end
        end
    end
end

local function scApplyKorblox(char)
    if not char or not char.Parent then return end
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end
    if humanoid.RigType == Enum.HumanoidRigType.R6 then
        local rightLeg = char:FindFirstChild("Right Leg")
        if not rightLeg then return end
        local mesh = Instance.new("SpecialMesh")
        mesh.Name = "ZurichKorbloxMesh"
        mesh.MeshType = Enum.MeshType.FileMesh
        mesh.MeshId = SC_KORBLOX_MESH_ID
        mesh.TextureId = SC_KORBLOX_TEXTURE_ID
        mesh.Parent = rightLeg
        rightLeg.Color = SC_KORBLOX_COLOR
    else
        local upper = char:FindFirstChild("RightUpperLeg")
        if not upper then return end
        upper.Transparency = 1
        local lower = char:FindFirstChild("RightLowerLeg")
        local foot  = char:FindFirstChild("RightFoot")
        if lower then lower.Transparency = 1 end
        if foot  then foot.Transparency  = 1 end
        local leg = Instance.new("Part")
        leg.Name = "ZurichKorbloxLeg"
        leg.Size = Vector3.new(1, 2, 1)
        leg.CanCollide = false
        leg.Massless = true
        leg.Color = SC_KORBLOX_COLOR
        leg.Parent = char
        local mesh = Instance.new("SpecialMesh")
        mesh.Name = "ZurichKorbloxMesh"
        mesh.MeshType = Enum.MeshType.FileMesh
        mesh.MeshId = SC_KORBLOX_MESH_ID
        mesh.TextureId = SC_KORBLOX_TEXTURE_ID
        mesh.Parent = leg
        local weld = Instance.new("Weld")
        weld.Name = "ZurichKorbloxWeld"
        weld.Part0 = upper
        weld.Part1 = leg
        weld.C0 = CFrame.new(0, -0.8, 0)
        weld.Parent = leg
    end
end

local function scHideHead(char)
    local head = char and char:FindFirstChild("Head")
    if not head or not head:IsA("BasePart") then return end
    head.Transparency = 1
    head.LocalTransparencyModifier = 1
    head.CanCollide = false
    head.CastShadow = false
    head.Massless = true
    for _, c in ipairs(head:GetChildren()) do
        if c:IsA("Decal") or c:IsA("Texture") then c.Transparency = 1 end
    end
end

local function scRestoreHead(char)
    local head = char and char:FindFirstChild("Head")
    if not head or not head:IsA("BasePart") then return end
    head.Transparency = 0
    head.LocalTransparencyModifier = 0
    head.CastShadow = true
    for _, c in ipairs(head:GetChildren()) do
        if c:IsA("Decal") or c:IsA("Texture") then c.Transparency = 0 end
    end
end

-- ============================================================
-- Clothing resolver
-- ============================================================
local scClothingTemplateCache = {}
local function scResolveClothingTemplate(assetId, className, propertyName)
    local key = className .. ":" .. tostring(assetId)
    if scClothingTemplateCache[key] then return scClothingTemplateCache[key] end
    local template = "rbxassetid://" .. tostring(assetId)
    local ok, objects = pcall(function() return game:GetObjects(template) end)
    if ok and objects and objects[1] then
        local root = objects[1]
        local clothing = root:IsA(className) and root or root:FindFirstChildWhichIsA(className, true)
        if clothing and clothing[propertyName] and clothing[propertyName] ~= "" then
            template = clothing[propertyName]
            scClothingTemplateCache[key] = template
        end
        pcall(function() root:Destroy() end)
    end
    return template
end

-- ============================================================
-- Aplicar al personaje
-- ============================================================
local scOriginalDescriptions = setmetatable({}, {__mode = "k"})
local skinOutfitGeneration = 0

local function scApplySkinColor(char, skinColor, headColor)
    if not char then return end
    local bc = char:FindFirstChildWhichIsA("BodyColors") or Instance.new("BodyColors")
    bc.HeadColor3 = headColor or skinColor
    bc.TorsoColor3 = skinColor
    bc.LeftArmColor3, bc.RightArmColor3 = skinColor, skinColor
    bc.LeftLegColor3, bc.RightLegColor3 = skinColor, skinColor
    bc.Parent = char
end

local scBundleAssetCache = {}
local function scResolveBundleAssets(bundleId)
    if not bundleId then return {} end
    if scBundleAssetCache[bundleId] then return scBundleAssetCache[bundleId] end
    local out = {}
    local ok, result = pcall(function() return game:GetService("AssetService"):GetBundleDetailsAsync(bundleId) end)
    if ok and result and type(result.Items) == "table" then
        for _, item in ipairs(result.Items) do
            if item.Type == "Asset" and tonumber(item.Id) then
                out[#out + 1] = tonumber(item.Id)
            end
        end
    end
    scBundleAssetCache[bundleId] = out
    return out
end

local function scApplyBundleAssets(char, bundleId)
    for _, assetId in ipairs(scResolveBundleAssets(bundleId)) do
        pcall(function()
            local objects = game:GetObjects("rbxassetid://" .. tostring(assetId))
            local root = objects and objects[1]
            if not root then return end
            local obj = root:IsA("Accessory") and root or root:FindFirstChildWhichIsA("Accessory", true)
            if obj then
                obj:SetAttribute("NorthSkinAssetId", tostring(assetId))
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then pcall(function() hum:AddAccessory(obj) end) end
                if obj.Parent ~= char then obj.Parent = char end
                return
            end
            local shirt = root:IsA("Shirt") and root or root:FindFirstChildWhichIsA("Shirt", true)
            local pants = root:IsA("Pants") and root or root:FindFirstChildWhichIsA("Pants", true)
            if shirt then
                local existing = char:FindFirstChildWhichIsA("Shirt") or Instance.new("Shirt")
                existing.Name = "NorthSkinShirt"
                existing.ShirtTemplate = shirt.ShirtTemplate
                existing.Parent = char
            elseif pants then
                local existing = char:FindFirstChildWhichIsA("Pants") or Instance.new("Pants")
                existing.Name = "NorthSkinPants"
                existing.PantsTemplate = pants.PantsTemplate
                existing.Parent = char
            end
            if root.Parent ~= char then root:Destroy() end
        end)
    end
end

local scAdaptBundleAssetCache = {}

local function scResolveAdaptAssetIds(skin)
    local ids = {}
    for _, id in ipairs(skin.adaptAssets or {}) do
        ids[#ids + 1] = tonumber(id)
    end
    if skin.adaptBundleId then
        local bid = tonumber(skin.adaptBundleId)
        local cached = scAdaptBundleAssetCache[bid]
        if not cached then
            cached = {}
            local ok, details = pcall(function()
                return game:GetService("AssetService"):GetBundleDetailsAsync(bid)
            end)
            if ok and details and type(details.Items) == "table" then
                for _, item in ipairs(details.Items) do
                    if item.Type == "Asset" and tonumber(item.Id) then
                        cached[#cached + 1] = tonumber(item.Id)
                    end
                end
            end
            scAdaptBundleAssetCache[bid] = cached
        end
        for _, id in ipairs(cached) do ids[#ids + 1] = id end
    end
    return ids
end

local function scAdaptLoadAssetObjects(assetId)
    local ok, objects = pcall(function()
        return game:GetObjects("rbxassetid://" .. tostring(assetId))
    end)
    if ok and type(objects) == "table" and #objects > 0 then return objects end
    local loaded = nil
    pcall(function() loaded = game:GetService("InsertService"):LoadAsset(assetId) end)
    return loaded and {loaded} or {}
end

local function scAdaptApplyAsset(parent, humanoid, assetId, generation, char)
    if generation ~= skinOutfitGeneration or char ~= LP.Character or not char.Parent then return false end
    local applied = false
    for _, root in ipairs(scAdaptLoadAssetObjects(assetId)) do
        local found = {}
        if root:IsA("Accessory") or root:IsA("Shirt") or root:IsA("Pants") or root:IsA("ShirtGraphic") then
            found[1] = root
        else
            for _, d in ipairs(root:GetDescendants()) do
                if d:IsA("Accessory") or d:IsA("Shirt") or d:IsA("Pants") or d:IsA("ShirtGraphic") then
                    found[#found + 1] = d
                end
            end
        end
        for _, item in ipairs(found) do
            local clone = item:Clone()
            clone:SetAttribute("AdaptSkin", true)
            clone:SetAttribute("NorthSkinAssetId", tostring(assetId))
            if clone:IsA("Accessory") then
                local handle = clone:FindFirstChild("Handle")
                if handle then
                    handle.Anchored = false
                    handle.CanCollide = false
                    handle.CanTouch = false
                    handle.CanQuery = false
                    handle.Massless = true

                    -- ADAPT-style accessory attachment: first let Roblox resolve the
                    -- matching attachment, then force the same weld relationship used
                    -- by the original gallery so hats/legs/body accessories do not drift.
                    local attachment = handle:FindFirstChildWhichIsA("Attachment")
                    local matchedPart, matchedAttachment
                    if attachment then
                        for _, descendant in ipairs(parent:GetDescendants()) do
                            if descendant:IsA("Attachment")
                                and descendant.Name == attachment.Name
                                and not descendant:IsDescendantOf(clone) then
                                matchedAttachment = descendant
                                matchedPart = descendant.Parent
                                if matchedPart and matchedPart:IsA("BasePart") then
                                    break
                                end
                            end
                        end
                    end

                    local added = false
                    pcall(function()
                        humanoid:AddAccessory(clone)
                        added = clone.Parent == parent
                    end)
                    if clone.Parent ~= parent then clone.Parent = parent end

                    if matchedPart and matchedPart:IsA("BasePart") and attachment then
                        handle.CFrame = matchedPart.CFrame * matchedAttachment.CFrame * attachment.CFrame:Inverse()
                        local oldWeld = handle:FindFirstChild("AccessoryWeld")
                        if oldWeld then oldWeld:Destroy() end
                        local weld = Instance.new("WeldConstraint")
                        weld.Name = "AdaptAccessoryWeld"
                        weld.Part0 = matchedPart
                        weld.Part1 = handle
                        weld.Parent = handle
                    end
                else
                    clone:Destroy()
                end
            else
                for _, child in ipairs(parent:GetChildren()) do
                    if child.ClassName == clone.ClassName and child:GetAttribute("AdaptSkin") then
                        child:Destroy()
                    end
                end
                clone.Parent = parent
            end
            applied = true
        end
        pcall(function() root:Destroy() end)
    end
    return applied
end

local function scApplyAdaptKorblox(char)
    if not char or not char.Parent then return end
    local old = char:FindFirstChild("AdaptKorblox_RightLeg")
    if old then old:Destroy() end
    local upper = char:FindFirstChild("RightUpperLeg")
    if not upper then return end
    local objects = scAdaptLoadAssetObjects(139607718)
    local root = objects[1]
    if not root then return end
    local part = root:IsA("BasePart") and root or root:FindFirstChildWhichIsA("BasePart", true)
    if not part then pcall(function() root:Destroy() end); return end
    for _, name in ipairs({"RightUpperLeg","RightLowerLeg","RightFoot"}) do
        local leg = char:FindFirstChild(name)
        if leg and leg:IsA("BasePart") then leg.Transparency = 1; leg.LocalTransparencyModifier = 1 end
    end
    part.Name = "AdaptKorblox_RightLeg"
    part:SetAttribute("AdaptSkin", true)
    part.Anchored = false
    part.CanCollide = false
    part.CanTouch = false
    part.CanQuery = false
    part.Massless = true
    part.CFrame = upper.CFrame
    local weld = Instance.new("WeldConstraint")
    weld.Name = "AdaptKorbloxWeld"
    weld.Part0 = upper
    weld.Part1 = part
    weld.Parent = part
    part.Parent = char
    if root ~= part then pcall(function() root:Destroy() end) end
end

local function scApplyAdaptPreset(char, skin, generation)
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
    if not char or not humanoid then return end
    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Accessory") or child:IsA("Shirt") or child:IsA("Pants") or child:IsA("ShirtGraphic") then
            child:Destroy()
        end
    end
    scRestoreRightLeg(char)
    if skin.adaptHeadless then scHideHead(char) end
    for _, assetId in ipairs(scResolveAdaptAssetIds(skin)) do
        scAdaptApplyAsset(char, humanoid, assetId, generation, char)
    end
    if skin.adaptKorblox and generation == skinOutfitGeneration then
        scApplyAdaptKorblox(char)
    end
end

local function scApplyFullOutfit(char, skin)
    if not char or not char.Parent or not skin then return end
    skinOutfitGeneration = skinOutfitGeneration + 1
    local gen = skinOutfitGeneration

    if skin.adaptAssets or skin.adaptBundleId then
        scApplyAdaptPreset(char, skin, gen)
        return
    end

    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if humanoid and not scOriginalDescriptions[char] then
        pcall(function()
            scOriginalDescriptions[char] = humanoid:GetAppliedDescription():Clone()
        end)
    end

    pcall(scRestoreRightLeg, char)
    pcall(scRestoreHead, char)

    local missing = {}
    for _, info in ipairs(skin.accessories) do
        if info and info.id then missing[tostring(info.id)] = info end
    end

    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Accessory") or child:IsA("Accoutrement") then
            local appliedId = child:GetAttribute("NorthSkinAssetId")
            if appliedId and missing[tostring(appliedId)] then
                missing[tostring(appliedId)] = nil
            else
                child:Destroy()
            end
        end
    end

    local shirt, pants
    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Shirt") then
            if shirt then child:Destroy() else shirt = child end
        elseif child:IsA("Pants") then
            if pants then child:Destroy() else pants = child end
        elseif child:IsA("ShirtGraphic") then
            child:Destroy()
        end
    end
    if skin.shirtId and skin.shirtId > 0 then
        shirt = shirt or Instance.new("Shirt", char)
        shirt.Name = "NorthSkinShirt"
        pcall(function()
            shirt.ShirtTemplate = scResolveClothingTemplate(skin.shirtId, "Shirt", "ShirtTemplate")
        end)
    end
    if skin.pantsId then
        pants = pants or Instance.new("Pants", char)
        pants.Name = "NorthSkinPants"
        pcall(function()
            pants.PantsTemplate = scResolveClothingTemplate(skin.pantsId, "Pants", "PantsTemplate")
        end)
    end

    if skin.skinColor then
        pcall(scApplySkinColor, char, skin.skinColor, skin.headColor)
    end

    if skin.korblox then pcall(scApplyKorblox, char) end
    if skin.headless then pcall(scHideHead, char) end

    if skin.accessoryId then
        pcall(function()
            local ok, objects = pcall(function()
                return game:GetObjects("rbxassetid://" .. tostring(skin.accessoryId))
            end)
            if not ok or not objects or not objects[1] then return end
            local obj = objects[1]
            local acc = obj:IsA("Accessory") and obj or obj:FindFirstChildWhichIsA("Accessory", true)
            if not acc or not acc:FindFirstChild("Handle") then return end
            if gen ~= skinOutfitGeneration or char ~= LP.Character or not char.Parent then return end
            local handle = acc.Handle
            handle.CanCollide = false
            handle.CanTouch = false
            handle.CanQuery = false
            handle.Massless = true
            acc.Name = "NorthSkinAcc_" .. tostring(skin.accessoryId)
            acc:SetAttribute("NorthSkinAssetId", tostring(skin.accessoryId))
            acc.Parent = char
            local att = handle:FindFirstChildOfClass("Attachment")
            local tAtt = att and char:FindFirstChild(att.Name, true)
            local tPart = tAtt and tAtt.Parent or char:FindFirstChild("Head")
            if tAtt then
                handle.CFrame = tAtt.WorldCFrame * att.CFrame:Inverse()
            elseif tPart then
                handle.CFrame = tPart.CFrame
            end
            if tPart then
                local oldWeld = handle:FindFirstChild("AccessoryWeld")
                if oldWeld then oldWeld:Destroy() end
                local weld = Instance.new("Weld")
                weld.Name = "AccessoryWeld"
                weld.Part0 = tPart
                weld.Part1 = handle
                weld.C0 = tAtt and tAtt.CFrame or CFrame.identity
                weld.C1 = att and att.CFrame or CFrame.identity
                weld.Parent = handle
            end
        end)
    end

    for _, info in ipairs(skin.accessories) do
        if info and info.id and missing[tostring(info.id)] then
            pcall(function()
                local ok, objects = pcall(function()
                    return game:GetObjects("rbxassetid://" .. tostring(info.id))
                end)
                if not ok or not objects or not objects[1] then return end
                local obj = objects[1]
                local accessory = obj:IsA("Accessory") and obj
                    or obj:FindFirstChildWhichIsA("Accessory", true)
                if not accessory or not accessory:FindFirstChild("Handle") then return end
                if gen ~= skinOutfitGeneration then return end
                if char ~= LP.Character or not char.Parent then return end

                local handle = accessory.Handle
                handle.CanCollide = false
                handle.CanTouch = false
                handle.CanQuery = false
                handle.Massless = true
                accessory.Name = "NorthSkinAcc_" .. tostring(info.name or info.id)
                accessory:SetAttribute("NorthSkinAssetId", tostring(info.id))
                accessory.Parent = char

                local attachment = handle:FindFirstChildOfClass("Attachment")
                local targetAttachment = attachment and char:FindFirstChild(attachment.Name, true)
                local targetPart = targetAttachment and targetAttachment.Parent or char:FindFirstChild("Head")
                if targetAttachment then
                    handle.CFrame = targetAttachment.WorldCFrame * attachment.CFrame:Inverse()
                elseif targetPart then
                    handle.CFrame = targetPart.CFrame
                end
                if targetPart then
                    local oldWeld = handle:FindFirstChild("AccessoryWeld")
                    if oldWeld then oldWeld:Destroy() end
                    local weld = Instance.new("Weld")
                    weld.Name = "AccessoryWeld"
                    weld.Part0 = targetPart
                    weld.Part1 = handle
                    weld.C0 = targetAttachment and targetAttachment.CFrame or CFrame.identity
                    weld.C1 = attachment and attachment.CFrame or CFrame.identity
                    weld.Parent = handle
                end
                if obj ~= accessory and obj.Parent then pcall(function() obj:Destroy() end) end
            end)
        end
    end

    if skin.bundleId and gen == skinOutfitGeneration then
        pcall(scApplyBundleAssets, char, skin.bundleId)
    end
end

local function scResetToOriginal(char)
    if not char or not char.Parent then return end
    pcall(scRestoreRightLeg, char)
    pcall(scRestoreHead, char)
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    local desc = scOriginalDescriptions[char]
    if humanoid and desc then
        pcall(function() humanoid:ApplyDescription(desc) end)
        scOriginalDescriptions[char] = nil
    end
end

local function scApplySkinById(skinId)
    if not skinId then return end
    local char = LP.Character
    if not char then return end
    for _, skin in ipairs(SC_SKINS) do
        if skin.id == skinId then
            _skinSelectedId = skinId
            _G.__NorthSkinSelectedId = skinId
            if skin.original then
                pcall(scResetToOriginal, char)
            else
                pcall(scApplyFullOutfit, char, skin)
            end
            return true
        end
    end
    return false
end
_G.__NorthApplySkinById = scApplySkinById

-- ============================================================
-- PREVIEW 3D
-- ============================================================
local scPreviewAccessoryTemplates = {}

local function scClonePreviewAccessory(assetId)
    assetId = tonumber(assetId)
    if not assetId or assetId == 0 then return nil end
    if scPreviewAccessoryTemplates[assetId] then
        return scPreviewAccessoryTemplates[assetId]:Clone()
    end
    local ok, objects = pcall(function()
        return game:GetObjects("rbxassetid://" .. tostring(assetId))
    end)
    if not ok or not objects or not objects[1] then return nil end
    local root = objects[1]
    local accessory = root:IsA("Accessory") and root
        or root:FindFirstChildWhichIsA("Accessory", true)
    if not accessory then
        pcall(function() root:Destroy() end)
        return nil
    end
    local template = accessory:Clone()
    template.Parent = nil
    scPreviewAccessoryTemplates[assetId] = template
    pcall(function() root:Destroy() end)
    return template:Clone()
end

local function scAttachPreviewAccessory(model, itemInfo)
    local accessory = scClonePreviewAccessory(itemInfo.id)
    local handle = accessory and accessory:FindFirstChild("Handle")
    if not accessory or not handle then
        if accessory then accessory:Destroy() end
        return
    end
    handle.CanCollide = false
    handle.CanTouch = false
    handle.CanQuery = false
    handle.Massless = true
    for _, item in ipairs(accessory:GetDescendants()) do
        if item:IsA("JointInstance") or item:IsA("Constraint") then item:Destroy() end
        if item:IsA("BasePart") then item.Anchored = true end
    end
    accessory.Parent = model
    local srcAtt = handle:FindFirstChildOfClass("Attachment")
    local tgtAtt = nil
    if srcAtt then
        for _, cand in ipairs(model:GetDescendants()) do
            if cand:IsA("Attachment")
               and cand.Name == srcAtt.Name
               and cand.Parent and cand.Parent.Parent == model then
                tgtAtt = cand
                break
            end
        end
    end
    local tgtPart = tgtAtt and tgtAtt.Parent or model:FindFirstChild("Head")
    local origFrame = handle.CFrame
    if srcAtt and tgtAtt then
        handle.CFrame = tgtPart.CFrame * tgtAtt.CFrame * srcAtt.CFrame:Inverse()
    elseif tgtPart and tgtPart:IsA("BasePart") then
        handle.CFrame = tgtPart.CFrame
    end
    local delta = handle.CFrame * origFrame:Inverse()
    for _, part in ipairs(accessory:GetDescendants()) do
        if part:IsA("BasePart") and part ~= handle then
            part.CFrame = delta * part.CFrame
        end
    end
end

local function scCreateBasePreviewModel(skin)
    local description = nil
    pcall(function() description = Players:GetHumanoidDescriptionFromUserId(LP.UserId) end)
    if not description then return nil end
    if not skin.original then
        pcall(function() description:SetAccessories({}, true) end)
        for _, property in ipairs({
            "HatAccessory", "HairAccessory", "FaceAccessory", "NeckAccessory",
            "ShoulderAccessory", "FrontAccessory", "BackAccessory", "WaistAccessory",
            "ShirtAccessory", "PantsAccessory", "JacketAccessory", "SweaterAccessory",
            "ShortsAccessory", "LeftShoeAccessory", "RightShoeAccessory",
            "DressSkirtAccessory", "EyebrowAccessory", "EyelashAccessory",
        }) do
            pcall(function() description[property] = "" end)
        end
        pcall(function()
            description.HeightScale = 1
            description.WidthScale = 1
            description.HeadScale = 1
            description.BodyTypeScale = 0
            description.ProportionScale = 0
        end)
    end
    local ok, model = pcall(function()
        return Players:CreateHumanoidModelFromDescription(description, Enum.HumanoidRigType.R15)
    end)
    pcall(function() description:Destroy() end)
    return ok and model or nil
end

local function scCreatePreviewModel(viewport, skin)
    if not viewport or not viewport.Parent or not skin then return nil end
    viewport:ClearAllChildren()

    local camera = Instance.new("Camera")
    camera.FieldOfView = 40
    camera.Parent = viewport
    viewport.CurrentCamera = camera

    local world = Instance.new("WorldModel")
    world.Parent = viewport

    local model = scCreateBasePreviewModel(skin)
    if not model then return nil end
    model.Name = "NorthSkinPreview_" .. skin.id

    local hum = model:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
        hum:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false)
        hum:ChangeState(Enum.HumanoidStateType.None)
        pcall(function() hum.EvaluateStateMachine = false end)
    end

    for _, item in ipairs(model:GetDescendants()) do
        if item:IsA("Script") or item:IsA("LocalScript") or item:IsA("Animator") then
            item:Destroy()
        end
    end

    local root = model:FindFirstChild("HumanoidRootPart")
    if not root then model:Destroy(); return nil end
    local placed = {[root] = true}
    local joints = {}
    local rigAttachments = {}
    for _, part in ipairs(model:GetChildren()) do
        if part:IsA("BasePart") then
            for _, attachment in ipairs(part:GetChildren()) do
                if attachment:IsA("Attachment") and attachment.Name:match("RigAttachment$") then
                    local other = rigAttachments[attachment.Name]
                    if other then
                        table.insert(joints, {Part0 = other.Parent, Part1 = part, C0 = other.CFrame, C1 = attachment.CFrame})
                    else
                        rigAttachments[attachment.Name] = attachment
                    end
                end
            end
        end
    end
    for _, item in ipairs(model:GetDescendants()) do
        if item:IsA("Motor6D") or item:IsA("Weld") then
            table.insert(joints, {Part0 = item.Part0, Part1 = item.Part1, C0 = item.C0, C1 = item.C1})
            item:Destroy()
        elseif item:IsA("Constraint") then
            item:Destroy()
        end
        if item:IsA("BasePart") then item.Anchored = true end
    end
    root.CFrame = CFrame.identity
    for pass = 1, #joints do
        local changed = false
        for _, joint in ipairs(joints) do
            local a, b = joint.Part0, joint.Part1
            if a and b then
                if placed[a] and not placed[b] then
                    b.CFrame = a.CFrame * joint.C0 * joint.C1:Inverse()
                    placed[b] = true; changed = true
                elseif placed[b] and not placed[a] then
                    a.CFrame = b.CFrame * joint.C1 * joint.C0:Inverse()
                    placed[a] = true; changed = true
                end
            end
        end
        if not changed then break end
    end
    for _, part in ipairs(model:GetChildren()) do
        if part:IsA("BasePart") and not placed[part] then
            model:Destroy()
            return nil
        end
    end

    for _, accessory in ipairs(model:GetChildren()) do
        if accessory:IsA("Accessory") then
            local handle = accessory:FindFirstChild("Handle")
            local source = handle and handle:FindFirstChildOfClass("Attachment")
            if source then
                for _, part in ipairs(model:GetChildren()) do
                    local target = part:IsA("BasePart") and part:FindFirstChild(source.Name)
                    if target and target:IsA("Attachment") then
                        local oldFrame = handle.CFrame
                        handle.CFrame = part.CFrame * target.CFrame * source.CFrame:Inverse()
                        local delta = handle.CFrame * oldFrame:Inverse()
                        for _, extra in ipairs(accessory:GetDescendants()) do
                            if extra:IsA("BasePart") and extra ~= handle then
                                extra.CFrame = delta * extra.CFrame
                            end
                        end
                        break
                    end
                end
            end
        end
    end

    if not skin.original then
        for _, child in ipairs(model:GetChildren()) do
            if child:IsA("Accessory") or child:IsA("Accoutrement")
               or child:IsA("Shirt") or child:IsA("Pants") or child:IsA("ShirtGraphic") then
                child:Destroy()
            end
        end

        if skin.adaptAssets or skin.adaptBundleId then
            for _, assetId in ipairs(scResolveAdaptAssetIds(skin)) do
                local ok, objects = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(assetId)) end)
                if ok and objects and objects[1] then
                    local root = objects[1]
                    local found = {}
                    if root:IsA("Accessory") or root:IsA("Shirt") or root:IsA("Pants") or root:IsA("ShirtGraphic") then
                        found[1] = root
                    else
                        for _, d in ipairs(root:GetDescendants()) do
                            if d:IsA("Accessory") or d:IsA("Shirt") or d:IsA("Pants") or d:IsA("ShirtGraphic") then found[#found+1] = d end
                        end
                    end
                    for _, item in ipairs(found) do
                        if item:IsA("Accessory") then
                            local clone = item:Clone()
                            clone.Parent = model
                            local h = clone:FindFirstChild("Handle")
                            if h then
                                h.Anchored = true; h.CanCollide = false; h.CanTouch = false; h.CanQuery = false
                                local a = h:FindFirstChildOfClass("Attachment")
                                if a then
                                    for _, bp in ipairs(model:GetDescendants()) do
                                        if bp:IsA("BasePart") then
                                            local ta = bp:FindFirstChild(a.Name)
                                            if ta and ta:IsA("Attachment") then h.CFrame = bp.CFrame * ta.CFrame * a.CFrame:Inverse(); break end
                                        end
                                    end
                                end
                            end
                        elseif item:IsA("Shirt") then
                            local clone = item:Clone(); clone.Parent = model
                        elseif item:IsA("Pants") then
                            local clone = item:Clone(); clone.Parent = model
                        elseif item:IsA("ShirtGraphic") then
                            local clone = item:Clone(); clone.Parent = model
                        end
                    end
                    pcall(function() root:Destroy() end)
                end
            end
            if skin.adaptHeadless then pcall(scHideHead, model) end
            if skin.adaptKorblox then
                pcall(scApplyAdaptKorblox, model)
                local leg = model:FindFirstChild("AdaptKorblox_RightLeg")
                if leg then
                    local weld = leg:FindFirstChild("AdaptKorbloxWeld")
                    if weld and weld.Part0 and weld.Part0.Parent then pcall(function() leg.CFrame = weld.Part0.CFrame end) end
                end
            end
        elseif skin.shirtId and skin.shirtId > 0 then
            local shirt = Instance.new("Shirt")
            shirt.ShirtTemplate = scResolveClothingTemplate(skin.shirtId, "Shirt", "ShirtTemplate")
            shirt.Parent = model
        end
        if skin.pantsId then
            local pants = Instance.new("Pants")
            pants.PantsTemplate = scResolveClothingTemplate(skin.pantsId, "Pants", "PantsTemplate")
            pants.Parent = model
        end

        if skin.skinColor then
            local bc = model:FindFirstChildWhichIsA("BodyColors")
            if bc then
                bc.HeadColor3 = skin.headColor or skin.skinColor
                bc.TorsoColor3 = skin.skinColor
                bc.LeftArmColor3, bc.RightArmColor3 = skin.skinColor, skin.skinColor
                bc.LeftLegColor3, bc.RightLegColor3 = skin.skinColor, skin.skinColor
            end
            for _, part in ipairs(model:GetDescendants()) do
                if part:IsA("BasePart") and (part.Name == "Head" or part.Name:find("Torso")
                    or part.Name:find("Arm") or part.Name:find("Leg")
                    or part.Name:find("Hand") or part.Name:find("Foot")) then
                    part.Color = skin.skinColor
                end
            end
        end

        if skin.headless then pcall(scHideHead, model) end

        if skin.accessoryId then
            pcall(scAttachPreviewAccessory, model, {id = skin.accessoryId})
        end

        for _, itemInfo in ipairs(skin.accessories or {}) do
            pcall(scAttachPreviewAccessory, model, itemInfo)
        end
        if skin.bundleId then
            for _, assetId in ipairs(scResolveBundleAssets(skin.bundleId)) do
                pcall(scAttachPreviewAccessory, model, {id = assetId})
            end
        end

        if skin.korblox then
            pcall(scApplyKorblox, model)
            local leg = model:FindFirstChild("ZurichKorbloxLeg")
            if leg then
                local weld = leg:FindFirstChild("ZurichKorbloxWeld")
                if weld and weld.Part0 and weld.Part0.Parent then
                    pcall(function()
                        leg.CFrame = weld.Part0.CFrame * weld.C0 * weld.C1:Inverse()
                    end)
                end
            end
        end
    end

    model.Parent = world
    for _, item in ipairs(model:GetDescendants()) do
        if item:IsA("BasePart") then
            item.Anchored = true
            item.CanCollide = false
            item.CanTouch = false
            item.CanQuery = false
        end
    end
    for _, item in ipairs(model:GetDescendants()) do
        if item:IsA("JointInstance") or item:IsA("Constraint") then item:Destroy() end
    end
    model.PrimaryPart = nil
    model.WorldPivot = CFrame.identity

    local minimum = Vector3.new(math.huge, math.huge, math.huge)
    local maximum = Vector3.new(-math.huge, -math.huge, -math.huge)
    for _, part in ipairs(model:GetChildren()) do
        if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
            for x = -1, 1, 2 do
                for y = -1, 1, 2 do
                    for z = -1, 1, 2 do
                        local corner = part.CFrame * (part.Size * Vector3.new(x, y, z) * 0.5)
                        minimum = Vector3.new(math.min(minimum.X, corner.X), math.min(minimum.Y, corner.Y), math.min(minimum.Z, corner.Z))
                        maximum = Vector3.new(math.max(maximum.X, corner.X), math.max(maximum.Y, corner.Y), math.max(maximum.Z, corner.Z))
                    end
                end
            end
        end
    end
    local size = maximum - minimum
    local center = (minimum + maximum) * 0.5
    for _, item in ipairs(model:GetDescendants()) do
        if item:IsA("BasePart") then item.CFrame = item.CFrame - center end
    end
    model.WorldPivot = CFrame.identity

    local viewportSize = viewport.AbsoluteSize
    local aspect = math.max(0.55, viewportSize.X / math.max(1, viewportSize.Y))
    local verticalFov = math.rad(camera.FieldOfView)
    local horizontalFov = 2 * math.atan(math.tan(verticalFov / 2) * aspect)
    local radius = math.sqrt(size.X * size.X + size.Z * size.Z) * 0.5
    local distance = math.max((size.Y * 0.5) / math.tan(verticalFov / 2), radius / math.tan(horizontalFov / 2)) * 1.1 + radius
    camera.CFrame = CFrame.lookAt(Vector3.new(0, 0, -distance), Vector3.zero)
    model:SetAttribute("PreviewDistance", distance)
    return model
end

-- ============================================================
-- GUI (rediseñada)
-- ============================================================
local _skinGui = nil
local _skinConns = {}
local _skinRotating = {}
local _skinRotation = 0
_skinSelectedId = _skinSelectedId or "ORIGINAL"
skinFavorites = skinFavorites or {}
local skinFavoritesOnly = false

local function scClearGui()
    for _, c in ipairs(_skinConns) do pcall(function() c:Disconnect() end) end
    _skinConns = {}
    if _skinGui then pcall(function() _skinGui:Destroy() end) end
    _skinGui = nil
    _G.__NorthSkinGui = nil
    _skinRotating = {}
    _G.__NorthSkinChangerRunning = false
end

local function scTrack(c) table.insert(_skinConns, c); return c end

function _G.NorthOpenSkinChanger()
    if _skinGui and _skinGui.Parent then
        _skinGui.Enabled = true
        return
    end
    _skinGui = nil
    _skinConns = {}
    _skinRotating = {}

    local gui = Instance.new("ScreenGui")
    gui.Name = "NorthSkinChangerGUI"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = false
    gui.DisplayOrder = 80
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) end end)
    local parented = false
    pcall(function() gui.Parent = CoreGui; parented = (gui.Parent ~= nil) end)
    if not parented then pcall(function() gui.Parent = PGUI end) end
    if not gui.Parent then return end
    _skinGui = gui
    _G.__NorthSkinGui = gui

    -- ==========================================
    -- Panel principal
    -- ==========================================
    local panel = Instance.new("Frame", gui)
    panel.Name = "Main"
    panel.AnchorPoint = Vector2.new(0.5, 0.5)
    panel.Position = UDim2.new(0.5, 0, 0.5, 0)
    panel.Size = UDim2.new(0, 460, 0, 540)
    panel.BackgroundColor3 = BG_TOP
    panel.BorderSizePixel = 0
    panel.Active = true
    panel.ZIndex = 1
    panel.ClipsDescendants = true
    Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 20)

    -- Gradiente del panel (sutil)
    local panelGrad = Instance.new("UIGradient", panel)
    panelGrad.Rotation = 90
    panelGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, BG_TOP),
        ColorSequenceKeypoint.new(1, BG_BOTTOM),
    })

    local panelStroke = Instance.new("UIStroke", panel)
    panelStroke.Color = ACCENT
    panelStroke.Thickness = 1
    panelStroke.Transparency = 0.7

    -- ==========================================
    -- Header
    -- ==========================================
    local header = Instance.new("Frame", panel)
    header.Size = UDim2.new(1, 0, 0, 68)
    header.BackgroundColor3 = Color3.fromRGB(16, 21, 34)
    header.BackgroundTransparency = 0.1
    header.BorderSizePixel = 0
    header.Active = true
    header.ZIndex = 2
    Instance.new("UICorner", header).CornerRadius = UDim.new(0, 20)

    local headerGrad = Instance.new("UIGradient", header)
    headerGrad.Rotation = 0
    headerGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 27, 44)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(16, 22, 36)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 19, 32)),
    })

    -- Acento brillante del header
    local headerAccent = Instance.new("Frame", header)
    headerAccent.Size = UDim2.new(1, 0, 0, 2)
    headerAccent.Position = UDim2.new(0, 0, 0, 0)
    headerAccent.BorderSizePixel = 0
    headerAccent.ZIndex = 3
    local headerAccentGrad = Instance.new("UIGradient", headerAccent)
    headerAccentGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, ACCENT),
        ColorSequenceKeypoint.new(0.5, ACCENT_SOFT),
        ColorSequenceKeypoint.new(1, ACCENT),
    })
    headerAccentGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.7),
        NumberSequenceKeypoint.new(0.5, 0),
        NumberSequenceKeypoint.new(1, 0.7),
    })

    -- Logo (icono pequeño)
    local logo = Instance.new("Frame", header)
    logo.Size = UDim2.new(0, 38, 0, 38)
    logo.Position = UDim2.new(0, 18, 0.5, -19)
    logo.BackgroundColor3 = ACCENT
    logo.BorderSizePixel = 0
    logo.ZIndex = 3
    Instance.new("UICorner", logo).CornerRadius = UDim.new(0, 10)
    local logoGrad = Instance.new("UIGradient", logo)
    logoGrad.Rotation = 45
    logoGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, ACCENT_SOFT),
        ColorSequenceKeypoint.new(1, ACCENT),
    })
    local logoText = Instance.new("TextLabel", logo)
    logoText.Size = UDim2.fromScale(1, 1)
    logoText.BackgroundTransparency = 1
    logoText.Text = "◈"
    logoText.TextColor3 = Color3.fromRGB(255, 255, 255)
    logoText.Font = Enum.Font.GothamBold
    logoText.TextSize = 20
    logoText.ZIndex = 4

    local title = Instance.new("TextLabel", header)
    title.Size = UDim2.new(1, -160, 0, 22)
    title.Position = UDim2.new(0, 68, 0, 16)
    title.BackgroundTransparency = 1
    title.Text = "DRAKO SKINS"
    title.TextColor3 = TEXT_PRIMARY
    title.Font = Enum.Font.GothamBold
    title.TextSize = 16
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.ZIndex = 3

    local subtitle = Instance.new("TextLabel", header)
    subtitle.Size = UDim2.new(1, -160, 0, 14)
    subtitle.Position = UDim2.new(0, 68, 0, 38)
    subtitle.BackgroundTransparency = 1
    subtitle.Text = "· 3D PREVIEW ·"
    subtitle.TextColor3 = TEXT_DIM
    subtitle.Font = Enum.Font.GothamMedium
    subtitle.TextSize = 9
    subtitle.TextXAlignment = Enum.TextXAlignment.Left
    subtitle.ZIndex = 3
    local subtitleGrad = Instance.new("UIGradient", subtitle)
    subtitleGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, ACCENT_SOFT),
        ColorSequenceKeypoint.new(1, ACCENT),
    })

    -- Botón cerrar estilizado
    local closeBtn = Instance.new("TextButton", header)
    closeBtn.Size = UDim2.new(0, 32, 0, 32)
    closeBtn.Position = UDim2.new(1, -44, 0.5, -16)
    closeBtn.BackgroundColor3 = Color3.fromRGB(40, 22, 28)
    closeBtn.BackgroundTransparency = 0.3
    closeBtn.BorderSizePixel = 0
    closeBtn.Text = "×"
    closeBtn.TextColor3 = Color3.fromRGB(255, 180, 180)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 20
    closeBtn.AutoButtonColor = false
    closeBtn.ZIndex = 4
    Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)
    closeBtn.MouseEnter:Connect(function()
        TweenService:Create(closeBtn, TweenInfo.new(0.15), {
            BackgroundColor3 = Color3.fromRGB(70, 30, 40),
            BackgroundTransparency = 0,
        }):Play()
    end)
    closeBtn.MouseLeave:Connect(function()
        TweenService:Create(closeBtn, TweenInfo.new(0.15), {
            BackgroundColor3 = Color3.fromRGB(40, 22, 28),
            BackgroundTransparency = 0.3,
        }):Play()
    end)

    -- ==========================================
    -- Barra de info (contador de skins)
    -- ==========================================
    local infoBar = Instance.new("Frame", panel)
    infoBar.Size = UDim2.new(1, -32, 0, 24)
    infoBar.Position = UDim2.new(0, 16, 0, 74)
    infoBar.BackgroundTransparency = 1
    infoBar.ZIndex = 3

    local infoLeft = Instance.new("TextLabel", infoBar)
    infoLeft.Size = UDim2.new(0.5, 0, 1, 0)
    infoLeft.BackgroundTransparency = 1
    infoLeft.Text = "CATÁLOGO"
    infoLeft.TextColor3 = TEXT_DIM
    infoLeft.Font = Enum.Font.GothamBold
    infoLeft.TextSize = 9
    infoLeft.TextXAlignment = Enum.TextXAlignment.Left
    infoLeft.ZIndex = 3

    local infoSelected = Instance.new("TextLabel", infoBar)
    infoSelected.Size = UDim2.new(0.48, 0, 1, 0)
    infoSelected.Position = UDim2.new(0.26, 0, 0, 0)
    infoSelected.BackgroundTransparency = 1
    infoSelected.Text = "SELECTED: " .. (SC_SKINS[1] and SC_SKINS[1].name or "NONE")
    infoSelected.TextColor3 = ACCENT
    infoSelected.Font = Enum.Font.GothamBold
    infoSelected.TextSize = 9
    infoSelected.TextXAlignment = Enum.TextXAlignment.Center
    infoSelected.TextTruncate = Enum.TextTruncate.AtEnd
    infoSelected.ZIndex = 3

    local infoRight = Instance.new("TextLabel", infoBar)
    infoRight.Size = UDim2.new(0.25, 0, 1, 0)
    infoRight.Position = UDim2.new(0.75, 0, 0, 0)
    infoRight.BackgroundTransparency = 1
    infoRight.Text = string.format("1 / %d", #SC_SKINS)
    infoRight.TextColor3 = TEXT_PRIMARY
    infoRight.Font = Enum.Font.GothamBlack
    infoRight.TextSize = 10
    infoRight.TextXAlignment = Enum.TextXAlignment.Right
    infoRight.ZIndex = 3

    -- ==========================================
    -- Favoritos
    -- ==========================================
    local favoriteFilter = Instance.new("TextButton", panel)
    favoriteFilter.Size = UDim2.new(0, 92, 0, 24)
    favoriteFilter.Position = UDim2.new(0, 16, 0, 98)
    favoriteFilter.BackgroundColor3 = CARD_BG
    favoriteFilter.BackgroundTransparency = 0.15
    favoriteFilter.BorderSizePixel = 0
    favoriteFilter.Text = "☆ FAVORITES"
    favoriteFilter.TextColor3 = TEXT_DIM
    favoriteFilter.Font = Enum.Font.GothamBold
    favoriteFilter.TextSize = 9
    favoriteFilter.AutoButtonColor = false
    favoriteFilter.ZIndex = 5
    Instance.new("UICorner", favoriteFilter).CornerRadius = UDim.new(0, 8)
    local favoriteFilterStroke = Instance.new("UIStroke", favoriteFilter)
    favoriteFilterStroke.Color = STROKE_SOFT
    favoriteFilterStroke.Thickness = 1
    favoriteFilterStroke.Transparency = 0.4

    -- ==========================================
    -- Galería
    -- ==========================================
    local gallery = Instance.new("ScrollingFrame", panel)
    gallery.Size = UDim2.new(1, -32, 1, -142)
    gallery.Position = UDim2.new(0, 16, 0, 130)
    gallery.BackgroundTransparency = 1
    gallery.BorderSizePixel = 0
    gallery.ScrollBarThickness = 3
    gallery.ScrollBarImageColor3 = ACCENT
    gallery.ScrollBarImageTransparency = 0.4
    gallery.CanvasSize = UDim2.new(0, 0, 0, 0)
    gallery.ZIndex = 4

    local pad = Instance.new("UIPadding", gallery)
    pad.PaddingTop = UDim.new(0, 2)
    pad.PaddingBottom = UDim.new(0, 10)
    pad.PaddingLeft = UDim.new(0, 2)
    pad.PaddingRight = UDim.new(0, 2)

    local grid = Instance.new("UIGridLayout", gallery)
    grid.CellSize = UDim2.new(0.5, -8, 0, 220)
    grid.CellPadding = UDim2.new(0, 12, 0, 12)
    grid.SortOrder = Enum.SortOrder.LayoutOrder
    scTrack(grid:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        gallery.CanvasSize = UDim2.new(0, 0, 0, grid.AbsoluteContentSize.Y + 12)
    end))

    local cards = {}
    local function refreshCards()
        local selectedIndex = 1
        local selectedName = "NONE"
        for idx, skin in ipairs(SC_SKINS) do
            if skin.id == _skinSelectedId then
                selectedIndex = idx
                selectedName = skin.name
                break
            end
        end
        if infoSelected then infoSelected.Text = "SELECTED: " .. selectedName end
        if infoRight then infoRight.Text = string.format("%d / %d", selectedIndex, #SC_SKINS) end

        for id, cd in pairs(cards) do
            local active = (id == _skinSelectedId)
            TweenService:Create(cd.stroke, TweenInfo.new(0.25, Enum.EasingStyle.Quint), {
                Color = active and ACCENT or STROKE_SOFT,
                Transparency = active and 0 or 0.5,
                Thickness = active and 1.8 or 1,
            }):Play()
            TweenService:Create(cd.frame, TweenInfo.new(0.25, Enum.EasingStyle.Quint), {
                BackgroundColor3 = active and CARD_ACTIVE or CARD_BG,
            }):Play()
            if cd.scale then
                TweenService:Create(cd.scale, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                    Scale = active and 1.025 or 1
                }):Play()
            end
            cd.badge.Visible = active
            local favorite = skinFavorites[id] == true
            if cd.favorite then
                cd.favorite.Text = favorite and "★" or "☆"
                cd.favorite.TextColor3 = favorite and ACCENT or TEXT_DIM
                if cd.favoriteStroke then cd.favoriteStroke.Color = favorite and ACCENT or STROKE_SOFT end
            end
            cd.frame.Visible = (not skinFavoritesOnly) or favorite
            if active then
                cd.badge.BackgroundTransparency = 1
                cd.badge.TextTransparency = 0
                TweenService:Create(cd.badge, TweenInfo.new(0.22, Enum.EasingStyle.Quint), {BackgroundTransparency = 0}):Play()
            end
        end
        if favoriteFilter then
            favoriteFilter.Text = skinFavoritesOnly and "★ FAVORITES" or "☆ FAVORITES"
            favoriteFilter.TextColor3 = skinFavoritesOnly and ACCENT or TEXT_DIM
            favoriteFilterStroke.Color = skinFavoritesOnly and ACCENT or STROKE_SOFT
        end
    end

    for idx, skin in ipairs(SC_SKINS) do
        local card = Instance.new("Frame", gallery)
        card.Name = skin.id
        card.LayoutOrder = idx
        card.BackgroundColor3 = CARD_BG
        card.BorderSizePixel = 0
        card.ClipsDescendants = true
        card.ZIndex = 6
        local cardScale = Instance.new("UIScale", card)
        cardScale.Scale = 1
        Instance.new("UICorner", card).CornerRadius = UDim.new(0, 14)

        local cardGrad = Instance.new("UIGradient", card)
        cardGrad.Rotation = 90
        cardGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 27, 42)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 18, 30)),
        })
        cardGrad.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(1, 0.15),
        })

        local stroke = Instance.new("UIStroke", card)
        stroke.Color = STROKE_SOFT
        stroke.Thickness = 1
        stroke.Transparency = 0.5

        -- ViewportFrame
        local vp = Instance.new("ViewportFrame", card)
        vp.Size = UDim2.new(1, -10, 1, -44)
        vp.Position = UDim2.new(0, 5, 0, 5)
        vp.BackgroundColor3 = Color3.fromRGB(10, 14, 24)
        vp.BackgroundTransparency = 0
        vp.BorderSizePixel = 0
        vp.Ambient = Color3.fromRGB(190, 195, 210)
        vp.LightColor = Color3.fromRGB(255, 255, 255)
        vp.LightDirection = Vector3.new(-0.5, -0.6, -0.5)
        vp.ZIndex = 8
        vp.Visible = true
        Instance.new("UICorner", vp).CornerRadius = UDim.new(0, 10)

        -- Gradiente del viewport (viñeta)
        local vpGrad = Instance.new("UIGradient", vp)
        vpGrad.Rotation = 90
        vpGrad.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.5, 0.05),
            NumberSequenceKeypoint.new(1, 0.2),
        })

        -- Nombre
        local nameLbl = Instance.new("TextLabel", card)
        nameLbl.Size = UDim2.new(1, -12, 0, 32)
        nameLbl.Position = UDim2.new(0, 6, 1, -37)
        nameLbl.BackgroundTransparency = 1
        nameLbl.Text = skin.name
        nameLbl.TextColor3 = TEXT_PRIMARY
        nameLbl.Font = Enum.Font.GothamBold
        nameLbl.TextSize = 11
        nameLbl.TextXAlignment = Enum.TextXAlignment.Center
        nameLbl.ZIndex = 12

        -- Badge "EQUIPPED"
        local badge = Instance.new("TextLabel", card)
        badge.Size = UDim2.new(0, 68, 0, 18)
        badge.Position = UDim2.new(1, -74, 0, 8)
        badge.BackgroundColor3 = ACCENT
        badge.BorderSizePixel = 0
        badge.Text = "✓ SELECTED"
        badge.TextColor3 = Color3.fromRGB(255, 255, 255)
        badge.Font = Enum.Font.GothamBold
        badge.TextSize = 8
        badge.Visible = false
        badge.ZIndex = 13
        Instance.new("UICorner", badge).CornerRadius = UDim.new(1, 0)
        local badgeGrad = Instance.new("UIGradient", badge)
        badgeGrad.Rotation = 0
        badgeGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, ACCENT_SOFT),
            ColorSequenceKeypoint.new(1, ACCENT),
        })

        local favoriteBtn = Instance.new("TextButton", card)
        favoriteBtn.Name = "Favorite"
        favoriteBtn.Size = UDim2.new(0, 28, 0, 28)
        favoriteBtn.Position = UDim2.new(0, 8, 0, 8)
        favoriteBtn.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
        favoriteBtn.BackgroundTransparency = 0.18
        favoriteBtn.BorderSizePixel = 0
        favoriteBtn.Text = skinFavorites[skin.id] and "★" or "☆"
        favoriteBtn.TextColor3 = skinFavorites[skin.id] and ACCENT or TEXT_DIM
        favoriteBtn.Font = Enum.Font.GothamBlack
        favoriteBtn.TextSize = 17
        favoriteBtn.AutoButtonColor = false
        favoriteBtn.ZIndex = 21
        Instance.new("UICorner", favoriteBtn).CornerRadius = UDim.new(1, 0)
        local favoriteStroke = Instance.new("UIStroke", favoriteBtn)
        favoriteStroke.Color = skinFavorites[skin.id] and ACCENT or STROKE_SOFT
        favoriteStroke.Thickness = 1
        favoriteStroke.Transparency = 0.25

        -- Botón click
        local click = Instance.new("TextButton", card)
        click.Size = UDim2.fromScale(1, 1)
        click.BackgroundTransparency = 1
        click.Text = ""
        click.AutoButtonColor = false
        click.ZIndex = 20

        favoriteBtn.MouseButton1Click:Connect(function()
            skinFavorites[skin.id] = not skinFavorites[skin.id]
            favoriteBtn.Text = skinFavorites[skin.id] and "★" or "☆"
            favoriteBtn.TextColor3 = skinFavorites[skin.id] and ACCENT or TEXT_DIM
            favoriteStroke.Color = skinFavorites[skin.id] and ACCENT or STROKE_SOFT
            favoriteBtn.TextSize = 20
            TweenService:Create(favoriteBtn, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {TextSize = 17}):Play()
            task.defer(function() pcall(saveAllSettings, true) end)
            refreshCards()
        end)

        -- Hover effect
        click.MouseEnter:Connect(function()
            if _skinSelectedId == skin.id then return end
            TweenService:Create(card, TweenInfo.new(0.2), {
                BackgroundColor3 = CARD_HOVER,
            }):Play()
            TweenService:Create(stroke, TweenInfo.new(0.2), {
                Color = ACCENT,
                Transparency = 0.35,
            }):Play()
        end)
        click.MouseLeave:Connect(function()
            if _skinSelectedId == skin.id then return end
            TweenService:Create(card, TweenInfo.new(0.2), {
                BackgroundColor3 = CARD_BG,
            }):Play()
            TweenService:Create(stroke, TweenInfo.new(0.2), {
                Color = STROKE_SOFT,
                Transparency = 0.5,
            }):Play()
        end)

        cards[skin.id] = {frame = card, stroke = stroke, badge = badge, favorite = favoriteBtn, favoriteStroke = favoriteStroke, scale = cardScale, index = idx}

        -- Construir preview
        task.spawn(function()
            local deadline = tick() + 3
            while tick() < deadline do
                if vp.AbsoluteSize.X > 10 and vp.AbsoluteSize.Y > 10 then break end
                task.wait(0.05)
            end
            if vp.AbsoluteSize.X <= 10 or not gui.Parent then return end
            vp.ZIndex = 8
            vp.Visible = true
            vp.BackgroundTransparency = 0
            local ok, result = pcall(scCreatePreviewModel, vp, skin)
            if ok and result and typeof(result) == "Instance" then
                table.insert(_skinRotating, result)
            end
        end)

        scTrack(click.MouseButton1Click:Connect(function()
            local previousId = _skinSelectedId
            _skinSelectedId = skin.id
            _G.__NorthSkinSelectedId = skin.id
            if previousId ~= skin.id then
                local cd = cards[skin.id]
                if cd and cd.scale then
                    cd.scale.Scale = 0.96
                    TweenService:Create(cd.scale, TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1.025}):Play()
                end
            end
            local char = LP.Character
            if char then
                if skin.original then
                    pcall(scResetToOriginal, char)
                else
                    pcall(scApplyFullOutfit, char, skin)
                end
            end
            task.defer(function() pcall(saveAllSettings, true) end)
            refreshCards()
        end))
    end

    favoriteFilter.MouseButton1Click:Connect(function()
        skinFavoritesOnly = not skinFavoritesOnly
        refreshCards()
    end)

    _skinRotation = 0
    scTrack(RunService.RenderStepped:Connect(function(dt)
        if not gui.Enabled then return end
        _skinRotation = (_skinRotation + dt * 0.72) % (math.pi * 2)
        for i = #_skinRotating, 1, -1 do
            local model = _skinRotating[i]
            if model and typeof(model) == "Instance" and model.Parent then
                local ok = pcall(function()
                    local world = model.Parent
                    local vp = world and world.Parent
                    local camera = vp and vp.CurrentCamera
                    local distance = model:GetAttribute("PreviewDistance")
                    if camera and distance then
                        camera.CFrame = CFrame.lookAt(
                            Vector3.new(math.sin(_skinRotation) * distance, 0, -math.cos(_skinRotation) * distance),
                            Vector3.zero
                        )
                    end
                end)
                if not ok then table.remove(_skinRotating, i) end
            else
                table.remove(_skinRotating, i)
            end
        end
    end))

    scTrack(closeBtn.MouseButton1Click:Connect(function()
        scClearGui()
    end))

    -- Drag
    local dragging, dragInput, dragStart, startPos
    scTrack(header.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1
           or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = true; dragStart = inp.Position; startPos = panel.Position
        end
    end))
    scTrack(header.InputChanged:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseMovement
           or inp.UserInputType == Enum.UserInputType.Touch then
            dragInput = inp
        end
    end))
    scTrack(UIS.InputChanged:Connect(function(inp)
        if dragging and inp == dragInput and dragStart and startPos then
            local d = inp.Position - dragStart
            panel.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + d.X,
                startPos.Y.Scale, startPos.Y.Offset + d.Y
            )
        end
    end))
    scTrack(UIS.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1
           or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end))

    refreshCards()
end

UIS.InputBegan:Connect(function(inp, gp)
    if gp then return end
    if inp.KeyCode == Enum.KeyCode.P then
        if _skinGui and _skinGui.Parent then
            scClearGui()
        else
            _G.NorthOpenSkinChanger()
        end
    end
end)
-- ✅ Restaurar skin guardada del config al reejecutar
if _G.__YoutPendingSkinId then
    local pendingId = _G.__YoutPendingSkinId
    _G.__YoutPendingSkinId = nil
    _G.__NorthSkinSelectedId = pendingId
    for _, skin in ipairs(SC_SKINS) do
        if skin.id == pendingId then
            _skinSelectedId = skin.id
            task.defer(function()
                task.wait(0.5)
                local char = LP.Character
                if not char then return end
                if skin.original then
                    pcall(scResetToOriginal, char)
                else
                    pcall(scApplyFullOutfit, char, skin)
                end
            end)
            break
        end
    end
end

-- ✅ Función global para reaplicar skin al respawnear
_G.__YoutReapplySkin = function()
    local char = LP.Character
    if not char then return end
    for _, skin in ipairs(SC_SKINS) do
        if skin.id == _skinSelectedId then
            if skin.original then
                pcall(scResetToOriginal, char)
            else
                pcall(scApplyFullOutfit, char, skin)
            end
            return
        end
    end
end

_G.NorthCloseSkinChanger = scClearGui


baseSkinBtnRef = nil
do
    local BLACK = Color3.fromRGB(15, 15, 17)
    local WHITE = Color3.fromRGB(245, 245, 248)

    local SOURCE_MAIN = {
        Color3.fromRGB(99, 95, 98),
        Color3.fromRGB(69, 71, 80),
        Color3.fromRGB(91, 93, 105),
        Color3.fromRGB(202, 203, 209),
        Color3.fromRGB(112, 68, 43),
        Color3.fromRGB(136, 83, 52),
    }
    local SOURCE_ACCENT = Color3.fromRGB(27, 42, 53)
    local themedParts = {}
    local applied = false

    local function match(a, b)
        return math.abs(a.R - b.R) < 0.01
            and math.abs(a.G - b.G) < 0.01
            and math.abs(a.B - b.B) < 0.01
    end

    local function findPlot()
        local plots = workspace:FindFirstChild("Plots")
        if not plots then return nil end
        for _, plot in ipairs(plots:GetChildren()) do
            local sign = plot:FindFirstChild("PlotSign")
            local yb = sign and sign:FindFirstChild("YourBase")
            if yb and yb:IsA("BillboardGui") and yb.Enabled then
                return plot
            end
        end
        return nil
    end

    local function recolor()
        for part, role in pairs(themedParts) do
            if part and part.Parent then
                if role == "accent" then
                    part.Color = WHITE
                    part.Material = Enum.Material.SmoothPlastic
                    part.Reflectance = 0.10
                else
                    part.Color = BLACK
                    part.Material = Enum.Material.SmoothPlastic
                    part.Reflectance = 0.05
                end
            else
                themedParts[part] = nil
            end
        end
    end

    local function apply()
        if applied then recolor(); return true end
        local plot = findPlot()
        if not plot then return false end

        for _, part in ipairs(plot:GetDescendants()) do
            if part:IsA("BasePart") then
                local pc = part.Color
                if match(pc, SOURCE_ACCENT) then
                    themedParts[part] = "accent"
                else
                    for _, sc in ipairs(SOURCE_MAIN) do
                        if match(pc, sc) then
                            themedParts[part] = "main"
                            break
                        end
                    end
                end
            end
        end

        recolor()
        applied = true
        return true
    end

    -- Preserve the value loaded from the saved configuration.
    baseSkinEnabled = (baseSkinEnabled == true)
    _G.BaseSkinRunning = false

    function _G.BaseSkinStop()
        for part in pairs(themedParts) do
            if part and part.Parent then
                pcall(function()
                    part.Color = Color3.fromRGB(163, 162, 165)
                    part.Material = Enum.Material.Plastic
                    part.Reflectance = 0
                end)
            end
        end
        themedParts = {}
        applied = false
        _G.BaseSkinRunning = false
        baseSkinEnabled = false
        if setBaseSkinVisual then setBaseSkinVisual(false) end
        task.defer(function() if saveAllSettings then pcall(saveAllSettings, true) end end)
    end

    function _G.BaseSkinStart()
        _G.BaseSkinRunning = true
        baseSkinEnabled = true
        applied = false
        apply()
        if setBaseSkinVisual then setBaseSkinVisual(true) end
        task.defer(function() if saveAllSettings then pcall(saveAllSettings, true) end end)
    end

    LP.CharacterAdded:Connect(function(char)
        task.wait(0.8)
        if _G.BaseSkinRunning then
            applied = false
            pcall(apply)
        end
        local savedSkinId = _G.__NorthSkinSelectedId or _skinSelectedId
        if savedSkinId then
            for _, skin in ipairs(SC_SKINS) do
                if skin.id == savedSkinId then
                    if skin.original then
                        pcall(scResetToOriginal, char)
                    else
                        pcall(scApplyFullOutfit, char, skin)
                    end
                    break
                end
            end
        end
    end)

    -- The config loader runs before this module is defined. Restore the saved
    -- Base Skin state now that BaseSkinStart exists.
    if baseSkinEnabled == true then
        task.defer(function()
            if _G.BaseSkinStart then
                pcall(_G.BaseSkinStart)
            end
            if setBaseSkinVisual then setBaseSkinVisual(_G.BaseSkinRunning == true) end
        end)
    end
end

do
    local DS_CFG = {
        WarningDuration = 2.6,
        StealHoldTime   = 1.5,
        ResetPauseTime  = 0.3,

        Position = UDim2.new(0.5, 0, 0, 24),
        Size     = UDim2.new(0, 320, 0, 52),

        EnterDuration   = 0.45,
        ExitDuration    = 0.32,
        EnterOffsetY    = -80,
        ExitOffsetY     = -60,
        EasingStyle     = Enum.EasingStyle.Back,
        EasingStyleExit = Enum.EasingStyle.Quad,

        IconPulseEnabled   = true,
        IconPulseSpeed     = 5,
        IconPulseMinScale  = 0.85,
        IconPulseMaxScale  = 1.15,
        IconPulseReadyBoost = 1.4,

        BgTop       = Color3.fromRGB(22, 22, 26),
        BgMid       = Color3.fromRGB(14, 14, 18),
        BgBottom    = Color3.fromRGB(8, 8, 12),
        Accent      = Color3.fromRGB(220, 220, 225),
        TextPrimary = Color3.fromRGB(245, 245, 250),
        TextDim     = Color3.fromRGB(150, 150, 160),
        Stroke      = Color3.fromRGB(90, 90, 100),
    }

    local DS = {
        gui = nil,
        container = nil,
        iconScale = nil,
        phase = "idle",
        phaseStart = 0,
        shimmerOffset = 0,
        pulseTime = 0,
        enterTween = nil,
        exitTween = nil,
        lastCarrying = false,
        startedForCurrentCarry = false,
    }

    local function DS_isCarrying()
        local character = LP.Character
        if not character then return false end

        local ok1, r1 = pcall(function()
            return LP:GetAttribute("Stealing")
        end)
        if ok1 and r1 == true then return true end

        local ok2, r2 = pcall(function()
            return character:GetAttribute("Stealing")
        end)
        if ok2 and r2 == true then return true end

        for _, child in ipairs(character:GetChildren()) do
            if child:IsA("Tool") then
                local n = child.Name:lower()
                if not (n:find("bat") or n:find("slap") or n:find("sword")
                     or n:find("knife") or n:find("gun") or n:find("medusa")
                     or n:find("katana") or n:find("blade") or n:find("axe")) then
                    return true
                end
            end
        end

        for _, child in ipairs(character:GetChildren()) do
            if child:IsA("Model") then
                local n = child.Name:lower()
                if n:find("brain") or n:find("animal") or n:find("carry")
                   or n:find("grab") or n:find("hold") or n:find("steal") then
                    return true
                end
            end
        end

        for _, name in ipairs({"Carrying", "IsCarrying", "Grabbed", "Holding", "StealHold", "HasGrab"}) do
            local inst = character:FindFirstChild(name)
            if inst then
                if inst:IsA("BoolValue") and inst.Value then return true end
                if inst:IsA("ObjectValue") and inst.Value then return true end
            end
        end

        local hum = character:FindFirstChildOfClass("Humanoid")
        if hum and hum.WalkSpeed > 0 and hum.WalkSpeed <= 20 and hum.WalkSpeed ~= 16 then
            return true
        end

        return false
    end

    local function DS_createGui()
        if DS.gui and DS.gui.Parent then return DS.gui end

        local gui = Instance.new("ScreenGui")
        gui.Name = "NorthDontStealWarning"
        gui.ResetOnSpawn = false
        gui.IgnoreGuiInset = true
        gui.DisplayOrder = 999
        gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        pcall(function()
            if syn and syn.protect_gui then syn.protect_gui(gui) end
        end)
        local ok = pcall(function()
            gui.Parent = game:GetService("CoreGui")
        end)
        if not ok then
            gui.Parent = LP:WaitForChild("PlayerGui")
        end

        local container = Instance.new("Frame", gui)
        container.Name = "Container"
        container.AnchorPoint = Vector2.new(0.5, 0)
        container.Position = DS_CFG.Position
        container.Size = DS_CFG.Size
        container.BackgroundColor3 = DS_CFG.BgMid
        container.BackgroundTransparency = 0.05
        container.BorderSizePixel = 0
        container.ClipsDescendants = true
        container.ZIndex = 1
        Instance.new("UICorner", container).CornerRadius = UDim.new(0, 26)

        local bgGrad = Instance.new("UIGradient", container)
        bgGrad.Rotation = 90
        bgGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, DS_CFG.BgTop),
            ColorSequenceKeypoint.new(0.50, DS_CFG.BgMid),
            ColorSequenceKeypoint.new(1.00, DS_CFG.BgBottom),
        })

        local stroke = Instance.new("UIStroke", container)
        stroke.Name = "Border"
        stroke.Color = DS_CFG.Stroke
        stroke.Thickness = 1.5
        stroke.Transparency = 0.2
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

        local glow = Instance.new("ImageLabel", container)
        glow.Name = "Glow"
        glow.AnchorPoint = Vector2.new(0.5, 0.5)
        glow.Position = UDim2.new(0.5, 0, 0.5, 0)
        glow.Size = UDim2.new(1, 24, 1, 24)
        glow.BackgroundTransparency = 1
        glow.Image = "rbxassetid://5028857084"
        glow.ImageColor3 = DS_CFG.Accent
        glow.ImageTransparency = 0.78
        glow.ScaleType = Enum.ScaleType.Slice
        glow.SliceCenter = Rect.new(24, 24, 276, 276)
        glow.ZIndex = 0

        local progressBg = Instance.new("Frame", container)
        progressBg.Name = "ProgressBg"
        progressBg.Size = UDim2.new(1, 0, 1, 0)
        progressBg.BackgroundTransparency = 1
        progressBg.ZIndex = 2

        local progressFill = Instance.new("Frame", progressBg)
        progressFill.Name = "Fill"
        progressFill.Size = UDim2.new(0, 0, 1, 0)
        progressFill.Position = UDim2.new(0, 0, 0, 0)
        progressFill.BackgroundColor3 = DS_CFG.Accent
        progressFill.BackgroundTransparency = 0.65
        progressFill.BorderSizePixel = 0
        progressFill.ZIndex = 2
        Instance.new("UICorner", progressFill).CornerRadius = UDim.new(0, 26)

        local fillGrad = Instance.new("UIGradient", progressFill)
        fillGrad.Rotation = 0
        fillGrad.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0.00, 0.3),
            NumberSequenceKeypoint.new(0.70, 0.6),
            NumberSequenceKeypoint.new(1.00, 0.95),
        })

        local iconFrame = Instance.new("Frame", container)
        iconFrame.Name = "IconFrame"
        iconFrame.Size = UDim2.new(0, 36, 0, 36)
        iconFrame.Position = UDim2.new(0, 10, 0.5, -18)
        iconFrame.BackgroundColor3 = DS_CFG.Accent
        iconFrame.BackgroundTransparency = 0.15
        iconFrame.BorderSizePixel = 0
        iconFrame.ZIndex = 5
        Instance.new("UICorner", iconFrame).CornerRadius = UDim.new(0, 10)

        local iconScale = Instance.new("UIScale", iconFrame)
        iconScale.Scale = 1
        DS.iconScale = iconScale

        local iconGrad = Instance.new("UIGradient", iconFrame)
        iconGrad.Rotation = 45
        iconGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(245, 245, 250)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(120, 120, 130)),
        })

        local iconStroke = Instance.new("UIStroke", iconFrame)
        iconStroke.Color = Color3.fromRGB(200, 200, 210)
        iconStroke.Thickness = 1
        iconStroke.Transparency = 0.4

        local iconLabel = Instance.new("TextLabel", iconFrame)
        iconLabel.Name = "Icon"
        iconLabel.Size = UDim2.fromScale(1, 1)
        iconLabel.BackgroundTransparency = 1
        iconLabel.Text = "⚠"
        iconLabel.TextColor3 = Color3.fromRGB(15, 15, 20)
        iconLabel.Font = Enum.Font.GothamBlack
        iconLabel.TextSize = 20
        iconLabel.ZIndex = 6

        local mainText = Instance.new("TextLabel", container)
        mainText.Name = "MainText"
        mainText.Size = UDim2.new(1, -126, 0, 20)
        mainText.Position = UDim2.new(0, 56, 0, 10)
        mainText.BackgroundTransparency = 1
        mainText.Text = "DONT STEAL"
        mainText.TextColor3 = DS_CFG.TextPrimary
        mainText.Font = Enum.Font.GothamBlack
        mainText.TextSize = 15
        mainText.TextXAlignment = Enum.TextXAlignment.Left
        mainText.TextYAlignment = Enum.TextYAlignment.Center
        mainText.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        mainText.TextStrokeTransparency = 0.5
        mainText.ZIndex = 6

        local subText = Instance.new("TextLabel", container)
        subText.Name = "SubText"
        subText.Size = UDim2.new(1, -126, 0, 14)
        subText.Position = UDim2.new(0, 56, 0, 28)
        subText.BackgroundTransparency = 1
        subText.Text = "WAIT BEFORE STEALING"
        subText.TextColor3 = DS_CFG.TextDim
        subText.Font = Enum.Font.GothamMedium
        subText.TextSize = 9
        subText.TextXAlignment = Enum.TextXAlignment.Left
        subText.TextYAlignment = Enum.TextYAlignment.Center
        subText.ZIndex = 6

        local pctText = Instance.new("TextLabel", container)
        pctText.Name = "PctText"
        pctText.Size = UDim2.new(0, 48, 0, 22)
        pctText.Position = UDim2.new(1, -58, 0.5, -11)
        pctText.BackgroundTransparency = 1
        pctText.Text = "0%"
        pctText.TextColor3 = DS_CFG.TextPrimary
        pctText.Font = Enum.Font.GothamBlack
        pctText.TextSize = 14
        pctText.TextXAlignment = Enum.TextXAlignment.Right
        pctText.TextYAlignment = Enum.TextYAlignment.Center
        pctText.ZIndex = 6

        local shimmer = Instance.new("Frame", container)
        shimmer.Name = "Shimmer"
        shimmer.Size = UDim2.new(1, 0, 1, 0)
        shimmer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        shimmer.BackgroundTransparency = 1
        shimmer.BorderSizePixel = 0
        shimmer.ZIndex = 7
        Instance.new("UICorner", shimmer).CornerRadius = UDim.new(0, 26)

        local shimmerGrad = Instance.new("UIGradient", shimmer)
        shimmerGrad.Rotation = 0
        shimmerGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(0.45, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 0, 0)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(0, 0, 0)),
        })
        shimmerGrad.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0.00, 1),
            NumberSequenceKeypoint.new(0.40, 0.85),
            NumberSequenceKeypoint.new(0.50, 1),
            NumberSequenceKeypoint.new(1.00, 1),
        })

        DS.gui = gui
        DS.container = container
        return gui
    end

    local function DS_playEnter()
        local container = DS.container
        if not container then return end

        local targetPos = DS_CFG.Position
        local startPos = UDim2.new(
            targetPos.X.Scale, targetPos.X.Offset,
            targetPos.Y.Scale, targetPos.Y.Offset + DS_CFG.EnterOffsetY
        )

        container.Position = startPos
        container.BackgroundTransparency = 1
        local stroke = container:FindFirstChild("Border")
        if stroke then stroke.Transparency = 1 end
        local glow = container:FindFirstChild("Glow")
        if glow then glow.ImageTransparency = 1 end
        for _, child in ipairs(container:GetDescendants()) do
            if child:IsA("TextLabel") then child.TextTransparency = 1 end
            if child:IsA("Frame") and child.Name == "IconFrame" then
                child.BackgroundTransparency = 1
            end
            if child:IsA("UIStroke") then child.Transparency = 1 end
        end

        if DS.enterTween then DS.enterTween:Cancel() end
        DS.enterTween = TS:Create(
            container,
            TweenInfo.new(DS_CFG.EnterDuration, DS_CFG.EasingStyle, Enum.EasingDirection.Out),
            { Position = targetPos, BackgroundTransparency = 0.05 }
        )
        DS.enterTween:Play()

        TS:Create(container, TweenInfo.new(0.3), {BackgroundTransparency = 0.05}):Play()
        if stroke then
            TS:Create(stroke, TweenInfo.new(0.35), {Transparency = 0.2}):Play()
        end
        if glow then
            TS:Create(glow, TweenInfo.new(0.35), {ImageTransparency = 0.78}):Play()
        end

        task.delay(0.08, function()
            for _, child in ipairs(container:GetDescendants()) do
                if child:IsA("TextLabel") then
                    TS:Create(child, TweenInfo.new(0.3), {TextTransparency = 0}):Play()
                end
                if child:IsA("Frame") and child.Name == "IconFrame" then
                    TS:Create(child, TweenInfo.new(0.3), {BackgroundTransparency = 0.15}):Play()
                end
            end
        end)
    end

    local function DS_playExit(onComplete)
        local container = DS.container
        if not container then return end

        if DS.exitTween then DS.exitTween:Cancel() end

        local targetPos = UDim2.new(
            DS_CFG.Position.X.Scale, DS_CFG.Position.X.Offset,
            DS_CFG.Position.Y.Scale, DS_CFG.Position.Y.Offset + DS_CFG.ExitOffsetY
        )

        for _, child in ipairs(container:GetDescendants()) do
            if child:IsA("TextLabel") then
                TS:Create(child, TweenInfo.new(0.2), {TextTransparency = 1}):Play()
            end
            if child:IsA("Frame") and child.Name == "IconFrame" then
                TS:Create(child, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
            end
            if child:IsA("UIStroke") then
                TS:Create(child, TweenInfo.new(0.2), {Transparency = 1}):Play()
            end
        end

        local stroke = container:FindFirstChild("Border")
        if stroke then
            TS:Create(stroke, TweenInfo.new(0.2), {Transparency = 1}):Play()
        end
        local glow = container:FindFirstChild("Glow")
        if glow then
            TS:Create(glow, TweenInfo.new(0.2), {ImageTransparency = 1}):Play()
        end

        DS.exitTween = TS:Create(
            container,
            TweenInfo.new(DS_CFG.ExitDuration, DS_CFG.EasingStyleExit, Enum.EasingDirection.In),
            { Position = targetPos, BackgroundTransparency = 1 }
        )
        DS.exitTween:Play()
        DS.exitTween.Completed:Connect(function()
            if onComplete then onComplete() end
        end)
    end

    local function DS_setFilling(progress)
        local container = DS.container
        if not container then return end

        local progressFill = container:FindFirstChild("ProgressBg")
        progressFill = progressFill and progressFill:FindFirstChild("Fill")
        local mainText = container:FindFirstChild("MainText")
        local subText = container:FindFirstChild("SubText")
        local pctText = container:FindFirstChild("PctText")
        local stroke = container:FindFirstChild("Border")
        local iconFrame = container:FindFirstChild("IconFrame")
        local glow = container:FindFirstChild("Glow")

        if progressFill then progressFill.Size = UDim2.new(progress, 0, 1, 0) end
        if pctText then pctText.Text = string.format("%d%%", math.floor(progress * 100)) end
        if mainText then
            mainText.Text = "DONT STEAL"
            mainText.TextColor3 = DS_CFG.TextPrimary
        end
        if subText then
            subText.Text = "WAIT BEFORE STEALING"
            subText.TextColor3 = DS_CFG.TextDim
        end
        if pctText then pctText.TextColor3 = DS_CFG.TextPrimary end
        if progressFill then
            progressFill.BackgroundColor3 = DS_CFG.Accent
            progressFill.BackgroundTransparency = 0.65
        end
        if stroke then
            stroke.Color = DS_CFG.Stroke
            stroke.Transparency = 0.2
        end
        if iconFrame then
            iconFrame.BackgroundColor3 = DS_CFG.Accent
            iconFrame.BackgroundTransparency = 0.15
            local icon = iconFrame:FindFirstChild("Icon")
            if icon then icon.Text = "⚠" end
        end
        if glow then glow.ImageColor3 = DS_CFG.Accent end
    end

    local function DS_setReady()
        local container = DS.container
        if not container then return end

        local progressFill = container:FindFirstChild("ProgressBg")
        progressFill = progressFill and progressFill:FindFirstChild("Fill")
        local mainText = container:FindFirstChild("MainText")
        local subText = container:FindFirstChild("SubText")
        local pctText = container:FindFirstChild("PctText")
        local stroke = container:FindFirstChild("Border")
        local iconFrame = container:FindFirstChild("IconFrame")
        local glow = container:FindFirstChild("Glow")

        if progressFill then
            progressFill.Size = UDim2.new(1, 0, 1, 0)
            progressFill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            progressFill.BackgroundTransparency = 0.35
        end
        if mainText then
            mainText.Text = "STEAL!"
            mainText.TextColor3 = Color3.fromRGB(255, 255, 255)
        end
        if subText then
            subText.Text = "YOU CAN STEAL NOW"
            subText.TextColor3 = Color3.fromRGB(220, 220, 225)
        end
        if pctText then
            pctText.Text = "100%"
            pctText.TextColor3 = Color3.fromRGB(255, 255, 255)
        end
        if stroke then
            stroke.Color = Color3.fromRGB(255, 255, 255)
            stroke.Transparency = 0.05
        end
        if iconFrame then
            iconFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            iconFrame.BackgroundTransparency = 0.1
            local icon = iconFrame:FindFirstChild("Icon")
            if icon then icon.Text = "✓" end
        end
        if glow then glow.ImageColor3 = Color3.fromRGB(255, 255, 255) end
    end

    local function DS_reset()
        DS.phase = "idle"
        DS.phaseStart = 0
        DS.startedForCurrentCarry = false
        if DS.gui then DS.gui.Enabled = false end
    end

    RunService.Heartbeat:Connect(function(dt)
        if not CleanHubShowE01Warning then
            if DS.gui and DS.gui.Enabled then
                DS.gui.Enabled = false
            end
            DS_reset()
            return
        end

        local carrying = DS_isCarrying()
        local now = tick()

        if carrying and not DS.lastCarrying then
            DS.startedForCurrentCarry = false
            DS.phase = "idle"
        end

        if not carrying and DS.lastCarrying then
            DS_reset()
        end
        DS.lastCarrying = carrying

        if not carrying then
            return
        end

        if not DS.startedForCurrentCarry then
            DS.startedForCurrentCarry = true
            DS_createGui()
            DS.gui.Enabled = true
            DS.phase = "entering"
            DS.phaseStart = now
            DS_playEnter()
        end

        if not DS.container then return end
        local elapsed = now - DS.phaseStart

        if DS_CFG.IconPulseEnabled and DS.iconScale then
            DS.pulseTime = DS.pulseTime + dt * DS_CFG.IconPulseSpeed
            local boost = (DS.phase == "ready") and DS_CFG.IconPulseReadyBoost or 1
            local sinVal = (math.sin(DS.pulseTime) + 1) * 0.5
            local baseScale = DS_CFG.IconPulseMinScale
                + sinVal * (DS_CFG.IconPulseMaxScale - DS_CFG.IconPulseMinScale)
            local targetScale = baseScale * boost
            DS.iconScale.Scale = DS.iconScale.Scale
                + (targetScale - DS.iconScale.Scale) * math.min(dt * 12, 1)
        end

        if DS.phase == "entering" then
            if elapsed >= DS_CFG.EnterDuration then
                DS.phase = "filling"
                DS.phaseStart = now
            end
        end

        if DS.phase == "filling" then
            local progress = math.clamp(elapsed / DS_CFG.WarningDuration, 0, 1)
            DS_setFilling(progress)

            local glow = DS.container:FindFirstChild("Glow")
            if glow then
                glow.ImageTransparency = 0.78 - progress * 0.15
            end

            if progress >= 1 then
                DS.phase = "ready"
                DS.phaseStart = now
                DS_setReady()
            end
        end

        if DS.phase == "ready" then
            local glow = DS.container:FindFirstChild("Glow")
            if glow then
                local pulse = (math.sin(tick() * 6) + 1) * 0.5
                glow.ImageTransparency = 0.5 - pulse * 0.3
            end

            if elapsed >= DS_CFG.StealHoldTime then
                DS.phase = "exiting"
                DS.phaseStart = now
                DS_playExit(function()
                    DS.phase = "idle"
                    DS.phaseStart = 0
                    if DS.gui then DS.gui.Enabled = false end
                end)
            end
        end

        local shimmer = DS.container:FindFirstChild("Shimmer")
        if shimmer then
            local shimmerGrad = shimmer:FindFirstChildOfClass("UIGradient")
            if shimmerGrad then
                DS.shimmerOffset = (DS.shimmerOffset + dt * 0.6) % 1
                shimmerGrad.Offset = Vector2.new(DS.shimmerOffset * 2 - 0.5, 0)
            end
        end
    end)
end
-- =====================================================================
-- X-RAY BRAINROT
-- =====================================================================
local function brainrotXRayLoadNames()
    if brainrotXRayState.names then return brainrotXRayState.names end
    local names = {}
    pcall(function()
        local datas = ReplicatedStorage:FindFirstChild("Datas")
        local animals = datas and datas:FindFirstChild("Animals")
        if animals and animals:IsA("ModuleScript") then
            for k in pairs(require(animals)) do names[k] = true end
        end
    end)
    brainrotXRayState.names = names
    return names
end

local function brainrotXRayIsHitbox(o)
    local n = string.lower(o.Name)
    return string.find(n,"hit",1,true) or string.find(n,"target",1,true) or string.find(n,"box",1,true)
        or string.find(n,"root",1,true) or string.find(n,"collect",1,true) or string.find(n,"prompt",1,true)
end

local function brainrotXRayApplyOne(o)
    if not (o:IsA("BasePart") or o:IsA("Decal") or o:IsA("Texture")) then return end
    local orig = brainrotXRayState.saved[o]
    if orig == nil then
        orig = o.Transparency
        if orig > 0.5 and orig < 0.99 and o:IsA("BasePart") and brainrotXRayIsHitbox(o) then orig = 1 end
        brainrotXRayState.saved[o] = orig
    end
    if orig < 0.5 and o.Transparency ~= brainrotXRayTrans then o.Transparency = brainrotXRayTrans end
end

local function brainrotXRayApplyModel(model)
    for _, o in ipairs(model:GetDescendants()) do brainrotXRayApplyOne(o) end
end

local function brainrotXRayAncestor(inst)
    local p = inst.Parent
    local names = brainrotXRayState.names
    for _ = 1,5 do
        if not p or p == Workspace then return nil end
        if p:IsA("Model") and names and names[p.Name] then return p end
        p = p.Parent
    end
    return nil
end

local function brainrotXRayStop()
    brainrotXRayEnabled = false
    for _, c in ipairs(brainrotXRayState.conns) do pcall(function() c:Disconnect() end) end
    brainrotXRayState.conns = {}
    brainrotXRayState.scanId += 1
    local snapshot = brainrotXRayState.saved
    brainrotXRayState.saved = {}
    for o, orig in pairs(snapshot) do
        pcall(function() if o and o.Parent then o.Transparency = orig end end)
    end
end

local function brainrotXRayStart()
    if brainrotXRayEnabled then return end
    brainrotXRayEnabled = true
    brainrotXRayState.scanId += 1
    local myScan = brainrotXRayState.scanId
    local names = brainrotXRayLoadNames()
    task.spawn(function()
        local n = 0
        for _, d in ipairs(Workspace:GetDescendants()) do
            if brainrotXRayState.scanId ~= myScan or not brainrotXRayEnabled then return end
            if d:IsA("Model") and names[d.Name] then brainrotXRayApplyModel(d) end
            n += 1
            if n % 500 == 0 then task.wait() end
        end
    end)
    table.insert(brainrotXRayState.conns, Workspace.DescendantAdded:Connect(function(inst)
        if not brainrotXRayEnabled then return end
        if inst:IsA("Model") then
            if names[inst.Name] then task.defer(function() if brainrotXRayEnabled and inst.Parent then brainrotXRayApplyModel(inst) end end) end
        elseif inst:IsA("BasePart") or inst:IsA("Decal") or inst:IsA("Texture") then
            if brainrotXRayAncestor(inst) then brainrotXRayApplyOne(inst) end
        end
    end))
end

local function setBrainrotXRay(on)
    if on then brainrotXRayStart() else brainrotXRayStop() end
    brainrotXRayEnabled = on == true
    saveAllSettings()
end

local function setBrainrotXRayTransparency(v)
    brainrotXRayTrans = _clamp(tonumber(v) or 0.5, 0, 1)
    for o, orig in pairs(brainrotXRayState.saved) do
        if o and o.Parent and orig < 0.5 then o.Transparency = brainrotXRayTrans end
    end
end

_G.BrainrotXRayStop = brainrotXRayStop
_G.BrainrotXRayStart = brainrotXRayStart
_G.BrainrotXRaySet = setBrainrotXRay
_G.BrainrotXRaySetTransparency = setBrainrotXRayTransparency

local function northSafeNotify(text)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = "DRAKO HUB SAFE MODE",
            Text = tostring(text),
            Duration = 3,
        })
    end)
end


local visualPage = contentPages["Visual"]

    mkSect(visualPage, "Interface")
    do
        local row = mkRow(visualPage, 42)
        mkLabel(row, "Background")
        local options = {
    "None",
    "Background 1",
    "Background 2",
    "Background 3",
    "Background 4",
    "Background 5"
}

backgroundSelectorLabel = mkSelector(row, backgroundMode, options, function(direction, updateLabel)
    local current = table.find(options, backgroundMode) or 2
    local nextIndex = current + direction

    if nextIndex < 1 then
        nextIndex = #options
    elseif nextIndex > #options then
        nextIndex = 1
    end

    applyBackgroundMode(options[nextIndex])
    updateLabel(backgroundMode)
    task.defer(function() pcall(saveAllSettings) end)
end)

applyBackgroundMode(backgroundMode)
    end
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
        mkLabel(row, "Skin Changer")

        local openBtn = Instance.new("TextButton", row)
        openBtn.Size = UDim2.new(0, 64, 0, 26)
        openBtn.Position = UDim2.new(1, -72, 0.5, -13)
        openBtn.BackgroundColor3 = Color3.fromRGB(235,235,238)
        openBtn.BackgroundTransparency = 0.05
        openBtn.BorderSizePixel = 0
        openBtn.AutoButtonColor = false
        openBtn.Text = "OPEN"
        openBtn.TextColor3 = Color3.fromRGB(20,20,22)
        openBtn.Font = Enum.Font.GothamBlack
        openBtn.TextSize = 9
        openBtn.ZIndex = 9
        Instance.new("UICorner", openBtn).CornerRadius = UDim.new(0, 7)

        openBtn.MouseEnter:Connect(function()
            TS:Create(openBtn, TweenInfo.new(0.12), {
                BackgroundColor3 = Color3.fromRGB(255,255,255)
            }):Play()
        end)
        openBtn.MouseLeave:Connect(function()
            TS:Create(openBtn, TweenInfo.new(0.12), {
                BackgroundColor3 = Color3.fromRGB(235,235,238)
            }):Play()
        end)

        openBtn.MouseButton1Click:Connect(function()
            if _G.NorthOpenSkinChanger then
                pcall(_G.NorthOpenSkinChanger)
            end
        end)
    end

    do
        setBaseSkinVisual = mkToggle(visualPage, "Base Skin", function(on)
            if on then
                if _G.BaseSkinStart then pcall(_G.BaseSkinStart) end
                baseSkinEnabled = true
            else
                if _G.BaseSkinStop then pcall(_G.BaseSkinStop) end
                baseSkinEnabled = false
            end
            task.defer(function() pcall(saveAllSettings, true) end)
        end)
        if setBaseSkinVisual then
            setBaseSkinVisual((_G.BaseSkinRunning == true) or (baseSkinEnabled == true))
        end
    end

    do
        setBrainrotXRayVisual = mkToggle(visualPage, "X-Ray Brainrot", function(on)
            setBrainrotXRay(on)
            brainrotXRayEnabled = on == true
            task.defer(function() pcall(saveAllSettings, true) end)
        end)
        if setBrainrotXRayVisual then setBrainrotXRayVisual(brainrotXRayEnabled) end
    end

        do
        local row = mkRow(visualPage, 42)
        mkLabel(row, "Black Ping Lagger")

        local openBtn = Instance.new("TextButton", row)
        openBtn.Size = UDim2.new(0, 64, 0, 26)
        openBtn.Position = UDim2.new(1, -72, 0.5, -13)
        openBtn.BackgroundColor3 = Color3.fromRGB(235,235,238)
        openBtn.BorderSizePixel = 0
        openBtn.AutoButtonColor = false
        openBtn.Text = "OPEN"
        openBtn.TextColor3 = Color3.fromRGB(20,20,22)
        openBtn.Font = Enum.Font.GothamBlack
        openBtn.TextSize = 9
        openBtn.ZIndex = 9
        Instance.new("UICorner", openBtn).CornerRadius = UDim.new(0, 7)

        openBtn.MouseEnter:Connect(function()
            TS:Create(openBtn, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(255,255,255)}):Play()
        end)
        openBtn.MouseLeave:Connect(function()
            TS:Create(openBtn, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(235,235,238)}):Play()
        end)

        -- ============================================================
        -- BLACK PING LAGGER (integrado, tema monocromático)
        -- ============================================================
        local function openBlackPingLagger()
            local existing = pgui:FindFirstChild("BlackPingLaggerGui")
            if existing then
                existing.Enabled = not existing.Enabled
                return
            end

            local BPL_CFG_FILE = "northpingLagger_Config.json"
            local BPL_DEFAULT = {
                power = 100000,
                interval = 0.125,
                keybindKb = "F",
                keybindGp = "ButtonR2",
                autoBrainrot = true,
            }
            local bplCfg = {
                power = BPL_DEFAULT.power,
                interval = BPL_DEFAULT.interval,
                keybindKb = BPL_DEFAULT.keybindKb,
                keybindGp = BPL_DEFAULT.keybindGp,
                autoBrainrot = BPL_DEFAULT.autoBrainrot,
            }

            local function bplResolveKb(name)
                if not name or name == "" or name == "None" then return nil end
                local ok, val = pcall(function() return Enum.KeyCode[name] end)
                return (ok and val) or nil
            end

            local function bplSaveConfig()
                local ok, encoded = pcall(function() return HS:JSONEncode(bplCfg) end)
                if ok and encoded and writefile then
                    pcall(writefile, BPL_CFG_FILE, encoded)
                end
            end

            local function bplLoadConfig()
                if not (isfile and readfile and isfile(BPL_CFG_FILE)) then return end
                local ok, data = pcall(function() return HS:JSONDecode(readfile(BPL_CFG_FILE)) end)
                if not ok or type(data) ~= "table" then return end
                bplCfg.power = tonumber(data.power) or BPL_DEFAULT.power
                bplCfg.interval = tonumber(data.interval) or BPL_DEFAULT.interval
                bplCfg.keybindKb = type(data.keybindKb) == "string" and data.keybindKb or BPL_DEFAULT.keybindKb
                bplCfg.keybindGp = type(data.keybindGp) == "string" and data.keybindGp or BPL_DEFAULT.keybindGp
                bplCfg.autoBrainrot = type(data.autoBrainrot) == "boolean" and data.autoBrainrot or BPL_DEFAULT.autoBrainrot
            end

            bplLoadConfig()

            -- Colores monocromáticos adaptados al tema del hub
            local BPL_C = {
                bg      = Color3.fromRGB(18, 18, 22),
                panel   = Color3.fromRGB(22, 22, 26),
                card    = Color3.fromRGB(28, 28, 33),
                header  = Color3.fromRGB(24, 24, 28),
                accent  = Color3.fromRGB(60, 60, 68),
                white   = Color3.fromRGB(245, 245, 248),
                dim     = Color3.fromRGB(150, 150, 160),
                green   = Color3.fromRGB(100, 200, 130),
                yellow  = Color3.fromRGB(210, 180, 80),
                red     = Color3.fromRGB(220, 90, 90),
                waiting = Color3.fromRGB(210, 170, 80),
                inputBg = Color3.fromRGB(15, 15, 18),
                text    = Color3.fromRGB(240, 240, 245),
                textDim = Color3.fromRGB(140, 140, 150),
            }

            local screen = Instance.new("ScreenGui")
            screen.Name = "northPingLaggerGui"
            screen.ResetOnSpawn = false
            screen.DisplayOrder = 90
            screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            pcall(function() if syn and syn.protect_gui then syn.protect_gui(screen) end end)
            local okP = pcall(function() screen.Parent = game:GetService("CoreGui") end)
            if not okP then screen.Parent = pgui end

            local function tw(obj, props, t)
                TS:Create(obj, TweenInfo.new(t or 0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
            end

            local function makeDraggable(frame)
                local dragging, dragStart, startPos
                frame.InputBegan:Connect(function(i)
                    if i.UserInputType == Enum.UserInputType.MouseButton1
                    or i.UserInputType == Enum.UserInputType.Touch then
                        dragging = true
                        dragStart = i.Position
                        startPos = frame.Position
                        i.Changed:Connect(function()
                            if i.UserInputState == Enum.UserInputState.End then dragging = false end
                        end)
                    end
                end)
                frame.InputChanged:Connect(function(i)
                    if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement
                                  or i.UserInputType == Enum.UserInputType.Touch) then
                        local d = i.Position - dragStart
                        frame.Position = UDim2.new(
                            startPos.X.Scale, startPos.X.Offset + d.X,
                            startPos.Y.Scale, startPos.Y.Offset + d.Y)
                    end
                end)
            end

            local function isGamepad(kc)
                local n = kc.Name
                return n:sub(1,6)=="Button" or n:sub(1,10)=="Thumbstick"
                    or n:sub(1,4)=="DPad" or n=="ButtonSelect" or n=="ButtonStart"
            end

            local BLACKLISTED = {
                [Enum.KeyCode.Escape] = true,
                [Enum.KeyCode.LeftControl] = true,
                [Enum.KeyCode.Unknown] = true,
            }

            -- Variables de estado
            local bplActive = false
            local bplListeningFor = nil
            local bplRemote = nil
            local bplBrainrotMode = false
            local bplLastBrainrotState = false
            local bplManualOverride = false

            -- MAIN WINDOW
            local MAIN_W, MAIN_H = 210, 88

            local mainFrame = Instance.new("Frame")
            mainFrame.Name = "MainFrame"
            mainFrame.Size = UDim2.new(0, MAIN_W, 0, MAIN_H)
            mainFrame.Position = UDim2.new(0.5, -MAIN_W/2, 0.5, -MAIN_H/2)
            mainFrame.BackgroundColor3 = BPL_C.bg
            mainFrame.BorderSizePixel = 0
            mainFrame.Active = true
            mainFrame.Parent = screen
            Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 12)

            local mainStroke = Instance.new("UIStroke", mainFrame)
            mainStroke.Color = Color3.fromRGB(70, 70, 80)
            mainStroke.Thickness = 1
            mainStroke.Transparency = 0.4

            makeDraggable(mainFrame)

            local header = Instance.new("Frame", mainFrame)
            header.Size = UDim2.new(1, 0, 0, 32)
            header.BackgroundColor3 = BPL_C.header
            header.BorderSizePixel = 0
            header.ZIndex = 2
            Instance.new("UICorner", header).CornerRadius = UDim.new(0, 12)

            local titleLbl = Instance.new("TextLabel", header)
            titleLbl.Size = UDim2.new(1, -70, 1, 0)
            titleLbl.Position = UDim2.new(0, 10, 0, 0)
            titleLbl.BackgroundTransparency = 1
            titleLbl.Text = "DRAKO HUB PING LAGGER"
            titleLbl.TextColor3 = BPL_C.text
            titleLbl.Font = Enum.Font.GothamBlack
            titleLbl.TextSize = 9
            titleLbl.TextXAlignment = Enum.TextXAlignment.Left
            titleLbl.ZIndex = 3

            local statusPill = Instance.new("Frame", header)
            statusPill.Size = UDim2.new(0, 40, 0, 16)
            statusPill.Position = UDim2.new(1, -82, 0.5, -8)
            statusPill.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
            statusPill.BorderSizePixel = 0
            statusPill.ZIndex = 3
            Instance.new("UICorner", statusPill).CornerRadius = UDim.new(1, 0)

            local statusLbl = Instance.new("TextLabel", statusPill)
            statusLbl.Size = UDim2.new(1, 0, 1, 0)
            statusLbl.BackgroundTransparency = 1
            statusLbl.Text = "OFF"
            statusLbl.TextColor3 = BPL_C.red
            statusLbl.Font = Enum.Font.GothamBlack
            statusLbl.TextSize = 8
            statusLbl.ZIndex = 4

            local settingsEmojiBtn = Instance.new("TextButton", header)
            settingsEmojiBtn.Size = UDim2.new(0, 24, 0, 24)
            settingsEmojiBtn.Position = UDim2.new(1, -28, 0.5, -12)
            settingsEmojiBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
            settingsEmojiBtn.BorderSizePixel = 0
            settingsEmojiBtn.AutoButtonColor = false
            settingsEmojiBtn.Text = "⚙"
            settingsEmojiBtn.TextColor3 = BPL_C.text
            settingsEmojiBtn.Font = Enum.Font.GothamBlack
            settingsEmojiBtn.TextSize = 14
            settingsEmojiBtn.ZIndex = 23
            Instance.new("UICorner", settingsEmojiBtn).CornerRadius = UDim.new(0, 6)
            settingsEmojiBtn.MouseEnter:Connect(function() tw(settingsEmojiBtn, {BackgroundColor3 = BPL_C.accent}, 0.1) end)
            settingsEmojiBtn.MouseLeave:Connect(function() tw(settingsEmojiBtn, {BackgroundColor3 = Color3.fromRGB(40, 40, 45)}, 0.1) end)

            local activateBtn = Instance.new("TextButton", mainFrame)
            activateBtn.Size = UDim2.new(1, -16, 0, 30)
            activateBtn.Position = UDim2.new(0, 8, 0, 40)
            activateBtn.BackgroundColor3 = BPL_C.card
            activateBtn.BorderSizePixel = 0
            activateBtn.AutoButtonColor = false
            activateBtn.Text = ""
            activateBtn.ZIndex = 3
            Instance.new("UICorner", activateBtn).CornerRadius = UDim.new(0, 8)

            local activateLbl = Instance.new("TextLabel", activateBtn)
            activateLbl.Size = UDim2.new(1, 0, 1, 0)
            activateLbl.BackgroundTransparency = 1
            activateLbl.Text = "ACTIVATE"
            activateLbl.TextColor3 = BPL_C.text
            activateLbl.Font = Enum.Font.GothamBlack
            activateLbl.TextSize = 11
            activateLbl.ZIndex = 5

            -- SETTINGS PANEL
            local SET_W, SET_H = 220, 340

            local settingsFrame = Instance.new("Frame")
            settingsFrame.Name = "SettingsPanel"
            settingsFrame.Size = UDim2.new(0, SET_W, 0, SET_H)
            settingsFrame.Position = UDim2.new(0.5, -SET_W/2, 0.5, 60)
            settingsFrame.BackgroundColor3 = BPL_C.panel
            settingsFrame.BorderSizePixel = 0
            settingsFrame.Active = true
            settingsFrame.ClipsDescendants = true
            settingsFrame.Visible = false
            settingsFrame.ZIndex = 20
            settingsFrame.Parent = screen
            Instance.new("UICorner", settingsFrame).CornerRadius = UDim.new(0, 12)
            local setStroke = Instance.new("UIStroke", settingsFrame)
            setStroke.Color = Color3.fromRGB(70, 70, 80)
            setStroke.Thickness = 1
            setStroke.Transparency = 0.4

            makeDraggable(settingsFrame)

            local setHeader = Instance.new("Frame", settingsFrame)
            setHeader.Size = UDim2.new(1, 0, 0, 32)
            setHeader.BackgroundColor3 = BPL_C.header
            setHeader.BorderSizePixel = 0
            setHeader.ZIndex = 21
            Instance.new("UICorner", setHeader).CornerRadius = UDim.new(0, 12)

            local setTitle = Instance.new("TextLabel", setHeader)
            setTitle.Size = UDim2.new(1, -80, 1, 0)
            setTitle.Position = UDim2.new(0, 10, 0, 0)
            setTitle.BackgroundTransparency = 1
            setTitle.Text = "Settings"
            setTitle.TextColor3 = BPL_C.text
            setTitle.Font = Enum.Font.GothamBlack
            setTitle.TextSize = 11
            setTitle.TextXAlignment = Enum.TextXAlignment.Left
            setTitle.ZIndex = 22

            local setCloseBtn = Instance.new("TextButton", setHeader)
            setCloseBtn.Size = UDim2.new(0, 24, 0, 24)
            setCloseBtn.Position = UDim2.new(1, -28, 0.5, -12)
            setCloseBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
            setCloseBtn.BorderSizePixel = 0
            setCloseBtn.AutoButtonColor = false
            setCloseBtn.Text = "X"
            setCloseBtn.TextColor3 = BPL_C.text
            setCloseBtn.Font = Enum.Font.GothamBlack
            setCloseBtn.TextSize = 11
            setCloseBtn.ZIndex = 23
            Instance.new("UICorner", setCloseBtn).CornerRadius = UDim.new(0, 6)
            setCloseBtn.MouseEnter:Connect(function() tw(setCloseBtn, {BackgroundColor3 = Color3.fromRGB(80, 40, 40)}, 0.1) end)
            setCloseBtn.MouseLeave:Connect(function() tw(setCloseBtn, {BackgroundColor3 = Color3.fromRGB(40, 40, 45)}, 0.1) end)

            local function mkInputRow(yPos, labelText, getValue, onConfirm)
                local row = Instance.new("Frame", settingsFrame)
                row.Size = UDim2.new(1, -16, 0, 34)
                row.Position = UDim2.new(0, 8, 0, yPos)
                row.BackgroundColor3 = BPL_C.card
                row.BorderSizePixel = 0
                row.ZIndex = 21
                Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)

                local lbl = Instance.new("TextLabel", row)
                lbl.Size = UDim2.new(0.45, 0, 1, 0)
                lbl.Position = UDim2.new(0, 10, 0, 0)
                lbl.BackgroundTransparency = 1
                lbl.Text = labelText
                lbl.TextColor3 = BPL_C.text
                lbl.Font = Enum.Font.GothamBold
                lbl.TextSize = 10
                lbl.TextXAlignment = Enum.TextXAlignment.Left
                lbl.ZIndex = 22

                local box = Instance.new("TextBox", row)
                box.Size = UDim2.new(0, 64, 0, 24)
                box.Position = UDim2.new(1, -72, 0.5, -12)
                box.BackgroundColor3 = BPL_C.inputBg
                box.BorderSizePixel = 0
                box.Text = tostring(getValue())
                box.TextColor3 = BPL_C.text
                box.Font = Enum.Font.GothamBold
                box.TextSize = 11
                box.ClearTextOnFocus = false
                box.ZIndex = 23
                Instance.new("UICorner", box).CornerRadius = UDim.new(0, 6)
                local boxStroke = Instance.new("UIStroke", box)
                boxStroke.Color = Color3.fromRGB(60, 60, 70)
                boxStroke.Thickness = 1
                boxStroke.Transparency = 0.4

                box.Focused:Connect(function() tw(boxStroke, {Color = getThemeColor(), Transparency = 0}, 0.12) end)
                box.FocusLost:Connect(function()
                    tw(boxStroke, {Color = Color3.fromRGB(60, 60, 70), Transparency = 0.4}, 0.12)
                    local n = tonumber(box.Text)
                    if n then
                        onConfirm(n)
                        box.Text = tostring(getValue())
                        bplSaveConfig()
                    else
                        box.Text = tostring(getValue())
                    end
                end)

                return box
            end

            local kbBindBtn, gpBindBtn

            local function updateKbLabels()
                if kbBindBtn then
                    if bplListeningFor == "kb" then
                        kbBindBtn.Text = "Press..."
                        kbBindBtn.TextColor3 = BPL_C.waiting
                    else
                        kbBindBtn.Text = bplCfg.keybindKb ~= "" and bplCfg.keybindKb or "None"
                        kbBindBtn.TextColor3 = BPL_C.text
                    end
                end
                if gpBindBtn then
                    if bplListeningFor == "gp" then
                        gpBindBtn.Text = "Press..."
                        gpBindBtn.TextColor3 = BPL_C.waiting
                    else
                        gpBindBtn.Text = bplCfg.keybindGp ~= "" and bplCfg.keybindGp or "None"
                        gpBindBtn.TextColor3 = BPL_C.text
                    end
                end
            end

            local function mkKeybindRow(yPos, labelText, which)
                local row = Instance.new("Frame", settingsFrame)
                row.Size = UDim2.new(1, -16, 0, 34)
                row.Position = UDim2.new(0, 8, 0, yPos)
                row.BackgroundColor3 = BPL_C.card
                row.BorderSizePixel = 0
                row.ZIndex = 21
                Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)

                local lbl = Instance.new("TextLabel", row)
                lbl.Size = UDim2.new(0.4, 0, 1, 0)
                lbl.Position = UDim2.new(0, 10, 0, 0)
                lbl.BackgroundTransparency = 1
                lbl.Text = labelText
                lbl.TextColor3 = BPL_C.text
                lbl.Font = Enum.Font.GothamBold
                lbl.TextSize = 10
                lbl.TextXAlignment = Enum.TextXAlignment.Left
                lbl.ZIndex = 22

                local bindBtn = Instance.new("TextButton", row)
                bindBtn.Size = UDim2.new(0, 72, 0, 24)
                bindBtn.Position = UDim2.new(1, -88, 0.5, -12)
                bindBtn.BackgroundColor3 = BPL_C.inputBg
                bindBtn.BorderSizePixel = 0
                bindBtn.AutoButtonColor = false
                bindBtn.Font = Enum.Font.GothamBold
                bindBtn.TextSize = 9
                bindBtn.TextColor3 = BPL_C.text
                bindBtn.ZIndex = 23
                bindBtn.Text = which == "kb" and bplCfg.keybindKb or bplCfg.keybindGp
                Instance.new("UICorner", bindBtn).CornerRadius = UDim.new(0, 6)
                local bindStroke = Instance.new("UIStroke", bindBtn)
                bindStroke.Color = Color3.fromRGB(60, 60, 70)
                bindStroke.Thickness = 1
                bindStroke.Transparency = 0.4

                bindBtn.MouseEnter:Connect(function() tw(bindBtn, {BackgroundColor3 = BPL_C.accent}, 0.1) end)
                bindBtn.MouseLeave:Connect(function() tw(bindBtn, {BackgroundColor3 = BPL_C.inputBg}, 0.1) end)

                bindBtn.MouseButton1Click:Connect(function()
                    bplListeningFor = (bplListeningFor == which) and nil or which
                    updateKbLabels()
                end)

                local clearBtn = Instance.new("TextButton", row)
                clearBtn.Size = UDim2.new(0, 24, 0, 24)
                clearBtn.Position = UDim2.new(1, -28, 0.5, -12)
                clearBtn.BackgroundColor3 = Color3.fromRGB(60, 30, 30)
                clearBtn.BorderSizePixel = 0
                clearBtn.AutoButtonColor = false
                clearBtn.Text = "X"
                clearBtn.TextColor3 = BPL_C.red
                clearBtn.Font = Enum.Font.GothamBlack
                clearBtn.TextSize = 10
                clearBtn.ZIndex = 23
                Instance.new("UICorner", clearBtn).CornerRadius = UDim.new(0, 6)
                clearBtn.MouseEnter:Connect(function() tw(clearBtn, {BackgroundColor3 = Color3.fromRGB(90, 40, 40)}, 0.1) end)
                clearBtn.MouseLeave:Connect(function() tw(clearBtn, {BackgroundColor3 = Color3.fromRGB(60, 30, 30)}, 0.1) end)

                clearBtn.MouseButton1Click:Connect(function()
                    if bplListeningFor == which then bplListeningFor = nil end
                    if which == "kb" then bplCfg.keybindKb = "None" else bplCfg.keybindGp = "None" end
                    updateKbLabels()
                    bplSaveConfig()
                end)

                if which == "kb" then kbBindBtn = bindBtn end
                if which == "gp" then gpBindBtn = bindBtn end

                return bindBtn
            end

            local autoBrainrotBtn

            local function createBrainrotRow(yPos)
                local row = Instance.new("Frame", settingsFrame)
                row.Size = UDim2.new(1, -16, 0, 34)
                row.Position = UDim2.new(0, 8, 0, yPos)
                row.BackgroundColor3 = BPL_C.card
                row.BorderSizePixel = 0
                row.ZIndex = 21
                Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)

                local lbl = Instance.new("TextLabel", row)
                lbl.Size = UDim2.new(0.7, 0, 1, 0)
                lbl.Position = UDim2.new(0, 10, 0, 0)
                lbl.BackgroundTransparency = 1
                lbl.Text = "Auto Brainrot"
                lbl.TextColor3 = BPL_C.text
                lbl.Font = Enum.Font.GothamBold
                lbl.TextSize = 10
                lbl.TextXAlignment = Enum.TextXAlignment.Left
                lbl.ZIndex = 22

                local toggleBtn = Instance.new("TextButton", row)
                toggleBtn.Size = UDim2.new(0, 50, 0, 24)
                toggleBtn.Position = UDim2.new(1, -58, 0.5, -12)
                toggleBtn.BackgroundColor3 = bplCfg.autoBrainrot and BPL_C.green or Color3.fromRGB(60, 40, 40)
                toggleBtn.BorderSizePixel = 0
                toggleBtn.AutoButtonColor = false
                toggleBtn.Text = bplCfg.autoBrainrot and "ON" or "OFF"
                toggleBtn.TextColor3 = BPL_C.text
                toggleBtn.Font = Enum.Font.GothamBlack
                toggleBtn.TextSize = 9
                toggleBtn.ZIndex = 23
                Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(1, 0)

                toggleBtn.MouseButton1Click:Connect(function()
                    bplCfg.autoBrainrot = not bplCfg.autoBrainrot
                    toggleBtn.Text = bplCfg.autoBrainrot and "ON" or "OFF"
                    tw(toggleBtn, {BackgroundColor3 = bplCfg.autoBrainrot and BPL_C.green or Color3.fromRGB(60, 40, 40)}, 0.15)
                    bplSaveConfig()
                end)

                autoBrainrotBtn = toggleBtn
                return toggleBtn
            end

            local Y = 36
            local GAP = 6

            local powerBox = mkInputRow(Y, "Power", function() return bplCfg.power end, function(v)
                bplCfg.power = math.max(1, v)
            end)
            Y = Y + 34 + GAP

            local intervalBox = mkInputRow(Y, "Delay (secs)", function() return bplCfg.interval end, function(v)
                bplCfg.interval = math.max(0.01, v)
            end)
            Y = Y + 34 + GAP

            createBrainrotRow(Y)
            Y = Y + 34 + GAP

            local kbSectLbl = Instance.new("TextLabel", settingsFrame)
            kbSectLbl.Size = UDim2.new(1, -16, 0, 16)
            kbSectLbl.Position = UDim2.new(0, 8, 0, Y)
            kbSectLbl.BackgroundTransparency = 1
            kbSectLbl.Text = "KEYBINDS"
            kbSectLbl.TextColor3 = BPL_C.textDim
            kbSectLbl.Font = Enum.Font.GothamBold
            kbSectLbl.TextSize = 8
            kbSectLbl.TextXAlignment = Enum.TextXAlignment.Left
            kbSectLbl.ZIndex = 21
            Y = Y + 16

            mkKeybindRow(Y, "Keyboard", "kb"); Y = Y + 34 + GAP
            mkKeybindRow(Y, "Controller", "gp"); Y = Y + 34 + GAP

            local resetBtn = Instance.new("TextButton", settingsFrame)
            resetBtn.Size = UDim2.new(1, -16, 0, 26)
            resetBtn.Position = UDim2.new(0, 8, 0, Y)
            resetBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 58)
            resetBtn.BorderSizePixel = 0
            resetBtn.AutoButtonColor = false
            resetBtn.Text = "Reset Defaults"
            resetBtn.TextColor3 = BPL_C.text
            resetBtn.Font = Enum.Font.GothamBold
            resetBtn.TextSize = 10
            resetBtn.ZIndex = 21
            Instance.new("UICorner", resetBtn).CornerRadius = UDim.new(0, 7)
            resetBtn.MouseEnter:Connect(function() tw(resetBtn, {BackgroundColor3 = BPL_C.accent}, 0.1) end)
            resetBtn.MouseLeave:Connect(function() tw(resetBtn, {BackgroundColor3 = Color3.fromRGB(50, 50, 58)}, 0.1) end)

            -- Confirm dialog
            local confirmBackdrop = Instance.new("Frame")
            confirmBackdrop.Size = UDim2.new(1, 0, 1, 0)
            confirmBackdrop.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            confirmBackdrop.BackgroundTransparency = 0.45
            confirmBackdrop.BorderSizePixel = 0
            confirmBackdrop.Visible = false
            confirmBackdrop.ZIndex = 50
            confirmBackdrop.Parent = screen

            local confirmBox = Instance.new("Frame", confirmBackdrop)
            confirmBox.Size = UDim2.new(0, 210, 0, 120)
            confirmBox.Position = UDim2.new(0.5, -105, 0.5, -60)
            confirmBox.BackgroundColor3 = BPL_C.panel
            confirmBox.BorderSizePixel = 0
            confirmBox.ZIndex = 51
            Instance.new("UICorner", confirmBox).CornerRadius = UDim.new(0, 10)

            local confirmLbl = Instance.new("TextLabel", confirmBox)
            confirmLbl.Size = UDim2.new(1, -16, 0, 58)
            confirmLbl.Position = UDim2.new(0, 8, 0, 8)
            confirmLbl.BackgroundTransparency = 1
            confirmLbl.Text = "Reset all settings to defaults?"
            confirmLbl.TextWrapped = true
            confirmLbl.TextColor3 = BPL_C.text
            confirmLbl.Font = Enum.Font.GothamBold
            confirmLbl.TextSize = 11
            confirmLbl.ZIndex = 52

            local confirmYes = Instance.new("TextButton", confirmBox)
            confirmYes.Size = UDim2.new(0, 92, 0, 30)
            confirmYes.Position = UDim2.new(0, 8, 1, -38)
            confirmYes.BackgroundColor3 = Color3.fromRGB(60, 100, 70)
            confirmYes.BorderSizePixel = 0
            confirmYes.AutoButtonColor = false
            confirmYes.Text = "Confirm"
            confirmYes.TextColor3 = BPL_C.text
            confirmYes.Font = Enum.Font.GothamBlack
            confirmYes.TextSize = 11
            confirmYes.ZIndex = 52
            Instance.new("UICorner", confirmYes).CornerRadius = UDim.new(0, 7)

            local confirmNo = Instance.new("TextButton", confirmBox)
            confirmNo.Size = UDim2.new(0, 92, 0, 30)
            confirmNo.Position = UDim2.new(1, -100, 1, -38)
            confirmNo.BackgroundColor3 = BPL_C.card
            confirmNo.BorderSizePixel = 0
            confirmNo.AutoButtonColor = false
            confirmNo.Text = "Cancel"
            confirmNo.TextColor3 = BPL_C.textDim
            confirmNo.Font = Enum.Font.GothamBold
            confirmNo.TextSize = 11
            confirmNo.ZIndex = 52
            Instance.new("UICorner", confirmNo).CornerRadius = UDim.new(0, 7)

            confirmYes.MouseEnter:Connect(function() tw(confirmYes, {BackgroundColor3 = Color3.fromRGB(80, 130, 90)}, 0.1) end)
            confirmYes.MouseLeave:Connect(function() tw(confirmYes, {BackgroundColor3 = Color3.fromRGB(60, 100, 70)}, 0.1) end)
            confirmNo.MouseEnter:Connect(function() tw(confirmNo, {TextColor3 = BPL_C.text}, 0.1) end)
            confirmNo.MouseLeave:Connect(function() tw(confirmNo, {TextColor3 = BPL_C.textDim}, 0.1) end)

            local function hideConfirm() confirmBackdrop.Visible = false end

            confirmNo.MouseButton1Click:Connect(hideConfirm)

            confirmYes.MouseButton1Click:Connect(function()
                bplCfg.power = BPL_DEFAULT.power
                bplCfg.interval = BPL_DEFAULT.interval
                bplCfg.keybindKb = BPL_DEFAULT.keybindKb
                bplCfg.keybindGp = BPL_DEFAULT.keybindGp
                bplCfg.autoBrainrot = BPL_DEFAULT.autoBrainrot
                powerBox.Text = tostring(bplCfg.power)
                intervalBox.Text = tostring(bplCfg.interval)
                updateKbLabels()
                if autoBrainrotBtn then
                    autoBrainrotBtn.Text = bplCfg.autoBrainrot and "ON" or "OFF"
                    tw(autoBrainrotBtn, {BackgroundColor3 = bplCfg.autoBrainrot and BPL_C.green or Color3.fromRGB(60, 40, 40)}, 0.15)
                end
                bplSaveConfig()
                hideConfirm()
            end)

            resetBtn.MouseButton1Click:Connect(function()
                confirmBackdrop.Visible = true
            end)

            -- Settings open/close
            local settingsOpen = false

            local function openSettings()
                settingsOpen = true
                settingsFrame.Visible = true
                settingsFrame.Size = UDim2.new(0, SET_W, 0, 0)
                tw(settingsFrame, {Size = UDim2.new(0, SET_W, 0, SET_H)}, 0.2)
                tw(settingsEmojiBtn, {BackgroundColor3 = BPL_C.accent}, 0.12)
                powerBox.Text = tostring(bplCfg.power)
                intervalBox.Text = tostring(bplCfg.interval)
                updateKbLabels()
                if autoBrainrotBtn then
                    autoBrainrotBtn.Text = bplCfg.autoBrainrot and "ON" or "OFF"
                    autoBrainrotBtn.BackgroundColor3 = bplCfg.autoBrainrot and BPL_C.green or Color3.fromRGB(60, 40, 40)
                end
            end

            local function closeSettings()
                settingsOpen = false
                bplListeningFor = nil
                updateKbLabels()
                tw(settingsFrame, {Size = UDim2.new(0, SET_W, 0, 0)}, 0.16)
                task.delay(0.18, function() settingsFrame.Visible = false end)
                tw(settingsEmojiBtn, {BackgroundColor3 = Color3.fromRGB(40, 40, 45)}, 0.12)
                hideConfirm()
            end

            settingsEmojiBtn.MouseButton1Click:Connect(function()
                if settingsOpen then closeSettings() else openSettings() end
            end)
            setCloseBtn.MouseButton1Click:Connect(closeSettings)

            -- Ping lagger logic
            local function findRemote()
                local rrs = game:FindFirstChild("RobloxReplicatedStorage")
                if not rrs then return nil end
                local found
                for _, name in ipairs({"SetPlayerBlockList", "UpdatePlayerBlockList", "SetBlockList", "UpdateBlockList"}) do
                    local r = rrs:FindFirstChild(name)
                    if r and r:IsA("RemoteEvent") then found = r; break end
                end
                if not found then
                    for _, c in ipairs(rrs:GetChildren()) do
                        if c:IsA("RemoteEvent") and c.Name:find("Block") then found = c; break end
                    end
                end
                return found
            end

            bplRemote = findRemote()

            local function buildPayload(power)
                local main = {}
                local nested = {{}}
                local current = nested[1]
                for _ = 1, 186 do
                    local n = {}
                    table.insert(current, n)
                    current = n
                end
                local maxRep = math.min(math.floor(power / 188), 10000)
                for _ = 1, maxRep do
                    table.insert(main, nested)
                end
                return main
            end

            local function runPingLoop()
                local delay = bplCfg.interval
                while bplActive and bplRemote do
                    local payload = buildPayload(bplCfg.power)
                    local ok = pcall(function() bplRemote:FireServer(payload) end)
                    if not ok then
                        delay = math.min(delay * 1.5, 0.5)
                    else
                        delay = math.max(delay * 0.995, 0.05)
                    end
                    task.wait(delay)
                end
            end

            local function flipLag(state, isManual)
                bplActive = state

                if isManual then
                    if bplBrainrotMode then
                        bplManualOverride = not state
                    else
                        bplManualOverride = false
                    end
                end

                if bplActive then
                    if not bplRemote then
                        bplRemote = findRemote()
                        if not bplRemote then
                            bplActive = false
                            flipLag(false)
                            return
                        end
                    end
                    activateLbl.Text = "ACTIVATED"
                    activateBtn.BackgroundColor3 = Color3.fromRGB(60, 100, 70)
                    statusLbl.Text = "ON"
                    statusLbl.TextColor3 = BPL_C.green
                    tw(statusPill, {BackgroundColor3 = Color3.fromRGB(40, 70, 50)}, 0.2)
                    task.spawn(runPingLoop)
                else
                    activateLbl.Text = "ACTIVATE"
                    activateBtn.BackgroundColor3 = BPL_C.card
                    statusLbl.Text = "OFF"
                    statusLbl.TextColor3 = BPL_C.red
                    tw(statusPill, {BackgroundColor3 = Color3.fromRGB(40, 40, 45)}, 0.2)
                end
            end

            activateBtn.MouseButton1Click:Connect(function()
                flipLag(not bplActive, true)
            end)
            activateBtn.MouseEnter:Connect(function()
                if not bplActive then tw(activateBtn, {BackgroundColor3 = BPL_C.accent}, 0.1) end
            end)
            activateBtn.MouseLeave:Connect(function()
                if not bplActive then tw(activateBtn, {BackgroundColor3 = BPL_C.card}, 0.1) end
            end)

            -- Auto brainrot detection
            RunService.Heartbeat:Connect(function()
                if not bplCfg.autoBrainrot then
                    if bplBrainrotMode then
                        bplBrainrotMode = false
                        bplLastBrainrotState = false
                    end
                    return
                end

                local char = LP.Character
                if not char then return end
                local hum = char:FindFirstChild("Humanoid")
                if not hum then return end

                local hasBrainrot = hum.WalkSpeed < 25

                if hasBrainrot and not bplLastBrainrotState then
                    bplBrainrotMode = true
                    bplLastBrainrotState = true
                    bplManualOverride = false
                    flipLag(true)
                elseif not hasBrainrot and bplLastBrainrotState then
                    bplBrainrotMode = false
                    bplLastBrainrotState = false
                    bplManualOverride = false
                    flipLag(false)
                end
            end)

            -- Input handler
            UIS.InputBegan:Connect(function(input, processed)
                local kc = input.KeyCode
                if kc == Enum.KeyCode.Unknown then return end

                local isGp = isGamepad(kc)
                local isKb = input.UserInputType == Enum.UserInputType.Keyboard

                if bplListeningFor then
                    if kc == Enum.KeyCode.Escape then
                        bplListeningFor = nil
                        updateKbLabels()
                        return
                    end
                    if bplListeningFor == "kb" and isKb and not BLACKLISTED[kc] then
                        bplCfg.keybindKb = kc.Name
                        bplListeningFor = nil
                        updateKbLabels()
                        bplSaveConfig()
                        return
                    end
                    if bplListeningFor == "gp" and isGp then
                        bplCfg.keybindGp = kc.Name
                        bplListeningFor = nil
                        updateKbLabels()
                        bplSaveConfig()
                        return
                    end
                    return
                end

                if processed then return end

                if kc == Enum.KeyCode.LeftControl then
                    mainFrame.Visible = not mainFrame.Visible
                    if not mainFrame.Visible then closeSettings() end
                    return
                end

                local kbEnum = bplResolveKb(bplCfg.keybindKb)
                local gpEnum = bplResolveKb(bplCfg.keybindGp)

                if (kbEnum and kc == kbEnum and isKb)
                or (gpEnum and kc == gpEnum and isGp) then
                    flipLag(not bplActive, true)
                end
            end)

            updateKbLabels()
        end

        openBtn.MouseButton1Click:Connect(function()
            pcall(openBlackPingLagger)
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

    local configPage = contentPages["Mechanics"]

    do
        local row = mkRow(configPage, 42)
        mkLabel(row, "Auto Steal Mode")

        local holder = Instance.new("Frame", row)
        holder.Name = "StealModeSelector"
        holder.BackgroundColor3 = Color3.fromRGB(15,15,20)
        holder.BackgroundTransparency = 0.15
        holder.Size = UDim2.new(0, 120, 0, 30)
        holder.Position = UDim2.new(1, -130, 0.5, -15)
        holder.BorderSizePixel = 0
        holder.ClipsDescendants = true
        holder.ZIndex = 8
        Instance.new("UICorner", holder).CornerRadius = UDim.new(0, 15)

        local holderStroke = Instance.new("UIStroke", holder)
        holderStroke.Color = Color3.fromRGB(60,60,70)
        holderStroke.Thickness = 1
        holderStroke.Transparency = 0.35

        local slide = Instance.new("Frame", holder)
        slide.Name = "SelectedSlide"
        slide.BackgroundColor3 = getThemeColor()
        slide.BackgroundTransparency = 0.15
        slide.Size = UDim2.new(0.5, -3, 1, -4)
        slide.Position = UDim2.new(0, 2, 0, 2)
        slide.BorderSizePixel = 0
        slide.ZIndex = 9
        Instance.new("UICorner", slide).CornerRadius = UDim.new(0, 13)

        local slideGrad = Instance.new("UIGradient", slide)
        slideGrad.Color = youtGradient(getThemeColor())
        slideGrad.Rotation = 0

        local slideStroke = Instance.new("UIStroke", slide)
        slideStroke.Color = getThemeColor()
        slideStroke.Thickness = 1.2
        slideStroke.Transparency = 0.1

        local v1Text = Instance.new("TextLabel", holder)
        v1Text.BackgroundTransparency = 1
        v1Text.Text = "V1"
        v1Text.TextColor3 = Color3.fromRGB(255,255,255)
        v1Text.Font = Enum.Font.GothamBlack
        v1Text.TextSize = 12
        v1Text.Size = UDim2.new(0.5, 0, 1, 0)
        v1Text.Position = UDim2.new(0, 0, 0, 0)
        v1Text.ZIndex = 10

        local v2Text = Instance.new("TextLabel", holder)
        v2Text.BackgroundTransparency = 1
        v2Text.Text = "V2"
        v2Text.TextColor3 = Color3.fromRGB(150,150,165)
        v2Text.Font = Enum.Font.GothamBlack
        v2Text.TextSize = 12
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
            TS:Create(v1Text, TweenInfo.new(0.18), {
                TextColor3 = onV2 and Color3.fromRGB(150,150,165) or Color3.fromRGB(255,255,255)
            }):Play()
            TS:Create(v2Text, TweenInfo.new(0.18), {
                TextColor3 = onV2 and Color3.fromRGB(255,255,255) or Color3.fromRGB(150,150,165)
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
            if CONFIG.AUTO_STEAL_ENABLED then
                pcall(startAutoSteal)
            end
            saveAllSettings()
        end

        v1Click.MouseButton1Click:Connect(function() changeMode("V1") end)
        v2Click.MouseButton1Click:Connect(function() changeMode("V2") end)

        _G._youtStealSlide = slide
        _G._youtStealModeSetter = setStealModeVisual

        setStealModeVisual(selectedStealMode)
    end

    mkSect(configPage, "Interaction")
    dropBrainrotSetVisual = mkToggle(configPage, "Drop Brainrot", function(on)
        if on then
            executeDropWithToggle(function(v)
                dropBrainrotSetVisual(v)
                if mobSetDropBR then mobSetDropBR(v) end
            end)
        end
    end)
    setDropVisual = dropBrainrotSetVisual
    do
        local row = mkRow(configPage, 42)
        mkLabel(row, "Drop Mode")
        dropModeBtnRef = mkSelector(row, dropMode == 1 and "Fling" or "Jump Drop", {"Fling", "Jump Drop"}, function(dir, update)
            if dropActive then stopDropBrainrot() end
            dropMode = dropMode == 1 and 2 or 1
            update(dropMode == 1 and "Fling" or "Jump Drop")
        end)
    end

    mkSect(configPage, "Automation")
    setInstaGrab = mkToggle(configPage, "Auto Steal", function(on)
        CONFIG.AUTO_STEAL_ENABLED = on
        if on then pcall(startAutoSteal) else stopAutoSteal() end
        updateProgressBarVisibility()
    end)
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
    do
        local row = mkRow(configPage, 44)
        row.Size = UDim2.new(1, 0, 0, 44)
        local saveBtn = mkActionButton(row, "SAVE CONFIG", "💾", "normal", function(api)
            api.setLoading(true)
            api.setText("SAVING...")
            task.wait(0.3)
            local ok = saveAllSettings(true)
            api.setLoading(false)
            if ok then
                api.setText("SAVED")
                api.setIcon("✓")
                api.flashSuccess()
            else
                api.setText("ERROR")
                api.setIcon("✗")
                api.flashError()
            end
            task.delay(1.4, function()
                api.setText("SAVE CONFIG")
                api.setIcon("💾")
            end)
        end)
    end
    do
        local row = mkRow(configPage, 44)
        row.Size = UDim2.new(1, 0, 0, 44)
        local resetDebounce = false
        local resetPosBtn = mkActionButton(row, "RESET POSITIONS", "↺", "normal", function(api)
            if resetDebounce then return end
            resetDebounce = true
            api.setLoading(true)
            task.wait(0.2)
            resetFloatingPositions()
            api.setLoading(false)
            api.setText("RESET")
            api.setIcon("✓")
            api.flashSuccess()
            task.delay(1.4, function()
                api.setText("RESET POSITIONS")
                api.setIcon("↺")
                resetDebounce = false
            end)
        end)
    end
    do
        local row = mkRow(configPage, 44)
        row.Size = UDim2.new(1, 0, 0, 44)
        local deleteState = 0
        local delDebounce = false
        local delBtn = mkActionButton(row, "RESET ALL SETTINGS", "⚠", "danger", function(api)
            if delDebounce then return end
            if deleteState == 0 then
                deleteState = 1
                api.setText("CONFIRM?")
                api.setIcon("!")
                task.delay(2, function()
                    if deleteState == 1 then
                        deleteState = 0
                        api.setText("RESET ALL SETTINGS")
                        api.setIcon("⚠")
                    end
                end)
            elseif deleteState == 1 then
                delDebounce = true
                api.setLoading(true)
                task.wait(0.3)
                local invoked, success = pcall(resetToFactoryDefaults)
                success = invoked and success
                api.setLoading(false)
                deleteState = 0
                if success then
                    api.setText("SETTINGS RESET")
                    api.setIcon("✓")
                    api.flashSuccess()
                else
                    api.setText("ERROR")
                    api.setIcon("✗")
                    api.flashError()
                end
                task.delay(1.5, function()
                    api.setText("RESET ALL SETTINGS")
                    api.setIcon("⚠")
                    delDebounce = false
                end)
            end
        end)
    end

    local keyPage = contentPages["Settings"]

    mkSect(keyPage, "Interface")
    setLockUIVisual = mkToggle(keyPage, "Lock UI", function(on) toggleLockUI(on) end)
    setHideButtonsVisual = mkToggle(keyPage, "Hide Button", function(on) toggleHideButtons(on) end)
    if setHideButtonsVisual then setHideButtonsVisual(hideButtonsEnabled) end

    mkSect(keyPage, "Safety")
    setSafeModeVisual = mkToggle(keyPage, "Safe Mode", function(on)
        _G.NorthSafety.safeMode = (on == true)
        safeModeEnabled = _G.NorthSafety.safeMode
        if safeModeEnabled then
            safeModeLastBand = "normal"
        end
        task.defer(function() pcall(saveAllSettings, true) end)
    end)
    setKickWarningVisual = mkToggle(keyPage, "Kick Warning", function(on)
        _G.NorthSafety.kickWarning = (on == true)
        kickWarningEnabled = _G.NorthSafety.kickWarning
        task.defer(function() pcall(saveAllSettings, true) end)
    end)
    setE01WarningVisual = mkToggle(keyPage, "Anti Kick E01", function(on)
        _G.NorthSafety.e01Warning = (on == true)
        CleanHubShowE01Warning = _G.NorthSafety.e01Warning
        task.defer(function() pcall(saveAllSettings, true) end)
    end)
    if setSafeModeVisual then setSafeModeVisual(safeModeEnabled == true) end
    if setKickWarningVisual then setKickWarningVisual(kickWarningEnabled == true) end
    if setE01WarningVisual then setE01WarningVisual(CleanHubShowE01Warning == true) end

    mkSect(keyPage, "Keybinds")
    do
        local resetRow = mkRow(keyPage, 40)
        mkLabel(resetRow, "Reset All Keybinds")

        -- Botón más chico, así que construimos uno manualmente con estilo A++
        local resetBtn = Instance.new("TextButton", resetRow)
        resetBtn.Size = UDim2.new(0, 108, 0, 26)
        resetBtn.Position = UDim2.new(1, -116, 0.5, -13)
        resetBtn.BackgroundColor3 = Color3.fromRGB(240, 240, 240)
        resetBtn.BorderSizePixel = 0
        resetBtn.Text = ""
        resetBtn.AutoButtonColor = false
        resetBtn.ZIndex = 9
        Instance.new("UICorner", resetBtn).CornerRadius = UDim.new(0, 7)

        local rbGrad = Instance.new("UIGradient", resetBtn)
        rbGrad.Rotation = 90
        rbGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(252, 252, 253)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(210, 210, 215)),
        })

        local rbStroke = Instance.new("UIStroke", resetBtn)
        rbStroke.Color = Color3.fromRGB(180, 60, 70)
        rbStroke.Thickness = 1.2
        rbStroke.Transparency = 0.4

        local rbContent = Instance.new("Frame", resetBtn)
        rbContent.Size = UDim2.new(1, 0, 1, 0)
        rbContent.BackgroundTransparency = 1
        rbContent.ZIndex = 10
        local rbLayout = Instance.new("UIListLayout", rbContent)
        rbLayout.FillDirection = Enum.FillDirection.Horizontal
        rbLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        rbLayout.VerticalAlignment = Enum.VerticalAlignment.Center
        rbLayout.Padding = UDim.new(0, 5)

        local rbIcon = Instance.new("TextLabel", rbContent)
        rbIcon.Size = UDim2.new(0, 14, 0, 14)
        rbIcon.BackgroundTransparency = 1
        rbIcon.Text = "↺"
        rbIcon.TextColor3 = Color3.fromRGB(170, 30, 50)
        rbIcon.Font = Enum.Font.GothamBold
        rbIcon.TextSize = 12
        rbIcon.ZIndex = 11

        local rbText = Instance.new("TextLabel", rbContent)
        rbText.Size = UDim2.new(0, 70, 1, 0)
        rbText.BackgroundTransparency = 1
        rbText.Text = "RESET"
        rbText.TextColor3 = Color3.fromRGB(170, 30, 50)
        rbText.Font = Enum.Font.GothamBold
        rbText.TextSize = 11
        rbText.ZIndex = 11

        resetBtn.MouseEnter:Connect(function()
            TS:Create(resetBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(250, 235, 235)}):Play()
            TS:Create(rbStroke, TweenInfo.new(0.15), {Color = Color3.fromRGB(200, 40, 60), Transparency = 0.15}):Play()
        end)
        resetBtn.MouseLeave:Connect(function()
            TS:Create(resetBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(240, 240, 240)}):Play()
            TS:Create(rbStroke, TweenInfo.new(0.15), {Color = Color3.fromRGB(180, 60, 70), Transparency = 0.4}):Play()
        end)

        resetBtn.MouseButton1Click:Connect(function()
            -- Ripple
            local rip = Instance.new("Frame", resetBtn)
            rip.AnchorPoint = Vector2.new(0.5, 0.5)
            rip.Position = UDim2.new(0.5, 0, 0.5, 0)
            rip.Size = UDim2.new(0, 0, 0, 0)
            rip.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            rip.BackgroundTransparency = 0.5
            rip.BorderSizePixel = 0
            rip.ZIndex = 8
            Instance.new("UICorner", rip).CornerRadius = UDim.new(1, 0)
            TS:Create(rip, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.new(0, 180, 0, 180),
                BackgroundTransparency = 1,
            }):Play()
            task.delay(0.55, function() if rip.Parent then rip:Destroy() end end)

            for key, value in pairs(DEFAULT_KB) do
                if KB[key] then KB[key].kb = value.kb; KB[key].gp = value.gp end
            end
            for _, ref in ipairs(keyButtonRefs) do
                local entry = ref.entry
                ref.btn.Text = (entry.gp and entry.gp.Name) or (entry.kb and entry.kb.Name) or "None"
            end

            rbText.Text = "DONE"
            rbIcon.Text = "✓"
            TS:Create(rbText, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(0, 0, 0)}):Play()
            task.defer(function() saveAllSettings(true) end)
            task.delay(1.2, function()
                if resetBtn and resetBtn.Parent then
                    rbText.Text = "RESET"
                    rbIcon.Text = "↺"
                    TS:Create(rbText, TweenInfo.new(0.3), {TextColor3 = Color3.fromRGB(170, 30, 50)}):Play()
                end
            end)
        end)
    end

    mkSect(keyPage, "Movement")
    addKeybindRow(keyPage, "Carry Mode", KB.CarryToggle)
    addKeybindRow(keyPage, "Lagger Mode", KB.LaggerMode)
    addKeybindRow(keyPage, "Auto Left", KB.AutoLeft)
    addKeybindRow(keyPage, "Auto Right", KB.AutoRight)

    mkSect(keyPage, "Combat")
    addKeybindRow(keyPage, "TP BAT", KB.TPBat)
    addKeybindRow(keyPage, "Bat Bypass", KB.BatV2)

    mkSect(keyPage, "Mechanics")
    addKeybindRow(keyPage, "Drop Brainrot", KB.DropBrainrot)
    addKeybindRow(keyPage, "Insta Reset", KB.InstaReset)
    addKeybindRow(keyPage, "TP Down", KB.TPFloor)
    addKeybindRow(keyPage, "Hide GUI", KB.GuiHide)

    local spacer = Instance.new("Frame", keyPage)
    spacer.Size = UDim2.new(1, 0, 0, 16)
    spacer.BackgroundTransparency = 1
    spacer.LayoutOrder = getNextOrder(keyPage)
    spacer.ZIndex = 7

    -- ================================================================
    -- NORTH BUTTON GRADIENT INTERACTION
    -- Gradiente animado al hover/click para todos los TextButtons del hub.
    -- ================================================================
    local function northAnimateButtonGradient(btn)
        if not btn or not btn:IsA("TextButton") then return end
        if btn:GetAttribute("NorthGradientAnimated") then return end
        btn:SetAttribute("NorthGradientAnimated", true)

        local grad = btn:FindFirstChild("NorthInteractiveGradient")
        if not grad then
            grad = btn:FindFirstChildWhichIsA("UIGradient")
        end
        if not grad then
            grad = Instance.new("UIGradient")
            grad.Name = "NorthInteractiveGradient"
            grad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0.00, Color3.fromRGB(55,55,60)),
                ColorSequenceKeypoint.new(0.45, Color3.fromRGB(220,220,225)),
                ColorSequenceKeypoint.new(1.00, Color3.fromRGB(55,55,60)),
            })
            grad.Rotation = 0
            grad.Parent = btn
        end

        local baseOffset = grad.Offset
        local hover = false
        local token = 0

        local function tweenOffset(target, duration)
            token += 1
            local myToken = token
            TS:Create(grad, TweenInfo.new(duration, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Offset = target
            }):Play()
            return myToken
        end

        btn.MouseEnter:Connect(function()
            hover = true
            tweenOffset(Vector2.new(0.28, 0), 0.35)
        end)

        btn.MouseLeave:Connect(function()
            hover = false
            tweenOffset(baseOffset, 0.4)
        end)

        btn.MouseButton1Click:Connect(function()
            -- Shimmer: atraviesa el botón y vuelve suavemente al punto base.
            tweenOffset(Vector2.new(-0.45, 0), 0.12)
            task.delay(0.12, function()
                if btn.Parent then
                    tweenOffset(hover and Vector2.new(0.28, 0) or baseOffset, 0.42)
                end
            end)
        end)
    end

    local function northBindButtonGradients(root)
        for _, obj in ipairs(root:GetDescendants()) do
            if obj:IsA("TextButton") then
                northAnimateButtonGradient(obj)
            end
        end
    end

    northBindButtonGradients(main)

    -- ================================================================
    -- PROGRESS BAR (nuevo diseño — layout + colores del nuevo)
    -- ================================================================
    pbFrame = Instance.new("Frame", gui)
    pbFrame.Name = "YoutAutoGrabBar"
    pbFrame.AnchorPoint = Vector2.new(0, 0)
    pbFrame.Size = UDim2.new(0, 320, 0, 56)
    pbFrame.Position = UDim2.new(0.5, -160, 0.80, 0)
    pbFrame.BackgroundColor3 = Color3.fromRGB(205, 205, 205)
    pbFrame.BorderSizePixel = 0
    pbFrame.Active = true
    pbFrame.Visible = CONFIG.AUTO_STEAL_ENABLED
    pbFrame.ZIndex = 500
    pbFrame.ClipsDescendants = false
    Instance.new("UICorner", pbFrame).CornerRadius = UDim.new(1, 0)

    pbScale = Instance.new("UIScale", pbFrame)
    pbScale.Scale = uiScaleValue / 100

    if savedProgressBarPos then
        pbFrame.Position = UDim2.new(
            savedProgressBarPos.XScale or 0.5,
            savedProgressBarPos.XOffset or -160,
            savedProgressBarPos.YScale or 0.80,
            savedProgressBarPos.YOffset or 0
        )
    end

    local barStroke = Instance.new("UIStroke", pbFrame)
    barStroke.Name = "OuterStroke"
    barStroke.Color = Color3.fromRGB(145, 145, 145)
    barStroke.Thickness = 1.5
    barStroke.Transparency = 0.08
    barStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    -- Gradiente exterior (relieve)
    local outerGrad = Instance.new("UIGradient", pbFrame)
    outerGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(220, 220, 220)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(190, 190, 190)),
    })
    outerGrad.Rotation = 90

    -- =========================================
    -- FONDO DE LA BARRA + RELLENO
    -- =========================================
    pbBarBg = Instance.new("Frame", pbFrame)
    pbBarBg.Name = "BarBg"
    pbBarBg.Size = UDim2.new(1, -88, 1, -4)
    pbBarBg.Position = UDim2.new(0, 2, 0, 2)
    pbBarBg.BackgroundColor3 = Color3.fromRGB(170, 170, 170)
    pbBarBg.BorderSizePixel = 0
    pbBarBg.ClipsDescendants = true
    pbBarBg.ZIndex = 500
    Instance.new("UICorner", pbBarBg).CornerRadius = UDim.new(1, 0)

    progressFill = Instance.new("Frame", pbBarBg)
    progressFill.Name = "Fill"
    progressFill.Size = UDim2.new(0, 0, 1, 0)
    progressFill.BorderSizePixel = 0
    progressFill.BackgroundColor3 = Color3.fromRGB(125, 125, 125)
    progressFill.ClipsDescendants = true
    progressFill.ZIndex = 502
    Instance.new("UICorner", progressFill).CornerRadius = UDim.new(1, 0)

    -- Gradiente del relleno (3 colores)
    local fillGrad = Instance.new("UIGradient", progressFill)
    fillGrad.Name = "FillGrad"
    fillGrad.Rotation = 0
    fillGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.50, Color3.fromRGB(160, 160, 160)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(80, 80, 80)),
    })

    -- Shimmer
    local shimmer = Instance.new("Frame", progressFill)
    shimmer.Name = "Shimmer"
    shimmer.Size = UDim2.new(1, 0, 1, 0)
    shimmer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    shimmer.BackgroundTransparency = 0.85
    shimmer.BorderSizePixel = 0
    shimmer.ClipsDescendants = true
    shimmer.ZIndex = 503
    Instance.new("UICorner", shimmer).CornerRadius = UDim.new(1, 0)

    local shimmerGrad = Instance.new("UIGradient", shimmer)
    shimmerGrad.Rotation = 0
    shimmerGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.45, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 0, 0)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(0, 0, 0)),
    })
    shimmerGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0.00, 1),
        NumberSequenceKeypoint.new(0.40, 0.55),
        NumberSequenceKeypoint.new(0.50, 1),
        NumberSequenceKeypoint.new(1.00, 1),
    })

    -- =========================================
    -- TEXTO "AUTO STEAL X%" — CON SOMBRA
    -- =========================================
    progressPct = Instance.new("TextLabel", pbFrame)
    progressPct.Name = "Pct"
    progressPct.Size = UDim2.new(1, -88, 1, 0)
    progressPct.Position = UDim2.new(0, 0, 0, 0)
    progressPct.BackgroundTransparency = 1
    progressPct.Text = "AUTO STEAL  0%"
    progressPct.TextColor3 = Color3.fromRGB(15, 15, 15)
    progressPct.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
    progressPct.TextStrokeTransparency = 0.55
    progressPct.TextSize = 12
    progressPct.Font = Enum.Font.GothamBold
    progressPct.TextXAlignment = Enum.TextXAlignment.Center
    progressPct.TextYAlignment = Enum.TextYAlignment.Center
    progressPct.ZIndex = 505

    -- =========================================
    -- FPS / MS (esquina derecha) — CON SOMBRA
    -- =========================================
    pbTopRow = Instance.new("Frame", pbFrame)
    pbTopRow.Name = "InfoColumn"
    pbTopRow.Size = UDim2.new(0, 82, 1, -4)
    pbTopRow.Position = UDim2.new(1, -84, 0, 2)
    pbTopRow.BackgroundTransparency = 1
    pbTopRow.ZIndex = 505

    pbDivider = Instance.new("Frame", pbTopRow)
    pbDivider.Name = "Divider"
    pbDivider.Size = UDim2.new(0, 1, 1, -10)
    pbDivider.Position = UDim2.new(0, 0, 0, 5)
    pbDivider.BackgroundColor3 = Color3.fromRGB(155, 155, 155)
    pbDivider.BackgroundTransparency = 0.25
    pbDivider.BorderSizePixel = 0
    pbDivider.ZIndex = 506

    fpsNeon = Instance.new("TextLabel", pbTopRow)
    fpsNeon.Name = "FPSNeon"
    fpsNeon.Size = UDim2.new(1, -10, 0, 14)
    fpsNeon.Position = UDim2.new(0, 9, 0, 9)
    fpsNeon.BackgroundTransparency = 1
    fpsNeon.TextColor3 = Color3.fromRGB(15, 15, 15)
    fpsNeon.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
    fpsNeon.TextStrokeTransparency = 0.65
    fpsNeon.Font = Enum.Font.GothamBold
    fpsNeon.TextSize = 9
    fpsNeon.TextXAlignment = Enum.TextXAlignment.Left
    fpsNeon.Text = "0 FPS"
    fpsNeon.ZIndex = 507

    pingNeon = Instance.new("TextLabel", pbTopRow)
    pingNeon.Name = "PingNeon"
    pingNeon.Size = UDim2.new(1, -10, 0, 14)
    pingNeon.Position = UDim2.new(0, 9, 0, 27)
    pingNeon.BackgroundTransparency = 1
    pingNeon.TextColor3 = Color3.fromRGB(15, 15, 15)
    pingNeon.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
    pingNeon.TextStrokeTransparency = 0.65
    pingNeon.Font = Enum.Font.GothamBold
    pingNeon.TextSize = 9
    pingNeon.TextXAlignment = Enum.TextXAlignment.Left
    pingNeon.Text = "0 MS"
    pingNeon.ZIndex = 507

    -- =========================================
    -- LOOP: FPS + MS
    -- =========================================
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
            task.wait(0.75)
        end
    end)

    -- =========================================
    -- LOOP: shimmer
    -- =========================================
    task.spawn(function()
        local t = 0
        while pbFrame and pbFrame.Parent do
            t = (t + 0.02 * 0.45) % 1
            shimmerGrad.Offset = Vector2.new(t * 2 - 0.5, 0)
            task.wait(0.02)
        end
    end)

    drag(pbFrame)
end

function createMobilePanel()
    local panel = Instance.new("ScreenGui")
    panel.Name = "YoutMobilePanel"
    panel.ResetOnSpawn = false
    panel.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(panel) end end)
    local okPanel = pcall(function() panel.Parent = game:GetService("CoreGui") end)
    if not okPanel then panel.Parent = LP:WaitForChild("PlayerGui") end

    local BTN_W, BTN_H = 60, 60
    local buttons = {}
    local buttonNames = {"DropBR", "AutoLeft", "Aimbot", "AutoRight", "TpDown", "Carry", "Lagger1", "Lagger2"}
    local buttonTexts = {"DROP\nBR", "AUTO\nLEFT", "AIMBOT", "AUTO\nRIGHT", "TP\nDOWN", "CARRY\nSPD", "LAGGER\nNORMAL", "LAGGER\nCARRY"}

    local function createButton(name, text, order, isToggle, callback)
        local btn = Instance.new("TextButton", panel)
        btn.Name = name
        btn.Size = UDim2.new(0, BTN_W, 0, BTN_H)
        btn.BackgroundColor3 = Color3.fromRGB(10,10,10)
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
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255,255,255)),
            ColorSequenceKeypoint.new(0.45, Color3.fromRGB(250,250,250)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(232,232,232)),
        })
        northActionGradientTransition(btn)

        local stroke = Instance.new("UIStroke", btn)
        stroke.Color = NORTH_ORANGE
        stroke.Thickness = 1.25
        stroke.Transparency = 0.15
        stroke.Name = "NormalStroke"

        local label = Instance.new("TextLabel", btn)
        label.Name = "TextLabel"
        label.Size = UDim2.new(1, 0, 1, 0)
        label.BackgroundTransparency = 1
        label.Text = text
        label.TextColor3 = Color3.fromRGB(32,32,40)
        label.Font = Enum.Font.GothamBlack
        label.TextSize = 11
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
        elseif name == "Aimbot" then
            callback = function(setActive)
                toggleAimbot(not aimbotEnabled)
                setActive(aimbotEnabled)
                if setAimbotVisual then setAimbotVisual(aimbotEnabled) end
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
                    laggerToggled = false; setActive(false)
                end
                refreshSpeedModeLabel()
                if _G.__YoutApplySpeedNow then pcall(_G.__YoutApplySpeedNow) end
            end
        end
        local setActive = createButton(name, text, i-1, true, callback)
        if name == "AutoLeft" then mobSetAutoLeft = setActive end
        if name == "Aimbot" then mobSetAimbot = setActive end
        if name == "AutoRight" then mobSetAutoRight = setActive end
        if name == "DropBR" then mobSetDropBR = setActive end
        if name == "TpDown" then mobSetTpDown = setActive end
        if name == "Carry" then mobSetCarry = setActive end
        if name == "Lagger1" then mobSetLagger1 = setActive end
        if name == "Lagger2" then mobSetLagger2 = setActive end
    end

    if buttons.AutoLeft and buttons.AutoLeft.setActive then buttons.AutoLeft.setActive(autoLeftEnabled) end
    if buttons.Aimbot and buttons.Aimbot.setActive then buttons.Aimbot.setActive(aimbotEnabled) end
    if buttons.AutoRight and buttons.AutoRight.setActive then buttons.AutoRight.setActive(autoRightEnabled) end
    if buttons.Carry and buttons.Carry.setActive then buttons.Carry.setActive(speedMode) end
    if buttons.Lagger1 and buttons.Lagger1.setActive then buttons.Lagger1.setActive(laggerToggled) end
    if buttons.Lagger2 and buttons.Lagger2.setActive then buttons.Lagger2.setActive(laggerCarryToggled) end

    return panel
end


function createTpBatFloatingButton()
    local panel = Instance.new("ScreenGui")
    panel.Name = "TpBatButton"
    panel.ResetOnSpawn = false
    panel.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    panel.DisplayOrder = 21
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(panel) end end)
    local okPanel = pcall(function() panel.Parent = game:GetService("CoreGui") end)
    if not okPanel then panel.Parent = LP:WaitForChild("PlayerGui") end

    local btnFrame = Instance.new("Frame", panel)
    btnFrame.Size = UDim2.new(0, 60, 0, 60)
    btnFrame.Name = "Frame"
    if tpBatFloatingPos then
        btnFrame.Position = UDim2.new(tpBatFloatingPos.XScale or 0.5, tpBatFloatingPos.XOffset or 20, tpBatFloatingPos.YScale or 0, tpBatFloatingPos.YOffset or 10)
    else
        btnFrame.Position = UDim2.new(0.5, 20, 0, 10)
    end
    btnFrame.BackgroundColor3 = Color3.fromRGB(255,255,255)
    btnFrame.BorderSizePixel = 0
    btnFrame.ZIndex = 20
    Instance.new("UICorner", btnFrame).CornerRadius = UDim.new(0, 12)
    local bgGrad = Instance.new("UIGradient", btnFrame)
    bgGrad.Name = "BtnGrad"
    bgGrad.Rotation = 90
    bgGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(252,252,253)),
        ColorSequenceKeypoint.new(0.45, Color3.fromRGB(233,233,236)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(168,168,176)),
    })
    northActionGradientTransition(btnFrame)

    local label = Instance.new("TextLabel", btnFrame)
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = "TP\nBAT"
    label.TextColor3 = Color3.fromRGB(32,32,40)
    label.Font = Enum.Font.GothamBlack
    label.TextSize = 11
    label.TextWrapped = true
    label.ZIndex = 21

    local uiScale = Instance.new("UIScale", btnFrame)
    uiScale.Scale = floatingButtonScale
    table.insert(_floatingUIScales, uiScale)

    local function setActive(state)
        label.Text = "TP\nBAT"
        paintFloatingBtn(btnFrame, state)
    end

    local dragging = false; local hasMoved = false; local dragStart, startPos
    btnFrame.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = true; hasMoved = false; dragStart = inp.Position; startPos = btnFrame.Position
        end
    end)
    btnFrame.InputChanged:Connect(function(inp)
        if not dragging then return end
        if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
            local delta = inp.Position - dragStart
            if delta.Magnitude > 5 then hasMoved = true end
            if hasMoved and not uiLocked then
                btnFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
            end
        end
    end)
    btnFrame.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            if dragging then
                if not hasMoved then
                    toggleBatDesyncTp()
                    task.defer(function()
                        setActive(batDesyncTpEnabled)
                    end)
                elseif not uiLocked and hasMoved then
                    tpBatFloatingPos = {XScale = btnFrame.Position.X.Scale, XOffset = btnFrame.Position.X.Offset, YScale = btnFrame.Position.Y.Scale, YOffset = btnFrame.Position.Y.Offset}
                    task.defer(function() pcall(saveAllSettings) end)
                end
                dragging = false; hasMoved = false
            end
        end
    end)

    _G.tpBatFloatingBtnSetActive = setActive
    tpBatFloatingButton = panel
    return panel
end

function createBatV2FloatingButton()
    local panel = Instance.new("ScreenGui")
    panel.Name = "BatV2Button"
    panel.ResetOnSpawn = false
    panel.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    panel.DisplayOrder = 22
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(panel) end end)
    local okPanel = pcall(function() panel.Parent = game:GetService("CoreGui") end)
    if not okPanel then panel.Parent = LP:WaitForChild("PlayerGui") end

    local btnFrame = Instance.new("Frame", panel)
    btnFrame.Size = UDim2.new(0, 60, 0, 60)
    btnFrame.Name = "Frame"
    if batV2FloatingPos then
        btnFrame.Position = UDim2.new(
            batV2FloatingPos.XScale or 0.5,
            batV2FloatingPos.XOffset or -50,
            batV2FloatingPos.YScale or 0,
            batV2FloatingPos.YOffset or 10
        )
    else
        btnFrame.Position = UDim2.new(0.5, -50, 0, 10)
    end
        btnFrame.BackgroundColor3 = Color3.fromRGB(255,255,255)
    btnFrame.BorderSizePixel = 0
    btnFrame.ZIndex = 20
    Instance.new("UICorner", btnFrame).CornerRadius = UDim.new(0, 12)

    local bgGrad = Instance.new("UIGradient", btnFrame)
    bgGrad.Name = "BtnGrad"
    bgGrad.Rotation = 90
    bgGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(252,252,253)),
        ColorSequenceKeypoint.new(0.45, Color3.fromRGB(233,233,236)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(168,168,176)),
    })
    northActionGradientTransition(btnFrame)

    local stroke = Instance.new("UIStroke", btnFrame)
    stroke.Color = Color3.fromRGB(120,120,128)
    stroke.Thickness = 1
    stroke.Transparency = 0.55

    local label = Instance.new("TextLabel", btnFrame)
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = "BAT\nBYPASS"
    label.TextColor3 = Color3.fromRGB(32,32,40)
    label.Font = Enum.Font.GothamBlack
    label.TextSize = 11
    label.TextWrapped = true
    label.ZIndex = 21

    local uiScale = Instance.new("UIScale", btnFrame)
    uiScale.Scale = floatingButtonScale
    table.insert(_floatingUIScales, uiScale)

    local function setActive(state)
        paintFloatingBtn(btnFrame, state)
    end

    local dragging = false; local hasMoved = false; local dragStart, startPos
    btnFrame.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = true; hasMoved = false; dragStart = inp.Position; startPos = btnFrame.Position
        end
    end)
    btnFrame.InputChanged:Connect(function(inp)
        if not dragging then return end
        if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
            local delta = inp.Position - dragStart
            if delta.Magnitude > 5 then hasMoved = true end
            if hasMoved and not uiLocked then
                btnFrame.Position = UDim2.new(
                    startPos.X.Scale, startPos.X.Offset + delta.X,
                    startPos.Y.Scale, startPos.Y.Offset + delta.Y
                )
            end
        end
    end)
    btnFrame.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            if dragging then
                if not hasMoved then
                    toggleBatV2()
                    setActive(autoBatV2Enabled)
                elseif not uiLocked and hasMoved then
                    batV2FloatingPos = {
                        XScale = btnFrame.Position.X.Scale,
                        XOffset = btnFrame.Position.X.Offset,
                        YScale = btnFrame.Position.Y.Scale,
                        YOffset = btnFrame.Position.Y.Offset
                    }
                    task.defer(function() pcall(saveAllSettings) end)
                end
                dragging = false; hasMoved = false
            end
        end
    end)

    batV2FloatingButton = panel
    return panel
end

function createInstaResetFloatingButton()
    local panel = Instance.new("ScreenGui")
    panel.Name = "InstaResetButton"
    panel.ResetOnSpawn = false
    panel.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    panel.DisplayOrder = 23
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(panel) end end)
    local okPanel = pcall(function() panel.Parent = game:GetService("CoreGui") end)
    if not okPanel then panel.Parent = LP:WaitForChild("PlayerGui") end

    local btnFrame = Instance.new("Frame", panel)
    btnFrame.Size = UDim2.new(0, 60, 0, 60)
    btnFrame.Name = "Frame"
    if instaResetFloatingPos then
        btnFrame.Position = UDim2.new(instaResetFloatingPos.XScale or 0.5, instaResetFloatingPos.XOffset or 90, instaResetFloatingPos.YScale or 0, instaResetFloatingPos.YOffset or 10)
    else
        btnFrame.Position = UDim2.new(0.5, 90, 0, 10)
    end
    btnFrame.BackgroundColor3 = Color3.fromRGB(255,255,255)
    btnFrame.BorderSizePixel = 0
    btnFrame.ZIndex = 20
    Instance.new("UICorner", btnFrame).CornerRadius = UDim.new(0, 12)

    local bgGrad = Instance.new("UIGradient", btnFrame)
    bgGrad.Name = "BtnGrad"
    bgGrad.Rotation = 90
    bgGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(252,252,253)),
        ColorSequenceKeypoint.new(0.45, Color3.fromRGB(233,233,236)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(168,168,176)),
    })
    northActionGradientTransition(btnFrame)

    local label = Instance.new("TextLabel", btnFrame)
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = "INSTA\nRESET"
    label.TextColor3 = Color3.fromRGB(32,32,40)
    label.Font = Enum.Font.GothamBlack
    label.TextSize = 11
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
        if state then
            paintFloatingBtn(btnFrame, true)
            TS:Create(label, TweenInfo.new(0.08), {TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
        else
            paintFloatingBtn(btnFrame, false)
        end
    end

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
                task.delay(0.8, function()
                    if btnFrame and btnFrame.Parent then
                        setActive(false)
                    end
                end)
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

batCounterV2Enabled = false
batCounterV2Debounce = false
batCounterV2Conn = nil
batCounterV2HitCooldown = false
BAT_COUNTER_V2_SWING_CD = 0.08
setBatCounterV2Visual = nil

local _batCounterV2OriginalTpState = false
local _batCounterV2SuppressCount = 0
local _lastBatCounterV2Time = 0
local _batCounterV2Cooldown = 0.01

local function isPlayerRagdolled(player)
    if not player or not player.Character then return false end
    local hum = player.Character:FindFirstChildOfClass("Humanoid")
    if not hum then return false end
    local state = hum:GetState()
    return state == Enum.HumanoidStateType.Physics or state == Enum.HumanoidStateType.Ragdoll or state == Enum.HumanoidStateType.FallingDown
end

local function hasAnimalEquipped(player)
    if not player or not player.Character then return false end
    for _, child in ipairs(player.Character:GetChildren()) do
        if child:IsA("Tool") then
            if child:FindFirstChild("Handle") or child.Name:find("Animal") or child.Name:find("Pet") then return true end
        end
    end
    return false
end

local function getAttackingPlayerWithAnimal()
    local myChar = LP.Character
    if not myChar then return nil end
    local myRoot = myChar:FindFirstChild("HumanoidRootPart")
    if not myRoot then return nil end
    local closest, minDist = nil, _huge
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP and plr.Character then
            if not hasAnimalEquipped(plr) then continue end
            local tRoot = plr.Character:FindFirstChild("HumanoidRootPart")
            local hum = plr.Character:FindFirstChildOfClass("Humanoid")
            if tRoot and hum and hum.Health > 0 then
                local dist = (tRoot.Position - myRoot.Position).Magnitude
                if dist < 12 and dist < minDist then
                    minDist = dist; closest = plr
                end
            end
        end
    end
    return closest
end

local function getBatV2Counter()
    local char = LP.Character
    if not char then return nil end
    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Tool") then
            local name = child.Name:lower()
            if name:find("bat") or name:find("slap") or name:find("sword") or name:find("knife") then return child end
        end
    end
    local bp = LP:FindFirstChild("Backpack")
    if bp then
        for _, child in ipairs(bp:GetChildren()) do
            if child:IsA("Tool") then
                local name = child.Name:lower()
                if name:find("bat") or name:find("slap") or name:find("sword") or name:find("knife") then
                    child.Parent = char
                    return child
                end
            end
        end
    end
    if bp then
        for _, child in ipairs(bp:GetChildren()) do
            if child:IsA("Tool") then child.Parent = char; return child end
        end
    end
    return nil
end

local function tryHitBatCounterV2()
    if batCounterV2HitCooldown then return end
    batCounterV2HitCooldown = true
    pcall(function()
        local bat = getBatV2Counter()
        if bat then
            bat:Activate()
            local ev = bat:FindFirstChildWhichIsA("RemoteEvent")
            if ev then ev:FireServer() end
        end
    end)
    task.delay(BAT_COUNTER_V2_SWING_CD, function() batCounterV2HitCooldown = false end)
end

local function executeBatCounterV2()
    local now = _tick()
    if now - (_lastBatCounterV2Time or 0) < (_batCounterV2Cooldown or 0.01) then return end
    if batCounterV2Debounce then return end
    batCounterV2Debounce = true
    _lastBatCounterV2Time = now
    local attacker = getAttackingPlayerWithAnimal()
    if not attacker then batCounterV2Debounce = false; return end
    if isPlayerRagdolled(attacker) then batCounterV2Debounce = false; return end
    if not hasAnimalEquipped(attacker) then batCounterV2Debounce = false; return end
    _batCounterV2OriginalTpState = batDesyncTpEnabled
    local tpWasEnabled = batDesyncTpEnabled
    if not tpWasEnabled then
        startBatDesyncTp()
        if batDesyncTpSetVisual then batDesyncTpSetVisual(true) end
    end
    local function doCounterHit()
        local char = LP.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local attChar = attacker.Character
        if not attChar then return end
        local attRoot = attChar:FindFirstChild("HumanoidRootPart")
        if not attRoot then return end
        if not hasAnimalEquipped(attacker) then batCounterV2Debounce = false; return end
        if sethiddenproperty then sethiddenproperty(hrp, "PhysicsRepRootPart", attRoot) end
        local targetPos = attRoot.Position + _V3new(0, 0.9, 0)
        if (hrp.Position - targetPos).Magnitude > 8 then hrp.CFrame = _CFnew(targetPos) end
        tryHitBatCounterV2()
        task.delay(0.05, function() tryHitBatCounterV2() end)
        task.delay(0.1, function() tryHitBatCounterV2() end)
    end
    doCounterHit()
    task.delay(0.2, function()
        if not _batCounterV2OriginalTpState and batDesyncTpEnabled then
            stopBatDesyncTp()
            if batDesyncTpSetVisual then batDesyncTpSetVisual(false) end
        end
        batCounterV2Debounce = false
    end)
end

function stopBatCounterV2()
    if batCounterV2Conn then
        batCounterV2Conn:Disconnect()
        batCounterV2Conn = nil
    end
    batCounterV2Debounce = false
    batCounterV2HitCooldown = false
end

function startBatCounterV2()
    if batCounterV2Conn then return end
    batCounterV2Conn = RunService.Heartbeat:Connect(function()
        if not batCounterV2Enabled then return end
        if batCounterV2Debounce then return end
        local character = LP.Character
        if not character then return end
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if not humanoid or humanoid.Health <= 0 then return end
        local state = humanoid:GetState()
        local isBeingAttacked = state == Enum.HumanoidStateType.Physics or
                               state == Enum.HumanoidStateType.Ragdoll or
                               state == Enum.HumanoidStateType.FallingDown or
                               state == Enum.HumanoidStateType.GettingUp or
                               state == Enum.HumanoidStateType.Stunned
        if isBeingAttacked then
            local attacker = getAttackingPlayerWithAnimal()
            if attacker then
                if not isPlayerRagdolled(attacker) then
                    if hasAnimalEquipped(attacker) then
                        executeBatCounterV2()
                    end
                end
            end
        end
    end)
end

function toggleBatCounterV2()
    batCounterV2Enabled = not batCounterV2Enabled
    if batCounterV2Enabled then startBatCounterV2() else stopBatCounterV2() end
    return batCounterV2Enabled
end

function updateUIFromLoaded()
    task.wait()
    if normalBox then normalBox.Text = tostring(NS) end
    if carryBox then carryBox.Text = tostring(CS) end
    if radInput then radInput.Text = tostring(CONFIG.STEAL_RANGE) end
    if laggerBox then laggerBox.Text = tostring(LAGGER_SPEED) end
    if lagger2Box then lagger2Box.Text = tostring(LAGGER_CARRY_SPEED) end
    if batSpeedBox then batSpeedBox.Text = tostring(BAT_AIMBOT_SPEED) end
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
        pbFrame.Position = UDim2.new(savedProgressBarPos.XScale or 0.5, savedProgressBarPos.XOffset or -160, savedProgressBarPos.YScale or 0.80, savedProgressBarPos.YOffset or 0)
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

    if mirrorTpEnabled then
        if setMirrorTpVisual then setMirrorTpVisual(true) end
        startMirrorTP()
    else
        if setMirrorTpVisual then setMirrorTpVisual(false) end
        stopMirrorTP()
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
    if batCounterV2Enabled and setBatCounterV2Visual then
        setBatCounterV2Visual(true)
        startBatCounterV2()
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

    if batDesyncTpEnabled then
        if batDesyncTpSetVisual then batDesyncTpSetVisual(true) end
        if not batDesyncTpConn then startBatDesyncTp() end
        if updateTpBatButtonWithAntiDie then updateTpBatButtonWithAntiDie(true) end
    else
        if batDesyncTpSetVisual then batDesyncTpSetVisual(false) end
        if updateTpBatButtonWithAntiDie then updateTpBatButtonWithAntiDie(false) end
    end

    if stretchEnabled then
        enableStretch()
        if _G.stretchToggleSetter then _G.stretchToggleSetter(true) end
    else
        if _G.stretchToggleSetter then _G.stretchToggleSetter(false) end
    end

    if mobSetAutoBat then mobSetAutoBat(false) end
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
end

-- =====================================================================
-- ARRANQUE BLINDADO
-- =====================================================================
local _bootErrors = {}

local function _bootSection(name, fn)
    print("[Y-out Boot] Iniciando:", name)
    local ok, err = pcall(fn)
    if not ok then
        print("[Y-out Boot] FALLÓ:", name, tostring(err))
        table.insert(_bootErrors, {name = name, err = tostring(err)})
        warn("[Y-out Boot] Error en '" .. name .. "': " .. tostring(err))
    else
        print("[Y-out Boot] OK:", name)
    end
    return ok
end

_bootSection("buildGui", function()
    buildGui()
end)

if gui and main then
    _bootSection("loadAllSettings", function()
        if loadAllSettings() then
            updateUIFromLoaded()
            if setAimbotVisual then setAimbotVisual(aimbotEnabled) end
            if mobSetAimbot then mobSetAimbot(aimbotEnabled) end
            if setMirrorTpVisual then setMirrorTpVisual(mirrorTpEnabled) end
            if setSafeModeVisual then setSafeModeVisual(safeModeEnabled) end
            if setKickWarningVisual then setKickWarningVisual(kickWarningEnabled) end
            if setE01WarningVisual then setE01WarningVisual(CleanHubShowE01Warning) end
            if setBaseSkinVisual then setBaseSkinVisual(baseSkinEnabled) end
            if setBrainrotXRayVisual then setBrainrotXRayVisual(brainrotXRayEnabled) end
            if aimbotEnabled and type(startAimbotAdapt) == "function" then
                task.defer(startAimbotAdapt)
            end
            if mirrorTpEnabled and type(startMirrorTP) == "function" then
                task.defer(startMirrorTP)
            end
            if brainrotXRayEnabled and type(brainrotXRayStart) == "function" then
                task.defer(brainrotXRayStart)
            end
            if setBrainrotXRayVisual then setBrainrotXRayVisual(brainrotXRayEnabled) end
        end
    end)

        _bootSection("createMobilePanel", function()
        MobilePanel = createMobilePanel()
    end)

    _bootSection("createTpBatFloatingButton", function()
        tpBatFloatingButton = createTpBatFloatingButton()
    end)

    _bootSection("createBatV2FloatingButton", function()
        batV2FloatingButton = createBatV2FloatingButton()
    end)

    _bootSection("createInstaResetFloatingButton", function()
        instaResetFloatingButton = createInstaResetFloatingButton()
    end)

    if hideButtonsEnabled then
        _bootSection("applyHideButtons", function()
            applyHideButtons(true)
            if setHideButtonsVisual then setHideButtonsVisual(true) end
        end)
    end

    _bootSection("localizeYoutInterface", function()
        if gui then localizeYoutInterface(gui) end
        if MobilePanel then localizeYoutInterface(MobilePanel) end
        if tpBatFloatingButton then localizeYoutInterface(tpBatFloatingButton) end
        if instaResetFloatingButton then localizeYoutInterface(instaResetFloatingButton) end
    end)

    if LP.Character then
        task.spawn(function()
            task.wait(0.1)
            if waitForCharReady(LP.Character, 5) then
                pcall(function() captureOriginalAppearance(LP.Character) end)
                pcall(function() setupMovementAndIndicators(LP.Character) end)
                if currentAnimPack ~= "Off" then
                    pcall(function() startAnimPack(currentAnimPack) end)
                end
                pcall(function() applyOutfitByIndex(currentOutfitIndex) end)
            end
        end)
    end

    if #_bootErrors > 0 then
        task.defer(function()
            pcall(function()
                local env = (getgenv and getgenv()) or _G
                local writeFn = env.writefile or (syn and syn.writefile)
                if type(writeFn) == "function" then
                    local log = "[Y-out Boot Errors] " .. os.date("%Y-%m-%d %H:%M:%S") .. "\n"
                    for _, e in ipairs(_bootErrors) do
                        log = log .. e.name .. ": " .. e.err .. "\n"
                    end
                    pcall(writeFn, "Yout_boot_errors.txt", log)
                    warn("[Y-out] Errores escritos a Yout_boot_errors.txt")
                end
            end)
        end)

        task.defer(function()
            pcall(function()
                local errGui = Instance.new("ScreenGui")
                errGui.Name = "YoutBootErrors"
                errGui.ResetOnSpawn = false
                errGui.DisplayOrder = 999
                local okCg, cg = pcall(function() return game:GetService("CoreGui") end)
                if okCg and cg then
                    pcall(function() errGui.Parent = cg end)
                end
                if not errGui.Parent then errGui.Parent = LP:WaitForChild("PlayerGui") end

                local frame = Instance.new("Frame", errGui)
                frame.Size = UDim2.new(0, 460, 0, 60 + #_bootErrors * 22)
                frame.Position = UDim2.new(0, 10, 1, -80 - #_bootErrors * 22)
                frame.BackgroundColor3 = Color3.fromRGB(40, 10, 15)
                frame.BorderSizePixel = 0
                Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)
                local stroke = Instance.new("UIStroke", frame)
                stroke.Color = Color3.fromRGB(255, 80, 90)
                stroke.Thickness = 1.5

                local title = Instance.new("TextLabel", frame)
                title.Size = UDim2.new(1, -20, 0, 24)
                title.Position = UDim2.new(0, 10, 0, 8)
                title.BackgroundTransparency = 1
                title.Text = "⚠ Y-out: " .. #_bootErrors .. " sección(es) fallaron"
                title.TextColor3 = Color3.fromRGB(255, 100, 110)
                title.Font = Enum.Font.GothamBold
                title.TextSize = 13
                title.TextXAlignment = Enum.TextXAlignment.Left

                for i, e in ipairs(_bootErrors) do
                    local lbl = Instance.new("TextLabel", frame)
                    lbl.Size = UDim2.new(1, -20, 0, 18)
                    lbl.Position = UDim2.new(0, 10, 0, 34 + (i - 1) * 20)
                    lbl.BackgroundTransparency = 1
                    lbl.Text = "• " .. e.name .. ": " .. e.err:sub(1, 110)
                    lbl.TextColor3 = Color3.fromRGB(255, 180, 180)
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
                copyBtn.MouseButton1Click:Connect(function()
                    local buf = ""
                    for _, e in ipairs(_bootErrors) do
                        buf = buf .. e.name .. ": " .. e.err .. "\n"
                    end
                    pcall(function()
                        if setclipboard then setclipboard(buf) end
                    end)
                    copyBtn.Text = "¡COPIADO!"
                    task.delay(1.2, function() copyBtn.Text = "COPIAR LOG" end)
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
                closeBtn.MouseButton1Click:Connect(function()
                    pcall(function() errGui:Destroy() end)
                end)

                task.delay(60, function()
                    pcall(function() errGui:Destroy() end)
                end)
            end)
        end)
    end
else
    warn("[Y-out Boot] Fatal: buildGui falló. El script no puede continuar.")
end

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
                if stopBatCounterV2 then stopBatCounterV2() end
                if stopMedusaCounter then stopMedusaCounter() end
                if not _tpBatUnwalkForced and stopUnwalk then stopUnwalk() end
                if stopDropBrainrot then stopDropBrainrot() end
                if autoBatEnabled and disableAutoBat then disableAutoBat() end
                if batDesyncTpEnabled and stopBatDesyncTp then stopBatDesyncTp() end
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
                if batDesyncTpEnabled then task.defer(startBatDesyncTp) end
                if bodyLockEnabled and _blSuppressCount == 0 then startBodyLock() end

                if medusaCounterEnabled then
                    setupMedusaCounter(char)
                    if setMedusaVisual then setMedusaVisual(true) end
                else
                    stopMedusaCounter()
                    if setMedusaVisual then setMedusaVisual(false) end
                end

                if batCounterEnabled then startBatCounter() end
                if batCounterV2Enabled then startBatCounterV2() end
                if unwalkEnabled and not _tpBatUnwalkForced then startUnwalk() end
                if currentAnimPack ~= "Off" then task.wait(0.3); startAnimPack(currentAnimPack) end

                updateProgressBarVisibility()
                refreshSpeedModeLabel()

                pcall(function() applyOutfitByIndex(currentOutfitIndex) end)
                if outfitSelectorLabel then outfitSelectorLabel.Text = OUTFITS[currentOutfitIndex].label end
            end)
        end)
    end)
end

local lastLaggerToggle = 0
local LAGGER_COOLDOWN = 0.3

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
    if kbMatch(KB.TPBat, kc) then
        toggleBatDesyncTp()
        if batDesyncTpSetVisual then batDesyncTpSetVisual(batDesyncTpEnabled) end
        if tpBatFloatingButton then
            local btnFrame = tpBatFloatingButton:FindFirstChild("Frame")
            if btnFrame then paintFloatingBtn(btnFrame, batDesyncTpEnabled) end
        end
        return
    end

    if kbMatch(KB.BatV2, kc) then
        toggleBatV2()
        if autoBatV2SetVisual then autoBatV2SetVisual(autoBatV2Enabled) end
        if batV2FloatingButton then
            local btnFrame = batV2FloatingButton:FindFirstChild("Frame")
            if btnFrame then paintFloatingBtn(btnFrame, autoBatV2Enabled) end
        end
        return
    end

    if kbMatch(KB.GuiHide, kc) then
        if main then
            if main.Visible then hideGui() else showGui() end
        end
        return
    end
end)