--[[
  Water Hub — Invisible Steal
  white theme + custom bg
  {HAZ} Developer Of Water Hub
]]

local print = function() end
local warn  = function(...) end

-- ── config / save ──────────────────────────────────────────
local HS = game:GetService("HttpService")
local FILE = "WaterHub/invis.json"

do
    if type(makefolder) == "function" then
        pcall(makefolder, "WaterHub")
    end
end

local function loadCfg()
    local data = {}
    if type(readfile) == "function" and type(isfile) == "function" and isfile(FILE) then
        pcall(function()
            local t = HS:JSONDecode(readfile(FILE))
            if type(t) == "table" then data = t end
        end)
    end
    return data
end

local function saveCfg(t)
    if type(writefile) ~= "function" then return end
    pcall(function()
        if type(makefolder) == "function" then pcall(makefolder, "WaterHub") end
        writefile(FILE, HS:JSONEncode(t))
    end)
end

local cfg = loadCfg()
cfg.depth          = tonumber(cfg.depth) or 5
cfg.angle          = tonumber(cfg.angle) or 180
cfg.autoOnSteal    = cfg.autoOnSteal == true
cfg.recoverLag     = cfg.recoverLag ~= false
cfg.autoRotate     = cfg.autoRotate == true
cfg.delay          = tonumber(cfg.delay) or 0.1
cfg.manualStandUp  = cfg.manualStandUp == true  -- false = auto on/off so u dont drop

_G.WaterHubCfg = cfg

-- ── theme (white) ──────────────────────────────────────────
local C = {
    BG        = Color3.fromRGB(250, 250, 252),
    PANEL     = Color3.fromRGB(255, 255, 255),
    PANEL_2   = Color3.fromRGB(245, 247, 252),
    ROW       = Color3.fromRGB(242, 244, 250),
    ROW_HI    = Color3.fromRGB(230, 236, 250),
    BTN       = Color3.fromRGB(235, 238, 245),
    BTN_HOVER = Color3.fromRGB(220, 228, 245),
    BTN_ON    = Color3.fromRGB(40, 120, 255),
    ACCENT    = Color3.fromRGB(40, 120, 255),
    TEXT      = Color3.fromRGB(18, 22, 32),
    TEXT_DIM  = Color3.fromRGB(90, 100, 120),
    MUTED     = Color3.fromRGB(130, 140, 160),
    STROKE    = Color3.fromRGB(200, 210, 230),
    STROKE_HI = Color3.fromRGB(40, 120, 255),
    DANGER    = Color3.fromRGB(220, 60, 70),
    OK        = Color3.fromRGB(30, 180, 100),
}

local FONT  = Enum.Font.GothamMedium
local FONTB = Enum.Font.GothamBold
local FONTK = Enum.Font.GothamBlack

local Players = game:GetService("Players")
local UIS     = game:GetService("UserInputService")
local TS      = game:GetService("TweenService")
local RS      = game:GetService("RunService")
local LP      = Players.LocalPlayer

-- ── bg image (same method you asked for) ───────────────────
local BG_URL  = "https://files.catbox.moe/bjlexc.png"
local BG_PATH = "WaterHub/bg.png"
local bgAsset = nil

task.spawn(function()
    pcall(function()
        if type(makefolder) == "function" then pcall(makefolder, "WaterHub") end
        if type(isfile) == "function" and not isfile(BG_PATH) then
            local data
            if type(game.HttpGet) == "function" then
                data = game:HttpGet(BG_URL)
            end
            if (not data or #data < 100) and type(request) == "function" then
                local ok, res = pcall(request, { Url = BG_URL, Method = "GET" })
                if ok and type(res) == "table" then
                    data = res.Body or res.body
                end
            end
            if type(data) == "string" and #data > 100 and type(writefile) == "function" then
                writefile(BG_PATH, data)
            end
        end
        if type(getcustomasset) == "function" and type(isfile) == "function" and isfile(BG_PATH) then
            local ok, a = pcall(getcustomasset, BG_PATH)
            if ok and a then bgAsset = a end
        end
    end)
end)

local function paintBg(frame)
    if not bgAsset or not frame then return end
    pcall(function()
        frame.BackgroundTransparency = 0.12
        local old = frame:FindFirstChild("WaterBg")
        if old then old:Destroy() end
        local img = Instance.new("ImageLabel")
        img.Name = "WaterBg"
        img.BackgroundTransparency = 1
        img.Size = UDim2.fromScale(1, 1)
        img.Image = bgAsset
        img.ScaleType = Enum.ScaleType.Crop
        img.ZIndex = 0
        img.Parent = frame
    end)
end

-- ── tiny ui helpers ────────────────────────────────────────
local function corner(inst, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r or 10)
    c.Parent = inst
    return c
end

local function stroke(inst, color, t)
    local s = Instance.new("UIStroke")
    s.Color = color or C.STROKE
    s.Thickness = t or 1
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    s.Parent = inst
    return s
end

local function screen(name, order)
    local parent = (type(gethui) == "function" and gethui()) or game:GetService("CoreGui") or LP:WaitForChild("PlayerGui")
    pcall(function()
        local old = parent:FindFirstChild(name)
        if old then old:Destroy() end
    end)
    local sg = Instance.new("ScreenGui")
    sg.Name = name
    sg.ResetOnSpawn = false
    sg.IgnoreGuiInset = true
    sg.DisplayOrder = order or 200
    sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    pcall(function() sg.Parent = parent end)
    if not sg.Parent then sg.Parent = LP:WaitForChild("PlayerGui") end
    return sg
end

local function drag(handle, target)
    local dragging, dStart, pStart
    handle.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dStart = i.Position
            pStart = target.Position
        end
    end)
    handle.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if not dragging then return end
        if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
            local d = i.Position - dStart
            target.Position = UDim2.new(pStart.X.Scale, pStart.X.Offset + d.X, pStart.Y.Scale, pStart.Y.Offset + d.Y)
        end
    end)
end

-- ── credit tag ─────────────────────────────────────────────
do
    local credit = screen("WaterHubCredit", 300)
    local tag = Instance.new("TextLabel")
    tag.BackgroundTransparency = 1
    tag.Size = UDim2.new(1, 0, 0, 28)
    tag.Position = UDim2.new(0, 0, 0, 6)
    tag.Font = FONTB
    tag.TextSize = 16
    tag.TextColor3 = Color3.fromRGB(40, 140, 255)
    tag.TextStrokeTransparency = 0.55
    tag.TextStrokeColor3 = Color3.new(0, 0, 0)
    tag.Text = "{HAZ} Developer Of Water Hub"
    tag.TextXAlignment = Enum.TextXAlignment.Center
    tag.Parent = credit
end

-- ── main panel ─────────────────────────────────────────────
local gui = screen("WaterHubInvis", 210)
local panel = Instance.new("Frame")
panel.Name = "Panel"
panel.Size = UDim2.fromOffset(320, 420)
panel.Position = UDim2.fromOffset(40, 80)
panel.BackgroundColor3 = C.PANEL
panel.BorderSizePixel = 0
panel.ClipsDescendants = true
panel.Parent = gui
corner(panel, 14)
stroke(panel, C.STROKE, 1)
task.defer(function()
    task.wait(0.6)
    paintBg(panel)
end)

-- header
local hdr = Instance.new("Frame")
hdr.Size = UDim2.new(1, 0, 0, 48)
hdr.BackgroundTransparency = 1
hdr.Parent = panel

local title = Instance.new("TextButton")
title.Size = UDim2.new(1, -50, 1, 0)
title.Position = UDim2.fromOffset(16, 0)
title.BackgroundTransparency = 1
title.Text = "WATER HUB  ·  INVIS"
title.Font = FONTK
title.TextSize = 16
title.TextColor3 = C.TEXT
title.TextXAlignment = Enum.TextXAlignment.Left
title.AutoButtonColor = false
title.Parent = hdr
drag(title, panel)

local accentBar = Instance.new("Frame")
accentBar.Size = UDim2.new(0, 52, 0, 3)
accentBar.Position = UDim2.fromOffset(16, 40)
accentBar.BackgroundColor3 = C.ACCENT
accentBar.BorderSizePixel = 0
accentBar.Parent = hdr
corner(accentBar, 2)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.fromOffset(28, 28)
closeBtn.Position = UDim2.new(1, -40, 0, 10)
closeBtn.BackgroundColor3 = C.BTN
closeBtn.Text = "×"
closeBtn.Font = FONTB
closeBtn.TextSize = 18
closeBtn.TextColor3 = C.MUTED
closeBtn.AutoButtonColor = false
closeBtn.Parent = hdr
corner(closeBtn, 8)
stroke(closeBtn, C.STROKE, 1)
closeBtn.MouseButton1Click:Connect(function()
    panel.Visible = false
end)

-- body
local body = Instance.new("Frame")
body.Name = "Body"
body.BackgroundTransparency = 1
body.Position = UDim2.new(0, 0, 0, 52)
body.Size = UDim2.new(1, 0, 1, -52)
body.Parent = panel

local list = Instance.new("UIListLayout")
list.SortOrder = Enum.SortOrder.LayoutOrder
list.Padding = UDim.new(0, 10)
list.Parent = body

local pad = Instance.new("UIPadding")
pad.PaddingTop = UDim.new(0, 12)
pad.PaddingBottom = UDim.new(0, 14)
pad.PaddingLeft = UDim.new(0, 14)
pad.PaddingRight = UDim.new(0, 14)
pad.Parent = body

local order = 0
local function nextOrder()
    order += 1
    return order
end

local function section(txt)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, 0, 0, 18)
    f.BackgroundTransparency = 1
    f.LayoutOrder = nextOrder()
    f.Parent = body
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Size = UDim2.new(1, 0, 1, 0)
    l.Font = FONTB
    l.TextSize = 11
    l.TextColor3 = C.MUTED
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Text = string.upper(txt)
    l.Parent = f
end

local function makeToggle(label, get, set)
    local row = Instance.new("TextButton")
    row.Size = UDim2.new(1, 0, 0, 42)
    row.BackgroundColor3 = C.ROW
    row.Text = ""
    row.AutoButtonColor = false
    row.LayoutOrder = nextOrder()
    row.Parent = body
    corner(row, 10)
    stroke(row, C.STROKE, 1)

    local lbl = Instance.new("TextLabel")
    lbl.BackgroundTransparency = 1
    lbl.Position = UDim2.fromOffset(14, 0)
    lbl.Size = UDim2.new(1, -80, 1, 0)
    lbl.Font = FONTB
    lbl.TextSize = 13
    lbl.TextColor3 = C.TEXT
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Text = label
    lbl.Parent = row

    local pill = Instance.new("Frame")
    pill.Size = UDim2.fromOffset(48, 24)
    pill.AnchorPoint = Vector2.new(1, 0.5)
    pill.Position = UDim2.new(1, -12, 0.5, 0)
    pill.BackgroundColor3 = C.BTN
    pill.BorderSizePixel = 0
    pill.Parent = row
    corner(pill, 12)
    stroke(pill, C.STROKE, 1)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(18, 18)
    knob.AnchorPoint = Vector2.new(0, 0.5)
    knob.Position = UDim2.new(0, 3, 0.5, 0)
    knob.BackgroundColor3 = C.MUTED
    knob.BorderSizePixel = 0
    knob.Parent = pill
    corner(knob, 9)

    local function refresh()
        local on = false
        pcall(function() on = get() and true or false end)
        TS:Create(pill, TweenInfo.new(0.14), { BackgroundColor3 = on and C.BTN_ON or C.BTN }):Play()
        TS:Create(knob, TweenInfo.new(0.14), {
            Position = on and UDim2.new(0, 27, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
            BackgroundColor3 = on and Color3.new(1, 1, 1) or C.MUTED,
        }):Play()
        TS:Create(row, TweenInfo.new(0.1), { BackgroundColor3 = on and C.ROW_HI or C.ROW }):Play()
    end

    row.MouseButton1Click:Connect(function()
        local cur = false
        pcall(function() cur = get() and true or false end)
        pcall(set, not cur)
        saveCfg(cfg)
        refresh()
    end)
    refresh()
    return refresh
end

local function makeSlider(label, min, max, step, get, set)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 52)
    row.BackgroundTransparency = 1
    row.LayoutOrder = nextOrder()
    row.Parent = body

    local lbl = Instance.new("TextLabel")
    lbl.BackgroundTransparency = 1
    lbl.Size = UDim2.new(1, -8, 0, 18)
    lbl.Font = FONTB
    lbl.TextSize = 12
    lbl.TextColor3 = C.TEXT
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local track = Instance.new("TextButton")
    track.Size = UDim2.new(1, -4, 0, 14)
    track.Position = UDim2.fromOffset(2, 28)
    track.BackgroundColor3 = C.BTN
    track.Text = ""
    track.AutoButtonColor = false
    track.Parent = row
    corner(track, 7)
    stroke(track, C.STROKE, 1)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(0, 0, 1, 0)
    fill.BackgroundColor3 = C.ACCENT
    fill.BorderSizePixel = 0
    fill.Parent = track
    corner(fill, 7)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(18, 18)
    knob.AnchorPoint = Vector2.new(0.5, 0.5)
    knob.BackgroundColor3 = Color3.new(1, 1, 1)
    knob.BorderSizePixel = 0
    knob.Parent = track
    corner(knob, 9)
    stroke(knob, C.ACCENT, 1)

    local function fmt(v)
        if step < 1 then return string.format("%.2f", v) end
        return tostring(math.floor(v + 0.5))
    end

    local function refresh()
        local v = math.clamp(tonumber(get()) or min, min, max)
        local rel = (v - min) / math.max(max - min, 1e-6)
        fill.Size = UDim2.new(rel, 0, 1, 0)
        knob.Position = UDim2.new(rel, 0, 0.5, 0)
        lbl.Text = label .. "   " .. fmt(v)
    end

    local sliding = false
    local function applyAt(x)
        local rel = math.clamp((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
        local v = min + (max - min) * rel
        v = math.clamp(math.floor(v / step + 0.5) * step, min, max)
        set(v)
        saveCfg(cfg)
        refresh()
    end

    track.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            sliding = true
            applyAt(i.Position.X)
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if not sliding then return end
        if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
            applyAt(i.Position.X)
        end
    end)
    UIS.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            sliding = false
        end
    end)
    refresh()
    return refresh
end

-- ── status ─────────────────────────────────────────────────
section("status")
local statusLbl = Instance.new("TextLabel")
statusLbl.Size = UDim2.new(1, 0, 0, 28)
statusLbl.BackgroundColor3 = C.ROW
statusLbl.Font = FONTB
statusLbl.TextSize = 13
statusLbl.TextColor3 = C.TEXT_DIM
statusLbl.Text = "INVIS  ·  OFF"
statusLbl.LayoutOrder = nextOrder()
statusLbl.Parent = body
corner(statusLbl, 8)
stroke(statusLbl, C.STROKE, 1)

local function setStatus(on, extra)
    statusLbl.Text = (on and "INVIS  ·  ON" or "INVIS  ·  OFF") .. (extra and ("  ·  " .. extra) or "")
    statusLbl.TextColor3 = on and C.ACCENT or C.TEXT_DIM
end

-- ── main toggle + options ──────────────────────────────────
section("invisible steal")

local invisActive = false
local wantInvis = false
local stopInvis, startInvis  -- forward

local refreshMain = makeToggle("Enable Invisible", function()
    return invisActive or wantInvis
end, function(v)
    wantInvis = v and true or false
    if v then
        startInvis()
    else
        stopInvis()
    end
end)

makeToggle("Auto on steal", function()
    return cfg.autoOnSteal
end, function(v)
    cfg.autoOnSteal = v and true or false
end)

makeToggle("Recover lagback", function()
    return cfg.recoverLag
end, function(v)
    cfg.recoverLag = v and true or false
end)

makeToggle("Auto rotate", function()
    return cfg.autoRotate
end, function(v)
    cfg.autoRotate = v and true or false
end)

makeToggle("Manual stand up", function()
    return cfg.manualStandUp
end, function(v)
    cfg.manualStandUp = v and true or false
end)

section("tuning")
makeSlider("Depth", 1, 12, 0.5, function() return cfg.depth end, function(v) cfg.depth = v end)
makeSlider("Angle", 180, 270, 1, function() return cfg.angle end, function(v) cfg.angle = v end)
makeSlider("Delay (s)", 0, 0.5, 0.05, function() return cfg.delay end, function(v) cfg.delay = v end)

-- ── floating open button ───────────────────────────────────
local openGui = screen("WaterHubInvisOpen", 209)
local openBtn = Instance.new("TextButton")
openBtn.Size = UDim2.fromOffset(48, 48)
openBtn.Position = UDim2.new(0, 14, 0.5, -24)
openBtn.BackgroundColor3 = C.PANEL
openBtn.Text = "W"
openBtn.Font = FONTK
openBtn.TextSize = 18
openBtn.TextColor3 = C.ACCENT
openBtn.AutoButtonColor = false
openBtn.Parent = openGui
corner(openBtn, 12)
stroke(openBtn, C.ACCENT, 1.5)
openBtn.MouseButton1Click:Connect(function()
    panel.Visible = not panel.Visible
end)
task.defer(function()
    task.wait(0.8)
    paintBg(openBtn)
end)


-- ═══════════════════════════════════════════════════════════
-- INVIS CORE (full port: pose hold + shadow + PreSimulation)
-- ═══════════════════════════════════════════════════════════

local owned = {}
local function clean(x)
    owned[#owned + 1] = x
    return x
end

local function clearOwned()
    for i = #owned, 1, -1 do
        local c = owned[i]
        pcall(function()
            local t = typeof(c)
            if t == "RBXScriptConnection" then
                c:Disconnect()
            elseif t == "Instance" then
                c:Destroy()
            elseif type(c) == "function" then
                c()
            elseif type(c) == "thread" then
                task.cancel(c)
            end
        end)
    end
    table.clear(owned)
end

-- donor animation id (the frozen lay-down pose)
local ANIM_ID = "http=52E4B792-A760-4861-A2F1-E8D025DA910F&12334BC0-59C9-4397-A418-E6F6B91918B3&DBBB80B3-B171-42AF-9183-2D7E986CB6DF&9D62FD73-2CD4-4432-AD1F-7B0621F60FDE&F57F8527-8E86-4A90-8F8C-A99C8D78C57C&824365C2-3AD4-40D7-B01C-560A55E94D53&id=99304685759272"
local HOLD_T = 0.8

local realRoot, fakeRoot, hipH, breakJointsSaved
local animObj, animTrack, animAnimator, animStoppedConn
local preSimConn, heartConn, inBegan, inEnded
local spaceHeld = false
local heightCache = 0
local lastSafePos = nil
local recoverCooldown = 0

-- shadow (keeps body animations looking correct while real root is buried)
local shadowWorld, shadowAnimator, shadowPairs, shadowTracks, shadowSeen, shadowTick

local function measureHeight(char)
    local lo, hi = math.huge, -math.huge
    for _, p in ipairs(char:GetDescendants()) do
        if p:IsA("BasePart") and p ~= fakeRoot then
            lo = math.min(lo, p.Position.Y - p.Size.Y * 0.5)
            hi = math.max(hi, p.Position.Y + p.Size.Y * 0.5)
        end
    end
    heightCache = math.max(hi - lo, 0)
    return heightCache
end

local function computeAngle()
    if not cfg.autoRotate then
        return cfg.angle
    end
    local h = heightCache
    local d = cfg.depth * 0.5
    if h <= 0 or h <= d then
        return 180
    end
    local a = 180 + math.deg(math.asin(math.clamp(1 - d / h, 0, 1))) + 15
    return math.clamp(math.floor(0.5 + a), 180, 270)
end

local function rebind(char, from, to)
    for _, x in ipairs(char:GetDescendants()) do
        if x:IsA("Motor6D") or x:IsA("Weld") then
            if x.Part0 == from then x.Part0 = to end
            if x.Part1 == from then x.Part1 = to end
        elseif x:IsA("Constraint") then
            local a0, a1 = x.Attachment0, x.Attachment1
            if a0 and a0.Parent == from then
                local n = to:FindFirstChild(a0.Name)
                if n and n:IsA("Attachment") then x.Attachment0 = n end
            end
            if a1 and a1.Parent == from then
                local n = to:FindFirstChild(a1.Name)
                if n and n:IsA("Attachment") then x.Attachment1 = n end
            end
        end
    end
end

local function swapParent(char, fn)
    local m = Instance.new("Model")
    char.Parent = m
    local ok, err = pcall(fn)
    char.Parent = workspace
    m:Destroy()
    return ok, err
end

local function removeDoubleRig(char)
    local dr = char:FindFirstChild("DoubleRig")
    if dr then dr:Destroy() end
    clean(char.ChildAdded:Connect(function(c)
        if c.Name == "DoubleRig" then
            task.defer(c.Destroy, c)
        end
    end))
end

local function doClone(char, hum)
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return false end
    hipH = hum.HipHeight
    realRoot = hrp
    local vel = hrp.AssemblyLinearVelocity
    local ok = swapParent(char, function()
        local clone = hrp:Clone()
        for _, d in ipairs(clone:GetDescendants()) do
            if d:IsA("WeldConstraint") or d:IsA("JointInstance") then
                d:Destroy()
            end
        end
        clone.Parent = char
        hrp.Parent = workspace.CurrentCamera
        clone.CFrame = hrp.CFrame
        char.PrimaryPart = clone
        rebind(char, hrp, clone)
        fakeRoot = clone
    end)
    if fakeRoot then
        fakeRoot.AssemblyLinearVelocity = vel
    end
    return ok and fakeRoot ~= nil and realRoot and realRoot.Parent ~= nil
end

local function revertClone()
    local char = LP.Character
    local real, fake = realRoot, fakeRoot
    realRoot, fakeRoot = nil, nil
    if not char then
        if fake then pcall(fake.Destroy, fake) end
        return
    end
    if not real or not real.Parent then
        if fake then pcall(fake.Destroy, fake) end
        if char.Parent ~= workspace then char.Parent = workspace end
        return
    end
    local cf = (fake and fake.Parent) and fake.CFrame or real.CFrame
    local vel = (fake and fake.Parent) and fake.AssemblyLinearVelocity or Vector3.zero
    swapParent(char, function()
        real.Parent = char
        char.PrimaryPart = real
        rebind(char, fake, real)
        real.CFrame = cf
        real.CanCollide = true
    end)
    real.AssemblyLinearVelocity = vel
    if fake then pcall(fake.Destroy, fake) end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum then
        if hipH then hum.HipHeight = hipH end
        if breakJointsSaved ~= nil then hum.BreakJointsOnDeath = breakJointsSaved end
        hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
    end
    breakJointsSaved = nil
end

local function antiDie(hum)
    breakJointsSaved = hum.BreakJointsOnDeath
    hum.BreakJointsOnDeath = false
    hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
    clean(hum:GetPropertyChangedSignal("Health"):Connect(function()
        if hum.Health <= 0 then
            hum.Health = hum.MaxHealth
        end
    end))
end

-- ── pose (frozen animation) ────────────────────────────────
local function stopPose()
    if animStoppedConn then
        pcall(function() animStoppedConn:Disconnect() end)
        animStoppedConn = nil
    end
    if animTrack then
        pcall(function() animTrack:Stop(0) end)
        pcall(function() animTrack:Destroy() end)
        animTrack = nil
    end
    if animObj then
        pcall(function() animObj:Destroy() end)
        animObj = nil
    end
    animAnimator = nil
end

local function holdTrack(track)
    if track.Length > 0 then
        track.TimePosition = HOLD_T
    end
    track:Play(0, 1, 0)
    task.spawn(function()
        local t0 = os.clock()
        while track.Length <= 0 and os.clock() - t0 < 5 do
            task.wait()
        end
        if track == animTrack then
            track.TimePosition = HOLD_T
            track:AdjustSpeed(0)
        end
    end)
end

local function playPose(hum)
    local animator = hum:FindFirstChildOfClass("Animator")
    if not animator then return end
    if animAnimator ~= animator then
        stopPose()
        local a = Instance.new("Animation")
        a.AnimationId = ANIM_ID
        local track = animator:LoadAnimation(a)
        track.Priority = Enum.AnimationPriority.Action4
        track.Looped = true
        animObj, animTrack, animAnimator = a, track, animator
        animStoppedConn = track.Stopped:Connect(function()
            if track == animTrack then
                holdTrack(track)
            end
        end)
        clean(animStoppedConn)
    end
    if animTrack and not animTrack.IsPlaying then
        holdTrack(animTrack)
    end
end

-- ── shadow model (animation transform mirror) ──────────────
local function dropShadow()
    if shadowPairs then
        table.clear(shadowPairs)
    end
    if shadowTracks then
        for _, t in pairs(shadowTracks) do
            pcall(function() t:Stop(0) t:Destroy() end)
        end
        table.clear(shadowTracks)
    end
    if shadowWorld then
        pcall(function() shadowWorld:Destroy() end)
    end
    shadowWorld, shadowAnimator, shadowPairs, shadowTracks, shadowSeen, shadowTick = nil, nil, nil, nil, nil, 0
end

local function buildShadow(char, hum)
    dropShadow()
    local model = Instance.new("Model")
    local parts = {}
    local function partFor(src)
        local p = parts[src.Name]
        if p then return p end
        p = Instance.new("Part")
        p.Name = src.Name
        p.Size = src.Size
        p.CFrame = src.CFrame
        p.Transparency = 1
        p.CanCollide = false
        p.CanQuery = false
        p.CanTouch = false
        p.Massless = true
        p.Anchored = (src.Name == "HumanoidRootPart")
        p.Parent = model
        parts[src.Name] = p
        return p
    end
    local function attFor(srcAtt)
        local parentPart = partFor(srcAtt.Parent)
        local existing = parentPart:FindFirstChild(srcAtt.Name)
        if existing and existing:IsA("Attachment") then return existing end
        local a = Instance.new("Attachment")
        a.Name = srcAtt.Name
        a.CFrame = srcAtt.CFrame
        a.Parent = parentPart
        return a
    end

    shadowPairs = {}
    for _, y in ipairs(char:GetDescendants()) do
        local z
        if y:IsA("AnimationConstraint") and y.IsKinematic and y.Attachment0 and y.Attachment1
            and y.Attachment1.Parent and y.Attachment1.Parent.Parent == char then
            z = Instance.new("AnimationConstraint")
            z.Attachment0 = attFor(y.Attachment0)
            z.Attachment1 = attFor(y.Attachment1)
            z.IsKinematic = true
            z.Parent = z.Attachment1.Parent
        elseif y:IsA("Motor6D") and y.Part0 and y.Part1 and y.Part1.Parent == char then
            z = Instance.new("Motor6D")
            z.Part0 = partFor(y.Part0)
            z.Part1 = partFor(y.Part1)
            z.C0, z.C1 = y.C0, y.C1
            z.Parent = z.Part1
        end
        if z then
            z.Name = y.Name
            shadowPairs[#shadowPairs + 1] = { y, z }
        end
    end

    local ac = Instance.new("AnimationController")
    ac.Parent = model
    local an = Instance.new("Animator")
    an.Parent = ac
    model.PrimaryPart = parts.HumanoidRootPart

    local wm = Instance.new("WorldModel")
    model.Parent = wm
    local parent = (type(gethui) == "function" and gethui()) or game:GetService("CoreGui")
    pcall(function() wm.Parent = parent end)
    if not wm.Parent then
        wm.Parent = LP:FindFirstChild("PlayerGui") or game:GetService("CoreGui")
    end

    shadowWorld = wm
    shadowAnimator = an
    shadowTracks = {}
    shadowSeen = {}
    shadowTick = 0
    clean(function() dropShadow() end)
end

local function syncShadow()
    if not shadowAnimator or not animAnimator then return end
    local realAnim = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    realAnim = realAnim and realAnim:FindFirstChildOfClass("Animator")
    if not realAnim then return end

    shadowTick += 1
    for _, track in ipairs(realAnim:GetPlayingAnimationTracks()) do
        local a = track.Animation
        if track == animTrack or not a or a.AnimationId == "" then
            continue
        end
        local st = shadowTracks[track]
        if not st then
            local na = Instance.new("Animation")
            na.AnimationId = a.AnimationId
            local loaded = shadowAnimator:LoadAnimation(na)
            na:Destroy()
            loaded.Priority = track.Priority
            loaded.Looped = track.Looped
            loaded:Play(0, track.WeightCurrent, track.Speed)
            shadowTracks[track] = loaded
            st = loaded
        end
        shadowSeen[track] = shadowTick
        st:AdjustWeight(track.WeightCurrent, 0)
        st:AdjustSpeed(track.Speed)
        st.TimePosition = track.TimePosition
    end
    for track, st in pairs(shadowTracks) do
        if shadowSeen[track] ~= shadowTick then
            pcall(function() st:Stop(0) st:Destroy() end)
            shadowTracks[track] = nil
            shadowSeen[track] = nil
        end
    end
end

local function copyShadow()
    if not shadowPairs then return end
    for _, pair in ipairs(shadowPairs) do
        pair[1].Transform = pair[2].Transform
    end
end

local function recover(real, fake)
    if not real or not fake then return end
    fake.CFrame = fake.CFrame.Rotation + real.Position + Vector3.new(0, cfg.depth * 0.5, 0)
    fake.AssemblyLinearVelocity = Vector3.zero
    real.AssemblyLinearVelocity = Vector3.zero
end

local function hideRoot()
    local real, fake = realRoot, fakeRoot
    if not real or not fake or not fake.Parent then return end
    local ang = computeAngle()
    real.CFrame = (fake.CFrame - Vector3.new(0, cfg.depth * 0.5, 0)) * CFrame.Angles(math.rad(ang), 0, 0)
    real.AssemblyLinearVelocity = fake.AssemblyLinearVelocity
    real.CanCollide = false
end

function stopInvis()
    invisActive = false
    if preSimConn then pcall(function() preSimConn:Disconnect() end) preSimConn = nil end
    if heartConn then pcall(function() heartConn:Disconnect() end) heartConn = nil end
    if inBegan then pcall(function() inBegan:Disconnect() end) inBegan = nil end
    if inEnded then pcall(function() inEnded:Disconnect() end) inEnded = nil end
    spaceHeld = false
    lastSafePos = nil
    recoverCooldown = 0
    stopPose()
    dropShadow()
    clearOwned()
    revertClone()
    setStatus(false)
    _G.WaterHubInvisActive = false
    if refreshMain then refreshMain() end
end

function startInvis()
    if invisActive then return end
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not char or not hum or not hrp or hum.Health <= 0 then
        setStatus(false, "no character")
        return
    end

    if cfg.delay and cfg.delay > 0 then
        task.wait(cfg.delay)
    end

    -- still valid after delay?
    char = LP.Character
    hum = char and char:FindFirstChildOfClass("Humanoid")
    if not char or not hum or hum.Health <= 0 then
        setStatus(false, "no character")
        return
    end

    clearOwned()
    antiDie(hum)
    removeDoubleRig(char)
    measureHeight(char)

    if not doClone(char, hum) then
        clearOwned()
        revertClone()
        setStatus(false, "clone failed")
        return
    end

    hideRoot()
    playPose(hum)
    pcall(buildShadow, char, hum)

    spaceHeld = false
    inBegan = UIS.InputBegan:Connect(function(i, g)
        if not g and i.KeyCode == Enum.KeyCode.Space then
            spaceHeld = true
        end
    end)
    inEnded = UIS.InputEnded:Connect(function(i)
        if i.KeyCode == Enum.KeyCode.Space then
            spaceHeld = false
        end
    end)
    clean(inBegan)
    clean(inEnded)

    -- jump while invis (Heartbeat)
    heartConn = RS.Heartbeat:Connect(function()
        if not invisActive or not spaceHeld then return end
        local c = LP.Character
        local h = c and c:FindFirstChildOfClass("Humanoid")
        local f = fakeRoot
        if h and f and h.Health > 0 then
            local v = f.AssemblyLinearVelocity
            local jp = math.max(tonumber(h.JumpPower) or 0, 70)
            f.AssemblyLinearVelocity = Vector3.new(v.X, jp, v.Z)
        end
    end)
    clean(heartConn)

    -- main invis loop on PreSimulation (same timing as donor)
    local skip = 5
    local lastT = os.clock()
    lastSafePos = nil
    preSimConn = RS.PreSimulation:Connect(function()
        if not invisActive then return end
        local c = LP.Character
        local h = c and c:FindFirstChildOfClass("Humanoid")
        local real = realRoot
        local fake = c and c.PrimaryPart
        if not h or h.Health <= 0 or not real or not real.Parent or not fake then
            return
        end

        local now = os.clock()
        local dt = now - lastT
        lastT = now

        if skip > 0 then
            skip -= 1
            lastSafePos = nil
        elseif cfg.recoverLag and lastSafePos then
            local maxDist = 3 + real.AssemblyLinearVelocity.Magnitude * dt + 98.1 * dt * dt
            if (real.Position - lastSafePos).Magnitude > maxDist then
                recover(real, fake)
                skip = 5
            end
        end

        if fakeRoot then
            fakeRoot.CanCollide = false
        end

        local ang = computeAngle()
        real.CFrame = (fake.CFrame - Vector3.new(0, cfg.depth * 0.5, 0)) * CFrame.Angles(math.rad(ang), 0, 0)
        real.AssemblyLinearVelocity = fake.AssemblyLinearVelocity
        real.CanCollide = false
        lastSafePos = real.Position

        -- keep pose frozen
        if animTrack and animTrack.IsPlaying then
            if math.abs(animTrack.TimePosition - HOLD_T) > 0.05 then
                animTrack.TimePosition = HOLD_T
            end
            animTrack:AdjustSpeed(0)
        end

        -- shadow sync
        pcall(syncShadow)
        pcall(copyShadow)
    end)
    clean(preSimConn)

    invisActive = true
    wantInvis = true
    _G.WaterHubInvisActive = true
    setStatus(true)
    if refreshMain then refreshMain() end
end

-- public api
_G.WaterHubInvisToggle = function()
    if invisActive then stopInvis() else startInvis() end
end
_G.WaterHubInvisIsEnabled = function()
    return invisActive
end
_G.WaterHubInvisStart = startInvis
_G.WaterHubInvisStop = stopInvis

-- auto on steal
task.spawn(function()
    local last = false
    while true do
        task.wait(0.12)
        if not cfg.autoOnSteal then
            last = false
        else
            local ste = LP:GetAttribute("Stealing")
            local on = ste ~= nil and ste ~= false
            if on and not last and not invisActive then
                startInvis()
            end
            last = on
        end
    end
end)

-- safety on respawn
LP.CharacterAdded:Connect(function()
    if invisActive then
        stopInvis()
    end
end)



-- ── auto stand-up cycle (so u dont drop) ───────────────────
-- when Manual stand up is OFF: every ~0.8s turn invis off,
-- wait until character is stably standing, then turn back on
-- if still stealing / still wanted. this is what stops the drop.
do
    local nextRestart = nil
    local busy = false
    local revision = 0

    local function isStanding(char, hum)
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root or not hum then return false end
        local state = hum:GetState()
        local upright = state == Enum.HumanoidStateType.Running
            or state == Enum.HumanoidStateType.RunningNoPhysics
            or state == Enum.HumanoidStateType.Landed
            or state == Enum.HumanoidStateType.Running
        local ragdollEnd = tonumber(LP:GetAttribute("RagdollEndTime")) or 0
        return (not root.Anchored)
            and (not hum.PlatformStand)
            and (not hum.Sit)
            and upright
            and hum.FloorMaterial ~= Enum.Material.Air
            and root.CFrame.UpVector.Y > 0.9
            and math.abs(root.AssemblyLinearVelocity.Y) < 3
            and ragdollEnd <= workspace:GetServerTimeNow()
    end

    local function waitUntilStanding(char, hum, rev, carrying)
        local stableSince = nil
        while LP.Character == char and hum.Health > 0 and revision == rev do
            if carrying and LP:GetAttribute("Stealing") ~= true then
                return false
            end
            if isStanding(char, hum) then
                stableSince = stableSince or os.clock()
                if os.clock() - stableSince >= 0.2 then
                    return true
                end
            else
                stableSince = nil
            end
            RS.Heartbeat:Wait()
        end
        return false
    end

    RS.Heartbeat:Connect(function()
        if cfg.manualStandUp then
            nextRestart = nil
            return
        end
        if busy or not (invisActive or wantInvis) then
            nextRestart = nil
            return
        end

        local now = os.clock()
        if not nextRestart then
            nextRestart = now + 0.8
            return
        end
        if now < nextRestart then return end

        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 or hum.PlatformStand then return end
        local ragdollEnd = tonumber(LP:GetAttribute("RagdollEndTime")) or 0
        if ragdollEnd > workspace:GetServerTimeNow() then return end

        busy = true
        nextRestart = now + 0.8
        revision += 1
        local rev = revision
        local carrying = LP:GetAttribute("Stealing") == true

        task.spawn(function()
            local ok, err = pcall(function()
                -- turn OFF
                stopInvis()
                setStatus(false, "standing")

                -- wait until standing stable
                local stood = waitUntilStanding(char, hum, rev, carrying)
                if not stood or revision ~= rev then
                    return
                end

                -- turn back ON if user still wants invis (or still stealing with auto)
                local stillSteal = LP:GetAttribute("Stealing") == true
                local should = wantInvis or (cfg.autoOnSteal and stillSteal)
                if should and not invisActive and revision == rev then
                    startInvis()
                end
            end)
            if not ok then
                -- stay quiet
            end
            busy = false
        end)
    end)

    -- also: when Stealing turns true -> auto on; when false -> auto off
    LP:GetAttributeChangedSignal("Stealing"):Connect(function()
        local ste = LP:GetAttribute("Stealing")
        local on = ste ~= nil and ste ~= false
        if on then
            if cfg.autoOnSteal and not invisActive then
                task.defer(function()
                    task.wait(math.clamp(tonumber(cfg.delay) or 0.1, 0, 0.5))
                    if LP:GetAttribute("Stealing") and not invisActive then
                        startInvis()
                    end
                end)
            end
        else
            -- stopped stealing -> stand up / turn off unless user latched it
            if invisActive and not wantInvis then
                stopInvis()
            end
        end
    end)
end


setStatus(false)