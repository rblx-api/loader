do
    if _G.LuckRunning then
        pcall(function()
            if _G.Luck and type(_G.Luck.StopAll) == "function" then
                _G.Luck.StopAll()
            end
        end)
        local oldNames = {
            Luck = true,
            LuckMobilePanel = true,
            LuckTPBatButton = true,
            LuckIntro = true,
            KillHub = true,
            KillHubMobilePanel = true,
            KillTPBatButton = true,
            KillHubIntro = true,
            InstaResetButton = true
        }
        local roots = {game:GetService("CoreGui")}
        local oldPlayer = game:GetService("Players").LocalPlayer
        if oldPlayer then
            local oldPG = oldPlayer:FindFirstChildOfClass("PlayerGui")
            if oldPG then table.insert(roots, oldPG) end
        end
        for _, root in ipairs(roots) do
            for _, obj in ipairs(root:GetChildren()) do
                if oldNames[obj.Name] then
                    pcall(function() obj:Destroy() end)
                end
            end
        end
    end
    _G.LuckRunning = true
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local HS = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LP = Players.LocalPlayer
local camera = workspace.CurrentCamera
local ContentProvider = game:GetService("ContentProvider")


local CONFIG_FILE = "LUCK_ONLY_Config_v3.json"
local CONFIG_BACKUP = "LUCK_ONLY_Config_v3.bak"
local KEYBINDS_FILE = "LUCK_ONLY_Keybinds_v3.json"
local settingsReady = false
local savingSettings = false
local pendingSave = false
local uiPreferences = {visible = true, tab = "Moment", scroll = {}}
local refreshUIPreferences = nil
local autoCarry = {enabled = false, mode = "On Pick Up", range = 15}
WORD_ASSETS = {
    "rbxassetid://101905747019411",
}
WORD_NAMES = {"Luck"}
WORD_SIZES = {
    UDim2.new(0, 170, 0, 58),
}
WORD_POSITIONS = {
    UDim2.new(0.5, 0, 0, -12),
}
currentWordIndex = 1
titleLogoRef = nil
wordSelectorBtnRef = nil

local uiVisual = {
    backgrounds = {
        "rbxassetid://89343311896185",
        "rbxassetid://124639136799748",
        "rbxassetid://126927814482435",
        "rbxassetid://117152388347384",
        "rbxassetid://84474324044786",
        "rbxassetid://128566934047681",
    },
    backgroundIndex = 1,
    weaponSkins = {
        sword = "Off", medusa = "Off", generation = 0,
        options = {sword = {"Off", "Katana", "Scythe", "Ban Hammer"},
            medusa = {"Off", "Bomb", "Skull", "Golden Eagle"}},
    },
    tweens = setmetatable({}, {__mode = "k"}),
}

function uiVisual.tween(object, properties, duration)
    if not object or not object.Parent then return end
    local old = uiVisual.tweens[object]
    if old then old:Cancel() end
    local tween = TS:Create(object, TweenInfo.new(duration or 0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), properties)
    uiVisual.tweens[object] = tween
    tween:Play()
    return tween
end

function uiVisual.decorate(root)
    local function attach(button)
        if not button:IsA("GuiButton") or button:GetAttribute("NoPressAnimation") or button:FindFirstChild("PressScale") then return end
        local scale = Instance.new("UIScale", button)
        scale.Name = "PressScale"
        local pressed = false
        button.InputBegan:Connect(function(input)
            if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
            if pressed then return end
            pressed = true
            uiVisual.tween(scale, {Scale = 0.96}, 0.10)
            local release
            release = input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End or input.UserInputState == Enum.UserInputState.Cancel then
                    release:Disconnect()
                    pressed = false
                    uiVisual.tween(scale, {Scale = 1}, 0.16)
                end
            end)
        end)
        button.Activated:Connect(function()
            if pressed then return end
            uiVisual.tween(scale, {Scale = 0.96}, 0.08)
            task.delay(0.08, function() uiVisual.tween(scale, {Scale = 1}, 0.16) end)
        end)
    end
    for _, child in ipairs(root:GetDescendants()) do attach(child) end
    root.DescendantAdded:Connect(attach)
end

local _wf = nil
local _rf = nil
local _if = nil

local function _resolveFS()
    if not _wf then _wf = writefile or (syn and syn.writefile) or (getgenv and getgenv().writefile) end
    if not _rf then _rf = readfile or (syn and syn.readfile) or (getgenv and getgenv().readfile) end
    if not _if then _if = isfile or (syn and syn.isfile) or (getgenv and getgenv().isfile) end
end

local function _ace_writefile(path, data)
    _resolveFS()
    if type(_wf) ~= "function" then return false end
    local ok, result = pcall(_wf, path, data)
    return ok and result ~= false
end
local function _ace_readfile(path)
    _resolveFS()
    if type(_rf) == "function" then
        local ok, r = pcall(_rf, path)
        if ok then return r end
    end
    return nil
end
local function _ace_isfile(path)
    _resolveFS()
    if type(_if) == "function" then
        local ok, r = pcall(_if, path)
        if ok then return r end
    end
    local r = _ace_readfile(path)
    return r ~= nil and r ~= ""
end
local function canSaveConfig()
    _resolveFS()
    return type(_wf) == "function" and type(_rf) == "function"
end


local function runIntro()
    local INTRO_IMAGE = "rbxassetid://101905747019411"
    local MUSIC_URL = "https://file.garden/algLafWA1jk8WMfK/Airplane%20Mode_spotdown.org.mp3"
    local MUSIC_FILE = "Luck_Airplane_Mode_FINAL.mp3"
    local INTRO_LENGTH = 9
    local finished = false
    local particleFolder = nil

    pcall(function()
        ContentProvider:PreloadAsync({INTRO_IMAGE})
    end)

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "LuckIntro"
    screenGui.ResetOnSpawn = false
    screenGui.IgnoreGuiInset = true
    screenGui.DisplayOrder = 999
    screenGui.Parent = LP:FindFirstChild("PlayerGui") or LP:WaitForChild("PlayerGui")

    local frame = Instance.new("Frame")
    frame.Size = UDim2.fromScale(1, 1)
    frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    frame.BackgroundTransparency = 1
    frame.BorderSizePixel = 0
    frame.Parent = screenGui

    local glowFar = Instance.new("ImageLabel")
    glowFar.Name = "GlowFar"
    glowFar.AnchorPoint = Vector2.new(0.5, 0.5)
    glowFar.Position = UDim2.fromScale(0.5, 0.5)
    glowFar.Size = UDim2.new(0, 395, 0, 151)
    glowFar.BackgroundTransparency = 1
    glowFar.Image = INTRO_IMAGE
    glowFar.ImageColor3 = Color3.fromRGB(170, 170, 170)
    glowFar.ImageTransparency = 1
    glowFar.ScaleType = Enum.ScaleType.Fit
    glowFar.ZIndex = 1
    glowFar.Parent = frame

    local glowNear = Instance.new("ImageLabel")
    glowNear.Name = "GlowNear"
    glowNear.AnchorPoint = Vector2.new(0.5, 0.5)
    glowNear.Position = UDim2.fromScale(0.5, 0.5)
    glowNear.Size = UDim2.new(0, 365, 0, 141)
    glowNear.BackgroundTransparency = 1
    glowNear.Image = INTRO_IMAGE
    glowNear.ImageColor3 = Color3.fromRGB(225, 225, 225)
    glowNear.ImageTransparency = 1
    glowNear.ScaleType = Enum.ScaleType.Fit
    glowNear.ZIndex = 2
    glowNear.Parent = frame

    local logo = Instance.new("ImageLabel")
    logo.Name = "LuckWords"
    logo.AnchorPoint = Vector2.new(0.5, 0.5)
    logo.Position = UDim2.fromScale(0.5, 0.5)
    logo.Size = UDim2.new(0, 340, 0, 131)
    logo.BackgroundTransparency = 1
    logo.Image = INTRO_IMAGE
    logo.ImageTransparency = 1
    logo.ScaleType = Enum.ScaleType.Fit
    logo.ZIndex = 4
    logo.Parent = frame

    local logoScale = Instance.new("UIScale")
    logoScale.Scale = 0.82
    logoScale.Parent = logo

    local subtitle = Instance.new("TextLabel")
    subtitle.Name = "Subtitle"
    subtitle.AnchorPoint = Vector2.new(0.5, 0)
    subtitle.Position = UDim2.new(0.5, 0, 0.5, 48)
    subtitle.Size = UDim2.new(0, 360, 0, 24)
    subtitle.BackgroundTransparency = 1
    subtitle.Text = "• https://discord.gg/luck"
    subtitle.TextTransparency = 1
    subtitle.TextColor3 = Color3.fromRGB(238, 238, 238)
    subtitle.Font = Enum.Font.GothamBold
    subtitle.TextSize = 15
    subtitle.ZIndex = 4
    subtitle.Parent = frame

    local subtitleStroke = Instance.new("UIStroke")
    subtitleStroke.Color = Color3.fromRGB(120, 120, 120)
    subtitleStroke.Thickness = 1
    subtitleStroke.Transparency = 1
    subtitleStroke.Parent = subtitle

    local shineHolder = Instance.new("Frame")
    shineHolder.Name = "ShineHolder"
    shineHolder.AnchorPoint = Vector2.new(0.5, 0.5)
    shineHolder.Position = logo.Position
    shineHolder.Size = logo.Size
    shineHolder.BackgroundTransparency = 1
    shineHolder.ClipsDescendants = true
    shineHolder.ZIndex = 5
    shineHolder.Parent = frame

    local shine = Instance.new("Frame")
    shine.Name = "Shine"
    shine.AnchorPoint = Vector2.new(0.5, 0.5)
    shine.Position = UDim2.new(0, -120, 0.5, 0)
    shine.Size = UDim2.new(0, 135, 1.8, 0)
    shine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    shine.BackgroundTransparency = 0.55
    shine.BorderSizePixel = 0
    shine.Rotation = 16
    shine.ZIndex = 5
    shine.Parent = shineHolder
    local shineGradient = Instance.new("UIGradient")
    shineGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.25, 0.82),
        NumberSequenceKeypoint.new(0.5, 0.28),
        NumberSequenceKeypoint.new(0.75, 0.82),
        NumberSequenceKeypoint.new(1, 1)
    })
    shineGradient.Parent = shine

    local ghostLeft = Instance.new("ImageLabel")
    ghostLeft.Name = "GhostLeft"
    ghostLeft.AnchorPoint = Vector2.new(0.5, 0.5)
    ghostLeft.Position = UDim2.new(0.5, -5, 0.5, 0)
    ghostLeft.Size = logo.Size
    ghostLeft.BackgroundTransparency = 1
    ghostLeft.Image = INTRO_IMAGE
    ghostLeft.ImageColor3 = Color3.fromRGB(145, 145, 145)
    ghostLeft.ImageTransparency = 1
    ghostLeft.ScaleType = Enum.ScaleType.Fit
    ghostLeft.ZIndex = 3
    ghostLeft.Parent = frame

    local ghostRight = ghostLeft:Clone()
    ghostRight.Name = "GhostRight"
    ghostRight.Position = UDim2.new(0.5, 5, 0.5, 0)
    ghostRight.ImageColor3 = Color3.fromRGB(235, 235, 235)
    ghostRight.Parent = frame

    local pulseRing1 = Instance.new("Frame")
    pulseRing1.Name = "PulseRing1"
    pulseRing1.AnchorPoint = Vector2.new(0.5, 0.5)
    pulseRing1.Position = UDim2.fromScale(0.5, 0.5)
    pulseRing1.Size = UDim2.new(0, 430, 0, 120)
    pulseRing1.BackgroundTransparency = 1
    pulseRing1.ZIndex = 1
    pulseRing1.Parent = frame
    local pulseStroke1 = Instance.new("UIStroke")
    pulseStroke1.Color = Color3.fromRGB(210, 210, 210)
    pulseStroke1.Thickness = 1.2
    pulseStroke1.Transparency = 1
    pulseStroke1.Parent = pulseRing1
    Instance.new("UICorner", pulseRing1).CornerRadius = UDim.new(1, 0)

    local pulseRing2 = pulseRing1:Clone()
    pulseRing2.Name = "PulseRing2"
    pulseRing2.Size = UDim2.new(0, 470, 0, 135)
    pulseRing2.Parent = frame
    local pulseStroke2 = pulseRing2:FindFirstChildOfClass("UIStroke")

    local sparkFolder = Instance.new("Folder")
    sparkFolder.Name = "LuckIntroSparks"
    sparkFolder.Parent = frame

    local function flashSpark(x, y, delayTime, scale)
        task.delay(delayTime, function()
            if finished or not sparkFolder.Parent then return end
            local holder = Instance.new("Frame")
            holder.AnchorPoint = Vector2.new(0.5, 0.5)
            holder.Position = UDim2.new(0.5, x, 0.5, y)
            holder.Size = UDim2.new(0, 2, 0, 2)
            holder.BackgroundTransparency = 1
            holder.ZIndex = 7
            holder.Parent = sparkFolder

            local h = Instance.new("Frame")
            h.AnchorPoint = Vector2.new(0.5, 0.5)
            h.Position = UDim2.fromScale(0.5, 0.5)
            h.Size = UDim2.new(0, 0, 0, 2)
            h.BackgroundColor3 = Color3.fromRGB(255,255,255)
            h.BackgroundTransparency = 0.12
            h.BorderSizePixel = 0
            h.Parent = holder

            local v = h:Clone()
            v.Size = UDim2.new(0, 2, 0, 0)
            v.Parent = holder

            local s = scale or 1
            TS:Create(h, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(0, 42*s, 0, 2)}):Play()
            TS:Create(v, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(0, 2, 0, 42*s)}):Play()
            task.delay(0.16, function()
                if not holder.Parent then return end
                TS:Create(h, TweenInfo.new(0.3), {BackgroundTransparency = 1, Size = UDim2.new(0, 10*s, 0, 1)}):Play()
                TS:Create(v, TweenInfo.new(0.3), {BackgroundTransparency = 1, Size = UDim2.new(0, 1, 0, 10*s)}):Play()
                task.delay(0.35, function() pcall(function() holder:Destroy() end) end)
            end)
        end)
    end

    flashSpark(-215, -42, 1.55, 0.8)
    flashSpark(205, 18, 2.25, 1.0)
    flashSpark(-118, 58, 3.35, 0.65)
    flashSpark(118, -55, 4.15, 0.75)

    particleFolder = Instance.new("Folder")
    particleFolder.Name = "LuckIntroParticles"
    particleFolder.Parent = frame

    local function emitParticle(delayTime)
        task.delay(delayTime or 0, function()
            if finished or not particleFolder or not particleFolder.Parent then return end
            local dot = Instance.new("Frame")
            dot.AnchorPoint = Vector2.new(0.5, 0.5)
            dot.Size = UDim2.new(0, math.random(3, 7), 0, math.random(3, 7))
            dot.Position = UDim2.new(0.5, math.random(-250, 250), 0.5, math.random(-70, 70))
            dot.BackgroundColor3 = math.random() > 0.5 and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(188, 188, 188)
            dot.BackgroundTransparency = 0.25
            dot.BorderSizePixel = 0
            dot.ZIndex = 3
            dot.Parent = particleFolder
            local corner = Instance.new("UICorner")
            corner.CornerRadius = UDim.new(1, 0)
            corner.Parent = dot
            local targetPos = UDim2.new(dot.Position.X.Scale, dot.Position.X.Offset + math.random(-24, 24), dot.Position.Y.Scale, dot.Position.Y.Offset - math.random(20, 48))
            TS:Create(dot, TweenInfo.new(math.random(90, 145) / 100, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Position = targetPos,
                BackgroundTransparency = 1
            }):Play()
            task.delay(1.6, function()
                pcall(function() dot:Destroy() end)
            end)
        end)
    end

    for i = 1, 18 do
        emitParticle((i - 1) * 0.12)
    end

    local sound
    pcall(function()
        local oldSound = workspace:FindFirstChild("LuckIntroMusic")
        if oldSound then
            pcall(function() oldSound:Stop() end)
            pcall(function() oldSound:Destroy() end)
        end
        if isfile(MUSIC_FILE) and type(delfile) == "function" then
            pcall(function() delfile(MUSIC_FILE) end)
        end
        writefile(MUSIC_FILE, game:HttpGet(MUSIC_URL))
        sound = Instance.new("Sound")
        sound.Name = "LuckIntroMusic"
        sound.SoundId = getcustomasset(MUSIC_FILE)
        sound.Volume = 1
        sound.Parent = workspace
        sound:Play()
    end)

    local function finishIntro()
        if finished then return end
        finished = true

        pcall(function()
            TS:Create(logo, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                ImageTransparency = 1
            }):Play()
            TS:Create(glowNear, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                ImageTransparency = 1
            }):Play()
            TS:Create(glowFar, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                ImageTransparency = 1
            }):Play()
            TS:Create(ghostLeft, TweenInfo.new(0.25), {ImageTransparency = 1}):Play()
            TS:Create(ghostRight, TweenInfo.new(0.25), {ImageTransparency = 1}):Play()
            TS:Create(pulseStroke1, TweenInfo.new(0.25), {Transparency = 1}):Play()
            if pulseStroke2 then TS:Create(pulseStroke2, TweenInfo.new(0.25), {Transparency = 1}):Play() end
            TS:Create(subtitle, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                TextTransparency = 1
            }):Play()
            TS:Create(subtitleStroke, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Transparency = 1
            }):Play()
        end)

        if particleFolder then
            for _, obj in ipairs(particleFolder:GetChildren()) do
                if obj:IsA("Frame") then
                    pcall(function()
                        TS:Create(obj, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                            BackgroundTransparency = 1
                        }):Play()
                    end)
                end
            end
        end

        task.delay(0.7, function()
            if sound then
                pcall(function() sound:Stop() end)
                pcall(function() sound:Destroy() end)
            end
            pcall(function() screenGui:Destroy() end)
        end)
    end

    TS:Create(glowFar, TweenInfo.new(2.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        ImageTransparency = 0.88
    }):Play()
    TS:Create(glowNear, TweenInfo.new(2.0, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        ImageTransparency = 0.72
    }):Play()
    TS:Create(logo, TweenInfo.new(2.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        ImageTransparency = 0
    }):Play()
    TS:Create(logoScale, TweenInfo.new(2.7, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Scale = 1.02
    }):Play()

    task.delay(1.2, function()
        if finished or not subtitle.Parent then return end
        TS:Create(subtitle, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            TextTransparency = 0.08
        }):Play()
        TS:Create(subtitleStroke, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Transparency = 0.45
        }):Play()
    end)

    task.delay(2.05, function()
        if finished or not shine.Parent then return end
        shine.Position = UDim2.new(0, -140, 0.5, 0)
        TS:Create(shine, TweenInfo.new(0.95, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = UDim2.new(1, 140, 0.5, 0),
            BackgroundTransparency = 0.75
        }):Play()
    end)

    task.delay(3.05, function()
        if finished or not logoScale.Parent then return end
        local tweenOut = TS:Create(logoScale, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = 1.045})
        tweenOut:Play()
        tweenOut.Completed:Connect(function()
            if finished or not logoScale.Parent then return end
            TS:Create(logoScale, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = 1.0}):Play()
        end)
    end)

    task.delay(1.65, function()
        if finished or not ghostLeft.Parent then return end
        ghostLeft.ImageTransparency = 0.92
        ghostRight.ImageTransparency = 0.94
        TS:Create(ghostLeft, TweenInfo.new(0.42, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = UDim2.new(0.5, -13, 0.5, 0), ImageTransparency = 1
        }):Play()
        TS:Create(ghostRight, TweenInfo.new(0.42, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = UDim2.new(0.5, 13, 0.5, 0), ImageTransparency = 1
        }):Play()
    end)

    task.delay(2.7, function()
        if finished or not pulseRing1.Parent then return end
        pulseRing1.Size = UDim2.new(0, 430, 0, 120)
        pulseStroke1.Transparency = 0.72
        TS:Create(pulseRing1, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(0, 690, 0, 205)}):Play()
        TS:Create(pulseStroke1, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Transparency = 1}):Play()
    end)

    task.delay(3.65, function()
        if finished or not pulseRing2.Parent or not pulseStroke2 then return end
        pulseRing2.Size = UDim2.new(0, 450, 0, 128)
        pulseStroke2.Transparency = 0.8
        TS:Create(pulseRing2, TweenInfo.new(0.85, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2.new(0, 760, 0, 225)}):Play()
        TS:Create(pulseStroke2, TweenInfo.new(0.85, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Transparency = 1}):Play()
    end)

    task.delay(4.55, function()
        if finished or not logoScale.Parent then return end
        TS:Create(glowNear, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {ImageTransparency = 0.58}):Play()
        TS:Create(logoScale, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = 1.025}):Play()
        task.delay(0.24, function()
            if finished or not logoScale.Parent then return end
            TS:Create(glowNear, TweenInfo.new(0.38), {ImageTransparency = 0.72}):Play()
            TS:Create(logoScale, TweenInfo.new(0.38), {Scale = 1.0}):Play()
        end)
    end)

    local skip = Instance.new("TextButton")
    skip.Size = UDim2.fromScale(1, 1)
    skip.BackgroundTransparency = 1
    skip.Text = ""
    skip.ZIndex = 20
    skip.Parent = frame
    skip.Activated:Connect(finishIntro)

    task.delay(INTRO_LENGTH, finishIntro)

    while screenGui and screenGui.Parent do
        task.wait()
    end
end

runIntro()


_G.Luck = _G.Luck or {}
_G.Luck.Connections = {
    aimbot = nil,
    autoLeft = nil,
    autoRight = nil,
    bodyLock = nil,
    dropBrainrot = nil,
    antiRagdoll = nil,
    infJump = nil,
    autoTPDown = nil,
    enemySpeed = nil,
    movement = nil,
    stepped = nil,
    stretch = nil,
    stretchFov = nil,
    antiLagDesc = nil,
    esp = nil,
    batCounter = nil,
    medusa = {},
    steal = nil,
    progress = nil,
    speedRender = nil,
    speedPost = nil,
    headless = nil,
}
_G.Luck.Active = {
    autoBat = false,
    autoLeft = false,
    autoRight = false,
    bodyLock = false,
    antiRagdoll = false,
    antiDie = false,
    jump = false,
    medusa = false,
    batCounter = false,
    autoTPDown = false,
    antiLag = false,
    stretch = false,
    esp = false,
    steal = false,
}
_G.Luck.SafeModeLocked = false

_G.Luck.OriginalOutfit = {shirt = nil, pants = nil}
_G.Luck.OriginalAccessories = {}


local carrySpeedActive = false
local laggerModeEnabled = false
local laggerCarryActive = false

local MOVE_KEYS = {
    [Enum.KeyCode.W] = true, [Enum.KeyCode.A] = true,
    [Enum.KeyCode.S] = true, [Enum.KeyCode.D] = true,
}
local lastMoveDir = Vector3.zero

local velChecked = {}
local hookedVelParts = {}

local function setupVelChecked(char)
    velChecked = {}
    if not char then return end
    local hrp = char:WaitForChild("HumanoidRootPart", 5)
    if hrp then velChecked[hrp] = true end
    return hrp
end

local function hookVelHRP(hrp)
    if not hrp or hookedVelParts[hrp] then return end
    hookedVelParts[hrp] = true
    local mt = getrawmetatable(hrp)
    if not mt then return end
    setreadonly(mt, false)
    local originalVelIndex = rawget(mt, "__index")
    mt.__index = newcclosure(function(self, key)
        if not checkcaller() and velChecked[self] and (key == "AssemblyLinearVelocity" or key == "Velocity") then
            local real
            if type(originalVelIndex) == "function" then
                real = originalVelIndex(self, key)
            elseif type(originalVelIndex) == "table" then
                real = originalVelIndex[key]
            end
            if real.Magnitude > 20 then
                return real.Unit * 20
            end
            return real
        end
        if type(originalVelIndex) == "function" then
            return originalVelIndex(self, key)
        elseif type(originalVelIndex) == "table" then
            return originalVelIndex[key]
        end
    end)
    setreadonly(mt, true)
end

if LP.Character then
    local hrp = setupVelChecked(LP.Character)
    hookVelHRP(hrp)
end
LP.CharacterAdded:Connect(function(char)
    hookedVelParts = {}
    local hrp = setupVelChecked(char)
    hookVelHRP(hrp)
end)

local function getActiveMoveSpeed()
    if laggerToggled == true then
        if tonumber(laggerLevel) == 2 then
            return tonumber(LAGGER_SPEED_2) or 15
        end
        return tonumber(LAGGER_SPEED_1) or 29
    end
    if speedMode == true then
        return tonumber(CS) or 28.8
    end
    return tonumber(NS) or 59.5
end

local function applyVelocitySpeed(dir, speed)
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not char or not hum or not root or hum.Health <= 0 then return end

    if dir and dir.Magnitude > 0.05 then
        pcall(function()
            if root.SetNetworkOwner then root:SetNetworkOwner(LP) end
        end)
        local unit = dir.Unit
        root.AssemblyLinearVelocity = Vector3.new(unit.X * speed, root.AssemblyLinearVelocity.Y, unit.Z * speed)
    else
        root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
    end
end

local function isRagdollState(hum)
    if not hum then return true end
    local st = hum:GetState()
    return hum.PlatformStand or st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown
end

local _csData = {
    speedToggled = false,
    laggerMode = 0,
    softStealEnabled = false,
    softStealLatched = false,
    _lvBoost = nil,
    _batAimbotToggled = false,
}
local CarrySystem = setmetatable({}, {
    __newindex = function(t, k, v)
        _csData[k] = v
        if k == "speedToggled" then
            carrySpeedActive = v and true or false
        elseif k == "laggerMode" then
            if v == 0 then
                laggerModeEnabled = false; laggerCarryActive = false
            elseif v == 1 then
                laggerModeEnabled = true; laggerCarryActive = false; carrySpeedActive = false; _csData.speedToggled = false
            elseif v == 2 then
                laggerModeEnabled = false; laggerCarryActive = true; carrySpeedActive = false; _csData.speedToggled = false
            end
        end
    end,
    __index = _csData,
})

function CarrySystem:getCurrentSpeed() return getActiveMoveSpeed() end
function CarrySystem:getActiveSpeed() return getActiveMoveSpeed() end
function CarrySystem:getStatus()
    if laggerCarryActive then return "LAGGER CARRY", LAGGER_SPEED_2
    elseif laggerModeEnabled then return "LAGGER", LAGGER_SPEED_1
    elseif carrySpeedActive then return "CARRY", CS
    else return "NORMAL", NS end
end
function CarrySystem:setNormalSpeed(v)
    v = tonumber(v)
    if not v then return NS end
    NS = math.clamp(v, 0.01, 500)
    return NS
end
function CarrySystem:setCarrySpeed(v)
    v = tonumber(v)
    if not v then return CS end
    CS = math.clamp(v, 0.01, 500)
    return CS
end
function CarrySystem:setLaggerSpeed(v)
    v = tonumber(v)
    if not v then return LAGGER_SPEED_1 end
    LAGGER_SPEED_1 = math.clamp(v, 0.01, 500)
    return LAGGER_SPEED_1
end
function CarrySystem:setLaggerCarrySpeed(v)
    v = tonumber(v)
    if not v then return LAGGER_SPEED_2 end
    LAGGER_SPEED_2 = math.clamp(v, 0.01, 500)
    return LAGGER_SPEED_2
end
function CarrySystem:setSoftStealSpeed(v) end
function CarrySystem:setSoftStealRadius(v) end
function CarrySystem:setSoftStealEnabled(v) end
function CarrySystem:toggleSoftSteal() end
function CarrySystem:toggleCarryMode() self.speedToggled = not carrySpeedActive end
function CarrySystem:setLaggerMode(mode)
    self.laggerMode = mode
end
function CarrySystem:toggleLaggerMode()
    if self.laggerMode == 0 then self:setLaggerMode(1)
    elseif self.laggerMode == 1 then self:setLaggerMode(2)
    else self:setLaggerMode(0) end
end
function CarrySystem:isRunning() return _G.Luck and _G.Luck.Connections and _G.Luck.Connections.speedRender ~= nil end
function CarrySystem:isCarrying() return carrySpeedActive end
function CarrySystem:_applyExactFrame()
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hum or not hrp or hum.Health <= 0 then return end
    if isRagdollState(hum) then
        lastMoveDir = Vector3.zero
        return
    end

    local aimbotActive = (autoBatEnabled or batV2Enabled or autoLeftEnabled or autoRightEnabled) and true or false
    if aimbotActive then return end

    local md = hum.MoveDirection
    local dir = nil
    if md.Magnitude > 0.001 then
        lastMoveDir = md
        dir = md
    elseif lastMoveDir.Magnitude > 0 then
        for key in pairs(MOVE_KEYS) do
            if UIS:IsKeyDown(key) then
                dir = lastMoveDir
                break
            end
        end
    end

    applyVelocitySpeed(dir, getActiveMoveSpeed())
end

function CarrySystem:start()
    if _G.Luck.Connections.speedRender or _G.Luck.Connections.speedPost then return end

    _G.Luck.Connections.speedRender = RunService.PreSimulation:Connect(function()
        CarrySystem:_applyExactFrame()
    end)

    _G.Luck.Connections.speedPost = RunService.PostSimulation:Connect(function()
        CarrySystem:_applyExactFrame()
    end)
end
function CarrySystem:stop()
    if _G.Luck.Connections.speedRender then
        _G.Luck.Connections.speedRender:Disconnect()
        _G.Luck.Connections.speedRender = nil
    end
    if _G.Luck.Connections.speedPost then
        _G.Luck.Connections.speedPost:Disconnect()
        _G.Luck.Connections.speedPost = nil
    end
    lastMoveDir = Vector3.zero
end

_G.__K7_111Velocity = function(root, direction, targetSpeed)
    if not root or not direction or direction.Magnitude <= 0 then return nil end
    local dir = Vector3.new(direction.X, 0, direction.Z)
    if dir.Magnitude <= 0 then return nil end
    dir = dir.Unit
    local speed = tonumber(targetSpeed) or 59
    local currentY = root.AssemblyLinearVelocity.Y
    pcall(function() root:SetNetworkOwner(LP) end)
    root.AssemblyLinearVelocity = Vector3.new(dir.X * speed, currentY, dir.Z * speed)
    return dir
end

_G.__K7_111VelocityIdle = function(root)
    if not root then return end
    local y = root.AssemblyLinearVelocity.Y
    root.AssemblyLinearVelocity = Vector3.new(0, y, 0)
end

function _G.Luck.StopAll()
    if autoCarry.Stop then pcall(autoCarry.Stop) end
    if uiVisual.weaponSkins.Stop then pcall(uiVisual.weaponSkins.Stop) end
    if type(stopBatV2) == "function" then pcall(stopBatV2) end
    for _, conn in pairs(_G.Luck.Connections) do
        if type(conn) == "RBXScriptConnection" then
            pcall(function() conn:Disconnect() end)
        elseif type(conn) == "table" then
            for _, c in ipairs(conn) do
                if type(c) == "RBXScriptConnection" then
                    pcall(function() c:Disconnect() end)
                end
            end
        end
    end
    _G.Luck.Connections.aimbot = nil
    _G.Luck.Connections.autoLeft = nil
    _G.Luck.Connections.autoRight = nil
    _G.Luck.Connections.bodyLock = nil
    _G.Luck.Connections.dropBrainrot = nil
    _G.Luck.Connections.antiRagdoll = nil
    _G.Luck.Connections.infJump = nil
    _G.Luck.Connections.autoTPDown = nil
    _G.Luck.Connections.enemySpeed = nil
    _G.Luck.Connections.movement = nil
    _G.Luck.Connections.stepped = nil
    _G.Luck.Connections.stretch = nil
    _G.Luck.Connections.stretchFov = nil
    _G.Luck.Connections.antiLagDesc = nil
    _G.Luck.Connections.esp = nil
    _G.Luck.Connections.enemyLine = nil
    _G.Luck.Connections.batCounter = nil
    _G.Luck.Connections.medusa = {}
    _G.Luck.Connections.steal = nil
    _G.Luck.Connections.progress = nil
    _G.Luck.Connections.speedRender = nil
    _G.Luck.Connections.speedPost = nil
    _G.Luck.Connections.headless = nil

    _G.Luck.Active.autoBat = false
    _G.Luck.Active.autoLeft = false
    _G.Luck.Active.autoRight = false
    _G.Luck.Active.bodyLock = false
    _G.Luck.Active.antiRagdoll = false
    _G.Luck.Active.antiDie = false
    _G.Luck.Active.jump = false
    _G.Luck.Active.medusa = false
    _G.Luck.Active.batCounter = false
    _G.Luck.Active.autoTPDown = false
    _G.Luck.Active.antiLag = false
    _G.Luck.Active.stretch = false
    _G.Luck.Active.esp = false
    _G.Luck.Active.steal = false

    if stopAntiDie then pcall(stopAntiDie) end
    _G.Luck.SafeModeLocked = false
    _blSuppressCount = 0
    _blWasEnabled = false
    if _blRestoreTimer then task.cancel(_blRestoreTimer); _blRestoreTimer = nil end
end

NS = 59.5
CS = 28.8
LAGGER_SPEED_1 = 29
LAGGER_SPEED_2 = 15
MEDUSA_COOLDOWN = 25
BAT_AIMBOT_SPEED = 58
BAT_V2_SPEED = 60
MOBILE_PANEL_WIDTH = 196
MOBILE_PANEL_HEIGHT = 294
BAT_V2_HIT_DIST = 4.5
_isDraggingButton = false

speedMode = false
antiRagdollEnabled = false
antiDieEnabled = false
jumpEnabled = false
laggerToggled = false
laggerLevel = 1
medusaCounterEnabled = false
batCounterEnabled = false
autoLeftEnabled = false
autoRightEnabled = false
autoBatEnabled = false
batV2Enabled = false
dropMode = 1
antiLagEnabled = false
removeAccessoriesEnabled = false
stretchEnabled = false
uiLocked = false
editModeEnabled = false
uiScaleValue = 100
buttonScaleValue = 1.0
espEnabled = false
enemyLineEnabled = false
ragdollTimerEnabled = false
tpBatEnabled = false
headlessEnabled = false
korbloxEnabled = false
setHeadlessVisual = nil
setKorbloxVisual = nil

CONFIG = {
    AUTO_STEAL_ENABLED = false,
    STEAL_RANGE = 63,
}

local Steal = {
    AutoStealEnabled = false,
    StealRadius = 63,
}

local selectedStealMode = "80"
local customStealPercent = 80
local StealRadii = {Normal = 63, ["80"] = 63, ["75"] = 63, CUST = 63, Semi = 10}

_G.StealBar = _G.StealBar or {}
_G.StealBar.SetProgress = function(p)
    p = math.clamp(tonumber(p) or 0, 0, 1)
    if progressFill then progressFill.Size = UDim2.new(p, 0, 1, 0) end
    if progressPct then progressPct.Text = tostring(math.floor(p * 100 + 0.5)) .. "%" end
end
_G.StealBar.SetState = function(state)
    if progressStateLbl then progressStateLbl.Text = tostring(state or "IDLE") end
end
_G.StealBar.Reset = function()
    if progressFill then progressFill.Size = UDim2.new(0, 0, 1, 0) end
    if progressPct then progressPct.Text = "0%" end
    if progressStateLbl then progressStateLbl.Text = "IDLE" end
end

_G.K7NormalSteal = _G.K7NormalSteal or {}
local A = _G.K7NormalSteal
A.enabled = false
A.active = false
A.isStealing = false
A.progress = 0
A.paused = false
A.pauseTime = nil
A.startTime = nil
A.progressConn = nil
A.stealConn = nil
A.promptData = A.promptData or {}
A.radius = A.radius or 63
A.duration = 1.3
A.triggerRadius = 10
A.pauseTimeout = 1.3
A.scanInterval = tonumber(A.scanInterval) or 0.06
A.lastScan = 0
A.retryDelay = tonumber(A.retryDelay) or 0.08
A.retryUntil = 0
A.targetPrompt = nil
A.targetSpawn = nil

local NORMAL_STEAL_DURATION = 1.3
local NORMAL_TRIGGER_RADIUS = 10
local NORMAL_PAUSE_TIMEOUT = 1.3

local function _normalModeActive()
    return selectedStealMode == "Normal"
        or selectedStealMode == "80"
        or selectedStealMode == "75"
        or selectedStealMode == "CUST"
end

local function _normalPauseProgress()
    if selectedStealMode == "75" then
        return 0.75
    elseif selectedStealMode == "CUST" then
        return math.clamp((tonumber(customStealPercent) or 80) / 100, 0.01, 1)
    end
    return 0.80
end

local function _normalIsMyPlot(plot)
    if not plot then return false end
    local sign = plot:FindFirstChild("PlotSign")
    local yourBase = sign and sign:FindFirstChild("YourBase")
    return yourBase and yourBase:IsA("BillboardGui") and yourBase.Enabled == true
end

local function _normalGetRoot()
    local character = LP.Character
    if not character then return nil end
    local hum = character:FindFirstChildOfClass("Humanoid")
    local root = character:FindFirstChild("HumanoidRootPart")
    if not hum or hum.Health <= 0 or not root then return nil end
    return root
end

local function _normalPromptAlive(prompt)
    return prompt
        and prompt.Parent
        and prompt:IsA("ProximityPrompt")
end

local function _normalPromptValid(prompt)
    return _normalPromptAlive(prompt) and prompt.Enabled == true
end

local function _normalFindNearestPrompt()
    local root = _normalGetRoot()
    if not root then return nil, nil, nil end

    local plots = workspace:FindFirstChild("Plots")
    if not plots then return nil, nil, nil end

    local bestPrompt, bestDist, bestPodName, bestSpawn = nil, math.huge, nil, nil

    for _, plot in ipairs(plots:GetChildren()) do
        if plot:IsA("Model") and not _normalIsMyPlot(plot) then
            local podiums = plot:FindFirstChild("AnimalPodiums")
            if podiums then
                for _, podium in ipairs(podiums:GetChildren()) do
                    pcall(function()
                        local base = podium:FindFirstChild("Base")
                        local spawn = base and base:FindFirstChild("Spawn")
                        if not spawn then return end

                        local distance = (spawn.Position - root.Position).Magnitude
                        if distance >= bestDist or distance > (tonumber(A.radius) or 63) then return end

                        local function tryPrompt(container)
                            if not container then return false end
                            for _, child in ipairs(container:GetChildren()) do
                                if child:IsA("ProximityPrompt") and child.Enabled then
                                    bestPrompt = child
                                    bestDist = distance
                                    bestPodName = podium.Name
                                    bestSpawn = spawn
                                    return true
                                end
                            end
                            return false
                        end

                        local attachment = spawn:FindFirstChild("PromptAttachment")
                        if not (attachment and tryPrompt(attachment)) then
                            for _, child in ipairs(spawn:GetDescendants()) do
                                if child:IsA("ProximityPrompt") and child.Enabled then
                                    bestPrompt = child
                                    bestDist = distance
                                    bestPodName = podium.Name
                                    bestSpawn = spawn
                                    break
                                end
                            end
                        end
                    end)
                end
            end
        end
    end

    return bestPrompt, bestPodName, bestSpawn
end

local function _normalDistanceToSpawn(spawnPart)
    local root = _normalGetRoot()
    if not root then return math.huge end
    if not spawnPart or not spawnPart.Parent then
        local _, _, newSpawn = _normalFindNearestPrompt()
        return newSpawn and (root.Position - newSpawn.Position).Magnitude or math.huge
    end
    return (root.Position - spawnPart.Position).Magnitude
end

local function _normalCacheCallbacks(prompt)
    if not _normalPromptValid(prompt) then return nil end
    if A.promptData[prompt] then return A.promptData[prompt] end

    local data = {hold = {}, trigger = {}, ready = true}
    A.promptData[prompt] = data

    pcall(function()
        if not getconnections then return end
        for _, connection in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
            if connection.Function then table.insert(data.hold, connection.Function) end
        end
        for _, connection in ipairs(getconnections(prompt.Triggered)) do
            if connection.Function then table.insert(data.trigger, connection.Function) end
        end
    end)

    return data
end

local function _normalBar(progress, state)
    pcall(function()
        if _G.StealBar then
            _G.StealBar.SetProgress(math.clamp(tonumber(progress) or 0, 0, 1))
            _G.StealBar.SetState(state or "STEALING")
        end
    end)
end

local function _normalResetState(data, state)
    A.active = false
    A.isStealing = false
    A.progress = 0
    A.paused = false
    A.pauseTime = nil
    A.targetPrompt = nil
    A.targetSpawn = nil
    A.retryUntil = tick() + (tonumber(A.retryDelay) or 0.08)
    if data then data.ready = true end
    if A.progressConn then
        pcall(function() A.progressConn:Disconnect() end)
        A.progressConn = nil
    end
    _normalBar(0, state or (Steal.AutoStealEnabled and "READY" or "IDLE"))
end

local function _normalTrigger(prompt, podName, data)
    if not data then return end
    local usedConnection = false
    for _, callback in ipairs(data.trigger) do
        usedConnection = true
        task.spawn(function() pcall(callback) end)
    end

    if not usedConnection then
        local fired = false
        pcall(function()
            local remote = ReplicatedStorage:FindFirstChild("StealAnimal")
            if remote and podName then
                remote:FireServer(podName)
                fired = true
            end
        end)
        if not fired and _normalPromptAlive(prompt) and type(fireproximityprompt) == "function" then
            pcall(function()
                fireproximityprompt(prompt)
                fired = true
            end)
        end
        if not fired and _normalPromptAlive(prompt) then
            pcall(function()
                prompt:InputHoldBegin()
                task.wait(0.05)
                prompt:InputHoldEnd()
            end)
        end
    end
end

local function _normalExecuteGrab(prompt, podName, spawnPart)
    if A.active or not prompt or not prompt.Parent then return end

    local data = _normalCacheCallbacks(prompt)
    if not data or not data.ready then return end

    data.ready = false
    A.active = true
    A.isStealing = true
    A.targetPrompt = prompt
    A.targetSpawn = spawnPart
    A.paused = false
    A.pauseTime = nil
    A.startTime = tick() - ((tonumber(A.progress) or 0) * A.duration)
    local pauseArmed = true
    local pauseProgress = _normalPauseProgress()

    if A.progressConn then
        pcall(function() A.progressConn:Disconnect() end)
        A.progressConn = nil
    end

    _normalBar(A.progress, "STEALING")

    A.progressConn = RunService.Heartbeat:Connect(function()
        if not A.active then
            if A.progressConn then
                pcall(function() A.progressConn:Disconnect() end)
                A.progressConn = nil
            end
            return
        end

        if not A.enabled or not Steal.AutoStealEnabled or not _normalModeActive() then
            _normalResetState(data, Steal.AutoStealEnabled and "READY" or "IDLE")
            return
        end

        if not _normalPromptAlive(prompt) or A.targetPrompt ~= prompt then
            _normalResetState(data, "READY")
            return
        end

        if A.paused then
            local distance = _normalDistanceToSpawn(spawnPart)
            if distance <= A.triggerRadius then
                A.paused = false
                A.pauseTime = nil
                A.startTime = tick() - (pauseProgress * A.duration)
            else
                if not A.pauseTime then
                    A.pauseTime = tick()
                elseif tick() - A.pauseTime >= A.pauseTimeout then
                    pauseArmed = true
                    _normalResetState(data, "READY")
                    return
                end
                A.progress = pauseProgress
                _normalBar(pauseProgress, "STEALING")
                return
            end
        end

        local elapsed = tick() - A.startTime
        local progress = math.clamp(elapsed / A.duration, 0, 1)
        A.progress = progress

        if pauseArmed and progress >= pauseProgress then
            A.paused = true
            pauseArmed = false
            A.progress = pauseProgress
            _normalBar(pauseProgress, "STEALING")
            return
        end

        _normalBar(progress, "STEALING")

        if progress >= 1 then
            if A.progressConn then
                pcall(function() A.progressConn:Disconnect() end)
                A.progressConn = nil
            end
            A.active = false
            A.isStealing = false
            A.progress = 0
            A.paused = false
            A.pauseTime = nil
            A.targetPrompt = nil
            A.targetSpawn = nil
            A.retryUntil = tick() + (tonumber(A.retryDelay) or 0.08)
            pauseArmed = true

            _normalTrigger(prompt, podName, data)
            pcall(function()
                if _G.AutoCarrySpeed and _G.AutoCarrySpeed.WatchPickup then
                    _G.AutoCarrySpeed.WatchPickup(1.25)
                end
            end)

            data.ready = true
            _normalBar(0, Steal.AutoStealEnabled and "READY" or "IDLE")
        end
    end)

    for _, callback in ipairs(data.hold) do
        task.spawn(function() pcall(callback) end)
    end
end

_G.K7NormalAutoStealStop = function()
    A.enabled = false
    if A.stealConn then
        pcall(function() A.stealConn:Disconnect() end)
        A.stealConn = nil
    end
    if A.progressConn then
        pcall(function() A.progressConn:Disconnect() end)
        A.progressConn = nil
    end
    A.active = false
    A.isStealing = false
    A.progress = 0
    A.paused = false
    A.pauseTime = nil
    A.targetPrompt = nil
    A.targetSpawn = nil
    A.retryUntil = 0
    A.lastScan = 0
    A.promptData = {}
    _normalBar(0, Steal.AutoStealEnabled and "READY" or "IDLE")
end

_G.K7NormalAutoStealStart = function()
    if A.stealConn then
        pcall(function() A.stealConn:Disconnect() end)
        A.stealConn = nil
    end
    if A.progressConn then
        pcall(function() A.progressConn:Disconnect() end)
        A.progressConn = nil
    end

    A.enabled = true
    A.active = false
    A.isStealing = false
    A.progress = 0
    A.paused = false
    A.pauseTime = nil
    A.targetPrompt = nil
    A.targetSpawn = nil
    A.lastScan = 0
    A.retryUntil = 0
    A.radius = tonumber(StealRadii[selectedStealMode] or StealRadii.Normal or 63) or 63
    A.duration = NORMAL_STEAL_DURATION
    A.triggerRadius = NORMAL_TRIGGER_RADIUS
    A.pauseTimeout = NORMAL_PAUSE_TIMEOUT

    A.stealConn = RunService.Heartbeat:Connect(function()
        if not A.enabled or A.active then return end
        if not Steal.AutoStealEnabled or not _normalModeActive() then return end
        if not _normalGetRoot() then return end

        local now = tick()
        if now < (tonumber(A.retryUntil) or 0) then return end
        if now - (tonumber(A.lastScan) or 0) < (tonumber(A.scanInterval) or 0.06) then return end
        A.lastScan = now

        local prompt, podName, spawnPart = _normalFindNearestPrompt()
        if _normalPromptValid(prompt) then
            _normalExecuteGrab(prompt, podName, spawnPart)
        end
    end)

    _normalBar(0, "READY")
end

_G.K7NormalAutoStealSync = function()
    if Steal.AutoStealEnabled and _normalModeActive() then
        _G.K7NormalAutoStealStart()
    else
        _G.K7NormalAutoStealStop()
    end
end

_G.K7SemiSteal = _G.K7SemiSteal or {}
local AS = _G.K7SemiSteal
AS.conn         = AS.conn
AS.scanThread   = AS.scanThread
AS.enabled      = false
AS.holdMin      = 1.3
AS.holdMax      = 2.6
AS.entryDelay   = 0.3
AS.cooldown     = 0.05
AS.primeRange   = 80
AS.radius       = StealRadii.Semi
AS.plotSync     = AS.plotSync or {caches={}, connections={}}
AS.animals      = AS.animals or {}
AS.promptCache  = AS.promptCache or {}
AS.internalCache = AS.internalCache or {}
AS.state        = AS.state or {active=false, startTime=0, phase="idle", label="", lastResult="", lastResultTime=0}

local function _semiBarSet(p, label)
    pcall(function()
        if _G.StealBar then
            _G.StealBar.SetState(label or "STEALING")
            _G.StealBar.SetProgress(math.clamp(tonumber(p) or 0, 0, 1))
        end
    end)
end
local function _semiBarReset()
    pcall(function() if _G.StealBar then _G.StealBar.Reset() end end)
end

local function _semiRoot()
    local c = LP.Character
    return c and (c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("UpperTorso")) or nil
end

local function _splitPath(path)
    if typeof(path)=="table" then return path end
    local out = {}
    for p in string.gmatch(tostring(path), "[^%.]+") do
        table.insert(out, tonumber(p) or p)
    end
    return out
end
local function _resolvePath(path, root)
    local cur, par, key = root, nil, nil
    for _, p in ipairs(_splitPath(path)) do par=cur; key=p; cur=cur and cur[p] or nil end
    return cur, par, key
end
local function _applyDiff(channelName, packet)
    local cache = AS.plotSync.caches[channelName]
    if typeof(cache)~="table" then return end
    local path, action, a, b = packet[1], packet[2], packet[3], packet[4]
    local cur, par, key = _resolvePath(path, cache)
    if action=="Changed" then if par then par[key]=a end
    elseif action=="ArrayInsert" then if cur then table.insert(cur, b, a) end
    elseif action=="ArrayRemoved" then if cur then table.remove(cur, b) end
    elseif action=="DictionaryInsert" then if cur then cur[b]=a end
    elseif action=="DictionaryRemoved" then if cur then cur[b]=nil end
    end
end

local function _semiAttachChannel(remote, plots, requestData)
    if AS.plotSync.connections[remote] then return end
    local channelName = tostring(remote.Name)
    if not plots:FindFirstChild(channelName) then return end
    if requestData and AS.plotSync.caches[channelName]==nil then
        local ok, data = pcall(function() return requestData:InvokeServer(channelName) end)
        AS.plotSync.caches[channelName] = (ok and typeof(data)=="table") and data or {}
    elseif AS.plotSync.caches[channelName]==nil then
        AS.plotSync.caches[channelName] = {}
    end
    AS.plotSync.connections[remote] = remote.OnClientEvent:Connect(function(queue)
        for _, packet in ipairs(queue) do _applyDiff(channelName, packet) end
    end)
end

local function _semiEnsureSync()
    if AS.syncReady then return true end
    local ok = pcall(function()
        AS.plots = workspace:WaitForChild("Plots", 10)
        local rs = game:GetService("ReplicatedStorage")
        local pkgs = rs:WaitForChild("Packages", 10)
        local datas = rs:WaitForChild("Datas", 10)
        if not (pkgs and datas and AS.plots) then return end
        AS.animalsData = require(datas:WaitForChild("Animals", 10))
        local sync = pkgs:WaitForChild("Synchronizer", 10)
        AS.channelFolder = sync:WaitForChild("Channel", 10)
        AS.routeRemote   = sync:WaitForChild("CommunicationRoute", 10)
        AS.requestData   = sync:FindFirstChild("RequestData")
        for _, child in ipairs(AS.channelFolder:GetChildren()) do
            if child:IsA("RemoteEvent") then _semiAttachChannel(child, AS.plots, AS.requestData) end
        end
        AS.channelFolder.ChildAdded:Connect(function(child)
            if child:IsA("RemoteEvent") then _semiAttachChannel(child, AS.plots, AS.requestData) end
        end)
        AS.routeRemote.OnClientEvent:Connect(function(actions)
            for _, action in ipairs(actions) do
                local kind, cn = action[1], tostring(action[2])
                if AS.plots and AS.plots:FindFirstChild(cn) then
                    if kind=="ListenerAdded" then
                        local r = AS.channelFolder and AS.channelFolder:FindFirstChild(cn)
                        if r and r:IsA("RemoteEvent") then _semiAttachChannel(r, AS.plots, AS.requestData) end
                    elseif kind=="ListenerRemoved" then
                        for remote, conn in pairs(AS.plotSync.connections) do
                            if tostring(remote.Name)==cn then
                                pcall(function() conn:Disconnect() end)
                                AS.plotSync.connections[remote] = nil
                                AS.plotSync.caches[cn] = nil
                                break
                            end
                        end
                    end
                end
            end
        end)
        AS.syncReady = true
    end)
    return ok and AS.syncReady==true
end

local function _semiPlotOwner(plot)
    local sign  = plot and plot:FindFirstChild("PlotSign")
    local frame = sign and sign:FindFirstChild("SurfaceGui") and sign.SurfaceGui:FindFirstChild("Frame")
    local label = frame and frame:FindFirstChild("TextLabel")
    if not label or label.Text=="Empty Base" then return nil end
    return label.Text:gsub("'s [Bb]ase$",""):gsub("%s+$","")
end
local function _semiIsMyBase(animalData)
    if not animalData or not animalData.plot or not AS.plots then return false end
    local plot = AS.plots:FindFirstChild(animalData.plot)
    if not plot then return false end
    local owner = _semiPlotOwner(plot)
    return owner==LP.DisplayName or owner==LP.Name
end
local function _semiPodiumFor(animalData)
    local plot = AS.plots and AS.plots:FindFirstChild(animalData.plot)
    local pds  = plot and plot:FindFirstChild("AnimalPodiums")
    return pds and pds:FindFirstChild(animalData.slot) or nil
end
local function _semiAnimalPos(animalData)
    local pod = _semiPodiumFor(animalData)
    return pod and pod:GetPivot().Position or nil
end
local function _semiDistToAnimal(animalData)
    local root = _semiRoot()
    local pos  = _semiAnimalPos(animalData)
    return root and pos and (root.Position-pos).Magnitude or math.huge
end
local function _semiFindPrompt(animalData)
    if not animalData then return nil end
    local cached = AS.promptCache[animalData.uid]
    if cached and cached.Parent then return cached end
    local pod    = _semiPodiumFor(animalData)
    local base   = pod and pod:FindFirstChild("Base")
    local spawn  = base and base:FindFirstChild("Spawn")
    local attach = spawn and spawn:FindFirstChild("PromptAttachment")
    if not attach then return nil end
    for _, p in ipairs(attach:GetChildren()) do
        if p:IsA("ProximityPrompt") then AS.promptCache[animalData.uid]=p; return p end
    end
    return nil
end
local function _semiBuildCallbacks(prompt)
    if AS.internalCache[prompt] then return end
    local data = {holdCallbacks={}, triggerCallbacks={}, ready=true}
    local okH, holds = pcall(getconnections, prompt.PromptButtonHoldBegan)
    if okH and type(holds)=="table" then
        for _, c in ipairs(holds) do if type(c.Function)=="function" then table.insert(data.holdCallbacks, c.Function) end end
    end
    local okT, triggers = pcall(getconnections, prompt.Triggered)
    if okT and type(triggers)=="table" then
        for _, c in ipairs(triggers) do if type(c.Function)=="function" then table.insert(data.triggerCallbacks, c.Function) end end
    end
    if #data.holdCallbacks>0 or #data.triggerCallbacks>0 then AS.internalCache[prompt]=data end
end
local function _semiExecute(prompt, animalData)
    if not prompt or not prompt.Parent or not animalData then return false end
    if AS.state.active then return false end
    if tick()-(AS.state.lastResultTime or 0) < (AS.cooldown or 0.05) then return false end
    _semiBuildCallbacks(prompt)
    local data = AS.internalCache[prompt]
    if not data or not data.ready then return false end
    data.ready=false; AS.state.active=true
    AS.state.startTime=tick(); AS.state.phase="holding"
    AS.state.label = animalData.name or "Animal"
    task.spawn(function()
        local t0 = AS.state.startTime
        for _, fn in ipairs(data.holdCallbacks) do task.spawn(function() pcall(fn) end) end
        while AS.enabled and selectedStealMode=="Semi" and tick()-t0 < (AS.holdMin or 1.3) do
            _semiBarSet((tick()-t0)/(AS.holdMax or 2.6), "STEALING")
            task.wait()
        end
        AS.state.phase = "waitingRange"
        local alreadyInRange = _semiDistToAnimal(animalData) <= (tonumber(AS.radius) or 10)
        local fired = false
        while AS.enabled and selectedStealMode=="Semi" and prompt.Parent do
            local elapsed = tick()-t0
            if elapsed > (AS.holdMax or 2.6) then break end
            _semiBarSet(elapsed/(AS.holdMax or 2.6), "STEALING")
            if _semiDistToAnimal(animalData) <= (tonumber(AS.radius) or 10) then
                if not alreadyInRange then task.wait(AS.entryDelay or 0.3) end
                if AS.enabled and selectedStealMode=="Semi" then
                    for _, fn in ipairs(data.triggerCallbacks) do task.spawn(function() pcall(fn) end) end
                    fired = true
                end
                break
            end
            task.wait()
        end
        AS.state.lastResult = fired and ("Stole "..tostring(AS.state.label)) or ("Missed: "..tostring(AS.state.label))
        AS.state.active=false; AS.state.phase="idle"; AS.state.lastResultTime=tick()
        if fired then _semiBarSet(1, "STEALING") end
        task.wait(AS.cooldown or 0.05)
        data.ready=true
        _semiBarReset()
    end)
    return true
end
local function _semiScanAllPlots()
    if not _semiEnsureSync() then return 0 end
    local newCache = {}
    for _, plot in ipairs(AS.plots:GetChildren()) do
        local cache = AS.plotSync.caches[plot.Name]
        local animalList = cache and cache.AnimalList
        if typeof(animalList)=="table" then
            for slot, animalData in pairs(animalList) do
                if type(animalData)=="table" then
                    local animalName = animalData.Index
                    local info = AS.animalsData and AS.animalsData[animalName]
                    if info then
                        table.insert(newCache, {
                            name = info.DisplayName or animalName,
                            plot = plot.Name,
                            slot = tostring(slot),
                            uid  = plot.Name.."_"..tostring(slot),
                        })
                    end
                end
            end
        end
    end
    AS.animals = newCache
    return #newCache
end
local function _semiPickClosest()
    local root = _semiRoot()
    if not root then return nil end
    local best, bestDist = nil, math.huge
    for _, data in ipairs(AS.animals) do
        if not _semiIsMyBase(data) then
            local pos  = _semiAnimalPos(data)
            local dist = pos and (root.Position-pos).Magnitude or math.huge
            if dist <= (AS.primeRange or 80) and dist < bestDist then
                best, bestDist = data, dist
            end
        end
    end
    return best
end
local function _semiEnsureScanThread()
    if AS.scanThread then return end
    AS.scanThread = task.spawn(function()
        while _G.K7SemiSteal do
            if AS.enabled or selectedStealMode=="Semi" then pcall(_semiScanAllPlots) end
            task.wait(5)
        end
    end)
end

_G.K7SemiAutoStealStop = function()
    AS.enabled = false
    if AS.conn then AS.conn:Disconnect(); AS.conn=nil end
    AS.state.active=false; AS.state.phase="idle"
    _semiBarReset()
end

_G.K7SemiAutoStealStart = function()
    AS.radius  = StealRadii.Semi
    AS.enabled = true
    pcall(_semiEnsureSync)
    _semiEnsureScanThread()
    pcall(_semiScanAllPlots)
    if AS.conn then AS.conn:Disconnect(); AS.conn=nil end
    AS.conn = RunService.Heartbeat:Connect(function()
        if not AS.enabled then return end
        if selectedStealMode~="Semi" then _G.K7SemiAutoStealStop(); return end
        if AS.state.active then return end
        local target = _semiPickClosest()
        if not target then return end
        local prompt = _semiFindPrompt(target)
        if prompt then _semiExecute(prompt, target) end
    end)
end

_G.K7SemiAutoStealSync = function()
    if selectedStealMode=="Semi" and Steal.AutoStealEnabled then
        _G.K7SemiAutoStealStart()
    else
        _G.K7SemiAutoStealStop()
    end
end

local function autoStealSync()
    if not Steal.AutoStealEnabled then
        if _G.K7NormalAutoStealStop then _G.K7NormalAutoStealStop() end
        if _G.K7SemiAutoStealStop   then _G.K7SemiAutoStealStop()   end
        return
    end
    if (selectedStealMode=="Normal" or selectedStealMode=="80" or selectedStealMode=="CUST" or selectedStealMode=="75") then
        if _G.K7SemiAutoStealStop   then _G.K7SemiAutoStealStop()   end
        if _G.K7NormalAutoStealSync then _G.K7NormalAutoStealSync() end
    elseif selectedStealMode=="Semi" then
        if _G.K7NormalAutoStealStop then _G.K7NormalAutoStealStop() end
        if _G.K7SemiAutoStealSync   then _G.K7SemiAutoStealSync()   end
    end
end

local autoGrabModule = {
    setEnabled = function(enabled)
        Steal.AutoStealEnabled = enabled == true
        autoStealSync()
        return Steal.AutoStealEnabled
    end,
    setNormalRadius = function(radius)
        local r = math.clamp(tonumber(radius) or StealRadii.Normal or 63, 1, 200)
        StealRadii.Normal = r
        StealRadii["80"] = r
        StealRadii["75"] = r
        StealRadii.CUST = r
        if _G.K7NormalSteal then _G.K7NormalSteal.radius = r end
        if selectedStealMode ~= "Semi" then Steal.StealRadius = r end
        CONFIG.STEAL_RANGE = r
        return r
    end,
    setSemiRadius = function(radius)
        local r = math.clamp(tonumber(radius) or StealRadii.Semi or 10, 1, 200)
        StealRadii.Semi = r
        if _G.K7SemiSteal then _G.K7SemiSteal.radius = r end
        if selectedStealMode == "Semi" then Steal.StealRadius = r end
        return r
    end,
    setMode = function(mode)
        if mode == 80 or mode == "80%" or mode == "Normal" then mode = "80" end
        if mode == 75 or mode == "75%" then mode = "75" end
        if mode == "CUS" then mode = "CUST" end
        if mode ~= "80" and mode ~= "75" and mode ~= "CUST" and mode ~= "Semi" then mode = "80" end
        if _G.K7NormalAutoStealStop then pcall(_G.K7NormalAutoStealStop) end
        if _G.K7SemiAutoStealStop then pcall(_G.K7SemiAutoStealStop) end
        selectedStealMode = mode
        Steal.StealRadius = mode == "Semi" and (StealRadii.Semi or 10) or (StealRadii.Normal or 63)
        autoStealSync()
        return selectedStealMode, Steal.StealRadius
    end,
    getMode = function() return selectedStealMode end,
    getCustomPercent = function() return customStealPercent end,
    setCustomPercent = function(value)
        local n = tonumber(value)
        if not n then return customStealPercent end
        customStealPercent = math.clamp(math.floor(n + 0.5), 1, 100)
        return customStealPercent
    end,
    getRadii = function() return StealRadii end,
}

function startAutoStealSemi()
    CONFIG.AUTO_STEAL_ENABLED = true
    autoGrabModule.setEnabled(true)
    _G.Luck.Active.steal = true
end

function stopAutoSteal()
    CONFIG.AUTO_STEAL_ENABLED = false
    autoGrabModule.setEnabled(false)
    _G.Luck.Active.steal = false
    _G.Luck.Connections.steal = nil
    if _G.StealBar then _G.StealBar.Reset() end
end

currentSkyTheme = "Off"
CANDY_SKY_TAG = "LuckSkyTheme"
candyOriginalLighting = nil

bodyLockEnabled = false
bodyLockRange = 20
bodyLockRangeBox = nil
_bodyLockConn = nil
bodyLockSetVisual = nil
_blSuppressCount = 0
_blWasEnabled = false
_blRestoreTimer = nil
_blSmoothRestore = false

savedProgressBarPos = nil
savedButtonPositions = {}
savedMobilePanelPos = nil
instaResetFloatingPos = nil
tpBatFloatingPos = nil

currentAnimPack = "Off"
originalTryardAnims = nil
tryardHeartbeatConn = nil
animSelectorLabel = nil
unwalkSavedAnimate = nil

local ANIM_PACKS = {
    Tryhard = {
        idle1 = "rbxassetid://133806214992291",
        idle2 = "rbxassetid://94970088341563",
        walk  = "rbxassetid://707897309",
        run   = "rbxassetid://707861613",
        jump  = "rbxassetid://116936326516985",
        fall  = "rbxassetid://116936326516985",
        climb = "rbxassetid://116936326516985",
        swim  = "rbxassetid://116936326516985",
        swimidle = "rbxassetid://116936326516985",
    },
    Crazy = {
        idle1 = "rbxassetid://133806214992291",
        idle2 = "rbxassetid://94970088341563",
        walk  = "rbxassetid://134824450619865",
        run   = "rbxassetid://134824450619865",
        jump  = "rbxassetid://121454505477205",
        fall  = "rbxassetid://94788218468396",
        climb = "rbxassetid://121454505477205",
        swim  = "rbxassetid://121454505477205",
        swimidle = "rbxassetid://121454505477205",
    }
}

local ANIM_PACK_ORDER = {{"Off", "Off"}, {"Unwalk", "Unwalk"}, {"Tryhard", "Tryhard"}, {"Crazy", "Crazy"}}

local ACCESSORY_PACK_ORDER = {
    {"Off", "Off"},
    {"Bleed 1", "Bleed 1"},
    {"Bleed 2", "Bleed 2"},
    {"Bleed 3", "Bleed 3"},
    {"Bleed 4", "Bleed 4"},
    {"Bleed 5", "Bleed 5"},
    {"Bleed 6", "Bleed 6"},
}
currentAccessoryPack = "Off"
accSelectorLabel = nil

local BLEED_PACKS = {
    ["Bleed 1"] = {
        accessory = 306969564,
        offset = Vector3.new(0.0000, 0.3000, 0.0000),
        headMesh = "http://www.roblox.com/asset/?id=134079402",
        headTexture = "http://www.roblox.com/asset/?id=133940918",
        shirt = "http://www.roblox.com/asset/?id=10632503795",
        pants = "http://www.roblox.com/asset/?id=123161592384863",
        korblox = "right",
    },
    ["Bleed 2"] = {
        accessory = 1744060292,
        offset = Vector3.new(0.0000, 1.4000, -0.2000),
        headMesh = "http://www.roblox.com/asset/?id=134079402",
        headTexture = "http://www.roblox.com/asset/?id=133940918",
        shirt = "http://www.roblox.com/asset/?id=11526718530",
        pants = "http://www.roblox.com/asset/?id=93710523210027",
        korblox = "right",
    },
    ["Bleed 3"] = {
        accessory = 112564966849233,
        offset = Vector3.new(0.0000, 0.6000, 0.0000),
        headMesh = "http://www.roblox.com/asset/?id=134079402",
        headTexture = "http://www.roblox.com/asset/?id=133940918",
        shirt = "http://www.roblox.com/asset/?id=11849088376",
        pants = "http://www.roblox.com/asset/?id=16534673928",
        korblox = "right",
    },
}

for index, combination in ipairs({{1, 2, 3}, {2, 3, 1}, {3, 1, 2}}) do
    local pack = {}
    for key, value in pairs(BLEED_PACKS["Bleed " .. combination[3]]) do
        pack[key] = value
    end
    pack.shirt = BLEED_PACKS["Bleed " .. combination[1]].shirt
    pack.pants = BLEED_PACKS["Bleed " .. combination[2]].pants
    BLEED_PACKS["Bleed " .. (index + 3)] = pack
end

local function saveOriginalOutfit(char)
    if not char then return end
    local shirt = char:FindFirstChildWhichIsA("Shirt")
    local pants = char:FindFirstChildWhichIsA("Pants")
    _G.Luck.OriginalOutfit.shirt = shirt and shirt.ShirtTemplate or nil
    _G.Luck.OriginalOutfit.pants = pants and pants.PantsTemplate or nil
end

local function restoreOriginalOutfit(char)
    if not char then return end
    for _, obj in ipairs(char:GetChildren()) do
        if obj:IsA("Shirt") or obj:IsA("Pants") then
            obj:Destroy()
        end
    end
    if _G.Luck.OriginalOutfit.shirt then
        local newShirt = Instance.new("Shirt")
        newShirt.ShirtTemplate = _G.Luck.OriginalOutfit.shirt
        newShirt.Parent = char
    end
    if _G.Luck.OriginalOutfit.pants then
        local newPants = Instance.new("Pants")
        newPants.PantsTemplate = _G.Luck.OriginalOutfit.pants
        newPants.Parent = char
    end
    _G.Luck.OriginalOutfit.shirt = nil
    _G.Luck.OriginalOutfit.pants = nil
end

local function clearAllOutfit(char)
    if not char then return end
    for _, obj in ipairs(char:GetChildren()) do
        if obj:IsA("Shirt") or obj:IsA("Pants") then
            obj:Destroy()
        end
    end
end

local function saveOriginalAccessories(char)
    _G.Luck.OriginalAccessories = {}
    if not char then return end
    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Accessory") or child:IsA("Hat") then
            local clone = child:Clone()
            table.insert(_G.Luck.OriginalAccessories, clone)
        end
    end
end

local function restoreOriginalAccessories(char)
    if not char then return end
    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Accessory") or child:IsA("Hat") or child.Name == "AuFfitAccessory" then
            child:Destroy()
        end
    end
    for _, clone in ipairs(_G.Luck.OriginalAccessories) do
        if clone and clone.Parent == nil then
            local newAcc = clone:Clone()
            newAcc.Parent = char
            for _, weld in ipairs(newAcc:GetDescendants()) do
                if weld:IsA("Weld") or weld:IsA("WeldConstraint") then
                    if weld:IsA("Weld") then
                        local part0Name = weld.Part0 and weld.Part0.Name
                        local part1Name = weld.Part1 and weld.Part1.Name
                        if part0Name then
                            local newPart0 = char:FindFirstChild(part0Name)
                            if newPart0 then weld.Part0 = newPart0 end
                        end
                        if part1Name then
                            local newPart1 = char:FindFirstChild(part1Name)
                            if newPart1 then weld.Part1 = newPart1 end
                        end
                    elseif weld:IsA("WeldConstraint") then
                        local part0Name = weld.Part0 and weld.Part0.Name
                        local part1Name = weld.Part1 and weld.Part1.Name
                        if part0Name then
                            local newPart0 = char:FindFirstChild(part0Name)
                            if newPart0 then weld.Part0 = newPart0 end
                        end
                        if part1Name then
                            local newPart1 = char:FindFirstChild(part1Name)
                            if newPart1 then weld.Part1 = newPart1 end
                        end
                    end
                end
            end
        end
    end
    _G.Luck.OriginalAccessories = {}
end

local function clearAllAccessories(char)
    if not char then return end
    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Accessory") or child:IsA("Hat") or child.Name == "AuFfitAccessory" then
            child:Destroy()
        end
        if child.Name:find("Korblox_") or child.Name:find("Headless_") then
            child:Destroy()
        end
    end
    local partsToHide = {"Head", "LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot"}
    for _, partName in ipairs(partsToHide) do
        local part = char:FindFirstChild(partName)
        if part and part:IsA("BasePart") then
            part.Transparency = 0
        end
    end
    local head = char:FindFirstChild("Head")
    if head and head:IsA("MeshPart") then
        head.Transparency = 0
    end
end

local function applyBleedOutfit(packName)
    local config = BLEED_PACKS[packName]
    if not config then return false end

    local char = LP.Character
    if not char then return false end

    char:WaitForChild("Head", 10)
    local head = char:FindFirstChild("Head")
    if not head then return false end

    if config.headMesh then
        for _, d in ipairs(char:GetChildren()) do
            if d:IsA("CharacterMesh") and d.BodyPart == Enum.BodyPart.Head then
                pcall(function() d:Destroy() end)
            end
        end
        local done = false
        if head:IsA("MeshPart") then
            done = pcall(function()
                head.MeshId = config.headMesh
                if config.headTexture then head.TextureID = config.headTexture end
            end)
        end
        if not done then
            local sm = head:FindFirstChildWhichIsA("SpecialMesh") or Instance.new("SpecialMesh")
            sm.Parent = head
            sm.MeshType = Enum.MeshType.FileMesh
            sm.MeshId = config.headMesh
            sm.TextureId = config.headTexture or ""
        end
    end

    if config.shirt then
        local s = char:FindFirstChildWhichIsA("Shirt") or Instance.new("Shirt")
        s.Name = "Shirt"; s.ShirtTemplate = config.shirt; s.Parent = char
    end
    if config.pants then
        local p = char:FindFirstChildWhichIsA("Pants") or Instance.new("Pants")
        p.Name = "Pants"; p.PantsTemplate = config.pants; p.Parent = char
    end

    if config.accessory and head then
        local old = char:FindFirstChild("AuFfitAccessory")
        if old then old:Destroy() end
        local objs = nil
        local ok, res = pcall(function()
            return game:GetObjects("rbxassetid://" .. tostring(config.accessory))
        end)
        if ok and typeof(res) == "table" and #res > 0 then
            objs = res
        else
            ok, res = pcall(function()
                return game:GetService("InsertService"):LoadAsset(config.accessory)
            end)
            if ok and res then objs = {res} end
        end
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
                weld.C0 = CFrame.new(config.offset or Vector3.zero)
                weld.Parent = h
            end
            for _, o in ipairs(objs) do pcall(function() o:Destroy() end) end
        end
    end

    if config.korblox and config.korblox ~= "none" then
        local function attachKorblox(side)
            local ids = { left = 139607673, right = 139607718 }
            local targets = { left = "LeftUpperLeg", right = "RightUpperLeg" }
            local hides = {
                left = {"LeftUpperLeg", "LeftLowerLeg", "LeftFoot"},
                right = {"RightUpperLeg", "RightLowerLeg", "RightFoot"}
            }
            local targetPart = char:FindFirstChild(targets[side])
            if not targetPart then return false end
            for _, partName in ipairs(hides[side]) do
                local limb = char:FindFirstChild(partName)
                if limb and limb:IsA("BasePart") then limb.Transparency = 1 end
            end
            local success, objects = pcall(function()
                return game:GetObjects("rbxassetid://" .. ids[side])
            end)
            if not success or not objects or #objects == 0 then return false end
            local assetModel = objects[1]
            local mainMesh = assetModel:IsA("BasePart") and assetModel or assetModel:FindFirstChildWhichIsA("BasePart", true)
            if not mainMesh then assetModel:Destroy(); return false end
            mainMesh.CanCollide = false
            mainMesh.Massless = true
            mainMesh.CFrame = targetPart.CFrame
            local weld = Instance.new("WeldConstraint")
            weld.Part0 = targetPart
            weld.Part1 = mainMesh
            weld.Parent = mainMesh
            assetModel.Parent = char
            return true
        end
        if config.korblox == "left" then
            attachKorblox("left")
        elseif config.korblox == "right" then
            attachKorblox("right")
        end
    end

    return true
end

local function applyAccessoryPack(packName)
    local char = LP.Character
    if not char then return end

    if packName == "Off" then
        clearAllAccessories(char)
        restoreOriginalOutfit(char)
        restoreOriginalAccessories(char)
        return
    end

    if not _G.Luck.OriginalOutfit.shirt and not _G.Luck.OriginalOutfit.pants then
        saveOriginalOutfit(char)
    end
    if #_G.Luck.OriginalAccessories == 0 then
        saveOriginalAccessories(char)
    end

    clearAllOutfit(char)
    clearAllAccessories(char)
    applyBleedOutfit(packName)
end

local LUCK_KORBLOX_RIGHT_MESH = "rbxassetid://9598310133"
local LUCK_KORBLOX_LEFT_MESH = "rbxassetid://9598310131"
local LUCK_KORBLOX_TEXTURE = "rbxassetid://902843398"

local function disconnectHeadlessGuard()
    local conn = _G.Luck.Connections.headless
    if conn then
        pcall(function() conn:Disconnect() end)
        _G.Luck.Connections.headless = nil
    end
end

local function rememberTransparency(part, attribute)
    if not part then return end
    if part:GetAttribute(attribute) == nil then
        part:SetAttribute(attribute, part.Transparency)
    end
end

local function restoreTransparency(part, attribute)
    if not part then return end
    local old = part:GetAttribute(attribute)
    if old ~= nil then
        pcall(function() part.Transparency = old end)
        part:SetAttribute(attribute, nil)
    end
end

local function applyVisualHeadless(character)
    local char = character or LP.Character
    if not char then return end
    local head = char:FindFirstChild("Head") or char:WaitForChild("Head", 5)
    if not head then return end

    rememberTransparency(head, "LuckHeadlessOldTransparency")
    head.Transparency = 1

    local face = head:FindFirstChild("face") or head:FindFirstChildOfClass("Decal")
    if face then
        rememberTransparency(face, "LuckHeadlessOldFaceTransparency")
        face.Transparency = 1
    end

    disconnectHeadlessGuard()
    _G.Luck.Connections.headless = head:GetPropertyChangedSignal("Transparency"):Connect(function()
        if headlessEnabled and head.Parent and head.Transparency ~= 1 then
            head.Transparency = 1
        end
    end)
end

local function restoreVisualHeadless(character)
    disconnectHeadlessGuard()
    local char = character or LP.Character
    if not char then return end
    local head = char:FindFirstChild("Head")
    if not head then return end
    restoreTransparency(head, "LuckHeadlessOldTransparency")
    local face = head:FindFirstChild("face") or head:FindFirstChildOfClass("Decal")
    if face then
        restoreTransparency(face, "LuckHeadlessOldFaceTransparency")
    end
end

local function rememberKorbloxPart(part)
    if not part then return end
    rememberTransparency(part, "LuckKorbloxOldTransparency")
    if part:IsA("MeshPart") then
        if part:GetAttribute("LuckKorbloxOldMeshId") == nil then
            part:SetAttribute("LuckKorbloxOldMeshId", part.MeshId)
        end
        if part:GetAttribute("LuckKorbloxOldTextureId") == nil then
            part:SetAttribute("LuckKorbloxOldTextureId", part.TextureID)
        end
    end
end

local function restoreKorbloxPart(part)
    if not part then return end
    restoreTransparency(part, "LuckKorbloxOldTransparency")
    if part:IsA("MeshPart") then
        local oldMesh = part:GetAttribute("LuckKorbloxOldMeshId")
        local oldTexture = part:GetAttribute("LuckKorbloxOldTextureId")
        if oldMesh ~= nil then
            pcall(function() part.MeshId = oldMesh end)
            part:SetAttribute("LuckKorbloxOldMeshId", nil)
        end
        if oldTexture ~= nil then
            pcall(function() part.TextureID = oldTexture end)
            part:SetAttribute("LuckKorbloxOldTextureId", nil)
        end
    end
end

local function setupR6KorbloxMesh(part, meshId)
    if not part then return end
    rememberKorbloxPart(part)
    part.Transparency = 0

    local mesh = part:FindFirstChildOfClass("SpecialMesh")
    if not mesh then
        mesh = Instance.new("SpecialMesh")
        mesh.Name = "LuckKorbloxVisualMesh"
        mesh.Parent = part
        mesh:SetAttribute("LuckKorbloxCreated", true)
    elseif mesh:GetAttribute("LuckKorbloxOldMeshId") == nil then
        mesh:SetAttribute("LuckKorbloxOldMeshId", mesh.MeshId)
        mesh:SetAttribute("LuckKorbloxOldTextureId", mesh.TextureId)
        mesh:SetAttribute("LuckKorbloxOldMeshType", mesh.MeshType.Name)
        mesh:SetAttribute("LuckKorbloxOldScaleX", mesh.Scale.X)
        mesh:SetAttribute("LuckKorbloxOldScaleY", mesh.Scale.Y)
        mesh:SetAttribute("LuckKorbloxOldScaleZ", mesh.Scale.Z)
    end

    mesh.MeshType = Enum.MeshType.FileMesh
    mesh.MeshId = meshId
    mesh.TextureId = LUCK_KORBLOX_TEXTURE
    mesh.Scale = Vector3.new(1, 1, 1)
end

local function restoreR6KorbloxMesh(part)
    if not part then return end
    restoreKorbloxPart(part)
    local mesh = part:FindFirstChild("LuckKorbloxVisualMesh") or part:FindFirstChildOfClass("SpecialMesh")
    if not mesh then return end

    if mesh:GetAttribute("LuckKorbloxCreated") then
        mesh:Destroy()
        return
    end

    local oldMesh = mesh:GetAttribute("LuckKorbloxOldMeshId")
    if oldMesh ~= nil then
        mesh.MeshId = oldMesh
        mesh.TextureId = mesh:GetAttribute("LuckKorbloxOldTextureId") or ""
        local oldType = mesh:GetAttribute("LuckKorbloxOldMeshType")
        if oldType and Enum.MeshType[oldType] then mesh.MeshType = Enum.MeshType[oldType] end
        mesh.Scale = Vector3.new(
            mesh:GetAttribute("LuckKorbloxOldScaleX") or mesh.Scale.X,
            mesh:GetAttribute("LuckKorbloxOldScaleY") or mesh.Scale.Y,
            mesh:GetAttribute("LuckKorbloxOldScaleZ") or mesh.Scale.Z
        )
        for _, attr in ipairs({
            "LuckKorbloxOldMeshId",
            "LuckKorbloxOldTextureId",
            "LuckKorbloxOldMeshType",
            "LuckKorbloxOldScaleX",
            "LuckKorbloxOldScaleY",
            "LuckKorbloxOldScaleZ"
        }) do
            mesh:SetAttribute(attr, nil)
        end
    end
end

local function applyVisualKorblox(character)
    local char = character or LP.Character
    if not char then return end

    local rightUpper = char:FindFirstChild("RightUpperLeg")
    local rightLower = char:FindFirstChild("RightLowerLeg")
    local rightFoot = char:FindFirstChild("RightFoot")
    local leftUpper = char:FindFirstChild("LeftUpperLeg")
    local leftLower = char:FindFirstChild("LeftLowerLeg")
    local leftFoot = char:FindFirstChild("LeftFoot")

    if rightUpper then
        rememberKorbloxPart(rightUpper)
        rememberKorbloxPart(rightLower)
        rememberKorbloxPart(rightFoot)
        rememberKorbloxPart(leftUpper)
        rememberKorbloxPart(leftLower)
        rememberKorbloxPart(leftFoot)

        if rightLower then rightLower.Transparency = 1 end
        if rightFoot then rightFoot.Transparency = 1 end
        rightUpper.Transparency = 0
        if rightUpper:IsA("MeshPart") then
            pcall(function()
                rightUpper.MeshId = LUCK_KORBLOX_RIGHT_MESH
                rightUpper.TextureID = LUCK_KORBLOX_TEXTURE
            end)
        end

        if leftUpper then
            if leftLower then leftLower.Transparency = 1 end
            if leftFoot then leftFoot.Transparency = 1 end
            leftUpper.Transparency = 0
            if leftUpper:IsA("MeshPart") then
                pcall(function()
                    leftUpper.MeshId = LUCK_KORBLOX_LEFT_MESH
                    leftUpper.TextureID = LUCK_KORBLOX_TEXTURE
                end)
            end
        end
        return
    end

    setupR6KorbloxMesh(char:FindFirstChild("Right Leg"), LUCK_KORBLOX_RIGHT_MESH)
    setupR6KorbloxMesh(char:FindFirstChild("Left Leg"), LUCK_KORBLOX_LEFT_MESH)
end

local function restoreVisualKorblox(character)
    local char = character or LP.Character
    if not char then return end

    for _, name in ipairs({
        "RightUpperLeg", "RightLowerLeg", "RightFoot",
        "LeftUpperLeg", "LeftLowerLeg", "LeftFoot"
    }) do
        restoreKorbloxPart(char:FindFirstChild(name))
    end

    restoreR6KorbloxMesh(char:FindFirstChild("Right Leg"))
    restoreR6KorbloxMesh(char:FindFirstChild("Left Leg"))
end

local function refreshSkinVisuals(packName)
    local char = LP.Character
    if not char then return end

    restoreVisualHeadless(char)
    restoreVisualKorblox(char)
    applyAccessoryPack(packName or currentAccessoryPack)

    if headlessEnabled then applyVisualHeadless(char) end
    if korbloxEnabled then applyVisualKorblox(char) end
end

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

local function enableUnwalk()
    if unwalkEnabled then return end
    unwalkEnabled = true
    local char = LP.Character
    local animate = char and char:FindFirstChild("Animate")
    if animate then
        if not unwalkSavedAnimate then
            unwalkSavedAnimate = animate:Clone()
        end
        for _, track in ipairs(char.Humanoid:GetPlayingAnimationTracks()) do
            pcall(function() track:Stop(0) end)
        end
        animate:Destroy()
    end
end

local function disableUnwalk()
    if not unwalkEnabled then return end
    unwalkEnabled = false
    local char = LP.Character
    if char and not char:FindFirstChild("Animate") and unwalkSavedAnimate then
        local newAnimate = unwalkSavedAnimate:Clone()
        newAnimate.Parent = char
        task.wait()
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Running) end
    end
end

local function applyAnimPack(packName)
    currentAnimPack = packName
    if animSelectorLabel then animSelectorLabel.Text = packName end

    if packName == "Unwalk" then
        disableUnwalk()
        enableUnwalk()
        if tryardHeartbeatConn then tryardHeartbeatConn:Disconnect(); tryardHeartbeatConn = nil end
        return
    end

    if unwalkEnabled then disableUnwalk() end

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
    AutoBat      = {kb = Enum.KeyCode.E, gp = nil},
    BatV2        = {kb = Enum.KeyCode.V, gp = nil},
    TPFloor      = {kb = Enum.KeyCode.F, gp = nil},
    CarryToggle  = {kb = Enum.KeyCode.Q, gp = nil},
    LaggerMode   = {kb = Enum.KeyCode.R, gp = nil},
    InstaReset   = {kb = Enum.KeyCode.T, gp = nil},
    TPBat        = {kb = Enum.KeyCode.N, gp = nil},
}

KB = {
    DropBrainrot = {kb = DEFAULT_KB.DropBrainrot.kb, gp = DEFAULT_KB.DropBrainrot.gp},
    AutoLeft     = {kb = DEFAULT_KB.AutoLeft.kb, gp = DEFAULT_KB.AutoLeft.gp},
    AutoRight    = {kb = DEFAULT_KB.AutoRight.kb, gp = DEFAULT_KB.AutoRight.gp},
    AutoBat      = {kb = DEFAULT_KB.AutoBat.kb, gp = DEFAULT_KB.AutoBat.gp},
    BatV2        = {kb = DEFAULT_KB.BatV2.kb, gp = DEFAULT_KB.BatV2.gp},
    TPFloor      = {kb = DEFAULT_KB.TPFloor.kb, gp = DEFAULT_KB.TPFloor.gp},
    CarryToggle  = {kb = DEFAULT_KB.CarryToggle.kb, gp = DEFAULT_KB.CarryToggle.gp},
    LaggerMode   = {kb = DEFAULT_KB.LaggerMode.kb, gp = DEFAULT_KB.LaggerMode.gp},
    InstaReset   = {kb = DEFAULT_KB.InstaReset.kb, gp = DEFAULT_KB.InstaReset.gp},
    TPBat        = {kb = DEFAULT_KB.TPBat.kb, gp = DEFAULT_KB.TPBat.gp},
}

_isResetting = false
_lastSavedJSON = nil
_isLoading = false

local CANDY_SKY_PRESETS = {
    ["Off"] = { kind = "off" },
    ["Night"] = { clock = 22, brightness = 2, ambient = {110,100,130}, outAmb = {120,110,140}, sky = {stars = 4000, moon = 18, sun = 0, moonTex = true}, atm = {dens = 0.45, color = {120,60,180}, decay = {60,20,100}, glare = 0.5, haze = 1.2} },
    ["Aurora"] = { clock = 14, brightness = 3, ambient = {150,120,150}, outAmb = {160,130,150}, atm = {dens = 0.55, color = {255,80,200}, decay = {255,20,150}, glare = 2.5, haze = 3}, clouds = {cover = 0.7, dens = 0.7, color = {255,240,250}} },
    ["Sunset"] = { clock = 17.2, brightness = 2.5, ambient = {170,120,100}, outAmb = {180,130,110}, sky = {stars = 0, sun = 25, moon = 0}, atm = {dens = 0.5, color = {255,130,60}, decay = {255,80,30}, glare = 2, haze = 2.5}, clouds = {cover = 0.55, dens = 0.55, color = {255,200,140}} },
    ["Galaxy"] = { clock = 0, brightness = 1.5, ambient = {70,60,100}, outAmb = {80,70,110}, sky = {stars = 10000, moon = 30, sun = 0}, atm = {dens = 0.15, color = {40,20,80}, decay = {20,10,50}, glare = 0.3, haze = 0.5} },
    ["Cyber"] = { clock = 21, brightness = 2.2, ambient = {90,130,170}, outAmb = {100,140,180}, sky = {stars = 2000, moon = 12}, atm = {dens = 0.4, color = {0,200,255}, decay = {150,0,255}, glare = 2, haze = 2}, clouds = {cover = 0.4, dens = 0.6, color = {100,200,255}} },
    ["Sakura"] = { clock = 11, brightness = 3.5, ambient = {170,150,160}, outAmb = {180,160,170}, sky = {sun = 8}, atm = {dens = 0.3, color = {255,200,220}, decay = {255,170,200}, glare = 1, haze = 1.5}, clouds = {cover = 0.6, dens = 0.4, color = {255,250,252}} },
    ["Pink Night"] = { clock = 23, brightness = 2.2, ambient = {120,60,110}, outAmb = {140,70,120}, sky = {stars = 5000, moon = 22, sun = 0, moonTex = true}, atm = {dens = 0.5, color = {255,80,180}, decay = {140,30,100}, glare = 0.7, haze = 1.4}, clouds = {cover = 0.3, dens = 0.5, color = {180,90,150}} },
    ["Blood Moon"] = { clock = 22.5, brightness = 1.6, ambient = {130,40,40}, outAmb = {150,50,50}, sky = {stars = 1500, moon = 28, sun = 0, moonTex = true}, atm = {dens = 0.6, color = {220,30,30}, decay = {120,10,10}, glare = 1.4, haze = 2}, clouds = {cover = 0.5, dens = 0.7, color = {120,30,30}} },
    ["Emerald Dawn"] = { clock = 6.5, brightness = 2.8, ambient = {130,170,140}, outAmb = {140,180,150}, sky = {sun = 18, moon = 0, stars = 0}, atm = {dens = 0.4, color = {80,200,140}, decay = {40,150,90}, glare = 1.8, haze = 2.2}, clouds = {cover = 0.5, dens = 0.5, color = {200,255,220}} },
    ["Volcanic"] = { clock = 19, brightness = 2, ambient = {180,80,40}, outAmb = {200,90,50}, sky = {stars = 200, sun = 12, moon = 0}, atm = {dens = 0.75, color = {255,60,0}, decay = {180,20,0}, glare = 3, haze = 3.5}, clouds = {cover = 0.8, dens = 0.9, color = {120,40,20}} },
    ["Arctic"] = { clock = 9, brightness = 3.2, ambient = {200,220,235}, outAmb = {210,230,245}, sky = {sun = 10, stars = 0, moon = 0}, atm = {dens = 0.3, color = {180,220,255}, decay = {140,200,240}, glare = 1.5, haze = 1.8}, clouds = {cover = 0.7, dens = 0.6, color = {250,253,255}} },
    ["Midnight Ocean"] = { clock = 1.5, brightness = 1.7, ambient = {60,90,130}, outAmb = {70,100,140}, sky = {stars = 6000, moon = 24, sun = 0, moonTex = true}, atm = {dens = 0.5, color = {20,60,140}, decay = {10,30,90}, glare = 0.6, haze = 1.5} },
    ["Vaporwave"] = { clock = 19.5, brightness = 2.4, ambient = {180,120,200}, outAmb = {190,130,210}, sky = {stars = 1000, moon = 14}, atm = {dens = 0.45, color = {255,100,220}, decay = {120,60,255}, glare = 2.2, haze = 2.4}, clouds = {cover = 0.5, dens = 0.55, color = {200,150,255}} },
    ["Toxic"] = { clock = 13, brightness = 2.5, ambient = {140,180,80}, outAmb = {150,190,90}, atm = {dens = 0.55, color = {100,220,40}, decay = {60,150,20}, glare = 1.8, haze = 2.6}, clouds = {cover = 0.65, dens = 0.7, color = {180,255,120}} },
    ["Solar Eclipse"] = { clock = 12, brightness = 0.9, ambient = {50,40,60}, outAmb = {60,50,70}, sky = {stars = 3500, sun = 22, moon = 0}, atm = {dens = 0.5, color = {255,140,40}, decay = {30,20,40}, glare = 2.8, haze = 1.8} },
    ["Hellscape"] = { clock = 18, brightness = 1.8, ambient = {200,60,30}, outAmb = {220,70,40}, sky = {stars = 100, sun = 30, moon = 0}, atm = {dens = 0.85, color = {255,30,0}, decay = {120,0,0}, glare = 3.5, haze = 4}, clouds = {cover = 0.95, dens = 0.95, color = {80,20,10}} },
    ["Heaven"] = { clock = 12, brightness = 4, ambient = {240,235,210}, outAmb = {250,245,220}, sky = {sun = 16, moon = 0, stars = 0}, atm = {dens = 0.25, color = {255,250,220}, decay = {255,240,200}, glare = 3, haze = 1.5}, clouds = {cover = 0.85, dens = 0.5, color = {255,255,255}} },
    ["Storm"] = { clock = 15, brightness = 1.4, ambient = {90,90,110}, outAmb = {100,100,120}, sky = {stars = 0, sun = 6, moon = 0}, atm = {dens = 0.65, color = {80,90,120}, decay = {40,50,80}, glare = 0.5, haze = 3}, clouds = {cover = 0.95, dens = 0.95, color = {60,65,80}} },
    ["Sunrise"] = { clock = 6.2, brightness = 2.8, ambient = {220,180,130}, outAmb = {230,190,140}, sky = {sun = 22, stars = 0, moon = 0}, atm = {dens = 0.45, color = {255,180,100}, decay = {255,140,80}, glare = 2.4, haze = 2.2}, clouds = {cover = 0.4, dens = 0.4, color = {255,220,180}} },
    ["Deep Space"] = { clock = 0, brightness = 1, ambient = {30,25,50}, outAmb = {40,35,60}, sky = {stars = 15000, moon = 0, sun = 0}, atm = {dens = 0.08, color = {15,5,40}, decay = {5,0,20}, glare = 0.2, haze = 0.3} },
    ["Lavender Dream"] = { clock = 18.5, brightness = 2.6, ambient = {180,160,220}, outAmb = {190,170,230}, sky = {stars = 800, moon = 16, sun = 0}, atm = {dens = 0.4, color = {200,160,255}, decay = {160,120,220}, glare = 1.4, haze = 1.8}, clouds = {cover = 0.55, dens = 0.5, color = {220,200,255}} },
    ["Inferno"] = { clock = 17.5, brightness = 2.2, ambient = {220,100,40}, outAmb = {235,110,50}, sky = {sun = 26, moon = 0, stars = 0}, atm = {dens = 0.6, color = {255,90,20}, decay = {200,40,0}, glare = 3, haze = 3.2}, clouds = {cover = 0.7, dens = 0.7, color = {200,80,40}} },
    ["Mint Sky"] = { clock = 10, brightness = 3.2, ambient = {180,230,210}, outAmb = {190,240,220}, sky = {sun = 10}, atm = {dens = 0.32, color = {150,255,210}, decay = {100,220,180}, glare = 1.6, haze = 1.6}, clouds = {cover = 0.55, dens = 0.45, color = {240,255,250}} },
}

local CANDY_SKY_ORDER = {
    {"Off","Off"}, {"Night","Night"}, {"Aurora","Aurora"}, {"Sunset","Sunset"},
    {"Galaxy","Galaxy"}, {"Cyber","Cyber"}, {"Sakura","Sakura"},
    {"Pink Night","Pink Night"}, {"Blood Moon","Blood Moon"},
    {"Emerald Dawn","Emerald Dawn"}, {"Volcanic","Volcanic"},
    {"Arctic","Arctic"}, {"Midnight Ocean","Midnight Ocean"},
    {"Vaporwave","Vaporwave"}, {"Toxic","Toxic"},
    {"Solar Eclipse","Solar Eclipse"}, {"Hellscape","Hellscape"},
    {"Heaven","Heaven"}, {"Storm","Storm"}, {"Sunrise","Sunrise"},
    {"Deep Space","Deep Space"}, {"Lavender Dream","Lavender Dream"},
    {"Inferno","Inferno"}, {"Mint Sky","Mint Sky"}
}

local function candySaveOriginalLighting()
    if candyOriginalLighting then return end
    candyOriginalLighting = {
        ClockTime = Lighting.ClockTime,
        OutdoorAmbient = Lighting.OutdoorAmbient,
        Ambient = Lighting.Ambient,
        Brightness = Lighting.Brightness,
        FogStart = Lighting.FogStart,
        FogEnd = Lighting.FogEnd,
        FogColor = Lighting.FogColor,
        ColorShift_Top = Lighting.ColorShift_Top,
        ColorShift_Bottom = Lighting.ColorShift_Bottom,
        GeographicLatitude = Lighting.GeographicLatitude,
        GlobalShadows = Lighting.GlobalShadows,
        LightingChildren = {},
        TerrainChildren = {}
    }
    for _, child in ipairs(Lighting:GetChildren()) do
        if child:IsA("Sky") or child:IsA("Atmosphere") then
            table.insert(candyOriginalLighting.LightingChildren, child:Clone())
        end
    end
    local terrain = workspace:FindFirstChildOfClass("Terrain")
    if terrain then
        for _, child in ipairs(terrain:GetChildren()) do
            if child:IsA("Clouds") then
                table.insert(candyOriginalLighting.TerrainChildren, child:Clone())
            end
        end
    end
end

local function candyClearSky(removeAll)
    for _, child in ipairs(Lighting:GetChildren()) do
        if child:GetAttribute(CANDY_SKY_TAG) or (removeAll and (child:IsA("Sky") or child:IsA("Atmosphere"))) then
            pcall(function() child:Destroy() end)
        end
    end
    local terrain = workspace:FindFirstChildOfClass("Terrain")
    if terrain then
        for _, child in ipairs(terrain:GetChildren()) do
            if child:GetAttribute(CANDY_SKY_TAG) or (removeAll and child:IsA("Clouds")) then
                pcall(function() child:Destroy() end)
            end
        end
    end
end

local function candyInstance(className, parent, props)
    local inst = Instance.new(className)
    inst:SetAttribute(CANDY_SKY_TAG, true)
    for k, v in pairs(props or {}) do pcall(function() inst[k] = v end) end
    inst.Parent = parent
    return inst
end

local function candyColor(rgb)
    return Color3.fromRGB(rgb[1], rgb[2], rgb[3])
end

local function CandyApplyCustomSky(mode)
    candySaveOriginalLighting()
    candyClearSky(true)
    local terrain = workspace:FindFirstChildOfClass("Terrain")
    local preset = CANDY_SKY_PRESETS[mode]
    if not preset or preset.kind == "off" then
        if candyOriginalLighting then
            for k, v in pairs(candyOriginalLighting) do
                if k ~= "LightingChildren" and k ~= "TerrainChildren" then
                    pcall(function() Lighting[k] = v end)
                end
            end
            for _, child in ipairs(candyOriginalLighting.LightingChildren or {}) do
                child:Clone().Parent = Lighting
            end
            local offTerrain = workspace:FindFirstChildOfClass("Terrain")
            if offTerrain then
                for _, child in ipairs(candyOriginalLighting.TerrainChildren or {}) do
                    child:Clone().Parent = offTerrain
                end
            end
        end
        currentSkyTheme = "Off"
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
    if preset.outAmb then Lighting.OutdoorAmbient = candyColor(preset.outAmb) end
    if preset.ambient then Lighting.Ambient = candyColor(preset.ambient) end

    if preset.sky then
        local skyProps = {}
        if preset.sky.stars then skyProps.StarCount = preset.sky.stars end
        if preset.sky.moon then skyProps.MoonAngularSize = preset.sky.moon end
        if preset.sky.sun then skyProps.SunAngularSize = preset.sky.sun end
        if preset.sky.moonTex then skyProps.MoonTextureId = "rbxasset://sky/moon.jpg" end
        candyInstance("Sky", Lighting, skyProps)
    end

    if preset.atm then
        candyInstance("Atmosphere", Lighting, {
            Density = preset.atm.dens or 0.3,
            Color = candyColor(preset.atm.color),
            Decay = candyColor(preset.atm.decay),
            Glare = preset.atm.glare or 1,
            Haze = preset.atm.haze or 1
        })
    end

    if preset.clouds and terrain then
        candyInstance("Clouds", terrain, {
            Cover = preset.clouds.cover or 0.5,
            Density = preset.clouds.dens or 0.5,
            Color = candyColor(preset.clouds.color)
        })
    end

    currentSkyTheme = mode
end

local function setSkyTheme(theme)
    currentSkyTheme = theme
    CandyApplyCustomSky(theme)
    if skySelectorLabel then
        skySelectorLabel.Text = theme
    end
end

medusaDebounce = false
medusaLastUsed = 0
dropActive = false
lastDropTime = 0
lastMoveDir = Vector3.new(0,0,0)
origFOV = 70

local resetCooldown = false
local resetThread = nil
local currentResetChar = nil
local resetSuccessful = false
local stopResetSequence = false
local cameraLocked = false
local lockedCameraCFrame = nil

local function instaResetFast()
    if resetCooldown then return end
    resetCooldown = true
    resetSuccessful = false
    stopResetSequence = false
    cameraLocked = false

    local character = LP.Character
    if not character then resetCooldown = false return end

    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not humanoid then resetCooldown = false return end

    local camera = workspace.CurrentCamera
    if camera then
        lockedCameraCFrame = camera.CFrame
        cameraLocked = true
        camera.CFrame = lockedCameraCFrame
    end

    currentResetChar = character
    local isRespawning = false

    resetThread = task.spawn(function()
        local attempts = 0
        local maxAttempts = 40
        local originalHipHeight = humanoid.HipHeight

        while character and character.Parent and humanoid and humanoid.Health > 0 and not isRespawning and not stopResetSequence do
            if LP.Character ~= character then
                isRespawning = true
                break
            end

            pcall(function()
                humanoid.HipHeight = 1e30
                humanoid.AutoRotate = true

                local rootPart = character:FindFirstChild("HumanoidRootPart")
                if rootPart then
                    rootPart.CanCollide = false
                end

                for _, part in ipairs(character:GetChildren()) do
                    if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                        part.CanCollide = false
                    end
                end
            end)

            if not character or not character.Parent or not humanoid or humanoid.Health <= 0 or LP.Character ~= character then
                resetSuccessful = true
                break
            end

            attempts = attempts + 1
            if attempts >= maxAttempts then break end
            task.wait(0.05)
        end

        if not resetSuccessful then
            if character and character.Parent and humanoid and humanoid.Health > 0 and not isRespawning then
                pcall(function()
                    humanoid.Health = 0
                end)
                task.wait(0.1)
                if not character.Parent or humanoid.Health <= 0 then
                    resetSuccessful = true
                end
            end
        end

        if not resetSuccessful and character and character.Parent and humanoid then
            pcall(function()
                humanoid.HipHeight = originalHipHeight
                local rootPart = character:FindFirstChild("HumanoidRootPart")
                if rootPart then
                    rootPart.CanCollide = true
                end
                for _, part in ipairs(character:GetChildren()) do
                    if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                        part.CanCollide = true
                    end
                end
            end)
        end

        cameraLocked = false
        resetCooldown = false
        resetThread = nil
        currentResetChar = nil
        stopResetSequence = false
    end)
end

local _lastInstaResetRequest = 0
function instaReset()
    local now = os.clock()
    if now - _lastInstaResetRequest < 0.75 then return end
    _lastInstaResetRequest = now
    instaResetFast()
end

LP.CharacterAdded:Connect(function()
    stopResetSequence = true
    if resetThread then
        task.cancel(resetThread)
        resetThread = nil
    end
    resetCooldown = false
    currentResetChar = nil
    cameraLocked = false
end)

task.spawn(function()
    local camera = workspace.CurrentCamera
    while true do
        task.wait(0.016)
        if cameraLocked and lockedCameraCFrame and camera then
            camera.CFrame = lockedCameraCFrame
        end
    end
end)

_anyKeyListening = false
_prevAutoRotate = nil
enemySpeedConn = nil
movementLoop = nil
steppedConn = nil
alConn = nil
arConn = nil
holdInfJumpConn = nil
autoTPConn = nil
stretchConn = nil
stretchFovConn = nil
antiLagDescConn = nil
dropConnections = {}
enemySpeedLabels = {}
Conns = {autoSteal = nil, batCounter = nil, anchor = {}, progress = nil, autoLeft = nil, autoRight = nil}
keyButtonRefs = {}
progressFill = nil
progressPct = nil
progressRadLbl = nil
progressStateLbl = nil
pbFrame = nil
speedLabel = nil
modeValLbl = nil
normalBox, carryBox, laggerBox, lagger2Box, radInput, autoTPHeightBox, uiScaleBox = nil, nil, nil, nil, nil, nil, nil
normalAimbotSpeedBox, batV2SpeedBox = nil, nil
batV2EngineBtnRef = nil
normalStealRadiusBox, semiStealRadiusBox, customStealPctBox, autoStealModeSetVisual = nil, nil, nil, nil
dropModeBtnRef = nil
local currentSwordSkin = "Off"
local swordSkinBtnRef = nil
local SWORD_SKIN_ORDER = {
    "Off", "Minecraft", "Default", "Abyss Blue", "Venom Green",
    "Royal Gold", "Velvet Rose", "Crimson Night", "RGB"
}
local setSwordSkin = nil
setJumpToggleState = nil
autoBatSetVisual, batV2SetVisual, autoLeftSetVisual, autoRightSetVisual, setBatCounterVisual, setMedusaVisual = nil, nil, nil, nil, nil, nil
aimbotModeSetVisual = nil
setAntiRagVisual, setAntiDieVisual, setJumpVisual, setAntiLagVisual, setAutoTPDownVisual, setLockUIVisual, setInstaGrab = nil, nil, nil, nil, nil, nil, nil
setEditModeVisual = nil
setESPVIsual = nil
setEnemyLineVisual = nil
setHideButtonsVisual = nil
mobileButtonsHidden = false
mobSetAutoBat, mobSetBatV2, mobSetAutoLeft, mobSetAutoRight, mobSetDropBR, mobSetTpDown, mobSetTpBat, mobSetCarry, mobSetLagger1, mobSetLagger2 = nil, nil, nil, nil, nil, nil, nil, nil, nil, nil
miniBtn, main, gui = nil, nil, nil
MobilePanel = nil
instaResetFloatingButton = nil
tpBatFloatingButton = nil

function applyMobileButtonsVisibility()
    local visible = not mobileButtonsHidden
    if MobilePanel and MobilePanel:IsA("ScreenGui") then MobilePanel.Enabled = visible end
    if instaResetFloatingButton and instaResetFloatingButton:IsA("ScreenGui") then instaResetFloatingButton.Enabled = visible end
    if tpBatFloatingButton and tpBatFloatingButton:IsA("ScreenGui") then tpBatFloatingButton.Enabled = visible end
end

showGui = nil
hideGui = nil
mainUIScale = nil
skySelectorLabel = nil
animSelectorLabel = nil
pbScale = nil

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

local BAT_COUNTER_SLAP_LIST = {
    "Bat", "Slap", "Iron Slap", "Gold Slap", "Diamond Slap",
    "Emerald Slap", "Ruby Slap", "Dark Matter Slap", "Flame Slap",
    "Nuclear Slap", "Galaxy Slap", "Glitched Slap"
}

AP = {
    L1 = Vector3.new(-476.48, -6.28, 92.73),
    L2 = Vector3.new(-483.12, -4.95, 94.80),
    L_FACE = Vector3.new(-482.25, -4.96, 92.09),
    R1 = Vector3.new(-476.16, -6.52, 25.62),
    R2 = Vector3.new(-483.06, -5.03, 25.48),
    R_FACE = Vector3.new(-482.06, -6.93, 35.47),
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

local function startHoldInfJump()
    if _G.Luck.Connections.infJump then return end
    _G.Luck.Connections.infJump = RunService.Heartbeat:Connect(function()
        if not jumpEnabled then return end
        local char = LP.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not root or not hum then return end
        local isJumpHeld = UIS:IsKeyDown(Enum.KeyCode.Space) or (hum.Jump == true)
        if isJumpHeld and root.Velocity.Y < 35 then
            root.Velocity = Vector3.new(root.Velocity.X, 55, root.Velocity.Z)
        end
        if root.Velocity.Y < -120 then
            root.Velocity = Vector3.new(root.Velocity.X, -120, root.Velocity.Z)
        end
    end)
end

function startJumpMode()
    jumpEnabled = true
    _G.Luck.Active.jump = true
    startHoldInfJump()
    if setJumpVisual then setJumpVisual(true) end
end

function stopJumpMode()
    jumpEnabled = false
    _G.Luck.Active.jump = false
    if _G.Luck.Connections.infJump then
        _G.Luck.Connections.infJump:Disconnect()
        _G.Luck.Connections.infJump = nil
    end
    if setJumpVisual then setJumpVisual(false) end
end

local resetCooldown = 0

local function forceReset()
    local char = LP.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local root = char:FindFirstChild("HumanoidRootPart")
    if not hum or not root or hum.Health <= 0 then return end

    pcall(function()
        hum:ChangeState(Enum.HumanoidStateType.GettingUp)
        root.Velocity = Vector3.zero
        root.RotVelocity = Vector3.zero
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero

        for _, obj in ipairs(char:GetDescendants()) do
            if obj:IsA("Motor6D") then obj.Enabled = true end
            if obj:IsA("Constraint") then obj.Enabled = true end
        end

        if workspace.CurrentCamera then workspace.CurrentCamera.CameraSubject = hum end

        local playerModule = LP:FindFirstChild("PlayerScripts") and LP.PlayerScripts:FindFirstChild("PlayerModule")
        local controlModule = playerModule and playerModule:FindFirstChild("ControlModule")
        if controlModule then
            local controls = require(controlModule)
            if controls then controls:Enable() end
        end

        hum.AutoRotate = true
        hum.PlatformStand = false
        hum.Sit = false
    end)
end

function startAntiRagdoll()
    if _G.Luck.Connections.antiRagdoll then return end
    antiRagdollEnabled = true
    _G.Luck.Active.antiRagdoll = true
    _G.Luck.Connections.antiRagdoll = RunService.Heartbeat:Connect(function()
        if not antiRagdollEnabled then return end
        local char = LP.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then return end

        local state = hum:GetState()
        local ragdolled = (state == Enum.HumanoidStateType.Physics or
                           state == Enum.HumanoidStateType.Ragdoll or
                           state == Enum.HumanoidStateType.FallingDown)
        if ragdolled then
            local now = tick()
            if now - resetCooldown > 0.15 then
                resetCooldown = now
                forceReset()
            end
        end
    end)
    if setAntiRagVisual then setAntiRagVisual(true) end
end

function stopAntiRagdoll()
    antiRagdollEnabled = false
    _G.Luck.Active.antiRagdoll = false
    if _G.Luck.Connections.antiRagdoll then
        _G.Luck.Connections.antiRagdoll:Disconnect()
        _G.Luck.Connections.antiRagdoll = nil
    end
    if setAntiRagVisual then setAntiRagVisual(false) end
end

function setAntiRag(on)
    if on then startAntiRagdoll() else stopAntiRagdoll() end
end

local FantaAntiDie = {
    enabled = false,
    healthConn = nil,
    diedConn = nil,
    charConn = nil,
    humanoid = nil,
}

local function _fantaAntiDieDisconnectHumanoid()
    if FantaAntiDie.healthConn then
        FantaAntiDie.healthConn:Disconnect()
        FantaAntiDie.healthConn = nil
    end
    if FantaAntiDie.diedConn then
        FantaAntiDie.diedConn:Disconnect()
        FantaAntiDie.diedConn = nil
    end
    FantaAntiDie.humanoid = nil
end

local function _activateFantaAntiDie(char)
    if not FantaAntiDie.enabled then return end
    char = char or LP.Character or LP.CharacterAdded:Wait()
    local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 3)
    if not hum or not FantaAntiDie.enabled then return end

    _fantaAntiDieDisconnectHumanoid()
    FantaAntiDie.humanoid = hum

    pcall(function()
        hum.BreakJointsOnDeath = false
        hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
    end)

    FantaAntiDie.healthConn = hum:GetPropertyChangedSignal("Health"):Connect(function()
        if FantaAntiDie.enabled and hum.Parent and hum.Health <= 0 then
            hum.Health = hum.MaxHealth
        end
    end)

    FantaAntiDie.diedConn = hum.Died:Connect(function()
        if not FantaAntiDie.enabled or not char.Parent then return end
        task.wait()
        if not FantaAntiDie.enabled or not char.Parent then return end

        local newHum = Instance.new("Humanoid")
        newHum.Name = "ReplacedHumanoid"
        newHum.BreakJointsOnDeath = false
        newHum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
        newHum.Parent = char

        if workspace.CurrentCamera then
            workspace.CurrentCamera.CameraSubject = newHum
        end
        if hum.Parent then hum:Destroy() end
        if FantaAntiDie.enabled then
            _activateFantaAntiDie(char)
        end
    end)
end

function startAntiDie()
    FantaAntiDie.enabled = true
    antiDieEnabled = true
    _G.Luck.Active.antiDie = true

    if FantaAntiDie.charConn then
        FantaAntiDie.charConn:Disconnect()
    end
    FantaAntiDie.charConn = LP.CharacterAdded:Connect(function(char)
        if FantaAntiDie.enabled then
            task.defer(function()
                _activateFantaAntiDie(char)
            end)
        end
    end)

    task.defer(function()
        _activateFantaAntiDie(LP.Character)
    end)

    if setAntiDieVisual then setAntiDieVisual(true) end
end

function stopAntiDie()
    FantaAntiDie.enabled = false
    antiDieEnabled = false
    _G.Luck.Active.antiDie = false

    if FantaAntiDie.charConn then
        FantaAntiDie.charConn:Disconnect()
        FantaAntiDie.charConn = nil
    end

    local hum = FantaAntiDie.humanoid
    _fantaAntiDieDisconnectHumanoid()

    if hum and hum.Parent then
        pcall(function()
            hum.BreakJointsOnDeath = true
            hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
        end)
    end

    if setAntiDieVisual then setAntiDieVisual(false) end
end

autoTPDownHeight = 20
autoTPDownEnabled = false
local _fearAutoTPPauseToken = 0

local function doAutoTPDown(force)
    local char = LP.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    if not force then
        if hum.FloorMaterial ~= Enum.Material.Air then return end
        if hrp.Position.Y < autoTPDownHeight then return end
    end
    hrp.CFrame = CFrame.new(hrp.Position.X, -7, hrp.Position.Z)
        * CFrame.Angles(0, select(2, hrp.CFrame:ToEulerAnglesYXZ()), 0)
    hrp.AssemblyLinearVelocity = Vector3.zero
end

function startAutoTPDown()
    if autoTPConn then task.cancel(autoTPConn); autoTPConn = nil end
    autoTPDownEnabled = true
    _G.Luck.Active.autoTPDown = true
    autoTPConn = task.spawn(function()
        while autoTPDownEnabled do
            task.wait(0.1)
            pcall(function() doAutoTPDown(false) end)
        end
        autoTPConn = nil
    end)
    if setAutoTPDownVisual then setAutoTPDownVisual(true) end
end

function stopAutoTPDown()
    autoTPDownEnabled = false
    _G.Luck.Active.autoTPDown = false
    _fearAutoTPPauseToken = _fearAutoTPPauseToken + 1
    if autoTPConn then task.cancel(autoTPConn); autoTPConn = nil end
    if setAutoTPDownVisual then setAutoTPDownVisual(false) end
end

_G.AceStopAutoTPForAction = function()
    if not autoTPDownEnabled then return end
    _fearAutoTPPauseToken = _fearAutoTPPauseToken + 1
    local pauseToken = _fearAutoTPPauseToken
    if autoTPConn then task.cancel(autoTPConn); autoTPConn = nil end

    task.spawn(function()
        task.wait(0.12)
        while autoTPDownEnabled
            and pauseToken == _fearAutoTPPauseToken
            and dropActive == true do
            task.wait(0.1)
        end
        if autoTPDownEnabled
            and pauseToken == _fearAutoTPPauseToken
            and not autoTPConn then
            startAutoTPDown()
        end
    end)
end

function runTPDown()
    pcall(function() doAutoTPDown(true) end)
end

function setupChar(char)
    if antiRagdollEnabled then
        task.wait(0.5)
        startAntiRagdoll()
    end
end
LP.CharacterAdded:Connect(setupChar)
if LP.Character then
    task.spawn(function() setupChar(LP.Character) end)
end

local espHighlightCache = {}
local espTracerCache = {}
local espConn = nil
local _espLastRun = 0

local function clearESP()
    for plr in pairs(espHighlightCache) do
        pcall(function() espHighlightCache[plr]:Destroy() end)
    end
    for plr in pairs(espTracerCache) do
        for _, ln in ipairs(espTracerCache[plr]) do
            pcall(function() ln.Visible = false; ln:Remove() end)
        end
    end
    espHighlightCache = {}
    espTracerCache = {}
end

local function makeESPTracers()
    if not (Drawing and type(Drawing.new) == "function") then return nil end
    local PINK = Color3.fromRGB(230, 230, 230)
    local outer = Drawing.new("Line")
    outer.Color = PINK
    outer.Thickness = 2.2
    outer.Transparency = 0.90
    outer.Visible = false
    local mid = Drawing.new("Line")
    mid.Color = PINK
    mid.Thickness = 1.2
    mid.Transparency = 0.74
    mid.Visible = false
    local core = Drawing.new("Line")
    core.Color = PINK
    core.Thickness = 0.6
    core.Transparency = 0.10
    core.Visible = false
    return {outer, mid, core}
end

local function updateESP()
    local now = tick()
    if now - _espLastRun < 0.03 then return end
    _espLastRun = now
    if not espEnabled then clearESP(); return end
    local myChar = LP.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    if not myRoot then return end
    local myPos = myRoot.Position
    local myScreenPos, myOnScreen = camera:WorldToViewportPoint(myPos)
    local myVec = Vector2.new(myScreenPos.X, myScreenPos.Y)
    local currentPlayers = Players:GetPlayers()
    local plrSet = {}
    for _, p in ipairs(currentPlayers) do plrSet[p] = true end
    for plr in pairs(espHighlightCache) do
        if not plrSet[plr] then
            pcall(function() espHighlightCache[plr]:Destroy() end)
            espHighlightCache[plr] = nil
        end
    end
    for plr in pairs(espTracerCache) do
        if not plrSet[plr] then
            for _, ln in ipairs(espTracerCache[plr]) do
                pcall(function() ln.Visible = false; ln:Remove() end)
            end
            espTracerCache[plr] = nil
        end
    end
    for _, plr in ipairs(currentPlayers) do
        if plr == LP then continue end
        local char = plr.Character
        if not char then
            if espHighlightCache[plr] then
                pcall(function() espHighlightCache[plr]:Destroy() end)
                espHighlightCache[plr] = nil
            end
            if espTracerCache[plr] then
                for _, ln in ipairs(espTracerCache[plr]) do
                    pcall(function() ln.Visible = false end)
                end
            end
            continue
        end
        local tRoot = char:FindFirstChild("HumanoidRootPart")
        local tHead = char:FindFirstChild("Head")
        local tHum = char:FindFirstChildOfClass("Humanoid")
        local alive = tRoot and tHead and tHum and tHum.Health > 0
        if alive then
            local hl = espHighlightCache[plr]
            if not hl or not hl.Parent or hl.Parent ~= char then
                if hl then pcall(function() hl:Destroy() end) end
                hl = Instance.new("Highlight")
                hl.Name = "LuckESP"
                hl.FillColor = Color3.fromRGB(230, 230, 230)
                hl.FillTransparency = 0.72
                hl.OutlineColor = Color3.fromRGB(230, 230, 230)
                hl.OutlineTransparency = 0.05
                hl.Adornee = char
                hl.Parent = char
                espHighlightCache[plr] = hl
            end
            local lines = espTracerCache[plr]
            if not lines then
                lines = makeESPTracers()
                espTracerCache[plr] = lines or {}
            end
            if lines and #lines > 0 then
                local destPos = tRoot.Position
                local pos, onScreen = camera:WorldToViewportPoint(destPos)
                if onScreen and pos.Z > 0 and myOnScreen then
                    local tVec = Vector2.new(pos.X, pos.Y)
                    for _, ln in ipairs(lines) do
                        ln.From = myVec
                        ln.To = tVec
                        ln.Visible = true
                    end
                else
                    for _, ln in ipairs(lines) do ln.Visible = false end
                end
            end
        else
            if espHighlightCache[plr] then
                pcall(function() espHighlightCache[plr]:Destroy() end)
                espHighlightCache[plr] = nil
            end
            if espTracerCache[plr] then
                for _, ln in ipairs(espTracerCache[plr]) do
                    pcall(function() ln.Visible = false end)
                end
            end
        end
    end
end

local function startESPLoop()
    if _G.Luck.Connections.esp then return end
    _G.Luck.Active.esp = true
    _G.Luck.Connections.esp = RunService.RenderStepped:Connect(updateESP)
end

local function stopESPLoop()
    _G.Luck.Active.esp = false
    if _G.Luck.Connections.esp then
        _G.Luck.Connections.esp:Disconnect()
        _G.Luck.Connections.esp = nil
    end
    clearESP()
end

function toggleESP(on)
    espEnabled = on
    if on then startESPLoop() else stopESPLoop() end
    if setESPVIsual then setESPVIsual(on) end
end

local function getClosestTarget()
    local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if not root then return nil end
    local myPos = root.Position
    local closest, minDist = nil, math.huge
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP then
            local char = plr.Character
            if char then
                local tRoot = char:FindFirstChild("HumanoidRootPart")
                local hum = char:FindFirstChildOfClass("Humanoid")
                if tRoot and hum and hum.Health > 0 then
                    local dist = (tRoot.Position - myPos).Magnitude
                    if dist < minDist then
                        minDist = dist
                        closest = tRoot
                    end
                end
            end
        end
    end
    return closest
end

local function getClosestTargetBody()
    return getClosestTarget()
end

do
local enemyLineHitboxCache = setmetatable({}, {__mode = "k"})
local enemyLineHitboxNames = {hitbox = true, hurtbox = true, bodyhitbox = true, characterhitbox = true}

local function isEnemyLineBodyPart(part)
    return part and part:IsDescendantOf(workspace)
        and not part:FindFirstAncestorOfClass("Tool")
        and not part:FindFirstAncestorOfClass("Accessory")
end

local function getEnemyLineHitboxNodePosition(node)
    if not isEnemyLineBodyPart(node) then return nil end
    local hitbox = node:IsA("ObjectValue") and node.Value or node
    if not isEnemyLineBodyPart(hitbox) then return nil end
    if hitbox:IsA("BasePart") then
        return hitbox.Position
    elseif hitbox:IsA("Attachment") then
        return hitbox.WorldPosition
    elseif hitbox:IsA("Model") and hitbox:FindFirstChildWhichIsA("BasePart", true) then
        local hitboxCF = hitbox:GetBoundingBox()
        return hitboxCF.Position
    end
    return nil
end

local function getEnemyLineHitboxPosition(char, hum)
    local cached = enemyLineHitboxCache[char]
    local now = os.clock()
    if not cached or now >= cached.refreshAt
        or (cached.node and not cached.node:IsDescendantOf(char)) then
        cached = {refreshAt = now + 0.35}
        for _, name in ipairs({"Hitbox", "HitBox", "Hurtbox", "HurtBox", "BodyHitbox", "CharacterHitbox"}) do
            local node = char:FindFirstChild(name)
            if node and getEnemyLineHitboxNodePosition(node) then
                cached.node = node
                break
            end
        end
        if not cached.node then
            for _, node in ipairs(char:GetDescendants()) do
                local name = node.Name:lower():gsub("[%s_%-]", "")
                if enemyLineHitboxNames[name] and getEnemyLineHitboxNodePosition(node) then
                    cached.node = node
                    break
                end
            end
        end
        enemyLineHitboxCache[char] = cached
    end
    if cached.node then
        local position = getEnemyLineHitboxNodePosition(cached.node)
        if position then return position end
        cached.refreshAt = 0
    end
    local root = hum.RootPart or char:FindFirstChild("HumanoidRootPart")
    if root and root:IsA("BasePart") and isEnemyLineBodyPart(root) then
        local ok, physicalRoot = pcall(function() return root.PhysicsRepRootPart end)
        if not ok or not physicalRoot then
            local getHidden = gethiddenproperty or get_hidden_property or gethiddenprop
            if type(getHidden) == "function" then
                ok, physicalRoot = pcall(getHidden, root, "PhysicsRepRootPart")
            end
        end
        if ok and typeof(physicalRoot) == "Instance" and physicalRoot:IsA("BasePart")
            and physicalRoot:IsDescendantOf(char) and isEnemyLineBodyPart(physicalRoot) then
            return physicalRoot.Position
        end
        return root.Position
    end
    return nil
end

local function getEnemyLineTargetPosition()
    local myChar = LP.Character
    local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
    local myRoot = myHum and (myHum.RootPart or myChar:FindFirstChild("HumanoidRootPart"))
    if not myRoot or myHum.Health <= 0 then return nil end
    local closestPosition, minDist = nil, math.huge
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP then
            local char = plr.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if char and char.Parent and hum and hum.Health > 0 then
                local position = getEnemyLineHitboxPosition(char, hum)
                if position then
                    local dist = (position - myRoot.Position).Magnitude
                    if dist < minDist then
                        minDist = dist
                        closestPosition = position
                    end
                end
            end
        end
    end
    return closestPosition
end

enemyLineFrame = nil
enemyLineConn = nil

function destroyEnemyLine()
    if enemyLineConn then
        enemyLineConn:Disconnect()
        enemyLineConn = nil
    end
    if _G.Luck and _G.Luck.Connections then
        _G.Luck.Connections.enemyLine = nil
    end
    if enemyLineFrame then
        enemyLineFrame:Destroy()
        enemyLineFrame = nil
    end
end

function updateEnemyLine()
    if not enemyLineEnabled or not gui or not gui.Parent then
        if enemyLineFrame then enemyLineFrame.Visible = false end
        return
    end
    if not enemyLineFrame or enemyLineFrame.Parent ~= gui then
        if enemyLineFrame then enemyLineFrame:Destroy() end
        enemyLineFrame = Instance.new("Frame")
        enemyLineFrame.Name = "EnemyDirectionLine"
        enemyLineFrame.AnchorPoint = Vector2.new(0.5, 0.5)
        enemyLineFrame.BackgroundColor3 = Color3.fromRGB(235, 235, 235)
        enemyLineFrame.BackgroundTransparency = 0.18
        enemyLineFrame.BorderSizePixel = 0
        enemyLineFrame.Visible = false
        enemyLineFrame.ZIndex = 1000
        enemyLineFrame.Parent = gui
        local grad = Instance.new("UIGradient", enemyLineFrame)
        grad.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.58),
            NumberSequenceKeypoint.new(0.65, 0.12),
            NumberSequenceKeypoint.new(1, 0.02),
        })
    end

    local targetPosition = getEnemyLineTargetPosition()
    local cam = workspace.CurrentCamera
    if not targetPosition or not cam then
        enemyLineFrame.Visible = false
        return
    end

    local vp = cam.ViewportSize
    if vp.X <= 0 or vp.Y <= 0 then
        enemyLineFrame.Visible = false
        return
    end
    local projected, onScreen = cam:WorldToViewportPoint(targetPosition)
    if not onScreen or projected.Z <= 0
        or projected.X ~= projected.X or projected.Y ~= projected.Y
        or projected.X < 0 or projected.X > vp.X
        or projected.Y < 0 or projected.Y > vp.Y then
        enemyLineFrame.Visible = false
        return
    end
    local myChar = LP.Character
    local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
    local myRoot = myChar and (myChar:FindFirstChild("HumanoidRootPart") or (myHum and myHum.RootPart))
    if not myChar or not myChar.Parent or not myHum or myHum.Health <= 0
        or not myRoot or not myRoot:IsA("BasePart") or not myRoot:IsDescendantOf(myChar) then
        enemyLineFrame.Visible = false
        return
    end
    local origin, originOnScreen = cam:WorldToViewportPoint(myRoot.Position)
    if not originOnScreen or origin.Z <= 0
        or origin.X ~= origin.X or origin.Y ~= origin.Y
        or origin.X < 0 or origin.X > vp.X
        or origin.Y < 0 or origin.Y > vp.Y then
        enemyLineFrame.Visible = false
        return
    end
    local start = Vector2.new(origin.X, origin.Y)
    local finish = Vector2.new(projected.X, projected.Y)

    local delta = finish - start
    if delta.Magnitude < 1 then
        enemyLineFrame.Visible = false
        return
    end

    local midpoint = (start + finish) * 0.5
    enemyLineFrame.Position = UDim2.fromOffset(midpoint.X, midpoint.Y)
    enemyLineFrame.Size = UDim2.fromOffset(delta.Magnitude, 1)
    enemyLineFrame.Rotation = math.deg(math.atan2(delta.Y, delta.X))
    enemyLineFrame.Visible = true
end

function toggleEnemyLine(on)
    enemyLineEnabled = on == true
    if enemyLineEnabled then
        if enemyLineConn then enemyLineConn:Disconnect() end
        enemyLineConn = RunService.RenderStepped:Connect(updateEnemyLine)
        if _G.Luck and _G.Luck.Connections then
            _G.Luck.Connections.enemyLine = enemyLineConn
        end
        updateEnemyLine()
    else
        destroyEnemyLine()
    end
    if setEnemyLineVisual then setEnemyLineVisual(enemyLineEnabled) end
end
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
    local predictTime = math.clamp(speed3 / 80, 0.08, 0.35)
    local predictedPos = target.Position + targetVel * predictTime

    local targetHead = target.Parent and target.Parent:FindFirstChild("Head")
    local targetHeight = targetHead and targetHead.Position.Y or target.Position.Y
    local myHeight = root.Position.Y + (hum.HipHeight or 0)
    local heightDiff = targetHeight - myHeight
    local verticalCorrection = math.clamp(heightDiff * 0.15, -1.5, 1.5)

    local flatTarget = Vector3.new(predictedPos.X, root.Position.Y + verticalCorrection, predictedPos.Z)
    local toPredict = flatTarget - root.Position
    if toPredict.Magnitude > 0.1 then
        local goalCF = CFrame.lookAt(root.Position, flatTarget)
        local diffCF = root.CFrame:Inverse() * goalCF
        local _, ry, _ = diffCF:ToEulerAnglesXYZ()
        ry = math.clamp(ry, -2.5, 2.5)
        root.AssemblyAngularVelocity = root.CFrame:VectorToWorldSpace(Vector3.new(0, ry * 42, 0))
    end
end

function startBodyLock()
    if _G.Luck.Connections.bodyLock then return end
    bodyLockEnabled = true
    _G.Luck.Active.bodyLock = true
    _G.Luck.Connections.bodyLock = RunService.RenderStepped:Connect(function()
        if not bodyLockEnabled then return end
        if _blSuppressCount > 0 then return end
        _bodyLockTick()
    end)
    if bodyLockSetVisual then bodyLockSetVisual(true) end
    return true
end

function stopBodyLock()
    bodyLockEnabled = false
    _G.Luck.Active.bodyLock = false
    if _G.Luck.Connections.bodyLock then
        _G.Luck.Connections.bodyLock:Disconnect()
        _G.Luck.Connections.bodyLock = nil
    end
    local c = LP.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    if root then
        root.AssemblyAngularVelocity = Vector3.zero
        root.AssemblyLinearVelocity = Vector3.new(root.AssemblyLinearVelocity.X, -0.1, root.AssemblyLinearVelocity.Z)
    end
    local hum2 = c and c:FindFirstChildOfClass("Humanoid")
    if hum2 then hum2.AutoRotate = true end
    if bodyLockSetVisual then bodyLockSetVisual(false) end
end

function _suppressBodyLock()
    _blSuppressCount = _blSuppressCount + 1
    if _blSuppressCount == 1 and bodyLockEnabled then
        _blWasEnabled = true
        stopBodyLock()
        bodyLockEnabled = true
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
        local function restore()
            if bodyLockEnabled then
                _blSmoothRestore = true
                startBodyLock()
                if bodyLockSetVisual then bodyLockSetVisual(true) end
                task.delay(0.5, function()
                    _blSmoothRestore = false
                end)
            end
            _blRestoreTimer = nil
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
    local oldBB = head:FindFirstChild("LuckSpeedIndicator")
    if oldBB then oldBB:Destroy() end

    local bb = Instance.new("BillboardGui", head)
    bb.Name = "LuckSpeedIndicator"
    bb.Size = UDim2.new(0, 200, 0, 70)
    bb.StudsOffset = Vector3.new(0, 2.0, 0)
    bb.AlwaysOnTop = true

    local mainFrame = Instance.new("Frame", bb)
    mainFrame.Size = UDim2.new(1, 0, 1, 0)
    mainFrame.BackgroundTransparency = 1

    local titleLabel = Instance.new("TextLabel", mainFrame)
    titleLabel.Size = UDim2.new(1, 0, 0, 22)
    titleLabel.Position = UDim2.new(0, 0, 0, 0)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = "https://discord.gg/luck"
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextScaled = true
    titleLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    titleLabel.TextStrokeTransparency = 0
    titleLabel.TextXAlignment = Enum.TextXAlignment.Center

    local separator = Instance.new("Frame", mainFrame)
    separator.Size = UDim2.new(0.5, 0, 0, 2)
    separator.Position = UDim2.new(0.25, 0, 0, 24)
    separator.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
    separator.BackgroundTransparency = 0.3
    separator.BorderSizePixel = 0
    local grad = Instance.new("UIGradient", separator)
    grad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(230, 230, 230)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(230, 230, 230))
    })
    grad.Rotation = 0

    speedLabel = Instance.new("TextLabel", mainFrame)
    speedLabel.Size = UDim2.new(1, 0, 0, 22)
    speedLabel.Position = UDim2.new(0, 0, 0, 30)
    speedLabel.BackgroundTransparency = 1
    speedLabel.Text = "Speed: 0.0"
    speedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    speedLabel.Font = Enum.Font.GothamBold
    speedLabel.TextScaled = true
    speedLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    speedLabel.TextStrokeTransparency = 0
    speedLabel.TextXAlignment = Enum.TextXAlignment.Center
end

function updateEnemySpeedLabels()
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LP then
            local char = player.Character
            if char and char:FindFirstChild("HumanoidRootPart") and char:FindFirstChildOfClass("Humanoid") and char:FindFirstChildOfClass("Humanoid").Health > 0 then
                local hrp = char:FindFirstChild("HumanoidRootPart")
                local velocity = hrp.AssemblyLinearVelocity
                local speed = (Vector3.new(velocity.X, 0, velocity.Z).Magnitude)
                local label = enemySpeedLabels[player]
                if not label then
                    local head = char:FindFirstChild("Head")
                    if head then
                        local bb = Instance.new("BillboardGui", head)
                        bb.Size = UDim2.new(0, 100, 0, 25)
                        bb.StudsOffset = Vector3.new(0, 3.5, 0)
                        bb.AlwaysOnTop = true
                        bb.Name = "EnemySpeedGui"
                        local textLabel = Instance.new("TextLabel", bb)
                        textLabel.Size = UDim2.new(1, 0, 1, 0)
                        textLabel.BackgroundTransparency = 1
                        textLabel.Text = string.format("%.1f", speed)
                        textLabel.TextColor3 = Color3.fromRGB(230, 230, 230)
                        textLabel.Font = Enum.Font.GothamBold
                        textLabel.TextScaled = true
                        textLabel.TextStrokeTransparency = 0
                        textLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                        label = textLabel
                        enemySpeedLabels[player] = label
                    end
                elseif label and label.Parent and label.Parent.Parent ~= char then
                    local head = char:FindFirstChild("Head")
                    if head then label.Parent.Parent = head end
                end
                if label then label.Text = string.format("%.1f", speed) end
            else
                local label = enemySpeedLabels[player]
                if label and label.Parent and label.Parent.Parent then label.Parent.Parent = nil end
                enemySpeedLabels[player] = nil
            end
        end
    end
    for player, label in pairs(enemySpeedLabels) do
        if not player or not player.Character or not player.Character:FindFirstChild("HumanoidRootPart") then
            if label and label.Parent and label.Parent.Parent then label.Parent.Parent = nil end
            enemySpeedLabels[player] = nil
        end
    end
end

function startEnemySpeed()
    if _G.Luck.Connections.enemySpeed then return end
    _G.Luck.Connections.enemySpeed = RunService.Heartbeat:Connect(function()
        updateEnemySpeedLabels()
    end)
end

function stopEnemySpeed()
    if _G.Luck.Connections.enemySpeed then
        _G.Luck.Connections.enemySpeed:Disconnect()
        _G.Luck.Connections.enemySpeed = nil
    end
end

function refreshSpeedModeLabel()
    if modeValLbl then
        if laggerToggled then
            modeValLbl.Text = laggerLevel == 1 and "Normal Lagger" or "Carry Lagger"
        elseif speedMode then
            modeValLbl.Text = "Carry Mode"
        else
            modeValLbl.Text = "Normal"
        end
    end
end

function resetMovementState()
    refreshSpeedModeLabel()
    if mobSetCarry then mobSetCarry(speedMode) end
    if mobSetLagger1 then mobSetLagger1(laggerToggled and laggerLevel == 1) end
    if mobSetLagger2 then mobSetLagger2(laggerToggled and laggerLevel == 2) end
end

local function syncSpeedModeState()
    if laggerToggled then
        speedMode = false
        laggerLevel = (tonumber(laggerLevel) == 2) and 2 or 1
    end
    CarrySystem.speedToggled = speedMode == true
    CarrySystem:setLaggerMode(laggerToggled and laggerLevel or 0)
end

function toggleCarryMode()
    if laggerToggled then
        laggerToggled = false
        laggerLevel = 1
        speedMode = true
    else
        speedMode = not speedMode
        if speedMode then
            laggerToggled = false
            laggerLevel = 1
        end
    end
    syncSpeedModeState()
    resetMovementState()
end

function toggleLaggerCycle()
    if speedMode then
        speedMode = false
        if mobSetCarry then mobSetCarry(false) end
    end
    if not laggerToggled then
        laggerToggled = true
        laggerLevel = 1
    else
        laggerLevel = (laggerLevel == 1) and 2 or 1
    end
    syncSpeedModeState()
    resetMovementState()
end

-- Auto Carry de Bless: On Pick Up y Soft Steal, con estado propio de Luck.
do
    local RT = {
        active = false, previous = nil, conn = nil,
        spots = {}, nextScan = 0,
        armed = true, latched = false, held = false,
    }

    local function ignoredTool(name)
        local n = tostring(name or ""):lower()
        return n:find("bat") or n:find("slap") or n:find("medusa")
            or n:find("head") or n:find("stone")
    end

    function autoCarry.IsCarrying(char)
        if not char then return false end
        if LP:GetAttribute("Stealing") == true
            or LP:GetAttribute("AntiKick") == true
            or char:GetAttribute("Stealing") == true then
            return true
        end
        for _, child in ipairs(char:GetChildren()) do
            if child:IsA("Tool") and not ignoredTool(child.Name) then return true end
            if child:IsA("Model") then
                local n = child.Name:lower()
                if n:find("brainrot") or n:find("animal") or n:find("carry")
                    or n:find("grab") or n:find("steal") or n:find("hold") then
                    return true
                end
            end
        end
        return false
    end

    local function refreshSpeed()
        syncSpeedModeState()
        resetMovementState()
    end

    local function enableCarry()
        if RT.active then return end
        RT.previous = {
            speedMode = speedMode,
            laggerToggled = laggerToggled,
            laggerLevel = laggerLevel,
        }
        RT.active = true
        laggerToggled = false
        laggerLevel = 1
        speedMode = true
        refreshSpeed()
    end

    local function disableCarry()
        if not RT.active then return end
        local previous = RT.previous
        RT.active = false
        RT.previous = nil
        if previous then
            speedMode = previous.speedMode == true
            laggerToggled = previous.laggerToggled == true
            laggerLevel = previous.laggerLevel or 1
        else
            speedMode = false
        end
        refreshSpeed()
    end

    local function scanSpots()
        local spots = {}
        local plots = workspace:FindFirstChild("Plots")
        if plots then
            for _, plot in ipairs(plots:GetChildren()) do
                local sign = plot:FindFirstChild("PlotSign")
                local yourBase = sign and sign:FindFirstChild("YourBase")
                local mine = yourBase and yourBase:IsA("BillboardGui") and yourBase.Enabled == true
                if not mine then
                    local podiums = plot:FindFirstChild("AnimalPodiums")
                    if podiums then
                        for _, podium in ipairs(podiums:GetChildren()) do
                            local base = podium:FindFirstChild("Base")
                            local spawnPart = base and base:FindFirstChild("Spawn")
                            if spawnPart then table.insert(spots, spawnPart.Position) end
                        end
                    end
                end
            end
        end
        RT.spots = spots
    end

    local function inSoftRange(char)
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not root then return false end
        local now = tick()
        if now >= RT.nextScan then
            RT.nextScan = now + 0.5
            scanSpots()
        end
        local range = tonumber(autoCarry.range) or 15
        for _, spot in ipairs(RT.spots) do
            if (root.Position - spot).Magnitude <= range then return true end
        end
        return false
    end

    function autoCarry.Start()
        if RT.conn then
            RT.conn:Disconnect()
            RT.conn = nil
        end
        RT.conn = RunService.RenderStepped:Connect(function()
            if autoCarry.enabled ~= true then disableCarry(); return end
            if autoLeftEnabled or autoRightEnabled then
                disableCarry()
                speedMode = false
                laggerToggled = false
                laggerLevel = 1
                refreshSpeed()
                return
            end
            local char = LP.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if not char or not hum or hum.Health <= 0 then disableCarry(); return end
            if autoCarry.mode == "Soft Steal" then
                local inRange = inSoftRange(char)
                local carrying = autoCarry.IsCarrying(char)
                if not inRange then
                    RT.armed = true
                    RT.latched = false
                end
                if inRange and RT.armed and not RT.latched then
                    RT.latched = true
                    RT.held = false
                    enableCarry()
                end
                if RT.active then
                    if carrying then
                        RT.held = true
                    elseif RT.held then
                        RT.held = false
                        RT.armed = false
                        RT.latched = false
                        disableCarry()
                    elseif not inRange then
                        disableCarry()
                    end
                end
                return
            end
            if autoCarry.IsCarrying(char) then enableCarry() else disableCarry() end
        end)
        _G.Luck.Connections.autoCarry = RT.conn
        return true
    end

    function autoCarry.Stop()
        if RT.conn then RT.conn:Disconnect(); RT.conn = nil end
        _G.Luck.Connections.autoCarry = nil
        RT.armed, RT.latched, RT.held = true, false, false
        disableCarry()
    end

    function autoCarry.SetEnabled(enabled)
        autoCarry.enabled = enabled == true
        if autoCarry.enabled then autoCarry.Start() else autoCarry.Stop() end
    end

    function autoCarry.GetBaseMovement()
        if RT.active and RT.previous then return RT.previous end
        return {speedMode = speedMode, laggerToggled = laggerToggled, laggerLevel = laggerLevel}
    end

    function autoCarry.RefreshUI()
        if autoCarry.setVisual then autoCarry.setVisual(autoCarry.enabled) end
        if autoCarry.refreshModes then autoCarry.refreshModes() end
        if autoCarry.rangeBox then autoCarry.rangeBox.Text = tostring(autoCarry.range) end
    end

    _G.Luck.AutoCarry = autoCarry
end

function stopAutoLeft()
    if _G.Luck.Connections.autoLeft then
        _G.Luck.Connections.autoLeft:Disconnect()
        _G.Luck.Connections.autoLeft = nil
    end
    _G.Luck.Active.autoLeft = false
    alPhase = 1
    local char = LP.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        local root = char:FindFirstChild("HumanoidRootPart")
        if hum then hum:Move(Vector3.zero, false) end
        if root and _G.__K7_111VelocityIdle then _G.__K7_111VelocityIdle(root) end
    end
    if autoLeftSetVisual then autoLeftSetVisual(false) end
    if mobSetAutoLeft then mobSetAutoLeft(false) end
    _unsuppressBodyLock(true)
end

function startAutoLeft()
    if _G.Luck.Connections.autoLeft then return end
    if autoRightEnabled then
        autoRightEnabled = false
        stopAutoRight()
        if autoRightSetVisual then autoRightSetVisual(false) end
        if mobSetAutoRight then mobSetAutoRight(false) end
    end

    disableAllAimbots()
    _suppressBodyLock()
    _G.Luck.Active.autoLeft = true
    alPhase = 1

    _G.Luck.Connections.autoLeft = RunService.Heartbeat:Connect(function()
        if not autoLeftEnabled then return end
        local char = LP.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not root or not hum or hum.Health <= 0 then return end

        local spd = NS

        if alPhase == 1 then
            local tgt = Vector3.new(AP.L1.X, root.Position.Y, AP.L1.Z)
            if (tgt - root.Position).Magnitude < 1 then
                alPhase = 2
                local d = AP.L2 - root.Position
                local mv = Vector3.new(d.X, 0, d.Z).Unit
                hum:Move(mv, false)
                _G.__K7_111Velocity(root, mv, spd)
                return
            end

            local d = AP.L1 - root.Position
            local mv = Vector3.new(d.X, 0, d.Z).Unit
            hum:Move(mv, false)
            _G.__K7_111Velocity(root, mv, spd)

        elseif alPhase == 2 then
            local tgt = Vector3.new(AP.L2.X, root.Position.Y, AP.L2.Z)
            if (tgt - root.Position).Magnitude < 1 then
                hum:Move(Vector3.zero, false)
                root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
                if _G.__K7_111VelocityIdle then _G.__K7_111VelocityIdle(root) end

                autoLeftEnabled = false
                if _G.Luck.Connections.autoLeft then
                    _G.Luck.Connections.autoLeft:Disconnect()
                    _G.Luck.Connections.autoLeft = nil
                end
                _G.Luck.Active.autoLeft = false
                alPhase = 1
                if autoLeftSetVisual then autoLeftSetVisual(false) end
                if mobSetAutoLeft then mobSetAutoLeft(false) end
                _unsuppressBodyLock(true)

                local facePos = Vector3.new(AP.L_FACE.X, root.Position.Y, AP.L_FACE.Z)
                if (facePos - root.Position).Magnitude > 0.01 then
                    root.CFrame = CFrame.new(root.Position, facePos)
                end
                return
            end

            local d = AP.L2 - root.Position
            local mv = Vector3.new(d.X, 0, d.Z).Unit
            hum:Move(mv, false)
            _G.__K7_111Velocity(root, mv, spd)
        end
    end)

    if autoLeftSetVisual then autoLeftSetVisual(true) end
    if mobSetAutoLeft then mobSetAutoLeft(true) end
end

function stopAutoRight()
    if _G.Luck.Connections.autoRight then
        _G.Luck.Connections.autoRight:Disconnect()
        _G.Luck.Connections.autoRight = nil
    end
    _G.Luck.Active.autoRight = false
    arPhase = 1
    local char = LP.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        local root = char:FindFirstChild("HumanoidRootPart")
        if hum then hum:Move(Vector3.zero, false) end
        if root and _G.__K7_111VelocityIdle then _G.__K7_111VelocityIdle(root) end
    end
    if autoRightSetVisual then autoRightSetVisual(false) end
    if mobSetAutoRight then mobSetAutoRight(false) end
    _unsuppressBodyLock(true)
end

function startAutoRight()
    if _G.Luck.Connections.autoRight then return end
    if autoLeftEnabled then
        autoLeftEnabled = false
        stopAutoLeft()
        if autoLeftSetVisual then autoLeftSetVisual(false) end
        if mobSetAutoLeft then mobSetAutoLeft(false) end
    end

    disableAllAimbots()
    _suppressBodyLock()
    _G.Luck.Active.autoRight = true
    arPhase = 1

    _G.Luck.Connections.autoRight = RunService.Heartbeat:Connect(function()
        if not autoRightEnabled then return end
        local char = LP.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not root or not hum or hum.Health <= 0 then return end

        local spd = NS

        if arPhase == 1 then
            local tgt = Vector3.new(AP.R1.X, root.Position.Y, AP.R1.Z)
            if (tgt - root.Position).Magnitude < 1 then
                arPhase = 2
                local d = AP.R2 - root.Position
                local mv = Vector3.new(d.X, 0, d.Z).Unit
                hum:Move(mv, false)
                _G.__K7_111Velocity(root, mv, spd)
                return
            end

            local d = AP.R1 - root.Position
            local mv = Vector3.new(d.X, 0, d.Z).Unit
            hum:Move(mv, false)
            _G.__K7_111Velocity(root, mv, spd)

        elseif arPhase == 2 then
            local tgt = Vector3.new(AP.R2.X, root.Position.Y, AP.R2.Z)
            if (tgt - root.Position).Magnitude < 1 then
                hum:Move(Vector3.zero, false)
                root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
                if _G.__K7_111VelocityIdle then _G.__K7_111VelocityIdle(root) end

                autoRightEnabled = false
                if _G.Luck.Connections.autoRight then
                    _G.Luck.Connections.autoRight:Disconnect()
                    _G.Luck.Connections.autoRight = nil
                end
                _G.Luck.Active.autoRight = false
                arPhase = 1
                if autoRightSetVisual then autoRightSetVisual(false) end
                if mobSetAutoRight then mobSetAutoRight(false) end
                _unsuppressBodyLock(true)

                local facePos = Vector3.new(AP.R_FACE.X, root.Position.Y, AP.R_FACE.Z)
                if (facePos - root.Position).Magnitude > 0.01 then
                    root.CFrame = CFrame.new(root.Position, facePos)
                end
                return
            end

            local d = AP.R2 - root.Position
            local mv = Vector3.new(d.X, 0, d.Z).Unit
            hum:Move(mv, false)
            _G.__K7_111Velocity(root, mv, spd)
        end
    end)

    if autoRightSetVisual then autoRightSetVisual(true) end
    if mobSetAutoRight then mobSetAutoRight(true) end
end

function getClosestTargetForAimbot()
    local char = LP.Character
    if not char then return nil end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return nil end
    local closest, minDist = nil, math.huge
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP and plr.Character then
            local tRoot = plr.Character:FindFirstChild("HumanoidRootPart")
            local hum = plr.Character:FindFirstChildOfClass("Humanoid")
            if tRoot and hum and hum.Health > 0 then
                local dist = (tRoot.Position - root.Position).Magnitude
                if dist < minDist then
                    minDist = dist
                    closest = tRoot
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
    if _G.Luck.Connections.aimbot then
        _G.Luck.Connections.aimbot:Disconnect()
        _G.Luck.Connections.aimbot = nil
    end

    _G.Luck.Active.autoBat = false
    autoBatEnabled = false

    local char = LP.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if root then
        root.AssemblyLinearVelocity = root.AssemblyLinearVelocity * 0.3
        root.AssemblyAngularVelocity = Vector3.zero
        if _G.__K7_111VelocityIdle then _G.__K7_111VelocityIdle(root) end
    end
    if hum then
        hum.AutoRotate = true
        hum.PlatformStand = false
    end

    _prevAutoRotate = nil
    lastMoveDir = Vector3.zero
    _unsuppressBodyLock(true)

    if autoBatSetVisual then autoBatSetVisual(false) end
    if mobSetAutoBat then mobSetAutoBat(false) end
end

function startAimbotAdapt()
    if _G.Luck.Connections.aimbot then return end

    _suppressBodyLock()
    _G.Luck.Active.autoBat = true
    autoBatEnabled = true

    local oldTarget = nil
    local oldLastScan = 0

    _G.Luck.Connections.aimbot = RunService.Heartbeat:Connect(function()
        if not autoBatEnabled then return end

        local char = LP.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not char or not root or not hum or hum.Health <= 0 then return end

        if not char:FindFirstChildOfClass("Tool") then
            local bat = findBat()
            if bat then pcall(function() hum:EquipTool(bat) end) end
        end

        local now = tick()
        if now - oldLastScan > 0.1 or not oldTarget or not oldTarget.Parent then
            oldLastScan = now
            oldTarget = getClosestTargetForAimbot()
        else
            local th = oldTarget.Parent and oldTarget.Parent:FindFirstChildOfClass("Humanoid")
            if not th or th.Health <= 0 then oldTarget = nil end
        end

        local target = oldTarget
        if not target then
            hum.AutoRotate = true
            root.AssemblyAngularVelocity = Vector3.zero
            return
        end

        hum.AutoRotate = false

        local targetVel = target.AssemblyLinearVelocity
        local myPos = root.Position
        local targetPos = target.Position

        local predictPos = targetPos + targetVel * 0.14 + target.CFrame.LookVector * 0.3
        local direction = predictPos - myPos
        local flatDir = Vector3.new(direction.X, 0, direction.Z)

        if flatDir.Magnitude > 0.01 then
            flatDir = flatDir.Unit
        else
            flatDir = Vector3.new(0, 0, 1)
        end

        local chaseSpeed = BAT_AIMBOT_SPEED
        local desiredHeight = targetPos.Y + 3.7
        local yVel = (desiredHeight - myPos.Y) * 19.5 + targetVel.Y * 0.8

        if hum.FloorMaterial ~= Enum.Material.Air then
            yVel = math.max(yVel, 13)
        end
        yVel = math.clamp(yVel, -70, 110)

        local desiredVel = Vector3.new(flatDir.X * chaseSpeed, yVel, flatDir.Z * chaseSpeed)
        root.AssemblyLinearVelocity = root.AssemblyLinearVelocity:Lerp(desiredVel, 0.8)

        local predictTime = math.clamp(targetVel.Magnitude / 150, 0.05, 0.2)
        local predictedPos = targetPos + targetVel * predictTime
        if (predictedPos - myPos).Magnitude > 0.1 then
            local goalCF = CFrame.lookAt(myPos, predictedPos)
            local diffCF = root.CFrame:Inverse() * goalCF
            local rx, ry, rz = diffCF:ToEulerAnglesXYZ()
            rx = math.clamp(rx, -2.5, 2.5)
            ry = math.clamp(ry, -2.5, 2.5)
            rz = math.clamp(rz, -2.5, 2.5)
            root.AssemblyAngularVelocity =
                root.CFrame:VectorToWorldSpace(Vector3.new(rx * 42, ry * 42, rz * 42))
        end

        trySwing()
    end)

    if autoBatSetVisual then autoBatSetVisual(true) end
    if mobSetAutoBat then mobSetAutoBat(true) end
end

local batV2Engine = "Rival"
local batV2RunningEngine = nil
uiVisual.batV2BodySuppressed = false

pcall(function()
    if _G.__RivalHubStopBatV2 then
        _G.__RivalHubStopBatV2()
    end
end)

_G.__RivalHubStartBatV2 = nil
_G.__RivalHubStopBatV2 = nil
_G.__RivalHubIsBatV2 = nil
_G.__RivalHubSetBatV2Speed = nil

pcall(function()
    if type(loadstring) ~= "function" then return end
    local chunk = loadstring([====[
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LP = Players.LocalPlayer

local B2 = {
    FOLLOW_SPEED = 55,
    ACTIVATE_DISTANCE = 13,
    MIN_FOLLOW_DISTANCE = 1,
    PREDICTION_TIME = 0.22,
    PREDICT_AHEAD = 3,
    MAX_VELOCITY_CHANGE = 150,
    VELOCITY_SMOOTHING = 0.2,
    MAX_HORIZONTAL_VELOCITY = 80,
    SERVER_TICKRATE = 1/60,
    MIN_PING_COMPENSATION = 0.03,
    MAX_PING_COMPENSATION = 0.25,
    ACCELERATION_PREDICTION_WEIGHT = 0.3,
    DIRECTION_CHANGE_DETECTION_TIME = 0.12,
    QUICK_DIRECTION_CHANGE_MULTIPLIER = 1.5,
    GRAVITY = 196.2,
    AIR_CONTROL_FACTOR = 0.8,
    MIN_AIRBORNE_TIME = 0.08,
    SWING_COOLDOWN = 0.08,
}

local S = {
    enabled = false,
    conn = nil,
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
    lastActivationTime = 0,
    currentPing = 0.1,
    realPingMs = 0,
    previousAutoRotate = nil,
    swingLocked = false,
    nextSwingAt = 0,
}

local function avg(list)
    if #list == 0 then return Vector3.zero end
    local sum = Vector3.zero
    for _, v in ipairs(list) do sum = sum + v end
    return sum / #list
end

local function push(list, value, maxSize)
    table.insert(list, value)
    if #list > maxSize then table.remove(list, 1) end
end

local function reset()
    S.targetPlayer = nil
    S.lastTargetPos = nil
    S.targetVelocity = Vector3.zero
    S.smoothedVelocity = Vector3.zero
    S.velocityHistory = {}
    S.accelerationHistory = {}
    S.aerialVelocityHistory = {}
    S.verticalVelocityHistory = {}
    S.previousDirection = nil
    S.airborneTime = 0
end

local function findBatV2Tool()
    local char = LP.Character
    if not char then return nil end
    local equipped = char:FindFirstChildOfClass("Tool")
    if equipped then
        local name = equipped.Name:lower()
        if name:find("bat") or name:find("slap") then return equipped end
    end
    local backpack = LP:FindFirstChildOfClass("Backpack")
    if backpack then
        for _, tool in ipairs(backpack:GetChildren()) do
            if tool:IsA("Tool") then
                local name = tool.Name:lower()
                if name:find("bat") or name:find("slap") then return tool end
            end
        end
    end
    return nil
end

local function nearest(myRoot)
    local nearestPlayer, nearestDist = nil, math.huge
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LP and player.Character then
            local targetRoot = player.Character:FindFirstChild("HumanoidRootPart")
            local targetHum = player.Character:FindFirstChildOfClass("Humanoid")
            if targetRoot and targetHum and targetHum.Health > 0 then
                local dist = (targetRoot.Position - myRoot.Position).Magnitude
                if dist < nearestDist then
                    nearestDist = dist
                    nearestPlayer = player
                end
            end
        end
    end
    return nearestPlayer
end

local function face(myRoot, direction)
    if direction.Magnitude < 0.01 then return end
    local cross = myRoot.CFrame.LookVector:Cross(direction.Unit)
    local angle = math.asin(math.clamp(cross.Magnitude, -1, 1))
    myRoot.AssemblyAngularVelocity = cross.Magnitude > 0.01 and cross.Unit * angle * 80 or Vector3.zero
end

local function updatePingV2()
    local ok, ping = pcall(function()
        return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
    end)
    if ok and type(ping) == "number" then S.realPingMs = math.floor(ping) end
    S.currentPing = math.clamp(S.realPingMs / 1000, B2.MIN_PING_COMPENSATION, B2.MAX_PING_COMPENSATION)
end

local function swing()
    local now = tick()
    if S.swingLocked or now < S.nextSwingAt then return end
    S.swingLocked = true
    S.nextSwingAt = now + B2.SWING_COOLDOWN
    pcall(function()
        local char = LP.Character
        if not char then return end
        local bat = findBatV2Tool()
        if not bat then return end
        if bat.Parent ~= char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum:EquipTool(bat) end
        end
        bat:Activate()
        local remote = bat:FindFirstChildWhichIsA("RemoteEvent")
        if remote then remote:FireServer() end
    end)
    task.delay(B2.SWING_COOLDOWN, function() S.swingLocked = false end)
end

local function loop(dt)
    if not S.enabled then return end
    local char = LP.Character
    if not char then return end
    local myRoot = char:FindFirstChild("HumanoidRootPart")
    local myHum = char:FindFirstChildOfClass("Humanoid")
    if not myRoot or not myHum or myHum.Health <= 0 then return end

    myHum.AutoRotate = false
    if not char:FindFirstChildOfClass("Tool") then
        local bat = findBatV2Tool()
        if bat and bat.Parent ~= char then pcall(function() myHum:EquipTool(bat) end) end
    end

    local target = nearest(myRoot)
    if not target or not target.Character then reset(); return end
    local targetRoot = target.Character:FindFirstChild("HumanoidRootPart")
    local targetHum = target.Character:FindFirstChildOfClass("Humanoid")
    if not targetRoot or not targetHum or targetHum.Health <= 0 then reset(); return end
    S.targetPlayer = target
    updatePingV2()

    local targetPos = targetRoot.Position
    local dtc = math.max(dt, 1/240)
    if S.lastTargetPos then
        local instantVel = (targetPos - S.lastTargetPos) / dtc
        local accel = instantVel - S.targetVelocity
        if accel.Magnitude > B2.MAX_VELOCITY_CHANGE then
            instantVel = S.targetVelocity + accel.Unit * B2.MAX_VELOCITY_CHANGE
        end
        local horizontalVel = Vector3.new(instantVel.X, 0, instantVel.Z)
        if horizontalVel.Magnitude > B2.MAX_HORIZONTAL_VELOCITY then
            horizontalVel = horizontalVel.Unit * B2.MAX_HORIZONTAL_VELOCITY
            instantVel = Vector3.new(horizontalVel.X, instantVel.Y, horizontalVel.Z)
        end
        push(S.accelerationHistory, (instantVel - S.targetVelocity) / dtc, 4)
        push(S.velocityHistory, instantVel, 8)
        push(S.verticalVelocityHistory, instantVel.Y, 5)
        S.targetVelocity = instantVel
        S.smoothedVelocity = S.smoothedVelocity:Lerp(instantVel, B2.VELOCITY_SMOOTHING)
    end
    S.lastTargetPos = targetPos

    local airborne = targetHum.FloorMaterial == Enum.Material.Air
    S.airborneTime = airborne and (S.airborneTime + dtc) or 0
    if airborne and S.airborneTime >= B2.MIN_AIRBORNE_TIME then
        push(S.aerialVelocityHistory, S.targetVelocity, 6)
    elseif not airborne then
        S.aerialVelocityHistory = {}
    end

    local smoothedVel = S.smoothedVelocity
    if airborne and #S.aerialVelocityHistory > 0 then
        local aerial = avg(S.aerialVelocityHistory)
        smoothedVel = Vector3.new(aerial.X, S.targetVelocity.Y, aerial.Z) * B2.AIR_CONTROL_FACTOR
    end

    local quickTurn = false
    local horizontalTargetVel = Vector3.new(S.targetVelocity.X, 0, S.targetVelocity.Z)
    if horizontalTargetVel.Magnitude > 5 then
        local newDir = horizontalTargetVel.Unit
        if S.previousDirection and S.previousDirection:Dot(newDir) < 0.5 then
            quickTurn = (tick() - S.lastDirectionChangeTime) < B2.DIRECTION_CHANGE_DETECTION_TIME
            S.lastDirectionChangeTime = tick()
        end
        S.previousDirection = newDir
    end

    local serverDelay = S.currentPing + B2.SERVER_TICKRATE
    local adjustedDelay = quickTurn and (serverDelay * B2.QUICK_DIRECTION_CHANGE_MULTIPLIER) or serverDelay
    local avgAccel = avg(S.accelerationHistory)
    local predictedPos = targetPos + smoothedVel * adjustedDelay
        + avgAccel * B2.ACCELERATION_PREDICTION_WEIGHT * (adjustedDelay * adjustedDelay * 0.5)
    local predictionTime = B2.PREDICTION_TIME * 1.1
    if airborne then
        predictedPos = predictedPos + smoothedVel * predictionTime
            + Vector3.new(0, -0.5 * B2.GRAVITY * predictionTime * predictionTime, 0)
    else
        predictedPos = predictedPos + smoothedVel * predictionTime
    end
    local horizSmoothed = Vector3.new(smoothedVel.X, 0, smoothedVel.Z)
    if horizSmoothed.Magnitude > 1 then predictedPos = predictedPos + horizSmoothed.Unit * B2.PREDICT_AHEAD end

    local direction = predictedPos - myRoot.Position
    face(myRoot, direction)
    if (targetPos - myRoot.Position).Magnitude <= B2.ACTIVATE_DISTANCE and tick() - S.lastActivationTime >= 0.3 then
        swing()
        S.lastActivationTime = tick()
    end
    if direction.Magnitude > B2.MIN_FOLLOW_DISTANCE then
        myRoot.AssemblyLinearVelocity = direction.Unit * B2.FOLLOW_SPEED
    else
        local currentVel = myRoot.AssemblyLinearVelocity
        myRoot.AssemblyLinearVelocity = Vector3.new(0, currentVel.Y * 0.5, 0)
    end
end

local function startNewBatV2()
    if S.enabled then return end
    S.enabled = true
    local char = LP.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            S.previousAutoRotate = hum.AutoRotate
            hum.AutoRotate = false
        end
    end
    reset()
    S.lastActivationTime = 0
    S.conn = RunService.RenderStepped:Connect(function(dt)
        pcall(loop, dt)
    end)
end

local function stopNewBatV2()
    if not S.enabled then return end
    S.enabled = false
    if S.conn then S.conn:Disconnect(); S.conn = nil end
    local char = LP.Character
    if char then
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if root then
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
        end
        if hum then hum.AutoRotate = S.previousAutoRotate == nil and true or S.previousAutoRotate end
    end
    S.previousAutoRotate = nil
    S.swingLocked = false
    reset()
end

_G.__RivalHubStartBatV2 = startNewBatV2
_G.__RivalHubStopBatV2 = stopNewBatV2
_G.__RivalHubIsBatV2 = function() return S.enabled == true end
_G.__RivalHubSetBatV2Speed = function(v)
    B2.FOLLOW_SPEED = math.clamp(tonumber(v) or 55, 0.01, 500)
end
]====])
    if chunk then chunk() end
end)

do if type(_G.__LuckBlessBatCleanup)=="function"then pcall(_G.__LuckBlessBatCleanup)elseif type(_G.__LuckBlessStopBatV2)=="function"then pcall(_G.__LuckBlessStopBatV2)end local Players=game:GetService("Players")local RunService=game:GetService("RunService")local LP=Players.LocalPlayer local alive=true local CONFIG={FOLLOW_SPEED=55,ACTIVATE_DISTANCE=13,MIN_FOLLOW_DISTANCE=1,PREDICTION_TIME=0.22,PREDICT_AHEAD=3,MAX_VELOCITY_CHANGE=150,VELOCITY_SMOOTHING=0.2,MAX_HORIZONTAL_VELOCITY=80,SERVER_TICKRATE=1/60,MIN_PING_COMPENSATION=0.03,MAX_PING_COMPENSATION=0.25,ACCELERATION_PREDICTION_WEIGHT=0.3,DIRECTION_CHANGE_DETECTION_TIME=0.12,QUICK_DIRECTION_CHANGE_MULTIPLIER=1.5,GRAVITY=196.2,AIR_CONTROL_FACTOR=0.8,AERIAL_VELOCITY_DECAY=0.95,MIN_AIRBORNE_TIME=0.08,FALLING_SPEED_THRESHOLD=-15,SWING_COOLDOWN=0.08,}local STATE={enabled=false,generation=0,humanoid=nil,conn=nil,targetPlayer=nil,lastTargetPos=nil,targetVelocity=Vector3.zero,smoothedVelocity=Vector3.zero,velocityHistory={},accelerationHistory={},aerialVelocityHistory={},verticalVelocityHistory={},previousDirection=nil,lastDirectionChangeTime=0,airborneTime=0,lastYVelocity=0,lastJumpTime=0,lastActivationTime=0,currentPing=0.1,realPingMs=0,previousAutoRotate=nil,swingLocked=false,nextSwingAt=0,}local function getAverage(list)if#list==0 then return Vector3.zero end local sum=Vector3.zero for _,v in ipairs(list)do sum=sum+v end return sum/#list end local function addToHistory(list,value,maxSize)table.insert(list,value)if#list>maxSize then table.remove(list,1)end end local function resetState()STATE.targetPlayer=nil STATE.lastTargetPos=nil STATE.targetVelocity=Vector3.zero STATE.smoothedVelocity=Vector3.zero STATE.velocityHistory={}STATE.accelerationHistory={}STATE.aerialVelocityHistory={}STATE.verticalVelocityHistory={}STATE.previousDirection=nil STATE.airborneTime=0 STATE.lastYVelocity=0 end local function findBat()local char=LP.Character if not char then return nil end local equipped=char:FindFirstChildOfClass("Tool")if equipped then local name=equipped.Name:lower()if name:find("bat")or name:find("slap")then return equipped end end local backpack=LP:FindFirstChildOfClass("Backpack")if backpack then for _,tool in ipairs(backpack:GetChildren())do if tool:IsA("Tool")then local name=tool.Name:lower()if name:find("bat")or name:find("slap")then return tool end end end end return nil end local function findNearestEnemy(myRoot)local nearest,nearestDist=nil,math.huge for _,player in ipairs(Players:GetPlayers())do if player~=LP and player.Character then local targetRoot=player.Character:FindFirstChild("HumanoidRootPart")local targetHum=player.Character:FindFirstChildOfClass("Humanoid")if targetRoot and targetHum and targetHum.Health>0 then local dist=(targetRoot.Position-myRoot.Position).Magnitude if dist<nearestDist then nearestDist=dist nearest=player end end end end return nearest,nearestDist end local function faceTarget(myRoot,direction)if direction.Magnitude<0.01 then return end local cross=myRoot.CFrame.LookVector:Cross(direction.Unit)local angle=math.asin(math.clamp(cross.Magnitude,-1,1))myRoot.AssemblyAngularVelocity=cross.Magnitude>0.01 and cross.Unit*angle*80 or Vector3.zero end local function updatePing()local ok,ping=pcall(function()return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()end)if ok and type(ping)=="number"then STATE.realPingMs=math.floor(ping)end STATE.currentPing=math.clamp(STATE.realPingMs/1000,CONFIG.MIN_PING_COMPENSATION,CONFIG.MAX_PING_COMPENSATION)end local function swingBat()local now=tick()if STATE.swingLocked or now<STATE.nextSwingAt then return end STATE.swingLocked=true local generation=STATE.generation STATE.nextSwingAt=now+CONFIG.SWING_COOLDOWN pcall(function()local char=LP.Character if not char then return end local bat=findBat()if not bat then return end if bat.Parent~=char then local hum=char:FindFirstChildOfClass("Humanoid")if hum then hum:EquipTool(bat)end end bat:Activate()local remote=bat:FindFirstChildWhichIsA("RemoteEvent")if remote then remote:FireServer()end end)task.delay(CONFIG.SWING_COOLDOWN,function()if STATE.generation==generation then STATE.swingLocked=false end end)end local function restoreHumanoid()if STATE.humanoid and STATE.previousAutoRotate~=nil then pcall(function()STATE.humanoid.AutoRotate=STATE.previousAutoRotate end)end STATE.humanoid=nil STATE.previousAutoRotate=nil end local function trackHumanoid(humanoid)if STATE.humanoid~=humanoid then restoreHumanoid()STATE.humanoid=humanoid STATE.previousAutoRotate=humanoid.AutoRotate resetState()end humanoid.AutoRotate=false end local function aimbotLoop(dt)if not STATE.enabled then return end local char=LP.Character if not char then return end local myRoot=char:FindFirstChild("HumanoidRootPart")local myHum=char:FindFirstChildOfClass("Humanoid")if not myRoot or not myHum or myHum.Health<=0 then return end trackHumanoid(myHum)local equippedTool=char:FindFirstChildOfClass("Tool")if not equippedTool then local bat=findBat()if bat and bat.Parent~=char then pcall(function()myHum:EquipTool(bat)end)end end local target,dist=findNearestEnemy(myRoot)if not target or not target.Character then resetState()return end local targetRoot=target.Character:FindFirstChild("HumanoidRootPart")local targetHum=target.Character:FindFirstChildOfClass("Humanoid")if not targetRoot or not targetHum or targetHum.Health<=0 then resetState()return end if STATE.targetPlayer~=target then resetState()end STATE.targetPlayer=target updatePing()local targetPos=targetRoot.Position local dt_clamped=math.max(dt,1/240)if STATE.lastTargetPos then local instantVel=(targetPos-STATE.lastTargetPos)/dt_clamped local accel=instantVel-STATE.targetVelocity if accel.Magnitude>CONFIG.MAX_VELOCITY_CHANGE then instantVel=STATE.targetVelocity+accel.Unit*CONFIG.MAX_VELOCITY_CHANGE end local horizontalVel=Vector3.new(instantVel.X,0,instantVel.Z)if horizontalVel.Magnitude>CONFIG.MAX_HORIZONTAL_VELOCITY then horizontalVel=horizontalVel.Unit*CONFIG.MAX_HORIZONTAL_VELOCITY instantVel=Vector3.new(horizontalVel.X,instantVel.Y,horizontalVel.Z)end addToHistory(STATE.accelerationHistory,(instantVel-STATE.targetVelocity)/dt_clamped,4)addToHistory(STATE.velocityHistory,instantVel,8)addToHistory(STATE.verticalVelocityHistory,instantVel.Y,5)STATE.targetVelocity=instantVel STATE.smoothedVelocity=STATE.smoothedVelocity:Lerp(instantVel,CONFIG.VELOCITY_SMOOTHING)end STATE.lastTargetPos=targetPos local isAirborne=targetHum.FloorMaterial==Enum.Material.Air STATE.airborneTime=isAirborne and(STATE.airborneTime+dt_clamped)or 0 if isAirborne and STATE.airborneTime>=CONFIG.MIN_AIRBORNE_TIME then addToHistory(STATE.aerialVelocityHistory,STATE.targetVelocity,6)elseif not isAirborne then STATE.aerialVelocityHistory={}end local smoothedVel=STATE.smoothedVelocity if isAirborne and#STATE.aerialVelocityHistory>0 then local avgAerial=getAverage(STATE.aerialVelocityHistory)smoothedVel=Vector3.new(avgAerial.X,STATE.targetVelocity.Y,avgAerial.Z)*CONFIG.AIR_CONTROL_FACTOR end local isQuickTurn=false local horizontalTargetVel=Vector3.new(STATE.targetVelocity.X,0,STATE.targetVelocity.Z)if horizontalTargetVel.Magnitude>5 then local newDir=horizontalTargetVel.Unit if STATE.previousDirection and STATE.previousDirection:Dot(newDir)<0.5 then isQuickTurn=(tick()-STATE.lastDirectionChangeTime)<CONFIG.DIRECTION_CHANGE_DETECTION_TIME STATE.lastDirectionChangeTime=tick()end STATE.previousDirection=newDir end local serverDelay=STATE.currentPing+CONFIG.SERVER_TICKRATE local adjustedDelay=isQuickTurn and(serverDelay*CONFIG.QUICK_DIRECTION_CHANGE_MULTIPLIER)or serverDelay local avgAccel=getAverage(STATE.accelerationHistory)local accelContribution=avgAccel*CONFIG.ACCELERATION_PREDICTION_WEIGHT*(adjustedDelay*adjustedDelay*0.5)local predictedPos=targetPos+smoothedVel*adjustedDelay+accelContribution local predictionTime=CONFIG.PREDICTION_TIME*1.1 if isAirborne then predictedPos=predictedPos+smoothedVel*predictionTime+Vector3.new(0,-0.5*CONFIG.GRAVITY*predictionTime*predictionTime,0)else predictedPos=predictedPos+smoothedVel*predictionTime end local horizSmoothed=Vector3.new(smoothedVel.X,0,smoothedVel.Z)if horizSmoothed.Magnitude>1 then predictedPos=predictedPos+horizSmoothed.Unit*CONFIG.PREDICT_AHEAD end local direction=predictedPos-myRoot.Position faceTarget(myRoot,direction)if(targetPos-myRoot.Position).Magnitude<=CONFIG.ACTIVATE_DISTANCE then if tick()-STATE.lastActivationTime>=0.3 then swingBat()STATE.lastActivationTime=tick()end end if direction.Magnitude>CONFIG.MIN_FOLLOW_DISTANCE then local speed=tonumber(BAT_V2_SPEED)or CONFIG.FOLLOW_SPEED myRoot.AssemblyLinearVelocity=direction.Unit*speed else local currentVel=myRoot.AssemblyLinearVelocity myRoot.AssemblyLinearVelocity=Vector3.new(0,currentVel.Y*0.5,0)end end local function startAimbot()if not alive or STATE.enabled then return STATE.enabled end STATE.enabled=true STATE.generation=STATE.generation+1 STATE.swingLocked=false STATE.nextSwingAt=0 STATE.lastActivationTime=0 resetState()local char=LP.Character local hum=char and char:FindFirstChildOfClass("Humanoid")if hum then trackHumanoid(hum)end STATE.conn=RunService.RenderStepped:Connect(function(dt)if alive then pcall(aimbotLoop,dt)end end)return true end local function stopAimbot()local wasEnabled=STATE.enabled STATE.enabled=false STATE.generation=STATE.generation+1 if STATE.conn then STATE.conn:Disconnect()STATE.conn=nil end if wasEnabled then local char=LP.Character local root=char and char:FindFirstChild("HumanoidRootPart")if root then pcall(function()root.AssemblyLinearVelocity=Vector3.zero root.AssemblyAngularVelocity=Vector3.zero end)end end restoreHumanoid()resetState()STATE.swingLocked=false STATE.nextSwingAt=0 return false end STATE.respawnConn=LP.CharacterAdded:Connect(function()if not alive then return end restoreHumanoid()resetState()STATE.generation=STATE.generation+1 STATE.swingLocked=false STATE.nextSwingAt=0 STATE.lastActivationTime=0 end)_G.__LuckBlessBatV2State=STATE _G.__LuckBlessStartBatV2=startAimbot _G.__LuckBlessStopBatV2=stopAimbot _G.__LuckBlessIsBatV2=function()return alive and STATE.enabled==true end _G.__LuckBlessBatCleanup=function()if not alive then return end stopAimbot()alive=false if STATE.respawnConn then STATE.respawnConn:Disconnect()STATE.respawnConn=nil end end end


uiVisual.batV2Engines = {
    Rival = {
        start = _G.__RivalHubStartBatV2,
        stop = _G.__RivalHubStopBatV2,
        isEnabled = _G.__RivalHubIsBatV2,
        setSpeed = _G.__RivalHubSetBatV2Speed,
    },
    Bless = {
        start = _G.__LuckBlessStartBatV2,
        stop = _G.__LuckBlessStopBatV2,
        isEnabled = _G.__LuckBlessIsBatV2,
    },
}

function uiVisual.refreshBatV2Engine()
    if batV2EngineBtnRef then
        batV2EngineBtnRef.Text = batV2Engine == "Bless" and "Version 2" or "Version 1"
    end
end

function uiVisual.syncBatV2Speed()
    local api = uiVisual.batV2Engines[batV2Engine]
    if api and type(api.setSpeed) == "function" then
        pcall(api.setSpeed, BAT_V2_SPEED)
    end
end

function stopBatV2()
    for _, name in ipairs({"Rival", "Bless"}) do
        local api = uiVisual.batV2Engines[name]
        if api and type(api.stop) == "function" then pcall(api.stop) end
    end
    batV2RunningEngine = nil
    batV2Enabled = false
    _G.Luck.Active.autoBat = false
    if uiVisual.batV2BodySuppressed then
        uiVisual.batV2BodySuppressed = false
        _unsuppressBodyLock(true)
    end

    if mobSetBatV2 then mobSetBatV2(false) end
    if batV2SetVisual then batV2SetVisual(false) end
end

function startBatV2()
    local api = uiVisual.batV2Engines[batV2Engine]
    if batV2Enabled and batV2RunningEngine == batV2Engine
        and api and type(api.isEnabled) == "function" and api.isEnabled() then
        return true
    end

    if batV2Enabled or batV2RunningEngine then
        stopBatV2()
    end

    if autoBatEnabled or _G.Luck.Connections.aimbot then
        disableAutoBat()
    end
    if mobSetAutoBat then mobSetAutoBat(false) end
    if autoBatSetVisual then autoBatSetVisual(false) end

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

    if not api or type(api.start) ~= "function" then
        stopBatV2()
        return false
    end

    uiVisual.syncBatV2Speed()

    _suppressBodyLock()
    uiVisual.batV2BodySuppressed = true
    batV2Enabled = true
    autoBatEnabled = false
    batV2RunningEngine = batV2Engine
    _G.Luck.Active.autoBat = true

    local ok, result = pcall(api.start)
    if ok and result ~= false and type(api.isEnabled) == "function" then
        local checked, enabled = pcall(api.isEnabled)
        ok = checked and enabled == true
    end
    if not ok or result == false then
        stopBatV2()
        return false
    end

    if mobSetBatV2 then mobSetBatV2(true) end
    if batV2SetVisual then batV2SetVisual(true) end
    return true
end

function uiVisual.setBatV2Engine(engine)
    local selected = engine == "Bless" and "Bless" or "Rival"
    if selected == batV2Engine then
        uiVisual.refreshBatV2Engine()
        return true
    end
    local wasEnabled = batV2Enabled
    if wasEnabled or batV2RunningEngine then stopBatV2() end
    batV2Engine = selected
    uiVisual.refreshBatV2Engine()
    if wasEnabled then return startBatV2() end
    return true
end

function disableAutoBat()
    stopAimbotAdapt()
    autoBatEnabled = false
    _G.Luck.Active.autoBat = false
end

function enableAutoBat()
    if batV2Enabled then stopBatV2() end
    if mobSetBatV2 then mobSetBatV2(false) end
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
    startAimbotAdapt()
end

function findBat()
    local char = LP.Character
    if not char then return nil end
    for _, tool in ipairs(char:GetChildren()) do
        if tool:IsA("Tool") and (tool.Name:lower():find("bat") or tool.Name:lower():find("slap")) then return tool end
    end
    local bp = LP:FindFirstChildOfClass("Backpack")
    if bp then
        for _, tool in ipairs(bp:GetChildren()) do
            if tool:IsA("Tool") and (tool.Name:lower():find("bat") or tool.Name:lower():find("slap")) then return tool end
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

local batCounterDebounce = false
local _bodyLockCounterActive = false

local function _faceAttackerFor1s()
    if _bodyLockCounterActive then return end
    _bodyLockCounterActive = true
    local c = LP.Character
    if not c then _bodyLockCounterActive = false; return end
    local root = c:FindFirstChild("HumanoidRootPart")
    if not root then _bodyLockCounterActive = false; return end
    local hum2 = c:FindFirstChildOfClass("Humanoid")
    if not hum2 then _bodyLockCounterActive = false; return end

    local target = getClosestTarget()
    if not target then _bodyLockCounterActive = false; return end

    hum2.AutoRotate = false

    local deadline = tick() + 1
    local fconn
    fconn = RunService.RenderStepped:Connect(function()
        if tick() >= deadline then
            fconn:Disconnect()
            local c2 = LP.Character
            local hum3 = c2 and c2:FindFirstChildOfClass("Humanoid")
            local root2 = c2 and c2:FindFirstChild("HumanoidRootPart")
            if hum3 then hum3.AutoRotate = true end
            if root2 then root2.AssemblyAngularVelocity = Vector3.zero end
            _bodyLockCounterActive = false
            return
        end

        local c2 = LP.Character
        if not c2 then return end
        local root2 = c2:FindFirstChild("HumanoidRootPart")
        if not root2 then return end

        local myPos = root2.Position
        local tgtPos = target.Position + target.AssemblyLinearVelocity * 0.1
        local toTarget = tgtPos - myPos
        if toTarget.Magnitude > 0.1 then
            local goalCF = CFrame.lookAt(myPos, tgtPos)
            local diffCF = root2.CFrame:Inverse() * goalCF
            local _, ry, _ = diffCF:ToEulerAnglesXYZ()
            ry = math.clamp(ry, -2.5, 2.5)
            root2.AssemblyAngularVelocity = root2.CFrame:VectorToWorldSpace(Vector3.new(0, ry * 42, 0))
        end
    end)
end

local function findBatForCounter()
    local c = LP.Character
    if not c then return nil end
    local bp = LP:FindFirstChildOfClass("Backpack")
    for _, name in ipairs(BAT_COUNTER_SLAP_LIST) do
        local t = c:FindFirstChild(name) or (bp and bp:FindFirstChild(name))
        if t then return t end
    end
    for _, ch in ipairs(c:GetChildren()) do
        if ch:IsA("Tool") and ch.Name:lower():find("bat") then return ch end
    end
    if bp then
        for _, ch in ipairs(bp:GetChildren()) do
            if ch:IsA("Tool") and ch.Name:lower():find("bat") then return ch end
        end
    end
    return nil
end

local function swingBatInstant(bat, char)
    local hum2 = char:FindFirstChildOfClass("Humanoid")
    if bat.Parent ~= char and hum2 then
        pcall(function() hum2:EquipTool(bat) end)
    end
    local remote = bat:FindFirstChildOfClass("RemoteEvent") or bat:FindFirstChildOfClass("RemoteFunction")
    if remote and remote:IsA("RemoteEvent") then
        pcall(function() remote:FireServer() end)
        pcall(function() remote:FireServer() end)
        pcall(function() remote:FireServer() end)
    else
        pcall(function() bat:Activate() end)
        pcall(function() bat:Activate() end)
        pcall(function() bat:Activate() end)
    end
end

function startBatCounter()
    if _G.Luck.Connections.batCounter then return end
    if not batCounterEnabled then return end

    local char = LP.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end

    _G.Luck.Connections.batCounter = hum.StateChanged:Connect(function(oldState, newState)
        if batCounterDebounce then return end
        if not batCounterEnabled then return end

        local isRagdolled = newState == Enum.HumanoidStateType.Physics or
                            newState == Enum.HumanoidStateType.Ragdoll or
                            newState == Enum.HumanoidStateType.FallingDown
        if isRagdolled then
            batCounterDebounce = true
            task.spawn(function()
                local bat = findBatForCounter()
                if bat then
                    local c = LP.Character
                    if c then
                        swingBatInstant(bat, c)
                        _faceAttackerFor1s()
                    end
                end
                task.wait(0.15)
                batCounterDebounce = false
            end)
        end
    end)
    _G.Luck.Active.batCounter = true
    if setBatCounterVisual then setBatCounterVisual(true) end
end

function stopBatCounter()
    if _G.Luck.Connections.batCounter then
        _G.Luck.Connections.batCounter:Disconnect()
        _G.Luck.Connections.batCounter = nil
    end
    batCounterDebounce = false
    _G.Luck.Active.batCounter = false
    if setBatCounterVisual then setBatCounterVisual(false) end
end

function setBatCounterState(state)
    batCounterEnabled = state == true
    if batCounterEnabled then
        startBatCounter()
    else
        stopBatCounter()
    end
end

function toggleBatCounter(state)
    setBatCounterState(state)
end

if batCounterEnabled then
    task.spawn(function()
        task.wait(0.5)
        startBatCounter()
    end)
end

LP.CharacterAdded:Connect(function(newChar)
    if batCounterEnabled then
        if _G.Luck.Connections.batCounter then
            _G.Luck.Connections.batCounter:Disconnect()
            _G.Luck.Connections.batCounter = nil
        end
        batCounterDebounce = false
        local hum = newChar:WaitForChild("Humanoid", 5)
        if hum then
            startBatCounter()
        end
    end
end)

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
    if tick() - medusaLastUsed < MEDUSA_COOLDOWN then return end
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
    medusaLastUsed = tick()
    medusaDebounce = false
end

function onAnchorChanged(part)
    return part:GetPropertyChangedSignal("Anchored"):Connect(function()
        if medusaCounterEnabled and part.Anchored and part.Transparency == 1 then useMedusaCounter() end
    end)
end

function setupMedusa(char)
    for _, c in pairs(_G.Luck.Connections.medusa) do pcall(function() c:Disconnect() end) end
    _G.Luck.Connections.medusa = {}
    if not char or not medusaCounterEnabled then return end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            table.insert(_G.Luck.Connections.medusa, onAnchorChanged(part))
        end
    end
    table.insert(_G.Luck.Connections.medusa, char.DescendantAdded:Connect(function(part)
        if part:IsA("BasePart") then
            table.insert(_G.Luck.Connections.medusa, onAnchorChanged(part))
        end
    end))
end

function stopMedusaCounter()
    for _, c in pairs(_G.Luck.Connections.medusa) do pcall(function() c:Disconnect() end) end
    _G.Luck.Connections.medusa = {}
    _G.Luck.Active.medusa = false
end

function setMedusaCounterState(state)
    medusaCounterEnabled = state
    if state then
        _G.Luck.Active.medusa = true
        if LP.Character then setupMedusa(LP.Character) else stopMedusaCounter() end
        if setMedusaVisual then setMedusaVisual(true) end
    else
        stopMedusaCounter()
        if setMedusaVisual then setMedusaVisual(false) end
    end
end

local DROP_ASCEND_DURATION = 0.22
local DROP_ASCEND_SPEED = 160
local _dropConn = nil

function stopDropBrainrot()
    dropActive = false
    if _dropConn then
        _dropConn:Disconnect()
        _dropConn = nil
    end
    if _G.Luck.Connections.dropBrainrot then
        _G.Luck.Connections.dropBrainrot:Disconnect()
        _G.Luck.Connections.dropBrainrot = nil
    end
    for _, t in ipairs(dropConnections) do
        if type(t) == "thread" then pcall(task.cancel, t)
        elseif type(t) == "RBXScriptConnection" then pcall(t.Disconnect, t) end
    end
    dropConnections = {}
    local c = LP.Character
    if c then
        local root = c:FindFirstChild("HumanoidRootPart")
        if root then root.AssemblyLinearVelocity = Vector3.zero end
    end
    if dropBrainrotSetVisual then dropBrainrotSetVisual(false) end
    if mobSetDropBR then mobSetDropBR(false) end
end

function runDropBrainrot()
    if dropActive then return end
    if _G.AceStopAutoTPForAction then pcall(_G.AceStopAutoTPForAction) end

    local char = LP.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not root or not hum then return end

    if dropMode == 1 then
        local speedH = 0
        if root then
            local vel = root.AssemblyLinearVelocity
            speedH = Vector3.new(vel.X, 0, vel.Z).Magnitude
        end
        local cooldown = (speedH > 5) and 0.6 or 0.25
        if tick() - lastDropTime < cooldown then return end
        lastDropTime = tick()

        dropActive = true
        if dropBrainrotSetVisual then dropBrainrotSetVisual(true) end
        if mobSetDropBR then mobSetDropBR(true) end

        local wasAutoBat = autoBatEnabled or batV2Enabled
        local wasBatV2 = batV2Enabled
        if wasAutoBat then
            if wasBatV2 then stopBatV2() else disableAutoBat() end
            if autoBatSetVisual then autoBatSetVisual(false) end
            if mobSetAutoBat then mobSetAutoBat(false) end
            if mobSetBatV2 then mobSetBatV2(false) end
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
                    r.AssemblyLinearVelocity = Vector3.zero
                    r.AssemblyAngularVelocity = Vector3.zero
                    if r.Position.Y < -100 then
                        r.CFrame = CFrame.new(r.Position.X, 5, r.Position.Z)
                    end
                    local rp = RaycastParams.new()
                    rp.FilterDescendantsInstances = {c}
                    rp.FilterType = Enum.RaycastFilterType.Exclude
                    local rr = workspace:Raycast(r.Position, Vector3.new(0, -2000, 0), rp)
                    if rr then
                        local off = (h and h.HipHeight or 2) + (r.Size.Y / 2)
                        r.CFrame = CFrame.new(r.Position.X, rr.Position.Y + off, r.Position.Z)
                    end
                    if h and h.Health > 0 then h:ChangeState(Enum.HumanoidStateType.Running) end
                end
            end
            if wasAutoBat then
                if wasBatV2 then
                    startBatV2()
                    if mobSetBatV2 then mobSetBatV2(true) end
                else
                    enableAutoBat()
                    if autoBatSetVisual then autoBatSetVisual(true) end
                    if mobSetAutoBat then mobSetAutoBat(true) end
                end
            end
            if dropBrainrotSetVisual then dropBrainrotSetVisual(false) end
            if mobSetDropBR then mobSetDropBR(false) end
        end

        local flingThread = nil
        flingThread = task.spawn(function()
            local startTime = tick()
            while dropActive and (tick() - startTime) < 0.25 do
                RunService.Heartbeat:Wait()
                local c = LP.Character
                local r = c and c:FindFirstChild("HumanoidRootPart")
                if not r then break end
                local vel = r.AssemblyLinearVelocity
                vel = Vector3.new(0, vel.Y, 0)
                r.AssemblyLinearVelocity = vel * 10000 + Vector3.new(0, 10000, 0)
                RunService.RenderStepped:Wait()
                if r and r.Parent then r.AssemblyLinearVelocity = vel end
                RunService.Stepped:Wait()
                if r and r.Parent then r.AssemblyLinearVelocity = vel + Vector3.new(0, 0.1, 0) end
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

    dropActive = true
    if dropBrainrotSetVisual then dropBrainrotSetVisual(true) end
    if mobSetDropBR then mobSetDropBR(true) end

    local t0 = tick()
    if _dropConn then _dropConn:Disconnect() end
    _G.Luck.Connections.dropBrainrot = RunService.Heartbeat:Connect(function()
        local c = LP.Character
        local r = c and c:FindFirstChild("HumanoidRootPart")
        if not r then
            stopDropBrainrot()
            return
        end
        if not dropActive then
            stopDropBrainrot()
            return
        end
        if tick() - t0 >= DROP_ASCEND_DURATION then
            stopDropBrainrot()
            pcall(function()
                local rp = RaycastParams.new()
                rp.FilterDescendantsInstances = {c}
                rp.FilterType = Enum.RaycastFilterType.Exclude
                local rr = workspace:Raycast(r.Position, Vector3.new(0, -3000, 0), rp)
                if rr then
                    local hum2 = c:FindFirstChildOfClass("Humanoid")
                    local off = ((hum2 and hum2.HipHeight) or 2) + (r.Size.Y / 2)
                    r.CFrame = CFrame.new(r.Position.X, rr.Position.Y + off, r.Position.Z)
                    r.AssemblyLinearVelocity = Vector3.zero
                    r.AssemblyAngularVelocity = Vector3.zero
                end
                if hum2 and hum2.Health > 0 then hum2:ChangeState(Enum.HumanoidStateType.Running) end
            end)
            return
        end
        local lv = r.AssemblyLinearVelocity
        r.AssemblyLinearVelocity = Vector3.new(lv.X, DROP_ASCEND_SPEED, lv.Z)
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

function applyButtonScale(val)
    buttonScaleValue = math.clamp(val, 0.50, 1.50)
    local scale = buttonScaleValue

    if MobilePanel then
        local container = MobilePanel:FindFirstChild("FloatingPanel")
        if container then
            local sc = container:FindFirstChild("ButtonScale") or Instance.new("UIScale")
            sc.Name = "ButtonScale"
            sc.Scale = scale
            sc.Parent = container
        end
    end

    if instaResetFloatingButton then
        local frame = instaResetFloatingButton:FindFirstChild("Frame")
        if frame then
            local sc = frame:FindFirstChild("ButtonScale") or Instance.new("UIScale")
            sc.Name = "ButtonScale"
            sc.Scale = scale
            sc.Parent = frame
        end
    end

end

local defLightBrightness = nil
local defLightClock = nil
local defLightAmbient = nil
local defGlobalShadows = nil
local defFogEnd = nil

function applyAntiLagDerender(obj)
    pcall(function()
        if obj:IsA("Accessory") or obj:IsA("Hat") then obj:Destroy()
        elseif obj:IsA("BasePart") then
            obj.Material = Enum.Material.Plastic
            obj.Reflectance = 0
            obj.CastShadow = false
        elseif obj:IsA("Decal") or obj:IsA("Texture") then obj.Transparency = 1
        elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") then
            obj.Enabled = false
        elseif obj:IsA("AnimationController") or obj:IsA("Animator") then
            for _, t in ipairs(obj:GetPlayingAnimationTracks()) do pcall(function() t:Stop(0) end) end
        end
    end)
end

function enableAntiLag()
    removeAccessoriesEnabled = true
    antiLagEnabled = true
    _G.Luck.Active.antiLag = true
    if defLightBrightness == nil then
        defLightBrightness = Lighting.Brightness
        defLightClock = Lighting.ClockTime
        defLightAmbient = Lighting.OutdoorAmbient
        defGlobalShadows = Lighting.GlobalShadows
        defFogEnd = Lighting.FogEnd
    end
    Lighting.GlobalShadows = false
    Lighting.FogEnd = 1e10
    Lighting.Brightness = 0
    for _, e in pairs(Lighting:GetChildren()) do
        pcall(function()
            if e:IsA("BlurEffect") or e:IsA("SunRaysEffect") or e:IsA("ColorCorrectionEffect") or e:IsA("BloomEffect") or e:IsA("DepthOfFieldEffect") then
                e.Enabled = false
            end
        end)
    end
    for _, obj in ipairs(workspace:GetDescendants()) do applyAntiLagDerender(obj) end
    if _G.Luck.Connections.antiLagDesc then _G.Luck.Connections.antiLagDesc:Disconnect() end
    _G.Luck.Connections.antiLagDesc = workspace.DescendantAdded:Connect(function(obj)
        if removeAccessoriesEnabled then applyAntiLagDerender(obj) end
    end)
    if setAntiLagVisual then setAntiLagVisual(true) end
end

function disableAntiLag()
    removeAccessoriesEnabled = false
    antiLagEnabled = false
    _G.Luck.Active.antiLag = false
    if _G.Luck.Connections.antiLagDesc then
        _G.Luck.Connections.antiLagDesc:Disconnect()
        _G.Luck.Connections.antiLagDesc = nil
    end
    if defLightBrightness ~= nil then Lighting.Brightness = defLightBrightness end
    if defLightClock ~= nil then Lighting.ClockTime = defLightClock end
    if defLightAmbient ~= nil then Lighting.OutdoorAmbient = defLightAmbient end
    if defGlobalShadows ~= nil then Lighting.GlobalShadows = defGlobalShadows end
    if defFogEnd ~= nil then Lighting.FogEnd = defFogEnd end
    for _, e in pairs(Lighting:GetChildren()) do
        pcall(function()
            if e:IsA("BlurEffect") or e:IsA("SunRaysEffect") or e:IsA("ColorCorrectionEffect") or e:IsA("BloomEffect") or e:IsA("DepthOfFieldEffect") then
                e.Enabled = true
            end
        end)
    end
    if setAntiLagVisual then setAntiLagVisual(false) end
end

function applyStretchFOV(val)
    local cam = workspace.CurrentCamera
    if cam then pcall(function() cam.FieldOfView = val end) end
end

function enableStretch()
    if _G.Luck.Connections.stretch then return end
    _G.Luck.Active.stretch = true
    stretchEnabled = true
    local cam = workspace.CurrentCamera
    if not cam then return end
    origFOV = cam.FieldOfView or 70
    applyStretchFOV(120)
    _G.Luck.Connections.stretch = RunService.RenderStepped:Connect(function()
        if not stretchEnabled then
            _G.Luck.Connections.stretch:Disconnect()
            _G.Luck.Connections.stretch = nil
            return
        end
        local c = workspace.CurrentCamera
        if c then c.CFrame = c.CFrame * CFrame.new(0,0,0,1,0,0,0,0.7,0,0,0,1) end
    end)
    if _G.Luck.Connections.stretchFov then _G.Luck.Connections.stretchFov:Disconnect() end
    _G.Luck.Connections.stretchFov = RunService.RenderStepped:Connect(function()
        if stretchEnabled then applyStretchFOV(120)
        else _G.Luck.Connections.stretchFov:Disconnect(); _G.Luck.Connections.stretchFov = nil end
    end)
    if _G.stretchToggleSetter then _G.stretchToggleSetter(true) end
end

function disableStretch()
    _G.Luck.Active.stretch = false
    stretchEnabled = false
    if _G.Luck.Connections.stretch then
        _G.Luck.Connections.stretch:Disconnect()
        _G.Luck.Connections.stretch = nil
    end
    if _G.Luck.Connections.stretchFov then
        _G.Luck.Connections.stretchFov:Disconnect()
        _G.Luck.Connections.stretchFov = nil
    end
    local cam = workspace.CurrentCamera
    if cam then pcall(function() cam.FieldOfView = origFOV or 70 end) end
    if _G.stretchToggleSetter then _G.stretchToggleSetter(false) end
end

local function drag(f)
    local dn, ds, sp, di = false
    f.InputBegan:Connect(function(i)
        if uiLocked then return end
        if _isDraggingButton then return end
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dn = true; ds = i.Position; sp = f.Position
            i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then dn = false; task.defer(saveAllSettings) end end)
        end
    end)
    f.InputChanged:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then di = i end
    end)
    UIS.InputChanged:Connect(function(i)
        if i == di and dn then
            if uiLocked then dn = false; return end
            if _isDraggingButton then return end
            local nX = sp.X.Offset + (i.Position.X - ds.X)
            local nY = sp.Y.Offset + (i.Position.Y - ds.Y)
            f.Position = UDim2.new(sp.X.Scale, nX, sp.Y.Scale, nY)
        end
    end)
end

function setupMovementAndIndicators(char)
    if _G.Luck.Connections.stepped then _G.Luck.Connections.stepped:Disconnect(); _G.Luck.Connections.stepped = nil end

    _G.Luck.Connections.stepped = RunService.Stepped:Connect(function()
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP and p.Character then
                for _, part in ipairs(p.Character:GetChildren()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end
    end)

    CarrySystem:setNormalSpeed(NS)
    CarrySystem:setCarrySpeed(CS)
    CarrySystem:setLaggerSpeed(LAGGER_SPEED_1)
    CarrySystem:setLaggerCarrySpeed(LAGGER_SPEED_2)
    syncSpeedModeState()
    CarrySystem._batAimbotToggled = autoBatEnabled or batV2Enabled or autoLeftEnabled or autoRightEnabled
    CarrySystem:setSoftStealEnabled(true)

    CarrySystem:stop()
    CarrySystem:start()

    if _G.Luck.Connections.movement then _G.Luck.Connections.movement:Disconnect(); _G.Luck.Connections.movement = nil end
    _G.Luck.Connections.movement = RunService.Heartbeat:Connect(function()
        if speedLabel then
            local char = LP.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local spd = 0
            if hrp then
                local v = hrp.AssemblyLinearVelocity
                spd = math.sqrt(v.X * v.X + v.Z * v.Z)
            end
            speedLabel.Text = "Speed: " .. string.format("%.1f", spd)
        end
    end)

    setupSpeedIndicator(char)
    startEnemySpeed()
end

function toggleLockUI(state)
    if state == nil then uiLocked = not uiLocked else uiLocked = state end
    if uiLocked and editModeEnabled then
        editModeEnabled = false
        if setEditModeVisual then setEditModeVisual(false) end
    end
    if setLockUIVisual then setLockUIVisual(uiLocked) end
end

function toggleEditMode(state)
    if state == nil then state = not editModeEnabled end
    if state and uiLocked then state = false end
    editModeEnabled = state
    if setEditModeVisual then setEditModeVisual(editModeEnabled) end
end

function disableAllAimbots()
    if batV2Enabled then stopBatV2() elseif autoBatEnabled then disableAutoBat() end
end

_G.LuckRagdollTimer = _G.LuckRagdollTimer or {
    seconds = 2.6,
    enemyData = {},
    enemyConns = {},
    updateConn = nil,
    playerAddedConn = nil,
    playerRemovingConn = nil,
    selfBillboard = nil,
    selfLabel = nil,
    selfStateConn = nil,
    selfRenderConn = nil,
    selfCharConn = nil,
    selfEndTime = 0,
}

function _G.LuckRagdollTimerDestroyEnemy(plr)
    local state = _G.LuckRagdollTimer
    local data = state.enemyData[plr]
    if data and data.gui then pcall(function() data.gui:Destroy() end) end
    state.enemyData[plr] = nil
end

function _G.LuckRagdollTimerDisconnectEnemy(plr, keepCharAdded)
    local state = _G.LuckRagdollTimer
    local conns = state.enemyConns[plr]
    if not conns then return end
    if conns.ragdollDetect then pcall(function() conns.ragdollDetect:Disconnect() end) end
    if conns.stateChange then pcall(function() conns.stateChange:Disconnect() end) end
    if conns.ancestry then pcall(function() conns.ancestry:Disconnect() end) end
    if not keepCharAdded and conns.charAdded then pcall(function() conns.charAdded:Disconnect() end) end
    if keepCharAdded then
        state.enemyConns[plr] = {charAdded = conns.charAdded}
    else
        state.enemyConns[plr] = nil
    end
end

function _G.LuckRagdollTimerShowEnemy(plr, char)
    if not ragdollTimerEnabled or not plr or not char then return end
    local state = _G.LuckRagdollTimer
    local now = tick()
    local data = state.enemyData[plr]
    if data and data.gui and data.gui.Parent then
        data.endTime = now + state.seconds
        return
    end
    local head = char:FindFirstChild("Head")
    if not head then return end
    local bb = Instance.new("BillboardGui")
    bb.Name = "LuckEnemyRagdollCountdown"
    bb.Adornee = head
    bb.Size = UDim2.new(0, 140, 0, 30)
    bb.StudsOffset = Vector3.new(0, 3.2, 0)
    bb.AlwaysOnTop = true
    bb.LightInfluence = 0
    bb.Parent = LP:FindFirstChild("PlayerGui") or LP:WaitForChild("PlayerGui")

    local label = Instance.new("TextLabel")
    label.Name = "Countdown"
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = ""
    label.TextColor3 = Color3.fromRGB(180, 180, 190)
    label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    label.TextStrokeTransparency = 0
    label.Font = Enum.Font.GothamBlack
    label.TextSize = 20
    label.TextXAlignment = Enum.TextXAlignment.Center
    label.ZIndex = 10
    label.Parent = bb

    state.enemyData[plr] = {gui = bb, endTime = now + state.seconds}
end

function _G.LuckRagdollTimerSetupEnemy(plr, char)
    if plr == LP or not char then return end
    local state = _G.LuckRagdollTimer
    local old = state.enemyConns[plr]
    local charAdded = old and old.charAdded or nil
    _G.LuckRagdollTimerDisconnectEnemy(plr, true)
    local conns = state.enemyConns[plr] or {}
    conns.charAdded = charAdded

    conns.ragdollDetect = char.DescendantAdded:Connect(function(d)
        if ragdollTimerEnabled and d:IsA("BallSocketConstraint") then
            _G.LuckRagdollTimerShowEnemy(plr, char)
        end
    end)

    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum then
        conns.stateChange = hum.StateChanged:Connect(function(_, newState)
            if not ragdollTimerEnabled then return end
            if newState == Enum.HumanoidStateType.Physics or newState == Enum.HumanoidStateType.Ragdoll then
                _G.LuckRagdollTimerShowEnemy(plr, char)
            end
        end)
    end
    conns.ancestry = char.AncestryChanged:Connect(function(_, parent)
        if not parent then _G.LuckRagdollTimerDestroyEnemy(plr) end
    end)
    state.enemyConns[plr] = conns
end

function _G.LuckRagdollTimerWatchEnemy(plr)
    if plr == LP then return end
    local state = _G.LuckRagdollTimer
    _G.LuckRagdollTimerDisconnectEnemy(plr, false)
    state.enemyConns[plr] = {}
    state.enemyConns[plr].charAdded = plr.CharacterAdded:Connect(function(char)
        if ragdollTimerEnabled then _G.LuckRagdollTimerSetupEnemy(plr, char) end
    end)
    if plr.Character then _G.LuckRagdollTimerSetupEnemy(plr, plr.Character) end
end

function _G.LuckRagdollTimerStopSelf()
    local state = _G.LuckRagdollTimer
    if state.selfStateConn then state.selfStateConn:Disconnect(); state.selfStateConn = nil end
    if state.selfRenderConn then state.selfRenderConn:Disconnect(); state.selfRenderConn = nil end
    if state.selfBillboard then pcall(function() state.selfBillboard:Destroy() end) end
    state.selfBillboard = nil
    state.selfLabel = nil
    state.selfEndTime = 0
end

function _G.LuckRagdollTimerSetupSelf(char)
    _G.LuckRagdollTimerStopSelf()
    if not ragdollTimerEnabled or not char then return end
    local state = _G.LuckRagdollTimer
    local head = char:FindFirstChild("Head") or char:WaitForChild("Head", 5)
    local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 5)
    if not head or not hum then return end

    local bb = Instance.new("BillboardGui")
    bb.Name = "LuckRagdollCountdown"
    bb.Adornee = head
    bb.Size = UDim2.new(0, 180, 0, 30)
    bb.StudsOffset = Vector3.new(0, 2.8, 0)
    bb.AlwaysOnTop = true
    bb.LightInfluence = 0
    bb.Parent = LP:FindFirstChild("PlayerGui") or LP:WaitForChild("PlayerGui")

    local label = Instance.new("TextLabel")
    label.Name = "Countdown"
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = ""
    label.Visible = false
    label.TextColor3 = Color3.fromRGB(180, 180, 190)
    label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    label.TextStrokeTransparency = 0
    label.Font = Enum.Font.GothamBlack
    label.TextSize = 22
    label.TextXAlignment = Enum.TextXAlignment.Center
    label.ZIndex = 10
    label.Parent = bb

    state.selfBillboard = bb
    state.selfLabel = label

    local function beginCountdown()
        state.selfEndTime = tick() + state.seconds
        if state.selfLabel then state.selfLabel.Visible = true end
    end

    local function isRagdolled()
        local st = hum:GetState()
        return hum.PlatformStand or st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll
    end

    state.selfStateConn = hum.StateChanged:Connect(function(_, newState)
        if newState == Enum.HumanoidStateType.Physics or newState == Enum.HumanoidStateType.Ragdoll then beginCountdown() end
    end)

    state.selfRenderConn = RunService.RenderStepped:Connect(function()
        if not ragdollTimerEnabled then return end
        if not state.selfLabel or not state.selfLabel.Parent then return end
        if isRagdolled() and state.selfEndTime < tick() then beginCountdown() end
        local left = math.max(0, state.selfEndTime - tick())
        if left > 0 then
            state.selfLabel.Visible = true
            state.selfLabel.Text = string.format("RAGDOLL %.1f", left)
            state.selfLabel.TextColor3 = Color3.fromRGB(180, 180, 190)
        else
            state.selfLabel.Visible = false
            state.selfLabel.Text = ""
        end
    end)
end

function startRagdollTimer()
    ragdollTimerEnabled = true
    local state = _G.LuckRagdollTimer
    if state.updateConn then state.updateConn:Disconnect() end
    state.updateConn = RunService.Heartbeat:Connect(function()
        local now = tick()
        for plr, data in pairs(state.enemyData) do
            if not data or not data.gui or not data.gui.Parent then
                state.enemyData[plr] = nil
            elseif data.endTime and data.endTime > now then
                local label = data.gui:FindFirstChild("Countdown")
                if label then
                    label.Text = string.format("RAGDOLL %.1f", data.endTime - now)
                    label.TextColor3 = Color3.fromRGB(180, 180, 190)
                end
            else
                _G.LuckRagdollTimerDestroyEnemy(plr)
            end
        end
    end)
    if state.playerAddedConn then state.playerAddedConn:Disconnect() end
    state.playerAddedConn = Players.PlayerAdded:Connect(_G.LuckRagdollTimerWatchEnemy)
    if state.playerRemovingConn then state.playerRemovingConn:Disconnect() end
    state.playerRemovingConn = Players.PlayerRemoving:Connect(function(plr)
        _G.LuckRagdollTimerDestroyEnemy(plr)
        _G.LuckRagdollTimerDisconnectEnemy(plr, false)
    end)
    for _, plr in ipairs(Players:GetPlayers()) do _G.LuckRagdollTimerWatchEnemy(plr) end
    if state.selfCharConn then state.selfCharConn:Disconnect() end
    state.selfCharConn = LP.CharacterAdded:Connect(function(char)
        if ragdollTimerEnabled then _G.LuckRagdollTimerSetupSelf(char) end
    end)
    if LP.Character then task.defer(_G.LuckRagdollTimerSetupSelf, LP.Character) end
    if _G.LuckRagdollTimerSetVisual then _G.LuckRagdollTimerSetVisual(true) end
end

function stopRagdollTimer()
    ragdollTimerEnabled = false
    local state = _G.LuckRagdollTimer
    if state.updateConn then state.updateConn:Disconnect(); state.updateConn = nil end
    if state.playerAddedConn then state.playerAddedConn:Disconnect(); state.playerAddedConn = nil end
    if state.playerRemovingConn then state.playerRemovingConn:Disconnect(); state.playerRemovingConn = nil end
    if state.selfCharConn then state.selfCharConn:Disconnect(); state.selfCharConn = nil end
    _G.LuckRagdollTimerStopSelf()
    for plr in pairs(state.enemyConns) do _G.LuckRagdollTimerDisconnectEnemy(plr, false) end
    for plr in pairs(state.enemyData) do _G.LuckRagdollTimerDestroyEnemy(plr) end
    if _G.LuckRagdollTimerSetVisual then _G.LuckRagdollTimerSetVisual(false) end
end

pcall(function()
    if _G.__LuckNewTPCleanup then
        _G.__LuckNewTPCleanup()
    end
end)

_G.__LuckNewTPStart = nil
_G.__LuckNewTPStop = nil
_G.__LuckNewTPIsOn = nil
_G.__LuckNewTPCleanup = nil

pcall(function()
    if type(loadstring) ~= "function" then return end
    local chunk = loadstring([====[
-- ═══════════════════════════════════════════════════════════
-- TP BAT V2 - LIMPIO
-- + Anti-Fling siempre activo
-- + Puntito azul que marca la posición objetivo (izquierda)
-- + Solo un botón visible
-- ═══════════════════════════════════════════════════════════

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local Player = Players.LocalPlayer

-- 🔥 Configuración
_G.__tpBatV2Distance = 1.30       -- Distancia detrás del enemigo
_G.__blueDotLeftOffset = 1.5      -- Studs a la IZQUIERDA del enemigo
_G.__blueDotUpOffset = 0.9        -- Studs hacia ARRIBA

-- 🔥 Estado
local U = {
    enabled = false,
    heartbeat = nil,
    target = nil,
    samples = {},
    swingLocked = false,
    nextSwingAt = 0,
    previousAutoRotate = nil,
    lastTargetMarker = nil,
    markerLocked = false,
    markerTarget = nil,
    blueDot = nil,
}

local _ = {}

-- ═══════════════════════════════════════════════════════════
-- 🛡️ ANTI-FLING (SIEMPRE ACTIVO)
-- ═══════════════════════════════════════════════════════════
local AntiFling = {
    conn = nil,
    maxSpeed = 100,
    maxAngular = 50,
}

local function startAntiFling()
    if AntiFling.conn then AntiFling.conn:Disconnect() end
    AntiFling.conn = RunService.Heartbeat:Connect(function()
        local char = Player.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not root or not hum or hum.Health <= 0 then return end

        local vel = root.AssemblyLinearVelocity
        if vel.Magnitude > AntiFling.maxSpeed then
            root.AssemblyLinearVelocity = vel.Unit * AntiFling.maxSpeed
        end

        local angVel = root.AssemblyAngularVelocity
        if angVel.Magnitude > AntiFling.maxAngular then
            root.AssemblyAngularVelocity = angVel.Unit * AntiFling.maxAngular
        end
    end)
end

startAntiFling()

-- ═══════════════════════════════════════════════════════════
-- 🔵 PUNTITO AZUL
-- ═══════════════════════════════════════════════════════════
local function createBlueDot()
    if U.blueDot and U.blueDot.Parent then return U.blueDot end

    local dot = Instance.new("Part")
    dot.Name = "TPBat_BlueDot"
    dot.Shape = Enum.PartType.Ball
    dot.Size = Vector3.new(0.6, 0.6, 0.6)
    dot.Color = Color3.fromRGB(0, 170, 255)
    dot.Material = Enum.Material.Neon
    dot.Anchored = true
    dot.CanCollide = false
    dot.CanTouch = false
    dot.CanQuery = false
    dot.CastShadow = false
    dot.Transparency = 0.1
    dot.Parent = workspace

    -- Aro exterior brillante
    local hl = Instance.new("Highlight")
    hl.Name = "BlueDotHighlight"
    hl.Adornee = dot
    hl.FillColor = Color3.fromRGB(0, 170, 255)
    hl.FillTransparency = 0.4
    hl.OutlineColor = Color3.fromRGB(150, 220, 255)
    hl.OutlineTransparency = 0
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Enabled = true
    hl.Parent = dot

    -- Esfera always-on-top
    local sphere = Instance.new("SphereHandleAdornment")
    sphere.Name = "BlueDotSphere"
    sphere.Adornee = dot
    sphere.Radius = 0.45
    sphere.Color3 = Color3.fromRGB(0, 170, 255)
    sphere.Transparency = 0.1
    sphere.AlwaysOnTop = true
    sphere.Visible = true
    sphere.ZIndex = 10
    sphere.Parent = dot

    U.blueDot = dot
    return dot
end

local function updateBlueDot(position, lookVector)
    local dot = createBlueDot()
    if not dot then return end
    local flat = lookVector and Vector3.new(lookVector.X, 0, lookVector.Z) or Vector3.new(0, 0, -1)
    if flat.Magnitude < 0.01 then
        flat = Vector3.new(0, 0, -1)
    else
        flat = flat.Unit
    end
    dot.CFrame = CFrame.lookAt(position, position + flat)
    dot.Transparency = 0.1
    dot.Size = Vector3.new(0.6, 0.6, 0.6)
end

local function hideBlueDot()
    if U.blueDot then
        U.blueDot.Transparency = 1
        local hl = U.blueDot:FindFirstChild("BlueDotHighlight")
        if hl then hl.Enabled = false end
        local sp = U.blueDot:FindFirstChild("BlueDotSphere")
        if sp then sp.Visible = false end
    end
end

local function destroyBlueDot()
    if U.blueDot then
        pcall(function() U.blueDot:Destroy() end)
        U.blueDot = nil
    end
end

-- ═══════════════════════════════════════════════════════════
-- 🎯 CALCULAR POSICIÓN OBJETIVO (IZQUIERDA DEL ENEMIGO)
-- ═══════════════════════════════════════════════════════════
local function calculateTargetPosition(targetRoot)
    if not targetRoot then return nil, nil end

    local tCF = targetRoot.CFrame
    local tPos = targetRoot.Position

    -- Vector "detrás" del enemigo
    local behind = tCF.LookVector * -_G.__tpBatV2Distance
    -- Vector "izquierda" del enemigo (RightVector negativo)
    local left = tCF.RightVector * -_G.__blueDotLeftOffset

    -- Posición final: detrás + izquierda + arriba
    local finalPos = tPos + behind + left + Vector3.new(0, _G.__blueDotUpOffset, 0)

    return finalPos, tCF
end

-- ═══════════════════════════════════════════════════════════
-- 🔧 HELPERS
-- ═══════════════════════════════════════════════════════════
local function getChar()
    local char = Player.Character
    if not char then return nil, nil, nil end
    return char, char:FindFirstChild("HumanoidRootPart"), char:FindFirstChildOfClass("Humanoid")
end

local function isValidVector(v)
    return v ~= nil
        and v.X == v.X and v.Y == v.Y and v.Z == v.Z
        and math.abs(v.X) < 10000000
        and math.abs(v.Y) < 10000000
        and math.abs(v.Z) < 10000000
end

local function buildLookCFrame(fromPos, toPos, fallbackLook, cframeFallback)
    local flat = Vector3.new(toPos.X - fromPos.X, 0, toPos.Z - fromPos.Z)
    if flat.Magnitude > 0.05 then
        return CFrame.lookAt(fromPos, fromPos + flat.Unit)
    end
    flat = fallbackLook and Vector3.new(fallbackLook.X, 0, fallbackLook.Z) or nil
    if flat and flat.Magnitude >= 0.01 then
        return CFrame.lookAt(fromPos, fromPos + flat.Unit)
    end
    if cframeFallback then
        local _, ry = cframeFallback:ToEulerAnglesYXZ()
        return CFrame.new(fromPos) * CFrame.Angles(0, ry, 0)
    end
    return CFrame.new(fromPos)
end

local function isInsideMap(pos)
    return isValidVector(pos)
end

-- ═══════════════════════════════════════════════════════════
-- 🔴 MARCADOR ÚLTIMA POSICIÓN
-- ═══════════════════════════════════════════════════════════
local function updateMarker(markerCF)
    if U.markerLocked then return end
    local target = U.markerTarget
    local tChar = target and target.Parent == Players and target.Character
    local tRoot = tChar and tChar:FindFirstChild("HumanoidRootPart")
    local tHum = tChar and tChar:FindFirstChildOfClass("Humanoid")
    if not tRoot or not tHum or tHum.Health <= 0 or not isValidVector(tRoot.Position) or isInsideMap(tRoot.Position) then return end
    if not markerCF or not isInsideMap(markerCF.Position) then return end

    local cf = CFrame.new(markerCF.Position.X, -7, markerCF.Position.Z) * markerCF.Rotation
    local marker = U.lastTargetMarker

    if not marker or not marker.Parent then
        marker = Instance.new("Part")
        marker.Name = "TPBat_LastPosition"
        marker.Shape = Enum.PartType.Ball
        marker.Size = Vector3.new(3, 3, 3)
        marker.Color = Color3.fromRGB(220, 30, 45)
        marker.Material = Enum.Material.Neon
        marker.Anchored = true
        marker.CanCollide = false
        marker.CanTouch = false
        marker.CanQuery = false
        marker.CastShadow = false
        marker.Parent = workspace

        local sphere = Instance.new("SphereHandleAdornment")
        sphere.Name = "AlwaysOnTopSphere"
        sphere.Adornee = marker
        sphere.Radius = 1.55
        sphere.Color3 = Color3.fromRGB(235, 40, 55)
        sphere.Transparency = 0.05
        sphere.AlwaysOnTop = true
        sphere.Visible = true
        sphere.ZIndex = 10
        sphere.Parent = marker

        U.lastTargetMarker = marker
    end

    marker.Transparency = 0
    marker.CFrame = cf
    U.markerLocked = true
end

local function hideMarker()
    U.markerLocked = false
    if U.lastTargetMarker then
        pcall(function()
            U.lastTargetMarker.Transparency = 1
            local sp = U.lastTargetMarker:FindFirstChild("AlwaysOnTopSphere")
            if sp then sp.Visible = false end
        end)
    end
end

local function getMarkerCFrame()
    local marker = U.lastTargetMarker
    if U.markerLocked and marker and marker.Parent and marker.Transparency < 1 then
        local target = U.markerTarget
        local tRoot = target and target.Character and target.Character:FindFirstChild("HumanoidRootPart")
        if tRoot and isInsideMap(tRoot.Position) then
            hideMarker()
            return nil
        end
        local _, myRoot = getChar()
        if myRoot and marker then
            return buildLookCFrame(myRoot.Position, marker.Position, marker.CFrame.LookVector, myRoot.CFrame)
        end
    end
    return nil
end

-- ═══════════════════════════════════════════════════════════
-- 🎯 SELECCIÓN DE TARGET
-- ═══════════════════════════════════════════════════════════
local function isValidTarget(p)
    if not p or p.Parent ~= Players or not p.Character then return false end
    local root = p.Character:FindFirstChild("HumanoidRootPart")
    local hum = p.Character:FindFirstChildOfClass("Humanoid")
    if not root or not hum or hum.Health <= 0 or not isValidVector(root.Position) then return false end
    return isInsideMap(root.Position)
end

local function getHistorySample(sample, now)
    if not sample or not sample.history or #sample.history == 0 then return nil end
    local targetTime = now - 0.2
    local best = nil
    for _, entry in ipairs(sample.history) do
        if not (entry.time <= targetTime) then break end
        best = entry
    end
    return best or sample.history[1]
end

local function trackTarget()
    if U.markerLocked then return U.markerTarget end
    local target = U.markerTarget
    local tChar = target and target.Parent == Players and target.Character
    local tHum = tChar and tChar:FindFirstChildOfClass("Humanoid")
    local tRoot = tChar and tChar:FindFirstChild("HumanoidRootPart")
    local sample = target and U.samples[target]
    if target and target.Parent == Players then
        if tHum and tHum.Health > 0 and (tRoot and isInsideMap(tRoot.Position) or sample and sample.safeCFrame) then
            return target
        end
    end
    return U.markerTarget
end

-- ═══════════════════════════════════════════════════════════
-- 📸 LOOP DE SAMPLES
-- ═══════════════════════════════════════════════════════════
local sampleElapsed = 0
local sampleInterval = 0.01666

local function sampleLoop()
    local char, myRoot = getChar()
    if not myRoot then return end

    local target = U.markerTarget
    if target and target.Parent == Players then
        local tChar = target.Character
        local tRoot = tChar and tChar:FindFirstChild("HumanoidRootPart")
        local tHum = tChar and tChar:FindFirstChildOfClass("Humanoid")
        local sample = U.samples[target] or {}
        U.samples[target] = sample

        if tRoot and tHum and tHum.Health > 0 and isValidVector(tRoot.Position) then
            if isInsideMap(tRoot.Position) then
                local now = tick()
                sample.history = sample.history or {}
                table.insert(sample.history, {
                    time = now,
                    safePosition = tRoot.Position,
                    safeCFrame = tRoot.CFrame,
                })
                while sample.history[1] and now - sample.history[1].time > 0.45 do
                    table.remove(sample.history, 1)
                end
                sample.safePosition = tRoot.Position
                sample.safeCFrame = tRoot.CFrame
                hideMarker()
            else
                local entry = getHistorySample(sample, tick())
                updateMarker(entry and entry.safeCFrame or sample.safeCFrame)
            end
        end

        if (tHum and tHum.Health <= 0) or (not tRoot and not sample.safeCFrame) then
            U.markerTarget = nil
            hideMarker()
        else
            return
        end
    end

    local closest, closestDist = nil, math.huge
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= Player and isValidTarget(p) then
            local root = p.Character:FindFirstChild("HumanoidRootPart")
            local dist = (root.Position - myRoot.Position).Magnitude
            if dist < closestDist then
                closestDist = dist
                closest = p
            end
        end
    end

    if closest then
        U.markerTarget = closest
        local tRoot = closest.Character:FindFirstChild("HumanoidRootPart")
        local sample = U.samples[closest] or {}
        U.samples[closest] = sample
        sample.safePosition = tRoot.Position
        sample.safeCFrame = tRoot.CFrame
        sample.history = {{ time = tick(), safePosition = tRoot.Position, safeCFrame = tRoot.CFrame }}
    end
end

-- ═══════════════════════════════════════════════════════════
-- 🔥 BAT Y GOLPE
-- ═══════════════════════════════════════════════════════════
local function findBat()
    local char = Player.Character
    if not char then return nil end
    for _, tool in ipairs(char:GetChildren()) do
        if tool:IsA("Tool") then
            local n = tool.Name:lower()
            if n:find("bat") or n:find("slap") or n:find("hammer") then
                return tool
            end
        end
    end
    local bp = Player:FindFirstChildOfClass("Backpack")
    if bp then
        local hum = char:FindFirstChildOfClass("Humanoid")
        for _, tool in ipairs(bp:GetChildren()) do
            if tool:IsA("Tool") then
                local n = tool.Name:lower()
                if n:find("bat") or n:find("slap") or n:find("hammer") then
                    if hum then pcall(function() hum:EquipTool(tool) end) end
                    return tool
                end
            end
        end
    end
    return nil
end

local function swing()
    local now = tick()
    if U.swingLocked or now < U.nextSwingAt then return end
    U.swingLocked = true
    U.nextSwingAt = now + 0.0149

    pcall(function()
        local bat = findBat()
        if not bat then return end
        bat:Activate()
        local remote = bat:FindFirstChildWhichIsA("RemoteEvent")
        if remote then remote:FireServer() end
    end)

    task.delay(0.0149, function() U.swingLocked = false end)
end

local function stopMovement(root)
    if not root then return end
    pcall(function()
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
    end)
end

local function tpToMarker(root)
    local cf = getMarkerCFrame()
    if not cf then return false end
    pcall(function()
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
        root.CFrame = cf
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
    end)
    return true
end

-- ═══════════════════════════════════════════════════════════
-- 🎯 UPDATE V2 (sigue el puntito azul)
-- ═══════════════════════════════════════════════════════════
local function updateV2()
    if not U.enabled then return end
    local char, root, hum = getChar()
    if not char or not root or not hum or hum.Health <= 0 then return end

    -- Si el enemigo está fuera del mapa, ir al marcador rojo
    if tpToMarker(root) then swing(); return end

    if U.previousAutoRotate == nil then
        U.previousAutoRotate = hum.AutoRotate
    end
    hum.AutoRotate = false

    local target = trackTarget()
    if not target or not target.Character then
        hideBlueDot()
        return
    end

    local tRoot = target.Character:FindFirstChild("HumanoidRootPart")
    local tHum = target.Character:FindFirstChildOfClass("Humanoid")
    if not tRoot or not tHum or tHum.Health <= 0 or not isValidVector(tRoot.Position) then
        hideBlueDot()
        return
    end

    -- Si el enemigo está fuera del mapa, marcar última posición
    if not isInsideMap(tRoot.Position) then
        local sample = U.samples[target]
        if sample and sample.safeCFrame then
            updateMarker(sample.safeCFrame)
        end
        hideBlueDot()
        if tpToMarker(root) then swing() end
        return
    end

    -- Guardar sample
    local sample = U.samples[target] or {}
    U.samples[target] = sample
    sample.safeCFrame = tRoot.CFrame
    sample.safePosition = tRoot.Position

    -- 🔵 Calcular posición objetivo (izquierda del enemigo)
    local targetPos, tCF = calculateTargetPosition(tRoot)
    if not targetPos then
        hideBlueDot()
        return
    end

    -- 🔵 Mostrar puntito azul en la posición objetivo
    updateBlueDot(targetPos, tCF.LookVector)

    -- 🔥 TP del jugador HACIA el puntito azul
    local cf = buildLookCFrame(targetPos, tRoot.Position, tCF.LookVector, root.CFrame)

    pcall(function()
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
        root.CFrame = cf or root.CFrame
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
    end)

    -- Cámara mirando al enemigo
    local cam = workspace.CurrentCamera
    if cam then
        pcall(function() cam.CFrame = CFrame.new(cam.CFrame.Position, tRoot.Position) end)
    end

    swing()
end

-- ═══════════════════════════════════════════════════════════
-- 🔥 LOOP PRINCIPAL
-- ═══════════════════════════════════════════════════════════
local function updateLoop()
    if not U.enabled then return end
    updateV2()
end

-- ═══════════════════════════════════════════════════════════
-- ▶️ START / STOP
-- ═══════════════════════════════════════════════════════════
local sampleConn = RunService.Heartbeat:Connect(function(dt)
    if not U.enabled then return end
    sampleElapsed += dt
    if sampleElapsed < sampleInterval then return end
    sampleElapsed = 0
    pcall(sampleLoop)
end)

local function startTPBat()
    if U.enabled then return end
    U.enabled = true
    U.target = nil
    U.samples = {}
    U.swingLocked = false
    U.nextSwingAt = 0

    local _, root, hum = getChar()
    if root then stopMovement(root) end
    if hum then
        U.previousAutoRotate = hum.AutoRotate
    end

    U.heartbeat = RunService.Heartbeat:Connect(function()
        pcall(updateLoop)
    end)

    task.spawn(function() pcall(updateLoop) end)
end

local function stopTPBat()
    if not U.enabled then return end
    U.enabled = false

    if U.heartbeat then
        U.heartbeat:Disconnect()
        U.heartbeat = nil
    end

    hideMarker()
    hideBlueDot()

    local _, root, hum = getChar()
    if root then stopMovement(root) end
    if hum then
        hum.AutoRotate = U.previousAutoRotate == nil and true or U.previousAutoRotate
        pcall(function()
            hum.PlatformStand = false
            hum.Sit = false
            local st = hum:GetState()
            if st == Enum.HumanoidStateType.Physics
                or st == Enum.HumanoidStateType.Ragdoll
                or st == Enum.HumanoidStateType.FallingDown then
                hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                hum:ChangeState(Enum.HumanoidStateType.Running)
            end
            local cam = workspace.CurrentCamera
            if cam then cam.CameraSubject = hum end
        end)
    end
    U.previousAutoRotate = nil
    U.markerTarget = nil
end

-- ═══════════════════════════════════════════════════════════

_G.__LuckNewTPStart = startTPBat
_G.__LuckNewTPStop = stopTPBat
_G.__LuckNewTPIsOn = function() return U.enabled == true end
_G.__LuckNewTPCleanup = function()
    pcall(stopTPBat)
    if sampleConn then
        pcall(function() sampleConn:Disconnect() end)
        sampleConn = nil
    end
    if AntiFling and AntiFling.conn then
        pcall(function() AntiFling.conn:Disconnect() end)
        AntiFling.conn = nil
    end
    pcall(destroyBlueDot)
    if U.lastTargetMarker then
        pcall(function() U.lastTargetMarker:Destroy() end)
        U.lastTargetMarker = nil
    end
end

]====])
    if chunk then chunk() end
end)

function startTPBat()
    if tpBatEnabled and _G.__LuckNewTPIsOn and _G.__LuckNewTPIsOn() then
        return true
    end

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

    if not _G.__LuckNewTPStart then
        tpBatEnabled = false
        if _G.LuckTPBatSetVisual then _G.LuckTPBatSetVisual(false) end
        if mobSetTpBat then mobSetTpBat(false) end
        if _G.LuckTPBatFloatingSetVisual then _G.LuckTPBatFloatingSetVisual(false) end
        return false
    end

    local ok = pcall(_G.__LuckNewTPStart)
    if not ok then
        tpBatEnabled = false
        if _G.LuckTPBatSetVisual then _G.LuckTPBatSetVisual(false) end
        if mobSetTpBat then mobSetTpBat(false) end
        if _G.LuckTPBatFloatingSetVisual then _G.LuckTPBatFloatingSetVisual(false) end
        return false
    end

    tpBatEnabled = true
    if _G.LuckTPBatSetVisual then _G.LuckTPBatSetVisual(true) end
    if mobSetTpBat then mobSetTpBat(true) end
    if _G.LuckTPBatFloatingSetVisual then _G.LuckTPBatFloatingSetVisual(true) end
    return true
end

function stopTPBat()
    if _G.__LuckNewTPStop then
        pcall(_G.__LuckNewTPStop)
    end
    tpBatEnabled = false
    if _G.LuckTPBatSetVisual then _G.LuckTPBatSetVisual(false) end
    if mobSetTpBat then mobSetTpBat(false) end
    if _G.LuckTPBatFloatingSetVisual then _G.LuckTPBatFloatingSetVisual(false) end
end

function toggleTPBat()
    if tpBatEnabled then stopTPBat() else startTPBat() end
    saveAllSettings()
end

function stopAllBackgroundTasks()
    _G.Luck.StopAll()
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
end


function buildConfigTable()
    local carryState = autoCarry.GetBaseMovement()
    local config = {
        version = 3,
        backgroundIndex = uiVisual.backgroundIndex,
        wordIndex = currentWordIndex,
        enemyLine = enemyLineEnabled,
        hideButtons = mobileButtonsHidden,
        autoLeft = autoLeftEnabled,
        autoRight = autoRightEnabled,
        autoBat = autoBatEnabled,
        batV2 = batV2Enabled,
        batV2Engine = batV2Engine,
        autoTPDown = autoTPDownEnabled,
        uiPreferences = uiPreferences,
        progressBarPos = savedProgressBarPos,
        mobilePanelPos = savedMobilePanelPos,
        keybinds = {},
        normalSpeed = NS,
        carrySpeed = CS,
        autoCarryEnabled = autoCarry.enabled,
        autoCarryMode = autoCarry.mode,
        autoCarryRange = autoCarry.range,
        laggerSpeed1 = LAGGER_SPEED_1,
        laggerSpeed2 = LAGGER_SPEED_2,
        stealRadius = StealRadii.Normal,
        autoStealMode = selectedStealMode,
        customStealPercent = customStealPercent,
        normalStealRadius = StealRadii.Normal,
        semiStealRadius = StealRadii.Semi,
        autoTPDownHeight = autoTPDownHeight,
        antiRagdoll = antiRagdollEnabled,
        antiDie = antiDieEnabled,
        autoSteal = CONFIG.AUTO_STEAL_ENABLED,
        jumpEnabled = jumpEnabled,
        medusaCounter = medusaCounterEnabled,
        batCounter = batCounterEnabled,
        laggerToggled = carryState.laggerToggled,
        laggerLevel = carryState.laggerLevel,
        carryMode = carryState.speedMode,
        batAimbotSpeed = BAT_AIMBOT_SPEED,
        batV2Speed = BAT_V2_SPEED,
        dropMode = dropMode,
        stretchEnabled = stretchEnabled,
        uiScale = uiScaleValue,
        buttonScale = buttonScaleValue,
        skyTheme = currentSkyTheme,
        animPack = currentAnimPack,
        accessoryPack = currentAccessoryPack,
        swordSkin = currentSwordSkin,
        rivalSwordSkin = uiVisual.weaponSkins.sword,
        medusaSkin = uiVisual.weaponSkins.medusa,
        espEnabled = espEnabled,
        ragdollTimer = ragdollTimerEnabled,
        tpBat = tpBatEnabled,
        antiLag = antiLagEnabled,
        mobileButtonPositions = savedButtonPositions,
        instaResetFloatingPos = instaResetFloatingPos,
        tpBatFloatingPos = tpBatFloatingPos,
        bodyLockEnabled = bodyLockEnabled,
        bodyLockRange = bodyLockRange,
        lockUI = uiLocked,
        editMode = editModeEnabled,
        headlessVisual = headlessEnabled,
        korbloxVisual = korbloxEnabled,
    }
    if pbFrame then
        config.progressBarPos = {
            XScale = pbFrame.Position.X.Scale,
            XOffset = pbFrame.Position.X.Offset,
            YScale = pbFrame.Position.Y.Scale,
            YOffset = pbFrame.Position.Y.Offset
        }
    end
    if MobilePanel and MobilePanel:FindFirstChild("FloatingPanel") then
        local container = MobilePanel:FindFirstChild("FloatingPanel")
        config.mobilePanelPos = {
            XScale = container.Position.X.Scale,
            XOffset = container.Position.X.Offset,
            YScale = container.Position.Y.Scale,
            YOffset = container.Position.Y.Offset
        }
    end
    for key, entry in pairs(KB) do
        config.keybinds[key] = {kb = entry.kb and entry.kb.Name, gp = entry.gp and entry.gp.Name}
    end
    for key, panel in pairs({instaResetFloatingPos = instaResetFloatingButton, tpBatFloatingPos = tpBatFloatingButton}) do
        local frame = panel:FindFirstChild("Frame")
        if frame then
            config[key] = {XScale = frame.Position.X.Scale, XOffset = frame.Position.X.Offset,
                           YScale = frame.Position.Y.Scale, YOffset = frame.Position.Y.Offset}
        end
    end
    return config
end


local function validNumber(value)
    return type(value) == "number" and value == value and math.abs(value) < math.huge
end

local function readConfig(path)
    local raw = _ace_readfile(path)
    if type(raw) ~= "string" or raw == "" then return nil end
    local ok, data = pcall(function() return HS:JSONDecode(raw) end)
    if not ok or type(data) ~= "table" then return nil end
    if data.normalSpeed == nil and data.keybinds == nil then return nil end
    return data, raw
end

function saveAllSettings()
    if _isResetting or _isLoading or not settingsReady then return false end
    if savingSettings then pendingSave = true; return false end
    if not canSaveConfig() then return false end
    savingSettings = true
    local ok, result = pcall(function()
        local json = HS:JSONEncode(buildConfigTable())
        if json == _lastSavedJSON then return true end

        local previous, previousRaw = readConfig(CONFIG_FILE)
        if previous then _ace_writefile(CONFIG_BACKUP, previousRaw) end
        for attempt = 1, 3 do
            if _ace_writefile(CONFIG_FILE, json) and _ace_readfile(CONFIG_FILE) == json then
                _lastSavedJSON = json
                _ace_writefile(CONFIG_BACKUP, json)
                return true
            end
            if attempt < 3 then task.wait(0.05) end
        end
        return false
    end)
    savingSettings = false
    if pendingSave then
        pendingSave = false
        task.defer(saveAllSettings)
    end
    return ok and result == true
end

local function applyConfig(data)
    local function number(key, fallback, low, high)
        local value = data[key]
        if not validNumber(value) then return fallback end
        return math.clamp(value, low, high)
    end
    local function boolean(key, fallback)
        if type(data[key]) == "boolean" then return data[key] end
        return fallback
    end
    local function position(value)
        if type(value) ~= "table" then return nil end
        local result = {}
        for _, key in ipairs({"XScale", "XOffset", "YScale", "YOffset"}) do
            if not validNumber(value[key]) then return nil end
            result[key] = value[key]
        end
        return result
    end
    if type(data.keybinds) == "table" then
        for key, value in pairs(data.keybinds) do
            if KB[key] and type(value) == "table" then
                for _, device in ipairs({"kb", "gp"}) do
                    local name = value[device]
                    if name == nil or name == false then
                        KB[key][device] = nil
                    elseif type(name) == "string" then
                        local ok, code = pcall(function() return Enum.KeyCode[name] end)
                        if ok and code and code ~= Enum.KeyCode.Unknown then KB[key][device] = code end
                    end
                end
            end
        end
    end
    NS = number("normalSpeed", NS, 0.01, 500)
    CS = number("carrySpeed", CS, 0.01, 500)
    autoCarry.enabled = boolean("autoCarryEnabled", autoCarry.enabled)
    if data.autoCarryMode == "On Pick Up" or data.autoCarryMode == "Soft Steal" then
        autoCarry.mode = data.autoCarryMode
    end
    autoCarry.range = number("autoCarryRange", autoCarry.range, 1, 100)
    LAGGER_SPEED_1 = number("laggerSpeed1", LAGGER_SPEED_1, 0.01, 500)
    LAGGER_SPEED_2 = number("laggerSpeed2", LAGGER_SPEED_2, 0.01, 500)
    CarrySystem:setNormalSpeed(NS)
    CarrySystem:setCarrySpeed(CS)
    CarrySystem:setLaggerSpeed(LAGGER_SPEED_1)
    CarrySystem:setLaggerCarrySpeed(LAGGER_SPEED_2)
    local legacyStealRadius = number("stealRadius", StealRadii.Normal or 63, 1, 200)
    local loadedNormalRadius = number("normalStealRadius", legacyStealRadius, 1, 200)
    local loadedSemiRadius = number("semiStealRadius", StealRadii.Semi or 10, 1, 200)
    autoGrabModule.setNormalRadius(loadedNormalRadius)
    autoGrabModule.setSemiRadius(loadedSemiRadius)
    autoGrabModule.setCustomPercent(number("customStealPercent", customStealPercent, 1, 100))
    autoGrabModule.setMode(type(data.autoStealMode) == "string" and data.autoStealMode or "80")
    autoTPDownHeight = number("autoTPDownHeight", autoTPDownHeight, 1, 500)
    BAT_AIMBOT_SPEED = number("batAimbotSpeed", BAT_AIMBOT_SPEED, 0.01, 500)
    BAT_V2_SPEED = number("batV2Speed", BAT_V2_SPEED, 0.01, 500)
    batV2Engine = data.batV2Engine == "Bless" and "Bless" or "Rival"
    uiVisual.backgroundIndex = math.floor(number("backgroundIndex", uiVisual.backgroundIndex, 1, #uiVisual.backgrounds))
    currentWordIndex = math.floor(number("wordIndex", currentWordIndex, 1, #WORD_ASSETS))
    enemyLineEnabled = boolean("enemyLine", enemyLineEnabled)
    mobileButtonsHidden = boolean("hideButtons", mobileButtonsHidden)
    uiScaleValue = number("uiScale", uiScaleValue, 50, 150)
    buttonScaleValue = number("buttonScale", buttonScaleValue, 0.5, 1.5)
    bodyLockRange = number("bodyLockRange", bodyLockRange, 5, 200)
    laggerLevel = math.floor(number("laggerLevel", laggerLevel, 1, 2))
    dropMode = math.floor(number("dropMode", dropMode, 1, 2))
    uiLocked = boolean("lockUI", uiLocked)
    editModeEnabled = boolean("editMode", editModeEnabled) and not uiLocked
    antiRagdollEnabled = boolean("antiRagdoll", antiRagdollEnabled)
    antiDieEnabled = boolean("antiDie", antiDieEnabled)
    CONFIG.AUTO_STEAL_ENABLED = boolean("autoSteal", CONFIG.AUTO_STEAL_ENABLED)
    jumpEnabled = boolean("jumpEnabled", jumpEnabled)
    medusaCounterEnabled = boolean("medusaCounter", medusaCounterEnabled)
    batCounterEnabled = boolean("batCounter", batCounterEnabled)
    antiLagEnabled = boolean("antiLag", antiLagEnabled)
    removeAccessoriesEnabled = antiLagEnabled
    laggerToggled = boolean("laggerToggled", laggerToggled)
    speedMode = boolean("carryMode", speedMode)
    if laggerToggled then speedMode = false end
    syncSpeedModeState()
    espEnabled = boolean("espEnabled", espEnabled)
    ragdollTimerEnabled = boolean("ragdollTimer", ragdollTimerEnabled)
    tpBatEnabled = boolean("tpBat", tpBatEnabled)
    stretchEnabled = boolean("stretchEnabled", stretchEnabled)
    bodyLockEnabled = boolean("bodyLockEnabled", bodyLockEnabled)
    headlessEnabled = boolean("headlessVisual", headlessEnabled)
    korbloxEnabled = boolean("korbloxVisual", korbloxEnabled)
    autoTPDownEnabled = boolean("autoTPDown", autoTPDownEnabled)
    autoLeftEnabled = boolean("autoLeft", autoLeftEnabled)
    autoRightEnabled = boolean("autoRight", autoRightEnabled)
    autoBatEnabled = boolean("autoBat", autoBatEnabled)
    batV2Enabled = boolean("batV2", batV2Enabled)
    if tpBatEnabled then
        autoLeftEnabled, autoRightEnabled, autoBatEnabled, batV2Enabled = false, false, false, false
    elseif autoLeftEnabled then
        autoRightEnabled, autoBatEnabled, batV2Enabled = false, false, false
    elseif autoRightEnabled then
        autoBatEnabled, batV2Enabled = false, false
    elseif batV2Enabled then
        autoBatEnabled = false
    end
    if type(data.skyTheme) == "string" and CANDY_SKY_PRESETS[data.skyTheme] then currentSkyTheme = data.skyTheme end
    if type(data.animPack) == "string" and (data.animPack == "Off" or data.animPack == "Unwalk" or ANIM_PACKS[data.animPack]) then
        currentAnimPack = data.animPack
    end
    if type(data.accessoryPack) == "string" and (data.accessoryPack == "Off" or BLEED_PACKS[data.accessoryPack]) then
        currentAccessoryPack = data.accessoryPack
    end
    if type(data.swordSkin) == "string" then
        local validSwordSkin = false
        for _, name in ipairs(SWORD_SKIN_ORDER) do
            if name == data.swordSkin then validSwordSkin = true; break end
        end
        currentSwordSkin = validSwordSkin and data.swordSkin or "Off"
    end
    if uiVisual.weaponSkins.Valid("sword", data.rivalSwordSkin) then
        uiVisual.weaponSkins.sword = data.rivalSwordSkin
    end
    if uiVisual.weaponSkins.Valid("medusa", data.medusaSkin) then
        uiVisual.weaponSkins.medusa = data.medusaSkin
    end
    if uiVisual.weaponSkins.sword ~= "Off" then currentSwordSkin = "Off" end
    instaResetFloatingPos = position(data.instaResetFloatingPos) or instaResetFloatingPos
    tpBatFloatingPos = position(data.tpBatFloatingPos) or tpBatFloatingPos
    savedProgressBarPos = position(data.progressBarPos) or savedProgressBarPos
    savedMobilePanelPos = position(data.mobilePanelPos) or savedMobilePanelPos
    if type(data.mobileButtonPositions) == "table" then
        savedButtonPositions = {}
        for key, value in pairs(data.mobileButtonPositions) do
            if type(key) == "string" and type(value) == "table" and validNumber(value.X) and validNumber(value.Y) then
                savedButtonPositions[key] = {X = value.X, Y = value.Y}
            end
        end
    end
    if type(data.uiPreferences) == "table" then
        local ui = data.uiPreferences
        if type(ui.visible) == "boolean" then uiPreferences.visible = ui.visible end
        local allowedTabs = {Moment = true, Combat = true, Steal = true, Main = true, Keybinds = true}
        if type(ui.tab) == "string" and allowedTabs[ui.tab] then uiPreferences.tab = ui.tab end
        if type(ui.scroll) == "table" then
            for key, value in pairs(ui.scroll) do
                if allowedTabs[key] and validNumber(value) then uiPreferences.scroll[key] = math.max(0, value) end
            end
        end
    end
end

function loadAllSettings()
    local data, raw = readConfig(CONFIG_FILE)
    if not data then data, raw = readConfig(CONFIG_BACKUP) end
    if not data then return false end
    local wasLoading = _isLoading
    _isLoading = true
    local ok, err = pcall(applyConfig, data)
    _isLoading = wasLoading
    if not ok then return false end
    _lastSavedJSON = nil
    return true
end

function forceResetUI()
    autoCarry.RefreshUI()
    uiVisual.weaponSkins.RefreshUI()
    if normalBox then normalBox.Text = tostring(NS) end
    if carryBox then carryBox.Text = tostring(CS) end
    if radInput then radInput.Text = tostring(StealRadii.Normal) end
    if normalStealRadiusBox then normalStealRadiusBox.Text = tostring(StealRadii.Normal) end
    if semiStealRadiusBox then semiStealRadiusBox.Text = tostring(StealRadii.Semi) end
    if customStealPctBox then customStealPctBox.Text = tostring(customStealPercent) end
    if autoStealModeSetVisual then autoStealModeSetVisual(selectedStealMode) end
    if laggerBox then laggerBox.Text = tostring(LAGGER_SPEED_1) end
    if lagger2Box then lagger2Box.Text = tostring(LAGGER_SPEED_2) end
    if normalAimbotSpeedBox then normalAimbotSpeedBox.Text = tostring(BAT_AIMBOT_SPEED) end
    if batV2SpeedBox then batV2SpeedBox.Text = tostring(BAT_V2_SPEED) end
    uiVisual.refreshBatV2Engine()
    if autoTPHeightBox then autoTPHeightBox.Text = tostring(autoTPDownHeight) end
    if uiScaleBox then uiScaleBox.Text = tostring(uiScaleValue) end
    if _G.uiScaleValueLabel then _G.uiScaleValueLabel.Text = string.format("%.2f", uiScaleValue / 100) end
    if _G.buttonScaleValueLabel then _G.buttonScaleValueLabel.Text = string.format("%.2f", buttonScaleValue) end
    applyButtonScale(buttonScaleValue)
    if dropModeBtnRef then dropModeBtnRef.Text = dropMode == 1 and "Fling" or "Jump Drop" end
    if swordSkinBtnRef then swordSkinBtnRef.Text = currentSwordSkin end
    if bodyLockRangeBox then bodyLockRangeBox.Text = tostring(bodyLockRange) end
    if titleLogoRef then
        titleLogoRef.Image = WORD_ASSETS[currentWordIndex]
        titleLogoRef.Size = WORD_SIZES[currentWordIndex] or WORD_SIZES[1]
        titleLogoRef.Position = WORD_POSITIONS[currentWordIndex] or WORD_POSITIONS[1]
    end
    if wordSelectorBtnRef then wordSelectorBtnRef.Text = WORD_NAMES[currentWordIndex] end

    local function safeSet(fn, val) if fn then fn(val) end end
    safeSet(autoBatSetVisual, false)
    safeSet(autoLeftSetVisual, false)
    safeSet(autoRightSetVisual, false)
    safeSet(setBatCounterVisual, false)
    safeSet(setMedusaVisual, false)
    safeSet(setAntiRagVisual, false)
    safeSet(setAntiDieVisual, false)
    safeSet(setJumpVisual, false)
    safeSet(setAntiLagVisual, false)
    safeSet(setAutoTPDownVisual, false)
    safeSet(setHeadlessVisual, false)
    safeSet(setKorbloxVisual, false)
    safeSet(setLockUIVisual, false)
    safeSet(setEditModeVisual, false)
    safeSet(setInstaGrab, false)
    if autoStealModeSetVisual then autoStealModeSetVisual(selectedStealMode) end
    safeSet(setESPVIsual, false)
    safeSet(setEnemyLineVisual, false)
    safeSet(setHideButtonsVisual, false)
    mobileButtonsHidden = false
    applyMobileButtonsVisibility()
    safeSet(bodyLockSetVisual, false)
    if _G.stretchToggleSetter then _G.stretchToggleSetter(false) end

    safeSet(mobSetAutoBat, false)
    safeSet(mobSetAutoLeft, false)
    safeSet(mobSetAutoRight, false)
    safeSet(mobSetDropBR, false)
    safeSet(mobSetTpDown, false)
    safeSet(mobSetCarry, false)
    safeSet(mobSetLagger1, false)
    safeSet(mobSetLagger2, false)

    if setJumpToggleState then setJumpToggleState(false) end
    refreshSpeedModeLabel()
    updateProgressBarVisibility()
    setSkyTheme("Off")
    disableAntiLag()

    for _, ref in ipairs(keyButtonRefs) do
        local entry = ref.entry
        local label = (entry.gp and entry.gp.Name) or (entry.kb and entry.kb.Name) or "None"
        ref.btn.Text = label
    end

    if accSelectorLabel then accSelectorLabel.Text = "Off" end
    currentAccessoryPack = "Off"
    clearAllAccessories(LP.Character)
end

function resetFloatingPositions()
    if MobilePanel and MobilePanel:FindFirstChild("FloatingPanel") then
        local container = MobilePanel:FindFirstChild("FloatingPanel")
        container.Position = UDim2.new(1, -MOBILE_PANEL_WIDTH - 10, 0, 0)
        savedButtonPositions = {}
        if container:FindFirstChild("ButtonsContainer") then
            for _, btn in ipairs(container.ButtonsContainer:GetChildren()) do
                if btn:IsA("TextButton") and btn.Name then
                    local defX, defY = getDefaultButtonPosition(btn.Name)
                    btn.Position = UDim2.new(0, defX, 0, defY)
                end
            end
        end
    end
    if instaResetFloatingButton and instaResetFloatingButton:FindFirstChild("Frame") then
        local btnFrame = instaResetFloatingButton:FindFirstChild("Frame")
        btnFrame.Position = UDim2.new(1, -MOBILE_PANEL_WIDTH - 10, 0, MOBILE_PANEL_HEIGHT + 10)
        instaResetFloatingPos = nil
    end
    if tpBatFloatingButton and tpBatFloatingButton:FindFirstChild("Frame") then
        local btnFrame = tpBatFloatingButton:FindFirstChild("Frame")
        btnFrame.Position = UDim2.new(1, -70, 0, MOBILE_PANEL_HEIGHT + 80)
        tpBatFloatingPos = nil
    end
    if pbFrame then
        pbFrame.Position = UDim2.new(0.5, -150, 1, -50)
        savedProgressBarPos = nil
    end
    savedMobilePanelPos = nil
    instaResetFloatingPos = nil
    tpBatFloatingPos = nil
end

function resetToFactoryDefaults()
    _isResetting = true

    stopAllBackgroundTasks()
    autoCarry.enabled, autoCarry.mode, autoCarry.range = false, "On Pick Up", 15
    stopAutoSteal()
    stopAutoTPDown()
    stopBatCounter()
    stopMedusaCounter()
    stopAntiRagdoll()
    stopAntiDie()
    stopJumpMode()
    stopRagdollTimer()
    stopTPBat()
    if batV2Enabled then stopBatV2() else disableAutoBat() end
    stopBodyLock()
    if espEnabled then toggleESP(false) end
    if enemyLineEnabled then toggleEnemyLine(false) else destroyEnemyLine() end
    if stretchEnabled then disableStretch() end
    if antiLagEnabled then disableAntiLag() end
    if dropActive then stopDropBrainrot() end

    NS = 59.5
    CS = 28.8
    LAGGER_SPEED_1 = 29
    LAGGER_SPEED_2 = 15
    CarrySystem:setNormalSpeed(NS)
    CarrySystem:setCarrySpeed(CS)
    CarrySystem:setLaggerSpeed(LAGGER_SPEED_1)
    CarrySystem:setLaggerCarrySpeed(LAGGER_SPEED_2)
    CarrySystem.speedToggled = false
    CarrySystem:setLaggerMode(0)
    CONFIG.STEAL_RANGE = 63
    autoTPDownHeight = 20
    speedMode = false
    laggerToggled = false
    laggerLevel = 1
    antiRagdollEnabled = false
    antiDieEnabled = false
    jumpEnabled = false
    medusaCounterEnabled = false
    batCounterEnabled = false
    batV2Engine = "Rival"
    autoBatEnabled = false
    batV2Enabled = false
    autoLeftEnabled = false
    autoRightEnabled = false
    antiLagEnabled = false
    autoTPDownEnabled = false
    uiLocked = false
    editModeEnabled = false
    CONFIG.AUTO_STEAL_ENABLED = false
    BAT_AIMBOT_SPEED = 58
    BAT_V2_SPEED = 58
    dropMode = 1
    stretchEnabled = false
    uiScaleValue = 100
    if mainUIScale then mainUIScale.Scale = 1 end
    if pbScale then pbScale.Scale = 1 end
    buttonScaleValue = 1.0
    applyButtonScale(1.0)
    espEnabled = false
    enemyLineEnabled = false
    destroyEnemyLine()
    mobileButtonsHidden = false
    applyMobileButtonsVisibility()
    currentWordIndex = 1
    ragdollTimerEnabled = false
    tpBatEnabled = false
    bodyLockEnabled = false
    bodyLockRange = 20

    selectedStealMode = "80"
    customStealPercent = 80
    autoGrabModule.setNormalRadius(63)
    autoGrabModule.setSemiRadius(10)
    autoGrabModule.setMode("80")
    currentAnimPack = "Off"
    stopAnimPack()

    headlessEnabled = false
    korbloxEnabled = false
    restoreVisualHeadless(LP.Character)
    restoreVisualKorblox(LP.Character)
    currentAccessoryPack = "Off"
    clearAllAccessories(LP.Character)
    setSwordSkin("Off")
    uiVisual.weaponSkins.sword, uiVisual.weaponSkins.medusa = "Off", "Off"
    uiVisual.weaponSkins.Start()
    uiVisual.weaponSkins.RefreshUI()
    if accSelectorLabel then accSelectorLabel.Text = "Off" end

    for key, val in pairs(DEFAULT_KB) do
        if KB[key] then
            KB[key].kb = val.kb
            KB[key].gp = val.gp
        end
    end

    pcall(function()
        if _ace_isfile(CONFIG_FILE) then
            local df = delfile or (syn and syn.delfile) or (getgenv and getgenv().delfile)
            if type(df) == "function" then df(CONFIG_FILE) end
        end
    end)

    resetFloatingPositions()
    forceResetUI()
    setSkyTheme("Off")
    updateProgressBarVisibility()
    refreshSpeedModeLabel()
    uiVisual.backgroundIndex = 1
    if uiVisual.refreshBackground then uiVisual.refreshBackground(false) end
    if uiVisual.refreshSkins then uiVisual.refreshSkins() end
    if uiVisual.refreshSliders then uiVisual.refreshSliders() end
    uiPreferences.visible = true
    uiPreferences.tab = "Moment"
    uiPreferences.scroll = {}
    if refreshUIPreferences then refreshUIPreferences() end

    _lastSavedJSON = nil

    if LP.Character then
        setupMovementAndIndicators(LP.Character)
    end

    _isResetting = false
    if not saveAllSettings() then error("No se pudieron guardar los ajustes restablecidos") end
end

function updateProgressBarVisibility()
    if pbFrame then
        pbFrame.Visible = true
        if not CONFIG.AUTO_STEAL_ENABLED then
            if progressFill then progressFill.Size = UDim2.new(0, 0, 1, 0) end
            if progressPct then progressPct.Text = "0%" end
            if progressStateLbl then progressStateLbl.Text = "IDLE" end
        end
    end
end

function applyShimmerToText(obj, speed)
    speed = speed or 0.8
    local grad = Instance.new("UIGradient", obj)
    grad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(80,80,80)),
        ColorSequenceKeypoint.new(0.3, Color3.fromRGB(200,200,200)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255,255,255)),
        ColorSequenceKeypoint.new(0.7, Color3.fromRGB(200,200,200)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(80,80,80))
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
    local COLUMNS = 3
    local orderMap = {
        DropBR = 0, AutoLeft = 1, AutoBat = 2, BatV2 = 3,
        AutoRight = 4, TpDown = 5, TpBat = 6, Carry = 7,
        Lagger1 = 8, Lagger2 = 9
    }
    local order = orderMap[btnName] or 0
    local row = math.floor(order / COLUMNS)
    local col = order % COLUMNS
    return col * (BTN_W + GAP), row * (BTN_H + GAP + 10)
end








local swordSkinConnections = {}
local swordRGBConnection = nil
local swordLastActivate = setmetatable({}, {__mode = "k"})
local swordLastMirroredUse = setmetatable({}, {__mode = "k"})
local swordOriginalVolumes = setmetatable({}, {__mode = "k"})
local SWORD_SKIN_ASSET_ID = "rbxassetid://18566246244"
local M4LWARE_SWORD_SOUND = "rbxassetid://5713085119"
local MINECRAFT_SWORD_SOUND = "rbxassetid://118575666646840"
local SWORD_POSITION_OFFSET = CFrame.new(-0.02, -0.52, -0.2)
local SWORD_ROTATION_OFFSET = CFrame.Angles(math.rad(45), math.rad(0), math.rad(5))
local SWORD_FINAL_SCALE = 2
local SWORD_COLORS = {
    ["Abyss Blue"] = Color3.fromRGB(0, 40, 150),
    ["Venom Green"] = Color3.fromRGB(20, 255, 50),
    ["Royal Gold"] = Color3.fromRGB(255, 200, 0),
    ["Velvet Rose"] = Color3.fromRGB(220, 20, 100),
    ["Crimson Night"] = Color3.fromRGB(90, 0, 20),
}
local SWORD_SKIN_SOUNDS = {
    Minecraft = MINECRAFT_SWORD_SOUND,
}
local cachedSwordVisualPart = nil
local cachedSwordSoundId = nil

function uiVisual.loadSwordAsset()
    if cachedSwordVisualPart then return true end
    if tick() < (uiVisual.swordAssetRetryAt or 0) then return false end
    uiVisual.swordAssetRetryAt = tick() + 2
pcall(function()
    local objects = game:GetObjects(SWORD_SKIN_ASSET_ID)
    if type(objects) == "table" and #objects > 0 then
        local model = objects[1]
        cachedSwordVisualPart = model:IsA("BasePart") and model or model:FindFirstChildWhichIsA("BasePart", true)
        local embeddedSound = model:FindFirstChildWhichIsA("Sound", true)
        if embeddedSound and embeddedSound.SoundId and embeddedSound.SoundId ~= "" then
            cachedSwordSoundId = embeddedSound.SoundId
        end
    end
end)
    return cachedSwordVisualPart ~= nil
end
uiVisual.loadSwordAsset()

local function setSwordPartColor(visual, color)
    if not visual or not color then return end
    visual.Color = color
    if visual:IsA("UnionOperation") then visual.UsePartColor = true end
    local sm = visual:FindFirstChildWhichIsA("SpecialMesh")
    if sm then sm.VertexColor = Vector3.new(color.R, color.G, color.B) end
end

local function clearSwordSkinVisual(tool)
    if not tool then return end
    local conns = swordSkinConnections[tool]
    if conns then
        if type(conns) == "table" then
            for _, conn in ipairs(conns) do pcall(function() conn:Disconnect() end) end
        else
            pcall(function() conns:Disconnect() end)
        end
        swordSkinConnections[tool] = nil
    end
    for _, d in ipairs(tool:GetDescendants()) do
        if d:IsA("Sound") and swordOriginalVolumes[d] ~= nil then
            pcall(function() d.Volume = swordOriginalVolumes[d] end)
        end
    end
    for _, name in ipairs({"LuckMinecraftSword", "LuckSwordAuraVisual"}) do
        local old = tool:FindFirstChild(name)
        if old then old:Destroy() end
    end
    local handle = tool:FindFirstChild("Handle")
    if handle and handle:GetAttribute("LuckSwordOldTransparency") ~= nil then
        handle.Transparency = handle:GetAttribute("LuckSwordOldTransparency")
        handle.LocalTransparencyModifier = handle:GetAttribute("LuckSwordOldLocalTransparency") or 0
        handle:SetAttribute("LuckSwordOldTransparency", nil)
        handle:SetAttribute("LuckSwordOldLocalTransparency", nil)
    end
end

local function prepareSwordHandle(tool)
    local handle = tool and tool:FindFirstChild("Handle")
    if not handle or not handle:IsA("BasePart") then return nil end
    if handle:GetAttribute("LuckSwordOldTransparency") == nil then
        handle:SetAttribute("LuckSwordOldTransparency", handle.Transparency)
        handle:SetAttribute("LuckSwordOldLocalTransparency", handle.LocalTransparencyModifier)
    end
    return handle
end

local function addSwordBlock(folder, handle, size, offset, color)
    local p = Instance.new("Part")
    p.Name = "Pixel"
    p.Size = size
    p.Color = color
    p.Material = Enum.Material.SmoothPlastic
    p.CanCollide = false
    p.CanTouch = false
    p.CanQuery = false
    p.Massless = true
    p.CastShadow = false
    p.CFrame = handle.CFrame * offset
    p.Parent = folder
    local weld = Instance.new("WeldConstraint")
    weld.Part0 = handle
    weld.Part1 = p
    weld.Parent = p
    return p
end

local function applyMinecraftSwordVisual(tool, handle)
    local folder = Instance.new("Folder")
    folder.Name = "LuckMinecraftSword"
    folder.Parent = tool
    local cyan = Color3.fromRGB(61, 214, 205)
    local light = Color3.fromRGB(112, 245, 232)
    local dark = Color3.fromRGB(32, 70, 68)
    local grip = Color3.fromRGB(72, 47, 32)
    addSwordBlock(folder, handle, Vector3.new(0.34, 0.34, 1.15), CFrame.new(0, 0, -0.42), cyan)
    addSwordBlock(folder, handle, Vector3.new(0.30, 0.30, 0.62), CFrame.new(0, 0, -1.25), light)
    addSwordBlock(folder, handle, Vector3.new(0.26, 0.26, 0.46), CFrame.new(0, 0, -1.78), cyan)
    addSwordBlock(folder, handle, Vector3.new(1.05, 0.22, 0.24), CFrame.new(0, 0, 0.25), dark)
    addSwordBlock(folder, handle, Vector3.new(0.24, 0.24, 0.82), CFrame.new(0, 0, 0.78), grip)
    addSwordBlock(folder, handle, Vector3.new(0.42, 0.32, 0.25), CFrame.new(0, 0, 1.30), dark)
end

local function applyAuraSwordVisual(tool, handle)
    if not cachedSwordVisualPart and not uiVisual.loadSwordAsset() then return false end
    local newVisual = cachedSwordVisualPart:Clone()
    newVisual.Transparency = 0
    newVisual.LocalTransparencyModifier = 0
    newVisual.Name = "LuckSwordAuraVisual"
    newVisual.CanCollide = false
    newVisual.CanTouch = false
    newVisual.CanQuery = false
    newVisual.Massless = true
    newVisual.Anchored = false
    local tempModel = Instance.new("Model")
    newVisual.Parent = tempModel
    tempModel.PrimaryPart = newVisual
    pcall(function() tempModel:ScaleTo(SWORD_FINAL_SCALE) end)
    newVisual.Parent = nil
    tempModel:Destroy()
    if currentSwordSkin == "RGB" then
        setSwordPartColor(newVisual, Color3.fromHSV((tick() % 3) / 3, 1, 1))
    elseif SWORD_COLORS[currentSwordSkin] then
        setSwordPartColor(newVisual, SWORD_COLORS[currentSwordSkin])
    end
    for _, child in ipairs(newVisual:GetChildren()) do
        if child:IsA("Weld") or child:IsA("WeldConstraint") then child:Destroy() end
    end
    for _, descendant in ipairs(newVisual:GetDescendants()) do
        if descendant:IsA("Sound") then descendant:Destroy() end
    end
    newVisual.CFrame = handle.CFrame * SWORD_POSITION_OFFSET * SWORD_ROTATION_OFFSET
    newVisual.Parent = tool
    local weld = Instance.new("WeldConstraint")
    weld.Part0 = handle
    weld.Part1 = newVisual
    weld.Parent = newVisual
    return true
end

local function playSwordSkinSound(tool, skinName)
    if currentSwordSkin == "Off" or skinName ~= currentSwordSkin then return end
    local handle = tool and tool:FindFirstChild("Handle")
    if not handle then return end
    local sound = Instance.new("Sound")
    sound.Name = "LuckSwordSkinSound"
    sound.SoundId = SWORD_SKIN_SOUNDS[skinName] or cachedSwordSoundId or M4LWARE_SWORD_SOUND
    sound.Volume = 1
    sound.Looped = false
    if sound.SoundId == M4LWARE_SWORD_SOUND then sound.TimePosition = 0.2 end
    sound.RollOffMaxDistance = 45
    sound.Parent = handle
    sound:Play()
    game:GetService("Debris"):AddItem(sound, 3)
end


local function isSwordNativeSwingSound(sound)
    local name = tostring(sound and sound.Name or ""):lower()
    return name:find("swing", 1, true) ~= nil
        or name:find("whoosh", 1, true) ~= nil
        or name:find("swoosh", 1, true) ~= nil
        or name:find("slash", 1, true) ~= nil
        or name:find("attack", 1, true) ~= nil
end

local function isSwordNativeHitSound(sound)
    local name = tostring(sound and sound.Name or ""):lower()
    return name:find("hit", 1, true) ~= nil
        or name:find("impact", 1, true) ~= nil
        or name:find("damage", 1, true) ~= nil
        or name:find("smack", 1, true) ~= nil
        or name:find("bonk", 1, true) ~= nil
        or name:find("contact", 1, true) ~= nil
end

local function bindSwordSwingWatcher(tool, skinName)
    local conns = {}

    local function hookSound(sound)
        if not sound or not sound:IsA("Sound") or sound.Name == "LuckSwordSkinSound" then return end
        if swordOriginalVolumes[sound] == nil then swordOriginalVolumes[sound] = sound.Volume end

        local function onPlay()
            if currentSwordSkin == "Off" or skinName ~= currentSwordSkin then return end

            if isSwordNativeHitSound(sound) then
                pcall(function()
                    sound.Volume = swordOriginalVolumes[sound] or sound.Volume
                end)
                return
            end

            local activatedAt = swordLastActivate[tool]
            if not activatedAt then return end
            local elapsed = os.clock() - activatedAt
            if elapsed < 0 or elapsed > 1.05 then return end

            if not isSwordNativeSwingSound(sound) then
                pcall(function()
                    sound.Volume = swordOriginalVolumes[sound] or sound.Volume
                end)
                return
            end

            pcall(function()
                sound.Volume = 0
                if sound.Playing then sound:Stop() end
            end)

            if swordLastMirroredUse[tool] ~= activatedAt then
                swordLastMirroredUse[tool] = activatedAt
                playSwordSkinSound(tool, skinName)
            end
        end

        local okPlayed, playedConn = pcall(function()
            return sound.Played:Connect(onPlay)
        end)
        if okPlayed and playedConn then table.insert(conns, playedConn) end

        table.insert(conns, sound:GetPropertyChangedSignal("Playing"):Connect(function()
            if sound.Playing then onPlay() end
        end))
    end

    table.insert(conns, tool.Activated:Connect(function()
        swordLastActivate[tool] = os.clock()
    end))

    for _, d in ipairs(tool:GetDescendants()) do
        if d:IsA("Sound") then hookSound(d) end
    end

    table.insert(conns, tool.DescendantAdded:Connect(function(d)
        if d:IsA("Sound") then
            task.defer(function()
                if d.Parent then hookSound(d) end
            end)
        end
    end))

    swordSkinConnections[tool] = conns
end

local function applySwordSkin(tool)
    if currentSwordSkin == "Off" or not tool or not tool:IsA("Tool") or not isBatTool(tool) then return end
    clearSwordSkinVisual(tool)
    local handle = prepareSwordHandle(tool)
    if not handle then return end
    local applied = false
    if currentSwordSkin == "Minecraft" then
        applyMinecraftSwordVisual(tool, handle)
        applied = true
    else
        applied = applyAuraSwordVisual(tool, handle)
    end
    if not applied then
        clearSwordSkinVisual(tool)
        return
    end
    handle.Transparency = 1
    handle.LocalTransparencyModifier = 1
    local skinAtBind = currentSwordSkin
    bindSwordSwingWatcher(tool, skinAtBind)
end

local function refreshSwordSkin()
    local trackedTools = {}
    for tool in pairs(swordSkinConnections) do table.insert(trackedTools, tool) end
    for _, tool in ipairs(trackedTools) do
        clearSwordSkinVisual(tool)
    end
    local function refreshContainer(container)
        if not container then return end
        for _, tool in ipairs(container:GetChildren()) do
            if tool:IsA("Tool") then
                clearSwordSkinVisual(tool)
                if currentSwordSkin ~= "Off" then applySwordSkin(tool) end
            end
        end
    end
    refreshContainer(LP.Character)
    refreshContainer(LP:FindFirstChildOfClass("Backpack"))
end

setSwordSkin = function(name)
    local valid = false
    for _, option in ipairs(SWORD_SKIN_ORDER) do
        if option == name then valid = true; break end
    end
    currentSwordSkin = valid and name or "Off"
    if currentSwordSkin ~= "Off" and uiVisual.weaponSkins.sword ~= "Off" then
        uiVisual.weaponSkins.Set("sword", "Off")
    end
    if swordSkinBtnRef then swordSkinBtnRef.Text = currentSwordSkin end
    refreshSwordSkin()
end

if swordRGBConnection then swordRGBConnection:Disconnect() end
swordRGBConnection = RunService.RenderStepped:Connect(function()
    if currentSwordSkin ~= "RGB" then return end
    local char = LP.Character
    local tool = char and char:FindFirstChildOfClass("Tool")
    local visual = tool and tool:FindFirstChild("LuckSwordAuraVisual")
    if visual and visual:IsA("BasePart") then
        setSwordPartColor(visual, Color3.fromHSV((tick() % 3) / 3, 1, 1))
    end
end)

LP.CharacterAdded:Connect(function(char)
    char.ChildAdded:Connect(function(child)
        if currentSwordSkin ~= "Off" and child:IsA("Tool") then task.defer(applySwordSkin, child) end
    end)
    task.delay(0.6, refreshSwordSkin)
end)

local backpackForSword = LP:FindFirstChildOfClass("Backpack") or LP:WaitForChild("Backpack", 5)
if backpackForSword then
    backpackForSword.ChildAdded:Connect(function(child)
        if currentSwordSkin ~= "Off" and child:IsA("Tool") then task.defer(applySwordSkin, child) end
    end)
end

-- Weapon skins from SELECTOR RIVAL; one controller owns visibility and retries.
;(function()
    local S = uiVisual.weaponSkins
    local records, connections, containers, templates = {}, {}, {}, {}
    local stopped, elapsed = true, 0
    local function connect(signal, callback, list)
        local connection = signal:Connect(callback)
        table.insert(list or connections, connection)
        return connection
    end
    local function disconnect(list)
        for _, connection in ipairs(list) do pcall(function() connection:Disconnect() end) end
        table.clear(list)
    end
    local function owned(object)
        while object do
            if object:GetAttribute("LuckWeaponSkin") then return true end
            if object:IsA("Tool") then break end
            object = object.Parent
        end
        return false
    end
    local function kindOf(tool)
        if not tool or not tool:IsA("Tool") then return nil end
        local name = tool.Name:lower()
        if name:find("medusa") or name:find("stone") or name:find("head") then return "medusa" end
        if isBatTool(tool) then return "sword" end
    end
    local function belongs(tool)
        return tool.Parent == LP.Character or tool.Parent == LP:FindFirstChildOfClass("Backpack")
    end
    local function handleOf(tool)
        local handle = tool:FindFirstChild("Handle") or tool:FindFirstChildWhichIsA("BasePart", true)
        if handle and handle:IsA("BasePart") and not owned(handle) then return handle end
    end
    local function restore(record)
        if record.visual then record.visual:Destroy(); record.visual = nil end
        for object, properties in pairs(record.original) do
            if object.Parent then
                for key, value in pairs(properties) do pcall(function() object[key] = value end) end
            end
        end
        record.original, record.parts, record.key, record.handle = {}, {}, nil, nil
    end
    local function hideOriginal(record)
        for _, object in ipairs(record.tool:GetDescendants()) do
            if not owned(object) then
                if object:IsA("BasePart") then
                    if not record.original[object] then
                        record.original[object] = {Transparency = object.Transparency,
                            LocalTransparencyModifier = object.LocalTransparencyModifier, CastShadow = object.CastShadow}
                    end
                    object.Transparency, object.LocalTransparencyModifier, object.CastShadow = 1, 1, false
                elseif object:IsA("Decal") or object:IsA("Texture") then
                    if not record.original[object] then record.original[object] = {Transparency = object.Transparency} end
                    object.Transparency = 1
                end
            end
        end
    end
    local function configure(part)
        part.Anchored, part.CanCollide, part.CanTouch, part.CanQuery = false, false, false, false
        part.Massless, part.CastShadow = true, false
        part.LocalTransparencyModifier = 0
        part.Transparency = part.Name == "HumanoidRootPart" and 1 or 0
    end
    local function weld(part, handle)
        local weld = Instance.new("WeldConstraint")
        weld.Part0, weld.Part1, weld.Parent = handle, part, part
    end
    local function block(parent, handle, name, size, offset, color, material, shape)
        local part = Instance.new("Part")
        part.Name, part.Size, part.Color = name, size, color
        part.Material, part.Shape = material or Enum.Material.Neon, shape or Enum.PartType.Block
        configure(part)
        part.CFrame, part.Parent = handle.CFrame * offset, parent
        weld(part, handle)
        return part
    end
    local function katana(folder, handle)
        block(folder, handle, "Handle2", Vector3.new(0.22,1,0.22), CFrame.new(0,-0.48,0), Color3.new(0.176471,0.176471,0.045), Enum.Material.Metal)
        local blade = block(folder, handle, "SharpParts", Vector3.new(0.18,2.4,0.12), CFrame.new(0,1.05,0), Color3.new(1,0.882353,0.196078))
        block(folder, handle, "WeaponPart", Vector3.new(0.3,2.7,0.08), CFrame.new(0.08,1.15,0), Color3.new(1,0.850980,0.156863))
        block(folder, handle, "GoldAccent", Vector3.new(0.5,0.12,0.08), CFrame.new(0,-0.28,0), Color3.new(1,0.843137,0))
        local top, bottom = Instance.new("Attachment", blade), Instance.new("Attachment", blade)
        top.Position, bottom.Position = Vector3.new(0,1.2,0), Vector3.new(0,-1.2,0)
        local trail = Instance.new("Trail", blade)
        trail.Attachment0, trail.Attachment1 = top, bottom
        trail.Color = ColorSequence.new(Color3.new(1,0.882353,0.196078), Color3.new(0.690196,0.509804,0))
        trail.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,0.35),NumberSequenceKeypoint.new(1,1)})
        trail.Lifetime, trail.LightEmission = 0.18, 0.55
        local particles = Instance.new("ParticleEmitter", blade)
        particles.Color = ColorSequence.new(Color3.new(1,0.850980,0.156863),Color3.new(1,0.882353,0.196078))
        particles.Texture = "rbxasset://textures/particles/sparkles_main.dds"
        particles.Rate, particles.LightEmission = 14, 0.55
        particles.Lifetime, particles.Speed = NumberRange.new(0.3,0.45), NumberRange.new(0.2,0.7)
        particles.SpreadAngle = Vector2.new(12,12)
        particles.Size = NumberSequence.new({NumberSequenceKeypoint.new(0,0.08),NumberSequenceKeypoint.new(1,0)})
    end
    local function bomb(folder, handle)
        local black, dark = Color3.fromRGB(12,12,15), Color3.fromRGB(95,8,12)
        local smooth = Enum.Material.SmoothPlastic
        block(folder,handle,"BombBody",Vector3.new(1.25,1.25,1.25),CFrame.new(),black,smooth,Enum.PartType.Ball)
        block(folder,handle,"BombBand",Vector3.new(1.32,0.18,1.32),CFrame.new(0,0.02,0),dark,smooth)
        block(folder,handle,"BombCore",Vector3.new(0.72,0.72,0.72),CFrame.new(0,0,-0.57),Color3.fromRGB(225,25,32),nil,Enum.PartType.Ball)
        block(folder,handle,"BombCap",Vector3.new(0.42,0.22,0.42),CFrame.new(0,0.73,0),dark,smooth)
        block(folder,handle,"BombFuse",Vector3.new(0.14,0.48,0.14),CFrame.new(0,1.03,0),Color3.fromRGB(255,150,35),nil,Enum.PartType.Cylinder)
        block(folder,handle,"BombSpark",Vector3.new(0.24,0.24,0.24),CFrame.new(0,1.34,0),Color3.fromRGB(255,235,100),nil,Enum.PartType.Ball)
    end
    local function medusa(folder, handle, choice)
        local skull = choice == "Skull"
        local part = block(folder, handle, "MainPart", Vector3.new(1,1,1),
            skull and CFrame.new(0,0.65,-0.4)*CFrame.Angles(math.rad(330),0,0)
                or CFrame.new(0,0,-0.8)*CFrame.Angles(math.rad(330),math.rad(180),0),
            Color3.new(1,1,1), Enum.Material.SmoothPlastic)
        local mesh = Instance.new("SpecialMesh", part)
        mesh.MeshType = Enum.MeshType.FileMesh
        mesh.MeshId = skull and "rbxassetid://2050312704" or "rbxassetid://430251413"
        mesh.TextureId = skull and "rbxassetid://2050313393" or "rbxassetid://435840335"
        mesh.Scale = skull and Vector3.new(1,1,1) or Vector3.new(0.01,0.01,0.01)
    end
    local function asset(folder, handle, choice)
        local id = choice == "Scythe" and "8699386664" or "14701192921"
        local template = templates[choice]
        if not template then
            local ok, objects = pcall(function() return game:GetObjects("rbxassetid://"..id) end)
            if not ok or not objects or not objects[1] then
                ok, objects = pcall(function() return {game:GetService("InsertService"):LoadAsset(tonumber(id))} end)
            end
            if not ok or not objects or not objects[1] then error("Skin asset unavailable") end
            template = objects[1]
            if not (template:IsA("BasePart") or template:FindFirstChildWhichIsA("BasePart",true)) then
                template:Destroy()
                error("Skin asset has no geometry")
            end
            templates[choice] = template
        end
        local model = Instance.new("Model", folder)
        local clone = template:Clone()
        clone.Parent = model
        local parts = {}
        for _, object in ipairs(model:GetDescendants()) do
            if object:IsA("LuaSourceContainer") or object:IsA("ScreenGui") or object:IsA("BillboardGui")
                or object:IsA("JointInstance") or object:IsA("WeldConstraint") then
                object:Destroy()
            elseif object:IsA("BasePart") then
                configure(object)
                table.insert(parts,object)
            end
        end
        if #parts == 0 then error("Skin asset has no geometry") end
        local _, size = model:GetBoundingBox()
        local longest = math.max(size.X,size.Y,size.Z)
        if longest > 0 then model:ScaleTo(math.clamp((choice == "Scythe" and 6 or 4)/longest,0.05,8)) end
        local _, bounds = model:GetBoundingBox()
        local orient = CFrame.new()
        if bounds.X > bounds.Y and bounds.X > bounds.Z then orient = CFrame.Angles(0,0,math.rad(90))
        elseif bounds.Z > bounds.Y and bounds.Z > bounds.X then orient = CFrame.Angles(math.rad(90),0,0) end
        local scythe = choice == "Scythe"
        model:PivotTo(handle.CFrame * (scythe and CFrame.new(0.09,-1,-0.8) or CFrame.new(0,-1,0))
            * orient * CFrame.Angles(0,math.rad(scythe and -90 or 180),0))
        for _, part in ipairs(parts) do weld(part,handle) end
        local gold = Color3.fromRGB(255,218,40)
        for _, object in ipairs(model:GetDescendants()) do
            if object:IsA("ParticleEmitter") or object:IsA("Trail") or object:IsA("Beam") then
                object.Color = ColorSequence.new(gold,Color3.fromRGB(142,100,0))
                object.Enabled, object.LightEmission = true, math.max(object.LightEmission,0.55)
            elseif object:IsA("PointLight") or object:IsA("SpotLight") or object:IsA("SurfaceLight") then
                object.Color, object.Enabled = gold, true
            elseif object:IsA("Fire") or object:IsA("Sparkles") or object:IsA("Smoke") then
                object.Color, object.Enabled = gold, true
                if object:IsA("Fire") then object.SecondaryColor = Color3.fromRGB(255,247,120) end
            elseif object:IsA("BasePart") then
                local color, name = object.Color, object.Name:lower()
                if (color.R > 0.38 and color.R > color.B*1.03 and color.G < 0.5)
                    or object.Material == Enum.Material.Neon or name:find("vfx") or name:find("glow") then object.Color = gold end
            end
        end
    end
    local function build(handle, kind, choice)
        local folder = Instance.new("Folder")
        folder.Name = "LuckWeaponSkin"
        folder:SetAttribute("LuckWeaponSkin",true)
        local ok, errorMessage = pcall(function()
            if kind == "sword" then
                if choice == "Katana" then katana(folder,handle) else asset(folder,handle,choice) end
            elseif choice == "Bomb" then bomb(folder,handle) else medusa(folder,handle,choice) end
            local failed = false
            ContentProvider:PreloadAsync({folder},function(_,status)
                if status == Enum.AssetFetchStatus.Failure or status == Enum.AssetFetchStatus.TimedOut then failed = true end
            end)
            if failed then error("Skin content not ready") end
        end)
        if not ok then folder:Destroy(); return nil, errorMessage end
        local parts = {}
        for _, part in ipairs(folder:GetDescendants()) do
            if part:IsA("BasePart") then table.insert(parts,{part = part, transparency = part.Transparency}) end
        end
        if #parts == 0 then folder:Destroy(); return nil end
        return folder, parts
    end
    local function keepVisible(record)
        if not record.visual or record.visual.Parent ~= record.tool then return false end
        for _, entry in ipairs(record.parts) do
            local part = entry.part
            if not part.Parent then return false end
            part.Transparency, part.LocalTransparencyModifier = entry.transparency, 0
        end
        return true
    end
    local function refreshLegacy(record)
        local tool = record.tool
        local visual = tool:FindFirstChild("LuckMinecraftSword") or tool:FindFirstChild("LuckSwordAuraVisual")
        if currentSwordSkin ~= "Off" and not visual then
            applySwordSkin(tool)
            visual = tool:FindFirstChild("LuckMinecraftSword") or tool:FindFirstChild("LuckSwordAuraVisual")
        end
        record.legacyParts = {}
        if visual then
            if visual:IsA("BasePart") then table.insert(record.legacyParts,visual) end
            for _, part in ipairs(visual:GetDescendants()) do
                if part:IsA("BasePart") then table.insert(record.legacyParts,part) end
            end
        end
    end
    function S.Sync(tool)
        local record = records[tool]
        if stopped or not record or record.busy or not belongs(tool) then return end
        local kind, choice = record.kind, S[record.kind]
        if choice == "Off" then
            if record.visual then restore(record) end
            if kind == "sword" then refreshLegacy(record) end
            return
        end
        local handle = handleOf(tool)
        if not handle then return end
        if record.key == choice and record.handle == handle and keepVisible(record) then
            hideOriginal(record)
            return
        end
        if os.clock() < record.retryAt then return end
        record.busy, record.retryAt = true, os.clock()+1
        local generation = S.generation
        task.spawn(function()
            local ok, visual, parts = pcall(build,handle,kind,choice)
            if not ok then visual = nil end
            if stopped or records[tool] ~= record or generation ~= S.generation
                or not belongs(tool) or handleOf(tool) ~= handle or S[kind] ~= choice then
                if visual then visual:Destroy() end
                record.busy = false
                return
            end
            if visual then
                restore(record)
                record.visual, record.parts, record.handle, record.key = visual, parts, handle, choice
                visual.Parent = tool
                hideOriginal(record)
                if kind == "sword" then
                    local slash = tool:FindFirstChild("Slash",true)
                    if slash and slash:IsA("Sound") then
                        record.original[slash] = {SoundId = slash.SoundId}
                        slash.SoundId = choice == "Ban Hammer" and "rbxassetid://137964779511233" or "rbxassetid://111808555599832"
                    end
                end
                keepVisible(record)
            end
            record.busy = false
        end)
    end
    local function watchTool(tool)
        local kind = kindOf(tool)
        if not kind then return end
        if not records[tool] then
            local record = {tool = tool,kind = kind,original = {},parts = {},legacyParts = {},connections = {},retryAt = 0}
            records[tool] = record
            local function changed()
                record.retryAt = 0
                task.defer(S.Sync,tool)
            end
            connect(tool.Equipped,changed,record.connections)
            connect(tool.Unequipped,changed,record.connections)
            connect(tool.DescendantAdded,function(object)
                if not owned(object) then changed() end
            end,record.connections)
        end
        S.Sync(tool)
    end
    local function watchContainer(container)
        if not container then return end
        if not containers[container] then
            containers[container] = true
            connect(container.ChildAdded,function(tool) task.defer(watchTool,tool) end)
        end
        for _, tool in ipairs(container:GetChildren()) do watchTool(tool) end
    end
    function S.Step()
        if stopped then return end
        watchContainer(LP.Character)
        watchContainer(LP:FindFirstChildOfClass("Backpack"))
        for tool, record in pairs(records) do
            if not belongs(tool) then
                restore(record)
                disconnect(record.connections)
                records[tool] = nil
            end
        end
    end
    function S.Render()
        if stopped then return end
        for _, record in pairs(records) do
            keepVisible(record)
            for _, part in ipairs(record.legacyParts) do
                if part.Parent then part.Transparency, part.LocalTransparencyModifier = 0, 0 end
            end
        end
    end
    function S.Start()
        if not stopped then S.Step(); return end
        stopped = false
        connect(LP.CharacterAdded,function(character) watchContainer(character) end)
        connect(LP.ChildAdded,function(child) if child:IsA("Backpack") then watchContainer(child) end end)
        connect(RunService.Heartbeat,function(dt)
            elapsed += dt
            if elapsed >= 0.5 then elapsed = 0; S.Step() end
        end)
        connect(RunService.RenderStepped,S.Render)
        S.Step()
    end
    function S.Stop()
        stopped = true
        S.generation += 1
        disconnect(connections)
        for _, record in pairs(records) do restore(record); disconnect(record.connections) end
        table.clear(records)
        table.clear(containers)
    end
    function S.RefreshUI()
        if S.swordButton then S.swordButton.Text = S.sword end
        if S.medusaButton then S.medusaButton.Text = S.medusa end
    end
    function S.Valid(kind, choice)
        for _, value in ipairs(S.options[kind]) do if choice == value then return true end end
        return false
    end
    function S.Set(kind, choice)
        if not S.options[kind] then return end
        S[kind] = S.Valid(kind,choice) and choice or "Off"
        S.generation += 1
        if kind == "sword" and S.sword ~= "Off" then setSwordSkin("Off") end
        for _, record in pairs(records) do
            record.retryAt = 0
            if record.kind == kind and S[kind] == "Off" then restore(record) end
        end
        S.RefreshUI()
        S.Start()
    end
end)()

local function createLuckMusicPlayer(hostGui)
-- ============================================================
--  🎵 SUREHUB VIDEOGRABADORA V6 🎵
--  Tema negro - Sin imagen de fondo
-- ============================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

local LP = Players.LocalPlayer

-- ============================================================
--  CANCIONES
-- ============================================================
local songs = {
    { title = "Doble presión Babyloc",            url = "https://files.catbox.moe/8pitzi.mp3", file = "surehub_doblepresion.mp3", soundName = "Surehub_DoblePresion" },
    { title = "Nadie Ta frío Laja",               url = "https://files.catbox.moe/ecc674.mp3", file = "surehub_nadietafrio.mp3", soundName = "Surehub_NadieTaFrio" },
    { title = "Otra amiga laja",                  url = "https://files.catbox.moe/l0qu4g.mp3",  file = "surehub_otraamiga.mp3",   soundName = "Surehub_OtraAmiga" },
    { title = "Cuántos Gramos Laja X Hades66",    url = "https://files.catbox.moe/uyapzl.mp3", file = "surehub_cuantosgramos.mp3", soundName = "Surehub_CuantosGramos" },
    { title = "Playa Babylocc",                   url = "https://files.catbox.moe/lb93h5.mp3", file = "surehub_playa.mp3",       soundName = "Surehub_Playa" },
    { title = "Moonlight XXXTENTACION",           url = "https://file.garden/amx-it5EVlEYRoDf/XXXTENTACION%20-%20MOONLIGHT%20(OFFICIAL%20MUSIC%20VIDEO).mp3", file = "surehub_moonlight.mp3", soundName = "Surehub_Moonlight" },
    { title = "Nevada YoungBoy",                  url = "https://files.catbox.moe/ysko1d.mp3", file = "surehub_nevada.mp3",      soundName = "Surehub_Nevada" },
    { title = "Make No Sense YoungBoy",           url = "https://file.garden/amx-it5EVlEYRoDf/YoungBoy%20Never%20Broke%20Again%20-%20Make%20No%20Sense%20%5BOfficial%20Music%20Video%5D.mp3", file = "surehub_makenosense.mp3", soundName = "Surehub_MakeNoSense" },
    { title = "Alaska Victor Mendivil y Hades66", url = "https://files.catbox.moe/1x4aqg.mp3", file = "surehub_alaska.mp3",      soundName = "Surehub_Alaska" },
    { title = "NIGHT AFTER NIGHT BABYLOCC",       url = "https://files.catbox.moe/wodxeu.mp3", file = "surehub_nightafternight.mp3", soundName = "Surehub_NightAfterNight" },
    { title = "LAGUNAS — Peso Pluma, Jasiel Nuñez", url = "https://file.garden/algLafWA1jk8WMfK/LAGUNAS_spotdown.org.mp3", file = "luck_bless_LuckJukebox_01_Lagunas.mp3", soundName = "LuckBless01LAGUNAS" },
    { title = "Misery Slowed + Reverb — A7AX", url = "https://file.garden/algLafWA1jk8WMfK/Misery%20-%20Remix%20Slowed%2BReverb_spotdown.org.mp3", file = "luck_bless_LuckJukebox_02_Misery.mp3", soundName = "LuckBless02MiserySlowedReverb" },
    { title = "Tusa — KAROL G, Nicki Minaj", url = "https://file.garden/algLafWA1jk8WMfK/Tusa_spotdown.org.mp3", file = "luck_bless_LuckJukebox_03_Tusa.mp3", soundName = "LuckBless03Tusa" },
    { title = "Orula — Victor Mendivil", url = "https://files.catbox.moe/v20ko9.mp3", file = "luck_bless_LuckJukebox_04_Orula.mp3", soundName = "LuckBless04Orula" },
    { title = "X.O.X.O — Pedro Calderón, D' La Crem", url = "https://files.catbox.moe/jghp0f.mp3", file = "luck_bless_M4LWAREJukebox_05_XOXO.mp3", soundName = "LuckBless05XOXO" },
    { title = "Beretta — El De Las R's", url = "https://file.garden/algLafWA1jk8WMfK/Beretta%20-%20video%20oficial(MP3_160K).mp3", file = "luck_bless_LuckJukebox_06_Beretta.mp3", soundName = "LuckBless06Beretta", startAt = 11 },
    { title = "Took Her To The O — King Von", url = "https://file.garden/algLafWA1jk8WMfK/King%20Von%20-%20Took%20Her%20To%20The%20O%20(Lyrics)(MP3_160K).mp3", file = "luck_bless_LuckJukebox_07_TookHerToTheO.mp3", soundName = "LuckBless07TookHerToTheO" },
    { title = "LAJA - NADIE TA FRIO — LAJA", url = "https://file.garden/algLafWA1jk8WMfK/LAJA%20-%20NADIE%20TA%20FRIO%20(Letra)(MP3_160K).mp3", file = "luck_bless_LuckJukebox_08_Laja.mp3", soundName = "LuckBless08LAJANADIETAFRIO" },
    { title = "HORA CERO — Myke Towers", url = "https://file.garden/algLafWA1jk8WMfK/Myke%20Towers%20-%20HORA%20CERO%20(Lyrics)(MP3_160K).mp3", file = "luck_bless_LuckJukebox_09_HoraCero.mp3", soundName = "LuckBless09HORACERO" },
    { title = "Bling Bling — Grupo Marca Registrada, Octavio Cuadras", url = "https://file.garden/algLafWA1jk8WMfK/Bling%20Bling_spotdown.org.mp3", file = "luck_bless_LuckJukebox_10_BlingBling.mp3", soundName = "LuckBless10BlingBling" },
    { title = "Lucid Dreams (Clean) — Juice WRLD", url = "https://file.garden/algLafWA1jk8WMfK/Lucid%20Dreams%20-%20Clean%20-%20Juice%20WRLD(MP3_160K).mp3", file = "luck_bless_LuckJukebox_11_LucidDreams.mp3", soundName = "LuckBless11LucidDreamsClean" },
    { title = "Un Pacto — Victor Mendivil, El Padrinito Toys", url = "https://file.garden/algLafWA1jk8WMfK/Un%20Pacto_spotdown.org.mp3", file = "luck_bless_LuckJukebox_12_UnPacto.mp3", soundName = "LuckBless12UnPacto" },
    { title = "La diabla — Xavi", url = "https://file.garden/algLafWA1jk8WMfK/La%20Diabla_spotdown.org.mp3", file = "luck_bless_LuckJukebox_13_LaDiabla.mp3", soundName = "LuckBless13Ladiabla" },
    { title = "Kamikaze — Natanael Cano, Uriel Gaxiola, Ganggy, Victor Mendivil", url = "https://file.garden/algLafWA1jk8WMfK/Kamikaze%20(feat.%20Victor%20Mendivil)_spotdown.org.mp3", file = "luck_bless_LuckJukebox_14_Kamikaze.mp3", soundName = "LuckBless14Kamikaze" },
    { title = "Triple lavada — Esau Ortiz, Luis R Conriquez, Oscar Maydon, Alemán, Victor Mendivil", url = "https://file.garden/algLafWA1jk8WMfK/Triple%20Lavada%20%28feat.%20Victor%20Mendivil%29%20-%20Remix_spotdown.org.mp3", file = "luck_bless_LuckJukebox_15_TripleLavada_v3.mp3", soundName = "LuckBless15Triplelavada" },
    { title = "Dopamina — Peso Pluma, Tito Double P", url = "https://file.garden/algLafWA1jk8WMfK/dopamina_spotdown.org.mp3", file = "luck_bless_LuckJukebox_16_Dopamina.mp3", soundName = "LuckBless16Dopamina" },
    { title = "You — Tiagz, Victor Mendivil", url = "https://file.garden/algLafWA1jk8WMfK/You_spotdown.org.mp3", file = "luck_bless_LuckJukebox_17_You.mp3", soundName = "LuckBless17You" },
    { title = "PRESIDENTE — Gabito Ballesteros, Natanael Cano, Luis R Conriquez, Neton Vega", url = "https://file.garden/algLafWA1jk8WMfK/PRESIDENTE_spotdown.org.mp3", file = "luck_bless_LuckJukebox_18_Presidente.mp3", soundName = "LuckBless18PRESIDENTE" },
    { title = "El Drip — Natanael Cano", url = "https://file.garden/algLafWA1jk8WMfK/El%20Drip_spotdown.org.mp3", file = "luck_bless_LuckJukebox_19_ElDrip.mp3", soundName = "LuckBless19ElDrip" },
    { title = "Por Mi Zona — La Santa Grifa", url = "https://file.garden/algLafWA1jk8WMfK/Por%20Mi%20Zona_spotdown.org.mp3", file = "luck_bless_LuckJukebox_20_PorMiZona.mp3", soundName = "LuckBless20PorMiZona" },
    { title = "Cachondos Session #1 — Kevin AMF, Victor Mendivil, Dani Flow, Sebastian Esquivel, Eugenio Esquivel, Tiagz, Los Esquivel", url = "https://file.garden/algLafWA1jk8WMfK/Cachondos%20Session%20%231%20(feat.%20Sebastian%20Esquivel%2C%20Eugenio%20Esquivel%2C%20Tiagz%20%26%20Los%20Esquivel)_spotdown.org.mp3", file = "luck_bless_LuckJukebox_21_CachondosSession1.mp3", soundName = "LuckBless21CachondosSession1" },
    { title = "Jacobo Grinberg — Victor Mendivil", url = "https://file.garden/algLafWA1jk8WMfK/Jacobo%20Grinberg_spotdown.org.mp3", file = "luck_bless_LuckJukebox_22_JacoboGrinberg.mp3", soundName = "LuckBless22JacoboGrinberg" },
    { title = "Punta Cana — Victor Mendivil, Kevin AMF", url = "https://file.garden/algLafWA1jk8WMfK/Punta%20Cana_spotdown.org.mp3", file = "luck_bless_LuckJukebox_23_PuntaCana.mp3", soundName = "LuckBless23PuntaCana" },
    { title = "King of Watches — Omar Camacho", url = "https://file.garden/algLafWA1jk8WMfK/King%20of%20Watches_spotdown.org%202.mp3", file = "luck_bless_LuckJukebox_24_KingOfWatchesOmar.mp3", soundName = "LuckBless24KingofWatches" },
    { title = "King of Watches — Victor Mendivil, Neton Vega", url = "https://file.garden/algLafWA1jk8WMfK/King%20of%20Watches_spotdown.org.mp3", file = "luck_bless_LuckJukebox_31_KingOfWatchesVictor.mp3", soundName = "LuckBless25KingofWatches" },
    { title = "Don Dimadon — Remp, Oscar Maydon, Victor Mendivil, Sintapia", url = "https://file.garden/algLafWA1jk8WMfK/Don%20Dimadon_spotdown.org.mp3", file = "luck_bless_LuckJukebox_25_DonDimadon.mp3", soundName = "LuckBless26DonDimadon" },
    { title = "Singapur (Remix) — El Alfa, Chencho Corleone, Farruko, Justin Quiles, Myke Towers", url = "https://file.garden/algLafWA1jk8WMfK/Singapur%20(Remix)_spotdown.org.mp3", file = "luck_bless_LuckJukebox_26_SingapurRemix.mp3", soundName = "LuckBless27SingapurRemix" },
    { title = "Without Me — Eminem", url = "https://file.garden/algLafWA1jk8WMfK/Without%20Me_spotdown.org.mp3", file = "luck_bless_LuckJukebox_27_WithoutMe.mp3", soundName = "LuckBless28WithoutMe" },
    { title = "3 AM — Jimmy Guzman, Omar Camacho", url = "https://file.garden/algLafWA1jk8WMfK/3%20AM_spotdown.org.mp3", file = "luck_bless_LuckJukebox_28_3AM.mp3", soundName = "LuckBless293AM" },
    { title = "STARGAZING — Travis Scott", url = "https://file.garden/algLafWA1jk8WMfK/STARGAZING_spotdown.org.mp3", file = "luck_bless_LuckJukebox_29_Stargazing.mp3", soundName = "LuckBless30STARGAZING" },
    { title = "Gané — Victor Mendivil, Gabito Ballesteros", url = "https://file.garden/algLafWA1jk8WMfK/Gane%CC%81_spotdown.org.mp3", file = "luck_bless_LuckJukebox_30_Gane.mp3", soundName = "LuckBless31Gan" },
    { title = "Te Lo Doy — Tiagz, El Malilla, El Bogueto", url = "https://file.garden/algLafWA1jk8WMfK/Te%20Lo%20Doy_spotdown.org.mp3", file = "luck_bless_LuckJukebox_32_TeLoDoy.mp3", soundName = "LuckBless32TeLoDoy" },
    { title = "Gramos — Jimmy Guzman", url = "https://file.garden/algLafWA1jk8WMfK/Gramos_spotdown.org.mp3", file = "luck_bless_LuckJukebox_33_Gramos.mp3", soundName = "LuckBless33Gramos" },
    { title = "GOET — Victor Mendivil", url = "https://file.garden/algLafWA1jk8WMfK/GOET_spotdown.org.mp3", file = "luck_bless_LuckJukebox_34_GOET.mp3", soundName = "LuckBless34GOET" },
    { title = "Mercenarios — Capo, Victor Mendivil", url = "https://file.garden/algLafWA1jk8WMfK/Mercenarios_spotdown.org.mp3", file = "luck_bless_LuckJukebox_35_Mercenarios.mp3", soundName = "LuckBless35Mercenarios" },
    { title = "Emparejé — Russo, Luis R Conriquez", url = "https://file.garden/algLafWA1jk8WMfK/Empareje%CC%81_spotdown.org.mp3", file = "luck_bless_LuckJukebox_36_Empareje.mp3", soundName = "LuckBless36Emparej" },
    { title = "squabble up — Kendrick Lamar", url = "https://file.garden/algLafWA1jk8WMfK/squabble%20up_spotdown.org.mp3", file = "luck_bless_LuckJukebox_37_SquabbleUp.mp3", soundName = "LuckBless37squabbleup" },
    { title = "ROSA PASTEL — Peso Pluma, Jasiel Nuñez", url = "https://file.garden/algLafWA1jk8WMfK/ROSA%20PASTEL_spotdown.org.mp3", file = "luck_bless_LuckJukebox_38_RosaPastel.mp3", soundName = "LuckBless38ROSAPASTEL" },
    { title = "LUNA — Peso Pluma, Junior H", url = "https://file.garden/algLafWA1jk8WMfK/LUNA_spotdown.org.mp3", file = "luck_bless_LuckJukebox_39_Luna.mp3", soundName = "LuckBless39LUNA" },
    { title = "NUEVA VIDA — Peso Pluma", url = "https://file.garden/algLafWA1jk8WMfK/NUEVA%20VIDA_spotdown.org.mp3", file = "luck_bless_LuckJukebox_40_NuevaVida.mp3", soundName = "LuckBless40NUEVAVIDA" },
    { title = "Juan Martha — La Original Banda El Limón de Salvador Lizárraga, Julio Preciado", url = "https://file.garden/algLafWA1jk8WMfK/Juan%20Martha_spotdown.org.mp3", file = "luck_bless_LuckJukebox_41_JuanMartha.mp3", soundName = "LuckBless41JuanMartha" },
    { title = "Rojo Vivo — Jesus Parra", url = "https://file.garden/algLafWA1jk8WMfK/Rojo%20Vivo_spotdown.org.mp3", file = "luck_bless_LuckJukebox_42_RojoVivo.mp3", soundName = "LuckBless42RojoVivo" },
    { title = "Vuelvo Mejor - Remix — NTG, Arcángel", url = "https://file.garden/algLafWA1jk8WMfK/Vuelvo%20Mejor%20-%20Remix_spotdown.org.mp3", file = "luck_bless_LuckJukebox_43_VuelvoMejorRemix.mp3", soundName = "LuckBless43VuelvoMejorRemix" },
    { title = "DEMBOW BÉLICO — Tito Double P, Joel De La P, Luis R Conriquez", url = "https://file.garden/algLafWA1jk8WMfK/DEMBOW%20BE%CC%81LICO_spotdown.org.mp3", file = "luck_bless_LuckJukebox_44_DembowBelico.mp3", soundName = "LuckBless44DEMBOWBLICO" },
    { title = "No Nací Para Caerle Bien — La Santa Grifa", url = "https://file.garden/algLafWA1jk8WMfK/No%20Naci%CC%81%20Para%20Caerle%20Bien_spotdown.org.mp3", file = "luck_bless_LuckJukebox_45_NoNaciParaCaerleBien.mp3", soundName = "LuckBless45NoNacParaCaerleBien" },
    { title = "Alaska — Victor Mendivil, Hades66", url = "https://file.garden/algLafWA1jk8WMfK/Alaska_spotdown.org.mp3", file = "luck_bless_LuckJukebox_46_Alaska.mp3", soundName = "LuckBless46Alaska" },
    { title = "Tony Montana — Victor Mendivil, Yng Lvcas", url = "https://file.garden/algLafWA1jk8WMfK/Tony%20Montana_spotdown.org.mp3", file = "luck_bless_LuckJukebox_47_TonyMontana.mp3", soundName = "LuckBless47TonyMontana" },
    { title = "Amnesia — La Santa Grifa", url = "https://file.garden/algLafWA1jk8WMfK/Amnesia_spotdown.org.mp3", file = "luck_bless_LuckJukebox_48_Amnesia.mp3", soundName = "LuckBless48Amnesia" },
    { title = "Mal Ejemplo — La Santa Grifa", url = "https://file.garden/algLafWA1jk8WMfK/Mal%20Ejemplo_spotdown.org.mp3", file = "luck_bless_LuckJukebox_49_MalEjemplo.mp3", soundName = "LuckBless49MalEjemplo" },
    { title = "Cholo 2 — Victor Mendivil, Eladio Carrion", url = "https://file.garden/algLafWA1jk8WMfK/Cholo%202_spotdown.org.mp3", file = "luck_bless_LuckJukebox_50_Cholo2.mp3", soundName = "LuckBless50Cholo2" },
    { title = "OLIVIA LA FLAKA — Natanael Cano, Tito Double P, Victor Mendivil, Ovi", url = "https://file.garden/algLafWA1jk8WMfK/SpotiDownloader.com%20-%20OLIVIA%20LA%20FLAKA%20-%20Natanael%20Cano.mp3", file = "luck_bless_LuckJukebox_51_OliviaLaFlaka.mp3", soundName = "LuckBless51OLIVIALAFLAKA" },
    { title = "redrum — 21 Savage", url = "https://file.garden/algLafWA1jk8WMfK/redrum_spotdown.org%202.mp3", file = "luck_bless_Bless_Redrum.mp3", soundName = "LuckBless52redrum" },
    { title = "Paris Hilton — $HUPE, Victor Mendivil", url = "https://file.garden/algLafWA1jk8WMfK/Paris%20Hilton_spotdown.org.mp3", file = "luck_bless_Bless_ParisHilton.mp3", soundName = "LuckBless53ParisHilton" },
    { title = "Dandy Hats — El Rabbanito", url = "https://file.garden/algLafWA1jk8WMfK/Dandy%20Hats_spotdown.org.mp3", file = "luck_bless_Bless_DandyHats.mp3", soundName = "LuckBless54DandyHats" },
    { title = "Mi Terre CLN — Fuerza Regida, Juanpa Salazar", url = "https://file.garden/algLafWA1jk8WMfK/Mi%20Terre%20CLN_spotdown.org.mp3", file = "luck_bless_Bless_MiTerreCLN.mp3", soundName = "LuckBless55MiTerreCLN" },
    { title = "Michael Myers Halloween Theme (Piano Version)", url = "https://file.garden/algLafWA1jk8WMfK/Michael%20Myers%20Halloween%20Theme%20Song%20(Piano%20Version)_spotdown.org.mp3", file = "luck_bless_halloween_theme.mp3", soundName = "LuckBlessHalloween1" },
    { title = "Tuff Song", url = "https://files.catbox.moe/rvf2vy.mp3", file = "luck_mk_cle_duels_tuffsong.mp3", soundName = "LuckMK01TuffSong" },
    { title = "orula", url = "https://files.catbox.moe/v20ko9.mp3", file = "luck_mk_cle_duels_orula.mp3", soundName = "LuckMK02orula" },
    { title = "X.O.X.O", url = "https://files.catbox.moe/jghp0f.mp3", file = "luck_mk_cle_duels_xoxo.mp3", soundName = "LuckMK03XOXO" },
    { title = "beretta", url = "https://file.garden/algLafWA1jk8WMfK/Beretta%20-%20video%20oficial(MP3_160K).mp3", file = "luck_mk_cle_duels_beretta.mp3", soundName = "LuckMK04beretta", startAt = 10 },
    { title = "to the O", url = "https://file.garden/algLafWA1jk8WMfK/King%20Von%20-%20Took%20Her%20To%20The%20O%20(Lyrics)(MP3_160K).mp3", file = "luck_mk_cle_duels_to_the_o.mp3", soundName = "LuckMK05totheO" },
    { title = "LAJA", url = "https://file.garden/algLafWA1jk8WMfK/LAJA%20-%20NADIE%20TA%20FRIO%20(Letra)(MP3_160K).mp3", file = "luck_mk_cle_duels_laja.mp3", soundName = "LuckMK06LAJA" },
    { title = "HORA 0", url = "https://file.garden/algLafWA1jk8WMfK/Myke%20Towers%20-%20HORA%20CERO%20(Lyrics)(MP3_160K).mp3", file = "luck_mk_cle_duels_hora_0.mp3", soundName = "LuckMK07HORA0" },
    { title = "Lucid Dreams", url = "https://file.garden/algLafWA1jk8WMfK/Lucid%20Dreams%20-%20Clean%20-%20Juice%20WRLD(MP3_160K).mp3", file = "luck_mk_cle_duels_lucid_dreams.mp3", soundName = "LuckMK08LucidDreams" },
    { title = "El corrido del 30", url = "https://files.catbox.moe/pf9kd9.mp3", file = "luck_mk_blackstar_corrido_del_30.mp3", soundName = "LuckMK09Elcorridodel30" },
    { title = "WARE", url = "https://files.catbox.moe/p2pp91.mp3", file = "luck_mk_blackstar_ware.mp3", soundName = "LuckMK10WARE" },
    { title = "El Hijo del 7", url = "https://files.catbox.moe/wpbab3.mp3", file = "luck_mk_blackstar_el_hijo_del_7.mp3", soundName = "LuckMK11ElHijodel7" },
    { title = "WOW", url = "https://files.catbox.moe/14rdtj.mp3", file = "luck_mk_blackstar_wow.mp3", soundName = "LuckMK12WOW" },
    { title = "el de la R", url = "https://files.catbox.moe/u67vx5.mp3", file = "luck_mk_blackstar_el_de_la_r.mp3", soundName = "LuckMK13eldelaR" },
    { title = "EL CHIRICUAZO", url = "https://files.catbox.moe/va3lhi.mp3", file = "luck_mk_blackstar_el_chiricuazo.mp3", soundName = "LuckMK14ELCHIRICUAZO" },
    { title = "El Maestro", url = "https://files.catbox.moe/bmjsah.mp3", file = "luck_mk_blackstar_el_maestro.mp3", soundName = "LuckMK15ElMaestro" },
    { title = "Seteadora", url = "https://files.catbox.moe/94olvv.mp3", file = "luck_mk_blackstar_seteadora.mp3", soundName = "LuckMK16Seteadora" },
    { title = "El Ondeado V2", url = "https://files.catbox.moe/4lqp91.mp3", file = "luck_mk_blackstar_el_ondeado_v2.mp3", soundName = "LuckMK17ElOndeadoV2" },
    { title = "Audio FC8602B80B", assetId = "rbxassetid://FC8602B80B", soundName = "LuckMK18AudioFC8602B80B" },
    { title = "Audio 723CEF61B0", assetId = "rbxassetid://723CEF61B0", soundName = "LuckMK19Audio723CEF61B0" },
    { title = "Intro MK — Jesse Pinkman", url = "https://file.garden/algLafWA1jk8WMfK/Jesse%20Pinkman_spotdown.org.mp3", file = "LuckIntro_JessePinkman.mp3", soundName = "LuckMKIntro1", startAt = 11 },
}

-- ============================================================
--  UTILIDADES
-- ============================================================
local assetFunction = getcustomasset or getsynasset
local songParent = CoreGui

local function fileExists(path)
    if type(isfile) ~= "function" then return false end
    local ok, e = pcall(isfile, path)
    return ok and e == true
end

local function validAudio(data)
    if type(data) ~= "string" or #data < 2048 then return false end
    local h = data:sub(1, 256):lower()
    return not (h:find("<html", 1, true) or h:find("<!doctype", 1, true)
        or h:find("access denied", 1, true) or h:find("not found", 1, true)
        or h:find("error", 1, true))
end

local function downloadAudio(url, path)
    if type(writefile) ~= "function" then return false, "writefile no disponible" end
    local data, lastErr
    local req = request or http_request or (syn and syn.request) or (fluxus and fluxus.request)
    if type(req) == "function" then
        local ok, resp = pcall(req, { Url = url, Method = "GET", Headers = { ["User-Agent"] = "Mozilla/5.0" } })
        if ok and type(resp) == "table" then
            local code = tonumber(resp.StatusCode or resp.Status or resp.status_code) or 0
            local body = resp.Body or resp.body
            if (code == 0 or (code >= 200 and code < 300)) and validAudio(body) then data = body
            else lastErr = "HTTP " .. tostring(code) end
        elseif not ok then lastErr = tostring(resp) end
    end
    if not data then
        local ok, res = pcall(function() return game:HttpGet(url, true) end)
        if ok and validAudio(res) then data = res
        elseif not ok then lastErr = tostring(res)
        elseif not lastErr then lastErr = "MP3 inválido" end
    end
    if not data then return false, lastErr or "descarga fallida" end
    local ok, err = pcall(writefile, path, data)
    if not ok then return false, tostring(err) end
    return true
end

-- ============================================================
--  ESTADO
-- ============================================================
local Player = { sounds = {}, endedConnections = {}, currentIndex = nil, isPlaying = false, isPaused = false, volume = musicPlayerVolume or 0.75, loop = musicPlayerLoop == true, playbackToken = 0, advancingToken = nil }

local function createSoundInstance(song)
    local assetId = type(song.assetId) == "string" and song.assetId or nil
    if not assetId then
        if type(assetFunction) ~= "function" or type(song.file) ~= "string" then return nil end
        local ok, resolvedAssetId = pcall(assetFunction, song.file)
        if not ok or type(resolvedAssetId) ~= "string" or resolvedAssetId == "" then return nil end
        assetId = resolvedAssetId
    end
    if Player.sounds[song.soundName] then
        pcall(function() Player.sounds[song.soundName]:Destroy() end)
    end
    local snd = Instance.new("Sound")
    snd.Name = song.soundName
    snd.SoundId = assetId
    snd.Volume = Player.volume
    snd.Looped = Player.loop
    snd.Parent = songParent
    Player.sounds[song.soundName] = snd
    return snd
end

local function prepareSong(song, cb)
    if Player.sounds[song.soundName] and Player.sounds[song.soundName].Parent then
        if cb then cb(true) end
        return
    end
    createSoundInstance(song)
    if not Player.sounds[song.soundName] then
        local ok = type(song.url) == "string" and type(song.file) == "string"
            and downloadAudio(song.url, song.file) or false
        if not ok then
            if cb then cb(false) end
            return
        end
        if not createSoundInstance(song) then
            if cb then cb(false) end
            return
        end
    end
    if cb then cb(true) end
end

local function stopAll()
    Player.playbackToken += 1
    Player.advancingToken = nil
    for sound, connection in pairs(Player.endedConnections) do
        pcall(function() connection:Disconnect() end)
        Player.endedConnections[sound] = nil
    end
    for _, s in pairs(Player.sounds) do
        pcall(function() s:Stop(); s.TimePosition = 0 end)
    end
    Player.isPlaying = false
    Player.isPaused = false
end

local UI = {}

local nextSong
local function advanceEndedSong(index, token)
    if Player.currentIndex ~= index or Player.playbackToken ~= token
        or Player.loop or Player.isPaused or not Player.isPlaying
        or Player.advancingToken == token then
        return
    end
    Player.advancingToken = token
    Player.isPlaying = false
    if UI.updatePlayIcon then UI.updatePlayIcon(false) end
    task.defer(function()
        if Player.currentIndex == index and Player.playbackToken == token
            and not Player.loop and not Player.isPaused and Player.advancingToken == token
            and nextSong then
            nextSong()
        end
    end)
end

local function playSong(index)
    if index < 1 or index > #songs then return end
    local song = songs[index]
    stopAll()
    Player.currentIndex = index
    local playToken = Player.playbackToken
    if UI.updateTitle then UI.updateTitle(index, song) end
    prepareSong(song, function(ok)
        if not ok or Player.playbackToken ~= playToken or Player.currentIndex ~= index then return end
        local snd = Player.sounds[song.soundName]
        if snd then
            snd.TimePosition = 0
            snd.Looped = Player.loop
            local endedConnection = Player.endedConnections[snd]
            if endedConnection then pcall(function() endedConnection:Disconnect() end) end
            Player.endedConnections[snd] = snd.Ended:Connect(function()
                advanceEndedSong(index, playToken)
            end)
            snd:Play()
            local startAt = math.max(0, tonumber(song.startAt) or 0)
            if startAt > 0 then
                task.spawn(function()
                    local deadline = os.clock() + 3
                    while snd.Parent and not snd.IsLoaded and os.clock() < deadline do task.wait(0.05) end
                    if snd.Parent and Player.currentIndex == index and Player.playbackToken == playToken then
                        pcall(function() snd.TimePosition = startAt end)
                    end
                end)
            end
            Player.isPlaying = true
            Player.isPaused = false
            Player.advancingToken = nil
            musicPlayerIndex = index
            if type(saveAllSettings) == "function" then pcall(saveAllSettings) end
            if UI.updatePlayIcon then UI.updatePlayIcon(true) end
        end
    end)
end

local function pauseSong()
    if not Player.currentIndex then return end
    local snd = Player.sounds[songs[Player.currentIndex].soundName]
    if snd and snd.IsPlaying then
        snd:Pause()
        Player.isPaused = true
        Player.isPlaying = false
        if UI.updatePlayIcon then UI.updatePlayIcon(false) end
    end
end

local function resumeSong()
    if not Player.currentIndex then return end
    local snd = Player.sounds[songs[Player.currentIndex].soundName]
    if snd and not snd.IsPlaying then
        snd:Resume()
        Player.isPaused = false
        Player.isPlaying = true
        if UI.updatePlayIcon then UI.updatePlayIcon(true) end
    end
end

local function togglePlayPause()
    if Player.isPlaying then pauseSong()
    elseif Player.isPaused then resumeSong()
    elseif Player.currentIndex then playSong(Player.currentIndex)
    else playSong(1) end
end

nextSong = function()
    if not Player.currentIndex then playSong(1); return end
    local n = Player.currentIndex + 1
    if n > #songs then n = 1 end
    playSong(n)
end

local function prevSong()
    if not Player.currentIndex then playSong(1); return end
    local p = Player.currentIndex - 1
    if p < 1 then p = #songs end
    playSong(p)
end

local function setVolume(v)
    Player.volume = math.clamp(v, 0, 1)
    musicPlayerVolume = Player.volume
    for _, s in pairs(Player.sounds) do
        pcall(function() s.Volume = Player.volume end)
    end
    if type(saveAllSettings) == "function" then pcall(saveAllSettings) end
end

local function setLoop(state)
    Player.loop = state == true
    musicPlayerLoop = Player.loop
    if Player.currentIndex then
        local snd = Player.sounds[songs[Player.currentIndex].soundName]
        if snd then snd.Looped = Player.loop end
    end
    if type(saveAllSettings) == "function" then pcall(saveAllSettings) end
end

-- ============================================================
--  UI  (TEMA NEGRO)
-- ============================================================
local gui = hostGui
local overlay, ctrlBar, listPanel
local openTrigger = nil
local outsideConnection = nil
local autoNextConnection = nil

-- Paleta negra
local BLACK       = Color3.fromRGB(0, 0, 0)
local BLACK_SOFT  = Color3.fromRGB(18, 18, 18)
local BLACK_MID   = Color3.fromRGB(30, 30, 30)
local BORDER      = Color3.fromRGB(60, 60, 60)
local WHITE       = Color3.fromRGB(255, 255, 255)
local GRAY        = Color3.fromRGB(200, 200, 200)

local function buildUI()
    -- OVERLAY (fondo negro, SIN imagen)
    overlay = Instance.new("Frame", gui)
    overlay.Name = "Overlay"
    overlay.Size = UDim2.new(0, 400, 0, 70)
    overlay.Position = UDim2.new(0.5, -200, 0.72, 0)
    overlay.BackgroundColor3 = BLACK_SOFT
    overlay.BackgroundTransparency = 0.1
    overlay.BorderSizePixel = 0
    overlay.Visible = false
    overlay.ZIndex = 50
    overlay.ClipsDescendants = true
    Instance.new("UICorner", overlay).CornerRadius = UDim.new(0, 35)

    local ovStroke = Instance.new("UIStroke", overlay)
    ovStroke.Color = BORDER
    ovStroke.Thickness = 1.8
    ovStroke.Transparency = 0.2
    ovStroke.ZIndex = 60

    -- FLECHA IZQUIERDA
    local leftArrow = Instance.new("TextButton", overlay)
    leftArrow.Size = UDim2.new(0, 52, 0, 52)
    leftArrow.Position = UDim2.new(0, 9, 0.5, -26)
    leftArrow.BackgroundColor3 = BLACK_MID
    leftArrow.BackgroundTransparency = 0.15
    leftArrow.BorderSizePixel = 0
    leftArrow.Text = "◀"
    leftArrow.TextColor3 = WHITE
    leftArrow.Font = Enum.Font.GothamBlack
    leftArrow.TextSize = 22
    leftArrow.AutoButtonColor = false
    leftArrow.Active = true
    leftArrow.ZIndex = 55
    Instance.new("UICorner", leftArrow).CornerRadius = UDim.new(1, 0)
    local laStroke = Instance.new("UIStroke", leftArrow)
    laStroke.Color = BORDER
    laStroke.Thickness = 1.5
    laStroke.Transparency = 0.3

    leftArrow.MouseEnter:Connect(function()
        TS:Create(leftArrow, TweenInfo.new(0.12), { BackgroundColor3 = BLACK, BackgroundTransparency = 0 }):Play()
    end)
    leftArrow.MouseLeave:Connect(function()
        TS:Create(leftArrow, TweenInfo.new(0.12), { BackgroundColor3 = BLACK_MID, BackgroundTransparency = 0.15 }):Play()
    end)
    leftArrow.MouseButton1Click:Connect(function() prevSong() end)

    -- FLECHA DERECHA
    local rightArrow = Instance.new("TextButton", overlay)
    rightArrow.Size = UDim2.new(0, 52, 0, 52)
    rightArrow.Position = UDim2.new(1, -61, 0.5, -26)
    rightArrow.BackgroundColor3 = BLACK_MID
    rightArrow.BackgroundTransparency = 0.15
    rightArrow.BorderSizePixel = 0
    rightArrow.Text = "▶"
    rightArrow.TextColor3 = WHITE
    rightArrow.Font = Enum.Font.GothamBlack
    rightArrow.TextSize = 22
    rightArrow.AutoButtonColor = false
    rightArrow.Active = true
    rightArrow.ZIndex = 55
    Instance.new("UICorner", rightArrow).CornerRadius = UDim.new(1, 0)
    local raStroke = Instance.new("UIStroke", rightArrow)
    raStroke.Color = BORDER
    raStroke.Thickness = 1.5
    raStroke.Transparency = 0.3

    rightArrow.MouseEnter:Connect(function()
        TS:Create(rightArrow, TweenInfo.new(0.12), { BackgroundColor3 = BLACK, BackgroundTransparency = 0 }):Play()
    end)
    rightArrow.MouseLeave:Connect(function()
        TS:Create(rightArrow, TweenInfo.new(0.12), { BackgroundColor3 = BLACK_MID, BackgroundTransparency = 0.15 }):Play()
    end)
    rightArrow.MouseButton1Click:Connect(function() nextSong() end)

    -- INFO CENTRAL
    local centerInfo = Instance.new("Frame", overlay)
    centerInfo.Size = UDim2.new(1, -130, 1, 0)
    centerInfo.Position = UDim2.new(0, 65, 0, 0)
    centerInfo.BackgroundTransparency = 1
    centerInfo.ZIndex = 56

    local titleLbl = Instance.new("TextLabel", centerInfo)
    titleLbl.Name = "Title"
    titleLbl.Size = UDim2.new(1, -6, 0, 28)
    titleLbl.Position = UDim2.new(0, 3, 0, 12)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Text = "Selecciona una canción"
    titleLbl.TextColor3 = WHITE
    titleLbl.Font = Enum.Font.GothamBlack
    titleLbl.TextSize = 15
    titleLbl.TextWrapped = true
    titleLbl.TextXAlignment = Enum.TextXAlignment.Center
    titleLbl.TextYAlignment = Enum.TextYAlignment.Center
    titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
    titleLbl.TextStrokeTransparency = 0.4
    titleLbl.TextStrokeColor3 = BLACK
    titleLbl.ZIndex = 57

    local counterLbl = Instance.new("TextLabel", centerInfo)
    counterLbl.Name = "Counter"
    counterLbl.Size = UDim2.new(1, 0, 0, 14)
    counterLbl.Position = UDim2.new(0, 0, 1, -18)
    counterLbl.BackgroundTransparency = 1
    counterLbl.Text = "— / " .. #songs
    counterLbl.TextColor3 = GRAY
    counterLbl.Font = Enum.Font.GothamBold
    counterLbl.TextSize = 10
    counterLbl.TextStrokeTransparency = 0.5
    counterLbl.TextStrokeColor3 = BLACK
    counterLbl.ZIndex = 57

    -- BARRA DE CONTROLES
    ctrlBar = Instance.new("Frame", gui)
    ctrlBar.Name = "CtrlBar"
    ctrlBar.Size = UDim2.new(0, 400, 0, 34)
    ctrlBar.Position = UDim2.new(0.5, -200, 0.72, 78)
    ctrlBar.BackgroundColor3 = BLACK_SOFT
    ctrlBar.BackgroundTransparency = 0.1
    ctrlBar.BorderSizePixel = 0
    ctrlBar.Visible = false
    ctrlBar.ZIndex = 50
    Instance.new("UICorner", ctrlBar).CornerRadius = UDim.new(0, 12)
    local cbStroke = Instance.new("UIStroke", ctrlBar)
    cbStroke.Color = BORDER
    cbStroke.Thickness = 1.3
    cbStroke.Transparency = 0.3

    local cbLayout = Instance.new("UIListLayout", ctrlBar)
    cbLayout.FillDirection = Enum.FillDirection.Horizontal
    cbLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    cbLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    cbLayout.Padding = UDim.new(0, 4)

    local function mkCtrlBtn(txt, w, cb)
        local b = Instance.new("TextButton", ctrlBar)
        b.Size = UDim2.new(0, w, 0, 26)
        b.BackgroundColor3 = BLACK_MID
        b.BorderSizePixel = 0
        b.Text = txt
        b.TextColor3 = WHITE
        b.Font = Enum.Font.GothamBold
        b.TextSize = 11
        b.AutoButtonColor = false
        b.Active = true
        b.ZIndex = 55
        Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
        local s = Instance.new("UIStroke", b)
        s.Color = BORDER
        s.Thickness = 1
        s.Transparency = 0.4
        b.MouseEnter:Connect(function()
            TS:Create(b, TweenInfo.new(0.1), { BackgroundColor3 = BLACK }):Play()
        end)
        b.MouseLeave:Connect(function()
            TS:Create(b, TweenInfo.new(0.1), { BackgroundColor3 = BLACK_MID }):Play()
        end)
        b.MouseButton1Click:Connect(cb)
        return b
    end

    local playPauseBtn = mkCtrlBtn("▶", 34, function() togglePlayPause() end)
    local loopBtn
    local function updateLoopVisual(state)
        if not loopBtn then return end
        state = state == nil and Player.loop or state
        loopBtn.BackgroundColor3 = state and WHITE or BLACK_MID
        loopBtn.TextColor3 = state and BLACK or WHITE
    end
    UI.updateLoopVisual = updateLoopVisual
    loopBtn = mkCtrlBtn("🔁", 34, function()
        setLoop(not Player.loop)
        updateLoopVisual()
    end)
    updateLoopVisual()
    mkCtrlBtn("🔉", 34, function() setVolume(Player.volume - 0.1) end)
    mkCtrlBtn("🔊", 34, function() setVolume(Player.volume + 0.1) end)
    mkCtrlBtn("📋", 34, function()
        UI.listPanel.Visible = not UI.listPanel.Visible
    end)
    mkCtrlBtn("✖", 34, function()
        if UI.close then UI.close() end
    end)

    -- PANEL DE LISTA
    listPanel = Instance.new("Frame", gui)
    listPanel.Name = "ListPanel"
    listPanel.Size = UDim2.new(0, 400, 0, 280)
    listPanel.Position = UDim2.new(0.5, -200, 0.72, -290)
    listPanel.BackgroundColor3 = BLACK_SOFT
    listPanel.BackgroundTransparency = 0.05
    listPanel.BorderSizePixel = 0
    listPanel.Visible = false
    listPanel.ZIndex = 50
    Instance.new("UICorner", listPanel).CornerRadius = UDim.new(0, 14)
    local lpStroke = Instance.new("UIStroke", listPanel)
    lpStroke.Color = BORDER
    lpStroke.Thickness = 1.3
    lpStroke.Transparency = 0.2

    local listTitle = Instance.new("TextLabel", listPanel)
    listTitle.Size = UDim2.new(1, -20, 0, 26)
    listTitle.Position = UDim2.new(0, 10, 0, 5)
    listTitle.BackgroundTransparency = 1
    listTitle.Text = "📋 PLAYLIST"
    listTitle.TextColor3 = WHITE
    listTitle.Font = Enum.Font.GothamBlack
    listTitle.TextSize = 12
    listTitle.TextXAlignment = Enum.TextXAlignment.Left
    listTitle.ZIndex = 55

    local scroll = Instance.new("ScrollingFrame", listPanel)
    scroll.Size = UDim2.new(1, -20, 1, -42)
    scroll.Position = UDim2.new(0, 10, 0, 36)
    scroll.BackgroundTransparency = 1
    scroll.BorderSizePixel = 0
    scroll.ScrollBarThickness = 6
    scroll.ScrollBarImageColor3 = BORDER
    scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scroll.ZIndex = 55

    local sLay = Instance.new("UIListLayout", scroll)
    sLay.Padding = UDim.new(0, 4)
    sLay.SortOrder = Enum.SortOrder.LayoutOrder

    local songBtns = {}
    for i, song in ipairs(songs) do
        local item = Instance.new("TextButton", scroll)
        item.Size = UDim2.new(1, -6, 0, 26)
        item.BackgroundColor3 = BLACK_MID
        item.BorderSizePixel = 0
        item.Text = string.format("%02d.  %s", i, song.title)
        item.TextColor3 = GRAY
        item.Font = Enum.Font.GothamMedium
        item.TextSize = 11
        item.TextXAlignment = Enum.TextXAlignment.Left
        item.TextTruncate = Enum.TextTruncate.AtEnd
        item.LayoutOrder = i
        item.ZIndex = 56
        item.Active = true
        Instance.new("UICorner", item).CornerRadius = UDim.new(0, 6)
        item.MouseEnter:Connect(function()
            if Player.currentIndex ~= i then
                TS:Create(item, TweenInfo.new(0.1), { BackgroundColor3 = BLACK }):Play()
            end
        end)
        item.MouseLeave:Connect(function()
            if Player.currentIndex ~= i then
                TS:Create(item, TweenInfo.new(0.1), { BackgroundColor3 = BLACK_MID }):Play()
            end
        end)
        item.MouseButton1Click:Connect(function() playSong(i) end)
        songBtns[i] = item
    end

    -- REFS
    UI.overlay = overlay
    UI.ctrlBar = ctrlBar
    UI.listPanel = listPanel
    UI.titleLbl = titleLbl
    UI.counterLbl = counterLbl
    UI.songBtns = songBtns
    UI.playPauseBtn = playPauseBtn

    UI.updateTitle = function(index, song)
        titleLbl.Text = song.title
        counterLbl.Text = string.format("%d / %d", index, #songs)
        titleLbl.TextSize = 17
        TS:Create(titleLbl, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
            { TextSize = 15 }):Play()
        for i, item in ipairs(songBtns) do
            if i == index then
                item.BackgroundColor3 = WHITE
                item.TextColor3 = BLACK
            else
                item.BackgroundColor3 = BLACK_MID
                item.TextColor3 = GRAY
            end
        end
    end

    UI.updatePlayIcon = function(playing)
        playPauseBtn.Text = playing and "⏸" or "▶"
    end

    -- API de apertura/cierre desde el botón Open de Ksk Hub.
    local isOpen = false

    local function pointInside(guiObject, point)
        if not guiObject or not guiObject.Parent or not guiObject.Visible then return false end
        local ancestor = guiObject.Parent
        while ancestor and ancestor ~= gui do
            if ancestor:IsA("GuiObject") and not ancestor.Visible then return false end
            ancestor = ancestor.Parent
        end
        local pos = guiObject.AbsolutePosition
        local size = guiObject.AbsoluteSize
        return point.X >= pos.X and point.X <= pos.X + size.X
            and point.Y >= pos.Y and point.Y <= pos.Y + size.Y
    end

    local function openOverlay()
        isOpen = true
        overlay.Visible = true
        ctrlBar.Visible = true
        overlay.Size = UDim2.new(0, 120, 0, 30)
        TS:Create(overlay, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 400, 0, 70)
        }):Play()
    end

    local function closeOverlay()
        isOpen = false
        listPanel.Visible = false
        TS:Create(overlay, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Size = UDim2.new(0, 120, 0, 30)
        }):Play()
        task.delay(0.18, function()
            if not isOpen then
                overlay.Visible = false
                ctrlBar.Visible = false
            end
        end)
    end

    UI.open = openOverlay
    UI.close = closeOverlay
    UI.toggle = function(triggerButton)
        if triggerButton then openTrigger = triggerButton end
        if isOpen then closeOverlay() else openOverlay() end
    end
    UI.isOpen = function() return isOpen end

    outsideConnection = UIS.InputBegan:Connect(function(input)
        if not isOpen then return end
        if input.UserInputType ~= Enum.UserInputType.MouseButton1
            and input.UserInputType ~= Enum.UserInputType.Touch then
            return
        end
        local point = Vector2.new(input.Position.X, input.Position.Y)
        if pointInside(overlay, point) or pointInside(ctrlBar, point)
            or (listPanel.Visible and pointInside(listPanel, point))
            or pointInside(openTrigger, point) then
            return
        end
        closeOverlay()
    end)
end

-- ============================================================
--  LOOP AUTO-SIGUIENTE
-- ============================================================
autoNextConnection = RunService.RenderStepped:Connect(function()
    if not Player.currentIndex then return end
    local song = songs[Player.currentIndex]
    local snd = Player.sounds[song.soundName]
    if not snd or not snd.Parent then return end
    if not snd.IsPlaying and not Player.isPaused and not Player.loop and snd.TimeLength > 0
       and snd.TimePosition >= snd.TimeLength - 0.15 then
        advanceEndedSong(Player.currentIndex, Player.playbackToken)
    end
end)

-- ============================================================
--  INIT
-- ============================================================
buildUI()
applyMusicPlayerConfig = function()
    Player.volume = math.clamp(tonumber(musicPlayerVolume) or 0.75, 0, 1)
    Player.loop = musicPlayerLoop == true
    for _, sound in pairs(Player.sounds) do
        pcall(function()
            sound.Volume = Player.volume
            sound.Looped = Player.loop
        end)
    end
    local index = math.clamp(math.floor(tonumber(musicPlayerIndex) or 1), 1, #songs)
    musicPlayerIndex = index
    Player.currentIndex = index
    if UI.updateTitle then UI.updateTitle(index, songs[index]) end
    if UI.updateLoopVisual then UI.updateLoopVisual(Player.loop) end
    if UI.updatePlayIcon then UI.updatePlayIcon(false) end
end
for _, popupRoot in ipairs({overlay, ctrlBar, listPanel}) do
    popupRoot.Active = true
    popupRoot.ZIndex += 200
    for _, descendant in ipairs(popupRoot:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex += 200
        end
    end
end

task.spawn(function()
    for _, song in ipairs(songs) do
        if fileExists(song.file) then createSoundInstance(song) end
    end
end)

UI.destroy = function()
    if outsideConnection then
        pcall(function() outsideConnection:Disconnect() end)
        outsideConnection = nil
    end
    if autoNextConnection then
        pcall(function() autoNextConnection:Disconnect() end)
        autoNextConnection = nil
    end
    pcall(stopAll)
    for _, sound in pairs(Player.sounds) do
        pcall(function() sound:Destroy() end)
    end
    for _, object in ipairs({overlay, ctrlBar, listPanel}) do
        if object and object.Parent then pcall(function() object:Destroy() end) end
    end
end

print("Surehub music player integrado y listo.")
return UI
end

function buildGui()
    local SILVER = Color3.fromRGB(183, 183, 183)
    local BG = Color3.fromRGB(0, 0, 0)
    local BG2 = Color3.fromRGB(12, 12, 12)
    local ROW_BG = Color3.fromRGB(14, 14, 14)
    local ROW_BORDER = Color3.fromRGB(82, 82, 82)
    local WHITE = Color3.fromRGB(245, 245, 245)
    local GRAY = Color3.fromRGB(192, 192, 192)
    local INP = Color3.fromRGB(20, 20, 20)
    local TAB_ACTIVE = Color3.fromRGB(255, 255, 255)
    local TAB_INACT = Color3.fromRGB(173, 173, 173)
    local SECT_LBL = Color3.fromRGB(248, 248, 248)
    local TOGGLE_BG = Color3.fromRGB(30, 30, 30)
    local KNOB = Color3.fromRGB(180, 180, 180)
    local TRACK_ACTIVE = Color3.fromRGB(235, 235, 235)

    local GUI_W, GUI_H = 360, 430

    local old = game:GetService("CoreGui"):FindFirstChild("Luck")
    if old then old:Destroy() end
    local pg = LP:FindFirstChild("PlayerGui")
    if pg then local o = pg:FindFirstChild("Luck"); if o then o:Destroy() end end

    gui = Instance.new("ScreenGui")
    gui.Name = "Luck"
    gui.ResetOnSpawn = false
    gui.DisplayOrder = 10
    gui.IgnoreGuiInset = true
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) end end)
    if not pcall(function() gui.Parent = game:GetService("CoreGui") end) then
        gui.Parent = LP:WaitForChild("PlayerGui")
    end

    main = Instance.new("CanvasGroup", gui)
    main.Size = UDim2.new(0, GUI_W, 0, GUI_H)
    main.Position = UDim2.new(0, 20, 0, 2)
    main.BackgroundColor3 = BG
    main.BackgroundTransparency = 0
    main.BorderSizePixel = 0
    main.ClipsDescendants = true
    Instance.new("UICorner", main).CornerRadius = UDim.new(0, 18)

    do
        local edge = Instance.new("UIStroke", main)
        edge.Color = Color3.fromRGB(150, 150, 150)
        edge.Transparency = 0.45
        edge.Thickness = 1
    end

    mainUIScale = Instance.new("UIScale", main)
    mainUIScale.Scale = uiScaleValue / 100


    do
        local layers = {}
        for index = 1, 2 do
            local layer = Instance.new("ImageLabel", main)
            layer.Name = "Background" .. index
            layer.Size = UDim2.fromScale(1, 1)
            layer.BackgroundTransparency = 1
            layer.ImageTransparency = index == 1 and 0 or 1
            layer.ScaleType = Enum.ScaleType.Crop
            layer.ZIndex = 1
            Instance.new("UICorner", layer).CornerRadius = UDim.new(0, 18)
            layers[index] = layer
        end
        local active = 1
        local displayedIndex = nil
        uiVisual.refreshBackground = function(animate)
            local selected = uiVisual.backgroundIndex
            if displayedIndex ~= selected then
                local nextLayer = active == 1 and 2 or 1
                layers[nextLayer].Image = uiVisual.backgrounds[selected]
                if animate then
                    layers[nextLayer].ImageTransparency = 1
                    uiVisual.tween(layers[nextLayer], {ImageTransparency = 0}, 0.22)
                    uiVisual.tween(layers[active], {ImageTransparency = 1}, 0.22)
                else
                    for index, layer in ipairs(layers) do
                        local tween = uiVisual.tweens[layer]
                        if tween then tween:Cancel() end
                        layer.ImageTransparency = index == nextLayer and 0 or 1
                    end
                end
                active = nextLayer
                displayedIndex = selected
            end
            if uiVisual.refreshBackgroundCards then uiVisual.refreshBackgroundCards() end
        end
        local shade = Instance.new("Frame", main)
        shade.Name = "BackgroundShade"
        shade.Size = UDim2.fromScale(1, 1)
        shade.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        shade.BackgroundTransparency = 0.35
        shade.BorderSizePixel = 0
        shade.ZIndex = 2
        Instance.new("UICorner", shade).CornerRadius = UDim.new(0, 18)
        uiVisual.refreshBackground(false)
        task.spawn(function() pcall(function() ContentProvider:PreloadAsync(uiVisual.backgrounds) end) end)
    end

    local shadow = Instance.new("Frame", main)
    shadow.Size = UDim2.new(1, 12, 1, 12)
    shadow.Position = UDim2.new(0, -6, 0, 6)
    shadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    shadow.BackgroundTransparency = 0.9
    shadow.BorderSizePixel = 0
    shadow.ZIndex = 2
    Instance.new("UICorner", shadow).CornerRadius = UDim.new(0, 22)

    local titleLogo = Instance.new("ImageLabel", main)
    titleLogo.Name = "LuckLogo"
    titleLogo.AnchorPoint = Vector2.new(0.5, 0)
    titleLogo.Size = WORD_SIZES[currentWordIndex] or UDim2.new(0, 170, 0, 58)
    titleLogo.Position = WORD_POSITIONS[currentWordIndex] or WORD_POSITIONS[1]
    titleLogo.BackgroundTransparency = 1
    titleLogo.Image = WORD_ASSETS[currentWordIndex]
    titleLogo.ScaleType = Enum.ScaleType.Fit
    titleLogo.ImageColor3 = Color3.fromRGB(235, 235, 235)
    titleLogo.ZIndex = 20
    titleLogoRef = titleLogo


    local closeBtn = Instance.new("TextButton", main)
    closeBtn.Size = UDim2.new(0, 34, 0, 34)
    closeBtn.Position = UDim2.new(1, -44, 0, 6)
    closeBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    closeBtn.BackgroundTransparency = 1
    closeBtn.BorderSizePixel = 0
    closeBtn.Text = "−"
    closeBtn.TextColor3 = WHITE
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 26
    closeBtn.AutoButtonColor = false
    closeBtn.ZIndex = 200
    closeBtn.MouseEnter:Connect(function()
        closeBtn.TextColor3 = GRAY
    end)
    closeBtn.MouseLeave:Connect(function()
        closeBtn.TextColor3 = WHITE
    end)

    miniBtn = Instance.new("TextButton", gui)
    miniBtn.Size = UDim2.new(0, 118, 0, 30)
    miniBtn.Position = UDim2.new(0, 16, 0, 58)
    miniBtn.BackgroundColor3 = BG2
    miniBtn.BackgroundTransparency = 0
    miniBtn.BorderSizePixel = 0
    miniBtn.Text = "Luck"
    miniBtn.TextColor3 = WHITE
    miniBtn.Font = Enum.Font.Creepster
    miniBtn.TextSize = 16
    miniBtn.ZIndex = 20
    miniBtn.Visible = false
    Instance.new("UICorner", miniBtn).CornerRadius = UDim.new(0, 8)
    do
        local edge = Instance.new("UIStroke", miniBtn)
        edge.Color = SILVER
        edge.Transparency = 0.45
        edge.Thickness = 1
    end

    local transition = 0
    local function animateShow()
        transition = transition + 1
        main.Visible = true
        main.Position = UDim2.new(0, 36, 0, 2)
        main.GroupTransparency = 1
        miniBtn.Visible = false
        uiPreferences.visible = true
        uiVisual.tween(main, {Position = UDim2.new(0, 20, 0, 2), GroupTransparency = 0}, 0.22)
        task.defer(saveAllSettings)
    end

    local function animateHide()
        transition = transition + 1
        local token = transition
        uiPreferences.visible = false
        uiVisual.tween(main, {Position = UDim2.new(0, 36, 0, 2), GroupTransparency = 1}, 0.18)
        task.delay(0.18, function()
            if token ~= transition or not main.Parent then return end
            main.Visible = false
            main.Position = UDim2.new(0, 20, 0, 2)
            miniBtn.Visible = true
        end)
        task.defer(saveAllSettings)
    end

    showGui = function()
        if main.Visible then return end
        animateShow()
    end
    hideGui = function()
        if not main.Visible then return end
        animateHide()
    end

    closeBtn.MouseButton1Click:Connect(hideGui)
    miniBtn.MouseButton1Click:Connect(showGui)

    local SIDEBAR_W = 84
    local TAB_H = 42
    local TAB_GAP = 7

    local tabBar = Instance.new("Frame", main)
    tabBar.Name = "SideNavigation"
    tabBar.Size = UDim2.new(0, SIDEBAR_W, 1, -80)
    tabBar.Position = UDim2.new(0, 10, 0, 70)
    tabBar.BackgroundColor3 = Color3.fromRGB(4, 4, 4)
    tabBar.BackgroundTransparency = 0.24
    tabBar.BorderSizePixel = 0
    tabBar.ZIndex = 10
    Instance.new("UICorner", tabBar).CornerRadius = UDim.new(0, 14)
    do
        local stroke = Instance.new("UIStroke", tabBar)
        stroke.Color = Color3.fromRGB(88, 88, 88)
        stroke.Transparency = 0.5
        stroke.Thickness = 1
    end

    local menuLabel = Instance.new("TextLabel", tabBar)
    menuLabel.Size = UDim2.new(1, -18, 0, 22)
    menuLabel.Position = UDim2.new(0, 10, 0, 8)
    menuLabel.BackgroundTransparency = 1
    menuLabel.Text = "MENU"
    menuLabel.TextColor3 = Color3.fromRGB(130, 130, 130)
    menuLabel.Font = Enum.Font.GothamBlack
    menuLabel.TextSize = 9
    menuLabel.TextXAlignment = Enum.TextXAlignment.Left
    menuLabel.ZIndex = 12

    local tabs = {"Moment", "Combat", "Steal", "Main", "Keybinds"}
    local tabButtons = {}

    local tabLine = Instance.new("Frame", tabBar)
    tabLine.Name = "ActiveTabLine"
    tabLine.Size = UDim2.new(0, 3, 0, TAB_H - 10)
    tabLine.Position = UDim2.new(0, 5, 0, 37 + 5)
    tabLine.BackgroundColor3 = WHITE
    tabLine.BorderSizePixel = 0
    tabLine.ZIndex = 14
    Instance.new("UICorner", tabLine).CornerRadius = UDim.new(1, 0)

    local tabContent = Instance.new("Frame", main)
    tabContent.Size = UDim2.new(1, -(SIDEBAR_W + 24), 1, -80)
    tabContent.Position = UDim2.new(0, SIDEBAR_W + 16, 0, 70)
    tabContent.BackgroundTransparency = 1
    tabContent.ClipsDescendants = true
    tabContent.ZIndex = 5

    local contentPages = {}

    for i, name in ipairs(tabs) do
        local y = 37 + (i - 1) * (TAB_H + TAB_GAP)
        local btn = Instance.new("TextButton", tabBar)
        btn.Name = name .. "Tab"
        btn.Size = UDim2.new(1, -16, 0, TAB_H)
        btn.Position = UDim2.new(0, 10, 0, y)
        btn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        btn.BackgroundTransparency = 0.45
        btn.BorderSizePixel = 0
        btn.Text = name == "Main" and "Settings" or name
        btn.TextColor3 = TAB_INACT
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 11
        btn.TextXAlignment = Enum.TextXAlignment.Left
        btn.AutoButtonColor = false
        btn.ZIndex = 11
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 9)

        local btnPad = Instance.new("UIPadding", btn)
        btnPad.PaddingLeft = UDim.new(0, 12)

        local stroke = Instance.new("UIStroke", btn)
        stroke.Color = ROW_BORDER
        stroke.Transparency = 0.68
        stroke.Thickness = 1

        local page = Instance.new("ScrollingFrame", tabContent)
        page.Size = UDim2.new(1, 0, 1, 0)
        page.Position = UDim2.new(0, 0, 0, 0)
        page.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
        page.BackgroundTransparency = 0.48
        page.BorderSizePixel = 0
        page.ClipsDescendants = true
        page.ScrollBarThickness = 3
        page.ScrollBarImageColor3 = SILVER
        page.ScrollBarImageTransparency = 0.5
        page.CanvasSize = UDim2.new(0, 0, 0, 0)
        page.AutomaticCanvasSize = Enum.AutomaticSize.Y
        page.ScrollingDirection = Enum.ScrollingDirection.Y
        page.ZIndex = 6
        Instance.new("UICorner", page).CornerRadius = UDim.new(0, 14)
        do
            local pageStroke = Instance.new("UIStroke", page)
            pageStroke.Color = Color3.fromRGB(72, 72, 72)
            pageStroke.Transparency = 0.62
            pageStroke.Thickness = 1
        end
        page.Visible = (name == uiPreferences.tab)

        local layout = Instance.new("UIListLayout", page)
        layout.SortOrder = Enum.SortOrder.LayoutOrder
        layout.Padding = UDim.new(0, 7)
        layout.HorizontalAlignment = Enum.HorizontalAlignment.Center

        local padding = Instance.new("UIPadding", page)
        padding.PaddingLeft = UDim.new(0, 8)
        padding.PaddingRight = UDim.new(0, 8)
        padding.PaddingTop = UDim.new(0, 8)
        padding.PaddingBottom = UDim.new(0, 12)

        contentPages[name] = page

        btn.MouseButton1Click:Connect(function()
            uiPreferences.tab = name
            task.defer(saveAllSettings)
            for _, pg in pairs(contentPages) do pg.Visible = false end
            page.Visible = true
            page.Position = UDim2.fromOffset(5, 0)
            uiVisual.tween(page, {Position = UDim2.fromOffset(0, 0)}, 0.18)
            uiVisual.tween(tabLine, {Position = UDim2.new(0, 5, 0, y + 5)}, 0.20)
            for _, b in ipairs(tabButtons) do
                uiVisual.tween(b, {
                    TextColor3 = b == btn and TAB_ACTIVE or TAB_INACT,
                    BackgroundColor3 = b == btn and Color3.fromRGB(28, 28, 28) or Color3.fromRGB(0, 0, 0),
                    BackgroundTransparency = b == btn and 0.12 or 0.45
                }, 0.18)
            end
        end)

        table.insert(tabButtons, btn)
    end

    for index, name in ipairs(tabs) do
        if name == uiPreferences.tab then
            local y = 37 + (index - 1) * (TAB_H + TAB_GAP)
            tabButtons[index].TextColor3 = TAB_ACTIVE
            tabButtons[index].BackgroundColor3 = Color3.fromRGB(24, 24, 24)
            tabButtons[index].BackgroundTransparency = 0.12
            tabLine.Position = UDim2.new(0, 5, 0, y + 5)
        end
    end

    local pageCounters = {}

    local function getNextOrder(page)
        if not pageCounters[page] then pageCounters[page] = 0 end
        pageCounters[page] = pageCounters[page] + 1
        return pageCounters[page]
    end

    local function mkSect(page, txt)
        local f = Instance.new("Frame", page)
        f.Name = txt .. "Section"
        f.Size = UDim2.new(1, 0, 0, 28)
        f.BackgroundTransparency = 1
        f.BorderSizePixel = 0
        f.LayoutOrder = getNextOrder(page)
        f.ZIndex = 7
        local l = Instance.new("TextLabel", f)
        l.Size = UDim2.new(1, -24, 1, 0)
        l.Position = UDim2.new(0, 12, 0, 0)
        l.BackgroundTransparency = 1
        l.Text = txt:upper()
        l.TextColor3 = SECT_LBL
        l.Font = Enum.Font.GothamBold
        l.TextSize = 10
        l.TextXAlignment = Enum.TextXAlignment.Left
        l.TextStrokeColor3 = Color3.fromRGB(60, 60, 60)
        l.TextStrokeTransparency = 1
        l.ZIndex = 8
        local marker = Instance.new("Frame", f)
        marker.Size = UDim2.new(0, 2, 0, 10)
        marker.Position = UDim2.new(0, 3, 0.5, -5)
        marker.BackgroundColor3 = SILVER
        marker.BackgroundTransparency = 0.2
        marker.BorderSizePixel = 0
        marker.ZIndex = 8
        Instance.new("UICorner", marker).CornerRadius = UDim.new(1, 0)
        return f
    end

    local function mkRow(page, h)
        h = math.max(h or 36, 36)
        local f = Instance.new("Frame", page)
        f.Size = UDim2.new(1, -4, 0, h)
        f.BackgroundColor3 = ROW_BG
        f.BackgroundTransparency = 0.22
        f.BorderSizePixel = 0
        f.LayoutOrder = getNextOrder(page)
        f.ZIndex = 7
        Instance.new("UICorner", f).CornerRadius = UDim.new(0, 10)
        local rowStroke = Instance.new("UIStroke", f)
        rowStroke.Color = ROW_BORDER
        rowStroke.Thickness = 1
        rowStroke.Transparency = 0.62
        f.MouseEnter:Connect(function()
            uiVisual.tween(f, {BackgroundColor3 = Color3.fromRGB(22, 22, 22)}, 0.15)
        end)
        f.MouseLeave:Connect(function()
            uiVisual.tween(f, {BackgroundColor3 = ROW_BG}, 0.15)
        end)
        return f
    end

    local function mkLabel(row, txt)
        local l = Instance.new("TextLabel", row)
        l.Size = UDim2.new(0.55, 0, 1, 0)
        l.Position = UDim2.new(0, 10, 0, 0)
        l.BackgroundTransparency = 1
        l.Text = txt
        l.TextColor3 = WHITE
        l.Font = Enum.Font.GothamMedium
        l.TextSize = 12
        l.TextXAlignment = Enum.TextXAlignment.Left
        l.TextTruncate = Enum.TextTruncate.AtEnd
        l.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        l.TextStrokeTransparency = 0.85
        l.ZIndex = 8
        return l
    end

    local function mkPill(row, offset)
        local pill = Instance.new("Frame", row)
        pill.Size = UDim2.new(0, 36, 0, 20)
        pill.Position = UDim2.new(1, -math.max(offset or 46, 46), 0.5, -10)
        pill.BackgroundColor3 = TOGGLE_BG
        pill.BorderSizePixel = 0
        pill.ZIndex = 8
        Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)
        local stroke = Instance.new("UIStroke", pill)
        stroke.Color = ROW_BORDER
        stroke.Thickness = 1.2
        stroke.Transparency = 0.6
        local dot = Instance.new("Frame", pill)
        dot.Size = UDim2.new(0, 14, 0, 14)
        dot.Position = UDim2.new(0, 3, 0.5, -7)
        dot.BackgroundColor3 = KNOB
        dot.BorderSizePixel = 0
        dot.ZIndex = 9
        Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
        return pill, dot
    end

    local function animPill(pill, dot, on)
        TS:Create(pill, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {
            BackgroundColor3 = on and TRACK_ACTIVE or TOGGLE_BG
        }):Play()
        TS:Create(dot, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {
            Position = on and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7),
            BackgroundColor3 = on and Color3.fromRGB(28, 28, 28) or KNOB
        }):Play()
        local stroke = pill:FindFirstChildOfClass("UIStroke")
        if stroke then
            TS:Create(stroke, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {
                Color = on and Color3.fromRGB(188, 188, 188) or Color3.fromRGB(92, 92, 92),
                Transparency = on and 0.08 or 0.32
            }):Play()
        end
    end

    local function mkToggle(page, txt, cb)
        local row = mkRow(page, 38)
        row.Name = txt .. "Toggle"
        local label = mkLabel(row, txt)
        label.Size = UDim2.new(1, -66, 1, 0)
        local pill, dot = mkPill(row, 44)
        local on = false
        local function sv(state)
            on = state
            animPill(pill, dot, state)
            label.TextColor3 = state and WHITE or GRAY
            local edge = row:FindFirstChildOfClass("UIStroke")
            if edge then uiVisual.tween(edge, {Color = state and Color3.fromRGB(188, 188, 188) or ROW_BORDER,
                Transparency = state and 0.20 or 0.62}, 0.18) end
        end
        local clk = Instance.new("TextButton", row)
        clk.Name = "ToggleHitbox"
        clk:SetAttribute("NoPressAnimation", true)
        clk.Size = UDim2.new(1,0,1,0)
        clk.BackgroundTransparency = 1
        clk.Text = ""
        clk.AutoButtonColor = false
        clk.ZIndex = 10
        local activeInput = nil
        local tapStart = nil
        local moved = false
        local TAP_THRESHOLD = 12

        local function fireToggle()
            if editModeEnabled and not uiLocked then
                pcall(cb, not on)
            else
                on = not on
                sv(on)
                pcall(cb, on)
            end
        end

        clk.InputBegan:Connect(function(input)
            if input.UserInputType ~= Enum.UserInputType.Touch
            and input.UserInputType ~= Enum.UserInputType.MouseButton1 then
                return
            end
            if activeInput then return end

            activeInput = input
            tapStart = input.Position
            moved = false

            input.Changed:Connect(function()
                if activeInput ~= input or not tapStart then return end
                if (input.Position - tapStart).Magnitude > TAP_THRESHOLD then
                    moved = true
                end
                if input.UserInputState == Enum.UserInputState.End
                or input.UserInputState == Enum.UserInputState.Cancel then
                    local shouldFire = input.UserInputState == Enum.UserInputState.End
                        and not moved
                        and (input.Position - tapStart).Magnitude <= TAP_THRESHOLD

                    activeInput = nil
                    tapStart = nil
                    moved = false

                    if shouldFire then
                        task.defer(fireToggle)
                    end
                end
            end)
        end)
        sv(false)
        return sv
    end

    local function mkSelector(parent, default, options, cb)
        local container = Instance.new("Frame", parent)
        container.Size = UDim2.new(0.52, -10, 1, 0)
        container.Position = UDim2.new(0.48, 0, 0, 0)
        container.BackgroundTransparency = 1
        container.ZIndex = 8
        local label = parent:FindFirstChildOfClass("TextLabel")
        if label then label.Size = UDim2.new(0.48, -20, 1, 0) end

        local btn = Instance.new("TextButton", container)
        btn.Size = UDim2.new(1, 0, 0, 26)
        btn.Position = UDim2.new(0, 0, 0.5, -13)
        btn.BackgroundColor3 = INP
        btn.BackgroundTransparency = 0.3
        btn.BorderSizePixel = 0
        btn.Text = default
        btn.TextColor3 = WHITE
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 10
        btn.TextXAlignment = Enum.TextXAlignment.Center
        btn.AutoButtonColor = false
        btn.ZIndex = 9
        local textPadding = Instance.new("UIPadding", btn)
        textPadding.PaddingLeft = UDim.new(0, 4)
        textPadding.PaddingRight = UDim.new(0, 17)
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
        local stroke = Instance.new("UIStroke", btn)
        stroke.Color = ROW_BORDER
        stroke.Thickness = 1.2
        stroke.Transparency = 0.3

        local arrow = Instance.new("TextLabel", container)
        arrow.Size = UDim2.new(0, 12, 0, 12)
        arrow.Position = UDim2.new(1, -13, 0.5, -6)
        arrow.BackgroundTransparency = 1
        arrow.Text = "›"
        arrow.TextColor3 = GRAY
        arrow.Font = Enum.Font.GothamBlack
        arrow.TextSize = 12
        arrow.TextXAlignment = Enum.TextXAlignment.Center
        arrow.ZIndex = 10

        btn.MouseEnter:Connect(function()
            btn.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
            stroke.Color = WHITE
            stroke.Transparency = 0.1
        end)
        btn.MouseLeave:Connect(function()
            btn.BackgroundColor3 = INP
            stroke.Color = ROW_BORDER
            stroke.Transparency = 0.3
        end)

        local function updateBtn(newText)
            btn.Text = newText
            if newText == default then
                TS:Create(btn, TweenInfo.new(0.05, Enum.EasingStyle.Quad), {
                    BackgroundColor3 = INP,
                    TextColor3 = WHITE
                }):Play()
                TS:Create(stroke, TweenInfo.new(0.05, Enum.EasingStyle.Quad), {
                    Color = ROW_BORDER,
                    Transparency = 0.3
                }):Play()
            else
                TS:Create(btn, TweenInfo.new(0.05, Enum.EasingStyle.Quad), {
                    BackgroundColor3 = TRACK_ACTIVE,
                    TextColor3 = WHITE
                }):Play()
                TS:Create(stroke, TweenInfo.new(0.05, Enum.EasingStyle.Quad), {
                    Color = WHITE,
                    Transparency = 0
                }):Play()
            end
        end

        btn.MouseButton1Click:Connect(function()
            if cb then cb(btn) end
        end)

        return btn
    end

    local function mkBox(parent, default, w, xOff, cb)
        local tb = Instance.new("TextBox", parent)
        local bw = w or 50
        local xo = math.max(xOff or 56, bw + 12)
        tb.Size = UDim2.new(0, bw, 0, 24)
        tb.Position = UDim2.new(1, -xo, 0.5, -12)
        tb.BackgroundColor3 = INP
        tb.BackgroundTransparency = 0.2
        tb.BorderSizePixel = 0
        tb.Text = tostring(default)
        tb.TextColor3 = WHITE
        tb.Font = Enum.Font.GothamBlack
        tb.TextSize = 11
        tb.ClearTextOnFocus = false
        tb.ZIndex = 8
        local label = parent:FindFirstChildOfClass("TextLabel")
        if label then label.Size = UDim2.new(1, -(xo + 16), 1, 0) end
        Instance.new("UICorner", tb).CornerRadius = UDim.new(0, 6)
        local bs = Instance.new("UIStroke", tb)
        bs.Color = ROW_BORDER
        bs.Thickness = 1.2
        bs.Transparency = 0.25
        tb.Focused:Connect(function() bs.Color = WHITE; bs.Transparency = 0 end)
        tb.FocusLost:Connect(function()
            bs.Color = ROW_BORDER
            bs.Transparency = 0.25
            if cb then local n = tonumber(tb.Text); if n then cb(n) else tb.Text = tostring(default) end end
        end)
        return tb
    end

    local function mkKeyButton(parent, kbEntry)
        local btn = Instance.new("TextButton", parent)
        btn.Size = UDim2.new(0, 80, 0, 22)
        btn.Position = UDim2.new(1, -88, 0.5, -11)
        btn.BackgroundColor3 = INP
        btn.BackgroundTransparency = 0.5
        btn.BorderSizePixel = 0
        local function getLabel() return (kbEntry.gp and kbEntry.gp.Name) or (kbEntry.kb and kbEntry.kb.Name) or "None" end
        btn.Text = getLabel()
        btn.TextColor3 = WHITE
        btn.Font = Enum.Font.GothamBlack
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
            pv = btn.Text; li = true; _anyKeyListening = true; listenStart = tick(); btn.Text = "..."; btn.TextColor3 = WHITE
            lc = UIS.InputBegan:Connect(function(inp)
                if not li then return end
                if inp.KeyCode == Enum.KeyCode.Escape then li = false; _anyKeyListening = false; if lc then lc:Disconnect(); lc = nil end; btn.Text = pv; btn.TextColor3 = WHITE; return end
                local isGp = isGamepadInput(inp)
                if isGp and tick()-listenStart < 0.15 then return end
                if not isBindableInput(inp) then return end
                btn.Text = inp.KeyCode.Name; pv = inp.KeyCode.Name; btn.TextColor3 = WHITE
                li = false; _anyKeyListening = false; if lc then lc:Disconnect(); lc = nil end
                if isGp then kbEntry.gp = inp.KeyCode; kbEntry.kb = nil else kbEntry.kb = inp.KeyCode; kbEntry.gp = nil end
                task.defer(saveAllSettings)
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

    local momentPage = contentPages["Moment"]

    mkSect(momentPage, "Speed")
    do local row = mkRow(momentPage, 30); mkLabel(row, "Normal Speed"); normalBox = mkBox(row, NS, 50, 56, function(v) if v > 0 and v <= 500 then CarrySystem:setNormalSpeed(v); normalBox.Text = tostring(NS) end; saveAllSettings() end) end
    do local row = mkRow(momentPage, 30); mkLabel(row, "Carry Speed"); carryBox = mkBox(row, CS, 50, 56, function(v) if v > 0 and v <= 500 then CarrySystem:setCarrySpeed(v); carryBox.Text = tostring(CS) end; saveAllSettings() end) end
    do local row = mkRow(momentPage, 30); mkLabel(row, "Normal Lagger Speed"); laggerBox = mkBox(row, LAGGER_SPEED_1, 50, 56, function(v) if v > 0 and v <= 500 then CarrySystem:setLaggerSpeed(v); laggerBox.Text = tostring(LAGGER_SPEED_1) end; saveAllSettings() end) end
    do local row = mkRow(momentPage, 30); mkLabel(row, "Carry Lagger Speed"); lagger2Box = mkBox(row, LAGGER_SPEED_2, 50, 56, function(v) if v > 0 and v <= 500 then CarrySystem:setLaggerCarrySpeed(v); lagger2Box.Text = tostring(LAGGER_SPEED_2) end; saveAllSettings() end) end
    do
        local row = mkRow(momentPage, 30)
        mkLabel(row, "Current Mode")
        modeValLbl = Instance.new("TextLabel", row)
        modeValLbl.Size = UDim2.new(0, 110, 1, 0)
        modeValLbl.Position = UDim2.new(1, -118, 0, 0)
        modeValLbl.BackgroundTransparency = 1
        modeValLbl.Text = "Normal"
        modeValLbl.TextColor3 = GRAY
        modeValLbl.Font = Enum.Font.GothamBlack
        modeValLbl.TextSize = 11
        modeValLbl.TextXAlignment = Enum.TextXAlignment.Right
        modeValLbl.ZIndex = 8
        local clk = Instance.new("TextButton", row)
        clk.Size = UDim2.new(1,0,1,0)
        clk.BackgroundTransparency = 1
        clk.Text = ""
        clk.AutoButtonColor = false
        clk.ZIndex = 8
        clk.MouseButton1Click:Connect(function() toggleCarryMode(); saveAllSettings() end)
    end

    mkSect(momentPage, "Jump & Movement")
    do
        local row = mkRow(momentPage, 30)
        mkLabel(row, "Infinite Jump")
        local jumpPill, jumpDot = mkPill(row, 44)
        local jumpOn = false
        setJumpToggleState = function(state)
            if jumpOn == state then return end
            jumpOn = state
            animPill(jumpPill, jumpDot, state)
            if state then startJumpMode() else stopJumpMode() end
            saveAllSettings()
        end
        local jumpClk = Instance.new("TextButton", jumpPill)
        jumpClk.Size = UDim2.new(1,0,1,0)
        jumpClk.BackgroundTransparency = 1
        jumpClk.Text = ""
        jumpClk.AutoButtonColor = false
        jumpClk.ZIndex = 10
        jumpClk.MouseButton1Click:Connect(function()
            if editModeEnabled and not uiLocked then
                if jumpOn then stopJumpMode() else startJumpMode() end
            else
                setJumpToggleState(not jumpOn)
            end
        end)
        setJumpVisual = function(state) setJumpToggleState(state) end
    end

    autoLeftSetVisual = mkToggle(momentPage, "Auto Left", function(on)
        autoLeftEnabled = on
        if on then startAutoLeft() else stopAutoLeft() end
        if mobSetAutoLeft then mobSetAutoLeft(on) end
        saveAllSettings()
    end)

    autoRightSetVisual = mkToggle(momentPage, "Auto Right", function(on)
        autoRightEnabled = on
        if on then startAutoRight() else stopAutoRight() end
        if mobSetAutoRight then mobSetAutoRight(on) end
        saveAllSettings()
    end)

    mkSect(momentPage, "Drop & TP")
    dropBrainrotSetVisual = mkToggle(momentPage, "Drop Brainrot", function(on)
        if on then
            executeDropWithToggle(function(v)
                dropBrainrotSetVisual(v)
                if mobSetDropBR then mobSetDropBR(v) end
            end)
        end
    end)

    do
        local row = mkRow(momentPage, 30)
        mkLabel(row, "Drop Mode")
        dropModeBtnRef = mkSelector(row, dropMode == 1 and "Fling" or "Jump Drop", {"Fling", "Jump Drop"}, function(btn)
            if dropActive then stopDropBrainrot() end
            dropMode = dropMode == 1 and 2 or 1
            btn.Text = dropMode == 1 and "Fling" or "Jump Drop"
            saveAllSettings()
        end)
    end

    do
        local row = mkRow(momentPage, 30)
        mkLabel(row, "TP Down")
        local clk = Instance.new("TextButton", row)
        clk.Size = UDim2.new(0.58, 0, 1, 0)
        clk.BackgroundTransparency = 1
        clk.Text = ""
        clk.AutoButtonColor = false
        clk.ZIndex = 8
        clk.MouseButton1Click:Connect(function()
            runTPDown()
        end)
        local actLbl = Instance.new("TextLabel", row)
        actLbl.Size = UDim2.new(0, 70, 1, 0)
        actLbl.Position = UDim2.new(1, -78, 0, 0)
        actLbl.BackgroundTransparency = 1
        actLbl.Text = "ACTIVATE"
        actLbl.TextColor3 = WHITE
        actLbl.Font = Enum.Font.GothamBlack
        actLbl.TextSize = 9
        actLbl.TextXAlignment = Enum.TextXAlignment.Right
        actLbl.ZIndex = 8
    end

    setAutoTPDownVisual = mkToggle(momentPage, "Auto TP Down", function(on)
        if on then startAutoTPDown() else stopAutoTPDown() end
        saveAllSettings()
    end)
    do
        local row = mkRow(momentPage, 30)
        mkLabel(row, "Height Y")
        autoTPHeightBox = mkBox(row, autoTPDownHeight, 50, 56, function(v)
            if v and v >= 1 and v <= 500 then autoTPDownHeight = v end
            saveAllSettings()
        end)
    end

    setInstaResetVisual = mkToggle(momentPage, "Insta Reset", function(on)
        if on then
            instaReset()
            if instaResetFloatingButton and instaResetFloatingButton:FindFirstChild("Frame") then
                local btnFrame = instaResetFloatingButton:FindFirstChild("Frame")
                local label = btnFrame and btnFrame:FindFirstChild("TextLabel")
                if btnFrame then
                    TS:Create(btnFrame, TweenInfo.new(0.05, Enum.EasingStyle.Quad), {
                        BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    }):Play()
                    if label then TS:Create(label, TweenInfo.new(0.05, Enum.EasingStyle.Quad), {
                        TextColor3 = Color3.fromRGB(0, 0, 0)
                    }):Play() end
                    task.delay(0.2, function()
                        if btnFrame then
                            TS:Create(btnFrame, TweenInfo.new(0.08, Enum.EasingStyle.Quad), {
                                BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                            }):Play()
                            if label then TS:Create(label, TweenInfo.new(0.08, Enum.EasingStyle.Quad), {
                                TextColor3 = Color3.fromRGB(255, 255, 255)
                            }):Play() end
                        end
                    end)
                end
            end
            task.delay(0.3, function() if setInstaResetVisual then setInstaResetVisual(false) end end)
        end
    end)

    local stealPage = contentPages["Steal"]

    mkSect(stealPage, "Auto Steal")
    setInstaGrab = mkToggle(stealPage, "Auto Steal", function(on)
        CONFIG.AUTO_STEAL_ENABLED = on
        if on then
            autoGrabModule.setEnabled(true)
            _G.Luck.Active.steal = true
        else
            stopAutoSteal()
        end
        updateProgressBarVisibility()
        saveAllSettings()
    end)

    do
        local row = mkRow(stealPage, 36)
        mkLabel(row, "Mode")
        local holder = Instance.new("Frame", row)
        holder.Size = UDim2.new(0, 218, 0, 26)
        holder.Position = UDim2.new(1, -226, 0.5, -13)
        holder.BackgroundTransparency = 1
        holder.ZIndex = 9
        local defs = {{"80", "80"}, {"75", "75"}, {"CUST", "CUST"}, {"SEMI", "Semi"}}
        local buttons = {}
        for i, def in ipairs(defs) do
            local b = Instance.new("TextButton", holder)
            b.Size = UDim2.new(0.25, -3, 1, 0)
            b.Position = UDim2.new((i - 1) * 0.25, (i - 1) * 1, 0, 0)
            b.BackgroundColor3 = INP
            b.BackgroundTransparency = 0.3
            b.BorderSizePixel = 0
            b.Text = def[1]
            b.TextColor3 = GRAY
            b.Font = Enum.Font.GothamBlack
            b.TextSize = 9
            b.AutoButtonColor = false
            b.ZIndex = 10
            Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
            local st = Instance.new("UIStroke", b)
            st.Color = ROW_BORDER
            st.Thickness = 1
            st.Transparency = 0.35
            buttons[def[2]] = {button = b, stroke = st}
            b.Activated:Connect(function()
                autoGrabModule.setMode(def[2])
                if autoStealModeSetVisual then autoStealModeSetVisual(def[2]) end
                saveAllSettings()
            end)
        end
        autoStealModeSetVisual = function(mode)
            for value, ref in pairs(buttons) do
                local active = value == mode
                TS:Create(ref.button, TweenInfo.new(0.08), {
                    BackgroundColor3 = active and TRACK_ACTIVE or INP,
                    BackgroundTransparency = active and 0 or 0.3,
                    TextColor3 = active and WHITE or GRAY
                }):Play()
                TS:Create(ref.stroke, TweenInfo.new(0.08), {
                    Color = active and WHITE or ROW_BORDER,
                    Transparency = active and 0 or 0.35
                }):Play()
            end
        end
        autoStealModeSetVisual(selectedStealMode)
    end

    do
        local row = mkRow(stealPage, 30)
        mkLabel(row, "CUST Percent")
        customStealPctBox = mkBox(row, customStealPercent, 50, 56, function(v)
            local value = autoGrabModule.setCustomPercent(v)
            customStealPctBox.Text = tostring(value)
            saveAllSettings()
        end)
    end

    do
        local row = mkRow(stealPage, 30)
        mkLabel(row, "Normal Radius")
        normalStealRadiusBox = mkBox(row, StealRadii.Normal, 50, 56, function(v)
            local value = autoGrabModule.setNormalRadius(v)
            CONFIG.STEAL_RANGE = value
            normalStealRadiusBox.Text = tostring(value)
            if radInput then radInput.Text = tostring(value) end
            saveAllSettings()
        end)
        radInput = normalStealRadiusBox
    end

    do
        local row = mkRow(stealPage, 30)
        mkLabel(row, "Semi Radius")
        semiStealRadiusBox = mkBox(row, StealRadii.Semi, 50, 56, function(v)
            local value = autoGrabModule.setSemiRadius(v)
            semiStealRadiusBox.Text = tostring(value)
            saveAllSettings()
        end)
    end



    local combatPage = contentPages["Combat"]

    mkSect(combatPage, "Aimbots")
    autoBatSetVisual = mkToggle(combatPage, "Auto Bat", function(on)
        if on then
            if batV2Enabled then stopBatV2() end
            enableAutoBat()
            if batV2SetVisual then batV2SetVisual(false) end
            if mobSetBatV2 then mobSetBatV2(false) end
        else
            disableAutoBat()
        end
        if mobSetAutoBat then mobSetAutoBat(on) end
        saveAllSettings()
    end)

    batV2SetVisual = mkToggle(combatPage, "Bat V2", function(on)
        if on then
            if autoBatEnabled then disableAutoBat() end
            startBatV2()
            if autoBatSetVisual then autoBatSetVisual(false) end
            if mobSetAutoBat then mobSetAutoBat(false) end
        else
            stopBatV2()
        end
        if mobSetBatV2 then mobSetBatV2(batV2Enabled) end
        saveAllSettings()
    end)

    do
        local row = mkRow(combatPage, 34)
        mkLabel(row, "Bat V2 Version")
        batV2EngineBtnRef = mkSelector(row,
            batV2Engine == "Bless" and "Version 2" or "Version 1",
            {"Version 1", "Version 2"}, function()
                uiVisual.setBatV2Engine(batV2Engine == "Rival" and "Bless" or "Rival")
                saveAllSettings()
            end)
        uiVisual.refreshBatV2Engine()
    end

    do
        local row = mkRow(combatPage, 30)
        mkLabel(row, "Normal Aimbot Speed")
        normalAimbotSpeedBox = mkBox(row, BAT_AIMBOT_SPEED, 50, 56, function(v)
            BAT_AIMBOT_SPEED = math.clamp(v, 0.01, 500)
            normalAimbotSpeedBox.Text = tostring(BAT_AIMBOT_SPEED)
            saveAllSettings()
        end)
    end

    do
        local row = mkRow(combatPage, 30)
        mkLabel(row, "Bat V2 Speed")
        batV2SpeedBox = mkBox(row, BAT_V2_SPEED, 50, 56, function(v)
            BAT_V2_SPEED = math.clamp(v, 0.01, 500)
            batV2SpeedBox.Text = tostring(BAT_V2_SPEED)
            uiVisual.syncBatV2Speed()
            saveAllSettings()
        end)
    end

    _G.LuckTPBatSetVisual = mkToggle(combatPage, "TP Bat", function(on)
        if on then startTPBat() else stopTPBat() end
        saveAllSettings()
    end)

    do
        local row = mkRow(combatPage, 30)
        mkLabel(row, "Sword Skin")
        swordSkinBtnRef = mkSelector(row, currentSwordSkin, SWORD_SKIN_ORDER, function(btn)
            local index = 1
            for i, name in ipairs(SWORD_SKIN_ORDER) do
                if name == currentSwordSkin then index = i; break end
            end
            index = index % #SWORD_SKIN_ORDER + 1
            setSwordSkin(SWORD_SKIN_ORDER[index])
            btn.Text = currentSwordSkin
            saveAllSettings()
        end)
        swordSkinBtnRef.Text = currentSwordSkin
    end

    mkSect(combatPage, "Counters")
    setBatCounterVisual = mkToggle(combatPage, "Bat Counter", function(on)
        setBatCounterState(on)
        saveAllSettings()
    end)

    setMedusaVisual = mkToggle(combatPage, "Medusa Counter", function(on) setMedusaCounterState(on); saveAllSettings() end)

    mkSect(combatPage, "Defense")
    setAntiRagVisual = mkToggle(combatPage, "Anti Ragdoll", function(on)
        setAntiRag(on)
        saveAllSettings()
    end)

    setAntiDieVisual = mkToggle(combatPage, "Anti Die", function(on)
        if on then startAntiDie() else stopAntiDie() end
        saveAllSettings()
    end)
    if setAntiDieVisual then setAntiDieVisual(antiDieEnabled) end

    bodyLockSetVisual = mkToggle(combatPage, "Body Lock", function(on)
        bodyLockEnabled = on
        if on then
            if _blSuppressCount == 0 then startBodyLock() end
        else
            stopBodyLock()
        end
        saveAllSettings()
    end)
    do
        local row = mkRow(combatPage, 30)
        mkLabel(row, "Body Lock Range")
        bodyLockRangeBox = mkBox(row, bodyLockRange, 50, 56, function(v)
            if v and v > 0 then
                bodyLockRange = math.clamp(math.floor(v), 5, 200)
                if bodyLockRangeBox then bodyLockRangeBox.Text = tostring(bodyLockRange) end
                saveAllSettings()
            end
        end)
    end


    mkSect(combatPage, "Audio")
    do
        local row = mkRow(combatPage, 38)
        mkLabel(row, "Music Player")
        local openMusicButton = Instance.new("TextButton", row)
        openMusicButton.Name = "OpenMusicPlayer"
        openMusicButton.Size = UDim2.fromOffset(66, 24)
        openMusicButton.AnchorPoint = Vector2.new(1, 0.5)
        openMusicButton.Position = UDim2.new(1, -8, 0.5, 0)
        openMusicButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        openMusicButton.BackgroundTransparency = 0.1
        openMusicButton.BorderSizePixel = 0
        openMusicButton.Text = "OPEN"
        openMusicButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        openMusicButton.Font = Enum.Font.GothamBold
        openMusicButton.TextSize = 10
        openMusicButton.AutoButtonColor = false
        openMusicButton.ZIndex = 9
        Instance.new("UICorner", openMusicButton).CornerRadius = UDim.new(0, 7)
        local openMusicStroke = Instance.new("UIStroke", openMusicButton)
        openMusicStroke.Color = Color3.fromRGB(115, 115, 122)
        openMusicStroke.Thickness = 1
        openMusicStroke.Transparency = 0.25
        openMusicButton.Activated:Connect(function()
            local playerApi = _G.LuckMusicPlayer
            if playerApi and playerApi.toggle then
                playerApi.toggle(openMusicButton)
            end
        end)
    end

    local mainPage = contentPages["Main"]

    mkSect(mainPage, "Auto Carry")
    autoCarry.setVisual = mkToggle(mainPage, "Auto Carry", function(on)
        autoCarry.SetEnabled(on)
        saveAllSettings()
    end)
    do
        local row = mkRow(mainPage, 98)
        row.Name = "AutoCarryModes"
        local label = mkLabel(row, "Mode")
        label.Size = UDim2.new(1, -20, 0, 20)
        label.Position = UDim2.new(0, 10, 0, 4)
        local holder = Instance.new("Frame", row)
        holder.Name = "Modes"
        holder.Size = UDim2.new(1, -20, 0, 30)
        holder.Position = UDim2.new(0, 10, 0, 30)
        holder.BackgroundTransparency = 1
        holder.ZIndex = 8
        local hint = Instance.new("TextLabel", row)
        hint.Size = UDim2.new(1, -20, 0, 28)
        hint.Position = UDim2.new(0, 10, 0, 64)
        hint.BackgroundTransparency = 1
        hint.TextColor3 = GRAY
        hint.Font = Enum.Font.Gotham
        hint.TextSize = 10
        hint.TextWrapped = true
        hint.TextXAlignment = Enum.TextXAlignment.Left
        hint.ZIndex = 8
        local buttons = {}
        autoCarry.refreshModes = function()
            for mode, button in pairs(buttons) do
                local selected = autoCarry.mode == mode
                button.BackgroundColor3 = selected and TRACK_ACTIVE or INP
                button.TextColor3 = selected and Color3.fromRGB(20, 20, 20) or GRAY
                local edge = button:FindFirstChildOfClass("UIStroke")
                edge.Color = selected and WHITE or ROW_BORDER
                edge.Transparency = selected and 0.15 or 0.55
            end
            hint.Text = autoCarry.mode == "Soft Steal"
                and "Switches to Carry near enemy podiums."
                or "Switches to Carry when you pick up a brainrot."
        end
        for index, mode in ipairs({"On Pick Up", "Soft Steal"}) do
            local button = Instance.new("TextButton", holder)
            button.Name = mode
            button.Size = UDim2.new(0.5, -3, 1, 0)
            button.Position = UDim2.new((index - 1) * 0.5, index == 1 and 0 or 3, 0, 0)
            button.BorderSizePixel = 0
            button.Text = mode
            button.Font = Enum.Font.GothamBold
            button.TextSize = 10
            button.AutoButtonColor = false
            button.ZIndex = 9
            Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)
            local edge = Instance.new("UIStroke", button)
            edge.Thickness = 1
            buttons[mode] = button
            button.Activated:Connect(function()
                if autoCarry.mode == mode then return end
                autoCarry.Stop()
                autoCarry.mode = mode
                if autoCarry.enabled then autoCarry.Start() end
                autoCarry.refreshModes()
                saveAllSettings()
            end)
        end
    end
    do
        local row = mkRow(mainPage, 54)
        row.Name = "SoftStealRange"
        local label = mkLabel(row, "Soft Steal Range")
        autoCarry.rangeBox = mkBox(row, autoCarry.range, 56, 66)
        autoCarry.rangeBox.FocusLost:Connect(function()
            local value = tonumber(autoCarry.rangeBox.Text)
            if validNumber(value) then autoCarry.range = math.clamp(value, 1, 100) end
            autoCarry.rangeBox.Text = tostring(autoCarry.range)
            saveAllSettings()
        end)
        label.Size = UDim2.new(1, -86, 0, 24)
        label.Position = UDim2.new(0, 10, 0, 6)
        autoCarry.rangeBox.Position = UDim2.new(1, -66, 0, 6)
        local hint = Instance.new("TextLabel", row)
        hint.Size = UDim2.new(1, -20, 0, 14)
        hint.Position = UDim2.new(0, 10, 0, 34)
        hint.BackgroundTransparency = 1
        hint.Text = "1–100 studs · Soft Steal only"
        hint.TextColor3 = GRAY
        hint.Font = Enum.Font.Gotham
        hint.TextSize = 9
        hint.TextXAlignment = Enum.TextXAlignment.Left
        hint.ZIndex = 8
    end
    autoCarry.RefreshUI()

    mkSect(mainPage, "Weapon Skins")
    do
        local skins = uiVisual.weaponSkins
        for _, entry in ipairs({{"sword", "Espada"}, {"medusa", "Medusa"}}) do
            local kind = entry[1]
            local row = mkRow(mainPage, 36)
            row.Name = "WeaponSkin_" .. kind
            mkLabel(row, entry[2])
            local button = mkSelector(row, skins[kind], skins.options[kind], function()
                local options, index = skins.options[kind], 1
                for i, value in ipairs(options) do
                    if value == skins[kind] then index = i; break end
                end
                skins.Set(kind, options[index % #options + 1])
                saveAllSettings()
            end)
            skins[kind .. "Button"] = button
        end
        skins.RefreshUI()
    end

    mkSect(mainPage, "Backgrounds")
    do
        local row = mkRow(mainPage, 78)
        local cards = {}
        for index, asset in ipairs(uiVisual.backgrounds) do
            local card = Instance.new("ImageButton", row)
            card.Name = "BackgroundChoice" .. index
            card.Position = UDim2.new((index - 1) / #uiVisual.backgrounds, 6, 0, 6)
            card.Size = UDim2.new(1 / #uiVisual.backgrounds, -12, 1, -12)
            card.BackgroundColor3 = BG
            card.Image = asset
            card.ScaleType = Enum.ScaleType.Crop
            card.AutoButtonColor = false
            card.ClipsDescendants = true
            card.ZIndex = 8
            Instance.new("UICorner", card).CornerRadius = UDim.new(0, 9)
            local border = Instance.new("UIStroke", card)
            border.Thickness = 1.5
            local badge = Instance.new("TextLabel", card)
            badge.Size = UDim2.fromOffset(24, 20)
            badge.Position = UDim2.fromOffset(5, 5)
            badge.BackgroundColor3 = BG
            badge.BackgroundTransparency = 0.18
            badge.Text = tostring(index)
            badge.Font = Enum.Font.GothamBold
            badge.TextSize = 11
            badge.TextColor3 = WHITE
            badge.ZIndex = 9
            Instance.new("UICorner", badge).CornerRadius = UDim.new(0, 5)
            cards[index] = border
            card.Activated:Connect(function()
                if uiVisual.backgroundIndex == index then return end
                uiVisual.backgroundIndex = index
                uiVisual.refreshBackground(true)
                saveAllSettings()
            end)
        end
        uiVisual.refreshBackgroundCards = function()
            for index, border in ipairs(cards) do
                uiVisual.tween(border, {Color = index == uiVisual.backgroundIndex and WHITE or ROW_BORDER,
                    Transparency = index == uiVisual.backgroundIndex and 0 or 0.60}, 0.18)
            end
        end
        uiVisual.refreshBackgroundCards()
    end

    mkSect(mainPage, "Word")
    do
        local row = mkRow(mainPage, 30)
        mkLabel(row, "Logo")
        wordSelectorBtnRef = mkSelector(row, WORD_NAMES[currentWordIndex], WORD_NAMES, function(btn)
            currentWordIndex = currentWordIndex % #WORD_ASSETS + 1
            btn.Text = WORD_NAMES[currentWordIndex]
            if titleLogoRef then
                titleLogoRef.Image = WORD_ASSETS[currentWordIndex]
                titleLogoRef.Size = WORD_SIZES[currentWordIndex] or WORD_SIZES[1]
                titleLogoRef.Position = WORD_POSITIONS[currentWordIndex] or WORD_POSITIONS[1]
            end
            saveAllSettings()
        end)
        wordSelectorBtnRef.Text = WORD_NAMES[currentWordIndex]
    end

    mkSect(mainPage, "Visual")
    do
        local row = mkRow(mainPage, 30)
        mkLabel(row, "Sky Theme")
        local currentIndex = 1
        for i, entry in ipairs(CANDY_SKY_ORDER) do
            if entry[2] == currentSkyTheme then currentIndex = i; break end
        end
        local container = Instance.new("Frame", row)
        container.Size = UDim2.new(0, 150, 1, 0)
        container.Position = UDim2.new(1, -158, 0, 0)
        container.BackgroundTransparency = 1
        container.ZIndex = 8

        local leftBtn = Instance.new("TextButton", container)
        leftBtn.Size = UDim2.new(0, 32, 0, 26)
        leftBtn.Position = UDim2.new(0, 0, 0.5, -13)
        leftBtn.BackgroundColor3 = INP
        leftBtn.BackgroundTransparency = 0.7
        leftBtn.BorderSizePixel = 0
        leftBtn.Text = "<"
        leftBtn.TextColor3 = WHITE
        leftBtn.Font = Enum.Font.GothamBlack
        leftBtn.TextSize = 13
        leftBtn.AutoButtonColor = false
        leftBtn.ZIndex = 9
        Instance.new("UICorner", leftBtn).CornerRadius = UDim.new(0, 6)
        local leftStroke = Instance.new("UIStroke", leftBtn)
        leftStroke.Color = ROW_BORDER
        leftStroke.Thickness = 1

        skySelectorLabel = Instance.new("TextLabel", container)
        skySelectorLabel.Size = UDim2.new(0, 80, 0, 26)
        skySelectorLabel.Position = UDim2.new(0.5, -40, 0.5, -13)
        skySelectorLabel.BackgroundTransparency = 1
        skySelectorLabel.Text = CANDY_SKY_ORDER[currentIndex][2]
        skySelectorLabel.TextColor3 = WHITE
        skySelectorLabel.Font = Enum.Font.GothamBlack
        skySelectorLabel.TextSize = 12
        skySelectorLabel.TextXAlignment = Enum.TextXAlignment.Center
        skySelectorLabel.ZIndex = 9

        local rightBtn = Instance.new("TextButton", container)
        rightBtn.Size = UDim2.new(0, 32, 0, 26)
        rightBtn.Position = UDim2.new(1, -32, 0.5, -13)
        rightBtn.BackgroundColor3 = INP
        rightBtn.BackgroundTransparency = 0.7
        rightBtn.BorderSizePixel = 0
        rightBtn.Text = ">"
        rightBtn.TextColor3 = WHITE
        rightBtn.Font = Enum.Font.GothamBlack
        rightBtn.TextSize = 13
        rightBtn.AutoButtonColor = false
        rightBtn.ZIndex = 9
        Instance.new("UICorner", rightBtn).CornerRadius = UDim.new(0, 6)
        local rightStroke = Instance.new("UIStroke", rightBtn)
        rightStroke.Color = ROW_BORDER
        rightStroke.Thickness = 1

        local function updateSkySelector(direction)
            local idx = 1
            for i, entry in ipairs(CANDY_SKY_ORDER) do
                if entry[2] == currentSkyTheme then idx = i; break end
            end
            local newIdx = idx + direction
            if newIdx < 1 then newIdx = #CANDY_SKY_ORDER end
            if newIdx > #CANDY_SKY_ORDER then newIdx = 1 end
            setSkyTheme(CANDY_SKY_ORDER[newIdx][2])
            saveAllSettings()
        end
        leftBtn.MouseButton1Click:Connect(function() updateSkySelector(-1) end)
        rightBtn.MouseButton1Click:Connect(function() updateSkySelector(1) end)
    end

    _G.LuckRagdollTimerSetVisual = mkToggle(mainPage, "Ragdoll Timer", function(on)
        if on then startRagdollTimer() else stopRagdollTimer() end
        saveAllSettings()
    end)

    mkSect(mainPage, "Skin collection")
    do
        local heading = mkRow(mainPage, 34)
        accSelectorLabel = mkLabel(heading, currentAccessoryPack)
        local off = Instance.new("TextButton", heading)
        off.Size = UDim2.fromOffset(76, 24)
        off.Position = UDim2.new(1, -84, 0.5, -12)
        off.BackgroundColor3 = INP
        off.Text = "OFF"
        off.Font = Enum.Font.GothamBold
        off.TextSize = 10
        off.TextColor3 = WHITE
        off.AutoButtonColor = false
        off.ZIndex = 9
        Instance.new("UICorner", off).CornerRadius = UDim.new(0, 7)
        local row = mkRow(mainPage, 248)
        local grid = Instance.new("Frame", row)
        grid.Size = UDim2.new(1, -12, 1, -12)
        grid.Position = UDim2.fromOffset(6, 6)
        grid.BackgroundTransparency = 1
        local layout = Instance.new("UIGridLayout", grid)
        layout.CellSize = UDim2.new(0.5, -4, 0, 73)
        layout.CellPadding = UDim2.fromOffset(8, 8)
        layout.FillDirectionMaxCells = 2
        layout.SortOrder = Enum.SortOrder.LayoutOrder
        local cards = {}
        local function selectPack(name)
            currentAccessoryPack = name
            accSelectorLabel.Text = name
            uiVisual.refreshSkins()
            pcall(refreshSkinVisuals, name)
            saveAllSettings()
        end
        for index = 1, 6 do
            local name = "Bleed " .. index
            local card = Instance.new("TextButton", grid)
            card.Name = "SkinChoice" .. index
            card.LayoutOrder = index
            card.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
            card.BorderSizePixel = 0
            card.Text = ""
            card.AutoButtonColor = false
            card.ZIndex = 8
            Instance.new("UICorner", card).CornerRadius = UDim.new(0, 11)
            local edge = Instance.new("UIStroke", card)
            edge.Thickness = 1
            local number = Instance.new("TextLabel", card)
            number.Size = UDim2.fromOffset(28, 28)
            number.Position = UDim2.fromOffset(10, 9)
            number.BackgroundColor3 = Color3.fromRGB(34, 34, 34)
            number.Text = string.format("%02d", index)
            number.TextColor3 = WHITE
            number.Font = Enum.Font.GothamBold
            number.TextSize = 12
            number.ZIndex = 9
            Instance.new("UICorner", number).CornerRadius = UDim.new(0, 8)
            local title = Instance.new("TextLabel", card)
            title.Size = UDim2.new(1, -54, 0, 28)
            title.Position = UDim2.fromOffset(46, 9)
            title.BackgroundTransparency = 1
            title.Text = name
            title.TextColor3 = WHITE
            title.Font = Enum.Font.GothamBold
            title.TextSize = 11
            title.TextXAlignment = Enum.TextXAlignment.Left
            title.ZIndex = 9
            local caption = Instance.new("TextLabel", card)
            caption.Size = UDim2.new(1, -20, 0, 18)
            caption.Position = UDim2.fromOffset(10, 45)
            caption.BackgroundTransparency = 1
            caption.Text = index <= 3 and "ORIGINAL PACK" or "MIXED OUTFIT"
            caption.TextColor3 = GRAY
            caption.Font = Enum.Font.Gotham
            caption.TextSize = 9
            caption.TextXAlignment = Enum.TextXAlignment.Left
            caption.ZIndex = 9
            cards[name] = {card = card, edge = edge, caption = caption, index = index}
            card.Activated:Connect(function() selectPack(name) end)
        end
        uiVisual.refreshSkins = function()
            for name, refs in pairs(cards) do
                local selected = name == currentAccessoryPack
                uiVisual.tween(refs.edge, {Color = selected and WHITE or ROW_BORDER,
                    Transparency = selected and 0.05 or 0.60}, 0.18)
                uiVisual.tween(refs.card, {BackgroundColor3 = selected and Color3.fromRGB(38, 38, 38) or Color3.fromRGB(15, 15, 15)}, 0.18)
                refs.caption.Text = selected and "SELECTED" or (refs.index <= 3 and "ORIGINAL PACK" or "MIXED OUTFIT")
            end
            off.Text = currentAccessoryPack == "Off" and "OFF  ✓" or "OFF"
        end
        off.Activated:Connect(function() selectPack("Off") end)
        uiVisual.refreshSkins()
    end

    setHeadlessVisual = mkToggle(mainPage, "Headless", function(on)
        headlessEnabled = on
        if on then
            applyVisualHeadless(LP.Character)
        else
            restoreVisualHeadless(LP.Character)
        end
        saveAllSettings()
    end)

    setKorbloxVisual = mkToggle(mainPage, "Korblox", function(on)
        korbloxEnabled = on
        if on then
            applyVisualKorblox(LP.Character)
        else
            restoreVisualKorblox(LP.Character)
        end
        saveAllSettings()
    end)

    do
        local row = mkRow(mainPage, 30)
        mkLabel(row, "Anim Pack")
        local currentIndex = 1
        for i, entry in ipairs(ANIM_PACK_ORDER) do
            if entry[2] == currentAnimPack then currentIndex = i; break end
        end
        local container = Instance.new("Frame", row)
        container.Size = UDim2.new(0, 150, 1, 0)
        container.Position = UDim2.new(1, -158, 0, 0)
        container.BackgroundTransparency = 1
        container.ZIndex = 8

        local leftBtn = Instance.new("TextButton", container)
        leftBtn.Size = UDim2.new(0, 32, 0, 26)
        leftBtn.Position = UDim2.new(0, 0, 0.5, -13)
        leftBtn.BackgroundColor3 = INP
        leftBtn.BackgroundTransparency = 0.7
        leftBtn.BorderSizePixel = 0
        leftBtn.Text = "<"
        leftBtn.TextColor3 = WHITE
        leftBtn.Font = Enum.Font.GothamBlack
        leftBtn.TextSize = 13
        leftBtn.AutoButtonColor = false
        leftBtn.ZIndex = 9
        Instance.new("UICorner", leftBtn).CornerRadius = UDim.new(0, 6)
        local leftStroke = Instance.new("UIStroke", leftBtn)
        leftStroke.Color = ROW_BORDER
        leftStroke.Thickness = 1

        animSelectorLabel = Instance.new("TextLabel", container)
        animSelectorLabel.Size = UDim2.new(0, 80, 0, 26)
        animSelectorLabel.Position = UDim2.new(0.5, -40, 0.5, -13)
        animSelectorLabel.BackgroundTransparency = 1
        animSelectorLabel.Text = ANIM_PACK_ORDER[currentIndex][2]
        animSelectorLabel.TextColor3 = WHITE
        animSelectorLabel.Font = Enum.Font.GothamBlack
        animSelectorLabel.TextSize = 12
        animSelectorLabel.TextXAlignment = Enum.TextXAlignment.Center
        animSelectorLabel.ZIndex = 9

        local rightBtn = Instance.new("TextButton", container)
        rightBtn.Size = UDim2.new(0, 32, 0, 26)
        rightBtn.Position = UDim2.new(1, -32, 0.5, -13)
        rightBtn.BackgroundColor3 = INP
        rightBtn.BackgroundTransparency = 0.7
        rightBtn.BorderSizePixel = 0
        rightBtn.Text = ">"
        rightBtn.TextColor3 = WHITE
        rightBtn.Font = Enum.Font.GothamBlack
        rightBtn.TextSize = 13
        rightBtn.AutoButtonColor = false
        rightBtn.ZIndex = 9
        Instance.new("UICorner", rightBtn).CornerRadius = UDim.new(0, 6)
        local rightStroke = Instance.new("UIStroke", rightBtn)
        rightStroke.Color = ROW_BORDER
        rightStroke.Thickness = 1

        local function updateAnimSelector(direction)
            local idx = 1
            for i, entry in ipairs(ANIM_PACK_ORDER) do
                if entry[2] == currentAnimPack then idx = i; break end
            end
            local newIdx = idx + direction
            if newIdx < 1 then newIdx = #ANIM_PACK_ORDER end
            if newIdx > #ANIM_PACK_ORDER then newIdx = 1 end
            local packName = ANIM_PACK_ORDER[newIdx][2]
            if packName == "Off" then
                stopAnimPack()
            else
                startAnimPack(packName)
            end
            saveAllSettings()
        end
        leftBtn.MouseButton1Click:Connect(function() updateAnimSelector(-1) end)
        rightBtn.MouseButton1Click:Connect(function() updateAnimSelector(1) end)
    end

    setESPVIsual = mkToggle(mainPage, "Player ESP", function(on)
        toggleESP(on)
        saveAllSettings()
    end)

    setEnemyLineVisual = mkToggle(mainPage, "Hitbox Line", function(on)
        toggleEnemyLine(on)
        saveAllSettings()
    end)

    local stretchToggleSetter
    stretchToggleSetter = mkToggle(mainPage, "Stretch Rez", function(on)
        if on then enableStretch() else disableStretch() end
        stretchEnabled = on
        saveAllSettings()
    end)
    _G.stretchToggleSetter = stretchToggleSetter
    stretchToggleSetter(stretchEnabled)

    setAntiLagVisual = mkToggle(mainPage, "Anti Lag", function(on)
        if on then enableAntiLag() else disableAntiLag() end
        saveAllSettings()
    end)


    mkSect(mainPage, "Interface")
    setHideButtonsVisual = mkToggle(mainPage, "Hide Buttons", function(on)
        mobileButtonsHidden = on
        applyMobileButtonsVisibility()
        saveAllSettings()
    end)

    setEditModeVisual = mkToggle(mainPage, "Edit Button", function(on)
        toggleEditMode(on)
        if on and uiLocked then
            editModeEnabled = false
            setEditModeVisual(false)
        end
        saveAllSettings()
    end)
    if setEditModeVisual then setEditModeVisual(editModeEnabled) end

    setLockUIVisual = mkToggle(mainPage, "Lock UI", function(on)
        toggleLockUI(on)
        if on and editModeEnabled then
            editModeEnabled = false
            if setEditModeVisual then setEditModeVisual(false) end
        end
        saveAllSettings()
    end)

    do
        local refreshers = {}
        local function makeScaleSlider(label, low, high, step, getValue, applyValue, labelKey)
            local row = mkRow(mainPage, 66)
            local title = mkLabel(row, label)
            title.Size = UDim2.new(0.7, 0, 0, 28)
            local value = Instance.new("TextLabel", row)
            value.Size = UDim2.new(0.25, -10, 0, 28)
            value.Position = UDim2.new(0.75, 0, 0, 0)
            value.BackgroundTransparency = 1
            value.TextColor3 = WHITE
            value.Font = Enum.Font.GothamBold
            value.TextSize = 12
            value.TextXAlignment = Enum.TextXAlignment.Right
            value.ZIndex = 9
            _G[labelKey] = value
            local hit = Instance.new("TextButton", row)
            hit.Name = "ScaleSliderTrack"
            hit:SetAttribute("NoPressAnimation", true)
            hit.Size = UDim2.new(1, -86, 0, 30)
            hit.Position = UDim2.fromOffset(43, 29)
            hit.BackgroundTransparency = 1
            hit.Text = ""
            hit.AutoButtonColor = false
            hit.ZIndex = 9
            local track = Instance.new("Frame", hit)
            track.Size = UDim2.new(1, 0, 0, 5)
            track.Position = UDim2.new(0, 0, 0.5, -2)
            track.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
            track.BorderSizePixel = 0
            track.ZIndex = 9
            Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)
            local fill = Instance.new("Frame", track)
            fill.BackgroundColor3 = Color3.fromRGB(205, 205, 205)
            fill.BorderSizePixel = 0
            fill.ZIndex = 10
            Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)
            local knob = Instance.new("Frame", track)
            knob.AnchorPoint = Vector2.new(0.5, 0.5)
            knob.Size = UDim2.fromOffset(13, 13)
            knob.BackgroundColor3 = WHITE
            knob.BorderSizePixel = 0
            knob.ZIndex = 11
            Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)
            local function refresh()
                local current = getValue()
                local ratio = math.clamp((current - low) / (high - low), 0, 1)
                value.Text = string.format("%.2f", labelKey == "uiScaleValueLabel" and current / 100 or current)
                fill.Size = UDim2.new(ratio, 0, 1, 0)
                knob.Position = UDim2.new(ratio, 0, 0.5, 0)
            end
            local function setValue(nextValue)
                local rounded = low + math.floor((nextValue - low) / step + 0.5) * step
                rounded = math.clamp(rounded, low, high)
                if math.abs(rounded - getValue()) > 0.00001 then applyValue(rounded) end
                refresh()
            end
            for _, direction in ipairs({-1, 1}) do
                local button = Instance.new("TextButton", row)
                button.Size = UDim2.fromOffset(26, 26)
                button.Position = direction == -1 and UDim2.fromOffset(9, 31) or UDim2.new(1, -35, 0, 31)
                button.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
                button.BorderSizePixel = 0
                button.Text = direction == -1 and "−" or "+"
                button.TextColor3 = WHITE
                button.Font = Enum.Font.GothamBold
                button.TextSize = 16
                button.ZIndex = 10
                Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)
                button.Activated:Connect(function()
                    setValue(getValue() + direction * step)
                    saveAllSettings()
                end)
            end
            local dragInput = nil
            local wasScrolling = true
            local function updatePointer(x)
                if hit.AbsoluteSize.X <= 0 then return end
                local ratio = math.clamp((x - hit.AbsolutePosition.X) / hit.AbsoluteSize.X, 0, 1)
                setValue(low + ratio * (high - low))
            end
            hit.InputBegan:Connect(function(input)
                if dragInput then return end
                if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
                dragInput = input
                wasScrolling = mainPage.ScrollingEnabled
                mainPage.ScrollingEnabled = false
                uiVisual.tween(knob, {Size = UDim2.fromOffset(17, 17)}, 0.15)
                updatePointer(input.Position.X)
            end)
            local changed = UIS.InputChanged:Connect(function(input)
                if not dragInput then return end
                if input == dragInput or (dragInput.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement) then
                    updatePointer(input.Position.X)
                end
            end)
            local ended = UIS.InputEnded:Connect(function(input)
                if not dragInput then return end
                if input == dragInput or (dragInput.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseButton1) then
                    dragInput = nil
                    mainPage.ScrollingEnabled = wasScrolling
                    uiVisual.tween(knob, {Size = UDim2.fromOffset(13, 13)}, 0.15)
                    saveAllSettings()
                end
            end)
            row.Destroying:Connect(function() changed:Disconnect(); ended:Disconnect() end)
            refresh()
            table.insert(refreshers, refresh)
        end
        makeScaleSlider("Button Scale", 0.5, 1.5, 0.05, function() return buttonScaleValue end,
            function(value) applyButtonScale(value) end, "buttonScaleValueLabel")
        makeScaleSlider("UI Scale", 50, 150, 5, function() return uiScaleValue end, function(value)
            uiScaleValue = value
            if mainUIScale then mainUIScale.Scale = value / 100 end
            if pbScale then pbScale.Scale = value / 100 end
        end, "uiScaleValueLabel")
        uiVisual.refreshSliders = function() for _, refresh in ipairs(refreshers) do refresh() end end
    end

    mkSect(mainPage, "Config")

    do
        local row = mkRow(mainPage, 44)
        row.Size = UDim2.new(1, 0, 0, 44)
        local saveBtn = Instance.new("TextButton", row)
        saveBtn.Size = UDim2.new(1, -12, 0.8, 0)
        saveBtn.Position = UDim2.new(0, 6, 0.1, 0)
        saveBtn.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
        saveBtn.BackgroundTransparency = 0.5
        saveBtn.BorderSizePixel = 0
        saveBtn.Text = "SAVE NOW"
        saveBtn.TextColor3 = WHITE
        saveBtn.Font = Enum.Font.GothamBold
        saveBtn.TextSize = 13
        saveBtn.TextStrokeColor3 = Color3.fromRGB(60, 60, 60)
        saveBtn.TextStrokeTransparency = 0
        saveBtn.AutoButtonColor = false
        saveBtn.ZIndex = 8
        Instance.new("UICorner", saveBtn).CornerRadius = UDim.new(0, 8)
        local saveStroke = Instance.new("UIStroke", saveBtn)
        saveStroke.Color = ROW_BORDER
        saveStroke.Thickness = 1.2
        saveStroke.Transparency = 0.5
        saveBtn.MouseButton1Click:Connect(function()
            saveAllSettings()
        end)
    end

    do
        local row = mkRow(mainPage, 44)
        row.Size = UDim2.new(1, 0, 0, 44)
        local resetPosBtn = Instance.new("TextButton", row)
        resetPosBtn.Size = UDim2.new(1, -12, 0.8, 0)
        resetPosBtn.Position = UDim2.new(0, 6, 0.1, 0)
        resetPosBtn.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
        resetPosBtn.BackgroundTransparency = 0.5
        resetPosBtn.BorderSizePixel = 0
        resetPosBtn.Text = "RESET POSITIONS"
        resetPosBtn.TextColor3 = WHITE
        resetPosBtn.Font = Enum.Font.GothamBold
        resetPosBtn.TextSize = 13
        resetPosBtn.TextStrokeColor3 = Color3.fromRGB(60, 60, 60)
        resetPosBtn.TextStrokeTransparency = 0
        resetPosBtn.AutoButtonColor = false
        resetPosBtn.ZIndex = 8
        Instance.new("UICorner", resetPosBtn).CornerRadius = UDim.new(0, 8)
        local resetStroke = Instance.new("UIStroke", resetPosBtn)
        resetStroke.Color = ROW_BORDER
        resetStroke.Thickness = 1.2
        resetStroke.Transparency = 0.5
        local resetDebounce = false
        resetPosBtn.MouseButton1Click:Connect(function()
            if resetDebounce then return end
            resetDebounce = true
            resetFloatingPositions()
            saveAllSettings()
            resetPosBtn.Text = "RESET ✓"
            task.delay(1.2, function()
                if resetPosBtn and resetPosBtn.Parent then
                    resetPosBtn.Text = "RESET POSITIONS"
                    resetDebounce = false
                end
            end)
        end)
    end

    do
        local row = mkRow(mainPage, 44)
        row.Size = UDim2.new(1, 0, 0, 44)
        local delBtn = Instance.new("TextButton", row)
        delBtn.Size = UDim2.new(1, -12, 0.8, 0)
        delBtn.Position = UDim2.new(0, 6, 0.1, 0)
        delBtn.BackgroundColor3 = Color3.fromRGB(77, 77, 77)
        delBtn.BackgroundTransparency = 0.5
        delBtn.BorderSizePixel = 0
        delBtn.Text = "DELETE SETTINGS"
        delBtn.TextColor3 = WHITE
        delBtn.Font = Enum.Font.GothamBold
        delBtn.TextSize = 13
        delBtn.TextStrokeColor3 = Color3.fromRGB(60, 60, 60)
        delBtn.TextStrokeTransparency = 0
        delBtn.AutoButtonColor = false
        delBtn.ZIndex = 8
        Instance.new("UICorner", delBtn).CornerRadius = UDim.new(0, 8)
        local delStroke = Instance.new("UIStroke", delBtn)
        delStroke.Color = ROW_BORDER
        delStroke.Thickness = 1.2
        delStroke.Transparency = 0.5
        local deleteState = 0
        local originalDeleteText = "DELETE SETTINGS"
        local delDebounce = false
        delBtn.MouseButton1Click:Connect(function()
            if delDebounce then return end
            if deleteState == 0 then
                deleteState = 1
                delBtn.Text = "CONFIRM?"
                delBtn.BackgroundColor3 = Color3.fromRGB(110, 110, 110)
                task.delay(2, function()
                    if delBtn and delBtn.Parent and deleteState == 1 then
                        deleteState = 0
                        delBtn.Text = originalDeleteText
                        delBtn.BackgroundColor3 = Color3.fromRGB(77, 77, 77)
                    end
                end)
            elseif deleteState == 1 then
                delDebounce = true
                local success = pcall(resetToFactoryDefaults)
                delBtn.Text = success and "DELETED ✓" or "ERROR"
                delBtn.BackgroundColor3 = Color3.fromRGB(77, 77, 77)
                deleteState = 0
                task.delay(1.5, function()
                    if delBtn and delBtn.Parent then
                        delBtn.Text = originalDeleteText
                        delBtn.BackgroundColor3 = Color3.fromRGB(77, 77, 77)
                        delDebounce = false
                    end
                end)
            end
        end)
    end

    local keyPage = contentPages["Keybinds"]
    mkSect(keyPage, "Keybinds")
    addKeybindRow(keyPage, "Carry Mode", KB.CarryToggle)
    addKeybindRow(keyPage, "Lagger Mode", KB.LaggerMode)
    addKeybindRow(keyPage, "Auto Left", KB.AutoLeft)
    addKeybindRow(keyPage, "Auto Right", KB.AutoRight)
    addKeybindRow(keyPage, "Auto Bat", KB.AutoBat)
    addKeybindRow(keyPage, "Aimbot V2", KB.BatV2)
    addKeybindRow(keyPage, "TP Bat", KB.TPBat)
    addKeybindRow(keyPage, "TP Down", KB.TPFloor)
    addKeybindRow(keyPage, "Drop Brainrot", KB.DropBrainrot)
    addKeybindRow(keyPage, "Insta Reset", KB.InstaReset)

    local spacer = Instance.new("Frame", keyPage)
    spacer.Size = UDim2.new(1, 0, 0, 16)
    spacer.BackgroundTransparency = 1
    spacer.LayoutOrder = getNextOrder(keyPage)
    spacer.ZIndex = 7

    pbFrame = Instance.new("Frame", gui)
    pbFrame.Size = UDim2.new(0, 330, 0, 58)
    pbFrame.Position = UDim2.new(0.5, -165, 1, -104)
    pbFrame.BackgroundColor3 = Color3.fromRGB(7, 7, 9)
    pbFrame.BackgroundTransparency = 0.08
    pbFrame.BorderSizePixel = 0
    pbFrame.Active = true
    pbFrame.ClipsDescendants = true
    pbFrame.Visible = true
    pbFrame.ZIndex = 10

    pbScale = Instance.new("UIScale", pbFrame)
    pbScale.Scale = uiScaleValue / 100

    if savedProgressBarPos then
        pbFrame.Position = UDim2.new(
            savedProgressBarPos.XScale or 0.5,
            savedProgressBarPos.XOffset or -165,
            savedProgressBarPos.YScale or 1,
            savedProgressBarPos.YOffset or -104
        )
    end

    task.defer(function()
        RunService.RenderStepped:Wait()
        if not pbFrame or not pbFrame.Parent then return end
        local cam = workspace.CurrentCamera
        if not cam then return end
        local vp = cam.ViewportSize
        local size = pbFrame.AbsoluteSize
        local pos = pbFrame.AbsolutePosition
        local margin = 8
        local topSafe = 52
        local x = math.clamp(pos.X, margin, math.max(margin, vp.X - size.X - margin))
        local y = math.clamp(pos.Y, topSafe, math.max(topSafe, vp.Y - size.Y - margin))
        pbFrame.Position = UDim2.fromOffset(x, y)
    end)

    Instance.new("UICorner", pbFrame).CornerRadius = UDim.new(0, 12)

    local panelGradient = Instance.new("UIGradient", pbFrame)
    panelGradient.Rotation = 90
    panelGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(15, 15, 18)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(4, 4, 5)),
    })

    local pbSt = Instance.new("UIStroke", pbFrame)
    pbSt.Color = Color3.fromRGB(150, 150, 158)
    pbSt.Thickness = 1
    pbSt.Transparency = 0.48

    local accent = Instance.new("Frame", pbFrame)
    accent.Size = UDim2.new(0, 3, 0, 26)
    accent.Position = UDim2.new(0, 10, 0, 10)
    accent.BackgroundColor3 = Color3.fromRGB(220, 220, 225)
    accent.BackgroundTransparency = 0.05
    accent.BorderSizePixel = 0
    accent.ZIndex = 13
    Instance.new("UICorner", accent).CornerRadius = UDim.new(1, 0)

    local stealLbl = Instance.new("TextLabel", pbFrame)
    stealLbl.Size = UDim2.new(0, 112, 0, 18)
    stealLbl.Position = UDim2.new(0, 20, 0, 8)
    stealLbl.BackgroundTransparency = 1
    stealLbl.Text = "AUTO STEAL"
    stealLbl.TextColor3 = Color3.fromRGB(245, 245, 247)
    stealLbl.Font = Enum.Font.GothamBlack
    stealLbl.TextSize = 11
    stealLbl.TextXAlignment = Enum.TextXAlignment.Left
    stealLbl.ZIndex = 14

    progressStateLbl = Instance.new("TextLabel", pbFrame)
    progressStateLbl.Size = UDim2.new(0, 104, 0, 14)
    progressStateLbl.Position = UDim2.new(0, 20, 0, 25)
    progressStateLbl.BackgroundTransparency = 1
    progressStateLbl.Text = "IDLE"
    progressStateLbl.TextColor3 = Color3.fromRGB(135, 135, 142)
    progressStateLbl.Font = Enum.Font.GothamBold
    progressStateLbl.TextSize = 8
    progressStateLbl.TextXAlignment = Enum.TextXAlignment.Left
    progressStateLbl.ZIndex = 14

    progressPct = Instance.new("TextLabel", pbFrame)
    progressPct.Size = UDim2.new(0, 48, 0, 18)
    progressPct.Position = UDim2.new(1, -118, 0, 8)
    progressPct.BackgroundTransparency = 1
    progressPct.Text = "0%"
    progressPct.TextColor3 = Color3.fromRGB(245, 245, 247)
    progressPct.Font = Enum.Font.GothamBlack
    progressPct.TextSize = 11
    progressPct.TextXAlignment = Enum.TextXAlignment.Right
    progressPct.ZIndex = 14

    progressRadLbl = Instance.new("TextLabel", pbFrame)
    progressRadLbl.Size = UDim2.new(0, 64, 0, 18)
    progressRadLbl.Position = UDim2.new(1, -72, 0, 8)
    progressRadLbl.BackgroundTransparency = 1
    progressRadLbl.Text = "FPS · ms"
    progressRadLbl.TextColor3 = Color3.fromRGB(145, 145, 152)
    progressRadLbl.Font = Enum.Font.GothamBold
    progressRadLbl.TextSize = 8
    progressRadLbl.TextXAlignment = Enum.TextXAlignment.Center
    progressRadLbl.ZIndex = 14

    local progressTrack = Instance.new("Frame", pbFrame)
    progressTrack.Name = "ProgressTrack"
    progressTrack.Size = UDim2.new(1, -24, 0, 6)
    progressTrack.Position = UDim2.new(0, 12, 1, -13)
    progressTrack.BackgroundColor3 = Color3.fromRGB(30, 30, 34)
    progressTrack.BackgroundTransparency = 0.15
    progressTrack.BorderSizePixel = 0
    progressTrack.ClipsDescendants = true
    progressTrack.ZIndex = 12
    Instance.new("UICorner", progressTrack).CornerRadius = UDim.new(1, 0)

    local trackStroke = Instance.new("UIStroke", progressTrack)
    trackStroke.Color = Color3.fromRGB(82, 82, 88)
    trackStroke.Thickness = 1
    trackStroke.Transparency = 0.5

    progressFill = Instance.new("Frame", progressTrack)
    progressFill.Size = UDim2.new(0, 0, 1, 0)
    progressFill.BackgroundColor3 = Color3.fromRGB(225, 225, 230)
    progressFill.BorderSizePixel = 0
    progressFill.ZIndex = 13
    Instance.new("UICorner", progressFill).CornerRadius = UDim.new(1, 0)

    local fillGradient = Instance.new("UIGradient", progressFill)
    fillGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(150, 150, 158)),
        ColorSequenceKeypoint.new(0.55, Color3.fromRGB(245, 245, 248)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(188, 188, 196)),
    })
    drag(pbFrame)
    refreshUIPreferences = function()
        transition = transition + 1
        local tween = uiVisual.tweens[main]
        if tween then tween:Cancel() end
        main.Visible = uiPreferences.visible
        main.GroupTransparency = 0
        main.Position = UDim2.new(0, 20, 0, 2)
        miniBtn.Visible = not uiPreferences.visible
        for index, name in ipairs(tabs) do
            local selected = name == uiPreferences.tab
            if selected then
                tabLine.Position = UDim2.new(0, 5, 0, 42 + (index - 1) * (TAB_H + TAB_GAP))
            end
            contentPages[name].Visible = selected
            contentPages[name].CanvasPosition = Vector2.new(0, uiPreferences.scroll[name] or 0)
            tabButtons[index].TextColor3 = selected and TAB_ACTIVE or TAB_INACT
            tabButtons[index].BackgroundColor3 = selected and Color3.fromRGB(20, 20, 20) or Color3.fromRGB(0, 0, 0)
            tabButtons[index].BackgroundTransparency = selected and 0.12 or 0.45
        end
    end
    refreshUIPreferences()
    uiVisual.decorate(gui)
    task.defer(function()
        RunService.Heartbeat:Wait()
        for name, page in pairs(contentPages) do
            page.CanvasPosition = Vector2.new(0, uiPreferences.scroll[name] or 0)
            page:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
                uiPreferences.scroll[name] = page.CanvasPosition.Y
            end)
        end
    end)

    task.spawn(function()
        local lastFrame = tick()
        local fpsSamples = {}
        local fpsAvg = 60
        RunService.RenderStepped:Connect(function()
            local now = tick()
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
        while true do
            local ping = 0
            pcall(function() ping = LP:GetNetworkPing() * 1000 end)
            if progressRadLbl then
                progressRadLbl.Text = string.format("%dFPS · %dms", math.floor(fpsAvg + 0.5), math.floor(ping + 0.5))
            end
            task.wait(0.5)
        end
    end)
end

function createMobilePanel()
    local panel = Instance.new("ScreenGui")
    panel.Name = "LuckMobilePanel"
    panel.ResetOnSpawn = false
    panel.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(panel) end end)
    if not pcall(function() panel.Parent = game:GetService("CoreGui") end) then
        panel.Parent = LP:WaitForChild("PlayerGui")
    end

    local BTN_W, BTN_H = 60, 60
    local GAP = 8
    local COLUMNS = 3
    local ROWS = 4
    local PANEL_W = BTN_W * COLUMNS + GAP * (COLUMNS - 1)
    local PANEL_H = BTN_H * ROWS + (GAP + 10) * (ROWS - 1)

    local container = Instance.new("Frame", panel)
    container.Name = "FloatingPanel"
    container.Size = UDim2.new(0, PANEL_W, 0, PANEL_H)
    container.Position = UDim2.new(1, -PANEL_W - 10, 0, 0)
    container.BackgroundTransparency = 1
    container.BorderSizePixel = 0
    container.Active = false
    container.Selectable = false
    container.ClipsDescendants = false

    local btnContainer = Instance.new("Frame", container)
    btnContainer.Name = "ButtonsContainer"
    btnContainer.Size = UDim2.new(1, 0, 1, 0)
    btnContainer.BackgroundTransparency = 1
    btnContainer.ClipsDescendants = false

    local PINK = Color3.fromRGB(230, 230, 230)
    local WHITE = Color3.fromRGB(255, 255, 255)
    local INACTIVE_BG = Color3.fromRGB(255,255,255)
    local INACTIVE_TEXT = Color3.fromRGB(238,238,238)
    local STROKE_COLOR = Color3.fromRGB(100,100,100)
    local ACTIVE_BG = Color3.fromRGB(255,255,255)
    local ACTIVE_TEXT = Color3.fromRGB(0, 0, 0)

    local buttons = {}
    local buttonNames = {"DropBR", "AutoLeft", "AutoBat", "BatV2", "AutoRight", "TpDown", "TpBat", "Carry", "Lagger1", "Lagger2"}
    local buttonTexts = {"DROP\nBR", "AUTO\nLEFT", "BAT\nNORMAL", "BAT\nV2", "AUTO\nRIGHT", "TP\nDOWN", "TP\nBAT", "CARRY\nSPD", "NORMAL\nLAGGER", "CARRY\nLAGGER"}

    local function createButton(name, text, order, isToggle, callback)
        local btn = Instance.new("TextButton", btnContainer)
        btn.Name = name
        btn.Size = UDim2.new(0, BTN_W, 0, BTN_H)
        btn.BackgroundColor3 = INACTIVE_BG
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

        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 18)
        local stroke = Instance.new("UIStroke", btn)
        stroke.Color = STROKE_COLOR
        stroke.Thickness = 1.35
        stroke.Transparency = 0.22
        stroke.Name = "NormalStroke"

        local stateGradient = Instance.new("UIGradient", btn)
        stateGradient.Name = "StateGradient"
        stateGradient.Rotation = 0
        local OFF_GRADIENT = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(58, 58, 58)),
            ColorSequenceKeypoint.new(0.10, Color3.fromRGB(38, 38, 38)),
            ColorSequenceKeypoint.new(0.25, Color3.fromRGB(14, 14, 14)),
            ColorSequenceKeypoint.new(0.50, Color3.fromRGB(2, 2, 2)),
            ColorSequenceKeypoint.new(0.75, Color3.fromRGB(14, 14, 14)),
            ColorSequenceKeypoint.new(0.90, Color3.fromRGB(38, 38, 38)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(58, 58, 58))
        })
        local ON_GRADIENT = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(152, 152, 152)),
            ColorSequenceKeypoint.new(0.14, Color3.fromRGB(190, 190, 190)),
            ColorSequenceKeypoint.new(0.32, Color3.fromRGB(226, 226, 226)),
            ColorSequenceKeypoint.new(0.50, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(0.68, Color3.fromRGB(226, 226, 226)),
            ColorSequenceKeypoint.new(0.86, Color3.fromRGB(190, 190, 190)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(152, 152, 152))
        })
        stateGradient.Color = OFF_GRADIENT

        local label = Instance.new("TextLabel", btn)
        label.Size = UDim2.new(1, 0, 1, 0)
        label.BackgroundTransparency = 1
        label.Text = text
        label.TextColor3 = INACTIVE_TEXT
        label.Font = Enum.Font.GothamBlack
        label.TextSize = 10
        label.TextWrapped = true
        label.ZIndex = 11

        local active = false
        local function setActive(state)
            active = state
            if active then
                stateGradient.Color = ON_GRADIENT
                TS:Create(btn, TweenInfo.new(0.10, Enum.EasingStyle.Quad), {
                    BackgroundColor3 = ACTIVE_BG
                }):Play()
                TS:Create(label, TweenInfo.new(0.10, Enum.EasingStyle.Quad), {
                    TextColor3 = ACTIVE_TEXT
                }):Play()
                TS:Create(stroke, TweenInfo.new(0.10, Enum.EasingStyle.Quad), {
                    Color = Color3.fromRGB(220, 220, 220),
                    Transparency = 0.10,
                    Thickness = 1.35
                }):Play()
            else
                stateGradient.Color = OFF_GRADIENT
                TS:Create(btn, TweenInfo.new(0.10, Enum.EasingStyle.Quad), {
                    BackgroundColor3 = INACTIVE_BG
                }):Play()
                TS:Create(label, TweenInfo.new(0.10, Enum.EasingStyle.Quad), {
                    TextColor3 = INACTIVE_TEXT
                }):Play()
                TS:Create(stroke, TweenInfo.new(0.10, Enum.EasingStyle.Quad), {
                    Color = Color3.fromRGB(72, 72, 72),
                    Transparency = 0.30,
                    Thickness = 1.35
                }):Play()
            end
        end

        local TAP_MAX_MOVE = 12
        local dragging = false
        local hasMoved = false
        local dragStart = nil
        local startPos = nil
        local movedDistance = 0
        local activeInput = nil
        local moveConn = nil
        local endConn = nil

        local function triggerButton()
            if isToggle then
                if editModeEnabled and not uiLocked then
                    if callback then callback(function() end) end
                else
                    if callback then callback(setActive) end
                end
            else
                if callback then callback(setActive, active) end
            end
        end

        local function clearPressConnections()
            if moveConn then moveConn:Disconnect(); moveConn = nil end
            if endConn then endConn:Disconnect(); endConn = nil end
        end

        local function finishPress(input)
            if not dragging or input ~= activeInput then return end

            if movedDistance <= TAP_MAX_MOVE then
                triggerButton()
            elseif editModeEnabled and not uiLocked and hasMoved then
                savedButtonPositions[name] = {
                    X = btn.Position.X.Offset,
                    Y = btn.Position.Y.Offset
                }
            end

            clearPressConnections()
            dragging = false
            hasMoved = false
            dragStart = nil
            startPos = nil
            movedDistance = 0
            activeInput = nil
            _isDraggingButton = false
            task.defer(saveAllSettings)
        end

        local function onInputBegan(input)
            if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
            if dragging then return end

            dragging = true
            hasMoved = false
            movedDistance = 0
            dragStart = input.Position
            startPos = btn.Position
            activeInput = input
            _isDraggingButton = true

            moveConn = UIS.InputChanged:Connect(function(changed)
                if not dragging or activeInput ~= input then return end

                local relevant = false
                if input.UserInputType == Enum.UserInputType.Touch then
                    relevant = changed == input
                elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
                    relevant = changed.UserInputType == Enum.UserInputType.MouseMovement
                end
                if not relevant then return end

                local delta = changed.Position - dragStart
                movedDistance = math.max(movedDistance, delta.Magnitude)

                if editModeEnabled and not uiLocked and movedDistance > TAP_MAX_MOVE then
                    hasMoved = true
                    btn.Position = UDim2.new(0, startPos.X.Offset + delta.X, 0, startPos.Y.Offset + delta.Y)
                end
            end)

            endConn = input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End or input.UserInputState == Enum.UserInputState.Cancel then
                    if input.UserInputState == Enum.UserInputState.Cancel then
                        movedDistance = TAP_MAX_MOVE + 1
                    end
                    finishPress(input)
                end
            end)
        end

        btn.InputBegan:Connect(onInputBegan)

        buttons[name] = {btn = btn, setActive = setActive, label = label}
        return setActive
    end

    for i, name in ipairs(buttonNames) do
        local text = buttonTexts[i]
        local callback
        if name == "DropBR" then
            callback = function(setActive)
                if autoBatEnabled or batV2Enabled then return end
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
                saveAllSettings()
            end
        elseif name == "AutoBat" then
            callback = function(setActive)
                if not autoBatEnabled then
                    enableAutoBat()
                else
                    disableAutoBat()
                end
                setActive(autoBatEnabled)
                if mobSetBatV2 then mobSetBatV2(false) end
                saveAllSettings()
            end
        elseif name == "BatV2" then
            callback = function(setActive)
                if not batV2Enabled then
                    startBatV2()
                else
                    stopBatV2()
                end
                setActive(batV2Enabled)
                if mobSetAutoBat then mobSetAutoBat(false) end
                saveAllSettings()
            end
        elseif name == "AutoRight" then
            callback = function(setActive)
                autoRightEnabled = not autoRightEnabled
                setActive(autoRightEnabled)
                if autoRightEnabled then startAutoRight() else stopAutoRight() end
                if autoRightSetVisual then autoRightSetVisual(autoRightEnabled) end
                saveAllSettings()
            end
        elseif name == "TpDown" then
            callback = function(setActive)
                runTPDown()
                setActive(true)
                task.delay(0.2, function() setActive(false) end)
            end
        elseif name == "TpBat" then
            callback = function(setActive)
                toggleTPBat()
                setActive(tpBatEnabled)
            end
        elseif name == "Carry" then
            callback = function(setActive)
                if not speedMode then
                    speedMode = true; laggerToggled = false; laggerLevel = 1; setActive(true)
                    if buttons.Lagger1 and buttons.Lagger1.setActive then buttons.Lagger1.setActive(false) end
                    if buttons.Lagger2 and buttons.Lagger2.setActive then buttons.Lagger2.setActive(false) end
                else
                    speedMode = false; setActive(false)
                end
                syncSpeedModeState()
                resetMovementState()
                saveAllSettings()
            end
        elseif name == "Lagger1" then
            callback = function(setActive)
                if speedMode then speedMode = false; if mobSetCarry then mobSetCarry(false) end end
                if not laggerToggled or laggerLevel ~= 1 then
                    laggerToggled = true; laggerLevel = 1; setActive(true)
                    if buttons.Lagger2 and buttons.Lagger2.setActive then buttons.Lagger2.setActive(false) end
                else
                    laggerToggled = false; laggerLevel = 1; setActive(false)
                end
                syncSpeedModeState()
                resetMovementState()
                saveAllSettings()
            end
        elseif name == "Lagger2" then
            callback = function(setActive)
                if speedMode then speedMode = false; if mobSetCarry then mobSetCarry(false) end end
                if not laggerToggled or laggerLevel ~= 2 then
                    laggerToggled = true; laggerLevel = 2; setActive(true)
                    if buttons.Lagger1 and buttons.Lagger1.setActive then buttons.Lagger1.setActive(false) end
                else
                    laggerToggled = false; laggerLevel = 1; setActive(false)
                end
                syncSpeedModeState()
                resetMovementState()
                saveAllSettings()
            end
        end
        mobSetAutoBat = buttons.AutoBat and buttons.AutoBat.setActive
        mobSetBatV2 = buttons.BatV2 and buttons.BatV2.setActive
        mobSetAutoLeft = buttons.AutoLeft and buttons.AutoLeft.setActive
        mobSetAutoRight = buttons.AutoRight and buttons.AutoRight.setActive
        mobSetDropBR = buttons.DropBR and buttons.DropBR.setActive
        mobSetTpDown = buttons.TpDown and buttons.TpDown.setActive
        mobSetTpBat = buttons.TpBat and buttons.TpBat.setActive
        mobSetCarry = buttons.Carry and buttons.Carry.setActive
        mobSetLagger1 = buttons.Lagger1 and buttons.Lagger1.setActive
        mobSetLagger2 = buttons.Lagger2 and buttons.Lagger2.setActive

        local setActive = createButton(name, text, i-1, true, callback)
        if name == "AutoBat" then mobSetAutoBat = setActive end
        if name == "BatV2" then mobSetBatV2 = setActive end
        if name == "AutoLeft" then mobSetAutoLeft = setActive end
        if name == "AutoRight" then mobSetAutoRight = setActive end
        if name == "DropBR" then mobSetDropBR = setActive end
        if name == "TpDown" then mobSetTpDown = setActive end
        if name == "TpBat" then mobSetTpBat = setActive end
        if name == "Carry" then mobSetCarry = setActive end
        if name == "Lagger1" then mobSetLagger1 = setActive end
        if name == "Lagger2" then mobSetLagger2 = setActive end
    end

    if buttons.AutoBat and buttons.AutoBat.setActive then buttons.AutoBat.setActive(autoBatEnabled) end
    if buttons.BatV2 and buttons.BatV2.setActive then buttons.BatV2.setActive(batV2Enabled) end
    if buttons.AutoLeft and buttons.AutoLeft.setActive then buttons.AutoLeft.setActive(autoLeftEnabled) end
    if buttons.AutoRight and buttons.AutoRight.setActive then buttons.AutoRight.setActive(autoRightEnabled) end
    if buttons.TpBat and buttons.TpBat.setActive then buttons.TpBat.setActive(tpBatEnabled) end
    if buttons.Carry and buttons.Carry.setActive then buttons.Carry.setActive(speedMode) end
    if buttons.Lagger1 and buttons.Lagger1.setActive then buttons.Lagger1.setActive(laggerToggled and laggerLevel == 1) end
    if buttons.Lagger2 and buttons.Lagger2.setActive then buttons.Lagger2.setActive(laggerToggled and laggerLevel == 2) end

    if savedMobilePanelPos then
        container.Position = UDim2.new(
            savedMobilePanelPos.XScale or 1,
            savedMobilePanelPos.XOffset or (-PANEL_W - 10),
            savedMobilePanelPos.YScale or 0,
            savedMobilePanelPos.YOffset or 0
        )
    end

    local draggingPanel = false
    local dragStartPos = nil
    local dragStartMousePos = nil
    local function startDragPanel(input)
        if uiLocked or _isDraggingButton or editModeEnabled then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingPanel = true
            dragStartPos = container.Position
            dragStartMousePos = input.Position
        end
    end
    local function onDragPanel(input)
        if not draggingPanel or uiLocked then return end
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            if dragStartPos and dragStartMousePos then
                local delta = input.Position - dragStartMousePos
                local newX = dragStartPos.X.Offset + delta.X
                local newY = dragStartPos.Y.Offset + delta.Y
                container.Position = UDim2.new(dragStartPos.X.Scale, newX, dragStartPos.Y.Scale, newY)
            end
        end
    end
    local function endDragPanel()
        if draggingPanel then
            draggingPanel = false
            savedMobilePanelPos = {
                XScale = container.Position.X.Scale,
                XOffset = container.Position.X.Offset,
                YScale = container.Position.Y.Scale,
                YOffset = container.Position.Y.Offset
            }
        end
        task.defer(saveAllSettings)
        dragStartPos = nil
        dragStartMousePos = nil
    end
    container.InputBegan:Connect(startDragPanel)
    container.InputEnded:Connect(endDragPanel)
    UIS.InputChanged:Connect(onDragPanel)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            endDragPanel()
        end
    end)

    return panel
end

function createInstaResetFloatingButton()
    local ACCENT = Color3.fromRGB(255,255,255)
    local panel = Instance.new("ScreenGui")
    panel.Name = "InstaResetButton"
    panel.ResetOnSpawn = false
    panel.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    panel.DisplayOrder = 20
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(panel) end end)
    if not pcall(function() panel.Parent = game:GetService("CoreGui") end) then
        panel.Parent = LP:WaitForChild("PlayerGui")
    end

    local btnFrame = Instance.new("Frame", panel)
    btnFrame.Size = UDim2.new(0, 60, 0, 60)
    btnFrame.Name = "Frame"
    if instaResetFloatingPos then
        btnFrame.Position = UDim2.new(instaResetFloatingPos.XScale or 1,
                                      instaResetFloatingPos.XOffset or (-MOBILE_PANEL_WIDTH - 10),
                                      instaResetFloatingPos.YScale or 0,
                                      instaResetFloatingPos.YOffset or (MOBILE_PANEL_HEIGHT + 10))
    else
        btnFrame.Position = UDim2.new(1, -MOBILE_PANEL_WIDTH - 10, 0, MOBILE_PANEL_HEIGHT + 10)
    end
    btnFrame.BackgroundColor3 = Color3.fromRGB(255,255,255)
    btnFrame.BackgroundTransparency = 0
    btnFrame.BorderSizePixel = 0
    btnFrame.ZIndex = 20
    Instance.new("UICorner", btnFrame).CornerRadius = UDim.new(0, 18)

    local resetStroke = Instance.new("UIStroke", btnFrame)
    resetStroke.Name = "NormalStroke"
    resetStroke.Color = Color3.fromRGB(72,72,72)
    resetStroke.Thickness = 1.35
    resetStroke.Transparency = 0.22

    local resetGradient = Instance.new("UIGradient", btnFrame)
    resetGradient.Name = "StateGradient"
    resetGradient.Rotation = 0
    local RESET_OFF_GRADIENT = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(58, 58, 58)),
        ColorSequenceKeypoint.new(0.10, Color3.fromRGB(38, 38, 38)),
        ColorSequenceKeypoint.new(0.25, Color3.fromRGB(14, 14, 14)),
        ColorSequenceKeypoint.new(0.50, Color3.fromRGB(2, 2, 2)),
        ColorSequenceKeypoint.new(0.75, Color3.fromRGB(14, 14, 14)),
        ColorSequenceKeypoint.new(0.90, Color3.fromRGB(38, 38, 38)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(58, 58, 58))
    })
    local RESET_ON_GRADIENT = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(152, 152, 152)),
        ColorSequenceKeypoint.new(0.14, Color3.fromRGB(190, 190, 190)),
        ColorSequenceKeypoint.new(0.32, Color3.fromRGB(226, 226, 226)),
        ColorSequenceKeypoint.new(0.50, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.68, Color3.fromRGB(226, 226, 226)),
        ColorSequenceKeypoint.new(0.86, Color3.fromRGB(190, 190, 190)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(152, 152, 152))
    })
    resetGradient.Color = RESET_OFF_GRADIENT

    local label = Instance.new("TextLabel", btnFrame)
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = "RESET"
    label.TextColor3 = ACCENT
    label.Font = Enum.Font.GothamBlack
    label.TextSize = 12
    label.TextWrapped = true
    label.ZIndex = 21

    local function setActive(state)
        resetGradient.Color = state and RESET_ON_GRADIENT or RESET_OFF_GRADIENT
        TS:Create(btnFrame, TweenInfo.new(0.10, Enum.EasingStyle.Quad), {
            BackgroundColor3 = Color3.fromRGB(255,255,255)
        }):Play()
        TS:Create(label, TweenInfo.new(0.10, Enum.EasingStyle.Quad), {
            TextColor3 = state and Color3.fromRGB(0,0,0) or Color3.fromRGB(238,238,238)
        }):Play()
        TS:Create(resetStroke, TweenInfo.new(0.10, Enum.EasingStyle.Quad), {
            Color = state and Color3.fromRGB(220,220,220) or Color3.fromRGB(100,100,100),
            Transparency = state and 0.10 or 0.28,
            Thickness = 1.35
        }):Play()
    end

    local dragging = false
    local hasMoved = false
    local dragStart, startPos, activeInput
    local RESET_TAP_THRESHOLD = 12

    local function pointInsideReset(pos)
        local ap = btnFrame.AbsolutePosition
        local as = btnFrame.AbsoluteSize
        return pos.X >= ap.X and pos.X <= ap.X + as.X
           and pos.Y >= ap.Y and pos.Y <= ap.Y + as.Y
    end

    btnFrame.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            if activeInput then return end
            activeInput = inp
            dragging = true
            hasMoved = false
            dragStart = inp.Position
            startPos = btnFrame.Position
        end
    end)

    UIS.InputChanged:Connect(function(inp)
        if not dragging or not activeInput then return end

        local isTouchMove = activeInput.UserInputType == Enum.UserInputType.Touch and inp == activeInput
        local isMouseMove = activeInput.UserInputType == Enum.UserInputType.MouseButton1
            and inp.UserInputType == Enum.UserInputType.MouseMovement
        if not isTouchMove and not isMouseMove then return end

        local delta = inp.Position - dragStart
        if delta.Magnitude > RESET_TAP_THRESHOLD then hasMoved = true end
        if hasMoved and not uiLocked then
            btnFrame.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)

    UIS.InputEnded:Connect(function(inp)
        if inp ~= activeInput then return end
        if inp.UserInputType ~= Enum.UserInputType.MouseButton1
        and inp.UserInputType ~= Enum.UserInputType.Touch then
            return
        end

        if dragging then
            local delta = inp.Position - dragStart
            local validTap = not hasMoved
                and delta.Magnitude <= RESET_TAP_THRESHOLD
                and pointInsideReset(inp.Position)

            if validTap then
                setActive(true)
                instaReset()
                if setInstaResetVisual then setInstaResetVisual(true) end
                task.delay(0.2, function()
                    if setInstaResetVisual then setInstaResetVisual(false) end
                    setActive(false)
                end)
            elseif not uiLocked and hasMoved then
                instaResetFloatingPos = {
                    XScale = btnFrame.Position.X.Scale,
                    XOffset = btnFrame.Position.X.Offset,
                    YScale = btnFrame.Position.Y.Scale,
                    YOffset = btnFrame.Position.Y.Offset
                }
            end

            dragging = false
            hasMoved = false
            activeInput = nil
            task.defer(saveAllSettings)
        end
    end)
    return panel
end


function createTPBatFloatingButton()
    local panel = Instance.new("ScreenGui")
    panel.Name = "LuckTPBatButton"
    panel.ResetOnSpawn = false
    panel.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    panel.DisplayOrder = 21
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(panel) end end)
    if not pcall(function() panel.Parent = game:GetService("CoreGui") end) then
        panel.Parent = LP:WaitForChild("PlayerGui")
    end

    local btnFrame = Instance.new("Frame", panel)
    btnFrame.Name = "Frame"
    btnFrame.Size = UDim2.new(0, 60, 0, 60)
    if tpBatFloatingPos then
        btnFrame.Position = UDim2.new(
            tpBatFloatingPos.XScale or 1,
            tpBatFloatingPos.XOffset or -70,
            tpBatFloatingPos.YScale or 0,
            tpBatFloatingPos.YOffset or (MOBILE_PANEL_HEIGHT + 80)
        )
    else
        btnFrame.Position = UDim2.new(1, -70, 0, MOBILE_PANEL_HEIGHT + 80)
    end
    btnFrame.BackgroundColor3 = Color3.fromRGB(255,255,255)
    btnFrame.BackgroundTransparency = 0
    btnFrame.BorderSizePixel = 0
    btnFrame.ZIndex = 20
    Instance.new("UICorner", btnFrame).CornerRadius = UDim.new(0, 18)

    local grad = Instance.new("UIGradient", btnFrame)
    grad.Rotation = 90
    local OFF_GRADIENT = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(46,46,52)),
        ColorSequenceKeypoint.new(0.45, Color3.fromRGB(23,23,27)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(6,6,8))
    })
    local ON_GRADIENT = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(205,205,205)),
        ColorSequenceKeypoint.new(0.50, Color3.fromRGB(255,255,255)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(155,155,155))
    })
    grad.Color = tpBatEnabled and ON_GRADIENT or OFF_GRADIENT

    local stroke = Instance.new("UIStroke", btnFrame)
    stroke.Color = tpBatEnabled and Color3.fromRGB(235,235,235) or Color3.fromRGB(100,100,100)
    stroke.Thickness = 1.35
    stroke.Transparency = tpBatEnabled and 0.10 or 0.28

    local label = Instance.new("TextLabel", btnFrame)
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = "TP\nBAT"
    label.TextColor3 = tpBatEnabled and Color3.fromRGB(0,0,0) or Color3.fromRGB(238,238,238)
    label.Font = Enum.Font.GothamBlack
    label.TextSize = 11
    label.TextWrapped = true
    label.ZIndex = 21

    local function setActive(state)
        grad.Color = state and ON_GRADIENT or OFF_GRADIENT
        stroke.Color = state and Color3.fromRGB(235,235,235) or Color3.fromRGB(100,100,100)
        stroke.Transparency = state and 0.10 or 0.28
        label.TextColor3 = state and Color3.fromRGB(0,0,0) or Color3.fromRGB(238,238,238)
    end
    _G.LuckTPBatFloatingSetVisual = setActive

    local dragging = false
    local hasMoved = false
    local dragStart, startPos, activeInput
    local TAP_THRESHOLD = 10

    local function pointInside(pos)
        local ap = btnFrame.AbsolutePosition
        local as = btnFrame.AbsoluteSize
        return pos.X >= ap.X and pos.X <= ap.X + as.X
           and pos.Y >= ap.Y and pos.Y <= ap.Y + as.Y
    end

    btnFrame.InputBegan:Connect(function(inp)
        if inp.UserInputType ~= Enum.UserInputType.MouseButton1
        and inp.UserInputType ~= Enum.UserInputType.Touch then return end
        if activeInput then return end
        activeInput = inp
        dragging = true
        hasMoved = false
        dragStart = inp.Position
        startPos = btnFrame.Position
    end)

    UIS.InputChanged:Connect(function(inp)
        if not dragging or not activeInput then return end
        local isTouchMove = activeInput.UserInputType == Enum.UserInputType.Touch and inp == activeInput
        local isMouseMove = activeInput.UserInputType == Enum.UserInputType.MouseButton1
            and inp.UserInputType == Enum.UserInputType.MouseMovement
        if not isTouchMove and not isMouseMove then return end
        local delta = inp.Position - dragStart
        if delta.Magnitude >= TAP_THRESHOLD then hasMoved = true end
        if hasMoved and not uiLocked then
            btnFrame.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)

    UIS.InputEnded:Connect(function(inp)
        if inp ~= activeInput then return end
        if inp.UserInputType ~= Enum.UserInputType.MouseButton1
        and inp.UserInputType ~= Enum.UserInputType.Touch then return end
        if dragging then
            local delta = inp.Position - dragStart
            local validTap = not hasMoved and delta.Magnitude <= TAP_THRESHOLD and pointInside(inp.Position)
            if validTap then
                toggleTPBat()
                setActive(tpBatEnabled)
            elseif not uiLocked and hasMoved then
                tpBatFloatingPos = {
                    XScale = btnFrame.Position.X.Scale,
                    XOffset = btnFrame.Position.X.Offset,
                    YScale = btnFrame.Position.Y.Scale,
                    YOffset = btnFrame.Position.Y.Offset
                }
                task.defer(saveAllSettings)
            end
            dragging = false
            hasMoved = false
            activeInput = nil
        end
    end)

    setActive(tpBatEnabled)
    return panel
end

function reapplyAllStates()
    local function apply(label, fn)
        pcall(fn)
    end
    apply("Sky", function() setSkyTheme(currentSkyTheme) end)
    if antiRagdollEnabled then apply("Anti Ragdoll", function() setAntiRag(true) end) end
    if ragdollTimerEnabled then apply("Ragdoll Timer", startRagdollTimer) end
    if antiDieEnabled then apply("Anti Die", startAntiDie) end
    if jumpEnabled then apply("Infinite Jump", startJumpMode) end
    if bodyLockEnabled then apply("Body Lock", startBodyLock) end
    if autoTPDownEnabled then apply("Auto TP Down", startAutoTPDown) end
    if medusaCounterEnabled then apply("Medusa", function() setMedusaCounterState(true) end) end
    if batCounterEnabled then apply("Bat Counter", startBatCounter) end
    if espEnabled then apply("ESP", function() toggleESP(true) end) end
    if enemyLineEnabled then apply("Enemy Line", function() toggleEnemyLine(true) end) end
    if stretchEnabled then apply("Stretch", enableStretch) end
    if CONFIG.AUTO_STEAL_ENABLED then
        apply("Auto Steal", function()
            autoGrabModule.setMode(selectedStealMode)
            startAutoStealSemi()
        end)
    end
    if autoCarry.enabled then apply("Auto Carry", autoCarry.Start) else autoCarry.Stop() end
    if currentAnimPack ~= "Off" then apply("Animation", function() startAnimPack(currentAnimPack) end) end
    apply("Skin", function()
        restoreVisualHeadless(LP.Character)
        restoreVisualKorblox(LP.Character)
        if currentAccessoryPack ~= "Off" then applyAccessoryPack(currentAccessoryPack) end
        if headlessEnabled then applyVisualHeadless(LP.Character) end
        if korbloxEnabled then applyVisualKorblox(LP.Character) end
    end)
    if antiLagEnabled then apply("Anti Lag", enableAntiLag) end
    apply("Sword Skin", refreshSwordSkin)
    apply("Weapon Skins", uiVisual.weaponSkins.Start)
    if tpBatEnabled then apply("TP Bat", startTPBat)
    elseif autoLeftEnabled then apply("Auto Left", startAutoLeft)
    elseif autoRightEnabled then apply("Auto Right", startAutoRight)
    elseif batV2Enabled then apply("Bat V2", startBatV2)
    elseif autoBatEnabled then apply("Auto Bat", enableAutoBat) end
    updateUIFromLoaded()
end

function updateUIFromLoaded()
    autoCarry.RefreshUI()
    uiVisual.weaponSkins.RefreshUI()
    if normalBox then normalBox.Text = tostring(NS) end
    if carryBox then carryBox.Text = tostring(CS) end
    if radInput then radInput.Text = tostring(StealRadii.Normal) end
    if normalStealRadiusBox then normalStealRadiusBox.Text = tostring(StealRadii.Normal) end
    if semiStealRadiusBox then semiStealRadiusBox.Text = tostring(StealRadii.Semi) end
    if customStealPctBox then customStealPctBox.Text = tostring(customStealPercent) end
    if autoStealModeSetVisual then autoStealModeSetVisual(selectedStealMode) end
    if laggerBox then laggerBox.Text = tostring(LAGGER_SPEED_1) end
    if lagger2Box then lagger2Box.Text = tostring(LAGGER_SPEED_2) end
    if normalAimbotSpeedBox then normalAimbotSpeedBox.Text = tostring(BAT_AIMBOT_SPEED) end
    if batV2SpeedBox then batV2SpeedBox.Text = tostring(BAT_V2_SPEED) end
    uiVisual.refreshBatV2Engine()
    if autoTPHeightBox then autoTPHeightBox.Text = tostring(autoTPDownHeight) end
    if uiScaleBox then uiScaleBox.Text = tostring(uiScaleValue) end
    if mainUIScale then mainUIScale.Scale = uiScaleValue / 100 end
    if pbScale then pbScale.Scale = uiScaleValue / 100 end
    if _G.uiScaleValueLabel then _G.uiScaleValueLabel.Text = string.format("%.2f", uiScaleValue / 100) end
    if _G.buttonScaleValueLabel then _G.buttonScaleValueLabel.Text = string.format("%.2f", buttonScaleValue) end
    applyButtonScale(buttonScaleValue)
    if dropModeBtnRef then dropModeBtnRef.Text = dropMode == 1 and "Fling" or "Jump Drop" end
    if swordSkinBtnRef then swordSkinBtnRef.Text = currentSwordSkin end
    if bodyLockRangeBox then bodyLockRangeBox.Text = tostring(bodyLockRange) end
    local function visual(fn, value) if fn then fn(value) end end
    visual(autoLeftSetVisual, autoLeftEnabled)
    visual(autoRightSetVisual, autoRightEnabled)
    visual(autoBatSetVisual, autoBatEnabled)
    visual(batV2SetVisual, batV2Enabled)
    visual(setLockUIVisual, uiLocked)
    visual(setEditModeVisual, editModeEnabled)
    visual(setAntiRagVisual, antiRagdollEnabled)
    visual(setAntiDieVisual, antiDieEnabled)
    visual(setInstaGrab, CONFIG.AUTO_STEAL_ENABLED)
    visual(setJumpVisual, jumpEnabled)
    visual(setMedusaVisual, medusaCounterEnabled)
    visual(setBatCounterVisual, batCounterEnabled)
    visual(setAutoTPDownVisual, autoTPDownEnabled)
    visual(setAntiLagVisual, antiLagEnabled)
    visual(setESPVIsual, espEnabled)
    visual(setEnemyLineVisual, enemyLineEnabled)
    visual(setHideButtonsVisual, mobileButtonsHidden)
    applyMobileButtonsVisibility()
    visual(setHeadlessVisual, headlessEnabled)
    visual(setKorbloxVisual, korbloxEnabled)
    visual(_G.LuckRagdollTimerSetVisual, ragdollTimerEnabled)
    visual(_G.LuckTPBatSetVisual, tpBatEnabled)
    visual(_G.LuckTPBatFloatingSetVisual, tpBatEnabled)
    visual(_G.stretchToggleSetter, stretchEnabled)
    visual(bodyLockSetVisual, bodyLockEnabled and _blSuppressCount == 0)
    visual(mobSetAutoBat, autoBatEnabled)
    visual(mobSetBatV2, batV2Enabled)
    visual(mobSetAutoLeft, autoLeftEnabled)
    visual(mobSetAutoRight, autoRightEnabled)
    visual(mobSetTpBat, tpBatEnabled)
    visual(mobSetCarry, speedMode)
    visual(mobSetLagger1, laggerToggled and laggerLevel == 1)
    visual(mobSetLagger2, laggerToggled and laggerLevel == 2)
    for _, ref in ipairs(keyButtonRefs) do
        ref.btn.Text = (ref.entry.gp and ref.entry.gp.Name) or (ref.entry.kb and ref.entry.kb.Name) or "None"
    end
    if accSelectorLabel then accSelectorLabel.Text = currentAccessoryPack end
    if uiVisual.refreshSkins then uiVisual.refreshSkins() end
    if uiVisual.refreshSliders then uiVisual.refreshSliders() end
    if uiVisual.refreshBackground then uiVisual.refreshBackground(false) end
    if titleLogoRef then titleLogoRef.Image = WORD_ASSETS[currentWordIndex] end
    if wordSelectorBtnRef then wordSelectorBtnRef.Text = WORD_NAMES[currentWordIndex] end
    if animSelectorLabel then animSelectorLabel.Text = currentAnimPack end
    if skySelectorLabel then skySelectorLabel.Text = currentSkyTheme end
    refreshSpeedModeLabel()
    updateProgressBarVisibility()
end

local function createNameTag()
    return
end

_isLoading = true
loadAllSettings()

buildGui()
if _G.LuckMusicPlayer and _G.LuckMusicPlayer.destroy then pcall(_G.LuckMusicPlayer.destroy) end
do
    local _oldMP = game:GetService("CoreGui"):FindFirstChild("LuckMusicPlayerGui")
    if _oldMP then pcall(function() _oldMP:Destroy() end) end
    local _mpGui = Instance.new("ScreenGui")
    _mpGui.Name = "LuckMusicPlayerGui"
    _mpGui.ResetOnSpawn = false
    _mpGui.IgnoreGuiInset = true
    _mpGui.DisplayOrder = 998
    _mpGui.Parent = game:GetService("CoreGui")
    _G.LuckMusicPlayer = createLuckMusicPlayer(_mpGui)
end

MobilePanel = createMobilePanel()
instaResetFloatingButton = createInstaResetFloatingButton()
tpBatFloatingButton = nil
uiVisual.decorate(MobilePanel)
uiVisual.decorate(instaResetFloatingButton)
applyButtonScale(buttonScaleValue)
applyMobileButtonsVisibility()

local function restoreCharacter(char)
    if not char then return end
    local root = char:WaitForChild("HumanoidRootPart", 10)
    local hum = char:WaitForChild("Humanoid", 10)
    if not root or not hum or LP.Character ~= char then return end
    setupMovementAndIndicators(char)
    createNameTag()
    reapplyAllStates()
end

LP.CharacterAdded:Connect(function(char)
    local snapshot = buildConfigTable()
    _isLoading = true
    local ok, err = pcall(function()
        autoCarry.Stop()
        stopAutoSteal()
        stopAutoLeft()
        stopAutoRight()
        stopBatCounter()
        stopMedusaCounter()
        stopDropBrainrot()
        if batV2Enabled then stopBatV2() elseif autoBatEnabled then disableAutoBat() end
        _G.Luck.OriginalOutfit = {shirt = nil, pants = nil}
        _G.Luck.OriginalAccessories = {}
        originalTryardAnims = nil
        unwalkSavedAnimate = nil
        applyConfig(snapshot)
        restoreCharacter(char)
    end)
    _isLoading = false
    saveAllSettings()
end)

if LP.Character then restoreCharacter(LP.Character) else updateUIFromLoaded() end
_isLoading = false
settingsReady = true
saveAllSettings()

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
        if tick() - lastLaggerToggle >= LAGGER_COOLDOWN then
            lastLaggerToggle = tick()
            toggleLaggerCycle()
            saveAllSettings()
        end
        return
    end
    if kbMatch(KB.CarryToggle, kc) then toggleCarryMode(); saveAllSettings(); return end
    if kbMatch(KB.DropBrainrot, kc) then
        if not dropActive then
            if dropBrainrotSetVisual then dropBrainrotSetVisual(true) end
            executeDropWithToggle(dropBrainrotSetVisual)
        end
        return
    end
    if kbMatch(KB.TPFloor, kc) then runTPDown(); return end
    if kbMatch(KB.InstaReset, kc) then instaReset(); return end
    if kbMatch(KB.AutoLeft, kc) then
        autoLeftEnabled = not autoLeftEnabled
        if autoLeftEnabled then startAutoLeft() else stopAutoLeft() end
        if autoLeftSetVisual then autoLeftSetVisual(autoLeftEnabled) end
        if mobSetAutoLeft then mobSetAutoLeft(autoLeftEnabled) end
        saveAllSettings()
        return
    end
    if kbMatch(KB.AutoRight, kc) then
        autoRightEnabled = not autoRightEnabled
        if autoRightEnabled then startAutoRight() else stopAutoRight() end
        if autoRightSetVisual then autoRightSetVisual(autoRightEnabled) end
        if mobSetAutoRight then mobSetAutoRight(autoRightEnabled) end
        saveAllSettings()
        return
    end
    if kbMatch(KB.AutoBat, kc) then
        if not autoBatEnabled then
            enableAutoBat()
            if autoBatSetVisual then autoBatSetVisual(true) end
            if batV2SetVisual then batV2SetVisual(false) end
            if mobSetAutoBat then mobSetAutoBat(true) end
            if mobSetBatV2 then mobSetBatV2(false) end
        else
            disableAutoBat()
            if autoBatSetVisual then autoBatSetVisual(false) end
            if mobSetAutoBat then mobSetAutoBat(false) end
        end
        saveAllSettings()
        return
    end
    if kbMatch(KB.BatV2, kc) then
        if not batV2Enabled then
            startBatV2()
        else
            stopBatV2()
        end
        if batV2SetVisual then batV2SetVisual(batV2Enabled) end
        if mobSetBatV2 then mobSetBatV2(batV2Enabled) end
        if mobSetAutoBat then mobSetAutoBat(false) end
        if autoBatSetVisual then autoBatSetVisual(false) end
        saveAllSettings()
        return
    end
    if kbMatch(KB.TPBat, kc) then
        toggleTPBat()
        return
    end
end)

task.spawn(function()
    while task.wait(30) do
        pcall(function()
            collectgarbage("collect")
            if #_G.Luck.Connections > 0 then
                for k, v in pairs(_G.Luck.Connections) do
                    if type(v) == "table" and #v == 0 then
                        _G.Luck.Connections[k] = nil
                    end
                end
            end
            if #enemySpeedLabels > 30 then
                for player in pairs(enemySpeedLabels) do
                    if not player or not player.Character then
                        enemySpeedLabels[player] = nil
                    end
                end
            end
        end)
    end
end)

task.spawn(function() while task.wait(5) do saveAllSettings() end end)