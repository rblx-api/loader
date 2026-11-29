-- buni.vs — packet lagger
-- language: Luau, target: Roblox executor environment

local Players           = game:GetService("Players")
local UserInputService  = game:GetService("UserInputService")
local TweenService      = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService       = game:GetService("HttpService")
local RunService        = game:GetService("RunService")

local LP = Players.LocalPlayer
while not LP do LP = Players.LocalPlayer; task.wait(0.1) end
local playerGui = LP:FindFirstChildOfClass("PlayerGui")
while not playerGui do playerGui = LP:FindFirstChildOfClass("PlayerGui"); task.wait(0.1) end

local CONFIG_FILE = "BuniVS_Config.json"

-- ── PALETTE ──────────────────────────────────────────────────────────────
local C = {
    bg        = Color3.fromRGB(255, 255, 255),
    bgSoft    = Color3.fromRGB(248, 245, 250),
    accent    = Color3.fromRGB(255, 105, 180),
    accentLt  = Color3.fromRGB(255, 182, 213),
    accentDk  = Color3.fromRGB(220, 60, 140),
    border    = Color3.fromRGB(240, 210, 230),
    text      = Color3.fromRGB(60, 50, 65),
    textSoft  = Color3.fromRGB(160, 140, 165),
    field     = Color3.fromRGB(250, 245, 252),
    fieldBdr  = Color3.fromRGB(230, 200, 220),
    stop      = Color3.fromRGB(180, 180, 190),
    stopHover = Color3.fromRGB(160, 160, 170),
    white     = Color3.fromRGB(255, 255, 255),
    shadow    = Color3.fromRGB(200, 180, 200),
}

-- ── HELPERS ──────────────────────────────────────────────────────────────
local function make(cls, props, parent)
    local o = Instance.new(cls)
    for k, v in pairs(props or {}) do o[k] = v end
    o.Parent = parent
    return o
end
local function corner(p, r) make("UICorner", {CornerRadius = UDim.new(0, r)}, p) end
local function stroke(p, col, th, tr)
    return make("UIStroke", {
        Color = col, Thickness = th, Transparency = tr or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, p)
end
local function pad(p, t, b, l, r)
    make("UIPadding", {
        PaddingTop = UDim.new(0, t), PaddingBottom = UDim.new(0, b),
        PaddingLeft = UDim.new(0, l), PaddingRight = UDim.new(0, r),
    }, p)
end
local function tw(obj, props, t)
    TweenService:Create(obj, TweenInfo.new(t or 0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
end

-- ── STATE ────────────────────────────────────────────────────────────────
local lagging       = false
local lagCoroutine  = nil
local intensity     = 42000
local toggleKey     = Enum.KeyCode.C
local toggleKeyName = "C"

local function clampIntensity(v)
    v = tonumber(v)
    if not v then return intensity end
    return math.clamp(math.floor(v), 1, 100000)
end

-- ── EVENT GRAB — INDEX 6 ─────────────────────────────────────────────────
local Event = nil
task.spawn(function()
    local pkgs = ReplicatedStorage:FindFirstChild("Packages")
    if not pkgs then
        local t = 0
        while not pkgs and t < 15 do
            pkgs = ReplicatedStorage:FindFirstChild("Packages")
            task.wait(0.5)
            t += 0.5
        end
    end
    if not pkgs then warn("[buni.vs] Packages not found") return end

    local net = pkgs:FindFirstChild("Net")
    if not net then
        task.wait(5)
        net = pkgs:FindFirstChild("Net")
    end
    if not net then warn("[buni.vs] Net not found") return end

    local kids = net:GetChildren()
    if #kids >= 6 then
        Event = kids[6]
    else
        warn("[buni.vs] Net has " .. #kids .. " children, need at least 6")
    end
end)

-- ── SAVE / LOAD ──────────────────────────────────────────────────────────
local function saveConfig(panel)
    if not writefile then return end
    local ok, cfg = pcall(function()
        return HttpService:JSONEncode({
            Intensity = intensity,
            Keybind   = toggleKeyName,
            PX_S = panel.Position.X.Scale, PX_O = panel.Position.X.Offset,
            PY_S = panel.Position.Y.Scale, PY_O = panel.Position.Y.Offset,
        })
    end)
    if ok then pcall(writefile, CONFIG_FILE, cfg) end
end

local function loadConfig(panel, intBox, keyBtn)
    if not (readfile and isfile) then return end
    if not isfile(CONFIG_FILE) then return end
    local ok, cfg = pcall(function()
        return HttpService:JSONDecode(readfile(CONFIG_FILE))
    end)
    if not (ok and type(cfg) == "table") then return end
    if tonumber(cfg.Intensity) then
        intensity = clampIntensity(cfg.Intensity)
        intBox.Text = tostring(intensity)
    end
    if type(cfg.Keybind) == "string" and cfg.Keybind ~= "" then
        toggleKeyName = cfg.Keybind
        toggleKey = Enum.KeyCode[cfg.Keybind] or Enum.KeyCode.C
        keyBtn.Text = toggleKeyName
    end
    if tonumber(cfg.PX_S) then
        panel.Position = UDim2.new(cfg.PX_S, cfg.PX_O, cfg.PY_S, cfg.PY_O)
    end
end

-- ── GUI BUILD ────────────────────────────────────────────────────────────
local prev = playerGui:FindFirstChild("BuniPacketLagger")
if prev then prev:Destroy() end

local screenGui = make("ScreenGui", {
    Name = "BuniPacketLagger",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder = 100,
}, playerGui)

-- main card
local panel = make("Frame", {
    Name = "MainPanel",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(240, 310),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0,
    Active = true,
    ClipsDescendants = false,
    ZIndex = 2,
}, screenGui)
corner(panel, 20)
stroke(panel, C.border, 1.5, 0)

-- soft drop shadow
local shadowFrame = make("ImageLabel", {
    Name = "Shadow",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.52),
    Size = UDim2.new(1, 24, 1, 24),
    BackgroundTransparency = 1,
    Image = "rbxassetid://6015897843",
    ImageColor3 = C.shadow,
    ImageTransparency = 0.6,
    ScaleType = Enum.ScaleType.Slice,
    SliceCenter = Rect.new(49, 49, 450, 450),
    ZIndex = 1,
}, panel)

-- ── HEADER BAR ───────────────────────────────────────────────────────────
local header = make("Frame", {
    Name = "Header",
    Position = UDim2.fromOffset(0, 0),
    Size = UDim2.new(1, 0, 0, 52),
    BackgroundColor3 = C.accent,
    BorderSizePixel = 0,
    ZIndex = 5,
}, panel)
make("UICorner", {CornerRadius = UDim.new(0, 20)}, header)
-- bottom fill to square off bottom corners of header
make("Frame", {
    Position = UDim2.new(0, 0, 1, -12),
    Size = UDim2.new(1, 0, 0, 12),
    BackgroundColor3 = C.accent,
    BorderSizePixel = 0,
    ZIndex = 5,
}, header)

-- drag handle lives on header
local dragHandle = make("TextButton", {
    Position = UDim2.fromScale(0, 0),
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Text = "",
    AutoButtonColor = false,
    Active = true,
    ZIndex = 10,
}, header)

-- title text
local titleLbl = make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(16, 0),
    Size = UDim2.new(1, -32, 1, 0),
    Font = Enum.Font.GothamBlack,
    Text = "buni.vs",
    TextColor3 = C.white,
    TextSize = 20,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 11,
}, header)

-- status dot
local statusDot = make("Frame", {
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -16, 0.5, 0),
    Size = UDim2.fromOffset(10, 10),
    BackgroundColor3 = C.white,
    BorderSizePixel = 0,
    ZIndex = 11,
}, header)
corner(statusDot, 5)

-- ── BODY ─────────────────────────────────────────────────────────────────
local body = make("Frame", {
    Name = "Body",
    Position = UDim2.fromOffset(0, 52),
    Size = UDim2.new(1, 0, 1, -52),
    BackgroundTransparency = 1,
    ZIndex = 3,
}, panel)

-- section label helper
local function sectionLabel(text, yPos)
    return make("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 20, 0, yPos),
        Size = UDim2.new(1, -40, 0, 16),
        Font = Enum.Font.GothamBold,
        Text = text,
        TextColor3 = C.textSoft,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 4,
    }, body)
end

-- field helper
local function fieldBase(yPos, h)
    local f = make("Frame", {
        Position = UDim2.new(0, 20, 0, yPos),
        Size = UDim2.new(1, -40, 0, h or 36),
        BackgroundColor3 = C.field,
        BorderSizePixel = 0,
        ZIndex = 4,
    }, body)
    corner(f, 10)
    stroke(f, C.fieldBdr, 1, 0.15)
    return f
end

-- ── POWER FIELD ──────────────────────────────────────────────────────────
sectionLabel("POWER", 18)
local powerField = fieldBase(38, 36)
local powerBox = make("TextBox", {
    Position = UDim2.fromOffset(0, 0),
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    ClearTextOnFocus = false,
    Font = Enum.Font.GothamBold,
    Text = tostring(intensity),
    TextColor3 = C.text,
    TextSize = 16,
    ZIndex = 5,
}, powerField)

-- ── KEYBIND FIELD ────────────────────────────────────────────────────────
sectionLabel("KEYBIND", 88)
local keyField = fieldBase(108, 36)
local keyBtn = make("TextButton", {
    Position = UDim2.fromOffset(0, 0),
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    AutoButtonColor = false,
    Font = Enum.Font.GothamBold,
    Text = toggleKeyName,
    TextColor3 = C.text,
    TextSize = 16,
    ZIndex = 5,
}, keyField)

-- ── INDEX DISPLAY ────────────────────────────────────────────────────────
sectionLabel("INDEX", 158)
local idxField = fieldBase(178, 28)
make("TextLabel", {
    Position = UDim2.fromOffset(0, 0),
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Font = Enum.Font.GothamMedium,
    Text = "6",
    TextColor3 = C.accent,
    TextSize = 14,
    ZIndex = 5,
}, idxField)

-- ── START / STOP BUTTON ──────────────────────────────────────────────────
local startBtn = make("TextButton", {
    Position = UDim2.new(0, 20, 1, -52),
    Size = UDim2.new(1, -40, 0, 40),
    BackgroundColor3 = C.accent,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Font = Enum.Font.GothamBlack,
    Text = "START",
    TextColor3 = C.white,
    TextSize = 16,
    ZIndex = 5,
}, body)
corner(startBtn, 12)

-- hover glow
startBtn.MouseEnter:Connect(function()
    if not lagging then tw(startBtn, {BackgroundColor3 = C.accentDk}, 0.12) end
end)
startBtn.MouseLeave:Connect(function()
    if not lagging then tw(startBtn, {BackgroundColor3 = C.accent}, 0.12) end
end)

-- ── PAINT STATES ─────────────────────────────────────────────────────────
local function paintRunning()
    tw(startBtn, {BackgroundColor3 = C.stop}, 0.15)
    startBtn.Text = "STOP"
    tw(statusDot, {BackgroundColor3 = Color3.fromRGB(100, 255, 130)}, 0.15)
end
local function paintIdle()
    tw(startBtn, {BackgroundColor3 = C.accent}, 0.15)
    startBtn.Text = "START"
    tw(statusDot, {BackgroundColor3 = C.white}, 0.15)
end

-- ── ENGINE ───────────────────────────────────────────────────────────────
local function startLagging()
    if lagging then return end
    if not Event then
        warn("[buni.vs] Event not ready — wait a moment and retry")
        return
    end
    intensity = clampIntensity(powerBox.Text)
    powerBox.Text = tostring(intensity)
    lagging = true
    paintRunning()

    local payload = table.create(intensity, function() end)
    lagCoroutine = coroutine.wrap(function()
        while lagging do
            for _ = 1, 3 do
                pcall(function() Event:FireServer(payload) end)
            end
            task.wait(0.01)
        end
    end)
    task.spawn(lagCoroutine)
end

local function stopLagging()
    if not lagging then return end
    lagging = false
    lagCoroutine = nil
    paintIdle()
end

local function toggle()
    if lagging then stopLagging() else startLagging() end
end

-- ── CONNECTIONS ──────────────────────────────────────────────────────────
powerBox.FocusLost:Connect(function()
    intensity = clampIntensity(powerBox.Text)
    powerBox.Text = tostring(intensity)
    saveConfig(panel)
end)

startBtn.Activated:Connect(toggle)

local waitingForKey = false
keyBtn.Activated:Connect(function()
    if waitingForKey then return end
    waitingForKey = true
    keyBtn.Text = "..."
    keyBtn.TextColor3 = C.accent
end)

UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if waitingForKey then
        if input.UserInputType == Enum.UserInputType.Keyboard
            and input.KeyCode ~= Enum.KeyCode.Unknown
            and input.KeyCode ~= Enum.KeyCode.Escape then
            toggleKey = input.KeyCode
            toggleKeyName = toggleKey.Name
            keyBtn.Text = toggleKeyName
            keyBtn.TextColor3 = C.text
            waitingForKey = false
            saveConfig(panel)
        end
        return
    end
    if input.UserInputType == Enum.UserInputType.Keyboard
        and input.KeyCode == toggleKey then
        toggle()
    end
end)

-- ── DRAG ─────────────────────────────────────────────────────────────────
local dragging, dragStart, panelStart, dragInput = false, nil, nil, nil

dragHandle.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        panelStart = panel.Position
        if input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
                dragInput = nil
                saveConfig(panel)
            end
        end)
    end
end)

dragHandle.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if not dragging or not dragStart then return end
    local isMM = input.UserInputType == Enum.UserInputType.MouseMovement
    local isT = dragInput and input == dragInput
    if not isMM and not isT then return end
    local d = input.Position - dragStart
    local ox = panelStart.X.Offset + d.X
    local oy = panelStart.Y.Offset + d.Y
    local cam = workspace.CurrentCamera
    if cam then
        local vp = cam.ViewportSize
        local hw = panel.AbsoluteSize.X / 2
        local hh = panel.AbsoluteSize.Y / 2
        ox = math.clamp(ox, -vp.X/2 + hw, vp.X/2 - hw)
        oy = math.clamp(oy, -vp.Y/2 + hh, vp.Y/2 - hh)
    end
    panel.Position = UDim2.new(0.5, ox, 0.5, oy)
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
        dragInput = nil
    end
end)

-- ── INIT ─────────────────────────────────────────────────────────────────
task.spawn(function() loadConfig(panel, powerBox, keyBtn) end)
paintIdle()