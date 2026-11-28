local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local LP = Players.LocalPlayer

local CONFIG_FILE = "JK7_HUB_CONFUSER_Config.json"

local COLORS = {
    bg          = Color3.fromRGB(10, 10, 12),
    bgDark      = Color3.fromRGB(14, 14, 17),
    frame       = Color3.fromRGB(16, 16, 19),
    stroke      = Color3.fromRGB(220, 220, 225),
    text        = Color3.fromRGB(245, 245, 250),
    textDim     = Color3.fromRGB(145, 145, 155),
    accent      = Color3.fromRGB(210, 210, 220),
    activeGreen = Color3.fromRGB(255, 255, 255),
    inactiveRed = Color3.fromRGB(12, 12, 14),
    buttonBg    = Color3.fromRGB(20, 20, 24),
    toggleOn    = Color3.fromRGB(220, 220, 225),
    toggleOff   = Color3.fromRGB(28, 28, 32)
}

local State = {
    confuserOn = false,
    speed      = 50,
    lockGui    = false,
    activeOnSteal = false,
    guiScale   = 1,
    guiPos     = {XScale = 0.5, XOffset = -130, YScale = 0.5, YOffset = -168}
}

local toggleKey = Enum.KeyCode.X

local function saveConfig()
    local cfg = {
        toggleKey = toggleKey.Name,
        speed     = State.speed,
        lockGui   = State.lockGui,
        activeOnSteal = State.activeOnSteal,
        guiScale  = State.guiScale,
        guiPos    = State.guiPos
    }
    pcall(function()
        if writefile then
            writefile(CONFIG_FILE, HttpService:JSONEncode(cfg))
        end
    end)
end

local function loadConfig()
    local hasFile = false
    pcall(function() hasFile = isfile and isfile(CONFIG_FILE) end)
    if not hasFile then return end
    local ok, cfg = pcall(function()
        return HttpService:JSONDecode(readfile(CONFIG_FILE))
    end)
    if not ok or not cfg then return end
    if cfg.toggleKey and Enum.KeyCode[cfg.toggleKey] then
        toggleKey = Enum.KeyCode[cfg.toggleKey]
    end
    if cfg.speed then State.speed = math.max(0, tonumber(cfg.speed) or 50) end
    if cfg.lockGui ~= nil then State.lockGui = cfg.lockGui end
    if cfg.activeOnSteal ~= nil then State.activeOnSteal = cfg.activeOnSteal end
    if cfg.guiScale then State.guiScale = math.clamp(tonumber(cfg.guiScale) or 1, 0.70, 1.40) end
    if cfg.guiPos and type(cfg.guiPos) == "table" then
        State.guiPos = cfg.guiPos
    end
end
loadConfig()

local Spin = {
    enabled = false,
    conn    = nil,
    angle   = 0
}

local function startSpin()
    if Spin.conn then return end
    Spin.angle = 0

    Spin.conn = RunService.Heartbeat:Connect(function(dt)
        if not Spin.enabled then return end
        local char = LP.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return end

        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            pcall(function() hum.AutoRotate = false end)
        end

        local step = State.speed * dt * 60
        Spin.angle = (Spin.angle + step) % 360
        local yaw = math.rad(Spin.angle)

        local pos = root.Position
        root.CFrame = CFrame.new(pos) * CFrame.Angles(0, yaw, 0)
        root.AssemblyAngularVelocity = Vector3.zero
    end)
end

local function stopSpin()
    if Spin.conn then
        Spin.conn:Disconnect()
        Spin.conn = nil
    end
    local char = LP.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            pcall(function() hum.AutoRotate = true end)
        end
        local root = char:FindFirstChild("HumanoidRootPart")
        if root then
            pcall(function() root.AssemblyAngularVelocity = Vector3.zero end)
        end
    end
end

local antiDieEnabled = false
local antiDieCharConns = {}
local antiDieCharAddedConn = nil
local antiDieHeartbeat = nil

local function clearCharEntry(char, restore)
    local entry = antiDieCharConns[char]
    if entry then
        if entry.healthConn then pcall(function() entry.healthConn:Disconnect() end) end
        if entry.diedConn then pcall(function() entry.diedConn:Disconnect() end) end
        if entry.cleanupConn then pcall(function() entry.cleanupConn:Disconnect() end) end
        antiDieCharConns[char] = nil
    end
    if restore and char and char.Parent then
        pcall(function()
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.BreakJointsOnDeath = true
                hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
            end
        end)
    end
end

local function applyAntiDieToCharacter(char)
    if not char or not char.Parent then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end

    clearCharEntry(char, false)

    hum.BreakJointsOnDeath = false
    hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)

    local entry = { humanoid = hum }
    entry.healthConn = hum:GetPropertyChangedSignal("Health"):Connect(function()
        if antiDieEnabled and antiDieCharConns[char] == entry and hum.Health <= 0 then
            hum.Health = hum.MaxHealth
        end
    end)
    entry.diedConn = hum.Died:Connect(function()
        task.defer(function()
            if antiDieEnabled and antiDieCharConns[char] == entry and hum and hum.Parent then
                hum.BreakJointsOnDeath = false
                hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
                hum.Health = hum.MaxHealth
            end
        end)
    end)
    entry.cleanupConn = char.AncestryChanged:Connect(function()
        if not char.Parent then clearCharEntry(char, false) end
    end)
    antiDieCharConns[char] = entry
end

local function setAntiDieEnabled(enabled)
    enabled = enabled == true
    if enabled == antiDieEnabled then return end
    antiDieEnabled = enabled
    if enabled then
        if not antiDieCharAddedConn then
            antiDieCharAddedConn = LP.CharacterAdded:Connect(function(char)
                task.wait(0.2)
                if antiDieEnabled and char and char.Parent then
                    applyAntiDieToCharacter(char)
                end
            end)
        end
        local char = LP.Character
        if char and char.Parent and not antiDieCharConns[char] then
            applyAntiDieToCharacter(char)
        end
        if not antiDieHeartbeat then
            antiDieHeartbeat = RunService.Heartbeat:Connect(function()
                if not antiDieEnabled then return end
                local c = LP.Character
                local hum = c and c.Parent and c:FindFirstChildOfClass("Humanoid")
                if not hum then return end
                local entry = antiDieCharConns[c]
                if not entry or entry.humanoid ~= hum then applyAntiDieToCharacter(c) end
                if hum.BreakJointsOnDeath then hum.BreakJointsOnDeath = false end
                if hum:GetStateEnabled(Enum.HumanoidStateType.Dead) then
                    hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
                end
                if hum.Health <= 0 then hum.Health = hum.MaxHealth end
            end)
        end
    else
        if antiDieHeartbeat then antiDieHeartbeat:Disconnect(); antiDieHeartbeat = nil end
        for char in pairs(antiDieCharConns) do
            clearCharEntry(char, true)
        end
    end
end

local function setConfuser(on)
    Spin.enabled = on
    setAntiDieEnabled(on)
    if on then startSpin() else stopSpin() end
end

local function getGuiParent()
    local ok, cg = pcall(function() return game:GetService("CoreGui") end)
    if ok and cg then
        local testOk = pcall(function()
            local f = Instance.new("Folder")
            f.Name = "JK7ConfuserTest"
            f.Parent = cg
            f:Destroy()
        end)
        if testOk then return cg end
    end
    return LP:WaitForChild("PlayerGui")
end

local guiParentObj = getGuiParent()

for _, name in pairs({"BakiBypass", "BakiwareConfuser", "BakiAntiDie", "VynxConfuser", "LORD_HUB_CONFUSER", "JK7_HUB_CONFUSER"}) do
    pcall(function()
        local cg = game:GetService("CoreGui")
        local old = cg:FindFirstChild(name)
        if old then old:Destroy() end
    end)
    local pg = LP:FindFirstChild("PlayerGui")
    if pg then
        local o = pg:FindFirstChild(name)
        if o then o:Destroy() end
    end
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "JK7_HUB_CONFUSER"
screenGui.Parent = guiParentObj
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 260, 0, 336)
mainFrame.Position = UDim2.new(State.guiPos.XScale, State.guiPos.XOffset, State.guiPos.YScale, State.guiPos.YOffset)
mainFrame.BackgroundColor3 = COLORS.bg
mainFrame.BackgroundTransparency = 0.05
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui

local guiScaleObject = Instance.new("UIScale")
guiScaleObject.Name = "JK7HUBGuiScale"
guiScaleObject.Scale = math.clamp(tonumber(State.guiScale) or 1, 0.70, 1.40)
guiScaleObject.Parent = mainFrame
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 10)

local borderStroke = Instance.new("UIStroke")
borderStroke.Thickness = 1.5
borderStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
borderStroke.Parent = mainFrame

local borderGradient = Instance.new("UIGradient")
borderGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(25, 25, 30)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(210, 210, 220)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(25, 25, 30))
})
borderGradient.Parent = borderStroke
TweenService:Create(borderGradient, TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {Rotation = 360}):Play()

local starContainer = Instance.new("Frame")
starContainer.Size = UDim2.new(1, 0, 1, 0)
starContainer.BackgroundTransparency = 1
starContainer.ClipsDescendants = true
starContainer.ZIndex = 2
starContainer.Parent = mainFrame

local function createStar()
    local star = Instance.new("Frame")
    star.BackgroundColor3 = Color3.fromRGB(220, 220, 230)
    star.BorderSizePixel = 0
    star.ZIndex = 1
    local size = math.random(1, 2)
    star.Size = UDim2.new(0, size, 0, size)
    Instance.new("UICorner", star).CornerRadius = UDim.new(1, 0)
    star.Position = UDim2.new(math.random(), 0, -0.1, 0)
    star.BackgroundTransparency = math.random(5, 8) / 10
    star.Parent = starContainer
    local tween = TweenService:Create(star, TweenInfo.new(math.random(4, 7), Enum.EasingStyle.Linear), {
        Position = UDim2.new(star.Position.X.Scale, 0, 1.1, 0)
    })
    tween:Play()
    tween.Completed:Connect(function() star:Destroy() end)
end

task.spawn(function()
    while mainFrame and mainFrame.Parent do
        createStar()
        task.wait(0.85)
    end
end)

local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 56)
topBar.BackgroundColor3 = COLORS.bgDark
topBar.BackgroundTransparency = 0.2
topBar.BorderSizePixel = 0
topBar.Parent = mainFrame
topBar.ZIndex = 3
Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 10)

local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "JK7HUBTitle"
titleLabel.Size = UDim2.new(1, -48, 1, 0)
titleLabel.Position = UDim2.new(0, 12, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "JK7 HUB CONFUSER"
titleLabel.TextColor3 = COLORS.text
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 16
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.ZIndex = 4
titleLabel.Parent = topBar

local rightButtonContainer = Instance.new("Frame")
rightButtonContainer.Size = UDim2.new(0, 30, 0, 26)
rightButtonContainer.Position = UDim2.new(0.96, 0, 0.5, -13)
rightButtonContainer.AnchorPoint = Vector2.new(1, 0)
rightButtonContainer.BackgroundTransparency = 1
rightButtonContainer.Parent = topBar

local keybindBtn = Instance.new("TextButton")
keybindBtn.Name = "MinimizeButton"
keybindBtn.Size = UDim2.new(0, 28, 0, 26)
keybindBtn.Position = UDim2.new(1, 0, 0.5, -13)
keybindBtn.AnchorPoint = Vector2.new(1, 0)
keybindBtn.BackgroundTransparency = 1
keybindBtn.BorderSizePixel = 0
keybindBtn.Text = "-"
keybindBtn.TextColor3 = COLORS.text
keybindBtn.Font = Enum.Font.Gotham
keybindBtn.TextSize = 24
keybindBtn.ZIndex = 4
keybindBtn.Parent = rightButtonContainer

local isCollapsed = false
local body = Instance.new("Frame")
body.Size = UDim2.new(1, 0, 1, -56)
body.Position = UDim2.new(0, 0, 0, 56)
body.BackgroundTransparency = 1
body.Parent = mainFrame
body.ZIndex = 3

keybindBtn.MouseButton1Click:Connect(function()
    isCollapsed = not isCollapsed
    body.Visible = not isCollapsed
    mainFrame.Size = isCollapsed and UDim2.new(0, 260, 0, 56) or UDim2.new(0, 260, 0, 336)
    keybindBtn.Text = isCollapsed and "+" or "-"
end)

local activateBtn = Instance.new("TextButton")
activateBtn.Size = UDim2.new(0.92, 0, 0, 40)
activateBtn.Position = UDim2.new(0.04, 0, 0, 8)
activateBtn.BackgroundColor3 = COLORS.buttonBg
activateBtn.BackgroundTransparency = 0.25
activateBtn.Text = "ACTIVATE"
activateBtn.TextColor3 = COLORS.text
activateBtn.Font = Enum.Font.GothamBold
activateBtn.TextSize = 10
activateBtn.ZIndex = 4
activateBtn.Parent = body
Instance.new("UICorner", activateBtn).CornerRadius = UDim.new(0, 6)
local activateStroke = Instance.new("UIStroke")
activateStroke.Color = COLORS.accent
activateStroke.Thickness = 1
activateStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
activateStroke.Parent = activateBtn

local radiusContainer = Instance.new("Frame")
radiusContainer.Name = "RadiusContainer"
radiusContainer.Size = UDim2.new(0.92, 0, 0, 30)
radiusContainer.Position = UDim2.new(0.04, 0, 0, 56)
radiusContainer.BackgroundColor3 = COLORS.bgDark
radiusContainer.BackgroundTransparency = 0.2
radiusContainer.BorderSizePixel = 0
radiusContainer.Parent = body
radiusContainer.ZIndex = 4
Instance.new("UICorner", radiusContainer).CornerRadius = UDim.new(0, 8)

local radiusStroke = Instance.new("UIStroke")
radiusStroke.Color = COLORS.accent
radiusStroke.Thickness = 1
radiusStroke.Transparency = 0
radiusStroke.Parent = radiusContainer

local radiusLabel = Instance.new("TextLabel")
radiusLabel.Name = "RadiusLabel"
radiusLabel.Size = UDim2.new(0, 56, 1, 0)
radiusLabel.Position = UDim2.new(0, 8, 0, 0)
radiusLabel.BackgroundTransparency = 1
radiusLabel.Text = "RADIUS"
radiusLabel.Font = Enum.Font.GothamMedium
radiusLabel.TextSize = 10
radiusLabel.TextColor3 = COLORS.text
radiusLabel.TextStrokeTransparency = 0.4
radiusLabel.TextXAlignment = Enum.TextXAlignment.Left
radiusLabel.ZIndex = 4
radiusLabel.Parent = radiusContainer

local speedBox = Instance.new("TextBox")
speedBox.Name = "RadiusValue"
speedBox.Size = UDim2.new(1, -76, 1, -8)
speedBox.Position = UDim2.new(0, 66, 0, 4)
speedBox.BackgroundColor3 = COLORS.frame
speedBox.BackgroundTransparency = 0.2
speedBox.BorderSizePixel = 0
speedBox.Text = tostring(State.speed)
speedBox.TextColor3 = COLORS.text
speedBox.PlaceholderColor3 = COLORS.textDim
speedBox.TextStrokeTransparency = 1
speedBox.Font = Enum.Font.GothamBold
speedBox.TextSize = 12
speedBox.ClearTextOnFocus = false
speedBox.TextXAlignment = Enum.TextXAlignment.Center
speedBox.ZIndex = 4
speedBox.Parent = radiusContainer
Instance.new("UICorner", speedBox).CornerRadius = UDim.new(0, 6)

local stealRow = Instance.new("Frame")
stealRow.Name = "ActiveOnStealRow"
stealRow.Size = UDim2.new(0.92, 0, 0, 30)
stealRow.Position = UDim2.new(0.04, 0, 0, 94)
stealRow.BackgroundColor3 = COLORS.bgDark
stealRow.BackgroundTransparency = 0.2
stealRow.ZIndex = 4
stealRow.Parent = body
Instance.new("UICorner", stealRow).CornerRadius = UDim.new(0, 8)
local stealRowStroke = Instance.new("UIStroke")
stealRowStroke.Color = COLORS.accent
stealRowStroke.Thickness = 1
stealRowStroke.Parent = stealRow

local stealLabel = Instance.new("TextLabel")
stealLabel.Size = UDim2.new(1, -70, 1, 0)
stealLabel.Position = UDim2.new(0, 10, 0, 0)
stealLabel.BackgroundTransparency = 1
stealLabel.Text = "ACTIVE ON STEAL"
stealLabel.TextColor3 = COLORS.text
stealLabel.TextStrokeTransparency = 0.4
stealLabel.Font = Enum.Font.GothamBold
stealLabel.TextSize = 10
stealLabel.TextXAlignment = Enum.TextXAlignment.Left
stealLabel.ZIndex = 4
stealLabel.Parent = stealRow

local stealToggle = Instance.new("TextButton")
stealToggle.Size = UDim2.new(0, 46, 0, 20)
stealToggle.Position = UDim2.new(1, -54, 0.5, -10)
stealToggle.BorderSizePixel = 0
stealToggle.Text = ""
stealToggle.AutoButtonColor = false
stealToggle.ZIndex = 5
stealToggle.Parent = stealRow
Instance.new("UICorner", stealToggle).CornerRadius = UDim.new(1, 0)
local stealKnob = Instance.new("Frame")
stealKnob.Size = UDim2.new(0, 16, 0, 16)
stealKnob.BackgroundColor3 = COLORS.text
stealKnob.BorderSizePixel = 0
stealKnob.ZIndex = 6
stealKnob.Parent = stealToggle
Instance.new("UICorner", stealKnob).CornerRadius = UDim.new(1, 0)

local function renderStealToggle()
    stealToggle.BackgroundColor3 = State.activeOnSteal and Color3.fromRGB(90, 90, 100) or COLORS.toggleOff
    stealKnob.Position = State.activeOnSteal and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
end
renderStealToggle()

local guiSizeTitle = Instance.new("TextLabel")
guiSizeTitle.Name = "GUISizeTitle"
guiSizeTitle.Size = UDim2.new(0.92, 0, 0, 18)
guiSizeTitle.Position = UDim2.new(0.04, 0, 0, 130)
guiSizeTitle.BackgroundTransparency = 1
guiSizeTitle.Text = "GUI SIZE"
guiSizeTitle.TextColor3 = COLORS.text
guiSizeTitle.Font = Enum.Font.GothamBold
guiSizeTitle.TextSize = 10
guiSizeTitle.TextXAlignment = Enum.TextXAlignment.Left
guiSizeTitle.ZIndex = 4
guiSizeTitle.Parent = body

local guiSizeValue = Instance.new("TextLabel")
guiSizeValue.Name = "GUISizeValue"
guiSizeValue.Size = UDim2.new(0, 54, 0, 28)
guiSizeValue.Position = UDim2.new(0.5, -27, 0, 154)
guiSizeValue.BackgroundColor3 = COLORS.bgDark
guiSizeValue.BackgroundTransparency = 1
guiSizeValue.BorderSizePixel = 0
guiSizeValue.TextColor3 = COLORS.text
guiSizeValue.Font = Enum.Font.SourceSans
guiSizeValue.TextSize = 16
guiSizeValue.ZIndex = 5
guiSizeValue.Parent = body

local function renderGuiSize()
    State.guiScale = math.clamp(tonumber(State.guiScale) or 1, 0.70, 1.40)
    guiScaleObject.Scale = State.guiScale
    guiSizeValue.Text = tostring(math.floor(State.guiScale * 100 + 0.5))
end

local function makeSizeButton(name, text, xScale, xOffset)
    local button = Instance.new("TextButton")
    button.Name = name
    button.Size = UDim2.new(0, 34, 0, 28)
    button.Position = UDim2.new(xScale, xOffset, 0, 154)
    button.BackgroundColor3 = COLORS.buttonBg
    button.BackgroundTransparency = 0.25
    button.BorderSizePixel = 0
    button.Text = text
    button.TextColor3 = COLORS.text
    button.Font = Enum.Font.GothamBold
    button.TextSize = 22
    button.TextScaled = false
    button.AutoButtonColor = false
    button.ZIndex = 5
    button.Parent = body
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 6)
    return button
end

local guiSizeMinus = makeSizeButton("GUISizeMinus", "-", 0.5, -72)
local guiSizePlus = makeSizeButton("GUISizePlus", "+", 0.5, 38)
guiSizeMinus.MouseButton1Click:Connect(function()
    State.guiScale = math.max(0.70, math.floor((State.guiScale - 0.05) * 100 + 0.5) / 100)
    renderGuiSize()
    saveConfig()
end)
guiSizePlus.MouseButton1Click:Connect(function()
    State.guiScale = math.min(1.40, math.floor((State.guiScale + 0.05) * 100 + 0.5) / 100)
    renderGuiSize()
    saveConfig()
end)
renderGuiSize()

local function updateUI()
    if State.confuserOn then
        activateBtn.Text = "ON"
        activateBtn.TextColor3 = COLORS.activeGreen
    else
        activateBtn.Text = "ACTIVATE"
        activateBtn.TextColor3 = COLORS.text
    end
    local n = tonumber(speedBox.Text) or State.speed
    n = math.max(0, n)
    State.speed = n
end

speedBox.FocusLost:Connect(function()
    local n = tonumber(speedBox.Text)
    if not n then n = State.speed end
    n = math.max(0, n)
    State.speed = n
    speedBox.Text = tostring(n)
    saveConfig()
end)

local function toggleConfuser()
    State.confuserOn = not State.confuserOn
    setConfuser(State.confuserOn)
    updateUI()
    saveConfig()
end

activateBtn.MouseButton1Click:Connect(toggleConfuser)

local stealActive = false

local function isCarryingBrainrot()
    local char = LP.Character
    return LP:GetAttribute("Stealing") == true
        or (char ~= nil and char:GetAttribute("Stealing") == true)
end

local function endSteal()
    if not stealActive then return end
    stealActive = false
    State.confuserOn = false
    setConfuser(false)
    updateUI()
end

stealToggle.MouseButton1Click:Connect(function()
    State.activeOnSteal = not State.activeOnSteal
    renderStealToggle()
    if not State.activeOnSteal then endSteal() end
    saveConfig()
end)

task.spawn(function()
    while screenGui and screenGui.Parent do
        task.wait(0.15)
        if State.activeOnSteal then
            local carrying = isCarryingBrainrot()
            if carrying and not stealActive and not State.confuserOn then
                stealActive = true
                State.confuserOn = true
                setConfuser(true)
                updateUI()
            elseif not carrying and stealActive then
                endSteal()
            end
        end
    end
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == toggleKey and (input.UserInputType == Enum.UserInputType.Keyboard
        or input.UserInputType == Enum.UserInputType.Gamepad1
        or input.UserInputType == Enum.UserInputType.Gamepad2) then
        toggleConfuser()
    end
end)

local isDragging = false
local dragInput, mousePos, framePos

mainFrame.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) and not State.lockGui then
        isDragging = true
        mousePos = input.Position
        framePos = mainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                isDragging = false
                local pos = mainFrame.Position
                State.guiPos = {XScale = pos.X.Scale, XOffset = pos.X.Offset, YScale = pos.Y.Scale, YOffset = pos.Y.Offset}
                saveConfig()
            end
        end)
    end
end)

mainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and isDragging then
        local delta = input.Position - mousePos
        mainFrame.Position = UDim2.new(framePos.X.Scale, framePos.X.Offset + delta.X, framePos.Y.Scale, framePos.Y.Offset + delta.Y)
    end
end)

updateUI()
print("[JK7 HUB CONFUSER] Loaded")