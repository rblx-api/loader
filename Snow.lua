-- Snow Duels Packet UI
-- Visual interface recreation. The Power +/- buttons and presets work.
-- Other feature buttons are visual placeholders and do not run game exploits.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("SnowDuelsPacketUI")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "SnowDuelsPacketUI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, 350, 0, 690)
main.Position = UDim2.new(0.5, -175, 0.5, -345)
main.BackgroundColor3 = Color3.fromRGB(75, 157, 229)
main.BackgroundTransparency = 0.12
main.BorderSizePixel = 0
main.Parent = gui

-- Scale the full panel to fit phones and smaller screens.
local uiScale = Instance.new("UIScale")
uiScale.Parent = main

local function updateMobileScale()
    local camera = workspace.CurrentCamera
    if not camera then return end
    local viewport = camera.ViewportSize
    local availableWidth = math.max(220, viewport.X - 24)
    local availableHeight = math.max(180, viewport.Y - 24)
    uiScale.Scale = math.min(1, availableWidth / 350, availableHeight / 690)
end

updateMobileScale()
if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateMobileScale)
end
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(updateMobileScale)

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 18)
mainCorner.Parent = main

local outline = Instance.new("UIStroke")
outline.Color = Color3.fromRGB(91, 179, 255)
outline.Thickness = 2
outline.Transparency = 0.1
outline.Parent = main

local gradient = Instance.new("UIGradient")
gradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(15, 88, 198)),
    ColorSequenceKeypoint.new(0.55, Color3.fromRGB(82, 166, 238)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(202, 228, 249))
})
gradient.Rotation = 90
gradient.Parent = main

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 82)
header.BackgroundColor3 = Color3.fromRGB(5, 35, 112)
header.BackgroundTransparency = 0.08
header.BorderSizePixel = 0
header.Parent = main
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 16)

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.new(0, 16, 0, 10)
title.Size = UDim2.new(1, -125, 0, 28)
title.Font = Enum.Font.GothamBold
title.Text = "Snow Duels Packet"
title.TextColor3 = Color3.fromRGB(238, 247, 255)
title.TextSize = 20
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local subtitle = Instance.new("TextLabel")
subtitle.BackgroundTransparency = 1
subtitle.Position = UDim2.new(0, 16, 0, 43)
subtitle.Size = UDim2.new(1, -120, 0, 22)
subtitle.Font = Enum.Font.GothamSemibold
subtitle.Text = ".gg/snowduels #soon"
subtitle.TextColor3 = Color3.fromRGB(205, 226, 255)
subtitle.TextSize = 13
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = header

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 10)
    c.Parent = obj
end

local function makeButton(parent, text, pos, size, color, textSize)
    local b = Instance.new("TextButton")
    b.AutoButtonColor = true
    b.Position = pos
    b.Size = size
    b.BackgroundColor3 = color or Color3.fromRGB(28, 91, 190)
    b.BorderSizePixel = 0
    b.Font = Enum.Font.GothamBold
    b.Text = text
    b.TextColor3 = Color3.fromRGB(239, 247, 255)
    b.TextSize = textSize or 15
    b.Parent = parent
    corner(b, 10)
    return b
end

local function makeLabel(parent, text, pos, size, textSize)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Position = pos
    l.Size = size
    l.Font = Enum.Font.GothamBold
    l.Text = text
    l.TextColor3 = Color3.fromRGB(239, 247, 255)
    l.TextSize = textSize or 14
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = parent
    return l
end

local minimize = makeButton(header, "–", UDim2.new(1, -112, 0, 18), UDim2.new(0, 30, 0, 34), Color3.fromRGB(15, 72, 159), 20)
local lock = makeButton(header, "🔓", UDim2.new(1, -75, 0, 18), UDim2.new(0, 30, 0, 34), Color3.fromRGB(28, 91, 190), 16)
local isLocked = false

lock.Activated:Connect(function()
    isLocked = not isLocked
    lock.Text = isLocked and "🔒" or "🔓"
    lock.BackgroundColor3 = isLocked and Color3.fromRGB(17, 58, 125) or Color3.fromRGB(28, 91, 190)
end)
local settings = makeButton(header, "⚙", UDim2.new(1, -38, 0, 18), UDim2.new(0, 30, 0, 34), Color3.fromRGB(15, 72, 159), 18)

local scroll = Instance.new("ScrollingFrame")
scroll.Position = UDim2.new(0, 0, 0, 88)
scroll.Size = UDim2.new(1, 0, 1, -88)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 4
scroll.ScrollBarImageColor3 = Color3.fromRGB(220, 242, 255)
scroll.CanvasSize = UDim2.new(0, 0, 0, 780)
scroll.Parent = main

local power = 5000
local powerValue = makeButton(scroll, tostring(power), UDim2.new(0, 98, 0, 10), UDim2.new(0, 90, 0, 42), Color3.fromRGB(13, 42, 105), 17)
powerValue.Size = UDim2.new(0, 90, 0, 42)
local powerLabel = makeButton(scroll, "Power", UDim2.new(0, 12, 0, 10), UDim2.new(0, 70, 0, 42), Color3.fromRGB(28, 91, 170), 15)
local minus = makeButton(scroll, "−", UDim2.new(0, 196, 0, 10), UDim2.new(0, 30, 0, 42), Color3.fromRGB(23, 75, 157), 22)
local plus = makeButton(scroll, "+", UDim2.new(0, 234, 0, 10), UDim2.new(0, 30, 0, 42), Color3.fromRGB(23, 75, 157), 22)

local function updatePower()
    power = math.clamp(power, 0, 1000000)
    powerValue.Text = tostring(power)
end

minus.MouseButton1Click:Connect(function()
    power -= 1000
    updatePower()
end)

plus.MouseButton1Click:Connect(function()
    power += 1000
    updatePower()
end)

makeLabel(scroll, "PRESETS", UDim2.new(0, 12, 0, 58), UDim2.new(1, -24, 0, 24), 14)
local presets = {
    {"Low", 10000, 12, 88},
    {"Med", 25000, 12, 122},
    {"High", 50000, 12, 156},
}
for _, item in ipairs(presets) do
    local name, value, x, y = item[1], item[2], item[3], item[4]
    makeButton(scroll, name, UDim2.new(0, x, 0, y), UDim2.new(0, 76, 0, 30), Color3.fromRGB(22, 75, 151), 14)
    local valueButton = makeButton(scroll, tostring(value), UDim2.new(0, 96, 0, y), UDim2.new(0, 90, 0, 30), Color3.fromRGB(13, 42, 105), 14)
    valueButton.MouseButton1Click:Connect(function()
        power = value
        updatePower()
    end)
end

makeLabel(scroll, "KEYBINDS", UDim2.new(0, 12, 0, 202), UDim2.new(1, -24, 0, 24), 14)
makeButton(scroll, "Toggle Key", UDim2.new(0, 12, 0, 232), UDim2.new(0, 110, 0, 34), Color3.fromRGB(28, 91, 170), 14)
makeButton(scroll, "F", UDim2.new(0, 136, 0, 232), UDim2.new(0, 90, 0, 34), Color3.fromRGB(28, 91, 170), 14)

makeLabel(scroll, "REMOTE (NET)", UDim2.new(0, 12, 0, 280), UDim2.new(1, -24, 0, 22), 14)
makeButton(scroll, "807", UDim2.new(0, 12, 0, 308), UDim2.new(0, 150, 0, 34), Color3.fromRGB(32, 91, 210), 14)
makeButton(scroll, "814", UDim2.new(0, 174, 0, 308), UDim2.new(0, 150, 0, 34), Color3.fromRGB(76, 117, 176), 14)

makeLabel(scroll, "CFRAME WALK", UDim2.new(0, 12, 0, 354), UDim2.new(1, -24, 0, 22), 14)
makeButton(scroll, "CFRAME ON", UDim2.new(0, 12, 0, 382), UDim2.new(0, 150, 0, 34), Color3.fromRGB(32, 91, 210), 13)
makeButton(scroll, "ON GRAB ON", UDim2.new(0, 174, 0, 382), UDim2.new(0, 150, 0, 34), Color3.fromRGB(32, 91, 210), 13)
makeButton(scroll, "8", UDim2.new(0, 12, 0, 420), UDim2.new(0, 150, 0, 34), Color3.fromRGB(22, 48, 101), 14)
makeButton(scroll, "0.1", UDim2.new(0, 12, 0, 458), UDim2.new(0, 150, 0, 34), Color3.fromRGB(22, 48, 101), 14)

makeLabel(scroll, "BACKGROUNDS", UDim2.new(0, 12, 0, 510), UDim2.new(1, -24, 0, 22), 14)
local mountain = makeButton(scroll, "Mountain", UDim2.new(0, 12, 0, 540), UDim2.new(0, 150, 0, 92), Color3.fromRGB(11, 51, 130), 15)
local snowflake = makeButton(scroll, "Snowflake", UDim2.new(0, 174, 0, 540), UDim2.new(0, 150, 0, 92), Color3.fromRGB(128, 190, 239), 15)

local christmas = makeButton(scroll, "CHRISTMAS MODE ON", UDim2.new(0, 12, 0, 646), UDim2.new(0, 312, 0, 38), Color3.fromRGB(32, 91, 210), 14)
local modeOn = true
christmas.MouseButton1Click:Connect(function()
    modeOn = not modeOn
    christmas.Text = modeOn and "CHRISTMAS MODE ON" or "CHRISTMAS MODE OFF"
end)

local footer = makeButton(scroll, "OFF  |  PACKET DISABLED", UDim2.new(0, 12, 0, 704), UDim2.new(0, 312, 0, 42), Color3.fromRGB(25, 34, 65), 14)
footer.Active = true
footer.Selectable = true

local footerOn = false
local function setPacketEnabled(enabled)
    footerOn = enabled == true
    if footerOn then
        footer.Text = "ON  |  PACKET ENABLED"
        footer.BackgroundColor3 = Color3.fromRGB(24, 105, 205)
        footer.TextColor3 = Color3.fromRGB(255, 255, 255)
    else
        footer.Text = "OFF  |  PACKET DISABLED"
        footer.BackgroundColor3 = Color3.fromRGB(25, 34, 65)
        footer.TextColor3 = Color3.fromRGB(239, 247, 255)
    end
end

footer.Activated:Connect(function()
    setPacketEnabled(not footerOn)
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.F then
        setPacketEnabled(not footerOn)
    end
end)

minimize.MouseButton1Click:Connect(function()
    scroll.Visible = not scroll.Visible
    main.Size = scroll.Visible and UDim2.new(0, 350, 0, 690) or UDim2.new(0, 350, 0, 82)
    minimize.Text = scroll.Visible and "–" or "+"
end)

-- Drag from anywhere on the panel (mouse or touch).
-- The lock button freezes the panel in place. Buttons still receive taps/clicks.
local dragging = false
local dragInput = nil
local dragStart = nil
local startPos = nil

local function pointInsidePanel(point)
    local p = main.AbsolutePosition
    local s = main.AbsoluteSize
    return point.X >= p.X and point.X <= p.X + s.X
        and point.Y >= p.Y and point.Y <= p.Y + s.Y
end

local function beginPanelDrag(input)
    if isLocked or not pointInsidePanel(input.Position) then return end
    dragging = true
    dragInput = input
    dragStart = input.Position
    startPos = main.Position
end

main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        beginPanelDrag(input)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if not dragging or isLocked then return end
    if input == dragInput
        or input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
        local delta = input.Position - dragStart
        local scale = math.max(uiScale.Scale, 0.01)
        main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X / scale,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y / scale
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
        dragInput = nil
    end
end)