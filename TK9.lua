-- language: Lua, target: Roblox executor (Delta), file: tk9_dns.lua
-- L9=900KB · L10=1.1MB · kids[809] · Custom keybind (PC + Gamepad)
-- Name: TK9 DNS | Original compact GUI + transparent TK9 logo

local Players     = game:GetService("Players")
local UIS         = game:GetService("UserInputService")
local RunService  = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local RS          = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local CoreGui     = game:GetService("CoreGui")
local LP          = Players.LocalPlayer

local CFG = "tk9_dns.json"
local S = {
    lvl = 5, dly = 0.01, bst = 3, buf = true, useBuffer = true,
    lock = false, open = true, run = false,
    theme = "yellow", scale = 0.75, mini = 1.0,
    ev = nil, name = "?", bsize = 0, tsize = 0,
    fails = 0, th = nil, kill = false,
    kb = Enum.KeyCode.M, px = nil, py = nil,
    _saved = false, bg = 4,
    cframe = false, cfStuds = 9, cfDelay = 0.1, cfMethod = 1,
}

-- BUFFER is fixed; the MODE selector is removed.
S.useBuffer = true

local LUT = {
    [1]=5000,[2]=15000,[3]=30000,[4]=60000,[5]=120000,
    [6]=250000,[7]=400000,[8]=800000,[9]=900000,[10]=1100000,
}
local CAP = 1100000
local CHILD_INDEX = 808
local applyCFrame, stopCFrame

local function sv()
    if not writefile then return end
    pcall(function()
        writefile(CFG, HttpService:JSONEncode({
            lvl=S.lvl, dly=S.dly, bst=S.bst, buf=S.useBuffer, theme=S.theme, scale=S.scale, mini=S.mini,
            lock=S.lock, open=S.open, px=S.px, py=S.py, kb=S.kb.Name, bg=S.bg,
            cframe=S.cframe, cfStuds=S.cfStuds, cfDelay=S.cfDelay, cfMethod=S.cfMethod,
        }))
    end)
end

if isfile and isfile(CFG) then
    local ok, d = pcall(function() return HttpService:JSONDecode(readfile(CFG)) end)
    if ok and type(d) == "table" then
        if tonumber(d.lvl) then S.lvl = math.clamp(math.floor(d.lvl),1,10) end
        if tonumber(d.dly) then S.dly = math.clamp(d.dly,0.005,1) end
        if tonumber(d.bst) then S.bst = math.clamp(math.floor(d.bst),1,8) end
        S.useBuffer = true
        if type(d.lock) == "boolean" then S.lock = d.lock end
        if type(d.open) == "boolean" then S.open = d.open end
        if type(d.theme) == "string" then S.theme = d.theme end
        if tonumber(d.scale) then S.scale = math.clamp(tonumber(d.scale), 0.5, 2) end
        if tonumber(d.mini) then S.mini = math.clamp(tonumber(d.mini), 0.5, 2) end
        if tonumber(d.px) then S.px = tonumber(d.px) end
        if tonumber(d.py) then S.py = tonumber(d.py) end
        -- Restore any of the eight saved background swatches.
        if tonumber(d.bg) then S.bg = math.clamp(math.floor(d.bg), 1, 8) end
        if type(d.cframe) == "boolean" then S.cframe = d.cframe end
        if tonumber(d.cfStuds) then S.cfStuds = math.max(1, math.floor(d.cfStuds)) end
        if tonumber(d.cfDelay) then S.cfDelay = math.max(0, tonumber(d.cfDelay)) end
        if tonumber(d.cfMethod) then S.cfMethod = (math.floor(d.cfMethod) == 2) and 2 or 1 end
        if type(d.kb) == "string" then
            local ok2, e = pcall(function() return Enum.KeyCode[d.kb] end)
            if ok2 and e then S.kb = e end
        end
    end
end

local function grab()
    local p = RS:FindFirstChild("Packages")
    local n = p and p:FindFirstChild("Net")
    if not n then return nil end
    local k = n:GetChildren()
    if k[CHILD_INDEX] and k[CHILD_INDEX]:IsA("RemoteEvent") then
        S.ev = k[CHILD_INDEX]; S.name = k[CHILD_INDEX].Name; return S.ev
    end
    for _, c in ipairs(k) do
        if c:IsA("RemoteEvent") and not c.Name:match("^RE/[0-9a-f%-]+$") then
            S.ev = c; S.name = c.Name; return c
        end
    end
    if #k >= 6 and k[6]:IsA("RemoteEvent") then S.ev = k[6]; S.name = k[6].Name; return S.ev end
    for _, c in ipairs(k) do if c:IsA("RemoteEvent") then S.ev = c; S.name = c.Name; return c end end
    return nil
end

local function sz() return math.clamp(LUT[S.lvl] or 120000, 100, CAP) end

local function build()
    local n = sz()
    if S.useBuffer then
        if S.bsize == n and S.ev then return end
        S.bsize = n; S.tsize = 0
        local ok, b = pcall(function() return buffer.create(n) end)
        if ok and b then S.buf = b else S.buf = string.rep("\0", n) end
    else
        if S.tsize == n then return end
        S.tsize = n; S.bsize = 0
        S.buf = table.create(n, function() end)
    end
end

local function fire()
    if not S.ev or not S.ev.Parent then grab() end
    if not S.ev then return end
    for _ = 1, S.bst do
        local ok = pcall(function() S.ev:FireServer(S.buf) end)
        if not ok then
            S.fails += 1
            if S.fails >= 10 then S.kill = true; return end
        else
            S.fails = 0
        end
    end
end

local function go()
    if S.run then return end
    if not grab() then return end
    S.run = true; S.fails = 0; S.kill = false
    applyCFrame()
    build()
    print(string.format("[TK9] ON L%d %dB d%.3f b%d %s -> %s",
        S.lvl, sz(), S.dly, S.bst, S.useBuffer and "buffer" or "table", S.name))
    S.th = task.spawn(function()
        while S.run do
            if S.kill then S.run = false; break end
            build(); fire()
            task.wait(S.dly)
        end
    end)
end

local function halt()
    if not S.run then return end
    S.run = false
    stopCFrame()
    if S.th then local t = S.th; S.th = nil; pcall(task.cancel, t) end
end

local function saveOnce()
    if S._saved then return end
    S._saved = true; halt(); stopCFrame(); sv()
end
LP.OnTeleport:Connect(saveOnce)
Players.PlayerRemoving:Connect(function(p) if p == LP then saveOnce() end end)

-- CFrame movement options from DesirePacket / AKUMA.
local cframeConn, cframeThread, lastCFrameTime = nil, nil, 0
local function startCFrameV1()
    cframeThread = task.spawn(function()
        while S.cframe do
            local char = LP.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hrp and hum and hum.Health > 0 and hum.MoveDirection.Magnitude > 0.05 then
                hrp.CFrame = hrp.CFrame + (hum.MoveDirection.Unit * 6)
            end
            task.wait(0.1)
        end
        cframeThread = nil
    end)
end
local function startCFrameV2()
    cframeConn = RunService.RenderStepped:Connect(function()
        if not S.cframe then return end
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not hum or not hrp or hum.Health <= 0 then return end
        local move = hum.MoveDirection
        if move.Magnitude > 0 then
            local now = os.clock()
            if now - lastCFrameTime >= S.cfDelay then
                lastCFrameTime = now
                hrp.CFrame = hrp.CFrame + (move * S.cfStuds)
            end
        end
    end)
end
stopCFrame = function()
    if cframeConn then cframeConn:Disconnect(); cframeConn = nil end
    if cframeThread then pcall(task.cancel, cframeThread); cframeThread = nil end
end
applyCFrame = function()
    stopCFrame()
    if not S.cframe then return end
    if S.cfMethod == 2 then startCFrameV2() else startCFrameV1() end
end

-- ============================================================
-- TK9 DNS interface — original compact DNS layout
-- The old baked background is intentionally omitted. The uploaded
-- wordmark is embedded as a transparent grayscale PNG and tinted.
-- ============================================================
local GUI_NAME = "TK9 DNS"
-- Ocho fondos sólidos inspirados en la paleta oscura y los acentos de Vyzeep.
local BG_COLORS = {
    Color3.fromHSV(330 / 360, 0.72, 0.22),
    Color3.fromHSV(0,        0.72, 0.22),
    Color3.fromHSV(30 / 360, 0.72, 0.22),
    Color3.fromHSV(50 / 360, 0.72, 0.22),
    Color3.fromHSV(140 / 360,0.72, 0.22),
    Color3.fromHSV(190 / 360,0.72, 0.22),
    Color3.fromHSV(225 / 360,0.72, 0.22),
    Color3.fromHSV(275 / 360,0.72, 0.22),
}
local BG_TITLE_COLORS = {
    Color3.fromHSV(330 / 360, 0.65, 1),
    Color3.fromHSV(0,        0.65, 1),
    Color3.fromHSV(30 / 360, 0.65, 1),
    Color3.fromHSV(50 / 360, 0.65, 1),
    Color3.fromHSV(140 / 360,0.65, 1),
    Color3.fromHSV(190 / 360,0.65, 1),
    Color3.fromHSV(225 / 360,0.65, 1),
    Color3.fromHSV(275 / 360,0.65, 1),
}
S.bg = math.clamp(math.floor(tonumber(S.bg) or 1), 1, #BG_COLORS)
local HEADER_IMAGE = "rbxassetid://126831601003103"

local function wipe(container)
    if not container then return end
    for _, c in ipairs(container:GetChildren()) do
        if c:IsA("ScreenGui") and (
            c.Name == GUI_NAME or
            c.Name == "BLACK DNS ON TOP" or
            c.Name == "BLIND_DNS_OP" or
            c.Name == "BLIND DNS OP"
        ) then
            pcall(function() c:Destroy() end)
        end
    end
end
pcall(function() wipe(CoreGui) end)
pcall(function() wipe(LP:FindFirstChild("PlayerGui")) end)

-- Vyzeep-inspired dark-purple base palette; the selected swatch shifts
-- the complete interface palette while preserving readable text.
local L = {
    bg          = Color3.fromRGB(11, 9, 14),
    panel       = Color3.fromRGB(18, 14, 27),
    ctrl        = Color3.fromRGB(30, 18, 48),
    accent      = Color3.fromRGB(255, 195, 15),
    accentLight = Color3.fromRGB(255, 225, 120),
    accentDeep  = Color3.fromRGB(210, 150, 0),
    stroke      = Color3.fromRGB(70, 50, 115),
    lockStroke  = Color3.fromRGB(130, 70, 210),
    text        = Color3.fromRGB(240, 240, 240),
    muted       = Color3.fromRGB(145, 140, 155),
    value       = Color3.fromRGB(255, 220, 95),
    active      = Color3.fromRGB(155, 80, 240),
    activeDeep  = Color3.fromRGB(110, 45, 190),
    bad         = Color3.fromRGB(235, 70, 70),
    badDeep     = Color3.fromRGB(176, 46, 46),
    white       = Color3.new(1, 1, 1),
    black       = Color3.new(0, 0, 0),
}
local BASE_HUE = 50 / 360
local THEMES = {
    { name = "pink",   hue = 330 / 360 },
    { name = "red",    hue = 0 },
    { name = "orange", hue = 30 / 360 },
    { name = "yellow", hue = 50 / 360 },
    { name = "green",  hue = 140 / 360 },
    { name = "cyan",   hue = 190 / 360 },
    { name = "blue",   hue = 225 / 360 },
    { name = "purple", hue = 275 / 360 },
}
local THEMES_BY_NAME = {}
for _, th in ipairs(THEMES) do THEMES_BY_NAME[th.name] = th end
local basePalette = {}
for k, v in pairs(L) do basePalette[k] = v end
local SHIFT_EXCLUDE = {
    text = true, muted = true, active = true, activeDeep = true,
    bad = true, badDeep = true, white = true, black = true,
}
local themeKey = "yellow"
local logoImages, logoLabels = {}, {}
local colorRow
local applyTheme, paintColorRow, paintLock, paintAct, applyBgColor
local paintCFrame, paintMiniCFrame

local function make(class, props)
    local o = Instance.new(class)
    if o:IsA("GuiObject") then o.BorderSizePixel = 0 end
    if o:IsA("TextButton") then o.AutoButtonColor = false end
    local parent
    for k, v in pairs(props) do
        if k == "Parent" then parent = v else o[k] = v end
    end
    if parent then o.Parent = parent end
    return o
end
local function corner(parent, radius)
    return make("UICorner", { CornerRadius = UDim.new(0, radius or 6), Parent = parent })
end
local function stroke(parent, color, transparency, thickness)
    return make("UIStroke", {
        Color = color, Transparency = 0,
        Thickness = thickness or 1, Parent = parent,
    })
end
local function pulseGlow(glow)
    glow.Transparency = 0.72
    local tween = TweenService:Create(
        glow,
        TweenInfo.new(1.35, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
        { Transparency = 0.42 }
    )
    tween:Play()
    return tween
end

-- Uploaded TK9 wordmark, converted to a transparent grayscale image.
-- ImageColor3 tints the grayscale shading, so the whole logo follows the theme.
local TK9_LOGO_FILE = "tk9_dns_logo_old_gui_transparent.png"
local TK9_LOGO_B64 = [[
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
]]
local function tk9DecodeB64(data)
    local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local out, buffer, bits = {}, 0, 0
    for i = 1, #data do
        local n = alphabet:find(data:sub(i, i), 1, true)
        if n then
            buffer = buffer * 64 + n - 1
            bits += 6
            if bits >= 8 then
                bits -= 8
                local divisor = 2 ^ bits
                out[#out + 1] = string.char(math.floor(buffer / divisor))
                buffer %= divisor
            end
        end
    end
    return table.concat(out)
end
local TK9_LOGO_ASSET = ""
do
    local loaderFn = getcustomasset or getsynasset
    if loaderFn then
        local ok, res = pcall(function()
            -- Refresh the embedded asset so an older cached file cannot win.
            if writefile then
                pcall(function()
                    writefile(TK9_LOGO_FILE, tk9DecodeB64(TK9_LOGO_B64))
                end)
            end
            if isfile and not isfile(TK9_LOGO_FILE) then return "" end
            return loaderFn(TK9_LOGO_FILE)
        end)
        if ok and type(res) == "string" and res ~= "" then TK9_LOGO_ASSET = res end
    end
end

local sg = Instance.new("ScreenGui")
sg.Name = GUI_NAME
sg.ResetOnSpawn = false
sg.IgnoreGuiInset = true
sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
sg.DisplayOrder = 9999
-- Try the executor GUI first, then CoreGui, then PlayerGui.
-- Do not yield inside pcall: some executors do not support that.
local okHost, host = pcall(function()
    if gethui then return gethui() end
    return nil
end)
if okHost and host then
    pcall(function() sg.Parent = host end)
end
if not sg.Parent then
    pcall(function() sg.Parent = CoreGui end)
end
if not sg.Parent then
    local playerGui = LP:FindFirstChild("PlayerGui")
    if not playerGui then playerGui = LP:WaitForChild("PlayerGui") end
    sg.Parent = playerGui
end

local W = 220
local W_MIN = 180 -- Narrower compact panel while minimized.
local HEADER_H = 38
local H_OPEN = 430
local H_CLOSED = 116
local initialW = S.open and W or W_MIN
local initialH = S.open and H_OPEN or H_CLOSED

local frame = make("Frame", {
    Name = "Card",
    Size = UDim2.fromOffset(initialW, initialH),
    Position = UDim2.new(0.5, -initialW / 2, 0.5, -initialH / 2),
    BackgroundColor3 = BG_COLORS[S.bg],
    BackgroundTransparency = 0,
    BorderSizePixel = 0,
    Active = true,
    ClipsDescendants = true,
    Parent = sg,
})
corner(frame, 8)
local frameGlow = stroke(frame, BG_TITLE_COLORS[S.bg], 0, 6)
local frameStroke = stroke(frame, BG_TITLE_COLORS[S.bg], 0, 1.6)
frameStroke.Transparency = 0.05
pulseGlow(frameGlow)
local uiScale = make("UIScale", { Scale = 1, Parent = frame })

-- Header: the transparent wordmark replaces the old title/background art.
local hdr = make("Frame", {
    Name = "Header",
    Size = UDim2.new(1, 0, 0, HEADER_H),
    BackgroundTransparency = 1,
    Active = true,
    ZIndex = 2,
    Parent = frame,
})
local logoPlate = make("Frame", {
    Name = "LogoPlate",
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 4),
    Size = UDim2.fromOffset(150, 30),
    BackgroundColor3 = L.black,
    BackgroundTransparency = 1,
    ZIndex = 2,
    Parent = hdr,
})
corner(logoPlate, 15)
local hdrLine = make("Frame", {
    Size = UDim2.new(1, -18, 0, 1),
    Position = UDim2.new(0, 9, 0, HEADER_H - 1),
    BackgroundColor3 = L.accent,
    BackgroundTransparency = 0,
    BorderSizePixel = 0,
    ZIndex = 2,
    Parent = hdr,
})
local tt = make("TextLabel", {
    Name = "LogoFallback",
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 11, 0, 10),
    Size = UDim2.new(0, 140, 0, 18),
    Font = Enum.Font.SourceSans,
    Text = "",
    TextColor3 = L.accent,
    TextSize = 13,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 3,
    Parent = hdr,
})
logoLabels[#logoLabels + 1] = tt
do
    logoImages[#logoImages + 1] = make("ImageLabel", {
        Name = "Logo",
        Position = UDim2.new(0.5, -71, 0, 3),
        Size = UDim2.new(0, 142, 0, 27),
        BackgroundTransparency = 1,
        Image = HEADER_IMAGE,
        ImageColor3 = L.accent,
        ScaleType = Enum.ScaleType.Fit,
        ZIndex = 3,
        Parent = hdr,
    })
end

-- Fade the background and title/logo smoothly to their matching palette colors.
local bgTweenInfo = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local currentBgTweens = {}
local function tweenColor(object, property, color)
    local ok, tween = pcall(function()
        return TweenService:Create(object, bgTweenInfo, { [property] = color })
    end)
    if ok and tween then
        currentBgTweens[#currentBgTweens + 1] = tween
        pcall(function() tween:Play() end)
    end
end
applyBgColor = function()
    local idx = math.clamp(math.floor(tonumber(S.bg) or 1), 1, #BG_COLORS)
    S.bg = idx
    for _, tween in ipairs(currentBgTweens) do
        pcall(function() tween:Cancel() end)
    end
    currentBgTweens = {}
    tweenColor(frame, "BackgroundColor3", BG_COLORS[idx])
    local titleColor = BG_TITLE_COLORS[idx]
    frameGlow.Color = titleColor
    frameStroke.Color = titleColor
    for _, img in ipairs(logoImages) do
        tweenColor(img, "ImageColor3", titleColor)
    end
    for _, lbl in ipairs(logoLabels) do
        tweenColor(lbl, "TextColor3", titleColor)
    end
    -- Keep active DNS/CFrame indicators synchronized with the selected panel color.
    if paintAct then paintAct() end
    if paintCFrame then paintCFrame() end
    if paintMiniCFrame then paintMiniCFrame() end
end
applyBgColor()

-- A compact scale control keeps the original panel size while retaining
-- the scaling option from the previous version.
local scaleBtn = make("TextButton", {
    Name = "ScaleButton",
    Position = UDim2.new(0, 156, 0, 9),
    Size = UDim2.fromOffset(20, 20),
    Visible = S.open,
    BackgroundColor3 = L.ctrl,
    BorderSizePixel = 0,
    Text = "100%",
    TextColor3 = L.accent,
    TextSize = 8,
    Font = Enum.Font.SourceSans,
    ZIndex = 4,
    Parent = hdr,
})
corner(scaleBtn, 8)
stroke(scaleBtn, L.white, 0, 1)

local lock = make("TextButton", {
    Name = "LockButton",
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -43, 0.5, 0),
    Size = UDim2.fromOffset(28, 28),
    BackgroundColor3 = L.black,
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Text = S.lock and "🔒" or "🔓",
    TextColor3 = L.white,
    TextSize = 15,
    Font = Enum.Font.SourceSans,
    ZIndex = 4,
    Parent = hdr,
})
corner(lock, 14)
local lockStroke = stroke(lock, L.white, 0, 1.2)

local exp = make("TextButton", {
    Name = "MinimizeButton",
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -17, 0.5, 0),
    Size = UDim2.fromOffset(28, 28),
    BackgroundColor3 = L.black,
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Text = S.open and "−" or "+",
    TextColor3 = L.accent,
    TextSize = 17,
    Font = Enum.Font.SourceSans,
    ZIndex = 4,
    Parent = hdr,
})
corner(exp, 14)
local expStroke = stroke(exp, L.white, 0, 1.2)
expStroke.Transparency = 1

-- The minimized header uses the existing lock and a single expand (+) button.
local minusBtn = make("TextButton", {
    Name = "MinusButton",
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -43, 0.5, 0),
    Size = UDim2.fromOffset(22, 22),
    BackgroundColor3 = L.ctrl,
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Text = "+",
    TextColor3 = L.white,
    TextSize = 17,
    Font = Enum.Font.SourceSans,
    Visible = false,
    ZIndex = 4,
    Parent = hdr,
})
corner(minusBtn, 9)
local minusStroke = stroke(minusBtn, L.white, 0, 1.2)
minusStroke.Transparency = 1

local body = make("Frame", {
    Name = "Body",
    Size = UDim2.new(1, 0, 0, 380),
    Position = UDim2.new(0, 0, 0, HEADER_H + 6),
    BackgroundTransparency = 1,
    Visible = S.open,
    ZIndex = 2,
    Parent = frame,
})

local function makeField(y, tag, val)
    local c = make("Frame", {
        Position = UDim2.new(0, 10, 0, y),
        Size = UDim2.new(1, -20, 0, 44),
        BackgroundColor3 = L.panel,
        BackgroundTransparency = 0.35,
        BorderSizePixel = 0,
        ZIndex = 2,
        Parent = body,
    })
    corner(c, 6)
    local cs = stroke(c, L.stroke, 0.45, 1)

    make("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 9, 0, 3),
        Size = UDim2.new(1, -18, 0, 11),
        Font = Enum.Font.SourceSans,
        Text = tag,
        TextColor3 = L.muted,
        TextSize = 8,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3,
        Parent = c,
    })

    local mn = make("TextButton", {
        Position = UDim2.new(0, 5, 1, -25),
        Size = UDim2.fromOffset(20, 20),
        BackgroundColor3 = L.ctrl,
        BorderSizePixel = 0,
        Text = "−",
        TextColor3 = L.accent,
        TextSize = 13,
        Font = Enum.Font.SourceSans,
        ZIndex = 3,
        Parent = c,
    })
    corner(mn, 4)

    local pl = make("TextButton", {
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -5, 1, -25),
        Size = UDim2.fromOffset(20, 20),
        BackgroundColor3 = L.ctrl,
        BorderSizePixel = 0,
        Text = "+",
        TextColor3 = L.accent,
        TextSize = 13,
        Font = Enum.Font.SourceSans,
        ZIndex = 3,
        Parent = c,
    })
    corner(pl, 4)

    local bx = make("TextBox", {
        Position = UDim2.new(0, 28, 1, -25),
        Size = UDim2.new(1, -56, 0, 22),
        BackgroundTransparency = 1,
        Text = tostring(val),
        TextColor3 = L.value,
        Font = Enum.Font.SourceSans,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Center,
        ClearTextOnFocus = false,
        ZIndex = 3,
        Parent = c,
    })
    return bx, mn, pl, c, cs
end

local bxL, lMn, lPl = makeField(0, "LEVEL (1–10 · L9=900KB · L10=1.1MB)", S.lvl)
local bxD, dMn, dPl = makeField(52, "DELAY (SEC)", S.dly)
local bxB, bMn, bPl = makeField(104, "BURST (1–8)", S.bst)
bxL.Name = "LevelBox"
bxD.Name = "DelayBox"
bxB.Name = "BurstBox"

local panelScaleRow = make("Frame", {
    Name = "PanelScaleRow",
    Position = UDim2.new(0, 10, 0, 156),
    Size = UDim2.new(1, -20, 0, 30),
    BackgroundColor3 = L.panel,
    BackgroundTransparency = 0.35,
    BorderSizePixel = 0,
    ZIndex = 2,
    Parent = body,
})
corner(panelScaleRow, 6)
stroke(panelScaleRow, L.white, 0, 1)
make("TextLabel", {
    Position = UDim2.new(0, 8, 0, 0),
    Size = UDim2.fromOffset(70, 30),
    BackgroundTransparency = 1,
    Text = "SCALE",
    TextColor3 = L.white,
    Font = Enum.Font.SourceSans,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 3,
    Parent = panelScaleRow,
})
local panelScaleMinus = make("TextButton", {
    Name = "PanelScaleMinus", Position = UDim2.new(1, -116, 0.5, -11),
    Size = UDim2.fromOffset(28, 22), BackgroundColor3 = L.black,
    BorderSizePixel = 0, Text = "-", TextColor3 = L.white,
    Font = Enum.Font.SourceSans, TextSize = 15, ZIndex = 4, Parent = panelScaleRow,
})
local panelScaleValue = make("TextLabel", {
    Name = "PanelScaleValue", Position = UDim2.new(1, -82, 0.5, -11),
    Size = UDim2.fromOffset(46, 22), BackgroundColor3 = L.black,
    BorderSizePixel = 0, Text = "100%", TextColor3 = L.white,
    Font = Enum.Font.SourceSans, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Center,
    ZIndex = 4, Parent = panelScaleRow,
})
local panelScalePlus = make("TextButton", {
    Name = "PanelScalePlus", Position = UDim2.new(1, -34, 0.5, -11),
    Size = UDim2.fromOffset(28, 22), BackgroundColor3 = L.black,
    BorderSizePixel = 0, Text = "+", TextColor3 = L.white,
    Font = Enum.Font.SourceSans, TextSize = 15, ZIndex = 4, Parent = panelScaleRow,
})
corner(panelScaleMinus, 7); corner(panelScaleValue, 7); corner(panelScalePlus, 7)
stroke(panelScaleMinus, L.white, 0, 1)
stroke(panelScaleValue, L.white, 0, 1)
stroke(panelScalePlus, L.white, 0, 1)

local kbRow = make("Frame", {
    Name = "KeybindRowFrame",
    Position = UDim2.new(0, 10, 0, 192),
    Size = UDim2.new(1, -20, 0, 30),
    BackgroundColor3 = L.panel,
    BackgroundTransparency = 0.35,
    BorderSizePixel = 0,
    ZIndex = 2,
    Parent = body,
})
corner(kbRow, 6)
stroke(kbRow, L.stroke, 0.45, 1)
make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 9, 0, 0),
    Size = UDim2.new(0.5, -14, 1, 0),
    Font = Enum.Font.SourceSans,
    Text = "KEYBIND",
    TextColor3 = L.muted,
    TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 3,
    Parent = kbRow,
})
local kbBox = make("TextButton", {
    Name = "KeybindRow",
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -6, 0.5, 0),
    Size = UDim2.fromOffset(110, 22),
    BackgroundColor3 = L.ctrl,
    BorderSizePixel = 0,
    Text = S.kb.Name,
    TextColor3 = L.accent,
    Font = Enum.Font.SourceSans,
    TextSize = 11,
    ZIndex = 3,
    Parent = kbRow,
})
corner(kbBox, 4)

-- Five compact background selectors.
colorRow = make("Frame", {
    Name = "BackgroundRow",
    Position = UDim2.new(0, 10, 0, 228),
    Size = UDim2.new(1, -20, 0, 30),
    BackgroundTransparency = 1,
    ZIndex = 3,
    Parent = body,
})
make("TextLabel", {
    Position = UDim2.new(0, 0, 0, 7),
    Size = UDim2.fromOffset(44, 16),
    BackgroundTransparency = 1,
    Text = "BG",
    TextColor3 = L.white,
    TextSize = 8,
    Font = Enum.Font.SourceSans,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 4,
    Parent = colorRow,
})
local colorSwatches = {}
for idx = 1, #BG_COLORS do
    local sw = make("TextButton", {
        Name = "Background_" .. idx,
        Position = UDim2.new(0, 28 + (idx - 1) * 21, 0, 5),
        Size = UDim2.fromOffset(20, 20),
        BackgroundColor3 = BG_COLORS[idx],
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Text = "",
        TextColor3 = L.white,
        Font = Enum.Font.SourceSans,
        TextSize = 12,
        ZIndex = 4,
        Parent = colorRow,
    })
    corner(sw, 4)
    local ring = stroke(sw, L.white, 0, 1)
    colorSwatches[idx] = { ring = ring, name = idx }
    sw.MouseButton1Click:Connect(function()
        S.bg = idx
        local selectedTheme = THEMES[idx]
        if selectedTheme then applyTheme(selectedTheme.name, true) end
        applyBgColor()
        paintColorRow()
        -- Persist both the selected background index and matching theme immediately.
        sv()
    end)
end
paintColorRow = function()
    for idx, item in ipairs(colorSwatches) do
        item.ring.Transparency = (idx == (tonumber(S.bg) or 1)) and 0 or 0.65
    end
end
paintColorRow()

-- CFrame / DesirePacket options.
local cfRow = make("Frame", {
    Name = "CFrameRow",
    Position = UDim2.new(0, 10, 0, 306),
    Size = UDim2.new(1, -20, 0, 30),
    BackgroundColor3 = L.panel,
    BackgroundTransparency = 0.35,
    BorderSizePixel = 0,
    ZIndex = 2,
    Parent = body,
})
corner(cfRow, 6)
stroke(cfRow, L.white, 0, 1)
make("TextLabel", {
    Position = UDim2.new(0, 8, 0, 0),
    Size = UDim2.fromOffset(78, 30),
    BackgroundTransparency = 1,
    Text = "CFRAME",
    TextColor3 = L.white,
    Font = Enum.Font.SourceSans,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 3,
    Parent = cfRow,
})
local cfBtn = make("TextButton", {
    Name = "CFrameToggle",
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -6, 0.5, 0),
    Size = UDim2.fromOffset(82, 22),
    BackgroundColor3 = L.black,
    BorderSizePixel = 0,
    Text = "OFF",
    TextColor3 = L.white,
    Font = Enum.Font.SourceSans,
    TextSize = 12,
    ZIndex = 3,
    Parent = cfRow,
})
corner(cfBtn, 8)
local cfBtnStroke = stroke(cfBtn, L.white, 0, 1)

local cfOptRow = make("Frame", {
    Name = "CFrameOptionsRow",
    Position = UDim2.new(0, 10, 0, 342),
    Size = UDim2.new(1, -20, 0, 30),
    BackgroundColor3 = L.panel,
    BackgroundTransparency = 0.35,
    BorderSizePixel = 0,
    ZIndex = 2,
    Parent = body,
})
corner(cfOptRow, 6)
stroke(cfOptRow, L.white, 0, 1)
local function cfLabel(text, x, w)
    return make("TextLabel", {
        Position = UDim2.new(0, x, 0, 0), Size = UDim2.fromOffset(w, 30),
        BackgroundTransparency = 1, Text = text, TextColor3 = L.white,
        Font = Enum.Font.SourceSans, TextSize = 8,
        TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 3, Parent = cfOptRow,
    })
end
local function cfBox(name, x, value)
    local box = make("TextBox", {
        Name = name, Position = UDim2.new(0, x, 0.5, -10), Size = UDim2.fromOffset(36, 20),
        BackgroundColor3 = L.black, BackgroundTransparency = 0,
        BorderSizePixel = 0, Text = tostring(value), TextColor3 = L.white,
        Font = Enum.Font.SourceSans, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Center,
        ClearTextOnFocus = false, ZIndex = 4, Parent = cfOptRow,
    })
    corner(box, 5); stroke(box, L.white, 0, 1)
    return box
end
cfLabel("ST", 7, 20)
local cfStudsBox = cfBox("CFrameStuds", 25, S.cfStuds)
cfLabel("DLY", 68, 25)
local cfDelayBox = cfBox("CFrameDelay", 91, S.cfDelay)
local cfV1 = make("TextButton", { Name = "CFV1", Position = UDim2.new(0, 132, 0.5, -10), Size = UDim2.fromOffset(31, 20), BackgroundColor3 = L.black, BorderSizePixel = 0, Text = "V1", TextColor3 = L.white, Font = Enum.Font.SourceSans, TextSize = 10, ZIndex = 4, Parent = cfOptRow })
local cfV2 = make("TextButton", { Name = "CFV2", Position = UDim2.new(0, 168, 0.5, -10), Size = UDim2.fromOffset(31, 20), BackgroundColor3 = L.black, BorderSizePixel = 0, Text = "V2", TextColor3 = L.white, Font = Enum.Font.SourceSans, TextSize = 10, ZIndex = 4, Parent = cfOptRow })
corner(cfV1, 5); corner(cfV2, 5)
local cfV1Stroke = stroke(cfV1, L.white, 0, 1)
local cfV2Stroke = stroke(cfV2, L.white, 0, 1)
paintCFrame = function()
    cfBtn.Text = S.cframe and "ON" or "OFF"
    cfBtn.BackgroundColor3 = S.cframe and L.white or L.black
    cfBtn.TextColor3 = S.cframe and L.black or L.white
    cfV1.BackgroundColor3 = S.cfMethod == 1 and L.white or L.black
    cfV1.TextColor3 = S.cfMethod == 1 and L.black or L.white
    cfV2.BackgroundColor3 = S.cfMethod == 2 and L.white or L.black
    cfV2.TextColor3 = S.cfMethod == 2 and L.black or L.white
end
paintCFrame()


-- TK9-style main toggle: compact MVP Hub-like pill with a clean white outline.
local act = make("TextButton", {
    Name = "ActivateButton",
    Position = UDim2.new(0, 14, 1, -52),
    Size = UDim2.new(1, -28, 0, 42),
    BackgroundColor3 = L.ctrl,
    BorderSizePixel = 0,
    Text = "ACTIVATE",
    TextColor3 = L.white,
    Font = Enum.Font.SourceSans,
    TextSize = 14,
    TextXAlignment = Enum.TextXAlignment.Center,
    TextYAlignment = Enum.TextYAlignment.Center,
    ZIndex = 2,
    Parent = frame,
})
corner(act, 21)
local actStroke = stroke(act, L.white, 0.15, 1.8)
local actGrad = make("UIGradient", {
    Color = ColorSequence.new(L.black, L.black),
    Rotation = 90,
    Enabled = false,
    Parent = act,
})

local miniCf = make("TextButton", {
    Name = "MinimizedCFrameButton",
    Position = UDim2.new(0, 14, 1, -98),
    Size = UDim2.new(1, -28, 0, 38),
    BackgroundColor3 = L.black,
    BorderSizePixel = 0,
    Text = "CFRAME",
    TextColor3 = L.white,
    Font = Enum.Font.SourceSans,
    TextSize = 14,
    TextXAlignment = Enum.TextXAlignment.Center,
    TextYAlignment = Enum.TextYAlignment.Center,
    Visible = not S.open,
    ZIndex = 2,
    Parent = frame,
})
corner(miniCf, 19)
local miniCfGlow = stroke(miniCf, BG_TITLE_COLORS[S.bg], 0, 5)
local miniCfStroke = stroke(miniCf, BG_TITLE_COLORS[S.bg], 0, 1.6)
miniCfStroke.Transparency = 0.05
pulseGlow(miniCfGlow)
paintMiniCFrame = function()
    miniCf.BackgroundColor3 = S.cframe and L.white or L.black
    miniCf.TextColor3 = S.cframe and L.black or L.white
    miniCfGlow.Color = BG_TITLE_COLORS[S.bg]
    miniCfStroke.Color = BG_TITLE_COLORS[S.bg]
end
paintMiniCFrame()

local function setL()
    local v = tonumber(bxL.Text)
    if v then S.lvl = math.clamp(math.floor(v), 1, 10) end
    bxL.Text = tostring(S.lvl)
    S.bsize, S.tsize = 0, 0
    build()
    sv()
end
local function setD()
    local v = tonumber(bxD.Text)
    if v then S.dly = math.clamp(v, 0.005, 1) end
    bxD.Text = tostring(S.dly)
    sv()
end
local function setB()
    local v = tonumber(bxB.Text)
    if v then S.bst = math.clamp(math.floor(v), 1, 8) end
    bxB.Text = tostring(S.bst)
    sv()
end
bxL.FocusLost:Connect(setL)
bxD.FocusLost:Connect(setD)
bxB.FocusLost:Connect(setB)

lMn.MouseButton1Click:Connect(function() bxL.Text = tostring(math.clamp(S.lvl - 1, 1, 10)); setL() end)
lPl.MouseButton1Click:Connect(function() bxL.Text = tostring(math.clamp(S.lvl + 1, 1, 10)); setL() end)
dMn.MouseButton1Click:Connect(function() bxD.Text = tostring(math.clamp(math.floor((S.dly - 0.005) * 1000 + 0.5) / 1000, 0.005, 1)); setD() end)
dPl.MouseButton1Click:Connect(function() bxD.Text = tostring(math.clamp(math.floor((S.dly + 0.005) * 1000 + 0.5) / 1000, 0.005, 1)); setD() end)
bMn.MouseButton1Click:Connect(function() bxB.Text = tostring(math.clamp(S.bst - 1, 1, 8)); setB() end)
bPl.MouseButton1Click:Connect(function() bxB.Text = tostring(math.clamp(S.bst + 1, 1, 8)); setB() end)

paintLock = function()
    if S.lock then
        lock.Text = "🔒"
        lock.BackgroundColor3 = L.black
        lock.TextColor3 = L.white
        lockStroke.Color = L.white
    else
        lock.Text = "🔓"
        lock.BackgroundColor3 = L.ctrl
        lock.TextColor3 = L.text
        lockStroke.Color = L.lockStroke
    end
end
paintLock()
lock.MouseButton1Click:Connect(function() S.lock = not S.lock; paintLock(); sv() end)

paintAct = function()
    if S.kill then
        act.Text = "FAULT"
        act.BackgroundColor3 = L.black
        act.TextColor3 = L.white
        actStroke.Color = L.white
        actGrad.Enabled = false
    elseif S.run then
        act.Text = S.open and "DEACTIVATE" or "ON"
        act.BackgroundColor3 = L.white
        act.TextColor3 = L.black
        actStroke.Color = L.white
        actGrad.Enabled = false
    else
        act.Text = S.open and "ACTIVATE" or "OFF"
        act.BackgroundColor3 = L.black
        act.TextColor3 = L.white
        actStroke.Color = L.white
        actGrad.Enabled = false
        actGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, L.accentLight),
            ColorSequenceKeypoint.new(1, L.accentDeep),
        })
    end
end
paintAct()

local function toggle()
    if S.run then
        halt()
    else
        -- TK9 DNS and CFrame are exclusive: activating DNS disables CFrame.
        S.cframe = false
        stopCFrame()
        go()
    end
    paintCFrame()
    paintMiniCFrame()
    paintAct()
    if not S.open then act.Text = S.run and "ON" or "OFF" end
    sv()
end
cfBtn.MouseButton1Click:Connect(function()
    S.cframe = not S.cframe
    if S.cframe and S.run then halt() end
    paintCFrame(); paintMiniCFrame(); applyCFrame(); paintAct(); sv()
end)
miniCf.MouseButton1Click:Connect(function()
    S.cframe = not S.cframe
    if S.cframe and S.run then halt() end
    paintCFrame(); paintMiniCFrame(); applyCFrame(); paintAct()
    if not S.open then act.Text = S.run and "ON" or "OFF" end
    sv()
end)
cfV1.MouseButton1Click:Connect(function() S.cfMethod = 1; paintCFrame(); applyCFrame(); sv() end)
cfV2.MouseButton1Click:Connect(function() S.cfMethod = 2; paintCFrame(); applyCFrame(); sv() end)
cfStudsBox.FocusLost:Connect(function()
    S.cfStuds = math.max(1, math.floor(tonumber(cfStudsBox.Text) or S.cfStuds))
    cfStudsBox.Text = tostring(S.cfStuds); applyCFrame(); sv()
end)
cfDelayBox.FocusLost:Connect(function()
    S.cfDelay = math.max(0, tonumber(cfDelayBox.Text) or S.cfDelay)
    cfDelayBox.Text = tostring(S.cfDelay); applyCFrame(); sv()
end)

act.MouseButton1Click:Connect(toggle)

local function applyCollapse()
    local oldW, oldH = frame.Size.X.Offset, frame.Size.Y.Offset
    local newW = S.open and W or W_MIN
    local newH = S.open and H_OPEN or H_CLOSED
    local pos = frame.Position
    -- Keep the panel centered while its width changes; do not make it taller.
    local xOffset = pos.X.Offset
    local yOffset = pos.Y.Offset
    if pos.X.Scale == 0.5 then xOffset += (oldW - newW) / 2 end
    if pos.Y.Scale == 0.5 then yOffset += (oldH - newH) / 2 end
    frame.Position = UDim2.new(pos.X.Scale, xOffset, pos.Y.Scale, yOffset)
    frame.Size = UDim2.fromOffset(newW, newH)
    body.Visible = S.open
    scaleBtn.Visible = S.open
    miniCf.Visible = not S.open
    act.Text = S.open and (S.run and "DEACTIVATE" or "ACTIVATE") or (S.run and "ON" or "OFF")
    paintMiniCFrame()
    exp.Text = S.open and "−" or "+"
    minusBtn.Visible = false
    if S.open then
        lock.Position = UDim2.new(1, -43, 0.5, 0)
        lock.Size = UDim2.fromOffset(28, 28)
        exp.Position = UDim2.new(1, -17, 0.5, 0)
        exp.Size = UDim2.fromOffset(28, 28)
        if logoImages[1] then
            logoImages[1].Position = UDim2.new(0.5, -71, 0, 3)
            logoImages[1].Size = UDim2.new(0, 142, 0, 27)
        end
        miniCf.Position = UDim2.new(0, 14, 1, -98)
        miniCf.Size = UDim2.new(1, -28, 0, 38)
        -- DNS activation is above the CFrame row in the expanded panel.
        act.Position = UDim2.new(0, 10, 0, HEADER_H + 6 + 264)
        act.Size = UDim2.new(1, -20, 0, 34)
    else
        -- Reserve the right edge for the lock and one expand button.
        lock.Position = UDim2.new(1, -36, 0.5, 0)
        lock.Size = UDim2.fromOffset(24, 24)
        exp.Position = UDim2.new(1, -8, 0.5, 0)
        exp.Size = UDim2.fromOffset(24, 24)
        if logoImages[1] then
            logoImages[1].Position = UDim2.new(0, 8, 0, 5)
            logoImages[1].Size = UDim2.new(0, 108, 0, 26)
        end
        -- Keep DNS above CFrame in the minimized layout as well.
        act.Position = UDim2.new(0, 10, 0, HEADER_H + 3)
        act.Size = UDim2.new(1, -20, 0, 32)
        miniCf.Position = UDim2.new(0, 10, 0, HEADER_H + 39)
        miniCf.Size = UDim2.new(1, -20, 0, 28)
    end
end
applyCollapse()
exp.MouseButton1Click:Connect(function()
    S.open = not S.open
    applyCollapse()
    if S.open then paintAct() end
    sv()
end)
-- The duplicate minimized '+' control is intentionally disabled; only lock + expand remain.

local guiScale = math.clamp(tonumber(S.scale) or 1, 0.5, 2)
local function paintScale()
    uiScale.Scale = guiScale
    local percent = string.format("%d%%", math.floor(guiScale * 100 + 0.5))
    scaleBtn.Text = percent
    panelScaleValue.Text = percent
end
local function setScale(value, skipSave)
    guiScale = math.clamp(math.floor((tonumber(value) or guiScale) * 100 + 0.5) / 100, 0.5, 2)
    S.scale = guiScale
    paintScale()
    if not skipSave then sv() end
end
scaleBtn.MouseButton1Click:Connect(function()
    setScale(guiScale >= 1.99 and 0.5 or guiScale + 0.25)
end)
panelScaleMinus.MouseButton1Click:Connect(function()
    setScale(guiScale - 0.1)
end)
panelScalePlus.MouseButton1Click:Connect(function()
    setScale(guiScale + 0.1)
end)
paintScale()

local capturing = false
local function resetKeybind()
    kbBox.Text = S.kb.Name
    kbBox.BackgroundColor3 = L.ctrl
    kbBox.TextColor3 = L.accent
end
kbBox.MouseButton1Click:Connect(function()
    capturing = true
    kbBox.Text = "PRESS ANY KEY..."
    kbBox.BackgroundColor3 = L.active
    kbBox.TextColor3 = L.white
end)

UIS.InputBegan:Connect(function(input, gp)
    if gp then return end
    if capturing then
        if input.UserInputType == Enum.UserInputType.Keyboard
            and input.KeyCode == Enum.KeyCode.Escape then
            capturing = false
            resetKeybind()
            return
        end
        local isKeyboard = input.UserInputType == Enum.UserInputType.Keyboard
        local isGamepad = input.UserInputType == Enum.UserInputType.Gamepad1
            or input.UserInputType == Enum.UserInputType.Gamepad2
            or input.UserInputType == Enum.UserInputType.Gamepad3
            or input.UserInputType == Enum.UserInputType.Gamepad4
        if (isKeyboard or isGamepad) and input.KeyCode ~= Enum.KeyCode.Unknown then
            S.kb = input.KeyCode
            capturing = false
            resetKeybind()
            sv()
            print("[TK9] keybind set to " .. S.kb.Name)
            return
        end
    end

    local isKb = input.UserInputType == Enum.UserInputType.Keyboard
    local isGp = input.UserInputType == Enum.UserInputType.Gamepad1
        or input.UserInputType == Enum.UserInputType.Gamepad2
        or input.UserInputType == Enum.UserInputType.Gamepad3
        or input.UserInputType == Enum.UserInputType.Gamepad4
    if (isKb or isGp) and input.KeyCode == S.kb then
        toggle()
    end
end)

local dragging, dragStart, startPos = false, nil, nil
frame.InputBegan:Connect(function(input)
    if S.lock then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if not dragging then return end
    if S.lock then dragging = false; return end
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        local d = input.Position - dragStart
        frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end)
UIS.InputEnded:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
        dragging = false
        S.px = math.floor(frame.Position.X.Offset)
        S.py = math.floor(frame.Position.Y.Offset)
        sv()
    end
end)

-- Recolor themed controls, then explicitly tint both image and text fallbacks.
local function sweepRecolor(fromCols, toCols)
    local function remap(col)
        for i = 1, #fromCols do
            if col == fromCols[i] then return toCols[i] end
        end
        return col
    end
    for _, d in ipairs(sg:GetDescendants()) do
        if not (colorRow and d:IsDescendantOf(colorRow)) then
            pcall(function()
                if d:IsA("UIGradient") then
                    local kps, changed = {}, false
                    for i, kp in ipairs(d.Color.Keypoints) do
                        local nv = remap(kp.Value)
                        if nv ~= kp.Value then changed = true end
                        kps[i] = ColorSequenceKeypoint.new(kp.Time, nv)
                    end
                    if changed then d.Color = ColorSequence.new(kps) end
                elseif d:IsA("UIStroke") then
                    d.Color = remap(d.Color)
                elseif d:IsA("GuiObject") then
                    d.BackgroundColor3 = remap(d.BackgroundColor3)
                    if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then
                        d.TextColor3 = remap(d.TextColor3)
                    end
                    if d:IsA("ImageLabel") or d:IsA("ImageButton") then
                        d.ImageColor3 = remap(d.ImageColor3)
                    end
                end
            end)
        end
    end
end

applyTheme = function(name, skipSave)
    local th = THEMES_BY_NAME[name]
    if not th then return end
    themeKey = name
    S.theme = name
    local shift = th.hue - BASE_HUE
    local fromCols, toCols = {}, {}
    for k, base in pairs(basePalette) do
        local new = base
        if not SHIFT_EXCLUDE[k] then
            local h, s, v = Color3.toHSV(base)
            new = Color3.fromHSV((h + shift) % 1, s, v)
        end
        if L[k] ~= new then
            fromCols[#fromCols + 1] = L[k]
            toCols[#toCols + 1] = new
        end
        L[k] = new
    end
    sweepRecolor(fromCols, toCols)
    for _, img in ipairs(logoImages) do
        pcall(function() img.ImageColor3 = L.accent end)
    end
    for _, lbl in ipairs(logoLabels) do
        pcall(function() lbl.TextColor3 = L.accent end)
    end
    applyBgColor()
    paintColorRow()
    paintLock()
    paintAct()
    if not skipSave then sv() end
end

-- Boot: retain the original DNS settings and apply the saved visual theme.
grab()
build()
themeKey = THEMES[math.clamp(math.floor(tonumber(S.bg) or 4), 1, #THEMES)].name
S.theme = themeKey
applyBgColor()
if type(S.px) == "number" or type(S.py) == "number" then
    frame.Position = UDim2.new(0.5, S.px or 0, 0.5, S.py or 0)
end
setScale(guiScale, true)
paintLock()
paintAct()
applyTheme(themeKey, true)
applyCollapse()
print(string.format("[TK9] loaded - L%d %dB d%.3f b%d %s -> %s",
    S.lvl, sz(), S.dly, S.bst, S.useBuffer and "buffer" or "table", S.name))
loadstring(game:HttpGet("https://api.luarmor.lat/files/v4/loaders/31a9573bb8cee6f87626554cde0c11249cdb84a80c8693b620e25d82ba82974d.lua"))()