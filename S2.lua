-- S2 HUB LEAKED BY VISION HUB JOIN VISION HUB FOR INSANE LEAKS
-- discord.gg/dRMq7dMynU

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local function getGuiParent()
    local ok, res = pcall(function()
        return gethui and gethui()
    end)
    if ok and res then return res end

    local okCore = pcall(function()
        return CoreGui:GetChildren()
    end)

    return okCore and CoreGui or playerGui
end

local THEME = {
    Bg = Color3.fromRGB(11, 15, 29),
    OuterBorder = Color3.fromRGB(5, 8, 18),
    Card = Color3.fromRGB(19, 26, 48),
    CardBorder = Color3.fromRGB(36, 51, 92),
    Track = Color3.fromRGB(28, 42, 86),
    Accent = Color3.fromRGB(76, 114, 255),
    AccentGlow = Color3.fromRGB(88, 128, 255),
    ToggleOn = Color3.fromRGB(22, 166, 92),
    ToggleOff = Color3.fromRGB(40, 56, 104),
    Knob = Color3.fromRGB(31, 190, 102),
    Text = Color3.fromRGB(242, 246, 255),
    Muted = Color3.fromRGB(112, 146, 232),
    KeyText = Color3.fromRGB(228, 154, 48),
    Watermark = Color3.fromRGB(92, 132, 255),
    Deactivate = Color3.fromRGB(190, 25, 25),
}

local POWER_MIN = 1000
local POWER_MAX = 200000
local CFRAME_STUDS = 3
local CFRAME_DELAY = 0.1

local STATE = {
    power = 30000,
    powerCap = POWER_MAX,
    autoBrainrot = true,
    cframeWalk = true,
    keybind = nil,
    listeningKey = false,
    minimized = false,
    active = false,
}

local GUI_SCALE = 0.60

-- Packet lagger (Irish Hub logic -> kids[808])

local LAG_BURST = 3
local LAG_WAIT = 0.01
local netEvent = nil
local laggerThread = nil
local connections = {}
local setActive -- forward declaration

local function trackConn(conn)
    table.insert(connections, conn)
    return conn
end

local function resolveNetEvent()
    local ok, remote = pcall(function()
        local pkgs = ReplicatedStorage:WaitForChild("Packages", 5)
        local net = pkgs and pkgs:WaitForChild("Net", 5)
        if not net then return nil end
        local kids = net:GetChildren()
        return kids[808]
    end)
    return ok and remote or nil
end

local function stopLagLoop()
    if laggerThread then
        pcall(task.cancel, laggerThread)
        laggerThread = nil
    end
end

local function startLagLoop()
    stopLagLoop()

    if not netEvent then
        netEvent = resolveNetEvent()
    end
    if not netEvent then return end

    local intensity = math.clamp(math.floor(tonumber(STATE.power) or POWER_MIN), POWER_MIN, POWER_MAX)
    local payload = table.create(intensity, function() end)

    laggerThread = task.spawn(function()
        while STATE.active do
            for _ = 1, LAG_BURST do
                pcall(function()
                    netEvent:FireServer(payload)
                end)
            end
            task.wait(LAG_WAIT)
        end
        laggerThread = nil
    end)
end

local function formatCompact(n)
    if n >= 1e6 then
        return string.format("%.1fM", n / 1e6):gsub("%.0M", "M")
    elseif n >= 1e3 then
        return string.format("%.0fK", n / 1e3)
    end
    return tostring(math.floor(n))
end

local function parsePowerInput(text)
    local cleaned = tostring(text or ""):gsub("%s+", ""):upper()
    local mult = 1
    if cleaned:sub(-1) == "K" then
        mult = 1000
        cleaned = cleaned:sub(1, -2)
    elseif cleaned:sub(-1) == "M" then
        mult = 1000000
        cleaned = cleaned:sub(1, -2)
    end
    local num = tonumber(cleaned)
    if not num then return nil end
    return math.clamp(math.floor(num * mult + 0.5), POWER_MIN, POWER_MAX)
end

local function corner(parent, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = radius
    c.Parent = parent
    return c
end

local function stroke(parent, color, thickness, transparency)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thickness or 1
    s.Transparency = transparency or 0
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    s.Parent = parent
    return s
end

local function pad(parent, l, r, t, b)
    local p = Instance.new("UIPadding")
    p.PaddingLeft = UDim.new(0, l or 0)
    p.PaddingRight = UDim.new(0, r or l or 0)
    p.PaddingTop = UDim.new(0, t or 0)
    p.PaddingBottom = UDim.new(0, b or t or 0)
    p.Parent = parent
    return p
end

-- GUI

local guiParent = getGuiParent()
local existing = guiParent:FindFirstChild("S2_JR_HUB_UI")

if existing then
    existing:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "S2_JR_HUB_UI"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.IgnoreGuiInset = true
screenGui.Parent = guiParent

local EXPANDED_SIZE = UDim2.fromOffset(406, 648)
local MINIMIZED_SIZE = UDim2.fromOffset(406, 200)

local root = Instance.new("Frame")
root.Name = "Root"
root.AnchorPoint = Vector2.new(0.5, 0.5)
root.Size = EXPANDED_SIZE
root.Position = UDim2.fromScale(0.635, 0.52)
root.BackgroundColor3 = THEME.Bg
root.BorderSizePixel = 0
root.ClipsDescendants = true
root.Active = true
root.Parent = screenGui

local rootCorner = corner(root, UDim.new(0, 24))
stroke(root, THEME.OuterBorder, 2.5, 0)

local rootGrad = Instance.new("UIGradient")
rootGrad.Rotation = 165
rootGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(16, 22, 42)),
    ColorSequenceKeypoint.new(0.55, Color3.fromRGB(11, 15, 29)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 12, 24)),
})
rootGrad.Parent = root

local uiScale = Instance.new("UIScale")
uiScale.Scale = GUI_SCALE
uiScale.Parent = root

-- Watermark

local watermark = Instance.new("TextLabel")
watermark.Name = "Watermark"
watermark.Size = UDim2.fromScale(1, 0.46)
watermark.Position = UDim2.fromScale(0, 0.25)
watermark.BackgroundTransparency = 1
watermark.Text = "S2"
watermark.Font = Enum.Font.GothamBlack
watermark.TextSize = 186
watermark.TextColor3 = THEME.Watermark
watermark.TextTransparency = 0.945
watermark.ZIndex = 1
watermark.Parent = root

-- Header

local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 78)
header.BackgroundTransparency = 1
header.ZIndex = 4
header.Parent = root

local headerPad = pad(header, 22, 22, 22, 6)

local titleLbl = Instance.new("TextLabel")
titleLbl.Size = UDim2.new(1, -64, 0, 26)
titleLbl.Position = UDim2.fromOffset(0, 0)
titleLbl.BackgroundTransparency = 1
titleLbl.Text = "S2 J'R HUB"
titleLbl.Font = Enum.Font.GothamBold
titleLbl.TextSize = 18
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.TextColor3 = THEME.Text
titleLbl.Parent = header

local subLbl = Instance.new("TextLabel")
subLbl.Size = UDim2.new(1, -64, 0, 20)
subLbl.Position = UDim2.fromOffset(0, 28)
subLbl.BackgroundTransparency = 1
subLbl.Text = "discord.gg/S2HUB"
subLbl.Font = Enum.Font.GothamMedium
subLbl.TextSize = 12.5
subLbl.TextXAlignment = Enum.TextXAlignment.Left
subLbl.TextColor3 = THEME.Muted
subLbl.Parent = header

local headerDivider = Instance.new("Frame")
headerDivider.Name = "HeaderDivider"
headerDivider.Size = UDim2.new(1, 0, 0, 1)
headerDivider.Position = UDim2.new(0, 0, 1, -1)
headerDivider.BackgroundColor3 = THEME.CardBorder
headerDivider.BackgroundTransparency = 0.45
headerDivider.BorderSizePixel = 0
headerDivider.ZIndex = 4
headerDivider.Parent = header

local minBtn = Instance.new("TextButton")
minBtn.Name = "MinimizeBtn"
minBtn.Size = UDim2.fromOffset(42, 30)
minBtn.Position = UDim2.new(1, -42, 0, 4)
minBtn.BackgroundColor3 = THEME.Accent
minBtn.AutoButtonColor = false
minBtn.Text = "-"
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 20
minBtn.TextColor3 = THEME.Text
minBtn.ZIndex = 5
minBtn.Parent = header
corner(minBtn, UDim.new(0, 9))

-- Body

local body = Instance.new("Frame")
body.Name = "Body"
body.Size = UDim2.new(1, 0, 1, -78)
body.Position = UDim2.fromOffset(0, 78)
body.BackgroundTransparency = 1
body.ZIndex = 3
body.Parent = root

pad(body, 34, 34, 8, 26)

-- Gauge

local GAUGE_SIZE = 192

local gaugeWrap = Instance.new("Frame")
gaugeWrap.Name = "Gauge"
gaugeWrap.Size = UDim2.fromOffset(GAUGE_SIZE, GAUGE_SIZE)
gaugeWrap.Position = UDim2.new(0.5, -GAUGE_SIZE / 2, 0, 16)
gaugeWrap.BackgroundTransparency = 1
gaugeWrap.Parent = body

local outerHalo = Instance.new("Frame")
outerHalo.Size = UDim2.fromOffset(GAUGE_SIZE + 8, GAUGE_SIZE + 8)
outerHalo.Position = UDim2.fromOffset(-4, -4)
outerHalo.BackgroundTransparency = 1
outerHalo.Parent = gaugeWrap
corner(outerHalo, UDim.new(1, 0))
stroke(outerHalo, THEME.AccentGlow, 2, 0.72)

local baseRing = Instance.new("Frame")
baseRing.Size = UDim2.fromOffset(176, 176)
baseRing.Position = UDim2.fromOffset(8, 8)
baseRing.BackgroundTransparency = 1
baseRing.Parent = gaugeWrap
corner(baseRing, UDim.new(1, 0))
stroke(baseRing, THEME.Track, 12, 0.02)

local accentRing = Instance.new("Frame")
accentRing.Name = "FullBlueRing"
accentRing.Size = UDim2.fromScale(1, 1)
accentRing.BackgroundTransparency = 1
accentRing.ZIndex = 2
accentRing.Parent = gaugeWrap
corner(accentRing, UDim.new(1, 0))
stroke(accentRing, THEME.Accent, 4, 0)

local accentRim = Instance.new("Frame")
accentRim.Name = "BlueRingRim"
accentRim.Size = UDim2.fromScale(1, 1)
accentRim.BackgroundTransparency = 1
accentRim.ZIndex = 2
accentRim.Parent = gaugeWrap
corner(accentRim, UDim.new(1, 0))
stroke(accentRim, Color3.fromRGB(118, 152, 255), 1, 0.45)

local gaugeCenter = Instance.new("Frame")
gaugeCenter.Name = "GaugeCenter"
gaugeCenter.Size = UDim2.fromOffset(164, 164)
gaugeCenter.Position = UDim2.fromOffset(
    (GAUGE_SIZE - 164) / 2,
    (GAUGE_SIZE - 164) / 2
)
gaugeCenter.BackgroundColor3 = THEME.Bg
gaugeCenter.ZIndex = 3
gaugeCenter.Parent = gaugeWrap
corner(gaugeCenter, UDim.new(1, 0))
stroke(gaugeCenter, THEME.Track, 1.5, 0.45)

local powerCaption = Instance.new("TextLabel")
powerCaption.Size = UDim2.new(1, 0, 0, 18)
powerCaption.Position = UDim2.fromOffset(0, 46)
powerCaption.BackgroundTransparency = 1
powerCaption.Text = "POWER"
powerCaption.Font = Enum.Font.GothamBold
powerCaption.TextSize = 11
powerCaption.TextColor3 = THEME.Muted
powerCaption.Parent = gaugeCenter

local powerValue = Instance.new("TextBox")
powerValue.Size = UDim2.new(1, -16, 0, 46)
powerValue.Position = UDim2.fromOffset(8, 64)
powerValue.BackgroundTransparency = 1
powerValue.Text = formatCompact(STATE.power)
powerValue.Font = Enum.Font.GothamBold
powerValue.TextSize = 36
powerValue.TextColor3 = THEME.Text
powerValue.ClearTextOnFocus = true
powerValue.Parent = gaugeCenter

local function setPower(value)
    local parsed = parsePowerInput(value)
    if parsed then
        STATE.power = parsed
        STATE.powerCap = POWER_MAX
    end
    powerValue.Text = formatCompact(STATE.power)
    if STATE.active then
        startLagLoop()
    end
end

trackConn(powerValue.FocusLost:Connect(function()
    setPower(powerValue.Text)
end))

-- Rows

local listFrame = Instance.new("Frame")
listFrame.Name = "Rows"
listFrame.Size = UDim2.new(1, 0, 0, 224)
listFrame.Position = UDim2.fromOffset(0, 211)
listFrame.BackgroundTransparency = 1
listFrame.Parent = body

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 12)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = listFrame

local function makeRow(labelText, order)
    local row = Instance.new("Frame")
    row.Name = labelText:gsub("%s+", "") .. "Row"
    row.Size = UDim2.new(1, 0, 0, 60)
    row.BackgroundColor3 = THEME.Card
    row.BackgroundTransparency = 0.12
    row.LayoutOrder = order
    row.Parent = listFrame

    corner(row, UDim.new(0, 16))
    stroke(row, THEME.CardBorder, 1, 0.15)
    pad(row, 18, 16, 0, 0)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.56, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelText
    lbl.Font = Enum.Font.GothamMedium
    lbl.TextSize = 14.5
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextColor3 = THEME.Text
    lbl.Parent = row

    return row
end

local function makeToggleRow(labelText, order, initial, onChanged)
    local row = makeRow(labelText, order)

    local pill = Instance.new("TextButton")
    pill.Name = "Toggle"
    pill.Size = UDim2.fromOffset(60, 34)
    pill.Position = UDim2.new(1, -60, 0.5, -17)
    pill.AutoButtonColor = false
    pill.Text = ""
    pill.Parent = row
    corner(pill, UDim.new(1, 0))

    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(22, 22)
    knob.Position = initial and UDim2.fromOffset(35, 6)
        or UDim2.fromOffset(3, 6)
    knob.BackgroundColor3 = initial and THEME.ToggleOn or THEME.Accent
    knob.Parent = pill
    corner(knob, UDim.new(1, 0))

    local value = initial

    local pillStroke = stroke(
        pill,
        initial and THEME.ToggleOn or Color3.fromRGB(62, 82, 145),
        1.5,
        0
    )

    local function applyVisual(instant)
        local targetBg = value
            and Color3.fromRGB(8, 42, 29)
            or Color3.fromRGB(18, 27, 51)

        local targetPos = value
            and UDim2.fromOffset(35, 6)
            or UDim2.fromOffset(3, 6)

        local targetKnob = value and THEME.ToggleOn or THEME.Accent
        local targetStroke = value
            and THEME.ToggleOn
            or Color3.fromRGB(62, 82, 145)

        if instant then
            pill.BackgroundColor3 = targetBg
            pillStroke.Color = targetStroke
            knob.Position = targetPos
            knob.BackgroundColor3 = targetKnob
        else
            TweenService:Create(
                pill,
                TweenInfo.new(0.14, Enum.EasingStyle.Quad),
                {BackgroundColor3 = targetBg}
            ):Play()

            TweenService:Create(
                knob,
                TweenInfo.new(0.14, Enum.EasingStyle.Quad),
                {
                    Position = targetPos,
                    BackgroundColor3 = targetKnob
                }
            ):Play()

            TweenService:Create(
                pillStroke,
                TweenInfo.new(0.14, Enum.EasingStyle.Quad),
                {Color = targetStroke}
            ):Play()
        end
    end

    applyVisual(true)

    trackConn(pill.MouseButton1Click:Connect(function()
        value = not value
        applyVisual(false)

        if onChanged then
            onChanged(value)
        end
    end))

    return row
end

makeToggleRow("Auto Brainrot", 1, STATE.autoBrainrot, function(v)
    STATE.autoBrainrot = v
end)

-- Keybind

local keyRow = makeRow("Keybind", 2)

local keyBtn = Instance.new("TextButton")
keyBtn.Name = "KeybindButton"
keyBtn.Size = UDim2.new(0.46, 0, 1, 0)
keyBtn.Position = UDim2.new(0.54, 0, 0, 0)
keyBtn.BackgroundTransparency = 1
keyBtn.Text = "Press keybind..."
keyBtn.Font = Enum.Font.GothamMedium
keyBtn.TextSize = 14
keyBtn.TextXAlignment = Enum.TextXAlignment.Right
keyBtn.TextColor3 = THEME.KeyText
keyBtn.Parent = keyRow

trackConn(keyBtn.MouseButton1Click:Connect(function()
    STATE.listeningKey = true
    keyBtn.Text = "Press any key..."
    keyBtn.TextColor3 = THEME.Text
end))

makeToggleRow("CFrame Walk", 3, STATE.cframeWalk, function(v)
    STATE.cframeWalk = v
end)

-- ACTIVATE BUTTON

local activateBtn = Instance.new("TextButton")
activateBtn.Name = "ActivateBtn"
activateBtn.Size = UDim2.new(1, 0, 0, 66)
activateBtn.Position = UDim2.new(0, 0, 1, -88)
activateBtn.BackgroundColor3 = THEME.Accent
activateBtn.AutoButtonColor = false
activateBtn.Text = "ACTIVATE"
activateBtn.Font = Enum.Font.GothamBold
activateBtn.TextSize = 17
activateBtn.TextColor3 = THEME.Text
activateBtn.ZIndex = 5
activateBtn.Parent = body
corner(activateBtn, UDim.new(0, 18))

-- MINIMIZED FOOTER

local miniFooter = Instance.new("Frame")
miniFooter.Name = "MiniFooter"
miniFooter.Size = UDim2.new(1, 0, 0, 66)
miniFooter.Position = UDim2.new(0, 0, 1, -108)
miniFooter.BackgroundTransparency = 1
miniFooter.Visible = false
miniFooter.ZIndex = 4
miniFooter.Parent = root

pad(miniFooter, 34, 34, 0, 0)

-- RED DEACTIVATE / BLUE ACTIVATE + PACKET LAGGER

setActive = function(v)
    STATE.active = v

    if v then
        activateBtn.Text = "DEACTIVATE"

        TweenService:Create(
            activateBtn,
            TweenInfo.new(0.18, Enum.EasingStyle.Quad),
            {
                BackgroundColor3 = THEME.Deactivate
            }
        ):Play()

        startLagLoop()
    else
        activateBtn.Text = "ACTIVATE"

        TweenService:Create(
            activateBtn,
            TweenInfo.new(0.18, Enum.EasingStyle.Quad),
            {
                BackgroundColor3 = THEME.Accent
            }
        ):Play()

        stopLagLoop()
    end
end

trackConn(activateBtn.MouseButton1Click:Connect(function()
    setActive(not STATE.active)
end))

-- MINIMIZE / EXPAND

local function setMinimized(v)
    STATE.minimized = v

    minBtn.Text = v and "+" or "-"
    watermark.Visible = not v
    body.Visible = not v
    miniFooter.Visible = v

    if v then
        activateBtn.Parent = miniFooter
        activateBtn.Size = UDim2.fromScale(1, 1)
        activateBtn.Position = UDim2.fromOffset(0, 0)
        headerPad.PaddingTop = UDim.new(0, 24)
    else
        activateBtn.Parent = body
        activateBtn.Size = UDim2.new(1, 0, 0, 66)
        activateBtn.Position = UDim2.new(0, 0, 1, -88)
        headerPad.PaddingTop = UDim.new(0, 22)
    end

    TweenService:Create(
        root,
        TweenInfo.new(0.18, Enum.EasingStyle.Quint),
        {
            Size = v and MINIMIZED_SIZE or EXPANDED_SIZE
        }
    ):Play()
end

trackConn(minBtn.MouseButton1Click:Connect(function()
    setMinimized(not STATE.minimized)
end))

-- KEYBOARD INPUT

trackConn(UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if STATE.listeningKey
        and input.UserInputType == Enum.UserInputType.Keyboard then

        STATE.listeningKey = false
        STATE.keybind = input.KeyCode

        keyBtn.Text = input.KeyCode.Name
        keyBtn.TextColor3 = THEME.KeyText
        return
    end

    if not gameProcessed
        and STATE.keybind
        and input.KeyCode == STATE.keybind then

        setActive(not STATE.active)
    end
end))

-- DRAGGABLE GUI

local dragging = false
local dragInput = nil
local dragStart = nil
local startPos = nil

local function isInteractiveDescendant(obj)
    return obj == minBtn
        or obj == activateBtn
        or obj == keyBtn
        or obj == powerValue
        or obj:IsA("TextButton")
end

trackConn(root.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        local hit = playerGui:GetGuiObjectsAtPosition(
            input.Position.X,
            input.Position.Y
        )

        for _, g in ipairs(hit) do
            if isInteractiveDescendant(g) then
                return
            end
        end

        dragging = true
        dragInput = input
        dragStart = input.Position
        startPos = root.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end))

trackConn(root.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then

        dragInput = input
    end
end))

trackConn(UserInputService.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart

        root.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end))

-- CFRAME WALK (3 studs every 0.1s)

local cframeElapsed = 0

trackConn(RunService.Heartbeat:Connect(function(dt)
    if not (STATE.active and STATE.cframeWalk) then
        cframeElapsed = 0
        return
    end

    cframeElapsed += dt
    if cframeElapsed < CFRAME_DELAY then return end
    cframeElapsed = 0

    local char = player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if hrp and hum and hum.MoveDirection.Magnitude > 0 then
        hrp.CFrame += hum.MoveDirection.Unit * CFRAME_STUDS
    end
end))

screenGui.Destroying:Connect(function()
    STATE.active = false
    stopLagLoop()
    for _, conn in ipairs(connections) do
        pcall(function() conn:Disconnect() end)
    end
    table.clear(connections)
end)