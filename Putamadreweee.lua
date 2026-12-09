-- NINE DUELS UI
-- Safe interface recreation: visual controls only.
-- Place as a LocalScript in StarterPlayerScripts or StarterGui.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("NINE_DUELS_UI")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "NINE_DUELS_UI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local C = {
    panel = Color3.fromRGB(3, 17, 29),
    panel2 = Color3.fromRGB(9, 20, 32),
    field = Color3.fromRGB(17, 29, 43),
    cyan = Color3.fromRGB(0, 158, 190),
    cyanBright = Color3.fromRGB(0, 207, 239),
    blue = Color3.fromRGB(0, 92, 235),
    white = Color3.fromRGB(245, 248, 252),
    muted = Color3.fromRGB(139, 160, 180),
    off = Color3.fromRGB(86, 111, 137),
    green = Color3.fromRGB(0, 220, 150),
}

local function make(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props) do obj[k] = v end
    obj.Parent = parent
    return obj
end

local function corner(parent, radius)
    make("UICorner", {CornerRadius = UDim.new(0, radius)}, parent)
end

local function stroke(parent, color, thickness, transparency)
    make("UIStroke", {
        Color = color,
        Thickness = thickness or 1.5,
        Transparency = transparency or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    }, parent)
end

local function tween(obj, props, duration)
    TweenService:Create(obj, TweenInfo.new(duration or 0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
end

local panel = make("Frame", {
    Name = "MainPanel",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.57),
    Size = UDim2.new(0.74, 0, 0, 620),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0,
    ClipsDescendants = true,
}, gui)
panel.Size = UDim2.new(0.74, 0, 0.78, 0)
panel.ClipsDescendants = false
corner(panel, 34)
stroke(panel, C.cyan, 2.2)

local sizeLimit = make("UISizeConstraint", {
    MinSize = Vector2.new(300, 480),
    MaxSize = Vector2.new(620, 700),
}, panel)

local scale = make("UIScale", {Scale = 1}, panel)
local function updateScale()
    local camera = workspace.CurrentCamera
    if not camera then return end
    local vp = camera.ViewportSize
    scale.Scale = math.clamp(math.min(vp.X / 760, vp.Y / 850), 0.72, 1)
end
updateScale()
if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)
end

local header = make("Frame", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 26, 0, 12),
    Size = UDim2.new(1, -52, 0, 64),
}, panel)

make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 0, 0, 7),
    Size = UDim2.new(0.62, 0, 0, 42),
    Font = Enum.Font.GothamBlack,
    Text = "NINE DUELS",
    TextColor3 = C.blue,
    TextStrokeColor3 = Color3.fromRGB(0, 30, 80),
    TextStrokeTransparency = 0.25,
    TextSize = 27,
    TextXAlignment = Enum.TextXAlignment.Left,
}, header)

local function headerButton(text, x)
    local b = make("TextButton", {
        Position = UDim2.new(1, x, 0, 5),
        Size = UDim2.fromOffset(58, 58),
        BackgroundColor3 = C.field,
        Text = text,
        TextColor3 = C.white,
        Font = Enum.Font.GothamBold,
        TextSize = 26,
        AutoButtonColor = false,
    }, header)
    corner(b, 17)
    stroke(b, C.cyan, 1.8)
    return b
end

local lockButton = headerButton("🔓", -130)
local minimizeButton = headerButton("−", -60)

local divider = make("Frame", {
    Position = UDim2.new(0, 24, 0, 82),
    Size = UDim2.new(1, -48, 0, 4),
    BackgroundColor3 = C.cyan,
    BorderSizePixel = 0,
}, panel)
corner(divider, 2)

local content = make("Frame", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 24, 0, 104),
    Size = UDim2.new(1, -48, 1, -122),
}, panel)

local status = make("TextButton", {
    Name = "PowerStatus",
    Size = UDim2.new(1, 0, 0, 126),
    BackgroundColor3 = C.field,
    Text = "Off",
    TextColor3 = C.off,
    Font = Enum.Font.GothamBlack,
    TextSize = 40,
    AutoButtonColor = false,
}, content)
corner(status, 30)
stroke(status, Color3.fromRGB(105, 119, 132), 2)

local powerCard = make("Frame", {
    Position = UDim2.new(0, 0, 0, 168),
    Size = UDim2.new(1, 0, 0, 234),
    BackgroundColor3 = C.panel2,
    BorderSizePixel = 0,
}, content)
corner(powerCard, 25)
stroke(powerCard, C.cyan, 1.7)

make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 24, 0, 14),
    Size = UDim2.new(0.5, 0, 0, 26),
    Text = "POWER",
    TextColor3 = C.muted,
    Font = Enum.Font.GothamBlack,
    TextSize = 18,
    TextXAlignment = Enum.TextXAlignment.Left,
}, powerCard)

local powerValue = 90000
local valueLabel = make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(1, -105, 0, 12),
    Size = UDim2.new(0, 80, 0, 28),
    Text = "90k",
    TextColor3 = C.cyanBright,
    Font = Enum.Font.GothamBlack,
    TextSize = 22,
    TextXAlignment = Enum.TextXAlignment.Right,
}, powerCard)

local minus = make("TextButton", {
    Position = UDim2.new(0, 20, 0, 58),
    Size = UDim2.new(0, 74, 0, 66),
    BackgroundColor3 = C.field,
    Text = "−",
    TextColor3 = C.white,
    Font = Enum.Font.GothamBlack,
    TextSize = 30,
    AutoButtonColor = false,
}, powerCard)
corner(minus, 20); stroke(minus, C.cyan, 1.7)

local valueBox = make("TextLabel", {
    Position = UDim2.new(0, 102, 0, 58),
    Size = UDim2.new(1, -184, 0, 66),
    BackgroundColor3 = C.field,
    Text = "90k",
    TextColor3 = C.white,
    Font = Enum.Font.GothamBlack,
    TextSize = 25,
}, powerCard)
corner(valueBox, 20); stroke(valueBox, C.blue, 1.7)

local plus = make("TextButton", {
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -20, 0, 58),
    Size = UDim2.new(0, 74, 0, 66),
    BackgroundColor3 = C.field,
    Text = "+",
    TextColor3 = C.white,
    Font = Enum.Font.GothamBlack,
    TextSize = 30,
    AutoButtonColor = false,
}, powerCard)
corner(plus, 20); stroke(plus, C.cyan, 1.7)

local presets = {}
local presetNames = {"LOW", "MED", "HIGH"}
local presetY = 136
for i, name in ipairs(presetNames) do
    local b = make("TextButton", {
        Position = UDim2.new((i - 1) / 3, (i == 1 and 0 or 7), 0, presetY),
        Size = UDim2.new(1/3, -10, 0, 70),
        BackgroundColor3 = C.field,
        Text = name,
        TextColor3 = C.muted,
        Font = Enum.Font.GothamBlack,
        TextSize = 18,
        AutoButtonColor = false,
    }, powerCard)
    corner(b, 19); stroke(b, C.cyan, 1.6)
    presets[name] = b
end

local keyCard = make("Frame", {
    Position = UDim2.new(0, 0, 0, 414),
    Size = UDim2.new(1, 0, 0, 112),
    BackgroundColor3 = C.panel2,
    BorderSizePixel = 0,
}, content)
corner(keyCard, 25); stroke(keyCard, C.cyan, 1.7)

make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 24, 0, 17),
    Size = UDim2.new(0.55, 0, 0, 25),
    Text = "TOGGLE KEY",
    TextColor3 = C.muted,
    Font = Enum.Font.GothamBlack,
    TextSize = 18,
    TextXAlignment = Enum.TextXAlignment.Left,
}, keyCard)

make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 24, 0, 57),
    Size = UDim2.new(0.55, 0, 0, 25),
    Text = "Click to rebind",
    TextColor3 = Color3.fromRGB(87, 110, 132),
    Font = Enum.Font.Gotham,
    TextSize = 14,
    TextXAlignment = Enum.TextXAlignment.Left,
}, keyCard)

local keyButton = make("TextButton", {
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -22, 0.5, 0),
    Size = UDim2.new(0, 174, 0, 64),
    BackgroundColor3 = C.field,
    Text = "V",
    TextColor3 = C.white,
    Font = Enum.Font.GothamBlack,
    TextSize = 25,
    AutoButtonColor = false,
}, keyCard)
corner(keyButton, 20); stroke(keyButton, C.cyan, 1.7)

local enabled = false
local locked = false
local minimized = false
local rebinding = false
local toggleKey = Enum.KeyCode.V
local fullSize = panel.Size

local function formatPower(n)
    if n >= 1000 then
        local k = n / 1000
        return (k % 1 == 0 and string.format("%.0fk", k) or string.format("%.1fk", k))
    end
    return tostring(n)
end

local function setPower(n)
    powerValue = math.clamp(n, 1000, 200000)
    local formatted = formatPower(powerValue)
    valueLabel.Text = formatted
    valueBox.Text = formatted
end

local function setEnabled(state)
    enabled = state
    status.Text = enabled and "On" or "Off"
    status.TextColor3 = enabled and C.green or C.off
    tween(status, {
        BackgroundColor3 = enabled and Color3.fromRGB(10, 39, 42) or C.field
    }, 0.2)
    local s = status:FindFirstChildOfClass("UIStroke")
    if s then tween(s, {Color = enabled and C.green or Color3.fromRGB(105,119,132)}, 0.2) end
end

local function setPreset(name)
    local values = {LOW = 30000, MED = 60000, HIGH = 90000}
    setPower(values[name])
    for preset, button in pairs(presets) do
        local active = preset == name
        tween(button, {BackgroundColor3 = active and Color3.fromRGB(18, 51, 65) or C.field}, 0.15)
        local st = button:FindFirstChildOfClass("UIStroke")
        if st then tween(st, {Color = active and C.cyanBright or C.cyan}, 0.15) end
    end
end

status.MouseButton1Click:Connect(function()
    setEnabled(not enabled)
end)

minus.MouseButton1Click:Connect(function()
    setPower(powerValue - 1000)
end)

plus.MouseButton1Click:Connect(function()
    setPower(powerValue + 1000)
end)

for name, button in pairs(presets) do
    button.MouseButton1Click:Connect(function()
        setPreset(name)
    end)
end

keyButton.MouseButton1Click:Connect(function()
    if rebinding then return end
    rebinding = true
    keyButton.Text = "..."
end)

UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if rebinding and input.UserInputType == Enum.UserInputType.Keyboard then
        toggleKey = input.KeyCode
        keyButton.Text = toggleKey.Name
        rebinding = false
        return
    end
    if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == toggleKey then
        setEnabled(not enabled)
    end
end)

lockButton.MouseButton1Click:Connect(function()
    locked = not locked
    lockButton.Text = locked and "🔒" or "🔓"
end)

local function setMinimized(state)
    minimized = state
    content.Visible = not minimized
    divider.Visible = not minimized
    tween(panel, {
        Size = minimized and UDim2.new(0.74, 0, 0, 88) or fullSize
    }, 0.22)
    minimizeButton.Text = minimized and "+" or "−"
end
minimizeButton.MouseButton1Click:Connect(function()
    setMinimized(not minimized)
end)

-- Drag the panel from its header; lock prevents movement.
local dragging = false
local dragStart, startPos
header.InputBegan:Connect(function(input)
    if locked then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = panel.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if not dragging or locked then return end
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        local delta = input.Position - dragStart
        panel.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

setPower(90000)
setEnabled(false)